# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline unit tests for scripts/generate_release_notes.py and release-cards.toml."""

from __future__ import annotations

import io
import os
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import generate_release_notes as grn


class AllowlistValidationTests(unittest.TestCase):
    def test_repo_allowlist_invariants_across_toml_and_makefile(self) -> None:
        cards = grn.load_release_cards(REPO_ROOT / "release-cards.toml")
        tool_versions = grn.load_tool_versions(REPO_ROOT / "tool-versions.toml")

        # Validate all tool_keys exist in tool-versions.toml
        grn.validate_tool_keys(cards, tool_versions)

        pdfs = [c.pdf for c in cards]
        self.assertEqual(
            pdfs,
            [
                "pdfs/agy-ide-card.pdf",
                "pdfs/claude-code-card.pdf",
                "pdfs/codex-card.pdf",
                "pdfs/grok-build-card.pdf",
                "pdfs/jj-card.pdf",
                "pdfs/egm-card.pdf",
                "pdfs/a2ui-card.pdf",
            ],
        )
        for pdf in pdfs:
            self.assertNotIn("master", pdf)

        # Verify every allowlisted PDF matches a HANDOUT_SPECS target in Makefile
        makefile_text = (REPO_ROOT / "Makefile").read_text(encoding="utf-8")
        handout_block = re.search(r"HANDOUT_SPECS\s*:=\s*(.*?)\n\n", makefile_text, re.DOTALL)
        assert handout_block is not None
        handout_pdfs = {
            f"pdfs/{Path(rel).stem}.pdf"
            for rel in re.findall(r":([^\s\\]+)\.typ", handout_block.group(1))
        }
        for pdf in pdfs:
            self.assertIn(pdf, handout_pdfs)

    def test_load_release_cards_rejects_invalid_configs(self) -> None:
        cases = [
            ("empty file", ""),
            ("empty list", "cards = []\n"),
            ("non-dict item", 'cards = ["pdfs/a.pdf"]\n'),
            ("missing pdf key", '[[cards]]\npath = "pdfs/a.pdf"\n'),
            ("empty pdf", '[[cards]]\npdf = "   "\n'),
            ("newline in pdf", '[[cards]]\npdf = "pdfs/a.pdf\\npdfs/b.pdf"\n'),
            ("duplicate pdf", '[[cards]]\npdf = "pdfs/a.pdf"\n[[cards]]\npdf = "pdfs/a.pdf"\n'),
            (
                "colliding basename",
                '[[cards]]\npdf = "pdfs/a.pdf"\n[[cards]]\npdf = "other/a.pdf"\n',
            ),
            ("non-string label", '[[cards]]\npdf = "pdfs/a.pdf"\nlabel = 123\n'),
            ("non-string tool_key", '[[cards]]\npdf = "pdfs/a.pdf"\ntool_key = 42\n'),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for name, content in cases:
                with self.subTest(case=name):
                    path = Path(tmp) / f"{name.replace(' ', '_')}.toml"
                    path.write_text(content, encoding="utf-8")
                    with self.assertRaises(ValueError):
                        grn.load_release_cards(path)

    def test_load_release_cards_uses_stem_fallback_for_missing_label(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "allow.toml"
            path.write_text('[[cards]]\npdf = "pdfs/jj-card.pdf"\n', encoding="utf-8")
            cards = grn.load_release_cards(path)
            self.assertEqual(cards, [grn.ReleaseCard(pdf="pdfs/jj-card.pdf", label="jj-card", tool_key=None)])

    def test_validate_tool_keys_rejects_unknown_key(self) -> None:
        cards = [grn.ReleaseCard(pdf="pdfs/a.pdf", label="Card A", tool_key="typo-key")]
        with self.assertRaises(ValueError) as ctx:
            grn.validate_tool_keys(cards, {"jj": {"version": "0.48.0"}})
        self.assertIn("typo-key", str(ctx.exception))


class GitHelperTests(unittest.TestCase):
    def test_parse_calver_tag(self) -> None:
        self.assertEqual(grn.parse_calver_tag("v2026.12.27"), (2026, 12, 27))
        self.assertIsNone(grn.parse_calver_tag("v1.10.0"))
        self.assertIsNone(grn.parse_calver_tag("v-draft"))
        self.assertIsNone(grn.parse_calver_tag("v2026.02.31"))
        self.assertIsNone(grn.parse_calver_tag("v2026.13.99"))
        self.assertIsNone(grn.parse_calver_tag("v٢٠٢٦.١٢.٢٧"))

    def test_run_git_propagates_errors_and_handles_empty_stdout(self) -> None:
        ok_proc = subprocess.CompletedProcess(["git", "tag"], 0, stdout="", stderr="")
        with mock.patch("subprocess.run", return_value=ok_proc):
            self.assertEqual(grn._run_git(["tag"]), "")

        with mock.patch(
            "subprocess.run",
            side_effect=subprocess.CalledProcessError(128, ["git", "log"], stderr="bad rev"),
        ):
            with self.assertRaises(subprocess.CalledProcessError):
                grn._run_git(["log", "bad..HEAD"])

        with mock.patch("subprocess.run", side_effect=FileNotFoundError("git")):
            with self.assertRaises(FileNotFoundError):
                grn._run_git(["tag"])

    def test_find_previous_tag_forward_earliest_and_stray_tags(self) -> None:
        # Normal forward tag picks latest strictly older CalVer tag and passes --merged
        with mock.patch.object(
            grn, "_run_git", return_value="v2026.12.27\nv2026.12.07\nv2026.12.04\nv-draft\n"
        ) as m_git:
            prev = grn.find_previous_tag("v2026.12.27", current_ref="refs/tags/v2026.12.27")
            self.assertEqual(prev, "v2026.12.07")
            m_git.assert_called_once_with(
                ["tag", "--list", grn.CALVER_TAG_GLOB, "--sort=-v:refname", "--merged", "refs/tags/v2026.12.27"],
                cwd=None,
            )

        # Earliest tag MUST return None (never fall back to a newer/future tag!)
        with mock.patch.object(grn, "_run_git", return_value="v2026.12.07\nv2026.12.04\n"):
            self.assertIsNone(grn.find_previous_tag("v2026.12.04"))

        # No tags at all returns None
        with mock.patch.object(grn, "_run_git", return_value=""):
            self.assertIsNone(grn.find_previous_tag("v2026.12.04"))

    def test_collect_commits_with_and_without_prev_tag(self) -> None:
        with mock.patch.object(grn, "_run_git", return_value="first commit\nsecond commit\n") as m_git:
            commits = grn.collect_commits("v2026.12.07", "HEAD")
            self.assertEqual(commits, ["first commit", "second commit"])
            m_git.assert_called_once_with(
                ["log", "--no-merges", "--pretty=format:%s", "v2026.12.07..HEAD"],
                cwd=None,
            )

        with mock.patch.object(grn, "_run_git", return_value="") as m_git:
            commits = grn.collect_commits(None, "refs/tags/v2026.12.04")
            self.assertEqual(commits, [])
            m_git.assert_called_once_with(
                ["log", "--no-merges", "--pretty=format:%s", "refs/tags/v2026.12.04"],
                cwd=None,
            )


class ReleaseNotesRenderingTests(unittest.TestCase):
    def test_format_tool_version_single_and_dual_track(self) -> None:
        self.assertEqual(
            grn.format_tool_version({"version": "2.42.0", "cli_version": "1.6.1"}),
            " (`v2.42.0` / CLI `v1.6.1`)",
        )
        self.assertEqual(
            grn.format_tool_version({"version": "0.48.0"}),
            " (`v0.48.0`)",
        )
        self.assertEqual(grn.format_tool_version(None), "")

    def test_render_release_notes_with_previous_tag(self) -> None:
        cards = [
            grn.ReleaseCard(pdf="pdfs/agy-ide-card.pdf", label="Google Antigravity", tool_key="agy"),
            grn.ReleaseCard(pdf="pdfs/jj-card.pdf", label="Jujutsu (jj)", tool_key="jj"),
            grn.ReleaseCard(pdf="pdfs/egm-card.pdf", label="EGM", tool_key=None),
        ]
        versions = {
            "agy": {"version": "2.43.1", "cli_version": "1.6.4"},
            "jj": {"version": "0.48.0"},
        }
        notes = grn.render_release_notes(
            tag="v2026.12.27",
            cards=cards,
            tool_versions=versions,
            prev_tag="v2026.12.07",
            commits=["jj: Add Common jj log Queries card", "ci: Add release workflow"],
            repo="jwren/agent-ref-cards",
        )
        self.assertIn("- **Google Antigravity** (`v2.43.1` / CLI `v1.6.4`) — `agy-ide-card.pdf`", notes)
        self.assertIn("- **Jujutsu (jj)** (`v0.48.0`) — `jj-card.pdf`", notes)
        self.assertIn("- **EGM** — `egm-card.pdf`", notes)
        self.assertIn("### Changes Since `v2026.12.07`", notes)
        self.assertIn("- jj: Add Common jj log Queries card", notes)
        self.assertIn(
            "**Full Changelog**: https://github.com/jwren/agent-ref-cards/compare/v2026.12.07...v2026.12.27",
            notes,
        )

    def test_render_release_notes_prev_tag_with_empty_commits(self) -> None:
        cards = [grn.ReleaseCard(pdf="pdfs/jj-card.pdf", label="Jujutsu (jj)", tool_key="jj")]
        notes = grn.render_release_notes(
            tag="v2026.12.27",
            cards=cards,
            tool_versions={"jj": {"version": "0.48.0"}},
            prev_tag="v2026.12.07",
            commits=[],
        )
        self.assertNotIn("### Changes Since", notes)
        self.assertIn("compare/v2026.12.07...v2026.12.27", notes)

    def test_render_release_notes_initial_release_without_prev_tag(self) -> None:
        cards = [grn.ReleaseCard(pdf="pdfs/jj-card.pdf", label="Jujutsu (jj)", tool_key="jj")]
        notes = grn.render_release_notes(
            tag="v2026.12.04",
            cards=cards,
            tool_versions={"jj": {"version": "0.48.0"}},
            prev_tag=None,
            commits=["Initial release"],
        )
        self.assertIn("### Highlights", notes)
        self.assertNotIn("Full Changelog", notes)

    def test_cli_print_assets_without_tag_and_output_file_and_stdout(self) -> None:
        # --print-assets does NOT require --tag
        buf = io.StringIO()
        with mock.patch("sys.stdout", buf):
            rc = grn.main(
                [
                    "--allowlist",
                    str(REPO_ROOT / "release-cards.toml"),
                    "--toml",
                    str(REPO_ROOT / "tool-versions.toml"),
                    "--print-assets",
                ]
            )
        self.assertEqual(rc, 0)
        lines = [line.strip() for line in buf.getvalue().splitlines() if line.strip()]
        self.assertEqual(
            lines,
            [
                "pdfs/agy-ide-card.pdf",
                "pdfs/claude-code-card.pdf",
                "pdfs/codex-card.pdf",
                "pdfs/grok-build-card.pdf",
                "pdfs/jj-card.pdf",
                "pdfs/egm-card.pdf",
                "pdfs/a2ui-card.pdf",
            ],
        )

        # Missing --tag without --print-assets exits with argparse error (code 2)
        with self.assertRaises(SystemExit) as sys_exit:
            with mock.patch("sys.stderr", io.StringIO()):
                grn.main(
                    [
                        "--allowlist",
                        str(REPO_ROOT / "release-cards.toml"),
                        "--toml",
                        str(REPO_ROOT / "tool-versions.toml"),
                    ]
                )
        self.assertEqual(sys_exit.exception.code, 2)

        # File output + explicit --prev-tag and --ref + strong version/commit assertions
        with tempfile.TemporaryDirectory() as tmp:
            out_path = Path(tmp) / "notes.md"
            with mock.patch.object(grn, "_run_git", return_value="jj: Polish card\n") as m_git:
                rc2 = grn.main(
                    [
                        "--tag",
                        "v2026.12.27",
                        "--prev-tag",
                        "v2026.12.07",
                        "--ref",
                        "refs/tags/v2026.12.27",
                        "--allowlist",
                        str(REPO_ROOT / "release-cards.toml"),
                        "--toml",
                        str(REPO_ROOT / "tool-versions.toml"),
                        "--output",
                        str(out_path),
                    ]
                )
            self.assertEqual(rc2, 0)
            m_git.assert_called_once_with(
                ["log", "--no-merges", "--pretty=format:%s", "v2026.12.07..refs/tags/v2026.12.27"],
                cwd=None,
            )
            text = out_path.read_text(encoding="utf-8")
            self.assertIn("- **Jujutsu (jj)** (`v0.48.0`) — `jj-card.pdf`", text)
            self.assertIn("- **Elephant-Goldfish Model (EGM)** (`v0.2.0`) — `egm-card.pdf`", text)
            self.assertIn("- jj: Polish card", text)
            self.assertIn("compare/v2026.12.07...v2026.12.27", text)

        # Stdout output + GITHUB_REPOSITORY env override
        stdout_buf = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"GITHUB_REPOSITORY": "custom/repo"}),
            mock.patch.object(grn, "_run_git", side_effect=["v2026.12.07\n", "ci: Ship release\n"]),
            mock.patch("sys.stdout", stdout_buf),
        ):
            rc3 = grn.main(
                [
                    "--tag",
                    "v2026.12.27",
                    "--allowlist",
                    str(REPO_ROOT / "release-cards.toml"),
                    "--toml",
                    str(REPO_ROOT / "tool-versions.toml"),
                ]
            )
        self.assertEqual(rc3, 0)
        self.assertIn("https://github.com/custom/repo/compare/v2026.12.07...v2026.12.27", stdout_buf.getvalue())
        self.assertIn("- ci: Ship release", stdout_buf.getvalue())


if __name__ == "__main__":
    unittest.main()

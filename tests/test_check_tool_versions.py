# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline unit tests for scripts/check_tool_versions.py."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))

import check_tool_versions as ctv


class SemVerTests(unittest.TestCase):
    def test_parse_prefixes_and_prereleases(self) -> None:
        self.assertEqual(str(ctv.parse_semver("v0.48.0")), "0.48.0")
        self.assertEqual(str(ctv.parse_semver("rust-v0.180.0-alpha.2")), "0.180.0-alpha.2")
        self.assertEqual(str(ctv.parse_semver("2.1.353")), "2.1.353")
        self.assertIsNone(ctv.parse_semver("no-version-here"))

    def test_semver_ordering(self) -> None:
        v_old = ctv.parse_semver("0.179.0")
        v_alpha2 = ctv.parse_semver("0.180.0-alpha.2")
        v_alpha10 = ctv.parse_semver("0.180.0-alpha.10")
        v_beta1 = ctv.parse_semver("0.180.0-beta.1")
        v_stable = ctv.parse_semver("0.180.0")

        assert v_old and v_alpha2 and v_alpha10 and v_beta1 and v_stable
        self.assertLess(v_old, v_alpha2)
        self.assertLess(v_alpha2, v_alpha10)
        self.assertLess(v_alpha10, v_beta1)
        self.assertLess(v_beta1, v_stable)


class ParserTests(unittest.TestCase):
    def test_github_releases_picks_stable_and_newer_beta(self) -> None:
        releases = [
            {"tag_name": "rust-v0.181.0-alpha.4", "prerelease": True, "draft": False, "html_url": "https://example.com/a4"},
            {"tag_name": "rust-v0.180.0", "prerelease": False, "draft": False, "html_url": "https://example.com/180"},
            {"tag_name": "rust-v0.180.0-beta.1", "prerelease": True, "draft": False, "html_url": "https://example.com/b1"},
            {"tag_name": "rust-v0.182.0", "prerelease": False, "draft": True, "html_url": "https://example.com/draft"},
            {"tag_name": "vscode-v9.9.9", "prerelease": False, "draft": False, "html_url": "https://example.com/vscode"},
        ]
        stable, beta = ctv.parse_github_releases(releases, "https://fallback", tag_prefixes=("rust-v", "v"))
        assert stable and beta
        self.assertEqual(str(stable.version), "0.180.0")
        self.assertEqual(stable.url, "https://example.com/180")
        self.assertEqual(str(beta.version), "0.181.0-alpha.4")
        self.assertEqual(beta.url, "https://example.com/a4")

    def test_github_releases_drops_beta_older_than_stable(self) -> None:
        releases = [
            {"tag_name": "v0.49.0", "prerelease": False, "draft": False, "html_url": "https://example.com/49"},
            {"tag_name": "v0.49.0-rc.1", "prerelease": True, "draft": False, "html_url": "https://example.com/rc1"},
        ]
        stable, beta = ctv.parse_github_releases(releases, "https://fallback", tag_prefixes=("v",))
        assert stable
        self.assertEqual(str(stable.version), "0.49.0")
        self.assertIsNone(beta)

    def test_npm_metadata_extracts_latest_and_beta(self) -> None:
        data = {
            "dist-tags": {"latest": "1.0.120", "beta": "1.1.0-beta.3"},
            "versions": {
                "1.0.116": {},
                "1.0.120": {},
                "1.1.0-beta.3": {},
                "1.1.0-beta.1-win32-x64": {},
                "1.1.0-beta.2-darwin-arm64": {},
            },
        }
        stable, beta = ctv.parse_npm_metadata(data, "@xai-official/grok")
        assert stable and beta
        self.assertEqual(str(stable.version), "1.0.120")
        self.assertEqual(str(beta.version), "1.1.0-beta.3")
        self.assertIn("/@xai-official/grok/v/1.1.0-beta.3", beta.url)

    def test_markdown_changelog_parses_headings(self) -> None:
        md = """
# Changelog

## v2.44.0-beta.1 (2026-12-26)
- Experimental feature

## v2.43.0 (2026-12-24)
- Stable release

## v2.42.0 (2026-12-20)
- Previous release
"""
        stable, beta = ctv.parse_markdown_changelog(md, "https://antigravity.google/docs/changelog.md")
        assert stable and beta
        self.assertEqual(str(stable.version), "2.43.0")
        self.assertEqual(str(beta.version), "2.44.0-beta.1")


class ReportGenerationTests(unittest.TestCase):
    def test_markdown_and_json_include_from_to_url_and_sync_skill(self) -> None:
        codex_spec = ctv.TOOL_SPECS["codex"]
        codex_result = ctv.ToolCheckResult(
            key="codex",
            label="Codex",
            spec=codex_spec,
            main=ctv.TrackResult(
                track_name="Codex",
                current_str="0.179.0",
                current=ctv.parse_semver("0.179.0"),
                latest_stable=ctv.ReleaseInfo(ctv.parse_semver("0.180.0"), "https://github.com/openai/codex/releases/tag/rust-v0.180.0"),
                latest_beta=ctv.ReleaseInfo(ctv.parse_semver("0.181.0-beta.2"), "https://github.com/openai/codex/releases/tag/rust-v0.181.0-beta.2"),
                fallback_url=codex_spec.source_url,
            ),
        )
        jj_spec = ctv.TOOL_SPECS["jj"]
        jj_result = ctv.ToolCheckResult(
            key="jj",
            label="jj",
            spec=jj_spec,
            main=ctv.TrackResult(
                track_name="jj",
                current_str="0.48.0",
                current=ctv.parse_semver("0.48.0"),
                latest_stable=ctv.ReleaseInfo(ctv.parse_semver("0.48.0"), "https://github.com/jj-vcs/jj/releases/tag/v0.48.0"),
                fallback_url=jj_spec.source_url,
            ),
        )
        agy_spec = ctv.TOOL_SPECS["agy"]
        agy_result = ctv.ToolCheckResult(
            key="agy",
            label="Antigravity",
            spec=agy_spec,
            main=ctv.TrackResult(
                track_name="Antigravity",
                current_str="2.42.0",
                current=ctv.parse_semver("2.42.0"),
                latest_stable=ctv.ReleaseInfo(ctv.parse_semver("2.44.0"), "https://antigravity.google/docs/changelog.md"),
                fallback_url=agy_spec.source_url,
            ),
            cli=ctv.TrackResult(
                track_name="Antigravity CLI",
                current_str="1.6.1",
                current=ctv.parse_semver("1.6.1"),
                error="HTTP 404",
                fallback_url=agy_spec.cli_changelog_url,
            ),
        )

        report = ctv.render_markdown_report(
            [agy_result, codex_result, jj_result],
            include_betas=True,
            run_url="https://github.com/jwren/agent-ref-cards/actions/runs/123",
            checked_at="2026-12-27 00:00 UTC",
        )
        self.assertIn("/sync-codex-card Update the Codex reference cards from v0.179.0 to v0.181.0-beta.2 (latest stable: v0.180.0)", report)
        self.assertIn("https://github.com/openai/codex/releases/tag/rust-v0.181.0-beta.2", report)
        self.assertIn("/sync-antigravity-card Update the Antigravity reference cards from IDE v2.42.0 to IDE v2.44.0", report)
        self.assertIn("Combined Multi-Tool Prompt", report)
        self.assertIn("### Manual Check Fallbacks", report)
        self.assertIn("HTTP 404", report)

        payload = ctv.build_json_payload([agy_result, codex_result, jj_result], include_betas=True)
        self.assertTrue(payload["has_updates"])
        self.assertEqual(payload["outdated_count"], 2)
        self.assertIn("Antigravity, Codex", payload["issue_title"])

    def test_end_to_end_main_with_mocked_http(self) -> None:
        toml_text = """
[jj]
label = "jj"
version = "0.48.0"
"""
        mock_response = json.dumps(
            [{"tag_name": "v0.49.0", "prerelease": False, "draft": False, "html_url": "https://github.com/jj-vcs/jj/releases/tag/v0.49.0"}]
        )
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            toml_file = tmp_path / "tool-versions.toml"
            toml_file.write_text(toml_text, encoding="utf-8")
            md_out = tmp_path / "report.md"
            json_out = tmp_path / "report.json"

            with mock.patch.object(ctv, "http_get", return_value=mock_response):
                rc = ctv.main(["--toml", str(toml_file), "--output-md", str(md_out), "--output-json", str(json_out)])

            self.assertEqual(rc, 0)
            md = md_out.read_text(encoding="utf-8")
            self.assertIn("/sync-jj-card Update the jj reference cards from v0.48.0 to v0.49.0", md)
            data = json.loads(json_out.read_text(encoding="utf-8"))
            self.assertTrue(data["has_updates"])
            self.assertEqual(data["outdated_count"], 1)

    def test_egm_spec_is_registered_for_github_releases(self) -> None:
        spec = ctv.TOOL_SPECS["egm"]
        self.assertEqual(spec.sync_skill, "/sync-egm-card")
        self.assertEqual(spec.strategy, "github_releases")
        self.assertEqual(spec.repo, "google/elephant-goldfish-model")
        self.assertEqual(spec.card_files, ("src/egm/egm-card.typ",))

    def test_a2ui_spec_is_registered(self) -> None:
        spec = ctv.TOOL_SPECS["a2ui"]
        self.assertEqual(spec.sync_skill, "/sync-a2ui-card")
        self.assertEqual(spec.strategy, "manual")
        self.assertEqual(spec.repo, "google/A2UI")
        self.assertEqual(spec.card_files, ("src/a2ui/a2ui-master-card.typ", "src/a2ui/a2ui-card.typ"))


if __name__ == "__main__":
    unittest.main()

# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Offline cross-file repository consistency invariant tests."""

from __future__ import annotations

import re
import sys
import tomllib
import unittest
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import check_tool_versions as ctv
import generate_release_notes as grn

UNBUNDLED_SYSTEM_FONTS = ("Helvetica Neue", "Arial", "Menlo", "Courier")


def _parse_makefile_handout_specs() -> list[tuple[str, str]]:
    """Return list of (alias, rel_typ_path) parsed from HANDOUT_SPECS in Makefile."""
    makefile_text = (REPO_ROOT / "Makefile").read_text(encoding="utf-8")
    match = re.search(r"HANDOUT_SPECS\s*:=\s*(.*?)\n\n", makefile_text, re.DOTALL)
    if not match:
        raise AssertionError("Could not locate HANDOUT_SPECS in Makefile")
    return re.findall(r"([A-Za-z0-9_-]+):([^\s\\]+\.typ)", match.group(1))


class RepoInvariantTests(unittest.TestCase):
    def test_tool_versions_and_tool_specs_parity(self) -> None:
        with (REPO_ROOT / "tool-versions.toml").open("rb") as fh:
            tv_data = tomllib.load(fh)
        toml_keys = {k for k, v in tv_data.items() if isinstance(v, dict)}
        spec_keys = set(ctv.TOOL_SPECS.keys())

        self.assertEqual(
            toml_keys,
            spec_keys,
            f"tool-versions.toml keys {sorted(toml_keys)} must match TOOL_SPECS keys {sorted(spec_keys)}",
        )
        for key, spec in ctv.TOOL_SPECS.items():
            entry = tv_data[key]
            self.assertTrue(str(entry.get("label", "")).strip(), f"Missing label for [{key}]")
            self.assertIsNotNone(
                ctv.parse_semver(str(entry.get("version", ""))),
                f"Invalid SemVer for [{key}].version: {entry.get('version')!r}",
            )
            for rel_card in spec.card_files:
                self.assertTrue(
                    (REPO_ROOT / rel_card).is_file(),
                    f"TOOL_SPECS[{key!r}] references missing card file: {rel_card}",
                )

    def test_typ_cards_tool_keys_and_no_hardcoded_subtitle(self) -> None:
        with (REPO_ROOT / "tool-versions.toml").open("rb") as fh:
            tv_data = tomllib.load(fh)
        valid_keys = {k for k, v in tv_data.items() if isinstance(v, dict)}

        card_files = sorted((REPO_ROOT / "src").glob("*/*-card.typ"))
        self.assertGreater(len(card_files), 0, "Expected at least one src/*/*-card.typ file")

        for card_path in card_files:
            rel = card_path.relative_to(REPO_ROOT)
            text = card_path.read_text(encoding="utf-8")

            # Every card must specify a valid tool-key registered in tool-versions.toml
            keys = re.findall(r'tool-key\s*:\s*"([^"]+)"', text)
            self.assertEqual(
                len(keys),
                1,
                f"{rel} must specify exactly one tool-key: \"...\" (found {keys})",
            )
            self.assertIn(
                keys[0],
                valid_keys,
                f"{rel} references unknown tool-key {keys[0]!r} not in tool-versions.toml",
            )

            # Cards must not hardcode subtitle: (which overrides VERSION + tool-versions.toml)
            self.assertIsNone(
                re.search(r"(?m)^\s*subtitle\s*:", text),
                f"{rel} hardcodes subtitle: instead of relying on VERSION + tool-versions.toml",
            )

    def test_no_unbundled_system_fonts_in_typ_sources(self) -> None:
        typ_files = sorted((REPO_ROOT / "src").rglob("*.typ"))
        self.assertGreater(len(typ_files), 0)
        font_re = re.compile(
            r'"(?:' + "|".join(re.escape(name) for name in UNBUNDLED_SYSTEM_FONTS) + r')"'
        )
        for typ_path in typ_files:
            rel = typ_path.relative_to(REPO_ROOT)
            text = typ_path.read_text(encoding="utf-8")
            hits = font_re.findall(text)
            self.assertEqual(
                hits,
                [],
                f"{rel} references unbundled OS system font(s): {hits}",
            )

    def test_root_version_file_strict_calver(self) -> None:
        raw_version = (REPO_ROOT / "VERSION").read_text(encoding="utf-8").strip()
        parsed = grn.parse_calver_tag(raw_version)
        self.assertIsNotNone(
            parsed,
            f"VERSION file must be a valid CalVer vYYYY.MM.DD date (got {raw_version!r})",
        )

    def test_handout_specs_have_preview_pngs(self) -> None:
        specs = _parse_makefile_handout_specs()
        self.assertGreater(len(specs), 0)
        for alias, rel_src in specs:
            stem = Path(rel_src).stem
            preview = REPO_ROOT / "assets" / "previews" / f"{stem}.png"
            self.assertTrue(
                preview.is_file() and preview.stat().st_size > 0,
                f"HANDOUT_SPECS entry {alias!r} ({rel_src}) is missing preview PNG: {preview.relative_to(REPO_ROOT)}",
            )

    def test_readme_release_pdf_links_are_in_release_cards_allowlist(self) -> None:
        readme_text = (REPO_ROOT / "README.md").read_text(encoding="utf-8")
        linked_pdfs = set(re.findall(r"releases/latest/download/([A-Za-z0-9_.-]+\.pdf)", readme_text))
        self.assertGreater(len(linked_pdfs), 0, "Expected at least one release PDF link in README.md")

        cards = grn.load_release_cards(REPO_ROOT / "release-cards.toml")
        allowlisted_filenames = {card.filename for card in cards}
        missing = sorted(linked_pdfs - allowlisted_filenames)
        self.assertEqual(
            missing,
            [],
            f"README.md links to release PDF(s) not listed in release-cards.toml: {missing}",
        )

    def test_source_files_have_spdx_mit_license_headers(self) -> None:
        patterns = (
            "src/**/*.typ",
            "scripts/**/*.py",
            "tests/**/*.py",
            ".github/workflows/*.yml",
            ".agents/skills/**/scripts/*.py",
        )
        checked = 0
        missing: list[str] = []
        for pattern in patterns:
            for path in sorted(REPO_ROOT.glob(pattern)):
                if not path.is_file():
                    continue
                checked += 1
                header = "\n".join(path.read_text(encoding="utf-8").splitlines()[:10])
                if "Copyright (c)" not in header or "SPDX-License-Identifier: MIT" not in header:
                    missing.append(str(path.relative_to(REPO_ROOT)))
        self.assertGreater(checked, 0)
        self.assertEqual(
            missing,
            [],
            f"Source file(s) missing Copyright / SPDX-License-Identifier: MIT header: {missing}",
        )

    def test_no_inline_math_prose_symbols_in_typ_sources(self) -> None:
        typ_files = sorted((REPO_ROOT / "src").rglob("*.typ"))
        self.assertGreater(len(typ_files), 0)
        # Keep `$succ$` (≻) allowed; disallow prose symbols already native to bundled Inter/Roboto
        math_prose_re = re.compile(
            r"\$(?:arrow(?:\.[A-Za-z]+)*|times|bullet|lt\.eq|gt\.eq|<=|>=|!=|plus\.minus|approx)\$"
        )
        for typ_path in typ_files:
            rel = typ_path.relative_to(REPO_ROOT)
            no_code = re.sub(r"`[^`]*`", "", typ_path.read_text(encoding="utf-8"))
            hits = math_prose_re.findall(no_code)
            self.assertEqual(
                hits,
                [],
                f"{rel} uses inline math prose symbol(s) {hits}; use native Unicode (→, ×, •, ≤, ≥, ≠, ±, ≈) instead",
            )

    def test_no_emojis_in_typ_sources(self) -> None:
        typ_files = sorted((REPO_ROOT / "src").rglob("*.typ"))
        self.assertGreater(len(typ_files), 0)
        emoji_re = re.compile(r"[\U0001F000-\U0001FAFF\u2600-\u27BF\uFE0F]")
        for typ_path in typ_files:
            rel = typ_path.relative_to(REPO_ROOT)
            hits = sorted({f"U+{ord(ch):04X}" for ch in emoji_re.findall(typ_path.read_text(encoding="utf-8"))})
            self.assertEqual(
                hits,
                [],
                f"{rel} contains emoji/pictograph code point(s) {hits}; printable cards must stay monochrome/bundled-font safe",
            )

    def test_no_invisible_unicode_gremlins_in_typ_sources(self) -> None:
        typ_files = sorted((REPO_ROOT / "src").rglob("*.typ"))
        self.assertGreater(len(typ_files), 0)
        gremlin_re = re.compile(r"[\u00A0\u200B-\u200D\uFEFF]")
        for typ_path in typ_files:
            rel = typ_path.relative_to(REPO_ROOT)
            hits = sorted({f"U+{ord(ch):04X}" for ch in gremlin_re.findall(typ_path.read_text(encoding="utf-8"))})
            self.assertEqual(
                hits,
                [],
                f"{rel} contains invisible Unicode character(s) {hits} (use '~' for non-breaking spaces in Typst)",
            )


if __name__ == "__main__":
    unittest.main()

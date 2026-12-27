#!/usr/bin/env python3
# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Generate GitHub Release notes and asset lists from release-cards.toml.

Zero external dependencies (Python 3.11+ standard library only).
Reads:
  - release-cards.toml (explicit allowlist of release handout PDFs)
  - tool-versions.toml (upstream tool versions for each card)
  - git tags & commit log since the previous CalVer vYYYY.MM.DD release tag
"""

from __future__ import annotations

import argparse
import dataclasses
import datetime
import os
import re
import subprocess
import sys
import tomllib
from pathlib import Path
from typing import Any

DEFAULT_REPO = "jwren/agent-ref-cards"
CALVER_TAG_GLOB = "v[0-9][0-9][0-9][0-9].[0-9][0-9].[0-9][0-9]"
CALVER_TAG_RE = re.compile(r"^v([0-9]{4})\.([0-9]{2})\.([0-9]{2})$")


@dataclasses.dataclass(frozen=True)
class ReleaseCard:
    pdf: str
    label: str
    tool_key: str | None = None

    @property
    def filename(self) -> str:
        return Path(self.pdf).name


def parse_calver_tag(tag: str) -> tuple[int, int, int] | None:
    """Parse a valid ASCII vYYYY.MM.DD tag into an ordered (year, month, day) tuple."""
    match = CALVER_TAG_RE.match(tag.strip())
    if not match:
        return None
    year, month, day = (int(part) for part in match.groups())
    try:
        datetime.date(year, month, day)
    except ValueError:
        return None
    return (year, month, day)


def load_release_cards(allowlist_path: Path) -> list[ReleaseCard]:
    """Load and strictly validate [[cards]] entries from release-cards.toml."""
    with allowlist_path.open("rb") as fh:
        data = tomllib.load(fh)
    raw_cards = data.get("cards")
    if not isinstance(raw_cards, list) or not raw_cards:
        raise ValueError(f"No [[cards]] entries found in {allowlist_path}")

    cards: list[ReleaseCard] = []
    seen_pdfs: set[str] = set()
    seen_filenames: set[str] = set()

    for idx, item in enumerate(raw_cards):
        if not isinstance(item, dict):
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} must be a TOML table")
        raw_pdf = item.get("pdf")
        if not isinstance(raw_pdf, str) or not raw_pdf.strip():
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} is missing a non-empty string 'pdf'")
        if "\n" in raw_pdf or "\r" in raw_pdf:
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} has newline characters in 'pdf'")

        pdf = raw_pdf.strip()
        filename = Path(pdf).name
        if not filename or filename in {".", ".."}:
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} has invalid 'pdf' path: {pdf!r}")
        if pdf in seen_pdfs:
            raise ValueError(f"Duplicate 'pdf' entry in {allowlist_path}: {pdf}")
        if filename in seen_filenames:
            raise ValueError(f"Colliding PDF filename in {allowlist_path}: {filename}")
        seen_pdfs.add(pdf)
        seen_filenames.add(filename)

        raw_label = item.get("label")
        if raw_label is not None and not isinstance(raw_label, str):
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} has non-string 'label'")
        label = (raw_label.strip() if raw_label and raw_label.strip() else Path(pdf).stem)

        raw_key = item.get("tool_key")
        if raw_key is not None and not isinstance(raw_key, str):
            raise ValueError(f"Entry #{idx + 1} in {allowlist_path} has non-string 'tool_key'")
        tool_key = raw_key.strip() if raw_key and raw_key.strip() else None

        cards.append(ReleaseCard(pdf=pdf, label=label, tool_key=tool_key))

    return cards


def load_tool_versions(toml_path: Path) -> dict[str, dict[str, Any]]:
    with toml_path.open("rb") as fh:
        data = tomllib.load(fh)
    return {k: v for k, v in data.items() if isinstance(v, dict)}


def validate_tool_keys(
    cards: list[ReleaseCard],
    tool_versions: dict[str, dict[str, Any]],
    toml_path: Path | None = None,
) -> None:
    """Ensure every non-null card.tool_key resolves to an entry in tool-versions.toml."""
    missing = [
        f"{card.label} (tool_key={card.tool_key!r})"
        for card in cards
        if card.tool_key is not None and card.tool_key not in tool_versions
    ]
    if missing:
        src = str(toml_path) if toml_path else "tool-versions.toml"
        raise ValueError(f"Unknown tool_key(s) not found in {src}: {', '.join(missing)}")


def format_tool_version(entry: dict[str, Any] | None) -> str:
    if not entry or not entry.get("version"):
        return ""
    ver = f"`v{entry['version']}`"
    cli_ver = str(entry.get("cli_version") or "").strip()
    if cli_ver:
        return f" ({ver} / CLI `v{cli_ver}`)"
    return f" ({ver})"


def _run_git(args: list[str], cwd: Path | None = None) -> str:
    """Run a git command and propagate failures instead of silently swallowing them."""
    proc = subprocess.run(
        ["git", *args],
        cwd=cwd,
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=True,
    )
    return proc.stdout.strip()


def find_previous_tag(
    current_tag: str,
    current_ref: str | None = None,
    cwd: Path | None = None,
) -> str | None:
    """Return the most recent CalVer vYYYY.MM.DD tag strictly older than current_tag.

    When current_ref is provided, restricts candidates to tags merged into current_ref
    so unrelated branch tags are never selected. Never falls back to a newer/future tag.
    """
    git_args = ["tag", "--list", CALVER_TAG_GLOB, "--sort=-v:refname"]
    if current_ref:
        git_args.extend(["--merged", current_ref])
    out = _run_git(git_args, cwd=cwd)
    if not out:
        return None

    current_calver = parse_calver_tag(current_tag)
    candidates: list[tuple[tuple[int, int, int], str]] = []
    for raw_line in out.splitlines():
        tag = raw_line.strip()
        if not tag or tag == current_tag:
            continue
        parsed = parse_calver_tag(tag)
        if parsed is None:
            continue
        if current_calver is not None and parsed >= current_calver:
            continue
        candidates.append((parsed, tag))

    if not candidates:
        return None
    return max(candidates, key=lambda item: item[0])[1]


def collect_commits(prev_tag: str | None, current_ref: str, cwd: Path | None = None) -> list[str]:
    """Return non-merge commit subject lines between prev_tag and current_ref."""
    rev_range = f"{prev_tag}..{current_ref}" if prev_tag else current_ref
    out = _run_git(["log", "--no-merges", "--pretty=format:%s", rev_range], cwd=cwd)
    if not out:
        return []
    return [line.strip() for line in out.splitlines() if line.strip()]


def render_release_notes(
    tag: str,
    cards: list[ReleaseCard],
    tool_versions: dict[str, dict[str, Any]],
    prev_tag: str | None = None,
    commits: list[str] | None = None,
    repo: str = DEFAULT_REPO,
) -> str:
    validate_tool_keys(cards, tool_versions)
    lines: list[str] = [
        "### Reference Cards & Tool Versions",
        "",
    ]

    for card in cards:
        entry = tool_versions.get(card.tool_key) if card.tool_key else None
        ver_suffix = format_tool_version(entry)
        lines.append(f"- **{card.label}**{ver_suffix} — `{card.filename}`")

    if commits:
        heading = f"### Changes Since `{prev_tag}`" if prev_tag else "### Highlights"
        lines.extend(["", heading, ""])
        for subject in commits:
            lines.append(f"- {subject}")

    if prev_tag:
        lines.extend(
            [
                "",
                f"**Full Changelog**: https://github.com/{repo}/compare/{prev_tag}...{tag}",
            ]
        )

    return "\n".join(lines) + "\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Generate GitHub Release notes and asset lists from release-cards.toml."
    )
    parser.add_argument(
        "--tag",
        default=None,
        help="Target release tag (e.g. v2026.12.27); required unless --print-assets is set",
    )
    parser.add_argument(
        "--allowlist",
        type=Path,
        default=Path("release-cards.toml"),
        help="Path to release-cards.toml (default: release-cards.toml)",
    )
    parser.add_argument(
        "--toml",
        type=Path,
        default=Path("tool-versions.toml"),
        help="Path to tool-versions.toml (default: tool-versions.toml)",
    )
    parser.add_argument(
        "--prev-tag",
        default=None,
        help="Override previous release tag for changelog range",
    )
    parser.add_argument(
        "--ref",
        default="HEAD",
        help="Git ref for commit range end (default: HEAD)",
    )
    parser.add_argument(
        "--repo",
        default=os.environ.get("GITHUB_REPOSITORY", DEFAULT_REPO),
        help="GitHub owner/repo for compare link",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="Write release notes Markdown to this file (default: stdout)",
    )
    parser.add_argument(
        "--print-assets",
        action="store_true",
        help="Validate allowlist and print allowlisted PDF paths one per line, then exit",
    )
    args = parser.parse_args(argv)

    cards = load_release_cards(args.allowlist)
    tool_versions = load_tool_versions(args.toml)
    validate_tool_keys(cards, tool_versions, toml_path=args.toml)

    if args.print_assets:
        for card in cards:
            sys.stdout.write(f"{card.pdf}\n")
        return 0

    if not args.tag:
        parser.error("--tag is required unless --print-assets is specified")

    prev_tag = (
        args.prev_tag
        if args.prev_tag is not None
        else find_previous_tag(args.tag, current_ref=args.ref)
    )
    commits = collect_commits(prev_tag, args.ref)
    notes = render_release_notes(
        tag=args.tag,
        cards=cards,
        tool_versions=tool_versions,
        prev_tag=prev_tag,
        commits=commits,
        repo=args.repo,
    )

    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(notes, encoding="utf-8")
    else:
        sys.stdout.write(notes)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

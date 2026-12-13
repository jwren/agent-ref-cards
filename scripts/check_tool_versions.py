#!/usr/bin/env python3
# Copyright (c) 2026 Jaime Wren
# SPDX-License-Identifier: MIT
"""Check upstream stable & beta/prerelease versions against tool-versions.toml.

Zero external dependencies (Python 3.11+ standard library only).
Outputs a Markdown report (including ready-to-paste Antigravity agent prompts
with FROM/TO versions, release URLs, and /sync-*-card skill names) and optional
structured JSON for GitHub Actions issue automation.
"""

from __future__ import annotations

import argparse
import dataclasses
import datetime
import json
import os
import re
import sys
import tomllib
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any

USER_AGENT = "agent-ref-cards-version-checker/1.0"
DEFAULT_TIMEOUT = 20

SEMVER_RE = re.compile(
    r"(?:^|[^0-9A-Za-z])v?(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?(?:\+[0-9A-Za-z.-]+)?"
)
HEADING_RE = re.compile(r"^#{1,4}\s+(.+)$", re.MULTILINE)
PLATFORM_SUFFIX_RE = re.compile(
    r"-(?:win32|darwin|linux|freebsd|android)-(?:x64|arm64|ia32|arm)(?:-(?:gnu|musl|msvc))?$",
    re.IGNORECASE,
)


@dataclasses.dataclass(frozen=True)
class SemVer:
    major: int
    minor: int
    patch: int
    prerelease: str | None = None

    @property
    def is_prerelease(self) -> bool:
        return self.prerelease is not None

    def __str__(self) -> str:
        base = f"{self.major}.{self.minor}.{self.patch}"
        return f"{base}-{self.prerelease}" if self.prerelease else base

    def _pre_key(self) -> tuple[tuple[int, int | str], ...]:
        if self.prerelease is None:
            return ()
        parts: list[tuple[int, int | str]] = []
        for token in self.prerelease.split("."):
            if token.isdigit():
                parts.append((0, int(token)))
            else:
                parts.append((1, token.lower()))
        return tuple(parts)

    def _cmp_key(self) -> tuple[int, int, int, int, tuple[tuple[int, int | str], ...]]:
        # SemVer 2.0: normal release (1) > prerelease (0)
        return (
            self.major,
            self.minor,
            self.patch,
            1 if self.prerelease is None else 0,
            self._pre_key(),
        )

    def __lt__(self, other: object) -> bool:
        if not isinstance(other, SemVer):
            return NotImplemented
        return self._cmp_key() < other._cmp_key()

    def __le__(self, other: object) -> bool:
        if not isinstance(other, SemVer):
            return NotImplemented
        return self._cmp_key() <= other._cmp_key()

    def __gt__(self, other: object) -> bool:
        if not isinstance(other, SemVer):
            return NotImplemented
        return self._cmp_key() > other._cmp_key()

    def __ge__(self, other: object) -> bool:
        if not isinstance(other, SemVer):
            return NotImplemented
        return self._cmp_key() >= other._cmp_key()


def parse_semver(raw: str) -> SemVer | None:
    """Extract the first SemVer tuple from a version or tag string."""
    match = SEMVER_RE.search(raw.strip())
    if not match:
        return None
    major, minor, patch, pre = match.groups()
    return SemVer(int(major), int(minor), int(patch), pre)


@dataclasses.dataclass
class ReleaseInfo:
    version: SemVer
    url: str
    raw_tag: str = ""


@dataclasses.dataclass
class TrackResult:
    """Version check result for one track (e.g., main version or CLI version)."""

    track_name: str
    current_str: str
    current: SemVer | None
    latest_stable: ReleaseInfo | None = None
    latest_beta: ReleaseInfo | None = None
    fallback_url: str = ""
    error: str | None = None

    @property
    def target(self) -> ReleaseInfo | None:
        """Preferred target version (beta if newer than stable, else stable)."""
        if self.latest_beta is not None:
            if self.latest_stable is None or self.latest_beta.version > self.latest_stable.version:
                return self.latest_beta
        return self.latest_stable

    def target_for_mode(self, include_betas: bool) -> ReleaseInfo | None:
        if include_betas:
            return self.target
        return self.latest_stable

    def has_update(self, include_betas: bool = True) -> bool:
        if self.error or self.current is None:
            return False
        chosen = self.target_for_mode(include_betas)
        return chosen is not None and chosen.version > self.current


@dataclasses.dataclass
class ToolSpec:
    key: str
    sync_skill: str
    card_files: tuple[str, ...]
    strategy: str
    source_url: str
    repo: str = ""
    tag_prefixes: tuple[str, ...] = ()
    npm_package: str = ""
    cli_changelog_url: str = ""
    cli_npm_package: str = ""


TOOL_SPECS: dict[str, ToolSpec] = {
    "a2ui": ToolSpec(
        key="a2ui",
        sync_skill="/sync-a2ui-card",
        card_files=("src/a2ui/a2ui-master-card.typ", "src/a2ui/a2ui-card.typ"),
        strategy="manual",
        repo="google/A2UI",
        source_url="https://a2ui.org/specification/v1_0/protocol-specification/",
    ),
    "agy": ToolSpec(
        key="agy",
        sync_skill="/sync-antigravity-card",
        card_files=("src/agy/agy-master-card.typ", "src/agy/agy-ide-card.typ"),
        strategy="markdown",
        source_url="https://antigravity.google/docs/changelog.md",
        cli_changelog_url="https://raw.githubusercontent.com/google-antigravity/antigravity-cli/main/CHANGELOG.md",
    ),
    "claude": ToolSpec(
        key="claude",
        sync_skill="/sync-claude-code-card",
        card_files=("src/claude/claude-code-master-card.typ", "src/claude/claude-code-card.typ"),
        strategy="github_releases",
        repo="anthropics/claude-code",
        source_url="https://github.com/anthropics/claude-code/releases",
        npm_package="@anthropic-ai/claude-code",
        tag_prefixes=("v",),
    ),
    "codex": ToolSpec(
        key="codex",
        sync_skill="/sync-codex-card",
        card_files=("src/codex/codex-master-card.typ", "src/codex/codex-card.typ"),
        strategy="github_releases",
        repo="openai/codex",
        source_url="https://github.com/openai/codex/releases",
        npm_package="@openai/codex",
        tag_prefixes=("rust-v", "v"),
    ),
    "grok-build": ToolSpec(
        key="grok-build",
        sync_skill="/sync-grok-build-card",
        card_files=("src/grok-build/grok-build-master-card.typ", "src/grok-build/grok-build-card.typ"),
        strategy="npm",
        npm_package="@xai-official/grok",
        source_url="https://docs.x.ai/build/overview",
    ),
    "jj": ToolSpec(
        key="jj",
        sync_skill="/sync-jj-card",
        card_files=("src/jj/jj-card.typ",),
        strategy="github_releases",
        repo="jj-vcs/jj",
        source_url="https://github.com/jj-vcs/jj/releases",
        tag_prefixes=("v",),
    ),
    "egm": ToolSpec(
        key="egm",
        sync_skill="/sync-egm-card",
        card_files=("src/egm/egm-card.typ",),
        strategy="github_releases",
        repo="google/elephant-goldfish-model",
        source_url="https://github.com/google/elephant-goldfish-model/releases",
        tag_prefixes=("v",),
    ),
}


@dataclasses.dataclass
class ToolCheckResult:
    key: str
    label: str
    spec: ToolSpec
    main: TrackResult
    cli: TrackResult | None = None

    def has_update(self, include_betas: bool = True) -> bool:
        return self.main.has_update(include_betas) or (
            self.cli is not None and self.cli.has_update(include_betas)
        )

    def has_error(self) -> bool:
        return self.main.error is not None or (
            self.cli is not None and self.cli.error is not None
        )


def http_get(
    url: str,
    headers: dict[str, str] | None = None,
    timeout: int = DEFAULT_TIMEOUT,
) -> str:
    req_headers = {"User-Agent": USER_AGENT}
    if headers:
        req_headers.update(headers)
    req = urllib.request.Request(url, headers=req_headers)
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8", errors="replace")


def parse_github_releases(
    releases: list[dict[str, Any]],
    fallback_url: str,
    tag_prefixes: tuple[str, ...] = (),
) -> tuple[ReleaseInfo | None, ReleaseInfo | None]:
    """Return (latest_stable, latest_beta_if_newer) from GitHub Releases API JSON."""
    stable_candidates: list[ReleaseInfo] = []
    beta_candidates: list[ReleaseInfo] = []

    for rel in releases:
        if rel.get("draft"):
            continue
        tag = str(rel.get("tag_name") or "").strip()
        if not tag:
            continue
        if tag_prefixes and not any(
            tag.startswith(p) and len(tag) > len(p) and tag[len(p)].isdigit()
            for p in tag_prefixes
        ):
            continue
        ver = parse_semver(tag)
        if ver is None:
            continue
        url = str(rel.get("html_url") or fallback_url)
        info = ReleaseInfo(version=ver, url=url, raw_tag=tag)
        if rel.get("prerelease") or ver.is_prerelease:
            beta_candidates.append(info)
        else:
            stable_candidates.append(info)

    latest_stable = max(stable_candidates, key=lambda r: r.version) if stable_candidates else None
    latest_beta = max(beta_candidates, key=lambda r: r.version) if beta_candidates else None
    if latest_beta and latest_stable and latest_beta.version <= latest_stable.version:
        latest_beta = None
    return latest_stable, latest_beta


def parse_npm_metadata(
    data: dict[str, Any],
    package_name: str,
) -> tuple[ReleaseInfo | None, ReleaseInfo | None]:
    """Return (latest_stable, latest_beta_if_newer) from npm registry JSON."""
    pkg_base = f"https://www.npmjs.com/package/{package_name}/v"
    dist_tags: dict[str, str] = data.get("dist-tags") or {}
    versions_map: dict[str, Any] = data.get("versions") or {}

    stable_candidates: list[ReleaseInfo] = []
    beta_candidates: list[ReleaseInfo] = []

    latest_tag_str = dist_tags.get("latest")
    if latest_tag_str:
        v = parse_semver(latest_tag_str)
        if v is not None:
            info = ReleaseInfo(version=v, url=f"{pkg_base}/{latest_tag_str}", raw_tag=latest_tag_str)
            if v.is_prerelease:
                beta_candidates.append(info)
            else:
                stable_candidates.append(info)

    for tag_name, ver_str in dist_tags.items():
        if tag_name == "latest":
            continue
        ver_text = str(ver_str)
        if PLATFORM_SUFFIX_RE.search(ver_text):
            continue
        v = parse_semver(ver_text)
        if v is None:
            continue
        info = ReleaseInfo(version=v, url=f"{pkg_base}/{ver_text}", raw_tag=f"{tag_name}:{ver_text}")
        if v.is_prerelease or tag_name.lower() in {"beta", "next", "alpha", "canary", "rc", "prerelease", "dev"}:
            beta_candidates.append(info)
        else:
            stable_candidates.append(info)

    for ver_str in versions_map.keys():
        ver_text = str(ver_str)
        if PLATFORM_SUFFIX_RE.search(ver_text):
            continue
        v = parse_semver(ver_text)
        if v is None:
            continue
        info = ReleaseInfo(version=v, url=f"{pkg_base}/{ver_text}", raw_tag=ver_text)
        if v.is_prerelease:
            beta_candidates.append(info)
        else:
            stable_candidates.append(info)

    latest_stable = max(stable_candidates, key=lambda r: r.version) if stable_candidates else None
    latest_beta = max(beta_candidates, key=lambda r: r.version) if beta_candidates else None
    if latest_beta and latest_stable and latest_beta.version <= latest_stable.version:
        latest_beta = None
    return latest_stable, latest_beta


def parse_markdown_changelog(
    markdown: str,
    changelog_url: str,
    max_headings: int = 40,
) -> tuple[ReleaseInfo | None, ReleaseInfo | None]:
    """Extract highest stable and beta/prerelease SemVer from Markdown headings."""
    stable_candidates: list[ReleaseInfo] = []
    beta_candidates: list[ReleaseInfo] = []

    for heading in HEADING_RE.findall(markdown)[:max_headings]:
        ver = parse_semver(heading)
        if ver is None:
            continue
        info = ReleaseInfo(version=ver, url=changelog_url, raw_tag=heading.strip())
        if ver.is_prerelease or re.search(r"\b(beta|alpha|rc|preview|canary)\b", heading, re.IGNORECASE):
            beta_candidates.append(info)
        else:
            stable_candidates.append(info)

    latest_stable = max(stable_candidates, key=lambda r: r.version) if stable_candidates else None
    latest_beta = max(beta_candidates, key=lambda r: r.version) if beta_candidates else None
    if latest_beta and latest_stable and latest_beta.version <= latest_stable.version:
        latest_beta = None
    return latest_stable, latest_beta


def fetch_github_track(
    track_name: str,
    current_str: str,
    repo: str,
    fallback_url: str,
    tag_prefixes: tuple[str, ...] = (),
    npm_package: str = "",
    github_token: str | None = None,
) -> TrackResult:
    result = TrackResult(
        track_name=track_name,
        current_str=current_str,
        current=parse_semver(current_str),
        fallback_url=fallback_url,
    )
    headers = {"Accept": "application/vnd.github+json"}
    if github_token:
        headers["Authorization"] = f"Bearer {github_token}"
    api_url = f"https://api.github.com/repos/{repo}/releases?per_page=30"
    try:
        raw = http_get(api_url, headers=headers)
        releases = json.loads(raw)
        if not isinstance(releases, list):
            raise ValueError("Unexpected GitHub API response format")
        stable, beta = parse_github_releases(releases, fallback_url, tag_prefixes=tag_prefixes)
        result.latest_stable = stable
        result.latest_beta = beta
    except Exception as exc:
        result.error = f"GitHub API check failed: {exc}"
        return result

    # Optionally check npm dist-tags for beta/next channels not tagged on GitHub Releases
    if npm_package:
        try:
            npm_raw = http_get(
                f"https://registry.npmjs.org/{npm_package}",
                headers={"Accept": "application/vnd.npm.install-v1+json"},
            )
            npm_stable, npm_beta = parse_npm_metadata(json.loads(npm_raw), npm_package)
            if npm_stable and (result.latest_stable is None or npm_stable.version > result.latest_stable.version):
                result.latest_stable = npm_stable
            if npm_beta and (result.latest_beta is None or npm_beta.version > result.latest_beta.version):
                if result.latest_stable is None or npm_beta.version > result.latest_stable.version:
                    result.latest_beta = npm_beta
        except Exception:
            # Non-fatal secondary check; keep primary GitHub Releases result
            pass

    return result


def fetch_npm_track(
    track_name: str,
    current_str: str,
    package_name: str,
    fallback_url: str,
) -> TrackResult:
    result = TrackResult(
        track_name=track_name,
        current_str=current_str,
        current=parse_semver(current_str),
        fallback_url=fallback_url,
    )
    try:
        raw = http_get(
            f"https://registry.npmjs.org/{package_name}",
            headers={"Accept": "application/vnd.npm.install-v1+json"},
        )
        stable, beta = parse_npm_metadata(json.loads(raw), package_name)
        if stable is None and beta is None:
            result.error = f"No SemVer versions found on npm for {package_name}"
        else:
            result.latest_stable = stable
            result.latest_beta = beta
    except Exception as exc:
        result.error = f"npm registry check failed ({package_name}): {exc}"
    return result


def fetch_markdown_track(
    track_name: str,
    current_str: str,
    changelog_url: str,
) -> TrackResult:
    result = TrackResult(
        track_name=track_name,
        current_str=current_str,
        current=parse_semver(current_str),
        fallback_url=changelog_url,
    )
    try:
        md = http_get(changelog_url, headers={"Accept": "text/markdown, text/plain, */*"})
        stable, beta = parse_markdown_changelog(md, changelog_url)
        if stable is None and beta is None:
            result.error = f"No SemVer headings parsed from {changelog_url}"
        else:
            result.latest_stable = stable
            result.latest_beta = beta
    except Exception as exc:
        result.error = f"Changelog fetch failed ({changelog_url}): {exc}"
    return result


def check_all_tools(
    toml_path: Path,
    github_token: str | None = None,
) -> list[ToolCheckResult]:
    with toml_path.open("rb") as fh:
        config = tomllib.load(fh)

    results: list[ToolCheckResult] = []
    for key, entry in config.items():
        if not isinstance(entry, dict) or "version" not in entry:
            continue
        label = str(entry.get("label", key))
        current_ver = str(entry["version"])
        cli_ver = str(entry.get("cli_version", "")).strip()

        spec = TOOL_SPECS.get(key)
        if spec is None:
            # Unknown tool in tool-versions.toml — degrade gracefully
            spec = ToolSpec(
                key=key,
                sync_skill=f"/sync-{key}-card",
                card_files=(),
                strategy="manual",
                source_url="",
            )
            main_track = TrackResult(
                track_name=label,
                current_str=current_ver,
                current=parse_semver(current_ver),
                error="No automated checker configured for this tool key",
            )
            results.append(ToolCheckResult(key=key, label=label, spec=spec, main=main_track))
            continue

        if spec.strategy == "github_releases":
            main_track = fetch_github_track(
                track_name=label,
                current_str=current_ver,
                repo=spec.repo,
                fallback_url=spec.source_url,
                tag_prefixes=spec.tag_prefixes,
                npm_package=spec.npm_package,
                github_token=github_token,
            )
        elif spec.strategy == "npm":
            main_track = fetch_npm_track(
                track_name=label,
                current_str=current_ver,
                package_name=spec.npm_package,
                fallback_url=spec.source_url,
            )
        elif spec.strategy == "markdown":
            main_track = fetch_markdown_track(
                track_name=label,
                current_str=current_ver,
                changelog_url=spec.source_url,
            )
        else:
            main_track = TrackResult(
                track_name=label,
                current_str=current_ver,
                current=parse_semver(current_ver),
                fallback_url=spec.source_url,
                error="Manual check required",
            )

        cli_track: TrackResult | None = None
        if cli_ver:
            if spec.cli_changelog_url:
                cli_track = fetch_markdown_track(
                    track_name=f"{label} CLI",
                    current_str=cli_ver,
                    changelog_url=spec.cli_changelog_url,
                )
            elif spec.cli_npm_package:
                cli_track = fetch_npm_track(
                    track_name=f"{label} CLI",
                    current_str=cli_ver,
                    package_name=spec.cli_npm_package,
                    fallback_url=spec.source_url,
                )

        results.append(ToolCheckResult(key=key, label=label, spec=spec, main=main_track, cli=cli_track))

    return results


def _fmt_ver(info: ReleaseInfo | None) -> str:
    return f"`v{info.version}`" if info else "—"


def _format_table_row(
    name: str,
    track: TrackResult,
    sync_skill: str,
    include_betas: bool,
) -> str:
    chosen = track.target_for_mode(include_betas)
    if track.error:
        status = "⚠️ Check manually"
        url = track.fallback_url
    elif track.has_update(include_betas):
        is_beta_target = (
            chosen is not None
            and track.latest_beta is not None
            and chosen.version == track.latest_beta.version
        )
        status = "🧪 Beta available" if is_beta_target else "⬆️ Update available"
        url = chosen.url if chosen else track.fallback_url
    else:
        status = "✅ Up to date"
        url = chosen.url if chosen else track.fallback_url

    link = f"[Release]({url})" if url else "—"
    return (
        f"| **{name}** | `v{track.current_str}` | {_fmt_ver(track.latest_stable)} "
        f"| {_fmt_ver(track.latest_beta)} | {status} | {link} | `{sync_skill}` |"
    )


def _build_single_prompt(tool: ToolCheckResult, include_betas: bool) -> str:
    spec = tool.spec
    cards_phrase = ", ".join(spec.card_files) if spec.card_files else f"the {tool.label} cards"

    main_target = tool.main.target_for_mode(include_betas)
    cli_target = tool.cli.target_for_mode(include_betas) if tool.cli else None

    if tool.cli is not None and (tool.main.has_update(include_betas) or tool.cli.has_update(include_betas)):
        from_parts: list[str] = []
        to_parts: list[str] = []
        urls: list[str] = []

        if tool.main.has_update(include_betas) and main_target:
            from_parts.append(f"IDE v{tool.main.current_str}")
            to_parts.append(f"IDE v{main_target.version}")
            urls.append(main_target.url)
        if tool.cli.has_update(include_betas) and cli_target:
            from_parts.append(f"CLI v{tool.cli.current_str}")
            to_parts.append(f"CLI v{cli_target.version}")
            if cli_target.url not in urls:
                urls.append(cli_target.url)

        from_str = " / ".join(from_parts)
        to_str = " / ".join(to_parts)
        url_str = " and ".join(urls)
        return (
            f"{spec.sync_skill} Update the {tool.label} reference cards from {from_str} to {to_str}. "
            f"Review the release notes at {url_str}, update {cards_phrase}, and tool-versions.toml, "
            f"then run make verify and make previews."
        )

    assert main_target is not None
    extra_stable = ""
    if (
        include_betas
        and tool.main.latest_beta is not None
        and main_target.version == tool.main.latest_beta.version
        and tool.main.latest_stable is not None
    ):
        extra_stable = f" (latest stable: v{tool.main.latest_stable.version})"

    extra_docs = ""
    if spec.source_url and not main_target.url.startswith(spec.source_url):
        extra_docs = f" (and {spec.source_url})"

    return (
        f"{spec.sync_skill} Update the {tool.label} reference cards from v{tool.main.current_str} "
        f"to v{main_target.version}{extra_stable}. Review the release notes at {main_target.url}{extra_docs}, "
        f"update {cards_phrase}, and tool-versions.toml, then run make verify and make previews."
    )


def render_markdown_report(
    results: list[ToolCheckResult],
    include_betas: bool = True,
    run_url: str = "",
    checked_at: str | None = None,
) -> str:
    timestamp = checked_at or datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    outdated = [r for r in results if r.has_update(include_betas)]
    errored = [r for r in results if r.has_error()]

    lines: list[str] = [
        "## Upstream Tool Version Check",
        "",
        f"Compared `tool-versions.toml` against upstream **stable** and **beta/prerelease** releases on **{timestamp}**.",
        "",
        "| Tool | Current (FROM) | Latest Stable | Latest Beta | Status | Source | Sync Skill |",
        "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |",
    ]

    for tool in results:
        main_label = f"{tool.label} (IDE)" if tool.cli is not None else tool.label
        lines.append(_format_table_row(main_label, tool.main, tool.spec.sync_skill, include_betas))
        if tool.cli is not None:
            lines.append(_format_table_row(f"{tool.label} (CLI)", tool.cli, tool.spec.sync_skill, include_betas))

    if outdated:
        lines.extend(["", "### Ready-to-Paste Agent Prompts", ""])
        for tool in outdated:
            main_t = tool.main.target_for_mode(include_betas)
            cli_t = tool.cli.target_for_mode(include_betas) if tool.cli else None
            if tool.cli is not None:
                heading_bits: list[str] = []
                if tool.main.has_update(include_betas) and main_t:
                    heading_bits.append(f"IDE `v{tool.main.current_str}` → `v{main_t.version}`")
                if tool.cli.has_update(include_betas) and cli_t:
                    heading_bits.append(f"CLI `v{tool.cli.current_str}` → `v{cli_t.version}`")
                heading_delta = " / ".join(heading_bits)
            else:
                assert main_t is not None
                heading_delta = f"`v{tool.main.current_str}` → `v{main_t.version}`"

            prompt = _build_single_prompt(tool, include_betas)
            lines.extend(
                [
                    f"#### {tool.label} ({heading_delta})",
                    "```text",
                    prompt,
                    "```",
                    "",
                ]
            )

        if len(outdated) >= 2:
            batch_items = [f"- {_build_single_prompt(tool, include_betas)}" for tool in outdated]
            lines.extend(
                [
                    "#### Combined Multi-Tool Prompt",
                    "```text",
                    "Update all outdated reference cards below, then run make verify and make previews:",
                    *batch_items,
                    "```",
                    "",
                ]
            )
    else:
        lines.extend(["", "All tracked tools in `tool-versions.toml` are up to date."])

    if errored:
        lines.extend(["", "### Manual Check Fallbacks", ""])
        for tool in errored:
            if tool.main.error:
                lines.append(
                    f"- **{tool.label}** (`{tool.spec.sync_skill}`): {tool.main.error} "
                    f"— check {tool.main.fallback_url or 'upstream docs'} manually."
                )
            if tool.cli and tool.cli.error:
                lines.append(
                    f"- **{tool.label} CLI** (`{tool.spec.sync_skill}`): {tool.cli.error} "
                    f"— check {tool.cli.fallback_url or 'upstream docs'} manually."
                )

    lines.append("")
    footer = f"*Generated automatically by `scripts/check_tool_versions.py` on {timestamp}.*"
    if run_url:
        footer += f" ([Workflow run]({run_url}))"
    lines.append(footer)
    return "\n".join(lines) + "\n"


def build_json_payload(
    results: list[ToolCheckResult],
    include_betas: bool = True,
) -> dict[str, Any]:
    outdated = [r for r in results if r.has_update(include_betas)]
    today = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d")
    if outdated:
        names = ", ".join(r.label for r in outdated)
        issue_title = f"Upstream tool updates available: {names} ({today})"
    else:
        issue_title = f"Upstream tool version check ({today}) — all up to date"

    def _ser_track(t: TrackResult | None) -> dict[str, Any] | None:
        if t is None:
            return None
        chosen = t.target_for_mode(include_betas)
        return {
            "current": t.current_str,
            "latest_stable": str(t.latest_stable.version) if t.latest_stable else None,
            "latest_stable_url": t.latest_stable.url if t.latest_stable else None,
            "latest_beta": str(t.latest_beta.version) if t.latest_beta else None,
            "latest_beta_url": t.latest_beta.url if t.latest_beta else None,
            "target": str(chosen.version) if chosen else None,
            "target_url": chosen.url if chosen else None,
            "has_update": t.has_update(include_betas),
            "error": t.error,
        }

    return {
        "checked_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "include_betas": include_betas,
        "has_updates": len(outdated) > 0,
        "outdated_count": len(outdated),
        "issue_title": issue_title,
        "tools": [
            {
                "key": r.key,
                "label": r.label,
                "sync_skill": r.spec.sync_skill,
                "has_update": r.has_update(include_betas),
                "main": _ser_track(r.main),
                "cli": _ser_track(r.cli),
            }
            for r in results
        ],
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Compare tool-versions.toml against latest upstream stable and beta releases."
    )
    parser.add_argument(
        "--toml",
        type=Path,
        default=Path("tool-versions.toml"),
        help="Path to tool-versions.toml (default: tool-versions.toml)",
    )
    parser.add_argument(
        "--output-md",
        type=Path,
        default=None,
        help="Write Markdown report to this path (default: print to stdout)",
    )
    parser.add_argument(
        "--output-json",
        type=Path,
        default=None,
        help="Write structured JSON report to this path",
    )
    parser.add_argument(
        "--stable-only",
        action="store_true",
        help="Compare only against stable releases (ignore betas/prereleases)",
    )
    args = parser.parse_args(argv)

    include_betas = not args.stable_only
    github_token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    run_url = ""
    if os.environ.get("GITHUB_SERVER_URL") and os.environ.get("GITHUB_REPOSITORY") and os.environ.get("GITHUB_RUN_ID"):
        run_url = (
            f"{os.environ['GITHUB_SERVER_URL']}/{os.environ['GITHUB_REPOSITORY']}"
            f"/actions/runs/{os.environ['GITHUB_RUN_ID']}"
        )

    results = check_all_tools(args.toml, github_token=github_token)
    report_md = render_markdown_report(results, include_betas=include_betas, run_url=run_url)
    payload = build_json_payload(results, include_betas=include_betas)

    if args.output_md:
        args.output_md.parent.mkdir(parents=True, exist_ok=True)
        args.output_md.write_text(report_md, encoding="utf-8")
    else:
        sys.stdout.write(report_md)

    if args.output_json:
        args.output_json.parent.mkdir(parents=True, exist_ok=True)
        args.output_json.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

---
name: greenfield-ref-card
description: >-
  Create a brand-new printable Typst reference card (1-page desk handout and optional master catalog) for a new tool, CLI, framework, or methodology from scratch. Always asks the user for authoritative websites, official documentation, or local CLI sources before authoring, then applies template.typ, usability-of-cards, and Typst 0.15 best practices, wires Makefile/tool-versions.toml/READMEs, and verifies 1-page, >=6.0pt typography, and >=18pt 4-edge printer margins.
license: MIT
compatibility: Requires Typst 0.15+, GNU Make, and Python 3.9+ (for audit_card_fonts.py).
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Greenfield Reference Card Creation

This skill guides agents end-to-end when authoring a **brand-new printable reference card** in this repository. It composes with [`typst`](../typst/SKILL.md), [`usability-of-cards`](../usability-of-cards/SKILL.md), and the shared layout library [`src/template.typ`](../../../src/template.typ).

For ready-to-adapt starter templates (`handout-doc`, `master-doc`, `src/<slug>/README.md`, `Makefile` / `tool-versions.toml` snippets, and a companion `sync-<slug>-card` skeleton), see [references/scaffolds.md](references/scaffolds.md).

---

## Phase 1: Mandatory Intake Gate (Ask Before Starting)

> [!IMPORTANT]
> **Never draft `.typ` files or invent commands, flags, keybindings, or mental models from stale parametric memory.**
> Before authoring any files, stop and ask the user for authoritative sources and scope if they have not already been provided.

Confirm the following items with the user up front (skip only what the user already stated explicitly):

1. **Authoritative Documentation Sources** *(required)*:
   - Official website(s), CLI/API reference URLs, changelog or GitHub releases URL, and/or local documentation files.
   - If the topic is a local CLI tool, ask whether it is installed so you can cross-check `<tool> --version` and `<tool> --help`.
   - If the user names a topic without URLs, ask them to share their preferred docs/links (or ask them to confirm official URLs you propose) before writing any card content.
2. **Card Tier**:
   - **1-page handout only** (`src/<slug>/<slug>-card.typ`, using `handout-doc`) — best for focused CLIs (`jj`) or methodologies (`egm`).
   - **Two-tier pair** (`src/<slug>/<slug>-card.typ` + `src/<slug>/<slug>-master-card.typ`, using `handout-doc` + `master-doc`) — best for sprawling agent harnesses or IDEs (`agy`, `claude`, `codex`, `grok-build`).
3. **Slug, Display Title & Version Tracking**:
   - Short `kebab-case` slug (e.g., `jj`, `grok-build`), card title, and whether it tracks an upstream release in [`tool-versions.toml`](../../../tool-versions.toml) (plus optional `cli_version` if CLI and app version independently).
4. **Focus & Optional Artifacts**:
   - Any must-have comparison tables (e.g., Git-to-JJ), high-value idioms, or workflows to prioritize.
   - Whether to also scaffold a companion `.agents/skills/sync-<slug>-card/SKILL.md` pre-seeded with the gathered documentation URLs *(recommended for living tools)*.
   - Whether to add the new handout to the top 2×2 preview gallery in [`README.md`](../../../README.md) *(in addition to the Directory Structure and Usage sections)*.

---

## Phase 2: Documentation Audit & Information Architecture

1. **Verify Against Authoritative Sources**:
   - Read the user-provided websites/docs, latest release notes/changelog, and local `<tool> --help` output (if installed).
   - Never recommend deprecated or retired commands/flags except as brief parenthetical migration notes.
2. **Master-First Cataloging** *(two-tier pairs only)*:
   - Populate `src/<slug>/<slug>-master-card.typ` (`master-doc`) comprehensively first so every command, flag, setting, and path is captured.
   - Curate only high-frequency daily-driver items onto the 1-page `src/<slug>/<slug>-card.typ` (`handout-doc`).
3. **Design Sections & Column Layout**:
   - Partition content into 4–8 cohesive `#card("Title")[...]` sections across `#two-col[...][...]`, plus an optional full-width bottom `#arch-card(...)` when summarizing workspace/config architecture.
   - Use clean section titles with **no numeric prefixes** (e.g., `"Core Commands"`, not `"1. Core Commands"`).
   - Choose ergonomic column ordering per [`usability-of-cards`](../usability-of-cards/SKILL.md):
     - **Trigger on Left / Action on Right** for CLI commands, shortcuts, and revsets.
     - **Concept / Role on Left / Contract on Right** for methodologies and architectural models.
   - Reuse [`src/template.typ`](../../../src/template.typ) primitives instead of ad-hoc styling:
     - `ref-table`, `scope-cmd-cols`, `scope-kbd-cols`
     - `kbd("...")`, `keys("...", "...")`
     - `tag-all`, `tag-cli`, `tag-ide`, `tag(...)`, `badge-*`
     - `snippet-card`, `arch-card`, `codeblock`, `subhead`, `note`

---

## Phase 3: Typst Authoring & Print Usability Rules

Load starter skeletons from [references/scaffolds.md](references/scaffolds.md) and enforce these invariants:

1. **Header & Template Separation**:
   - Begin every `.typ` file with the MIT SPDX copyright header and `#import "../template.typ": *`.
   - Never duplicate page frames, footers, or low-level layout rules inside card files.
2. **Version Handling**:
   - **Never hardcode `subtitle:`** in `.typ` files. Pass `tool-key: "<slug>"` to `handout-doc` / `master-doc` so `template.typ` composes [`VERSION`](../../../VERSION) and [`tool-versions.toml`](../../../tool-versions.toml) automatically.
   - Omit `tool-key` only for unversioned concepts/methodologies (like `egm`).
3. **Hard Handout Usability Invariants** (`*-card.typ`):
   - **Page Budget**: Strictly **1 US Letter page** (`paper: "us-letter"`).
   - **Legibility Floor**: **Zero glyphs below `6.0pt`** (`min-font-size: 6.0pt`; typical `font-size: 6.8pt`–`7.4pt`, `raw-size: 6.1pt`–`6.6pt`).
   - **4-Edge Printer Margins**: All four edges $\ge 18.0\text{ pt}$ (`0.25 in`; `handout-doc` defaults to `0.65cm` sides/top, `1.05cm` bottom).
   - **Zero Collisions**: `overlaps: 0` (no horizontal column spillover or vertical descender/ascender overlap).
   - **Readability**: Ragged-right (`justify: false`), top-aligned table cells (`align: top`), monochrome laser contrast (`black` / `luma(20..45)` body text), and bundled fonts only (`Inter`, `Roboto`, `Roboto Mono`, `Google Sans`).
4. **Anti-"Shrink-to-Fit" Remediation**:
   - If the handout overflows onto page 2, **never** shrink fonts below `6.0pt` or shrink margins below `0.60cm`.
   - Instead, rewrite descriptions into concise telegraphic imperative phrases (`*Bold Lead-in*: concise contract`), tune `columns: (...fr)` ratios to eliminate 3-line wraps, or prune esoteric one-off commands.
   - Conversely, if the page has excessive empty space (> 15–20% blank at the bottom), increase `font-size` (up to `7.4pt`), `card-gap` (`6.0pt`–`8.2pt`), or `leading` (`0.35em`–`0.36em`), or add high-value idioms/notes.
5. **Component Contract README**:
   - Create `src/<slug>/README.md` with `Overview`, `Interface`, `Invariants`, `Side Effects`, and `Verification` sections (see [references/scaffolds.md](references/scaffolds.md)).

---

## Phase 4: Repository Wiring Checklist

Update all repository integration points so the new card participates in the standard build, verification, and preview pipelines:

1. **[`tool-versions.toml`](../../../tool-versions.toml)** *(versioned tools)*:
   - Add a `[<slug>]` table with `label`, `version`, optional `cli_version`, and a comment linking to the official releases/changelog URL.
2. **[`Makefile`](../../../Makefile)**:
   - Add `<slug>:<slug>/<slug>-card.typ` to `HANDOUT_SPECS` (alphabetically).
   - If paired, add `<slug>-master:<slug>/<slug>-master-card.typ` to `MASTER_SPECS`.
   - Add `<slug>`, `<slug>-quick` (and `<slug>-master` if paired) to `.PHONY`.
   - Add the group/convenience alias (`<slug>: <slug>-quick` or `<slug>: <slug>-quick <slug>-master`).
   - Add build and `watch-<slug>` entries to the `help` target.
3. **[`src/README.md`](../../../src/README.md)**:
   - Add [`<slug>`](../../../src/README.md) under `Subdirectories & Component Contracts` and include `src/<slug>/*.typ` under `Invariants`.
4. **[`README.md`](../../../README.md)**:
   - Update `System Overview`, `Subdirectories & System Boundaries`, `Directory Structure`, and `Usage` (`make`, CLI compile, and `watch-*` blocks).
   - Update the top 2×2 preview gallery **only** if the user opted in during Phase 1.
5. **Companion Sync Skill** *(if opted in during Phase 1)*:
   - Create `.agents/skills/sync-<slug>-card/SKILL.md` pre-populated with the authoritative URLs, local CLI checks, and key sections from Phases 1–2, and list it under `.agents/skills` in `README.md`.

---

## Phase 5: Build, Automated Audit & Visual QA

Run the full verification loop from the repository root:

```bash
# 1. Compile the new card(s) to pdfs/
make <slug>

# 2. Verify strict bundled-font reproducibility (zero unknown font warnings)
typst compile --root . --font-path assets/fonts --ignore-system-fonts \
  src/<slug>/<slug>-card.typ pdfs/<slug>-card.pdf

# 3. Enforce 1-page count, >= 6.0pt font floor, >= 18.0pt 4-edge margins, and 0 overlaps
make verify

# 4. Inspect verbose per-card font hierarchy, 4-edge margin, and overlap breakdown
make audit

# 5. Generate 100-PPI preview PNG in assets/previews/
make previews
```

### Visual Inspection Gate
After `make previews`, open and visually inspect `assets/previews/<slug>-card.png`:
- Confirm left and right columns end at balanced vertical heights.
- Check for awkward orphan words, 3-line cell wraps, clipped pills, or cramped footer clearance.
- Iterate on `font-size`, `card-gap`, `columns` ratios, or telegraphic phrasing and re-run `make verify && make previews` until clean.

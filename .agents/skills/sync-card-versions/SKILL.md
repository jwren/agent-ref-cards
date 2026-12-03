---
name: sync-card-versions
description: >-
  Set and synchronize the calendar-versioned date tag (vYYYY.MM.DD) as the sole subtitle value across all Typst reference cards (src/*/*-card.typ), verify 1-page handout constraints, and rebuild output PDFs in pdfs/. Use whenever bumping card version dates after content updates, synchronizing versions across all cards, or preparing a fresh PDF release build.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Reference Card Versions (`vYYYY.MM.DD`)

This skill standardizes the `subtitle:` field of every Typst reference card under [`src/*/*-card.typ`](../../../src/) to contain **only** the calendar-versioned date tag (`vYYYY.MM.DD`), verifies 1-page handout integrity, and rebuilds all output PDFs in `pdfs/`.

---

## 1. Version Format & Scope

* **Version Format**: `vYYYY.MM.DD` using zero-padded month and day from the current local date (e.g. `v2026.12.03`), or an explicit date requested by the user.
* **Subtitle Rule (Version Only)**: Each card's `subtitle:` parameter inside `#show: ref-doc.with(...)` must contain **only** the version tag — no additional descriptive text, topic lists, or bullet separators:
  ```typst
  subtitle: "v2026.12.03",
  ```
* **Target Files**: All reference card sources matching `src/*/*-card.typ` (both 1-page handout cards and multi-page master catalog cards). Do **not** hardcode a version date in `src/template.typ`.
* **PDF Metadata Propagation**: Because `ref-doc` in `src/template.typ` embeds `subtitle` inside `#set document(description: ...)`, updating `subtitle:` automatically updates both the visible subtitle and the PDF's embedded `Subject`/`Description` metadata.

---

## 2. Step-by-Step Workflow

### Step 1: Discover All Card Sources & Determine Target Version
1. Determine the target version string (`vYYYY.MM.DD`) from the current local date (`date +v%Y.%m.%d`) unless the user specified a different date.
2. Inspect all existing `subtitle:` lines across the repository:
   ```bash
   grep -n 'subtitle:' src/*/*-card.typ
   ```

### Step 2: Update Card Subtitles
Set `subtitle: "vYYYY.MM.DD",` on every targeted `src/*/*-card.typ` file (all cards by default, or only modified cards if the user asks for a partial bump), stripping any extra prose, topic descriptions, or legacy month-year dates so only the version number appears.

### Step 3: Verify Consistency & Rebuild PDFs
1. Confirm every card source has `subtitle: "vYYYY.MM.DD",` with no extra text:
   ```bash
   grep -n 'subtitle:' src/*/*-card.typ
   ```
2. Rebuild all PDFs into `pdfs/` using the bundled fonts:
   ```bash
   make all
   # Or directly via typst CLI:
   for src in src/*/*-card.typ; do
     name=$(basename "$src" .typ)
     typst compile --root . --font-path assets/fonts "$src" "pdfs/${name}.pdf"
   done
   ```
3. Verify the **1-page constraint** on all handout cards (`agy-ide-card`, `claude-code-card`, `codex-card`, `egm-card`, `jj-card`):
   ```bash
   make verify
   ```
4. *(Recommended after major edits)* Run the font floor (`>= 6.0 pt`) and printer margin (`>= 18.0 pt`) audit:
   ```bash
   python3 .agents/skills/usability-of-cards/scripts/audit_card_fonts.py pdfs/agy-ide-card.pdf --floor 6.0 --min-margin 18.0
   ```

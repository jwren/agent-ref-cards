<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Source Documents & Component Templates (`src`)

## Overview
Root source directory containing all Typst reference card definitions and the core layout/typography component library (`template.typ`). It standardizes typography, card geometry, grid layouts, keyboard shortcut pills, and status badges across all agent reference cards.

## Interface
- [`template.typ`](./template.typ): Shared Typst template library exporting core layout and styling primitives:
  - `handout-doc(title, ...)` / `master-doc(title, ...)`: Preset wrappers over `ref-doc` encapsulating standard 1-page desk handout defaults (`Inter`, `7.0pt`, `0.65cm` margins, `6.0pt` floor, `6.0pt` `card-gap`, `table-zebra: true`, `note-size: 6.4pt`) and dense master catalog defaults (`Roboto`, `5.15pt`, unconstrained, `3.25pt` `card-gap`, `table-inset: (x: 2.0pt, y: 0.75pt)`, `note-size: 4.4pt`).
  - `ref-doc(title, subtitle, author, copyright, license, license-url, project-url, paper, margin, footer-descent, footer-size, font-family, font-size, card-gap, table-zebra, table-inset, note-size, note-spacing, ...)`: Underlying document wrapper enforcing page geometry, PDF document metadata (defaulting `subtitle` to `/VERSION`), print-safe MIT/repository footer, base typography, inter-card/table/note state defaults, and running headers.
  - `card(title, above, below, ...)` / `#card("Title")[body]`: Standard bordered card container accepting positional or named titles with automatic weak `card-gap` vertical spacing (overridable via `above`/`below`).
  - `two-col(left, right, columns, gutter)`: Clean 2-column layout helper replacing raw nested `#grid` calls.
  - `ref-table(columns, headers, inset, align, zebra, ...)`: Styled data grid for commands and shortcuts with auto-bold string headers and preset-driven `inset`/`zebra` defaults.
  - `kbd(k, size)` / `keys(..items, sep)`: Keycap badge and shortcut pair builders that auto-scale without manual size repetition.
  - `snippet-card(title, caption, code)` / `arch-card(title, columns, headers, footer-note, ..cells)`: Reusable lead-in code snippet and full-width bottom architecture card builders.
  - `tag(label, fill, stroke, text-fill, size, weight)` / `tag-cli`, `tag-ide`, `tag-all`: Scope tagging badges.
  - `badge(label, fill, stroke, text-fill, size)` / `badge-running`, `badge-done`, `badge-error`, `badge-killed`: Status indicators.
  - `codeblock(c, size, font)`: Syntax/monospace display box.
  - `subhead(title, ...)` / `note(content, ...)`: Formatted subheaders and annotation callouts.
- Subdirectories & Component Contracts:
  - [`a2ui`](./a2ui/README.md): A2UI (Agent-to-User Interface) v1.0 quick reference handout and master catalog cards.
  - [`agy`](./agy/README.md): Google Antigravity 2.0 IDE quick reference handout and master catalog cards.
  - [`claude`](./claude/README.md): Anthropic Claude Code quick reference handout and master catalog cards.
  - [`codex`](./codex/README.md): OpenAI Codex CLI quick reference handout and master catalog cards.
  - [`egm`](./egm/README.md): Elephant-Goldfish Model (EGM) quick reference handout card.
  - [`grok-build`](./grok-build/README.md): Grok Build (CLI/TUI & Desktop IDE) quick reference handout and master catalog cards.
  - [`jj`](./jj/README.md): Jujutsu (jj) distributed version control quick reference handout card.

## Invariants
- **Separation of Style & Content**: Document files (`a2ui/*.typ`, `agy/*.typ`, `claude/*.typ`, `codex/*.typ`, `egm/*.typ`, `grok-build/*.typ`, `jj/*.typ`) consume `template.typ` primitives rather than defining ad-hoc page frames or low-level layout rules.
- **Minimum Usability Floor**: `template.typ` primitives enforce a strict minimum legible text floor ($\ge 6.0\text{ pt}$ for annotations/tags/badges, typically $7.0\text{ pt}$ to $7.6\text{ pt}$ for table content).
- **Consistent Page Geometry**: All handout cards target `us-letter` with physical print-safe margins ($\ge 0.60\text{ cm}$).

## Side Effects
- When referenced by Typst during compilation, defines layout and styling for generated PDF documents in `pdfs/`. Has no runtime disk mutation or network side effects.

## Verification
- Run: `make verify`
- Run: `make all`

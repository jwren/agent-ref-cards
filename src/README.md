# Source Documents & Component Templates (`src`)

## Overview
Root source directory containing all Typst reference card definitions and the core layout/typography component library (`template.typ`). It standardizes typography, card geometry, grid layouts, keyboard shortcut pills, and status badges across all agent reference cards.

## Interface
- [`template.typ`](./template.typ): Shared Typst template library exporting core layout and styling primitives:
  - `ref-doc(title, subtitle, paper, margin, font-family, font-size, ...)`: Document wrapper enforcing page geometry, base typography, and running headers.
  - `card(title, border-color, brand-color, inset, title-size, title-spacing, body)`: Standard bordered card container.
  - `ref-table(columns, headers, inset, align, brand-color, border-color, ...)`: Styled data grid for commands, shortcuts, and descriptions.
  - `kbd(k, size)`: Keycap badge enforcing a visual legibility floor for keyboard shortcuts.
  - `tag(label, fill, stroke, text-fill, size, weight)` / `tag-cli`, `tag-ide`, `tag-all`: Scope tagging badges.
  - `badge(label, fill, stroke, text-fill, size)` / `badge-running`, `badge-done`, `badge-error`, `badge-killed`: Status indicators.
  - `codeblock(c, size, font)`: Syntax/monospace display box.
  - `subhead(title, ...)` / `note(content, ...)`: Formatted subheaders and annotation callouts.
- Subdirectories & Component Contracts:
  - [`agy`](./agy/README.md): Google Antigravity 2.0 IDE quick reference handout and master catalog cards.
  - [`claude`](./claude/README.md): Anthropic Claude Code quick reference handout and master catalog cards.
  - [`codex`](./codex/README.md): OpenAI Codex CLI quick reference handout and master catalog cards.
  - [`egm`](./egm/README.md): Elephant-Goldfish Model (EGM) quick reference handout card.
  - [`jj`](./jj/README.md): Jujutsu (jj) distributed version control quick reference handout card.

## Invariants
- **Separation of Style & Content**: Document files (`agy/*.typ`, `claude/*.typ`, `codex/*.typ`, `egm/*.typ`, `jj/*.typ`) consume `template.typ` primitives rather than defining ad-hoc page frames or low-level layout rules.
- **Minimum Usability Floor**: `template.typ` primitives enforce a strict minimum legible text floor ($\ge 6.0\text{ pt}$ for annotations/tags/badges, typically $7.0\text{ pt}$ to $7.6\text{ pt}$ for table content).
- **Consistent Page Geometry**: All handout cards target `us-letter` with physical print-safe margins ($\ge 0.60\text{ cm}$).

## Side Effects
- When referenced by Typst during compilation, defines layout and styling for generated PDF documents in `pdfs/`. Has no runtime disk mutation or network side effects.

## Verification
- Run: `make verify`
- Run: `make all`

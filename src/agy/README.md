<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Google Antigravity Reference Cards (`src/agy`)

## Overview
Source Typst documents defining the Google Antigravity 2.0 reference cards. This component maintains both the curated 1-page quick reference handout card for the Antigravity IDE and the exhaustive master catalog card covering CLI and IDE capabilities.

## Interface
- [`agy-ide-card.typ`](./agy-ide-card.typ): Curated 1-page handout quick reference card targeting the Google Antigravity IDE 2.0 interface, keybindings, slash commands, execution policies, and context mentions.
- [`agy-master-card.typ`](./agy-master-card.typ): Comprehensive master catalog card documenting all Google Antigravity 2.0 CLI and IDE commands, flags, configuration hierarchies, hooks, and MCP integrations.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `agy-ide-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `agy-ide-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.0\text{ pt}$ / $7.6\text{ pt}$) to preserve physical readability.
- **Master Card Completeness**: `agy-master-card.typ` acts as the unconstrained living knowledge base; newly discovered Antigravity CLI flags, slash commands, or settings must be cataloged here.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/agy-ide-card.pdf`
  - `pdfs/agy-master-card.pdf`

## Verification
- Run: `make agy`
- Run: `make verify`

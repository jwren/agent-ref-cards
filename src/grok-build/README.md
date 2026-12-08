<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Grok Build Reference Cards (`src/grok-build`)

## Overview
Source Typst documents defining reference cards for **Grok Build** (formerly Cursor, now SpaceX / xAI), covering both the `grok` CLI/TUI and the Grok Build Desktop app/IDE. This component provides both a curated 1-page physical quick reference handout card and a comprehensive master catalog card.

## Interface
- [`grok-build-card.typ`](./grok-build-card.typ): Curated 1-page handout quick reference card covering essential Grok Build slash commands (`all`/`cli`/`ide` scope tags), keybindings & input modes, execution modes & trust, CLI subcommands, rules, skills, hooks, and workspace architecture.
- [`grok-build-master-card.typ`](./grok-build-master-card.typ): Comprehensive master catalog card documenting all Grok Build CLI/TUI and Desktop IDE slash commands, flags, configuration hierarchies, hooks, MCP servers, and compatibility layers.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `grok-build-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `grok-build-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.0\text{ pt}$ / $7.6\text{ pt}$) to preserve physical readability.
- **Master Card Completeness**: `grok-build-master-card.typ` serves as the unconstrained living knowledge base; all official Grok Build flags, settings, and commands must be cataloged here.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/grok-build-card.pdf`
  - `pdfs/grok-build-master-card.pdf`

## Verification
- Run: `make grok-build`
- Run: `make verify`

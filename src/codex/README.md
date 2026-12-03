<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# OpenAI Codex Reference Cards (`src/codex`)

## Overview
Source Typst documents defining reference cards for the OpenAI Codex CLI. This component provides both a curated 1-page physical quick reference handout card and a comprehensive master catalog card detailing all CLI options, sandboxing modes, approval workflows, and configuration options.

## Interface
- [`codex-card.typ`](./codex-card.typ): Curated 1-page handout quick reference card covering essential OpenAI Codex slash commands, terminal keybindings, sandbox policies, `AGENTS.md` context files, and core workflows.
- [`codex-master-card.typ`](./codex-master-card.typ): Comprehensive master catalog card documenting all OpenAI Codex CLI commands, flags, configuration hierarchies, sandboxing levels, and approval settings.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `codex-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `codex-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.0\text{ pt}$ / $7.6\text{ pt}$) to preserve physical readability.
- **Master Card Completeness**: `codex-master-card.typ` serves as the unconstrained living knowledge base; all official Codex flags, settings, and commands must be cataloged here.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/codex-card.pdf`
  - `pdfs/codex-master-card.pdf`

## Verification
- Run: `make codex`
- Run: `make verify`

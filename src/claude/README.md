<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Anthropic Claude Code Reference Cards (`src/claude`)

## Overview
Source Typst documents defining reference cards for Anthropic Claude Code. This component provides both a curated 1-page physical quick reference handout card and a comprehensive master catalog card detailing all CLI options, hooks, permissions, and configuration structures.

## Interface
- [`claude-code-card.typ`](./claude-code-card.typ): Curated 1-page handout quick reference card covering essential Claude Code slash commands, terminal keybindings, permission policies, context files, and core workflows.
- [`claude-code-master-card.typ`](./claude-code-master-card.typ): Comprehensive master catalog card documenting all Anthropic Claude Code CLI commands, flags, configuration hierarchies, hooks, and tool permissions.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `claude-code-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `claude-code-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.0\text{ pt}$ / $7.6\text{ pt}$) to preserve physical readability.
- **Master Card Completeness**: `claude-code-master-card.typ` serves as the unconstrained living knowledge base; all official Claude Code flags, settings, and commands must be cataloged here.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/claude-code-card.pdf`
  - `pdfs/claude-code-master-card.pdf`

## Verification
- Run: `make claude`
- Run: `make verify`

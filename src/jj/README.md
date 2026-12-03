<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Jujutsu Reference Cards (`src/jj`)

## Overview
Source Typst documents defining reference cards for Jujutsu (`jj`), the Git-compatible distributed version control system.

## Interface
- [`jj-card.typ`](./jj-card.typ): Curated 1-page quick reference handout card covering Jujutsu architectural mental models, daily driver commands (`jj restore`), revision selectors (`@`, `@-`, `trunk()`), Git-to-JJ translation matrix, repository colocation (`jj git init --colocate`), bookmarks, remote operations, and operation log recovery.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `jj-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `jj-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.5\text{ pt}$, headers at $8.8\text{ pt}$) to preserve physical readability.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/jj-card.pdf`

## Verification
- Run: `make jj`
- Run: `make verify`

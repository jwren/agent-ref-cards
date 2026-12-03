<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Elephant-Goldfish Model Reference Cards (`src/egm`)

## Overview
Source Typst documents defining reference cards for the Elephant-Goldfish Model (EGM) methodology for Spec-Driven Development (SDD) with autonomous AI coding agents.

## Interface
- [`egm-card.typ`](./egm-card.typ): Curated 1-page handout quick reference card covering EGM architectural metaphors (Elephant, Goldfish, Human), the 7 workflow skills, Goldfish reviewer personas, operational invariants, and document evaluation standards.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `egm-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `egm-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.5\text{ pt}$, headers at $8.8\text{ pt}$) to preserve physical readability.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/egm-card.pdf`

## Verification
- Run: `make egm`
- Run: `make verify`

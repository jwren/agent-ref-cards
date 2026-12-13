<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# A2UI Reference Cards (`src/a2ui`)

## Overview
Source Typst documents defining reference cards for **A2UI (Agent-to-User Interface)**, the open-source declarative JSON streaming protocol for agent-generated native user interfaces ([a2ui.org](https://a2ui.org/), [google/A2UI](https://github.com/google/A2UI)). This component provides both a curated 1-page physical quick reference handout card and a comprehensive master catalog card targeting A2UI v1.0.

## Interface
- [`a2ui-card.typ`](./a2ui-card.typ): Curated 1-page handout quick reference card covering wire envelopes, agent-to-renderer lifecycle messages, `@`-prefixed data bindings & metadata, bidirectional RPCs, the Basic & Custom Catalog contract (`basic_catalog.json`), MCP/A2A/AG-UI transports, official Renderer SDKs, and version lineage.
- [`a2ui-master-card.typ`](./a2ui-master-card.typ): Comprehensive master catalog card documenting the full A2UI v1.0 protocol schema, built-in catalog functions, multi-catalog mixing, transport bindings, SDK targets, and v0.8 → v0.9/v0.9.1 → v1.0 migration deltas.
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `a2ui-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `a2ui-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ (tables at $7.0\text{ pt}$) to preserve physical desk readability.
- **Master Card Completeness**: `a2ui-master-card.typ` serves as the unconstrained living knowledge base; newly specified A2UI messages, catalog primitives, functions, transports, and SDKs must be cataloged here first.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Roboto, Roboto Mono, Inter, Open Sans, Google Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/a2ui-card.pdf`
  - `pdfs/a2ui-master-card.pdf`

## Verification
- Run: `make a2ui`
- Run: `make verify`

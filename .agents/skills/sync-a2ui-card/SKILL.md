---
name: sync-a2ui-card
description: >-
  Audit, update, and synchronize the A2UI (Agent-to-User Interface) reference cards (src/a2ui/a2ui-card.typ and src/a2ui/a2ui-master-card.typ) against the official A2UI v1.0 specification (a2ui.org), Basic Catalog (basic_catalog.json), MCP/A2A/AG-UI transport bindings, official Renderer SDKs, and google/A2UI releases. Use whenever verifying A2UI wire messages, @-prefixed keys, catalog components/functions, SDK packages, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync A2UI Reference Cards

This skill guides agents in auditing, validating, and updating the **A2UI (Agent-to-User Interface)** reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/a2ui/a2ui-card.typ`](../../../src/a2ui/a2ui-card.typ) — curated high-frequency desk reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/a2ui/a2ui-master-card.typ`](../../../src/a2ui/a2ui-master-card.typ) — comprehensive living catalog; newly released protocol messages, catalog primitives, functions, transports, and SDKs belong here first.

---

## 1. Authoritative Documentation Sources

Cross-check all protocol details against the official A2UI specifications and repository:

* **A2UI Home & Concepts**:
  `https://a2ui.org/`
  `https://a2ui.org/concepts/catalogs/`
  `https://a2ui.org/docs/concepts/messages/`
* **A2UI v1.0 Protocol Specification**:
  `https://a2ui.org/specification/v1_0/protocol-specification/`
* **MCP Transport Binding**:
  `https://a2ui.org/docs/mcp/overview/`
* **Official GitHub Repository**:
  `https://github.com/google/A2UI`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Protocol & Catalog Specifications
Use web search against the official URLs above to verify:

* **Wire Envelopes & Lifecycle Messages**:
  `agent_to_renderer`, `renderer_to_agent`, `createSurface` (including single-message instantiation with inline `components` and `dataModel`), `updateComponents`, `updateDataModel`, `deleteSurface`, flat adjacency-list model anchored at `"id": "root"`.
* **Data Binding, Expressions & `@`-Prefixed Envelope Keys**:
  `@path`, `@call`, `${expr}` (`formatString`), `@catalogId` (mixable multi-catalog overrides), `@accessibility`, `@metadata`, `@checks` (`{condition, message}`).
* **Events & Bidirectional Function RPCs**:
  `action`, `error`, `callRendererFunction` / `rendererFunctionResponse`, `callAgentFunction` / `agentFunctionResponse`, plus security flags (`allowedCallers`, `requiresUserActivation`).
* **Catalog Contract & Basic Catalog (`basic_catalog.json`)**:
  * 3-part contract: Components, Functions, Prompt Instructions.
  * Layout & Structure (7): `Row`, `Column`, `List`, `Card`, `Tabs`, `Modal`, `Divider`.
  * Content & Media (5): `Text`, `Image`, `Icon`, `Video`, `AudioPlayer`.
  * Inputs & Actions (6): `Button`, `TextField`, `CheckBox`, `ChoicePicker`, `Slider`, `DateTimeInput`.
  * Built-in functions: `formatString`, `formatNumber`, `formatCurrency`, `formatDate`, `pluralize`, `required`, `regex`, `length`, `numeric`, `email`, `and`, `or`, `not`, `openUrl`.
* **Transports & Ecosystem**:
  MCP (`a2ui://`, `application/a2ui+json`, `_meta["org.a2ui/ui"]`, `@a2ui/catalog-mcp`), A2A (`a2uiClientCapabilities` / `a2uiRendererCapabilities`, `supportedCatalogIds`), AG-UI, SSE/WebSockets.
* **Official Renderer SDKs & Version Lineage**:
  `@a2ui/web_core`, `@a2ui/lit`, `@a2ui/react`, `@a2ui/angular`, `a2ui_flutter`, SwiftUI, Jetpack Compose; version lineage (v1.0 current stable vs. v0.9/v0.9.1 vs. legacy v0.8).

### Step 2: Content Synchronization Rules
* **Master-First Cataloging**: Add new protocol messages, catalog components/functions, transports, or SDKs to `a2ui-master-card.typ` first, then curate high-frequency updates into `a2ui-card.typ`.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[a2ui]` in [`tool-versions.toml`](../../../tool-versions.toml) when the A2UI spec version advances.
* **Template Presets**: Keep `handout-doc` on `a2ui-card.typ` and `master-doc` on `a2ui-master-card.typ`.

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `a2ui-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`** and **all 4 margins $\ge 18.0\text{ pt}$**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile both A2UI cards (1-page handout & master catalog)
make a2ui

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if a2ui-card.typ changed
make previews
```

---
name: sync-a2ui-card
description: >-
  Audit, update, and synchronize the A2UI (Agent-to-User Interface) reference cards (src/a2ui/a2ui-card.typ and src/a2ui/a2ui-master-card.typ) against the official A2UI v1.0 JSON schemas (agent_to_renderer.json, renderer_to_agent.json, common_types.json, renderer_capabilities.json), v1 catalogs (basic, mcp, foundation, vegachart), A2UI CLI, official Agent & Renderer SDKs, and google/A2UI releases. Use whenever verifying A2UI wire messages, @-prefixed keys, catalog components/functions, CLI commands, SDK imports, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync A2UI Reference Cards

This skill guides agents in auditing, validating, and updating the **A2UI (Agent-to-User Interface)** reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/a2ui/a2ui-card.typ`](../../../src/a2ui/a2ui-card.typ) — curated high-frequency desk reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/a2ui/a2ui-master-card.typ`](../../../src/a2ui/a2ui-master-card.typ) — comprehensive living catalog; newly released protocol messages, catalog primitives, functions, CLI commands, transports, and SDKs belong here first.

---

## 1. Authoritative Documentation Sources

Cross-check all protocol details directly against the canonical schemas and official repository:

* **Official Repository** *(Apache-2.0)*:
  `https://github.com/google/A2UI` (also `https://github.com/a2ui-project/a2ui`)
  * Protocol v1.0 JSON Schemas: `specification/v1_0/json/` (`agent_to_renderer.json`, `renderer_to_agent.json`, `common_types.json`, `catalog_definition.json`, `renderer_capabilities.json`, `agent_capabilities.json`)
  * Protocol Docs: `specification/v1_0/docs/` (`a2ui_protocol.md`, `evolution_guide.md`, `a2ui_custom_functions.md`)
  * Official Catalogs: `catalogs/` (`basic/v1/catalog.json`, `mcp/v1/catalog.json`, `foundation/v1/catalog.json`, `vegachart/v1/catalog.json`)
  * A2UI CLI: `dart/a2ui_cli/README.md` (`a2ui codegen`, `a2ui lint`)
  * Upstream Coding-Agent Skill: `skills/a2ui/SKILL.md`
* **A2UI Website & LLM Index**:
  * `https://a2ui.org/` and `https://a2ui.org/llms.txt`
  * `https://a2ui.org/specification/v1.0-a2ui/`
  * `https://a2ui.org/concepts/sdks/`
  * Interactive playgrounds: A2UI Composer (`https://a2ui-project.github.io/composer/`) & A2UI Theater (`https://a2ui-composer.ag-ui.com/theater`)

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Protocol, Catalogs, CLI & SDKs
Inspect the canonical JSON schemas and `skills/a2ui/SKILL.md` in `google/A2UI` to verify:

* **Wire Envelopes & Lifecycle Messages (`agent_to_renderer.json`)**:
  All v1.0 messages carry `"version": "1.0"` and one message key: `createSurface` (required `surfaceId`; optional `catalogId`, `sendDataModel`, inline `components`, `dataModel`, `metadata`), `updateComponents`, `updateDataModel` (`path` JSON Pointer; `value: null` deletes key), `deleteSurface`, `callRendererFunction` (`functionCallId`, `callFunction`, optional `surfaceId`), `agentFunctionResponse` (`functionCallId`, `value` | `error`). Flat adjacency list anchored at `"id": "root"` inside implicit `Surface` container.
* **Renderer-to-Agent Events & RPCs (`renderer_to_agent.json`)**:
  `action` (`name`, optional `userMessage`, `surfaceId`, `sourceComponentId`, optional `catalogId`, `timestamp`, `context`, optional `metadata`), `error` (`VALIDATION_FAILED`, `UNALLOWED_PARENT`, `UNALLOWED_CHILD`, or generic), `callAgentFunction` (`surfaceId`, `functionCallId`, `callFunction`), `rendererFunctionResponse` (`functionCallId`, `value` | `error`); security policies `allowedCallers`, `requiresUserActivation`.
* **Data Binding, Expressions & `@`-Prefixed Envelope Keys (`common_types.json`)**:
  `@path` (JSON Pointer), `@call` (catalog function or reserved `@index` system function with optional `offset`), `${expr}` (`formatString`), `@catalogId` (multi-catalog override), `@accessibility` (`label`, `description`, `live`: `off`|`polite`|`assertive`, `hidden`), `@metadata` (`{extensions}` UAX #31 keys, `a2ui_*` reserved), `@checks` (`{condition, message?}`), `ChildList` (static ID array or `{componentId, path}` template).
* **Official Catalogs (`catalogs/*/v1/catalog.json`)**:
  * **Basic v1** (`https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json`) — 18 widgets: Layout (7): `Row`, `Column`, `List`, `Card`, `Tabs`, `Modal`, `Divider`; Media (5): `Text`, `Image`, `Icon`, `Video`, `AudioPlayer`; Inputs (6): `Button`, `TextField`, `CheckBox`, `ChoicePicker`, `Slider`, `DateTimeInput`; 14 functions: `formatString`, `formatNumber`, `formatCurrency`, `formatDate`, `pluralize`, `required`, `regex`, `length`, `numeric`, `email`, `and`, `or`, `not`, `openUrl`.
  * **MCP v1** (`@a2ui/catalog-mcp`): `McpApp` + `callMcpTool`, `transformData`, `updateDataModel`, `split`, `regexCapture`.
  * **Foundation v1** (alpha, 26 widgets, 31 functions) & **VegaChart v1** (`VegaChart`).
* **Transports, CLI & SDK Ecosystem**:
  * MCP (`a2ui://`, `application/a2ui+json`, `_meta["org.a2ui/ui"]`), A2A (`a2uiRendererCapabilities` under `"1.0": {supportedCatalogIds, inlineCatalogs}`), AG-UI, SSE/WebSockets.
  * **A2UI CLI** (`dart/a2ui_cli`, `cli-v*` releases): `a2ui codegen --catalog <json> --out <dir>` and `a2ui lint --catalog <json> [--fatal-warnings]`.
  * **Renderer SDKs & v1.0 Basic Catalog Imports**: `@a2ui/web_core` (`@a2ui/web_core/catalogs/basic/v1` for React/Lit), `@a2ui/react`, `@a2ui/lit`, `@a2ui/angular` (`BasicCatalog` from `@a2ui/angular`), `@a2ui/markdown-it`; Dart/Flutter `a2ui_core` + `a2ui_flutter` *(replaces discontinued `genui`)*; Swift `A2UISwiftCore` + `A2UISwiftUI`; Jetpack Compose (alpha).
  * **Agent SDKs**: Python (`a2ui-core`, `a2ui-agent-sdk`, `a2ui-a2a`, `a2ui-adk`), TypeScript (`@a2ui/agent`), Dart (`a2ui_agent`).
  * Version lineage: v1.0 current stable vs. v0.9/v0.9.1 vs. deprecated v0.8.

### Step 2: Content & Template Rules
* **Master-First Cataloging**: Add new protocol messages, catalog components/functions, CLI commands, transports, or SDKs to `a2ui-master-card.typ` first, then curate high-frequency developer lookups into `a2ui-card.typ`.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[a2ui]` in [`tool-versions.toml`](../../../tool-versions.toml) when the A2UI spec version advances.
* **Template Presets & Fonts**: Keep `handout-doc` on `a2ui-card.typ` (with Apache-2.0 attribution footer for `a2ui.org` / Google LLC) and `master-doc` on `a2ui-master-card.typ`. Use only bundled/embedded fonts (`assets/fonts` + `DejaVu Sans Mono`) so `--ignore-system-fonts` compiles with zero warnings.

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `a2ui-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`**, **all 4 margins $\ge 18.0\text{ pt}$**, and **zero text overlaps**.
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

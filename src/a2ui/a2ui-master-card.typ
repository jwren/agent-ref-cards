// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(
  title: "A2UI Reference Card",
  tool-key: "a2ui",
  raw-size: 4.85pt,
)

#two-col[
  #dense-card("Architecture, Invariants & Wire Envelopes")[
    #ref-table(
      columns: (1.18fr, 2.82fr),
      headers: ("Concept / Envelope", "Protocol Contract & Architectural Role"),
      [`agent_to_renderer`], [Outbound wire envelope from Agent/LLM to client Renderer carrying surface lifecycle, layout, data, and renderer RPC messages.],
      [`renderer_to_agent`], [Inbound wire envelope from client Renderer to Agent carrying user `action` events, `error` reports, and agent RPC / response payloads.],
      [*Flat Adjacency List*], [Components are streamed as a flat array of objects referencing children by `id` (never deeply nested JSON trees), enabling progressive streaming and partial updates.],
      [*Root Component*], [Every surface tree anchors at a component node with `"id": "root"` mounted beneath the protocol-level `Surface` container.],
      [*Strict Separation*], [Decouples UI structure (`components`), reactive state (`dataModel`), and functional execution (`@call` / RPCs) so data updates never rebuild layout trees.],
      [*Zero Arbitrary Code*], [Agents send declarative JSON referencing pre-approved catalog schemas; client renders native widgets with zero raw HTML/JS execution or iframes.],
      [*Renderer Theming*], [v1.0 drops protocol `theme` payloads on `createSurface`; visual styling, typography, and tokens live natively inside the host application.]
    )
  ]


  #dense-card("Agent-to-Renderer Lifecycle Messages (v1.0)")[
    #ref-table(
      columns: (1.26fr, 2.74fr),
      headers: ("Message Type", "Schema Fields & Runtime Behavior"),
      [`createSurface`], [Initialize a new UI surface (`surfaceId` required; optional default `catalogId`, `sendDataModel`, `metadata`). *v1.0 single-message*: may embed `components` & `dataModel` inline.],
      [`updateComponents`], [Upsert component definitions in `surfaceId` via flat `components: [...]` adjacency list; supports incremental streaming and partial node updates.],
      [`updateDataModel`], [Patch or replace state in `surfaceId` (`path` JSON Pointer, `value` required; set `value: null` to delete key); updates bound widgets without re-layout.],
      [`deleteSurface`], [Tear down `surfaceId` and release its component tree, local state, and active data bindings (no-op if unknown).],
      [`callRendererFunction`], [Request client Renderer to run a local function (`functionCallId`, `callFunction` with `catalogId`, optional `surfaceId`); settled by `rendererFunctionResponse`.],
      [`agentFunctionResponse`], [Return the result or error (`functionCallId`, `value` (`null` for `void`) or `error: {code, message}`) for a prior `callAgentFunction` RPC.]
    )
    #note[*Wire Format*: Every v1.0 message carries `"version": "1.0"` and exactly one message-type key. `surfaceId` must be unique among active surfaces.]
  ]


  #dense-card("Renderer-to-Agent Events & Bidirectional RPCs")[
    #ref-table(
      columns: (1.36fr, 2.64fr),
      headers: ("Message / Field", "Direction, Payload & Execution Semantics"),
      [`action`], [User interaction event (`name`, optional `userMessage`, `surfaceId`, `sourceComponentId`, optional `catalogId`, `timestamp`, resolved `context`, optional `metadata`).],
      [`error`], [Structured diagnostic: validation codes (`VALIDATION_FAILED`, `UNALLOWED_PARENT`, `UNALLOWED_CHILD` + `surfaceId`, `path`, `message`) or generic (`code`, `message`, `surfaceId` or `functionCallId`).],
      [`callAgentFunction`], [Renderer-to-Agent RPC (`surfaceId`, `functionCallId`, `callFunction` with non-`@` `@call` & `catalogId`) when a catalog function runs server-side.],
      [`rendererFunctionResponse`], [Renderer reply (`functionCallId`, `value` (`null` for `void`) or `error: {code, message}`) settling a prior `callRendererFunction` request.],
      [`allowedCallers`], [Catalog security policy (`"rendererOnly"`, `"agentOnly"`, `"both"`) constraining which side may invoke a function.],
      [`requiresUserActivation`], [Boolean guard requiring an authentic user gesture (e.g., button click) before executing sensitive side effects such as `openUrl`.]
    )
  ]


  #dense-card([Data Binding, Expressions & `@`-Prefixed Keys (v1.0)])[
    #ref-table(
      columns: (1.02fr, 2.98fr),
      headers: ("Key / Syntax", "Scope & Dynamic Resolution Behavior"),
      [`@path`], [JSON Pointer reference into the surface data model (e.g., `{"@path": "/user/email"}`). Supports one-way display reads and two-way input bindings.],
      [`@call`], [Invoke a catalog function (`{"@call": "formatCurrency", "args": {...}}`, optional `catalogId`) or reserved system fn `{"@call": "@index", "args": {"offset": 0}}` inside template lists.],
      [`${expr}`], [Interpolation syntax evaluated by `formatString` to combine literal text, `/path` references, and nested function calls (no raw binary `+` operator).],
      [`@catalogId`], [Per-component catalog URI override enabling components from multiple catalogs to be mixed freely on a single surface.],
      [`@accessibility`], [Semantic accessibility attributes (`label`, `description`, `live`: `"off"`|` "polite"`|`"assertive"`, `hidden`) bound to native screen-reader primitives.],
      [`@metadata`], [Component-level vendor extension bag (`{"extensions": {...}}`, UAX #31 identifier keys; `a2ui_*` prefix reserved for official extensions).],
      [`@checks`], [Validation rule array (`[{"condition": <@path | @call>, "message"?: "..."}]`) evaluated client-side on `Checkable` input components.]
    )
  ]


  #dense-card("Minimal v1.0 Single-Message Surface & MCP Action")[
    #codeblock("{
  \"version\": \"1.0\",
  \"createSurface\": {
    \"surfaceId\": \"booking-1\",
    \"catalogId\": \"https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json\",
    \"dataModel\": { \"user\": { \"name\": \"Ada\", \"email\": \"\" } },
    \"components\": [
      { \"id\": \"root\", \"component\": \"Column\", \"children\": [\"hdr\", \"email\", \"go\"] },
      { \"id\": \"hdr\", \"component\": \"Text\",
        \"text\": { \"@call\": \"formatString\", \"args\": { \"value\": \"Hi ${/user/name}\" } } },
      { \"id\": \"email\", \"component\": \"TextField\", \"value\": { \"@path\": \"/user/email\" },
        \"@checks\": [{ \"condition\": { \"@call\": \"email\", \"args\": { \"value\": { \"@path\": \"/user/email\" } } },
                        \"message\": \"Enter a valid email\" }] },
      { \"id\": \"go\", \"component\": \"Button\", \"child\": \"go-lbl\",
        \"action\": { \"event\": { \"name\": \"confirm\", \"context\": { \"email\": { \"@path\": \"/user/email\" } } } } },
      { \"id\": \"go-lbl\", \"component\": \"Text\", \"text\": \"Confirm\" }
    ]
  }
}", size: 4.35pt)
  ]
][
  #dense-card([Catalog Architecture (`catalog.json` & Multi-Catalog Mixing)])[
    #ref-table(
      columns: (1.06fr, 2.94fr),
      headers: ("Catalog Concept", "Contract Definition & Negotiation Flow"),
      [*3-Part Contract*], [Every catalog defines: (1) *Components* (JSON Schema + allowed children/props), (2) *Functions* (typed args, return, caller policy), (3) *Prompt Instructions* (Markdown injected into LLM system prompt).],
      [*Basic Catalog*], [Official reference catalog (`catalogs/basic/v1/catalog.json`, `$id`: `https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json`) with 18 widgets + 14 functions.],
      [*Other Official*], [`mcp/v1` (`McpApp` + 5 fns), `foundation/v1` (alpha, 26 widgets, 31 fns), `vegachart/v1` (`VegaChart`), `minimal/v0_9`.],
      [*Custom & Mix*], [Domain schemas (e.g., `FlightStatusCard`) under a unique `catalogId`; mix catalogs on one surface via per-node `@catalogId`.],
      [*Negotiation*], [Renderers advertise `a2uiRendererCapabilities` under `"1.0": {"supportedCatalogIds": [...], "inlineCatalogs": [...]}`.]
    )
  ]


  #dense-card([Basic Catalog Components (`basic_catalog.json` — 18 Primitives)])[
    #ref-table(
      columns: (0.82fr, 1.30fr, 1.88fr),
      headers: ("Category", "Components", "Key Capabilities & Usage"),
      [*Layout & Structure (7)*], [`Row`, `Column`, `List`, `Card`, `Tabs`, `Modal`, `Divider`], [Flex/stack containers (`children` explicit array or `template` collection iterator), elevated `Card`, tabbed views, overlay `Modal`, visual `Divider`.],
      [*Content & Media (5)*], [`Text`, `Image`, `Icon`, `Video`, `AudioPlayer`], [Semantic `Text` (`h1`–`h5`, `body`, `caption`, Markdown), responsive `Image` (`fit`, `usageHint`), named `Icon`, streaming `Video` & `AudioPlayer`.],
      [*Inputs & Actions (6)*], [`Button`, `TextField`, `CheckBox`, `ChoicePicker`, `Slider`, `DateTimeInput`], [Interactive `Button` (`action`: `event` or `functionCall`), two-way bound form inputs supporting `@checks` validation and `@accessibility`.]
    )
  ]


  #dense-card("Basic Catalog Built-in Functions")[
    #ref-table(
      columns: (0.92fr, 1.48fr, 1.60fr),
      headers: ("Group", "Function Names", "Behavior & Security Policy"),
      [*Formatting*], [`formatString`, `formatNumber`, `formatCurrency`, `formatDate`, `pluralize`], [Locale-aware string `${expr}` interpolation, numeric grouping, ISO 4217 currency, date formatting, and count pluralization.],
      [*Validation*], [`required`, `regex`, `length`, `numeric`, `email`], [Client-side predicates used in `@checks` to validate non-empty values, regex patterns, bounds, numeric ranges, and emails.],
      [*Logic*], [`and`, `or`, `not`], [Boolean combinators composing conditional visibility, disabled states, and compound `@checks` expressions.],
      [*Side Effects*], [`openUrl`], [Opens URL in native browser/deep link; enforced `requiresUserActivation: true` and `allowedCallers: "rendererOnly"`.]
    )
  ]


  #dense-card("Transports & Ecosystem Integration")[
    #ref-table(
      columns: (0.98fr, 3.02fr),
      headers: ("Transport / Spec", "Binding, MIME Type & Integration Surface"),
      [*MCP Binding*], [Static templates exposed as `a2ui://` resources with MIME type `application/a2ui+json`; tool descriptors & `CallToolResult` link via `_meta["org.a2ui/ui"]`.],
      [`@a2ui/catalog-mcp`], [Official MCP catalog (`mcp/v1`): `McpApp` widget + `callMcpTool`, `transformData`, `updateDataModel`, `split`, `regexCapture`.],
      [*A2A Binding*], [Agent-to-Agent extension advertising `a2uiRendererCapabilities` (`1.0.supportedCatalogIds`, `inlineCatalogs`) and streaming `application/a2ui+json` parts.],
      [*AG-UI*], [Agent-to-User Interaction Protocol runtime transport natively carrying A2UI surfaces and bidirectional event streams.],
      [*SSE / WebSockets*], [Direct JSONL / Server-Sent Events or WebSocket streams for progressive low-latency rendering over standard HTTP/WS.]
    )
  ]


  #dense-card("Official SDKs, CLI & Platform Targets")[
    #ref-table(
      columns: (1.26fr, 2.74fr),
      headers: ("Package / Tool", "Platform, Install / Import & Role"),
      [`@a2ui/web_core`], [Framework-agnostic TS core (`MessageProcessor`, data model, expressions); React/Lit v1.0 catalog: `@a2ui/web_core/catalogs/basic/v1`.],
      [`@a2ui/react`, `lit`, `angular`], [Official web renderers (`<A2uiSurface>`, `<a2ui-surface>`, Angular DI — Angular v1.0 uses `BasicCatalog` from `@a2ui/angular`); shared `@a2ui/markdown-it`.],
      [`a2ui_flutter` / `a2ui_core`], [Official Dart/Flutter renderer & core (`flutter pub add a2ui_flutter a2ui_core`); replaces discontinued `genui` / `flutter_genui`.],
      [*SwiftUI / Compose*], [Swift SPM (`A2UISwiftCore`, `BasicCatalog`, `A2UISwiftUI`, `BasicCatalogSwiftUI`) & Android Jetpack Compose (alpha).],
      [*Agent SDKs*], [Python (`a2ui-core`, `a2ui-agent-sdk`, `a2ui-a2a`, `a2ui-adk`), TypeScript (`@a2ui/agent`), Dart (`a2ui_agent`).],
      [`a2ui` CLI (`a2ui_cli`)], [Standalone CLI (`a2ui codegen --catalog <json> --out <dir>`, `a2ui lint --catalog <json> [--fatal-warnings]`).]
    )
  ]


  #dense-card("Version Lineage & Migration Quick Reference")[
    #ref-table(
      columns: (0.72fr, 0.88fr, 2.40fr),
      headers: ("Version", "Status", "Key Characteristics & Breaking Deltas"),
      [*v1.0*], [*Current Stable*], [`@`-prefixed keys (`@path`, `@call`, `@catalogId`, `@accessibility`, `@metadata`, `@checks`), Agent/Renderer terms, single-message `createSurface`, bidirectional RPCs, mixable catalogs, renderer-owned theming.],
      [*v0.9 / v0.9.1*], [Prior Stable], [Prompt-first architecture, standardized `application/a2ui+json` (v0.9.1), active-only `surfaceId` uniqueness, unprefixed `path`/`call` keys.],
      [*v0.8*], [Legacy / Deprecated], [Early `server_to_client` / `client_to_server` naming, legacy `application/json+a2ui` MIME type; maintained only for legacy integrations.]
    )
  ]


  #dense-card([Custom Catalog (`catalog.json`) & Multi-Catalog Mixing])[
    #codeblock("{
  \"catalogId\": \"https://acme.dev/a2ui/travel/catalog.json\",
  \"components\": { \"FlightStatusCard\": { \"type\": \"object\", \"properties\": { \"flightNo\": { \"type\": \"string\" } } } },
  \"functions\": { \"formatGate\": { \"allowedCallers\": \"both\", \"args\": { \"gate\": \"string\" } } },
  \"instructions\": \"Use FlightStatusCard for live itinerary cards; mix via @catalogId.\"
}", size: 4.35pt)
  ]
]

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
      [`createSurface`], [Initialize a new UI surface (`surfaceId`, default `catalogId`, optional `sendDataModel`). *v1.0 single-message instantiation*: may embed initial `components` and `dataModel` directly.],
      [`updateComponents`], [Upsert component definitions in `surfaceId` via flat `components: [...]` adjacency list; supports incremental streaming and partial node updates.],
      [`updateDataModel`], [Insert, patch, or replace reactive state in `surfaceId` (`path` JSON Pointer, `value` payload); drives bound widgets immediately without re-sending layout.],
      [`deleteSurface`], [Tear down `surfaceId` and release its component tree, local state, and active data bindings.],
      [`callRendererFunction`], [Request the client Renderer to execute a local catalog function (`callId`, `surfaceId`, `call`, `args`); settled by `rendererFunctionResponse`.],
      [`agentFunctionResponse`], [Return the result or error (`callId`, `result` / `error`) for a prior `callAgentFunction` RPC initiated by the Renderer.]
    )
    #note[*Wire Format*: Every v1.0 message carries `"version": "1.0"` and exactly one message-type key. `surfaceId` must be unique among active surfaces.]
  ]


  #dense-card("Renderer-to-Agent Events & Bidirectional RPCs")[
    #ref-table(
      columns: (1.36fr, 2.64fr),
      headers: ("Message / Field", "Direction, Payload & Execution Semantics"),
      [`action`], [User interaction event (`name`, `surfaceId`, `sourceComponentId`, `timestamp`, resolved `context` map) dispatched when an interactive control triggers an event.],
      [`error`], [Structured client diagnostic (`code`, `surfaceId`, `path`, `message`) reporting validation failures, unknown component/catalog IDs, or runtime issues.],
      [`callAgentFunction`], [Renderer-to-Agent RPC (`callId`, `surfaceId`, `call`, `args`) invoked when a catalog function has no local client implementation (e.g., server lookup).],
      [`rendererFunctionResponse`], [Renderer reply (`callId`, `result` / `error`) settling a prior `callRendererFunction` request from the Agent.],
      [`allowedCallers`], [Catalog security policy (`"rendererOnly"`, `"agentOnly"`, `"both"`) constraining which side may invoke a function.],
      [`requiresUserActivation`], [Boolean guard requiring an authentic user gesture (e.g., button click) before executing sensitive side effects such as `openUrl`.]
    )
  ]


  #dense-card([Data Binding, Expressions & `@`-Prefixed Keys (v1.0)])[
    #ref-table(
      columns: (1.02fr, 2.98fr),
      headers: ("Key / Syntax", "Scope & Dynamic Resolution Behavior"),
      [`@path`], [JSON Pointer reference into the surface data model (e.g., `{"@path": "/user/email"}`). Supports one-way display reads and two-way input bindings.],
      [`@call`], [Invokes a catalog function dynamically inside component properties, actions, or validation conditions (`{"@call": "formatCurrency", "args": {...}}`).],
      [`${expr}`], [Interpolation syntax evaluated by `formatString` to combine literal text, `/path` references, and nested function calls (no raw binary `+` operator).],
      [`@catalogId`], [Per-component catalog URI override enabling components from multiple catalogs to be mixed freely on a single surface.],
      [`@accessibility`], [Semantic accessibility metadata (`label`, `description`, `role`, `liveRegion`) bound directly to native screen-reader primitives.],
      [`@metadata`], [Extensible component-level metadata bag for analytics, telemetry, tracing, or custom host annotations without colliding with props.],
      [`@checks`], [Validation rule array (`[{"condition": {"@call": ...}, "message": "..."}]`) evaluated client-side on `Checkable` input components.]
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
      [*Basic Catalog*], [Official design-system-agnostic reference catalog (`basic_catalog.json` / `https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json`) with 18 core widgets + standard functions.],
      [*Custom Catalog*], [Domain-specific widget schemas (e.g., `FlightStatusCard`, `CheckoutSummary`) registered under a unique `catalogId` on both Agent SDK and native Renderer; typically extends Basic Catalog as a superset.],
      [*Multi-Catalog*], [Surfaces declare a default `catalogId` on `createSurface` and mix widgets from additional catalogs per node via `@catalogId`.],
      [*Negotiation*], [Renderers advertise `supportedCatalogIds` (and optional inline catalogs) via capability handshakes (`a2uiClientCapabilities` / `a2uiRendererCapabilities`).]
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
      [`@a2ui/catalog-mcp`], [Official MCP catalog package providing `callMcpTool` (invoke MCP tool into `targetDataPath`) and `McpApp` widget bridge.],
      [*A2A Binding*], [Agent-to-Agent extension advertising `a2uiClientCapabilities` (`supportedCatalogIds`, inline catalogs) and streaming `application/a2ui+json` parts.],
      [*AG-UI*], [Agent-to-User Interaction Protocol runtime transport natively carrying A2UI surfaces and bidirectional event streams.],
      [*SSE / WebSockets*], [Direct JSONL / Server-Sent Events or WebSocket streams for progressive low-latency rendering over standard HTTP/WS.]
    )
  ]


  #dense-card("Official Renderer SDKs & Platform Targets")[
    #ref-table(
      columns: (1.22fr, 2.78fr),
      headers: ("Package / Target", "Platform, Runtime & Architectural Role"),
      [`@a2ui/web_core`], [Framework-agnostic TypeScript core (`MessageProcessor`, data model store, catalog parser, basic catalog v1 definitions).],
      [`@a2ui/lit`], [Official Lit Web Components renderer (`<a2ui-surface>`) wrapping `@a2ui/web_core` for native browser DOM rendering.],
      [`@a2ui/react`], [Official React renderer & component bindings mapping catalog entries to React components and hooks.],
      [`@a2ui/angular`], [Official Angular renderer & DI-integrated component registry for Angular applications.],
      [`a2ui_flutter`], [Official Flutter renderer package (`genui` / Flutter widgets) targeting iOS, Android, Web, and Desktop natively.],
      [*SwiftUI / Compose*], [Native mobile renderer targets (iOS SwiftUI, Android Jetpack Compose Material 3) implementing Basic & Custom catalogs.]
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

// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "A2UI Reference Card",
  tool-key: "a2ui",
  font-size: 7.2pt,
  card-gap: 6.4pt,
)

#two-col[
  #card("Architecture & Wire Envelopes")[
    #ref-table(
      columns: (1.18fr, 2.82fr),
      headers: ("Concept / Envelope", "Protocol Contract & Invariant"),
      [`agent_to_renderer`], [Outbound Agent JSON stream: surfaces, layout, data, RPCs.],
      [`renderer_to_agent`], [Inbound Renderer JSON: `action`, `error`, agent RPCs.],
      [*Adjacency List*], [Flat component array referencing children by `id` (no nesting).],
      [*Root & Separation*], [Anchors at `"id": "root"`; decouples UI, data, & logic.],
      [*Native & Safe*], [Renders trusted native widgets; zero raw HTML/JS execution.]
    )
    #note[*Theming*: Renderer owns styling & tokens natively (no protocol `theme` prop).]
  ]


  #card("Agent-to-Renderer Messages")[
    #ref-table(
      columns: (1.18fr, 2.82fr),
      headers: ("Message", "Lifecycle Action & Payload"),
      [`createSurface`], [Init `surfaceId` + `catalogId`; may embed `components` & `dataModel`.],
      [`updateComponents`], [Stream or upsert flat `components` nodes into `surfaceId`.],
      [`updateDataModel`], [Patch reactive `dataModel` at JSON Pointer `path` (no re-layout).],
      [`deleteSurface`], [Destroy `surfaceId` and release tree, state, & bindings.]
    )
  ]


  #card([Data Binding, Expressions & `@` Keys])[
    #ref-table(
      columns: (1.06fr, 2.94fr),
      headers: ("Key / Syntax", "Dynamic Binding or Envelope Role"),
      [`@path`], [JSON Pointer into `dataModel` (one-way & two-way input sync).],
      [`@call`], [Invoke catalog function (`formatString` `${expr}` interpolation).],
      [`@catalogId`], [Per-component catalog override for multi-catalog surfaces.],
      [`@accessibility`], [Bind native screen-reader `label`, `description`, & `role`.],
      [`@metadata`], [Attach non-colliding telemetry, tracing, or custom metadata.],
      [`@checks`], [Client validation rules (`{condition, message}`) on inputs.]
    )
  ]


  #card("Events & Bidirectional Function RPCs")[
    #ref-table(
      columns: (1.38fr, 2.62fr),
      headers: ("Message / Guard", "Direction & Execution Contract"),
      [`action` / `error`], [*R $arrow.r$ A*: Emit user intent (`name`, `context`) or client errors.],
      [`callRendererFunction`], [*A $arrow.r$ R*: Invoke local client fn; reply `rendererFunctionResponse`.],
      [`callAgentFunction`], [*R $arrow.r$ A*: Delegate server fn; reply `agentFunctionResponse`.],
      [*Safety Guards*], [Enforce `allowedCallers` & `requiresUserActivation` (e.g. `openUrl`).]
    )
  ]
][
  #card([Catalogs & Basic Catalog (`basic_catalog.json`)])[
    #ref-table(
      columns: (0.96fr, 3.04fr),
      headers: ("Category", "Contract & Standard Primitives (18 Widgets)"),
      [*3-Part Contract*], [Defines *Components*, *Functions*, & LLM *Prompt Instructions*.],
      [*Layout (7)*], [`Row`, `Column`, `List`, `Card`, `Tabs`, `Modal`, `Divider`],
      [*Media (5)*], [`Text`, `Image`, `Icon`, `Video`, `AudioPlayer`],
      [*Inputs (6)*], [`Button`, `TextField`, `CheckBox`, `ChoicePicker`, `Slider`, `DateTimeInput`],
      [*Built-in Fns*], [`formatString`/`Number`/`Currency`/`Date`, `pluralize`, `required`, `regex`, `length`, `numeric`, `email`, `and`/`or`/`not`, `openUrl`],
      [*Custom / Mix*], [Extend Basic as domain superset (`catalogId`); mix via `@catalogId`.]
    )
  ]


  #snippet-card(
    [Single-Message `createSurface` (v1.0)],
    [Inline `components` + `dataModel` with `@path` binding and `@call` formatting:],
    "{ \"version\": \"1.0\", \"createSurface\": {
  \"surfaceId\": \"s1\", \"catalogId\": \".../basic/catalog.json\",
  \"dataModel\": { \"user\": \"Ada\" },
  \"components\": [
    { \"id\": \"root\", \"component\": \"Column\", \"children\": [\"hi\", \"go\"] },
    { \"id\": \"hi\", \"component\": \"Text\",
      \"text\": { \"@call\": \"formatString\", \"args\": { \"value\": \"Hi ${/user}\" } } },
    { \"id\": \"go\", \"component\": \"Button\", \"child\": \"lbl\",
      \"action\": { \"event\": { \"name\": \"submit\",
        \"context\": { \"u\": { \"@path\": \"/user\" } } } } }
  ] } }",
  )


  #snippet-card(
    [Custom Catalog & Multi-Catalog (`@catalogId`)],
    [Mix domain widgets onto a Basic Catalog surface via per-node `@catalogId`:],
    "{ \"id\": \"flight\",
  \"@catalogId\": \"https://acme.dev/a2ui/travel/catalog.json\",
  \"component\": \"FlightStatusCard\",
  \"flightNo\": { \"@path\": \"/trip/flightNo\" } }",
  )


  #card("Transports & Ecosystem Integration")[
    #ref-table(
      columns: (1.06fr, 2.94fr),
      headers: ("Transport", "Binding, MIME Type & Integration Surface"),
      [*MCP*], [`a2ui://` resources (`application/a2ui+json`), `_meta["org.a2ui/ui"]`.],
      [`@a2ui/catalog-mcp`], [Invoke MCP tools (`callMcpTool`) & embed `McpApp` widgets.],
      [*A2A*], [Negotiate `a2uiClientCapabilities` (`supportedCatalogIds`).],
      [*AG-UI / Streams*], [Native AG-UI transport or progressive SSE / WebSocket JSONL.]
    )
  ]
]


#arch-card(
  "Official Renderer SDKs & Version Lineage",
  columns: (0.98fr, 1.62fr, 2.25fr),
  headers: ("Platform / Layer", "Packages & Targets", "Role & Ecosystem Coverage"),
  footer-note: [*Version Lineage*: *v1.0 (Current Stable)* — `@` prefixes, Agent/Renderer terms, single-message `createSurface`, RPCs, mixable catalogs • *v0.9/v0.9.1* — `application/a2ui+json`, unprefixed keys • *v0.8* — Legacy/deprecated (`server_to_client`).],
  [*Web Core & Lit*], [`@a2ui/web_core`, `@a2ui/lit`], [Framework-agnostic `MessageProcessor` + official Lit Web Components (`<a2ui-surface>`).],
  [*Web Frameworks*], [`@a2ui/react`, `@a2ui/angular`], [Official React & Angular renderers mapping catalog schemas to native framework components.],
  [*Mobile & Native*], [`a2ui_flutter`, SwiftUI, Compose], [Cross-platform Flutter renderer plus native iOS SwiftUI & Android Jetpack Compose targets.]
)

// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "A2UI Reference Card",
  tool-key: "a2ui",
  footer-content: [
    © 2026 Jaime Wren (#link("https://opensource.org/license/mit")[MIT]) •
    #link("https://a2ui.org")[a2ui.org] (© Google LLC, #link("https://www.apache.org/licenses/LICENSE-2.0")[Apache-2.0]) •
    #link("https://github.com/jwren/agent-ref-cards")[github.com/jwren/agent-ref-cards]
  ],
  font-size: 7.0pt,
  raw-size: 6.3pt,
  leading: 0.34em,
  spacing: 0.26em,
  card-gap: 6.4pt,
)

#let dir-ar = tag("A→R", fill: luma(236), stroke: luma(140), text-fill: black)
#let dir-ra = tag("R→A", fill: luma(246), stroke: luma(155), text-fill: luma(25))
#let dir-bi = tag("A⇄R", fill: luma(241), stroke: luma(145), text-fill: luma(15))

#card("Architecture & Server-to-Client Pipeline", below: 6.2pt)[
  #let zone-badge(label, fill: luma(232)) = box(
    fill: fill,
    stroke: 0.4pt + luma(130),
    radius: 1.5pt,
    inset: (x: 3.0pt, y: 1.1pt),
    text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "DejaVu Sans Mono"), fill: black)[#label],
  )
  #let mini-box(title, body, fill: white, stroke: 0.4pt + luma(145)) = box(
    width: 100%,
    fill: fill,
    stroke: stroke,
    radius: 2pt,
    inset: (x: 3.2pt, y: 2.2pt),
    align(left)[
      #text(size: 6.1pt, weight: "bold", fill: black)[#title]
      #v(0.8pt)
      #text(size: 6.0pt, fill: luma(45))[#body]
    ],
  )
  #let r-arr(label) = stack(
    dir: ttb,
    spacing: 1.0pt,
    align(center)[#text(size: 6.0pt, font: ("Roboto Mono", "DejaVu Sans Mono"), fill: black)[#label]],
    box(width: 100%, height: 4.8pt, {
      place(left + horizon, line(length: 96.5%, stroke: 0.7pt + luma(60)))
      place(right + horizon, polygon(fill: luma(60), (0pt, 0pt), (4.0pt, 2.2pt), (0pt, 4.4pt)))
    }),
  )
  #let l-arr(label) = stack(
    dir: ttb,
    spacing: 1.0pt,
    box(width: 100%, height: 4.8pt, {
      place(left + horizon, polygon(fill: luma(60), (4.0pt, 0pt), (0pt, 2.2pt), (4.0pt, 4.4pt)))
      place(right + horizon, line(length: 96.5%, stroke: 0.7pt + luma(60)))
    }),
    align(center)[#text(size: 6.0pt, font: ("Roboto Mono", "DejaVu Sans Mono"), fill: luma(25))[#label]],
  )

  #grid(
    columns: (2.35fr, 1.05fr, 1.60fr),
    gutter: 5pt,
    align: top,
    // ---- SERVER: YOUR AGENT ----
    box(
      width: 100%,
      fill: luma(249),
      stroke: 0.5pt + luma(150),
      radius: 2.5pt,
      inset: 3.5pt,
    )[
      #grid(
        columns: (auto, 1fr),
        align: (left + horizon, right + horizon),
        zone-badge("SERVER · YOUR AGENT"),
        text(size: 6.0pt, fill: luma(55))[`catalog.json` + domain tools],
      )
      #v(2.6pt)
      #box(
        width: 100%,
        fill: luma(244),
        stroke: (paint: luma(95), thickness: 0.6pt, dash: "densely-dashed"),
        radius: 2pt,
        inset: 3.0pt,
      )[
        #grid(
          columns: (auto, 1fr),
          align: (left + horizon, right + horizon),
          text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "DejaVu Sans Mono"), fill: black)[A2UI AGENT SDK],
          text(size: 6.0pt, fill: luma(50))[Python · TS · Dart],
        )
        #v(2.0pt)
        #grid(
          columns: (1fr, 1fr),
          gutter: 3.0pt,
          mini-box("Skill generator", [Turns catalog into prompt + grammar]),
          mini-box("Compiler & validator", [Checks model output → wire JSON]),
        )
      ]
      #v(1.8pt)
      #grid(
        columns: (1fr, 1fr),
        align: center,
        text(size: 6.0pt, font: ("Roboto Mono", "DejaVu Sans Mono"), fill: luma(45))[↓ generated A2UI skill],
        text(size: 6.0pt, font: ("Roboto Mono", "DejaVu Sans Mono"), fill: luma(45))[↑ model output],
      )
      #v(1.8pt)
      #mini-box(
        [Your agent + LLM runtime #text(weight: "regular", fill: luma(55))[(outside SDK)]],
        [Calls tools & LLM (ADK, A2A, GenAI, OpenAI, LangChain) → hands UI output to compiler.],
        fill: white,
        stroke: 0.5pt + luma(125),
      )
    ],

    // ---- TRANSPORT BRIDGE ----
    box(
      width: 100%,
      inset: (x: 1.5pt, y: 2.0pt),
    )[
      #align(center)[
        #zone-badge("TRANSPORT", fill: luma(242))
        #v(1.6pt)
        #text(size: 6.0pt, fill: luma(45))[AG-UI · A2A · MCP · SSE / WS]
      ]
      #v(4.0pt)
      #r-arr("createSurface")
      #v(2.4pt)
      #r-arr("updateComponents")
      #v(2.4pt)
      #r-arr("updateDataModel")
      #v(5.0pt)
      #l-arr("action · error · RPC")
    ],

    // ---- CLIENT: YOUR APP ----
    box(
      width: 100%,
      fill: luma(249),
      stroke: 0.5pt + luma(150),
      radius: 2.5pt,
      inset: 3.5pt,
    )[
      #zone-badge("CLIENT · YOUR APP")
      #v(2.6pt)
      #mini-box(
        "Your app (outside surface)",
        [Screen, navigation, chat, & design tokens (host owns theming).],
        fill: white,
        stroke: 0.5pt + luma(125),
      )
      #v(3.0pt)
      #box(
        width: 100%,
        fill: luma(244),
        stroke: (paint: luma(95), thickness: 0.6pt, dash: "densely-dashed"),
        radius: 2pt,
        inset: 3.0pt,
      )[
        #text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "DejaVu Sans Mono"), fill: black)[A2UI RENDERER]
        #v(1.0pt)
        #text(size: 6.0pt, fill: luma(50))[Flutter · React · Lit · Angular · SwiftUI · Compose]
        #v(2.2pt)
        #mini-box(
          [Surface (`"id": "root"`)],
          [Core `MessageProcessor` draws native catalog widgets; bindings update locally; taps emit `action`.],
        )
      ]
    ],
  )
  #note(top-spacing: 2.6pt, size: 6.1pt, fill: luma(35))[
    *Core Invariants:* Every message carries `"version": "1.0"` + 1 key • Flat adjacency list (no nested trees) • Decoupled UI / `dataModel` / logic • Trusted native widgets only (zero HTML/JS).
  ]
]

#two-col(columns: (1.04fr, 0.96fr), gutter: 8.5pt)[
  #card([Wire Messages (`"version": "1.0"` — Exact Fields)])[
    #ref-table(
      columns: (1.30fr, 0.38fr, 2.32fr),
      headers: ("Message Key", "Dir", "Required / Optional Payload & Behavior"),
      [`createSurface`], dir-ar, [`surfaceId` (+ optional `catalogId`, inline `components`, `dataModel`, `sendDataModel`, `metadata`).],
      [`updateComponents`], dir-ar, [`surfaceId`, flat `components: [{id, component, ...}]` array (progressive upsert).],
      [`updateDataModel`], dir-ar, [`surfaceId`, `path?` (JSON Pointer), `value` (`value: null` deletes key; no re-layout).],
      [`deleteSurface`], dir-ar, [`surfaceId` — tears down tree/state/bindings (no-op if absent; ID reusable).],
      [`callRendererFunction`], dir-ar, [`functionCallId`, `callFunction: {@call, catalogId, args?}`, `surfaceId?`.],
      [`action`], dir-ra, [`name`, `surfaceId`, `sourceComponentId`, `timestamp`, `context`, `userMessage?`.],
      [`error`], dir-ra, [`code`, `message`, `surfaceId`, `path?` (`VALIDATION_FAILED`, `UNALLOWED_PARENT`/`CHILD`).],
      [`callAgentFunction`], dir-ra, [`surfaceId`, `functionCallId`, `callFunction` (non-`@` `@call` + `catalogId`).],
      [`*FunctionResponse`], dir-bi, [`agent-` / `rendererFunctionResponse`: `functionCallId`, `value` (`null` if `void`) or `error`.]
    )
  ]


  #card([Bindings, Templates & `@` Keys (JSON Shapes)])[
    #ref-table(
      columns: (1.10fr, 2.90fr),
      headers: ("Key / Construct", "v1.0 Syntax & Runtime Contract"),
      [`@path`], [`{"@path": "/user/name"}` — JSON Pointer (1-way display & 2-way input sync).],
      [`@call` / `${expr}`], [`{"@call": "formatString", "args": {"value": "${/u}"}}` (catalog fn).],
      [*List Template*], [`"children": {"componentId": "row", "path": "/items"}` + `{"@call": "@index", "args": {"offset": 1}}`.],
      [`@checks`], [`[{"condition": {"@call": "email", "args": ...}, "message"?: "..."}]` on inputs.],
      [`@accessibility`], [`{"label", "description", "live": "off"|"polite"|"assertive", "hidden"}`.],
      [`@catalogId`], [Per-component catalog URI override for multi-catalog mixing on one surface.],
      [`@metadata`], [`{"extensions": {...}}` (UAX #31 keys; `a2ui_*` reserved for official extensions).],
      [*RPC Guards*], [`allowedCallers` (`rendererOnly`/`agentOnly`/`both`), `requiresUserActivation`.]
    )
  ]


  #card([A2UI CLI (`a2ui_cli`) & Interactive Tools])[
    #ref-table(
      columns: (1.42fr, 2.58fr),
      headers: ("Command / Tool", "Purpose & Common Flags"),
      [`a2ui codegen`], [`-c catalog.json -o out/` — Generate typesafe builders/components from schema.],
      [`a2ui lint`], [`-c catalog.json [--fatal-warnings]` — Validate schema, `@`-rules, & UAX #31 IDs.],
      [*Playgrounds & Docs*], [*Composer* (`a2ui-project.github.io/composer`) • *Theater* (`a2ui-composer.ag-ui.com/theater`) • *LLM Index* (`a2ui.org/llms.txt`).]
    )
  ]
][
  #card([Basic Catalog (`catalogs/basic/v1` — 18 Widgets, 14 Fns)])[
    #ref-table(
      columns: (0.98fr, 3.02fr),
      headers: ("Group", "Standard Primitives & Built-in Functions"),
      [*Layout (7)*], [`Row`, `Column`, `List`, `Card`, `Tabs`, `Modal`, `Divider`],
      [*Media (5)*], [`Text`, `Image`, `Icon`, `Video`, `AudioPlayer`],
      [*Inputs (6)*], [`Button`, `TextField`, `CheckBox`, `ChoicePicker`, `Slider`, `DateTimeInput`],
      [*Formatting (5)*], [`formatString`, `formatNumber`, `formatCurrency`, `formatDate`, `pluralize`],
      [*Validation (5)*], [`required`, `regex`, `length`, `numeric`, `email`],
      [*Logic & FX (4)*], [`and`, `or`, `not`, `openUrl` (`requiresUserActivation: true`, `rendererOnly`)],
      [*Other Official*], [`mcp/v1` (`McpApp` + 5 fns), `foundation/v1` (alpha, 26 widgets), `vegachart/v1` (`VegaChart`).]
    )
    #note(top-spacing: 2.0pt, size: 6.1pt)[*Catalog Contract:* Every catalog bundles (1) *Components*, (2) *Functions*, & (3) LLM *Prompt Instructions*.]
  ]


  #card("Install & v1.0 Import Cheat Sheet")[
    #ref-table(
      columns: (0.88fr, 3.12fr),
      headers: ("Platform", "Install Command & Exact v1.0 Basic Catalog Import"),
      [*React*], [`npm i @a2ui/react @a2ui/web_core` — `basicCatalog` from `@a2ui/web_core/catalogs/basic/v1` (`<A2uiSurface>`).],
      [*Angular*], [`npm i @a2ui/angular @a2ui/web_core` — `BasicCatalog` from `@a2ui/angular` *(do NOT import from `web_core`)*.],
      [*Lit / Web*], [`npm i @a2ui/lit @a2ui/web_core` — `basicCatalog` from `@a2ui/web_core/catalogs/basic/v1` (`<a2ui-surface>`).],
      [*Flutter*], [`flutter pub add a2ui_flutter a2ui_core` *(replaces discontinued `genui` / `flutter_genui`)*.],
      [*Mobile Native*], [Swift SPM (`A2UISwiftCore`, `A2UISwiftUI`) • Android Jetpack Compose (alpha).],
      [*Agent SDKs*], [`pip install a2ui-agent-sdk` (`a2ui-core`, `a2ui-a2a`, `a2ui-adk`) • `npm i @a2ui/agent` • `a2ui_agent` (Dart).]
    )
  ]


  #card("Transports & Ecosystem Integration")[
    #ref-table(
      columns: (1.06fr, 2.94fr),
      headers: ("Transport", "Binding, MIME Type & Integration Surface"),
      [*MCP*], [`a2ui://` resources (`application/a2ui+json`), tool/result `_meta["org.a2ui/ui"]`.],
      [`@a2ui/catalog-mcp`], [`McpApp` widget + `callMcpTool`, `transformData`, `updateDataModel`, `split`, `regexCapture`.],
      [*A2A*], [Negotiate `a2uiRendererCapabilities` (`"1.0": {supportedCatalogIds, inlineCatalogs}`).],
      [*AG-UI / Streams*], [Native AG-UI runtime or progressive SSE / WebSocket JSONL streams.]
    )
  ]


  #snippet-card(
    "Minimal v1.0 Renderer Wiring (React)",
    [Register `basicCatalog` on `MessageProcessor`, feed stream messages, and mount `<A2uiSurface>`:],
    "import { MessageProcessor } from '@a2ui/web_core';
import { basicCatalog } from '@a2ui/web_core/catalogs/basic/v1';
import { A2uiSurface } from '@a2ui/react';
const proc = new MessageProcessor([basicCatalog]);
proc.processMessages(msgs); // render <A2uiSurface surface={s} />",
    caption-size: 6.4pt,
    code-size: 6.0pt,
  )
]


#arch-card(
  "v0.8 → v0.9 → v1.0 Breaking Migration Gotchas",
  columns: (1.35fr, 1.45fr, 2.20fr),
  headers: ("Legacy (v0.8 / v0.9)", "Current v1.0", "Migration Impact"),
  [`server_to_client` / `client_to_server`], [`agent_to_renderer` / `renderer_to_agent`], [Unified Agent / Renderer terminology across schemas & SDKs.],
  [`path`, `call`, `accessibility`, `checks`], [`@path`, `@call`, `@accessibility`, `@checks`], [`@`-prefixed protocol keys prevent collisions with custom component props.],
  [`a2uiClientCapabilities` / `json+a2ui`], [`a2uiRendererCapabilities` / `application/a2ui+json`], [Versioned `"1.0"` capability block & standard MIME (since v0.9.1).],
  [`createSurface.theme` / multi-msg init], [Host-owned theming / inline `components` + `dataModel`], [Single-message surface creation; renderer owns design tokens natively.]
)

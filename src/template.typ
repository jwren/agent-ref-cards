// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT
//
// template.typ — Reusable layout and styling template for Reference Cards / Quick References
// Complies with Typst best practices: clean separation of layout/styling from content.

#let default-version = read("/VERSION").trim()
#let tool-versions = toml("/tool-versions.toml")
#let default-author = "Jaime Wren"
#let default-copyright = "Copyright (c) 2026 Jaime Wren"
#let default-license = "MIT License"
#let default-license-url = "https://opensource.org/license/mit"
#let default-project-url = "https://github.com/jwren/agent-ref-cards"
#let default-brand-color = black
#let default-header-fill = luma(240)
#let default-border-color = luma(165)
#let default-card-inset = (x: 3.4pt, top: 2.8pt, bottom: 2.8pt)
#let default-table-inset = (x: 2.8pt, top: 2.6pt, bottom: 2.2pt)

// Minimum font floor state (enforces 6.0pt legibility floor on handout cards; 0pt on dense master catalogs)
#let min-font-floor = state("ref-doc-min-font-floor", 6.0pt)
// Inter-card vertical gap state (applied as weak above/below spacing on #card blocks)
#let card-gap-state = state("ref-doc-card-gap", 6.0pt)
// Table & note defaults driven by handout-doc / master-doc presets
#let table-zebra-state = state("ref-doc-table-zebra", false)
#let table-inset-state = state("ref-doc-table-inset", default-table-inset)
#let note-size-state = state("ref-doc-note-size", 6.4pt)
#let note-spacing-state = state("ref-doc-note-spacing", 1.8pt)
#let col-gutter-state = state("ref-doc-col-gutter", 8.5pt)

// Keyboard shortcut pill (clamped to min-font-floor so relative em sizing never drops below 6.0pt on handouts)
#let kbd(k, size: auto) = context {
  let floor = min-font-floor.get()
  let resolved = if size == auto { text.size * 0.90 } else { size.to-absolute() }
  let eff = calc.max(resolved, floor)
  box(
    fill: luma(246),
    stroke: 0.45pt + luma(130),
    inset: (x: 1.8pt, y: 0.8pt),
    radius: 1.5pt,
    baseline: 0%,
    text(size: eff, weight: "bold", fill: black, k)
  )
}

// Convenient multi-key / platform shortcut pair: #keys("⌘+P", "Ctrl+P") or #keys("Tab", "Shift+Tab")
#let keys(..items, sep: " / ") = {
  let list = items.pos()
  let elements = ()
  for (i, item) in list.enumerate() {
    if i > 0 { elements.push(sep) }
    elements.push(if type(item) == str { kbd(item) } else { item })
  }
  elements.join()
}

// Pair shortcut alias
#let kbd-pair(mac, win, sep: " / ") = keys(mac, win, sep: sep)

// Scope tags
#let tag(label, fill: luma(235), stroke: luma(180), text-fill: luma(20), size: auto, weight: "bold") = context {
  let floor = min-font-floor.get()
  let resolved = if size == auto { 6.0pt } else { size.to-absolute() }
  let eff = calc.max(resolved, floor)
  box(
    fill: fill,
    stroke: 0.3pt + stroke,
    inset: (x: 2pt, y: 0.7pt),
    radius: 1.5pt,
    baseline: 0%,
    text(size: eff, weight: weight, fill: text-fill, label)
  )
}

#let tag-cli = tag("cli")
#let tag-ide = tag("ide")
#let tag-all = tag("all", fill: luma(242), stroke: luma(190), text-fill: luma(60), weight: "regular")

// Status badges
#let badge(label, fill: luma(235), stroke: luma(120), text-fill: luma(10), size: auto) = context {
  let floor = min-font-floor.get()
  let resolved = if size == auto { 6.0pt } else { size.to-absolute() }
  let eff = calc.max(resolved, floor)
  box(
    fill: fill,
    stroke: 0.4pt + stroke,
    inset: (x: 2pt, y: 0.7pt),
    radius: 1.5pt,
    baseline: 0%,
    text(size: eff, weight: "bold", fill: text-fill, label)
  )
}

#let badge-running = badge("running", fill: luma(235), stroke: luma(120), text-fill: luma(10))
#let badge-done = badge("done", fill: luma(244), stroke: luma(170), text-fill: luma(40))
#let badge-error = badge("error", fill: luma(225), stroke: luma(90), text-fill: luma(10))
#let badge-killed = badge("killed", fill: luma(238), stroke: luma(160), text-fill: luma(50))

// Monospace Code Snippet Box
#let codeblock(c, size: auto, font: ("Roboto Mono", "Menlo", "Courier")) = context {
  let floor = min-font-floor.get()
  let resolved = if size == auto { 6.2pt } else { size.to-absolute() }
  let eff = calc.max(resolved, floor)
  box(
    fill: luma(247),
    stroke: 0.3pt + luma(190),
    inset: (x: 2.5pt, y: 1.4pt),
    radius: 1.5pt,
    width: 100%,
    text(size: eff, font: font, c)
  )
}

// Subsection header within a card
#let subhead(title, size: 7.2pt, brand-color: default-brand-color, top-spacing: 0.6pt, bottom-spacing: 0.6pt) = context {
  let floor = min-font-floor.get()
  let eff = calc.max(size.to-absolute(), floor)
  v(top-spacing)
  {
    show raw: set text(size: calc.max(eff * 0.92, floor))
    text(eff, weight: "bold", fill: brand-color)[#title]
  }
  v(bottom-spacing)
}

// Subtle note / annotation text (inherits note-size / note-spacing from preset; enforces min-font-floor)
#let note(content, size: auto, fill: black, top-spacing: auto) = context {
  let floor = min-font-floor.get()
  let resolved-size = if size == auto { note-size-state.get() } else { size.to-absolute() }
  let resolved-spacing = if top-spacing == auto { note-spacing-state.get() } else { top-spacing }
  let eff = calc.max(resolved-size, floor)
  v(resolved-spacing)
  text(eff, fill: fill)[#content]
}

// Section card component — accepts both positional #card("Title")[Body] and named #card(title: "Title")[Body]
#let card(
  title: none,
  title-size: 8.8pt,
  title-spacing: 0.8pt,
  brand-color: default-brand-color,
  border-color: default-border-color,
  inset: default-card-inset,
  dense: false,
  above: auto,
  below: auto,
  ..args
) = context {
  let pos = args.pos()
  let named = args.named()

  let is-dense = if "dense" in named { named.dense } else { dense }

  let resolved-title = if title != none {
    title
  } else if "title" in named {
    named.title
  } else if pos.len() > 1 {
    pos.at(0)
  } else {
    none
  }

  let body = if pos.len() > 1 { pos.at(1) } else if pos.len() == 1 { pos.at(0) } else { [] }
  let resolved-inset = if "inset" in named { named.inset } else if is-dense { 2.6pt } else { inset }
  let resolved-title-size = if "title-size" in named { named.at("title-size") } else if is-dense { 6.0pt } else { title-size }
  let resolved-title-spacing = if "title-spacing" in named { named.at("title-spacing") } else if is-dense { 0.3pt } else { title-spacing }

  let gap = card-gap-state.get()
  let resolved-above = if above == auto { gap } else { above }
  let resolved-below = if below == auto { gap } else { below }
  let floor = min-font-floor.get()

  block(
    above: resolved-above,
    below: resolved-below,
    stroke: border-color,
    inset: resolved-inset,
    radius: 2pt,
    width: 100%,
    if resolved-title != none {
      let eff-title = calc.max(resolved-title-size.to-absolute(), floor)
      {
        show raw: set text(size: calc.max(eff-title * 0.92, floor))
        text(eff-title, weight: "bold", fill: brand-color)[#resolved-title]
      } + v(resolved-title-spacing) + body
    } else {
      body
    }
  )
}

// Compact/Dense card for master catalog cards
#let dense-card(..args) = card(dense: true, ..args)

// Code snippet card with lead-in caption and monospace codeblock
#let snippet-card(
  title,
  caption,
  code,
  caption-size: 6.8pt,
  caption-spacing: 1.4pt,
  code-size: 6.1pt,
) = card(title)[
  #text(caption-size)[#caption]
  #v(caption-spacing)
  #codeblock(code, size: code-size)
]

// Reusable Reference Table with smart header auto-bolding & preset-driven inset/zebra defaults
#let ref-table(
  columns: (),
  headers: (),
  inset: auto,
  align: top,
  brand-color: default-brand-color,
  border-color: default-border-color,
  header-fill: default-header-fill,
  header-stroke: 0.7pt,
  zebra: auto,
  zebra-fill: luma(249),
  condensed: false,
  ..cells
) = context {
  let resolved-inset = if inset == auto { table-inset-state.get() } else { inset }
  let resolved-zebra = if zebra == auto { table-zebra-state.get() } else { zebra }
  let formatted-headers = headers.map(h => if type(h) == str { [*#h*] } else { h })
  let cell-fill = (x, y) => if y == 0 {
    header-fill
  } else if resolved-zebra and calc.even(y) {
    zebra-fill
  } else {
    none
  }

  let tbl = table(
    columns: columns,
    inset: resolved-inset,
    align: align,
    stroke: (x, y) => if y == 0 { (bottom: header-stroke + brand-color) } else { (bottom: 0.2pt + border-color) },
    fill: cell-fill,
    table.header(..formatted-headers),
    ..cells
  )

  if condensed {
    set text(stretch: 75%)
    tbl
  } else {
    tbl
  }
}

// Full-width bottom architecture card with tuned inset & muted footer note
#let arch-card(
  title,
  columns: (0.95fr, 1.62fr, 2.28fr),
  headers: (),
  inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt),
  table-inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
  footer-note: none,
  ..cells,
) = card(title, inset: inset)[
  #ref-table(
    columns: columns,
    inset: table-inset,
    headers: headers,
    ..cells,
  )
  #if footer-note != none { note(fill: luma(60), footer-note) }
]

// Reusable 2-Column Grid Layout Helper (inherits gutter from handout-doc / master-doc preset)
#let two-col(
  left,
  right,
  columns: (1.03fr, 0.97fr),
  gutter: auto,
) = context {
  let resolved-gutter = if gutter == auto { col-gutter-state.get() } else { gutter }
  grid(
    columns: columns,
    gutter: resolved-gutter,
    left,
    right,
  )
}

// Document Template Wrapper
#let ref-doc(
  title: "AI Agent Reference Card",
  subtitle: default-version,
  tool-key: none,
  author: default-author,
  copyright: default-copyright,
  license: default-license,
  license-url: default-license-url,
  project-url: default-project-url,
  paper: "us-letter",
  margin: (x: 0.60cm, top: 0.60cm, bottom: 1.05cm),
  footer-descent: 0.14cm,
  footer-size: 6.0pt,
  font-family: ("Roboto", "Helvetica Neue", "Arial"),
  title-font: ("Google Sans", "Plus Jakarta Sans", "Roboto", "Helvetica Neue", "Arial"),
  font-size: 7.4pt,
  min-font-size: auto,
  raw-font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"),
  raw-size: 6.6pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  title-spacing: 3.5pt,
  header-spacing: 2.5pt,
  leading: 0.35em,
  spacing: 0.28em,
  card-gap: 6.0pt,
  table-zebra: false,
  table-inset: default-table-inset,
  note-size: 6.4pt,
  note-spacing: 1.8pt,
  col-gutter: 8.5pt,
  brand-color: default-brand-color,
  body
) = {
  let resolved-floor = if min-font-size == auto {
    if font-size >= 6.0pt { 6.0pt } else { 0pt }
  } else if min-font-size == none {
    0pt
  } else {
    min-font-size
  }
  let eff-raw-size = calc.max(raw-size, resolved-floor)
  let eff-footer-size = calc.max(footer-size, resolved-floor)
  let eff-subtitle-size = calc.max(subtitle-size, resolved-floor)

  let resolved-subtitle = if tool-key != none and tool-key in tool-versions {
    let entry = tool-versions.at(tool-key)
    let tool-str = entry.label + " v" + entry.version
    let tool-str = if "cli_version" in entry and entry.cli_version != "" {
      tool-str + " • CLI v" + entry.cli_version
    } else {
      tool-str
    }
    if subtitle != "" { subtitle + " • " + tool-str } else { tool-str }
  } else {
    subtitle
  }

  min-font-floor.update(resolved-floor)
  card-gap-state.update(card-gap)
  table-zebra-state.update(table-zebra)
  table-inset-state.update(table-inset)
  note-size-state.update(note-size)
  note-spacing-state.update(note-spacing)
  col-gutter-state.update(col-gutter)
  set document(
    title: title,
    author: author,
    description: if resolved-subtitle != "" {
      resolved-subtitle + " • " + copyright + " (" + license + ")"
    } else {
      copyright + " (" + license + ")"
    },
  )
  set page(
    paper: paper,
    margin: margin,
    footer-descent: footer-descent,
    footer: align(center)[
      #text(eff-footer-size, fill: luma(65))[
        #link(license-url)[#license] • #link(project-url)[#project-url]
      ]
    ],
  )
  set text(font: font-family, size: font-size)
  set par(justify: false, leading: leading, spacing: spacing)
  show raw: set text(font: raw-font, size: eff-raw-size)

  align(center)[
    #stack(
      dir: ttb,
      spacing: title-spacing,
      text(title-size, weight: "bold", font: title-font, fill: brand-color)[#title],
      text(eff-subtitle-size, fill: luma(65))[#resolved-subtitle],
    )
  ]
  v(header-spacing)
  body
}

// Preset: 1-Page Printable Desk Handout Card
// Bakes in Inter typography, printer-safe 0.65cm margins, zebra tables, and a hard 6.0pt legibility floor.
#let handout-doc(
  font-family: ("Inter", "Open Sans", "Helvetica Neue", "Arial"),
  font-size: 7.0pt,
  raw-size: 6.4pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.65cm, top: 0.65cm, bottom: 1.05cm),
  leading: 0.35em,
  spacing: 0.28em,
  card-gap: 6.0pt,
  table-zebra: true,
  table-inset: default-table-inset,
  note-size: 6.4pt,
  note-spacing: 1.8pt,
  col-gutter: 8.5pt,
  min-font-size: 6.0pt,
  ..args,
) = ref-doc(
  font-family: font-family,
  font-size: font-size,
  raw-size: raw-size,
  title-size: title-size,
  subtitle-size: subtitle-size,
  margin: margin,
  leading: leading,
  spacing: spacing,
  card-gap: card-gap,
  table-zebra: table-zebra,
  table-inset: table-inset,
  note-size: note-size,
  note-spacing: note-spacing,
  col-gutter: col-gutter,
  min-font-size: min-font-size,
  ..args,
)

// Preset: Dense Comprehensive Master Catalog Card
// Unconstrained by 1-page / 6.0pt handout floors (min-font-size: none).
#let master-doc(
  font-family: ("Roboto", "Helvetica Neue", "Arial"),
  font-size: 5.15pt,
  title-size: 9.2pt,
  subtitle-size: 4.9pt,
  title-spacing: 2.0pt,
  header-spacing: 1.4pt,
  margin: (x: 0.42cm, top: 0.35cm, bottom: 0.95cm),
  leading: 0.28em,
  spacing: 0.28em,
  card-gap: 3.25pt,
  table-zebra: false,
  table-inset: (x: 2.0pt, y: 0.75pt),
  note-size: 4.4pt,
  note-spacing: 0.25pt,
  col-gutter: 4pt,
  min-font-size: none,
  ..args,
) = ref-doc(
  font-family: font-family,
  font-size: font-size,
  title-size: title-size,
  subtitle-size: subtitle-size,
  title-spacing: title-spacing,
  header-spacing: header-spacing,
  margin: margin,
  leading: leading,
  spacing: spacing,
  card-gap: card-gap,
  table-zebra: table-zebra,
  table-inset: table-inset,
  note-size: note-size,
  note-spacing: note-spacing,
  col-gutter: col-gutter,
  min-font-size: min-font-size,
  ..args,
)

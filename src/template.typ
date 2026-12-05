// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT
//
// template.typ — Reusable layout and styling template for Reference Cards / Quick References
// Complies with Typst best practices: clean separation of layout/styling from content.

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

// Keyboard shortcut pill
#let kbd(k, size: auto) = box(
  fill: luma(246),
  stroke: 0.45pt + luma(130),
  inset: (x: 1.8pt, y: 0.8pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: if size == auto { 0.90em } else { size }, weight: "bold", fill: black, k)
)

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
#let tag(label, fill: luma(235), stroke: luma(180), text-fill: luma(20), size: auto, weight: "bold") = box(
  fill: fill,
  stroke: 0.3pt + stroke,
  inset: (x: 2pt, y: 0.7pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: if size == auto { 6.0pt } else { size }, weight: weight, fill: text-fill, label)
)

#let tag-cli = tag("cli")
#let tag-ide = tag("ide")
#let tag-all = tag("all", fill: luma(242), stroke: luma(190), text-fill: luma(60), weight: "regular")

// Status badges
#let badge(label, fill: luma(235), stroke: luma(120), text-fill: luma(10), size: auto) = box(
  fill: fill,
  stroke: 0.4pt + stroke,
  inset: (x: 2pt, y: 0.7pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: if size == auto { 6.0pt } else { size }, weight: "bold", fill: text-fill, label)
)

#let badge-running = badge("running", fill: luma(235), stroke: luma(120), text-fill: luma(10))
#let badge-done = badge("done", fill: luma(244), stroke: luma(170), text-fill: luma(40))
#let badge-error = badge("error", fill: luma(225), stroke: luma(90), text-fill: luma(10))
#let badge-killed = badge("killed", fill: luma(238), stroke: luma(160), text-fill: luma(50))

// Monospace Code Snippet Box
#let codeblock(c, size: auto, font: ("Roboto Mono", "Menlo", "Courier")) = box(
  fill: luma(247),
  stroke: 0.3pt + luma(190),
  inset: (x: 2.5pt, y: 1.4pt),
  radius: 1.5pt,
  width: 100%,
  text(size: if size == auto { 6.2pt } else { size }, font: font, c)
)

// Subsection header within a card
#let subhead(title, size: 7.2pt, brand-color: default-brand-color, top-spacing: 0.6pt, bottom-spacing: 0.6pt) = {
  v(top-spacing)
  {
    show raw: set text(size: size * 0.92)
    text(size, weight: "bold", fill: brand-color)[#title]
  }
  v(bottom-spacing)
}

// Subtle note / annotation text (enforces 6.0pt minimum floor)
#let note(content, size: 6.8pt, fill: black, top-spacing: 1.6pt) = {
  v(top-spacing)
  text(size, fill: fill)[#content]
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
  ..args
) = {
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

  block(
    stroke: border-color,
    inset: resolved-inset,
    radius: 2pt,
    width: 100%,
    if resolved-title != none {
      {
        show raw: set text(size: resolved-title-size * 0.92)
        text(resolved-title-size, weight: "bold", fill: brand-color)[#resolved-title]
      } + v(resolved-title-spacing) + body
    } else {
      body
    }
  )
}

// Compact/Dense card for master catalog cards
#let dense-card(..args) = card(dense: true, ..args)

// Reusable Reference Table with smart header auto-bolding & optional zebra stripes
#let ref-table(
  columns: (),
  headers: (),
  inset: default-table-inset,
  align: top,
  brand-color: default-brand-color,
  border-color: default-border-color,
  header-fill: default-header-fill,
  header-stroke: 0.7pt,
  zebra: false,
  zebra-fill: luma(249),
  condensed: false,
  ..cells
) = {
  let formatted-headers = headers.map(h => if type(h) == str { [*#h*] } else { h })
  let cell-fill = (x, y) => if y == 0 {
    header-fill
  } else if zebra and calc.even(y) {
    zebra-fill
  } else {
    none
  }

  let tbl = table(
    columns: columns,
    inset: inset,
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

// Reusable 2-Column Grid Layout Helper
#let two-col(
  left,
  right,
  columns: (1.05fr, 0.95fr),
  gutter: 7pt
) = grid(
  columns: columns,
  gutter: gutter,
  left,
  right
)

// Document Template Wrapper
#let ref-doc(
  title: "AI Agent Reference Card",
  subtitle: "",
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
  raw-font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"),
  raw-size: 6.6pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  title-spacing: 0.1pt,
  header-spacing: 0.6pt,
  leading: 0.35em,
  spacing: 0.28em,
  brand-color: default-brand-color,
  body
) = {
  set document(
    title: title,
    author: author,
    description: if subtitle != "" {
      subtitle + " • " + copyright + " (" + license + ")"
    } else {
      copyright + " (" + license + ")"
    },
  )
  set page(
    paper: paper,
    margin: margin,
    footer-descent: footer-descent,
    footer: align(center)[
      #text(footer-size, fill: luma(65))[
        #link(license-url)[#license] • #link(project-url)[#project-url]
      ]
    ],
  )
  set text(font: font-family, size: font-size)
  set par(justify: false, leading: leading, spacing: spacing)
  show raw: set text(font: raw-font, size: raw-size)

  align(center)[
    #text(title-size, weight: "bold", font: title-font, fill: brand-color)[#title] \
    #v(title-spacing)
    #text(subtitle-size, fill: luma(65))[#subtitle]
  ]
  v(header-spacing)
  body
}

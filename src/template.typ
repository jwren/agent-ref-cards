// template.typ — Reusable layout and styling template for Reference Cards / Quick References
// Complies with typst best practices: clean separation of layout/styling from content.

#let default-brand-color = black
#let default-header-fill = luma(242)
#let default-border-color = luma(180)

// Keyboard shortcut pill (enforcing human-readable minimum floor)
#let kbd(k, size: auto) = box(
  fill: luma(248),
  stroke: 0.4pt + luma(140),
  inset: (x: 1.8pt, y: 0.8pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: if size == auto { 6.0pt } else { size }, weight: "bold", k)
)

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
  text(size: if size == auto { 6.0pt } else { size }, font: font, c)
)

// Subsection header within a card
#let subhead(title, size: 7.2pt, brand-color: default-brand-color, top-spacing: 0.6pt, bottom-spacing: 0.6pt) = {
  v(top-spacing)
  text(size, weight: "bold", fill: brand-color)[#title]
  v(bottom-spacing)
}

// Subtle note / annotation text (enforces 6.0pt minimum floor)
#let note(content, size: 6.0pt, fill: black, top-spacing: 0.4pt) = {
  v(top-spacing)
  text(size, fill: fill)[#content]
}

// Section card component
#let card(
  title: none,
  border-color: default-border-color,
  brand-color: default-brand-color,
  inset: (x: 2.6pt, top: 1.8pt, bottom: 2.0pt),
  title-size: 7.8pt,
  title-spacing: 0.6pt,
  body
) = block(
  stroke: border-color,
  inset: inset,
  radius: 2pt,
  width: 100%,
  if title != none {
    text(title-size, weight: "bold", fill: brand-color)[#title] + v(title-spacing) + body
  } else {
    body
  }
)

// Reusable Reference Table
#let ref-table(
  columns: (),
  headers: (),
  inset: (x: 2.0pt, top: 1.3pt, bottom: 1.1pt),
  align: top,
  brand-color: default-brand-color,
  border-color: default-border-color,
  header-fill: default-header-fill,
  header-stroke: 0.6pt,
  ..cells
) = table(
  columns: columns,
  inset: inset,
  align: align,
  stroke: (x, y) => if y == 0 { (bottom: header-stroke + brand-color) } else { (bottom: 0.2pt + border-color) },
  fill: (x, y) => if y == 0 { header-fill } else { none },
  table.header(..headers),
  ..cells
)

// Document Template Wrapper
#let ref-doc(
  title: "AI Agent Quick Reference Card",
  subtitle: "",
  paper: "us-letter",
  margin: (x: 0.38cm, top: 0.26cm, bottom: 0.26cm),
  font-family: ("Roboto", "Helvetica Neue", "Arial"),
  font-size: 6.8pt,
  raw-font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"),
  raw-size: 6.2pt,
  title-size: 11.5pt,
  subtitle-size: 6.5pt,
  title-spacing: 0.1pt,
  header-spacing: 0.6pt,
  leading: 0.32em,
  spacing: 0.28em,
  brand-color: default-brand-color,
  body
) = {
  set page(paper: paper, margin: margin)
  set text(font: font-family, size: font-size)
  set par(justify: false, leading: leading, spacing: spacing)
  show raw: set text(font: raw-font, size: raw-size)

  align(center)[#text(title-size, weight: "bold", fill: brand-color)[#title] \ #v(title-spacing) #text(subtitle-size, fill: luma(90))[#subtitle]]
  v(header-spacing)
  body
}

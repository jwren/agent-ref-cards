// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT
//
// template.typ — Reusable layout and styling template for Reference Cards / Quick References
// Complies with Typst best practices: clean separation of layout/styling from content.

#let default-version = sys.inputs.at("version", default: read("/VERSION").trim())
#let tool-versions = toml("/tool-versions.toml")
#let default-author = "Jaime Wren"
#let default-copyright = "Copyright (c) 2026 Jaime Wren"
#let default-short-copyright = "© 2026 Jaime Wren"
#let default-license = "MIT License"
#let default-license-url = "https://opensource.org/license/mit"
#let default-project-url = "https://github.com/jwren/agent-ref-cards/blob/main/README.md"
#let default-project-display-url = "https://github.com/jwren/agent-ref-cards"
#let default-project-label = "github.com/jwren/agent-ref-cards"
#let default-apache-url = "https://www.apache.org/licenses/LICENSE-2.0"

// Compact attribution footer for cards adapting a Google LLC Apache-2.0 upstream project
// Renders: © 2026 Jaime Wren (MIT) • <site-label> (© Google LLC, Apache-2.0) • github.com/jwren/agent-ref-cards
#let upstream-google-apache-2-footer(
  site-label,
  site-url,
  upstream-holder: "Google LLC",
  upstream-license: "Apache-2.0",
  upstream-license-url: default-apache-url,
) = [
  #default-short-copyright (#link(default-license-url)[MIT]) •
  #link(site-url)[#site-label] (© #upstream-holder, #link(upstream-license-url)[#upstream-license]) •
  #link(default-project-url)[#default-project-label]
]

// ---------------------------------------------------------------------------
// Visual Styling, Bundled Font Stacks & Layout Tuning Defaults
// ---------------------------------------------------------------------------

// Monochrome print-safe palette (luma(0) = solid black, luma(255) = white)
#let default-brand-color = black       // Document banner title & section card headings
#let default-header-fill = luma(240)   // Table header row background shading
#let default-border-color = luma(165)  // Card outlines & horizontal table rules

// Bundled font stacks (resolved from assets/fonts/ under --ignore-system-fonts)
#let default-body-font = ("Roboto", "Inter", "Open Sans")                // Dense master catalog body copy
#let default-handout-font = ("Inter", "Open Sans", "Roboto")             // 1-page desk handout body copy
#let default-title-font = ("Google Sans", "Plus Jakarta Sans", "Roboto") // Top card banner title
#let default-raw-font = ("Roboto Mono", "DejaVu Sans Mono")              // Inline code, snippets & diagram nodes

// Inner container & table cell padding (increase for airier layout; tighten to reclaim height)
#let default-card-inset = (x: 3.4pt, top: 2.8pt, bottom: 2.8pt)          // Padding inside #card()
#let default-table-inset = (x: 2.8pt, top: 2.6pt, bottom: 2.2pt)         // Cell padding inside #ref-table()

// Reusable 3-column ratios for (Item, Scope tag, Description) tables
#let scope-cmd-cols = (1.02fr, 0.44fr, 3.04fr)                           // Slash-command tables
#let scope-kbd-cols = (1.24fr, 0.44fr, 2.82fr)                           // Keybinding tables (wider col 1 for ⌘/Ctrl pairs)

// Unified preset theme state driven by handout-doc / master-doc / ref-doc
#let theme-state = state("ref-doc-theme", (
  min-font-floor: 6.0pt,
  card-gap: 6.0pt,
  card-inset: default-card-inset,
  card-title-size: 8.8pt,
  card-title-spacing: 0.8pt,
  table-zebra: false,
  table-inset: default-table-inset,
  note-size: 6.4pt,
  note-spacing: 1.8pt,
  col-gutter: 8.5pt,
))

// Keyboard shortcut pill (clamped to min-font-floor so relative em sizing never drops below 6.0pt on handouts)
#let kbd(k, size: auto) = context {
  let floor = theme-state.get().min-font-floor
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
#let keys(..items, sep: " / ") = (
  items.pos().map(item => if type(item) == str { kbd(item) } else { item }).join(sep)
)

// Scope tags & status badges
#let tag(label, fill: luma(235), stroke: luma(180), stroke-width: 0.3pt, text-fill: luma(20), size: auto, weight: "bold") = context {
  let floor = theme-state.get().min-font-floor
  let resolved = if size == auto { 6.0pt } else { size.to-absolute() }
  let eff = calc.max(resolved, floor)
  box(
    fill: fill,
    stroke: stroke-width + stroke,
    inset: (x: 2pt, y: 0.7pt),
    radius: 1.5pt,
    baseline: 0%,
    text(size: eff, weight: weight, fill: text-fill, label)
  )
}

#let tag-cli = tag("cli")
#let tag-ide = tag("ide")
#let tag-all = tag("all", fill: luma(242), stroke: luma(190), text-fill: luma(60), weight: "regular")

#let badge = tag.with(stroke-width: 0.4pt, stroke: luma(120), text-fill: luma(10))

#let badge-running = badge("running", fill: luma(235), stroke: luma(120), text-fill: luma(10))
#let badge-done = badge("done", fill: luma(244), stroke: luma(170), text-fill: luma(40))
#let badge-error = badge("error", fill: luma(225), stroke: luma(90), text-fill: luma(10))
#let badge-killed = badge("killed", fill: luma(238), stroke: luma(160), text-fill: luma(50))

// Monospace Code Snippet Box
#let codeblock(c, size: auto, font: default-raw-font) = context {
  let floor = theme-state.get().min-font-floor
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
  let floor = theme-state.get().min-font-floor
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
  let theme = theme-state.get()
  let floor = theme.min-font-floor
  let resolved-size = if size == auto { theme.note-size } else { size.to-absolute() }
  let resolved-spacing = if top-spacing == auto { theme.note-spacing } else { top-spacing }
  let eff = calc.max(resolved-size, floor)
  v(resolved-spacing)
  text(eff, fill: fill)[#content]
}

// Section card component — #card("Title")[Body]
#let card(
  title,
  body,
  title-size: auto,
  title-spacing: auto,
  brand-color: default-brand-color,
  border-color: default-border-color,
  inset: auto,
  above: auto,
  below: auto,
) = context {
  let theme = theme-state.get()
  let gap = theme.card-gap
  let resolved-above = if above == auto { gap } else { above }
  let resolved-below = if below == auto { gap } else { below }
  let resolved-inset = if inset == auto { theme.card-inset } else { inset }
  let resolved-title-size = if title-size == auto { theme.card-title-size } else { title-size }
  let resolved-title-spacing = if title-spacing == auto { theme.card-title-spacing } else { title-spacing }
  let floor = theme.min-font-floor

  block(
    above: resolved-above,
    below: resolved-below,
    stroke: border-color,
    inset: resolved-inset,
    radius: 2pt,
    clip: true,
    breakable: false,
    width: 100%,
    {
      set align(left + top)
      if title != none {
        let eff-title = calc.max(resolved-title-size.to-absolute(), floor)
        {
          show raw: set text(size: calc.max(eff-title * 0.92, floor))
          text(eff-title, weight: "bold", fill: brand-color)[#title]
        } + v(resolved-title-spacing) + body
      } else {
        body
      }
    }
  )
}

// Backwards-compatible alias for compact master cards (now default inside master-doc)
#let dense-card = card.with(inset: 2.6pt, title-size: 6.0pt, title-spacing: 0.3pt)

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
  ..cells
) = context {
  let theme = theme-state.get()
  let resolved-inset = if inset == auto { theme.table-inset } else { inset }
  let resolved-zebra = if zebra == auto { theme.table-zebra } else { zebra }
  let formatted-headers = headers.map(h => if type(h) == str { [*#h*] } else { h })
  let cell-fill = (x, y) => if y == 0 {
    header-fill
  } else if resolved-zebra and calc.even(y) {
    zebra-fill
  } else {
    none
  }

  table(
    columns: columns,
    inset: resolved-inset,
    align: align,
    stroke: (x, y) => if y == 0 { (bottom: header-stroke + brand-color) } else { (bottom: 0.2pt + border-color) },
    fill: cell-fill,
    table.header(..formatted-headers),
    ..cells
  )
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
  let resolved-gutter = if gutter == auto { theme-state.get().col-gutter } else { gutter }
  grid(
    columns: columns,
    gutter: resolved-gutter,
    left,
    right,
  )
}

// Reusable Native Flow Diagram Primitives (zero-package, print-safe >= min-font-floor)
#let flow-node(
  cmd,
  sub,
  fill: luma(247),
  stroke: 0.45pt + luma(125),
  radius: 2pt,
  inset: (x: 2.6pt, y: 2.0pt),
  width: auto,
  spacing: 1.4pt,
  font: default-raw-font,
) = context {
  let eff = calc.max(6.0pt, theme-state.get().min-font-floor)
  box(
    width: width,
    fill: fill,
    stroke: stroke,
    radius: radius,
    inset: inset,
    align(center)[
      #stack(
        dir: ttb,
        spacing: spacing,
        text(size: eff, weight: "bold", font: font, fill: black)[#cmd],
        text(size: eff, fill: luma(45))[#sub],
      )
    ],
  )
}

#let flow-arrow(len: 5.5pt, fill: luma(70)) = box(width: len + 3.4pt, height: 5pt, baseline: 0pt, {
  place(left + horizon, line(length: len, stroke: 0.65pt + fill))
  place(right + horizon, polygon(fill: fill, (0pt, 0pt), (3.4pt, 2.1pt), (0pt, 4.2pt)))
})

#let flow-biarrow(len: 5pt, fill: luma(70)) = box(width: len + 6.8pt, height: 5pt, baseline: 0pt, {
  place(left + horizon, polygon(fill: fill, (3.4pt, 0pt), (0pt, 2.1pt), (3.4pt, 4.2pt)))
  place(center + horizon, line(length: len, stroke: 0.65pt + fill))
  place(right + horizon, polygon(fill: fill, (0pt, 0pt), (3.4pt, 2.1pt), (0pt, 4.2pt)))
})

#let flow-pill(label, dashed: false) = context {
  let eff = calc.max(6.0pt, theme-state.get().min-font-floor)
  box(
    fill: luma(249),
    stroke: if dashed { (paint: luma(135), thickness: 0.4pt, dash: "densely-dashed") } else { 0.35pt + luma(155) },
    radius: 1.5pt,
    inset: (x: 2.2pt, y: 1.3pt),
    {
      show raw: set text(size: eff)
      text(size: eff, fill: black)[#label]
    },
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
  project-label: auto,
  paper: "us-letter",
  margin: (x: 0.60cm, top: 0.60cm, bottom: 1.05cm),
  footer-descent: 0.14cm,
  footer-size: 6.0pt,
  footer-content: none,
  font-family: default-body-font,
  title-font: default-title-font,
  font-size: 7.4pt,
  min-font-size: auto,
  raw-font: default-raw-font,
  raw-size: 6.6pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  title-spacing: 3.5pt,
  header-spacing: 2.5pt,
  leading: 0.35em,
  spacing: 0.28em,
  card-gap: 6.0pt,
  card-inset: default-card-inset,
  card-title-size: 8.8pt,
  card-title-spacing: 0.8pt,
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
    let cli-suffix = if "cli_version" in entry and entry.cli_version != "" {
      " • CLI v" + entry.cli_version
    } else {
      ""
    }
    let tool-str = entry.label + " v" + entry.version + cli-suffix
    if subtitle != "" { subtitle + " • " + tool-str } else { tool-str }
  } else {
    subtitle
  }

  let resolved-project-label = if project-label == auto {
    if project-url == default-project-url { default-project-display-url } else { project-url }
  } else {
    project-label
  }

  theme-state.update((
    min-font-floor: resolved-floor,
    card-gap: card-gap,
    card-inset: card-inset,
    card-title-size: card-title-size,
    card-title-spacing: card-title-spacing,
    table-zebra: table-zebra,
    table-inset: table-inset,
    note-size: note-size,
    note-spacing: note-spacing,
    col-gutter: col-gutter,
  ))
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
        #if footer-content != none {
          footer-content
        } else {
          [#link(license-url)[#license] • #link(project-url)[#resolved-project-label]]
        }
      ]
    ],
  )
  set text(font: font-family, size: font-size, lang: "en")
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
#let handout-doc = ref-doc.with(
  font-family: default-handout-font,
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
)

// Preset: Dense Comprehensive Master Catalog Card
// Unconstrained by 1-page / 6.0pt handout floors (min-font-size: none).
#let master-doc = ref-doc.with(
  font-family: default-body-font,
  font-size: 5.15pt,
  title-size: 9.2pt,
  subtitle-size: 4.9pt,
  title-spacing: 2.0pt,
  header-spacing: 1.4pt,
  margin: (x: 0.42cm, top: 0.35cm, bottom: 0.95cm),
  leading: 0.28em,
  spacing: 0.28em,
  card-gap: 3.25pt,
  card-inset: 2.6pt,
  card-title-size: 6.0pt,
  card-title-spacing: 0.3pt,
  table-zebra: false,
  table-inset: (x: 2.0pt, y: 0.75pt),
  note-size: 4.4pt,
  note-spacing: 0.25pt,
  col-gutter: 4pt,
  min-font-size: none,
)

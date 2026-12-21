<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Typst In-Depth Reference & Cheatsheet (Typst `0.15.1`)

## 1. Data Types & Operations
* **Primitive Types**: `none`, `auto`, `bool` (`true`/`false`), `int` (`42`), `float` (`3.14`), `length` (`12pt`, `2.5cm`, `10mm`, `1.2em`), `angle` (`90deg`, `1.5rad`), `ratio` (`50%`), `relative` (`50% + 10pt`), `fraction` (`1fr`, `2fr`), `str` (`"hello"`), `color` (`rgb("#ff0000")`, `cmyk(...)`, `oklch(...)`, `luma(240)`).
* **Inline Markup Primitives**: `*bold*`, `_italic_`, `` `raw` ``, `#strike[struck]`, `#underline[underlined]`, `#highlight[highlighted]`, and non-breaking space `~`.
* **Collections**:
  * Array: `(1, 2, "three")`, `.map()`, `.filter()`, `.fold()`, `.join()`, `.len()`, `.slice()`
  * Dictionary: `(key: "val", count: 10)`, `.keys()`, `.values()`, `.at()`
  * Content: `[Hello *world*]`, `#let c = [Arbitrary content]`

## 2. Scripting & Flow Control
Use idiomatic `kebab-case` identifiers and high-contrast small text (`luma(25–45)`):
```typst
#let author-badge(name, role: "Member") = box(
  fill: rgb("#e2e8f0"),
  inset: (x: 6pt, y: 3pt),
  radius: 3pt,
  [#text(weight: "bold", size: 8pt)[#name] (#text(size: 7pt, fill: luma(45))[#role])],
)

#(("Alice", "Lead"), ("Bob", "Contributor"))
  .map(person => author-badge(person.at(0), role: person.at(1)))
  .join(linebreak())
```

## 3. Data Loading
Load external data formats directly into Typst variables:
```typst
#let data = json("metrics.json")
#let table-data = csv("dataset.csv")
#let config = yaml("config.yml")
#let manifest = toml("tool-versions.toml")
#let feed = xml("feed.xml")
```

## 4. Context & Introspection
Dynamically compute page counts or query target elements (use `#context` in Markup Mode, bare `context` inside Code Mode):
```typst
#context {
  let elems = query(heading.where(level: 1))
  [Document contains #elems.len() top-level sections.]
}
```

## 5. PDF/UA-1 Accessibility & Font Inspection (`0.15.1`)
```typst
// Required for `--pdf-standard ua-1`:
#set document(title: "Accessible Document")
#set text(font: "Inter", lang: "en")

// Semantic H2 excluded from the PDF outline sidebar:
#heading(level: 2, outlined: false)[Subsection Header]

// Alt text is required on images (SVG/PNG; embedded PDFs are unsupported in PDF/UA-1) and equations:
#image("diagram.svg", alt: "System architecture diagram")
#math.equation(alt: "E equals m c squared", $E = m c^2$)
```
```bash
# Audit which font families resolve with system fonts disabled
typst fonts --font-path assets/fonts --ignore-system-fonts
```

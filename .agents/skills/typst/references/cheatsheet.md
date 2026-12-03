<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Typst In-Depth Reference & Cheatsheet

## 1. Data Types & Operations
* **Primitive Types**: `none`, `auto`, `bool` (`true`/`false`), `int` (`42`), `float` (`3.14`), `length` (`12pt`, `2.5cm`, `10mm`, `1.2em`), `angle` (`90deg`, `1.5rad`), `ratio` (`50%`), `relative` (`50% + 10pt`), `fraction` (`1fr`, `2fr`), `str` (`"hello"`), `color` (`rgb("#ff0000")`, `cmyk(...)`, `luma(240)`).
* **Collections**:
  * Array: `(1, 2, "three")`, `.map()`, `.filter()`, `.fold()`, `.len()`, `.slice()`
  * Dictionary: `(key: "val", count: 10)`, `.keys()`, `.values()`, `.at()`
  * Content: `[Hello *world*]`, `#let c = [Arbitrary content]`

## 2. Scripting & Flow Control
```typst
#let author_badge(name, role: "Member") = {
  box(
    fill: rgb("#e2e8f0"),
    inset: (x: 6pt, y: 3pt),
    radius: 3pt,
    [#text(weight: "bold", size: 8pt)[#name] (#text(size: 7pt, fill: luma(80))[#role])]
  )
}

#for person in (("Alice", "Lead"), ("Bob", "Contributor")) [
  #author_badge(person.at(0), role: person.at(1)) \
]
```

## 3. Data Loading
* Load external data formats directly into Typst variables:
```typst
#let data = json("metrics.json")
#let table_data = csv("dataset.csv")
#let config = yaml("config.yml")
```

## 4. Context & Introspection
For dynamically computing page counts or referencing target elements:
```typst
#locate(loc => {
  let elems = query(heading.where(level: 1), loc)
  [Document contains #elems.len() top-level sections.]
})
```

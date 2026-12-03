---
name: typst
description: >-
  Expert guidance for writing, formatting, compiling, and templating Typst (.typ) documents and PDF generation pipelines. Use this skill whenever the user is writing, modifying, debugging, or converting Typst documents, setting up Typst templates, using Pandoc with Typst engine, or compiling Typst files via the CLI.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Typst Expert Skill

This skill provides comprehensive instructions, patterns, and best practices for creating, structuring, styling, and compiling documents with [Typst](https://typst.app/docs/) (a modern, fast, markup-based typesetting system).

---

## Core Concepts & Syntactic Modes

Typst has three primary syntactic modes:

1. **Markup Mode (Default)**: Normal text composition with lightweight formatting.
2. **Code Mode (Triggered with `#`)**: Evaluates expressions, variables, functions, and control flow (loops, conditionals).
3. **Math Mode (Delimited by `$ ... $`)**: Specialized syntax for mathematical formulas (inline `$x^2$` or block display `$\n x^2 \n$`).

---

## 1. Syntax Quick Reference

### Basic Formatting
* **Headings**: `= Heading 1`, `== Heading 2`, `=== Heading 3`
* **Text Styling**: `*Bold*`, `_Italics_`, `` `inline code` ``, `~strikethrough~`
* **Lists**:
  * Unordered: `- Item 1`
  * Numbered: `+ Item 1`
  * Term/Definition: `/ Term: Definition description`
* **Labels and References**:
  * Label definition: `<sec:intro>` or `<fig:chart>`
  * Reference: `@sec:intro`, `@fig:chart`
* **Comments**: `// line comment` or `/* block comment */`
* **Spacers & Dividers**: `#v(1em)`, `#h(10pt)`, `#line(length: 100%)`

### Math Mode
```typst
// Inline math: no spaces adjacent to $
Let $A = pi r^2$ be the area.

// Display math: requires space or newlines adjacent to $
$ sum_(k=1)^n k = (n(n+1)) / 2 $

$ mat(1, 2; 3, 4) $

$ f(x) = cases(
  x^2 & "if" x >= 0,
  -x  & "if" x < 0,
) $
```

---

## 2. Set Rules, Show Rules & Layout

### Document Setup (`#set`)
```typst
#set page(
  paper: "us-letter", // or "a4"
  margin: (x: 2cm, top: 2.5cm, bottom: 2.5cm),
  header: align(right)[#text(8pt, fill: luma(120))[Header Title]],
  // Typst 0.11+ uses context blocks (do NOT use deprecated locate)
  footer: context align(center)[#text(9pt)[#counter(page).display()]]
)

#set text(
  font: "Roboto",
  size: 10pt,
  lang: "en"
)

#set par(
  justify: true, // Note: Set to false for narrow multi-column cards!
  leading: 0.65em,
  first-line-indent: 0em
)

#set heading(numbering: "1.1")
```

### Show Rules (`#show`)

1. **Show-Set Rules** (Override properties on an element type without replacing it):
   ```typst
   #show heading: set text(fill: rgb("#1d3557"))
   #show link: set text(fill: blue, underline: true)
   ```

2. **Show Transformation Rules** (Replace or wrap matching elements):
   ```typst
   // Target specific heading levels
   #show heading.where(level: 1): it => block(
     margin: (top: 1.5em, bottom: 0.8em),
     text(weight: "bold", size: 1.3em, fill: rgb("#1d3557"), it.body)
   )

   // Target raw code blocks
   #show raw.where(block: true): block.with(
     fill: luma(246),
     inset: 8pt,
     radius: 3pt,
     width: 100%
   )
   ```

3. **Global Template Show Rules**:
   ```typst
   #show: doc => conf(title: "My Doc", doc)
   // Or with arguments:
   #show: conf.with(title: "My Doc")
   ```

---

## 3. The Context & Introspection System (Typst 0.11+)

> [!IMPORTANT]
> **`locate(loc => ...)` is removed/deprecated.** Modern Typst uses the `context` keyword to access document state, physical coordinates, and layout measurements.

### Reading Page Numbers & Counters
```typst
// Display current page number
context counter(page).display()

// Display "Page X of Y"
context [
  Page #counter(page).display() of #counter(page).final().first()
]
```

### Measuring Content Dimensions
Use `measure(content)` inside a `context` block:
```typst
#context {
  let size = measure([Some long text])
  [Text width: #size.width, height: #size.height]
}
```

### Querying Document Elements
```typst
// Query all level 1 headings
#context {
  let headings = query(heading.where(level: 1))
  for h in headings [
    - #h.body on page #counter(page).at(h.location()).first()
  ]
}
```

---

## 4. State & Custom Counters

```typst
// Counters
#let step = counter("step")
#step.step()
Step #context step.display(): Initialize workspace.
#step.step()
Step #context step.display(): Build output.

// State variables
#let active-section = state("active-section", "Intro")
#active-section.update("Core Engine")
Currently in: #context active-section.get()
```

---

## 5. Modern Tables & Grids

Typst provides powerful semantic table and grid layout capabilities:

### Feature-Rich Table
```typst
#table(
  columns: (1fr, 2fr, auto),
  inset: 6pt,
  align: (left, left, center),
  stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.3pt + luma(180)) },
  fill: (x, y) => if y == 0 { luma(240) } else if calc.even(y) { luma(252) } else { none },
  table.header([*Command*], [*Description*], [*Scope*]),
  [`/init`], [Initialize project environment], [CLI],
  [`/help`], [Display interactive manual], [All],
  // Cell spanning
  table.cell(colspan: 3, fill: luma(230))[
    *Advanced Features Below*
  ],
  [`/model`], [Switch active model endpoint], [CLI]
)
```

### Grid Layouts (Spatial Multi-Column Cards)
Unlike `table`, `#grid()` has no cell semantics or default borders, making it ideal for multi-column page partitioning:

```typst
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [ Left Card Content ],
  [ Right Card Content ]
)
```

---

## 6. Boxes, Blocks & Visual Containers

* **`box(...)`**: Inline container (does not break paragraphs; ideal for badges, pills, and keycaps).
* **`block(...)`**: Block-level container (accepts margins, breaks, and fills entire column widths).

```typst
// Reusable keycap pill
#let kbd(k) = box(
  fill: luma(246),
  stroke: 0.4pt + luma(150),
  inset: (x: 2.5pt, y: 1.2pt),
  radius: 2pt,
  baseline: 0%,
  text(size: 6pt, weight: "bold", k)
)

// Bounded section card with clipping
#let card(title: none, body) = block(
  stroke: 0.4pt + luma(180),
  inset: 5pt,
  radius: 3pt,
  clip: true, // Clips contents to rounded corners
  width: 100%,
  [
    #if title != none [
      #text(weight: "bold", size: 7.5pt)[#title]
      #v(2pt)
    ]
    #body
  ]
)
```

---

## 7. Data Loading (JSON, YAML, CSV, TOML, XML)

Typst natively reads structured data files without external preprocessors:

```typst
#let shortcuts = json("data/shortcuts.json")

#table(
  columns: (1fr, 2fr),
  table.header([*Key*], [*Action*]),
  ..shortcuts.map(s => ([#s.key], [#s.description])).flatten()
)
```

---

## 8. CLI Compilation & Build Workflows

### Standard Compilation
* **Compile to PDF**:
  ```bash
  typst compile document.typ output.pdf
  ```
* **Watch Mode (Live auto-recompile)**:
  ```bash
  typst watch document.typ output.pdf
  ```

### Advanced CLI Flags
* **Local Font Bundling (`--font-path`)**:
  Enables bundling fonts locally (e.g. `assets/fonts`) without system installation:
  ```bash
  typst compile --font-path assets/fonts src/card.typ output.pdf
  ```
* **Sandboxed Project Root (`--root`)**:
  Allows accessing files and imports outside the current directory:
  ```bash
  typst compile --root . src/card.typ pdfs/card.pdf
  ```
* **Image Output with Page Placeholders (`{p}`)**:
  Exports individual pages as high-resolution raster images (uses `{p}` for page numbers):
  ```bash
  typst compile --format png --ppi 150 --font-path assets/fonts src/card.typ pdfs/page-{p}.png
  ```
* **Dynamic CLI Inputs (`--input`)**:
  Pass variables from scripts or Makefiles into the document (accessible via `sys.inputs`):
  ```bash
  typst compile --input version=2.4.0 --input draft=true doc.typ output.pdf
  ```
  Inside Typst:
  ```typst
  #let version = sys.inputs.at("version", default: "1.0")
  #let is-draft = sys.inputs.at("draft", default: "false") == "true"
  ```
* **Pandoc Markdown Integration**:
  ```bash
  pandoc document.md -o output.pdf --pdf-engine=typst
  ```

---

## 9. Single-Page Document & Reference Card Engineering

When designing dense technical reference cards or 1-page cheatsheets:

1. **Disable Paragraph Justification**:
   - In narrow columns (< 3.5 in / 90 mm), always use `set par(justify: false)`. Full justification causes massive word spacing ("rivers") and ugly hyphenation.
2. **Beware the Relative `em` Cascade**:
   - Avoid nesting relative font sizes (`0.81em` on `5.15pt` = `4.17pt`). Hardcode absolute point size floors (`size: 5.5pt` or `6.0pt`) for pills, badges, and monospace blocks.
3. **Use Flexible Spacing (`v(1fr)`)**:
   - Distribute vertical white space evenly using fractional spacing (`#v(1fr)`) to push footers cleanly to the page bottom.
4. **Automated Single-Page Enforcement**:
   - Verify that your document does not spill over onto a second page:
   ```bash
   # Generates page-1.png, page-2.png... If page-2 exists, document overflowed!
   typst compile --format png src/card.typ pdfs/page-{p}.png && ls -lh pdfs/page*.png
   ```

---

## Best Practices Checklist

1. **Clean Separation**: Keep reusable styling and functions in `template.typ`, importing them into content cards (`#import "template.typ": *`).
2. **Explicit Font Paths**: Always include `--font-path assets/fonts` in compilation commands to guarantee cross-machine reproducibility.
3. **Context for Introspection**: Always use `context` for counters, state, and `measure()`. Never use deprecated `locate()`.
4. **Legibility Floor**: Ensure all printable text adheres to the **6.0 pt** legibility floor (`usability-of-cards` skill).

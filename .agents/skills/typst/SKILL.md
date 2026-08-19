---
name: typst
description: >-
  Expert guidance for writing, formatting, compiling, and templating Typst (.typ) documents and PDF generation pipelines. Use this skill whenever the user is writing, modifying, debugging, or converting Typst documents, setting up Typst templates, using Pandoc with Typst engine, or compiling Typst files via the CLI.
---

# Typst Expert Skill

This skill provides comprehensive instructions, patterns, and best practices for creating, structuring, styling, and compiling documents with [Typst](https://typst.app/docs/) (a modern, fast, markup-based typesetting system).

## Core Concepts & Modes

Typst has three primary syntactic modes:

1. **Markup Mode (Default)**: Normal text composition with lightweight markdown-like formatting.
2. **Code Mode (Triggered with `#`)**: Evaluates expressions, variables, functions, and control flow.
3. **Math Mode (Delimited by `$ ... $`)**: Specialized syntax for mathematical formulas (inline `$x^2$` or block `$\n ... \n$`).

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

### Math Mode
```typst
$ A = pi r^2 $
$ sum_(k=1)^n k = (n(n+1)) / 2 $
$ mat(1, 2; 3, 4) $
```

---

## 2. Set Rules, Show Rules & Layout

### Document Setup (`#set`)
```typst
#set page(
  paper: "a4", // or "us-letter"
  margin: (x: 2cm, top: 2.5cm, bottom: 2.5cm),
  header: align(right)[#text(8pt, fill: luma(120))[Header Title]],
  footer: locate(loc => align(center)[#text(9pt)[#counter(page).display()]])
)

#set text(
  font: "Linux Libertine",
  size: 11pt,
  lang: "en"
)

#set par(
  justify: true,
  leading: 0.65em,
  first-line-indent: 1.5em
)

#set heading(numbering: "1.1")
```

### Show Rules (`#show`)
* **Styling Elements**:
  ```typst
  #show heading.where(level: 1): it => block(
    margin: (top: 1.5em, bottom: 1em),
    text(weight: "bold", size: 1.4em, fill: rgb("#1d3557"), it.body)
  )
  ```
* **Raw Code Blocks**:
  ```typst
  #show raw.where(block: true): block.with(
    fill: luma(245),
    inset: 10pt,
    radius: 4pt,
    width: 100%
  )
  ```

---

## 3. Reusable Templates & Function Patterns

Define templates as functions accepting configuration and a trailing `body` content argument:

```typst
// template.typ
#let conf(
  title: "Untitled Document",
  authors: (),
  abstract: none,
  body
) = {
  set document(title: title, author: authors.map(a => a.name))
  set page(paper: "us-letter", margin: (x: 2cm, y: 2.5cm))
  set text(font: "Liberation Serif", size: 10.5pt)

  // Title block
  align(center)[
    #text(18pt, weight: "bold")[#title] \
    #v(1em)
    #grid(
      columns: (1fr,) * calc.min(3, authors.len()),
      gutter: 1em,
      ..authors.map(author => [
        *#author.name* \
        #text(9pt)[#author.email] \
        #text(9pt, fill: luma(100))[#author.affiliation]
      ])
    )
  ]

  if abstract != none {
    v(1.5em)
    align(center)[
      #block(width: 85%)[
        #text(weight: "bold")[Abstract] \
        #abstract
      ]
    ]
  }

  v(2em)
  body
}
```

**Applying the template**:
```typst
#import "template.typ": conf
#show: conf.with(
  title: "Modern Document Automation",
  authors: (
    (name: "Jane Doe", email: "jane@example.com", affiliation: "Research Lab"),
  ),
  abstract: [This document illustrates automated PDF typesetting with Typst.]
)

= Introduction
Welcome to the document!
```

---

## 4. Tables, Figures & Images

```typst
#figure(
  table(
    columns: (1fr, 2fr, auto),
    inset: 8pt,
    align: (left, left, center),
    stroke: (x, y) => if y == 0 { (bottom: 1pt + black) } else { (bottom: 0.5pt + luma(200)) },
    table.header([*Feature*], [*Description*], [*Status*]),
    [Compilation Speed], [Instant Rust-based rendering], [✓],
    [Package System], [Decentralized Universe modules], [✓],
    [Syntax], [Clean markup + embedded scripting], [✓],
  ),
  caption: [Comparison of Typst features]
) <table:features>
```

---

## 5. CLI Compilation & Build Workflows

* **Compile to PDF**:
  ```bash
  typst compile document.typ output.pdf
  ```
* **Watch Mode (Live reload upon changes)**:
  ```bash
  typst watch document.typ output.pdf
  ```
* **Compile to Images (PNG/SVG)**:
  ```bash
  typst compile --format png --ppi 300 document.typ output-{n}.png
  typst compile --format svg document.typ output-{n}.svg
  ```
* **Pandoc Markdown to Typst Engine**:
  ```bash
  pandoc document.md -o output.pdf --pdf-engine=typst
  pandoc document.md -o output.typ
  ```

---

## Best Practices Checklist

1. **Keep Markup Clean**: Separate layout templates (`template.typ`) from content (`main.typ`).
2. **Use Relative Units**: Use `em`, `%`, and `fr` for scalable sizing rather than hardcoded point sizes where responsiveness matters.
3. **Verify Fonts**: Ensure fonts specified in `#set text(font: ...)` are available on the compilation system or bundle them.
4. **Leverage Show-Set Rules**: Prefer `#show heading: set text(...)` for targeted property overrides.

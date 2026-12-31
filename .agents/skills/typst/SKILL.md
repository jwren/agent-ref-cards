---
name: typst
description: >-
  Expert guidance for writing, formatting, compiling, and templating Typst (.typ) documents and PDF generation pipelines (targeting Typst 0.15.1). Use this skill whenever the user is writing, modifying, debugging, or converting Typst documents, setting up Typst templates, using Pandoc with Typst engine, or compiling Typst files via the CLI.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Typst Expert Skill

This skill provides instructions, patterns, and best practices for creating, structuring, styling, and compiling documents with [Typst](https://typst.app/docs/) (a modern, fast, markup-based typesetting system). For quick data types, scripting syntax, and PDF/UA-1 snippets, see [references/cheatsheet.md](references/cheatsheet.md).

> [!NOTE]
> **Target Environment: Typst `0.15.1`** (`typst --version` → `typst 0.15.1`).
> Key 0.14–0.15 runtime behaviors that affect authoring in this repo:
> - **Tagged PDFs by default** (`krilla` PDF backend): pass `--pdf-standard ua-1` for strict PDF/UA-1 accessibility validation (requires `#set document(title: ...)`, non-skipped heading hierarchy `H1 → H2`, and `alt` text on images and math equations).
> - **Variable font naming (0.15+)**: Typst automatically trims `"Variable"`, `"Var"`, and `"VF"` suffixes from family names—always target `"Inter"`, not `"Inter Variable"`.
> - **Local bundled fonts**: `Makefile` passes `--root . --font-path assets/fonts --ignore-system-fonts` across all compile, watch, preview, and verify targets for strict cross-machine reproducibility. Avoid unbundled fallback names (`"Helvetica Neue"`, `"Arial"`, `"Menlo"`, `"Courier"`) — enforced by `make test-scripts` (`tests/test_repo_invariants.py`).
> - **Native PDF embedding (0.14+)**: External PDFs can be embedded directly with `#image("figure.pdf")` in standard PDF export (under `--pdf-standard ua-1`, convert embedded PDFs to SVG/PNG and provide `alt: "..."`).

---

## Core Concepts & Syntactic Modes

Typst has three primary syntactic modes:

1. **Markup Mode (Default)**: Normal text composition with lightweight formatting.
2. **Code Mode (Triggered with `#`)**: Evaluates expressions, variables, functions, and control flow (loops, conditionals).
3. **Math Mode (Delimited by `$ ... $`)**: Specialized syntax for mathematical formulas (inline `$x^2$` with no inner spaces, or block display `$ x^2 $` with spaces/newlines inside `$`).

---

## 1. Syntax Quick Reference

### Basic Formatting
* **Headings**: `= Heading 1`, `== Heading 2`, `=== Heading 3`
* **Text Styling**: `*Bold*`, `_Italics_`, `` `inline code` ``, `#strike[strikethrough]`, `#underline[underlined]`, `#highlight[highlighted]`
* **Non-Breaking Space**: `~` (e.g., `Section~1` or `18.0~pt` — **not** strikethrough!)
* **Lists**:
  * Unordered: `- Item 1`
  * Numbered: `+ Item 1`
  * Term/Definition: `/ Term: Definition description`
* **Labels and References**:
  * Label definition: `<sec:intro>` or `<fig:chart>`
  * Reference: `@sec:intro`, `@fig:chart`
* **Comments**: `// line comment` or `/* block comment (nestable) */`
* **Spacers & Dividers**: `#v(1em)`, `#h(10pt)`, `#line(length: 100%)`

### Math Mode
```typst
// Inline math: no spaces adjacent to $
Let $A = pi r^2$ be the area.

// Display math: requires spaces or newlines adjacent to $
$ sum_(k=1)^n k = (n(n+1)) / 2 $

$ mat(1, 2; 3, 4) $

$ f(x) = cases(
  x^2 & "if" x >= 0,
  -x  & "if" x < 0,
) $

// When compiling with `--pdf-standard ua-1`, attach alt text to equations:
#math.equation(block: true, alt: "Sum from k equals 1 to n of k", $sum_(k=1)^n k = (n(n+1)) / 2$)
```

---

## 2. Set Rules, Show Rules & Layout

### Document Setup (`#set`)
```typst
// PDF/XMP metadata for PDF/UA-1, PDF readers, and agents
#set document(
  title: "Document Title",
  author: "Author Name",
  description: "Concise document summary",
  keywords: ("Keyword 1", "Keyword 2"),
)

#set page(
  paper: "us-letter", // or "a4"
  margin: (x: 2cm, top: 2.5cm, bottom: 2.5cm),
  header: align(right)[#text(8pt, fill: luma(120))[Header Title]],
  // Inside `#set page(...)` (Code Mode), bare `context` is valid
  footer: context align(center)[#text(9pt)[#counter(page).display()]],
)

// Target bundled fonts directly so `--ignore-system-fonts` compiles with zero warnings
#set text(
  font: "Inter",
  size: 10pt,
  lang: "en",
)

#set par(
  justify: true, // Note: Set to false for narrow multi-column cards!
  leading: 0.65em,
  first-line-indent: 0em,
)

#set heading(numbering: "1.1")
```

### Show Rules (`#show`)

1. **Show-Set Rules & Scopable Overrides** (Override properties without blocking local `#set` overrides):
   ```typst
   #show heading: set text(fill: rgb("#1d3557"))

   // Prefer top-level #set underline(...) + #show link: underline
   // instead of #show link: underline.with(stroke: ...), so local
   // `#set underline(stroke: 0pt)` overrides still work!
   #set underline(stroke: 0.4pt + rgb("#1B4965").lighten(50%), offset: 1.5pt)
   #show link: set text(fill: rgb("#1B4965"))
   #show link: underline

   // Bind inline code to bundled Roboto Mono so it does not silently
   // fall back to Typst's embedded DejaVuSansMono
   #show raw: set text(font: "Roboto Mono", size: 8.4pt)
   ```

2. **Show Transformation Rules** (Replace or wrap matching elements):
   ```typst
   // Bottom-stroked sticky H1 heading (avoids the par.spacing gap
   // caused by placing #text(...) + #v(-...) + #line(...) inside one block)
   #show heading.where(level: 1): it => block(
     width: 100%,
     above: 1.05em,
     below: 0.55em,
     inset: (bottom: 2.5pt),
     stroke: (bottom: 0.8pt + rgb("#1d3557")),
     sticky: true,
   )[
     #text(weight: "bold", size: 10.2pt, fill: rgb("#1d3557"))[#upper(it.body)]
   ]

   // Semantic H2 heading excluded from PDF bookmarks via set rule
   #show heading.where(level: 2): set heading(outlined: false)
   #show heading.where(level: 2): it => block(
     width: 100%,
     above: 0.7em,
     below: 0.35em,
     sticky: true,
   )[#it.body]

   // Target raw code blocks
   #show raw.where(block: true): block.with(
     fill: luma(246),
     inset: 8pt,
     radius: 3pt,
     width: 100%,
   )
   ```

> [!TIP]
> **Deterministic Vertical Spacing & Mixed-Size Grid Baselines**:
> * Prefer explicit `block(above: ..., below: ...)[...]` over blank lines fighting negative `#v(...)` offsets (blank lines invoke Typst's default `1.2em` `par.spacing`).
> * In `#grid` rows mixing font sizes (e.g., `9.8pt` title + `8.5pt` right-aligned metadata), set `align: (left + bottom, right + bottom)` so text shares a clean baseline.

3. **Global Template Show Rules**:
   ```typst
   #show: doc => conf(title: "My Doc", doc)
   // Or with arguments:
   #show: conf.with(title: "My Doc")
   ```

---

## 3. The Context & Introspection System

> [!IMPORTANT]
> **`locate(loc => ...)` has been removed.** Modern Typst (`0.11+` through `0.15.1`) uses `context` to access document state, physical coordinates, and layout measurements. In **Markup Mode**, prefix with `#context`; inside **Code Mode** (e.g., `#set page(footer: context ...)`), bare `context` is valid.

### Reading Page Numbers & Counters
```typst
// Display current page number (Markup Mode requires `#context`)
#context counter(page).display()

// Display "Page X of Y"
#context [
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

Typst provides semantic table and grid layout primitives:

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
  [`/model`], [Switch active model endpoint], [CLI],
)
```

### Grid Layouts (Spatial Multi-Column Cards)
Unlike `table`, `#grid()` has no cell semantics or default borders, making it ideal for multi-column page partitioning:

```typst
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [ Left Card Content ],
  [ Right Card Content ],
)
```

---

## 6. Boxes, Blocks & Visual Containers

* **`box(...)`**: Inline container (does not break paragraphs; ideal for badges, pills, and keycaps).
* **`block(...)`**: Block-level container (accepts `above`/`below`, breaks, and fills entire column widths).

```typst
// Reusable keycap pill
#let kbd(k) = box(
  fill: luma(246),
  stroke: 0.4pt + luma(150),
  inset: (x: 2.5pt, y: 1.2pt),
  radius: 2pt,
  baseline: 0%,
  text(size: 6pt, weight: "bold", k),
)

// Bounded section card with clipping & alignment reset
#let card(title: none, body) = block(
  stroke: 0.4pt + luma(180),
  inset: 5pt,
  radius: 3pt,
  clip: true, // Clips contents to rounded corners
  width: 100%,
  [
    #set align(left + top) // Prevents outer #align(center + horizon) from leaking in
    #if title != none [
      #text(weight: "bold", size: 7.5pt)[#title]
      #v(2pt)
    ]
    #body
  ],
)
```

> [!TIP]
> **Container & Fold-Sheet Gotchas**:
> * **Reset Alignment Inside Centered Sheets**: When centering a cut sheet with `#align(center + horizon)[...]`, always add `#set align(left + top)` inside card boxes so descriptions and tables stay ragged-right.
> * **2-Sided Fold/Cut Card Pairs**: Avoid rounding inner shared corners (which creates a center V-notch). Use outer-only radii (`radius: (left: 3.18mm, right: 0pt)` and `(left: 0pt, right: 3.18mm)`), a single dashed center fold stroke (`dash: "dashed"`), and `clip: true` on both halves.

---

## 7. Data Loading (JSON, YAML, CSV, TOML, XML)

Typst natively reads structured data files without external preprocessors:

```typst
#let shortcuts = json("data/shortcuts.json")

#table(
  columns: (1fr, 2fr),
  table.header([*Key*], [*Action*]),
  ..shortcuts.map(s => ([#s.key], [#s.description])).flatten(),
)
```

---

## 8. CLI Compilation & Build Workflows (Typst `0.15.1`)

### Standard Compilation
* **Compile to PDF**:
  ```bash
  typst compile document.typ output.pdf
  ```
* **Watch Mode (Live auto-recompile)**:
  ```bash
  typst watch document.typ output.pdf
  ```

### Key CLI Flags (`0.15.1`)
* **Local Font Bundling (`--font-path`, `--ignore-system-fonts`)**:
  Bundle fonts locally (`assets/fonts`) and disable host system fonts (default in `Makefile` via `TYPST_FLAGS`) for strict cross-machine reproducibility:
  ```bash
  typst compile --root . --font-path assets/fonts --ignore-system-fonts src/agy/agy-ide-card.typ pdfs/agy-ide-card.pdf

  # Inspect exactly which font families Typst resolves under those flags
  typst fonts --font-path assets/fonts --ignore-system-fonts
  ```
  *(Pass `--ignore-embedded-fonts` as well if you want to exclude Typst's built-in `DejaVu Sans Mono`, `Libertinus Serif`, and `New Computer Modern`.)*
* **PDF Standards & Accessibility (`--pdf-standard`, `--no-pdf-tags`)**:
  Tagged PDFs are emitted by default. Enforce PDF/UA-1 accessibility (`ua-1`), archival PDF/A (`a-1b` through `a-4e`), or specific PDF versions (`1.4`–`2.0`):
  ```bash
  typst compile --root . --font-path assets/fonts --pdf-standard ua-1 src/doc.typ pdfs/doc.pdf
  ```
  *(Use `--no-pdf-tags` only when you explicitly want to strip PDF accessibility tags to minimize file size.)*
* **Image Output with Page Placeholders (`{p}`, `{0p}`, `{t}`)**:
  Exports individual pages as raster PNGs or SVGs (default `--ppi` is `144`):
  ```bash
  typst compile --root . --format png --ppi 150 --font-path assets/fonts src/agy/agy-ide-card.typ pdfs/page-{p}.png
  ```
* **Selective Page Export & Reproducible Timestamps (`--pages`, `--creation-timestamp`)**:
  ```bash
  typst compile --pages 1,3-5 --creation-timestamp 1700000000 doc.typ subset.pdf
  ```
* **Dynamic CLI Inputs (`--input`)**:
  Pass variables from scripts or Makefiles into the document (accessible via `sys.inputs`):
  ```bash
  typst compile --input version=v2026.12.20 --input draft=true doc.typ output.pdf
  ```
  Inside Typst:
  ```typst
  #let version = sys.inputs.at("version", default: read("/VERSION").trim())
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
   - In narrow columns (< 3.5 in / 90 mm), always use `set par(justify: false)`. Full justification causes wide word spacing ("rivers") and awkward hyphenation.
2. **Beware the Relative `em` Cascade**:
   - Avoid nesting relative font sizes (`0.81em` on `5.15pt` = `4.17pt`). Hardcode absolute point size floors (`6.0pt` for handouts, enforced in `src/template.typ` via `min-font-floor`).
3. **Use Flexible Spacing (`v(1fr)`)**:
   - Distribute vertical white space evenly using fractional spacing (`#v(1fr)`) to push footers cleanly to the page bottom.
4. **Automated Single-Page, Margin, Font, Clip, Metadata & Link Verification**:
   - Use this repository's `Makefile` and `.agents/skills/usability-of-cards/scripts/audit_card_fonts.py` to enforce 1-page budgets, the `>= 6.0 pt` legibility floor, zero `unknown`/`.notdef` glyphs, 4-edge printer margins (`>= 18.0 pt` / `0.25 in`), zero 2D text overlaps (`--max-overlap`, default `0.4 pt`), zero card clip-box overflows (`--max-clip-overflow`, default `0.5 pt`), embedded PDF metadata/version parity (`--version-file`, `--tool-versions`, `--release-cards`), and HTTPS `/URI` link hygiene:
   ```bash
   # Compile all handout and master cards into pdfs/ (with --ignore-system-fonts)
   make all

   # Verify all 1-page handouts (1-page PNG check + full PDF usability audit)
   make verify

   # Verbose 7-section per-card audit (includes bottom clearance & column balance)
   make audit

   # Run offline Python unit tests (auditor + release/version scripts + repo invariants)
   make test-scripts

   # Regenerate 100-PPI README preview PNGs
   make previews

   # Direct standalone PDF audit
   python3 .agents/skills/usability-of-cards/scripts/audit_card_fonts.py \
     --floor 6.0 --min-margin 18.0 --max-pages 1 \
     --version-file VERSION --tool-versions tool-versions.toml --release-cards release-cards.toml \
     pdfs/agy-ide-card.pdf
   ```
5. **Contrast & Tabular Numerals for Small Print**:
   - Keep `6.0pt` card copy at solid black or `luma(20–45)` (avoid light gray `luma(80+)` which fades in dim lighting or monochrome laser print), and render code or tabular data in bundled `Roboto Mono` or with `number-width: "tabular"`.

---

## Best Practices Checklist

1. **Clean Separation & Declarative Helpers**: Keep reusable styling and presets in `src/template.typ` (`#import "../template.typ": *`), use `kebab-case` identifiers, and keep content cards declarative.
2. **Bundled Fonts**: Always pass `--root . --font-path assets/fonts --ignore-system-fonts` (wired into `Makefile`), targeting bundled families directly (`"Inter"`, `"Roboto"`, `"Roboto Mono"`).
3. **PDF Metadata & Semantic Headings**: Declare `#set document(title: ..., author: ..., description: ...)` (handled by `ref-doc` in `src/template.typ` and verified against `VERSION` + `tool-versions.toml` by `make verify`), use `sticky: true` on section headings, and supply `alt` text on images and equations whenever `--pdf-standard ua-1` is enabled.
4. **Context for Introspection**: Always use `#context` (Markup Mode) or `context` (Code Mode) for counters, state, `query()`, and `measure()`. Never use removed `locate()`.
5. **Print & Usability Verification**: Run `make test-scripts` and `make verify` (1-page conformance, `>= 6.0 pt` font floor, zero `unknown`/`.notdef` glyphs, `>= 18.0 pt` 4-edge printer margins, zero 2D overlaps, zero clip-box overflows, metadata parity, and HTTPS `/URI` hygiene) before shipping.

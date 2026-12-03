---
name: usability-of-cards
description: >-
  Usability and design guidelines, typography standards, layout principles, and verification workflows for printable technical reference cards and cheat sheets. Use whenever designing, reviewing, or optimizing reference cards (Typst/PDF) for print readability, visual hierarchy, ergonomics, and physical desk usability.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Usability of Cards (Print & Technical Reference Card Design Guide)

This skill provides comprehensive ergonomic, typographic, layout, and visual usability guidelines for designing **printable quick reference cards, cheat sheets, and desk reference cards**. It is tailored for single-page and multi-column technical documents (such as Typst templates, IDE keymaps, CLI reference cards, and laminated cheat sheets).

---

## 1. Core Ergonomic Principles: Physical Context & Reading Distance

Printable reference cards are used in fundamentally different environments than on-screen documentation:

| Parameter | Desk Reference (Flat next to keyboard) | Handheld / Pocket Sheet | Wall Poster / Pinboard |
| :--- | :--- | :--- | :--- |
| **Typical Distance** | **45 – 65 cm (18 – 25 in)** (Arm's length) | 30 – 40 cm (12 – 16 in) | 100 – 150 cm (3 – 5 ft) |
| **Viewing Angle** | **30° – 60° oblique angle** (foreshortened) | Direct 90° normal angle | Direct 90° normal angle |
| **Lighting** | Variable ambient office / desk lamp | Direct task light | Ambient room lighting |
| **User State** | Active typing / coding; **rapid glance** | Reading / studying | Occasional lookup |

> [!IMPORTANT]
> **The Foreshortening Effect**: Because a desk card lies flat beside a keyboard, vertical letter proportions are visually compressed by $30\%\text{--}50\%$ from the user's perspective.
> * Thin and Hairline font weights (100–200) vanish.
> * Text smaller than **6.0 pt** requires leaning forward or picking up the card, destroying the ergonomic benefit of an at-a-glance reference.

---

## 2. Typographic Hierarchy & Point Size Benchmarks

Empirical analysis of industry-standard reference cards (JetBrains IntelliJ IDEA Default Keymap, Microsoft VS Code Reference Sheets, GNU Emacs Refcards, and DZone Refcardz) establishes the following sizing standards:

### Typographic Size Matrix

| Document Element | Recommended Size | Industry Standard (JetBrains / VS Code) | Hard Minimum Floor | Typographic Weight & Style |
| :--- | :--- | :--- | :--- | :--- |
| **Document Title** | **11.0 – 12.0 pt** | 11.0 pt (JetBrains) / 12.0 pt (VS Code) | 10.0 pt | Bold / SemiBold |
| **Card / Section Header** | **7.2 – 9.0 pt** | 7.0 pt Bold Caps (JetBrains) / 10.0 pt (VS Code) | **7.0 pt Bold** | Bold, high-contrast or inverted banner |
| **Subsection Header** | **6.6 – 7.2 pt** | 7.0 pt Bold | 6.5 pt Bold | Bold / Medium |
| **Body Descriptions** | **6.5 – 7.2 pt** | **7.0 pt** (Gotham-Light / Segoe UI) | **6.0 pt** | Regular / Light, high contrast |
| **Keystroke / Command Trigger** | **6.5 – 7.2 pt** | **7.0 pt** (Gotham-Medium / ArialMT) | **6.0 pt** | Bold or Monospace pill |
| **Code Blocks / Syntax** | **6.0 – 6.8 pt** | Monospace with 0.3pt border | **5.8 pt** | Consolas, Roboto Mono, JetBrains Mono |
| **Scope Tags & Badges** | **5.6 – 6.2 pt** | `cli`, `ide`, `all`, status tags | **5.5 pt** | Bold, framed pill |
| **Footers / URLs / Metadata** | **5.5 – 6.2 pt** | 6.0 pt (JetBrains) | **5.2 pt** | Regular, muted luma |

---

## 3. The 6.0 pt Absolute Legibility Floor & The "Shrink-to-Fit" Trap

### The Anti-Pattern: "Shrink-to-Fit"
When authors attempt to fit too much content onto a single page, a common failure mode is progressively scaling down the global font size (`6.2pt -> 5.15pt -> 4.5pt`). This produces an unreadable card on paper.

### Physical Printing Limitations:
1. **Dot Gain & Toner Spread**: Desktop laser printers (600–1200 DPI) and inkjet printers deposit toner/ink that expands slightly on standard paper fibers. Below 6.0 pt, closed letter counters (`e`, `a`, `o`, `s`, `8`, `B`, `@`) fill in and become solid ink blobs.
2. **Relative Sizing Cascades in Typst**: If base font size is set to `5.15pt`, child helpers using relative `em` multipliers (e.g. `kbd(0.86em)` or `tag(0.81em)`) cascade down to **4.17 pt – 4.4 pt**, rendering badges completely illegible.

### The Remedy: Concise Telegraphic Curation
Instead of shrinking fonts below 6.0 pt, **curate and condense the prose**:

```diff
- [/init] Analyzes project and creates starter CLAUDE.md context file. (63 chars, wraps to 3 lines)
+ [/init] Analyze project & generate starter `CLAUDE.md` (47 chars, fits on 1–2 lines)

- [/compact] Summarizes conversation history to preserve key context and reduce token usage.
+ [/compact] Compact history & prune tokens while keeping key context

- [/permissions] Manages fine-grained tool authorization rules (allow, ask, deny).
+ [/permissions] Manage fine-grained tool permissions (`allow`/`ask`/`deny`)
```

* **Use Action Verbs**: Start descriptions with imperative verbs (*Open*, *Toggle*, *Search*, *Inspect*, *Clear*).
* **Eliminate Filler**: Strip phrases like "Allows you to", "This command will", "Used for".
* **Prune Low-Utility Items**: Move obscure, single-use configuration commands to online docs; reserve reference cards for high-frequency commands and keys.

---

## 4. Typography & Font Selection Standards

### Font Characteristics for Small-Print Readability
1. **Large x-Height**: The height of lowercase letters (`x`, `o`, `e`) relative to capital letters should be high (e.g., *Roboto*, *Segoe UI*, *Inter*, *Helvetica Neue*).
2. **Open Counters**: Ensure ample interior space inside loops (`c`, `e`, `s`, `a`) to resist clogging.
3. **Stroke Contrast**: Avoid fonts with extreme thick/thin transitions (like Didone/Bodoni). Low-contrast grotesque or humanist sans-serifs survive low-resolution printing far better.
4. **Monospaced Font Disambiguation**: Code fonts must have unmistakable distinctions between:
   - Digit `0` (slashed or dotted) vs. Capital `O`
   - Digit `1` vs. Lowercase `l` vs. Capital `I`
   - Backtick ``` ` ``` vs. Apostrophe `'`
   - Recommended: *Roboto Mono*, *JetBrains Mono*, *Consolas*, *Menlo*.

---

## 5. Layout, Grid, and Information Architecture

### Page Geometry & Columnization
* **Formats**: US Letter (`8.5 x 11 in` / `215.9 x 279.4 mm`) or A4 (`8.27 x 11.69 in` / `210 x 297 mm`).
* **Landscape Orientation (3 or 4 Columns)**:
  - The gold standard for desk reference sheets (JetBrains, VS Code, GNU Emacs).
  - Column width: **2.8 – 3.5 in (70 – 90 mm)**.
  - Keeps lines short (35–50 characters per line), minimizing eye tracking fatigue when glancing between screen and desk.
* **Portrait Orientation (2 Columns)**:
  - Best for clipboards, standing document holders, or binders.
  - Column width: **3.6 – 4.0 in (90 – 100 mm)**.

### Margins & Gutters
* **Outer Margins (Printer-Safe Standard)**: **`0.25 – 0.38 in (6.35 – 9.5 mm / 18 – 27 pt)`**.
  - Recommended Typst settings: `margin: (x: 0.60cm, top: 0.62cm, bottom: 0.62cm)`.
* **Column Gutter**: `3.0 – 5.0 mm (8 – 14 pt)`. Too narrow (< 2mm) causes adjacent columns to visually blend; too wide (> 8mm) wastes space.
* **Line Leading (Vertical Spacing)**:
  - Optimal: **`1.15x – 1.30x`** of font size (e.g., `6.5 pt` font with `0.30em – 0.35em` leading in Typst).
  - Less than `1.1x`: Ascenders and descenders collide.
  - Greater than `1.4x`: Destroys vertical density.

### Physical Printer Hardware Margins & Non-Printable Gripper Zones
> [!WARNING]
> **Beware the Mechanical Feed Roller / Gripper Exclusion Zone!**
> Most office and consumer laser/inkjet printers (**Brother**, HP, Canon, Epson, Xerox) have physical paper-handling rollers and drum grippers that cannot apply toner within **0.17 to 0.25 inches (4.3 to 6.35 mm)** of the paper edges.
> 
> * **Brother Laser Printers**: Typically enforce a hardware unprintable margin of **`0.17" – 0.25"` (~4.3 mm – 6.35 mm / 12 – 18 pt)** on top, bottom, and sides.
> * **The "Chopped Header" Trap**: Setting digital page margins below `0.50 cm` (e.g., `0.28 cm / 2.8 mm`) will look fine on screen, but the physical printer will **cut off the top title bar** or bottom footnotes when printed at 100% scale ("Actual Size").
> * **The 0.25 in / 18 pt Gold Standard**: Always maintain at least **`0.25 in` (`6.35 mm` / `18.0 pt` / `~0.62 cm`)** clearance from all outer page boundaries. This prevents clipping without forcing users to use lossy "Fit to Printable Area" scaling (which shrinks fonts by 4–6%).

### Text Justification Rule: Ragged Right Only
> [!CAUTION]
> **Never use `set par(justify: true)` in narrow reference card columns!**
> In narrow table cells or columns (< 3.5 inches), full justification generates severe "rivers" of white space, awkward word stretching, and ugly hyphenation.
> Always use `set par(justify: false)` (left-aligned / ragged right).

---

## 6. Table & Shortcut Pairing Ergonomics

Technical cards pair a **Trigger (Key / Flag / Command)** with an **Action (Description / Behavior)**.

### Ergonomic Column Ordering
* **Pattern A: Trigger on Left, Action on Right**
  - Best for lookup by shortcut (*"What does `Ctrl+Alt+L` do?"* or terminal CLI command lists like `/goal`, `/review`).
  - Standard for JetBrains, Vim, Emacs.
* **Pattern B: Action on Left, Trigger on Right**
  - Best for task-oriented search (*"How do I format code?"* $\rightarrow$ scan actions $\rightarrow$ find `Shift+Alt+F`).
  - Standard for VS Code.

### Table Vertical Alignment (`align: top`)
When a description wraps to 2 or 3 lines, align table cells to **`top`**, not `horizon` (vertical center). Top alignment ensures the command/shortcut key remains visually anchored to the *first line* of the description rather than floating awkwardly in the middle.

### Row Dividers & Alternating Fills
* Use subtle bottom borders: `0.2pt + luma(200)` or `0.25pt + border-color`.
* Avoid heavy, dark grid borders (e.g. `1pt black` on every cell), which add visual noise.
* Optional alternating row background: `fill: (x, y) => if calc.even(y) { luma(253) } else { none }`.

---

## 7. Contrast, Grayscale & Monochrome Laser Compliance

Most office cheat sheets are printed on **monochrome black-and-white laser printers**.

### Grayscale Luminance Rules
* **Body Text**: Must be solid `black` (`luma(0)`) or near-black (`luma(20..40)`). Never use light gray text (`luma > 100`) for body copy.
* **Pills & Badges (`kbd`, `tag`)**:
  - Fill: `luma(244..248)` (subtle off-white / light gray).
  - Border: `0.3pt – 0.5pt` with `luma(130..160)` (defined, crisp boundary).
  - Text: `black` or `luma(10..20)` bold.
* **Colored Accents**:
  - If using color (e.g., blue, green, red, amber), choose shades with **at least 60% tonal contrast** against white so they photocopy and print crisply in black-and-white.
  - Test by converting the PDF to grayscale or viewing in a B&W print preview.

---

## 8. Physical Substrates, Finishing & Desk Usability

For durable desk cards, physical material selection affects legibility:

### Paper Stock
* **Avoid standard 20 lb (75 gsm) copy paper**: Prone to curling, creases, and ink show-through on double-sided cards.
* **Recommended Single Sheets**: **28 lb – 32 lb (105 – 120 gsm)** smooth laser paper (crisp toner adhesion, high brightness).
* **Heavyweight / Cardstock**: **65 lb – 80 lb cover (175 – 215 gsm)** cardstock for rigid, stand-alone desk reference cards.

### Lamination & Glare Prevention
* **Matte vs. Glossy**: **Always use Matte lamination** for reference cards placed next to monitors. Glossy lamination causes intense specular glare under desk lamps and overhead fluorescent lighting, completely obscuring 6–7pt text.
* **Lamination Margin**: When designing a card intended for heat-seal pouch lamination, preserve at least **0.15 in (4 mm)** outer blank margin so the thermal laminate edge seal does not pinch or distort printed text.

### Tri-Fold Panel Geometry
When designing a landscape 3-panel folding card (like JetBrains keymap):
* The **inside flap** must be engineered slightly narrower (`0.06 – 0.12 in` / `1.5 – 3.0 mm` less) than the middle and outer panels so the card folds flat without buckling.

---

## 9. Usability Verification Checklist & Automated Font Audit

Before finalizing any reference card, execute this verification workflow:

### Checklist
- [ ] **Physical Print Test**: Printed at **100% scale** ("Actual Size", no "fit to printable area") on a physical printer.
- [ ] **Hardware Margin Safety**: Outer margins are $\ge 0.25\text{ in}$ ($6.35\text{ mm} / 18.0\text{ pt}$) so Brother/HP feed rollers never clip headers or footers.
- [ ] **Arm's-Length Glance Test**: Placed on a desk next to a keyboard; readable from 50 cm without leaning forward.
- [ ] **Absolute Legibility Floor**: Zero body text or keycaps below **6.0 pt**.
- [ ] **Telegraphic Phrasing**: All descriptions start with action verbs and omit wordy boilerplate.
- [ ] **Ragged Right Layout**: `justify: false` enabled across all multi-column text.
- [ ] **Top Row Alignment**: Table cells aligned to `top` so multi-line wraps don't misalign keycaps.
- [ ] **Monochrome Verification**: Contrast remains crisp when printed or previewed in pure grayscale.
- [ ] **Single-Page Conformance**: Typst output compiles to exactly 1 page with no spillover.

### Executing the Automated Font & Margin Audit Script
A standalone CLI script is provided in this skill at [`scripts/audit_card_fonts.py`](scripts/audit_card_fonts.py) that validates font legibility floors, printer margin clearances, and page counts:

```bash
# Run audit against any compiled PDF (validates 6.0 pt font floor & 18 pt / 0.25 in margin safety)
.agents/skills/usability-of-cards/scripts/audit_card_fonts.py pdfs/agy-ide-card.pdf

# Test with custom minimum floor or margin threshold
.agents/skills/usability-of-cards/scripts/audit_card_fonts.py pdfs/claude-code-card.pdf --floor 6.5 --min-margin 18.0
```

---

## 10. Remediation Guide: Fixing Sub-6pt Cards

If an existing card fails the font audit (e.g. base font set to `5.15pt`, with child elements dropping down to `3.5pt – 4.5pt`):

1. **Step 1: Set Base Font Size to $\ge 6.2\text{--}6.5\text{ pt}$**:
   In the card's `#show: ref-doc.with(...)`, set `font-size: 6.2pt` (minimum) or `6.5pt` (ideal).
2. **Step 2: Replace Relative `em` Helpers with Point Floors**:
   In `template.typ`, ensure pill and badge helpers (`#kbd`, `#tag`, `#codeblock`) do not drop below `5.5pt`:
   ```typst
   // Ensure keycaps have a hard minimum size floor
   #let kbd(k, size: 5.8pt) = box(...)
   ```
3. **Step 3: Apply Telegraphic Curation**:
   - Shorten multi-line descriptions into single-line imperative phrases.
   - Example: Instead of `"Summarizes conversation history to preserve key context and reduce token usage."` (3 wrapped lines), write `"Compact history & prune tokens"` (1 line).
4. **Step 4: Prune Esoteric Commands**:
   - If a card still overflows onto page 2, do not shrink the font. Remove redundant, single-use administrative commands (e.g. `/logout`, `/bug`) and direct users to `/help`.
5. **Step 5: Disable Par Justification**:
   - Ensure `set par(justify: false)` is set so narrow columns don't form unsightly whitespace rivers.


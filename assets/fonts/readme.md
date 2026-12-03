<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Font Assets & Reference Card Workflow

This directory contains TrueType (`.ttf`) and OpenType (`.otf`) font families downloaded from official Google Fonts and CTAN repositories to ensure consistent typography and deterministic compilation when compiling printable reference cards with Typst.

---

## 1. Metadata, Provenance & Ingestion (Where, When & How)

* **Where (Source Repositories & Upstream Mirrors)**:
  - **Google Fonts Repository**: [`github.com/google/fonts`](https://github.com/google/fonts) (including open-source variable Google Sans under `ofl/googlesans/`)
  - **CTAN Repository**: [`ctan.org/pkg/newcomputermodern`](https://ctan.org/pkg/newcomputermodern) via MIT mirror [`mirrors.mit.edu/CTAN`](https://mirrors.mit.edu/CTAN)
* **When**:
  - Initial bundle (`Roboto.ttf`, `RobotoMono.ttf`, `OpenSans.ttf`, `Inter.ttf`): August 26, 2026
  - Editorial, display, math, and Google Sans (SIL OFL 1.1) additions: October 25, 2026
* **How (Download & Reproduction Script)**:
  Downloaded via `curl` from the repository root:
  ```bash
  # Google Fonts: Core UI, Display & Editorial (SIL OFL 1.1)
  curl -fsSL -o assets/fonts/Roboto.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/roboto/Roboto%5Bwdth,wght%5D.ttf"
  curl -fsSL -o assets/fonts/RobotoMono.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/robotomono/RobotoMono%5Bwght%5D.ttf"
  curl -fsSL -o assets/fonts/OpenSans.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/opensans/OpenSans%5Bwdth,wght%5D.ttf"
  curl -fsSL -o assets/fonts/Inter.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/inter/Inter%5Bopsz,wght%5D.ttf"
  curl -fsSL -o assets/fonts/SourceSerif4.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/sourceserif4/SourceSerif4%5Bopsz,wght%5D.ttf"
  curl -fsSL -o assets/fonts/PlusJakartaSans.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/plusjakartasans/PlusJakartaSans%5Bwght%5D.ttf"
  curl -fsSL -o assets/fonts/RobotoCondensed.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/robotocondensed/RobotoCondensed%5Bwght%5D.ttf"
  curl -fsSL -o assets/fonts/GoogleSans.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/googlesans/GoogleSans%5BGRAD,opsz,wght%5D.ttf"
  curl -fsSL -o assets/fonts/GoogleSansItalic.ttf "https://raw.githubusercontent.com/google/fonts/main/ofl/googlesans/GoogleSans-Italic%5BGRAD,opsz,wght%5D.ttf"

  # CTAN: New Computer Modern & Math
  curl -fsSL -o assets/fonts/NewCM10-Regular.otf "https://mirrors.mit.edu/CTAN/fonts/newcomputermodern/otf/NewCM10-Regular.otf"
  curl -fsSL -o assets/fonts/NewCMMath-Regular.otf "https://mirrors.mit.edu/CTAN/fonts/newcomputermodern/otf/NewCMMath-Regular.otf"
  ```
* **License**: [SIL Open Font License, Version 1.1 (OFL-1.1)](https://openfontlicense.org) — see [`LICENSE-OFL.txt`](./LICENSE-OFL.txt)

---

## 2. Included Fonts

| Font File | Font Family | Upstream Source & Path | Description |
| :--- | :--- | :--- | :--- |
| `Roboto.ttf` | **Roboto** | Google Fonts: `ofl/roboto/Roboto[wdth,wght].ttf` | Google's flagship variable sans-serif interface font (Thin through Black). |
| `RobotoMono.ttf` | **Roboto Mono** | Google Fonts: `ofl/robotomono/RobotoMono[wght].ttf` | Google's monospaced font family for code syntax and command keys. |
| `OpenSans.ttf` | **Open Sans** | Google Fonts: `ofl/opensans/OpenSans[wdth,wght].ttf` | Highly legible humanist sans-serif typeface by Steve Matteson / Google. |
| `Inter.ttf` | **Inter** | Google Fonts: `ofl/inter/Inter[opsz,wght].ttf` | Variable optical-size UI typeface designed by Rasmus Andersson. |
| `SourceSerif4.ttf` | **Source Serif 4** | Google Fonts: `ofl/sourceserif4/SourceSerif4[opsz,wght].ttf` | Variable optical-size book/editorial serif. |
| `PlusJakartaSans.ttf` | **Plus Jakarta Sans** | Google Fonts: `ofl/plusjakartasans/PlusJakartaSans[wght].ttf` | Variable geometric display sans-serif. |
| `RobotoCondensed.ttf` | **Roboto** (`stretch: 75%`) | Google Fonts: `ofl/robotocondensed/RobotoCondensed[wght].ttf` | High-density sans-serif for compact cheat sheets. |
| `NewCM10-Regular.otf` | **New Computer Modern** | CTAN: `fonts/newcomputermodern/otf/NewCM10-Regular.otf` | Academic book serif for mathematical papers. |
| `NewCMMath-Regular.otf` | **New Computer Modern Math** | CTAN: `fonts/newcomputermodern/otf/NewCMMath-Regular.otf` | OpenType math font with symbol & formula layout tables. |
| `GoogleSans.ttf`, `GoogleSansItalic.ttf` | **Google Sans** | Google Fonts: `ofl/googlesans/GoogleSans[GRAD,opsz,wght].ttf` | Open-source SIL OFL 1.1 variable geometric sans-serif for headers and branding. |

### Font Ingestion & Typst Syntax Nuances

* **Roboto Condensed Family Name Gotcha**: Upstream Google Fonts defines `RobotoCondensed.ttf` with internal family name `"Roboto"`. If specifying `#set text(font: "Roboto Condensed")`, Typst emits a warning: `unknown font family: roboto condensed`. Instead, use:
  ```typst
  #set text(font: "Roboto", stretch: 75%)
  ```
  Typst will automatically select the condensed width axis.
* **Source Serif 4**: Use `#set text(font: "Source Serif 4")`. Supports variable optical sizing (`opsz: 8pt` through `60pt`) and weights (`weight: 200` to `900`).
* **Plus Jakarta Sans**: Use `#set text(font: "Plus Jakarta Sans")`.
* **Google Sans**: Use `#set text(font: "Google Sans")` (variable optical-size, grade, and weight axes in `GoogleSans.ttf` / `GoogleSansItalic.ttf`).
* **New Computer Modern & Math**:
  ```typst
  #set text(font: "New Computer Modern")
  #show math.equation: set text(font: "New Computer Modern Math")
  ```

---

## 3. Reference Card Architecture: Master vs. Handout Cards

The repository maintains two distinct versions for each tool family (Antigravity, Claude Code, and Codex):

* **Master Catalog Cards (`*-master-card.typ`)**:
  - Serves as the complete master list with everything on it (commands, flags, settings, workflows).
  - When you have a new idea or feature to capture going forward, add it directly to the respective master file.
  - Not constrained by single-page physical print limits.
* **Quick Reference Handout Cards (`*-card.typ`)**:
  - The focused, highly readable single-page cheat sheets designed to be printed and handed out.
  - Pull contents over from the respective master card as needed, curating for high-frequency daily use while strictly adhering to the 1-page layout constraint and usability typography standards ($\ge 6.0\text{ pt}$ legibility floor, $\ge 0.25\text{ in}$ printer margins).

---

## 4. Typst Compilation Instructions

When compiling documents that use these fonts, pass `--root .` and `--font-path assets/fonts` so Typst loads the local font assets from the repository root:

```bash
# Compile 1-page handout card
typst compile --root . --font-path assets/fonts src/agy/agy-ide-card.typ pdfs/agy-ide-card.pdf

# Compile master card
typst compile --root . --font-path assets/fonts src/agy/agy-master-card.typ pdfs/agy-master-card.pdf

# Verify exact 1-page layout on the handout card
typst compile --root . --font-path assets/fonts --format png --ppi 150 src/agy/agy-ide-card.typ pdfs/page-check-{p}.png && ls -lh pdfs/page-check* && rm -f pdfs/page-check*
```

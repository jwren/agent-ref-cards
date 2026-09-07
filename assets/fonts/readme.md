# Font Assets & Reference Card Workflow

This directory contains TrueType (`.ttf`) font families downloaded from the official Google Fonts repository to ensure consistent, authentic Google typography when compiling printable reference cards with Typst.

---

## 1. Metadata & Source

* **Source Repository**: Official Google Fonts Open Source Repository ([google/fonts](https://github.com/google/fonts))
* **Downloaded On**: August 26, 2026
* **License**: [SIL Open Font License, Version 1.1 (OFL-1.1)](https://openfontlicense.org)

---

## 2. Included Fonts

| Font File | Font Family | Upstream Path | Description |
| :--- | :--- | :--- | :--- |
| `Roboto.ttf` | **Roboto** | `ofl/roboto/Roboto[wdth,wght].ttf` | Google's flagship variable sans-serif interface font (Thin through Black). |
| `RobotoMono.ttf` | **Roboto Mono** | `ofl/robotomono/RobotoMono[wght].ttf` | Google's monospaced font family for code syntax and command keys. |
| `OpenSans.ttf` | **Open Sans** | `ofl/opensans/OpenSans[wdth,wght].ttf` | Highly legible humanist sans-serif typeface by Steve Matteson / Google. |
| `Inter.ttf` | **Inter** | `ofl/inter/Inter[opsz,wght].ttf` | Variable optical-size UI typeface designed by Rasmus Andersson. |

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

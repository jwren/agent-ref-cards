# Font Assets

This directory contains TrueType (`.ttf`) font families downloaded from the official Google Fonts repository to ensure consistent, authentic Google typography when compiling printable reference sheets with Typst.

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

## 3. Typst Compilation Instructions

When compiling documents that use these fonts, pass `--font-path assets/fonts` so Typst loads the local font assets:

```bash
# Compile PDF with local font assets
typst compile --font-path assets/fonts src/agy-sheet.typ pdfs/agy-sheet.pdf

# Verify exact 1-page layout
typst compile --font-path assets/fonts --format png --ppi 150 src/agy-sheet.typ pdfs/page-check-{p}.png && ls -lh pdfs/page-check* && rm -f pdfs/page-check*
```

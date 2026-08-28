# agentic-slash-cmds

Modern, automated Markdown-to-PDF and Typst typesetting pipeline for developer workflows.

---

## Prerequisites

Ensure both **Typst** and **Pandoc** are installed and available on your system's `PATH`:

```bash
# macOS (Homebrew)
brew install typst pandoc
```

Verify the installation:
```bash
typst --version
pandoc --version
```

---

## Directory Structure

```text
.
├── assets/         # Project assets (fonts, icons, etc.)
│   └── fonts/      # Bundled font families (Roboto, Roboto Mono, Inter, Open Sans)
├── src/            # Source Typst (.typ) and Markdown (.md) documents
├── pdfs/           # Generated PDF outputs (ignored by Git)
├── .agents/skills/ # Custom Agent Skills for automated workflows
└── README.md
```

---

## Usage

All compiled PDF outputs are directed into the [`pdfs/`](./pdfs/) directory.

### 1. Compile Sheets

* **Antigravity Quick Reference Sheet**:
  ```bash
  typst compile --font-path assets/fonts src/agy-sheet.typ pdfs/agy-sheet.pdf
  ```
* **Claude Code Quick Reference Sheet**:
  ```bash
  typst compile --font-path assets/fonts src/claude-code-sheet.typ pdfs/claude-code-sheet.pdf
  ```
* **OpenAI Codex Quick Reference Sheet**:
  ```bash
  typst compile --font-path assets/fonts src/codex-sheet.typ pdfs/codex-sheet.pdf
  ```

### 2. Live Preview / Watch Mode

Typst features instant recompilation upon saving changes:

```bash
typst watch --font-path assets/fonts src/agy-sheet.typ pdfs/agy-sheet.pdf
# or
typst watch --font-path assets/fonts src/claude-code-sheet.typ pdfs/claude-code-sheet.pdf
# or
typst watch --font-path assets/fonts src/codex-sheet.typ pdfs/codex-sheet.pdf
```

### 3. Compile Markdown via Pandoc with Typst Engine

You can also convert standard Markdown documents directly into PDFs powered by the Typst layout engine:

```bash
pandoc src/example.md -o pdfs/example.pdf --pdf-engine=typst
```

Or export Markdown directly to native `.typ` source:
```bash
pandoc src/example.md -o src/example.typ
```

### 4. Compile All Documents in `src/` (Batch)

To compile every `.typ` file in `src/` to `pdfs/`:

```bash
for file in src/*.typ; do
  [ -e "$file" ] || continue
  name=$(basename "$file" .typ)
  typst compile --font-path assets/fonts "$file" "pdfs/${name}.pdf"
done
```

---

## Useful Typst Commands

* **List available fonts (including local project fonts):**
  ```bash
  typst fonts --font-path assets/fonts
  ```
* **Export pages as PNG images:**
  ```bash
  typst compile --font-path assets/fonts --format png --ppi 300 src/agy-sheet.typ pdfs/agy-sheet-{p}.png
  ```
* **Export pages as SVG:**
  ```bash
  typst compile --font-path assets/fonts --format svg src/agy-sheet.typ pdfs/agy-sheet-{p}.svg
  ```

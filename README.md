# agent-ref-cards

Modern, automated Markdown-to-PDF and Typst typesetting pipeline for AI Agent Reference Cards.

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
├── src/            # Source Typst (.typ), templates, and Markdown (.md) documents
│   ├── template.typ        # Reusable typography and layout template component library
│   ├── agy/                # Google Antigravity card sources
│   │   ├── agy-card.typ        # Antigravity Quick Reference Card
│   │   └── agy-master-card.typ # Antigravity Master Reference Card
│   ├── claude/             # Anthropic Claude Code card source
│   │   └── claude-code-card.typ
│   └── codex/              # OpenAI Codex CLI card source
│       └── codex-card.typ
├── pdfs/           # Generated PDF outputs (ignored by Git)
│   ├── agy-card.pdf
│   ├── agy-master-card.pdf
│   ├── claude-code-card.pdf
│   └── codex-card.pdf
├── .agents/skills/ # Custom Agent Skills for automated workflows
├── Makefile        # Automated build and verification workflows
└── README.md
```

---

## Usage

All compiled PDF outputs are directed into the [`pdfs/`](./pdfs/) directory.

### Antigravity Card Architecture: Master vs. Handout

The Antigravity reference card system is organized into two companion documents:

* **`src/agy/agy-master-card.typ` (Master Knowledge Base & Idea Capture)**:
  - The comprehensive, living master catalog containing every command, flag, workflow, lifecycle state, setting, and idea.
  - When new features or concepts arise, capture them directly here. It is not restricted by single-page print limits.
* **`src/agy/agy-card.typ` (Curated 1-Page Handout)**:
  - The focused, highly readable single-page reference card designed to be physically printed and handed out.
  - Content is curated and pulled over from the master card as needed, strictly complying with the 1-page layout budget and typography usability standards ($\ge 6.0\text{ pt}$ legibility floor).

### Quick Build with Make

```bash
make all      # Compile all reference cards
make agy      # Compile both Antigravity cards (quick & master)
make verify   # Verify 1-page constraints
make clean    # Clean output PDFs
```

### 1. Compile Reference Cards (CLI)

* **Google Antigravity Reference Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/agy/agy-card.typ pdfs/agy-card.pdf
  ```
* **Google Antigravity Master Reference Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/agy/agy-master-card.typ pdfs/agy-master-card.pdf
  ```
* **Claude Code Reference Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/claude/claude-code-card.typ pdfs/claude-code-card.pdf
  ```
* **OpenAI Codex Reference Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/codex/codex-card.typ pdfs/codex-card.pdf
  ```

### 2. Live Preview / Watch Mode

Typst features instant recompilation upon saving changes:

```bash
make watch-agy
# or
make watch-agy-master
# or
make watch-claude
# or
make watch-codex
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

### 4. Compile All Reference Cards in `src/` (Batch)

To compile every reference card in `src/` to `pdfs/`:

```bash
for file in src/*/*-card.typ; do
  [ -e "$file" ] || continue
  name=$(basename "$file" .typ)
  typst compile --root . --font-path assets/fonts "$file" "pdfs/${name}.pdf"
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
  typst compile --root . --font-path assets/fonts --format png --ppi 300 src/agy/agy-card.typ pdfs/agy-card-{p}.png
  ```
* **Export pages as SVG:**
  ```bash
  typst compile --root . --font-path assets/fonts --format svg src/agy/agy-card.typ pdfs/agy-card-{p}.svg
  ```

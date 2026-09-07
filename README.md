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
│   │   ├── agy-ide-card.typ    # Antigravity IDE Quick Reference Card (1-Page Handout)
│   │   └── agy-master-card.typ # Antigravity Master Reference Card (Comprehensive Catalog)
│   ├── claude/             # Anthropic Claude Code card sources
│   │   ├── claude-code-card.typ        # Claude Code Quick Reference Card (1-Page Handout)
│   │   └── claude-code-master-card.typ # Claude Code Master Reference Card (Comprehensive Catalog)
│   └── codex/              # OpenAI Codex CLI card sources
│       ├── codex-card.typ        # Codex CLI Quick Reference Card (1-Page Handout)
│       └── codex-master-card.typ # Codex CLI Master Reference Card (Comprehensive Catalog)
├── pdfs/           # Generated PDF outputs (ignored by Git)
│   ├── agy-ide-card.pdf
│   ├── agy-master-card.pdf
│   ├── claude-code-card.pdf
│   ├── claude-code-master-card.pdf
│   ├── codex-card.pdf
│   └── codex-master-card.pdf
├── .agents/skills/ # Custom Agent Skills for automated workflows
├── Makefile        # Automated build and verification workflows
└── README.md
```

---

## Usage

All compiled PDF outputs are directed into the [`pdfs/`](./pdfs/) directory.

### Reference Card Architecture: Master vs. Handout Cards

Each tool family in this repository follows a two-tier card architecture:

* **Master Catalog Cards (`*-master-card.typ`)**:
  - The comprehensive, living master knowledge base containing every command, flag, workflow, setting, permission rule, and newly captured idea.
  - When new capabilities or concepts arise, capture them directly here.
  - Master cards are not constrained to a single page.
* **Quick Reference Handout Cards (`*-card.typ`)**:
  - Curated, high-density single-page reference sheets designed to be physically printed and handed out.
  - Content is curated and pulled over from the master catalog as needed, strictly complying with the 1-page layout budget, physical print-safe margins ($\ge 0.25\text{ in} / 0.62\text{ cm}$), and typography usability standards ($\ge 6.0\text{ pt}$ legibility floor).

### Quick Build with Make

```bash
make all                 # Compile all 6 reference cards (quick & master)
make agy                 # Compile both Antigravity cards (IDE & master)
make claude              # Compile both Claude Code cards (quick & master)
make codex               # Compile both Codex cards (quick & master)
make verify              # Verify 1-page constraints on all handout cards
make clean               # Clean output PDFs
```

### 1. Compile Reference Cards (CLI)

* **Google Antigravity Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/agy/agy-ide-card.typ pdfs/agy-ide-card.pdf
  typst compile --root . --font-path assets/fonts src/agy/agy-master-card.typ pdfs/agy-master-card.pdf
  ```
* **Claude Code Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/claude/claude-code-card.typ pdfs/claude-code-card.pdf
  typst compile --root . --font-path assets/fonts src/claude/claude-code-master-card.typ pdfs/claude-code-master-card.pdf
  ```
* **OpenAI Codex Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/codex/codex-card.typ pdfs/codex-card.pdf
  typst compile --root . --font-path assets/fonts src/codex/codex-master-card.typ pdfs/codex-master-card.pdf
  ```

### 2. Live Preview / Watch Mode

Typst features instant recompilation upon saving changes:

```bash
make watch-agy           # or make watch-agy-master
make watch-claude        # or make watch-claude-master
make watch-codex         # or make watch-codex-master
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
  typst compile --root . --font-path assets/fonts --format png --ppi 300 src/agy/agy-ide-card.typ pdfs/agy-ide-card-{p}.png
  ```
* **Export pages as SVG:**
  ```bash
  typst compile --root . --font-path assets/fonts --format svg src/agy/agy-ide-card.typ pdfs/agy-ide-card-{p}.svg
  ```

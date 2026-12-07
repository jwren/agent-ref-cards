<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Dev Tooling Ref Sheets

Print-ready, 1-page reference sheets built with [Typst](https://typst.app) — print one out and keep it on your desk to level up your agent harness.

**[Download Latest PDFs (GitHub Releases)](https://github.com/jwren/agent-ref-cards/releases/latest)** &middot; **[All Releases](https://github.com/jwren/agent-ref-cards/releases)** &middot; **[MIT License](./LICENSE)**

<table>
  <tr>
    <td align="center" width="33%">
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/agy-ide-card.pdf">
        <img src="assets/previews/agy-ide-card.png" alt="Antigravity IDE Reference Card" width="260" />
      </a>
      <br />
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/agy-ide-card.pdf"><strong>Antigravity</strong></a>
      <br />
      <sub>1-page handout &middot; <a href="src/agy/agy-ide-card.typ">Source</a></sub>
    </td>
    <td align="center" width="33%">
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/claude-code-card.pdf">
        <img src="assets/previews/claude-code-card.png" alt="Claude Code Reference Card" width="260" />
      </a>
      <br />
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/claude-code-card.pdf"><strong>Claude Code</strong></a>
      <br />
      <sub>1-page handout &middot; <a href="src/claude/claude-code-card.typ">Source</a></sub>
    </td>
    <td align="center" width="33%">
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/codex-card.pdf">
        <img src="assets/previews/codex-card.png" alt="OpenAI Codex Reference Card" width="260" />
      </a>
      <br />
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/codex-card.pdf"><strong>OpenAI Codex</strong></a>
      <br />
      <sub>1-page handout &middot; <a href="src/codex/codex-card.typ">Source</a></sub>
    </td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/jj-card.pdf">
        <img src="assets/previews/jj-card.png" alt="Jujutsu (jj) Reference Card" width="260" />
      </a>
      <br />
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/jj-card.pdf"><strong>Jujutsu (<code>jj</code>)</strong></a>
      <br />
      <sub>1-page handout &middot; <a href="src/jj/jj-card.typ">Source</a></sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/egm-card.pdf">
        <img src="assets/previews/egm-card.png" alt="Elephant-Goldfish Model (EGM) Reference Card" width="260" />
      </a>
      <br />
      <a href="https://github.com/jwren/agent-ref-cards/releases/latest/download/egm-card.pdf"><strong>Elephant-Goldfish Model (EGM)</strong></a>
      <br />
      <sub>1-page handout &middot; <a href="src/egm/egm-card.typ">Source</a></sub>
    </td>
  </tr>
</table>

---

## System Overview
Modern, automated Markdown-to-PDF and Typst typesetting pipeline for AI Agent Reference Cards.

This repository publishes high-density, print-ready quick reference handout cards and comprehensive master catalog cards for modern AI agent developer tools and workflows (Google Antigravity, Anthropic Claude Code, OpenAI Codex, Jujutsu `jj`, and the Elephant-Goldfish Model).

## Subdirectories & System Boundaries
- [`src`](./src/README.md): Central source tree containing card source documents and the shared layout template library (`template.typ`).
  - [`src/agy`](./src/agy/README.md): Google Antigravity reference card definitions (IDE handout and master catalog).
  - [`src/claude`](./src/claude/README.md): Anthropic Claude Code reference card definitions (handout and master catalog).
  - [`src/codex`](./src/codex/README.md): OpenAI Codex CLI reference card definitions (handout and master catalog).
  - [`src/egm`](./src/egm/README.md): Elephant-Goldfish Model (EGM) reference card definitions (handout).
  - [`src/jj`](./src/jj/README.md): Jujutsu (jj) distributed version control reference card definitions (handout).
- `assets/fonts`: Bundled typography assets (Roboto, Roboto Mono, Inter, Open Sans) utilized by the Typst compiler.
- `pdfs`: Destination directory for compiled PDF artifacts (excluded from version control to keep repository size small).
- `.agents/skills`: Local agent workflows and synchronization skills (`sync-antigravity-card`, `sync-card-versions`, `sync-claude-code-card`, `sync-codex-card`, `sync-egm-card`, `sync-jj-card`, `typst`, `usability-of-cards`).

## Global Invariants
- **Two-Tier Card Architecture**:
  - **Quick Reference Handout Cards (`*-card.typ`)**: Must strictly comply with the 1-page layout budget (1 page only), physical print-safe margins ($\ge 0.25\text{ in} / 0.60\text{ cm}$), and typography usability floor ($\ge 6.0\text{ pt}$).
  - **Master Catalog Cards (`*-master-card.typ`)**: Comprehensive, living knowledge bases unconstrained by single-page limits; newly released commands, flags, workflows, settings, or permissions must be cataloged here first.
- **Verification Integrity**: Any change to handout cards must pass `make verify` (asserts 1-page output count, $\ge 6.0\text{ pt}$ font floor, and $\ge 18\text{ pt}$ 4-edge printer margin clearance).
- **Font Dependency**: Compilation must reference the repository fonts root (`--font-path assets/fonts`).

## Global Side Effects
- Compilation generates output PDFs in [`pdfs/`](./pdfs/) and temporary PNG artifacts during 1-page verification (`page-check-*.png`).
- No external network calls, database connections, or background daemon processes.

## System Verification
- Run: `make verify` (Validates 1-page, $\ge 6.0\text{ pt}$ font floor, and $\ge 18\text{ pt}$ 4-edge printer margins across all handout cards)
- Run: `make audit` (Verbose per-card typography and 4-edge printer margin breakdown)
- Run: `make all` (Compiles all quick reference and master catalog cards into `pdfs/`)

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
├── assets/         # Project assets (fonts, previews, etc.)
│   ├── fonts/      # Bundled font families (Roboto, Roboto Mono, Inter, Open Sans)
│   └── previews/   # 100 PPI Typst-rendered PNG thumbnails for README.md
├── src/            # Source Typst (.typ), templates, and Markdown (.md) documents
│   ├── template.typ        # Reusable typography and layout template component library
│   ├── agy/                # Google Antigravity card sources
│   │   ├── agy-ide-card.typ    # Antigravity IDE Quick Reference Card (1-Page Handout)
│   │   └── agy-master-card.typ # Antigravity Master Reference Card (Comprehensive Catalog)
│   ├── claude/             # Anthropic Claude Code card sources
│   │   ├── claude-code-card.typ        # Claude Code Quick Reference Card (1-Page Handout)
│   │   └── claude-code-master-card.typ # Claude Code Master Reference Card (Comprehensive Catalog)
│   ├── codex/              # OpenAI Codex CLI card sources
│   │   ├── codex-card.typ        # Codex CLI Quick Reference Card (1-Page Handout)
│   │   └── codex-master-card.typ # Codex CLI Master Reference Card (Comprehensive Catalog)
│   ├── egm/                # Elephant-Goldfish Model (EGM) card sources
│   │   └── egm-card.typ          # EGM Quick Reference Card (1-Page Handout)
│   └── jj/                 # Jujutsu (jj) card sources
│       └── jj-card.typ           # Jujutsu Quick Reference Card (1-Page Handout)
├── pdfs/           # Generated PDF outputs (not committed to keep repo size small)
│   ├── agy-ide-card.pdf
│   ├── agy-master-card.pdf
│   ├── claude-code-card.pdf
│   ├── claude-code-master-card.pdf
│   ├── codex-card.pdf
│   ├── codex-master-card.pdf
│   ├── egm-card.pdf
│   └── jj-card.pdf
├── .agents/skills/ # Custom Agent Skills for automated workflows
├── LICENSE         # MIT Open Source License
├── Makefile        # Data-driven build, preview, and verification workflows
├── VERSION         # Single source of truth for card calendar version (vYYYY.MM.DD)
└── README.md
```

---

## Usage

All compiled PDF outputs are directed into the [`pdfs/`](./pdfs/) directory.

> [!NOTE]
> Compiled PDFs are intentionally **not committed** to this repository (excluded via `.gitignore`) to keep the repository small and free of binary churn. Run `make all` to generate them locally anytime.

### Quick Build with Make

```bash
make all                 # Compile all reference cards (quick & master)
make agy                 # Compile both Antigravity cards (IDE & master)
make claude              # Compile both Claude Code cards (quick & master)
make codex               # Compile both Codex cards (quick & master)
make egm                 # Compile Elephant-Goldfish Model 1-page handout card
make jj                  # Compile Jujutsu (jj) 1-page handout card
make verify              # Verify 1-page, >=6.0pt font floor, and 4-edge printer margins
make audit               # Run verbose font & 4-edge margin audit across all 1-pagers
make previews            # Regenerate 100 PPI README preview PNGs for all 5 handouts
make clean               # Clean output PDFs
```

### 1. Compile Reference Cards (CLI)

* **Google Antigravity Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/agy/agy-ide-card.typ pdfs/agy-ide-card.pdf
  typst compile --root . --font-path assets/fonts src/agy/agy-master-card.typ pdfs/agy-master-card.pdf
  ```
* **Anthropic Claude Code Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/claude/claude-code-card.typ pdfs/claude-code-card.pdf
  typst compile --root . --font-path assets/fonts src/claude/claude-code-master-card.typ pdfs/claude-code-master-card.pdf
  ```
* **OpenAI Codex Cards**:
  ```bash
  typst compile --root . --font-path assets/fonts src/codex/codex-card.typ pdfs/codex-card.pdf
  typst compile --root . --font-path assets/fonts src/codex/codex-master-card.typ pdfs/codex-master-card.pdf
  ```
* **Elephant-Goldfish Model (EGM) Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/egm/egm-card.typ pdfs/egm-card.pdf
  ```
* **Jujutsu (jj) Card**:
  ```bash
  typst compile --root . --font-path assets/fonts src/jj/jj-card.typ pdfs/jj-card.pdf
  ```

### 2. Live Preview / Watch Mode

Typst features instant recompilation upon saving changes:

```bash
make watch-agy           # or make watch-agy-master
make watch-claude        # or make watch-claude-master
make watch-codex         # or make watch-codex-master
make watch-egm           # live watch EGM handout card
make watch-jj            # live watch Jujutsu handout card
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

---

## Ideas for future cards

* Languages/ tools such as:
  * Mathematica
  * Go (lang)
  * Rust
  * Flutter
  * React Native
  * Flutter compared to React Native

---

## License

This project (source templates, reference card definitions, documentation, and compiled reference cards) is licensed under the [MIT License](https://opensource.org/license/mit) — see the [LICENSE](./LICENSE) file for details. Copyright (c) 2026 Jaime Wren.

> **Third-Party Fonts**: Bundled font files in [`assets/fonts/`](./assets/fonts/readme.md) are third-party assets licensed separately under the [SIL Open Font License 1.1](./assets/fonts/LICENSE-OFL.txt) (see [`assets/fonts/readme.md`](./assets/fonts/readme.md)) and are not covered by the MIT License.
  

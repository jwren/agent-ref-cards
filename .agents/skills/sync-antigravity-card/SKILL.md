---
name: sync-antigravity-card
description: >-
  Audit, update, and synchronize the Google Antigravity IDE 2.0 reference card (src/agy/agy-ide-card.typ) against the latest official Google Antigravity documentation, CLI reference, and IDE architecture. Use whenever verifying command descriptions, discovering newly released flags/hooks/settings, removing deprecated commands, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Google Antigravity Reference Card

This skill guides agents in auditing, validating, and updating the single-page printable reference card for **Google Antigravity 2.0** located at [`src/agy/agy-ide-card.typ`](src/agy/agy-ide-card.typ).

---

## 1. Authoritative Documentation Sources & URLs

When performing a synchronization audit, check the following official URLs and local references:

* **CLI Reference & Slash Commands**:
  `https://antigravity.google/docs/cli/reference`
* **IDE Settings, Sandboxing & Permissions**:
  `https://antigravity.google/docs/ide/settings/`
* **Customization Hierarchy, Hooks & Precedence**:
  `https://antigravity.google/docs/customizations/`
* **Built-in System Guides**:
  * `agy-customizations`
  * `antigravity-guide`

---

## 2. Audit & Verification Workflow

Follow this step-by-step checklist to ensure accuracy and visual integrity:

### Step 1: Research Current Release Specifications
1. Use `read_url_content` or `search_web` to inspect the latest updates from the documentation URLs above.
2. Cross-reference against built-in skills to detect:
   * **Slash Commands & Scopes**:
     - **All Surfaces (`all`)**: Collaborative chat & agent workflow slash commands (`/goal`, `/schedule`, `/grill-me`, `/learn`, `/owl`).
     - **CLI TUI Specific (`cli`)**: Terminal interactive commands (`/add-dir`, `/agents`, `/artifact`, `/btw`, `/clear`, `/config`, `/context`, `/copy`, `/credits`, `/diff`, `/exit`, `/fast`, `/feedback`, `/fork`, `/help`, `/hooks`, `/keybindings`, `/logout`, `/mcp`, `/model`, `/open`, `/permissions`, `/planning`, `/rename`, `/resume`, `/rewind`, `/skills`, `/statusline`, `/tasks`, `/title`, `/usage`, `/voice`).
   * **CLI Flags & Interaction Modalities**: (e.g. `agy`, `agy -p`, `agy -c`, `agy --agent`, `agy --model`, `agy --sandbox`, `!cmd`, `@path`, `Tab`, `⌘+→`, `⌘+I`, `⌘+L`, `Esc`).
   * **Customization Discovery Paths**: Verify workspace (`.agents/`) vs. global (`~/.gemini/config/`) paths for Rules, Skills, Hooks, MCP Config, Plugins, and JSON declarations.
   * **Lifecycle Event Hooks (`hooks.json`)**: `PreToolUse`, `PostToolUse`, `PreInvocation`, `PostInvocation`, `Stop` matcher regex and action contracts (`allow`, `deny`, `ask`, `force_ask`, `overwrite`, `injectSteps`, `force_continue`, `continue`).
   * **IDE Settings & Security Policies**: Scope architecture (Global vs Project), permissions engine (`Deny` $\succ$ `Ask` $\succ$ `Allow`), execution policies (`Request Review`, `Always Proceed`, `Strict Mode`), and terminal sandbox engines (`sandbox-exec`, `nsjail`, `AppContainer`).
   * **Context Mentions (`@` Mentions)**: `@file`, `@path`, `@conversation`, `@rules`, `@git`, `@diff`, `@terminal`, `@problems`, `@mcp` (note: skills are activated via `/` or auto-discovered, not `@`).
   * **Workflow Artifacts**: `implementation_plan.md`, `walkthrough.md`, `metadata.json` (Knowledge Items), `transcript.jsonl`, `scratch/`.

### Step 2: Content Synchronization Rules
* **Verbatim Precision**: Command descriptions and action contracts must match official docs verbatim.
* **Scope Tagging**: Maintain clear scope indicators (`all`, `cli`, `ide`) for slash commands and mentions. Clarify that commands like `/help` and `/btw` are CLI-scoped (`cli`) while agent workflows like `/goal`, `/schedule`, `/grill-me`, `/learn`, `/owl` are universal (`all`).
* **Deprecation & Additions**: Remove any removed or deprecated flags/commands; add newly introduced features in alphabetical or logical order.
* **No Unnecessary Numbering**: Keep section titles clean and concise without numeric prefixes (e.g., `Slash Commands`, `Hooks`).

### Step 3: Typography & Layout Constraints
* **Single-Page Constraint**: The reference card **must fit on exactly 1 page** (US Letter).
* **Print Styling**: Use monochrome/grayscale luma tones (`luma(235..248)`) for badges/keycaps and high-contrast text for B&W printing.
* **Grid Balance**: Maintain equal vertical balance between left and right columns with full-width sections spanning the bottom.

---

## 3. Compilation & Validation Commands

Always compile and verify single-page layout after any modification using the local Google font assets:

```bash
# 1. Compile PDF with local font assets and project root
typst compile --root . --font-path assets/fonts src/agy/agy-ide-card.typ pdfs/agy-ide-card.pdf

# 2. Verify exact 1-page rendering (ensure only page 1 is produced)
typst compile --root . --font-path assets/fonts --format png --ppi 150 src/agy/agy-ide-card.typ pdfs/page-check-{p}.png && ls -lh pdfs/page-check* && rm -f pdfs/page-check*
```

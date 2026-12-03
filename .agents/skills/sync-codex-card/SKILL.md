---
name: sync-codex-card
description: >-
  Audit, update, and synchronize the OpenAI Codex CLI reference card (src/codex/codex-card.typ) against official OpenAI documentation, Codex CLI command references, configuration architecture (AGENTS.md, config.toml), sandboxing policies, and release updates. Use whenever verifying Codex commands, discovering new flags/settings, updating approval rules, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync OpenAI Codex Reference Card

This skill guides agents in auditing, validating, and updating the single-page printable reference card for **OpenAI Codex CLI** located at [`src/codex/codex-card.typ`](src/codex/codex-card.typ).

---

## 1. Authoritative Documentation Sources & URLs

When performing a synchronization audit, check the following official OpenAI URLs and resources:

* **OpenAI Codex CLI Reference & Documentation**:
  `https://platform.openai.com/docs/codex`
  `https://github.com/openai/codex`
* **Configuration & Settings (`config.toml`, `AGENTS.md`)**:
  `https://platform.openai.com/docs/codex/configuration`
* **Model Context Protocol (MCP) Integration**:
  `https://modelcontextprotocol.io/`

---

## 2. Audit & Verification Workflow

Follow this step-by-step checklist to ensure accuracy and visual integrity:

### Step 1: Research Current Release Specifications
1. Use `read_url_content` or `search_web` to inspect the latest updates from the documentation URLs above.
2. Cross-reference against official release notes to detect:
   * **Slash Commands & Aliases**: (e.g. `/init`, `/help`, `/clear`, `/compact`, `/plan`, `/review`, `/model`, `/mode`, `/permissions`, `/mcp`, `/cost`, `/context`, `/diff`, `/resume`, `/fork`, `/rewind`, `/tasks`, `/status`, `/feedback`, `/logout`, `/exit`).
   * **CLI Flags & Terminal Modalities**: (e.g. `codex`, `codex exec`, `codex -c`, `codex --model`, `codex --config`, `codex --ask-for-approval`, `codex --sandbox`, `codex --oss`, `codex --full-auto`, `!cmd`, `@path`, `Tab`, `Shift+Enter`, `Ctrl+C`, `Ctrl+D`).
   * **Customization Discovery Paths**:
     * Rules: `AGENTS.md`, `.codex/rules/*.md` vs. global `~/.codex/AGENTS.md`, `~/.codex/rules/`
     * Skills: `.codex/skills/<name>/SKILL.md` vs. global `~/.codex/skills/`
     * Config: `.codex/config.toml` vs. global `~/.codex/config.toml`
     * MCP Config: `[mcp_servers.<name>]` in `config.toml` vs. `~/.codex/config.toml`
     * Plugins: `.codex/plugins/<name>/` vs. global `~/.codex/plugins/`
   * **Configuration Precedence**: `CLI Flags` $\succ$ `Project (.codex/config.toml)` $\succ$ `User (~/.codex/config.toml)` $\succ$ `Defaults`. (`AGENTS.md` walks up CWD-to-root).
   * **Approval & Sandbox Policies**: `always` (Strict confirmation), `on-request` (Review state-modifying actions), `never` / `full-auto` (Autonomous execution).
   * **Security Engine**: OS-level kernel sandboxing (Landlock/seccomp on Linux, sandbox-exec on macOS, AppContainer on Windows).

### Step 2: Content Synchronization Rules
* **Verbatim Accuracy**: Ensure command descriptions match official OpenAI Codex documentation.
* **Deprecation & Additions**: Remove legacy commands (e.g. `CODEX.md` references); prioritize modern `AGENTS.md` and `config.toml`.
* **No Unnecessary Numbering**: Section headers must remain clean without numeric prefixes (e.g. `Slash Commands`, `Hooks`).

### Step 3: Typography & Layout Constraints
* **Single-Page Constraint**: The reference card **must fit on exactly 1 page** (US Letter).
* **Print Styling**: Use monochrome/grayscale luma tones (`luma(235..248)`) for badges/keycaps and high-contrast text for B&W printing.
* **Grid Balance**: Maintain equal vertical balance between left and right columns.

---

## 3. Compilation & Validation Commands

Always compile and verify single-page layout after any modification:

```bash
# 1. Compile PDF with local font assets and project root
typst compile --root . --font-path assets/fonts src/codex/codex-card.typ pdfs/codex-card.pdf

# 2. Verify exact 1-page rendering (ensure only page 1 is produced)
typst compile --root . --font-path assets/fonts --format png --ppi 150 src/codex/codex-card.typ pdfs/codex-page-check-{p}.png && ls -lh pdfs/codex-page-check* && rm -f pdfs/codex-page-check*
```

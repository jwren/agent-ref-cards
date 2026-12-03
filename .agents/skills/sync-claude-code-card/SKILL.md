---
name: sync-claude-code-card
description: >-
  Audit, update, and synchronize the Anthropic Claude Code reference card (src/claude/claude-code-card.typ) against official Anthropic documentation, CLI commands reference, configuration hierarchy, and release updates. Use whenever verifying Claude Code commands, updating permission rules/hooks, discovering new flags, or ensuring 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Anthropic Claude Code Reference Card

This skill guides agents in auditing, validating, and updating the single-page printable reference card for **Anthropic Claude Code** located at [`src/claude/claude-code-card.typ`](src/claude/claude-code-card.typ).

---

## 1. Authoritative Documentation Sources & URLs

When performing a synchronization audit, check the following official Anthropic URLs and resources:

* **Claude Code Cheatsheet & Launch Guide**:
  `https://support.claude.com/en/articles/14553413-claude-code-cheatsheet`
* **CLI Commands & Slash Commands Reference**:
  `https://code.claude.com/docs/en/commands`
  `https://docs.anthropic.com/en/docs/agents-and-tools/claude-code/commands`
* **Configuration Hierarchy & Settings**:
  `https://code.claude.com/docs/en/settings`
* **Memory Management & Project Architecture (`CLAUDE.md`)**:
  `https://code.claude.com/docs/en/memory`
* **Model Context Protocol (MCP) Integration**:
  `https://modelcontextprotocol.io/`

---

## 2. Audit & Verification Workflow

Follow this step-by-step checklist to ensure accuracy and visual integrity:

### Step 1: Research Current Release Specifications
1. Use `read_url_content` or `search_web` to inspect the latest updates from the documentation URLs above.
2. Cross-reference against official release notes to detect:
   * **Slash Commands & Aliases**: (e.g. `/init`, `/help`, `/clear`, `/compact`, `/plan`, `/review`, `/config`, `/model`, `/permissions`, `/mcp`, `/cost`, `/doctor`, `/bug`, `/resume`, `/status`, `/vim`, `/login`, `/logout`, `/exit`).
   * **CLI Flags & Terminal Modalities**: (e.g. `claude`, `claude -p`, `claude --model <id>`, `claude --add-dir <path>`, `claude --verbose`, `claude --output-format json`, `claude --allowedTools`, `claude --disallowedTools`, `Tab`, `Shift+Enter`, `Ctrl+C`, `Ctrl+D`).
   * **Customization Discovery Paths**:
     * Rules: `CLAUDE.md`, `.claude/rules/*.md` vs. global `~/.claude/CLAUDE.md`, `~/.claude/rules/`
     * Skills: `.claude/skills/<name>/SKILL.md` vs. global `~/.claude/skills/`
     * Subagents: `.claude/agents/*.md` vs. global `~/.claude/agents/*.md`
     * Hooks: `.claude/settings.json` (`hooks`) vs. global `~/.claude/settings.json`
     * MCP Config: `.claude/mcp.json` vs. global `~/.claude.json` / `~/.claude/mcp.json`
     * JSON Configs: `.claude/settings.local.json` vs. `settings.json` vs. `~/.claude/settings.json`
   * **Configuration Precedence**: `CLI Flags` $\succ$ `Local (settings.local.json)` $\succ$ `Project (.claude/settings.json)` $\succ$ `User (~/.claude/settings.json)` $\succ$ `Managed Defaults`. Note: `CLAUDE.md` files concatenate root-to-CWD.
   * **Hooks Event Handlers**: `PreToolUse`, `PostToolUse`, and `WorktreeCreate` matcher targets, shell commands, and exit code validation contracts.
   * **Permissions & Security Engine**: `Deny` $\succ$ `Ask` $\succ$ `Allow` precedence, tool matchers (`Bash`, `FileRead`, `FileEdit`, `GlobTool`, `GrepTool`, `MCP`), and MCP JSON-RPC architecture.
   * **Memory & Project Architecture**: `CLAUDE.md` build/test/style rules, Project memory (`~/.claude/projects/<id>/memory/`), Subagent memory (`.claude/agent-memory/<name>/`), User memory (`~/.claude/memory/`), and `/compact` compaction.

### Step 2: Content Synchronization Rules
* **Verbatim Accuracy**: Ensure command descriptions match official Anthropic documentation.
* **Deprecation & Additions**: Remove any retired flags/commands; add newly introduced commands or flags in logical order.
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
typst compile --root . --font-path assets/fonts src/claude/claude-code-card.typ pdfs/claude-code-card.pdf

# 2. Verify exact 1-page rendering (ensure only page 1 is produced)
typst compile --root . --font-path assets/fonts --format png --ppi 150 src/claude/claude-code-card.typ pdfs/claude-page-check-{p}.png && ls -lh pdfs/claude-page-check* && rm -f pdfs/claude-page-check*
```

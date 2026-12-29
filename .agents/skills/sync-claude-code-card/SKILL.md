---
name: sync-claude-code-card
description: >-
  Audit, update, and synchronize the Anthropic Claude Code reference cards (src/claude/claude-code-card.typ and src/claude/claude-code-master-card.typ) against official Anthropic documentation, CLI commands reference, configuration hierarchy, hooks, MCP, memory paths, and release updates. Use whenever verifying Claude Code commands, updating permission rules/hooks, discovering new flags, or ensuring 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Anthropic Claude Code Reference Cards

This skill guides agents in auditing, validating, and updating the **Anthropic Claude Code** reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/claude/claude-code-card.typ`](../../../src/claude/claude-code-card.typ) — curated high-frequency desk reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/claude/claude-code-master-card.typ`](../../../src/claude/claude-code-master-card.typ) — comprehensive living catalog; newly released flags, slash commands, hooks, and settings belong here first.

---

## 1. Authoritative Documentation Sources

Cross-check official Anthropic docs and local CLI output (when `claude` is installed):

* **Interactive Mode, Keybindings & Slash Commands**:
  `https://code.claude.com/docs/en/interactive-mode`
  `https://code.claude.com/docs/en/commands`
* **CLI Reference & Flags**:
  `https://code.claude.com/docs/en/cli-reference`
* **Settings, Permissions & Hooks**:
  `https://code.claude.com/docs/en/settings`
  `https://code.claude.com/docs/en/hooks`
* **Memory, `CLAUDE.md` & Subagent Memory**:
  `https://code.claude.com/docs/en/memory`
* **MCP Configuration**:
  `https://code.claude.com/docs/en/mcp`
* **Local CLI Verification** *(if installed)*:
  `claude --version`, `claude --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Use web search against `code.claude.com/docs/en/` and local `claude --help` output to verify:

* **Slash Commands & Aliases**: `/init`, `/help` (`?`), `/clear` (`/reset`, `/new`), `/compact`, `/autocompact`, `/plan`, `/review` (`/code-review --stack`), `/diff`, `/btw`, `/changelog` (`/release-notes`), `/config` (`/settings`), `/model` (`opus`/`sonnet` 5.6 1M default, `haiku`, `fable`, `opusplan`, `[1m]`), `/effort` (`medium` default on 5.6), `/fast`, `/permissions`, `/hooks`, `/agents`, `/workflows`, `/skills`, `/plugin`, `/mcp`, `/cost` (`/usage`), `/context`, `/doctor`, `/keybindings`, `/rename`, `/resume`, `/fork`, `/rewind` (`/undo`), `/tasks`, `/memory` (incl. web cloud), `/status` (incl. `MEMORY.md` 200-line/25KB limit warning), `/vim`, `/login`, `/logout`, `/exit` (`/quit`).
* **CLI Flags & Mentions**: `claude`, `claude -p` (`--print`), `claude -c` (`--continue`), `claude --resume`, `claude -w` (`--worktree`), `claude --bg` (`attach`/`logs`/`stop`/`rm`), `claude --cloud`, `claude --bare`, `claude --chrome`, `claude --plugin-dir <path>`, `claude ultrareview`, `claude import`, `claude mcp get`, `claude --model`, `claude --effort` (`low`, `medium`, `high`, `max`), `claude --add-dir`, `claude --verbose`, `claude --output-format json` (`earlier_results`), `--allowedTools`, `--disallowedTools`, `--dangerously-skip-permissions`; `@file`/`@path`, `@server:uri`, `@<agent-name>`, `@path/to/import` (in `CLAUDE.md`).
* **Keybindings (`all` / `cli` / `ide`)**: `Tab`, `Shift+Tab`, `Shift+Up`/`Shift+Down` (effort; Apple Terminal `Ctrl+X =`/`-`), `Shift+Enter` / `Ctrl+J`, `Esc` / `Esc Esc`, `Ctrl+C`, `Ctrl+D`, `!cmd`, `Ctrl+B`, `Ctrl+T`, `Ctrl+G`, `Ctrl+R`, `Ctrl+O`, `Ctrl+V`, `Ctrl+X Y`/`O`/`D` (auto-mode allow always/once/deny), `Shift+Left` / `Ctrl+]` (fullscreen select/open link; mouse horiz scroll, `CLAUDE_CODE_HORIZONTAL_SCROLL=0`); IDE extension: `⌘+Esc` / `Ctrl+Esc` (toggle editor/panel), `⌥+K` / `Alt+K` (insert `@file#lines`).
* **Permissions & Tool Matchers**:
  * Modes: `default`, `acceptEdits` (prompts on general `Bash` and `mv`), `auto`, `plan`, `dontAsk`, `bypassPermissions`.
  * Precedence: `Deny` $\succ$ `Ask` $\succ$ `Allow` (managed `lockedEffortLevel` locks effort; `Bash(cmd)` excludes wrappers like `xargs`; per-parameter MCP permission rules in `v2.1.352+`; `sandbox.filesystem.ask` prompts before sandboxed path access in `v2.1.354+`).
  * Matchers: `Bash(cmd)`, `Read`, `Edit`, `Write`, `Glob`, `Grep`, `WebFetch`, `mcp__<srv>__<tool>` (do not use retired names like `FileRead`/`GlobTool`).
* **Customization, Memory & Storage Paths**:
  * Rules: `CLAUDE.md`, `CLAUDE.local.md`, `AGENTS.md`, `.claude/rules/*.md` vs `~/.claude/CLAUDE.md`, `~/.claude/rules/`.
  * Skills, Subagents & Workflows: `.claude/skills/<name>/SKILL.md` (plus MCP Server Skills GA in `v2.1.353+`), `.claude/agents/*.md`, `.claude/workflows/*.js` vs `~/.claude/skills/`, `~/.claude/agents/`, `~/.claude/workflows/`.
  * Plugins: `.claude-plugin/plugin.json` manifest (loaded via `--plugin-dir <path>` or marketplace scopes in `.claude/settings.json`).
  * Settings & Hooks: `.claude/settings[.local].json` vs `~/.claude/settings.json`, `~/.claude/keybindings.json`.
  * MCP: `.mcp.json` (project root) vs `~/.claude.json` (user & project-local scopes; not `.claude/mcp.json`); beta MCP event subscriptions (`CLAUDE_CODE_EXPERIMENTAL_MCP_EVENTS=1`); connector file transfers saved to `~/.claude/projects/.../connector-downloads`.
  * Auto Memory & Transcripts: `~/.claude/projects/<id>/memory/` (`MEMORY.md`, warns over 200 lines / 25 KB), `.claude/agent-memory/<name>/` (or `~/.claude/agent-memory/`), transcripts in `~/.claude/projects/<id>/*.jsonl` and prompt index `~/.claude/history.jsonl`.
  * Precedence: `CLI Flags` $\succ$ `Local (settings.local.json)` $\succ$ `Project (.claude/settings.json)` $\succ$ `User (~/.claude/settings.json)` $\succ$ `Managed Defaults`.
* **Hooks Lifecycle**: `SessionStart`, `UserPromptSubmit` (passes `attachments` paths), `PreToolUse`, `PermissionRequest`, `PostToolUse`, `PreCompact`, `Stop`, `SubagentStop`, `WorktreeCreate` (5 handler types: `command`, `http`, `mcp_tool` [supports `"onFailure": "block"`], `prompt`, `agent`, plus JS plugin `mods` and enterprise hook extensions).

### Step 2: Content Synchronization Rules
* **Master-First Cataloging**: Add new commands/flags to `claude-code-master-card.typ` first, then curate high-frequency updates into `claude-code-card.typ`.
* **Verbatim Path Accuracy**: Verify exact filenames and directories against `code.claude.com/docs/en/` before editing.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[claude]` in [`tool-versions.toml`](../../../tool-versions.toml) to the latest upstream release during sync audits.
* **Template Presets**: Keep `handout-doc` on `claude-code-card.typ` and `master-doc` on `claude-code-master-card.typ` (clean section titles, no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `claude-code-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`**, **all 4 margins $\ge 18.0\text{ pt}$**, and **zero horizontal text overlaps (`overlaps: 0`)**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile both Claude Code cards (1-page handout & master catalog)
make claude

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if claude-code-card.typ changed
make previews
```

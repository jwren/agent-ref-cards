---
name: sync-grok-build-card
description: >-
  Audit, update, and synchronize the Grok Build reference cards (src/grok-build/grok-build-card.typ and src/grok-build/grok-build-master-card.typ) against official xAI / SpaceX Grok Build documentation, grok CLI/TUI command references, Desktop IDE app features, configuration architecture (.grok/rules/, AGENTS.md, CLAUDE.md, .grok/hooks/*.json, ~/.grok/config.toml), trust policies, and release updates. Use whenever verifying Grok Build commands, discovering new flags/settings, updating scope tags, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Grok Build Reference Cards

This skill guides agents in auditing, validating, and updating the **Grok Build** (formerly Cursor, now SpaceX / xAI) reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/grok-build/grok-build-card.typ`](../../../src/grok-build/grok-build-card.typ) — curated high-frequency desk reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/grok-build/grok-build-master-card.typ`](../../../src/grok-build/grok-build-master-card.typ) — comprehensive living catalog; newly released flags, slash commands, settings, and policies belong here first.

---

## 1. Authoritative Documentation Sources

Cross-check both live docs and local CLI output (when `grok` is installed):

* **Grok Build Official Docs & Overview**:
  `https://docs.x.ai/build/overview`
  `https://grok.com/build`
* **Local CLI Verification** *(if installed)*:
  `grok --version`, `grok --help`, `grok inspect --help`, `grok mcp --help`, `grok plugin --help`, `grok sessions --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Use web search against the official URLs above and local `grok --help` output to verify:

* **Slash Commands & Scope Tags (`tag-all`, `tag-cli`, `tag-ide`)**:
  `/help`, `/new`, `/clear`, `/plan`, `/view-plan`, `/compact`, `/context`, `/resume`, `/dashboard` (`/agents-dashboard`, `/sessions`), `/models`, `/mcp` (`/mcps`), `/hooks`, `/plugins`, `/settings`, `/import-claude`, `/resume-claude`, `/resume-codex`, `/resume-cursor`, `/edit-prompt`, `/doctor`, `/tutorial`, `/exit`, `/<skill-name>`.
* **CLI Subcommands, Flags & Mentions**:
  `grok`, `grok -p` / `--single` (`--output-format plain|json|streaming-json|streaming-messages-json|stream-json`, `--json-schema`), `grok -c` / `-r` / `--fork` (`--fork-session`, `--restore-code`), `grok -w` / `--worktree`, `grok inspect` (`--json`), `grok dashboard`, `grok mcp <list|add|remove|enable|disable|list-tools|login|doctor>`, `grok plugin <list|install|uninstall|update|enable|disable|details|validate|tag|marketplace>`, `grok sessions <list|search|delete>`, `grok leader`, `grok memory`, `grok export`, `grok usage`, `grok models`, `grok agent <stdio|headless|serve|leader>` (`--plugin-dir <DIR>`), `grok login` (`--oauth`, `--device-auth`) / `logout`, `grok doctor`, `grok update`, `--permission-mode <default|acceptEdits|auto|dontAsk|bypassPermissions|plan>`, `--sandbox <PROFILE>`, `--allow` / `--deny`, `@file`/`@path`, `@Build`.
* **Keybindings & Input Modes**:
  Simple mode vs. Vim mode, `Shift+Tab` (cycle permission/execution modes), `Ctrl+.` / `Ctrl+X` (shortcuts), `Ctrl+P` / `?` (command palette), `Ctrl+C` (cancel turn), `Cmd+Shift+P` / `Ctrl+Shift+P` (Desktop IDE command palette / Agents Window toggle).
* **Customization Discovery & Precedence**:
  * Rules: `.grok/rules/*.md`, `AGENTS.md`, `CLAUDE.md` (compat), legacy `.cursor/rules/*.mdc`.
  * Skills: `.grok/skills/<name>/SKILL.md`, `~/.grok/skills/`, `~/.agents/skills/`.
  * Hooks: `.grok/hooks/*.json`, `~/.grok/hooks/*.json` (`SessionStart`/`End`, `UserPromptSubmit`, `PreToolUse` [blocking, exit 2], `PostToolUse`/`Failure`, `Stop`/`Failure`).
  * Config & MCP: `~/.grok/config.toml`, `.cursor/mcp.json` (compat), `grok mcp`, `/plugins trust <path>`.

### Step 2: Content Synchronization Rules
* **Master-First Cataloging**: Add new commands/flags to `grok-build-master-card.typ` first (tagged with `tag-all`, `tag-cli`, or `tag-ide`), then curate high-frequency updates into `grok-build-card.typ`.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[grok-build]` in [`tool-versions.toml`](../../../tool-versions.toml) to the latest upstream release during sync audits.
* **Template Presets**: Keep `handout-doc` on `grok-build-card.typ` and `master-doc` on `grok-build-master-card.typ` (clean section titles, no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `grok-build-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`** and **all 4 margins $\ge 18.0\text{ pt}$**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile both Grok Build cards (1-page handout & master catalog)
make grok-build

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if grok-build-card.typ changed
make previews
```

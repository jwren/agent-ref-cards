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

* **Grok Build Official Docs & Changelog**:
  `https://docs.x.ai/build/overview`
  `https://docs.x.ai/build/whats-new`
  `https://docs.x.ai/build/modes-and-commands`
  `https://docs.x.ai/build/keyboard-shortcuts`
  `https://docs.x.ai/build/cli/reference`
  `https://grok.com/product/build/changelog`
* **Local CLI Verification** *(if installed)*:
  `grok --version` (v2.x is the unified Grok Build CLI), `grok --help`, `grok inspect --help`, `grok mcp --help`, `grok plugin --help`, `grok sessions --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Use web search against the official URLs above and local `grok --help` output to verify:

* **Slash Commands & Scope Tags (`tag-all`, `tag-cli`, `tag-ide`)**:
  `/help`, `/home`, `/new`, `/clear`, `/plan`, `/view-plan`, `/goal`, `/workflow` (`runs`/`stop`/`resume`), `/workflows`, `/create-workflow`, `/deep-research`, `/remote` (`/rc`, `/remote-control`), `/compact`, `/context`, `/usage`, `/resume`, `/sessions`, `/rewind`, `/fork`, `/model` (`/m`, incl. third-party & open models), `/effort` (supports model modes e.g. `/effort high cost`), `/btw`, `/loop`, `/auto-review`, `/always-approve`, `/memory` (`/mem`, `/remember`, `/flush`, `/dream`), `/mcps` (`/connectors`), `/skills`, `/hooks`, `/plugins` (`/plugins trust`), `/marketplace`, `/settings` (`/config`), `/team`, `/import-claude`, `/resume-claude`, `/resume-codex`, `/dashboard`, `/tasks`, `/queue`, `/copy`, `/export`, `/share`, `/rename` (`/title`), `/find`, `/transcript`, `/theme` (`/t`), `/vim-mode` (`off|nav|all`), `/density`, `/timestamps`, `/multiline` (`/ml`), `/agents` (`/config-agents`), `/personas`, `/session-info`, `/doctor`, `/terminal-setup`, `/release-notes` (`/changelog`), `/privacy`, `/login`, `/logout`, `/exit` (`/quit`), `/<skill-name>`.
* **CLI Subcommands, Flags & Mentions**:
  `grok`, `grok -p` (`--output-format plain|json|streaming-json`, `--json-schema`), `grok -c` / `-r` / `--fork` (`--fork-session`), `grok -w` / `--worktree` (`--ref <ref>`, `grok worktree <list|show|rm|gc>`), `grok cloud send -m "<task>"`, `grok inspect` (`--json`), `grok dashboard`, `grok mcp <list|add|remove|doctor>`, `grok plugin <list|install|uninstall|update|enable|disable|details|validate|marketplace>`, `grok sessions <list|search|delete>`, `grok import` / `export`, `grok memory clear`, `grok du`, `grok models`, `grok agent stdio` (`--plugin-dir <DIR>`), `grok wrap <cmd>` (OSC 52 clipboard PTY), `grok team switch`, `grok whoami` / `about`, `grok login` (`--oauth`, `--device-auth`) / `logout`, `grok doctor`, `grok update` (`--channel unified`, `--legacy-stable`, `--alpha`, `--stable`), `grok completions`, `grok setup`, `--always-approve` (`--yolo`), `--sandbox <PROFILE>`, `--allow` / `--deny`, `--effort`, `--max-turns`, `--no-plan`, `--no-subagents`, `--no-memory`, `--disable-web-search`, `--experimental-memory`, Claude compat aliases (`--allowedTools`, `--disallowedTools`, `--dangerously-skip-permissions`), `@file`/`@path`, `&` (Cloud Send), `!cmd`.
* **Keybindings & Input Modes**:
  `Shift+Tab` (cycle `Agent` -> `Plan` -> `Ask` -> `Auto` -> `Always-approve`), `Tab` (prompt/scrollback focus), `Esc Esc` (clear/rewind), `Ctrl+C` (cancel/clear), `Ctrl+Q`/`Ctrl+D` (quit ×2), `Ctrl+Enter`/`Ctrl+I` (send now mid-turn), `Ctrl+B` (bg command), `Ctrl+G` (tasks pane), `Ctrl+T` (todo pane), `Ctrl+\` (Agent Dashboard), `Ctrl+L` (extensions modal), `Ctrl+R` (sessions), `Ctrl+S` (stash prompt), `Ctrl+;` (prompt queue), `F2`/`Ctrl+,` (settings), `Ctrl+.`/`Ctrl+X` (shortcuts), `Ctrl+P`/`?` (command palette), custom `~/.grok/keybindings.toml` (default `2.0.15+`), `Cmd+Shift+P` / `Ctrl+Shift+P` (Desktop IDE command palette / Agents Window toggle).
* **Customization Discovery & Precedence**:
  * Rules: `.grok/rules/*.md`, `AGENTS.md`, `CLAUDE.md` (compat), legacy `.cursor/rules/*.mdc`.
  * Skills & Workflows: `.grok/skills/<name>/SKILL.md`, `~/.grok/skills/`, `~/.agents/skills/`; `.grok/workflows/<name>.js`, `~/.grok/workflows/*.js` (auto-converts `.rhai`).
  * Hooks: `.grok/hooks/*.json`, `~/.grok/hooks/*.json` (`SessionStart`/`End`, `UserPromptSubmit`, `PreToolUse` [blocking, exit 2], `PostToolUse`/`Failure`, `Stop`/`Failure`, Subagent start hooks non-blocking in `2.0.25+`).
  * Config, Keys & MCP: `.grok/config.toml` (trusted bundled plugins `2.0.21+`), `~/.grok/config.toml`, `~/.grok/keybindings.toml`, `.cursor/mcp.json` (compat), `grok mcp`, `/plugins trust <path>`.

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

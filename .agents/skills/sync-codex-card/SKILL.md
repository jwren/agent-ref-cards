---
name: sync-codex-card
description: >-
  Audit, update, and synchronize the OpenAI Codex CLI reference cards (src/codex/codex-card.typ and src/codex/codex-master-card.typ) against official OpenAI documentation, Codex CLI command references, configuration architecture (AGENTS.md, config.toml, hooks.json, requirements.toml), sandboxing policies, and release updates. Use whenever verifying Codex commands, discovering new flags/settings, updating approval rules, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync OpenAI Codex Reference Cards

This skill guides agents in auditing, validating, and updating the **OpenAI Codex CLI** reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/codex/codex-card.typ`](../../../src/codex/codex-card.typ) — curated high-frequency desk reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/codex/codex-master-card.typ`](../../../src/codex/codex-master-card.typ) — comprehensive living catalog; newly released flags, slash commands, settings, and policies belong here first.

---

## 1. Authoritative Documentation Sources

Cross-check both live docs and local CLI output (when `codex` is installed):

* **OpenAI Codex Docs, Changelog & CLI Reference**:
  `https://developers.openai.com/codex/cli`
  `https://developers.openai.com/codex/changelog`
  `https://platform.openai.com/docs/codex`
  `https://github.com/openai/codex/releases`
* **Configuration (`config.toml`, `AGENTS.md`, `requirements.toml`)**:
  `https://developers.openai.com/codex/config-basic`
  `https://developers.openai.com/codex/guides/agents-md`
* **Local CLI Verification** *(if installed)*:
  `codex --version`, `codex --help`, `codex exec --help`, `codex review --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Use web search against the official URLs above and local `codex --help` output to verify:

* **Slash Commands**: `/init`, `/new` (also mid-turn), `/clear`, `/plan`, `/goal`, `/persistent`, `/review`, `/compact`, `/model` (`GPT-6.3 Astra` default), `/permissions`, `/agents`, `/subagents`, `/skills`, `/hooks`, `/plugins`, `/diff` (worktree-wide), `/fork`, `/ps`, `/stop`, `/btw`, `/copy`, `/status`, `/usage`, `/recap`, `/resume` (also mid-turn), `/config` (also mid-turn), `/mcp` (`/mcp login` autocomplete; live long-running MCP task progress), `/exit`.
* **CLI Subcommands, Flags & Triggers**: `codex`, `codex exec` (`--effort`, `--verbosity`, `--reasoning-summary`, `--json`, `--cloud`, `--env`, service tier/reviewer/web search/memory controls), `codex review` (`--effort`, `--verbosity`, `--reasoning-summary`), `codex resume` / `fork` (`--last`), `codex queue`, `codex remote-control` (`[experimental]`), `-p <profile>`, `-s <sandbox>`, `-a <approval>`, `--add-dir`, `--worktree`, `--oss`, `--approve-for-me`, `--yolo`, `!cmd`, `@path`, `$skill` (`-c`/`--config` deprecated to legacy keys only; `codex cloud` and `codex apply` removed in `v0.175.0`).
* **Keybindings**: `Tab` (autocomplete / steer turn while busy or sleeping), `Shift+Tab`, `Shift+Enter` / `Ctrl+J`, `Esc` / `Esc Esc`, `Ctrl+X O` (hide both sidebars), `Ctrl+C`, `Ctrl+D`, `Ctrl+G`, `Ctrl+O`, `Ctrl+L`, `Ctrl+R`, `↑` / `↓`.
* **Sandbox & Approval Policies**:
  * Sandbox (`-s`): `read-only`, `workspace-write` (eligible sessions default to automatic approval review `AutoReview` in `v0.180.0+`), `danger-full-access`.
  * Approval (`-a`): `on-request`, `never` (verify retired `untrusted` / `--full-auto` status).
  * OS sandboxing: Landlock/seccomp (Linux), `sandbox-exec` (macOS), AppContainer (Windows).
* **Customization Discovery & Precedence**:
  * Instructions: `AGENTS.md`, `AGENTS.override.md` (Git root to CWD) vs `~/.codex/AGENTS.md`.
  * Skills: `.agents/skills/<name>/SKILL.md` vs `~/.agents/skills/`, `~/.codex/skills/`.
  * Subagents: `.codex/agents/*.toml` vs `~/.codex/agents/*.toml`.
  * Exec Rules: `.codex/rules/*.rules` (Starlark `prefix_rule`) vs `~/.codex/rules/*.rules`.
  * Config & Profiles: `.codex/config.toml` (trusted), `<name>.config.toml` vs `~/.codex/config.toml`, `/etc/codex/`.
  * Hooks: `.codex/hooks.json` (`trusted_hash`), `[hooks]` vs `~/.codex/hooks.json`, `/etc/codex/`.
  * MCP: `[mcp_servers.<name>]` in `config.toml` (`codex mcp`).
  * Plugins: `plugin.json` (supports hooks in `v0.175.0+`; legacy `.codex-plugin/plugin.json`) vs `~/.codex/plugins/`, `~/.agents/plugins/`.
  * Enterprise Ceiling: `requirements.toml` (MDM/admin) $\succ$ CLI flags $\succ$ Project $\succ$ Profile $\succ$ User $\succ$ System.

### Step 2: Content Synchronization Rules
* **Master-First Cataloging**: Add new commands/flags to `codex-master-card.typ` first, then curate high-frequency updates into `codex-card.typ`.
* **Remove Retired Items**: Do not keep deprecated flags (`--config`, `--full-auto`, `CODEX.md`) except as brief migration callouts when helpful.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[codex]` in [`tool-versions.toml`](../../../tool-versions.toml) to the latest upstream release during sync audits.
* **Template Presets**: Keep `handout-doc` on `codex-card.typ` and `master-doc` on `codex-master-card.typ` (clean section titles, no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `codex-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`** and **all 4 margins $\ge 18.0\text{ pt}$**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile both Codex cards (1-page handout & master catalog)
make codex

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if codex-card.typ changed
make previews
```

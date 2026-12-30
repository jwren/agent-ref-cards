---
name: sync-antigravity-card
description: >-
  Audit, update, and synchronize the Google Antigravity reference cards (src/agy/agy-ide-card.typ and src/agy/agy-master-card.typ) against the latest official Google Antigravity documentation, built-in antigravity-guide and agy-customizations skills, CLI reference, hooks, and IDE architecture. Use whenever verifying command descriptions, discovering newly released flags/hooks/settings, removing deprecated commands, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Google Antigravity Reference Cards

This skill guides agents in auditing, validating, and updating the **Google Antigravity** reference cards:

* **1-Page Handout (`handout-doc`)**: [`src/agy/agy-ide-card.typ`](../../../src/agy/agy-ide-card.typ) — curated IDE quick reference (strict 1-page, $\ge 6.0\text{ pt}$ floor, $\ge 18.0\text{ pt}$ 4-edge margins).
* **Master Catalog (`master-doc`)**: [`src/agy/agy-master-card.typ`](../../../src/agy/agy-master-card.typ) — comprehensive living catalog spanning Antigravity IDE, App 2.0, and `agy` CLI.

---

## 1. Authoritative Documentation Sources

Cross-check both built-in skills and official live Markdown doc mirrors:

* **Built-in Local Skills** *(read first)*:
  * `antigravity-guide` (`SKILL.md` + `references/{ide,app,cli}.md`)
  * `agy-customizations` (`SKILL.md` + `docs/{rules,skills,hooks,plugins,mcp_servers,json_configs}.md`)
* **Official Live Docs Index & `.md` Mirrors**:
  * Sitemap: `https://antigravity.google/llms.txt`
  * Changelog: `https://antigravity.google/docs/changelog.md`
  * CLI Reference: `https://antigravity.google/docs/cli/reference.md`
  * Hooks / Permissions / Sandbox / Sidecars:
    `https://antigravity.google/docs/hooks.md`,
    `https://antigravity.google/docs/permissions.md`,
    `https://antigravity.google/docs/sandbox.md`,
    `https://antigravity.google/docs/sidecars.md`
* **Local CLI Verification** *(if installed)*:
  `agy --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Cross-reference `antigravity-guide`, `agy-customizations`, and `changelog.md` to verify:

* **Slash Commands & Scopes**:
  * **All Surfaces (`all`)**: `/goal`, `/plan`, `/compact`, `/schedule`, `/automation`, `/browser`, `/grill-me`, `/teamwork`, `/swarm`, `/run-workflow`, `/learn`, `/boost`, `/plugin` (hooks review requires `y`/`Y`; two-way App/Web sync), `/theme` (custom theme plugins & wallpapers) (confirm retired commands like `/owl` are absent).
  * **CLI TUI Specific (`cli`)**: `/add-dir`, `/agents`, `/artifact`, `/btw`, `/changelog`, `/clear` (`/new`), `/config` (`/settings`, incl. `Terminal Title` & `Show Headless Sessions`), `/context`, `/copy`, `/usage` (`/quota`, plus `/credits` for personal Google One AI credits), `/detach`, `/diff` (local & `--remote-agent`), `/exit` (`/quit`), `/fast`, `/feedback`, `/fork` (`/branch`), `/help`, `/hooks`, `/keybindings`, `/logout`, `/mcp`, `/model` (Gemini Neon/Helium/Carbon/Hydrogen/Argon, Orchestrator, per-subagent Gemini models), `/open`, `/permissions`, `/planning`, `/projects`, `/rename` (`/title`), `/resume` (`/switch`), `/rewind` (`/undo`, local & `--remote-agent`), `/skills`, `/statusline` (`model.id`, `model.quota_bucket`, `vcs`), `/tasks`, `/upgrade`, `/voice` (`/record`, `F5`).
* **CLI Flags & IDE Shortcuts**: `agy`, `agy agentview` (`Alt+[`), `agy server <start|status|stop|restart|run>` (`--server`/`--no-server`), `agy --hub` (`--hub-port`, default `4400`), `agy remote-control` (`--remote-agent`), `agy mic-serve`, `agy plugin validate` (`auth.json`, `themes/*.json`), `agy -p`, `agy -c`/`--continue`, `agy --agent`, `agy --model`, `agy --sandbox`, `--dangerously-skip-permissions`, `!cmd`, `@path`, `Tab`/`Shift+Tab`, `Shift+Backspace`, `Ctrl+G`, `F5`, `⌘+→`, `⌘+I`, `⌘+L`, `⌘+Shift+L`, `⌘+Shift+P`, `Esc`.
* **Customization Discovery Paths & Precedence**:
  * Rules: `.agents/rules/*.md`, `GEMINI.md`, `AGENTS.md` (CWD to repo root) vs `~/.gemini/config/rules/`.
  * Skills: `.agents/skills/<name>/SKILL.md` vs `~/.gemini/config/skills/`.
  * Custom Agents: `.agents/agents/<name>.md` (or `<name>/agent.md`, `.agents/agents.json`) vs `~/.gemini/config/agents/`.
  * Sidecars: `plugins/<name>/sidecars/<id>/` vs `~/.gemini/config/sidecars/`.
  * Hooks: `.agents/hooks.json` vs `~/.gemini/config/hooks.json` (and `<plugin_dir>/hooks.json`).
  * MCP: `plugins/<name>/mcp_config.json` vs `~/.gemini/config/mcp_config.json` (Stdio & Streamable HTTP).
  * Plugins & JSON Configs: `.agents/plugins/<name>/` (incl. `themes/*.json`), `.agents/{skills,plugins}.json` vs `~/.gemini/config/`; CLI custom themes in `~/.gemini/antigravity-cli/themes/`.
* **Lifecycle Hooks (`hooks.json`)**: `SessionStart`, `PreToolUse`, `PostToolUse`, `PreInvocation`, `PostInvocation`, `Stop` (plus Agent Plugins 1.1.0 `hooks.json` with `UserPromptSubmit` in CLI `v1.6.1+`) — camelCase JSON stdin/stdout contracts (`allow`, `deny`, `ask`, `force_ask`, `overwrite`, `overwriteResult`, `injectSteps`, `terminate`, `force_continue`, `continue`); Python SDK `google-antigravity` provides `InspectHook`, `DecideHook`, `TransformHook`.
* **Security & Execution Modes**: `always-proceed`, `request-review`, `strict`, `proceed-in-sandbox`; `Deny` $\succ$ `Ask` $\succ$ `Allow` (saved `allow` never overrides `ask`); Workspace Trust Restricted Mode blocks untrusted repo MCP/hooks/agents/workflows; Auto mode auto-approves read-only non-destructive MCP tools; local subagent nesting depth defaults to 5 (`v1.6.4+`); OS sandboxes (`sandbox-exec`, `nsjail`, AppContainer).
* **Context Mentions (`@`)**: `@file`/`@path`, `@conversation`, `@rules`, `@rules:<name>`, `@git`/`@diff`, `@terminal`, `@problems`, `@mcp`.
* **Workflow Artifacts & `<appData>` Roots**: `implementation_plan.md`, `walkthrough.md`, `*.webp`, `knowledge/metadata.json`, `.system_generated/logs/transcript.jsonl`, `scratch/`; base roots `~/.gemini/antigravity-cli/`, `~/.gemini/antigravity-ide/`, `~/.gemini/antigravity/`.

### Step 2: Content Synchronization Rules
* **Master-First Cataloging**: Add newly released commands, flags, or settings to `agy-master-card.typ` first, then curate high-frequency updates into `agy-ide-card.typ`.
* **Scope Clarity**: Maintain clear `all` / `cli` / `ide` scope tags on `agy-master-card.typ`.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage the shared `vYYYY.MM.DD` date tag in [`VERSION`](../../../VERSION) and update `[agy]` (`version` and `cli_version`) in [`tool-versions.toml`](../../../tool-versions.toml) to the latest upstream release during sync audits.
* **Template Presets**: Keep `handout-doc` on `agy-ide-card.typ` and `master-doc` on `agy-master-card.typ` (clean section titles, no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `agy-ide-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`**, **all 4 margins $\ge 18.0\text{ pt}$**, and **zero horizontal text overlaps (`overlaps: 0`)**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile both Antigravity cards (IDE 1-page handout & master catalog)
make agy

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if agy-ide-card.typ changed
make previews
```

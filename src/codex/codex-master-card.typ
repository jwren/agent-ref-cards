// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "OpenAI Codex Reference Card",
  subtitle: "v2026.12.04",
  font-size: 5.15pt,
  title-size: 9.2pt,
  subtitle-size: 4.9pt,
  header-spacing: 0.8pt,
  margin: (x: 0.42cm, top: 0.35cm, bottom: 0.95cm),
  leading: 0.28em,
)

#two-col(columns: (1.03fr, 0.97fr), gutter: 4pt)[
  #dense-card("Slash Commands")[
    #ref-table(
      columns: (0.98fr, 0.68fr, 2.74fr),
      inset: (x: 1.9pt, y: 0.68pt),
      header-stroke: 0.7pt,
      headers: ("Command", "Aliases", "Official Description & Workflow"),
      [`/init`], [---], [Scaffolds starter `AGENTS.md` repository instructions in current directory.],
      [`/new`], [---], [Starts a fresh chat session during an active conversation.],
      [`/clear`], [---], [Clears terminal viewport and resets active conversation context.],
      [`/compact`], [---], [Summarizes conversation history to prevent hitting context window limits.],
      [`/recap`], [---], [Generates an on-demand summary of the current conversation state.],
      [`/plan`], [---], [Toggles multi-step planning mode to map changes before executing edits.],
      [`/goal`], [---], [Sets, pauses, resumes, edits, or clears a persistent autonomous goal loop.],
      [`/review`], [---], [Reviews current workspace changes, diffs, or PRs to spot bugs and issues.],
      [`/model`], [---], [Switches active model (GPT-6 Sol / Astra / Luna) and reasoning effort.],
      [`/permissions`], [---], [Views or adjusts approval policy (`on-request`, `never`) and sandbox mode.],
      [`/approve`], [---], [Approves one retry of a recent automatic-review denial (`AutoReview`).],
      [`/presets`], [---], [Manages and switches saved Codex configuration or harness presets.],
      [`/config`], [---], [Opens interactive preferences UI; inspect merged layers with `/debug-config`.],
      [`/skills`], [---], [Browses, manages, and toggles installed modular Agent Skills (`SKILL.md`).],
      [`/hooks`], [---], [Inspects and manages configured lifecycle hooks and trust verification.],
      [`/plugins`], [---], [Lists, enables, disables, and configures installed plugins and extensions.],
      [`/apps`], [---], [Manages connected apps and external tool integrations for the workspace.],
      [`/memories`], [---], [Configures reading from and writing to persistent cross-session memories.],
      [`/agents`], [`/subagents`], [Opens agent command center to switch threads or manage custom subagents.],
      [`/mcp`], [---], [Lists, inspects, and authenticates MCP servers (`/mcp login <name>`).],
      [`/diff`], [---], [Displays current Git diffs (including untracked files) in the workspace.],
      [`/worktree`], [---], [Creates or switches isolated Git worktrees for parallel task sessions.],
      [`/btw` / `/side`], [---], [Asks a quick side question or opens a temporary side chat off main thread.],
      [`/copy`], [---], [Copies the latest completed Codex output to clipboard (shortcut `Ctrl+O`).],
      [`/resume`], [---], [Lists and resumes previous saved sessions by ID, name, or timestamp.],
      [`/fork`], [---], [Branches current session into a new local chat thread without altering origin.],
      [`/rename`], [---], [Renames active session; manage saved threads via `/archive`, `/delete`, `/export`.],
      [`/ps`], [---], [Lists active background processes, terminals, and spawned worker threads.],
      [`/stop`], [`/clean`], [Stops running background terminals or cleans up active worker tasks.],
      [`/status`], [---], [Displays active session config, model, sandbox state, and context limits.],
      [`/usage`], [---], [Displays session token consumption, quotas, and rate-limit reset status.],
      [`/keymap`], [---], [Views or customizes TUI shortcuts; toggle Vim editing with `/vim`.],
      [`/theme`], [---], [Customizes TUI theme; configure status bar via `/statusline` or `/experimental`.],
      [`/cd` / `/pwd`], [`/cwd`], [Changes or prints the active working directory inside the session.],
      [`/feedback`], [---], [Sends diagnostic logs and bug reports directly to OpenAI maintainers.],
      [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
      [`/exit`], [`/quit`], [Exits and terminates the active interactive Codex CLI session.]
    )
  ]

  #v(1.8pt)

  #dense-card("CLI Subcommands, Flags & Keybindings")[
    #ref-table(
      columns: (1.18fr, 1.97fr),
      inset: (x: 2.0pt, y: 0.72pt),
      header-stroke: 0.7pt,
      headers: ("Command / Flag / Key", "Operation & Modality"),
      [`codex`], [Launch interactive TUI session in current working directory.],
      [`codex exec "prompt"`], [Run non-interactive headless task (`codex e`; `--json` JSONL stream).],
      [`codex review`], [Run non-interactive code review on local diff, branch, or PR.],
      [`codex resume` / `fork`], [Resume or fork previous interactive session (`--last` for most recent).],
      [`codex apply`], [Apply latest Codex diff via `git apply` (`codex a`; also `codex cloud`).],
      [`codex agents`], [Open the agent command center to browse and switch sessions.],
      [`codex mcp` / `plugin`], [Manage MCP servers (`mcp add`) and plugins (`plugin add`).],
      [`codex sandbox`], [Execute arbitrary commands inside a Codex OS-level sandbox.],
      [`codex execpolicy check`], [Validate Starlark `.rules` files against sample command vectors.],
      [`codex login` / `doctor`], [Authenticate (OAuth/device/API key), diagnose setup, or `codex update`.],
      [`-m` / `--model <id>`], [Force specific model (e.g. `gpt-6.2-sol`, `gpt-6.2-astra`, `gpt-6-luna`).],
      [`-p` / `--profile <n>`], [Load standalone profile `$CODEX_HOME/<n>.config.toml`.],
      [`-c` / `--config k=v`], [Override any `config.toml` option dynamically for a single run.],
      [`-a <pol>` / `-s <mode>`], [Set `--ask-for-approval` (`on-request`, `never`) & `--sandbox` mode.],
      [`--approve-for-me`], [Auto-review preset (`workspace-write` + `on-request`; alias `--not-so-yolo`).],
      [`--add-dir` / `-C <p>`], [Grant extra write directories (repeatable) or set working dir (`--cd`).],
      [`--worktree` / `--oss`], [Run in isolated Git worktree or route to local Ollama / LM Studio / vLLM.],
      [`--yolo`], [Alias for `--dangerously-bypass-approvals-and-sandbox` (containers only).],
      [#keys("Tab", "Shift+Tab")], [Autocomplete (or queue next turn while busy); cycle TUI modes (`Shift+Tab`).],
      [#keys("Shift+Enter", "Ctrl+J")], [Insert multiline newline in prompt without submitting.],
      [#keys("Esc", "Esc Esc")], [Stop active turn (`Esc`); edit prior prompt & fork history (`Esc Esc`).],
      [#keys("Ctrl+G", "Ctrl+O")], [Edit draft in external `$EDITOR` (`Ctrl+G`); copy last output (`Ctrl+O`).],
      [#keys("Ctrl+L", "Ctrl+R")], [Clear screen keeping context (`Ctrl+L`); reverse history search (`Ctrl+R`).],
      [#keys("Ctrl+C", "Ctrl+D")], [Interrupt/close session (`Ctrl+C`); exit from empty prompt (`Ctrl+D`).]
    )
  ]

  #v(1.8pt)

  #dense-card("Sandbox, Approval & ExecPolicy Engine")[
    #ref-table(
      columns: (1.10fr, 2.30fr),
      inset: (x: 2.0pt, y: 0.72pt),
      header-stroke: 0.7pt,
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; blocks all workspace file writes and network access.],
      [`workspace-write` (`-s`)], [Default: allows writes only inside workspace & `/tmp`; network blocked.],
      [`danger-full-access`], [Disables OS sandbox; commands run with full host user permissions.],
      [`on-request` (`-a`)], [Pauses to ask approval for escalated or sensitive command actions.],
      [`never` (`-a`)], [Suppresses interactive prompts; commands stay bounded by active sandbox.],
      [`.rules` (`prefix_rule`)], [Starlark argv-prefix command policy: `forbidden` $succ$ `prompt` $succ$ `allow`.]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Deprecated*: `--full-auto` & `approval_policy = "untrusted"` retired • *Bypass*: `--yolo` (containers only) • *OS*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #dense-card([Composer Triggers (`@`, `$`, `!`, `/`)])[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      inset: (x: 2.0pt, y: 0.78pt),
      header-stroke: 0.7pt,
      headers: ("Trigger", "Injected Context or Execution Modality"),
      [`@file` / `@path`], [Attaches targeted workspace files, folders, or code symbols to prompt.],
      [`$<skill-name>`], [Loads and invokes an Agent Skill (`SKILL.md`) on demand with full instructions.],
      [`!cmd`], [Executes a direct shell command from the interactive composer.],
      [`/<command>`], [Opens filtered built-in slash command menu (model, goal, review, MCP).]
    )
  ]

  #v(1.8pt)

  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.38fr, 1.37fr),
      inset: (x: 2.0pt, y: 0.74pt),
      header-stroke: 0.7pt,
      headers: ("Customization", "Workspace Path (High Pri)", "Global / System Path"),
      [*Instructions*], [`AGENTS.md`, `AGENTS.override.md`], [`~/.codex/AGENTS.md`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.agents/skills/`, `~/.codex/skills/`],
      [*Subagents*], [`.codex/agents/*.toml`], [`~/.codex/agents/*.toml`],
      [*Exec Rules*], [`.codex/rules/*.rules` (trusted)], [`~/.codex/rules/*.rules`],
      [*Config*], [`.codex/config.toml` (trusted)], [`~/.codex/config.toml`, `/etc/codex/`],
      [*Profiles*], [Selected via `--profile <name>`], [`~/.codex/<name>.config.toml`],
      [*Hooks*], [`.codex/hooks.json`, `[hooks]`], [`~/.codex/hooks.json`, `/etc/codex/`],
      [*MCP Config*], [`[mcp_servers.<name>]` in TOML], [`~/.codex/config.toml` (`codex mcp`)],
      [*Plugins*], [`plugin.json` (`.codex-plugin/` legacy)], [`~/.codex/plugins/`, `~/.agents/plugins/`]
    )
    #note(top-spacing: 0.3pt, size: 4.45pt)[*Hard Ceiling*: Enterprise/MDM `requirements.toml` (non-overridable) • *Config Defaults*: CLI `-c` $succ$ Trusted `.codex/config.toml` $succ$ Profile $succ$ User `~/.codex/config.toml` $succ$ `/etc/codex/config.toml` $succ$ Built-ins.]
  ]

  #v(1.8pt)

  #dense-card([Instructions (`AGENTS.md`) & Subagents (`.codex/agents/`)])[
    #text(4.6pt)[Persistent repo instructions aggregated from Git root to CWD; custom subagents defined as `.toml` files in `.codex/agents/`.]
    #v(0.3pt)
    #grid(
      columns: (1.18fr, 0.92fr),
      gutter: 2.5pt,
      [
        #codeblock("# Build & Test Commands
- pytest tests/: Run unit/integration tests
- flake8 src/: Run lint & style checks
# Code Style & Review Guardrails
- Enforce strict type hints; no secrets.")
      ],
      [
        #codeblock("# .codex/agents/auditor.toml
model = \"gpt-6.2-astra\"
reasoning_effort = \"high\"
sandbox = \"read-only\"
instructions = \"Audit PR code.\"")
      ]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*AGENTS Hierarchy*: CWD `AGENTS.override.md` $succ$ `AGENTS.md` (root-to-CWD) $succ$ `~/.codex/AGENTS.md` • Customize fallback names via `project_doc_fallback_filenames`.]
  ]

  #v(1.8pt)

  #dense-card([Skills (`$skill` & `SKILL.md`)])[
    #text(4.6pt)[Modular workflows using progressive disclosure: metadata loads first; full body loads when matched or `$skill` is invoked.]
    #v(0.3pt)
    #grid(
      columns: (1.22fr, 0.88fr),
      gutter: 2.5pt,
      [
        #codeblock("skill-name/
├── SKILL.md (required spec)
├── scripts/ (tools, optional)
├── references/ (docs, optional)
└── assets/ (templates, optional)")
      ],
      [
        #codeblock("---
name: technical-doc
description: Write docs
---
# Instructions
Follow style guide...")
      ]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Scopes*: Repo (`.agents/skills/`) $succ$ User (`~/.agents/skills/`, `~/.codex/skills/`) $succ$ System (`/etc/codex/skills/`) $succ$ Plugins • Toggle via `[[skills.config]]`.]
  ]

  #v(1.8pt)

  #dense-card([Hooks (`hooks.json` / `[hooks]`)])[
    #text(4.6pt)[Event-driven shell/MCP handlers; local hooks require `trusted_hash` verification in `config.toml` (hash drift skips execution).]
    #v(0.3pt)
    #ref-table(
      columns: (1.02fr, 0.78fr, 1.70fr),
      inset: (x: 2.0pt, y: 0.72pt),
      header-stroke: 0.7pt,
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session], [Initialize session context, env checks, or teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment user prompt before model evaluation.],
      [`Pre` / `PostModelRequest`], [Inference], [Intercept, audit, or log outgoing/incoming model requests.],
      [`PreToolUse`], [Tool call], [Match tool regex (`Bash|apply_patch|mcp__.*`) to gate or block.],
      [`PermissionRequest`], [Approval], [Evaluate or automate escalated permission prompts programmatically.],
      [`PostToolUse`], [Tool call], [Post-execution auto-formatting, lint checks, or telemetry.],
      [`SubagentStart` / `Stop`], [Subagent], [Track, configure, or audit spawned custom subagent runs.],
      [`Pre` / `PostCompact`], [Context], [Hook before/after context compaction to preserve critical state.],
      [`Stop` / `Interrupt`], [Turn end], [Run quality gates before exit or handle user interruption cleanup.]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Storage*: `.codex/hooks.json`, `~/.codex/hooks.json`, `/etc/codex/hooks.json`, or `[hooks]` in `config.toml` • Admin ceilings via `/etc/codex/requirements.toml`.]
  ]

  #v(1.8pt)

  #dense-card("MCP (Model Context Protocol) & ExecPolicy Rules")[
    #text(4.6pt)[Connect stdio/HTTP MCP servers (`[mcp_servers.<name>]`) and govern external commands via Starlark `.rules`.]
    #v(0.3pt)
    #grid(
      columns: (1.16fr, 0.94fr),
      gutter: 2.5pt,
      [
        #codeblock("[mcp_servers.openaiDocs]
url = \"https://developers.openai.com/mcp\"
[mcp_servers.sqlite]
command = \"uvx\"
args = [\"mcp-server-sqlite\", \"--db\", \"a.db\"]")
      ],
      [
        #codeblock("# ~/.codex/rules/default.rules
prefix_rule(
  pattern = [\"gh\", \"pr\", \"view\"],
  decision = \"prompt\",
)")
      ]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*MCP*: Manage via `codex mcp add` & `/mcp login <name>` • *Rules*: Strictest wins (`forbidden` $succ$ `prompt` $succ$ `allow`); verify via `codex execpolicy check`.]
  ]
]

#v(2.0pt)

#dense-card("Configuration & Workspace Architecture", inset: 2.6pt)[
  #ref-table(
    columns: (0.95fr, 1.52fr, 2.13fr),
    inset: (x: 2.5pt, y: 0.85pt),
    header-stroke: 0.7pt,
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Persistent project instructions & code review rules aggregated from Git root to CWD.],
    [*Config & Profiles*], [`~/.codex/config.toml`, `<name>.config.toml`], [User defaults, standalone `--profile` configs, and trusted project `.codex/config.toml` overrides.],
    [*Governance Ceiling*], [`/etc/codex/requirements.toml` (MDM/Cloud)], [Non-overridable enterprise constraints (allowed profiles, blocked sandboxes, network ceilings).],
    [*Hooks & Exec Rules*], [`.codex/hooks.json`, `.codex/rules/*.rules`], [Hash-verified lifecycle hooks (`trusted_hash`) and Starlark `prefix_rule` execution guardrails.],
    [*Subagents & Plugins*], [`.codex/agents/*.toml`, `~/.codex/plugins/`], [Specialized parallel worker definitions and portable `plugin.json` skill/MCP bundles.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs supporting `/resume`, `/fork`, `/recap`, and `/compact` summarization.],
    [*Agent Skills*], [`.agents/skills/`, `~/.agents/skills/`], [Progressive-disclosure `SKILL.md` workflows triggered automatically or via `$<skill-name>`.]
  )
  #note(top-spacing: 0.3pt, size: 4.5pt, fill: luma(80))[*Storage Paths*: Global Config: `~/.codex/` (`$CODEX_HOME`) • Repo Skills: `.agents/skills/` • Local Marketplaces: `~/.agents/plugins/marketplace.json` • System: `/etc/codex/`]
]

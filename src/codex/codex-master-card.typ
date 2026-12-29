// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(title: "OpenAI Codex Reference Card", tool-key: "codex")

#two-col[
  #dense-card("Slash Commands")[
    #ref-table(
      columns: (1.05fr, 0.34fr, 3.01fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`/init`], tag-all, [Scaffolds starter `AGENTS.md` repository instructions in current directory.],
      [`/compact`], tag-all, [Summarizes conversation history to prevent hitting context window limits.],
      [`/plan`], tag-all, [Toggles multi-step planning mode to map changes before executing edits.],
      [`/goal`], tag-all, [Sets, pauses, resumes, edits, or clears a persistent autonomous goal loop.],
      [`/review`], tag-all, [Reviews current workspace changes, diffs, or PRs to spot bugs and issues.],
      [`/model`], tag-all, [Switches active model (`GPT-6.3 Astra` default, `GPT-6.2 Sol`, `GPT-6 Luna`) and effort.],
      [`/approve`], tag-all, [Approves one retry of a recent automatic-review denial (`AutoReview`).],
      [`/memories`], tag-all, [Configures reading from and writing to persistent cross-session memories.],
      [`/mcp`], tag-all, [Lists, inspects, & logs into MCP servers (`/mcp login`); tracks long-running MCP tasks.],
      [`/fork`], tag-all, [Branches current session into a new local chat thread without altering origin.],
      [`/btw`, `/side`], tag-all, [Asks a quick side question or opens a temporary side chat off main thread.],
      [`/feedback`], tag-all, [Sends diagnostic logs and bug reports directly to OpenAI maintainers.],
      [`/new`], tag-cli, [Starts a fresh chat session (even while a turn is running).],
      [`/clear`], tag-cli, [Clears terminal viewport and resets active conversation context.],
      [`/recap`], tag-cli, [Generates an on-demand summary of the current conversation state.],
      [`/permissions`], tag-cli, [Views or adjusts approval policy (`on-request`, `never`) and sandbox mode.],
      [`/persistent`], tag-cli, [Toggles Persistent reasoning mode on or off for the active session.],
      [`/presets`], tag-cli, [Manages and switches saved Codex configuration or harness presets.],
      [`/config`], tag-cli, [Opens preferences UI (also mid-turn); inspect merged layers with `/debug-config`.],
      [`/skills`], tag-cli, [Browses, manages, and toggles installed modular Agent Skills (`SKILL.md`).],
      [`/hooks`], tag-cli, [Inspects and manages configured lifecycle hooks and trust verification.],
      [`/plugins`], tag-cli, [Lists, enables, disables, and configures installed plugins and extensions.],
      [`/apps`], tag-cli, [Manages connected apps and external tool integrations for the workspace.],
      [`/agents`, `/subagents`], tag-cli, [Opens agent command center to switch threads or manage custom subagents.],
      [`/diff`], tag-cli, [Displays staged, unstaged, and untracked Git diffs across the full worktree.],
      [`/worktree`], tag-cli, [Creates or switches isolated Git worktrees for parallel task sessions.],
      [`/copy`], tag-cli, [Copies the latest completed Codex output to clipboard (shortcut `Ctrl+O`).],
      [`/resume`], tag-cli, [Lists and resumes saved sessions by ID, name, or timestamp (also mid-turn).],
      [`/rename`], tag-cli, [Renames active session; manage saved threads via `/archive`, `/delete`, `/export`.],
      [`/ps`], tag-cli, [Lists active background processes, terminals, and spawned worker threads.],
      [`/stop`, `/clean`], tag-cli, [Stops running background terminals or cleans up active worker tasks.],
      [`/status`], tag-cli, [Displays active session config, model, sandbox state, and context limits.],
      [`/usage`], tag-cli, [Displays session token consumption, quotas, and rate-limit reset status.],
      [`/keymap`], tag-cli, [Views or customizes TUI shortcuts; toggle Vim editing with `/vim`.],
      [`/theme`], tag-cli, [Customizes TUI theme; configure status bar via `/statusline` or `/experimental`.],
      [`/cd`, `/pwd`, `/cwd`], tag-cli, [Changes or prints the active working directory inside the session.],
      [`/logout`], tag-cli, [Signs out of current active account and clears cached auth credentials.],
      [`/exit`, `/quit`], tag-cli, [Exits and terminates the active interactive Codex CLI session.],
      [`/ide-context`], tag-ide, [Toggles automatic inclusion of open editor files and selection context.],
      [`/cloud`, `/local`], tag-ide, [Toggles execution between Codex Cloud and the local workspace.],
      [`/cloud-environment`], tag-ide, [Selects a saved Codex Cloud environment for cloud-backed tasks.],
      [`/fast`], tag-ide, [Toggles the Fast service tier on or off for the current session.],
      [`/project`], tag-ide, [Selects the active project context for new IDE chat threads.],
      [`/reasoning`], tag-ide, [Adjusts model reasoning effort level for the current IDE session.]
    )
  ]


  #dense-card("CLI Subcommands, Flags & Keybindings")[
    #ref-table(
      columns: (1.18fr, 1.97fr),
      headers: ("Command / Flag / Key", "Operation & Modality"),
      [`codex`], [Launch interactive TUI session in current working directory.],
      [`codex exec "prompt"`], [Headless (`codex e`; `--effort`, `--verbosity`, `--reasoning-summary`, `--json`, `--cloud`, `--trust`).],
      [`codex review`], [Non-interactive code review on diff, branch, or PR (`--effort`, `--verbosity`, `--reasoning-summary`).],
      [`codex resume` / `fork`], [Resume or fork previous interactive session (`--last`, `--all`, `--cloud`).],
      [`codex exec --cloud`], [Run or resume scripted Codex Cloud task (`--env <id>`; replaces `cloud`/`apply`).],
      [`codex agents`], [Open the agent command center to browse and switch sessions.],
      [`codex queue` / `remote-control`], [Queue message for an existing session or run `[experimental]` remote-control daemon.],
      [`codex mcp` / `plugin`], [Manage MCP servers (`mcp add`) and plugins (`plugin add`).],
      [`codex sandbox`], [Execute arbitrary commands inside a Codex OS-level sandbox.],
      [`codex execpolicy check`], [Validate Starlark `.rules` files against sample command vectors.],
      [`codex login` / `doctor`], [Authenticate (OAuth/device/API key), diagnose setup, or `codex update`.],
      [`-m` / `--model <id>`], [Force specific model (e.g. `gpt-6.3-astra` default, `gpt-6.2-sol`, `gpt-6-luna`).],
      [`-p` / `--profile <n>`], [Load standalone profile `$CODEX_HOME/<n>.config.toml`.],
      [`-c` / `--config k=v`], [Deprecated: override legacy keys only (prefer dedicated flags or `config.toml`).],
      [`-a <pol>` / `-s <mode>`], [Set `--ask-for-approval` (`on-request`, `never`) & `--sandbox` mode.],
      [`--approve-for-me`], [Route approvals via auto-review using the `workspace-write` sandbox.],
      [`--cloud` / `--env <id>`], [Open or resume session on Codex Cloud targeting saved environment.],
      [`--add-dir` / `-C <p>`], [Grant extra write dirs, attach `-i <file>`, or set working dir (`--cd`).],
      [`--worktree` / `--oss`], [Run in isolated Git worktree or route to Ollama / LM Studio / vLLM (`--search`).],
      [`--yolo`], [Alias for `--dangerously-bypass-approvals-and-sandbox` (containers only).],
      [#keys("Tab", "Shift+Tab")], [Autocomplete (or steer current turn while busy/sleeping); cycle modes (`Shift+Tab`).],
      [#keys("Shift+Enter", "Ctrl+J")], [Insert multiline newline in prompt without submitting.],
      [#keys("Esc", "Esc Esc")], [Stop active turn (`Esc`); edit prior prompt & fork history (`Esc Esc`).],
      [#keys("Ctrl+G", "Ctrl+O")], [Edit draft in external `$EDITOR` (`Ctrl+G`); copy last output (`Ctrl+O`).],
      [#keys("Ctrl+L", "Ctrl+R")], [Clear screen keeping context (`Ctrl+L`); reverse history search (`Ctrl+R`).],
      [#kbd("Ctrl+X O")], [Hide both sidebars to focus on conversation while preserving prompt draft.],
      [#keys("Ctrl+C", "Ctrl+D")], [Interrupt/close session (`Ctrl+C`); exit from empty prompt (`Ctrl+D`).]
    )
  ]


  #dense-card("Sandbox, Approval & ExecPolicy Engine")[
    #ref-table(
      columns: (1.10fr, 2.30fr),
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; blocks all workspace file writes and network access.],
      [`workspace-write` (`-s`)], [Default: writes inside workspace & `/tmp`; eligible sessions default to `AutoReview`.],
      [`danger-full-access`], [Disables OS sandbox; commands run with full host user permissions.],
      [`on-request` (`-a`)], [Pauses to ask approval for escalated or sensitive command actions.],
      [`never` (`-a`)], [Suppresses interactive prompts; commands stay bounded by active sandbox.],
      [`.rules` (`prefix_rule`)], [Starlark argv-prefix command policy: `forbidden` $succ$ `prompt` $succ$ `allow`.]
    )
    #note[*Deprecated*: `--full-auto` & `untrusted` retired • Rerun outside sandbox prompts separately • *Bypass*: `--yolo` (containers only) • *OS*: Landlock, sandbox-exec, AppContainer.]
  ]
][
  #dense-card([Composer Triggers (`@`, `$`, `!`, `/`)])[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      headers: ("Trigger", "Injected Context or Execution Modality"),
      [`@file` / `@path`], [Attaches targeted workspace files, folders, or code symbols to prompt.],
      [`$<skill-name>`], [Loads and invokes an Agent Skill (`SKILL.md`) on demand with full instructions.],
      [`!cmd`], [Executes a direct shell command from the interactive composer.],
      [`/<command>`], [Opens filtered built-in slash command menu (model, goal, review, MCP).]
    )
  ]


  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.38fr, 1.37fr),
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
    #note[*Hard Ceiling*: Enterprise/MDM `requirements.toml` (non-overridable) • *Config Defaults*: CLI flags $succ$ Trusted `.codex/config.toml` $succ$ Profile $succ$ User `~/.codex/config.toml` $succ$ `/etc/codex/config.toml` $succ$ Built-ins.]
  ]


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
model = \"gpt-6.3-astra\"
reasoning_effort = \"high\"
sandbox = \"read-only\"
instructions = \"Audit PR code.\"")
      ]
    )
    #note[*AGENTS Hierarchy*: CWD `AGENTS.override.md` $succ$ `AGENTS.md` (root-to-CWD) $succ$ `~/.codex/AGENTS.md` • Customize fallback names via `project_doc_fallback_filenames`.]
  ]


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
    #note[*Scopes*: Repo (`.agents/skills/`) $succ$ User (`~/.agents/skills/`, `~/.codex/skills/`) $succ$ System (`/etc/codex/skills/`) $succ$ Plugins • Toggle via `[[skills.config]]`.]
  ]


  #dense-card([Hooks (`hooks.json` / `[hooks]`)])[
    #text(4.6pt)[Event-driven shell/MCP handlers; local hooks require `trusted_hash` verification in `config.toml` (hash drift skips execution).]
    #v(0.3pt)
    #ref-table(
      columns: (1.02fr, 0.78fr, 1.70fr),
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
    #note[*Storage*: `.codex/hooks.json`, `~/.codex/hooks.json`, `/etc/codex/hooks.json`, or `[hooks]` in `config.toml` • Admin ceilings via `/etc/codex/requirements.toml`.]
  ]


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
    #note[*MCP*: Manage via `codex mcp add` & `/mcp login <name>` • *Rules*: Strictest wins (`forbidden` $succ$ `prompt` $succ$ `allow`); verify via `codex execpolicy check`.]
  ]
]


#dense-card("Configuration & Workspace Architecture", inset: 2.6pt)[
  #ref-table(
    columns: (0.95fr, 1.52fr, 2.13fr),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Persistent project instructions & code review rules aggregated from Git root to CWD.],
    [*Config & Profiles*], [`~/.codex/config.toml`, `<name>.config.toml`], [User defaults, standalone `--profile` configs, and trusted project `.codex/config.toml` overrides.],
    [*Governance Ceiling*], [`/etc/codex/requirements.toml` (MDM/Cloud)], [Non-overridable enterprise constraints (allowed profiles, blocked sandboxes, network ceilings).],
    [*Hooks & Exec Rules*], [`.codex/hooks.json`, `.codex/rules/*.rules`], [Hash-verified lifecycle hooks (`trusted_hash`) and Starlark `prefix_rule` execution guardrails.],
    [*Subagents & Plugins*], [`.codex/agents/*.toml`, `~/.codex/plugins/`], [Specialized parallel worker definitions and portable `plugin.json` skill/MCP/hook bundles.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs supporting `/resume`, `/fork`, `/recap`, and `/compact` summarization.],
    [*Agent Skills*], [`.agents/skills/`, `~/.agents/skills/`], [Progressive-disclosure `SKILL.md` workflows triggered automatically or via `$<skill-name>`.]
  )
  #note(fill: luma(80))[*Storage Paths*: Global Config: `~/.codex/` (`$CODEX_HOME`) • Repo Skills: `.agents/skills/` • Local Marketplaces: `~/.agents/plugins/marketplace.json` • System: `/etc/codex/`]
]

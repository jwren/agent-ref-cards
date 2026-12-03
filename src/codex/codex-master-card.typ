// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "OpenAI Codex Reference Card",
  subtitle: "v2026.12.03",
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
      columns: (0.95fr, 0.75fr, 2.7fr),
      inset: (x: 1.9pt, y: 0.72pt),
      header-stroke: 0.7pt,
      headers: ("Command", "Aliases", "Official Description & Workflow"),
      [`/init`], [---], [Scaffolds starter `AGENTS.md` repository instructions in current directory.],
      [`/help`], [`?`], [Opens interactive help panel showing commands, shortcuts, and active modes.],
      [`/clear`], [`/new`], [Clears conversation history and resets active context memory.],
      [`/compact`], [---], [Summarizes visible conversation history to free context window tokens.],
      [`/plan`], [---], [Toggles multi-step planning mode to map changes before executing edits.],
      [`/review`], [---], [Evaluates recent workspace changes, diffs, or PRs for bugs and issues.],
      [`/model`], [---], [Switches coding model (GPT-5.x / GPT-6 series) and reasoning effort.],
      [`/permissions`], [`/approvals`], [Views or adjusts approval policy (`on-request`, `never`) and sandbox mode.],
      [`/skills`], [---], [Browses, manages, and toggles installed modular Agent Skills (`SKILL.md`).],
      [`/agent`], [`/agents`], [Opens agent manager to switch active threads or coordinate subagents.],
      [`/mcp`], [---], [Lists or authenticates MCP servers (`/mcp verbose`, `/mcp login <name>`).],
      [`/diff`], [---], [Displays current Git diffs (including untracked files) in the workspace.],
      [`/context`], [---], [Visualizes context window usage, loaded rules/skills, and token breakdown.],
      [`/cost`], [`/usage`], [Displays session token consumption metrics and API usage breakdown.],
      [`/resume`], [---], [Lists and resumes previous conversation sessions by ID or timestamp.],
      [`/fork`], [---], [Copies current session into a new local chat branch or Git worktree.],
      [`/rewind`], [`/undo`], [Rolls back conversation history and file changes to an earlier point.],
      [`/tasks`], [---], [Displays active background processes, subagents, and command logs.],
      [`/status`], [---], [Displays active session configuration, model parameters, and sandbox state.],
      [`/feedback`], [---], [Submits bug reports with session diagnostic context directly to OpenAI.],
      [`/login`], [---], [Authenticates CLI with ChatGPT account or OpenAI API credentials.],
      [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
      [`/exit`], [`/quit`], [Exits and terminates the active interactive Codex CLI session.]
    )
  ]

  #v(1.8pt)

  #dense-card("CLI Flags & Terminal Modalities")[
    #ref-table(
      columns: (1.1fr, 2.05fr),
      inset: (x: 2.0pt, y: 0.95pt),
      header-stroke: 0.7pt,
      headers: ("Flag / Key", "Operation & Modality"),
      [`codex`], [Launch interactive TUI session in current working directory.],
      [`codex exec "prompt"`], [Execute single non-interactive headless command with tools and exit.],
      [`codex resume`], [Resume most recent or selected session from local workspace history.],
      [`codex --model <id>`], [Force specific OpenAI model backend for this run (e.g. GPT-5.x / GPT-6).],
      [`codex -c key=val`], [Override any `config.toml` option dynamically for a single invocation.],
      [`codex -a <policy>`], [Set `--ask-for-approval` policy (`on-request`, `never`).],
      [`codex -s <mode>`], [Set `--sandbox` boundary (`read-only`, `workspace-write`, `danger-full-access`).],
      [`codex --add-dir <p>`], [Grant write access to additional directories beyond workspace root.],
      [`codex --oss`], [Route requests to local open-weight providers (Ollama, LM Studio, vLLM).],
      [`codex --yolo`], [Alias for `--dangerously-bypass-approvals-and-sandbox` (containers only).],
      [`$<skill-name>`], [Explicitly invoke a modular Agent Skill on demand (e.g. `$skill-creator`).],
      [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
      [`@path`], [Type `@` to attach workspace files, symbols, or integrated tools.],
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Complete paths/commands or cycle UI focus.],
      [#keys("Shift+Enter", "Ctrl+J")], [Insert multiline newline in prompt without submitting.],
      [#keys("Ctrl+C", "Ctrl+D")], [Interrupt active turn (`Ctrl+C`) or exit empty prompt (`Ctrl+D`).]
    )
  ]

  #v(1.8pt)

  #dense-card("Sandbox & Approval Engine")[
    #ref-table(
      columns: (1.10fr, 2.30fr),
      inset: (x: 2.0pt, y: 0.85pt),
      header-stroke: 0.7pt,
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; blocks all workspace file writes and network access.],
      [`workspace-write` (`-s`)], [Default: allows writes only inside workspace & `/tmp`; network blocked.],
      [`danger-full-access`], [Disables OS sandbox; commands run with full host user permissions.],
      [`on-request` (`-a`)], [Pauses to ask approval for escalated or sensitive command actions.],
      [`never` (`-a`)], [Suppresses interactive prompts; commands stay bounded by active sandbox.]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Bypass*: `--yolo` (`--dangerously-bypass-approvals-and-sandbox`; containers only) • *OS Sandboxes*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #dense-card("Composer Triggers (`@`, `$`, `!`)")[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      inset: (x: 2.0pt, y: 0.95pt),
      header-stroke: 0.7pt,
      headers: ("Trigger", "Injected Context or Execution Modality"),
      [`@file` / `@path`], [Attaches targeted workspace files, folders, or code symbols to prompt.],
      [`$<skill-name>`], [Loads and invokes an Agent Skill (`SKILL.md`) on demand with full instructions.],
      [`!cmd`], [Executes a direct shell command from the interactive composer.],
      [`/<command>`], [Opens filtered built-in slash command menu (session, model, review, MCP).]
    )
  ]

  #v(1.8pt)

  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.9fr, 1.35fr, 1.35fr),
      inset: (x: 2.0pt, y: 0.9pt),
      header-stroke: 0.7pt,
      headers: ("Customization", "Workspace Path (High Pri)", "Global / System Path"),
      [*Instructions*], [`AGENTS.md`, `AGENTS.override.md`], [`~/.codex/AGENTS.md`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.agents/skills/`, `~/.codex/skills/`],
      [*Config*], [`.codex/config.toml` (trusted)], [`~/.codex/config.toml`],
      [*Hooks*], [`.codex/hooks.json`, `[hooks]`], [`~/.codex/hooks.json`, `/etc/codex/`],
      [*MCP Config*], [`[mcp_servers.<name>]` in TOML], [`~/.codex/config.toml`],
      [*Plugins*], [`.codex/plugins/<name>/`], [`~/.codex/plugins/`]
    )
    #note(top-spacing: 0.3pt, size: 4.5pt)[*Precedence*: CLI `-c` Flags $succ$ Trusted `.codex/config.toml` $succ$ `~/.codex/config.toml` $succ$ System/MDM (`requirements.toml`). `AGENTS.md` walks root-to-CWD.]
  ]

  #v(1.8pt)

  #dense-card("Instructions (`AGENTS.md`)")[
    #text(4.6pt)[Persistent repo instructions & code review guardrails loaded automatically from Git root down to CWD.]
    #v(0.3pt)
    #codeblock("# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style & Guidelines
- Follow PEP 8 standards and enforce explicit type annotations.
- Never hardcode API keys or secret credentials in source files.")
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Hierarchy*: CWD `AGENTS.override.md` $succ$ `AGENTS.md` (root-to-CWD) $succ$ `~/.codex/AGENTS.md` • Guides intent (not a hard sandbox).]
  ]

  #v(1.8pt)

  #dense-card("Skills (`$skill` & `SKILL.md`)")[
    #text(4.6pt)[Modular workflows using progressive disclosure: metadata loads first; full body loads when matched or `$skill` is invoked.]
    #v(0.3pt)
    #grid(
      columns: (1.22fr, 0.88fr),
      gutter: 2.5pt,
      [
        #codeblock("skill-name/
├── SKILL.md (spec)
├── scripts/ (tools, optional)
├── references/ (docs, optional)
├── examples/ (samples, optional)
└── resources/ (data, optional)")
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
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Scopes*: Repo (`.agents/skills/`) $succ$ User (`~/.agents/skills/`, `~/.codex/skills/`) $succ$ System (`/etc/codex/skills/`) $succ$ Plugins.]
  ]

  #v(1.8pt)

  #dense-card("Hooks (`hooks.json` / `[hooks]`)")[
    #text(4.6pt)[Event-driven shell/MCP handlers; custom hooks require hash-verified trust before execution.]
    #v(0.3pt)
    #ref-table(
      columns: (0.95fr, 0.85fr, 1.7fr),
      inset: (x: 2.0pt, y: 0.85pt),
      header-stroke: 0.7pt,
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session lifecycle], [Initialize session context, env checks, or teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment user prompt before model evaluation.],
      [`PreModelRequest`], [Model request], [Intercept or audit outgoing model requests before inference.],
      [`PreToolUse`], [Tool call], [Gate or block risky shell/file tool calls via policy engine.],
      [`PermissionRequest`], [Approval gate], [Evaluate or automate permission prompts programmatically.],
      [`PostToolUse`], [Tool call], [Post-execution auto-formatting, lint checks, or telemetry.],
      [`Stop`], [Turn end], [Run verification checks or gate loop exit until tasks finish.]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Storage*: `.codex/hooks.json`, `~/.codex/hooks.json`, `/etc/codex/hooks.json`, or `[hooks]` in `config.toml` (managed via `requirements.toml`).]
  ]

  #v(1.8pt)

  #dense-card("MCP (Model Context Protocol)")[
    #text(4.6pt)[Connects stdio or HTTP MCP servers (`[mcp_servers.<name>]` in `config.toml`) for external tools & docs.]
    #v(0.3pt)
    #codeblock("[mcp_servers.openaiDeveloperDocs]\nurl = \"https://developers.openai.com/mcp\"\n\n[mcp_servers.sqlite]\ncommand = \"uvx\"\nargs = [\"mcp-server-sqlite\", \"--db-path\", \"app.db\"]")
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: Trusted `.codex/config.toml` $succ$ `~/.codex/config.toml` • Manage via `/mcp` & `/mcp login <name>`.]
  ]
]

#v(2.2pt)

#dense-card("Configuration & Workspace Architecture", inset: 2.8pt)[
  #ref-table(
    columns: (0.95fr, 1.5fr, 2.15fr),
    inset: (x: 2.5pt, y: 1.05pt),
    header-stroke: 0.7pt,
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Persistent project instructions & code review rules aggregated from Git root to CWD.],
    [*User Config*], [`~/.codex/config.toml`], [Global defaults: model, reasoning effort, sandbox/approval policy, profiles, and MCP servers.],
    [*Project Config*], [`.codex/config.toml`], [Repo-scoped overrides loaded automatically only when the workspace is marked trusted.],
    [*Hooks & Policy*], [`.codex/hooks.json`, `requirements.toml`], [Hash-verified lifecycle hooks and enterprise/MDM-enforced security requirements.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs supporting `/resume`, `/fork`, and `/compact` history summarization.],
    [*Agent Skills*], [`.agents/skills/`, `~/.agents/skills/`], [Progressive-disclosure `SKILL.md` workflows triggered automatically or via `$<skill-name>`.]
  )
  #note(top-spacing: 0.3pt, size: 4.6pt, fill: luma(80))[*Storage Paths*: Global Config: `~/.codex/` (`$CODEX_HOME`) • Repo Skills: `.agents/skills/` • Sessions: `~/.codex/sessions/`]
]

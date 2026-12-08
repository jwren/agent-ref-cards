// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(title: "Grok Build Reference Card", tool-key: "grok-build")

#two-col(columns: (1.03fr, 0.97fr), gutter: 4pt)[
  #dense-card("Slash Commands")[
    #ref-table(
      columns: (1.08fr, 0.34fr, 2.98fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`/help`], tag-all, [Opens the fuzzy-matching command menu with built-ins and skills.],
      [`/new`, `/clear`], tag-all, [Starts a fresh session and clears active conversation history.],
      [`/plan`], tag-all, [Switches into Plan Mode to research and draft a step-by-step plan.],
      [`/view-plan`], tag-all, [Inspects the active implementation plan for review or approval.],
      [`/compact [ctx]`], tag-all, [Compresses history to reclaim tokens (auto-compacts at 85%).],
      [`/context`], tag-all, [Shows context window breakdown (system, messages, tools, free).],
      [`/usage`], tag-all, [Displays current plan usage limits and session token/cost metrics.],
      [`/resume`], tag-all, [Opens session picker modal to reload a saved conversation.],
      [`/models`], tag-all, [Lists and switches available frontier or third-party models.],
      [`/auto-review`], tag-all, [Toggles the auto-review classifier layer for safe tool execution.],
      [`/always-approve`], tag-all, [Skips routine tool prompts (respects deny rules and hooks).],
      [`/mcp`, `/mcps`], tag-all, [Inspects MCP server status, schemas, tools, and auth state.],
      [`/hooks`], tag-all, [Views and manages configured lifecycle hooks and matchers.],
      [`/plugins`], tag-all, [Lists, enables, disables, or trusts plugins (`/plugins trust`).],
      [`/settings`], tag-all, [Opens interactive preferences and workspace configuration modal.],
      [`/import-claude`], tag-all, [Imports settings, guidelines, and context from Claude Code.],
      [`/resume-claude`], tag-all, [Continues directly from a recent Claude Code session.],
      [`/resume-codex`], tag-all, [Resumes a prior Codex CLI session (also `/resume-cursor`).],
      [`/<skill-name>`], tag-all, [Invokes any installed user-invocable skill or plugin command.],
      [`/dashboard`], tag-cli, [Opens live Agent Dashboard (`/agents-dashboard`, `/sessions`).],
      [`/session-info`], tag-cli, [Displays auth method, active model, turn count, and context stats.],
      [`/edit-prompt`], tag-cli, [Opens active prompt draft in external `$EDITOR` (avoids tmux clash).],
      [`/doctor`], tag-cli, [Checks terminal, clipboard, color, and input support diagnostics.],
      [`/tutorial`], tag-cli, [Launches interactive Grok Build TUI walkthrough tutorial.],
      [`/exit`, `/quit`], tag-cli, [Exits and terminates the active interactive Grok Build TUI.]
    )
  ]


  #dense-card("CLI Subcommands, Flags & Keybindings")[
    #ref-table(
      columns: (1.18fr, 1.97fr),
      headers: ("Command / Flag / Key", "Operation & Modality"),
      [`grok`], [Launch interactive fullscreen Grok Build TUI in current directory.],
      [`grok -p "..."`], [Headless single-turn run (`--single`, `--output-format json|stream-json`).],
      [`grok -c` / `-r [id]`], [Continue latest CWD session or resume by ID (`--fork-session`, `--restore-code`).],
      [`grok -w [name]`], [Start session in new Git worktree (`--worktree-ref <ref>`; `grok worktree`).],
      [`grok dashboard`], [Open the live Agent Dashboard view directly at startup.],
      [`grok inspect`], [Show discovered rules, hooks, plugins, and MCP servers (`--json`).],
      [`grok mcp <cmd>`], [Manage MCP servers (`list`, `add`, `remove`, `list-tools`, `login`, `doctor`).],
      [`grok plugin <cmd>`], [Manage plugins (`list`, `install`, `uninstall`, `update`, `validate`, `marketplace`).],
      [`grok sessions`], [List, search, or delete saved sessions (`list`, `search`, `delete`; `grok export`).],
      [`grok memory` / `du`], [Manage cross-session memory or inspect `~/.grok` disk usage (`grok usage`).],
      [`grok agent <cmd>`], [Run headless agent (`stdio` ACP, `headless` WS relay, `serve`, `leader`).],
      [`grok login` / `update`], [Authenticate (`--oauth`, `--device-auth`), `grok doctor`, `update`, or `setup`.],
      [`grok clone` / `worker`], [Lazy-clone repo via grove (NFS/FUSE) or run Cursor private worker.],
      [`-m <id>` / `--effort`], [Select model ID (`grok models`) and `--reasoning-effort` level.],
      [`--permission-mode`], [Set `default`, `acceptEdits`, `auto`, `dontAsk`, `bypassPermissions`, or `plan`.],
      [`--allow` / `--deny`], [Configure tool permission rules (`--tools`, `--disallowed-tools`, `--always-approve`).],
      [`--sandbox <prof>`], [Set filesystem/network sandbox profile or `enabled`/`disabled` (`GROK_SANDBOX`).],
      [`--add-dir` / `--cwd`], [Grant extra folders (repeatable) or override working directory.],
      [`--agent` / `--rules`], [Load agent profile/JSON (`--agents`), append `--rules`, or `--json-schema`.],
      [`--no-alt-screen`], [Run inline preserving scrollback (`--minimal`, `--no-memory`, `--no-subagents`).],
      [#kbd("Shift+Tab")], [Cycle execution/permission modes (`default` $arrow.r$ `acceptEdits` $arrow.r$ `plan`).],
      [#keys("Ctrl+.", "Ctrl+X")], [Open live, context-aware keyboard shortcuts reference overlay.],
      [#keys("Ctrl+P", "?")], [Open TUI command palette; toggle Simple vs. Vim input modes.],
      [#kbd("Ctrl+C")], [Cancel active agent turn or interrupt running command.],
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], [Desktop IDE command palette; toggle *Agents Window* vs. *IDE* editor.]
    )
  ]


  #dense-card("Permission Modes, Sandbox & Trust Model")[
    #ref-table(
      columns: (1.15fr, 2.25fr),
      headers: ("Mode / Policy", "Enforcement Boundary & Approval Gate"),
      [`default`], [Prompts for confirmation before edits, shell commands, or external tools.],
      [`acceptEdits`], [Auto-approves workspace file edits while prompting for shell/tools.],
      [`auto` / `dontAsk`], [Reduces interactive prompts according to configured `--allow`/`--deny` rules.],
      [`plan`], [Read-only research and step-by-step planning before applying edits.],
      [`bypassPermissions`], [Skips all confirmation prompts (`--always-approve`; sandboxed envs only).],
      [`--sandbox <prof>`], [Applies OS filesystem/network sandbox profile (`GROK_SANDBOX=enabled`).]
    )
    #note[*Trust Model*: Skills/metadata load globally; executable hooks & MCP servers require explicit trust via `/plugins` or `/plugins trust <path>`.]
  ]
][
  #dense-card([Context Mentions & Triggers (`@`, `/`)])[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      headers: ("Trigger", "Injected Context or Execution Modality"),
      [`@file` / `@path`], [Searches and attaches workspace files, folders, or code symbols to prompt.],
      [`@Build`], [Invokes Grok Build workspace context and integrated build/agent tooling.],
      [`!cmd`], [Executes a direct shell command without agent interpretation.],
      [`/<command>`], [Opens fuzzy-matched built-in slash command palette (`/help`, `/plan`, `/mcp`).],
      [`/<skill-name>`], [Invokes any installed user-invocable skill or plugin command on demand.]
    )
  ]


  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.42fr, 1.33fr),
      headers: ("Customization", "Workspace Path (High Pri)", "Global / Compat Path"),
      [*Rules*], [`.grok/rules/*.md`, `AGENTS.md`], [`CLAUDE.md`, `.cursor/rules/*.mdc`],
      [*Skills*], [`.grok/skills/<name>/SKILL.md`], [`~/.grok/skills/`, `~/.agents/skills/`],
      [*Hooks*], [`.grok/hooks/*.json`], [`~/.grok/hooks/*.json` (Cursor/Claude compat)],
      [*Config*], [Discovered via `grok inspect`], [`~/.grok/config.toml`],
      [*MCP Servers*], [`.cursor/mcp.json` (compat)], [`~/.grok/config.toml` (`grok mcp`)],
      [*Plugins*], [`--plugin-dir <path>`], [`~/.grok/plugins/` (`grok plugin`)],
      [*Leader / Home*], [`--leader-socket <path>`], [`~/.grok/leader.sock`, `~/.grok/`]
    )
    #note[*Diagnostics*: Run `grok inspect` (or `grok inspect --json`) in any directory to inspect effective rules, hooks, plugins, and MCP servers.]
  ]


  #dense-card([Rules (`.grok/rules/*.md`, `AGENTS.md`, `.mdc`)])[
    #text(4.6pt)[Directory-scoped Markdown rules (`AGENTS.md`, `CLAUDE.md` compat, `.grok/rules/*.md`, and legacy `.cursor/rules/*.mdc` with frontmatter).]
    #v(0.3pt)
    #grid(
      columns: (1.10fr, 1.00fr),
      gutter: 2.5pt,
      [
        #codeblock("# AGENTS.md / .grok/rules/style.md
- Run `pytest` before finishing edits.
- Keep public APIs strictly typed.
- Never commit secrets or .env files.")
      ],
      [
        #codeblock("---
description: API route conventions
globs: [\"src/api/**\"]
alwaysApply: false
---
Validate all request payloads.")
      ]
    )
    #note[*Migration*: Use `/import-claude` to import Claude settings, or `/resume-claude` & `/resume-codex` to continue prior sessions.]
  ]


  #dense-card([Skills (`SKILL.md`) & Plugins])[
    #text(4.6pt)[Portable Agent Skills discovered across `.grok/skills/`, `~/.grok/skills/`, and `~/.agents/skills/`; user-invocable skills register as `/<name>`.]
    #v(0.3pt)
    #grid(
      columns: (1.15fr, 0.95fr),
      gutter: 2.5pt,
      [
        #codeblock(".grok/skills/pr-audit/
├── SKILL.md (frontmatter + spec)
├── scripts/ (optional helpers)
└── references/ (optional docs)")
      ],
      [
        #codeblock("---
name: pr-audit
description: Audit PR diffs
---
# Instructions
Check tests & edge cases...")
      ]
    )
    #note[*Plugins*: Install via `grok plugin install <url|path>`, inspect with `grok plugin details`, and approve local code via `/plugins trust <path>`.]
  ]


  #dense-card([Hooks (`.grok/hooks/*.json`)])[
    #text(4.6pt)[JSON-configured shell commands or HTTP endpoints receiving JSON on `stdin`. `PreToolUse` is the blocking gate (exit code `2` + JSON deny).]
    #v(0.3pt)
    #ref-table(
      columns: (1.12fr, 0.72fr, 1.66fr),
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session], [Initialize environment, load context, or run teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or validate user prompts before model runs.],
      [`PreToolUse`], [Tool call], [*Blocking*: Match tool regex (`Bash`, `Edit`, `Read`); exit `2` denies.],
      [`PostToolUse`], [Tool call], [Run formatters, linters, or telemetry after tool succeeds.],
      [`PostToolUseFailure`], [Tool err], [Log diagnostics or trigger fallback notifications on tool error.],
      [`Stop` / `StopFailure`], [Turn end], [Run completion checks or notify when agent turn finishes/fails.]
    )
    #note[*Blocking Response*: Print `{"decision": "deny", "reason": "..."}` to `stdout` and exit `2` in `PreToolUse` • Supports Cursor & Claude hook patterns.]
  ]


  #dense-card("MCP (Model Context Protocol) & ACP Integration")[
    #text(4.6pt)[Configure external MCP servers via `grok mcp` / `~/.grok/config.toml` or expose Grok Build as an ACP agent via `grok agent stdio`.]
    #v(0.3pt)
    #grid(
      columns: (1.16fr, 0.94fr),
      gutter: 2.5pt,
      [
        #codeblock("# Add & verify an MCP server
grok mcp add docs -- npx -y @org/mcp
grok mcp list-tools docs
grok mcp doctor")
      ],
      [
        #codeblock("# Headless CI & IDE ACP bridge
grok -p \"Audit diff\" --output-format json
grok agent stdio
grok inspect --json")
      ]
    )
    #note[*Auth & Compat*: Authenticate OAuth MCP servers with `grok mcp login` • Reads `.cursor/mcp.json` for seamless migration.]
  ]
]


#dense-card("Configuration & Workspace Architecture", inset: 2.6pt)[
  #ref-table(
    columns: (0.95fr, 1.52fr, 2.13fr),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Rules & Guides*], [`.grok/rules/*.md`, `AGENTS.md`], [Directory-scoped project rules with native `CLAUDE.md` and `.cursor/rules/*.mdc` compatibility.],
    [*Config & Home*], [`~/.grok/config.toml`, `~/.grok/`], [Global preferences, model defaults, MCP definitions, and disk state (`grok du`).],
    [*Hooks & Trust*], [`.grok/hooks/*.json`, `~/.grok/hooks/`], [Lifecycle shell/HTTP hooks (`PreToolUse` exit-2 gate) requiring explicit `/plugins trust`.],
    [*Skills & Plugins*], [`.grok/skills/`, `~/.agents/skills/`], [Portable `SKILL.md` workflows registered as `/<skill-name>` plus git/marketplace plugins.],
    [*Leader & Sessions*], [`~/.grok/leader.sock`, `~/.grok/`], [Shared background leader daemon and persistent history backing `/resume`, `/dashboard`, & `grok export`.],
    [*Memory & Worktrees*], [`grok memory`, `grok worktree`], [Cross-session memory (`--no-memory`, `--memory-flush`) and isolated Git worktree runs (`-w`).]
  )
  #note(fill: luma(80))[*Diagnostics & Paths*: `grok inspect --json` • Global Home: `~/.grok/` • Shared Skills: `~/.agents/skills/` • Desktop App + `grok` TUI share unified config.]
]

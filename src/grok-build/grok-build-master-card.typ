// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(title: "Grok Build Reference Card", tool-key: "grok-build")

#two-col[
  #dense-card("Slash Commands")[
    #ref-table(
      columns: (1.08fr, 0.34fr, 2.98fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`/help`], tag-all, [Opens the fuzzy-matching command menu with built-ins, shortcuts, and skills.],
      [`/new`, `/clear`], tag-all, [Starts a fresh session and clears active conversation history (`/home` welcome).],
      [`/plan [desc]`], tag-all, [Enters Plan Mode (edits Markdown only until approved); reopen via `/view-plan`.],
      [`/goal <obj>`], tag-all, [Runs autonomous multi-round goal loop with self-audit (`status`, `pause`, `resume`).],
      [`/workflow`], tag-all, [Starts JS workflow (`.grok/workflows/*.js`; `runs`/`stop`/`resume`; `/workflows`, `/create-workflow`).],
      [`/deep-research`], tag-all, [Launches the built-in background multi-agent research workflow.],
      [`/remote`, `/rc`], tag-all, [Enables Remote Control (`/remote-control`) to steer this session from iOS/another device.],
      [`/compact [ctx]`], tag-all, [Compresses history to reclaim tokens (auto-compacts at 85%).],
      [`/context`], tag-all, [Shows context window breakdown (system, messages, tools, free).],
      [`/usage`], tag-all, [Displays credit usage, plan limits, and billing management.],
      [`/resume`, `/sessions`], tag-all, [Opens session picker modal to switch, rename, close, or reload saved chats.],
      [`/rewind`, `/fork`], tag-all, [Rewinds to an earlier turn (`/rewind`) or branches into a peer agent (`/fork`).],
      [`/model`, `/m`], tag-all, [Lists and switches Grok, third-party, or open models seamlessly mid-session.],
      [`/effort`], tag-all, [Sets reasoning effort and model mode together (e.g. `/effort high cost`).],
      [`/btw`, `/loop`], tag-all, [Asks a side question without interrupting (`/btw`) or runs a recurring `/loop` prompt.],
      [`/auto-review`], tag-all, [Toggles auto-review classifier mode for safe tool execution.],
      [`/always-approve`], tag-all, [Skips routine tool prompts (still enforces `deny` rules and hooks).],
      [`/memory`, `/mem`], tag-all, [Manages cross-session memories (`/remember`, `/flush` to disk, `/dream` consolidate).],
      [`/mcps`, `/skills`], tag-all, [Opens unified extensions modal (`Ctrl+L`) at MCP (`/connectors`) or Skills tab.],
      [`/hooks`, `/plugins`], tag-all, [Opens unified extensions modal at Hooks, Plugins (`/plugins trust`), or `/marketplace`.],
      [`/settings`, `/config`], tag-all, [Opens interactive settings modal (`F2`/`Ctrl+,`); switch teams via `/team`.],
      [`/import-claude`], tag-all, [Imports settings & rules from Claude Code (`/resume-claude`, `/resume-codex`).],
      [`/<skill-name>`], tag-all, [Invokes any user-invocable skill or saved workflow (qualify collisions `/local:name`).],
      [`/dashboard`], tag-cli, [Opens live Agent Dashboard (`Ctrl+\`) grouping sessions with inline approvals.],
      [`/tasks`, `/queue`], tag-cli, [Lists background tasks/subagents (`/tasks`) or queued follow-up prompts (`/queue`).],
      [`/copy`, `/export`], tag-cli, [Copies Nth response (`/copy [N]`), exports Markdown, `/share`, `/rename` (`/title`), `/find`.],
      [`/theme`, `/vim-mode`], tag-cli, [Switches color theme (`/t`), toggles Vim mode (`off|nav|all`), `/density`, `/multiline` (`/ml`).],
      [`/agents`, `/personas`], tag-cli, [Manages custom agent definitions (`/config-agents`) and reusable personas.],
      [`/session-info`], tag-cli, [Displays login method, active team, sandbox network access, model, & context stats.],
      [`/doctor`, `/release-notes`], tag-cli, [Checks terminal/clipboard (`/terminal-setup`) or views `/changelog`; `/privacy`, `/login`.],
      [`/exit`, `/quit`], tag-cli, [Exits and terminates the active interactive Grok Build TUI (`Ctrl+Q`/`Ctrl+D` ×2).]
    )
  ]


  #dense-card("CLI Subcommands, Flags & Keybindings")[
    #ref-table(
      columns: (1.18fr, 1.97fr),
      headers: ("Command / Flag / Key", "Operation & Modality"),
      [`grok`], [Launch interactive unified Grok Build TUI (v2.x) in current directory.],
      [`grok -p "..."`], [Headless single-turn run (`--output-format plain|json|streaming-json`, `--json-schema`).],
      [`grok -c` / `-r` / `--fork`], [Continue CWD, resume by ID, or fork without stopping original (`--fork-session`).],
      [`grok -w [name]`], [Start session in new Git worktree (`--ref <ref>`; `grok worktree <list|show|rm|gc>`).],
      [`grok cloud send -m`], [Push local branch & hand task to a cloud agent (`&` on empty prompt in TUI).],
      [`grok dashboard`], [Open live Agent Dashboard directly at startup (`grok sessions <list|search|delete>`).],
      [`grok inspect`], [Show discovered rules, skills, hooks, plugins, and MCP servers (`--json`).],
      [`grok mcp <cmd>`], [Manage MCP servers (`list`, `add`, `remove`, `doctor`; OAuth step-up auto-supported).],
      [`grok plugin <cmd>`], [Manage plugins (`list|install|uninstall|update|enable|disable|details|validate|marketplace`).],
      [`grok import` / `export`], [Import sessions from Claude Code (`grok import`) or export transcript Markdown.],
      [`grok memory` / `du`], [Clear memories (`clear --workspace|--global|--all`), check `~/.grok` size (`du`), or `models`.],
      [`grok agent stdio`], [Run as an ACP agent over stdio (`--plugin-dir`); forward OSC 52 clipboard via `grok wrap`.],
      [`grok login` / `update`], [Sign in (`--oauth`, `--device-auth`), `team switch`, `whoami`, `update --channel unified`, `setup`.],
      [`-m <id>` / `--effort`], [Select model ID & reasoning effort / model modes (e.g. `--effort high cost`).],
      [`--always-approve`], [Auto-approve all tool calls (`--yolo`; Claude alias `--dangerously-skip-permissions`).],
      [`--allow` / `--deny`], [Permission rules (`--tools`, `--disallowed-tools`, `--max-turns <N>`, `--sandbox <prof>`).],
      [`--rules` / `--cwd`], [Append `--rules`, override `--system-prompt-override`, set `--cwd`, or `--no-plan`/`--no-memory`.],
      [#kbd("Shift+Tab")], [Cycle modes: `Agent` $arrow.r$ `Plan` $arrow.r$ `Ask` $arrow.r$ `Auto` $arrow.r$ `Always-approve`.],
      [#keys("Esc Esc", "Ctrl+C")], [Clear prompt or open rewind (`Esc Esc`); cancel running turn or clear draft (`Ctrl+C`).],
      [#keys("Ctrl+Enter", "Ctrl+I")], [Send now mid-turn (cancels current turn); `Enter` queues or steers (`follow_up_behavior`).],
      [#keys("Ctrl+B", "Ctrl+G", "Ctrl+T")], [Background running cmd (`Ctrl+B`), toggle tasks pane (`Ctrl+G`), or todo pane (`Ctrl+T`).],
      [#keys("Ctrl+\\", "Ctrl+L", "Ctrl+R")], [Open Agent Dashboard (`Ctrl+\`), extensions modal (`Ctrl+L`), or sessions (`Ctrl+R`).],
      [#keys("Ctrl+S", "Ctrl+;", "F2")], [Stash/restore prompt (`Ctrl+S`), toggle prompt queue (`Ctrl+;`), or settings (`F2`/`Ctrl+,`).],
      [#keys("Ctrl+.", "Ctrl+P", "?")], [Context-aware shortcuts (`Ctrl+.`/`Ctrl+X`); command palette (`Ctrl+P`/`?`); `Tab` focus.],
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], [Desktop IDE command palette; toggle *Agents Window* vs. *IDE* editor.]
    )
  ]


  #dense-card("Session Modes, Permissions & Trust Model")[
    #ref-table(
      columns: (1.15fr, 2.25fr),
      headers: ("Mode / Policy", "Enforcement Boundary & Approval Gate"),
      [`Agent` (`default`)], [Full coding mode; prompts before edits, shell commands, or sensitive tools.],
      [`Plan` (`/plan`)], [Edits Markdown files only until you approve the plan (`/view-plan`).],
      [`Ask` (`Shift+Tab`)], [Read/search/MCP/subagents only; refuses file edits, deletes, & shell (even in Auto).],
      [`Auto` (`/auto-review`)], [Classifier auto-approves safe tools while prompting on dangerous operations.],
      [`Always-approve`], [Skips tool prompts (`--always-approve`/`--yolo`); `deny` rules & hooks still apply.],
      [`--sandbox <prof>`], [Applies OS filesystem/network sandbox profile (`GROK_SANDBOX=enabled`).]
    )
    #note[*Trust & Compat*: Executable hooks & MCP require `/plugins trust <path>` • Accepts Claude CLI aliases (`--allowedTools`, `--dangerously-skip-permissions`).]
  ]
][
  #dense-card([Context Mentions & Triggers (`@`, `&`, `!`, `/`)])[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      headers: ("Trigger", "Injected Context or Execution Modality"),
      [`@file` / `@path`], [Searches and attaches workspace files, folders, or code symbols to prompt.],
      [`& [message]`], [*Cloud Send* (on empty prompt): pushes local branch and hands session to cloud agent.],
      [`!cmd`], [Executes a direct shell command from an empty prompt without agent interpretation.],
      [`/<command>`], [Opens fuzzy-matched built-in slash command palette (`/help`, `/goal`, `/workflow`, `/remote`).],
      [`/<skill-name>`], [Invokes any installed user-invocable skill or saved workflow (`.grok/workflows/*.js`).]
    )
  ]


  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.42fr, 1.33fr),
      headers: ("Customization", "Workspace Path (High Pri)", "Global / Compat Path"),
      [*Rules*], [`.grok/rules/*.md`, `AGENTS.md`], [`CLAUDE.md`, `.cursor/rules/*.mdc`],
      [*Skills*], [`.grok/skills/<name>/SKILL.md`], [`~/.grok/skills/`, `~/.agents/skills/`],
      [*Workflows*], [`.grok/workflows/<name>.js`], [`~/.grok/workflows/*.js` (auto-converts `.rhai`)],
      [*Hooks*], [`.grok/hooks/*.json`], [`~/.grok/hooks/*.json` (Cursor/Claude compat)],
      [*Config & Keys*], [`.grok/config.toml` (trusted plugins)], [`~/.grok/config.toml`, `keybindings.toml`],
      [*MCP Servers*], [`.cursor/mcp.json` (compat)], [`~/.grok/config.toml` (`grok mcp`)],
      [*Plugins*], [`grok plugin install`], [`~/.grok/plugins/` (`grok plugin`)]
    )
    #note[*Diagnostics*: Run `grok inspect --json` to verify active rules, skills, hooks, plugins, & MCP • Custom keys via `~/.grok/keybindings.toml` (`2.0.15+`).]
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
    #note[*Blocking*: Print `{"decision": "deny", "reason": "..."}` & exit `2` in `PreToolUse` • Subagent start hooks inject context non-blocking (`2.0.25+`).]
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
    [*Config & Keys*], [`~/.grok/config.toml`, `keybindings.toml`], [Global preferences, model defaults, custom keybindings (`2.0.15+`), & trusted `.grok/config.toml`.],
    [*Hooks & Trust*], [`.grok/hooks/*.json`, `~/.grok/hooks/`], [Lifecycle shell/HTTP hooks (`PreToolUse` exit-2 gate; subagent start hooks) requiring `/plugins trust`.],
    [*Skills & Workflows*], [`.grok/skills/`, `.grok/workflows/*.js`], [Portable `SKILL.md` commands, JS multi-agent workflows (`/workflow`), & marketplace plugins.],
    [*Remote & Cloud*], [`/remote` (`/rc`), `&` / `grok cloud send`], [Pair iOS/devices via Remote Control or hand local branch sessions to cloud agents.],
    [*Memory & Worktrees*], [`/memory` (`/dream`, `/flush`), `-w`], [Cross-session memory consolidation, live agent messaging, and isolated Git worktree runs.]
  )
  #note(fill: luma(80))[*Diagnostics & Paths*: `grok inspect --json` • Global Home: `~/.grok/` • Shared Skills: `~/.agents/skills/` • Unified CLI v2.x (`grok update --channel unified`).]
]

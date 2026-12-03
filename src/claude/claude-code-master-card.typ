// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Anthropic Claude Code Reference Card",
  subtitle: "Anthropic Claude Code • December 2026",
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
      [`/init`], [---], [Analyzes project and creates starter `CLAUDE.md` context file.],
      [`/help`], [`?`], [Opens interactive help panel showing commands, shortcuts, and active modes.],
      [`/clear`], [`/reset`, `/new`], [Clears conversation history and resets active context memory.],
      [`/compact`], [---], [Summarizes conversation history (optional focus prompt) to free context.],
      [`/plan`], [---], [Enables read-only plan mode to design and review changes before editing.],
      [`/review`], [---], [Initiates automated code review on uncommitted local git changes or PRs.],
      [`/diff`], [---], [Opens interactive diff viewer to inspect changes made during the session.],
      [`/btw <q>`], [---], [Asks a quick side question without adding to main conversation history.],
      [`/config`], [`/settings`], [Opens interactive settings overlay for model, permissions, and tool preferences.],
      [`/model`], [---], [Switches active model (`sonnet`, `opus`, `haiku`, `opusplan`, or full ID).],
      [`/effort`], [---], [Adjusts reasoning effort depth (`low`, `medium`, `high`, `max`).],
      [`/fast`], [---], [Toggles fast mode for direct tool execution without multi-turn planning.],
      [`/permissions`], [---], [Manages fine-grained tool authorization rules (`allow`, `ask`, `deny`).],
      [`/hooks`], [---], [Inspects and configures deterministic lifecycle hooks interactively.],
      [`/agents`], [---], [Lists and configures custom subagents and active subagent workflows.],
      [`/skills`], [---], [Lists and manages available project and user skills (`SKILL.md`).],
      [`/plugin`], [---], [Installs, manages, and browses Claude Code plugins and marketplaces.],
      [`/mcp`], [---], [Lists, registers, authenticates, and manages connected MCP server tools.],
      [`/cost`], [`/usage`], [Displays session token consumption, estimated cost, and plan usage limits.],
      [`/context`], [---], [Visualizes context window usage, loaded memory items, and token breakdown.],
      [`/doctor`], [---], [Runs environment, Node, and network diagnostics to troubleshoot installation.],
      [`/keybindings`], [---], [Opens or creates `~/.claude/keybindings.json` to customize shortcuts.],
      [`/rename`], [---], [Assigns a custom name to the active session for easy resumption.],
      [`/resume`], [---], [Lists and resumes previous conversation sessions by ID or name.],
      [`/fork`], [---], [Branches current conversation thread into a new parallel session.],
      [`/rewind`], [`/undo`], [Rolls back conversation history and file changes to an earlier checkpoint.],
      [`/tasks`], [---], [Displays active background processes, subagents, and command logs.],
      [`/memory`], [---], [Inspects and edits `CLAUDE.md` rules and auto-memory files.],
      [`/status`], [---], [Displays current CLI version, active model, account, and connectivity.],
      [`/vim`], [---], [Toggles Vim-style modal navigation and editing inside prompt box.],
      [`/login`], [---], [Authenticates CLI with Anthropic API or Claude subscription account.],
      [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
      [`/exit`], [`/quit`], [Exits and terminates the active interactive Claude Code session.]
    )
  ]

  #v(1.8pt)

  #dense-card("CLI Flags & Terminal Modalities")[
    #ref-table(
      columns: (1.1fr, 2.05fr),
      inset: (x: 2.0pt, y: 0.95pt),
      header-stroke: 0.7pt,
      headers: ("Flag / Key", "Operation & Modality"),
      [`claude`], [Launch interactive TUI session in current working directory.],
      [`claude -p "prompt"`], [Execute single headless command with tools and exit (`--print`).],
      [`claude -c / --continue`], [Resume most recent conversation session from workspace cache.],
      [`claude --model <id>`], [Set session model alias (`sonnet`, `opus`, `haiku`, `opusplan`) or model ID.],
      [`claude --effort <lvl>`], [Set reasoning effort depth (`low`, `medium`, `high`, `max`).],
      [`claude -w / --worktree`], [Start session in an isolated Git worktree (`.claude/worktrees/<name>`).],
      [`claude --add-dir <path>`], [Add external directories or packages into active context.],
      [`claude --verbose`], [Enable detailed debugging logs and tool execution traces.],
      [`claude --output-format json`], [Format headless output as structured JSON.],
      [`claude --allowedTools <t>`], [Grant immediate permission rules for specified tools.],
      [`claude --disallowedTools <t>`], [Explicitly block execution of specified tools.],
      [`claude --dangerously-skip-permissions`], [Bypass interactive confirmation prompts (isolated CI/containers only).],
      [`!cmd`], [Prefix with `!` to run shell command and inject output into context.],
      [`@path`], [Type `@` to autocomplete files, MCP resources, subagents, or sessions.],
      [#kbd("Tab")], [*Autocomplete*: Complete file paths, slash commands, or mentions.],
      [#kbd("Shift+Tab")], [*Cycle Modes*: Toggle `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan` mode.],
      [#keys("Shift+Enter", "Ctrl+J")], [Insert multiline newline in prompt without submitting (`\`+Enter also works).],
      [#keys("Esc", "Esc Esc")], [Interrupt active turn (`Esc`) or open checkpoint rewind menu (`Esc Esc`).],
      [#keys("Ctrl+B", "Ctrl+T")], [Send task/agent to background (`Ctrl+B`) or toggle task checklist (`Ctrl+T`).],
      [#keys("Ctrl+G", "Ctrl+V")], [Edit prompt in external editor (`Ctrl+G`) or paste clipboard image (`Ctrl+V`).],
      [#keys("Ctrl+C", "Ctrl+D")], [Interrupt/clear prompt (`Ctrl+C`) or exit session (`Ctrl+D` ×2).]
    )
  ]

  #v(1.8pt)

  #dense-card("Permissions & Security Engine")[
    #ref-table(
      columns: (1.05fr, 2.35fr),
      inset: (x: 2.0pt, y: 0.85pt),
      header-stroke: 0.7pt,
      headers: ("Permission Mode", "Behavior & Approval Gates"),
      [`default`], [Prompts for approval on file edits, `Bash`, and network/MCP calls.],
      [`acceptEdits`], [Auto-approves file edits & basic fs ops; still prompts on general `Bash`.],
      [`auto`], [AI classifier auto-approves safe actions and pauses on risky operations.],
      [`plan`], [Read-only exploration & planning until execution plan is approved.],
      [`dontAsk`], [Auto-denies any tool requiring confirmation (locked-down CI scripts).],
      [`bypassPermissions`], [Skips all approval prompts (`--dangerously-skip-permissions`; containers only).]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `Read(path)`, `Edit(path)`, `Write(path)`, `WebFetch(domain)`, `mcp__<srv>__<tool>`.]
  ]
][
  #dense-card("Context Mentions (`@` Mentions)")[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      inset: (x: 2.0pt, y: 0.95pt),
      header-stroke: 0.7pt,
      headers: ("Mention", "Injected Context & Modality"),
      [`@file` / `@path`], [Attaches targeted file contents or folder tree via `Tab` autocomplete.],
      [`@server:uri`], [Fetches and attaches MCP server resource (e.g. `@github:issue://123`).],
      [`@<agent-name>`], [Routes or delegates prompt context to a custom subagent.],
      [`@<session-name>`], [References or messages another active parallel Claude Code session.]
    )
  ]

  #v(1.8pt)

  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.9fr, 1.35fr, 1.35fr),
      inset: (x: 2.0pt, y: 0.9pt),
      header-stroke: 0.7pt,
      headers: ("Customization", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `rules/`],
      [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
      [*Subagents*], [`.claude/agents/*.md`], [`~/.claude/agents/*.md`],
      [*Custom Prompts*], [`.claude/commands/`], [`~/.claude/commands/`],
      [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
      [*MCP Config*], [`.mcp.json`, `.claude/mcp.json`], [`~/.claude.json`, `~/.claude/mcp.json`],
      [*Plugins*], [`.claude/plugins/<name>/`], [`~/.claude/plugins/`],
      [*JSON & Keys*], [`.claude/settings.local.json`], [`~/.claude/settings.json`, `keybindings.json`]
    )
    #note(top-spacing: 0.3pt, size: 4.5pt)[*Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project (`.claude/`) $succ$ User (`~/.claude/`) $succ$ Managed Defaults. (`CLAUDE.md` concatenates root-to-CWD).]
  ]

  #v(1.8pt)

  #dense-card("Rules (`CLAUDE.md`)")[
    #text(4.6pt)[Persistent architecture context, style conventions, and build instructions loaded automatically on startup.]
    #v(0.3pt)
    #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style & Guidelines
- Use TypeScript strict mode and explicit return types.
- Never commit secrets, API keys, or raw .env files.")
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: Subdir $succ$ Project Root (`CLAUDE.md`, `.claude/rules/`) $succ$ Global `~/.claude/` • Concatenated root-to-CWD.]
  ]

  #v(1.8pt)

  #dense-card("Skills")[
    #text(4.6pt)[On-demand specialized procedural workflows; auto-discovered or triggered via `/<skill-name>`.]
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
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: Project (`.claude/skills/`) $succ$ Global (`~/.claude/skills/`) $succ$ Built-in Defaults.]
  ]

  #v(1.8pt)

  #dense-card("Hooks")[
    #text(4.6pt)[Deterministic lifecycle triggers (`command`, `http`, `prompt`, `agent`) via JSON stdin/stdout & exit codes.]
    #v(0.3pt)
    #ref-table(
      columns: (0.95fr, 0.85fr, 1.7fr),
      inset: (x: 2.0pt, y: 0.85pt),
      header-stroke: 0.7pt,
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`SessionStart`], [Session lifecycle], [Run on session start/resume; `stdout` injects dynamic context.],
      [`UserPromptSubmit`], [Per-turn], [Validate prompt or inject context via `stdout` before model runs.],
      [`PreToolUse`], [Tool regex (`Bash`, `Edit`)], [Gate tool calls; exit `2` or JSON (`deny`/`ask`) blocks execution.],
      [`PermissionRequest`], [Tool regex], [Auto-approve/deny dialogs via JSON `behavior` or `updatedPermissions`.],
      [`PostToolUse`], [Tool regex (`Edit|Write`)], [Post-tool auto-formatters, linters, or feedback text to Claude.],
      [`PreCompact`], [Context limit], [Archive transcripts or run hooks before history compaction.],
      [`Stop` / `SubagentStop`], [Loop / subagent], [Audit completion or block exit if checks/tasks remain unfinished.],
      [`WorktreeCreate`], [Git worktree], [Initialize isolated worktree environment on `claude --worktree`.]
    )
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: Local (`settings.local.json`) $succ$ Project (`.claude/settings.json`) $succ$ User (`~/.claude/settings.json`).]
  ]

  #v(1.8pt)

  #dense-card("MCP (Model Context Protocol)")[
    #text(4.6pt)[Connects external tool servers, enterprise APIs, and live resources via JSON-RPC.]
    #v(0.3pt)
    #codeblock("{\n  \"mcpServers\": {\n    \"github\": {\n      \"command\": \"npx\",\n      \"args\": [\"-y\", \"@modelcontextprotocol/server-github\"]\n    }\n  }\n}")
    #note(top-spacing: 0.2pt, size: 4.4pt)[*Precedence*: Project (`.claude/mcp.json`) $succ$ User (`~/.claude/mcp.json`).]
  ]
]

#v(2.2pt)

#dense-card("Memory & Workspace Architecture", inset: 2.8pt)[
  #ref-table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    inset: (x: 2.5pt, y: 1.05pt),
    header-stroke: 0.7pt,
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Auto Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned patterns & `MEMORY.md` written automatically by Claude.],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory across invocations of specialized custom subagents.],
    [*User Memory*], [`~/.claude/memory/`], [Global user preferences, workflow habits, and stylistic constraints across repositories.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.claude/history/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #note(top-spacing: 0.3pt, size: 4.6pt, fill: luma(80))[*Storage & Cache Paths*: Global Config: `~/.claude/` • Project Config: `<project>/.claude/` • History: `~/.claude/history/`]
]

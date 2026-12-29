// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(title: "Anthropic Claude Code Reference Card", tool-key: "claude")

#two-col[
  #dense-card("Slash Commands")[
    #ref-table(
      columns: (1.06fr, 0.34fr, 3.00fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`/init`], tag-all, [Analyzes project and creates starter `CLAUDE.md` context file.],
      [`/clear`, `/reset`, `/new`], tag-all, [Clears conversation history and resets active context memory.],
      [`/compact`], tag-all, [Summarizes history (optional focus) to free context (auto window via `/autocompact`).],
      [`/plan`], tag-all, [Enables read-only plan mode to design and review changes before editing.],
      [`/review`], tag-all, [Initiates automated code review on diffs or PRs (`/code-review --stack`).],
      [`/model`], tag-all, [Switches model (`opus`/`sonnet` 5.6 1M default, `haiku`, `fable`, `opusplan`, `[1m]`).],
      [`/effort`], tag-all, [Adjusts reasoning effort (`low`, `medium` default on 5.6, `high`, `max`; `Shift+Up`/`Down`).],
      [`/permissions`], tag-all, [Manages fine-grained tool authorization rules (`allow`, `ask`, `deny`).],
      [`/hooks`], tag-all, [Inspects and configures deterministic lifecycle hooks interactively.],
      [`/agents`], tag-all, [Lists and configures custom subagents and active subagent workflows.],
      [`/workflows`], tag-all, [Runs JS dynamic workflows in `.claude/workflows/*.js` (press `p` to resume).],
      [`/skills`], tag-all, [Lists and manages available project and user skills (`SKILL.md`).],
      [`/plugin`], tag-all, [Installs, manages, and browses Claude Code plugins and marketplaces.],
      [`/mcp`], tag-all, [Lists, registers, authenticates, and manages connected MCP server tools.],
      [`/memory`], tag-all, [Inspects and edits `CLAUDE.md` rules and auto-memory (incl. web cloud sessions).],
      [`/rewind`, `/undo`], tag-all, [Rolls back conversation history and file changes to an earlier checkpoint.],
      [`/resume`], tag-all, [Lists and resumes previous conversation sessions by ID or name.],
      [`/fork`], tag-all, [Branches current conversation thread into a new parallel session.],
      [`/context`], tag-all, [Visualizes context window usage, loaded memory items, and token breakdown.],
      [`/cost`, `/usage`], tag-all, [Displays session token consumption, estimated cost, and plan usage limits.],
      [`/<skill-name>`], tag-all, [Invokes specialized project, user, or plugin agent skill on demand.],
      [`/help`, `?`], tag-cli, [Opens interactive help panel showing commands, shortcuts, and active modes.],
      [`/diff`], tag-cli, [Opens interactive diff viewer to inspect changes made during the session.],
      [`/btw <q>`], tag-cli, [Asks a quick side question without adding to main conversation history.],
      [`/changelog`], tag-cli, [Displays Claude Code release notes (alias: `/release-notes`).],
      [`/config`, `/settings`], tag-cli, [Opens interactive settings overlay for model, permissions, and tool preferences.],
      [`/fast`], tag-cli, [Toggles fast mode for direct tool execution without multi-turn planning.],
      [`/doctor`], tag-cli, [Runs environment, Node, and network diagnostics to troubleshoot installation.],
      [`/keybindings`], tag-cli, [Opens or creates `~/.claude/keybindings.json` to customize shortcuts.],
      [`/rename`], tag-cli, [Assigns a custom name to the active session for easy resumption.],
      [`/tasks`], tag-cli, [Displays active background processes, subagents, and command logs.],
      [`/status`], tag-cli, [Displays CLI version, active model, account, `MEMORY.md` 200-line/25KB warnings, & health.],
      [`/vim`], tag-cli, [Toggles Vim-style modal navigation and editing inside prompt box.],
      [`/login`], tag-cli, [Authenticates CLI with Anthropic API or Claude subscription account.],
      [`/logout`], tag-cli, [Signs out of current active account and clears cached auth credentials.],
      [`/exit`, `/quit`], tag-cli, [Exits and terminates the active interactive Claude Code session.]
    )
  ]


  #dense-card("CLI Flags & Keybindings")[
    #ref-table(
      columns: (1.12fr, 0.34fr, 1.84fr),
      headers: ("Flag / Key", "Scope", "Operation & Modality"),
      [`claude`], tag-cli, [Launch interactive TUI session in current working directory.],
      [`claude -p "prompt"`], tag-cli, [Execute single headless command with tools and exit (`--print`).],
      [`claude -c / --continue`], tag-cli, [Resume most recent conversation session from workspace cache.],
      [`claude --model <id>`], tag-cli, [Set model alias (`opus`/`sonnet` 5.6 1M default, `haiku`, `fable`, `opusplan`) or ID.],
      [`claude --effort <lvl>`], tag-cli, [Set reasoning effort depth (`low`, `medium`, `high`, `max`).],
      [`claude -w / --worktree`], tag-cli, [Start session in an isolated Git worktree (`.claude/worktrees/<name>`; `--tmux`).],
      [`claude --bg` / `--cloud`], tag-cli, [Run background (`attach`/`logs`/`stop`/`rm`) or cloud session (`--bare`, `--chrome`).],
      [`claude ultrareview`], tag-cli, [Run cloud-hosted multi-agent review (`claude import` imports other agent configs).],
      [`claude --add-dir <path>`], tag-cli, [Add external directories or packages into active context.],
      [`claude --verbose`], tag-cli, [Enable detailed debugging logs and tool execution traces.],
      [`claude --output-format json`], tag-cli, [Format headless output as structured JSON (supports `earlier_results`).],
      [`claude --allowedTools <t>`], tag-cli, [Grant immediate permission rules for specified tools.],
      [`claude --disallowedTools <t>`], tag-cli, [Explicitly block execution of specified tools.],
      [`claude --dangerously-skip-permissions`], tag-cli, [Bypass interactive confirmation prompts (isolated CI/containers only).],
      [`!cmd`], tag-cli, [Prefix with `!` to run shell command and inject output into context.],
      [`@path`], tag-all, [Type `@` to autocomplete files, MCP resources, subagents, or sessions.],
      [#kbd("Tab")], tag-all, [*Autocomplete*: Complete file paths, slash commands, or mentions.],
      [#kbd("Shift+Tab")], tag-all, [*Cycle Modes*: Toggle `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan` mode.],
      [#keys("Shift+Enter", "Ctrl+J")], tag-all, [Insert multiline newline in prompt without submitting (`\`+Enter also works).],
      [#keys("Esc", "Esc Esc")], tag-all, [Interrupt active turn (`Esc`) or open checkpoint rewind menu (`Esc Esc`).],
      [#kbd("Ctrl+V")], tag-all, [Paste screenshot or image from clipboard into prompt.],
      [#keys("Ctrl+B", "Ctrl+T")], tag-cli, [Send task/agent to background (`Ctrl+B`) or toggle task checklist (`Ctrl+T`).],
      [#keys("Ctrl+G", "Ctrl+R")], tag-cli, [Edit prompt in external editor (`Ctrl+G`) or reverse history search (`Ctrl+R`).],
      [#keys("Ctrl+O", "Ctrl+C")], tag-cli, [Toggle verbose logs (`Ctrl+O`) or interrupt/clear prompt (`Ctrl+C`).],
      [#kbd("Ctrl+D")], tag-cli, [Exit interactive session (`Ctrl+D` ×2 from empty prompt).],
      [#keys("Ctrl+X Y", "O", "D")], tag-cli, [Auto-mode blocked action: allow always (`Y`), once (`O`), or deny & continue (`D`).],
      [#keys("Shift+Up", "Down")], tag-cli, [Adjust reasoning effort level (Apple Terminal: `Ctrl+X =`/`-`).],
      [#keys("Shift+Left", "Ctrl+]")], tag-cli, [Fullscreen: select (`Shift+Left`), open link (`Ctrl+]`), mouse horiz scroll.],
      [#keys("⌘+Esc", "Ctrl+Esc")], tag-ide, [Jump between active code editor and Claude Code sidebar panel.],
      [#keys("⌥+K", "Alt+K")], tag-ide, [Insert `@file#L1-L2` mention for active editor selection.]
    )
  ]


  #dense-card("Permissions & Security Engine")[
    #ref-table(
      columns: (1.05fr, 2.35fr),
      headers: ("Permission Mode", "Behavior & Approval Gates"),
      [`default`], [Prompts for approval on file edits, `Bash`, and network/MCP calls.],
      [`acceptEdits`], [Auto-approves file edits; still prompts on general `Bash` and `mv` commands.],
      [`auto`], [AI classifier auto-approves safe actions and pauses on risky operations.],
      [`plan`], [Read-only exploration & planning until execution plan is approved.],
      [`dontAsk`], [Auto-denies any tool requiring confirmation (locked-down CI scripts).],
      [`bypassPermissions`], [Skips all approval prompts (`--dangerously-skip-permissions`; containers only).]
    )
    #note[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)` (no `xargs`), `Read`, `Edit`, `Write`, `mcp__<srv>__<tool>` (per-param) • `sandbox.filesystem.ask` prompts on paths • `lockedEffortLevel`.]
  ]
][
  #dense-card([Context Mentions (`@` Mentions)])[
    #ref-table(
      columns: (1.15fr, 2.75fr),
      headers: ("Mention", "Injected Context & Modality"),
      [`@file` / `@path`], [Attaches targeted file contents or folder tree via `Tab` autocomplete.],
      [`@server:uri`], [Fetches and attaches MCP server resource (e.g. `@github:issue://123`).],
      [`@<agent-name>`], [Routes or delegates prompt context to a custom subagent.],
      [`@path/to/import`], [Imports external instruction or reference files inside `CLAUDE.md`.]
    )
  ]


  #dense-card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.9fr, 1.35fr, 1.35fr),
      headers: ("Customization", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`CLAUDE.md`, `AGENTS.md`, `.claude/rules/`], [`~/.claude/CLAUDE.md`, `rules/`],
      [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
      [*Subagents*], [`.claude/agents/*.md`], [`~/.claude/agents/*.md`],
      [*Workflows*], [`.claude/workflows/*.js`], [`~/.claude/workflows/*.js`],
      [*Custom Prompts*], [`.claude/commands/`], [`~/.claude/commands/`],
      [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
      [*MCP Config*], [`.mcp.json` (project root)], [`~/.claude.json` (user & local)],
      [*Plugins*], [`.claude-plugin/plugin.json` (`--plugin-dir`)], [`.claude/settings.json` (marketplaces)],
      [*JSON & Keys*], [`.claude/settings[.local].json`], [`~/.claude/settings.json`, `keybindings.json`]
    )
    #note[*Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project (`.claude/`) $succ$ User (`~/.claude/`) $succ$ Managed Defaults. (`CLAUDE.md` concatenates root-to-CWD).]
  ]


  #dense-card([Rules (`CLAUDE.md`)])[
    #text(4.6pt)[Persistent architecture context, style conventions, and build instructions loaded automatically on startup.]
    #v(0.3pt)
    #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style & Guidelines
- Use TypeScript strict mode and explicit return types.
- Never commit secrets, API keys, or raw .env files.")
    #note[*Precedence*: Subdir $succ$ Project Root (`CLAUDE.md`, `.claude/rules/`) $succ$ Global `~/.claude/` • Concatenated root-to-CWD.]
  ]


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
    #note[*Precedence*: Project (`.claude/skills/`) $succ$ Global (`~/.claude/skills/`) $succ$ MCP Server Skills (GA) $succ$ Built-ins.]
  ]


  #dense-card("Hooks")[
    #text(4.6pt)[Deterministic lifecycle triggers (`command`, `http`, `mcp_tool`, `prompt`, `agent`, + JS `mods`) via JSON & exit codes.]
    #v(0.3pt)
    #ref-table(
      columns: (0.95fr, 0.85fr, 1.7fr),
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`SessionStart`], [Session lifecycle], [Run on session start/resume; `stdout` injects dynamic context.],
      [`UserPromptSubmit`], [Per-turn], [Validate prompt & `attachments` paths, or inject context via `stdout`.],
      [`PreToolUse`], [Tool regex (`Bash`, `Edit`)], [Gate tool calls; exit `2` or JSON (`deny`/`ask`) blocks execution.],
      [`PermissionRequest`], [Tool regex], [Auto-approve/deny dialogs via JSON `behavior` or `updatedPermissions`.],
      [`PostToolUse`], [Tool regex (`Edit|Write`)], [Post-tool auto-formatters, linters, or feedback text to Claude.],
      [`PreCompact`], [Context limit], [Archive transcripts or run hooks before history compaction.],
      [`Stop` / `SubagentStop`], [Loop / subagent], [Audit completion or block exit if checks/tasks remain unfinished.],
      [`WorktreeCreate`], [Git worktree], [Initialize isolated worktree environment on `claude --worktree`.]
    )
    #note[*Precedence*: Local (`settings.local.json`) $succ$ Project $succ$ User • `mcp_tool` `"onFailure": "block"` • Enterprise hook extensions.]
  ]


  #dense-card("MCP (Model Context Protocol)")[
    #text(4.6pt)[Connects external tool servers, enterprise APIs, and live resources via JSON-RPC.]
    #v(0.3pt)
    #codeblock("{\n  \"mcpServers\": {\n    \"github\": {\n      \"command\": \"npx\",\n      \"args\": [\"-y\", \"@modelcontextprotocol/server-github\"]\n    }\n  }\n}")
    #note[*Precedence*: Local (`~/.claude.json` per-project) $succ$ Project (`.mcp.json`) $succ$ User (`~/.claude.json`) • `claude mcp get` redacts secrets • Beta events: `CLAUDE_CODE_EXPERIMENTAL_MCP_EVENTS=1`.]
  ]
]


#dense-card("Memory & Workspace Architecture", inset: 2.8pt)[
  #ref-table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Auto Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned patterns & `MEMORY.md` (warns >200 lines / 25 KB load limit).],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory across subagent runs (or `~/.claude/agent-memory/`).],
    [*User / Local Rules*], [`~/.claude/CLAUDE.md`, `CLAUDE.local.md`], [Global cross-project instructions and gitignored personal project overrides.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.claude/projects/<id>/*.jsonl`], [Full chronological JSONL record of turns, tool calls, and `~/.claude/history.jsonl` index.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #note(fill: luma(80))[*Storage & Cache Paths*: Global Config: `~/.claude/` • Project: `<project>/.claude/` • Transcripts & `connector-downloads`: `~/.claude/projects/`]
]

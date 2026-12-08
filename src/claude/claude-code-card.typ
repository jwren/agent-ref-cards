// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(title: "Claude Code Reference Card", tool-key: "claude")

#two-col(columns: (1.03fr, 0.97fr), gutter: 8.5pt)[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.02fr, 0.44fr, 3.04fr),
      headers: ("Command", "Scope", "Workflow & Action"),
      [`/init`], tag-all, [Analyze repo and generate starter `CLAUDE.md` guide.],
      [`/compact`], tag-all, [Summarize history (optional focus) to free tokens.],
      [`/clear`, `/new`], tag-all, [Reset conversation history to start fresh (`/reset`).],
      [`/plan`], tag-all, [Enter read-only plan mode to design before editing.],
      [`/review`], tag-all, [Run automated code review on git diffs or PRs.],
      [`/model`], tag-all, [Switch model (`sonnet`, `opus`, `haiku`, `opusplan`).],
      [`/effort`], tag-all, [Adjust reasoning effort (`low`, `medium`, `high`, `max`).],
      [`/permissions`], tag-all, [Manage fine-grained tool rules (`allow`/`ask`/`deny`).],
      [`/mcp`], tag-all, [List, authenticate, and manage connected MCP servers.],
      [`/rewind`], tag-all, [Roll back conversation and code to checkpoint (`/undo`).],
      [`/resume`, `/fork`], tag-all, [Resume saved session or branch into parallel thread.],
      [`/context`], tag-all, [Inspect context usage, loaded memory, & `/cost`.],
      [`/<skill-name>`], tag-all, [Invoke project, user, or plugin agent skill.],
      [`/diff`, `/btw`], tag-cli, [Open interactive diff viewer or ask side question.]
    )
  ]


  #card("Keybindings")[
    #ref-table(
      columns: (1.24fr, 0.44fr, 2.82fr),
      headers: ("Shortcut", "Scope", "Action & Surface View"),
      [#kbd("Tab")], tag-all, [*Autocomplete*: Complete paths, commands, or mentions.],
      [#kbd("Shift+Tab")], tag-all, [*Cycle Modes*: `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan`.],
      [#keys("Shift+Enter", "Ctrl+J")], tag-all, [*Newline*: Insert line break without submitting.],
      [#keys("Esc", "Esc Esc")], tag-all, [*Stop / Rewind*: Cancel (`Esc`) or rewind (`Esc Esc`).],
      [#kbd("Ctrl+V")], tag-all, [*Paste Image*: Paste screenshot/image from clipboard.],
      [#kbd("Ctrl+C")], tag-cli, [*Interrupt*: Stop streaming, abort tool, or clear.],
      [#kbd("Ctrl+D")], tag-cli, [*Exit Session*: Press twice from empty prompt.],
      [#kbd("!cmd")], tag-cli, [*Shell Command*: Run bash and inject output.],
      [#kbd("Ctrl+B")], tag-cli, [*Background*: Move running bash or agent to bg.],
      [#kbd("Ctrl+T")], tag-cli, [*Task List*: Show or hide live task checklist.],
      [#kbd("Ctrl+G")], tag-cli, [*External Editor*: Edit prompt in default editor.],
      [#kbd("Ctrl+R")], tag-cli, [*Reverse Search*: Search through prompt history.],
      [#kbd("Ctrl+O")], tag-cli, [*Verbose Mode*: Toggle transcript and tool logs.],
      [#keys("⌘+Esc", "Ctrl+Esc")], tag-ide, [*Focus Panel*: Toggle editor and Claude panel.],
      [#keys("⌥+K", "Alt+K")], tag-ide, [*Mention Lines*: Insert `@file#L1-L2` from selection.]
    )
  ]


  #card("Permissions & Execution Modes")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Mode / Rule", "Behavior & Approval Gates"),
      [`default` / `ask`], [Prompt before file edits, `Bash`, and network/MCP calls.],
      [`acceptEdits`], [Auto-approve file edits; still prompt on general `Bash`.],
      [`auto` / `allow`], [AI classifier approves safe ops (`auto`) or rule allows (`allow`).],
      [`plan` / `deny`], [Read-only planning (`plan`) or hard-block matching tools (`deny`).],
      [`bypassPermissions`], [Skip all prompts (`--dangerously-skip-permissions`; containers).]
    )
    #note[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `Read`, `Edit`, `Write`, `mcp__*`.]
  ]
][
  #card([Context Mentions (`@`) & CLI Flags])[
    #ref-table(
      columns: (1.22fr, 2.78fr),
      headers: ("Mention / Flag", "Injected Context or Launch Modality"),
      [`@file` / `@path`], [Attach file contents or directory tree (`Tab` autocomplete).],
      [`@server:uri`], [Attach MCP resource (e.g. `@github:issue://123`).],
      [`@<agent-name>`], [Route or delegate prompt to a custom subagent.],
      [`claude -c` / `--resume`], [Continue most recent session or pick a prior session.],
      [`claude -p "..."`], [Run headless print command with tools and exit (`--print`).],
      [`claude -w <name>`], [Launch isolated Git worktree (`.claude/worktrees/<name>`).],
      [`claude --effort`], [Set reasoning effort (`low`, `medium`, `high`, `max`).]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.50fr, 1.45fr),
      headers: ("Type", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `rules/`],
      [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
      [*Subagents*], [`.claude/agents/*.md`], [`~/.claude/agents/*.md`],
      [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
      [*MCP*], [`.mcp.json` (project root)], [`~/.claude.json` (user & local)],
      [*Settings*], [`.claude/settings[.local].json`], [`~/.claude/settings.json`, `keybindings.json`]
    )
    #note[*Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project $succ$ Global.]
  ]


  #card([Rules (`CLAUDE.md` & `rules/`)])[
    #text(6.8pt)[Project context (`CLAUDE.md`) and path-gated rules (`paths:` in `.claude/rules/*.md`):]
    #v(1.4pt)
    #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style Guidelines
- Enforce strict TypeScript types; never hardcode secrets.", size: 6.1pt)
  ]


  #card("Skills")[
    #text(6.8pt)[On-demand procedural workflows in `.claude/skills/<name>/SKILL.md`:]
    #v(1.4pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...", size: 6.1pt)
  ]


  #card("Lifecycle Hooks")[
    #ref-table(
      columns: (1.12fr, 0.85fr, 1.83fr),
      headers: ("Event", "Matcher", "Purpose & Control Contract"),
      [`SessionStart`], [Session], [Inject startup context via `stdout` on new/resumed session.],
      [`UserPromptSubmit`], [Per-turn], [Validate prompt or inject context via `stdout` before turn.],
      [`PreToolUse`], [`Bash`, `Edit`], [Gate calls; exit `0` allows, exit `2` or JSON denies.],
      [`PermissionRequest`], [Tool regex], [Auto-approve/deny dialogs via JSON `behavior` decision.],
      [`PostToolUse`], [`Edit|Write`], [Run auto-formatters (Prettier/Black) and lint feedback.],
      [`WorktreeCreate`], [Worktree], [Initialize isolated Git worktree environment (`claude -w`).]
    )
    #note[*Config*: `.claude/settings.json` • *Types*: `command`, `http`, `prompt`, `agent`.]
  ]
]


#card("Memory & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.55fr, 2.35fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo rules loaded on launch.],
    [*Auto Memory*], [`~/.claude/projects/<id>/memory/`], [Cross-session learned patterns and `MEMORY.md` saved automatically by Claude.],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory across subagent runs (also `~/.claude/agent-memory/`).],
    [*User / Local Rules*], [`~/.claude/CLAUDE.md`, `CLAUDE.local.md`], [Global cross-repo instructions and gitignored personal project overrides.],
    [*Compacted History*], [`/compact` command], [Summarizes conversation transcript into dense context to free tokens.],
    [*Session Transcripts*], [`~/.claude/projects/<id>/*.jsonl`], [Chronological JSONL record of turns, tool calls, and `~/.claude/history.jsonl`.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific permissions, model overrides, and local paths.]
  )
  #note(fill: luma(60))[*Storage & Cache Paths*: Global `~/.claude/` • Project `<project>/.claude/` • Transcripts `~/.claude/projects/`]
]

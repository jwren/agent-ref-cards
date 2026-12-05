// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Claude Code Reference Card",
  subtitle: "v2026.12.04",
  font-family: ("Inter", "Open Sans", "Helvetica Neue", "Arial"),
  font-size: 7.0pt,
  raw-size: 6.4pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.65cm, top: 0.65cm, bottom: 1.05cm),
  leading: 0.35em,
  spacing: 0.28em,
)

#two-col(columns: (1.03fr, 0.97fr), gutter: 8.5pt)[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.15fr, 3.35fr),
      zebra: true,
      headers: ("Command", "Workflow & Action"),
      [`/init`], [Analyze repo and generate starter `CLAUDE.md` guide.],
      [`/compact`], [Summarize conversation history (optional focus) to free tokens.],
      [`/clear`], [Reset conversation history to start fresh (`/reset`, `/new`).],
      [`/plan`], [Enter read-only plan mode to design before editing.],
      [`/review`], [Run automated code review on git diffs or PRs.],
      [`/model`], [Switch model (`sonnet`, `opus`, `haiku`, `opusplan`) & effort.],
      [`/rewind`], [Roll back conversation and code to prior checkpoint (`/undo`).],
      [`/<skill-name>`], [Invoke specialized project, user, or plugin agent skill.]
    )
  ]

  #v(4.0pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.35fr, 2.65fr),
      zebra: true,
      headers: ("Shortcut", "Action & Terminal View"),
      [#kbd("Tab")], [*Autocomplete*: Complete paths, slash commands, or mentions.],
      [#kbd("Shift+Tab")], [*Cycle Modes*: Toggle `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan`.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert line break without submitting (`\`+Enter).],
      [#keys("Esc", "Esc Esc")], [*Stop / Rewind*: Cancel turn (`Esc`) or rewind (`Esc Esc`).],
      [#kbd("Ctrl+C")], [*Interrupt*: Stop streaming, abort tool, or clear prompt.],
      [#kbd("Ctrl+D")], [*Exit Session*: Press twice from empty prompt to exit.],
      [#kbd("!cmd")], [*Shell Command*: Run bash and inject output into context.],
      [#kbd("Ctrl+B")], [*Background*: Move running bash command or agent to bg.],
      [#kbd("Ctrl+T")], [*Task List*: Show or hide live task checklist.],
      [#kbd("Ctrl+G")], [*External Editor*: Edit prompt draft in default text editor.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Search interactively through prompt history.],
      [#kbd("Ctrl+O")], [*Verbose Mode*: Toggle detailed transcript and tool logs.],
      [#kbd("Ctrl+V")], [*Paste Image*: Paste screenshot or image from clipboard.]
    )
  ]

  #v(4.0pt)

  #card("Permissions & Execution Modes")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      zebra: true,
      headers: ("Mode / Rule", "Behavior & Approval Gates"),
      [`default` / `ask`], [Prompt before file edits, `Bash`, and network/MCP calls.],
      [`acceptEdits`], [Auto-approve file edits; still prompt on general `Bash`.],
      [`auto` / `allow`], [AI classifier approves safe ops (`auto`) or rule allows (`allow`).],
      [`plan` / `deny`], [Read-only planning (`plan`) or hard-block matching tools (`deny`).],
      [`bypassPermissions`], [Skip all prompts (`--dangerously-skip-permissions`; containers).]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `Read`, `Edit`, `Write`, `mcp__*`.]
  ]
][
  #card([Context Mentions (`@`) & CLI Flags])[
    #ref-table(
      columns: (1.22fr, 2.78fr),
      zebra: true,
      headers: ("Mention / Flag", "Injected Context or Launch Modality"),
      [`@file` / `@path`], [Attach file contents or directory tree (`Tab` autocomplete).],
      [`@server:uri`], [Attach MCP resource (e.g. `@github:issue://123`).],
      [`@<agent-name>`], [Route or delegate prompt to a custom subagent.],
      [`@<session>`], [Reference or message another active parallel session.],
      [`claude -p "..."`], [Run headless print command with tools and exit (`--print`).],
      [`claude -w <name>`], [Launch isolated Git worktree (`.claude/worktrees/<name>`).],
      [`claude --effort`], [Set reasoning effort (`low`, `medium`, `high`, `max`).]
    )
  ]

  #v(4.0pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.85fr, 1.50fr, 1.45fr),
      zebra: true,
      headers: ("Type", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `rules/`],
      [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
      [*Subagents*], [`.claude/agents/*.md`], [`~/.claude/agents/*.md`],
      [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
      [*MCP*], [`.mcp.json`, `.claude/mcp.json`], [`~/.claude.json`, `~/.claude/mcp.json`],
      [*Settings*], [`.claude/settings.local.json`], [`~/.claude/settings.json`, `keybindings.json`]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project $succ$ Global.]
  ]

  #v(4.0pt)

  #card([Rules (`CLAUDE.md` & `rules/`)])[
    #text(6.8pt)[Project context (`CLAUDE.md`) and path-gated rules (`paths:` in `.claude/rules/*.md`):]
    #v(1.4pt)
    #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style Guidelines
- Enforce strict TypeScript types; never hardcode secrets.", size: 6.1pt)
  ]

  #v(4.0pt)

  #card("Skills")[
    #text(6.8pt)[On-demand procedural workflows in `.claude/skills/<name>/SKILL.md`:]
    #v(1.4pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...", size: 6.1pt)
  ]

  #v(4.0pt)

  #card("Lifecycle Hooks")[
    #ref-table(
      columns: (1.12fr, 0.85fr, 1.83fr),
      zebra: true,
      headers: ("Event", "Matcher", "Purpose & Control Contract"),
      [`SessionStart`], [Session], [Inject startup context via `stdout` on new/resumed session.],
      [`UserPromptSubmit`], [Per-turn], [Validate prompt or inject context via `stdout` before turn.],
      [`PreToolUse`], [`Bash`, `Edit`], [Gate calls; exit `0` allows, exit `2` or JSON denies.],
      [`PermissionRequest`], [Tool regex], [Auto-approve/deny dialogs via JSON `behavior` decision.],
      [`PostToolUse`], [`Edit|Write`], [Run auto-formatters (Prettier/Black) and lint feedback.],
      [`WorktreeCreate`], [Worktree], [Initialize isolated Git worktree environment (`claude -w`).]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Config*: `.claude/settings.json` • *Types*: `command`, `http`, `prompt`, `agent`.]
  ]
]

#v(4.0pt)

#card("Memory & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.55fr, 2.35fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    zebra: true,
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo rules loaded on launch.],
    [*Auto Memory*], [`~/.claude/projects/<id>/memory/`], [Cross-session learned patterns and `MEMORY.md` saved automatically by Claude.],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory across invocations of custom subagents.],
    [*User Memory*], [`~/.claude/memory/`], [Global user preferences, workflow habits, and constraints across repositories.],
    [*Compacted History*], [`/compact` command], [Summarizes conversation transcript into dense context to free tokens.],
    [*Session Transcripts*], [`~/.claude/history/`], [Chronological JSONL record of turns, tool calls, model outputs, and costs.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific permissions, model overrides, and local paths.]
  )
  #note(top-spacing: 1.6pt, size: 6.4pt, fill: luma(60))[*Storage & Cache Paths*: Global `~/.claude/` • Project `<project>/.claude/` • History `~/.claude/history/`]
]

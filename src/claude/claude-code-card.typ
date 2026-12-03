// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Claude Code Reference Card",
  subtitle: "Anthropic Claude Code • Commands, Keybindings, Customizations & Workflows",
  font-size: 7.6pt,
  raw-size: 7.0pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.62cm, bottom: 1.05cm),
  leading: 0.37em,
  spacing: 0.31em,
)

#two-col(columns: (1.05fr, 0.95fr))[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.25fr, 3.25fr),
      headers: ("Command", "Workflow & Description"),
      [`/init`], [Analyze repository and generate starter `CLAUDE.md` guide.],
      [`/compact`], [Summarize conversation history (optional focus) to free context.],
      [`/clear`], [Reset conversation history to start fresh (`/reset`, `/new`).],
      [`/plan`], [Enter read-only plan mode to design and review before editing.],
      [`/review`], [Run automated code review on uncommitted git changes or PRs.],
      [`/model`], [Switch model (`sonnet`, `opus`, `haiku`, `opusplan`) and effort.],
      [`/rewind`], [Roll back conversation and code to a prior checkpoint (`/undo`).],
      [`/<skill-name>`], [Invoke a specialized project, user, or plugin agent skill.]
    )
  ]

  #v(3.5pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      headers: ("Shortcut", "Action & Terminal View"),
      [#kbd("Tab")], [*Autocomplete*: Complete file paths, slash commands, or `@` mentions.],
      [#kbd("Shift+Tab")], [*Cycle Modes*: Toggle `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan` mode.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break without submitting (`\`+Enter).],
      [#keys("Esc", "Esc Esc")], [*Stop / Rewind*: Cancel active turn (`Esc`) or rewind checkpoint (`Esc Esc`).],
      [#kbd("Ctrl+C")], [*Interrupt*: Stop streaming response, abort tool, or clear idle prompt.],
      [#kbd("Ctrl+D")], [*Exit Session*: Press twice from empty prompt to exit Claude Code.],
      [#kbd("!cmd")], [*Shell Command*: Prefix with `!` to run bash and inject output into context.],
      [#kbd("Ctrl+B")], [*Background*: Send running bash command or agent to background.],
      [#kbd("Ctrl+T")], [*Task List*: Show or hide Claude's live task checklist.],
      [#kbd("Ctrl+G")], [*External Editor*: Open current prompt draft in default text editor.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Search interactively through prior prompt history.],
      [#kbd("Ctrl+O")], [*Verbose Mode*: Toggle detailed transcript and tool execution logs.],
      [#kbd("Ctrl+V")], [*Paste Image*: Paste screenshot or image directly from clipboard.]
    )
  ]

  #v(3.5pt)

  #card("Permissions & Execution Modes")[
    #ref-table(
      columns: (1.15fr, 2.85fr),
      headers: ("Mode / Rule", "Behavior & Approval Gates"),
      [`default` / `ask`], [Prompts for confirmation on file edits, `Bash`, and network/MCP calls.],
      [`acceptEdits`], [Auto-approves file edits; still prompts on general `Bash` commands.],
      [`auto` / `allow`], [AI classifier approves safe actions (`auto`) or rule auto-allows (`allow`).],
      [`plan` / `deny`], [Read-only planning (`plan`) or hard-blocks matching tools (`deny`).],
      [`bypassPermissions`], [Skips all approval prompts (`--dangerously-skip-permissions`; containers).]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `Read`, `Edit`, `Write`, `mcp__*`.]
  ]
][
  #card("Context Mentions (`@`) & CLI Flags")[
    #ref-table(
      columns: (1.15fr, 2.85fr),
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

  #v(3.5pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.90fr, 1.45fr, 1.45fr),
      headers: ("Customization", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `~/.claude/rules/`],
      [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
      [*Subagents*], [`.claude/agents/*.md`], [`~/.claude/agents/*.md`],
      [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
      [*MCP Config*], [`.mcp.json`, `.claude/mcp.json`], [`~/.claude.json`, `~/.claude/mcp.json`],
      [*JSON & Keys*], [`.claude/settings.local.json`], [`~/.claude/settings.json`, `keybindings`]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project $succ$ Global. Rules concatenate root-to-CWD.]
  ]

  #v(3.5pt)

  #card("Rules (`CLAUDE.md` & `rules/`)")[
    #text(7.2pt)[Persistent architecture context (`CLAUDE.md`) and path-gated rules (`paths:` in `rules/*.md`):]
    #v(1.5pt)
    #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style Guidelines
- Enforce strict TypeScript types; never hardcode secrets.")
  ]

  #v(3.5pt)

  #card("Skills")[
    #text(7.2pt)[On-demand procedural workflows in `.claude/skills/<name>/SKILL.md`:]
    #v(1.5pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...")
  ]

  #v(3.5pt)

  #card("Lifecycle Hooks")[
    #ref-table(
      columns: (1.05fr, 0.95fr, 1.70fr),
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`SessionStart`], [Session lifecycle], [Inject startup context via `stdout` on new/resumed sessions.],
      [`UserPromptSubmit`], [Per-turn], [Validate prompt or inject context via `stdout` before model runs.],
      [`PreToolUse`], [Tool regex (`Bash`, `Edit`)], [Gate calls; exit `0` allows, exit `2` or JSON denies.],
      [`PermissionRequest`], [Tool regex], [Auto-approve/deny dialogs via JSON `behavior` decision.],
      [`PostToolUse`], [Tool regex (`Edit|Write`)], [Post-tool auto-formatters (Prettier/Black) and lint feedback.],
      [`WorktreeCreate`], [Git worktree], [Initialize isolated Git worktree environment (`claude -w`).]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Config*: `.claude/settings.json` • *Types*: `command`, `http`, `prompt`, `agent`.]
  ]
]

#v(3.5pt)

#card("Memory & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (1.00fr, 1.55fr, 2.30fr),
    inset: (x: 2.8pt, top: 2.6pt, bottom: 2.3pt),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Auto Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned project patterns and `MEMORY.md` auto-saved by Claude.],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory and learnings across invocations of specialized subagents.],
    [*User Memory*], [`~/.claude/memory/`], [Global user preferences, workflow habits, and stylistic constraints across all local repositories.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.claude/history/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #note(top-spacing: 1.6pt, size: 6.8pt, fill: luma(80))[*Storage & Cache Paths*: Global Config: `~/.claude/` • Project Config: `<project>/.claude/` • History: `~/.claude/history/`]
]

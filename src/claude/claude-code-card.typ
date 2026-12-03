// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Claude Code Quick Reference Card",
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
      [`/init`], [Analyzes repository and generates starter `CLAUDE.md` architecture guide.],
      [`/compact`], [Summarizes conversation history to preserve key context and prune tokens.],
      [`/plan`], [Enables planning mode to formulate, refine, and review design before execution.],
      [`/review`], [Runs automated code review on uncommitted working git changes or PRs.],
      [`/model`], [Switches reasoning model (`claude-3-7-sonnet`, `claude-opus-4`) and effort.],
      [`/<skill-name>`], [Directly invokes and executes a specialized project or global agent skill.]
    )
  ]

  #v(3.5pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      headers: ("Shortcut", "Action & Terminal View"),
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Complete file paths, commands, or cycle focus.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break in prompt box without submitting.],
      [#kbd("Ctrl+C")], [*Interrupt*: Stop model streaming response or abort active tool execution.],
      [#kbd("Ctrl+D")], [*Exit Session*: Terminate and exit interactive session from empty prompt.],
      [#kbd("!cmd")], [*Shell Command*: Prefix with `!` to run bash shell commands directly.],
      [#kbd("@path")], [*Path Picker*: Trigger interactive file and folder path autocomplete.],
      [#kbd("Esc")], [*Dismiss / Cancel*: Cancel current input, dismiss overlays, or clear prompt.],
      [#keys("↑", "↓")], [*History Navigation*: Scroll through previous prompt history entries.],
      [#kbd("Ctrl+L")], [*Clear Terminal*: Redraw screen and clear terminal viewport buffer.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Interactively search through previous prompt history.],
      [#kbd("Ctrl+O")], [*Verbose Mode*: Toggle detailed tool execution traces and debug logs.],
      [#kbd("Ctrl+U")], [*Erase Line*: Clear all characters to the left of the active cursor.],
      [#kbd("Ctrl+K")], [*Kill to End*: Delete all characters from active cursor to line end.]
    )
  ]

  #v(3.5pt)

  #card("Permissions & Security Engine")[
    #ref-table(
      columns: (1.15fr, 2.85fr),
      headers: ("Permission Level", "Behavior & Approval Gates"),
      [`allow`], [Auto-approves tool execution without confirmation prompts.],
      [`ask`], [Prompts for user review on state-modifying bash commands and tools.],
      [`deny`], [Hard-blocks tool calls immediately and prevents agent execution.],
      [`--dangerously-skip`], [Bypasses all interactive approval gates for headless automation.]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `FileEdit(path)`, `MCP(server)`.]
  ]
][
  #card("Context Mentions (`@` Mentions)")[
    #ref-table(
      columns: (1.10fr, 2.90fr),
      headers: ("Mention", "Injected Context & Modality"),
      [`@file` / `@path`], [Attaches targeted source file contents or folder directory trees.],
      [`@conversation`], [References transcripts and session message turns by ID or name.],
      [`@rules`], [Attaches project-scoped (`CLAUDE.md`) or global behavioral instruction rules.],
      [`@rules:<name>`], [Explicitly targets and injects a specific rule file by name.],
      [`@git` / `@diff`], [Injects uncommitted working changes, git diffs, or commit history.],
      [`@terminal`], [Pulls active terminal buffer logs or command execution history.],
      [`@problems`], [Feeds compiler diagnostics, lint errors, and language server alerts.],
      [`@mcp`], [References tools, live resources, and prompt schemas from connected MCP servers.]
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
      [*MCP Config*], [`.claude/mcp.json`, `.mcp.json`], [`~/.claude.json`, `~/.claude/mcp.json`],
      [*JSON Configs*], [`.claude/settings.local.json`], [`~/.claude/settings.json`]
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
      columns: (0.95fr, 1.05fr, 1.70fr),
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`PreToolUse`], [Tool regex (`*`, `Bash`, `Edit`)], [Gate execution; exit `0` allows, exit `2` blocks and returns stderr.],
      [`PostToolUse`], [Tool regex (`*`, `Edit|Write`)], [Post-tool execution: auto-formatters (Prettier/Black), lint fixes.],
      [`WorktreeCreate`], [Shell command], [Environment setup when Claude initializes an isolated Git worktree.]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Config*: `.claude/settings.json` • *Contract*: JSON via stdin; deterministic shell exit codes.]
  ]
]

#v(3.5pt)

#card("Memory & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (1.00fr, 1.55fr, 2.30fr),
    inset: (x: 2.8pt, top: 2.6pt, bottom: 2.3pt),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Project Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned project patterns, codebase indexing, and architectural context.],
    [*Subagent Memory*], [`.claude/agent-memory/<name>/`], [Isolated persistent memory and learnings across invocations of specialized subagents.],
    [*User Memory*], [`~/.claude/memory/`], [Global user preferences, workflow habits, and stylistic constraints across all local repositories.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.claude/history/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #note(top-spacing: 1.6pt, size: 6.8pt, fill: luma(80))[*Storage & Cache Paths*: Global Config: `~/.claude/` • Project Config: `<project>/.claude/` • History: `~/.claude/history/`]
]

// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Antigravity IDE Reference Card",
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
      [`/goal`], [Run autonomously until target objective is fully achieved.],
      [`/plan`], [Explore codebase and draft reviewable plan before edits.],
      [`/compact`], [Summarize conversation history to free context window.],
      [`/schedule`], [Schedule recurring cron job or one-shot background timer.],
      [`/grill-me`], [Run interactive interview to resolve specs and align plan.],
      [`/learn`], [Persist user corrections and workflows as reusable skills.],
      [`/boost`], [Invoke deep reasoning, planning, and rigorous verification.],
      [`/<skill-name>`], [Invoke specialized project, global, or plugin agent skill.]
    )
  ]

  #v(4.0pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.35fr, 2.65fr),
      zebra: true,
      headers: ("Shortcut", "Action & Workspace View"),
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], [*Command Palette*: Search IDE actions and settings.],
      [#keys("⌘+P", "Ctrl+P")], [*Quick Open*: Jump immediately to files by name.],
      [#keys("⌘+L", "Ctrl+L")], [*Sidebar Chat*: Focus collaborative agent chat pane.],
      [#keys("⌘+Shift+L", "Ctrl+Shift+L")], [*New Chat*: Clear thread and start fresh session.],
      [#keys("⌘+I", "Ctrl+I")], [*Inline Agent*: Refactor or generate code in editor.],
      [#keys("⌘+→", "Ctrl+→")], [*Word Completion*: Accept ghost prediction word-by-word.],
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Accept suggestion or cycle focus.],
      [#keys("⌘+Shift+F", "Ctrl+Shift+F")], [*Global Search*: Text and regex search across workspace.],
      [#keys("⌘+Shift+G", "Ctrl+Shift+G")], [*Source Control*: Review Git diffs, stage, and commit.],
      [#keys("⌘+Shift+E", "Ctrl+Shift+E")], [*Explorer*: Browse project files and workspace outline.],
      [#keys("⌘+Shift+X", "Ctrl+Shift+X")], [*Extensions*: Manage language packs and IDE plugins.],
      [#keys("⌘+J", "Ctrl+J")], [*Toggle Panel*: Show/hide Terminal, Output, and Problems.],
      [#kbd("Esc")], [*Interrupt*: Cancel streaming response or clear prompt.]
    )
  ]

  #v(4.0pt)

  #card("Security Policies & Execution Modes")[
    #ref-table(
      columns: (1.22fr, 2.78fr),
      zebra: true,
      headers: ("Execution Policy", "Behavior & Approval Gates"),
      [`always-proceed`], [Execute tools and commands without confirmation prompts.],
      [`request-review`], [Prompt before running state-modifying tools or scripts.],
      [`strict`], [Require confirmation for every file read/write and tool.],
      [`proceed-in-sandbox`], [Auto-run commands inside restricted OS kernel sandbox.]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *External & Network*: Prompts review.]
  ]
][
  #card([Context Mentions (`@` Mentions)])[
    #ref-table(
      columns: (1.15fr, 2.85fr),
      zebra: true,
      headers: ("Mention", "Injected Context & Modality"),
      [`@file` / `@path`], [Attach targeted source files or folder directory trees.],
      [`@conversation`], [Reference transcripts from prior sessions by ID/name.],
      [`@rules`], [Attach project-scoped or global instruction rules.],
      [`@rules:<name>`], [Target and inject a specific rule file by name.],
      [`@git` / `@diff`], [Inject uncommitted changes, branch status, or diffs.],
      [`@terminal`], [Pull active terminal buffer logs and command output.],
      [`@problems`], [Feed compiler errors, lint warnings, and diagnostics.],
      [`@mcp`], [Reference tools, resources, and schemas from MCP servers.]
    )
  ]

  #v(4.0pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.88fr, 1.52fr, 1.40fr),
      zebra: true,
      headers: ("Type", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`, `AGENTS.md`], [`~/.gemini/config/rules/`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
      [*Agents*], [`.agents/agents/<name>/agent.md`], [`~/.gemini/config/agents/`],
      [*Sidecars*], [`.agents/sidecars/<id>/sidecar.json`], [`~/.gemini/config/sidecars/`],
      [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
      [*MCP*], [`.agents/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
      [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Precedence*: Workspace (CWD $succ$ Repo Root) $succ$ Global `~/.gemini/config/` $succ$ Built-in.]
  ]

  #v(4.0pt)

  #card("Rules")[
    #text(6.8pt)[Persistent guidelines loaded across sessions (`GEMINI.md`, `AGENTS.md`, `.agents/rules/`):]
    #v(1.4pt)
    #codeblock("# Code Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Never hardcode secrets, credentials, or API keys in code files.", size: 6.1pt)
  ]

  #v(4.0pt)

  #card("Skills")[
    #text(6.8pt)[On-demand procedural workflows in `.agents/skills/<name>/SKILL.md`:]
    #v(1.4pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...", size: 6.1pt)
  ]

  #v(4.0pt)

  #card("Hooks")[
    #ref-table(
      columns: (1.02fr, 0.90fr, 1.88fr),
      zebra: true,
      headers: ("Event", "Matcher", "Purpose & Control Contract"),
      [`SessionStart`], [Flat array], [Inject startup context on new session (`injectSteps`).],
      [`PreToolUse`], [`*`, `run_.*`], [Gate calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
      [`PostToolUse`], [`*`, `run_.*`], [Run cleanup, linting, or redact via `overwriteResult`.],
      [`PreInvocation`], [Flat array], [Inject steps (`injectSteps`) or block turn (`terminate`).],
      [`PostInvocation`], [Flat array], [Inspect model outputs; control loop (`force_continue`).],
      [`Stop`], [Flat array], [Block exit while background tasks remain (`continue`).]
    )
  ]
]

#v(4.0pt)

#card("Workflow Artifacts & Storage Locations", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.65fr, 2.25fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    zebra: true,
    headers: ("Artifact Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component edits, and verification steps approved before edits.],
    [*Walkthrough*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes, diffs, and test results.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Animated WebP recordings capturing browser subagent visual sessions.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repo snapshots, architectural patterns, idioms, and debugging notes.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Chronological JSONL record (`transcript.jsonl`) of turns, tool calls, and logs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Disposable scripts, dry-run data, and scratchpads created during tasks.]
  )
  #note(top-spacing: 1.6pt, size: 6.4pt, fill: luma(60))[*`<appData>` Base Paths*: IDE `~/.gemini/antigravity-ide/` • Antigravity 2.0 `~/.gemini/antigravity/`]
]

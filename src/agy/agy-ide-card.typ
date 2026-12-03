// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Antigravity IDE Reference Card",
  subtitle: "Google Antigravity IDE 2.0 • Keyboard Shortcuts, Mentions, Customizations & Workflows",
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
      [`/goal`], [Run autonomously until target objective is fully achieved across iterations.],
      [`/plan`], [Explore codebase and draft a reviewable implementation plan before edits.],
      [`/compact`], [Summarize conversation history to free context window space.],
      [`/schedule`], [Schedule a recurring cron job or a one-shot timer for background tasks.],
      [`/grill-me`], [Run an interactive interview to resolve ambiguity and align on a plan.],
      [`/learn`], [Persist user corrections, workflows, and fixes as reusable skills.],
      [`/boost`], [Invoke deep reasoning, strategic planning, and rigorous verification.],
      [`/<skill-name>`], [Directly invoke a specialized project, global, or plugin agent skill.]
    )
  ]

  #v(3.5pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      headers: ("Shortcut", "Action & Workspace View"),
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], [*Command Palette*: Search all IDE actions, settings, and commands.],
      [#keys("⌘+P", "Ctrl+P")], [*Quick Open*: Search and jump immediately to files by name.],
      [#keys("⌘+L", "Ctrl+L")], [*Sidebar Chat*: Open and focus collaborative pair-programming pane.],
      [#keys("⌘+Shift+L", "Ctrl+Shift+L")], [*New Chat*: Clear current conversation and start fresh session.],
      [#keys("⌘+I", "Ctrl+I")], [*Inline Agent*: Refactor, edit, or generate code directly in active editor.],
      [#keys("⌘+→", "Ctrl+→")], [*Word Completion*: Accept inline ghost code prediction word-by-word.],
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Accept suggestion or cycle focus in dialogs.],
      [#keys("⌘+Shift+F", "Ctrl+Shift+F")], [*Global Search*: Text and regular expression search across workspace.],
      [#keys("⌘+Shift+G", "Ctrl+Shift+G")], [*Source Control*: Review Git branch, inspect diffs, stage, and commit.],
      [#keys("⌘+Shift+E", "Ctrl+Shift+E")], [*Explorer*: Browse project files, directory tree, and workspace outline.],
      [#keys("⌘+Shift+X", "Ctrl+Shift+X")], [*Extensions*: Manage language packs, IDE plugins, and extensions.],
      [#keys("⌘+J", "Ctrl+J")], [*Toggle Panel*: Show/hide bottom dock (Terminal, Output, Problems).],
      [#kbd("Esc")], [*Interrupt / Dismiss*: Cancel model streaming response or clear prompt.]
    )
  ]

  #v(3.5pt)

  #card("Security Policies & Execution Modes")[
    #ref-table(
      columns: (1.15fr, 2.85fr),
      headers: ("Execution Policy", "Behavior & Approval Gates"),
      [`always-proceed`], [Autonomous execution of tools and commands without confirmation prompts.],
      [`request-review`], [Prompts for confirmation before running state-modifying tools and scripts.],
      [`strict`], [Requires explicit user confirmation for every file read/write and tool invocation.],
      [`proceed-in-sandbox`], [Auto-executes terminal commands within a restricted OS kernel sandbox container.]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *External & Network*: Prompts review.]
  ]
][
  #card("Context Mentions (`@` Mentions)")[
    #ref-table(
      columns: (1.10fr, 2.90fr),
      headers: ("Mention", "Injected Context & Modality"),
      [`@file` / `@path`], [Attaches targeted source file contents or folder directory trees.],
      [`@conversation`], [References transcripts and message turns from previous sessions by ID/name.],
      [`@rules`], [Attaches project-scoped or global behavioral instruction rules.],
      [`@rules:<name>`], [Explicitly targets and injects a specific rule file by name.],
      [`@git` / `@diff`], [Injects uncommitted working changes, current branch status, or diffs.],
      [`@terminal`], [Pulls active terminal buffer logs and command execution outputs.],
      [`@problems`], [Feeds current compiler errors, linter warnings, and diagnostic markers.],
      [`@mcp`], [References tools, live resources, and prompt schemas from MCP servers.]
    )
  ]

  #v(3.5pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.90fr, 1.45fr, 1.45fr),
      headers: ("Customization", "Workspace Path (High Pri)", "Global Path (Fallback)"),
      [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`, `AGENTS.md`], [`~/.gemini/config/rules/`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
      [*Custom Agents*], [`.agents/agents/<name>/agent.md`], [`~/.gemini/config/agents/`],
      [*Sidecars*], [`.agents/sidecars/<id>/sidecar.json`], [`~/.gemini/config/sidecars/`],
      [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
      [*MCP Config*], [`.agents/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
      [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: Workspace (CWD $succ$ Repo Root) $succ$ Global `~/.gemini/config/` $succ$ Built-in Defaults.]
  ]

  #v(3.5pt)

  #card("Rules")[
    #text(7.2pt)[Persistent instructions and guidelines loaded across sessions (`GEMINI.md`, `AGENTS.md`, or `.agents/rules/`).]
    #v(1.5pt)
    #codeblock("# Code Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Never hardcode secrets, credentials, or API keys in code files.")
  ]

  #v(3.5pt)

  #card("Skills")[
    #text(7.2pt)[On-demand procedural workflows in `.agents/skills/<name>/SKILL.md`:]
    #v(1.5pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...")
  ]

  #v(3.5pt)

  #card("Hooks")[
    #ref-table(
      columns: (0.95fr, 0.95fr, 1.80fr),
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`SessionStart`], [Flat array], [Inject startup context once on new session (`injectSteps`).],
      [`PreToolUse`], [Tool regex (`*`, `run_.*`)], [Gate tool calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
      [`PostToolUse`], [Tool regex (`*`, `run_.*`)], [Post-tool cleanup, linting, or redact via `overwriteResult`.],
      [`PreInvocation`], [Flat array], [Inject steps (`injectSteps`) or block turn (`terminate`).],
      [`PostInvocation`], [Flat array], [Inspect model outputs; control loop (`force_continue`).],
      [`Stop`], [Flat array], [Block termination if background tasks remain (`continue`).]
    )
  ]
]

#v(3.5pt)

#card("Workflow Artifacts & Storage Locations", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (1.00fr, 1.55fr, 2.30fr),
    inset: (x: 2.8pt, top: 2.6pt, bottom: 2.3pt),
    headers: ("Artifact Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component edits, and verification steps approved before changes.],
    [*Walkthrough*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing accomplishments, diffs, and test results.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Automated animated WebP session recordings capturing browser subagent visual flows.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repository snapshots, architectural patterns, idioms, and debugging gotchas.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Complete chronological JSONL record (`transcript.jsonl`) of turns, tool calls, and logs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Disposable test scripts, dry-run data, and scratchpads generated during tasks.]
  )
  #note(top-spacing: 1.6pt, size: 6.8pt, fill: luma(80))[*`<appData>` Base Path*: `~/.gemini/antigravity-ide/` • Antigravity 2.0: `~/.gemini/antigravity/`]
]

// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(title: "Antigravity Reference Card", tool-key: "agy")

#two-col(columns: (1.03fr, 0.97fr), gutter: 8.5pt)[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.02fr, 0.44fr, 3.04fr),
      headers: ("Command", "Scope", "Workflow & Action"),
      [`/goal`], tag-all, [Run autonomously until objective is fully achieved.],
      [`/plan`], tag-all, [Explore codebase and draft reviewable plan.],
      [`/compact`], tag-all, [Summarize history to free context window.],
      [`/schedule`], tag-all, [Schedule recurring cron job or one-shot timer.],
      [`/automation`], tag-all, [Design and create scheduled background automations.],
      [`/browser`], tag-all, [Delegate web browsing and visual UI checks.],
      [`/grill-me`], tag-all, [Interactive interview to align on specs and plan.],
      [`/teamwork`], tag-all, [Coordinate autonomous agents on multi-part work.],
      [`/swarm`], tag-all, [Launch cooperative agent swarm on shared board.],
      [`/run-workflow`], tag-all, [Run Python workflow script orchestrating agents.],
      [`/learn`], tag-all, [Persist corrections and workflows as reusable skills.],
      [`/boost`], tag-all, [Deep reasoning, planning, and rigorous verification.],
      [`/plugin`], tag-all, [Install, toggle, or create namespaced plugins.],
      [`/<skill-name>`], tag-all, [Invoke project, global, or plugin agent skill.],
      [`/clear`, `/new`], tag-cli, [Clear screen and reset active conversation context.],
      [`/resume`], tag-cli, [Open conversation picker to load prior threads.],
      [`/fork`, `/branch`], tag-cli, [Clone current thread into a parallel session.],
      [`/rewind`, `/undo`], tag-cli, [Roll back conversation history to prior message.],
      [`/diff`], tag-cli, [Open interactive diff viewer for turns and commits.],
      [`/model`], tag-cli, [Select active Gemini reasoning model backend.],
      [`/permissions`], tag-cli, [Manage read/write tool and path permissions.]
    )
  ]


  #card("Keybindings")[
    #ref-table(
      columns: (1.24fr, 0.44fr, 2.82fr),
      headers: ("Shortcut", "Scope", "Action & Workspace View"),
      [#keys("Tab", "Shift+Tab")], tag-all, [*Autocomplete*: Accept suggestion or cycle focus.],
      [#kbd("Esc")], tag-all, [*Interrupt*: Cancel streaming response or clear prompt.],
      [#keys("Shift+Enter", "Ctrl+J")], tag-cli, [*Newline*: Insert multiline break without submitting.],
      [#kbd("Ctrl+D Ctrl+D")], tag-cli, [*Exit CLI*: Terminate interactive CLI session.],
      [#kbd("!cmd")], tag-cli, [*Shell Command*: Prefix with `!` to run shell directly.],
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], tag-ide, [*Command Palette*: Search actions and settings.],
      [#keys("⌘+P", "Ctrl+P")], tag-ide, [*Quick Open*: Jump immediately to files by name.],
      [#keys("⌘+L", "Ctrl+L")], tag-ide, [*Sidebar Chat*: Focus collaborative agent chat pane.],
      [#keys("⌘+Shift+L", "Ctrl+Shift+L")], tag-ide, [*New Chat*: Clear thread and start fresh session.],
      [#keys("⌘+I", "Ctrl+I")], tag-ide, [*Inline Agent*: Refactor or generate code in editor.],
      [#keys("⌘+→", "Ctrl+→")], tag-ide, [*Word Completion*: Accept prediction word-by-word.],
      [#keys("⌘+Shift+F", "Ctrl+Shift+F")], tag-ide, [*Global Search*: Text and regex search in workspace.],
      [#keys("⌘+J", "Ctrl+J")], tag-ide, [*Toggle Panel*: Show/hide Terminal and Problems.]
    )
  ]


  #card("Security Policies & Execution Modes")[
    #ref-table(
      columns: (1.22fr, 2.78fr),
      headers: ("Execution Policy", "Behavior & Approval Gates"),
      [`always-proceed`], [Execute tools and commands without confirmation prompts.],
      [`request-review`], [Prompt before running state-modifying tools or scripts.],
      [`strict`], [Require confirmation for every file read/write and tool.],
      [`proceed-in-sandbox`], [Auto-run commands inside restricted OS kernel sandbox.]
    )
    #note[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *External & Network*: Prompts review.]
  ]
][
  #card([Context Mentions (`@` Mentions)])[
    #ref-table(
      columns: (1.06fr, 0.44fr, 2.50fr),
      headers: ("Mention", "Scope", "Injected Context & Modality"),
      [`@file` / `@path`], tag-all, [Attach source files or folder directory trees.],
      [`@conversation`], tag-all, [Reference transcripts from prior sessions.],
      [`@rules`], tag-all, [Attach project-scoped or global instruction rules.],
      [`@rules:<name>`], tag-all, [Target and inject a specific rule file by name.],
      [`@git` / `@diff`], tag-ide, [Inject uncommitted changes, status, or diffs.],
      [`@terminal`], tag-ide, [Pull active terminal logs and command output.],
      [`@problems`], tag-ide, [Feed compiler errors, lints, and diagnostics.],
      [`@mcp`], tag-ide, [Reference tools, resources, and MCP schemas.]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.88fr, 1.52fr, 1.40fr),
      headers: ("Type", "Workspace / Plugin Path", "Global Path (Fallback)"),
      [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`, `AGENTS.md`], [`~/.gemini/config/rules/`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
      [*Agents*], [`.agents/agents/<name>/agent.md`], [`~/.gemini/config/agents/`],
      [*Sidecars*], [`plugins/<name>/sidecars/<id>/`], [`~/.gemini/config/sidecars/`],
      [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
      [*MCP*], [`plugins/<name>/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
      [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`]
    )
    #note[*Precedence*: Workspace (CWD $succ$ Repo Root) $succ$ Global `~/.gemini/config/` $succ$ Built-in.]
  ]


  #card("Rules")[
    #text(6.8pt)[Persistent guidelines loaded across sessions (`GEMINI.md`, `AGENTS.md`, `.agents/rules/`):]
    #v(1.4pt)
    #codeblock("# Code Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Never hardcode secrets, credentials, or API keys in code files.", size: 6.1pt)
  ]


  #card("Skills")[
    #text(6.8pt)[On-demand procedural workflows in `.agents/skills/<name>/SKILL.md`:]
    #v(1.4pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...", size: 6.1pt)
  ]


  #card("Hooks")[
    #ref-table(
      columns: (1.02fr, 0.90fr, 1.88fr),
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


#card("Workflow Artifacts & Storage Locations", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.65fr, 2.25fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    headers: ("Artifact Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component edits, and verification steps approved before edits.],
    [*Walkthrough*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes, diffs, and test results.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Animated WebP recordings capturing browser subagent visual sessions.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repo snapshots, architectural patterns, idioms, and debugging notes.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Chronological JSONL record (`transcript.jsonl`) of turns, tool calls, and logs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Disposable scripts, dry-run data, and scratchpads created during tasks.]
  )
  #note(fill: luma(60))[*`<appData>` Base Paths*: CLI `~/.gemini/antigravity-cli/` • IDE `~/.gemini/antigravity-ide/` • App 2.0 `~/.gemini/antigravity/`]
]

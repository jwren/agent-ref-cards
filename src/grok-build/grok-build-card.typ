// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(title: "Grok Build Reference Card", tool-key: "grok-build")

#two-col(columns: (1.03fr, 0.97fr), gutter: 8.5pt)[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.02fr, 0.44fr, 3.04fr),
      headers: ("Command", "Scope", "Workflow & Action"),
      [`/help`], tag-all, [Open fuzzy command menu (built-ins & skills).],
      [`/new`, `/clear`], tag-all, [Start fresh session and clear active history.],
      [`/plan`], tag-all, [Enter Plan Mode to design steps before edits.],
      [`/view-plan`], tag-all, [Inspect active plan for review or approval.],
      [`/compact`], tag-all, [Compress history to free tokens (auto at 85%).],
      [`/context`], tag-all, [Show context window breakdown & free space.],
      [`/resume`], tag-all, [Open session picker modal to reload history.],
      [`/models`], tag-all, [List and switch available frontier models.],
      [`/mcp`, `/mcps`], tag-all, [Inspect MCP servers, tools, schemas, & auth.],
      [`/hooks`], tag-all, [View and manage lifecycle hooks & matchers.],
      [`/plugins`], tag-all, [Manage or trust plugins (`/plugins trust`).],
      [`/settings`], tag-all, [Open interactive preferences & config modal.],
      [`/import-claude`], tag-all, [Import settings & guidelines from Claude Code.],
      [`/resume-claude`], tag-all, [Continue directly from a Claude Code session.],
      [`/resume-codex`], tag-all, [Resume a Codex CLI or Cursor session.],
      [`/<skill-name>`], tag-all, [Invoke any user-invocable skill or plugin.],
      [`/dashboard`], tag-cli, [Open live Agent Dashboard (`/sessions`).],
      [`/edit-prompt`], tag-cli, [Edit draft in `$EDITOR` (avoids tmux clash).],
      [`/doctor`], tag-cli, [Check terminal, clipboard, color, & input.],
      [`/tutorial`], tag-cli, [Launch interactive Grok Build TUI tutorial.],
      [`/exit`, `/quit`], tag-cli, [Exit and terminate interactive Grok Build TUI.]
    )
  ]


  #card("Keybindings & Input Modes")[
    #ref-table(
      columns: (1.24fr, 0.44fr, 2.82fr),
      headers: ("Shortcut", "Scope", "Action & Surface View"),
      [#kbd("Shift+Tab")], tag-all, [*Cycle Modes*: `default` $arrow.r$ `acceptEdits` $arrow.r$ `plan`.],
      [#kbd("Ctrl+C")], tag-all, [*Cancel*: Interrupt active agent turn or command.],
      [#kbd("@file")], tag-all, [*Mention*: Attach files, symbols, or `@Build`.],
      [#keys("Ctrl+.", "Ctrl+X")], tag-cli, [*Shortcuts*: Open live context-aware keybinding list.],
      [#keys("Ctrl+P", "?")], tag-cli, [*Palette*: Open TUI command palette (Simple/Vim).],
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], tag-ide, [Toggle *Agents Window* vs. *IDE* editor.]
    )
  ]


  #card("Permission Modes & Sandbox")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Mode / Flag", "Enforcement Boundary & Approval Gate"),
      [`default`], [Prompt before file edits, shell commands, or tools.],
      [`acceptEdits`], [Auto-approve workspace edits; prompt for shell/tools.],
      [`auto` / `dontAsk`], [Apply `--allow` / `--deny` rules with minimal prompts.],
      [`plan`], [Read-only research & planning before applying edits.],
      [`bypassPermissions`], [Skip all prompts (`--always-approve`; sandbox only).],
      [`--sandbox <p>`], [Enforce OS filesystem/net profile (`GROK_SANDBOX`).]
    )
    #note[*Trust*: Executable hooks & MCP require explicit `/plugins trust <path>` approval.]
  ]
][
  #card("CLI Subcommands, Flags & Mentions")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Command / Flag", "Execution Modality or Diagnostics"),
      [`grok -p "..."`], [Run single-turn headless (`--output-format json`).],
      [`grok -c` / `-r [id]`], [Continue latest CWD or resume (`--fork-session`).],
      [`grok -w [name]`], [Start in new Git worktree (`--worktree-ref <ref>`).],
      [`grok inspect`], [Show discovered rules, hooks, plugins, MCP (`--json`).],
      [`grok mcp <cmd>`], [Manage MCP (`add`, `list-tools`, `login`, `doctor`).],
      [`grok plugin <cmd>`], [Manage plugins (`install`, `update`, `validate`).],
      [`grok agent stdio`], [Run ACP agent over stdio (`headless`, `serve`, `leader`).],
      [`grok dashboard`], [Open live Agent Dashboard (`sessions`, `export`, `du`).]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.86fr, 1.52fr, 1.42fr),
      headers: ("Type", "Workspace Path (High Pri)", "Global / Compat Path"),
      [*Rules*], [`.grok/rules/*.md`, `AGENTS.md`], [`CLAUDE.md`, `.cursor/rules/*.mdc`],
      [*Skills*], [`.grok/skills/<name>/SKILL.md`], [`~/.grok/skills/`, `~/.agents/skills/`],
      [*Hooks*], [`.grok/hooks/*.json`], [`~/.grok/hooks/*.json` (Cursor/Claude)],
      [*Config*], [Verified via `grok inspect`], [`~/.grok/config.toml`],
      [*MCP*], [`.cursor/mcp.json` (compat)], [`~/.grok/config.toml` (`grok mcp`)],
      [*Plugins*], [`--plugin-dir <path>`], [`~/.grok/plugins/` (`grok plugin`)],
      [*Leader*], [`--leader-socket <path>`], [`~/.grok/leader.sock`, `~/.grok/`]
    )
    #note[*Audit*: Run `grok inspect --json` to verify active rules, hooks, plugins, & MCP.]
  ]


  #card([Rules (`.grok/rules/` & `AGENTS.md`)])[
    #text(6.8pt)[Directory-scoped Markdown rules (`AGENTS.md`, `CLAUDE.md` compat, & `.mdc` globs):]
    #v(1.4pt)
    #codeblock("---
description: API route conventions
globs: [\"src/api/**\"]
---
- Validate payloads; run pytest before finishing edits.", size: 6.1pt)
  ]


  #card([Skills (`SKILL.md`)])[
    #text(6.8pt)[Portable skills in `.grok/skills/<name>/SKILL.md` or `~/.agents/skills/` (`/<name>`):]
    #v(1.4pt)
    #codeblock("---
name: pr-audit
description: Systematic PR diff and test verification workflow
---
# Instructions ...", size: 6.1pt)
  ]


  #card([Hooks (`.grok/hooks/*.json`)])[
    #ref-table(
      columns: (1.16fr, 0.72fr, 1.92fr),
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session], [Initialize env, load context, or run teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or validate prompts before model runs.],
      [`PreToolUse`], [Tool call], [*Blocking*: Match tool (`Bash`/`Edit`); exit `2` denies.],
      [`PostToolUse`], [Tool call], [Auto-format, lint, or log (`PostToolUseFailure` errs).],
      [`Stop` / `Failure`], [Turn end], [Run verification checks or notify on turn completion.]
    )
    #note[*Deny*: Print `{"decision":"deny","reason":"..."}` & exit `2` • Cursor/Claude compat.]
  ]
]


#card("Configuration & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.62fr, 2.28fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Rules & Guides*], [`.grok/rules/*.md`, `AGENTS.md`], [Directory-scoped repo instructions with native `CLAUDE.md` & `.cursor/rules/*.mdc` support.],
    [*Config & Home*], [`~/.grok/config.toml`, `~/.grok/`], [Global preferences, model defaults, MCP config, and local home state (`grok du`).],
    [*Hooks & Trust*], [`.grok/hooks/*.json`, `~/.grok/hooks/`], [Shell/HTTP lifecycle hooks (`PreToolUse` exit-2 gate) requiring explicit `/plugins trust`.],
    [*Skills & Plugins*], [`.grok/skills/`, `~/.agents/skills/`], [Portable `SKILL.md` workflows registered as `/<name>` plus Git/marketplace plugins.],
    [*Leader & Sessions*], [`~/.grok/leader.sock`, `~/.grok/`], [Shared leader daemon and persistent history backing `/resume`, `/dashboard`, & `grok export`.],
    [*Memory & Worktrees*], [`grok memory`, `grok worktree`], [Cross-session memory (`--no-memory`, `--memory-flush`) and isolated Git worktree runs (`-w`).]
  )
  #note(fill: luma(60))[*Storage & Surface*: Global `~/.grok/` • Shared Skills `~/.agents/skills/` • Inspect `grok inspect --json` • Unified Desktop App + `grok` TUI config.]
]

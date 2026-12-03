// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "OpenAI Codex Reference Card",
  subtitle: "v2026.12.03",
  font-size: 7.6pt,
  raw-size: 7.0pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.62cm, bottom: 1.05cm),
  leading: 0.37em,
  spacing: 0.31em,
)

#two-col(columns: (1.05fr, 0.95fr))[
  #card("Slash Commands", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (1.25fr, 3.25fr),
      inset: (x: 2.8pt, top: 3.4pt, bottom: 3.0pt),
      headers: ("Command", "Workflow & Description"),
      [`/init`], [Scaffold starter `AGENTS.md` instructions in current repo.],
      [`/compact`], [Summarize conversation history to free context window tokens.],
      [`/plan`], [Toggle planning mode to design changes before editing code.],
      [`/review`], [Audit recent workspace changes, diffs, or PRs for issues.],
      [`/model`], [Switch coding model (GPT-5.x / GPT-6) and reasoning effort.],
      [`/permissions`], [View or update approval policy (`on-request`, `never`) & sandbox.],
      [`/skills`], [Browse and toggle modular Agent Skills (`SKILL.md`).],
      [`$<skill-name>`], [Explicitly invoke a repo or user Agent Skill on demand.]
    )
  ]

  #v(4.2pt)

  #card("Keybindings", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
      headers: ("Shortcut", "Action & Terminal View"),
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Complete paths/commands or cycle UI focus.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break without submitting.],
      [#kbd("Ctrl+C")], [*Interrupt*: Stop streaming response or abort active tool execution.],
      [#kbd("Ctrl+D")], [*Exit Session*: Terminate interactive session from empty prompt.],
      [#kbd("!cmd")], [*Shell Command*: Prefix with `!` to run bash commands directly.],
      [#kbd("@path")], [*Context Mention*: Attach files, folders, or code symbols.],
      [#kbd("$skill")], [*Skill Trigger*: Invoke an Agent Skill (`SKILL.md`) on demand.],
      [#kbd("Esc")], [*Dismiss / Cancel*: Cancel current input or dismiss overlays.],
      [#keys("↑", "↓")], [*History Navigation*: Scroll through previous prompt entries.],
      [#kbd("Ctrl+L")], [*Clear Terminal*: Redraw screen and clear terminal viewport.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Search interactively through prompt history.]
    )
  ]

  #v(4.2pt)

  #card("Sandbox & Approval Policies", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (1.20fr, 2.80fr),
      inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; blocks all workspace writes and network access.],
      [`workspace-write`], [Default `-s`: allows writes inside workspace & `/tmp`; no network.],
      [`danger-full-access`], [Disables OS sandbox; runs commands with full host permissions.],
      [`on-request` (`-a`)], [Prompts for approval before escalated or sensitive actions.],
      [`never` (`-a`)], [Suppresses prompts while staying inside active OS sandbox.]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Bypass*: `--yolo` (containers only) • *Sandboxes*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #card("CLI Flags & Composer Triggers", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (1.20fr, 2.80fr),
      inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
      headers: ("Flag / Trigger", "Execution Modality or Injected Context"),
      [`codex exec "..."`], [Execute single headless task non-interactively and exit.],
      [`codex -c key=val`], [Override any `config.toml` setting for this invocation.],
      [`codex --add-dir`], [Grant write access to extra directories outside workspace.],
      [`codex --oss`], [Route to local providers (Ollama, LM Studio, vLLM).],
      [`@file` / `@path`], [Attach workspace files, folders, or code symbols to prompt.],
      [`$<skill-name>`], [Load and execute a modular Agent Skill (`SKILL.md`).],
      [`/diff` / `/fork`], [Inspect Git diffs or branch session into a new worktree.]
    )
  ]

  #v(3.5pt)

  #card("Customization Discovery Paths & Precedence", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (0.90fr, 1.45fr, 1.45fr),
      inset: (x: 2.8pt, top: 2.6pt, bottom: 2.3pt),
      headers: ("Customization", "Workspace Path (High Pri)", "Global / System Path"),
      [*Instructions*], [`AGENTS.md`, `AGENTS.override.md`], [`~/.codex/AGENTS.md`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.agents/skills/`, `~/.codex/skills/`],
      [*Config*], [`.codex/config.toml` (trusted)], [`~/.codex/config.toml`],
      [*Hooks*], [`.codex/hooks.json`, `[hooks]`], [`~/.codex/hooks.json`, `/etc/codex/`],
      [*MCP Config*], [`[mcp_servers.<name>]` in TOML], [`~/.codex/config.toml`],
      [*Plugins*], [`.codex/plugins/<name>/`], [`~/.codex/plugins/`]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: CLI `-c` $succ$ Trusted `.codex/config.toml` $succ$ `~/.codex/config.toml`. `AGENTS.md` walks root-to-CWD.]
  ]

  #v(3.5pt)

  #card("Instructions (`AGENTS.md`)", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #text(7.2pt)[Repo instructions & review guardrails loaded from Git root to CWD (`AGENTS.override.md` overrides):]
    #v(1.5pt)
    #codeblock("# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style Guidelines
- Follow PEP 8 standards; enforce explicit type annotations.")
  ]

  #v(3.5pt)

  #card("Skills (`$skill` & `SKILL.md`)", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #text(7.2pt)[Progressive-disclosure workflows in `.agents/skills/<name>/SKILL.md` (trigger via `$name`):]
    #v(1.5pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...")
  ]

  #v(3.5pt)

  #card("Hooks (`hooks.json` / `[hooks]`)", inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
    #ref-table(
      columns: (1.05fr, 0.85fr, 1.80fr),
      inset: (x: 2.8pt, top: 2.5pt, bottom: 2.2pt),
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart`], [Session], [Initialize context, env checks, or startup scripts.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment prompt before model runs.],
      [`PreToolUse`], [Tool call], [Gate or block risky shell/file tool calls via policy.],
      [`PermissionRequest`], [Approval], [Evaluate or automate permission prompts.],
      [`PostToolUse` / `Stop`], [Post / End], [Run formatters, lint checks, or exit verification.]
    )
    #note(top-spacing: 1.6pt, size: 6.8pt)[*Trust*: Custom hooks require hash-verified trust • Enterprise hooks via `requirements.toml`.]
  ]
]

#v(3.5pt)

#card("Configuration & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (1.00fr, 1.55fr, 2.30fr),
    inset: (x: 2.8pt, top: 2.6pt, bottom: 2.3pt),
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Project guide & review rules aggregated from Git root down to CWD on launch.],
    [*User Config*], [`~/.codex/config.toml`], [Global defaults: model, effort, sandbox/approval policy, profiles, and MCP servers.],
    [*Project Config*], [`.codex/config.toml`], [Repo overrides loaded automatically only when the project is marked trusted.],
    [*Hooks & Policy*], [`.codex/hooks.json`, `requirements.toml`], [Hash-verified lifecycle hooks and enterprise/MDM-enforced security requirements.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs backing `/resume`, `/fork`, and `/compact` summarization.],
    [*Agent Skills*], [`.agents/skills/`, `~/.agents/skills/`], [Progressive-disclosure `SKILL.md` workflows matched automatically or via `$<skill-name>`.]
  )
  #note(top-spacing: 1.6pt, size: 6.8pt, fill: luma(80))[*Storage Paths*: Global Config: `~/.codex/` (`$CODEX_HOME`) • Repo Skills: `.agents/skills/` • Sessions: `~/.codex/sessions/`]
]

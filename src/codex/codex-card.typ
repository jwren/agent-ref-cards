// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "OpenAI Codex Reference Card",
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
      columns: (1.18fr, 3.32fr),
      zebra: true,
      headers: ("Command", "Workflow & Action"),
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

  #v(4.0pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.35fr, 2.65fr),
      zebra: true,
      headers: ("Shortcut", "Action & Terminal View"),
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Complete paths/commands or cycle focus.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break without submitting.],
      [#kbd("Ctrl+C")], [*Interrupt*: Stop streaming response or abort active tool.],
      [#kbd("Ctrl+D")], [*Exit Session*: Terminate interactive session from empty prompt.],
      [#kbd("!cmd")], [*Shell Command*: Prefix with `!` to run bash directly.],
      [#kbd("@path")], [*Context Mention*: Attach files, folders, or code symbols.],
      [#kbd("$skill")], [*Skill Trigger*: Invoke an Agent Skill (`SKILL.md`) on demand.],
      [#kbd("Esc")], [*Dismiss / Cancel*: Cancel current input or dismiss overlays.],
      [#keys("↑", "↓")], [*History Navigation*: Scroll through previous prompt entries.],
      [#kbd("Ctrl+L")], [*Clear Terminal*: Redraw screen and clear terminal viewport.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Search interactively through prompt history.]
    )
  ]

  #v(4.0pt)

  #card("Sandbox & Approval Policies")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      zebra: true,
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; block workspace writes and network.],
      [`workspace-write`], [Default `-s`: allow writes inside workspace & `/tmp`; no net.],
      [`danger-full-access`], [Disable OS sandbox; run commands with full host access.],
      [`on-request` (`-a`)], [Prompt for approval before escalated or sensitive actions.],
      [`never` (`-a`)], [Suppress prompts while staying inside active OS sandbox.]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Bypass*: `--yolo` (containers only) • *Sandboxes*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #card("CLI Flags & Composer Triggers")[
    #ref-table(
      columns: (1.24fr, 2.76fr),
      zebra: true,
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

  #v(4.0pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.88fr, 1.50fr, 1.42fr),
      zebra: true,
      headers: ("Type", "Workspace Path (High Pri)", "Global / System Path"),
      [*Instructions*], [`AGENTS.md`, `AGENTS.override.md`], [`~/.codex/AGENTS.md`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.agents/skills/`, `~/.codex/skills/`],
      [*Config*], [`.codex/config.toml` (trusted)], [`~/.codex/config.toml`],
      [*Hooks*], [`.codex/hooks.json`, `[hooks]`], [`~/.codex/hooks.json`, `/etc/codex/`],
      [*MCP*], [`[mcp_servers.<name>]` in TOML], [`~/.codex/config.toml`],
      [*Plugins*], [`.codex/plugins/<name>/`], [`~/.codex/plugins/`]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Precedence*: CLI `-c` $succ$ Trusted `.codex/config.toml` $succ$ `~/.codex/config.toml`.]
  ]

  #v(4.0pt)

  #card([Instructions (`AGENTS.md`)])[
    #text(6.8pt)[Repo instructions & review guardrails loaded Git root to CWD (`AGENTS.override.md` overrides):]
    #v(1.4pt)
    #codeblock("# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style Guidelines
- Follow PEP 8 standards; enforce explicit type annotations.", size: 6.1pt)
  ]

  #v(4.0pt)

  #card([Skills (`$skill` & `SKILL.md`)])[
    #text(6.8pt)[Progressive-disclosure workflows in `.agents/skills/<name>/SKILL.md` (trigger via `$name`):]
    #v(1.4pt)
    #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...", size: 6.1pt)
  ]

  #v(4.0pt)

  #card([Hooks (`hooks.json` / `[hooks]`)])[
    #ref-table(
      columns: (1.12fr, 0.78fr, 1.90fr),
      zebra: true,
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart`], [Session], [Initialize context, env checks, or startup scripts.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment prompt before model runs.],
      [`PreToolUse`], [Tool call], [Gate or block risky shell/file tool calls via policy.],
      [`PermissionRequest`], [Approval], [Evaluate or automate permission prompts.],
      [`PostToolUse` / `Stop`], [Post / End], [Run formatters, lint checks, or exit verification.]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Trust*: Custom hooks require hash-verified trust • Enterprise hooks via `requirements.toml`.]
  ]
]

#v(4.0pt)

#card("Configuration & Workspace Architecture", inset: (x: 3.6pt, top: 2.8pt, bottom: 2.8pt))[
  #ref-table(
    columns: (0.95fr, 1.62fr, 2.28fr),
    inset: (x: 2.8pt, top: 2.4pt, bottom: 2.1pt),
    zebra: true,
    headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Project guide & review rules aggregated from Git root down to CWD on launch.],
    [*User Config*], [`~/.codex/config.toml`], [Global defaults: model, effort, sandbox/approval policy, profiles, and MCP servers.],
    [*Project Config*], [`.codex/config.toml`], [Repo overrides loaded automatically only when the project is marked trusted.],
    [*Hooks & Policy*], [`.codex/hooks.json`, `requirements.toml`], [Hash-verified lifecycle hooks and enterprise/MDM-enforced security requirements.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs backing `/resume`, `/fork`, and `/compact` summarization.],
    [*Agent Skills*], [`.agents/skills/`, `~/.agents/skills/`], [Progressive-disclosure `SKILL.md` workflows matched automatically or via `$<skill-name>`.]
  )
  #note(top-spacing: 1.6pt, size: 6.4pt, fill: luma(60))[*Storage Paths*: Global `~/.codex/` (`$CODEX_HOME`) • Repo Skills `.agents/skills/` • Sessions `~/.codex/sessions/`]
]

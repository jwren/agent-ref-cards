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
      [`/new` / `/clear`], [Start a fresh session or clear viewport and reset context.],
      [`/plan`], [Toggle planning mode to design steps before editing code.],
      [`/goal`], [Set, pause, resume, or clear an autonomous goal loop.],
      [`/review`], [Audit recent workspace changes, diffs, or PRs for issues.],
      [`/compact`], [Summarize conversation history to free context tokens.],
      [`/model`], [Switch model (GPT-6 Sol / Astra / Luna) and reasoning effort.],
      [`/permissions`], [Adjust approval policy (`on-request`, `never`) and sandbox.],
      [`/agents`], [Switch threads or manage custom subagents (`/subagents`).],
      [`/skills`], [Browse and toggle modular Agent Skills (`SKILL.md`).],
      [`/hooks` / `/plugins`], [Inspect lifecycle hooks or browse and manage plugins.],
      [`/diff` / `/fork`], [Inspect Git diffs or branch session into a new thread.],
      [`/ps` / `/btw`], [View active bg processes (`/stop`) or ask a side question.],
      [`/status` / `/usage`], [Show session config, context limits, and token usage.]
    )
  ]

  #v(4.0pt)

  #card("Keybindings")[
    #ref-table(
      columns: (1.35fr, 2.65fr),
      zebra: true,
      headers: ("Shortcut", "Action & Terminal View"),
      [#keys("Tab", "Shift+Tab")], [*Complete / Mode*: Autocomplete (or queue turn); cycle modes.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break without submitting.],
      [#keys("Esc", "Esc Esc")], [*Stop / Fork*: Stop active turn (`Esc`); edit & fork (`Esc Esc`).],
      [#kbd("Ctrl+C")], [*Interrupt / Close*: Stop turn or close active session.],
      [#kbd("Ctrl+D")], [*Exit Session*: Terminate interactive session from empty prompt.],
      [#kbd("Ctrl+G")], [*External Editor*: Draft long prompt in `$VISUAL` / `$EDITOR`.],
      [#kbd("Ctrl+O")], [*Copy Output*: Copy latest completed response (same as `/copy`).],
      [#kbd("Ctrl+L")], [*Clear View*: Redraw viewport while keeping session context.],
      [#kbd("Ctrl+R")], [*Reverse Search*: Search interactively through prompt history.],
      [#keys("↑", "↓")], [*History*: Scroll through previous prompt entries.],
      [#kbd("!cmd")], [*Shell Command*: Prefix with `!` to run shell directly.]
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
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Presets*: `--approve-for-me` (auto-review) • `--yolo` (containers only) • Legacy `untrusted` & `--full-auto` retired • *OS*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #card("CLI Subcommands, Flags & Triggers")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      zebra: true,
      headers: ("Flag / Trigger", "Execution Modality or Injected Context"),
      [`codex exec "..."`], [Run headless task non-interactively (`--json` stream).],
      [`codex review`], [Run non-interactive code review on local diff or PR.],
      [`codex resume` / `fork`], [Resume or fork saved session (`--last` for most recent).],
      [`codex -c k=v` / `-p`], [Override `config.toml` or load `<name>.config.toml` profile.],
      [`--add-dir` / `--worktree`], [Grant extra write dirs or run in isolated Git worktree.],
      [`codex --oss`], [Route to local providers (Ollama, LM Studio, vLLM).],
      [`@path` / `$skill`], [Attach workspace files/symbols or invoke `SKILL.md` on demand.]
    )
  ]

  #v(4.0pt)

  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.86fr, 1.52fr, 1.42fr),
      zebra: true,
      headers: ("Type", "Workspace Path (High Pri)", "Global / System Path"),
      [*Instructions*], [`AGENTS.md`, `AGENTS.override.md`], [`~/.codex/AGENTS.md`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.agents/skills/`, `~/.codex/skills/`],
      [*Subagents*], [`.codex/agents/*.toml`], [`~/.codex/agents/*.toml`],
      [*Exec Rules*], [`.codex/rules/*.rules` (Starlark)], [`~/.codex/rules/*.rules`],
      [*Config*], [`.codex/config.toml` (trusted)], [`~/.codex/config.toml`, `/etc/codex/`],
      [*Hooks*], [`.codex/hooks.json`, `[hooks]`], [`~/.codex/hooks.json`, `/etc/codex/`],
      [*MCP*], [`[mcp_servers.<name>]` in TOML], [`~/.codex/config.toml` (`codex mcp`)],
      [*Plugins*], [`plugin.json` (`.codex-plugin/`)], [`~/.codex/plugins/`, `~/.agents/plugins/`]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Ceiling*: `requirements.toml` (MDM/admin) $succ$ *Defaults*: CLI `-c` $succ$ Project $succ$ Profile $succ$ User $succ$ System.]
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
      columns: (1.14fr, 0.76fr, 1.90fr),
      zebra: true,
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session], [Initialize context, env checks, or teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment prompt before model runs.],
      [`PreToolUse`], [Tool call], [Gate or block risky shell/file tool calls via policy.],
      [`PermissionRequest`], [Approval], [Evaluate or automate escalated permission prompts.],
      [`PostToolUse` / `Stop`], [Post / End], [Run formatters, lint checks, or turn-exit verification.]
    )
    #note(top-spacing: 1.8pt, size: 6.4pt)[*Trust*: Local hooks require `trusted_hash` verification • *Enterprise*: `requirements.toml`.]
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
    [*Config & Profiles*], [`~/.codex/config.toml`, `<name>.config.toml`], [Global defaults, standalone `--profile` files, and trusted `.codex/config.toml` overrides.],
    [*Hooks & Policy*], [`.codex/hooks.json`, `requirements.toml`], [Hash-verified lifecycle hooks and non-overridable MDM/admin `requirements.toml` ceilings.],
    [*Rules & Subagents*], [`.codex/rules/*.rules`, `.codex/agents/*.toml`], [Starlark `prefix_rule` command policies (`forbidden` $succ$ `prompt` $succ$ `allow`) and custom subagents.],
    [*Session History*], [`~/.codex/sessions/`], [Persistent session logs backing `/resume`, `/fork`, `/recap`, and `/compact`.],
    [*Skills & Plugins*], [`.agents/skills/`, `~/.codex/plugins/`], [Progressive-disclosure `SKILL.md` workflows (`$skill`) and portable `plugin.json` bundles.]
  )
  #note(top-spacing: 1.6pt, size: 6.4pt, fill: luma(60))[*Storage Paths*: Global `~/.codex/` (`$CODEX_HOME`) • Repo Skills `.agents/skills/` • System `/etc/codex/` • Sessions `~/.codex/sessions/`]
]

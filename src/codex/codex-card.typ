// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(title: "OpenAI Codex Reference Card", tool-key: "codex")

#two-col[
  #card("Slash Commands")[
    #ref-table(
      columns: scope-cmd-cols,
      headers: ("Command", "Scope", "Workflow & Action"),
      [`/init`], tag-all, [Scaffold starter `AGENTS.md` in current repo.],
      [`/compact`], tag-all, [Summarize history to free context tokens.],
      [`/plan`], tag-all, [Toggle planning mode before editing code.],
      [`/goal`], tag-all, [Set, pause, or resume goal (`/persistent` mode).],
      [`/review`], tag-all, [Audit workspace diffs or PRs for issues.],
      [`/model`], tag-all, [Switch model (GPT-6.3 Astra default, Sol, Luna).],
      [`/approve`], tag-all, [Approve retry of recent `AutoReview` denial.],
      [`/memories`], tag-all, [Configure persistent cross-session memories.],
      [`/mcp`], tag-all, [Inspect/login MCP servers (`/mcp login`); live task progress.],
      [`/fork`], tag-all, [Branch session into a new local chat thread.],
      [`/btw`, `/side`], tag-all, [Ask side question or open temporary side chat.],
      [`/new`, `/clear`], tag-cli, [Start fresh session or clear terminal view.],
      [`/permissions`], tag-cli, [Adjust approval policy & sandbox mode.],
      [`/skills`], tag-cli, [Browse and toggle Agent Skills (`SKILL.md`).],
      [`/hooks`, `/plugins`], tag-cli, [Manage lifecycle hooks and installed plugins.],
      [`/agents`], tag-cli, [Switch threads or subagents (`/subagents`).],
      [`/diff`, `/worktree`], tag-cli, [Inspect Git diffs or switch Git worktrees.],
      [`/ps`, `/stop`], tag-cli, [View background processes or stop workers.],
      [`/status`, `/usage`], tag-cli, [Show config, context limits, & token quotas.],
      [`/resume`], tag-cli, [Resume saved session by ID, name, or time.],
      [`/config`], tag-cli, [Open preferences UI (`/debug-config` layers).],
      [`/ide-context`], tag-ide, [Toggle automatic open-editor context.],
      [`/cloud`, `/local`], tag-ide, [Toggle Codex Cloud vs. local execution.]
    )
  ]


  #card("Keybindings")[
    #ref-table(
      columns: scope-kbd-cols,
      headers: ("Shortcut", "Scope", "Action & Surface View"),
      [#keys("Tab", "Shift+Tab")], tag-all, [*Complete / Steer*: Autocomplete/steer turn; cycle.],
      [#keys("Shift+Enter", "Ctrl+J")], tag-all, [*Newline*: Insert line break without submitting.],
      [#keys("Esc", "Esc Esc")], tag-all, [*Stop / Fork*: Stop (`Esc`); edit & fork (`Esc Esc`).],
      [#keys("↑", "↓")], tag-all, [*History*: Scroll through previous prompt entries.],
      [#kbd("Ctrl+C")], tag-cli, [*Interrupt / Close*: Stop turn or close session.],
      [#kbd("Ctrl+D")], tag-cli, [*Exit Session*: Terminate from empty prompt.],
      [#kbd("Ctrl+G")], tag-cli, [*External Editor*: Draft in `$VISUAL` / `$EDITOR`.],
      [#kbd("Ctrl+O")], tag-cli, [*Copy Output*: Copy last response (`/copy`).],
      [#kbd("Ctrl+L")], tag-cli, [*Clear / Focus*: Redraw (`Ctrl+L`); hide sidebars (`Ctrl+X O`).],
      [#kbd("Ctrl+R")], tag-cli, [*Reverse Search*: Search through prompt history.],
      [#kbd("!cmd")], tag-cli, [*Shell Command*: Prefix `!` to run shell directly.]
    )
  ]


  #card("Sandbox & Approval Policies")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      headers: ("Policy / Sandbox", "Enforcement Boundary & Approval Gate"),
      [`read-only` (`-s`)], [Inspect files only; block workspace writes and network.],
      [`workspace-write`], [Default `-s`: workspace/`/tmp` writes; `AutoReview` default.],
      [`danger-full-access`], [Disable OS sandbox; run commands with full host access.],
      [`on-request` (`-a`)], [Prompt for approval before escalated or sensitive actions.],
      [`never` (`-a`)], [Suppress prompts while staying inside active OS sandbox.]
    )
    #note[*Presets*: `--approve-for-me` (auto-review) • `--yolo` (containers only) • Legacy `untrusted` & `--full-auto` retired • *OS*: Landlock/seccomp, sandbox-exec, AppContainer.]
  ]
][
  #card("CLI Subcommands, Flags & Triggers")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Flag / Trigger", "Execution Modality or Injected Context"),
      [`codex exec "..."`], [Headless (`--effort`, `--verbosity`, `--json`, `--cloud`).],
      [`codex review`], [Non-interactive diff/PR review (`--effort`, `--verbosity`).],
      [`codex resume` / `fork`], [Resume or fork session (`--last`, `--cloud`).],
      [`codex -p` / `-c k=v`], [Load `<name>.config.toml` profile (`-c` legacy-only).],
      [`--add-dir` / `--worktree`], [Grant extra write dirs or run in isolated Git worktree.],
      [`codex --oss`], [Route to local providers (Ollama, LM Studio, vLLM).],
      [`@path` / `$skill`], [Attach workspace files/symbols or invoke `SKILL.md` on demand.]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.86fr, 1.52fr, 1.42fr),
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
    #note[*Ceiling*: `requirements.toml` (MDM/admin) $succ$ *Defaults*: CLI flags $succ$ Project $succ$ Profile $succ$ User $succ$ System.]
  ]


  #snippet-card(
    [Instructions (`AGENTS.md`)],
    [Repo instructions & review guardrails loaded Git root to CWD (`AGENTS.override.md` overrides):],
    "# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style Guidelines
- Follow PEP 8 standards; enforce explicit type annotations.",
  )


  #snippet-card(
    [Skills (`$skill` & `SKILL.md`)],
    [Progressive-disclosure workflows in `.agents/skills/<name>/SKILL.md` (trigger via `$name`):],
    "---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...",
  )


  #card([Hooks (`hooks.json` / `[hooks]`)])[
    #ref-table(
      columns: (1.14fr, 0.76fr, 1.90fr),
      headers: ("Event", "Stage", "Purpose & Control Contract"),
      [`SessionStart` / `End`], [Session], [Initialize context, env checks, or teardown cleanup.],
      [`UserPromptSubmit`], [Per-turn], [Inspect, log, or augment prompt before model runs.],
      [`PreToolUse`], [Tool call], [Gate or block risky shell/file tool calls via policy.],
      [`PermissionRequest`], [Approval], [Evaluate or automate escalated permission prompts.],
      [`PostToolUse` / `Stop`], [Post / End], [Run formatters, lint checks, or turn-exit verification.]
    )
    #note[*Trust*: Local hooks require `trusted_hash` verification • *Enterprise*: `requirements.toml`.]
  ]
]


#arch-card(
  "Configuration & Workspace Architecture",
  headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
  footer-note: [*Storage Paths*: Global `~/.codex/` (`$CODEX_HOME`) • Repo Skills `.agents/skills/` • System `/etc/codex/` • Sessions `~/.codex/sessions/`],
  [*`AGENTS.md`*], [`<repo>/AGENTS.md`, `AGENTS.override.md`], [Project guide & review rules aggregated from Git root down to CWD on launch.],
  [*Config & Profiles*], [`~/.codex/config.toml`, `<name>.config.toml`], [Global defaults, standalone `--profile` files, and trusted `.codex/config.toml` overrides.],
  [*Hooks & Policy*], [`.codex/hooks.json`, `requirements.toml`], [Hash-verified lifecycle hooks and non-overridable MDM/admin `requirements.toml` ceilings.],
  [*Rules & Subagents*], [`.codex/rules/*.rules`, `.codex/agents/*.toml`], [Starlark `prefix_rule` command policies (`forbidden` $succ$ `prompt` $succ$ `allow`) and custom subagents.],
  [*Session History*], [`~/.codex/sessions/`], [Persistent session logs backing `/resume`, `/fork`, `/recap`, and `/compact`.],
  [*Skills & Plugins*], [`.agents/skills/`, `~/.codex/plugins/`], [Progressive-disclosure `SKILL.md` workflows (`$skill`) and portable `plugin.json` bundles.]
)

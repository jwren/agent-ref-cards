// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(title: "Grok Build Reference Card", tool-key: "grok-build")

#two-col[
  #card("Slash Commands")[
    #ref-table(
      columns: scope-cmd-cols,
      headers: ("Command", "Scope", "Workflow & Action"),
      [`/help`], tag-all, [Open fuzzy command menu (built-ins, keys, & skills).],
      [`/new`, `/clear`], tag-all, [Start fresh session and clear active history.],
      [`/plan`], tag-all, [Enter Plan Mode (Markdown-only; `/view-plan`).],
      [`/goal <obj>`], tag-all, [Run autonomous multi-round goal loop (`pause`/`resume`).],
      [`/workflow`], tag-all, [Run JS workflows (`.grok/workflows/*.js`; `/workflows`).],
      [`/remote`, `/rc`], tag-all, [Enable Remote Control to steer session from iOS/device.],
      [`/compact`], tag-all, [Compress history (85% auto) or check `/context`.],
      [`/resume`], tag-all, [Open session picker (`/sessions`) to switch chats.],
      [`/rewind`, `/fork`], tag-all, [Rewind to prior turn or branch into a peer agent.],
      [`/model`, `/m`], tag-all, [Switch Grok, third-party, or open model mid-session.],
      [`/effort`], tag-all, [Set reasoning effort & model mode (`/effort high cost`).],
      [`/btw`, `/loop`], tag-all, [Ask side question or run prompt on recurring interval.],
      [`/memory`, `/dream`], tag-all, [Browse memories (`/mem`), `/flush`, or run `/dream`.],
      [`/mcps`, `/skills`], tag-all, [Open extensions modal (`Ctrl+L`) at MCP or Skills tab.],
      [`/hooks`, `/plugins`], tag-all, [Manage hooks, plugins (`/plugins trust`), `/marketplace`.],
      [`/settings`, `/team`], tag-all, [Open settings (`F2`, `/config`) or switch active team.],
      [`/import-claude`], tag-all, [Import Claude rules (`/resume-claude`, `/resume-codex`).],
      [`/<skill-name>`], tag-all, [Invoke user-invocable skill or saved `.js` workflow.],
      [`/dashboard`], tag-cli, [Open Agent Dashboard (`Ctrl+\`) or list `/tasks`.],
      [`/vim-mode`], tag-cli, [Toggle Vim (`off|nav|all`), `/theme` (`/t`), or `/doctor`.],
      [`/exit`, `/quit`], tag-cli, [Exit and terminate Grok Build TUI (`Ctrl+Q`/`D` ×2).]
    )
  ]


  #card("Keybindings & Input Modes")[
    #ref-table(
      columns: scope-kbd-cols,
      headers: ("Shortcut", "Scope", "Action & Surface View"),
      [#kbd("Shift+Tab")], tag-all, [*Cycle Modes*: `Agent` $arrow.r$ `Plan` $arrow.r$ `Ask` $arrow.r$ `Auto`/`Always`.],
      [#keys("Esc Esc", "Ctrl+C")], tag-all, [*Rewind / Cancel*: Clear/rewind (`Esc Esc`); stop (`Ctrl+C`).],
      [#keys("@file", "&")], tag-all, [*Attach / Cloud*: Mention files (`@`) or Cloud Send (`&`).],
      [#keys("Ctrl+Enter", "Ctrl+I")], tag-cli, [*Send Now*: Cancel turn & send (`Enter` queues/steers).],
      [#keys("Ctrl+B", "Ctrl+\\")], tag-cli, [*Bg / Dashboard*: Bg cmd (`Ctrl+B`); dashboard (`Ctrl+\`).],
      [#keys("Ctrl+.", "Ctrl+P")], tag-cli, [*Help / Palette*: Keys (`Ctrl+.`/`X`); palette (`Ctrl+P`/`?`).],
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], tag-ide, [Toggle *Agents Window* vs. *IDE* editor.]
    )
  ]


  #card("Session Modes & Sandbox")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Mode / Flag", "Enforcement Boundary & Approval Gate"),
      [`Agent` (`default`)], [Prompt before file edits, shell commands, or tools.],
      [`Plan` (`/plan`)], [Edit Markdown files only until you approve the plan.],
      [`Ask` (`Shift+Tab`)], [Read/search/MCP/subagents; blocks edits & shell.],
      [`Auto` (`/auto-review`)], [Classifier approves safe tools; prompts on risky ops.],
      [`Always-approve`], [Skip tool prompts (`--yolo`; `deny` rules/hooks apply).],
      [`--sandbox <p>`], [Enforce OS filesystem/net profile (`GROK_SANDBOX`).]
    )
    #note[*Trust*: Executable hooks & MCP require explicit `/plugins trust <path>` approval.]
  ]
][
  #card("CLI Subcommands, Flags & Triggers")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Command / Flag", "Execution Modality or Diagnostics"),
      [`grok -p "..."`], [Headless single-turn (`--output-format streaming-json`).],
      [`grok -c` / `-r` / `--fork`], [Continue CWD, resume, or fork live (`--fork-session`).],
      [`grok -w [name]`], [Start in new Git worktree (`--ref <ref>`; `worktree`).],
      [`grok cloud send -m`], [Push branch & hand task to cloud agent (`&` in TUI).],
      [`grok inspect`], [Show discovered rules, skills, hooks, & MCP (`--json`).],
      [`grok mcp` / `plugin`], [Manage MCP (`add`, `doctor`) & plugins (`install`).],
      [`grok agent stdio`], [Run ACP agent over stdio (`grok wrap` OSC 52 PTY).],
      [`grok update`], [Update CLI (`--channel unified`, `--legacy-stable`).]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.86fr, 1.52fr, 1.42fr),
      headers: ("Type", "Workspace Path (High Pri)", "Global / Compat Path"),
      [*Rules*], [`.grok/rules/*.md`, `AGENTS.md`], [`CLAUDE.md`, `.cursor/rules/*.mdc`],
      [*Skills*], [`.grok/skills/<name>/SKILL.md`], [`~/.grok/skills/`, `~/.agents/skills/`],
      [*Workflows*], [`.grok/workflows/<name>.js`], [`~/.grok/workflows/*.js`],
      [*Hooks*], [`.grok/hooks/*.json`], [`~/.grok/hooks/*.json` (Cursor/Claude)],
      [*Config*], [`.grok/config.toml` (trusted)], [`~/.grok/config.toml`, `keybindings.toml`],
      [*MCP*], [`.cursor/mcp.json` (compat)], [`~/.grok/config.toml` (`grok mcp`)],
      [*Plugins*], [`grok plugin install`], [`~/.grok/plugins/` (`grok plugin`)]
    )
    #note[*Audit*: Run `grok inspect --json` to verify active rules, skills, hooks, & MCP.]
  ]


  #snippet-card(
    [Rules (`.grok/rules/` & `AGENTS.md`)],
    [Directory-scoped Markdown rules (`AGENTS.md`, `CLAUDE.md` compat, & `.mdc` globs):],
    "---
description: API route conventions
globs: [\"src/api/**\"]
---
- Validate payloads; run pytest before finishing edits.",
  )


  #snippet-card(
    [Skills (`SKILL.md`)],
    [Portable skills in `.grok/skills/<name>/SKILL.md` or `~/.agents/skills/` (`/<name>`):],
    "---
name: pr-audit
description: Systematic PR diff and test verification workflow
---
# Instructions ...",
  )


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


#arch-card(
  "Configuration & Workspace Architecture",
  headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
  footer-note: [*Storage & Surface*: Global `~/.grok/` • Shared Skills `~/.agents/skills/` • Inspect `grok inspect --json` • Unified CLI v2.x + Desktop App config.],
  [*Rules & Guides*], [`.grok/rules/*.md`, `AGENTS.md`], [Directory-scoped repo instructions with native `CLAUDE.md` & `.cursor/rules/*.mdc` support.],
  [*Config & Keys*], [`~/.grok/config.toml`, `keybindings.toml`], [Global preferences, custom keys (`2.0.15+`), MCP config, & trusted `.grok/config.toml`.],
  [*Hooks & Trust*], [`.grok/hooks/*.json`, `~/.grok/hooks/`], [Shell/HTTP hooks (`PreToolUse` exit-2 gate; subagent start hooks) requiring `/plugins trust`.],
  [*Skills & Workflows*], [`.grok/skills/`, `.grok/workflows/*.js`], [Portable `SKILL.md` commands, JS multi-agent workflows (`/workflow`), & marketplace plugins.],
  [*Remote & Cloud*], [`/remote` (`/rc`), `&` / `grok cloud send`], [Steer sessions from iOS via Remote Control or hand local branches to cloud agents.],
  [*Memory & Worktrees*], [`/memory` (`/dream`, `/flush`), `-w`], [Cross-session memory consolidation, live agent messaging, & isolated Git worktree runs.]
)

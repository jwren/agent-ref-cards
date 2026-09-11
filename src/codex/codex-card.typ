#import "../template.typ": *

#show: ref-doc.with(
  title: "OpenAI Codex Quick Reference Card",
  subtitle: "OpenAI Codex CLI • Commands, Keybindings, Customizations & Workflows",
  font-size: 7.6pt,
  raw-size: 7.0pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.62cm, bottom: 0.62cm),
  leading: 0.37em,
  spacing: 0.31em,
)

#grid(
  columns: (1.05fr, 0.95fr),
  gutter: 7pt,
  [
    #card(title: "Slash Commands", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (1.25fr, 3.25fr),
        inset: (x: 2.8pt, top: 3.4pt, bottom: 3.0pt),
        headers: ([*Command*], [*Workflow & Description*]),
        [`/init`], [Analyzes repository and generates starter `AGENTS.md` context file.],
        [`/compact`], [Summarizes conversation history to preserve key context and prune tokens.],
        [`/plan`], [Enables planning mode to formulate, refine, and review design before execution.],
        [`/review`], [Runs automated code review on unstaged/staged git diffs or PRs.],
        [`/model`], [Switches reasoning model (`o3`, `o3-mini`, `o1`, `gpt-4.5`) and effort.],
        [`/<skill-name>`], [Directly invokes and executes a specialized project or global agent skill.]
      )
    ]

    #v(4.2pt)

    #card(title: "Keybindings", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (1.30fr, 2.70fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Shortcut*], [*Action & Terminal View*]),
        [#kbd("Tab", size: 6.8pt) / #kbd("Shift+Tab", size: 6.8pt)], [*Autocomplete / Focus*: Complete file paths, commands, or cycle focus.],
        [#kbd("Shift+Enter", size: 6.8pt) / #kbd("Ctrl+J", size: 6.8pt)], [*Newline*: Insert multiline line break in prompt box without submitting.],
        [#kbd("Ctrl+C", size: 6.8pt)], [*Interrupt*: Stop model streaming response or abort active tool execution.],
        [#kbd("Ctrl+D", size: 6.8pt)], [*Exit Session*: Terminate and exit interactive session from empty prompt.],
        [#kbd("!cmd", size: 6.8pt)], [*Shell Command*: Prefix with `!` to run bash shell commands directly.],
        [#kbd("@path", size: 6.8pt)], [*Path Picker*: Trigger interactive file and folder path autocomplete.],
        [#kbd("Esc", size: 6.8pt)], [*Dismiss / Cancel*: Cancel current input, dismiss overlays, or clear prompt.],
        [#kbd("↑", size: 6.8pt) / #kbd("↓", size: 6.8pt)], [*History Navigation*: Scroll through previous prompt history entries.],
        [#kbd("Ctrl+L", size: 6.8pt)], [*Clear Terminal*: Redraw screen and clear terminal viewport buffer.],
        [#kbd("Ctrl+R", size: 6.8pt)], [*Reverse Search*: Interactively search through previous prompt history.],
        [#kbd("Ctrl+O", size: 6.8pt)], [*Verbose Mode*: Toggle detailed tool execution traces and debug logs.],
        [#kbd("Ctrl+U", size: 6.8pt)], [*Erase Line*: Clear all characters to the left of the active cursor.],
        [#kbd("Ctrl+K", size: 6.8pt)], [*Kill to End*: Delete all characters from active cursor to line end.]
      )
    ]

    #v(4.2pt)

    #card(title: "Approvals & Sandboxing Engine", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (1.15fr, 2.85fr),
        inset: (x: 2.8pt, top: 3.0pt, bottom: 2.6pt),
        headers: ([*Approval Mode*], [*Behavior & Approval Gates*]),
        [`always`], [Requires explicit user confirmation for every file write and tool call.],
        [`on-request`], [Prompts for user review on state-modifying bash commands and file edits.],
        [`never` / `full-auto`], [Executes terminal commands and tool calls automatically without prompts.],
        [`isolated-sandbox`], [Enforces restricted OS kernel container sandbox (Landlock/seccomp).]
      )
      #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Sandboxes*: Landlock (Linux), sandbox-exec (macOS), AppContainer (Win).]
    ]
  ],
  [
    #card(title: "Context Mentions (`@` Mentions)", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (1.10fr, 2.90fr),
        inset: (x: 2.8pt, top: 3.0pt, bottom: 2.6pt),
        headers: ([*Mention*], [*Injected Context & Modality*]),
        [`@file` / `@path`], [Attaches targeted source file contents or folder directory trees.],
        [`@conversation`], [References transcripts and session message turns by ID or name.],
        [`@rules`], [Attaches project-scoped (`AGENTS.md`) or global behavioral instruction rules.],
        [`@rules:<name>`], [Explicitly targets and injects a specific rule file by name.],
        [`@git` / `@diff`], [Injects uncommitted working changes, git diffs, or commit history.],
        [`@terminal`], [Pulls active terminal buffer logs or command execution history.],
        [`@problems`], [Feeds compiler diagnostics, lint errors, and language server alerts.],
        [`@mcp`], [References tools, live resources, and prompt schemas from connected MCP servers.]
      )
    ]

    #v(3.8pt)

    #card(title: "Customization Discovery Paths & Precedence", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (0.90fr, 1.45fr, 1.45fr),
        inset: (x: 2.8pt, top: 2.7pt, bottom: 2.4pt),
        headers: ([*Customization*], [*Workspace Path (High Pri)*], [*Global Path (Fallback)*]),
        [*Rules*], [`AGENTS.md`, `.codex/rules/*.md`], [`~/.codex/AGENTS.md`, `~/.codex/rules/`],
        [*Skills*], [`.codex/skills/<name>/SKILL.md`], [`~/.codex/skills/`],
        [*Config*], [`.codex/config.toml`], [`~/.codex/config.toml`],
        [*Hooks*], [`.codex/hooks.json`], [`~/.codex/hooks.json`],
        [*MCP Config*], [`[mcp_servers.<name>]` in config], [`~/.codex/config.toml`],
        [*Local Config*], [`.codex/config.local.toml`], [---]
      )
      #note(top-spacing: 1.6pt, size: 6.8pt)[*Precedence*: CLI Flags $succ$ Local (`config.local.toml`) $succ$ Workspace $succ$ Global. Rules walk CWD-to-root.]
    ]

    #v(3.8pt)

    #card(title: "Rules (`AGENTS.md` & `rules/`)", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #text(7.2pt)[Persistent architecture context (`AGENTS.md`) and path-gated rules (`.codex/rules/*.md`):]
      #v(1.8pt)
      #codeblock("# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style Guidelines
- Follow PEP 8 standards; enforce explicit type annotations.")
    ]

    #v(3.8pt)

    #card(title: "Skills", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #text(7.2pt)[On-demand procedural workflows in `.codex/skills/<name>/SKILL.md`:]
      #v(1.8pt)
      #codeblock("---
name: code-review
description: Systematic PR diff analysis and lint inspection workflow
---
# Instructions ...")
    ]

    #v(3.8pt)

    #card(title: "Hooks", title-size: 8.8pt, inset: (x: 3.4pt, top: 3.0pt, bottom: 3.0pt))[
      #ref-table(
        columns: (0.95fr, 0.95fr, 1.80fr),
        inset: (x: 2.8pt, top: 2.7pt, bottom: 2.4pt),
        headers: ([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `Bash`)], [Gate tool calls (`allow`, `deny`, `ask`, validator exit code).],
        [`PostToolUse`], [Tool regex (`*`, `Bash`)], [Post-tool execution cleanup, lint auto-fixes, diagnostics.],
        [`PreInvocation`], [Flat array], [Inject instructions or context prompts before model turn.],
        [`PostInvocation`], [Flat array], [Inspect model outputs, audit tokens, and telemetry.],
        [`Stop`], [Flat array], [Block termination if background tasks are running.]
      )
    ]
  ]
)

#v(4.2pt)

#card(title: "Memory & Workspace Architecture", title-size: 8.8pt, inset: (x: 3.6pt, top: 3.0pt, bottom: 3.0pt))[
  #ref-table(
    columns: (1.00fr, 1.55fr, 2.30fr),
    inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
    headers: ([*Architecture Item*], [*Storage Location*], [*Purpose & Lifecycle Role*]),
    [*`AGENTS.md`*], [`<project-root>/AGENTS.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Project Memory*], [`~/.codex/projects/<id>/memory/`], [Persistent cross-session learned project patterns, codebase indexing, and architectural context.],
    [*User Config*], [`~/.codex/config.toml`], [Global user preferences, API keys, default models, and MCP tool servers.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.codex/sessions/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Config*], [`.codex/config.local.toml`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #note(top-spacing: 1.8pt, size: 6.8pt, fill: luma(80))[*Storage & Cache Paths*: Global Config: `~/.codex/` • Project Config: `<project>/.codex/` • Sessions: `~/.codex/sessions/`]
]

#set page(
  paper: "us-letter",
  margin: (x: 0.42cm, top: 0.35cm, bottom: 0.35cm)
)
#set text(
  font: ("Roboto", "Helvetica Neue", "Arial"),
  size: 5.15pt
)
#set par(justify: true, leading: 0.28em)

#let brand-color = black
#let header-fill = luma(242)
#let border-color = luma(180)

#let tag-cli = box(fill: luma(235), stroke: 0.3pt + luma(180), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(20), "cli"))
#let tag-ide = box(fill: luma(235), stroke: 0.3pt + luma(180), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(20), "ide"))
#let tag-all = box(fill: luma(242), stroke: 0.3pt + luma(190), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, fill: luma(60), "all"))

#let kbd(k) = box(
  fill: luma(248),
  stroke: 0.4pt + luma(140),
  inset: (x: 1.6pt, y: 0.7pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: 4.4pt, weight: "bold", k)
)

#let codeblock(c) = box(
  fill: luma(247),
  stroke: 0.3pt + luma(190),
  inset: (x: 2.5pt, y: 1.4pt),
  radius: 1.5pt,
  width: 100%,
  text(size: 4.2pt, font: ("Roboto Mono", "Menlo", "Courier"), c)
)

#align(center)[
  #text(9.2pt, weight: "bold", fill: brand-color)[OpenAI Codex Quick Reference Sheet] \
  #v(0.1pt)
  #text(4.9pt, fill: luma(90))[OpenAI Codex CLI • August 2026]
]

#v(0.8pt)

#grid(
  columns: (1.03fr, 0.97fr),
  gutter: 4pt,
  [
    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Slash Commands]
      #v(0.3pt)
      #table(
        columns: (0.95fr, 0.75fr, 2.7fr),
        inset: (x: 1.9pt, y: 0.72pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Command*], [*Aliases*], [*Official Description & Workflow*]),
        [`/init`], [---], [Analyzes repository and generates starter `AGENTS.md` context file.],
        [`/help`], [`?`], [Opens interactive help panel showing commands, shortcuts, and active modes.],
        [`/clear`], [`/new`], [Clears conversation history and resets active context memory.],
        [`/compact`], [---], [Summarizes conversation history to preserve key context and reduce token usage.],
        [`/plan`], [---], [Enables planning mode to formulate, refine, and review design before execution.],
        [`/review`], [---], [Initiates automated code review on unstaged/staged git diffs or PRs.],
        [`/model`], [---], [Switches active model (`o3`, `o3-mini`, `o1`, `gpt-4.5`, `gpt-4o`) and effort.],
        [`/mode`], [---], [Adjusts execution autonomy (`suggest`, `auto-edit`, `full-auto`).],
        [`/permissions`], [`/approvals`], [Manages fine-grained tool approval policies (`always`, `on-request`, `never`).],
        [`/mcp`], [---], [Lists, registers, authenticates, and manages connected MCP server tools.],
        [`/diff`], [---], [Opens interactive diff viewer to inspect agent edits and file modifications.],
        [`/context`], [---], [Visualizes context window usage, loaded memory items, and token breakdown.],
        [`/cost`], [`/usage`], [Displays session token consumption metrics and estimated API cost breakdown.],
        [`/doctor`], [---], [Runs environment, Python, Node, and network diagnostics for troubleshooting.],
        [`/feedback`], [---], [Submits bug reports with session diagnostic context directly to OpenAI.],
        [`/resume`], [---], [Lists and resumes previous conversation sessions by ID or timestamp.],
        [`/fork`], [`/branch`], [Branches current conversation thread into a new parallel session.],
        [`/rewind`], [`/undo`], [Rolls back conversation history and file changes to a previous message.],
        [`/tasks`], [---], [Displays active background processes, subagents, and command logs.],
        [`/status`], [---], [Displays current CLI environment status, active model, and loaded rules.],
        [`/login`], [---], [Authenticates CLI with OpenAI API key or platform account credentials.],
        [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
        [`/exit`], [`/quit`], [Exits and terminates the active interactive Codex CLI session.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[CLI Flags & Terminal Modalities]
      #v(0.3pt)
      #table(
        columns: (1.1fr, 2.05fr),
        inset: (x: 2.0pt, y: 0.95pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Flag / Key*], [*Operation & Modality*]),
        [`codex`], [Launch interactive TUI session in current working directory.],
        [`codex exec "prompt"`], [Execute single headless command with tools and exit (`codex -p`).],
        [`codex -c / --continue`], [Resume most recent conversation session from workspace cache.],
        [`codex --model <id>`], [Force specific model backend for invocation (e.g. `o3-mini`).],
        [`codex -c key=val`], [Override TOML configuration settings dynamically (`--config`).],
        [`codex -a <mode>`], [Set approval policy (`always`, `on-request`, `never`).],
        [`codex --sandbox <mode>`], [Set sandbox isolation level (`container`, `isolated`, `none`).],
        [`codex --oss`], [Route requests to local model providers (Ollama, LM Studio, vLLM).],
        [`codex --full-auto` / `--yolo`], [Bypass interactive confirmations and sandbox constraints.],
        [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
        [`@path`], [Type `@` to trigger file and directory path autocomplete suggestions.],
        [#kbd("Tab") / #kbd("Shift") + #kbd("Tab")], [*Autocomplete / Focus*: Complete paths/commands or cycle focus.],
        [#kbd("Shift") + #kbd("Enter") / #kbd("Ctrl") + #kbd("J")], [Insert multiline newline in prompt without submitting.],
        [#kbd("Ctrl") + #kbd("C")], [Interrupt active model streaming response or running tool process.],
        [#kbd("Ctrl") + #kbd("D")], [Exit interactive session from empty prompt box.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Approvals & Sandboxing Engine]
      #v(0.3pt)
      #table(
        columns: (1.05fr, 2.35fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Approval Mode*], [*Behavior & Approval Gates*]),
        [`always`], [Requires explicit user confirmation for every file write, bash command, and tool call.],
        [`on-request`], [Prompts for user review on state-modifying bash commands, file edits, and tools.],
        [`never` / `full-auto`], [Executes terminal commands and tool calls automatically without confirmation.],
        [`isolated-sandbox`], [Enforces restricted OS kernel container sandbox (Landlock/seccomp, sandbox-exec).]
      )
      #v(0.2pt)
      #text(4.4pt)[
        *Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Sandboxes*: Landlock/seccomp (Linux), sandbox-exec (macOS), AppContainer (Win).
      ]
    ]
  ],
  [
    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Context Mentions (`@` Mentions)]
      #v(0.3pt)
      #table(
        columns: (1.05fr, 0.42fr, 2.45fr),
        inset: (x: 2.0pt, y: 0.95pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Mention*], [*Scope*], [*Injected Context & Modality*]),
        [`@file` / `@path`], tag-all, [Attaches targeted source file content or folder directory trees.],
        [`@git` / `@diff`], tag-ide, [Injects uncommitted working changes, git diffs, or commit history.],
        [`@terminal`], tag-ide, [Pulls active terminal buffer logs or command execution history.],
        [`@problems`], tag-ide, [Feeds compiler diagnostics, lint errors, and language server alerts.],
        [`@mcp`], tag-ide, [References tools, resources, and prompt schemas from connected MCP servers.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Customization Discovery Paths & Precedence]
      #v(0.3pt)
      #table(
        columns: (0.9fr, 1.35fr, 1.35fr),
        inset: (x: 2.0pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Customization*], [*Workspace Path (High Pri)*], [*Global Path (Fallback)*]),
        [*Rules*], [`AGENTS.md`, `.codex/rules/*.md`], [`~/.codex/AGENTS.md`, `rules/`],
        [*Skills*], [`.codex/skills/<name>/SKILL.md`], [`~/.codex/skills/`],
        [*Config*], [`.codex/config.toml`], [`~/.codex/config.toml`],
        [*MCP Config*], [`[mcp_servers.<name>]` in config], [`~/.codex/config.toml`],
        [*Plugins*], [`.codex/plugins/<name>/`], [`~/.codex/plugins/`],
        [*JSON Configs*], [`.codex/settings.json`], [`~/.codex/settings.json`]
      )
      #v(0.3pt)
      #text(4.5pt)[
        *Precedence*: CLI Flags $succ$ Workspace (`.codex/config.toml`) $succ$ Global (`~/.codex/config.toml`) $succ$ Defaults. (`AGENTS.md` walks up CWD-to-root).
      ]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Rules (`AGENTS.md`)]
      #v(0.3pt)
      #text(4.6pt)[Persistent architecture context, style conventions, and build instructions loaded automatically on startup.]
      #v(0.3pt)
      #codeblock("# Build & Test Commands
- pytest tests/: Run unit and integration tests
- flake8 src/: Run lint checks and code style audit
# Code Style & Guidelines
- Follow PEP 8 standards and enforce explicit type annotations.
- Never hardcode API keys or secret credentials in source files.")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Subdirectory $succ$ Workspace (`AGENTS.md`, `.codex/rules/`) $succ$ Global `~/.codex/` • Deduplicated.]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Skills]
      #v(0.3pt)
      #text(4.6pt)[On-demand specialized procedural workflows; auto-discovered or triggered via `/<skill-name>`.]
      #v(0.3pt)
      #grid(
        columns: (1.22fr, 0.88fr),
        gutter: 2.5pt,
        [
          #codeblock("skill-name/
├── SKILL.md (spec)
├── scripts/ (tools, optional)
├── references/ (docs, optional)
├── examples/ (samples, optional)
└── resources/ (data, optional)")
        ],
        [
          #codeblock("---
name: technical-doc
description: Write docs
---
# Instructions
Follow style guide...")
        ]
      )
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.codex/skills/`) $succ$ Global (`~/.codex/skills/`) $succ$ Built-in Defaults.]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Hooks]
      #v(0.3pt)
      #text(4.6pt)[Deterministic lifecycle event triggers to intercept tool executions, validate safety, or run linters.]
      #v(0.3pt)
      #table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `Bash`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, validator script exit codes).],
        [`PostToolUse`], [Tool regex (`*`, `Bash`)], [Post-tool execution cleanup, lint auto-fixes, and test validation diagnostics.],
        [`PreInvocation`], [N/A (flat array)], [Inject transient instructions or context prompts before model turn.],
        [`PostInvocation`], [N/A (flat array)], [Inspect model outputs, audit token consumption, and response telemetry.],
        [`Stop`], [N/A (flat array)], [Block agent exit if background processes or unverified tests remain.]
      )
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.codex/hooks.json`) $succ$ Global (`~/.codex/hooks.json`).]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[MCP (Model Context Protocol)]
      #v(0.3pt)
      #text(4.6pt)[Connects external tool servers, enterprise APIs, and live resources via JSON-RPC.]
      #v(0.3pt)
      #codeblock("[mcp_servers.sqlite]\ncommand = \"uvx\"\nargs = [\"mcp-server-sqlite\", \"--db-path\", \"app.db\"]")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.codex/config.toml`) $succ$ Global (`~/.codex/config.toml`).]
    ]
  ]
)

#v(2.2pt)

#block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
  #text(6.0pt, weight: "bold", fill: brand-color)[Memory & Workspace Architecture]
  #v(0.3pt)
  #table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    inset: (x: 2.5pt, y: 1.05pt),
    stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
    fill: (x, y) => if y == 0 { header-fill } else { none },
    table.header([*Architecture Item*], [*Storage Location*], [*Purpose & Lifecycle Role*]),
    [*`AGENTS.md`*], [`<project-root>/AGENTS.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Project Memory*], [`~/.codex/projects/<id>/memory/`], [Persistent cross-session learned project patterns, codebase indexing, and architectural context.],
    [*User Config*], [`~/.codex/config.toml`], [Global user preferences, API keys, default models, and MCP tool servers.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.codex/sessions/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Config*], [`.codex/config.local.toml`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #v(0.3pt)
  #text(4.6pt, fill: luma(80))[
    *Storage & Cache Paths*: Global Config: `~/.codex/` • Project Config: `<project>/.codex/` • Sessions: `~/.codex/sessions/`
  ]
]

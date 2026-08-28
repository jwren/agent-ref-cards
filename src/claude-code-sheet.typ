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
  #text(9.2pt, weight: "bold", fill: brand-color)[Anthropic Claude Code Quick Reference Sheet] \
  #v(0.1pt)
  #text(4.9pt, fill: luma(90))[Anthropic Claude Code • August 2026]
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
        [`/init`], [---], [Analyzes project and creates starter `CLAUDE.md` context file.],
        [`/help`], [`?`], [Opens interactive help panel showing commands, shortcuts, and active modes.],
        [`/clear`], [---], [Clears conversation history and resets active context memory.],
        [`/compact`], [---], [Summarizes conversation history to preserve key context and reduce token usage.],
        [`/plan`], [---], [Enables planning mode to formulate, refine, and review design before execution.],
        [`/review`], [---], [Initiates automated code review on uncommitted local git changes or PRs.],
        [`/config`], [`/settings`], [Opens interactive settings overlay for model, permissions, and tool preferences.],
        [`/model`], [---], [Switches active model (`claude-3-7-sonnet`, `claude-3-5-sonnet`, `claude-opus-4`).],
        [`/effort`], [---], [Adjusts reasoning effort and extended thinking depth for complex tasks.],
        [`/fast`], [---], [Toggles fast mode for direct tool execution without multi-turn planning.],
        [`/permissions`], [---], [Manages fine-grained tool authorization rules (`allow`, `ask`, `deny`).],
        [`/mcp`], [---], [Lists, registers, authenticates, and manages connected MCP server tools.],
        [`/cost`], [---], [Displays session token consumption metrics and estimated API cost breakdown.],
        [`/context`], [---], [Visualizes context window usage, loaded memory items, and token breakdown.],
        [`/doctor`], [---], [Runs environment, Node, and network diagnostics to troubleshoot installation.],
        [`/bug`], [---], [Submits bug reports with session diagnostic context directly to Anthropic.],
        [`/resume`], [---], [Lists and resumes previous conversation sessions by ID or timestamp.],
        [`/fork`], [---], [Branches current conversation thread into a new parallel session.],
        [`/rewind`], [---], [Rolls back conversation history and file changes to a previous message.],
        [`/tasks`], [---], [Displays active background processes, subagents, and command logs.],
        [`/memory`], [---], [Inspects and refines persistent project rules and user memories.],
        [`/status`], [---], [Displays current CLI environment status, active model, and loaded rules.],
        [`/vim`], [---], [Toggles Vim-style modal navigation and editing inside prompt box.],
        [`/login`], [---], [Authenticates CLI with Anthropic API or Claude subscription account.],
        [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
        [`/exit`], [`/quit`], [Exits and terminates the active interactive Claude Code session.]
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
        [`claude`], [Launch interactive TUI session in current working directory.],
        [`claude -p "prompt"`], [Execute single headless command with tools and exit (`--print`).],
        [`claude -c / --continue`], [Resume most recent conversation session from workspace cache.],
        [`claude --model <id>`], [Force specific Claude model backend for invocation (e.g. `claude-3-7-sonnet`).],
        [`claude --add-dir <path>`], [Add external directories or packages into active context.],
        [`claude --verbose`], [Enable detailed debugging logs and tool execution traces.],
        [`claude --output-format json`], [Format headless output as structured JSON.],
        [`claude --allowedTools <t>`], [Grant immediate permission rules for specified tools.],
        [`claude --disallowedTools <t>`], [Explicitly block execution of specified tools.],
        [`claude --dangerously-skip-permissions`], [Bypass interactive confirmation prompts (CI/headless).],
        [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
        [`@path`], [Type `@` to trigger file path and folder autocomplete suggestions.],
        [#kbd("Tab") / #kbd("Shift") + #kbd("Tab")], [*Autocomplete / Focus*: Complete paths/commands or cycle focus.],
        [#kbd("Shift") + #kbd("Enter") / #kbd("Ctrl") + #kbd("J")], [Insert multiline newline in prompt without submitting.],
        [#kbd("Ctrl") + #kbd("C")], [Interrupt active model streaming response or running tool process.],
        [#kbd("Ctrl") + #kbd("D")], [Exit interactive session from empty prompt box.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Permissions & Security Engine]
      #v(0.3pt)
      #table(
        columns: (1.05fr, 2.35fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Permission Level*], [*Behavior & Approval Gates*]),
        [`Allow`], [Auto-approves tool execution without confirmation prompts.],
        [`Ask`], [Prompts user for interactive review on state-modifying bash commands and tools.],
        [`Deny`], [Hard-blocks tool calls immediately and prevents agent execution.],
        [`--dangerously-skip`], [Bypasses all interactive approval gates for headless automation.]
      )
      #v(0.2pt)
      #text(4.4pt)[
        *Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Matchers*: `Bash(cmd)`, `FileRead(path)`, `FileEdit(path)`, `GlobTool`, `GrepTool`, `MCP(server)`.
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
        [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `rules/`],
        [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
        [*Custom Prompts*], [`.claude/commands/`], [`~/.claude/commands/`],
        [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
        [*MCP Config*], [`.claude/mcp.json`, `settings.json`], [`~/.claude/mcp.json`],
        [*Plugins*], [`.claude/plugins/<name>/`], [`~/.claude/plugins/`],
        [*JSON Configs*], [`.claude/settings.local.json`], [`~/.claude/settings.json`]
      )
      #v(0.3pt)
      #text(4.5pt)[
        *Precedence*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project (`.claude/`) $succ$ User (`~/.claude/`) $succ$ Defaults. (`CLAUDE.md` concatenates root-to-CWD).
      ]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Rules (`CLAUDE.md`)]
      #v(0.3pt)
      #text(4.6pt)[Persistent architecture context, style conventions, and build instructions loaded automatically on startup.]
      #v(0.3pt)
      #codeblock("# Build & Test Commands
- npm run build: Compile TypeScript source
- npm test: Run Jest test suite with coverage
# Code Style & Guidelines
- Use TypeScript strict mode and explicit return types.
- Never commit secrets, API keys, or raw .env files.")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Subdir $succ$ Project Root (`CLAUDE.md`, `.claude/rules/`) $succ$ Global `~/.claude/` • Concatenated root-to-CWD.]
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
      #text(4.4pt)[*Precedence*: Project (`.claude/skills/`) $succ$ Global (`~/.claude/skills/`) $succ$ Built-in Defaults.]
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
      #text(4.4pt)[*Precedence*: Local (`settings.local.json`) $succ$ Project (`.claude/settings.json`) $succ$ User (`~/.claude/settings.json`).]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[MCP (Model Context Protocol)]
      #v(0.3pt)
      #text(4.6pt)[Connects external tool servers, enterprise APIs, and live resources via JSON-RPC.]
      #v(0.3pt)
      #codeblock("{\n  \"mcpServers\": {\n    \"github\": {\n      \"command\": \"npx\",\n      \"args\": [\"-y\", \"@modelcontextprotocol/server-github\"]\n    }\n  }\n}")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Project (`.claude/mcp.json`) $succ$ User (`~/.claude/mcp.json`).]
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
    [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
    [*Project Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned project patterns, codebase indexing, and architectural context.],
    [*User Memory*], [`~/.claude/memory/`], [Global user preferences, workflow habits, and stylistic constraints across all local repositories.],
    [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context window fills up.],
    [*Session Transcripts*], [`~/.claude/history/`], [Full chronological JSONL record of conversation steps, tool calls, model outputs, and cost metrics.],
    [*Local Settings*], [`.claude/settings.local.json`], [Uncommitted machine-specific tool permissions, model overrides, and local paths.]
  )
  #v(0.3pt)
  #text(4.6pt, fill: luma(80))[
    *Storage & Cache Paths*: Global Config: `~/.claude/` • Project Config: `<project>/.claude/` • History: `~/.claude/history/`
  ]
]

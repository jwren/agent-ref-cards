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

#let badge-running = box(fill: luma(235), stroke: 0.4pt + luma(120), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(10), "running"))
#let badge-done = box(fill: luma(244), stroke: 0.3pt + luma(170), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(40), "done"))
#let badge-error = box(fill: luma(225), stroke: 0.5pt + luma(90), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(10), "error"))
#let badge-killed = box(fill: luma(238), stroke: 0.3pt + luma(160), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.2pt, weight: "bold", fill: luma(50), "killed"))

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
  #text(9.2pt, weight: "bold", fill: brand-color)[Google Antigravity Quick Reference Sheet] \
  #v(0.1pt)
  #text(4.9pt, fill: luma(90))[Google Antigravity 2.0 • August 2026]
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
        columns: (0.98fr, 0.78fr, 0.36fr, 2.68fr),
        inset: (x: 1.9pt, y: 0.72pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Command*], [*Aliases*], [*Scope*], [*Official Description & Workflow*]),
        [`/goal`], [---], tag-all, [Runs the agent until the specified goal is fully achieved.],
        [`/schedule`], [---], tag-all, [Sets up a recurring instruction or a one-time timer.],
        [`/grill-me`], [---], tag-all, [Aligns on a plan through an interactive interview to resolve design decisions.],
        [`/learn`], [---], tag-all, [Analyzes user corrections or workflows and persists them as reusable skills.],
        [`/owl`], [---], tag-all, [Deep reasoning, strategic planning, multiple perspectives & verification.],
        [`/add-dir`], [---], tag-cli, [Adds an external directory path to the active workspace context.],
        [`/agents`], [---], tag-cli, [Opens the Agent Manager to monitor or switch background subagents.],
        [`/artifact`], [---], tag-cli, [Opens the interactive Artifact Review panel.],
        [`/btw <q>`], [---], tag-cli, [Asks a side question in the background without interrupting conversation.],
        [`/clear`], [`/new`], tag-cli, [Clears the terminal screen and resets active conversation contexts.],
        [`/config`], [`/settings`], tag-cli, [Opens interactive settings overlay for workspace behavior, editor, permissions.],
        [`/context`], [---], tag-cli, [Opens the context token usage and window visualization panel.],
        [`/copy`], [---], tag-cli, [Copies the last agent response to the system clipboard.],
        [`/credits`], [`/usage`, `/quota`], tag-cli, [Displays model quotas and AI credit usage.],
        [`/diff`], [---], tag-cli, [Opens interactive diff viewer to inspect turns, file changes, and commits.],
        [`/exit`], [`/quit`], tag-cli, [Terminates the active CLI session.],
        [`/fast`], [---], tag-cli, [Executes tasks directly (bypasses planning); ideal for simple, quick requests.],
        [`/fork`], [`/branch`], tag-cli, [Clones current conversation thread into a new parallel session.],
        [`/help`], [---], tag-cli, [Opens the help panel showing commands and shortcuts in the CLI.],
        [`/hooks`], [---], tag-cli, [Inspects and browses active lifecycle script hooks in the session.],
        [`/keybindings`], [---], tag-cli, [Opens interactive keyboard shortcut editor.],
        [`/mcp`], [---], tag-cli, [Opens the Model Context Protocol (MCP) server manager.],
        [`/model`], [---], tag-cli, [Selects active reasoning model backend (persists across sessions).],
        [`/permissions`], [---], tag-cli, [Manages fine-grained read/write authorization rules for tools and paths.],
        [`/planning`], [---], tag-cli, [Enables multi-turn plan generation mode for complex tasks.],
        [`/resume`], [`/switch`], tag-cli, [Opens conversation picker overlay to select and load previous threads.],
        [`/rewind`], [`/undo`], tag-cli, [Rolls back conversation history to a previous message.],
        [`/skills`], [---], tag-cli, [Lists all available project-scoped and global agent skills.],
        [`/statusline`], [---], tag-cli, [Toggles or configures the real-time CLI diagnostic status line.],
        [`/tasks`], [---], tag-cli, [Displays currently running background shell tasks and logs.],
        [`/voice`], [`/record`], tag-cli, [Dictates a prompt using your microphone.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[CLI Flags & Interaction Modalities]
      #v(0.3pt)
      #table(
        columns: (1fr, 2.15fr),
        inset: (x: 2.0pt, y: 0.95pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Flag / Key*], [*Operation & Modality*]),
        [`agy`], [Launch interactive Antigravity CLI session in current directory.],
        [`agy -p "prompt"`], [Execute single headless command with agent tools and exit.],
        [`agy -c / --continue`], [Resume target conversation from local workspace cache.],
        [`agy --agent <name>`], [Run specific customized agent or subagent workflow.],
        [`agy --model <name>`], [Specify active LLM backend for session (e.g. Gemini Flash).],
        [`agy --sandbox`], [Enforce isolated OS-level kernel sandbox mode for execution.],
        [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
        [`@path`], [Type `@` to trigger file path autocomplete suggestions.],
        [#kbd("Tab") / #kbd("Shift") + #kbd("Tab")], [*Autocomplete / Focus*: Accept suggestion or cycle focus.],
        [#kbd("⌘") + #kbd("→") / #kbd("Ctrl") + #kbd("→")], [Accept code prediction word-by-word.],
        [#kbd("⌘") + #kbd("I") / #kbd("Ctrl") + #kbd("I")], [*Inline Command*: Refactor or generate code in-place.],
        [#kbd("⌘") + #kbd("L") / #kbd("Ctrl") + #kbd("L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
        [#kbd("Esc")], [Interrupt active streaming response or clear prompt box.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Subagent Lifecycle States & Panel Navigation]
      #v(0.3pt)
      #table(
        columns: (0.85fr, 2.45fr),
        inset: (x: 2.0pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Status*], [*State Definition & Behavior*]),
        [#badge-running], [Active: Executing model turns, invoking tools, or running bash commands.],
        [#badge-done], [Completed: Task objective achieved, final response returned to parent.],
        [#badge-error], [Terminal Failure: Unrecoverable exception, tool crash, or loop limit reached.],
        [#badge-killed], [Terminated: Aborted early by user interaction (#kbd("K")) or parent signal.]
      )
      #v(0.4pt)
      #text(5.5pt, weight: "bold", fill: brand-color)[Agents Panel Keybindings (`/agents`)]
      #v(0.2pt)
      #table(
        columns: (0.9fr, 2.4fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Keybinding*], [*Action in Subagents Panel*]),
        [#kbd("↑") / #kbd("↓")], [Navigate up and down between parallel subagent sessions.],
        [#kbd("Enter")], [Expand selected subagent to view live stdout/stderr and tool call stream.],
        [#kbd("A") / #kbd("D")], [Inline Tool Authorization: *Approve* (#kbd("A")) or *Deny* (#kbd("D")) pending tool call.],
        [#kbd("K")], [Instantly kill the active or selected subagent session process.]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[IDE]
      #v(0.3pt)
      #table(
        columns: (1.15fr, 1.85fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Shortcut (macOS / Windows)*], [*Action & Workspace View*]),
        [#kbd("⌘") + #kbd("Shift") + #kbd("P") / #kbd("Ctrl") + #kbd("Shift") + #kbd("P")], [*Command Palette*: Search commands, settings, & actions.],
        [#kbd("⌘") + #kbd("P") / #kbd("Ctrl") + #kbd("P")], [*Quick Open*: Search and jump to files by name.],
        [#kbd("⌘") + #kbd("L") / #kbd("Ctrl") + #kbd("L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
        [#kbd("⌘") + #kbd("Shift") + #kbd("L") / #kbd("Ctrl") + #kbd("Shift") + #kbd("L")], [*New Chat*: Clear and start a fresh conversation session.],
        [#kbd("⌘") + #kbd("I") / #kbd("Ctrl") + #kbd("I")], [*Inline Agent*: Refactor or generate code in-place.],
        [#kbd("⌘") + #kbd("Shift") + #kbd("E") / #kbd("Ctrl") + #kbd("Shift") + #kbd("E")], [*Explorer*: Project files, workspace tree, & outline.],
        [#kbd("⌘") + #kbd("Shift") + #kbd("F") / #kbd("Ctrl") + #kbd("Shift") + #kbd("F")], [*Code Search*: Global text & regex workspace search.],
        [#kbd("⌘") + #kbd("Shift") + #kbd("G") / #kbd("Ctrl") + #kbd("Shift") + #kbd("G")], [*Source Control*: Git status, diffs, stage, & commit.],
        [#kbd("⌘") + #kbd("Shift") + #kbd("X") / #kbd("Ctrl") + #kbd("Shift") + #kbd("X")], [*Extensions*: Manage IDE extensions & language packs.],
        [#kbd("⌘") + #kbd("J") / #kbd("Ctrl") + #kbd("J")], [*Panel*: Toggle bottom panel (Terminal, Output, Problems).]
      )
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Security Policies & Execution Modes]
      #v(0.3pt)
      #table(
        columns: (1.05fr, 2.35fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Execution Policy*], [*Behavior & Approval Gates*]),
        [`always-proceed`], [Executes terminal commands & tool calls automatically without confirmation prompts.],
        [`request-review`], [Prompts for user review on state-modifying bash commands, tool calls, and scripts.],
        [`strict`], [Requires explicit user confirmation for every file read/write, bash command, and tool call.],
        [`proceed-in-sandbox`], [Auto-executes commands within a restricted OS kernel sandbox container.]
      )
      #v(0.2pt)
      #text(4.4pt)[
        *Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Scopes*: Workspace root, Non-workspace files (`ask`), Network (`allow`/`deny`).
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
        [`@conversation`], tag-all, [References transcripts from previous chat sessions by ID/name.],
        [`@rules`], tag-all, [Explicitly attaches project-scoped or global behavioral instruction rules.],
        [`@git` / `@diff`], tag-ide, [Injects uncommitted working changes, branch status, or commit history.],
        [`@terminal`], tag-ide, [Pulls active terminal buffer logs or command execution history.],
        [`@problems`], tag-ide, [Feeds current compiler, lint errors, and diagnostic messages.],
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
        [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`], [`~/.gemini/config/rules/`],
        [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
        [*Custom Agents*], [`.agents/agents/<name>/agent.md`], [`~/.gemini/config/agents/`],
        [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
        [*MCP Config*], [`.agents/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
        [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`],
        [*JSON Configs*], [`.agents/skills.json`, `plugins.json`], [`~/.gemini/config/skills.json`]
      )
      #v(0.3pt)
      #text(4.5pt)[
        *Precedence*: Workspace CWD-to-root $succ$ Workspace JSON $succ$ Global `~/.gemini/config/` $succ$ Built-in Defaults.
      ]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Rules]
      #v(0.3pt)
      #text(4.6pt)[Persistent instructions, style constraints, and behavioral policies loaded automatically across sessions.]
      #v(0.3pt)
      #codeblock("# Code Style & Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Keep functions modular and use descriptive variable names.
- Never hardcode secrets or credentials in source files.")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Subdirectory $succ$ Workspace (`.agents/rules/`, `GEMINI.md`) $succ$ Global `~/.gemini/config/rules/` • Deduplicated.]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Skills]
      #v(0.3pt)
      #text(4.6pt)[On-demand specialized procedural capabilities; auto-discovered or triggered via `/<skill-name>`.]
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
      #text(4.4pt)[*Precedence*: Workspace (`.agents/skills/`) $succ$ Declared (`skills.json`) $succ$ Global (`~/.gemini/config/skills/`) $succ$ Built-in Defaults.]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Custom Agents]
      #v(0.3pt)
      #text(4.6pt)[Specialized subagents tailored for domain workflows, distinct system prompts, and tool permissions.]
      #v(0.3pt)
      #codeblock("---
name: code-auditor
description: Specialized static analysis & security auditor
tools: [run_command, view_file, grep_search]
model: flash
---
You are an expert security review subagent. Focus on finding vulnerabilities...")
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.agents/agents/`) $succ$ Global (`~/.gemini/config/agents/`).]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[Hooks]
      #v(0.3pt)
      #text(4.6pt)[Deterministic lifecycle event triggers to intercept tool executions, inject context, or enforce quality gates.]
      #v(0.3pt)
      #table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        inset: (x: 2.0pt, y: 0.85pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `run_.*`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
        [`PostToolUse`], [Tool regex (`*`, `run_.*`)], [Post-tool execution cleanup, lint checks, and auto-formatting diagnostics.],
        [`PreInvocation`], [N/A (flat array)], [Inject transient instructions or steps before model call (`injectSteps`).],
        [`PostInvocation`], [N/A (flat array)], [Inspect model outputs; control loop (`force_continue` or `terminate`).],
        [`Stop`], [N/A (flat array)], [Block agent termination if background tasks or tests are pending (`continue`).]
      )
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.agents/hooks.json`) $succ$ Global (`~/.gemini/config/hooks.json`).]
    ]

    #v(1.8pt)

    #block(stroke: border-color, inset: 2.6pt, radius: 2pt, width: 100%)[
      #text(6.0pt, weight: "bold", fill: brand-color)[MCP (Model Context Protocol)]
      #v(0.3pt)
      #text(4.6pt)[Connects external tool servers, live resources, and prompt schemas via JSON-RPC.]
      #v(0.3pt)
      #grid(
        columns: (1.2fr, 0.8fr),
        gutter: 2.5pt,
        [
          #codeblock("{\n  \"mcpServers\": {\n    \"sqlite\": {\n      \"command\": \"uvx\",\n      \"args\": [\"mcp-server-sqlite\", \"--db-path\", \"app.db\"]\n    }\n  }\n}")
        ],
        [
          #text(4.4pt)[
            *Tool Types*: \
            • *Eager*: Directly registered as native tools (`mcp_<srv>_<tool>`). \
            • *Lazy*: Dynamic on-demand schema loaded via `call_mcp_tool`.
          ]
        ]
      )
      #v(0.2pt)
      #text(4.4pt)[*Precedence*: Workspace (`.agents/mcp_config.json`) $succ$ Global (`~/.gemini/config/mcp_config.json`).]
    ]
  ]
)

#v(2.2pt)

#block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
  #text(6.0pt, weight: "bold", fill: brand-color)[Workflow Artifacts]
  #v(0.3pt)
  #table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    inset: (x: 2.5pt, y: 1.05pt),
    stroke: (x, y) => if y == 0 { (bottom: 0.7pt + brand-color) } else { (bottom: 0.2pt + border-color) },
    fill: (x, y) => if y == 0 { header-fill } else { none },
    table.header([*Artifact Item*], [*Storage Location*], [*Purpose & Lifecycle Role*]),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component modifications, open questions, and test plans; approved before code edits.],
    [*Walkthrough & Diffs*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes made, test outputs, and visual diffs.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Automated animated WebP recordings of browser subagent sessions and visual UI flows.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repository snapshots, established idioms, architectural patterns, and known gotchas.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Full chronological JSONL record (`transcript.jsonl`) of conversation steps, tool calls, and model outputs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Temporary test scripts, dry-run data, and scratchpads generated during tasks.]
  )
  #v(0.3pt)
  #text(4.6pt, fill: luma(80))[
    *`<appData>` Base Paths*: CLI: `~/.gemini/antigravity-cli/` • IDE: `~/.gemini/antigravity-ide/` • App 2.0: `~/.gemini/antigravity/`
  ]
]

#import "../template.typ": *

#show: ref-doc.with(
  title: "Google Antigravity Quick Reference Card",
  subtitle: "Google Antigravity 2.0 • August 2026",
  font-size: 6.2pt,
  margin: (x: 0.38cm, top: 0.26cm, bottom: 0.26cm),
  leading: 0.32em,
  spacing: 0.28em,
)

#grid(
  columns: (1.03fr, 0.97fr),
  gutter: 4pt,
  [
    #card(title: "Slash Commands")[
      #ref-table(
        columns: (1.22fr, 0.32fr, 3.26fr),
        headers: ([*Command*], [*Scope*], [*Official Description & Workflow*]),
        [`/goal`], tag-all, [Runs the agent until the specified goal is fully achieved.],
        [`/schedule`], tag-all, [Sets up a recurring instruction or a one-time timer.],
        [`/grill-me`], tag-all, [Aligns on a plan through an interactive interview to resolve design decisions.],
        [`/learn`], tag-all, [Analyzes user corrections or workflows and persists them as reusable skills.],
        [`/owl`], tag-all, [Deep reasoning, strategic planning, multiple perspectives & verification.],
        [`/add-dir`], tag-cli, [Adds an external directory path to the active workspace context.],
        [`/agents`], tag-cli, [Opens the Agent Manager to monitor or switch background subagents.],
        [`/artifact`], tag-cli, [Opens the interactive Artifact Review panel.],
        [`/btw <q>`], tag-cli, [Asks a side question in the background without interrupting conversation.],
        [`/clear`, `/new`], tag-cli, [Clears the terminal screen and resets active conversation contexts.],
        [`/config`, `/settings`], tag-cli, [Opens interactive settings overlay for workspace behavior, editor, permissions.],
        [`/context`], tag-cli, [Opens the context token usage and window visualization panel.],
        [`/copy`], tag-cli, [Copies the last agent response to the system clipboard.],
        [`/credits`, `/usage`, `/quota`], tag-cli, [Displays model quotas and AI credit usage.],
        [`/diff`], tag-cli, [Opens interactive diff viewer to inspect turns, file changes, and commits.],
        [`/exit`, `/quit`], tag-cli, [Terminates the active CLI session.],
        [`/fast`], tag-cli, [Executes tasks directly (bypasses planning); ideal for simple, quick requests.],
        [`/fork`, `/branch`], tag-cli, [Clones current conversation thread into a new parallel session.],
        [`/help`], tag-cli, [Opens the help panel showing commands and shortcuts in the CLI.],
        [`/hooks`], tag-cli, [Inspects and browses active lifecycle script hooks in the session.],
        [`/keybindings`], tag-cli, [Opens interactive keyboard shortcut editor.],
        [`/mcp`], tag-cli, [Opens the Model Context Protocol (MCP) server manager.],
        [`/model`], tag-cli, [Selects active reasoning model backend (persists across sessions).],
        [`/permissions`], tag-cli, [Manages fine-grained read/write authorization rules for tools and paths.],
        [`/planning`], tag-cli, [Enables multi-turn plan generation mode for complex tasks.],
        [`/resume`, `/switch`], tag-cli, [Opens conversation picker overlay to select and load previous threads.],
        [`/rewind`, `/undo`], tag-cli, [Rolls back conversation history to a previous message.],
        [`/skills`], tag-cli, [Lists all available project-scoped and global agent skills.],
        [`/statusline`], tag-cli, [Toggles or configures the real-time CLI diagnostic status line.],
        [`/tasks`], tag-cli, [Displays currently running background shell tasks and logs.],
        [`/voice`, `/record`], tag-cli, [Dictates a prompt using your microphone.]
      )
    ]

    #v(1.0pt)

    #card(title: "CLI Flags & Interaction Modalities")[
      #ref-table(
        columns: (1.05fr, 2.1fr),
        headers: ([*Flag / Key*], [*Operation & Modality*]),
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

    #v(1.0pt)

    #card(title: "CLI Subagent Lifecycle States & Panel Navigation")[
      #ref-table(
        columns: (0.85fr, 2.45fr),
        headers: ([*Status*], [*State Definition & Behavior*]),
        badge-running, [Active: Executing model turns, invoking tools, or running bash commands.],
        badge-done, [Completed: Task objective achieved, final response returned to parent.],
        badge-error, [Terminal Failure: Unrecoverable exception, tool crash, or loop limit reached.],
        badge-killed, [Terminated: Aborted early by user interaction (#kbd("K")) or parent signal.]
      )
      #subhead("Agents Panel Keybindings (`/agents`)")
      #ref-table(
        columns: (0.9fr, 2.4fr),
        headers: ([*Keybinding*], [*Action in Subagents Panel*]),
        [#kbd("↑") / #kbd("↓")], [Navigate up and down between parallel subagent sessions.],
        [#kbd("Enter")], [Expand selected subagent to view live stdout/stderr and tool call stream.],
        [#kbd("A") / #kbd("D")], [Inline Tool Authorization: *Approve* (#kbd("A")) or *Deny* (#kbd("D")) pending tool call.],
        [#kbd("K")], [Instantly kill the active or selected subagent session process.]
      )
    ]

    #v(1.0pt)

    #card(title: "IDE Shortcuts")[
      #ref-table(
        columns: (1.15fr, 1.85fr),
        headers: ([*Shortcut (macOS / Windows)*], [*Action & Workspace View*]),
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

    #v(1.0pt)

    #card(title: "Security Policies & Execution Modes")[
      #ref-table(
        columns: (1.05fr, 2.35fr),
        headers: ([*Execution Policy*], [*Behavior & Approval Gates*]),
        [`always-proceed`], [Executes terminal commands & tool calls automatically without confirmation prompts.],
        [`request-review`], [Prompts for user review on state-modifying bash commands, tool calls, and scripts.],
        [`strict`], [Requires explicit user confirmation for every file read/write, bash command, and tool call.],
        [`proceed-in-sandbox`], [Auto-executes commands within a restricted OS kernel sandbox container.]
      )
      #note[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` • *Scopes*: Workspace root, Non-workspace files (`ask`), Network (`allow`/`deny`).]
    ]
  ],
  [
    #card(title: "Context Mentions (`@` Mentions)")[
      #ref-table(
        columns: (1.05fr, 0.42fr, 2.45fr),
        headers: ([*Mention*], [*Scope*], [*Injected Context & Modality*]),
        [`@file` / `@path`], tag-all, [Attaches targeted source file content or folder directory trees.],
        [`@conversation`], tag-all, [References transcripts from previous chat sessions by ID/name.],
        [`@rules`], tag-all, [Explicitly attaches project-scoped or global behavioral instruction rules.],
        [`@git` / `@diff`], tag-ide, [Injects uncommitted working changes, branch status, or commit history.],
        [`@terminal`], tag-ide, [Pulls active terminal buffer logs or command execution history.],
        [`@problems`], tag-ide, [Feeds current compiler, lint errors, and diagnostic messages.],
        [`@mcp`], tag-ide, [References tools, resources, and prompt schemas from connected MCP servers.]
      )
    ]

    #v(1.0pt)

    #card(title: "Customization Discovery Paths & Precedence")[
      #ref-table(
        columns: (0.9fr, 1.35fr, 1.35fr),
        headers: ([*Customization*], [*Workspace Path (High Pri)*], [*Global Path (Fallback)*]),
        [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`], [`~/.gemini/config/rules/`],
        [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
        [*Custom Agents*], [`.agents/agents/<name>/agent.md`], [`~/.gemini/config/agents/`],
        [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
        [*MCP Config*], [`.agents/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
        [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`],
        [*JSON Configs*], [`.agents/skills.json`, `plugins.json`], [`~/.gemini/config/skills.json`]
      )
      #note(top-spacing: 0.4pt, size: 5.4pt)[*Precedence*: Workspace CWD-to-root $succ$ Workspace JSON $succ$ Global `~/.gemini/config/` $succ$ Built-in Defaults.]
    ]

    #v(1.0pt)

    #card(title: "Rules")[
      #text(5.5pt)[Persistent instructions, style constraints, and behavioral policies loaded automatically across sessions.]
      #v(0.4pt)
      #codeblock("# Code Style & Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Keep functions modular and use descriptive variable names.
- Never hardcode secrets or credentials in source files.")
      #note(top-spacing: 0.4pt)[*Precedence*: Subdirectory $succ$ Workspace (`.agents/rules/`, `GEMINI.md`) $succ$ Global `~/.gemini/config/rules/` • Deduplicated.]
    ]

    #v(1.0pt)

    #card(title: "Skills")[
      #text(5.5pt)[On-demand specialized procedural capabilities; auto-discovered or triggered via `/<skill-name>`.]
      #v(0.4pt)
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
      #note(top-spacing: 0.4pt)[*Precedence*: Workspace (`.agents/skills/`) $succ$ Declared (`skills.json`) $succ$ Global (`~/.gemini/config/skills/`) $succ$ Built-in Defaults.]
    ]

    #v(1.0pt)

    #card(title: "Custom Agents")[
      #text(5.5pt)[Specialized subagents tailored for domain workflows, distinct system prompts, and tool permissions.]
      #v(0.4pt)
      #codeblock("---
name: code-auditor
description: Specialized static analysis & security auditor
tools: [run_command, view_file, grep_search]
model: flash
---
You are an expert security review subagent. Focus on finding vulnerabilities...")
      #note(top-spacing: 0.4pt)[*Precedence*: Workspace (`.agents/agents/`) $succ$ Global (`~/.gemini/config/agents/`).]
    ]

    #v(1.0pt)

    #card(title: "Hooks")[
      #text(5.5pt)[Deterministic lifecycle event triggers to intercept tool executions, inject context, or enforce quality gates.]
      #v(0.4pt)
      #ref-table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        headers: ([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `run_.*`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
        [`PostToolUse`], [Tool regex (`*`, `run_.*`)], [Post-tool execution cleanup, lint checks, and auto-formatting diagnostics.],
        [`PreInvocation`], [N/A (flat array)], [Inject transient instructions or steps before model call (`injectSteps`).],
        [`PostInvocation`], [N/A (flat array)], [Inspect model outputs; control loop (`force_continue` or `terminate`).],
        [`Stop`], [N/A (flat array)], [Block agent termination if background tasks or tests are pending (`continue`).]
      )
      #note(top-spacing: 0.4pt)[*Precedence*: Workspace (`.agents/hooks.json`) $succ$ Global (`~/.gemini/config/hooks.json`).]
    ]

    #v(1.0pt)

    #card(title: "MCP (Model Context Protocol)")[
      #text(5.5pt)[Connects external tool servers, live resources, and prompt schemas via JSON-RPC.]
      #v(0.4pt)
      #codeblock("{\n  \"mcpServers\": {\n    \"sqlite\": {\n      \"command\": \"uvx\",\n      \"args\": [\"mcp-server-sqlite\", \"--db-path\", \"app.db\"]\n    }\n  }\n}")
      #note(top-spacing: 0.4pt)[*Precedence*: Workspace (`.agents/mcp_config.json`) $succ$ Global (`~/.gemini/config/mcp_config.json`).]
    ]
  ]
)

#v(1.0pt)

#card(title: "Workflow Artifacts", inset: (x: 2.8pt, top: 2.0pt, bottom: 2.0pt))[
  #ref-table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    inset: (x: 2.5pt, top: 1.4pt, bottom: 1.2pt),
    headers: ([*Artifact Item*], [*Storage Location*], [*Purpose & Lifecycle Role*]),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component modifications, open questions, and test plans; approved before code edits.],
    [*Walkthrough & Diffs*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes made, test outputs, and visual diffs.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Automated animated WebP recordings of browser subagent sessions and visual UI flows.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repository snapshots, established idioms, architectural patterns, and known gotchas.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Full chronological JSONL record (`transcript.jsonl`) of conversation steps, tool calls, and model outputs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Temporary test scripts, dry-run data, and scratchpads generated during tasks.]
  )
  #note(top-spacing: 0.4pt, size: 5.5pt, fill: luma(80))[*`<appData>` Base Paths*: CLI: `~/.gemini/antigravity-cli/` • IDE: `~/.gemini/antigravity-ide/` • App 2.0: `~/.gemini/antigravity/`]
]

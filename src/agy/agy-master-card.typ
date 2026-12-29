// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(title: "Google Antigravity Reference Card", tool-key: "agy")

#two-col[
  #card("Slash Commands")[
    #ref-table(
      columns: (1.22fr, 0.32fr, 3.26fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`/goal`], tag-all, [Runs the agent autonomously until the specified goal is fully achieved.],
      [`/plan`], tag-all, [Explores codebase and drafts a reviewable implementation plan before editing.],
      [`/compact`], tag-all, [Summarizes conversation history into a checkpoint to free context space.],
      [`/schedule`], tag-all, [Sets up a recurring cron instruction or a one-time timer.],
      [`/automation`], tag-all, [Interactive guide to design and create scheduled background automations.],
      [`/browser`], tag-all, [Delegates web browsing, UI interaction, and visual checks to browser subagent.],
      [`/grill-me`], tag-all, [Aligns on a plan through an interactive interview to resolve design decisions.],
      [`/teamwork`], tag-all, [Coordinates a team of autonomous agents on large multi-part projects.],
      [`/swarm`], tag-all, [Launches a cooperative multi-agent swarm over a shared message board.],
      [`/run-workflow`], tag-all, [Runs a Python workflow script orchestrating parallel or staged agents.],
      [`/learn`], tag-all, [Analyzes user corrections or workflows and persists them as reusable skills.],
      [`/boost`], tag-all, [Multi-agent deep reasoning, strategic planning, and rigorous verification.],
      [`/plugin`], tag-all, [Installs, enables, disables, or creates plugins (hooks review `y`/`Y`; App/Web sync).],
      [`/theme`], tag-all, [Creates, imports, or switches custom themes & wallpapers (`themes/*.json`).],
      [`/<skill-name>`], tag-all, [Invokes a specialized project, global, or plugin agent skill on demand.],
      [`/add-dir`], tag-cli, [Adds an external directory path to the active workspace context.],
      [`/agents`], tag-cli, [Opens the Agent Manager to monitor or switch background subagents.],
      [`/artifact`], tag-cli, [Opens the interactive Artifact Review panel.],
      [`/btw <q>`], tag-cli, [Asks a side question in the background without interrupting conversation.],
      [`/changelog`], tag-cli, [Displays cached rolling release notes and version history.],
      [`/clear`, `/new`], tag-cli, [Clears the terminal screen and resets active conversation contexts.],
      [`/config`, `/settings`], tag-cli, [Opens settings overlay (`Terminal Title`, `Show Headless Sessions`, editor, permissions).],
      [`/context`], tag-cli, [Opens the context token usage and window visualization panel.],
      [`/copy`], tag-cli, [Copies the last agent response to the system clipboard.],
      [`/usage`, `/quota`, `/credits`], tag-cli, [Displays plan quotas (manual refresh `v2.41.1+`); `/credits` for personal Google One credits.],
      [`/detach`], tag-cli, [Detaches from active session while shared `agy server` continues running.],
      [`/diff`], tag-cli, [Opens interactive diff viewer for turns, file changes, and commits (local & `--remote-agent`).],
      [`/exit`, `/quit`], tag-cli, [Terminates the active CLI session.],
      [`/fast`], tag-cli, [Executes tasks directly (bypasses planning); ideal for simple, quick requests.],
      [`/feedback`], tag-cli, [Submits product feedback or bug diagnostics from the CLI session.],
      [`/fork`, `/branch`], tag-cli, [Clones current conversation thread into a new parallel session (App forks in UI).],
      [`/help`], tag-cli, [Opens the help panel showing commands and shortcuts in the CLI.],
      [`/hooks`], tag-cli, [Inspects and browses active lifecycle script hooks in the session.],
      [`/keybindings`], tag-cli, [Opens interactive keyboard shortcut editor.],
      [`/logout`], tag-cli, [Signs out of the active Antigravity account and clears session auth.],
      [`/mcp`], tag-cli, [Opens the Model Context Protocol (MCP) server manager.],
      [`/model`], tag-cli, [Selects Gemini model (Neon/Helium/Carbon/Hydrogen/Argon, Orchestrator) & subagent models.],
      [`/open`], tag-cli, [Opens target file, artifact, or workspace path in your editor.],
      [`/permissions`], tag-cli, [Manages fine-grained read/write authorization rules for tools and paths.],
      [`/planning`], tag-cli, [Enables multi-turn plan generation mode for complex tasks.],
      [`/projects`], tag-cli, [Lists & switches up to 10 recent/frequent projects (local & `--remote-agent`).],
      [`/rename`, `/title`], tag-cli, [Assigns a custom title to the active conversation thread.],
      [`/resume`, `/switch`], tag-cli, [Opens conversation picker overlay to select and load previous threads.],
      [`/rewind`, `/undo`], tag-cli, [Rolls back conversation history to a previous message (local & `--remote-agent`).],
      [`/skills`], tag-cli, [Lists all available project-scoped and global agent skills.],
      [`/statusline`], tag-cli, [Toggles/configures CLI status line JSON (`model.id`, `model.quota_bucket`, `vcs`).],
      [`/tasks`], tag-cli, [Displays currently running background shell tasks and logs.],
      [`/upgrade`], tag-cli, [Opens consumer plan upgrade options for locked models or quota limits.],
      [`/voice`, `/record`], tag-cli, [Dictates a prompt using your microphone (`F5`; `agy mic-serve` over SSH).]
    )
  ]


  #card("CLI Flags & Interaction Modalities")[
    #ref-table(
      columns: (1.05fr, 2.1fr),
      headers: ("Flag / Key", "Operation & Modality"),
      [`agy`], [Launch interactive Antigravity CLI session in current directory.],
      [`agy agentview`], [Open full-screen split view of conversations (`Alt+[`; `--needs-you`).],
      [`agy server <cmd>`], [Manage shared local CLI server (`start|status|stop|restart|run`; `--server`/`--no-server`).],
      [`agy --hub`], [Serve embedded Web UI on local port (`--hub-port`, default `4400`).],
      [`agy remote-control`], [Host Remote Control daemon (`--remote-agent`; paired hosts in App sidebar).],
      [`agy mic-serve`], [Forward local workstation microphone over SSH for voice dictation (`F5`).],
      [`agy -p "prompt"`], [Execute single headless print command and exit (pair with `--add-dir`).],
      [`agy -c / --continue`], [Resume target conversation from local workspace cache.],
      [`agy --agent <name>`], [Run specific customized agent or subagent workflow.],
      [`agy --model <name>`], [Specify active model (Gemini Neon, Helium, Carbon, Hydrogen, Argon, or Orchestrator).],
      [`agy --sandbox`], [Enforce isolated OS-level kernel sandbox mode for execution.],
      [`agy --dangerously-skip-permissions`], [Bypass interactive approval prompts for automated/trusted environments.],
      [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
      [`@path`], [Type `@` to trigger file path autocomplete suggestions.],
      [#keys("Tab", "Shift+Tab")], [*Autocomplete / Focus*: Accept suggestion or cycle focus.],
      [#keys("Shift+Enter", "Ctrl+J")], [*Newline*: Insert multiline line break without submitting prompt.],
      [#keys("Ctrl+G", "F5")], [*External Editor / Voice*: Edit draft in `$EDITOR` (`Ctrl+G`); dictate (`F5`).],
      [#kbd("Ctrl+D Ctrl+D")], [*Exit CLI*: Terminate the active interactive CLI session.],
      [#keys("⌘+→", "Ctrl+→")], [Accept code prediction word-by-word.],
      [#keys("⌘+I", "Ctrl+I")], [*Inline Command*: Refactor or generate code in-place.],
      [#keys("⌘+L", "Ctrl+L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
      [#kbd("Esc")], [Interrupt active streaming response or clear prompt box.]
    )
  ]


  #card("CLI Subagent Lifecycle States & Panel Navigation")[
    #ref-table(
      columns: (0.85fr, 2.45fr),
      headers: ("Status", "State Definition & Behavior"),
      badge-running, [Active: Executing model turns, invoking tools, or running bash commands.],
      badge-done, [Completed: Task objective achieved, final response returned to parent.],
      badge-error, [Terminal Failure: Unrecoverable exception, tool crash, or loop limit reached.],
      badge-killed, [Terminated: Aborted early by user interaction (#kbd("K")) or parent signal.]
    )
    #subhead([Agents Panel Keybindings (`/agents`)])
    #ref-table(
      columns: (0.9fr, 2.4fr),
      headers: ("Keybinding", "Action in Subagents Panel"),
      [#keys("↑", "↓")], [Navigate up and down between parallel subagent sessions.],
      [#kbd("Enter")], [Expand selected subagent to view live stdout/stderr and tool call stream.],
      [#keys("A", "D")], [Inline Tool Authorization: *Approve* (#kbd("A")) or *Deny* (#kbd("D")) pending tool call.],
      [#kbd("K")], [Instantly kill the active or selected subagent session process.]
    )
  ]


  #card("IDE Shortcuts")[
    #ref-table(
      columns: (1.15fr, 1.85fr),
      headers: ("Shortcut (macOS / Windows)", "Action & Workspace View"),
      [#keys("⌘+Shift+P", "Ctrl+Shift+P")], [*Command Palette*: Search commands, settings, & actions.],
      [#keys("⌘+P", "Ctrl+P")], [*Quick Open*: Search and jump to files by name.],
      [#keys("⌘+L", "Ctrl+L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
      [#keys("⌘+Shift+L", "Ctrl+Shift+L")], [*New Chat*: Clear and start a fresh conversation session.],
      [#keys("⌘+I", "Ctrl+I")], [*Inline Agent*: Refactor or generate code in-place.],
      [#keys("⌘+Shift+E", "Ctrl+Shift+E")], [*Explorer*: Project files, workspace tree, & outline.],
      [#keys("⌘+Shift+F", "Ctrl+Shift+F")], [*Code Search*: Global text & regex workspace search.],
      [#keys("⌘+Shift+G", "Ctrl+Shift+G")], [*Source Control*: Git status, diffs, stage, & commit.],
      [#keys("⌘+Shift+X", "Ctrl+Shift+X")], [*Extensions*: Manage IDE extensions & language packs.],
      [#keys("⌘+J", "Ctrl+J")], [*Panel*: Toggle bottom panel (Terminal, Output, Problems).]
    )
  ]


  #card("Security Policies & Execution Modes")[
    #ref-table(
      columns: (1.05fr, 2.35fr),
      headers: ("Execution Policy", "Behavior & Approval Gates"),
      [`always-proceed`], [Executes terminal commands & tool calls automatically without confirmation prompts.],
      [`request-review`], [Prompts for user review on state-modifying bash commands, tool calls, and scripts.],
      [`strict`], [Requires explicit user confirmation for every file read/write, bash command, and tool call.],
      [`proceed-in-sandbox`], [Auto-executes commands within a restricted OS kernel sandbox container.]
    )
    #note[*Precedence*: `Deny` $succ$ `Ask` $succ$ `Allow` (strict `ask`) • *Trust*: Restricted Mode blocks untrusted repo MCP/hooks • *Auto*: Read-only MCP auto-approved.]
  ]
][
  #card([Context Mentions (`@` Mentions)])[
    #ref-table(
      columns: (1.05fr, 0.42fr, 2.45fr),
      headers: ("Mention", "Scope", "Injected Context & Modality"),
      [`@file` / `@path`], tag-all, [Attaches targeted source file content or folder directory trees.],
      [`@conversation`], tag-all, [References transcripts from previous chat sessions by ID/name.],
      [`@rules`], tag-all, [Explicitly attaches project-scoped or global behavioral instruction rules.],
      [`@rules:<name>`], tag-all, [Targets and injects a specific named rule file into context.],
      [`@git` / `@diff`], tag-ide, [Injects uncommitted working changes, branch status, or commit history.],
      [`@terminal`], tag-ide, [Pulls active terminal buffer logs or command execution history.],
      [`@problems`], tag-ide, [Feeds current compiler, lint errors, and diagnostic messages.],
      [`@mcp`], tag-ide, [References tools, resources, and prompt schemas from connected MCP servers.]
    )
  ]


  #card("Customization Discovery Paths & Precedence")[
    #ref-table(
      columns: (0.9fr, 1.35fr, 1.35fr),
      headers: ("Customization", "Workspace / Plugin Path", "Global Path (Fallback)"),
      [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`, `AGENTS.md`], [`~/.gemini/config/rules/`],
      [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
      [*Custom Agents*], [`.agents/agents/<name>.md` (or `/agent.md`)], [`~/.gemini/config/agents/`],
      [*Sidecars*], [`plugins/<name>/sidecars/<id>/`], [`~/.gemini/config/sidecars/`],
      [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
      [*MCP Config*], [`plugins/<name>/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
      [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`],
      [*JSON Configs*], [`.agents/skills.json`, `plugins.json`], [`~/.gemini/config/skills.json`],
      [*Themes*], [`plugins/<name>/themes/*.json`], [`~/.gemini/antigravity-cli/themes/`]
    )
    #note[*Precedence*: Workspace (CWD $succ$ Repo Root) $succ$ Workspace JSON $succ$ Global `~/.gemini/config/` $succ$ Built-in $succ$ Global JSON.]
  ]


  #card("Rules")[
    #text(5.5pt)[Persistent instructions, style constraints, and behavioral policies loaded automatically across sessions.]
    #v(0.4pt)
    #codeblock("# Code Style & Quality Rules
- Always run static analysis and unit tests before completing tasks.
- Keep functions modular and use descriptive variable names.
- Never hardcode secrets or credentials in source files.")
    #note[*Precedence*: Subdirectory $succ$ Workspace (`.agents/rules/`, `GEMINI.md`) $succ$ Global `~/.gemini/config/rules/` • Deduplicated.]
  ]


  #card("Skills")[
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
    #note[*Precedence*: Workspace (`.agents/skills/`) $succ$ Declared (`skills.json`) $succ$ Global (`~/.gemini/config/skills/`) $succ$ Built-in Defaults.]
  ]


  #card("Custom Agents")[
    #text(5.5pt)[Specialized subagents tailored for domain workflows, distinct system prompts, and tool permissions.]
    #v(0.4pt)
    #codeblock("---
name: code-auditor
description: Specialized static analysis & security auditor
tools: [run_command, read_file, grep_search]
model: flash
---
You are an expert security review subagent. Focus on finding vulnerabilities...")
    #note[*Precedence*: Workspace (`.agents/agents/`) $succ$ Global (`~/.gemini/config/agents/`).]
  ]


  #card("Hooks")[
    #text(5.5pt)[Deterministic lifecycle event triggers to intercept tool executions, inject context, or enforce quality gates.]
    #v(0.4pt)
    #ref-table(
      columns: (0.85fr, 0.95fr, 1.7fr),
      headers: ("Event", "Matcher Target", "Purpose & Control Contract"),
      [`SessionStart`], [N/A (flat array)], [Inject startup context or welcome instructions once on new session (`injectSteps`).],
      [`PreToolUse`], [Tool regex (`*`, `run_.*`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
      [`PostToolUse`], [Tool regex (`*`, `run_.*`)], [Post-tool cleanup, lint diagnostics, or redact via `overwriteResult`.],
      [`PreInvocation`], [N/A (flat array)], [Inject steps (`injectSteps`) or block turn (`terminationBehavior: "terminate"`).],
      [`PostInvocation`], [N/A (flat array)], [Inspect model outputs; control loop (`force_continue` or `terminate`).],
      [`Stop`], [N/A (flat array)], [Block termination if tasks/tests remain (`decision: "continue"`).]
    )
    #note[*Precedence*: Workspace (`.agents/hooks.json`) $succ$ Global (`~/.gemini/config/hooks.json`) • Agent Plugins 1.1.0 `hooks.json` (`UserPromptSubmit`) • *SDK*: `InspectHook`, `DecideHook`, `TransformHook`.]
  ]


  #card("MCP (Model Context Protocol)")[
    #text(5.5pt)[Connects external tool servers, live resources, and prompt schemas via JSON-RPC.]
    #v(0.4pt)
    #codeblock("{\n  \"mcpServers\": {\n    \"sqlite\": {\n      \"command\": \"uvx\",\n      \"args\": [\"mcp-server-sqlite\", \"--db-path\", \"app.db\"]\n    }\n  }\n}")
    #note[*Locations*: Global (`~/.gemini/config/mcp_config.json`) & Plugin (`plugins/<name>/mcp_config.json`) • Stdio & Streamable HTTP.]
  ]
]


#card("Workflow Artifacts", inset: (x: 2.8pt, top: 2.0pt, bottom: 2.0pt))[
  #ref-table(
    columns: (0.9fr, 1.5fr, 2.2fr),
    headers: ("Artifact Item", "Storage Location", "Purpose & Lifecycle Role"),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component modifications, open questions, and test plans; approved before code edits.],
    [*Walkthrough & Diffs*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes made, test outputs, and visual diffs.],
    [*Browser Recordings*], [`<appData>/brain/<id>/*.webp`], [Automated animated WebP recordings of browser subagent sessions and visual UI flows.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repository snapshots, established idioms, architectural patterns, and known gotchas.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Full chronological JSONL record (`transcript.jsonl`) of conversation steps, tool calls, and model outputs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Temporary test scripts, dry-run data, and scratchpads generated during tasks.]
  )
  #note(fill: luma(80))[*`<appData>` Base Paths*: CLI: `~/.gemini/antigravity-cli/` • IDE: `~/.gemini/antigravity-ide/` • App 2.0: `~/.gemini/antigravity/`]
]

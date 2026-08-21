#set page(
  paper: "us-letter",
  margin: (x: 0.55cm, top: 0.55cm, bottom: 0.55cm)
)
#set text(
  font: ("Helvetica Neue", "Arial", "Times New Roman"),
  size: 5.9pt
)
#set par(justify: true, leading: 0.32em)

#let brand-color = black
#let header-fill = luma(242)
#let border-color = luma(180)
#let tag-cli = box(fill: luma(235), stroke: 0.3pt + luma(180), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.6pt, weight: "bold", fill: luma(20), "cli"))
#let tag-ide = box(fill: luma(235), stroke: 0.3pt + luma(180), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.6pt, weight: "bold", fill: luma(20), "ide"))
#let tag-all = box(fill: luma(242), stroke: 0.3pt + luma(190), inset: (x: 2pt, y: 0.6pt), radius: 1.5pt, baseline: 0%, text(size: 4.6pt, fill: luma(60), "all"))
#let kbd(k) = box(
  fill: luma(248),
  stroke: 0.4pt + luma(140),
  inset: (x: 1.6pt, y: 0.8pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: 4.9pt, weight: "bold", k)
)

#align(center)[
  #text(10pt, weight: "bold", fill: brand-color)[Google Antigravity Quick Reference Sheet] \
  #v(0.2pt)
  #text(5.6pt, fill: luma(90))[Google Antigravity 2.0 • August 2026]
]

#v(1pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 4.5pt,
  [
    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Slash Commands]
      #v(0.6pt)
      #table(
        columns: (0.95fr, 0.85fr, 0.4fr, 2.6fr),
        inset: (x: 1.8pt, y: 0.95pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Command*], [*Aliases*], [*Scope*], [*Official Description & Workflow*]),
        [`/goal`], [---], tag-all, [Runs the agent until the specified goal is fully achieved.],
        [`/schedule`], [---], tag-all, [Sets up a recurring instruction or a one-time timer.],
        [`/grill-me`], [---], tag-all, [Aligns on a plan through an interactive interview to resolve design decisions.],
        [`/learn`], [---], tag-all, [Analyzes user corrections or workflows and persists them as reusable skills.],
        [`/fast`], [---], tag-all, [Executes tasks directly; ideal for simple, quick requests.],
        [`/planning`], [---], tag-all, [Enables the agent to create a plan before execution; best for complex tasks.],
        [`/clear`], [`/new`, `/reset`], tag-all, [Clears the current conversation and starts a fresh session.],
        [`/help`], [`?`], tag-all, [Opens the help panel showing all available commands and shortcuts.],
        [`/skills`], [---], tag-all, [Lists all available project-scoped and global agent skills.],
        [`/agents`], [---], tag-all, [Opens the Agent Manager to monitor or switch background subagents.],
        [`/tasks`], [---], tag-all, [Displays currently running background tasks.],
        [`/hooks`], [---], tag-all, [Inspects and browses active lifecycle script hooks in the session.],
        [`/add-dir`], [---], tag-cli, [Adds an external directory path to the active workspace context.],
        [`/config`], [`/settings`], tag-all, [Opens interactive settings overlay for workspace behavior, editor, permissions.],
        [`/fork`], [`/branch`], tag-cli, [Creates a duplicate, parallel session from current point to test approaches.],
        [`/rewind`], [`/undo`], tag-cli, [Rolls back conversation history to a previous stable state.],
        [`/resume`], [`-c`, `/switch`], tag-cli, [Lists and allows you to resume previous conversation logs from cache.],
        [`/permissions`], [---], tag-cli, [Manages fine-grained read/write authorization rules for tools and paths.],
        [`/statusline`], [---], tag-cli, [Toggles or configures the real-time CLI diagnostic status line.],
        [`/keybindings`], [---], tag-cli, [Allows you to view or configure custom keyboard shortcuts.],
        [`/usage`], [---], tag-cli, [Displays model quotas and AI credit usage.],
        [`/exit`], [`/quit`], tag-cli, [Terminates the active CLI session.]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[CLI Flags & Interaction Modalities]
      #v(0.6pt)
      #table(
        columns: (1fr, 2.2fr),
        inset: (x: 1.8pt, y: 0.95pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Flag / Key*], [*Operation & Modality*]),
        [`agy`], [Launch interactive Antigravity CLI session in current directory.],
        [`agy -p "prompt"`], [Execute single headless command with agent tools and exit.],
        [`agy -c / --continue`], [Resume target conversation from local workspace cache.],
        [`agy --agent <name>`], [Run specific customized agent or subagent workflow.],
        [`agy --model <name>`], [Specify active LLM backend for session.],
        [`agy --sandbox`], [Enforce isolated OS-level kernel sandbox mode for execution.],
        [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
        [`@path`], [Type `@` to trigger file path autocomplete suggestions.],
        [#kbd("Tab")], [*Autocomplete*: Accept next-intent prediction or jump.],
        [#kbd("⌘") + #kbd("→") / #kbd("Ctrl") + #kbd("→")], [Accept code prediction word-by-word.],
        [#kbd("⌘") + #kbd("I") / #kbd("Ctrl") + #kbd("I")], [*Inline Command*: Refactor or generate code in-place.],
        [#kbd("⌘") + #kbd("L") / #kbd("Ctrl") + #kbd("L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
        [#kbd("Esc")], [Interrupt active streaming response or clear prompt box.]
      )
    ]
  ],
  [
    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Context Mentions (`@` Mentions)]
      #v(0.6pt)
      #table(
        columns: (1.1fr, 0.45fr, 2.45fr),
        inset: (x: 1.8pt, y: 1pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Mention*], [*Scope*], [*Injected Context & Modality*]),
        [`@file` / `@path`], tag-all, [Attaches targeted source file content or folder directory trees.],
        [`@conversation`], tag-all, [References transcripts from previous chat sessions by ID/name.],
        [`@rules` / `@skills`], tag-all, [Explicitly activates or pins customization instructions/skills.],
        [`@git` / `@diff`], tag-ide, [Injects uncommitted working changes, branch status, or commit history.],
        [`@terminal`], tag-ide, [Pulls active terminal buffer logs or command execution history.],
        [`@problems`], tag-ide, [Feeds current compiler, lint errors, and diagnostic messages.],
        [`@mcp`], tag-ide, [References tools, resources, and prompt schemas from connected MCP servers.]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Customization Discovery & Lifecycle Hooks]
      #v(0.6pt)
      #table(
        columns: (0.9fr, 1.35fr, 1.35fr),
        inset: (x: 1.8pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Customization*], [*Workspace Path (High Pri)*], [*Global Path (Fallback)*]),
        [*Rules*], [`.agents/rules/*.md`, `GEMINI.md`], [`~/.gemini/config/rules/`],
        [*Skills*], [`.agents/skills/<name>/SKILL.md`], [`~/.gemini/config/skills/`],
        [*Hooks*], [`.agents/hooks.json`], [`~/.gemini/config/hooks.json`],
        [*MCP Config*], [`.agents/mcp_config.json`], [`~/.gemini/config/mcp_config.json`],
        [*Plugins*], [`.agents/plugins/<name>/`], [`~/.gemini/config/plugins/`],
        [*JSON Configs*], [`.agents/skills.json`, `plugins.json`], [`~/.gemini/config/skills.json`]
      )
      #v(0.4pt)
      #text(5.0pt)[
        *Precedence Order*: Workspace CWD-to-root $succ$ Workspace JSON declarations $succ$ Global `~/.gemini/config/` $succ$ Built-in system defaults.
      ]
      #v(0.6pt)
      #text(6.0pt, weight: "bold", fill: brand-color)[Lifecycle Event Hooks (`hooks.json`)]
      #v(0.4pt)
      #table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        inset: (x: 1.8pt, y: 0.8pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `run_.*`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, `force_ask`, `overwrite`).],
        [`PostToolUse`], [Tool regex (`*`, `run_.*`)], [Post-tool execution cleanup, lint checks, and auto-formatting diagnostics.],
        [`PreInvocation`], [N/A (flat array)], [Inject transient instructions or steps before model call (`injectSteps`).],
        [`PostInvocation`], [N/A (flat array)], [Inspect model outputs; control loop (`force_continue` or `terminate`).],
        [`Stop`], [N/A (flat array)], [Block agent termination if background tasks or tests are pending (`continue`).]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[IDE Settings & Execution Policies]
      #v(0.6pt)
      #table(
        columns: (1fr, 2.3fr),
        inset: (x: 1.8pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Setting Area*], [*Configuration & Security Engine*]),
        [*Scope Architecture*], [*Global Settings* (Account, models, telemetry, browser allowlist) vs. *Project Settings* (Workspace overrides, file boundaries, sandbox mode). Access via #kbd("⌘") + #kbd(",") or sidebar gear.],
        [*Permissions Engine*], [Evaluates `action(target)`. Categories: `Allow` (auto-run), `Ask` (human prompt), `Deny` (hard block). Precedence: *Deny* $succ$ *Ask* $succ$ *Allow*.],
        [*Execution Policies*], [• *Request Review* (Default: prompt before shell commands) \ • *Always Proceed* (High autonomy; executes commands automatically) \ • *Strict Mode* (Ignores allowlist, requires reviews & strict browser list)],
        [*Terminal Sandbox*], [Isolated kernel rings (`enableTerminalSandbox`): macOS (`sandbox-exec`), Linux (`nsjail`), Windows (`AppContainer`).]
      )
    ]
  ]
)

#v(2pt)

#block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
  #text(6.5pt, weight: "bold", fill: brand-color)[Workflow Artifacts & Knowledge Architecture]
  #v(0.6pt)
  #table(
    columns: (1fr, 1.4fr, 2fr),
    inset: (x: 2.5pt, y: 1.1pt),
    stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
    fill: (x, y) => if y == 0 { header-fill } else { none },
    table.header([*Item*], [*Storage Location*], [*Purpose & Lifecycle Role*]),
    [*Plan Document*], [`<appData>/brain/<id>/implementation_plan.md`], [Design blueprint, component modifications, open questions, and test plans; approved before code edits.],
    [*Walkthrough*], [`<appData>/brain/<id>/walkthrough.md`], [Post-implementation report summarizing changes made, test outputs, and visual diffs.],
    [*Knowledge Items*], [`<appData>/knowledge/` (`metadata.json`)], [Curated repository snapshots, established idioms, architectural patterns, and known gotchas.],
    [*Transcripts*], [`<appData>/brain/<id>/.system_generated/logs/`], [Full chronological JSONL record (`transcript.jsonl`) of conversation steps, tool calls, and model outputs.],
    [*Scratch Files*], [`<appData>/brain/<id>/scratch/`], [Temporary test scripts, dry-run data, and scratchpads generated during tasks.]
  )
  #v(0.4pt)
  #text(4.9pt, fill: luma(80))[
    *`<appData>` Base Paths*: CLI: `~/.gemini/antigravity-cli/` • IDE: `~/.gemini/antigravity-ide/` • App 2.0: `~/.gemini/antigravity/`
  ]
]

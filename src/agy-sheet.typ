#set page(
  paper: "us-letter",
  margin: (x: 0.65cm, top: 0.65cm, bottom: 0.65cm)
)
#set text(
  font: ("Helvetica Neue", "Arial", "Times New Roman"),
  size: 6.5pt
)
#set par(justify: true, leading: 0.35em)

#let brand-color = black
#let header-fill = luma(242)
#let border-color = luma(180)
#let tag-cli = box(fill: luma(235), stroke: 0.3pt + luma(180), inset: (x: 2.5pt, y: 0.8pt), radius: 1.5pt, baseline: 0%, text(size: 5.2pt, weight: "bold", fill: luma(20), "cli"))
#let tag-all = box(fill: luma(242), stroke: 0.3pt + luma(190), inset: (x: 2.5pt, y: 0.8pt), radius: 1.5pt, baseline: 0%, text(size: 5.2pt, fill: luma(60), "all"))
#let kbd(k) = box(
  fill: luma(248),
  stroke: 0.4pt + luma(140),
  inset: (x: 2pt, y: 1pt),
  radius: 1.5pt,
  baseline: 0%,
  text(size: 5.5pt, weight: "bold", k)
)

#align(center)[
  #text(11pt, weight: "bold", fill: brand-color)[Google Antigravity Quick Reference Sheet] \
  #v(0.5pt)
  #text(6.2pt, fill: luma(90))[Google Antigravity 2.0 • August 2026]
]

#v(2pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 5.5pt,
  [
    #block(stroke: border-color, inset: 3.5pt, radius: 2.5pt, width: 100%)[
      #text(7.2pt, weight: "bold", fill: brand-color)[1. Slash Commands]
      #v(1pt)
      #table(
        columns: (0.95fr, 0.85fr, 0.45fr, 2.55fr),
        inset: (x: 2.2pt, y: 1.4pt),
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
        [`/config`], [`/settings`], tag-all, [Opens interactive settings overlay for workspace behavior, editor, permissions.],
        [`/fork`], [`/branch`], tag-cli, [Creates a duplicate, parallel session from current point to test approaches.],
        [`/rewind`], [`/undo`], tag-cli, [Rolls back conversation history to a previous stable state.],
        [`/resume`], [`/switch`], tag-cli, [Lists and allows you to resume previous conversation logs.],
        [`/permissions`], [---], tag-cli, [Manages fine-grained read/write authorization rules for tools and paths.],
        [`/statusline`], [---], tag-cli, [Toggles or configures the real-time CLI diagnostic status line.],
        [`/keybindings`], [---], tag-cli, [Allows you to view or configure custom keyboard shortcuts.],
        [`/usage`], [---], tag-cli, [Displays model quotas and AI credit usage.],
        [`/exit`], [`/quit`], tag-cli, [Terminates the active CLI session.]
      )
    ]
  ],
  [
    #block(stroke: border-color, inset: 3.5pt, radius: 2.5pt, width: 100%)[
      #text(7.2pt, weight: "bold", fill: brand-color)[2. Customization Discovery & Lifecycle Hooks]
      #v(1pt)
      #table(
        columns: (0.9fr, 1.35fr, 1.35fr),
        inset: (x: 2.2pt, y: 1.3pt),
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
      #v(1pt)
      #text(6.0pt)[
        *Precedence Order*: 1. Workspace CWD-to-root $succ$ 2. Workspace JSON declarations $succ$ 3. Global `~/.gemini/config/` $succ$ 4. Built-in system defaults.
      ]
      #v(1pt)
      #text(6.6pt, weight: "bold", fill: brand-color)[Lifecycle Event Hooks (`hooks.json`)]
      #v(0.8pt)
      #table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        inset: (x: 2.2pt, y: 1.2pt),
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

    #v(2.5pt)

    #block(stroke: border-color, inset: 3.5pt, radius: 2.5pt, width: 100%)[
      #text(7.2pt, weight: "bold", fill: brand-color)[3. CLI]
      #v(1pt)
      #table(
        columns: (1fr, 2fr),
        inset: (x: 2.2pt, y: 1.4pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Flag / Key*], [*Operation & Modality*]),
        [`agy`], [Launch interactive Antigravity CLI session in current directory.],
        [`agy -p "prompt"`], [Execute single headless command with agent tools and exit.],
        [`agy --agent <name>`], [Run specific customized agent or subagent workflow.],
        [`agy --model <name>`], [Specify active LLM backend for session.],
        [`!cmd`], [Prefix with `!` to run standard shell commands directly in prompt.],
        [`@path`], [Type `@` to trigger file path autocomplete suggestions.],
        [#kbd("Tab")], [*Autocomplete*: Accept next-intent prediction or jump.],
        [#kbd("⌘") + #kbd("→") / #kbd("Ctrl") + #kbd("→")], [Accept code prediction word-by-word.],
        [#kbd("⌘") + #kbd("I") / #kbd("Ctrl") + #kbd("I")], [*Inline Command*: Refactor or generate code in-place.],
        [#kbd("⌘") + #kbd("L") / #kbd("Ctrl") + #kbd("L")], [*Sidebar Chat*: Open collaborative pair-programming pane.],
        [#kbd("Esc")], [Interrupt active streaming response or clear prompt box.]
      )
    ]
  ]
)

#v(2.5pt)

#block(stroke: border-color, inset: 3.5pt, radius: 2.5pt, width: 100%)[
  #text(7.2pt, weight: "bold", fill: brand-color)[4. Agent Capabilities & Core Tooling Matrix]
  #v(1pt)
  #table(
    columns: (1fr, 1fr, 1fr, 1fr),
    inset: (x: 3pt, y: 1.6pt),
    stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
    fill: (x, y) => if y == 0 { header-fill } else { none },
    table.header([*File & Code Tools*], [*Execution & Tasks*], [*Research & Web*], [*Automation & MCP*]),
    [`view_file`, `write_to_file`], [`run_command` (async/sync)], [`search_web`, `read_url_content`], [`browser_subagent` (Playwright)],
    [`replace_file_content`], [`manage_task` (status/kill)], [`knowledge_items` (KI lookup)], [`call_mcp_tool` (Lazy MCP)],
    [`multi_replace_file_content`], [`schedule` (cron / timers)], [`conversation_transcript`], [`generate_image` (UI/Assets)],
    [`grep_search`, `list_dir`], [`ask_question` (modal pick)], [`planning_mode` (spec/verify)], [`mcp_<server>_<tool>` (Eager)]
  )
]

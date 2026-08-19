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
  #text(10pt, weight: "bold", fill: brand-color)[Claude Code Quick Reference Sheet] \
  #v(0.2pt)
  #text(5.6pt, fill: luma(90))[Anthropic Claude Code • August 2026]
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
        columns: (0.95fr, 0.75fr, 2.7fr),
        inset: (x: 1.8pt, y: 1pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Command*], [*Aliases*], [*Official Description & Workflow*]),
        [`/init`], [---], [Generates `CLAUDE.md` to initialize project-specific instructions and memory.],
        [`/help`], [`?`], [Opens interactive help panel with all available commands and keyboard shortcuts.],
        [`/clear`], [---], [Clears current conversation history and resets active context memory.],
        [`/compact`], [---], [Summarizes conversation history to preserve key context and save token budget.],
        [`/plan`], [---], [Enables planning mode to formulate and review architectural designs before code edits.],
        [`/review`], [---], [Initiates automated code review on uncommitted local git changes or PRs.],
        [`/config`], [`/settings`], [Opens interactive settings overlay to configure preferences, tools, and keys.],
        [`/model`], [---], [Switches active model (`claude-3-7-sonnet`, `claude-3-5-sonnet`, `claude-opus-4`).],
        [`/permissions`], [---], [Manages fine-grained tool authorization rules (`allow`, `ask`, `deny`).],
        [`/mcp`], [---], [Lists, registers, authenticates, and manages connected MCP server tools.],
        [`/cost`], [---], [Displays token consumption metrics and estimated API cost breakdown for session.],
        [`/doctor`], [---], [Runs environment and network diagnostics to troubleshoot installation issues.],
        [`/bug`], [---], [Submits bug reports with session diagnostic context directly to Anthropic.],
        [`/resume`], [---], [Lists and resumes previous conversation sessions by ID or timestamp.],
        [`/status`], [---], [Displays current CLI environment status, active model, and loaded project rules.],
        [`/vim`], [---], [Toggles Vim-style modal navigation and editing inside the prompt box.],
        [`/login`], [---], [Authenticates CLI with Anthropic API or Claude subscription account.],
        [`/logout`], [---], [Signs out of current active account and clears cached auth credentials.],
        [`/exit`], [`/quit`], [Exits and terminates the active interactive Claude Code session.]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[CLI Flags & Terminal Modalities]
      #v(0.6pt)
      #table(
        columns: (1.1fr, 2.1fr),
        inset: (x: 1.8pt, y: 1pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Flag / Key*], [*Operation & Modality*]),
        [`claude`], [Launch interactive TUI session in current working directory.],
        [`claude -p "prompt"`], [Execute single headless command with tools and exit (`--print`).],
        [`claude --model <id>`], [Force specific Claude model backend for invocation.],
        [`claude --add-dir <path>`], [Add external directories or packages into working context.],
        [`claude --verbose`], [Enable detailed debugging logs and tool execution traces.],
        [`claude --output-format json`], [Format headless output as structured JSON.],
        [`claude --allowedTools <t>`], [Temporarily grant permission rules for specified tools.],
        [`claude --disallowedTools <t>`], [Explicitly block execution of specified tools.],
        [#kbd("Tab")], [*Autocomplete*: Auto-complete file paths and slash commands.],
        [#kbd("Shift") + #kbd("Enter")], [Insert multiline newline in prompt without submitting.],
        [#kbd("Ctrl") + #kbd("C")], [Interrupt active model streaming or running tool process.],
        [#kbd("Ctrl") + #kbd("D")], [Exit interactive session from empty prompt.]
      )
    ]
  ],
  [
    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Customization Discovery]
      #v(0.6pt)
      #table(
        columns: (0.9fr, 1.35fr, 1.35fr),
        inset: (x: 1.8pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Customization*], [*Workspace Path (High Pri)*], [*Global Path (Fallback)*]),
        [*Rules*], [`CLAUDE.md`, `.claude/rules/*.md`], [`~/.claude/CLAUDE.md`, `rules/`],
        [*Skills*], [`.claude/skills/<name>/SKILL.md`], [`~/.claude/skills/`],
        [*Hooks*], [`.claude/settings.json` (`hooks`)], [`~/.claude/settings.json` (`hooks`)],
        [*MCP Config*], [`.claude/mcp.json`, `settings.json`], [`~/.claude/mcp.json`],
        [*Plugins*], [`.claude/plugins/<name>/`], [`~/.claude/plugins/`],
        [*JSON Configs*], [`.claude/settings.local.json`], [`~/.claude/settings.json`]
      )
      #v(0.4pt)
      #text(5.0pt)[
        *Precedence Order*: CLI Flags $succ$ Local (`settings.local.json`) $succ$ Project (`.claude/`) $succ$ User (`~/.claude/`) $succ$ Managed Defaults. (`CLAUDE.md` concatenates root-to-CWD).
      ]
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Hooks]
      #v(0.6pt)
      #table(
        columns: (0.85fr, 0.95fr, 1.7fr),
        inset: (x: 1.8pt, y: 0.8pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Event*], [*Matcher Target*], [*Purpose & Control Contract*]),
        [`PreToolUse`], [Tool regex (`*`, `Bash`)], [Gate/audit tool calls (`allow`, `deny`, `ask`, custom validator script).],
        [`PostToolUse`], [Tool regex (`*`, `Bash`)], [Post-tool execution cleanup, lint checks, and auto-formatting diagnostics.],
        [`PreInvocation`], [N/A (flat array)], [Inject transient instructions or context prompts before model turn.],
        [`PostInvocation`], [N/A (flat array)], [Inspect model outputs, audit token consumption, and response telemetry.],
        [`Stop`], [N/A (flat array)], [Block agent exit if background processes or unverified tests remain.]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Permissions & Security Engine]
      #v(0.6pt)
      #table(
        columns: (1fr, 2.3fr),
        inset: (x: 1.8pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Permission Area*], [*Rule Evaluation & Behaviors*]),
        [*Decisions*], [• *Allow* (Auto-approve execution without prompts) \ • *Ask* (Pause agent and prompt human for confirmation) \ • *Deny* (Hard block tool call immediately). Precedence: *Deny* $succ$ *Ask* $succ$ *Allow*.],
        [*Tool Matchers*], [`Bash(command)`, `FileRead(path)`, `FileEdit(path)`, `GlobTool`, `GrepTool`, `MCP(server)` targeting granular execution boundaries.],
        [*MCP Setup*], [Extend capabilities via Model Context Protocol JSON-RPC servers. Configured in `~/.claude/mcp.json` or `.claude/mcp.json`.]
      )
    ]

    #v(2pt)

    #block(stroke: border-color, inset: 2.8pt, radius: 2pt, width: 100%)[
      #text(6.5pt, weight: "bold", fill: brand-color)[Memory & Project Architecture (`CLAUDE.md`)]
      #v(0.6pt)
      #table(
        columns: (1fr, 1.45fr, 1.75fr),
        inset: (x: 1.8pt, y: 0.9pt),
        stroke: (x, y) => if y == 0 { (bottom: 0.8pt + brand-color) } else { (bottom: 0.25pt + border-color) },
        fill: (x, y) => if y == 0 { header-fill } else { none },
        table.header([*Component*], [*Storage Location*], [*Role & Lifecycle Workflow*]),
        [*`CLAUDE.md`*], [`<project-root>/CLAUDE.md`], [Project guide: build/test commands, code styles, and repo instructions read on session launch.],
        [*Project Memory*], [`~/.claude/projects/<id>/memory/`], [Persistent cross-session learned project patterns and architecture knowledge.],
        [*User Memory*], [`~/.claude/memory/`], [Global user preferences and stylistic preferences across all local repositories.],
        [*Compacted History*], [`/compact` command], [Summarizes conversational transcript into dense context when context fills up.]
      )
    ]
  ]
)

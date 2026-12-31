// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "Elephant-Goldfish Model (EGM) Reference Card",
  tool-key: "egm",
  footer-content: [
    © 2026 Jaime Wren (#link("https://opensource.org/license/mit")[MIT]) •
    #link("https://egm.dev")[egm.dev] (© Google LLC, #link("https://www.apache.org/licenses/LICENSE-2.0")[Apache-2.0]) •
    #link("https://github.com/jwren/agent-ref-cards")[github.com/jwren/agent-ref-cards]
  ],
  font-size: 7.4pt,
  raw-size: 6.6pt,
  leading: 0.36em,
  spacing: 0.30em,
  card-gap: 8.2pt,
)

#two-col(columns: (1.02fr, 0.98fr), gutter: 9.0pt)[
  #card("EGM Philosophy & Architectural Metaphors")[
    #ref-table(
      columns: (1.12fr, 3.38fr),
      headers: ("Entity / Role", "Context Boundary, Lifecycle & Responsibility"),
      [*🐘 The Elephant*], [*Deep Context & Memory*: Maintains system history, user journeys, and component boundaries; ideates, drafts specs, negotiates fixes, and resolves findings in primary session.],
      [*🐠 The Goldfish*], [*Stateless Zero-Context Auditor*: Subagents spawned in fresh isolated sessions with zero chat history; immune to developer bias and stress-test specs against code and standards.],
      [*🧑‍💻 The Human*], [*Owns the Outcomes*: Ultimate decider; AI serves as exploration partner and auditor while human engineers own architecture, trade-offs, and final approvals.],
      [*🥜 Peanuts*], [*Leaf Component Contracts*: Modular component `README.md` files defining public interfaces, invariants, side effects, and verification commands.],
      [*🌾 Hay*], [*Parent Blueprint Rollups*: High-altitude repository blueprints indexing child boundaries, global invariants, and macro architecture across subtrees.]
    )
  ]


  #card("EGM Skills & Workflow Lifecycle (Slash Commands)")[
    #ref-table(
      columns: (1.35fr, 3.15fr),
      headers: ("Skill / Command", "Workflow Phase & Execution Contract"),
      [`/egm`], [*Entry Router*: Select or resume workflows from context; accepts action args (e.g. `/egm draft`, `/egm review`, `/egm lite`).],
      [`/egm-brainstorm`], [*Ideation*: Drill into concepts via open questions; run 7-lens Goldfish swarm into `concepts_brief.md`.],
      [`/egm-draft`], [*Spec Construction*: Transform concept brief into structured design spec (`docs/designs/`) with consensus gates.],
      [`/egm-review`], [*5-Stage Audit (stages 5–9)*: Input preflight, then Zoom Out $arrow.r$ Comprehension (direct) $arrow.r$ Critic $arrow.r$ Intermediate $arrow.r$ Readiness; 4 presets (`interactive`, `uninterrupted`, `feature_spec`, `implementation`).],
      [`/egm-review-loop`], [*Custom Review & Driver*: Run custom reviewers/standards on any doc; converges on 2 consecutive clean rounds (cap: 5; stops on churn).],
      [`/egm-resolve`], [*Elephant Resolution*: Classify findings (`PROPOSE FIX`, `CONTEST`, `ESCALATE`, `DECLINE`), apply edits, and write report.],
      [`/egm-lite`], [*Lightweight Flow*: Triggers `checklist`, `exec`/`Proceed`, `goldfish`/`review`, `exit-egm-lite`; optional Spec Review (2B), standalone diff review, & `[UNVERIFIED]`/`[ACK]` tags.],
      [`/egm-bootstrap`], [*Codebase Docs*: Bottom-up discovery (`egm-bootstrap-orchestrator`) generating Peanuts & Hay.],
      [`/egm-drift-report`], [*Drift Detection*: Compare design specs and README contracts against codebase implementation to flag divergence.]
    )
    #note(top-spacing: 2.2pt, size: 6.4pt)[*Namespaced Hosts*: Use `/egm:` prefix in Antigravity CLI & Claude Code (`/egm:egm`).]
  ]


  #card([Evaluation Standards (`resources/document_standards/`)])[
    #ref-table(
      columns: (1.72fr, 2.78fr),
      headers: ("Standard File", "Evaluation Criteria & Quality Gate"),
      [`feature-spec-standard.md`], [Enforce The Alternatives Rule (rejected options + rationale), problem framing, goals/non-goals, architecture, and risks/mitigations.],
      [`implementation-readiness-standard.md`], [Enforce The Zero-Decision Rule: exact file boundaries, actionable steps, incremental phases, and concrete test plans.],
      [`zoom-out-standard.md`], [Enforce root-problem focus, simplicity/YAGNI, Anti-Weeds altitude control, and reuse of existing codebase utilities.],
      [`heilmeier-standard.md`], [Apply DARPA Heilmeier Catechism: objectives, state of the art, new approach, impact, risks, cost, timeline, and exams.],
      [`re-implementation-standard.md`], [Enforce The Zero-Assumption Rule: document codebase state so an isolated engineer can reimplement it on first attempt.]
    )
  ]


  #card("Workflow Order")[
    #let node(cmd, sub, fill: luma(247), stroke: 0.45pt + luma(125)) = box(
      fill: fill,
      stroke: stroke,
      radius: 2pt,
      inset: (x: 2.6pt, y: 2.0pt),
      align(center)[
        #stack(
          dir: ttb,
          spacing: 1.4pt,
          text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"), fill: black)[#cmd],
          text(size: 6.0pt, fill: luma(45))[#sub],
        )
      ],
    )
    #let arrow(len: 5.5pt) = box(width: len + 3.4pt, height: 5pt, baseline: 0pt, {
      place(left + horizon, line(length: len, stroke: 0.65pt + luma(70)))
      place(right + horizon, polygon(fill: luma(70), (0pt, 0pt), (3.4pt, 2.1pt), (0pt, 4.2pt)))
    })
    #let biarrow(len: 5pt) = box(width: len + 6.8pt, height: 5pt, baseline: 0pt, {
      place(left + horizon, polygon(fill: luma(70), (3.4pt, 0pt), (0pt, 2.1pt), (3.4pt, 4.2pt)))
      place(center + horizon, line(length: len, stroke: 0.65pt + luma(70)))
      place(right + horizon, polygon(fill: luma(70), (0pt, 0pt), (3.4pt, 2.1pt), (0pt, 4.2pt)))
    })
    #let step-pill(label, dashed: false) = box(
      fill: luma(249),
      stroke: if dashed { (paint: luma(135), thickness: 0.4pt, dash: "densely-dashed") } else { 0.35pt + luma(155) },
      radius: 1.5pt,
      inset: (x: 2.2pt, y: 1.3pt),
      {
        show raw: set text(size: 6.0pt)
        text(size: 6.0pt, fill: black)[#label]
      },
    )

    #text(size: 6.2pt, fill: luma(35))[*Start:* `/egm` (auto-routes any task) — or jump into a lane:]
    #v(2.8pt)
    #align(center)[
      #grid(
        columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto),
        gutter: 1.4pt,
        align: horizon,
        node("/egm-brainstorm", "brief"),
        arrow(len: 4.5pt),
        node("/egm-draft", "spec"),
        arrow(len: 4.5pt),
        node("/egm-review", "stages 5–9"),
        biarrow(len: 4.0pt),
        node("/egm-resolve", "triage"),
        arrow(len: 4.5pt),
        node("PR & Build", "human gate", fill: luma(238), stroke: 0.55pt + luma(90)),
      )
    ]
    #v(3.0pt)
    #line(length: 100%, stroke: 0.25pt + luma(205))
    #v(3.0pt)
    #grid(
      columns: (auto, 1fr),
      gutter: 3.5pt,
      align: horizon,
      text(size: 6.2pt, weight: "bold")[Small:],
      grid(
        columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
        gutter: 1.2pt,
        align: horizon,
        node("/egm-lite", "critique", fill: luma(240), stroke: 0.45pt + luma(115)),
        arrow(len: 3.2pt),
        step-pill[`checklist`],
        arrow(len: 2.8pt),
        step-pill(dashed: true)[spec rev?],
        arrow(len: 2.8pt),
        step-pill[`exec`],
        arrow(len: 2.8pt),
        step-pill[`goldfish`],
        arrow(len: 2.8pt),
        step-pill(dashed: true)[triage/LGTM],
      ),
    )
    #v(3.0pt)
    #line(length: 100%, stroke: 0.25pt + luma(205))
    #v(3.0pt)
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 4pt,
      align: center + horizon,
      box(width: 100%, fill: luma(248), stroke: 0.35pt + luma(150), radius: 1.5pt, inset: (x: 2.5pt, y: 1.8pt), align(center)[
        #text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"))[/egm-bootstrap]
        #linebreak()
        #text(size: 6.0pt, fill: luma(45))[code → READMEs]
      ]),
      box(width: 100%, fill: luma(248), stroke: 0.35pt + luma(150), radius: 1.5pt, inset: (x: 2.5pt, y: 1.8pt), align(center)[
        #text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"))[/egm-drift-report]
        #linebreak()
        #text(size: 6.0pt, fill: luma(45))[docs vs. live code]
      ]),
      box(width: 100%, fill: luma(248), stroke: 0.35pt + luma(150), radius: 1.5pt, inset: (x: 2.5pt, y: 1.8pt), align(center)[
        #text(size: 6.0pt, weight: "bold", font: ("Roboto Mono", "Menlo", "DejaVu Sans Mono"))[/egm-review-loop]
        #linebreak()
        #text(size: 6.0pt, fill: luma(45))[custom doc review]
      ]),
    )
  ]
][
  #card([Goldfish Personas & Orchestrators (`agents/*.md`)])[
    #ref-table(
      columns: (1.72fr, 2.28fr),
      headers: ("Persona Agent", "Audit Mandate & Focus Vector"),
      [`egm-zoom-out`], [*Skeptical Architect*: Challenge feature necessity; cut scope and enforce reuse.],
      [`egm-comprehension`], [*Naive Reader*: Paraphrase first (runs directly); flag undefined terms & clarity gaps.],
      [`egm-design`], [*Hostile Critic*: Probe failure modes, scale ceilings, security, and cost spikes.],
      [`egm-implementation-readiness`], [*Pragmatic Tech Lead*: Flag vague steps, incomplete schemas, and deferred decisions.],
      [`egm-codebase-details`], [*Code Auditor*: Verify doc claims against actual symbols, types, and utilities.],
      [`egm-inventive-catalyst`], [*TRIZ Catalyst*: Apply TRIZ principles to eliminate system contradictions.],
      [`egm-structural`], [*Document Architect*: Audit symmetry, heading hierarchy, and template compliance.],
      [`egm-style`], [*Copy Editor*: Enforce plain English, brevity, active voice; strip buzzwords.],
      [`egm-synthesizer`], [*Swarm Aggregator*: Deduplicate findings, resolve conflicts, and compile report.],
      [`egm-bootstrap-orchestrator`], [*Docs Orchestrator*: Partition subtrees and coordinate worker scouts for `README.md` contracts.]
    )
  ]


  #card("Core Operational Invariants (The Golden Rules)")[
    #ref-table(
      columns: (1.30fr, 2.70fr),
      headers: ("Invariant", "Mandatory Enforcement Policy"),
      [*Artifact-First Delivery*], [Write proposals, drafts, and review reports directly to `.md` files; never dump into chat.],
      [*Goldfish Isolation*], [Fresh subagents required; halt rather than faking a same-context Goldfish review.],
      [*Adversarial Rigor (No Glazing)*], [Zero sycophancy or apologies; ban flattery (*brilliant*, *great*, *smart*, *correct*, *perfect*, *excellent*, *spot-on*) and lead with risks.],
      [*Author Decides Architecture*], [Present ≤3 options with trade-offs & failure modes during drafting; never rank or pick one.],
      [*Design-Only Scope*], [Never edit production code during `/egm-draft`; keep examples in markdown or external scratchpad.],
      [*No Summaries / Silent Guard*], [Omit rule-adherence checklists and meta recaps; speak only to technical content and next steps.],
      [*One Question at a Time*], [Ask one question per turn (`is_multi_select: false`, no `(Recommended)` prefix); never bundle.],
      [*Contradiction Auditing*], [Halt edits immediately and resolve if a request contradicts established architecture.],
      [*Plain-English Standard*], [Use direct, jargon-free prose; strip promotional buzzwords (*seamless*, *robust*, *effortlessly*).]
    )
  ]


  #card("Workflow Deliverables & Artifact Contracts")[
    #ref-table(
      columns: (1.58fr, 2.42fr),
      headers: ("Artifact Document", "Purpose, Storage Location & Lifecycle Contract"),
      [`concepts_brief.md`], [Upstream ideation brief with working hypothesis and 7-lens Goldfish stress-test findings.],
      [`design_draft.md` / `docs/designs/*.md`], [Scratch draft finalized to `classic` spec or optional OpenSpec bundle (`openspec/changes/<slug>/`, `lite`/`full`).],
      [`*_report.md`], [`/egm-review` per-stage reports (`zoom_out`, `comprehension`, `critic`, `intermediate_zoom_out`, `implementation_readiness`) or `consolidated_review_report.md`.],
      [`goldfish_review_report.md`], [Annotated `/egm-resolve` report (`PROPOSE FIX`, `CONTEST`, `ESCALATE`, `DECLINE`); stamped `Status: resolved` when clean.],
      [`YYYY-MM-DD_DRIFT_REPORT.md`], [`/egm-drift-report` divergence audit comparing specs/READMEs to live code (written outside `openspec/`).],
      [`egm_lite_checklist.md`], [`/egm-lite` execution checklist, assumption tags, and review status (plus optional `egm_lite_alternatives.md`).],
      [`README.md` (Contracts)], [Component contracts and blueprints defining public symbols, invariants, and test commands.]
    )
    #note(top-spacing: 2.5pt, size: 6.6pt)[*Core Principle*: *Code that does what you want • Documentation that explains why it exists.*]
  ]
]

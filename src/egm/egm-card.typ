// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "Elephant-Goldfish Model (EGM) Reference Card",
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
      [`/egm-brainstorm`], [*Ideation*: Drill into concepts via open questions; run 7-lens Goldfish swarm into `concepts_brief.md`.],
      [`/egm-draft`], [*Spec Construction*: Transform concept brief into structured design spec (`docs/designs/`) with consensus gates.],
      [`/egm-review`], [*Adversarial Review*: Execute 5-stage zero-context audit (Zoom Out $arrow.r$ Comprehension $arrow.r$ Design $arrow.r$ Intermediate $arrow.r$ Readiness).],
      [`/egm-review-loop`], [*Review Driver*: Orchestrate repeated review cycles between Goldfish auditors and Elephant resolver until clean.],
      [`/egm-resolve`], [*Elephant Resolution*: Classify findings (`PROPOSE FIX`, `CONTEST`, `ESCALATE`, `DECLINE`), apply edits, and write report.],
      [`/egm-lite`], [*Lightweight Protocol*: Rapid 5-step flow (critique, checklist, edit, Goldfish diff review, resolve) for small tasks.],
      [`/egm-bootstrap`], [*Codebase Docs*: Bottom-up discovery (`egm-bootstrap-orchestrator`) generating Peanuts & Hay.],
      [`/egm-drift-report`], [*Drift Detection*: Compare design specs and README contracts against codebase implementation to flag divergence.]
    )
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
][
  #card([Goldfish Reviewer Personas (`agents/*.md`)])[
    #ref-table(
      columns: (1.66fr, 2.34fr),
      headers: ("Persona Agent", "Audit Mandate & Focus Vector"),
      [`egm-zoom-out`], [*Skeptical Architect*: Challenge feature necessity; cut scope and enforce reuse.],
      [`egm-comprehension`], [*Naive Reader*: Zero assumed knowledge; flag undefined acronyms and clarity gaps.],
      [`egm-design`], [*Hostile Critic*: Probe failure modes, scale ceilings, security, and cost spikes.],
      [`egm-implementation-readiness`], [*Pragmatic Tech Lead*: Flag vague steps, incomplete schemas, and deferred decisions.],
      [`egm-codebase-details`], [*Code Auditor*: Verify doc claims against actual symbols, types, and utilities.],
      [`egm-inventive-catalyst`], [*TRIZ Catalyst*: Apply TRIZ principles to eliminate system contradictions.],
      [`egm-structural`], [*Document Architect*: Audit symmetry, heading hierarchy, and template compliance.],
      [`egm-style`], [*Copy Editor*: Enforce plain English, brevity, active voice; strip buzzwords.],
      [`egm-synthesizer`], [*Swarm Aggregator*: Deduplicate findings, resolve conflicts, and compile report.]
    )
  ]


  #card("Core Operational Invariants (The Golden Rules)")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      headers: ("Invariant", "Mandatory Enforcement Policy"),
      [*Artifact-First Delivery*], [Write proposals, drafts, and review reports directly to `.md` files, never dump into chat.],
      [*Anti-Glazing Directive*], [Zero sycophancy; ban flattery adjectives (*brilliant*, *great*, *smart*) and lead with risks.],
      [*Silent Guard & No Meta*], [Never lecture on EGM rules; speak only about the technical problem and next steps.],
      [*One Question at a Time*], [Ask strictly one clarification question per turn; never bundle multiple questions.],
      [*Contradiction Auditing*], [Halt edits immediately and resolve if a request contradicts established architecture.],
      [*Plain-English Standard*], [Use direct, jargon-free language; strip marketing buzzwords (*seamless*, *robust*).]
    )
  ]


  #card("Workflow Deliverables & Artifact Contracts")[
    #ref-table(
      columns: (1.58fr, 2.42fr),
      headers: ("Artifact Document", "Purpose, Storage Location & Lifecycle Contract"),
      [`concepts_brief.md`], [Upstream ideation brief with working hypothesis and 7-lens Goldfish stress-test findings.],
      [`docs/designs/*.md`], [Living technical spec capturing problem, invariants, architecture, and task plan.],
      [`goldfish_review_report.md`], [Annotated resolution report listing findings classified by Elephant (`PROPOSE FIX`, `CONTEST`, `ESCALATE`, `DECLINE`).],
      [`README.md` (Contracts)], [Component contracts and blueprints defining public symbols, invariants, and test commands.]
    )
    #note(top-spacing: 2.5pt, size: 6.6pt)[*Core Principle*: *Code that does what you want • Documentation that explains why it exists.*]
  ]
]

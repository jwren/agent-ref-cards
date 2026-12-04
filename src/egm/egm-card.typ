// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Elephant-Goldfish Model (EGM) Reference Card",
  subtitle: "v2026.12.04",
  font-family: ("Inter", "Open Sans", "Helvetica Neue", "Arial"),
  font-size: 7.4pt,
  raw-size: 6.6pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.65cm, top: 0.65cm, bottom: 1.05cm),
  leading: 0.36em,
  spacing: 0.30em,
)

#two-col(columns: (1.02fr, 0.98fr), gutter: 9.0pt)[
  #card("EGM Philosophy & Architectural Metaphors")[
    #ref-table(
      columns: (1.12fr, 3.38fr),
      zebra: true,
      headers: ("Entity / Role", "Context Boundary, Lifecycle & Responsibility"),
      [*🐘 The Elephant*], [*Deep Context & Memory*: Maintains system history, user journeys, and component boundaries; ideates, drafts specs, negotiates fixes, and resolves findings in primary session.],
      [*🐠 The Goldfish*], [*Stateless Zero-Context Auditor*: Subagents spawned in fresh isolated sessions with zero chat history; immune to developer bias and stress-test specs against code and standards.],
      [*🧑‍💻 The Human*], [*Owns the Outcomes*: Ultimate decider; AI serves as exploration partner and auditor while human engineers own architecture, trade-offs, and final approvals.],
      [*🥜 Peanuts*], [*Leaf Component Contracts*: Modular component `README.md` files defining public interfaces, invariants, side effects, and verification commands.],
      [*🌾 Hay*], [*Parent Blueprint Rollups*: High-altitude repository blueprints indexing child boundaries, global invariants, and macro architecture across subtrees.]
    )
  ]

  #v(6.0pt)

  #card("EGM Skills & Workflow Lifecycle (Slash Commands)")[
    #ref-table(
      columns: (1.35fr, 3.15fr),
      zebra: true,
      headers: ("Skill / Command", "Workflow Phase & Execution Contract"),
      [`/egm-brainstorm`], [*Ideation*: Drill into concepts via open questions; run 6-lens Goldfish swarm into `concepts_brief.md`.],
      [`/egm-draft`], [*Spec Construction*: Transform concept brief into structured design spec (`docs/designs/`) with consensus gates.],
      [`/egm-review`], [*Adversarial Review*: Execute 5-stage zero-context audit (Zoom Out $arrow.r$ Comprehension $arrow.r$ Design $arrow.r$ Intermediate $arrow.r$ Readiness).],
      [`/egm-review-loop`], [*Review Driver*: Orchestrate repeated review cycles between Goldfish auditors and Elephant resolver until clean.],
      [`/egm-resolve`], [*Elephant Resolution*: Classify findings (`CONTEST` vs `PROPOSE FIX`), apply textual repairs, and write report.],
      [`/egm-bootstrap`], [*Codebase Docs*: Bottom-up discovery generating Peanut component contracts and Hay blueprints.],
      [`/egm-drift-report`], [*Drift Detection*: Compare design specs and README contracts against codebase implementation to flag divergence.]
    )
  ]

  #v(6.0pt)

  #card("Evaluation Standards (`document_standards/`)")[
    #ref-table(
      columns: (1.55fr, 2.95fr),
      zebra: true,
      headers: ("Standard File", "Evaluation Criteria & Quality Gate"),
      [`feature-spec`], [Evaluate problem framing, goals, non-goals, architecture, API contracts, security, and observability.],
      [`implementation-readiness`], [Validate task lists, file targets, unambiguous edits, and exact test commands with zero deferred choices.],
      [`zoom-out`], [Enforce radical simplicity, YAGNI, reuse of existing libraries, infrastructure economy, and sunset plans.],
      [`heilmeier`], [Apply DARPA Heilmeier Catechism: objectives, limits, novelty, impact, risks, costs, timelines, and midterms.],
      [`re-implementation`], [Verify spec completeness so an isolated developer can reimplement the subsystem without tribal knowledge.]
    )
  ]
][
  #card("Goldfish Reviewer Personas (`agents/*.md`)")[
    #ref-table(
      columns: (1.58fr, 2.42fr),
      zebra: true,
      headers: ("Persona Agent", "Audit Mandate & Focus Vector"),
      [`zoom_out`], [*Skeptical Architect*: Challenge feature necessity; cut scope and enforce reuse.],
      [`comprehension`], [*Naive Reader*: Zero assumed knowledge; flag undefined acronyms and clarity gaps.],
      [`design_critic`], [*Hostile Critic*: Probe failure modes, scale ceilings, security, and cost spikes.],
      [`implementation_readiness`], [*Pragmatic Tech Lead*: Flag vague steps, incomplete schemas, and deferred decisions.],
      [`codebase_details`], [*Code Auditor*: Verify doc claims against actual symbols, types, and utilities.],
      [`structural`], [*Document Architect*: Audit symmetry, heading hierarchy, and template compliance.],
      [`style`], [*Copy Editor*: Enforce plain English, brevity, active voice; strip buzzwords.],
      [`synthesizer`], [*Swarm Aggregator*: Deduplicate findings, resolve conflicts, and compile report.]
    )
  ]

  #v(6.0pt)

  #card("Core Operational Invariants (The Golden Rules)")[
    #ref-table(
      columns: (1.28fr, 2.72fr),
      zebra: true,
      headers: ("Invariant", "Mandatory Enforcement Policy"),
      [*Artifact-First Delivery*], [Write proposals, drafts, and review reports directly to `.md` files, never dump into chat.],
      [*Anti-Glazing Directive*], [Zero sycophancy; ban flattery adjectives (*brilliant*, *great*, *smart*) and lead with risks.],
      [*Silent Guard & No Meta*], [Never lecture on EGM rules; speak only about the technical problem and next steps.],
      [*One Question at a Time*], [Ask strictly one clarification question per turn; never bundle multiple questions.],
      [*Contradiction Auditing*], [Halt edits immediately and resolve if a request contradicts established architecture.],
      [*Plain-English Standard*], [Use direct, jargon-free language; strip marketing buzzwords (*seamless*, *robust*).]
    )
  ]

  #v(6.0pt)

  #card("Workflow Deliverables & Artifact Contracts")[
    #ref-table(
      columns: (1.58fr, 2.42fr),
      zebra: true,
      headers: ("Artifact Document", "Purpose, Storage Location & Lifecycle Contract"),
      [`concepts_brief.md`], [Upstream ideation brief with working hypothesis and 6-lens Goldfish stress-test findings.],
      [`docs/designs/*.md`], [Living technical spec capturing problem, invariants, architecture, and task plan.],
      [`goldfish_review_report.md`], [Consolidated review audit listing findings classified by Elephant (`CONTEST` vs `PROPOSE FIX`).],
      [`README.md` (Contracts)], [Component contracts and blueprints defining public symbols, invariants, and test commands.]
    )
    #note(top-spacing: 2.5pt, size: 6.6pt)[*Core Principle*: *Code that does what you want • Documentation that explains why it exists.*]
  ]
]

#import "../template.typ": *

#show: ref-doc.with(
  title: "Elephant-Goldfish Model (EGM) Reference Card",
  subtitle: "Spec-Driven Development (SDD) • Philosophy, Personas, Skills & Review Protocols",
  font-size: 7.5pt,
  raw-size: 6.6pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.62cm, bottom: 0.62cm),
  leading: 0.36em,
  spacing: 0.30em,
)

#grid(
  columns: (1.02fr, 0.98fr),
  gutter: 7pt,
  [
    #card(title: "EGM Philosophy & Architectural Metaphors", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.05fr, 3.45fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Entity / Role*], [*Context Boundary, Lifecycle & Responsibility*]),
        [*🐘 The Elephant*], [*Deep Context & Memory*: Maintains system history, user journeys, and component boundaries. Ideates, drafts specs, negotiates fixes, and acts as persistent resolver in primary session.],
        [*🐠 The Goldfish*], [*Stateless Zero-Context Auditor*: Subagents spawned in isolated, fresh sessions with no chat history. Immune to developer bias; stress-tests specs against source code and standards.],
        [*🧑‍💻 The Human*], [*Owns the Outcomes*: Ultimate decider. AI serves as exploration partner and auditor; human engineers own architectural decisions, system trade-offs, and final production approvals.],
        [*🥜 Peanuts*], [*Leaf Component Contracts*: Modular component `README.md` files defining explicit public interfaces, system invariants, side effects, and verification commands.],
        [*🌾 Hay*], [*Parent Blueprint Rollups*: High-altitude repository blueprints indexing child system boundaries, global invariants, and macro architecture across component trees.]
      )
    ]

    #v(4.0pt)

    #card(title: "EGM Skills & Workflow Lifecycle (Slash Commands)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.25fr, 3.25fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Skill / Command*], [*Workflow Phase & Execution Contract*]),
        [`/egm-brainstorm`], [*Ideation & Exploration*: Drills into concepts via open-ended questions; runs 6-lens Goldfish swarm to stress-test ideas into `concepts_brief.md`.],
        [`/egm-draft`], [*Spec Construction*: Transforms concept brief into structured design spec (`docs/designs/`) section-by-section with explicit consensus gates.],
        [`/egm-review`], [*Adversarial Review*: Executes 5-stage zero-context audit (Zoom Out $arrow.r$ Comprehension $arrow.r$ Design Critique $arrow.r$ Intermediate $arrow.r$ Readiness).],
        [`/egm-review-loop`], [*Automated Review Driver*: Orchestrates repeated review cycles between isolated Goldfish auditors and Elephant resolver until clean.],
        [`/egm-resolve`], [*Elephant Resolution*: Ingests findings, classifies items (`CONTEST` vs `PROPOSE FIX`), applies textual repairs, and writes review report.],
        [`/egm-bootstrap`], [*Codebase Documentation*: Bottom-up discovery generating Peanut component contracts and Hay blueprints across directory trees.],
        [`/egm-drift-report`], [*Drift Detection*: Compares living design specs and README contracts against actual codebase implementation to flag divergences.]
      )
    ]

    #v(4.0pt)

    #card(title: "Evaluation Standards (`document_standards/`)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.45fr, 3.05fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Standard File*], [*Evaluation Criteria & Quality Gate*]),
        [`feature-spec`], [Evaluates problem framing, clear goals, explicit non-goals, modular architecture, API contracts, security, and observability.],
        [`implementation-` \ `readiness`], [Validates task lists, file change targets, unambiguous code modifications, and exact test commands with zero deferred design choices.],
        [`zoom-out`], [Enforces radical simplicity, YAGNI, reuse of existing system libraries, infrastructure economy, and component sunset plans.],
        [`heilmeier`], [Applies DARPA Heilmeier Catechism: Objectives, current limits, novelty, impact, risks, costs, timelines, and midterm exams.],
        [`re-implementation`], [Validates documentation completeness so an isolated developer can reimplement the subsystem without tribal knowledge.]
      )
    ]
  ],
  [
    #card(title: "Goldfish Reviewer Personas (`agents/*.md`)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.42fr, 2.58fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Persona Agent*], [*Audit Mandate & Focus Vector*]),
        [`zoom_out`], [*Skeptical Architect*: Challenges why feature must exist; ruthlessly cuts scope, complexity, and enforces code reuse.],
        [`comprehension`], [*Naive Reader*: Zero assumed knowledge; flags undefined acronyms, implicit assumptions, and clarity gaps.],
        [`design_critic`], [*Hostile Critic*: Probes failure modes, scale ceilings, security vectors, data integrity, and operational cost spikes.],
        [`implementation_` \ `readiness`], [*Pragmatic Tech Lead*: Flags vague execution steps, incomplete schemas, and hidden decisions left to coder.],
        [`codebase_details`], [*Code Auditor*: Verifies doc claims against actual codebase symbols, types, interfaces, and shared utilities.],
        [`structural`], [*Document Architect*: Audits structural symmetry, heading hierarchy, formatting, and template compliance.],
        [`style`], [*Copy Editor*: Enforces plain English, brevity, precision, and active voice; strips marketing fluff and buzzwords.],
        [`synthesizer`], [*Swarm Aggregator*: Deduplicates multi-agent findings, resolves contradictions, and compiles consolidated report.]
      )
    ]

    #v(5.5pt)

    #card(title: "Core Operational Invariants (The Golden Rules)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.20fr, 2.80fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Invariant*], [*Mandatory Enforcement Policy*]),
        [*Artifact-First Delivery*], [Proposals, drafts, and review reports MUST be written directly to files (`.md`), never dumped into chat.],
        [*Anti-Glazing Directive*], [Zero sycophancy. Banned flattery adjectives (*brilliant*, *great*, *smart*); lead with critique and risks first.],
        [*Silent Guard & No Meta*], [Never lecture user on EGM rules or constraints. Speak only about technical problem domain and next steps.],
        [*One Question at a Time*], [Strictly one clarification question per chat turn. Never bundle multiple questions or overwhelm user.],
        [*Contradiction Auditing*], [If user requests contradict established architecture, halt file edits immediately and demand resolution.],
        [*Plain-English Standard*], [Direct, jargon-free explanations. Strip promotional buzzwords (*seamless*, *robust*, *blazingly fast*).]
      )
    ]

    #v(5.5pt)

    #card(title: "Workflow Deliverables & Artifact Contracts", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.8pt, bottom: 2.8pt))[
      #ref-table(
        columns: (1.50fr, 2.50fr),
        inset: (x: 2.8pt, top: 2.8pt, bottom: 2.4pt),
        headers: ([*Artifact Document*], [*Purpose, Storage Location & Lifecycle Contract*]),
        [`concepts_brief.md`], [Upstream ideation brief with working hypothesis and 6-lens Goldfish stress-test findings before drafting.],
        [`docs/designs/*.md`], [Living technical specification capturing problem statement, system invariants, architecture, and task plan.],
        [`goldfish_review_` \ `report.md`], [Consolidated review audit listing findings categorized by Elephant (`CONTEST` vs `PROPOSE FIX`).],
        [`README.md` (Contracts)], [Component contracts and repository blueprints defining public symbols, invariants, and test commands.]
      )
      #note(top-spacing: 2.5pt, size: 6.8pt)[*Core Principle*: *Code that does what you want • Documentation that explains why it exists.*]
    ]
  ]
)

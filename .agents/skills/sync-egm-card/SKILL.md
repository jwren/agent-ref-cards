---
name: sync-egm-card
description: >-
  Audit, update, and synchronize the Elephant-Goldfish Model (EGM) reference card (src/egm/egm-card.typ) against the official google/elephant-goldfish-model repository, EGM workflow skills, Goldfish reviewer personas, evaluation standards, and operational invariants. Use whenever verifying EGM commands, personas, document standards, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Elephant-Goldfish Model (EGM) Reference Card

This skill guides agents in auditing, validating, and updating the single-page printable reference card for the **Elephant-Goldfish Model (EGM)** located at [`src/egm/egm-card.typ`](../../../src/egm/egm-card.typ).

---

## 1. Authoritative Documentation Sources

Cross-check the upstream repository and any locally installed EGM plugin/subagents:

* **Upstream Repository**:
  `https://github.com/google/elephant-goldfish-model`
  * Releases & Version: GitHub Releases / `plugin.json` (tracked in [`tool-versions.toml`](../../../tool-versions.toml) under `[egm]`)
  * Skills: `skills/` (`/egm`, `/egm-brainstorm`, `/egm-draft`, `/egm-review`, `/egm-review-loop`, `/egm-resolve`, `/egm-lite`, `/egm-bootstrap`, `/egm-drift-report`)
  * Goldfish Reviewer & Orchestrator Personas: `agents/`
  * Evaluation Standards: `resources/document_standards/`
  * Execution Instructions & Format Modules: `resources/execution_instructions.md`, `resources/formats/` (`resolver.md`, `classic.md`, `openspec.md`)
* **Local Plugin / Subagents** *(if installed)*:
  Compare registered `egm-*` subagent names and mandates against the personas table in `src/egm/egm-card.typ`.

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Upstream Specifications
Inspect `google/elephant-goldfish-model` (and installed EGM subagents if present) to verify:

* **Core Metaphors**: The Elephant (deep context & drafting), The Goldfish (stateless zero-context reviewer), The Human (owns outcomes), Peanuts (leaf component `README.md` contracts), Hay (parent blueprint rollups).
* **EGM Skills & Slash Commands**: `/egm` (primary entry router + action args; `/egm:` prefix in namespaced hosts like Antigravity CLI & Claude Code), `/egm-brainstorm` (7-lens Goldfish swarm including `Inventive Catalyst`), `/egm-draft` (`classic` + optional OpenSpec Change bundles), `/egm-review` (Stages 5–9, Input Preflight, direct Comprehension, Critic Review, 4 presets), `/egm-review-loop` (Custom Review, 2 consecutive clean rounds convergence, cap 5, churn stop), `/egm-resolve` (`PROPOSE FIX`, `CONTEST`, `ESCALATE`, `DECLINE`), `/egm-lite` (triggers `checklist`, `exec`/`Proceed`, `goldfish`/`review`, `exit-egm-lite`; optional Spec Review 2B; standalone diff review; `[UNVERIFIED]`/`[ACK]` tags), `/egm-bootstrap`, `/egm-drift-report` (check for newly added or renamed skills).
* **Goldfish Reviewer & Orchestrator Personas (`agents/*.md`)**: Verify all 10 hyphenated `egm-*` agent IDs and roles: `egm-zoom-out`, `egm-comprehension` (paraphrase first, direct dispatch), `egm-design`, `egm-implementation-readiness`, `egm-codebase-details`, `egm-inventive-catalyst`, `egm-structural`, `egm-style`, `egm-synthesizer`, and `egm-bootstrap-orchestrator`.
* **Evaluation Standards (`resources/document_standards/`)**: Verify exact `*-standard.md` filenames and core rules: `feature-spec-standard.md` (The Alternatives Rule), `implementation-readiness-standard.md` (The Zero-Decision Rule), `zoom-out-standard.md` (Root Problem Focus, Simplicity/YAGNI, Anti-Weeds, Reuse), `heilmeier-standard.md` (DARPA Heilmeier Catechism), `re-implementation-standard.md` (The Zero-Assumption Rule).
* **Operational Invariants (`resources/execution_instructions.md`)**: Artifact-First Delivery, Goldfish Isolation (fresh subagents required), Adversarial Rigor / No Glazing (no apologies; full banned flattery list), Author Decides Architecture (≤3 options, never rank/pick), Design-Only Scope (no production code edits in `/egm-draft`), No Summaries / Silent Guard, One Question at a Time (`is_multi_select: false`, no `(Recommended)`), Contradiction Auditing, Plain-English Standard.
* **Workflow Deliverables & Format Modes (`resources/formats/`)**: `concepts_brief.md` (7-lens), `design_draft.md` / `docs/designs/*.md` (`classic`) or `openspec/changes/<slug>/` (`lite`/`full`), `*_report.md` / `consolidated_review_report.md` (`/egm-review`), `goldfish_review_report.md` (`/egm-resolve`, `Status: resolved`), `YYYY-MM-DD_DRIFT_REPORT.md` (`/egm-drift-report`), `egm_lite_checklist.md` (`/egm-lite`), `README.md` contracts.

### Step 2: Content & Template Rules
* **Upstream Naming**: Keep persona IDs (`egm-*`), standard filenames (`resources/document_standards/*-standard.md`), and format paths aligned verbatim with `google/elephant-goldfish-model`.
* **Version Handling**: Never hardcode `subtitle:` in `egm-card.typ`; keep `tool-key: "egm"` so `template.typ` renders both [`VERSION`](../../../VERSION) (`vYYYY.MM.DD`) and the upstream EGM release version from [`tool-versions.toml`](../../../tool-versions.toml).
* **Template Preset**: Preserve `handout-doc` in `src/egm/egm-card.typ` with clean section titles (no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `egm-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`** and **all 4 margins $\ge 18.0\text{ pt}$**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile the EGM reference card
make egm

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if egm-card.typ changed
make previews
```

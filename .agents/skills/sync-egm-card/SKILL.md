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
  * Skills: `skills/` (`/egm-brainstorm`, `/egm-draft`, `/egm-review`, `/egm-review-loop`, `/egm-resolve`, `/egm-lite`, `/egm-bootstrap`, `/egm-drift-report`)
  * Goldfish Reviewer Personas: `agents/`
  * Evaluation Standards: `resources/document_standards/`
* **Local Plugin / Subagents** *(if installed)*:
  Compare registered `egm-*` subagent names and mandates against the personas table in `src/egm/egm-card.typ`.

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Upstream Specifications
Inspect `google/elephant-goldfish-model` (and installed EGM subagents if present) to verify:

* **Core Metaphors**: The Elephant (deep context & drafting), The Goldfish (zero-context stateless reviewer), The Human (owns outcomes), Peanuts (leaf component `README.md` contracts), Hay (parent blueprint rollups).
* **EGM Skills & Slash Commands**: `/egm-brainstorm`, `/egm-draft`, `/egm-review`, `/egm-review-loop`, `/egm-resolve`, `/egm-lite`, `/egm-bootstrap`, `/egm-drift-report` (check for any newly added or renamed workflow skills).
* **Goldfish Reviewer Personas (`agents/*.md`)**: Verify hyphenated `egm-*` agent IDs and roles: `egm-zoom-out`, `egm-comprehension`, `egm-design`, `egm-implementation-readiness`, `egm-codebase-details`, `egm-inventive-catalyst`, `egm-structural`, `egm-style`, `egm-synthesizer`, and `egm-bootstrap-orchestrator`.
* **Evaluation Standards (`resources/document_standards/`)**: `feature-spec`, `implementation-readiness`, `zoom-out`, `heilmeier`, `re-implementation`.
* **Operational Invariants (Golden Rules)**: Artifact-First Delivery, Anti-Glazing Directive, Silent Guard & No Meta, One Question at a Time, Contradiction Auditing, Plain-English Standard.
* **Workflow Deliverables**: `concepts_brief.md`, `docs/designs/*.md`, `goldfish_review_report.md`, `README.md` contracts.

### Step 2: Content & Template Rules
* **Upstream Naming**: Keep persona IDs (`egm-*`) and paths (`resources/document_standards/`) aligned verbatim with `google/elephant-goldfish-model`.
* **Version Handling**: Never hardcode `subtitle:` in `egm-card.typ`; manage `vYYYY.MM.DD` in [`VERSION`](../../../VERSION) via [`sync-card-versions`](../sync-card-versions/SKILL.md).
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

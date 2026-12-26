<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Greenfield Reference Card Scaffolds

Reusable starter templates for [`greenfield-ref-card`](../SKILL.md). Replace `<slug>`, `<Tool Name>`, and placeholder content with verified material from Phase 1–2.

---

## 1. 1-Page Handout Card (`src/<slug>/<slug>-card.typ`)

```typst
// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "<Tool Name> Reference Card",
  tool-key: "<slug>", // Omit for unversioned concepts/methodologies
  font-size: 7.0pt,
  raw-size: 6.4pt,
  leading: 0.35em,
  spacing: 0.28em,
  card-gap: 6.0pt,
)

#two-col[
  #card("Core Commands")[
    #ref-table(
      columns: (1.50fr, 3.00fr),
      headers: ("Command", "Action & Execution Contract"),
      [`<cmd> <arg>`], [*Verb Lead-in*: Concise telegraphic description.],
    )
    #note[*Help*: `<cmd> --help` for full subcommand usage.]
  ]
][
  #card("Configuration & Workflows")[
    #ref-table(
      columns: (1.50fr, 3.00fr),
      headers: ("Setting / Concept", "Behavior & Scope"),
      [`<key>`], [*Verb Lead-in*: Concise telegraphic description.],
    )
  ]
]

// Optional full-width bottom architecture card:
// #arch-card(
//   "Configuration & Workspace Architecture",
//   headers: ("Architecture Item", "Storage Location", "Purpose & Lifecycle Role"),
//   footer-note: [*Summary*: Key workspace/global paths.],
//   [*Config*], [`~/.<slug>/config.toml`], [Global preferences and defaults.],
// )
```

---

## 2. Master Catalog Card (`src/<slug>/<slug>-master-card.typ`)

```typst
// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: master-doc.with(
  title: "<Tool Name> Reference Card",
  tool-key: "<slug>",
)

#two-col[
  #dense-card("All Commands & Flags")[
    #ref-table(
      columns: (1.15fr, 0.35fr, 3.00fr),
      headers: ("Command", "Scope", "Official Description & Workflow"),
      [`<cmd>`], tag-all, [Complete description of command and key flags.],
    )
  ]
][
  #dense-card("Configuration, Paths & Environment")[
    #ref-table(
      columns: (1.25fr, 3.25fr),
      headers: ("Key / Path", "Semantics & Precedence"),
      [`<path>`], [Detailed behavior, defaults, and precedence.],
    )
  ]
]
```

---

## 3. Component Contract README (`src/<slug>/README.md`)

```markdown
<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# <Tool Name> Reference Cards (`src/<slug>`)

## Overview
Source Typst documents defining reference cards for <Tool Name>.

## Interface
- [`<slug>-card.typ`](./<slug>-card.typ): Curated 1-page quick reference handout card covering <key topics>.
<!-- If paired with a master catalog, also include:
- [`<slug>-master-card.typ`](./<slug>-master-card.typ): Comprehensive living master catalog card.
-->
- Shared template dependency: Imports typography components and document styling wrappers from [`../template.typ`](../template.typ).

## Invariants
- **1-Page Handout Constraint**: `<slug>-card.typ` must strictly render as exactly one physical page when compiled with target dimensions (`us-letter`, margins $\ge 0.60\text{ cm}$).
- **Legibility Floor**: Content within `<slug>-card.typ` must maintain a minimum font size of $6.0\text{ pt}$ and zero horizontal text overlaps (`overlaps: 0`) to preserve physical readability.
- **Font Requirements**: Compilation requires bundled fonts in `assets/fonts` (Inter, Roboto, Roboto Mono, Google Sans).

## Side Effects
- Compilation produces PDF build artifacts in the repository output directory:
  - `pdfs/<slug>-card.pdf`

## Verification
- Run: `make <slug>`
- Run: `make verify`
```

---

## 4. `tool-versions.toml` & `Makefile` Snippets

### `tool-versions.toml`
```toml
# <Tool Name>: <official releases or changelog URL>
[<slug>]
label = "<Tool Name>"
version = "X.Y.Z"
# cli_version = "A.B.C" # Optional: only when CLI ships on a separate track
```

### `Makefile`
```makefile
# 1. Add to HANDOUT_SPECS (alphabetically):
	<slug>:<slug>/<slug>-card.typ \

# 2. If paired, add to MASTER_SPECS (alphabetically):
	<slug>-master:<slug>/<slug>-master-card.typ \

# 3. Add to .PHONY:
        <slug> <slug>-quick \ # (+ <slug>-master if paired)

# 4. Add group/convenience alias:
<slug>: <slug>-quick          # or: <slug>: <slug>-quick <slug>-master

# 5. Add help lines under `help:`:
	@echo "  make <slug>              - Compile <Tool Name> 1-page handout card"
	@echo "  make <slug>-quick        - Compile <Tool Name> 1-page handout card"
	@echo "  make watch-<slug>        - Live watch <Tool Name> handout card"
```

---

## 5. Companion Sync Skill (`sync-<slug>-card/SKILL.md`)

```markdown
---
name: sync-<slug>-card
description: >-
  Audit, update, and synchronize the <Tool Name> reference card (src/<slug>/<slug>-card.typ) against official <Tool Name> documentation, CLI/API references, release notes, and local help output. Use whenever verifying <Tool Name> commands, updating version info, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync <Tool Name> Reference Card

This skill guides agents in auditing, validating, and updating the reference card for **<Tool Name>** at [`src/<slug>/<slug>-card.typ`](../../../src/<slug>/<slug>-card.typ).

---

## 1. Authoritative Documentation Sources

* **Official Documentation**:
  * Overview / Docs: `<official docs URL>`
  * Releases / Changelog: `<releases or changelog URL>`
* **Local CLI Verification** *(if installed)*:
  `<tool> --version`, `<tool> --help`

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Cross-check the official documentation and changelog above to verify all commands, flags, defaults, and deprecations covered on the card.

### Step 2: Content & Template Rules
* **No Deprecated Terms**: Never recommend retired commands except as brief parenthetical migration notes.
* **Version Handling**: Never hardcode `subtitle:` in `.typ` files; manage `vYYYY.MM.DD` in [`VERSION`](../../../VERSION) and update `[<slug>]` in [`tool-versions.toml`](../../../tool-versions.toml).
* **Template Preset**: Preserve `handout-doc` in `src/<slug>/<slug>-card.typ` with clean section titles (no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `<slug>-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`**, **all 4 margins $\ge 18.0\text{ pt}$**, and **zero horizontal text overlaps (`overlaps: 0`)**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

```bash
make <slug>
make verify
make audit
make previews
```
```

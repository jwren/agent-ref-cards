<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Jujutsu (jj) Reference Card

*   **Author:** Jaime Wren
*   **Status:** Approved
*   **Date:** 2026-10-25

--------------------------------------------------------------------------------

## Overview

This updated design defines the architecture, content schema, build pipeline, and contract documentation for a 1-page quick reference handout card for Jujutsu (`jj`). Engineered as a physical desk reference, it addresses the cognitive friction experienced by developers transitioning from Git to Jujutsu in colocated repositories (`jj git init --colocate`).

This revision integrates two essential daily-driver features:
1. **File-Level Restoration & Discard (`jj restore`)**: The direct equivalent to `git restore <file>` and `git checkout -- <file>` to allow developers to discard localized file edits without abandoning entire revisions.
2. **Revision Selector Mappings (`@`, `@-`, `@--`, `trunk()`, `root()`)**: Explicitly mapping Jujutsu's core revision symbols to familiar Git pointers (`HEAD`, `HEAD~1`, `HEAD~2`, `origin/main`, root) so users can parameterize rebase, diff, and new commands without consulting external manuals.

The design maintains strict compliance with the single-page US-Letter print budget ($\ge 0.60\text{ cm}$ margins, $\ge 6.0\text{ pt}$ legibility floor) and updates all associated EGM Peanut and Hay documentation contracts.

## The Problem

Jujutsu introduces fundamental paradigm shifts that break traditional Git muscle memory:
1. **Implicit Working Copy Commits**: Unlike Git's three-state model (working tree, index/staging area, commit history), Jujutsu records every working copy modification continuously in an open commit (`@`). Developers frequently look for `git add` or `git stash` equivalents that do not exist.
2. **Change IDs vs. Commit IDs**: Jujutsu decouples the human-facing logical unit of work (Change ID, stable across rebases and amendments) from the underlying cryptographic hash (Commit ID, volatile). Without visual reference, users struggle to know which identifier to pass to commands.
3. **Commit Modification vs. Advancement**: In Git, `git commit -m "..."` creates a new commit and advances HEAD. In Jujutsu, `jj describe -m "..."` labels the active change in-place without advancing, while `jj new` or `jj commit` creates a child commit.
4. **Operation Log & Reversibility**: Jujutsu records all operations in an append-only log (`jj op log`), allowing fearless rollbacks (`jj undo`), but users accustomed to Git's destructive `git reset --hard` or reflog gymnastics are unaware of these non-destructive recovery primitives.
5. **The File Discard Trap**: Transitioning Git users habitually rely on `git restore <file>` or `git checkout -- <file>`. Without `jj restore` on the cheat sheet, the only visible discard command is `jj abandon`, which deletes the *entire* commit. Users lacked a command to discard edits in a single file or restore an individual file from a parent revision.
6. **Abstract Revision Placeholders (`<rev>`, `<dest>`)**: Commands like `jj rebase -d <dest>`, `jj diff -r <rev>`, and `jj new <rev>` require specifying revision targets. Without an explicit cheat sheet mapping `@` to `HEAD`, `@-` to `HEAD~1`, and `trunk()` to `origin/main`, developers are blocked from executing history operations.

## Goals

*   **1-Page Handout Compliance**: Deliver `src/jj/jj-card.typ` consuming `src/template.typ` that compiles cleanly to `pdfs/jj-card.pdf` strictly on a single physical US-Letter page ($\ge 0.60\text{ cm}$ print margins, $\ge 6.0\text{ pt}$ legibility floor).
*   **Git-to-JJ Migration Matrix**: Include a high-density 10-row direct comparison table mapping daily Git operations (`status`, `add`, `commit`, `amend`, `checkout -b`, `checkout`, `stash`, `rebase -i`, `reset --hard`, and `restore`) to their Jujutsu equivalents and highlighting conceptual differences.
*   **Essential Daily Command Catalog**: Document core commands for repository colocation (`jj git init --colocate`), inspecting status/graph, creating/describing changes, squashing/splitting revisions, file-level restoration (`jj restore`), managing bookmarks (`jj bookmark`), synchronizing with remotes (`jj git fetch/push`), and non-destructive rollbacks (`jj undo`, `jj op restore`).
*   **Revision Selector Cheat Sheet**: Add a dedicated 5-row card mapping Jujutsu revision selectors (`@`, `@-`, `@--`, `trunk()`, `root()`) to standard Git pointers (`HEAD`, `HEAD~1`, `HEAD~2`, `origin/main`, initial commit).
*   **Automated Verification**: Wire `make jj`, `make jj-quick`, `make watch-jj` into `Makefile` and include the card in `make verify`.
*   **EGM Contract Compliance**: Maintain the leaf component contract `src/jj/README.md` (Peanut) and repository blueprints `src/README.md` and `README.md` (Hay).

## Non-Goals

*   **Comprehensive Revset Manual**: Exclude complex revset expressions (functional predicates, custom revset aliases, recursive traversals), restricting revset mentions to fundamental revision symbols (`@`, `@-`, `trunk()`, `root()`).
*   **Multi-Page Master Catalog**: A multi-page comprehensive catalog is deferred to future work.
*   **Configuration Scripting**: Exclude `~/.config/jj/config.toml` syntax, custom prompt configurations, and internal backend storage engine tuning.
*   **Standalone (Non-Git) Jujutsu Backends**: Focus exclusively on Git-colocated workflows.

## Critical User Journeys (CUJs)

### CUJ 1: Daily Feature Branching & Development
*   **Given**: A developer working in a Git-colocated repository using Jujutsu.
*   **When**: The developer begins a new task, modifies files, labels the change, and advances to a new revision.
*   **Then**: The reference card guides them to run `jj describe -m "..."` followed by `jj new` (or `jj commit -m "..."`), avoiding obsolete `git add` and `git stash` habits.

### CUJ 2: History Editing & Amending
*   **Given**: An open change with pending edits that should be incorporated into the parent commit.
*   **When**: The developer looks up the command to fold working copy edits backward.
*   **Then**: The card directs them to `jj squash` (replacing `git commit --amend` and interactive rebase), documenting stable Change IDs and clean operation recovery.

### CUJ 3: Remote Synchronization & Bookmarks
*   **Given**: A feature ready for code review on GitHub or GitLab.
*   **When**: The developer needs to push their change as a named remote branch.
*   **Then**: The card outlines `jj bookmark create <name>` and `jj git push`, clearly noting the correspondence between Jujutsu bookmarks and Git branches.

### CUJ 4: Fearless Recovery from Errors
*   **Given**: An accidental rebase or unwanted history modification.
*   **When**: The developer needs to undo the command without losing data.
*   **Then**: The card provides `jj undo` and `jj op restore <op-id>`, restoring repository state without reflog manipulation.

### CUJ 5: Discarding File Edits without Losing the Commit
*   **Given**: A developer with multiple modified files in active change `@`.
*   **When**: The developer wants to discard unwanted changes in a single file while keeping edits in other files.
*   **Then**: The card directs them to `jj restore <path>`, cleanly resetting the file to `@-` without abandoning the commit.

### CUJ 6: Rebasing onto Upstream Integration Head
*   **Given**: A feature branch ready to be rebased onto latest upstream changes.
*   **When**: The developer checks the card for how to rebase onto `origin/main`.
*   **Then**: The card outlines `jj rebase -d 'trunk()'`, connecting `trunk()` to `origin/main` / `upstream/master`.

--------------------------------------------------------------------------------

## Technical Plan (Architecture)

### 1. Spatial Partitioning & Card Layout Architecture

The updated layout organizes the reference card into 6 cards across the two-column grid (`columns: (1.02fr, 0.98fr)`), maintaining visual balance:

```mermaid
graph TD
    subgraph "Column 1 (Left - 22 Rows Budget)"
        C1["Card 1: Architectural Mental Model<br/>(4 entries: Working Copy @, Change vs Commit ID, Op Log, Conflicts)"]
        C2["Card 2: Daily Driver Command Reference<br/>(13 entries: Status/Graph, Creation, Editing, + jj restore)"]
        C6["Card 6: Primary Revision Selectors & Git Pointers<br/>(5 entries: @, @-, @--, trunk(), root())"]
    end
    subgraph "Column 2 (Right - 20 Rows Budget)"
        C3["Card 3: Git-to-JJ Direct Translation<br/>(10-row matrix: + git restore mapping)"]
        C4["Card 4: Remote Synchronization & Bookmarks<br/>(6 entries: jj git init --colocate, bookmarks, git push/fetch)"]
        C5["Card 5: Safe Recovery & Conflict Handling<br/>(4 entries: jj undo, jj op log, jj op restore, jj resolve)"]
    end
    C1 --> C2 --> C6
    C3 --> C4 --> C5
```

### 2. Component Specifications

#### Column 1: Core Mechanics, Daily Commands & Revision Selectors
1. **Architectural Metaphors & Mental Model** (4 rows):
   - `[@] The Working Copy`: Continuously recorded open commit; staging area and manual stashes are eliminated.
   - `Change ID vs. Commit ID`: Stable human identifier that persists across mutations vs. cryptographic commit hash.
   - `Operation Log`: Append-only ledger recording all repository mutations; enables deterministic time travel.
   - `First-Class Conflicts`: Conflicts are valid commit states; rebases never pause or drop into interactive conflict prompts.
2. **Daily Driver Command Reference** (13 rows):
   - *Status & Graph*: `jj status` (`jj st`), `jj log`, `jj diff -r <rev>`, `jj show <rev>`.
   - *Creating & Advancing*: `jj describe -m "..."`, `jj new <rev>`, `jj commit -m "..."`.
   - *History Editing*: `jj squash`, `jj split`, `jj rebase -d <dest>`, `jj edit <rev>`, `jj abandon <rev>`.
   - *File Restoration*: `jj restore [<paths>]`: Discard uncommitted file changes (restores from `@-`); use `--from <rev>` to pull files from a specific revision.
3. **Primary Revision Selectors & Git Pointers (Card 6)**:
   - Dedicated 5-row table mapping Jujutsu revision selectors to Git pointers:
     | Selector / Symbol | Git Equivalent | Target Revision / Meaning |
     | :--- | :--- | :--- |
     | `[@]` | `HEAD` | Active working copy revision |
     | `[@-]` | `HEAD~1` / `HEAD^` | Immediate parent commit |
     | `[@--]` | `HEAD~2` / `HEAD^^` | Grandparent commit |
     | `[trunk()]` | `origin/main` | Default remote integration branch head |
     | `[root()]` | `(Initial commit)` | Repository root / empty genesis commit |

#### Column 2: Translation Matrix, Sync & Recovery
4. **Git-to-JJ Direct Translation Matrix** (10 rows):
   - Added mapping: `git restore <file>` -> `jj restore <file>` with note: `Discards uncommitted file edits (restores from @-)`.
   - Existing 9 mappings: status, add, commit, amend, checkout -b, checkout, stash, rebase -i, reset --hard.
5. **Bookmarks & Remote Synchronization (Git Colocation)** (6 rows):
   - `jj git init --colocate`, `jj bookmark create/set/list`, `jj git fetch`, `jj git push`.
6. **Safe Recovery & Conflict Handling** (4 rows + note):
   - `jj undo`, `jj op log`, `jj op restore <op-id>`, `jj resolve`.
   - Note: *Changes are first-class • Operations are reversible • Branches are bookmarks.*

### 3. Build & Automated Layout Verification
- Recompile via `make jj` (`typst compile --root . --font-path assets/fonts src/jj/jj-card.typ pdfs/jj-card.pdf`).
- Verify strict 1-page layout enforcement via `make verify`.
- Ensure all fonts remain within print usability floor ($\ge 6.0\text{ pt}$ for annotations/tags, $\ge 7.0\text{ pt}$ for table content, $\ge 8.8\text{ pt}$ for headers).

--------------------------------------------------------------------------------

## Alternatives Considered

### Alternative A: Embedding Revision Selectors inside Card 1 (Mental Model) or as Footnotes
*   **Pros**: Conserves a marginal amount of vertical container padding by avoiding an independent card wrapper.
*   **Cons**: Compresses distinct concepts together. Architectural metaphors (why changes are immutable, how the op log works) explain the system, whereas revision selectors (`@-`, `trunk()`) are practical syntax tools passed to daily commands. Blending them impairs scannability.
*   **Reason for Rejection**: A standalone Card 6 with a clean 3-column table provides immediate visual orientation when developers need to look up how to target `HEAD~1` or `origin/main`.

### Alternative B: Documenting Full Revset Operators (`x::y`, `x..y`, `all()`, `mine()`)
*   **Pros**: Provides comprehensive syntax coverage for complex multi-commit queries and graph filtering.
*   **Cons**: Overwhelms the quick reference with niche query logic, exceeding the user's explicit boundary ("not too much knowledge that's too deep") and causing page overflow that fails `make verify`.
*   **Reason for Rejection**: Daily workflows overwhelmingly require only immediate parent navigation (`@-`, `@--`) and upstream base targeting (`trunk()`). Restricting the card to these 5 foundational symbols maximizes daily utility without clutter.

### Alternative C: Omitting `jj restore` from Daily Driver Commands (Only placing in Translation Matrix)
*   **Pros**: Saves 1 row in Column 1.
*   **Cons**: Leaves native Jujutsu command reference without a file-level discard primitive, leading users to mistakenly assume `jj abandon` is the only way to revert edits.
*   **Reason for Rejection**: Both tables must stay conceptually aligned; the command belongs in both the command reference and the translation matrix.

--------------------------------------------------------------------------------

## Detailed Implementation Plan

### Target Files to Modify

#### 1. `src/jj/jj-card.typ` (Modify)
*   **Type / Scope**: Typst Document Source (`us-letter`, 1-page printable reference card).
*   **Rationale**: Integrates `jj restore`, adds the new 6th card for revision selectors, updates the translation table, and tunes vertical spacing to guarantee 1-page compliance.
*   **Proposed Changes**:
    - In Card 2 (*Daily Driver Command Reference*), insert `jj restore [<paths>]` with description: `*Discard / Restore File*: Reset file to @- parent state; use --from <rev> to pull from a specific revision.`.
    - Below Card 2 in Column 1, add Card 6 (*Primary Revision Selectors & Git Pointers*):
      - Inset: `(x: 3.4pt, top: 2.8pt, bottom: 2.8pt)`.
      - Table columns: `(1.10fr, 1.40fr, 2.00fr)`.
      - Headers: `([*JJ Selector*], [*Git Equivalent*], [*Target Revision / Meaning*])`.
      - 5 rows:
        - `[@]` -> `HEAD` -> `Active working copy revision`
        - `[@-]` -> `HEAD~1` / `HEAD^` -> `Immediate parent commit`
        - `[@--]` -> `HEAD~2` / `HEAD^^` -> `Grandparent commit`
        - `[trunk()]` -> `origin/main` -> `Default remote integration branch head`
        - `[root()]` -> `(Initial commit)` -> `Repository root / empty genesis commit`
    - In Card 3 (*Git-to-JJ Direct Translation Matrix*), insert row:
      - `git restore <file>` -> `jj restore <file>` -> `Discards uncommitted file edits (restores from @-)`.
    - Adjust inter-card spacers from `#v(4.0pt)` to `#v(3.0pt)` or `#v(3.5pt)` to ensure seamless vertical fit within US-Letter height.

#### 2. `src/jj/README.md` (Modify)
*   **Type / Scope**: EGM Component Package Contract (Peanut).
*   **Rationale**: Formally updates the package contract to document `jj restore` and revision selector mapping.
*   **Proposed Changes**:
    - Update interface description to state that `jj-card.typ` covers file restoration (`jj restore`) and primary revision selector mappings (`@`, `@-`, `trunk()`).

#### 3. `docs/designs/jj_reference_card.md` (Modify)
*   **Type / Scope**: Formal Technical Design Specification.
*   **Rationale**: Captures the complete revised design specification for persistent reference.
*   **Proposed Changes**:
    - Overwrite with finalized content from `design_draft.md`.

#### 4. `docs/designs/SITEMAP.md` (Modify)
*   **Type / Scope**: Design Documents Catalog.
*   **Rationale**: Updates the design sitemap with latest summary and revision scope.

#### 5. `concepts_brief.md` (Modify)
*   **Type / Scope**: Living Ideation Brief.
*   **Rationale**: Maintains alignment between upstream concepts and active implementation.

---

### Verification Plan

*   **Compilation Build**:
    ```bash
    make jj
    ```
    Validates that the updated Typst source compiles cleanly to `pdfs/jj-card.pdf` without warnings or syntax errors.

*   **1-Page Layout Verification**:
    ```bash
    make verify
    ```
    Executes automated page count auditing across all reference cards to assert that `pdfs/jj-card.pdf` strictly remains 1 page.

*   **Visual Ergonomics Inspection**:
    - Re-render 150 PPI preview PNG.
    - Inspect table borders, text alignment, and margin buffers.
    - Open in Google Chrome via `open -a "Google Chrome" pdfs/jj-card.pdf`.

--------------------------------------------------------------------------------

*Drafted with EGM*

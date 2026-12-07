---
name: sync-card-versions
description: >-
  Set and synchronize the calendar-versioned date tag (vYYYY.MM.DD) via the root VERSION file shared by all Typst reference cards (src/*/*-card.typ), verify 1-page handout constraints and font/margin audits, rebuild output PDFs in pdfs/, and mark finalized releases with a signed Git tag. Use whenever bumping card version dates after content updates, synchronizing versions across all cards, or preparing a fresh PDF release build.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Reference Card Versions (`vYYYY.MM.DD`)

This skill manages the calendar-versioned date tag (`vYYYY.MM.DD`) stored in the single root [`VERSION`](../../../VERSION) file, verifies 1-page handout integrity and typography/margin usability, rebuilds all output PDFs in `pdfs/`, and marks finalized release commits with a signed Git tag.

---

## 1. Version Format & Single Source of Truth

* **Version Format**: `vYYYY.MM.DD` using zero-padded month and day from the current local date (e.g. `v2026.12.06`), or an explicit date requested by the user.
* **Single Source of Truth (`VERSION`)**: The root [`VERSION`](../../../VERSION) file holds the sole canonical version string (one line, e.g. `v2026.12.06`).
  * [`src/template.typ`](../../../src/template.typ) reads it automatically via `#let default-version = read("/VERSION").trim()` and passes it as the default `subtitle:` for `ref-doc`.
  * Individual `src/*/*-card.typ` files should **omit** `subtitle:` unless intentionally pinning a per-card override.
  * [`Makefile`](../../../Makefile) lists `VERSION` as a prerequisite on every PDF target so updating `VERSION` automatically rebuilds all PDFs.
* **PDF Metadata Propagation**: Because `ref-doc` in `src/template.typ` embeds `subtitle` inside `#set document(description: ...)`, updating `VERSION` automatically updates both the visible subtitle and the PDF's embedded `Subject`/`Description` metadata across all cards.

---

## 2. Step-by-Step Workflow

### Step 1: Check Current Version & Any Per-Card Overrides
1. Determine the target version string (`vYYYY.MM.DD`) from the current local date (`date +v%Y.%m.%d`) unless the user specified a different date.
2. Inspect `VERSION` and verify no stale hardcoded `subtitle:` overrides exist in individual cards:
   ```bash
   cat VERSION
   grep -n 'subtitle:' src/*/*-card.typ || true
   ```

### Step 2: Update `VERSION`
Write the new version string (`vYYYY.MM.DD`) to the root `VERSION` file (and remove any stale per-card `subtitle:` overrides unless the user explicitly requested a partial bump).

### Step 3: Rebuild & Verify All Cards
1. Rebuild all PDFs and run full 1-page + `>= 6.0pt` font floor + `>= 18.0pt` 4-edge printer margin verification:
   ```bash
   make verify
   ```
2. *(Optional)* Inspect the detailed per-card font and margin breakdown (confirming the rendered version string):
   ```bash
   make audit
   ```

### Step 4: Commit & Create a Signed Version Tag (`vYYYY.MM.DD`) *(when finalizing a release bump)*

> **Jujutsu (`jj`) Note — Always Use a Signed Git Tag (`git tag -s`), NOT `jj bookmark` or `jj tag set`:**
> - `jj bookmark` maps to a mutable Git **branch** (`refs/heads/<name>`), not a release tag.
> - `jj tag set` creates an *unsigned* lightweight Git tag.
> - In a colocated `jj` + Git repository, always create a **signed annotated Git tag** with `git tag -s`. Jujutsu automatically imports the tag (visible in `jj tag list`) while preserving the cryptographic signature.

1. **Commit the version bump** with a concise, imperative commit message (`jj commit` automatically applies your configured SSH/GPG commit signature):
   ```bash
   jj commit -m "cards: Bump VERSION to vYYYY.MM.DD

   Update the shared calendar-versioned date tag in VERSION for all
   reference cards and embedded PDF document metadata.

   Tested: Ran make verify (all PDFs rebuilt; 1-page, font, and margin audits pass)."
   jj bookmark set main -r @-
   ```
   *(Plain Git equivalent: `git commit -S -m "..."`.)*
2. **Create a signed annotated Git tag** pointing at the synced `main` commit:
   ```bash
   git tag -s vYYYY.MM.DD -m "Release vYYYY.MM.DD" main
   ```
   *(If a tag for today's date already exists, confirm with the user before replacing it with `git tag -s -f`.)*
3. **Verify the tag signature and Jujutsu import**:
   ```bash
   git tag -v vYYYY.MM.DD
   jj tag list
   ```

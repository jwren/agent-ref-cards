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
* **Single Source of Truth (`VERSION` & `tool-versions.toml`)**:
  * Root [`VERSION`](../../../VERSION) holds the shared card calendar version (`vYYYY.MM.DD`).
  * Root [`tool-versions.toml`](../../../tool-versions.toml) holds the latest upstream release version for each software tool (`agy`, `claude`, `codex`, `grok-build`, `jj`, with optional `cli_version` when a tool's CLI ships on a separate version track).
  * [`src/template.typ`](../../../src/template.typ) reads both automatically (`read("/VERSION")` and `toml("/tool-versions.toml")`) and formats `vYYYY.MM.DD • <Tool> vX.Y.Z` whenever a card passes `tool-key:` (non-tool cards like `egm-card.typ` omit `tool-key` and render just `vYYYY.MM.DD`).
  * Individual `src/*/*-card.typ` files should **omit** `subtitle:` unless intentionally pinning a per-card override.
  * [`Makefile`](../../../Makefile) lists both `VERSION` and `tool-versions.toml` in `COMMON_DEPS` so updating either automatically rebuilds all PDFs and previews.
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

### Step 2: Update `VERSION` & Verify `tool-versions.toml`
1. Write the new version string (`vYYYY.MM.DD`) to the root `VERSION` file (and remove any stale per-card `subtitle:` overrides unless the user explicitly requested a partial bump).
2. Verify each tool entry in [`tool-versions.toml`](../../../tool-versions.toml) matches the latest upstream release (not just locally installed binaries) and include the tool version summary in the release commit message, signed tag annotation, and GitHub Release notes.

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
4. **Push the signed tag to trigger the automated Draft GitHub Release**:
   ```bash
   git push origin vYYYY.MM.DD
   ```
   Pushing a `vYYYY.MM.DD` tag automatically triggers `.github/workflows/release.yml`, which validates tag/`VERSION` parity and GitHub cryptographic tag verification, runs `make test-scripts` + `make verify`, builds release notes from `release-cards.toml` and `tool-versions.toml`, and stages (or updates) a **Draft GitHub Release** with only the allowlisted 1-page handout PDFs from [`release-cards.toml`](../../../release-cards.toml) (it refuses to mutate an already-published release). Review the draft under **GitHub → Releases** and click **Publish release**.

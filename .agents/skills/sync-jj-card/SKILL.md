---
name: sync-jj-card
description: >-
  Audit, update, and synchronize the Jujutsu (jj) reference card (src/jj/jj-card.typ) against official Jujutsu documentation, CLI commands, revset functions/operators, Git colocation defaults, and local jj CLI help output. Use whenever verifying jj commands, replacing deprecated aliases (e.g. backout -> revert, branch -> bookmark), updating revset syntax, or maintaining 1-page Typst typesetting compliance.
---

<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Sync Jujutsu (`jj`) Reference Card

This skill guides agents in auditing, validating, and updating the single-page printable reference card for **Jujutsu (`jj`)** located at [`src/jj/jj-card.typ`](../../../src/jj/jj-card.typ).

---

## 1. Authoritative Documentation Sources

Cross-check official Jujutsu docs alongside the locally installed `jj` binary:

* **Jujutsu Documentation**:
  * CLI Reference: `https://docs.jj-vcs.dev/latest/cli-reference/`
  * Revsets Language: `https://docs.jj-vcs.dev/latest/revsets/`
  * Git Comparison: `https://docs.jj-vcs.dev/latest/git-comparison/`
  * Bookmarks & Git Colocation: `https://docs.jj-vcs.dev/latest/bookmarks/` and `https://docs.jj-vcs.dev/latest/git-compatibility/`
  * Changelog & Releases: `https://docs.jj-vcs.dev/latest/changelog/` and `https://github.com/jj-vcs/jj/releases`
* **Local CLI Verification** *(if `jj` is installed)*:
  `jj --version`, `jj help`, `jj <subcommand> --help` (e.g. `jj git init --help`, `jj revert --help`, `jj rebase --help`, `jj bookmark --help`).

---

## 2. Audit & Verification Workflow

### Step 1: Research Current Release Specifications
Inspect the latest Jujutsu changelog, CLI docs, and local `jj help` output to verify:

* **Daily Commands & Deprecations**: `status` (`st`), `log`, `diff`, `show`, `describe` (`desc`), `new`, `commit` (`ci`), `squash`, `absorb`, `restore`, `split`, `rebase` (`-o`/`-b`/`-s`/`-r`/`-A`/`-B`), `edit`, `revert` (replaces retired `backout`), `abandon`, `arrange`.
* **Revset Functions & Built-ins**: `trunk()`, `root()`, `all()`, `mutable()`, `immutable()`, `mine()`, `author()`, `empty()`, `merges()`, `conflicts()`, `divergent()`, `heads()`, `roots()`, `fork_point()`, `ancestors()`, `descendants()`, `reachable()`, `bookmarks()`, `tags()`, `description()`, `files()`, `diff_lines()`, `present()`, `latest()`.
* **Revset Symbols, Operators & Precedence**: `@`, `<ws>@`, `<name>@<remote>`, `x-`/`x+`, `::x`/`..x`, `x::`/`x..`, `x::y`, `x..y`, `|`, `&`, `~`, `kind:pattern` (`glob:`, `exact:`, `substring:`, `regex:`, `-i`) and operator precedence order.
* **Git-to-JJ Matrix & Colocation**: Confirm `jj git init` default colocation behavior (`--no-colocate` opt-out), `jj workspace add --[no-]colocate`, `jj bookmark set`/`advance`/`list` (backwards/sideways moves allowed by default as of `v0.48.0`), `jj git fetch`, and `jj git push` flags (`-b`, `-c @`, `--named`).
* **Recovery & Conflicts**: `jj undo`, `jj redo` (`--allow-cross-workspace`), `jj op log`, `jj evolog`, `jj op restore`, `jj op revert`, `jj resolve`, `jj converge`.

### Step 2: Content & Template Rules
* **No Deprecated Terms**: Never recommend retired commands (`jj branch`, `jj backout`, `jj checkout`) except as brief parenthetical migration notes.
* **Version Handling**: Never hardcode `subtitle:` in `jj-card.typ`; manage `vYYYY.MM.DD` in [`VERSION`](../../../VERSION) and update `[jj]` in [`tool-versions.toml`](../../../tool-versions.toml) to the latest upstream release during sync audits.
* **Template Preset**: Preserve `handout-doc` in `src/jj/jj-card.typ` with clean section titles (no numeric prefixes).

### Step 3: Typography & Print Compliance
Follow [`usability-of-cards`](../usability-of-cards/SKILL.md):
* `jj-card.typ` must render on **exactly 1 US Letter page**, with **zero glyphs below `6.0pt`**, **all 4 margins $\ge 18.0\text{ pt}$**, and **zero horizontal text overlaps (`overlaps: 0`)**.
* Condense prose telegraphically rather than shrinking fonts below `6.0pt`.

---

## 3. Build & Verification Commands

Run from the repository root via [`Makefile`](../../../Makefile):

```bash
# 1. Compile the Jujutsu reference card
make jj

# 2. Verify 1-page count, >= 6.0pt font floor, and >= 18.0pt 4-edge margins
make verify

# 3. Inspect verbose per-card font hierarchy & margin breakdown
make audit

# 4. Refresh README preview PNG if jj-card.typ changed
make previews
```

// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Jujutsu (jj) Quick Reference Card",
  subtitle: "Git-Compatible Distributed Version Control • Mental Models, Workflows, Revsets & Git Migration",
  font-size: 7.3pt,
  raw-size: 6.4pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.60cm, bottom: 1.05cm),
  leading: 0.34em,
  spacing: 0.26em,
)

#two-col(columns: (1.02fr, 0.98fr))[
  #card("Architectural Mental Model (The Paradigm Shifts)")[
    #ref-table(
      columns: (1.10fr, 3.40fr),
      headers: ("Concept / Model", "Paradigm Shift & Core Mental Model"),
      [*`[@]` Working Copy*], [*Continuously Auto-Committed*: Working copy edits are instantly recorded in an open commit. Staging (`git add`) and stash (`git stash`) are obsolete.],
      [*Change vs Commit ID*], [*Decoupled Identifiers*: Stable Change ID (`kkmpptxz`) persists across amendments and rebases; Commit ID (hash) updates on every mutation.],
      [*Operation Log*], [*Reversible Time Travel*: Every repository command appends to an audit log (`jj op log`). Enables fearless, deterministic undo (`jj undo`).],
      [*First-Class Conflicts*], [*Async Conflict States*: Conflicts do not halt rebases or discard work; conflicts are recorded inside commits and resolved when convenient.]
    )
  ]

  #v(3.0pt)

  #card("Daily Driver Command Reference")[
    #ref-table(
      columns: (1.30fr, 3.20fr),
      headers: ("Command / Action", "Workflow Phase & Execution Contract"),
      [`jj status` / `jj st`], [*Inspect Status*: View working copy modifications, current `@` Change ID, parent commit, and conflict status.],
      [`jj log`], [*View Commit Graph*: Topological graph showing Change IDs, Commit IDs, bookmarks, and commit descriptions.],
      [`jj diff`], [*Inspect Diffs*: Compare working copy against parent; pass `-r <rev>` to view diffs between any two revisions.],
      [`jj show <rev>`], [*Show Revision*: Display commit details, author metadata, description, and file changes for a specific revision.],
      [`jj describe -m "..."`], [*Label Change*: Set or update description on active working copy `@` in-place without creating a new commit.],
      [`jj new [<rev>]`], [*Advance Work*: Finalize current commit and open a new empty working copy revision (default parent: current `@`).],
      [`jj commit -m "..."`], [*Describe & Advance*: Describe active change and immediately advance to a new working copy in one atomic step.],
      [`jj squash`], [*Fold Backward*: Move changes from working copy into parent commit; use `-i` for interactive file selection.],
      [`jj absorb`], [*Auto-Absorb Stack*: Automatically route each modified hunk in `@` into the mutable ancestor that last touched those lines.],
      [`jj restore [<paths>]`], [*Discard / Restore File*: Reset file to `@-` parent state; use `--from <rev>` to pull from a specific revision.],
      [`jj split`], [*Partition Change*: Interactively divide current revision into two or more distinct, sequential commits.],
      [`jj rebase -d <dest>`], [*Move History*: Rebase revision (and its descendants) onto a new destination commit target.],
      [`jj edit <rev>`], [*Modify Past Revisions*: Set an existing historical revision as the active working copy `@` to edit directly.],
      [`jj abandon [<rev>]`], [*Discard Revision*: Remove commit from history; children automatically re-parent onto commit ancestors.]
    )
  ]

  #v(3.0pt)

  #card("Revset Functions & Built-in Selectors")[
    #ref-table(
      columns: (1.30fr, 1.10fr, 2.10fr),
      headers: ("Revset Function", "Git Equivalent", "Target Revision Set & Filtering Contract"),
      [`trunk()`], [`origin/main`], [*Integration Head*: Head of default branch (`main`/`master`) on `upstream` or `origin`.],
      [`root()` / `all()`], [*(Genesis)* / `--all`], [*Bounds*: Virtual genesis commit (`root()`) or all visible repo commits (`all()`).],
      [`mutable()` / `immutable()`], [*(Local / Locked)*], [*Rewrite Safety*: Editable commits (`~immutable()`) vs locked trunk/tags.],
      [`mine()` / `author(p)`], [`--author=p`], [*Authorship*: Revisions authored by current user (`mine()`) or matching name/email `p`.],
      [`empty()` / `merges()`], [*(No diff)* / `--merges`], [*Commit Shape*: Revisions modifying no files (`empty()`) or merge commits (`merges()`).],
      [`conflicts()` / `divergent()`], [*(Unmerged)*], [*Anomalies*: Revisions with unresolved merge conflicts or divergent Change IDs.],
      [`heads(x)` / `roots(x)`], [*(Tips / Bases)*], [*Set Boundaries*: Tip-most (`x ~ ::x-`) or base-most (`x ~ x+::`) commits in set `x`.],
      [`fork_point(x)`], [`git merge-base`], [*Common Base*: Greatest common ancestor(s) where commits in set `x` diverged.],
      [`ancestors(x, d)`], [`x~d..x`], [*Depth-Limited*: Ancestors of `x` up to depth `d` (also `descendants(x, d)`).],
      [`reachable(s, d)`], [*(Subgraph walk)*], [*Scoped Stack*: Commits connected to `s` within domain `d` (e.g., `mutable()`).],
      [`bookmarks([p])` / `tags([p])`], [`--branches` / `--tags`], [*Ref Targets*: All local bookmark or tag targets matching optional pattern `p`.],
      [`description(p)` / `files(p)`], [`--grep` / `-- <path>`], [*Content Filter*: Match commit text (`description`), line diffs (`diff_lines`), or paths (`files`).],
      [`present(x)` / `latest(x, n)`], [*(Safe ref)* / `-n`], [*Utilities*: Return `none()` if `x` is missing (`present`); newest `n` commits (`latest`).]
    )
    #note(top-spacing: 2.5pt, size: 6.5pt)[*Idioms*: `trunk()..@` (branch) • `(trunk()..@)::` (with children) • `mutable() & ~empty()`]
  ]
][
  #card("Revset Symbols & Operators")[
    #ref-table(
      columns: (1.20fr, 1.12fr, 2.18fr),
      headers: ("Symbol / Operator", "Git / Set Equiv.", "Resolution, DAG Traversal & Set Semantics"),
      [`@` / `<ws>@`], [`HEAD` / worktree], [*Working Copy*: Active workspace commit (`@`) or named workspace commit (`<ws>@`).],
      [`<change>` / `<id>`], [`<sha>` prefix], [*Identifier*: Unique prefix of stable Change ID (`kkmp`) or Commit hash; `/n` selects divergent offset.],
      [`<name>@<remote>`], [`<remote>/<ref>`], [*Named Ref*: Local tag/bookmark or remote ref (`main@origin`). Priority: Tag $arrow.r$ Bookmark $arrow.r$ ID.],
      [`x-` / `x+`], [`x^` / *(Child step)*], [*Parent / Child*: Immediate parent (`x-`) or child (`x+`); chainable (`@--` = grandparent).],
      [`::x` / `..x`], [`x` *(ancestors)*], [*Ancestors*: All ancestors up to and including `x` (`::x` includes `root()`; `..x` excludes `root()`).],
      [`x::` / `x..`], [*(Descendants)*], [*Descendants / Post*: `x` and all descendants (`x::`), or all commits *not* ancestors of `x` (`x..`).],
      [`x::y`], [`--ancestry-path`], [*DAG Lineage Range*: Descendants of `x` that are also ancestors of `y` (`x:: & ::y`, inclusive).],
      [`x..y`], [`x..y`], [*Ancestor Difference*: Ancestors of `y` that are *not* ancestors of `x` (`::y ~ ::x`).],
      [`x | y` / `x & y`], [*Union / Intersect*], [*Boolean Set Logic*: Revisions in either set (`|` OR) or in both sets (`&` AND).],
      [`x ~ y` / `~x`], [`x ^y` / `--not x`], [*Difference / Negate*: Revisions in `x` excluding `y` (`x ~ y`), or all revisions except `x` (`~x`).],
      [`kind:pattern`], [`--grep` / glob], [*Pattern Prefix*: `glob:` (default), `exact:`, `substring:`, `regex:` (append `-i` for case-insensitive).]
    )
    #note(top-spacing: 2.0pt, size: 6.5pt)[*Precedence (High $arrow.r$ Low)*: `f(x)` $arrow.r$ `x-`/`x+` $arrow.r$ `kind:p` $arrow.r$ `::`/`..` $arrow.r$ `~x` $arrow.r$ `&`/`~` $arrow.r$ `|`]
  ]

  #v(3.0pt)

  #card("Git-to-JJ Direct Translation Matrix")[
    #ref-table(
      columns: (1.20fr, 1.35fr, 1.95fr),
      headers: ("Git Operation", "Jujutsu Equivalent", "Key Behavioral Difference"),
      [`git status`], [`jj st` / `jj status`], [Shows active `@` commit metadata automatically],
      [`git add <file>`], [*(None needed)*], [Working directory edits are auto-recorded],
      [`git commit -m`], [`jj describe -m`], [Updates active change; does not advance],
      [`git commit --amend`], [`jj squash`], [Folds edits into parent without index steps],
      [`git restore <file>`], [`jj restore <file>`], [Discards uncommitted file edits (resets to `@-`)],
      [`git checkout -b <bnum>`], [`jj new; jj bookmark`], [Separates commit creation from naming],
      [`git checkout <rev>`], [`jj new` / `jj edit`], [`new` branches off; `edit` edits in-place],
      [`git stash [pop]`], [`jj new` / `jj squash`], [Stash is obsolete; open change or squash],
      [`git rebase -i`], [`jj rebase` / `jj split`], [Direct atomic CLI replaces editor scripts],
      [`git reset --hard`], [`jj undo` / `jj abandon`], [Non-destructive recovery via operation log]
    )
  ]

  #v(3.0pt)

  #card("Bookmarks & Remote Synchronization (Git Colocation)")[
    #ref-table(
      columns: (1.62fr, 2.88fr),
      headers: ("Command", "Remote & Bookmark Semantics"),
      [`jj git init --colocate`], [*Colocate Repo*: Initialize Jujutsu repo inside existing Git working directory.],
      [`jj bookmark create <name>`], [*Create Bookmark*: Define named pointer tracking a revision (maps to Git branch).],
      [`jj bookmark list`], [*List Bookmarks*: List all tracked local bookmarks and remote branch targets.],
      [`jj git fetch`], [*Fetch Remote*: Pull updates from Git remotes without modifying active `@` working copy.],
      [`jj git push`], [*Push Remote*: Push tracked bookmarks and associated revisions to remote Git repository.]
    )
  ]

  #v(3.0pt)

  #card("Safe Recovery & Conflict Handling")[
    #ref-table(
      columns: (1.25fr, 3.25fr),
      headers: ("Command", "Recovery & Conflict Resolution"),
      [`jj undo`], [*Undo Command*: Instantly revert repository state to before the last operation.],
      [`jj op log`], [*Operation Audit*: View chronological timeline of operations with unique operation IDs.],
      [`jj op restore <op-id>`], [*Restore State*: Rewind entire repository state to an exact historical snapshot.],
      [`jj resolve`], [*Resolve Conflicts*: Launch external 3-way merge tool to resolve conflict markers in files.]
    )
    #note(top-spacing: 2.5pt, size: 6.8pt)[*Core Principle*: *Changes are first-class • Operations are reversible • Branches are bookmarks.*]
  ]
]

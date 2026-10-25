#import "../template.typ": *

#show: ref-doc.with(
  title: "Jujutsu (jj) Quick Reference Card",
  subtitle: "Git-Compatible Distributed Version Control • Mental Models, Workflows & Git Migration",
  font-size: 7.3pt,
  raw-size: 6.4pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.60cm, top: 0.58cm, bottom: 0.58cm),
  leading: 0.34em,
  spacing: 0.26em,
)

#grid(
  columns: (1.02fr, 0.98fr),
  gutter: 7pt,
  [
    #card(title: "Architectural Mental Model (The Paradigm Shifts)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.10fr, 3.40fr),
        inset: (x: 2.8pt, top: 2.4pt, bottom: 2.0pt),
        headers: ([*Concept / Model*], [*Paradigm Shift & Core Mental Model*]),
        [*`[@]` Working Copy*], [*Continuously Auto-Committed*: Working copy edits are instantly recorded in an open commit. Staging (`git add`) and stash (`git stash`) are obsolete.],
        [*Change vs Commit ID*], [*Decoupled Identifiers*: Stable Change ID (`kkmpptxz`) persists across amendments and rebases; Commit ID (hash) updates on every mutation.],
        [*Operation Log*], [*Reversible Time Travel*: Every repository command appends to an audit log (`jj op log`). Enables fearless, deterministic undo (`jj undo`).],
        [*First-Class Conflicts*], [*Async Conflict States*: Conflicts do not halt rebases or discard work; conflicts are recorded inside commits and resolved when convenient.]
      )
    ]

    #v(3.0pt)

    #card(title: "Daily Driver Command Reference", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.30fr, 3.20fr),
        inset: (x: 2.8pt, top: 2.3pt, bottom: 1.9pt),
        headers: ([*Command / Action*], [*Workflow Phase & Execution Contract*]),
        [`jj status` / `jj st`], [*Inspect Status*: View working copy modifications, current `@` Change ID, parent commit, and conflict status.],
        [`jj log`], [*View Commit Graph*: Topological graph showing Change IDs, Commit IDs, bookmarks, and commit descriptions.],
        [`jj diff`], [*Inspect Diffs*: Compare working copy against parent; pass `-r <rev>` to view diffs between any two revisions.],
        [`jj show <rev>`], [*Show Revision*: Display commit details, author metadata, description, and file changes for a specific revision.],
        [`jj describe -m "..."`], [*Label Change*: Set or update description on active working copy `@` in-place without creating a new commit.],
        [`jj new [<rev>]`], [*Advance Work*: Finalize current commit and open a new empty working copy revision (default parent: current `@`).],
        [`jj commit -m "..."`], [*Describe & Advance*: Describe active change and immediately advance to a new working copy in one atomic step.],
        [`jj squash`], [*Fold Backward*: Move changes from working copy into parent commit; use `-i` for interactive file selection.],
        [`jj restore [<paths>]`], [*Discard / Restore File*: Reset file to `@-` parent state; use `--from <rev>` to pull from a specific revision.],
        [`jj split`], [*Partition Change*: Interactively divide current revision into two or more distinct, sequential commits.],
        [`jj rebase -d <dest>`], [*Move History*: Rebase revision (and its descendants) onto a new destination commit target.],
        [`jj edit <rev>`], [*Modify Past Revisions*: Set an existing historical revision as the active working copy `@` to edit directly.],
        [`jj abandon [<rev>]`], [*Discard Revision*: Remove commit from history; children automatically re-parent onto commit ancestors.]
      )
    ]

    #v(3.0pt)

    #card(title: "Revision Selectors & Revset Pointers", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.10fr, 1.35fr, 2.05fr),
        inset: (x: 2.8pt, top: 2.3pt, bottom: 1.9pt),
        headers: ([*JJ Selector*], [*Git Equivalent*], [*Target Revision / Meaning*]),
        [`@`], [`HEAD`], [Active working copy revision],
        [`@-`], [`HEAD~1` / `HEAD^`], [Immediate parent commit],
        [`@+`], [*(None)*], [Immediate child commit (step forward)],
        [`trunk()`], [`origin/main`], [Default remote integration branch head],
        [`mine()`], [`--author=you`], [All revisions authored by current user],
        [`conflicts()`], [*(None)*], [Revisions with unresolved merge conflicts],
        [`root()`], [`(Initial commit)`], [Repository root / empty genesis commit],
        [`x::y`], [`x` to `y` (inclusive)], [Full DAG range between revisions `x` and `y`]
      )
    ]
  ],
  [
    #card(title: "Git-to-JJ Direct Translation Matrix", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.20fr, 1.35fr, 1.95fr),
        inset: (x: 2.8pt, top: 2.3pt, bottom: 1.9pt),
        headers: ([*Git Operation*], [*Jujutsu Equivalent*], [*Key Behavioral Difference*]),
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

    #card(title: "Bookmarks & Remote Synchronization (Git Colocation)", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.62fr, 2.88fr),
        inset: (x: 2.8pt, top: 2.3pt, bottom: 1.9pt),
        headers: ([*Command*], [*Remote & Bookmark Semantics*]),
        [`jj git init --colocate`], [*Colocate Repo*: Initialize Jujutsu repo inside existing Git working directory.],
        [`jj bookmark create <name>`], [*Create Bookmark*: Define named pointer tracking a revision (maps to Git branch).],
        [`jj bookmark list`], [*List Bookmarks*: List all tracked local bookmarks and remote branch targets.],
        [`jj git fetch`], [*Fetch Remote*: Pull updates from Git remotes without modifying active `@` working copy.],
        [`jj git push`], [*Push Remote*: Push tracked bookmarks and associated revisions to remote Git repository.]
      )
    ]

    #v(3.0pt)

    #card(title: "Safe Recovery & Conflict Handling", title-size: 8.8pt, inset: (x: 3.4pt, top: 2.5pt, bottom: 2.5pt))[
      #ref-table(
        columns: (1.25fr, 3.25fr),
        inset: (x: 2.8pt, top: 2.3pt, bottom: 1.9pt),
        headers: ([*Command*], [*Recovery & Conflict Resolution*]),
        [`jj undo`], [*Undo Command*: Instantly revert repository state to before the last operation.],
        [`jj op log`], [*Operation Audit*: View chronological timeline of operations with unique operation IDs.],
        [`jj op restore <op-id>`], [*Restore State*: Rewind entire repository state to an exact historical snapshot.],
        [`jj resolve`], [*Resolve Conflicts*: Launch external 3-way merge tool to resolve conflict markers in files.]
      )
      #note(top-spacing: 2.5pt, size: 6.8pt)[*Core Principle*: *Changes are first-class • Operations are reversible • Branches are bookmarks.*]
    ]
  ]
)

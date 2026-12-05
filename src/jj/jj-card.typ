// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: ref-doc.with(
  title: "Jujutsu (jj) Reference Card",
  subtitle: "v2026.12.04",
  font-family: ("Inter", "Open Sans", "Helvetica Neue", "Arial"),
  font-size: 6.7pt,
  raw-size: 6.1pt,
  title-size: 13.0pt,
  subtitle-size: 7.2pt,
  margin: (x: 0.65cm, top: 0.65cm, bottom: 1.05cm),
  leading: 0.33em,
  spacing: 0.25em,
)

#two-col(columns: (1.03fr, 0.97fr), gutter: 8.5pt)[
  #card("Architectural Mental Model (The Paradigm Shifts)")[
    #ref-table(
      columns: (1.18fr, 3.32fr),
      zebra: true,
      headers: ("Concept / Model", "Paradigm Shift & Core Mental Model"),
      [*`[@]` Working Copy*], [*Auto-Committed*: Working edits record instantly in `@`. Staging (`git add`) and stash (`git stash`) are obsolete.],
      [*Change vs Commit ID*], [*Decoupled IDs*: Stable Change ID (`kkmpptxz`) survives rebases/amends; Commit hash updates on every mutation.],
      [*Operation Log*], [*Reversible History*: Every command appends to `jj op log`, enabling fearless deterministic `jj undo` & `jj redo`.],
      [*First-Class Conflicts*], [*Async Conflicts*: Conflicts never halt rebases; they record inside commits for later resolution.]
    )
  ]

  #v(3.5pt)

  #card("Daily Driver Command Reference")[
    #ref-table(
      columns: (1.45fr, 3.05fr),
      zebra: true,
      headers: ("Command / Action", "Workflow Phase & Execution Contract"),
      [`jj status` (`st`)], [*Inspect Status*: View working edits, `@` Change ID, parent, and conflicts.],
      [`jj log`], [*Commit Graph*: Topological graph of Change IDs, hashes, bookmarks, and messages.],
      [`jj diff`], [*Inspect Diffs*: Compare `@` against parent; use `-r <rev>` for any revision.],
      [`jj show <rev>`], [*Show Revision*: Display metadata, description, and file diff for `<rev>`.],
      [`jj describe -m "..."`], [*Label Change* (`desc`): Set or update `@` description in-place without advancing.],
      [`jj new [<rev>]`], [*Advance Work*: Open new empty working copy on `@` or `<rev>` (`-A`/`-B` insert).],
      [`jj commit -m "..."`], [*Describe & Advance* (`ci`): Label `@` and open a new empty change on top.],
      [`jj squash`], [*Fold Backward*: Move edits from `@` into parent (`-i` interactive; `-f`/`-t`).],
      [`jj absorb`], [*Auto-Absorb Stack*: Route each hunk in `@` into the mutable ancestor that wrote it.],
      [`jj restore [<paths>]`], [*Restore File*: Reset path to `@-` (`-f <rev>` source, `-c <rev>` undo rev changes).],
      [`jj split`], [*Partition Change*: Split revision into two commits (`-i` interactive or paths).],
      [`jj rebase -o <dest>`], [*Move History*: Rebase branch (`-b @`), subtree (`-s`), or rev (`-r`) onto `<dest>` (`-A`/`-B`).],
      [`jj edit <rev>`], [*Edit Past Commit*: Set historical `<rev>` as active working copy `@` (`prev`/`next`).],
      [`jj revert -r <r> -o @`], [*Reverse Commit*: Apply reverse diff of `<r>` onto `@` (replaces old `backout`).],
      [`jj abandon [<rev>]`], [*Discard Revision*: Delete commit from history; children auto-reparent.]
    )
  ]

  #v(3.5pt)

  #card("Revset Functions & Built-in Selectors")[
    #ref-table(
      columns: (1.35fr, 1.05fr, 2.10fr),
      zebra: true,
      headers: ("Revset Function", "Git Equivalent", "Target Revision Set & Filtering"),
      [`trunk()`], [`origin/main`], [*Integration Head*: Default branch head on `upstream`/`origin`.],
      [`root()` / `all()`], [*(Genesis)* / `--all`], [*Bounds*: Virtual root commit or all visible commits.],
      [`mutable()` / `immutable()`], [*(Local / Locked)*], [*Rewrite Safety*: Editable commits vs locked trunk/tags.],
      [`mine()` / `author(p)`], [`--author=p`], [*Authorship*: Commits by you or matching name/email `p`.],
      [`empty()` / `merges()`], [*(No diff)* / `--merges`], [*Commit Shape*: No-op commits or merge commits.],
      [`conflicts()` / `divergent()`], [*(Unmerged)*], [*Anomalies*: Unresolved conflicts or divergent Change IDs.],
      [`heads(x)` / `roots(x)`], [*(Tips / Bases)*], [*Boundaries*: Tip-most (`x ~ ::x-`) or base-most commits.],
      [`fork_point(x)`], [`git merge-base`], [*Common Base*: Greatest common ancestor(s) of set `x`.],
      [`ancestors(x, d)`], [`x~d..x`], [*Depth-Limited*: Ancestors up to depth `d` (also `descendants`).],
      [`reachable(s, d)`], [*(Subgraph walk)*], [*Scoped Stack*: Commits connected to `s` within domain `d`.],
      [`bookmarks([p])` / `tags([p])`], [`--branches`/`--tags`], [*Ref Targets*: Local bookmarks or tags matching `p`.],
      [`description(p)` / `files(p)`], [`--grep` / `-- <p>`], [*Content Filter*: Match text, `diff_lines()`, or file paths.],
      [`present(x)` / `latest(x, n)`], [*(Safe ref)* / `-n`], [*Utilities*: Return `none()` if missing; newest `n` commits.]
    )
    #note(top-spacing: 2.0pt, size: 6.2pt)[*Idioms*: `trunk()..@` (branch) • `reachable(@, mutable())` (stack) • `mutable() & ~empty()`]
  ]
][
  #card("Revset Symbols & Operators")[
    #ref-table(
      columns: (1.22fr, 1.08fr, 2.20fr),
      zebra: true,
      headers: ("Symbol / Op", "Git / Set Equiv.", "Resolution, DAG Traversal & Semantics"),
      [`@` / `<ws>@`], [`HEAD` / worktree], [*Working Copy*: Active commit (`@`) or workspace `<ws>@`.],
      [`<change>` / `<id>`], [`<sha>` prefix], [*Identifier*: Stable Change ID prefix or hash; `/n` offset.],
      [`<name>@<remote>`], [`<remote>/<ref>`], [*Remote Ref*: Remote-tracking bookmark or tag (`main@origin`).],
      [`x-` / `x+`], [`x^` / *(Child)*], [*Parent / Child*: Immediate parent/child (`@--` grandparent).],
      [`::x` / `..x`], [`x` *(ancestors)*], [*Ancestors*: All ancestors (`::x` includes `root()`).],
      [`x::` / `x..`], [*(Descendants)*], [*Descendants / Post*: `x` & descendants, or not ancestors.],
      [`x::y`], [`--ancestry-path`], [*Lineage Range*: Descendants of `x` that are ancestors of `y`.],
      [`x..y`], [`x..y`], [*Ancestor Diff*: Ancestors of `y` not ancestors of `x` (`::y ~ ::x`).],
      [`x | y` / `x & y`], [*Union / Intersect*], [*Set Logic*: Revisions in either (`|`) or both (`&`) sets.],
      [`x ~ y` / `~x`], [`x ^y` / `--not x`], [*Diff / Negate*: `x` excluding `y`, or all except `x`.],
      [`kind:pattern`], [`--grep` / glob], [*Pattern Prefix*: `glob:` (default), `exact:`, `substring:`, `regex:` (`-i`).]
    )
    #note(top-spacing: 2.0pt, size: 6.2pt)[*Precedence (High $arrow.r$ Low)*: `f(x)` $arrow.r$ `x-`/`x+` $arrow.r$ `kind:p` $arrow.r$ `::`/`..` $arrow.r$ `~x` $arrow.r$ `&`/`~` $arrow.r$ `|`]
  ]

  #v(3.5pt)

  #card("Git-to-JJ Direct Translation Matrix")[
    #ref-table(
      columns: (1.28fr, 1.38fr, 1.84fr),
      zebra: true,
      headers: ("Git Operation", "Jujutsu Equivalent", "Key Behavioral Difference"),
      [`git status`], [`jj st` / `jj status`], [Shows active `@` commit metadata automatically.],
      [`git add <file>`], [*(None needed)*], [Working directory edits are auto-recorded.],
      [`git commit -m`], [`jj ci -m` / `desc -m`], [`ci` labels & advances; `desc` updates in-place.],
      [`git commit --amend`], [`jj squash`], [Folds edits into parent without index steps.],
      [`git restore <file>`], [`jj restore <file>`], [Discards uncommitted file edits (resets to `@-`).],
      [`git checkout -b <b>`], [`jj new; jj b set <b>`], [Separates commit creation from naming.],
      [`git checkout <rev>`], [`jj new` / `jj edit`], [`new` branches off; `edit` edits in-place.],
      [`git stash [pop]`], [`jj new` / `jj squash`], [Stash is obsolete; open change or squash.],
      [`git rebase -i`], [`jj rebase` / `split` / `arrange`], [Atomic CLI & interactive graph arrangement.],
      [`git reset --hard`], [`jj undo` / `jj abandon`], [Non-destructive recovery via operation log.]
    )
  ]

  #v(3.5pt)

  #card("Bookmarks & Remote Synchronization (Git Colocation)")[
    #ref-table(
      columns: (1.72fr, 2.78fr),
      zebra: true,
      headers: ("Command", "Remote & Bookmark Semantics"),
      [`jj git init`], [*Colocate Repo*: Init `jj` in Git dir (colocated by default; `--no-colocate`).],
      [`jj bookmark set <name>`], [*Create / Move* (`b s`): Create or move bookmark to `@` (`b a` advances closest).],
      [`jj bookmark list` (`b l`)], [*List Bookmarks*: Show local bookmarks and tracked remote targets.],
      [`jj git fetch`], [*Fetch Remote*: Pull updates without modifying active `@`.],
      [`jj git push [-b | -c @]`], [*Push Remote*: Push tracked bookmarks, `-b`, `-c @`, or `--named <n>=@`.]
    )
  ]

  #v(3.5pt)

  #card("Safe Recovery & Conflict Handling")[
    #ref-table(
      columns: (1.48fr, 3.02fr),
      zebra: true,
      headers: ("Command", "Recovery & Conflict Resolution"),
      [`jj undo` / `jj redo`], [*Undo / Redo*: Step backward or forward across repo operations.],
      [`jj op log` / `jj evolog`], [*Audit Logs*: View repo operation timeline (`op`) or change evolution (`evolog`).],
      [`jj op restore` / `revert`], [*Restore / Revert Op*: Rewind repo to an op snapshot or revert one op.],
      [`jj resolve` / `converge`], [*Resolve / Converge*: Run 3-way merge tool or converge divergent changes.]
    )
    #note(top-spacing: 2.0pt, size: 6.4pt)[*Core Principle*: *Changes are first-class • Operations are reversible • Branches are bookmarks.*]
  ]
]

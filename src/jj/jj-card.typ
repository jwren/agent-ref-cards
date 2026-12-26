// Copyright (c) 2026 Jaime Wren
// SPDX-License-Identifier: MIT

#import "../template.typ": *

#show: handout-doc.with(
  title: "Jujutsu (jj) Reference Card",
  tool-key: "jj",
  font-size: 6.9pt,
  raw-size: 6.3pt,
  leading: 0.35em,
  spacing: 0.27em,
  card-gap: 6.2pt,
  note-size: 6.3pt,
  note-spacing: 2.2pt,
)

#two-col[
  #card("Core Commands")[
    #ref-table(
      columns: (1.55fr, 2.95fr),
      headers: ("Command / Action", "Workflow Phase & Execution Contract"),
      [`jj status` (`st`)], [*Inspect Status*: View working edits, `@` Change ID, parent, and conflicts.],
      [`jj log [-r <r>] [-n <N>]`], [*Commit Graph*: Topological graph; filter by revset `-r` or limit count `-n`.],
      [`jj diff [-r <rev>]`], [*Inspect Diffs*: Compare `@` against parent, or inspect any `<rev>`.],
      [`jj show <rev>`], [*Show Revision*: Display metadata, description, and file diff for `<rev>`.],
      [`jj describe -m "..."`], [*Label Change* (`desc`): Set or update `@` description in-place without advancing.],
      [`jj new [<rev>...] [-m]`], [*Advance / Merge*: New empty change on `@`, `trunk()`, or `<r1> <r2>` (megamerge; `-A`/`-B` insert).],
      [`jj commit -m "..."`], [*Describe & Advance* (`ci`): Label `@` and open a new empty change on top. Shorthand for `jj describe` followed by `jj new`.],
      [`jj squash`], [*Fold Backward*: Move edits from `@` into parent (`-i` interactive; `-f`/`-t`).],
      [`jj absorb`], [*Auto-Absorb Stack*: Route each hunk in `@` into the mutable ancestor that wrote it.],
      [`jj restore [<paths>]`], [*Restore File*: Reset path to `@-` (`-f <rev>` source, `-c <rev>` undo rev changes).],
      [`jj split`], [*Partition Change*: Split revision into two (interactive default; paths or `-i`).],
      [`jj rebase -o <dest>`], [*Move History*: Rebase branch (`-b @`), subtree (`-s`), or rev (`-r`) (`-A`/`-B`; `jj arrange` TUI).],
      [`jj revert -r <r> -o @`], [*Revert Change*: Apply reverse of `<r>` onto `@` (`-A`/`-B` insert).],
      [`jj edit <rev>`], [*Edit Past Commit*: Set historical `<rev>` as active working copy `@`.],
      [`jj next` / `prev --edit`], [*Walk Stack*: Step forward or backward across a commit stack in-place.],
      [`jj abandon [<rev>]`], [*Discard Revision*: Delete commit from history; children auto-reparent.],
      [`jj bookmark` (`b`)], [*Manage Bookmarks*: Create, move, list, or track named branch refs (see Bookmarks).],
      [`jj workspace <cmd>`], [*Workspaces*: Manage parallel working copies (`add`, `list`, `forget`, `root`).]
    )
    #note[*Help*: `jj help <cmd>` (subcommand usage) • `jj help -k` (topics: `revsets`, `filesets`, `templates`)]
  ]


  #card("Git-to-JJ Mapping")[
    #ref-table(
      columns: (1.26fr, 1.44fr, 1.80fr),
      headers: ("Git Operation", "Jujutsu Equivalent", "Key Behavioral Difference"),
      [`git add <file>`], [*(None needed)*], [Working directory edits are auto-recorded.],
      [`git commit --amend`], [`jj squash`], [Folds `@` edits into parent without index steps.],
      [`git checkout -b <b>`], [`jj new trunk(); jj b c <b>`], [Branch off trunk; create bookmark (`b c`).],
      [`git checkout <rev>`], [`jj new <r>` / `jj edit <r>`], [`new` branches off; `edit` edits in-place.],
      [`git merge <rev>`], [`jj new @ <rev>`], [Multi-parent `new` merges (or megamerges) branches.],
      [`git stash [pop]`], [`jj new` / `jj squash`], [Stash is obsolete; open change or squash.],
      [`git rebase -i`], [`jj rebase` / `split` / `squash`], [Atomic CLI commands replace interactive TODOs.],
      [`git reset --hard`], [`jj undo` / `jj abandon`], [Non-destructive recovery via operation log.]
    )
  ]


  #card([Common `jj log` Queries])[
    #ref-table(
      columns: (2.40fr, 2.10fr),
      headers: ("Command", "Target Revisions"),
      [`jj log -r '@ | root() | bookmarks()'`], [Compact view of `@`, root, and local bookmarks.],
      [`jj log -r 'trunk()..@'`], [Commits on your current feature branch/stack.],
      [`jj log -r 'remote_bookmarks()..'`], [Local commits not yet on any remote.],
      [`jj log -r 'reachable(@, mutable())'`], [Full local mutable stack/tree connected to `@`.],
      [`jj log -r 'mine() & trunk()..'`], [Your unmerged commits across every branch.],
      [`jj log -r 'files(src/) & ~empty()'`], [Non-empty commits touching `src/`.],
      [`jj log -r 'diff_lines("TODO")'`], [Commits adding/removing `"TODO"` (`git log -S`).],
      [`jj log -r 'conflicts() | divergent()'`], [All conflicted or divergent commits in repo.]
    )
  ]
][
  #card("Revset Symbols & Operators")[
    #ref-table(
      columns: (1.22fr, 1.08fr, 2.20fr),
      headers: ("Symbol / Op", "Git / Set Equiv.", "Resolution, DAG Traversal & Semantics"),
      [`@` / `@-`], [`HEAD` / `HEAD^`], [*Working Copy*: Active commit (`@`) and its parent (`@-`).],
      [`<change>` / `<id>`], [`<sha>` prefix], [*Identifier*: Stable Change ID prefix or commit hash.],
      [`<name>@<remote>`], [`<remote>/<ref>`], [*Remote Ref*: Remote-tracking bookmark or tag (`main@origin`).],
      [`x-` / `x+`], [`x^` / *(Child)*], [*Parent / Child*: Immediate parent/child (`@--` grandparent).],
      [`::x` / `..x`], [`x` *(ancestors)*], [*Ancestors*: All ancestors (`::x` includes `root()`).],
      [`x::` / `x..`], [*(Descendants)*], [*Descendants / Post*: `x` & descendants, or not ancestors.],
      [`x::y` / `x..y`], [`--ancestry-path`/`x..y`], [*Ranges*: Lineage from `x` to `y` (`::`), or `::y ~ ::x` (`..`).],
      [`x | y` / `x & y`], [*Union / Intersect*], [*Set Logic*: Revisions in either (`|`) or both (`&`) sets.],
      [`x ~ y` / `~x`], [`x ^y` / `--not x`], [*Diff / Negate*: `x` excluding `y`, or all except `x`.]
    )
  ]


  #card("Revset Functions & Built-in Selectors")[
    #ref-table(
      columns: (1.35fr, 1.05fr, 2.10fr),
      headers: ("Revset Function", "Git Equivalent", "Target Revision Set & Filtering"),
      [`trunk()`], [`origin/main`], [*Integration Head*: Default branch head on `upstream`/`origin`.],
      [`all()`], [`--all`], [*Full Graph*: All visible commits in the repository.],
      [`mutable()` / `immutable()`], [*(Local / Locked)*], [*Rewrite Safety*: Editable commits vs locked trunk/tags.],
      [`mine()` / `author(p)`], [`--author=p`], [*Authorship*: Commits by you or matching name/email `p`.],
      [`empty()`], [*(No diff)*], [*Commit Shape*: No-op commits with empty diffs.],
      [`conflicts()` / `divergent()`], [*(Unmerged)*], [*Anomalies*: Unresolved conflicts or divergent Change IDs.],
      [`heads(x)` / `roots(x)`], [*(Tips / Bases)*], [*Boundaries*: Tip-most (`x ~ ::x-`) or base-most commits.],
      [`fork_point(x)`], [`git merge-base`], [*Common Base*: Greatest common ancestor(s) of set `x`.],
      [`bookmarks([p])` / `tags([p])`], [`--branches`/`--tags`], [*Ref Targets*: Local bookmarks or tags matching `p`.],
      [`description(p)` / `files(p)`], [`--grep` / `-- <p>`], [*Content Filter*: Match message text, `diff_lines()`, or paths.]
    )
    #note[*Idioms*: `trunk()..@` (branch) • `reachable(@, mutable())` (stack) • `mutable() & ~empty()`]
  ]


  #card("Bookmarks & Remote Synchronization (Git Colocation)")[
    #ref-table(
      columns: (1.88fr, 2.62fr),
      headers: ("Command", "Remote & Bookmark Semantics"),
      [`jj git clone <url>` / `init`], [*Clone / Colocate*: Clone repo or init `jj` in Git dir (`--no-colocate` opt-out).],
      [`jj bookmark set <n> [-r @-]`], [*Create / Move* (`b s`): Point `<n>` at `@` or `@-` after `ci`/`new` (`b a` advances).],
      [`jj bookmark track <n>@origin`], [*Track / Manage*: Track remote bookmark (`b l` list; `b delete`/`forget` remove).],
      [`jj git fetch`], [*Fetch Remote*: Pull updates without modifying active `@`.],
      [`jj git push [-b | -c @]`], [*Push Remote*: Push tracked bookmarks to `@` (`--tracked` all), `-b <n>`, `-c @`, `--named <n>=@`.]
    )
  ]


  #card("Safe Recovery & Conflict Handling")[
    #ref-table(
      columns: (1.48fr, 3.02fr),
      headers: ("Command", "Recovery & Conflict Resolution"),
      [`jj undo` / `jj redo`], [*Undo / Redo*: Step backward or forward across repo operations.],
      [`jj op log` / `jj evolog`], [*Audit Logs*: View repo operation timeline (`op`) or change evolution (`evolog`).],
      [`jj op restore` / `revert`], [*Restore / Revert Op*: Rewind repo to an op snapshot or revert one op.],
      [`jj resolve` / `converge`], [*Resolve / Converge*: Run 3-way merge tool or converge divergent changes.]
    )
    #note(size: 6.4pt)[*Core Principle*: *Changes are first-class • Operations are reversible • Branches are bookmarks.*]
  ]
]

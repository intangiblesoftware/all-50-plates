# all-50-plates feedback

The intake for all-50-plates. Agents in Jim's other projects, and Jim himself, file bugs, gaps and
ideas in `feedback/inbox/`. Jim triages them with a all-50-plates agent.

| File | Holds | Tracked |
|---|---|---|
| `inbox/` | untriaged items, one file each | only its README |
| `SHELF.md` | items worth keeping, not being worked on; capped at 10, rules inside | no (git-excluded) |
| `DECLINED.md` | declined items kept in full, so they can come back | no (git-excluded) |

All three live in the main checkout (`~/Developer/all-50-plates`), never a worktree.

---

## How to file (agents in other projects, or Jim)

File only when Jim agrees: suggest it ("this looks like a all-50-plates item — file it?"), or file
when he asks ("file that for all-50-plates").

1. Write one new file per item: `~/Developer/all-50-plates/feedback/inbox/YYYY-MM-DD-short-slug.md`, using
   today's date.
2. Create only that file. Don't edit this doc or anything else in the repo, don't commit, and
   don't switch branches. The file is untracked, so it's safe on whatever branch is checked out.
3. Use `TEMPLATE.md`. Write findings, evidence and needs, not an implementation spec: the design
   is decided at triage.
4. Mark any view of Jim's as his initial suggestion, with its date, open to reconsideration.
5. No secrets, and no personal or patient data.

---

## Triage (all-50-plates agents)

At session start, the `resume` skill reports the inbox count and the shelf's state. Triage when
Jim asks ("triage the inbox", "review feedback"). Walk the inbox with him one file at a time, then
any stale shelf items.

For each inbox item:

1. Check the claim against the code (on the branch it concerns) before discussing it.
2. Jim decides, and the item goes where it belongs:

   | Decision | Goes to |
   |---|---|
   | Do it now | the branch it concerns, as its own change |
   | Part of planned work | that plan's `## Open Items` (owner, filed date and source), on its branch |
   | Needs a ticket (if the project has a tracker) | ticket text drafted for Jim, or filed if he asks |
   | Small, cross-project chore (if there is a global backlog) | the global backlog, with its "Done looks like" |
   | Worth keeping, not now | `SHELF.md`, if there's room (see its rules) |
   | No | `DECLINED.md`, the full item, with the date and Jim's reason |

3. Delete the inbox file once its destination entry exists.

For each stale shelf item: Jim renews it (add a dated `Renewed:` line with the reason), promotes
it (one line under Closed), or declines it (moved whole to `DECLINED.md`). Say so when an item has
already been renewed twice.

Edits to checked-in docs ride the branch the work belongs to, never `develop` or `main`. Inbox
files, the shelf and the declined log are never committed.

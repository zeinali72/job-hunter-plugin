---
description: Cold-eyes recruiter review of a finished application pack before you submit it.
argument-hint: <listing folder name, or "all">
allowed-tools: Task, Read, Write, Edit, Glob, Grep
---
Run the review step for: $ARGUMENTS

This is the quality gate before anything leaves the building: a simulated recruiter who
did NOT write the application reads it cold, the way the real reader will, then
fact-checks it against `profile/`. Run it after /tailor and /cover, before /applypack.

If the argument is "all", review every listing that has both `cv.md` and `cover.md` but
no `review.md` yet, dispatching `application-reviewer` subagents IN PARALLEL.

Precondition per listing: `jobs/<listing>/cv.md` and `jobs/<listing>/cover.md` exist.
If not, say which step to run first and stop.

1. Dispatch the `application-reviewer` subagent for the listing. Fresh eyes are the
   point: do NOT review inline in this session, where the context that wrote the CV
   would be grading its own work.
2. Read the returned `jobs/<listing>/review.md` and show the user: the verdict line, the
   objections, and the fix list.
3. If there are MUST FIX items, offer to apply them now: rerun the relevant part of
   /tailor or /cover for each fix, then dispatch ONE fresh re-review to confirm. Do not
   loop beyond one fix-and-recheck round without asking the user.
4. On SHORTLIST (or the user accepting a MAYBE), tell them the pack is ready for
   /applypack. On NO, be direct about why - a NO here costs nothing; a NO from the real
   recruiter costs the listing.

Honesty note: any claim the reviewer could not trace to `profile/` is treated as a
defect and removed or corrected - never defended. The plugin never argues its way past
its own iron rule.

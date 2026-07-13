---
description: Run scan through applypack in one go for a query - the shortcut for the full flow.
argument-hint: <search query, e.g. "data analyst London" or "project manager remote">
allowed-tools: Task, Read, Write, Edit, Glob, Grep, Bash, WebFetch, WebSearch
---
Run the full pipeline for: $ARGUMENTS

This chains scan -> score -> tailor -> cover -> review -> applypack -> track so the user doesn't
have to run each step by hand for a routine sweep. Every stage below is also its own standalone
command (`/scan`, `/score`, `/tailor`, `/cover`, `/review`, `/applypack`, `/track`) - this command does not replace
them, it just sequences them. Use the standalone commands directly for anything narrower: rerunning
one stage, reprocessing an older listing, or overriding the gate in step 3 by hand.

Precondition: `profile/profile.yml` exists. If not, tell the user to run /setup first and stop.

## Steps

1. **Scan.** Follow `${CLAUDE_PLUGIN_ROOT}/commands/scan.md` verbatim for this query. Collect
   the list of newly-written listings. If nothing new came back, say so and stop - nothing
   further to do this run.

2. **Score.** For every listing from step 1, follow `${CLAUDE_PLUGIN_ROOT}/commands/score.md`,
   dispatching `role-scorer` subagents IN PARALLEL. Collect each listing's knockout verdict,
   ATS score and fit grade from its `score.md`.

3. **Gate.** Split the scored listings into buckets - do not skip this step or force more
   roles through it; low volume, high care is the entire point:
   - **Knockout-blocked** - a hard requirement (visa, location, certification) the user
     doesn't meet. Skip regardless of score; no CV fixes a knockout. Say which requirement.
   - **Proceed** - knockouts clear and ATS >= the `ats_threshold` in profile.yml (default 75).
   - **Manual-route candidate** - below threshold but fit grade B+ or better. Do NOT
     auto-tailor these. List them separately: a warm intro or direct approach likely beats a
     cold portal application here.
   - **Skip** - everything else. List with score and reason. Do not process further.

4. **Tailor + cover.** For each "Proceed" listing, follow `${CLAUDE_PLUGIN_ROOT}/commands/tailor.md`
   and `${CLAUDE_PLUGIN_ROOT}/commands/cover.md`. These two don't depend on each other - either
   order, or in parallel.

5. **Review.** For each listing that now has both `cv.md` and `cover.md`, follow
   `${CLAUDE_PLUGIN_ROOT}/commands/review.md` - a cold-eyes `application-reviewer` subagent
   reads the pack the way the real recruiter will and fact-checks it against `profile/`.
   Apply the MUST FIX items (one fix-and-recheck round), then proceed. A listing whose
   re-review still says NO is reported as "needs work", not packed - the user decides.

6. **Applypack.** For each listing that passed review (SHORTLIST, or MAYBE with no
   must-fix items left), follow `${CLAUDE_PLUGIN_ROOT}/commands/applypack.md`.

7. **Track.** For each listing packed in step 6, follow `${CLAUDE_PLUGIN_ROOT}/commands/track.md`
   with status `packed`. For "Skip" and "manual-route" listings, log status `scored`, and for
   "needs work" listings log `reviewed`, so every listing this run touched shows up in
   `jobs/tracker.csv` for later reference.

8. **Report.** One table: company, role, ATS, fit grade, review verdict, bucket
   (packed / needs-work / manual-route / skip),
   and the output path for anything packed. Close by reminding the user: everything here is
   prepared, nothing was applied, submitted, messaged, or connected on their behalf - they do
   that step by hand, and `/followup` will help chase the stale ones later.

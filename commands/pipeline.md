---
description: Run scan through applypack in one go for a query - the shortcut for the full flow.
argument-hint: <search query, e.g. "flood risk modeller Manchester">
allowed-tools: Task, Read, Write, Edit, Glob, Grep, Bash, WebFetch, WebSearch
---
Run the full pipeline for: $ARGUMENTS

This chains scan -> score -> tailor -> cover -> applypack -> track so the user doesn't have to
run each step by hand for a routine sweep. Every stage below is also its own standalone command
(`/scan`, `/score`, `/tailor`, `/cover`, `/applypack`, `/track`) - this command does not replace
them, it just sequences them. Use the standalone commands directly for anything narrower: rerunning
one stage, reprocessing an older listing, or overriding the gate in step 3 by hand.

Precondition: `profile/profile.yml` exists. If not, tell the user to run /setup first and stop.

## Steps

1. **Scan.** Follow `${CLAUDE_PLUGIN_ROOT}/commands/scan.md` verbatim for this query. Collect
   the list of newly-written listings. If nothing new came back, say so and stop - nothing
   further to do this run.

2. **Score.** For every listing from step 1, follow `${CLAUDE_PLUGIN_ROOT}/commands/score.md`,
   dispatching `role-scorer` subagents IN PARALLEL. Collect each listing's ATS score and fit
   grade from its `score.md`.

3. **Gate.** Split the scored listings into three buckets - do not skip this step or force more
   roles through it; low volume, high care is the entire point:
   - **Proceed** - ATS >= the `ats_threshold` in profile.yml (default 75).
   - **Manual-route candidate** - below threshold but fit grade B+ or better. Do NOT
     auto-tailor these. List them separately: a warm intro or direct approach likely beats a
     cold portal application here.
   - **Skip** - everything else. List with score and reason. Do not process further.

4. **Tailor + cover.** For each "Proceed" listing, follow `${CLAUDE_PLUGIN_ROOT}/commands/tailor.md`
   and `${CLAUDE_PLUGIN_ROOT}/commands/cover.md`. These two don't depend on each other - either
   order, or in parallel.

5. **Applypack.** For each listing that now has a tailored CV, a cover letter, and a score,
   follow `${CLAUDE_PLUGIN_ROOT}/commands/applypack.md`.

6. **Track.** For each listing packed in step 5, follow `${CLAUDE_PLUGIN_ROOT}/commands/track.md`
   with status `packed`. For "Skip" and "manual-route" listings, log status `scored` instead, so
   every listing this run touched shows up in `jobs/tracker.csv` for later reference.

7. **Report.** One table: company, role, ATS, fit grade, bucket (packed / manual-route / skip),
   and the output path for anything packed. Close by reminding the user: everything here is
   prepared, nothing was applied, submitted, messaged, or connected on their behalf - they do
   that step by hand, and `/followup` will help chase the stale ones later.

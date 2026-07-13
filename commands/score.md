---
description: ATS-score and fit-grade a scanned listing (or every unscored listing).
argument-hint: <listing folder name, or "all">
allowed-tools: Task, Read, Write, Edit, Glob, Grep
---
Run the scoring step for: $ARGUMENTS

If the argument is "all", score every `jobs/*/job.md` that has no `score.md` yet,
dispatching `role-scorer` subagents IN PARALLEL (one per listing).

For each listing:
1. Read `jobs/<listing>/job.md` and the user's master CV in `profile/`.
2. Machine pass: run the `ats-scanner` skill. Score the PARSED CV text - what an
   enterprise ATS parser would actually read - against the JD keywords. Output a 0-100
   score, the missing keywords, and the skill's knockout check (work authorization,
   location, hard certifications - the only true auto-reject). A BLOCKED knockout means
   skip, whatever the score; say so plainly and first.
3. Recruiter skim pass: run the ats-scanner skill's 10-second-skim step (what a human
   reviewer learns from the CV's top third after the filter): PASS / BORDERLINE / FAIL.
4. Fit pass: grade A-F on each of: title match, domain match, seniority fit, location
   fit, must-have skills present, growth signal. Give an overall grade. The ATS score,
   skim verdict and fit grade answer different questions; report all three.
5. Write `jobs/<listing>/score.md`: ATS score, skim verdict, per-criterion fit grades,
   overall grade, missing keywords, target ATS platform (if known), one-line verdict.
6. If ATS is below the `ats_threshold` in profile.yml (default 75), mark "SKIP - below
   threshold". If the fit grade is B+ or better despite a low ATS score, flag
   "manual-route candidate" instead of skipping silently - a warm intro or direct
   approach may beat the portal.

Honest scoring: never inflate a score to clear the threshold. Missing keywords are only
ever surfaced in tailoring when they are genuinely true of the user.

Report one summary line per listing: `<listing> | KO clear/risk/blocked | ATS xx | Skim P/B/F | Fit X | keep/skip`.

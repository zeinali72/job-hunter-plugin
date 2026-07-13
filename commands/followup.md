---
description: List stale applications and warm intros to chase; draft follow-up messages.
argument-hint: (no arguments)
allowed-tools: Read, Write, Edit, Bash, Grep, Glob
---
Run the follow-up step.

1. Read `jobs/tracker.csv`. Flag rows where status is "applied" and date_applied is 7+
   days ago with no later status. Compute "today" with `date +%F`.
2. List warm-intro contacts from profile.yml whose companies are in the pipeline but
   have not been chased yet, and any `jobs/*/outreach.md` drafts that were prepared but
   (per the user) never sent. Warm intros come first - they beat cold volume.
3. For each, draft a short, polite, specific follow-up message using the
   `recruiter-coach` skill's guidance - human tone, references the actual role and date.
4. Output a table (company, role, days since applied, suggested action) followed by the
   draft messages.

Hard rule: drafts only. The user sends every message by hand. Never auto-send anything.

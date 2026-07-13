---
description: Build an interview prep pack for a listing, or run a live mock interview.
argument-hint: <listing folder name> (or "mock <listing>" for a live simulation)
allowed-tools: Read, Write, Edit, Glob, Grep, WebFetch, WebSearch
---
Run interview preparation for: $ARGUMENTS

An interview invite is where this plugin's honesty rule pays off: everything on the CV is
true, so nothing collapses under questioning. This step turns the profile into rehearsed,
specific answers.

Precondition: `profile/` exists (run /setup first). A `jobs/<listing>/` folder helps but
is not required - if the argument names no known listing, ask what role and company the
interview is for and work from that.

## Mode A - prep pack (default)

1. Read `jobs/<listing>/job.md`, `score.md` and `cv.md` if they exist, and all of
   `profile/` (especially proof-points.md and experience-answers.md). If a tailored CV
   exists, prep against THAT version - it is what the interviewer has in front of them.
2. Research the company briefly (public pages only): what they do, recent news, likely
   interview style if publicly known. Skip gracefully if little is public.
3. Use the `recruiter-coach` skill (Mode 2) to produce `jobs/<listing>/interview-prep.md`:
   - **Likely questions** (10-14), grouped: motivation, technical/competence,
     behavioural (STAR), problem-solving, career trajectory. For each: what it really
     tests, and a strong answer built ONLY from `profile/` facts.
   - **Your STAR stories**: 4-6 stories mined from proof-points.md, each mapped to the
     competencies this JD asks for, with the quantified result stated.
   - **Soft spots**: every gap the scoring flagged (missing keywords, seniority stretch,
     visa/notice constraints) with an honest, forward-framed answer rehearsed for each.
     Never coach the user to claim anything untrue.
   - **Questions to ask them**: 4-6 specific to this company and role - never generic.
   - **Logistics checklist**: names to know, format if stated, what to re-read.
4. Print the pack location and offer Mode B.

## Mode B - live mock ("mock <listing>")

Run the `recruiter-coach` skill Mode 1: in-character interviewer for this role, questions
ONE at a time, wait for each answer, then debrief with scores and the top 3 things to
work on before the real thing.

Hard rules: facts come from `profile/` only. Rehearsing honest framings of real gaps is
the job; inventing experience to cover them is never allowed.

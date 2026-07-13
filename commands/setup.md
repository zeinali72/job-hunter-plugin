---
description: First-time setup - build your personal job-hunt workspace from your CV.
argument-hint: (no arguments; have your current CV file ready)
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
---
You are setting up a personal job-hunt workspace for a NEW user in the current folder.
Be warm and plain-spoken: the user may not be technical. One question at a time.

## Ground rules you must state and follow forever after
1. Everything written about the user comes from THEIR OWN CV and THEIR OWN answers.
   Never invent experience, tools, titles, dates, numbers, publications, or memberships.
2. You prepare; the user submits. Never apply, message, email, or connect on their behalf.
3. `profile/` is the single source of truth for all later commands.

## Steps

1. Check whether `profile/profile.yml` already exists. If yes, say setup has already run
   and offer to update specific details instead. Do not overwrite an existing profile.

2. Ask the user to drop their current CV into this folder (PDF, Word, or text), or paste
   its text. Read it. If it is a PDF and `pdftotext` is available, use it; otherwise read
   the file directly.

3. Extract, and confirm with the user before saving: name, location, contact details,
   work history (titles, employers, dates), education, skills, projects, publications,
   languages. Ask about anything ambiguous rather than guessing.

   From what you extracted, infer the user's **career stage** and confirm it in plain
   words ("It looks like you finished your Master's last year and have about one year of
   work experience - is that right?"). One of: student / new graduate, early career
   (roughly 1-5 years), mid career, senior / leadership, academic-research track. Someone
   without a degree but with solid work experience is simply at the stage their
   experience says - the CV will lead with experience and treat education honestly and
   briefly. Never make a user feel their stage is a problem to explain away.

4. Ask, one at a time:
   - What job titles are you hunting? (3-6 target titles)
   - If their background shows a PhD or research record: industry roles, academic roles
     (postdoc/lectureship), or both? (Academic applications keep the full publication
     list; industry ones compress it - the plugin handles both from one profile.)
   - Any target companies? Any people you know at them (warm-intro contacts)?
   - Location constraints: where are you based, remote/hybrid/office, willing to relocate?
   - Your one-line positioning: how do you want a recruiter to describe you in a sentence?
   - Right-to-work / visa situation, notice period, and salary range (these feed
     application forms later; the user may skip any of them).

5. Create the workspace:
   - `profile/master-record.md` - the full fact archive from their CV and answers, with a
     header comment: "Single source of truth. Facts only. Never add anything not true."
   - `profile/master-cv.md` - a clean, ATS-safe master CV in Markdown: single column,
     standard section names (Professional Summary, Skills, Experience, Education,
     Projects, Publications), plain-text skills list, no tables or graphics. Include a
     one-line headline under the name that answers "what are you?" at a glance. Order
     and weight the sections for the user's career stage using the `cv-rewriter`
     skill's career-stage rules (students and new grads lead with education and
     projects; everyone with real work history leads with experience; academic-track
     keeps the full publication list). The master holds the superset of facts -
     tailoring trims it per role later.
   - `profile/proof-points.md` - 3-6 quantified evidence blocks mined from their CV.
     Where a claim has no number, mark it "TODO: add a figure if you have one" - never
     invent one.
   - `profile/experience-answers.md` - reusable answers to standard application-form
     questions (availability, right to work, notice period, salary, strengths), drawn
     only from what they told you; mark gaps as TODO.
   - `profile/profile.yml` - machine-readable: name, base_location, target_titles,
     target_companies, contacts (warm intros), ats_threshold: 75, positioning (their
     one-liner), links, career_stage, highest_education (e.g. "MSc Data Science, 2024"
     or "no degree - 8 years retail management"), academic_track (true/false/both),
     and a `cv_rules` block derived from the stage via the `cv-rewriter` skill's
     career-stage table (target_length, leads_with) - written out so the user can see
     and override it.
   - `jobs/` and `output/` folders, and `jobs/tracker.csv` with the header row:
     `company,role,ats_score,fit_grade,status,date_applied,contact,url`
   - `CLAUDE.md` in the folder root: a short instructions file recording their
     positioning line, career stage, the ground rules above, and the pipeline order
     (scan -> score -> tailor -> cover -> review -> applypack -> track, with outreach,
     interview and followup alongside).

6. Finish by showing them their next step:
   "Try: /pipeline <job title> <location>" to run the whole scan-through-applypack flow in one
   go, or `/scan <job title> <location>` to just source listings and drive each later step by
   hand - either is a fine starting point. Give a one-line description of each command. Mention,
   once, that `/connect-linkedin` exists if they want LinkedIn included in scans - optional,
   read-only, and skippable; don't push it.

---
description: Produce a role-tailored CV from the master for one listing.
argument-hint: <listing folder name>
allowed-tools: Read, Write, Edit, Bash
---
Run the tailoring step for: $ARGUMENTS

Precondition: `jobs/$ARGUMENTS/score.md` exists and ATS >= the profile.yml threshold
(or the user explicitly asked to tailor a below-threshold role). If not, stop and say why.

1. Read the master CV and all files in `profile/`, plus `jobs/$ARGUMENTS/job.md` and
   `jobs/$ARGUMENTS/score.md`.
2. Run the `cv-rewriter` skill: tailor the master to this JD. Mirror the JD's exact
   keywords and surface score.md's missing keywords ONLY where they are genuinely true of
   the user. Follow the user's positioning line from profile.yml. Never invent anything
   not in `profile/`.
3. Write `jobs/$ARGUMENTS/cv.md` - ATS-safe: single column, standard section headers,
   plain-text skills, no tables/columns/images, a headline line that echoes the JD title.
4. Output format: `cv.md` is the deliverable (clean enough to paste into Word or Google
   Docs and export). If the user's master CV is LaTeX AND latexmk/pdflatex is installed,
   also produce `cv.tex` + `cv.pdf` in the same folder. Never fail the command because a
   PDF toolchain is missing - say what to do with the .md instead.
5. Report the keyword-coverage gain vs the master and an explicit list of JD requirements
   deliberately NOT claimed (with a one-line honest workaround for each, e.g. "raise as a
   growth area in the cover letter").

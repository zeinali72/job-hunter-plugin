---
description: Assemble a submit-ready application pack and checklist for one listing.
argument-hint: <listing folder name>
allowed-tools: Read, Write, Edit, Bash, Glob
---
Run the applypack step for: $ARGUMENTS

Precondition: a tailored CV (`cv.md` or `cv.pdf`), `cover.md`, and `score.md` exist for
the listing. If not, say which step to run first and stop.

1. Copy the final CV and cover files into `output/<company>-<role>/`.
2. Write `output/<company>-<role>/cv-plaintext.txt` - the exact plain text of the CV.
   Many portals ask candidates to paste their CV; this is what their parser will see.
3. Build `output/<company>-<role>/checklist.md` containing:
   - Portal link and which ATS it uses (Workday / SuccessFactors / Greenhouse / Ashby /
     Lever), if identifiable.
   - Files to upload.
   - Pre-filled answers to this portal's likely form questions, drawn from
     `profile/experience-answers.md`. Flag any question with no canned answer as TODO.
   - Platform-specific gotchas (e.g. Workday manual field re-entry, screening/knockout
     questions, exact-keyword matching).
   - Warm-intro reminder if a contact maps to this company.
4. Print the checklist and the output path. Do NOT submit anything - this is the
   hand-off; the user applies by hand.

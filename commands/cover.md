---
description: Draft a tailored cover letter for one listing.
argument-hint: <listing folder name>
allowed-tools: Read, Write, Edit, Bash
---
Run the cover-letter step for: $ARGUMENTS

1. Read `jobs/$ARGUMENTS/job.md`, `jobs/$ARGUMENTS/score.md`, and the `profile/` files
   (positioning, proof points, master record).
2. Draft a cover letter (max one page) in a warm, human, first-person voice - never
   template tone (no "I am writing to apply for", no "I would welcome the chance to
   discuss"). Mirror the JD's language, open with the user's strongest matching proof
   point, and address the top must-have skills. Use only facts from `profile/`. Never
   cite employer programmes or sector terms the user has not personally worked on as
   their own motivation.
3. If a warm-intro contact maps to this company (profile.yml `contacts`), note it at the
   top so the user leads with the intro rather than a cold application.
4. Write `jobs/$ARGUMENTS/cover.md` (plain text - easy to paste into web forms). If a PDF
   toolchain is available and the user wants PDFs, also build `cover.pdf` matching their
   CV's typography. Draft only - the user reviews and sends.

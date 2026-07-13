---
description: Find the warm path into a company and draft the outreach - the highest-converting step there is.
argument-hint: <listing folder name>
allowed-tools: Read, Write, Edit, Glob, Grep, WebFetch, WebSearch
---
Run the outreach step for: $ARGUMENTS

Why this step exists: referred candidates reach interview at roughly 40% versus low
single digits for cold portal applications (Ashby ATS data, 38M applications). A short,
specific, human note to the right person routes around the pile. This command finds the
path and writes the drafts; the user sends everything themselves, by hand.

Precondition: `jobs/<listing>/job.md` exists. Works best after /tailor (the pack shows
what to lead with), but don't block on that.

## Steps

1. **Warm path first.** Check profile.yml `contacts` against this company. If the user
   knows someone there, that beats everything: draft a short, low-pressure intro ask to
   THAT person (reference the actual role, make it easy to say no, offer the tailored CV
   to forward). Skip steps 2-3 unless the user wants them too.

2. **Find the likely hiring manager or team.** Public sources only (web search, the
   company site, the team page, engineering blogs, the JD's own wording - "reporting to
   the Head of X" is a gift). Suggest 1-3 likely people or team names with the public
   evidence for each. Never log into anything, never scrape private pages; if nothing is
   findable, say so honestly - the company inbox or the recruiter named on the posting
   is the fallback.

3. **Draft the outreach set** - all drafts, all in the user's voice, all built only from
   `profile/` facts and things the user actually thinks (ask them for the specific
   insight; never invent an opinion for them):
   - **LinkedIn connection note** - 300 characters max, aim for 120-180: one specific
     shared signal (their team's work, a post, the role) + who the user is in half a
     sentence. Generic notes convert worse than no note at all.
   - **Direct email** (~100 words): applied via the portal + one line of why this role
     specifically + one proof point + a soft ask ("happy to share more if useful").
   - **Value-proposition note** (optional, 150-300 words, for roles the user really
     wants): name one specific, real problem this company faces - from their own news,
     product, or the JD itself - and how the user would attack it in the first months.
     Forward-looking, no CV recap. This is the highest-response format communities
     report; it only works when the insight is genuinely the user's, so build it WITH
     them.

4. **Write `jobs/<listing>/outreach.md`** with the path found, the evidence, and the
   drafts. Remind the user: send after the application is in, reference the actual
   application, and one polite follow-up a week later if silence - never more.

Hard rules: read-only research, public pages only. Drafts only - the user sends every
message themselves. Never invent facts about the user OR about the company; every
company-specific claim needs a source the user can check before sending.

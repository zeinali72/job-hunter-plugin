---
description: Sweep job boards and public career portals for roles matching a query.
argument-hint: <search query, e.g. "data analyst London" or "project manager remote">
allowed-tools: Task, Read, Write, Edit, Glob, Grep, Bash, WebFetch, WebSearch
---
Run the scan step for the query: $ARGUMENTS

Precondition: `profile/profile.yml` exists. If not, tell the user to run /setup first and stop.

1. Dispatch the `job-scout` subagent with this query. It sweeps, read-only: the bundled
   LinkedIn connector if the user has run `/connect-linkedin` (skip gracefully, no nagging,
   if they haven't - just mention `/connect-linkedin` exists once, at most), any other
   connected job-search MCP tools (Indeed or similar), plus PUBLIC career portals via web
   search and fetch (Greenhouse, Ashby, Lever boards and the careers pages of the user's
   target_companies).
2. Deduplicate results against existing folders in `jobs/` and rows in `jobs/tracker.csv`
   (match on company + role). Drop anything already seen.
3. For each NEW kept listing, create `jobs/<company>-<role>/job.md` (lowercase kebab-case)
   with: title, company, location, the full JD text, source URL, and date scanned.
4. Print a numbered summary: company, role, location, source, URL, freshness, and any
   ghost-job or scam flags the scout raised (fresh listings first - early applications
   get reviewed at a meaningfully higher rate). Flag any listing at a company where the
   user has a warm-intro contact (profile.yml `contacts`) - the intro comes before a
   cold application. Do not score yet.

Hard rules: read-only sourcing only. Never log into anything, never scrape private pages,
never apply, message, or connect. The user submits everything themselves.

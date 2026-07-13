# Job Hunter

A careful, honest job-application copilot for Claude. It scans listings, scores each one
the way an enterprise ATS would, tailors your CV and cover letter to the roles worth
your time, and tracks every application - while following two iron rules:

1. **It never invents anything about you.** Every line it writes comes from your own CV
   and your own answers.
2. **It never applies, messages, or sends anything for you.** It prepares; you submit.

You do not need to be a developer. You do not need to know what git is.

## Install (Claude Desktop - Cowork)

1. Install [Claude Desktop](https://claude.com/download) and open the **Cowork** tab.
2. Pick (or create) an empty folder for your job hunt - e.g. `My Job Hunt`.
3. Go to **Customize -> Plugins**, add this marketplace, and install **job-hunter**:
   `zeinali72/job-hunter-plugin`
4. In the chat, type `/setup` and follow along. Have your current CV file ready.

That's it. Your CV, your job list, and everything the plugin writes stay in your folder
on your computer.

## Install (Claude Code)

```
/plugin marketplace add zeinali72/job-hunter-plugin
/plugin install job-hunter@job-hunter-marketplace
```

Then run `/setup` in your job-hunt folder.

## How the pieces fit together

```
/setup                        once - builds profile/ from your CV and your answers
   |
   v
/connect-linkedin              optional, anytime - lets /scan include your own LinkedIn
   |
   v
/scan <query>              --> jobs/<company>-<role>/job.md   (one per new listing)
   |
   v
/score <listing or "all">  --> jobs/<listing>/score.md   (ATS score + skim + A-F fit grade)
   |
   +-- below threshold, weak fit --------> skip (reported, nothing further)
   +-- below threshold, strong fit (B+) -> "manual-route candidate" (warm intro beats the portal)
   |
   v  ATS >= ats_threshold (default 75, in profile/profile.yml)
/tailor <listing>  +  /cover <listing>  --> cv.md, cover.md   (independent of each other)
   |
   v
/applypack <listing>       --> output/<company>-<role>/   (files + checklist - YOU submit)
   |
   v
/track <listing> <status>  --> jobs/tracker.csv    (log "applied" once you actually submit)
   |
   v
/followup                  --> chases anything "applied" 7+ days ago with no reply
```

Run each command yourself for full control - or run **`/pipeline <query>`** to chain
scan -> score -> tailor -> cover -> applypack -> track in one go, stopping automatically at the
score gate for anything not worth tailoring. `/pipeline` is a shortcut, not a replacement: every
command below still works standalone, any time, for rerunning a stage or overriding the gate by
hand.

## The commands

| Command | What it does |
|---|---|
| `/setup` | First-time onboarding: builds your `profile/` from your CV and your answers |
| `/connect-linkedin` | One-time, optional: log in so `/scan` can include LinkedIn too |
| `/pipeline <query>` | Shortcut: runs scan -> score -> tailor -> cover -> applypack -> track for a query |
| `/scan <query>` | Sweeps job boards and public career portals; saves each new listing |
| `/score <listing or "all">` | ATS score (0-100) + 10-second recruiter skim + A-F fit grade |
| `/tailor <listing>` | Role-tailored CV from your master - only for roles that score well |
| `/cover <listing>` | Warm, human cover letter draft (never template tone) |
| `/applypack <listing>` | Submit-ready folder: files, plain-text CV for portals, checklist |
| `/track <listing> <status>` | Updates your `tracker.csv` log |
| `/followup` | Lists stale applications and drafts polite chase messages |

## The philosophy baked in

- **Low volume, high care.** Score first; only tailor applications worth your time
  (default threshold: ATS 75, adjustable in `profile/profile.yml`).
- **Two readers.** Every CV is optimised for the ATS parser AND the human who skims it
  for 10 seconds after the filter.
- **Warm intros first.** If you know someone at a company, the plugin flags it and
  drafts the intro ask before a cold application.
- **Honesty is a feature.** Missing skills are flagged and worked around honestly, never
  claimed. An inflated CV collapses at interview; an honest one gets you hired for a job
  you can actually do.

## Connectors

- **Public job boards** (Greenhouse, Ashby, Lever, company career pages) - on by default, no
  setup, no account needed.
- **LinkedIn** (optional) - run `/connect-linkedin` once. It logs you into a real browser with
  your own LinkedIn account (no cookie copy-pasting) and saves the session locally. This uses
  an unofficial, third-party MCP server (`mcp-server-linkedin`), not an official LinkedIn
  integration - it automates your own logged-in session, which is against LinkedIn's Terms of
  Service, and LinkedIn can restrict or suspend accounts it detects doing this. That risk is
  yours to accept or decline; skipping it costs you nothing; Indeed and public boards keep
  working either way. Once connected, sourcing is read-only - job search and your own profile
  only. The plugin hard-blocks that connector's message-sending and connection-request tools
  at the permission layer, so Claude cannot use them even if asked; all LinkedIn messaging and
  connecting stays manual, by hand, forever.

## Privacy

The plugin ships no personal data and phones nothing home. Everything about you lives in
your own folder. Job sourcing is read-only against public pages and whatever job-search
connectors you choose to enable.

---

## For the maintainer

- This repo is both the plugin and its marketplace (`.claude-plugin/plugin.json` +
  `.claude-plugin/marketplace.json`, `source: "./"`).
- Layout: `commands/` (10), `agents/` (job-scout, role-scorer), `skills/` (ats-scanner,
  cv-rewriter, recruiter-coach), `.mcp.json` (bundled LinkedIn MCP server), `hooks/`
  (hard-blocks that server's message/connect tools plugin-wide).
- `commands/pipeline.md` is a thin orchestrator: it reads and follows each stage's own command
  file at runtime (`${CLAUDE_PLUGIN_ROOT}/commands/scan.md`, `score.md`, etc.) rather than
  duplicating their steps inline, so editing a standalone command's behavior automatically
  changes what `/pipeline` does too - there's one source of truth per stage.
- To release a change: bump `version` in both JSON files, commit, push. Installed copies
  update via `/plugin marketplace update`.
- The LinkedIn connector is bundled (`.mcp.json`, `commands/connect-linkedin.md`) but inert
  until the user opts in via `/connect-linkedin` - no credentials are ever stored in this
  repo, only in the user's own `~/.linkedin-mcp/session.json` on their machine.
  `job-scout`'s `tools:` frontmatter allowlists only that server's read-only tools
  (`search_jobs`, `get_job_details`, `get_my_profile`, `get_company_profile`,
  `search_companies`); `hooks/hooks.json` denies `send_message` and `connect_with_person`
  outright, session-wide, regardless of which agent or prompt tries to call them - the
  "never messages or connects for you" rule is enforced at the permission layer, not just
  by instruction.
- Indeed and any other job-board MCP servers stay unbundled on purpose (users enable their
  own; `/scan` degrades gracefully without them).

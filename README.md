# Job Hunter

A careful, honest job-application copilot for Claude. It scans listings (and flags the
ghost jobs and scams), scores each one the way employers actually screen, tailors your
CV and cover letter to the roles worth your time, has a simulated recruiter read the
result cold before you send it, preps you for the interview, and tracks everything -
while following two iron rules:

1. **It never invents anything about you.** Every line it writes comes from your own CV
   and your own answers.
2. **It never applies, messages, or sends anything for you.** It prepares; you submit.

You do not need to be a developer. You do not need to know what git is.

**It works for whatever stage you're at.** A final-year student, a Master's graduate, a
PhD heading for industry or academia, and someone with no degree but years of real work
each need a different CV built from the same honest facts - a one-pager led by education
and projects, a two-pager led by experience, or a full academic CV with the complete
publication list. `/setup` works out your stage from your own CV, confirms it with you,
and every later step follows the right conventions (UK format) automatically.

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
/scan <query>              --> jobs/<company>-<role>/job.md   (one per new listing,
   |                           with freshness + ghost-job + scam flags)
   v
/score <listing or "all">  --> jobs/<listing>/score.md   (knockout check + ATS score
   |                           + 10-second skim + A-F fit grade)
   +-- knockout BLOCKED ------------------> skip (no CV fixes a visa/location knockout)
   +-- below threshold, weak fit --------> skip (reported, nothing further)
   +-- below threshold, strong fit (B+) -> "manual-route candidate" (warm intro beats the portal)
   |
   v  ATS >= ats_threshold (default 75, in profile/profile.yml)
/tailor <listing>  +  /cover <listing>  --> cv.md, cover.md   (independent of each other)
   |
   v
/review <listing>          --> jobs/<listing>/review.md   (a recruiter who did NOT write
   |                           it reads it cold + fact-checks every claim - fix, recheck)
   v
/applypack <listing>       --> output/<company>-<role>/   (files + checklist - YOU submit)
   |
   v
/track <listing> <status>  --> jobs/tracker.csv    (log "applied" once you actually submit)
   |
   +--> /outreach <listing>    finds the warm path to the team and drafts the notes
   +--> /interview <listing>   prep pack + live mock when the invite lands
   |
   v
/followup                  --> chases anything "applied" 7+ days ago with no reply
```

Run each command yourself for full control - or run **`/pipeline <query>`** to chain
scan -> score -> tailor -> cover -> review -> applypack -> track in one go, stopping
automatically at the score gate and the review gate for anything not worth sending.
`/pipeline` is a shortcut, not a replacement: every command below still works standalone,
any time, for rerunning a stage or overriding a gate by hand.

## The commands

| Command | What it does |
|---|---|
| `/setup` | First-time onboarding: builds your `profile/` from your CV and your answers |
| `/connect-linkedin` | One-time, optional: log in so `/scan` can include LinkedIn too |
| `/pipeline <query>` | Shortcut: runs scan -> score -> tailor -> cover -> review -> applypack -> track |
| `/scan <query>` | Sweeps job boards and public career portals; flags ghost jobs and scams |
| `/score <listing or "all">` | Knockout check + ATS score (0-100) + 10-second skim + A-F fit grade |
| `/tailor <listing>` | Role-tailored CV from your master - only for roles that score well |
| `/cover <listing>` | Warm, human cover letter draft (never template tone, no AI-slop) |
| `/review <listing or "all">` | A recruiter who did NOT write your application reads it cold, before you send |
| `/applypack <listing>` | Submit-ready folder: files, plain-text CV for portals, checklist |
| `/outreach <listing>` | Finds the warm path to the team; drafts the LinkedIn note and email |
| `/interview <listing>` | Prep pack for a listing, or a live mock interview with debrief |
| `/track <listing> <status>` | Updates your `tracker.csv` log |
| `/followup` | Lists stale applications and drafts polite chase messages |

## The philosophy baked in

- **Low volume, high care.** Score first; only tailor applications worth your time
  (default threshold: ATS 75, adjustable in `profile/profile.yml`). One in five online
  postings is a ghost job nobody intends to fill - the plugin tells you which, and which
  listings are fresh enough to be worth the hour.
- **No ATS mythology.** The "75% of CVs are auto-rejected by ATS" line traces to a 2012
  sales pitch; what actually filters you is knockout questions (visa, location,
  certifications) and a human skimming for seconds under a pile of hundreds. The plugin
  checks knockouts first, keeps the parse clean, and optimises for the skim.
- **Two readers.** Every CV is optimised for the ATS parser AND the human who skims it
  for 10 seconds after the filter.
- **Sound like you, not like AI.** Recruiters bin generic AI-written applications on
  sight. Cover letters must say something that isn't on the CV, name things only true of
  that company, and pass a cold read by a simulated recruiter (`/review`) before you send.
- **Warm paths first.** Referred candidates reach interview at roughly 40% versus low
  single digits for cold applications. If you know someone, the plugin flags it; if you
  don't, `/outreach` finds the likely hiring manager and drafts the note - you send it.
- **Honesty is a feature.** Missing skills are flagged and worked around honestly, never
  claimed. An inflated CV collapses at interview; an honest one gets you hired for a job
  you can actually do. `/review` fact-checks every line of every application against
  your profile before it goes anywhere.
- **Scam shield.** Listings and recruiter messages are screened against the standard
  scam patterns (fees to start, cheque-deposit "tasks", WhatsApp-only recruiters) - a
  real employer never asks you to pay to get paid.

## Connectors

- **Public job boards** (hiring.cafe, Greenhouse, Ashby, Lever, company career pages) - on by
  default, no setup, no account needed. hiring.cafe pulls straight from employer career pages,
  so its listings are fresh and mostly ghost-free.
- **LinkedIn** (optional) - full setup instructions below. Skipping it costs you nothing;
  public boards keep working either way.

### LinkedIn setup (optional)

Before you start, know the trade-off: this uses an unofficial, third-party tool
(`mcp-server-linkedin`) that reads LinkedIn through your own logged-in browser session.
It is not an official LinkedIn integration, it is against LinkedIn's Terms of Service,
and LinkedIn can restrict accounts it detects doing this. That risk is yours to accept
or decline. Once connected, the plugin only ever uses it read-only (job search and your
own profile) - message-sending and connection requests are hard-blocked at the
permission layer, whatever anyone types in the chat.

**Everyone needs `uv` installed once** (the tool that runs the connector). In your
Terminal app:

- Mac: `curl -LsSf https://astral.sh/uv/install.sh | sh` (or `brew install uv`)
- Windows (PowerShell): `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`

**If you use Claude Code (the terminal app):** that's the only manual step. Type
`/connect-linkedin` in the chat and it walks you through the rest.

**If you use Cowork (Claude Desktop):** Cowork runs its work inside a sealed
mini-computer that cannot reach linkedin.com or show you a login window, so the
connector must be set up on your real computer instead. One time, about five minutes:

1. **Log in to the connector.** In your own Terminal (not the Cowork chat), run:

   ```
   uvx mcp-server-linkedin@latest --import-from-browser
   ```

   This quietly copies the LinkedIn login you already have in Chrome, Brave, or Edge -
   no password typed anywhere. If it can't find one, run
   `uvx mcp-server-linkedin@latest --login` instead: a browser window opens, log in to
   LinkedIn in it (solve the captcha if one appears), and wait for it to confirm.

2. **Check it worked:**

   ```
   uvx mcp-server-linkedin@latest --status
   ```

   It should report a valid saved session (stored in `~/.linkedin-mcp/profile/` on your
   computer - never in your job-hunt folder).

3. **Tell Claude Desktop about it.** Open Claude Desktop -> Settings -> Developer ->
   Edit Config. That opens a file called `claude_desktop_config.json`. Make it include:

   ```json
   {
     "mcpServers": {
       "linkedin": {
         "command": "uvx",
         "args": ["mcp-server-linkedin@latest"]
       }
     }
   }
   ```

   (If the file already has an `mcpServers` section, just add the `"linkedin"` part
   inside it.)

4. **Quit Claude Desktop completely and reopen it.** In your next Cowork session,
   `/scan` will include LinkedIn automatically.

If LinkedIn results stop appearing weeks later, the saved session has expired - just
rerun step 1. This uses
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
- Layout: `commands/` (13), `agents/` (job-scout, role-scorer, application-reviewer),
  `skills/` (ats-scanner, cv-rewriter, recruiter-coach), `.mcp.json` (bundled LinkedIn
  MCP server), `hooks/` (hard-blocks that server's message/connect tools plugin-wide).
- Career-stage rules (who leads with education vs experience, 1 vs 2 pages, academic
  CVs, no-degree handling - UK conventions) live in one place: the table in
  `skills/cv-rewriter/SKILL.md`. `/setup` derives each user's `cv_rules` from it.
- `/review` dispatches the `application-reviewer` agent so the application is read by a
  context that did NOT write it - Pass 1 sees only what a recruiter sees (CV + cover +
  JD), Pass 2 fact-checks against `profile/`. Keep it that way; an inline review would
  be the writer grading its own homework.
- `commands/pipeline.md` is a thin orchestrator: it reads and follows each stage's own command
  file at runtime (`${CLAUDE_PLUGIN_ROOT}/commands/scan.md`, `score.md`, etc.) rather than
  duplicating their steps inline, so editing a standalone command's behavior automatically
  changes what `/pipeline` does too - there's one source of truth per stage.
- To release a change: bump `version` in both JSON files, commit, push. Installed copies
  update via `/plugin marketplace update`.
- The LinkedIn connector is bundled (`.mcp.json`, `commands/connect-linkedin.md`) but inert
  until the user opts in via `/connect-linkedin` - no credentials are ever stored in this
  repo, only in the user's own `~/.linkedin-mcp/profile/` on their machine (the package is
  `mcp-server-linkedin` on PyPI, stickerdaniel/linkedin-mcp-server; verified tool names match
  what's allowlisted and blocked here). `job-scout`'s `tools:` frontmatter allowlists only
  that server's read-only tools (`search_jobs`, `get_job_details`, `get_my_profile`,
  `get_company_profile`, `search_companies`); `hooks/hooks.json` denies `send_message` and
  `connect_with_person` outright, session-wide, regardless of which agent or prompt tries to
  call them - the "never messages or connects for you" rule is enforced at the permission
  layer, not just by instruction. The hook matcher is deliberately broad
  (`mcp__.*[Ll]inked[Ii]n.*__`) so it also covers a LinkedIn server added as a Claude
  Desktop connector (tool prefix `mcp__linkedin__`), which is the recommended route for
  Cowork - inside Cowork's VM the bundled stdio server can't reach linkedin.com (VM network
  allowlist), can't show a login window (no display), and can't see the host's session file
  (separate home directory).
- Indeed and any other job-board MCP servers stay unbundled on purpose (users enable their
  own; `/scan` degrades gracefully without them).

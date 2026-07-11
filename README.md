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

## The commands

| Command | What it does |
|---|---|
| `/setup` | First-time onboarding: builds your `profile/` from your CV and your answers |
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

## Privacy

The plugin ships no personal data and phones nothing home. Everything about you lives in
your own folder. Job sourcing is read-only against public pages and whatever job-search
connectors you choose to enable.

---

## For the maintainer

- This repo is both the plugin and its marketplace (`.claude-plugin/plugin.json` +
  `.claude-plugin/marketplace.json`, `source: "./"`).
- Layout: `commands/` (8), `agents/` (job-scout, role-scorer), `skills/` (ats-scanner,
  cv-rewriter, recruiter-coach).
- To release a change: bump `version` in both JSON files, commit, push. Installed copies
  update via `/plugin marketplace update`.
- Optional extras not bundled on purpose: job-board MCP servers (users enable their own
  connectors; `/scan` degrades gracefully without them).

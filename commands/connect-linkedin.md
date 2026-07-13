---
description: One-time connect to your own LinkedIn session so /scan can source LinkedIn jobs too.
argument-hint: (no arguments)
allowed-tools: Bash, Read, mcp__plugin_job-hunter_linkedin__get_my_profile
---
LinkedIn sourcing is optional. Indeed and public job boards already work without it - only run
this if the user asked to enable LinkedIn.

Before doing anything, tell the user plainly, in your own words, covering all of these points:
- This uses an unofficial, third-party tool (`mcp-server-linkedin`) that reads LinkedIn through
  their own logged-in browser session. It is not an official LinkedIn integration.
- This is against LinkedIn's Terms of Service. LinkedIn can restrict or suspend accounts it
  detects automating access this way. That risk is entirely theirs to accept.
- Once connected, sourcing stays READ-ONLY: job search and their own profile only. This plugin's
  MCP config hard-blocks the underlying tool's message-sending and connection-request features at
  the permission layer - Claude cannot use them even if asked, in this session or any other command.
  All LinkedIn messaging and connecting stays manual, done by the user, by hand.
Then ask them to confirm before proceeding.

## Steps

1. Check the saved session first, without touching LinkedIn: run in Bash
   `uvx mcp-server-linkedin@latest --status`. If it reports a valid session, confirm with
   `mcp__plugin_job-hunter_linkedin__get_my_profile` and stop - they're connected.

2. Otherwise connect, easiest path first (both run in Bash):
   - `uvx mcp-server-linkedin@latest --import-from-browser` - reuses the LinkedIn login
     already in their Chrome/Brave/Edge. No password typed anywhere. Try this first.
   - `uvx mcp-server-linkedin@latest --login` - opens a real browser window for them to
     log in and solve any captcha by hand.
   Both save a persistent session under `~/.linkedin-mcp/profile/` on the machine where
   they ran - nothing is stored in this workspace or this repo.

3. **If this is Claude Desktop Cowork**, say so honestly and don't loop retrying: the
   sandboxed VM has no display for a login window, no network route to linkedin.com, and
   its own home folder - so the bundled connector cannot work inside Cowork. Walk them
   through the "LinkedIn setup (optional)" section of this plugin's README instead: run
   the step-2 login command in their own Terminal on their real computer, then add the
   server to Claude Desktop via Settings -> Developer -> Edit Config
   (`claude_desktop_config.json`, server command `uvx mcp-server-linkedin@latest`), then
   fully restart Claude Desktop. Desktop-level MCP servers are passed through into
   Cowork, and this plugin's message/connect hard-block covers that connector's tools
   too. If they'd rather skip all of this, public boards and `/scan` keep working fine.

4. Once connected, verify with `--status` (and `get_my_profile` if available) and report
   success with the profile name found.

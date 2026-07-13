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

1. Try `mcp__plugin_job-hunter_linkedin__get_my_profile`. If it returns a profile, they're already
   connected - report that and stop.

2. Otherwise, run this in Bash: `uvx mcp-server-linkedin@latest --login`
   - This should open a real browser window for them to log in and solve any captcha by hand,
     then save a local session file.
   - **If Bash can't launch a window** (e.g. running inside Claude Desktop Cowork's sandboxed
     VM, which has no display) the command will fail or hang with no visible browser. Don't loop
     retrying it. Instead tell the user to open their own Terminal app (outside this chat) and run
     that exact command themselves, then come back and run `/connect-linkedin` again to verify.

3. Once the login step succeeds, retry `mcp__plugin_job-hunter_linkedin__get_my_profile` to confirm
   the session works, and report success with the profile name found.

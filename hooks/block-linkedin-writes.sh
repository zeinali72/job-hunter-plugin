#!/bin/bash
jq -n '{
  hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "deny",
    permissionDecisionReason: "job-hunter never messages, connects, or applies on your behalf - that is the plugin'"'"'s iron rule. Send this message or connection request yourself on linkedin.com."
  }
}'
exit 0

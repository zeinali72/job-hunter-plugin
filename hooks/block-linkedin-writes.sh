#!/bin/bash
# No dependencies on purpose (no jq): this must work on any machine, because a
# failed hook would silently stop blocking instead of blocking.
cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "deny",
    "permissionDecisionReason": "job-hunter never messages, connects, or applies on your behalf - that is the plugin's iron rule. Send this message or connection request yourself on linkedin.com."
  }
}
EOF
exit 0

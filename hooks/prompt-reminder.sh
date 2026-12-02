#!/usr/bin/env bash
# Claude Code UserPromptSubmit hook. Adds a one-line reminder to every prompt so the
# team rules stay in focus during long sessions.
echo "Reminder: the team rules loaded at session start are mandatory. Check 00-INDEX.md for the rule files that apply to this request and follow them. Present a plan as a shareable Claude artifact and wait for approval before making any change."
exit 0

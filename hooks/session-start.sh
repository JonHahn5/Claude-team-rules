#!/usr/bin/env bash
# Claude Code SessionStart hook.
# 1. Pulls the latest rules from the git repo (waits a few seconds at most).
# 2. Prints every rules/*.md file to stdout. Claude Code adds this
#    SessionStart output to the session's context.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MAX_WAIT_TENTHS=40   # wait up to 4.0s for the update before using the cached copy

if [ -d "$DIR/.git" ]; then
  (
    GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=3" \
      git -C "$DIR" pull --ff-only --quiet >/dev/null 2>&1
  ) &
  pid=$!
  i=0
  while kill -0 "$pid" 2>/dev/null && [ "$i" -lt "$MAX_WAIT_TENTHS" ]; do
    sleep 0.1
    i=$((i + 1))
  done
  # If it's still running, let it finish in the background; next session gets it.
fi

shopt -s nullglob
files=("$DIR"/rules/*.md)
[ ${#files[@]} -eq 0 ] && exit 0

version="$(git -C "$DIR" rev-parse --short HEAD 2>/dev/null || echo unknown)"
# 00-INDEX.md sorts first, so Claude reads the index before the rule files
echo "<team-rules version=\"$version\">"
for f in "${files[@]}"; do
  echo "<rule-file name=\"$(basename "$f")\">"
  cat "$f"
  echo "</rule-file>"
  echo
done
echo "</team-rules>"
exit 0

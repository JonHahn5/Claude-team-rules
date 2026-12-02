#!/usr/bin/env bash
# Removes the team rules hook and the local clone.
set -euo pipefail
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SETTINGS="$CLAUDE_DIR/settings.json"

if [ -f "$SETTINGS" ]; then
  cp "$SETTINGS" "$SETTINGS.bak.$(date +%Y%m%d%H%M%S)"
  python3 - "$SETTINGS" <<'PY'
import json, sys
path = sys.argv[1]
with open(path) as f:
    data = json.load(f)
hooks = data.get("hooks", {})
for event in ("SessionStart", "UserPromptSubmit"):
    groups = hooks.get(event, [])
    for g in groups:
        g["hooks"] = [h for h in g.get("hooks", [])
                      if "team-rules/hooks/" not in h.get("command", "")]
    groups[:] = [g for g in groups if g.get("hooks")]
    if not groups:
        hooks.pop(event, None)
if data.get("hooks") == {}:
    data.pop("hooks")
with open(path, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY
fi

rm -rf "$CLAUDE_DIR/team-rules"
echo "✓ Team rules removed."

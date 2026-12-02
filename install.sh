#!/usr/bin/env bash
# Installs the team rules into Claude Code.
#   curl -fsSL https://raw.githubusercontent.com/JonHahn5/claude-team-rules/main/install.sh | bash
# Run it again at any time to repair or reinstall.
set -euo pipefail

# ---- EDIT THIS before you publish -------------------------------------------
REPO_URL="${TEAM_RULES_REPO:-https://github.com/JonHahn5/claude-team-rules.git}"
BRANCH="${TEAM_RULES_BRANCH:-main}"
# ------------------------------------------------------------------------------

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
INSTALL_DIR="$CLAUDE_DIR/team-rules"
SETTINGS="$CLAUDE_DIR/settings.json"
HOOKS_DIR="$INSTALL_DIR/hooks"

command -v git >/dev/null || { echo "Error: git is required." >&2; exit 1; }
command -v python3 >/dev/null || { echo "Error: python3 is required." >&2; exit 1; }

mkdir -p "$CLAUDE_DIR"

# 1. Clone the repo, or update the existing clone
if [ -d "$INSTALL_DIR/.git" ]; then
  echo "→ Updating $INSTALL_DIR"
  git -C "$INSTALL_DIR" remote set-url origin "$REPO_URL"
  git -C "$INSTALL_DIR" fetch --quiet origin "$BRANCH"
  git -C "$INSTALL_DIR" checkout --quiet "$BRANCH"
  git -C "$INSTALL_DIR" reset --quiet --hard "origin/$BRANCH"
else
  echo "→ Cloning $REPO_URL into $INSTALL_DIR"
  rm -rf "$INSTALL_DIR"
  git clone --quiet --branch "$BRANCH" "$REPO_URL" "$INSTALL_DIR"
fi
chmod +x "$INSTALL_DIR/hooks/"*.sh

# 2. Register the hooks in settings.json (merging with existing settings)
[ -f "$SETTINGS" ] && cp "$SETTINGS" "$SETTINGS.bak.$(date +%Y%m%d%H%M%S)"

python3 - "$SETTINGS" "$HOOKS_DIR" <<'PY'
import json, os, sys
path, hooks_dir = sys.argv[1], sys.argv[2]
data = {}
if os.path.exists(path) and os.path.getsize(path) > 0:
    with open(path) as f:
        data = json.load(f)
hooks = data.setdefault("hooks", {})

def register(event, script, matcher, timeout):
    groups = hooks.setdefault(event, [])
    # Drop any earlier copy so reinstalling never adds duplicates
    for g in groups:
        g["hooks"] = [h for h in g.get("hooks", [])
                      if f"team-rules/hooks/{script}" not in h.get("command", "")]
    groups[:] = [g for g in groups if g.get("hooks")]
    group = {"hooks": [{"type": "command",
                        "command": f'bash "{hooks_dir}/{script}"',
                        "timeout": timeout}]}
    if matcher:
        group = {"matcher": matcher, **group}
    groups.append(group)

# startup = new session, clear = /clear, compact = after context compaction
register("SessionStart", "session-start.sh", "startup|clear|compact", 15)
register("UserPromptSubmit", "prompt-reminder.sh", None, 5)

with open(path, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

echo "✓ Installed. The rules load at the start of every new Claude Code session."
echo "  Rules:    $INSTALL_DIR/rules/"
echo "  Settings: $SETTINGS"

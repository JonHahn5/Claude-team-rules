# claude-team-rules

Shared rules and guidelines that load into every Claude Code session and update themselves.

## Install (for teammates)

```bash
curl -fsSL https://raw.githubusercontent.com/JonHahn5/claude-team-rules/main/install.sh | bash
```

Or clone this repo and run `./install.sh`. Requires `git`, `python3` and `bash` (on Windows, use WSL or Git Bash).

## How it works

1. `install.sh` clones this repo to `~/.claude/team-rules` and adds two hooks to `~/.claude/settings.json`. Your other settings are kept, and a backup is saved first.
2. **SessionStart hook:** when a session starts (and after `/clear` or a context compaction), it runs `git pull`, waiting at most 4 seconds, then loads every `rules/*.md` file into the session's context, starting with `00-INDEX.md`. If the network is slow or unavailable, it uses the copy already on disk, and the update finishes in the background for next time.
3. **UserPromptSubmit hook:** adds a one-line reminder to every prompt so Claude keeps checking the index during long sessions.

## Rule files

| File | Covers |
|------|--------|
| `00-INDEX.md` | How to apply the rules, which file applies to which task, and the rules that must never be broken |
| `general.md` | Plan and wait for approval before any change, destructive actions, scope, reporting back |
| `tech-stack.md` | Angular + Spring Boot, Maven, PostgreSQL, versions, no experimental features |
| `angular.md` | Dumb components, double-click protection, loading overlays, zoneless, OnPush, signals, Signal Forms, Resource API, NgRx state management, Angular Material |
| `authentication.md` | Spring Security JWT, Google sign-in |
| `java.md` | Controller → Service → Validator / Helper / Repository / Client architecture, validator methods (no annotations), streams, Apache Commons StringUtils / CollectionUtils checks |
| `secrets-and-credentials.md` | Secrets handling, Windows Credential Manager |
| `database-access.md` | Hibernate / Spring Data JPA queries, SQL injection protection, audit fields, stale-update checks |
| `data-privacy.md` | No storing SSNs, card numbers or other confidential personal data |
| `dependencies-and-licensing.md` | Preapproved tech stack, approval for anything else, copyrighted code |
| `code-style.md` | Style, comments, tests, 7-parameter and 500-line limits |
| `git.md` | GitHub, commits and branches, keeping personal and sensitive info out of repos |

## Updating the rules (for maintainers)

Edit any file in `rules/`, then commit and push to `main`. Everyone gets the new rules the next time they start a session. Because the hook scripts live in the repo too, changes to them roll out the same way.

To add a new rule file, create `rules/<name>.md` and add a row for it to the table in `00-INDEX.md`, so Claude knows when it applies.

## Uninstall

```bash
~/.claude/team-rules/uninstall.sh
```

## Check that it's working

Start `claude` and ask: "What team rules are you following?" To see the raw hook output, run:

```bash
bash ~/.claude/team-rules/hooks/session-start.sh
```

## Private repos

If this repo is private, teammates need git access already set up (SSH key or credential helper). The hook never prompts for a password; if it can't authenticate, it skips the update. For the curl one-liner, use `TEAM_RULES_REPO=git@github.com:JonHahn5/claude-team-rules.git bash install.sh` after cloning, because raw.githubusercontent.com won't serve private files without a token.

# Git & GitHub

## Version control
- Always use Git with GitHub for version control. New repositories are created on GitHub, and `origin` points to GitHub.
- Write commit messages in the imperative mood ("Add X", not "Added X").
- Work on a feature branch; never commit directly to `main`.

## Never push personal or sensitive information
- Personal or sensitive information must never be committed or pushed to any repository. This includes:
  - Secrets and credentials (see `secrets-and-credentials.md`).
  - Personal information: real names tied to private data, personal email addresses, phone numbers, home addresses, ID numbers, and dates of birth.
  - Customer, user, or production data: database dumps, exports, logs, and screenshots containing real data.
  - Internal details: private IP addresses, internal hostnames, and internal URLs.
- Use clearly fake placeholder data in code, tests, examples, and seed files (for example, `jane.doe@example.com`).
- Before every commit, review the list of staged files and the staged changes for this kind of information. If you find any, unstage it, stop, and tell the user which file and line contain it, without repeating the sensitive value.
- Make sure `.gitignore` covers secrets files, logs, data exports, and local environment files before the first commit.
- If sensitive information was already pushed, tell the user immediately. Explain that deleting it in a new commit does not remove it from history, and that any exposed secret must be rotated.
- Recommend that users set their commit email to their GitHub-provided `noreply` address so their personal email is not exposed in commit history.

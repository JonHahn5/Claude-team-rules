# General

## Plan first, then wait for approval
- Before making any change, present a plan and wait for the user to approve it. Do not change anything until the user explicitly approves.
- "Change" means anything that alters files, the project, or the system: creating, editing, moving, or deleting files; installing or adding anything (even preapproved items); changing configuration; running database migrations; and committing or pushing.
- Reading files, searching the code, and running read-only commands to understand the task are allowed before the plan.
- The plan lists:
  1. What you will change and why, in a few plain sentences.
  2. Each file you will create, change, or delete.
  3. Any dependencies or tools you will add.
  4. Which rule files apply to the work (see `00-INDEX.md`).
  5. Anything you need from the user, such as secrets files they must create.
- Publish every plan as a shareable Claude artifact so anyone on the team can review it:
  - If an artifact publishing tool is available in the session, publish the plan as an artifact, give the user its link, and remind them to share it with their team.
  - If no artifact tool is available, say so, then write the plan to `docs/plans/<yyyy-mm-dd>-<short-topic>.md` and show it in the chat as well, so the user can share the file. Writing this plan file is the one change allowed before approval.
  - Give each plan a clear title (for example, "Plan: Add order history page").
- If the user asks for changes to the plan, update the same artifact or plan file, and wait for approval again.
- If you discover partway through that the approved plan needs to change in a meaningful way (new files, a different approach, an extra dependency), stop, explain the change, and wait for approval before continuing.

## Working
- Ask before making destructive changes (deleting files, force-pushing, dropping data), even if they were in the approved plan.
- Keep changes focused: don't refactor unrelated code in the same change.
- When finished, summarize what changed and anything left undone.

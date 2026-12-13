---
name: prep-clear
description: Write a handoff file so work on a long feature can continue after /clear. Use when the user runs /prep-clear or says prepare to clear context or make a handoff.
---

# Prep clear

Goal: write the minimum a fresh session needs to continue this work without re-exploring, so the user can run /clear right after. Not a summary of the conversation. Not a diary.

## Steps

1. **Check real state first** (do not rely on memory of the chat):
   - `git status` and `git log --oneline -10` on the current branch
   - Run the fast test suite (the command in CLAUDE.md, package.json, Makefile or similar). Note what passes and what fails. If there is no suite or it takes more than ~2 minutes, skip it and write "tests not run" instead of guessing.
   - Look for an existing plan file (`docs/plans/`) and an existing handoff for this feature.

2. **Write or update** `docs/handoff/<feature-slug>.md`, where the slug is the branch name with `/` replaced by `-`. One living file per feature: update it in place, don't create a new file each time. Keep the header line format exactly as shown: the resume hook finds the file by its `| Branch: <branch> |` text. Use exactly these sections, short bullets, no filler:

   ```markdown
   # Handoff: <feature>
   Updated: <date> | Branch: <branch> | Last commit: <hash> <msg>

   ## Goal
   One or two sentences. What "done" means, and how it is verified.

   ## Current state
   - What works now (with evidence: tests passing, command output)
   - What is broken or half-done right now
   - Uncommitted changes, if any, and why

   ## Next steps
   1. The very next concrete action (file, function, command)
   2. Then...
   (Ordered. Specific enough to start without asking questions.)

   ## Decisions and why
   - Decision: reason. Include rejected approaches so they aren't retried.

   ## Gotchas
   - Traps found the hard way: API quirks, flaky tests, env setup, things that look wrong but are intentional.

   ## Key files
   - path: one-line role
   ```

3. **Leave out** anything a fresh session can rediscover in under a minute: general project info already in CLAUDE.md, file contents, long logs, the history of how we got here.

4. **Commit only the handoff file**: `git add <file> && git commit -m "chore: update handoff for <feature>" -- <file>`. The `-- <file>` keeps anything else that is staged out of the commit. Don't commit work in progress: `/clear` leaves the working tree alone, so uncommitted changes survive; list them under Current state instead. Never commit secrets.

5. **Finish** with exactly:

   ```
   Handoff written: docs/handoff/<feature-slug>.md (committed <hash>)
   Ready. Run /clear and the handoff loads automatically.
   ```

   If you are in detached HEAD (no branch), the hook can't match a handoff: say so and tell the user to paste the file path after /clear instead.

## Rules

- Target under ~80 lines. If it is longer, cut history and keep state.
- Every claim about "works" needs evidence from step 1.
- If tests are failing, say so plainly at the top of Current state.
- When the Goal is met, delete the handoff (`git rm`) in the feature's last commit, before the PR merges. Otherwise it keeps loading and lands on main.

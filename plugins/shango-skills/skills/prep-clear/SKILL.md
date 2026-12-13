---
name: prep-clear
description: Write a handoff file so work on a long feature can continue after /clear. Use when the user runs /prep-clear or says prepare to clear context or make a handoff.
---

# Prep clear

Goal: write the minimum a fresh session needs to continue this work without re-exploring, so the user can run /clear right after. Not a summary of the conversation. Not a diary.

## Steps

1. **Check real state first** (do not rely on memory of the chat):
   - `git status` and `git log --oneline -10` on the current branch
   - Run the fast test suite. Note what passes and what fails.
   - Look for an existing plan file (`docs/plans/`) and an existing handoff for this feature.

2. **Write or update** `docs/handoff/<feature-slug>.md`. One living file per feature: update it in place, don't create a new file each time. Use exactly these sections, short bullets, no filler:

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

4. **Commit** the handoff file (and any work in a safe state) with message `chore: update handoff for <feature>`. Never commit secrets.

5. **Finish** with exactly:

   ```
   Handoff written: docs/handoff/<feature-slug>.md (committed <hash>)
   Ready. Run /clear and the handoff loads automatically.
   ```

## Rules

- Target under ~80 lines. If it is longer, cut history and keep state.
- Every claim about "works" needs evidence from step 1.
- If tests are failing, say so plainly at the top of Current state.

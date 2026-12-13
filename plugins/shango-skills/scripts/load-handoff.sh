#!/usr/bin/env bash
# Prints the handoff for the current git branch so Claude Code adds it to the new session's context.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
branch=$(git branch --show-current 2>/dev/null)
[ -z "$branch" ] && exit 0
f=$(grep -lF "| Branch: $branch |" docs/handoff/*.md 2>/dev/null | xargs -r ls -t | head -1)
if [ -z "$f" ]; then
  ls docs/handoff/*.md >/dev/null 2>&1 && echo "No handoff for branch $branch (other branches have one in docs/handoff/). Load one only if the user asks."
  exit 0
fi
echo "Resuming from handoff $f. Check it against git status (and anything newer you already know from this session), confirm the next step in one line, then continue from Next steps 1."
cat "$f"

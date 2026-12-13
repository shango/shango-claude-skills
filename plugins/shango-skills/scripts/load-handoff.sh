#!/usr/bin/env bash
# Prints the newest handoff file so Claude Code adds it to the new session's context.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
f=$(ls -t docs/handoff/*.md 2>/dev/null | head -1)
[ -z "$f" ] && exit 0
echo "Resuming from handoff $f. Read it, confirm the next step in one line, then continue from Next steps 1."
cat "$f"

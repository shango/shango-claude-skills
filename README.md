# shango-claude-skills

Personal Claude Code plugin: skills, hooks and agents.

## Contents

| Piece | Path | What it does |
| --- | --- | --- |
| `/prep-clear` skill | `plugins/shango-skills/skills/prep-clear/SKILL.md` | Writes and commits `docs/handoff/<feature>.md` so work can continue after `/clear` |
| Handoff hook | `plugins/shango-skills/hooks/hooks.json` + `scripts/load-handoff.sh` | After `/clear` or compaction, loads the current branch's handoff into the session |
| `reviewer` agent | `plugins/shango-skills/agents/reviewer.md` | Read-only diff review: bugs, security, missing tests |

## Install

In Claude Code:

```
/plugin marketplace add <your-github-user>/shango-claude-skills
/plugin install shango-skills@shango-claude-skills
```

Private repo: make sure `git` can clone it (SSH key or `gh auth login`).

## Use

1. `/prep-clear` (or "let's prepare to clear context")
2. `/clear`, and the handoff for the current branch loads automatically
3. When the feature is done, delete its handoff before merging

## Add a new skill

1. Create `plugins/shango-skills/skills/<name>/SKILL.md`
2. Bump `version` in `plugins/shango-skills/.claude-plugin/plugin.json`
3. Commit and push, then run `/plugin marketplace update shango-claude-skills` on each machine

Check the structure any time with `claude plugin validate .`

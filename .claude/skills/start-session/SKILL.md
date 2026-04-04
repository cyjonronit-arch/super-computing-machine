---
name: start-session
description: Load project context at session start. Reads hindsight, project design.md, and git status. Run at the beginning of each session.
---

## Process

Run the following silently:
1. Read `.claude/hindsight.md` (project-level, if it exists)
2. Read `~/.claude/hindsight.md` (global, cross-project context)
3. Read `.claude/design.md` (project design system, if it exists)
4. `git log --oneline -5`
5. `git status --short`
6. `git branch --show-current`

## Decision rule

**If no project-level hindsight exists:**
Say: "No prior session data for this project. What's the goal for this session?"

**If nothing notable has changed** (hindsight matches recent commits, no uncommitted changes):
Load silently. Say nothing. Be ready.

**If something notable has changed** (new commits, uncommitted changes, open threads):
Brief two to four sentence briefing:
"Last session: [what shipped]. Open: [threads or starting point]. Git: [branch + uncommitted changes]."

Then stop. Do not suggest next steps unless asked.

In all cases: load the full context into working memory so agents can reference it.

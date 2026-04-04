---
name: end-session
description: Capture session learnings and write to hindsight.md. Run at the end of each session to preserve context for next time.
---

## Process

### Step 1: Summarize the session
Review what happened in this session:
- What was built, changed, or decided?
- What's in progress (not finished)?
- What questions or decisions are still open?
- Were there any surprising findings or important context?

### Step 2: Write project hindsight
Update `.claude/hindsight.md` with:

```markdown
## Last session
[One paragraph: what happened, what shipped, key decisions made]

## Open threads
[Bulleted list of things in progress or needing follow-up]

## Decisions made
[Key decisions and their rationale, so future sessions don't re-litigate]

## Notes
[Anything important for next session: gotchas, context, things to remember]
```

### Step 3: Check for cross-project learnings
If anything learned this session applies beyond this project:
- A useful pattern, tool, or approach
- A mistake worth avoiding elsewhere
- A decision that affects multiple projects

Ask: "Should I update global hindsight (~/.claude/hindsight.md) with [specific learning]?"

Only update global if the user confirms.

### Step 4: Confirm
Say: "Session captured. [One sentence summary of what was saved.]"

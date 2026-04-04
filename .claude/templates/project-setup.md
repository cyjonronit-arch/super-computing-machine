# Project Setup Checklist

Use this when starting a new project. Copy `templates/design.md` to your project's `.claude/` folder and fill in the details.

## Step 1: Create project .claude/ folder
```bash
mkdir -p .claude
cp ~/.claude/templates/design.md .claude/design.md
```

## Step 2: Fill in design.md
Open `.claude/design.md` and customize:

- [ ] **Colors** — paste your project's color tokens (light + dark mode)
- [ ] **Typography** — set your font family, scale, and weights
- [ ] **Spacing** — confirm or adjust the spacing scale
- [ ] **Components** — list your component library and any project-specific overrides
- [ ] **Brand voice** — set the tone, personality, and writing rules for this project
- [ ] **Do/Don't** — add project-specific constraints

## Step 3: Add project context (optional)
Create `.claude/CLAUDE.md` in the project with project-specific instructions:

```markdown
# [Project Name]

## What this project is
[One paragraph describing the product and its users]

## Design context
@design.md

## Current focus
[What you're working on right now]

## Key decisions
[Important decisions already made that Claude should know about]
```

## Step 4: Add reference materials (optional)
Create a `.claude/references/` folder for:
- Competitive screenshots with annotations
- User personas
- Research findings
- Mood boards or style references
- Architecture diagrams

## Step 5: Verify
Start a Claude Code session in the project. Run `/start-session`. You should see your project context loaded.

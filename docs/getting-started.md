# Getting Started with Claude Code for Designers

A step-by-step guide for designers who have never used Claude Code before.

## What is Claude Code?

Claude Code is a command-line tool that lets you work with Claude AI directly in your terminal. It can read your files, write code, run commands, and connect to tools like Figma. Think of it as having a senior engineer and design partner sitting next to you.

## Prerequisites

1. **Claude Code installed** — follow [Anthropic's install guide](https://docs.anthropic.com/en/docs/claude-code)
2. **A code editor** — VS Code, Cursor, or similar
3. **Node.js** — for running web projects
4. **This playbook installed** — run `./setup.sh` from the repo

## Your first session

### 1. Open your terminal
On Mac: open Terminal or iTerm. Navigate to a project folder:
```bash
cd ~/Projects/my-project
```

### 2. Start Claude Code
```bash
claude
```

You should see a prompt. Claude has loaded your playbook (agents, rules, skills).

### 3. Try a design review
If you have an existing project with UI code:
```
/design-review src/components/Button.tsx
```

Claude will analyze the component across 6 dimensions and give you specific, actionable feedback.

### 4. Try the builder
Describe a UI you want to build:
```
Build a settings page with a sidebar navigation and a form for user profile.
Use shadcn/ui components. The sidebar should highlight the active section.
```

Claude will create real, working code. Not a mockup. Real Next.js components.

### 5. Try a thought partner
Ask the design lead for a gut check:
```
I'm designing a notification system. Should I use a dropdown from the bell
icon, a dedicated notifications page, or both? The app is a project
management tool for small teams.
```

## Key concepts

### Agents
Agents are specialized roles you can spawn. They think differently:
- `design-lead` — challenges your design thinking
- `builder` — writes code from your designs
- `dev-advisor` — tells you what's feasible

You don't need to explicitly spawn them for most tasks. Claude uses them automatically based on what you're asking.

### Skills
Skills are structured workflows you invoke with `/`:
- `/design-review` — critique a component
- `/rapid-prototype` — build from a design
- `/accessibility-audit` — check WCAG compliance

### Rules
Rules load automatically every session. They set the standards:
- How spacing, typography, and color should be used
- Accessibility requirements
- Animation principles

You can customize these in `~/.claude/rules/`.

### Memory (hindsight)
Claude remembers what happened last session. Run `/end-session` before you stop working, and `/start-session` when you start again. Context carries forward.

### Project design.md
For project-specific context (brand colors, design tokens, personas), create a `.claude/design.md` in your project folder. Copy the template:
```bash
cp ~/.claude/templates/design.md .claude/design.md
```

## Common workflows

### "I have a Figma design, build it"
1. Copy the Figma frame URL
2. Tell Claude: "Build this design: [paste Figma URL]"
3. Claude pulls the design via Figma MCP and builds it

### "Review my work"
1. `/design-review src/app/page.tsx`
2. Get structured feedback across hierarchy, system, interaction, accessibility, responsive, and craft

### "Is this feasible?"
1. Describe what you want to build
2. Ask: "Is this feasible? What's the engineering complexity?"
3. The dev-advisor agent will give you an honest assessment

### "Help me write better copy"
1. Point Claude at your component: "Review the copy in this component"
2. The ux-writer gives you: current text, suggested rewrite, and why

## Tips

- **Be specific.** "Make it look better" gets generic results. "The primary CTA is competing with the navigation. Fix the hierarchy." gets precise results.
- **Share context.** The more Claude knows about your project (via design.md), the better the output.
- **Iterate.** Don't accept the first output. Push back: "The spacing feels too tight. Use more breathing room between sections."
- **Use Figma.** If you have designs in Figma, share the URL. Claude can see and understand your designs.

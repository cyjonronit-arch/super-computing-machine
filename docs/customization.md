# Customization Guide

How to adapt the Design Playbook for your team.

## Step 1: Team context

Edit `~/.claude/team-context.md` to describe:
- Who your team is and what you work on
- Your design philosophy (what you value, how you make decisions)
- Your non-negotiables (things Claude should always or never do)
- Your tech stack (component library, framework, tools)
- Current focus (what you're working on right now)

This file loads every session. Keep it concise and current.

## Step 2: Rules

The playbook ships with 5 rules in `~/.claude/rules/`. Customize them:

### design-principles.md
Add your team's specific principles at the bottom (marked with a CUSTOMIZE comment). What trade-offs does your team consistently make? What do you value most?

### design-standards.md
Adjust the spacing scale, typography rules, and component standards to match your team's system. If you use a different spacing scale or component library, update it here.

### accessibility.md
This one should need minimal changes. WCAG 2.1 AA is the standard. Add stricter requirements if your product needs them (healthcare, government, etc.).

### brand-voice.md
Customize the tone section for your product's personality. Add specific words you use/avoid, your reading level target, and product-specific copy patterns.

### motion.md
Adjust timing and easing to match your product's personality. The principles (intentional, spring physics, 200-400ms) are universal, but your specific hover behaviors and transition styles may differ.

## Step 3: Project-level design.md

For each project, copy the template and fill in:
```bash
mkdir -p .claude
cp ~/.claude/templates/design.md .claude/design.md
```

This is where your actual design tokens live: colors (light + dark), typography choices, spacing overrides, component customizations, and brand guidelines.

## Step 4: Add your own agents

Create new `.md` files in `~/.claude/agents/`. Follow the frontmatter format:

```yaml
---
name: your-agent-name
description: What this agent does. When to use it.
model: sonnet  # optional, defaults to session model
tools: Read, Edit, Write  # optional, what tools it can use
skills:
  - skill-name  # optional, what skills it can invoke
---
```

Then write the agent's persona, behaviors, and rules below the frontmatter.

## Step 5: Add your own skills

Create a directory in `~/.claude/skills/your-skill-name/` with a `SKILL.md` file:

```yaml
---
name: your-skill-name
description: What this skill does. When to invoke it.
---
```

Then write the skill's process: steps, inputs, outputs, format.

## Tips

- **Start with the defaults.** Use the playbook as-is for a week before customizing. See what works and what doesn't.
- **Customize rules first.** Rules have the highest impact since they load every session.
- **Keep team-context.md short.** If it's longer than 50 lines, you're putting too much in it.
- **Use project design.md for specifics.** Team-level rules are principles. Project-level design.md is data (tokens, brands, personas).

# Design Playbook

A pre-configured Claude Code setup for design teams. Agents, skills, rules, and templates built for designers who ship.

## What you get

**9 agents** across strategy, execution, and cross-functional roles:

| Agent | What it does |
|-------|-------------|
| `design-lead` | Strategic design thinking. UX direction, design system decisions, trade-offs. |
| `product-perspective` | Product and business lens. User needs, priorities, MVP scope. |
| `dev-advisor` | Engineering feasibility. "Is this buildable? What's the complexity?" |
| `designer` | Hands-on execution. UI audits, accessibility, polish. |
| `ux-writer` | Microcopy. Error messages, button labels, voice and tone. |
| `builder` | Turns designs into shippable Next.js code. The POC machine. |
| `frontend` | Production-grade components. Architecture, performance, interactions. |
| `research-synthesizer` | Raw research into actionable design insights. |
| `design-ops` | Design system health. Consistency, gaps, documentation. |

**8 skills** you can invoke on demand:

| Skill | Command | What it does |
|-------|---------|-------------|
| Design Review | `/design-review` | 6-dimension critique (hierarchy, system, interaction, a11y, responsive, craft) |
| Accessibility Audit | `/accessibility-audit` | WCAG 2.1 AA compliance check |
| Handoff Spec | `/handoff-spec` | Generate developer-ready specs |
| Component Spec | `/component-spec` | Spec a design system component |
| Design System Audit | `/design-system-audit` | Audit system consistency and gaps |
| Rapid Prototype | `/rapid-prototype` | Turn a design into working code fast |
| Start Session | `/start-session` | Load project context |
| End Session | `/end-session` | Capture session learnings |

**5 rules** always loaded:

- Design principles (hierarchy, simplicity, user-first)
- Design standards (spacing, typography, components, responsive)
- Accessibility (WCAG 2.1 AA, non-negotiable)
- Brand voice (tone, writing rules, copy patterns)
- Motion (animation philosophy, interaction specs)

**Memory system** that carries context between sessions.

**Templates** for project-level design system setup.

## Install

```bash
git clone https://github.com/YOUR_USERNAME/design-playbook.git
cd design-playbook
./setup.sh
```

The setup script installs everything to `~/.claude/`. It backs up your existing setup if you have one.

## Quick start

After install:

1. **Customize your team context:**
   ```
   Edit ~/.claude/team-context.md
   ```
   Describe your team, philosophy, and non-negotiables.

2. **Start a Claude Code session** in any project and try:
   - `/design-review` on any UI component
   - Ask the `design-lead` for a gut check on a design direction
   - Ask the `builder` to turn a Figma design into working code

3. **Set up a project** (optional):
   ```bash
   mkdir -p .claude
   cp ~/.claude/templates/design.md .claude/design.md
   ```
   Fill in your project's tokens, brand, and components.

## Project structure

```
.claude/
├── CLAUDE.md              # Main config
├── settings.json          # Model + hooks
├── team-context.md        # Your team (customize this)
├── hindsight.md           # Session memory (auto-updated)
├── agents/                # 9 design team agents
├── skills/                # 8 invokable workflows
├── rules/                 # 5 always-on standards
└── templates/             # Project setup templates
```

## Customization

See [docs/customization.md](docs/customization.md) for how to adapt the playbook for your team.

## For designers new to Claude Code

See [docs/getting-started.md](docs/getting-started.md) for a step-by-step introduction.

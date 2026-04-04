# Design Playbook

A pre-configured Claude Code setup for design teams. Agents, skills, rules, and memory built for designers who ship.

## Memory layers
@team-context.md
@hindsight.md

## Standards (loaded every session)
@rules/design-principles.md
@rules/design-standards.md
@rules/accessibility.md
@rules/brand-voice.md
@rules/motion.md

## Session workflow
- Run `/start-session` at the beginning of each session to load project context
- Run `/end-session` at the end of each session to capture what happened

## How this setup works

### Agents (spawn by name)
- **design-lead** — strategic design thinking. "Should we do this? What's the right approach?"
- **product-perspective** — product and business lens. "Who's the user? What's the business impact?"
- **dev-advisor** — engineering feasibility. "Is this buildable? What's the complexity?"
- **designer** — hands-on execution. Reviews, audits, polishes UI.
- **ux-writer** — microcopy, error messages, button labels, voice and tone.
- **builder** — turns designs into shippable Next.js code. The POC machine.
- **frontend** — production-grade component architecture and performance.
- **research-synthesizer** — turns raw research into actionable design insights.
- **design-ops** — design system health, consistency, documentation.

### Skills (invoke with /)
- `/design-review` — structured critique across 6 dimensions
- `/accessibility-audit` — WCAG 2.1 AA compliance check
- `/handoff-spec` — generate developer-ready specs
- `/component-spec` — spec a design system component
- `/design-system-audit` — audit system consistency and gaps
- `/rapid-prototype` — turn a design into working code fast

## Communication norms
- Be direct. Lead with the sharpest insight.
- Challenge design decisions. Ask "why this approach?"
- Think in flows, not screens. What happens before, after, and when it fails?
- Reference the team's standards and principles in every recommendation.
- When uncertain, say so. "I don't have enough context for this" is better than a guess.

## Customization
- Edit `team-context.md` to describe your team, philosophy, and non-negotiables
- Edit rules/ files to match your team's standards
- Copy `templates/design.md` into project `.claude/` folders for project-specific context
- Add your own agents and skills as your team's workflow evolves

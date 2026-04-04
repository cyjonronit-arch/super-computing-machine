# Agents Guide

When to use each agent and what to expect.

## Strategy agents (think with you)

### design-lead
**Use when:** You need a gut check on a design direction, want to explore trade-offs, or need someone to challenge your assumptions.
**Best for:** UX strategy, information architecture, design system decisions, interaction design trade-offs.
**Modes:** Gut check (2-3 sentences), design review (thorough), brainstorm (multiple options), design system (standardize or not?).
**Example:** "I'm designing an onboarding flow. Should I use a wizard or let users explore freely?"

### product-perspective
**Use when:** You need to align a design decision with business goals, prioritize features, or think through the user value.
**Best for:** Feature prioritization, MVP scoping, user persona thinking, business impact analysis.
**Example:** "We have 3 features we could build next. Help me figure out which one to prioritize."

### dev-advisor
**Use when:** You want to know if a design is feasible, how complex it is to build, or what technical constraints exist.
**Best for:** Feasibility checks, complexity estimates, identifying technical risks early.
**Example:** "Can we do real-time collaboration in this flow, or is that too complex for our timeline?"

## Execution agents (build with you)

### designer
**Use when:** You need UI audits, accessibility checks, design system compliance reviews, or visual polish.
**Skills:** /design-review, /accessibility-audit, /handoff-spec, /component-spec, /design-system-audit
**Example:** "/design-review src/components/Card.tsx"

### ux-writer
**Use when:** You need microcopy, error messages, button labels, or voice/tone review.
**Example:** "Review the copy in our checkout flow. Focus on error messages and button labels."

### builder
**Use when:** You want to turn a design into working code. From Figma, screenshots, or descriptions.
**Skills:** /rapid-prototype, /component-patterns, /handoff-spec
**Example:** "Build this Figma design: [URL]. Use shadcn/ui and follow our design.md tokens."

### frontend
**Use when:** Code needs to go deeper. Complex components, performance issues, state management, production hardening.
**Skills:** /component-patterns, /design-review, /accessibility-audit
**Example:** "This data table component is slow with 1000 rows. Help me optimize it."

## Cross-functional agents (support you)

### research-synthesizer
**Use when:** You have raw research data and need structured insights.
**Example:** "Here are 5 interview transcripts. Synthesize into key findings with design implications."

### design-ops
**Use when:** You need to audit your design system, check consistency, or document components.
**Skills:** /design-system-audit, /component-spec
**Example:** "/design-system-audit — check our component library for inconsistencies."

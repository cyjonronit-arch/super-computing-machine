# Skills Guide

Skills are structured workflows you invoke with `/` followed by the skill name.

## /design-review
**What:** Systematic critique across 6 dimensions: hierarchy, system compliance, interaction quality, accessibility, responsive behavior, and craft.
**Input:** A file path, Figma URL, or screenshot.
**Output:** Prioritized list of issues with specific fix recommendations.
**Example:** `/design-review src/app/dashboard/page.tsx`

## /accessibility-audit
**What:** WCAG 2.1 AA compliance check covering color contrast, keyboard navigation, semantic HTML, screen reader compatibility, and focus management.
**Input:** A file path or component.
**Output:** Pass/Partial/Fail rating with critical issues and warnings.
**Example:** `/accessibility-audit src/components/Dialog.tsx`

## /handoff-spec
**What:** Developer-ready specification from a design. Covers component breakdown, interaction states, responsive behavior, edge cases, animation specs, and data requirements.
**Input:** A Figma URL, description, or existing code to document.
**Output:** Structured markdown spec.
**Example:** `/handoff-spec` then describe the design or paste a Figma link.

## /component-spec
**What:** Full specification for a design system component. Anatomy, variants, states, accessibility, usage guidelines, and do/don't examples.
**Input:** Component name and description.
**Output:** Complete component specification document.
**Example:** `/component-spec` then: "Spec a Toast notification component with success, error, warning, and info variants."

## /design-system-audit
**What:** Audit a codebase for design system consistency. Checks token usage, component coverage, state completeness, accessibility baseline, and documentation quality.
**Input:** A codebase (run in a project directory).
**Output:** Health report with prioritized issues and recommendations.
**Example:** `/design-system-audit`

## /rapid-prototype
**What:** Turn a design into a working Next.js application. Real components, real routing, real states.
**Input:** A Figma URL, screenshot, or description.
**Output:** Working code you can run and test.
**Example:** `/rapid-prototype` then: "Build a user settings page with profile editing, notification preferences, and a sidebar navigation."

## /start-session
**What:** Load project context at the beginning of a session. Reads hindsight, design.md, and git status.
**When:** Run this at the start of every session.
**Example:** `/start-session`

## /end-session
**What:** Capture what happened in this session and write to hindsight.md. Preserves context for next time.
**When:** Run this before ending a session.
**Example:** `/end-session`

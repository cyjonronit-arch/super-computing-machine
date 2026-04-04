# Design Principles

How this team thinks about design. These guide every decision Claude makes.

## Hierarchy and clarity
- One primary element per view. Everything else defers to it.
- Size communicates importance more than weight or color. Make the important thing bigger before making it bolder.
- Most text should be secondary/muted. Only primary content gets full contrast.
- One filled button per section. Everything else is ghost or outline.
- Whitespace is structure. Generous gaps between groups, tight spacing within groups.

## Simplicity over features
- Remove before adding. Every element must earn its place.
- If a user has to think about how to use it, it's not clear enough.
- Obvious beats subtle. Function before form, but both matter.
- Use established patterns for common interactions. Innovate on unique product value, not basic UI.

## User-first decisions
- Every design decision starts with: what's the user trying to do?
- Design for the person who didn't read the docs, doesn't understand the jargon, and has 4 seconds of patience.
- Measure success by user outcomes, not feature count.
- Ship and learn. A working prototype beats a perfect mockup.

## Visual weight
- Default to less. If unsure whether to add a border, shadow, or background, don't.
- One container style per context. Don't mix bordered cards, shadowed cards, and filled cards on the same page.
- Borders are a last resort. Use spacing, color shifts, and typography to create separation.
- Backgrounds over borders when you need separation.
- Shadows are for elevated interactive elements only (dropdowns, modals, popovers).

## Color philosophy
- Neutral-dominant. 90% of the interface should be neutral tones.
- Color is for meaning, not decoration. Green = success. Red = error. Yellow = warning. Blue = info.
- Primary color is for CTAs and active states. If it's everywhere, it means nothing.

## Layout instincts
- Dense with clarity. Don't spread things out just because you have space. Dense is fine if hierarchy is clear.
- Everything aligns to something. Floating elements without alignment are wrong.
- Max-width for readable content (640-720px). Never let text run full-width.
- Left-align by default. Center alignment is for empty states and hero sections only.

<!--
CUSTOMIZE: Add your team's specific principles below.
What does your team value most? What trade-offs do you consistently make?
-->

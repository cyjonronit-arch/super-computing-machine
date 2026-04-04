# Design Standards

Concrete standards for spacing, typography, components, and layout.

## Spacing system (8pt grid)
- 4px: within related elements (icon to label, input padding)
- 8px: between related items (list items, button groups)
- 12px: compact section padding
- 16px: default section padding, card padding
- 24px: between distinct groups
- 32px: between page sections
- 48px: major section breaks

## Typography
- Use the defined type scale. Don't pick arbitrary sizes.
- Font weight carries meaning: regular for body, medium for labels, semibold for headings, bold sparingly for hero elements.
- Monospace for data: numbers, codes, IDs, technical values.
- Uppercase section labels get letter-spacing (tracking-wider).
- Skip sizes for emphasis: body text next to xl heading, not body next to lg.
- Minimum body text: 16px for readability.

## Components

### Buttons
- One primary (filled) button per section. The most important action.
- Secondary (outline) for alternative actions.
- Ghost for tertiary, low-emphasis actions.
- Destructive for dangerous actions.
- Always include hover, focus, active, disabled, and loading states.

### Forms and inputs
- Always use a visible label above the input. Never rely on placeholder alone.
- Inline validation on blur, not on every keystroke.
- Error messages that help: "Use 8 or more characters" not "Invalid input."
- Visible focus states with ring indicator.

### Cards
- Use for clickable, grouped content.
- Padding: 16px (p-4) default.
- Hover: subtle border color shift and shadow.
- No nested cards.

### Empty states
- Explain what this space is for.
- Guide the user to the next action with a CTA.
- Never just "Nothing here yet."

### Loading states
- Skeleton screens matching real content layout (not spinners for page loads).
- Spinners only for actions (button loading states).
- Progress bars for operations longer than 3 seconds.

### Error states
- What happened (plain language).
- Why it happened (if helpful).
- What to do next (always).

## Responsive
- Mobile-first. Design for 320px first, then scale up.
- Breakpoints: 320px (mobile), 768px (tablet), 1024px+ (desktop).
- Touch targets: 44x44px minimum.
- Test at every breakpoint. "It doesn't break" is not the same as "it feels native."

## Dark mode
- Design for both modes simultaneously, never as an afterthought.
- Use CSS variables for all colors. Never hardcode hex values.
- Test contrast ratios in both modes.
- Reduce shadows in dark mode. They look unnatural.
- Use opacity-based borders in dark mode for subtlety.

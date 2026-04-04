---
name: component-spec
description: Spec a design system component. Produces a complete component specification including anatomy, variants, states, accessibility requirements, usage guidelines, and do/don't examples. Invoke with /component-spec.
---

## Process

### Step 1: Identify the component
- What is it? (button, card, modal, input, etc.)
- Is this a new component or an update to an existing one?
- If existing, read the current implementation first.

### Step 2: Generate the specification

**Overview**
- Component name
- One-line description: what it does and when to use it
- When to use vs. alternatives ("Use Dialog for confirmations. Use Sheet for side panels.")

**Anatomy**
- List every part of the component (container, label, icon, description, action area, etc.)
- Which parts are required vs. optional
- Visual diagram in text: describe the spatial layout

**Variants**
For each variant:
- Name and description
- When to use this variant
- Visual difference from default

**Sizes** (if applicable)
- Each size with specific dimensions (height, padding, font size, icon size)

**States**
For every interactive variant:
```
Default: [description]
Hover: [visual change + timing]
Focus: [ring style, visible indicator]
Active/Pressed: [description]
Disabled: [description + when this occurs]
Loading: [description + when this occurs]
```

**Props / API**
| Prop | Type | Default | Description |
|------|------|---------|-------------|
| variant | string | "default" | Visual variant |
| size | string | "default" | Size variant |
| ... | ... | ... | ... |

**Accessibility**
- ARIA role (if not implicit from HTML element)
- Keyboard interaction pattern (Tab, Enter, Space, Escape, Arrow keys)
- Screen reader announcements
- Focus management rules

**Usage guidelines**
- Do: [specific examples of correct usage]
- Don't: [specific examples of incorrect usage]
- Common mistakes to avoid

**Responsive behavior**
- How the component adapts at mobile / tablet / desktop
- Touch target adjustments
- Layout changes

### Step 3: Output
Write as a clean markdown document suitable for design system documentation.

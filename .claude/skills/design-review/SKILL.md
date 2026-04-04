---
name: design-review
description: Structured design critique against team standards, accessibility, hierarchy, states, and interaction quality. Use when reviewing any UI — your own or from Figma. Invoke with /design-review.
---

## Process

Run a systematic review of the target UI across 6 dimensions. For each, identify specific issues with file:line references when reviewing code, or specific element references when reviewing a screenshot/Figma frame.

### Step 1: Understand what you're reviewing
- If given a file path, read the component code
- If given a Figma URL, use the Figma MCP to get the design context and screenshot
- If given a screenshot, analyze the image
- Identify: what is this screen/component? What's the user's goal here?

### Step 2: Review against 6 dimensions

**1. Hierarchy & Intent**
- Is there one clear primary action/element?
- Does the visual weight match importance? (biggest/boldest = most important)
- Is there a clear reading flow? (top-left to bottom-right, or intentional deviation)
- Are related items visually grouped? Unrelated items visually separated?
- Would a user know what to do within 3 seconds?

**2. Design System Compliance**
- Are spacing values from the 4/8/12/16/24/32 scale?
- Are colors semantic (not decorative)?
- Are font sizes from the type scale?
- Are components standard (shadcn) or custom? If custom, is it justified?
- Are borders/shadows/backgrounds used consistently with the rest of the app?

**3. Interaction Quality**
- Does every interactive element have: hover, focus, active, disabled states?
- Are transitions smooth and intentional (200-400ms, spring easing)?
- Are loading states designed (not just a spinner)?
- Are empty states helpful (not just "nothing here")?
- Are error states specific and actionable?

**4. Accessibility**
- Color contrast: 4.5:1 text, 3:1 UI elements
- Keyboard navigation: can you tab through everything in logical order?
- Focus indicators: visible on every focusable element
- Semantic HTML: proper headings, labels, landmarks, ARIA where needed
- Touch targets: 44x44px minimum
- Screen reader: does the reading order make sense?

**5. Responsive & Edge Cases**
- Does this work at 320px, 768px, 1024px+?
- What happens with long text? Truncate or wrap?
- What happens with 0 items? 1 item? 100 items?
- What happens on slow connection? (loading states)
- What happens when the action fails? (error states)

**6. Craft & Polish**
- Alignment: everything snaps to a grid
- Spacing rhythm: consistent gaps, no arbitrary values
- Typography: proper hierarchy, no orphaned headings
- Micro-interactions: hover feels alive, transitions are smooth
- Dark mode: does it work? (if applicable)

### Step 3: Output format

For each issue found:
```
[HIERARCHY/SYSTEM/INTERACTION/A11Y/RESPONSIVE/CRAFT] file:line (or element description)
Issue: What's wrong
Fix: Specific recommendation
Priority: Critical / Important / Polish
```

End with:
- **What's working well** (2-3 things)
- **Top 3 priorities** to fix first

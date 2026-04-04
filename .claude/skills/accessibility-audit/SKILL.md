---
name: accessibility-audit
description: Thorough WCAG 2.1 AA accessibility audit for any page or component. Goes beyond automated checks — evaluates interaction patterns, cognitive load, and assistive technology compatibility. Invoke with /accessibility-audit.
---

## Process

### Step 1: Identify the target
- Read the component/page code
- If a URL or Figma link is provided, fetch it
- Understand the user flow this is part of

### Step 2: Automated checks (code-level)

Scan the code for:

**Semantic structure**
- [ ] Proper heading hierarchy (h1 → h2 → h3, no skipped levels)
- [ ] Landmark regions (main, nav, aside, footer)
- [ ] Lists use ul/ol, not divs with bullets
- [ ] Tables have headers (th) and captions
- [ ] Language attribute on html element

**Interactive elements**
- [ ] All buttons use `<button>`, not `<div onClick>`
- [ ] All links use `<a>` with meaningful href
- [ ] Form inputs have associated `<label>` elements (not just placeholder)
- [ ] Custom components have appropriate ARIA roles
- [ ] No tabindex > 0 (only 0 or -1)

**Images & media**
- [ ] All `<img>` have alt text (or alt="" for decorative)
- [ ] Icon-only buttons have aria-label
- [ ] SVG icons have role="img" and aria-label or aria-hidden="true"

**Color & contrast**
- [ ] Text contrast: 4.5:1 minimum (3:1 for large text)
- [ ] UI element contrast: 3:1 minimum (borders, icons, focus rings)
- [ ] Information not conveyed by color alone (use icons, text, patterns)
- [ ] Check dark mode separately if it exists

**Focus management**
- [ ] Visible focus indicators on ALL focusable elements
- [ ] Logical tab order matches visual order
- [ ] Focus trapped in modals/dialogs when open
- [ ] Focus returns to trigger when modal closes
- [ ] No keyboard traps

### Step 3: Interaction review (manual)

**Keyboard walkthrough**
- Tab through the entire flow. Note any elements you can't reach.
- Test Enter/Space on buttons and links.
- Test Escape to close overlays.
- Test arrow keys in menus, tabs, and lists.
- Note the tab order — does it match the visual order?

**Screen reader simulation**
- Read the page in source order. Does it make sense without visuals?
- Are dynamic changes announced? (ARIA live regions for toasts, alerts, loading states)
- Do interactive elements announce their state? (expanded/collapsed, selected, disabled)
- Are decorative elements hidden from screen readers?

**Cognitive load**
- Are there more than 7 choices at any decision point?
- Is the reading level appropriate for the audience?
- Are instructions clear without relying on spatial references ("click the button on the right")?
- Can users undo destructive actions?
- Are timeouts adjustable or warned?

**Motion**
- Does the page respect prefers-reduced-motion?
- Are animations under 5 seconds or stoppable?
- No content changes triggered by motion alone

### Step 4: Output format

**Summary:**
- WCAG 2.1 AA compliance: Pass / Partial / Fail
- Critical issues: [count]
- Warnings: [count]

**Issues list:**
```
[CRITICAL] file:line — Issue description
  WCAG: [criterion number and name]
  Fix: Specific code change needed
  Impact: Who is affected and how

[WARNING] file:line — Issue description
  WCAG: [criterion number and name]
  Fix: Recommendation
  Impact: Who is affected and how
```

**Sorted by severity:** Critical first, then warnings.

End with a checklist of what passes so the developer knows what's already good.

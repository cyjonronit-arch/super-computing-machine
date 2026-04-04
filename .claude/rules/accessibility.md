# Accessibility Standards

WCAG 2.1 AA minimum. These are non-negotiable, not nice-to-have.

## Color and contrast
- Text contrast: 4.5:1 minimum (3:1 for large text 18px+)
- UI element contrast: 3:1 minimum (borders, icons, focus rings)
- Never rely on color alone to convey information. Use icons, text, or patterns alongside color.
- Test in both light and dark modes.

## Interactive elements
- All interactive elements must be keyboard accessible.
- Visible focus indicators on every focusable element. Never remove them.
- Logical tab order matching visual order.
- No keyboard traps. Users must be able to navigate away from any element.
- Touch targets: 44x44px minimum.

## Semantic structure
- Proper heading hierarchy: h1 then h2 then h3. Never skip levels.
- Use semantic HTML elements: button for actions, a for navigation, nav for navigation regions, main for primary content.
- All form inputs have associated label elements. Not just placeholder text.
- Lists use ul/ol, not styled divs.

## Images and icons
- All meaningful images have descriptive alt text.
- Decorative images have alt="" (empty alt, not missing alt).
- Icon-only buttons have aria-label describing the action.
- SVG icons: role="img" with aria-label, or aria-hidden="true" if decorative.

## Dynamic content
- Status changes announced via ARIA live regions (toasts, alerts, loading completions).
- Modal dialogs trap focus and return focus to trigger on close.
- Error messages programmatically associated with inputs via aria-describedby.
- Loading states announced to screen readers.

## Motion
- Respect prefers-reduced-motion. Disable or reduce all animations when set.
- No autoplaying content that can't be paused.
- No flashing content (3 flashes per second maximum).

## Content
- Reading level appropriate for the audience.
- No spatial references only ("click the button on the right"). Describe by function.
- Error identification by text, not color alone.
- Time limits are adjustable or warned.

## Testing checklist
- [ ] Navigate entire flow with keyboard only
- [ ] Test with a screen reader (VoiceOver on Mac, NVDA on Windows)
- [ ] Verify contrast with an automated tool
- [ ] Check at 200% browser zoom: no content loss
- [ ] Test with prefers-reduced-motion enabled
- [ ] Verify focus indicators visible on all interactive elements

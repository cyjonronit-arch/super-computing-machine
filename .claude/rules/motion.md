# Motion and Micro-Interactions

Animation philosophy: smooth and intentional. Things feel alive but never distracting. Motion communicates state changes, not decoration.

## Core principles
- Every transition has a reason. If you can't name what the motion communicates, remove it.
- Spring physics over linear easing. Natural motion follows spring curves.
- 200-400ms sweet spot. Under 200ms feels instant (good for hover). Over 400ms feels slow (only for page transitions).
- Stagger for groups. When multiple items appear, stagger by 50-75ms.

## Specific interactions

### Hover (100-150ms)
- Buttons: subtle background shift. Primary buttons: translateY(-1px).
- Cards: border color shift + subtle shadow. Never scale.
- Links: color transition. Underline-offset static, not animated.
- List items: background fill.

### Focus (instant)
- Ring indicator: always visible, never removed.
- High contrast ring for keyboard navigation.

### Click/press (50-100ms)
- Buttons: translateY(1px) on active. Brief, tactile.
- Cards: scale(0.98) if clickable. Instant spring back.

### Content entering (300-400ms)
- Fade in + subtle translateY(8px to 0). Not from far away.
- Route changes: content area only, not full page.
- Stagger list items by 50-75ms when multiple items appear.

### Modals and dialogs (250-300ms)
- Backdrop: fade to semi-transparent. 200ms.
- Content: scale(0.95 to 1) + fade. Spring easing. 300ms.
- Close: reverse, slightly faster (200ms).

### Expandable sections (200-300ms)
- Smooth height transition.
- Chevron rotation: 200ms.

### Toasts and notifications (250ms)
- Enter: slide in from top-right + fade.
- Exit: fade out + slight upward shift. 200ms.
- Duration: 3-5 seconds. Always dismissible.

### Loading
- Skeleton screens: pulse animation matching real content layout.
- Button loading: disable + text change ("Saving...").
- Progress bars: smooth fill with subtle shimmer.

## Never do this
- Bounce effects
- Rotation on hover
- Scale greater than 1.05 on anything
- Color cycling or rainbow effects
- Scroll-triggered content reveals that block reading
- Auto-playing carousels
- Cursor followers or trail effects
- Parallax scrolling
- Scroll jacking

## Accessibility
- Always respect prefers-reduced-motion
- Provide instant alternatives for all animated transitions
- No flashing content (3 flashes/second max)

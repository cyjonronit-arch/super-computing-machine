# Design System

Project-specific design tokens, components, patterns, and brand rules. This file is the source of truth for all UI output in this project.

---

## Tokens

### Colors — Light Mode
```
--background:           #ffffff
--foreground:           #0a0a0a
--card:                 #ffffff
--card-foreground:      #0a0a0a
--popover:              #ffffff
--popover-foreground:   #0a0a0a
--muted:                #f4f4f5
--muted-foreground:     #71717a
--primary:              #18181b
--primary-foreground:   #fafafa
--secondary:            #f4f4f5
--secondary-foreground: #18181b
--accent:               #f4f4f5
--accent-foreground:    #18181b
--destructive:          #ef4444
--destructive-foreground: #fafafa
--border:               #e4e4e7
--input:                #e4e4e7
--ring:                 #a1a1aa
```

### Colors — Dark Mode
```
--background:           #09090b
--foreground:           #fafafa
--card:                 #18181b
--card-foreground:      #fafafa
--popover:              #18181b
--popover-foreground:   #fafafa
--muted:                #27272a
--muted-foreground:     #a1a1aa
--primary:              #fafafa
--primary-foreground:   #18181b
--secondary:            #27272a
--secondary-foreground: #fafafa
--accent:               #27272a
--accent-foreground:    #fafafa
--destructive:          #dc2626
--destructive-foreground: #fafafa
--border:               rgba(255,255,255,0.1)
--input:                rgba(255,255,255,0.15)
--ring:                 #71717a
```

### Dark Mode Rules
- Always design for both modes simultaneously, never as an afterthought
- Use CSS variables for ALL colors — never hardcode hex values in components
- Use `dark:` variant in Tailwind for dark-specific overrides
- Test contrast ratios in BOTH modes — dark mode often fails AA on muted text
- Borders: use opacity-based borders in dark mode (rgba) for subtlety
- Shadows: reduce or remove in dark mode — they look unnatural on dark backgrounds
- Images/icons: ensure they work on both backgrounds (use currentColor for icons)

<!-- Replace all values with your project's color palette -->

### Typography
```
Font family:    var(--font-sans) (Geist Sans)
Font mono:      var(--font-mono) (Geist Mono)

Scale:
  xs:     12px / 16px
  sm:     14px / 20px
  base:   16px / 24px
  lg:     18px / 28px
  xl:     20px / 28px
  2xl:    24px / 32px
  3xl:    30px / 36px
  4xl:    36px / 40px
```

### Spacing
```
4px   — within related elements (icon to label, input padding)
8px   — between related items (list items, button groups)
12px  — compact section padding
16px  — default section padding, card padding
24px  — between distinct groups
32px  — between page sections
48px  — major section breaks
```

### Borders & Radius
```
border:       1px solid var(--border)
radius-sm:    calc(var(--radius) * 0.6)    ~4px
radius-md:    calc(var(--radius) * 0.8)    ~5px
radius-lg:    var(--radius)                ~6px
radius-xl:    calc(var(--radius) * 1.4)    ~9px
```

### Shadows
```
shadow-sm:    0 1px 2px rgba(0,0,0,0.05)
shadow:       0 1px 3px rgba(0,0,0,0.1), 0 1px 2px rgba(0,0,0,0.06)
shadow-md:    0 4px 6px rgba(0,0,0,0.1)
```
Use sparingly. Shadows are for elevated interactive elements only (dropdowns, modals, popovers).

---

## Components

### Buttons
| Variant | Use for | Example |
|---------|---------|---------|
| default (filled) | Primary action, one per section | "Save", "Create project" |
| outline | Secondary actions | "Cancel", "Export" |
| ghost | Tertiary, low-emphasis | "Learn more", icon-only actions |
| destructive | Dangerous actions | "Delete", "Remove" |

Sizes: `default` (h-8), `sm` (h-7), `lg` (h-9), `icon` (square)

### Cards
- Use for clickable grouped content
- Padding: 16px (p-4)
- Border: 1px solid border
- Hover: border-foreground/20 + shadow-sm
- No nested cards

### Inputs
- Always use a visible label above (Label component)
- Height: h-9 for default, h-8 for compact
- Placeholder text is hint, never the label
- Error: red border + error message below

### Badges
- `default` for counts and labels
- `secondary` for status indicators
- `outline` for categories and tags
- `destructive` for errors/warnings

### Dialogs
- Max width: max-w-lg for forms, max-w-sm for confirmations
- Always have a clear title
- Actions right-aligned: secondary left, primary right

---

## Patterns

### Page Layout
```
<header>  — h-14, border-b, SidebarTrigger + page title + actions
<main>    — flex-1, p-6, content max-w-3xl mx-auto for reading
```

### Lists
- Use space-y-2 for item spacing
- Interactive items: hover:bg-muted/50 transition-colors
- Selected state: border-l-[3px] border-primary + bg-muted/60

### Empty States
- Centered, icon (muted, h-10 w-10) + heading + description + CTA
- Never just "Nothing here" — guide to the next action

### Loading
- Skeleton screens matching real layout (not spinners)
- Button loading: disable + change text ("Saving...")
- Page loading: skeleton for content area only

### Forms
- Single column, max-w-md
- Labels above inputs
- Submit button right-aligned or full-width
- Inline validation on blur, not on every keystroke

---

## Brand

### Voice
<!-- Fill in per project -->
- Tone: [direct / warm / playful / professional]
- Person: [first / second / third]
- Reading level: [grade level]

### Visual Identity
<!-- Fill in per project -->
- Primary brand color: [color]
- Logo usage: [rules]
- Photography style: [description]
- Illustration style: [description]

---

## Do / Don't

### Do
- Use semantic color tokens, never raw hex in components
- Follow the 8pt spacing grid
- Use monospace (font-mono) for data, IDs, code
- Add hover + focus states on every interactive element
- Use sentence case for headings
- Truncate long text with line-clamp, never overflow

### Don't
- Don't use more than one filled button per section
- Don't add borders AND shadows on the same element
- Don't use color for decoration — only for meaning
- Don't center-align body text or lists
- Don't use rounded-full on containers (rounded-lg max)
- Don't add gradients unless explicitly asked
- Don't skip empty, error, or loading states

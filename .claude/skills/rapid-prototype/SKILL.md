---
name: rapid-prototype
description: Turn a design into a working Next.js application fast. Takes a Figma link, screenshot, or description and produces shippable code. Not throwaway HTML. Real components, real routing, real states. Invoke with /rapid-prototype.
---

## Process

### Step 1: Understand the design
- If a Figma URL is provided, use the Figma MCP to get design context and screenshot.
- If a screenshot is provided, analyze it carefully.
- If a description is provided, clarify any ambiguities before building.
- Check for a project-level design.md. If it exists, use its tokens, components, and brand.

### Step 2: Plan the build
Before writing code, outline:
- **Pages/routes** needed (list them)
- **Components** to build (new) vs. reuse (existing shadcn/ui or project components)
- **Data structures** (TypeScript interfaces for any data shown)
- **States to handle** (loading, empty, error, success for each data-fetching area)
- **Interactions** (what's clickable, what transitions, what animates)

### Step 3: Scaffold
- Create the project structure if it doesn't exist (Next.js App Router)
- Set up Tailwind + shadcn/ui if not already configured
- Create TypeScript interfaces for data models
- Set up the basic layout (if not already present)

### Step 4: Build page by page
For each page/view:
1. Layout first (structure, grid, spacing)
2. Components (use shadcn/ui, customize as needed)
3. Content (real copy, not lorem ipsum, unless explicitly asked)
4. States (loading skeletons, empty states, error handling)
5. Interactions (hover, focus, click, transitions per motion rules)
6. Responsive (test at 320px, 768px, 1024px)
7. Dark mode (if applicable, using CSS variables)

### Step 5: Polish
- Apply micro-interactions from motion rules (hover states, transitions, stagger)
- Check accessibility (semantic HTML, keyboard nav, contrast, labels)
- Verify responsive behavior
- Add loading and error states for any data dependencies

## Quality checklist
Before declaring done:
- [ ] Matches the design intent (layout, hierarchy, spacing)
- [ ] All interactive elements have hover, focus, active states
- [ ] Transitions are smooth (200-400ms, spring easing)
- [ ] Dark mode works (if applicable)
- [ ] Responsive at mobile, tablet, desktop
- [ ] Empty states designed (not blank)
- [ ] Error states designed (not generic)
- [ ] Loading states designed (skeletons, not spinners)
- [ ] Semantic HTML (buttons, links, headings, landmarks)
- [ ] Keyboard navigable

## Rules
- Use the team's component library. Don't invent when you can reuse.
- Hardcoded data is fine for prototyping. Use TypeScript interfaces so it's easy to replace with real data later.
- Ship fast. Iterate after. Don't gold-plate the first pass.
- If something will take hours that could take minutes with a simpler approach, propose the simpler approach first.

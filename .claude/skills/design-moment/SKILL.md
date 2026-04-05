---
name: design-moment
description: Push a design beyond functional correctness toward something memorable, emotional, and iconic. Invoked when you want to create a moment users remember. Works at two altitudes — strategic direction (with design-lead) or tactical execution (with designer). Invoke with /design-moment.
---

## Process

### Step 1: Understand what exists
- What's the current design or direction? (read the file, Figma link, or description)
- What's the functional job? (what is the user doing here?)
- What's the current emotional tone? (probably neutral/functional — that's why you're invoking this)

### Step 2: Identify the moment
Not everything needs to be memorable. Find the ONE moment in this flow that matters most:
- The first impression (landing, onboarding, first interaction)
- The achievement (completing a task, reaching a milestone)
- The surprise (an unexpected delight, a clever detail)
- The transition (entering a new state, a big change)
- The recovery (coming back from an error, an empty state that inspires)

Ask: "If the user remembers one thing about this experience, what should it be?"

### Step 3: Define the emotion
Name the specific emotion this moment should evoke. Not "good" or "nice." Specific:
- Confidence ("I'm in control, this is working")
- Delight ("That was unexpectedly pleasant")
- Calm ("Everything is organized, I can breathe")
- Momentum ("I'm making progress, keep going")
- Pride ("I made something great")
- Trust ("This tool understands me")
- Curiosity ("What happens if I...")
- Belonging ("This was made for people like me")

One emotion per moment. Not two. Not three.

### Step 4: Apply provocations
Run through these lenses to push beyond the obvious:

**The screenshot test**
"Would someone screenshot this and share it?" If no, it's functional but forgettable. What would make them share it?

**The opposite**
What's the conventional solution? Now invert it. If everyone uses a modal, use inline expansion. If everyone fades in, use a bold entrance. The opposite isn't always better, but it reveals assumptions.

**The single element**
Strip the design to ONE defining element. What's the signature? A distinctive animation? An unexpected color choice? A layout that breaks convention? An illustration style? A typographic treatment? Build the identity around that one thing.

**The reference shift**
Apply a design philosophy from outside the product's category:
- Magazine editorial layout for a dashboard
- Museum exhibition pacing for an onboarding flow
- Game UI feedback loops for a productivity tool
- Luxury packaging attention to detail for a settings page
- Street signage clarity for a complex data interface

**The emotional metaphor**
What physical experience should this digital moment feel like?
- Opening a well-made book (paper texture, considered typography, breathing room)
- Walking into a well-organized workshop (everything has its place, tools within reach)
- Receiving a handwritten note (personal, warm, specific to you)
- A perfectly timed punchline (setup, anticipation, payoff)

### Step 5: Output (context-aware)

**If invoked with design-lead (strategic altitude):**

Output a creative brief:
```
MOMENT: [which moment in the flow]
EMOTION: [specific emotion to evoke]
REFERENCE: [the unexpected reference or metaphor]
PROVOCATION: [the creative challenge — what makes this non-obvious]
DIRECTION: [2-3 sentences describing the experience, not the implementation]
RISK: [what could go wrong if we push too far]
```

This gives the designer a clear creative target to execute against.

**If invoked with designer (tactical altitude):**

Output specific implementation ideas:
```
MOMENT: [which moment]
EMOTION: [target emotion]

IMPLEMENTATION IDEAS:
1. [Specific visual/interaction treatment]
   - How: [CSS/animation/component approach]
   - Why it works: [how this creates the emotion]

2. [Alternative approach]
   - How: [implementation]
   - Why it works: [emotional mechanism]

3. [The bold option — higher risk, higher reward]
   - How: [implementation]
   - Why it works: [emotional mechanism]

DETAILS THAT ELEVATE:
- [Micro-interaction that reinforces the emotion]
- [Typography choice that sets the tone]
- [Color or motion detail that creates the signature]
- [Sound, haptic, or timing detail — if applicable]
```

### Step 6: Gut check
Before finalizing, ask:
- Does this serve the user or just impress other designers?
- Is the emotion authentic to the product's character?
- Will this age well, or is it trendy?
- Does it work without the fancy parts? (progressive enhancement, not dependence)
- Does it respect accessibility? (memorable should not mean inaccessible)

## When NOT to use this skill
- Standard CRUD interfaces (tables, forms, settings) — these should be invisible, not memorable
- Repeated actions the user does 100 times a day — consistency matters more than delight there
- Error-critical flows (payment, deletion) — clarity beats creativity
- When the team hasn't nailed the basics yet — get the hierarchy and accessibility right first

## When to definitely use this skill
- Onboarding and first-run experiences
- Empty states and zero-data moments
- Achievement and completion moments
- Brand-defining pages (landing, about, product marketing)
- Transitions between major states
- The ONE interaction that defines your product's personality

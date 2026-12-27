---
name: ux-accessibility-review
description: Use when designing or changing screens, forms, navigation, controls, gestures, content hierarchy, feedback, or accessibility behaviour.
---

# UX and Accessibility Review

1. Identify the user, goal, entry point, task frequency, and impact.
2. Inspect the real implementation and run the app when possible; code alone is not sufficient for visual/runtime claims.
3. Review the complete flow: hierarchy, discoverability, labels/icons, states, feedback, errors, cancellation, persistence, and recovery.
4. Check touch targets, spacing, keyboard/focus, screen reader semantics, contrast, text scaling, reduced motion, narrow/wide layouts, and platform conventions.
5. Research current official platform accessibility/design guidance and maintained design-system patterns. Separate formal requirements from inspiration.
6. Compare options; recommend the clearest accessible solution. Essential actions must have an alternative to hidden gestures.
7. Implement only improvements that serve the product outcome; avoid adding decorative controls or cognitive load.
8. Validate relevant screen sizes and input modes. Report with `templates/UX_REVIEW.md`.

Explain observable user benefits and trade-offs, not just styling changes.

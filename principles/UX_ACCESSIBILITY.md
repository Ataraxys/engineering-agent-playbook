# UX and Accessibility Principles

## Experience first

The best interaction is not necessarily the one with the fewest lines of code. Evaluate the user's complete journey and minimise confusion, cognitive load, accidental actions, and recovery cost.

## Consistency and hierarchy

- Give each screen one clear primary action.
- Use consistent placement, labels, icons, spacing, and feedback.
- Prefer visible, recognisable controls over unexplained gestures.
- Keep destructive or irreversible actions distinct from routine actions.
- Do not overload toolbars with equally prominent commands.
- Use progressive disclosure for secondary options.
- Preserve layout stability; avoid controls shifting unexpectedly.

## Feedback and state

Every meaningful action should have understandable feedback: selected, saving, saved, unsaved, disabled, failed, loading, or completed. Communicate whether data is persisted and what happens on cancel/navigation.

For long-running actions, show progress and provide safe cancellation when possible. Prevent duplicate submissions and explain recoverable errors.

## Touch, pointer, keyboard

- Meet current platform touch-target guidance; use a larger target where the action is critical or hard to aim.
- Provide adequate spacing between adjacent destructive or high-frequency controls.
- Ensure pointer and keyboard interactions exist where relevant.
- Support keyboard focus order and visible focus.
- Do not make drag, swipe, hover, or long-press the only way to perform an essential action.
- Provide an alternative such as Move up/down, Move to…, or an accessible reorder mode.

## Assistive technology

Use semantic controls, meaningful accessible names, correct roles/states, and logical reading order. Test screen readers and dynamic text where possible. Do not use colour as the only indication of state.

## Responsive design

Review narrow/wide layouts, text scaling, orientation, split-screen/window resizing, and platform conventions. Avoid fixed widths that cause controls to disappear or become unreachable.

## Motion and visual feedback

Motion should clarify cause and effect, not merely decorate. Respect reduced-motion preferences when available. Avoid expensive animations on large nested visual trees. For drag feedback, preserve spatial continuity, clearly distinguish source, target, and neighbours, and avoid moving unrelated controls.

## UX review checklist

- Can a new user discover the primary action?
- Are labels and icons understandable without guessing?
- Is the current state visible?
- Can the user recover from mistakes?
- Does the interaction work with keyboard/accessibility tools?
- Does the UI remain usable on small screens?
- Are there unnecessary steps, buttons, or modal interruptions?
- Is feedback timely without causing layout jitter?

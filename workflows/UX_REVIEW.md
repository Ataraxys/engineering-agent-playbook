# Workflow: UX and Accessibility Review

## 1. Select the journey

Identify the user, goal, entry point, primary task, frequency, and impact. Review the whole path, not only the control mentioned.

## 2. Inspect real UI

Review layouts, states, navigation, copy, icons, interaction, responsive behaviour, and established design tokens. Run the application where possible. Do not evaluate UX from code alone when runtime inspection is available.

## 3. Evaluate

Assess:
- discoverability and information hierarchy;
- clarity of labels/icons and action priority;
- cognitive load and number of decisions;
- consistency and predictability;
- immediate and persistent feedback;
- error prevention and recovery;
- touch targets, spacing, keyboard/focus, screen reader semantics;
- text scaling, contrast, motion, and responsive layout;
- accessibility alternatives for gestures;
- perceived and measured performance.

## 4. Research

Consult current official platform design/accessibility guidance and relevant design-system patterns. Inspect real reference applications or maintained examples where it materially helps. Label inspiration separately from formal platform requirements.

## 5. Recommend

For each issue, describe current friction, evidence, impact, recommended change, alternative, and trade-off. Prioritise by user impact and risk, not visual preference alone.

## 6. Validate

Test the revised journey at relevant screen sizes and input modes. Include keyboard/screen reader checks where applicable. Verify that success, error, loading, empty, locked, and unsaved states remain understandable.

## Deliverable

Use `templates/UX_REVIEW.md`.

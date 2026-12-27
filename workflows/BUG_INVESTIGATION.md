# Workflow: Bug and Crash Investigation

## 1. Capture the failure

Record exact steps, expected result, actual result, frequency, environment, data size, affected versions, and whether it is a crash, ANR, hang, validation failure, or incorrect state.

## 2. Reproduce and inspect

- Reproduce with the smallest reliable case.
- Inspect exception details, stack trace, logs, crash/ANR traces, and relevant telemetry.
- Determine thread, lifecycle, concurrency, and persistence implications.
- Compare working and failing commits when useful.
- Inspect neighbouring code and event subscriptions, not only the reported line.

## 3. Form hypotheses

For each hypothesis:
- state supporting evidence;
- state contradicting evidence;
- identify a test/trace that can distinguish it;
- assign confidence: low, medium, high.

Do not call a hypothesis a root cause until evidence supports it.

## 4. Fix the cause

Prefer a targeted root-cause correction. Avoid masking exceptions, adding broad retries, increasing delays, or disabling functionality unless it is a temporary safety measure with explicit reporting.

## 5. Protect against regressions

Add a regression test that fails before the fix where practical. Cover cancellation and repeated execution if lifecycle/event handling is involved.

## 6. Validate

Reproduce the original scenario after the fix. Run related tests and target build. For device/platform issues, validate on the relevant runtime or report why it cannot be done.

## Deliverable

Use `templates/BUG_REPORT.md`, including evidence and confidence. Attach logs only after redacting personal data and secrets.

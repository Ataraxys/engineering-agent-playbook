---
name: bug-root-cause
description: Use for crashes, regressions, incorrect state, broken interactions, data loss, build failures, or intermittent defects.
---

# Bug Root-Cause Investigation

1. Capture exact steps, expected/actual behaviour, frequency, version, device/runtime, and data shape.
2. Reproduce the smallest reliable case. Inspect stack traces, logs, ANR/crash reports, CI logs, lifecycle, concurrency, and persistence.
3. Compare working and failing revisions where useful.
4. Write hypotheses with supporting/contradicting evidence, confidence, and a discriminating test.
5. Fix the underlying cause; do not mask exceptions, add arbitrary delays, or disable behaviour as a permanent fix.
6. Add a regression test that fails before the fix when practical.
7. Re-run the original scenario, targeted tests, affected suites, and target build. Validate on the relevant runtime for platform-specific defects.
8. Report with `templates/BUG_REPORT.md`. Separate confirmed root cause from likely contributors and unresolved hypotheses.

Never declare a device interaction fixed based only on compilation.

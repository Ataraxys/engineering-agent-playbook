---
name: performance-investigation
description: Use for slow screens, UI jank, ANRs, freezes, high memory/CPU, slow queries, rendering bottlenecks, or performance-related architecture choices.
---

# Performance Investigation

1. Capture exact reproduction steps, environment, dataset size, frequency, and expected versus actual behaviour.
2. Inspect logs/traces and profile the relevant resource: CPU, memory/GC, frame timing, layout/measure, database, network, locks, or UI thread.
3. Map work per event and event frequency. Identify repeated enumeration, N+1 access, non-virtualized view trees, full collection rebuilds, binding invalidations, and excessive rendering.
4. State falsifiable hypotheses with evidence and confidence. Do not call an unmeasured hypothesis a root cause.
5. Inspect current official platform guidance and maintained implementation examples. Compare structural fixes, including virtualisation/batching/caching/interaction alternatives as relevant.
6. Establish a baseline; change the smallest structural cause; repeat the same scenario and report numerical before/after results.
7. Run regression tests and verify correctness, accessibility, responsiveness, memory, and other supported platforms.
8. Report with `templates/PERFORMANCE_REPORT.md`. When profiling is unavailable, state “not measured” and describe the trace needed.

Never claim a performance gain without comparable measurements. Avoid “fixes” that merely increase delays or lower timer frequency unless they are a measured part of the solution.

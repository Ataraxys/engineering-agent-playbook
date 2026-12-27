# Workflow: Performance Audit

## 1. Define the symptom

Capture operation, dataset size, environment, perceived/observed latency, frequency, and impact. Separate startup, steady-state, interaction, scrolling, I/O, and memory issues.

## 2. Baseline

Choose appropriate profiling:
- CPU sampling and call stacks;
- memory/allocation and GC;
- frame timing/jank;
- layout/measure/render diagnostics;
- database query tracing;
- network timing;
- lock/contention and thread scheduling.

Use a repeatable scenario and record device/runtime/build details.

## 3. Locate the hot path

Map the work per event and the frequency of events. Look for:
- O(n²) scans or repeated enumeration;
- N+1 storage/network access;
- collection rebuilds;
- non-virtualized visual trees;
- nested scrolling/unbounded measurement;
- excessive binding/property notifications;
- synchronous I/O/UI-thread work;
- repeated animations/transforms/opacity changes;
- contention and overlapping async operations.

## 4. Compare alternatives

Research official guidance and inspect maintained implementations. Evaluate whether virtualisation, batching, caching, incremental updates, async I/O, reduced event work, or a different interaction model best addresses the measured bottleneck.

Do not apply generic rules mechanically. Account for identity, variable item size, accessibility, selection, editing controls, drag targets, and source-of-truth semantics.

## 5. Fix and measure again

Change one coherent cause at a time. Repeat the same scenario and report before/after numbers. Include sample count and limitations.

## 6. Regression

Check correctness, responsiveness, memory, battery/network, and other supported platforms. For UI lists, test small and large collections, dynamic size, rapid updates, scrolling, and editing.

## Deliverable

Use `templates/PERFORMANCE_REPORT.md`. If profiling was unavailable, state that explicitly and keep root-cause claims provisional.

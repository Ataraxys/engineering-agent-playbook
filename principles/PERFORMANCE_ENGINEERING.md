# Performance Engineering

## Principle

Optimise the cause, not the symptom. Slowing a timer, lowering animation frequency, or adding a delay is not a diagnosis.

## Investigation loop

1. **Reproduce:** define the exact action, data volume, device/runtime, and expected versus observed behaviour.
2. **Trace:** identify CPU, memory, allocations, garbage collection, I/O, layout/measure, rendering, locks, network, and UI-thread work as relevant.
3. **Map the hot path:** estimate work per event and event frequency. Look for multiplicative costs and N+1 patterns.
4. **Hypothesise:** write a falsifiable root-cause hypothesis.
5. **Baseline:** capture comparable measurements before changes.
6. **Fix:** target the smallest structural cause while preserving behaviour.
7. **Compare:** repeat the same scenario and report numerical results, environment, sample count, and limitations.
8. **Regress:** check correctness, battery/network/resource use, and other platforms.

## UI performance

Check:
- list virtualization and view recycling;
- nested scrolling and unbounded measurement;
- excessive bindings, converters, and property notifications;
- layout invalidations during pointer/drag events;
- full collection rebuilds;
- event-handler fan-out;
- expensive shadows, blur, opacity, transforms, and animations;
- synchronous work on the UI thread;
- allocations inside high-frequency callbacks.

Do not replace a non-virtualized layout with a virtualized control blindly. Verify ownership of scrolling, variable item height, selection, nested controls, recycling, focus, accessibility, drag targets, and source-of-truth behaviour.

## Drag-and-drop performance

Treat drag as a high-frequency interaction. Separate:
- source selection and gesture recognition;
- visual lift/preview;
- pointer position tracking;
- target eligibility;
- target highlighting/placeholder;
- auto-scroll;
- commit/reorder operation;
- cleanup/cancellation.

Do not run full collection scans, database operations, repeated layout changes, or overlapping scroll animations in every DragOver callback. Keep identity stable and do not assume a recycled visual equals the same data item.

## Measurement report

Report the device/emulator, OS/runtime, build configuration, dataset size, operation, measurement tool, baseline, after value, repetitions, and uncertainty. If no profile was captured, say “not measured”.

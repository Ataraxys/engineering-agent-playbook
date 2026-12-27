# Testing, Reliability and Release

## Testing strategy

Choose tests by risk and boundary:
- pure unit tests for deterministic business rules;
- application tests for use-case orchestration;
- repository/integration tests for persistence and transaction behaviour;
- UI tests for critical interactions and navigation;
- end-to-end tests for complete user journeys;
- performance tests for measurable regressions.

Avoid tests that merely mirror implementation details. Protect invariants and observable outcomes.

## Definition of done

A task is not “done” solely because code was written. State which gates passed:

1. Code review/static analysis.
2. Automated tests.
3. Build/package for intended targets.
4. Runtime validation on emulator/simulator.
5. Physical-device validation where hardware/platform behaviour matters.
6. Release/distribution checks where relevant.

Not every task needs every gate, but every omitted gate must be justified.

## Regression protection

Test normal, boundary, invalid, cancellation, retry, and error paths. For persisted data, test reload after process/page recreation. For reordering, test identity, source/destination constraints, ordering, persistence, undo/redo, and cancellation.

## Failures

Do not weaken assertions, disable tests, hide compiler warnings, or skip a failing platform to obtain a green build without explicit and documented justification. Fix the real issue or mark the task blocked.

## Release readiness

Separate technical build success from store/distribution readiness. Verify signing, versioning, permissions, privacy declarations, data safety, device compatibility, store policies, and staged testing requirements as applicable and current.

## Honest reporting

Use exact test and build names, target framework, configuration, commit, and result. A workflow run must be inspected before reporting it as green. Distinguish “CI passed” from “tested on device”.

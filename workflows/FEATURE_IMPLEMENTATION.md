# Workflow: Feature Implementation

## 1. Understand

- Rephrase the desired user outcome.
- Read project rules, relevant product decisions, architecture, and adjacent flows.
- Inspect the current implementation and tests.
- Identify the source of truth and all affected states.

## 2. Define acceptance criteria

Include:
- primary success path;
- empty/loading/error/disabled states;
- validation and edge cases;
- persistence/reload behaviour;
- cancellation/undo/navigation behaviour;
- accessibility and responsive behaviour;
- compatibility and regression expectations.

## 3. Research and compare

For non-trivial choices, inspect official documentation, official samples/source, and maintained examples. Compare at least the realistic alternatives. Recommend one with explicit trade-offs.

## 4. Design the smallest coherent change

Identify files/layers and boundaries. Reuse existing patterns. Avoid mixing domain rules with UI state or persistence details. Record an ADR if the decision has long-term architectural impact.

## 5. Implement a coherent batch

Implement the end-to-end slice, including feedback, validation, errors, persistence, and cleanup. Add tests around user-visible outcomes and invariants. Update docs or migration notes if behaviour changes.

## 6. Validate

Run targeted tests first, then affected suites, static analysis, and target build. Run UI/device tests for platform-sensitive interactions. Inspect CI logs instead of inferring success from a commit.

## 7. Report

Use `templates/PASS_REPORT.md`. Separate code completion, automated validation, and runtime validation. Note anything untested.

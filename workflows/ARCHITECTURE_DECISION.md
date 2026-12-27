# Workflow: Architecture Decision

Use for changes involving boundaries, persistence, dependencies, UI framework strategy, state ownership, concurrency, platform-specific code, or a migration.

1. Describe the context and concrete problem.
2. Identify constraints and non-negotiable product/domain invariants.
3. Inspect current source, dependencies, call sites, tests, and deployment/runtime constraints.
4. Research current official docs and reference implementation details.
5. Compare at least two viable options, including the option to keep the current design.
6. Evaluate correctness, UX, accessibility, performance, testability, maintenance, migration and rollback.
7. Recommend an option; record why alternatives were rejected.
8. Prototype risky assumptions before committing to a broad migration.
9. Define measurable acceptance and rollback criteria.
10. Record the decision with `templates/ADR.md`.

Do not let architectural purity override product delivery. Prefer evolutionary migration with observable checkpoints.

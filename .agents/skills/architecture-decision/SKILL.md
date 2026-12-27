---
name: architecture-decision
description: Use for refactors, new abstractions, persistence/API changes, platform migrations, data ownership changes, concurrency design, or framework/component selection.
---

# Architecture Decision

1. Describe the concrete problem, product outcome, and non-negotiable domain invariants.
2. Inspect existing dependencies, data flow, call sites, tests, deployment constraints, and architecture decisions.
3. Identify the authoritative source of truth; distinguish it from UI projections and caches.
4. Research official documentation and inspect source/examples for relevant versions.
5. Compare at least two viable options, including keeping the current approach where credible.
6. Evaluate correctness, UX/accessibility, performance, testability, maintainability, compatibility, migration, and rollback.
7. Prototype high-risk assumptions before broad refactoring.
8. Record significant decisions with `templates/ADR.md`.
9. Define measurable acceptance criteria and tests before implementation.

Prefer evolutionary migration and clear responsibility boundaries over architectural purity or speculative abstractions.

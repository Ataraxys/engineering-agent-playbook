# Architecture and Maintainability

## Start with the system that exists

Inspect the current architecture and dependency graph before proposing changes. Do not impose a textbook architecture without understanding the codebase, team, constraints, and delivery stage.

## Responsibility boundaries

Use the architecture already adopted by the project. In a layered design, typical responsibilities are:

- **Domain:** business concepts, invariants, and rules independent of frameworks.
- **Application:** use-case orchestration and ports/interfaces.
- **Infrastructure:** persistence, network, filesystem, platform adapters, and external services.
- **Presentation:** UI state, rendering, navigation, and interaction.

These are guidelines, not a requirement to create four projects or layers in every application.

## Dependency direction

Keep business rules independent from UI frameworks and concrete persistence technologies where practical. Dependencies should point toward stable policies/contracts. Avoid leaking infrastructure details into domain logic.

## Abstraction discipline

Introduce an abstraction only when it:
- represents a meaningful boundary;
- isolates volatility or a platform dependency;
- enables independent testing;
- is reused or has a clear expected evolution;
- reduces, rather than adds, conceptual complexity.

Avoid pass-through interfaces, speculative generic frameworks, duplicated service layers, and unnecessary indirection.

## Data and state

- Identify the authoritative source of truth.
- Keep projections, caches, UI models, and persisted records distinct.
- Use stable identifiers for identity and reorder operations.
- Define ownership and lifecycle of mutable state.
- Protect concurrency and transaction boundaries.
- Preserve tenant/workspace/account isolation where applicable.
- Plan schema and API compatibility before changing persisted contracts.

## UI architecture

Use the project's established presentation pattern (MVVM, unidirectional state, component architecture, etc.). Keep business policy out of code-behind where practical, but do not create elaborate abstractions for simple view behaviour.

## Change strategy

Prefer focused vertical slices. Before a refactor, define:
- current problem and evidence;
- desired invariant;
- migration path;
- tests that protect behaviour;
- rollback or fallback plan.

## Architecture Decision Records

Record decisions that affect boundaries, persistence, dependencies, platform strategy, security, or long-term maintenance. Use `templates/ADR.md`. A decision should not be hidden in a commit message alone.

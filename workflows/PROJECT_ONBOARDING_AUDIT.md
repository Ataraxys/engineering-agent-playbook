# Workflow: Project Onboarding Audit

Use when an agent enters a new repository or when product/architecture context is unclear.

## Phase 1 — Inventory

- Read instructions and repository metadata.
- Map solution/projects/packages and major directories.
- Identify languages, frameworks, runtime targets, persistence, integrations, and deployment.
- Identify CI workflows, test projects, and build commands.
- Inspect recent commits and current working-tree state.

## Phase 2 — Product and domain

- Find README, product vision, personas, roadmap, user journeys, and known issues.
- Identify core domain entities and invariants.
- Distinguish user-facing structure from persisted source of truth.
- Find explicit product decisions that must not be changed silently.

## Phase 3 — Architecture and quality

- Map dependency direction and layer responsibilities.
- Identify high-coupling areas and large/complex modules.
- Review error handling, logging, configuration, secrets, authorization, data isolation, and migrations.
- Identify test coverage gaps and flaky/slow CI.
- Review accessibility and UX patterns in high-value user journeys.

## Phase 4 — Research

Research current official guidance only where it materially informs an issue or a likely migration. Inspect official samples/source when implementation detail matters. Do not perform broad, decorative browsing.

## Phase 5 — Findings

Classify:
- release blockers;
- data/security risks;
- correctness defects;
- performance bottlenecks (measured vs suspected);
- UX/accessibility problems;
- maintainability risks;
- optional improvements.

For every finding record evidence, impact, confidence, recommendation, estimated risk, and validation required.

## Phase 6 — Action plan

Provide a prioritised plan with acceptance criteria and dependencies. Separate safe quick wins from structural migrations. Do not invent progress percentages before baselining scope.

## Deliverable

Use `templates/AUDIT_REPORT.md`. Include exact commands/results and cite source files with paths/line numbers where possible.

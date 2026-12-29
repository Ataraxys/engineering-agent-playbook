---
name: engineering-pass
description: Use for substantial feature work, multi-file changes, or continuing an engineering task. Align product intent, architecture, UX, research, implementation, and evidence-based validation.
---

# Engineering Pass

1. Read the repository `AGENTS.md`, relevant nested instructions, product vision, architecture, ADRs, roadmap, and current code/tests.
Before defining acceptance criteria, review the newest user corrections and rejected approaches for the affected feature. Newer explicit instructions supersede older conflicting ones; preserve compatible decisions. If feedback establishes a durable rule, update the authoritative project instructions and the relevant agent/skill/QA instructions in the same pass. Keep one-off defects out of permanent product rules.
2. Define the user outcome and acceptance criteria. Identify the source of truth and domain invariants. For entities with stable IDs, explicitly verify that names/labels are not used as identity, relation keys, or uniqueness constraints.
3. For non-trivial choices, inspect current official docs and maintained source/examples. Compare realistic options and record trade-offs.
4. Review the full UX path, including feedback, errors, cancellation, accessibility, responsive layouts, and recovery.
5. Identify impacted layers and implement a coherent, focused batch. Do not mix project-specific domain rules into generic infrastructure.
6. Add/update tests and documentation. Run targeted tests, affected suites, static analysis, and target build.
7. Inspect CI/runtime evidence. Do not infer success from commits or green compilation alone.
8. Report using `templates/PASS_REPORT.md`: code, automated tests, build, emulator/device, release gates, risks, and next actions separately.

Do not stop after an audit when implementation is requested and safe work remains. If blocked, complete safe portions and name the exact blocker.

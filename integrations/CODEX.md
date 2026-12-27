# OpenAI Codex Integration

Use a root `AGENTS.md` as the authoritative compact operating contract. Codex should read it before editing. More-specific nested `AGENTS.md` files may refine instructions for particular directories.

## Suggested task prompt
```text
Read the repository AGENTS.md and all applicable nested agent instructions first.
Inspect the product vision, architecture overview, ADRs, and relevant tests.
Understand the source of truth and acceptance criteria before implementation.
Research current official guidance and inspect maintained examples for non-trivial
technology or UX choices. Implement a coherent batch, validate it, and provide
an evidence-based pass report separating code, tests, build, and runtime status.
```

## Execution
1. Outline investigation and implementation plan for complex tasks.
2. Inspect source, architecture, and tests.
3. Research current APIs and reference code where needed.
4. Make focused changes.
5. Run targeted and broader validation.
6. Report files, commands/results, unverified behaviour, and remaining work.

Require human review for destructive operations, production data changes, security-sensitive changes, schema migrations, dependency/license changes, release/publishing, and actions affecting external users.

Check current Codex documentation for new instruction-file behaviour before relying on additional config conventions.

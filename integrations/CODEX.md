# OpenAI Codex Integration

## Instruction discovery

Use a root `AGENTS.md` as the compact project operating contract. Codex reads repository instructions before work; nested files can provide path-specific guidance. Keep the root file concise and link to details.

## Skills

Codex discovers repository-level skills under `.agents/skills/`. Each skill is a directory containing a required `SKILL.md` with YAML frontmatter fields `name` and `description`. Optional supporting references/scripts should only be added when they make a recurring workflow materially more reliable.

This playbook includes:
- `engineering-pass`
- `performance-investigation`
- `ux-accessibility-review`
- `bug-root-cause`
- `architecture-decision`
- `release-readiness`

When a skill is relevant, invoke it by its discovered name (Codex CLI convention: `$skill-name`). If skills do not appear after adding them, restart the Codex session and verify the repository is trusted.

## Suggested task prompt
```text
Read the repository AGENTS.md and applicable nested instructions first.
Inspect the product vision, architecture overview, ADRs, and relevant tests.
Understand the source of truth and acceptance criteria before implementation.
Use the relevant repository skill. Research current official guidance and inspect
maintained examples for non-trivial technology/UX choices. Implement a coherent
batch, validate it, and provide an evidence-based pass report separating code,
tests, build, and runtime status.
```

## Execution
For substantial tasks, outline a plan, inspect source/tests, research relevant APIs, implement focused changes, validate, and report exact evidence. Use the independent QA profile/checklist where appropriate.

Require human review for destructive operations, production data changes, security-sensitive changes, schema migrations, dependency/license changes, release/publishing, and actions affecting external users.

Check current Codex documentation for new instruction or skill behaviour before relying on additional config conventions.

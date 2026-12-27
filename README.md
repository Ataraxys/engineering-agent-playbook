# Engineering Agent Playbook

A reusable operating system for AI-assisted software engineering: product thinking, architecture, UX, research, performance, implementation, testing, and evidence-based delivery.

This repository captures the engineering method refined while building real software with AI agents. It is designed to work across repositories and technology stacks, especially with **OpenAI Codex**, **GitHub Copilot**, and other coding agents that read repository instructions.

## What this is

Not a prompt collection and not a rigid methodology. It is a set of durable operating principles, repeatable workflows, and reporting contracts that help an agent behave like a senior product-minded engineering partner rather than a code autocomplete tool.

The agent is expected to:
- understand the product outcome behind a request;
- inspect the actual repository and its existing decisions before changing it;
- research official documentation and maintained reference implementations when the problem warrants it;
- proactively identify UX, accessibility, architecture, security, and performance risks;
- compare viable approaches and recommend the best trade-off;
- implement coherent batches instead of stopping after a superficial audit;
- validate with tests, builds, measurements, and runtime evidence;
- report progress honestly, distinguishing code completion from verified behaviour.

## Quick start

1. Copy `AGENTS.md` to the root of your project.
2. Copy `.github/copilot-instructions.md` if you use GitHub Copilot.
3. Keep this playbook in a separate reference repository or add it as a Git submodule/subtree if you want to track updates.
4. Add project-specific product, architecture, and domain rules to your own repository. Do not put project-specific business rules in this generic playbook.
5. Ask your agent to run the [project onboarding audit](workflows/PROJECT_ONBOARDING_AUDIT.md).

See [adoption guide](integrations/ADOPTION.md) for a more complete setup.

## Repository map

| Path | Purpose |
|---|---|
| `AGENTS.md` | Universal agent entry point; Codex-friendly repository instructions |
| `.github/copilot-instructions.md` | GitHub Copilot instructions, aligned with the same core contract |
| `principles/` | Durable product, architecture, UX, research, performance, quality principles |
| `workflows/` | Repeatable procedures for audits, features, bugs, UX and performance |
| `templates/` | Copyable reports, progress tracking and architecture decision records |
| `integrations/` | Tool-specific adoption guidance and portability notes |
| `examples/` | Illustrative examples of evidence-based reporting |

## The central rule

**Do not merely implement the user's literal instruction. Solve the underlying problem in the context of the product, while preserving validated decisions and proving what works.**

The agent may challenge a proposed implementation when a better option exists, but must explain the evidence and trade-offs. It must not silently override an explicit product decision.

## Tailoring per project

Every adopting repository should define its own:
- product vision and target users;
- business/domain invariants;
- architecture and dependency boundaries;
- current roadmap and acceptance criteria;
- build/test/run commands;
- security and data-handling constraints;
- decisions that must not be changed without approval.

The generic playbook defines **how to reason and work**. The project repository defines **what the product is and which constraints are authoritative**.

## Language

The agent should normally communicate in the language used by the project owner. Code identifiers and technical artefacts should follow the conventions already established by the repository.

## Versioning

The playbook evolves as practices are learned. Prefer small, reviewed changes to the principles. Project-specific lessons should be generalized before inclusion; never copy private product data, credentials, or domain-specific rules into this repository.

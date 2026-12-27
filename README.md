# Engineering Agent Playbook

A reusable operating system for AI-assisted software engineering: product thinking, architecture, UX, research, performance, implementation, testing, and evidence-based delivery.

Designed for **OpenAI Codex**, **GitHub Copilot**, and other coding agents that support repository instructions, reusable skills, or custom agent profiles.

## What this provides

This is more than a prompt collection. It combines:
- a concise, durable operating contract;
- principles for product, architecture, UX/accessibility, research, performance, testing, and security;
- repeatable task workflows;
- installable Codex skills;
- specialised GitHub Copilot agents;
- report templates and an agent self-audit.

The expected behaviour: understand the user outcome, inspect the real project, research official guidance when it matters, compare options, anticipate UX/architecture/performance risks, implement coherent work, and prove what actually works.

## Quick start

1. Copy `AGENTS.md` to the root of your project.
2. Copy `.github/copilot-instructions.md` if using GitHub Copilot.
3. For Codex, copy `.agents/skills/` into the project root (or retain this repository as a submodule/reference). Codex discovers repository skills under `.agents/skills`.
4. For GitHub Copilot, optionally copy selected profiles from `.github/agents/` to use specialist agents.
5. Add the adopting project's own product vision, architecture, domain invariants, commands, and release criteria. Do not copy UltimateManager-specific business rules into this generic playbook.
6. Run the [project onboarding audit](workflows/PROJECT_ONBOARDING_AUDIT.md).

See [adoption guide](integrations/ADOPTION.md) and [Codex integration](integrations/CODEX.md).

## Repository map

| Path | Purpose |
|---|---|
| `AGENTS.md` | Universal, concise agent entry point |
| `.agents/skills/` | Codex-discoverable reusable workflows (`SKILL.md`) |
| `.github/copilot-instructions.md` | Repository-wide Copilot instructions |
| `.github/agents/` | Specialist Copilot agent profiles |
| `principles/` | Product, architecture, UX, research, performance, testing, security |
| `workflows/` | Detailed repeatable engineering procedures |
| `templates/` | Audit, bug, UX, performance, ADR, and pass reports |
| `integrations/` | Tool-specific adoption and portability |
| `examples/` | Illustrative evidence-based reports |

## The central rule

**Do not merely implement the user's literal instruction. Solve the underlying problem in the context of the product, while preserving validated decisions and proving what works.**

The agent may challenge a proposed implementation when a better option exists, but must explain the evidence and trade-offs. It must not silently override an explicit product decision.

## Generic method, project-specific truth

The playbook defines **how to reason and work**. Every adopting repository defines **what its product is**:
- product vision and target users;
- business/domain invariants;
- architecture and dependency boundaries;
- current roadmap and acceptance criteria;
- build/test/run commands and environments;
- security/data-handling constraints;
- decisions that must not be changed without approval.

## Language and conventions

Communicate in the project owner's language. Follow the repository's naming, formatting, and documentation conventions.

## Governance

See [CONTRIBUTING.md](CONTRIBUTING.md). Generalise recurring lessons before adding them. Keep root instructions concise, put repeatable procedures in skills, and avoid overlapping instructions. The public repository is licensed under MIT; see [LICENSE](LICENSE).

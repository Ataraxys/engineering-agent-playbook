# Adoption Guide

## Minimal adoption
Clone this playbook, then run one of the safe installers from the playbook checkout:

```powershell
.\\scripts\\install_playbook.ps1 C:\\src\\YourProject -IncludeCopilotAgents
```

```bash
bash ./scripts/install_playbook.sh ../YourProject --include-copilot-agents
```

The installers copy `AGENTS.md`, principles, workflows, templates, Codex skills, and repository-wide Copilot instructions. Copilot custom-agent profiles are optional. Existing files are never overwritten; skipped files must be reviewed and merged manually. Keep this repository available as the source of updates.

## Codex
- Put the concise universal contract in root `AGENTS.md`.
- Copy `.agents/skills/` into the adopting repository for automatic repository-level skill discovery.
- Add nested `AGENTS.md` only for path-specific constraints.
- Make product vision, architecture, ADRs, roadmap, and commands discoverable.

## GitHub Copilot
- Copy `.github/copilot-instructions.md` to the adopting repository.
- Optionally copy selected `.github/agents/*.agent.md` profiles for specialist agents.
- Add path-scoped instructions only when folders have materially different constraints.
- Verify in the target Copilot client that the expected repository instructions/profile are loaded.

## Other agents
Verify each tool's current official documentation for repository-level and path-scoped instruction discovery. Do not assume one vendor's convention works for another. Include the operating contract in the agent's context if required.

## Project-specific documents
Each project should define:
- `docs/product/VISION.md`
- `docs/architecture/OVERVIEW.md`
- `docs/architecture/decisions/`
- `docs/roadmap/ROADMAP.md`
- `docs/engineering/COMMANDS.md`

The playbook defines how to work. The project repository defines what the product is and which constraints are authoritative.

## Keep the playbook reusable
Do not copy project-specific business invariants into this repository. When adopting it, add project rules locally. When updating adopters, review diffs and selectively propagate updates; never overwrite project-specific additions blindly.

## Security
Never put credentials, private customer data, or production logs in the playbook. Use synthetic examples only.

# Adoption Guide

## Minimal adoption
Copy `AGENTS.md` to the root of a project. Copy `integrations/.github/copilot-instructions.md` to `.github/copilot-instructions.md` when using GitHub Copilot. Keep the full playbook accessible as a separate reference repository, submodule, subtree, or copied docs folder.

## Codex
Use root `AGENTS.md` as the compact authoritative contract. Add nested `AGENTS.md` files only for genuinely path-specific rules. Ensure product vision, architecture, ADRs, roadmap, and commands are discoverable.

## GitHub Copilot
Copy the supplied Copilot instructions to the adopting repository's `.github/copilot-instructions.md`. Add path-scoped instructions only when folders have materially different constraints.

## Other agents
Verify each tool's current official documentation for repository-level and path-scoped instruction discovery. Do not assume one vendor's convention works for another. Include the operating contract in the agent's project context if required.

## Project-specific documents
Each project should define:
- `docs/product/VISION.md`
- `docs/architecture/OVERVIEW.md`
- `docs/architecture/decisions/`
- `docs/roadmap/ROADMAP.md`
- `docs/engineering/COMMANDS.md`

The playbook defines how to work. The project repository defines what the product is and which constraints are authoritative.

## Update adopters
Review playbook diffs and selectively propagate updates. Do not overwrite project-specific additions blindly.

## Security
Never put credentials, private customer data, or production logs in the playbook. Use synthetic examples only.

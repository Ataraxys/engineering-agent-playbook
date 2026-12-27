# Contributing

## Purpose
Improve a reusable agent playbook without turning it into a project-specific instruction dump.

## Before proposing a change
- Check whether a principle, workflow, skill, template, or agent profile already covers it.
- Identify the repeated failure or capability gap the change addresses.
- Generalise the lesson and remove private project/customer data.
- Prefer updating an existing skill over adding an overlapping one.

## Changes
- Keep root `AGENTS.md` concise; put repeatable procedures in skills and detailed rationale in principles/workflows.
- Skill folders must include `SKILL.md` with valid YAML frontmatter containing a unique lowercase `name` and a clear, trigger-based `description`.
- Copilot custom agents belong in `.github/agents/*.agent.md`.
- Keep vendor-specific integrations separate from universal principles.
- Do not duplicate the same rules in multiple places unless an integration requires an entrypoint; link to the canonical source.
- Do not add a dependency or executable script unless it provides clear value and has safe defaults.

## Validation
- Run `python scripts/validate_playbook.py`.
- Check relative Markdown links and paths.
- Verify skill metadata and file names against current official tool documentation.
- Check that Codex and Copilot entrypoints agree with the canonical principles.
- Update README and CHANGELOG when the public structure or capabilities change.
- Run the agent self-audit workflow for changes to core behaviour.

## Pull requests
Explain the recurring problem, generalised lesson, files changed, compatibility impact, and validation performed. Avoid claiming that an agent behaviour is guaranteed; models remain non-deterministic.

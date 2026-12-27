# Cursor and Other Coding Agents

This playbook is vendor-neutral. Different agents and IDEs use different instruction-file names and context-loading rules.

## Integration checklist
1. Verify the tool's current official documentation for repository-level and path-scoped instructions.
2. Point it to root `AGENTS.md` or copy the shared operating contract into the supported equivalent.
3. Make project-specific product vision, architecture, decisions, and commands discoverable.
4. Keep universal principles separate from domain rules.
5. Confirm the agent loaded the instructions by asking it to summarise governing constraints before substantial work.
6. Run a small acceptance task and inspect whether it researches, tests, and reports correctly.

Do not assume a convention supported by one agent is supported by another. Avoid maintaining divergent copies of the same policy.

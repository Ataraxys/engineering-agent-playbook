#!/usr/bin/env python3
"""Validate the reusable engineering agent playbook using only Python's stdlib."""

from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
ERRORS: list[str] = []
WARNINGS: list[str] = []

REQUIRED = [
    "README.md",
    "AGENTS.md",
    ".github/copilot-instructions.md",
    "CONTRIBUTING.md",
    "CHANGELOG.md",
    "LICENSE",
    "scripts/install_playbook.sh",
    "scripts/install_playbook.ps1",
    "integrations/ADOPTION.md",
    "integrations/CODEX.md",
]


def fail(message: str) -> None:
    ERRORS.append(message)


def parse_frontmatter(path: Path) -> dict[str, str]:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        fail(f"{path.relative_to(ROOT)}: missing YAML frontmatter")
        return {}
    parts = text.split("---", 2)
    if len(parts) < 3:
        fail(f"{path.relative_to(ROOT)}: unterminated YAML frontmatter")
        return {}
    metadata: dict[str, str] = {}
    for line in parts[1].splitlines():
        match = re.match(r"^([A-Za-z0-9_-]+):\s*(.*?)\s*$", line)
        if match:
            metadata[match.group(1)] = match.group(2).strip().strip('"').strip("'")
    return metadata


def validate_frontmatter(paths: list[Path], kind: str) -> None:
    names: set[str] = set()
    for path in paths:
        metadata = parse_frontmatter(path)
        name = metadata.get("name", "")
        description = metadata.get("description", "")
        if not name:
            fail(f"{path.relative_to(ROOT)}: missing name")
        if not description:
            fail(f"{path.relative_to(ROOT)}: missing description")
        if kind == "skill":
            if not re.fullmatch(r"[a-z0-9-]{1,64}", name):
                fail(f"{path.relative_to(ROOT)}: invalid skill name '{name}'")
            if path.parent.name != name:
                fail(f"{path.relative_to(ROOT)}: folder name must match skill name '{name}'")
        if name in names:
            fail(f"duplicate {kind} name: {name}")
        names.add(name)


def validate_markdown_links() -> None:
    pattern = re.compile(r"\[[^\]]+\]\(([^)]+)\)")
    ignored_dirs = {".git"}
    for path in ROOT.rglob("*.md"):
        if any(part in ignored_dirs for part in path.parts):
            continue
        text = path.read_text(encoding="utf-8")
        for raw in pattern.findall(text):
            target = raw.strip().split()[0].strip("<>")
            if not target or target.startswith(("#", "http://", "https://", "mailto:", "tel:")):
                continue
            target = unquote(target.split("#", 1)[0])
            if not target:
                continue
            resolved = (path.parent / target).resolve()
            if not resolved.exists():
                fail(f"{path.relative_to(ROOT)}: broken local link '{raw}'")


def main() -> int:
    for item in REQUIRED:
        if not (ROOT / item).is_file():
            fail(f"required file missing: {item}")

    skill_files = sorted((ROOT / ".agents/skills").glob("*/SKILL.md"))
    if not skill_files:
        fail("no Codex skills found under .agents/skills")
    validate_frontmatter(skill_files, "skill")

    agent_files = sorted((ROOT / ".github/agents").glob("*.agent.md"))
    if not agent_files:
        WARNINGS.append("no GitHub Copilot custom-agent profiles found")
    validate_frontmatter(agent_files, "agent")

    validate_markdown_links()

    print(f"Skills checked: {len(skill_files)}")
    print(f"Copilot agent profiles checked: {len(agent_files)}")
    if WARNINGS:
        for warning in WARNINGS:
            print(f"WARNING: {warning}")
    if ERRORS:
        for error in ERRORS:
            print(f"ERROR: {error}")
        print(f"Validation failed with {len(ERRORS)} error(s).")
        return 1

    print("Playbook structure, metadata, and local Markdown links are valid.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

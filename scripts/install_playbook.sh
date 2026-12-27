#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: bash scripts/install_playbook.sh <target-repository> [--include-copilot-agents]

Copies the generic operating contract, principles, workflows, templates,
Codex skills, and repository-wide Copilot instructions into a project.
Existing files are never overwritten.
EOF
}

if [[ $# -lt 1 ]]; then usage; exit 2; fi
TARGET="$1"
shift
INCLUDE_AGENTS=false
for arg in "$@"; do
  case "$arg" in
    --include-copilot-agents) INCLUDE_AGENTS=true ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage; exit 2 ;;
  esac
done

SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ ! -d "$TARGET" ]]; then
  echo "Target directory does not exist: $TARGET" >&2
  exit 2
fi
TARGET="$(cd "$TARGET" && pwd)"

copy_file() {
  local src="$1" rel="$2" dst="$TARGET/$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" ]]; then
    echo "SKIP existing: $rel"
  else
    cp "$src" "$dst"
    echo "ADD          : $rel"
  fi
}

copy_tree() {
  local dir="$1"
  [[ -d "$SOURCE/$dir" ]] || return 0
  while IFS= read -r -d '' src; do
    local rel="${src#"$SOURCE/"}"
    copy_file "$src" "$rel"
  done < <(find "$SOURCE/$dir" -type f -print0)
}

copy_file "$SOURCE/AGENTS.md" "AGENTS.md"
copy_file "$SOURCE/.github/copilot-instructions.md" ".github/copilot-instructions.md"
copy_tree "principles"
copy_tree "workflows"
copy_tree "templates"
copy_tree ".agents/skills"

if [[ "$INCLUDE_AGENTS" == true ]]; then
  copy_tree ".github/agents"
fi

cat <<'EOF'

Installation completed without overwriting existing files.
Review skipped files and merge the generic guidance into existing project instructions.
Then add the project's own vision, architecture, domain invariants, commands, and release criteria.
EOF

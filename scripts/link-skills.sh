#!/usr/bin/env bash
# Symlink shared skills (and, optionally, one space's override skills) into an agent's skills directory.
# Usage:
#   scripts/link-skills.sh                       # -> ~/.claude/skills
#   scripts/link-skills.sh --target <dir>        # any other agent's skills dir
#   scripts/link-skills.sh --space <space>       # also link spaces/<space>/_overrides/skills
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
target="$HOME/.claude/skills"
space=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) target="$2"; shift 2 ;;
    --space)  space="$2";  shift 2 ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
done

mkdir -p "$target"

link_dir() {
  local src="$1"
  [[ -d "$src" ]] || return 0
  for skill in "$src"/*/; do
    [[ -f "$skill/SKILL.md" ]] || continue
    local name; name="$(basename "$skill")"
    ln -sfn "${skill%/}" "$target/$name"
    echo "linked $name -> ${skill%/}"
  done
}

shopt -s nullglob
link_dir "$root/_skills"
[[ -n "$space" ]] && link_dir "$root/spaces/$space/_overrides/skills"

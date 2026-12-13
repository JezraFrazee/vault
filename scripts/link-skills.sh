#!/usr/bin/env bash
# Link shared skills into every installed agent tool's user-level skills folder.
#
#   link-skills.sh [--dry-run | --check] [--space <space>] [--target <dir>]
#
#   Each skill in _skills/ (and, with --space, spaces/<space>/_overrides/skills/)
#   becomes its own symlink in each tool's skills folder, so skills you already
#   have there are left alone. Anything in the way is moved to a backup, never deleted.
#
#   --dry-run        print what would change; touch nothing
#   --check          report any skill link that is missing or wrong
#   --space <space>  also link that space's override skills
#   --target <dir>   link into this folder only, instead of every installed tool
#
# Safe to re-run.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Agent tools: "<tool home>|<skills folder>". A tool is skipped until its home folder exists.
HARNESSES=(
  "$HOME/.agents|$HOME/.agents/skills"                    # generic agents
  "$HOME/.claude|$HOME/.claude/skills"                    # Claude Code
  "$HOME/.codex|$HOME/.codex/skills"                      # Codex
  "$HOME/.cursor|$HOME/.cursor/skills"                    # Cursor
  "$HOME/.grok|$HOME/.grok/skills"                        # Grok
  "$HOME/.config/opencode|$HOME/.config/opencode/skills"  # OpenCode
)

MODE=link
SPACE=""
TARGET=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) MODE=dry; shift ;;
    --check)   MODE=check; shift ;;
    --space)   SPACE="$2"; shift 2 ;;
    --target)  TARGET="$2"; shift 2 ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    *) echo "unknown argument: $1" >&2; exit 1 ;;
  esac
done

SOURCES=("$ROOT/_skills")
if [[ -n "$SPACE" ]]; then
  [[ -d "$ROOT/spaces/$SPACE" ]] || { echo "no such space: $SPACE" >&2; exit 1; }
  SOURCES+=("$ROOT/spaces/$SPACE/_overrides/skills")
fi

if [[ -n "$TARGET" ]]; then
  HARNESSES=("$(dirname "$TARGET")|$TARGET")
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_ROOT="$HOME/.vault-backups/$STAMP"
problems=0

# link_one <link> <want> <label>
link_one() {
  local link="$1" want="$2" label="$3"
  if [[ -L "$link" && "$(readlink "$link")" == "$want" ]]; then
    [[ "$MODE" == check ]] || echo "   ok      $label"
    return
  fi
  if [[ "$MODE" == check ]]; then
    echo "   BROKEN  $label"; problems=1; return
  fi
  if [[ "$MODE" == dry ]]; then
    if [[ -e "$link" || -L "$link" ]]; then echo "   replace $label -> $want"
    else echo "   create  $label -> $want"; fi
    return
  fi
  if [[ -e "$link" || -L "$link" ]]; then
    local backup="$BACKUP_ROOT/$(dirname "${link#$HOME/}" | tr '/' '_')"
    mkdir -p "$backup"
    mv "$link" "$backup/"
    echo "   moved   $label -> $backup/"
  fi
  mkdir -p "$(dirname "$link")"
  ln -s "$want" "$link"
  echo "   linked  $label"
}

shopt -s nullglob
for h in "${HARNESSES[@]}"; do
  home="${h%%|*}"; dir="${h##*|}"
  label_dir="${dir/#$HOME/~}"
  if [[ -z "$TARGET" && ! -d "$home" ]]; then
    echo "== $label_dir: skipped (tool not installed)"; continue
  fi
  echo "== $label_dir"
  for src in "${SOURCES[@]}"; do
    for skill in "$src"/*/; do
      [[ -f "$skill/SKILL.md" ]] || continue
      name="$(basename "$skill")"
      link_one "$dir/$name" "${skill%/}" "$name"
    done
  done
done

if [[ "$MODE" == check ]]; then
  [[ $problems -eq 0 ]] && echo "all links ok"
  exit $problems
fi

#!/usr/bin/env bash
# Pull the base layer and every space; optionally commit and push spaces.
# Usage:
#   scripts/sync-all.sh            # pull everything, show status
#   scripts/sync-all.sh --commit   # also commit and push each space's changes
set -uo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
commit=false
[[ "${1:-}" == "--commit" ]] && commit=true

sync_repo() {
  local dir="$1" label="$2"
  echo "== $label"
  if ! git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
    echo "   not a git repo, skipped"
    return
  fi
  if $commit && [[ -n "$(git -C "$dir" status --porcelain)" ]]; then
    git -C "$dir" add -A
    git -C "$dir" commit -q -m "sync: $(date '+%F %H:%M')" && echo "   committed"
  fi
  if git -C "$dir" remote get-url origin >/dev/null 2>&1; then
    git -C "$dir" pull -q --rebase --autostash || echo "   pull failed, resolve manually"
    if $commit; then
      git -C "$dir" push -q 2>/dev/null || echo "   push failed or disabled"
    fi
  else
    echo "   no remote"
  fi
  git -C "$dir" status -sb | head -1 | sed 's/^/   /'
}

# The base layer is never auto-committed: changes here are public and need review.
commit_base=$commit; commit=false
sync_repo "$root" "vault (base)"
commit=$commit_base

shopt -s nullglob
for d in "$root"/spaces/*/; do
  sync_repo "$d" "spaces/$(basename "$d")"
done

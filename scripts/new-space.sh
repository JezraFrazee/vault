#!/usr/bin/env bash
# Scaffold a new space: spaces/<name>/ with the standard layout and its own git repo.
# Usage: scripts/new-space.sh <space-name>
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
name="${1:-}"

if [[ -z "$name" ]]; then
  echo "usage: $0 <space-name>" >&2
  exit 1
fi
if [[ ! "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "space name must be lowercase kebab-case: $name" >&2
  exit 1
fi

dir="$root/spaces/$name"
if [[ -e "$dir" ]]; then
  echo "already exists: $dir" >&2
  exit 1
fi

folders=(inbox projects tasks goals areas people notes/daily resources archive
         _overrides/templates _overrides/skills)
for f in "${folders[@]}"; do
  mkdir -p "$dir/$f"
  touch "$dir/$f/.gitkeep"
done

today="$(date +%F)"
sed -e "s/{{date:YYYY-MM-DD}}/$today/g" -e "s/{{title}}/$name/g" \
  "$root/_templates/space.md" > "$dir/SPACE.md"

cat > "$dir/.gitignore" <<'EOF'
.DS_Store
.trash/
.env
.env.*
EOF

git -C "$dir" init -q -b main

echo "Created $dir"
echo "Next:"
echo "  1. Fill in $dir/SPACE.md"
echo "  2. git -C spaces/$name add -A && git -C spaces/$name commit -m 'Initialize space'"
echo "  3. Create repo vault-$name on the account that owns this content, then:"
echo "     git -C spaces/$name remote add origin <url> && git -C spaces/$name push -u origin main"

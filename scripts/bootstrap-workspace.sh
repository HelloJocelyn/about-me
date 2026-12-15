#!/usr/bin/env bash
# Clone sibling repos listed in ai-context/repos.txt next to this repo, and
# generate a parent-level CLAUDE.md so AI sessions started in the parent dir
# load the product-level context.
set -euo pipefail

HUB="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PARENT="$(dirname "$HUB")"
HUB_NAME="$(basename "$HUB")"

while read -r name url; do
  [[ -z "${name:-}" || "$name" == \#* ]] && continue
  if [[ -d "$PARENT/$name/.git" ]]; then
    echo "ok     $name (already cloned)"
  elif [[ "$name" == "$HUB_NAME" ]]; then
    continue
  else
    echo "clone  $name"
    git clone "$url" "$PARENT/$name"
  fi
done < "$HUB/ai-context/repos.txt"

if [[ ! -e "$PARENT/CLAUDE.md" ]]; then
  printf '@%s/AGENTS.md\n' "$HUB_NAME" > "$PARENT/CLAUDE.md"
  echo "wrote  $PARENT/CLAUDE.md"
fi

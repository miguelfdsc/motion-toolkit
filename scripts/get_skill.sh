#!/usr/bin/env bash
# Clone skills from skills.lock.json at their pinned commit: the fork first, the upstream if the fork is missing.
# usage: bash get_skill.sh <name> [<name>...]     clones into ~/ext/<repo> and prints each SKILL.md path
set -euo pipefail
lock="$(cd "$(dirname "$0")/.." && pwd)/skills.lock.json"
dest=${EXT_DIR:-$HOME/ext}; mkdir -p "$dest"
for name in "$@"; do
  row=$(python3 - "$lock" "$name" <<'PY'
import json,sys
for s in json.load(open(sys.argv[1]))['skills']:
    if s['name']==sys.argv[2]: print(s['fork'],s['upstream'],s['commit'],s['path']); break
else: sys.exit(f"unknown skill: {sys.argv[2]}")
PY
)
  read -r fork upstream commit path <<<"$row"
  dir="$dest/${upstream##*/}"
  if [ "$(git -C "$dir" rev-parse HEAD 2>/dev/null || true)" != "$commit" ]; then
    git init -q "$dir"; ok=
    for src in "$fork" "$upstream"; do
      if GIT_TERMINAL_PROMPT=0 git -C "$dir" fetch -q --depth 1 "https://github.com/$src" "$commit" 2>/dev/null; then ok=$src; break; fi
    done
    [ -n "$ok" ] || { echo "could not fetch $name at $commit" >&2; exit 1; }
    git -C "$dir" checkout -q FETCH_HEAD; echo "$name: from $ok"
  else echo "$name: already at pinned commit"; fi
  echo "  $dir/$path"
done

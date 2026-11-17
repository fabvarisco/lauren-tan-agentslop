#!/usr/bin/env bash
# Copies the agent setup into a target repo (does NOT overwrite existing files).
# usage: scripts/install-into.sh /path/to/repo
set -euo pipefail
src="$(cd "$(dirname "$0")/.." && pwd)"
dst="${1:?usage: install-into.sh /path/to/repo}"
[ -d "$dst/.git" ] || { echo "error: $dst is not a git repo" >&2; exit 1; }

paths=(AGENTS.md .cursor .claude docs/templates docs/work-items/TEMPLATE.md prompts
       scripts/worktree-setup.sh scripts/worktree-clean.sh scripts/record-sha.sh scripts/sync-claude-agents.sh)

for p in "${paths[@]}"; do
  while IFS= read -r f; do
    if [ -e "$dst/$f" ]; then echo "kept (already exists): $f"; continue; fi
    mkdir -p "$dst/$(dirname "$f")"
    cp -p "$src/$f" "$dst/$f"
  done < <(cd "$src" && find "$p" -type f)
done

for l in '.claude/worktrees/' '.worktrees/'; do
  grep -qxF "$l" "$dst/.gitignore" 2>/dev/null || echo "$l" >> "$dst/.gitignore"
done
echo "ok. Next: preflight (prompts/cursor/00-preflight.md). Commit config + contract BEFORE creating worktrees."

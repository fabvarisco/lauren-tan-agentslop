#!/usr/bin/env bash
# Remove a worktree created by worktree-new.sh, only if nothing would be lost.
# Refuses when there are uncommitted changes. The branch is kept.
# usage: scripts/worktree-remove.sh <branch-name>
set -euo pipefail
branch="${1:?usage: worktree-remove.sh <branch-name>}"
root="$(git rev-parse --show-toplevel)"
dir="$root/.worktrees/$(echo "$branch" | tr '/' '-')"
[ -d "$dir" ] || { echo "error: no worktree at $dir" >&2; exit 1; }
if [ -n "$(git -C "$dir" status --porcelain)" ]; then
  echo "error: $dir has uncommitted changes; not removing" >&2
  exit 1
fi
git worktree remove "$dir"
echo "removed $dir (branch $branch kept)"

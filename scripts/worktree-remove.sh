#!/usr/bin/env bash
# Remove a worker worktree created by worktree-new.sh, only if nothing would be lost.
# Refuses on uncommitted changes. The branch is kept.
# usage: scripts/worktree-remove.sh <branch-or-name>
set -euo pipefail
name="${1:?usage: worktree-remove.sh <branch-or-name>}"
root="$(git rev-parse --show-toplevel)"
dir="$root/.worktrees/$(echo "$name" | tr '/' '-')"
[ -d "$dir" ] || { echo "error: no worktree at $dir" >&2; exit 1; }
if [ -n "$(git -C "$dir" status --porcelain)" ]; then
  echo "error: $dir has uncommitted changes; not removing" >&2
  exit 1
fi
git worktree remove "$dir"
echo "removed $dir (branch kept)"

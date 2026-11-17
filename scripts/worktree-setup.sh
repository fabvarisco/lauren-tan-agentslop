#!/usr/bin/env bash
# Creates one worktree + branch per worker, all from the same starting SHA.
# usage: scripts/worktree-setup.sh <issue> <worker> [<worker>...]
# e.g.:  scripts/worktree-setup.sh 123 backend frontend tests
set -euo pipefail
issue="${1:?issue}"; shift
[ "$#" -ge 1 ] || { echo "provide at least one worker" >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "error: dirty working tree. Commit config + contract first." >&2; exit 1; }

base=$(git rev-parse HEAD)
root=$(git rev-parse --show-toplevel)
echo "starting SHA: $base"
for w in "$@"; do
  dir="$root/.worktrees/issue-$issue-$w"
  git worktree add -b "ai-team/issue-$issue-$w" "$dir" "$base"
  echo "  $w -> $dir (branch ai-team/issue-$issue-$w)"
done
echo "Reminder: install dependencies INSIDE each worktree (nix develop / pnpm i / uv sync...)."

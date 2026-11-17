#!/usr/bin/env bash
# Removes an issue's worker worktrees (only after integrating!).
# usage: scripts/worktree-clean.sh <issue>
set -euo pipefail
issue="${1:?issue}"
root=$(git rev-parse --show-toplevel)
for d in "$root"/.worktrees/issue-"$issue"-*; do
  [ -d "$d" ] || continue
  git worktree remove "$d" && echo "removed $d"
done
echo "Branches ai-team/issue-$issue-* were kept (delete them manually if you want)."

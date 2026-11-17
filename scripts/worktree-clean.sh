#!/usr/bin/env bash
# Remove worktrees dos workers de uma issue (só depois de integrar!).
# uso: scripts/worktree-clean.sh <issue>
set -euo pipefail
issue="${1:?issue}"
root=$(git rev-parse --show-toplevel)
for d in "$root"/.worktrees/issue-"$issue"-*; do
  [ -d "$d" ] || continue
  git worktree remove "$d" && echo "removido $d"
done
echo "Branches ai-team/issue-$issue-* foram mantidas (apague manualmente se quiser)."

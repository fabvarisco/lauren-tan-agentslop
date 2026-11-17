#!/usr/bin/env bash
# Create one isolated git worktree for a worker, from an exact commit.
# OpenCode has no per-agent `isolation: worktree` setting, so this is how the team isolates writers.
# usage: scripts/worktree-new.sh <branch-name> <base-sha> [--detach]
#   <branch-name>  new branch for the worker, e.g. ai-team/issue-12-backend
#   <base-sha>     the batch's recorded starting SHA (scripts/record-sha.sh)
#   --detach       no branch: a detached checkout, used for the verification worktree
# The worktree is created under .worktrees/ (matches `worktree.directory` in opencode.jsonc).
set -euo pipefail
name="${1:?usage: worktree-new.sh <branch-name> <base-sha> [--detach]}"
base="${2:?usage: worktree-new.sh <branch-name> <base-sha> [--detach]}"
mode="${3:-}"
root="$(git rev-parse --show-toplevel)"
sha="$(git rev-parse --verify --quiet "$base^{commit}")" || { echo "error: unknown base $base" >&2; exit 1; }
dir="$root/.worktrees/$(echo "$name" | tr '/' '-')"
[ ! -e "$dir" ] || { echo "error: $dir already exists" >&2; exit 1; }
if [ "$mode" = "--detach" ]; then
  git worktree add --detach "$dir" "$sha"
else
  git worktree add -b "$name" "$dir" "$sha"
fi
echo "starting SHA: $sha"
echo "worktree:     $dir"
if [ "$mode" = "--detach" ]; then echo "branch:       (detached)"; else echo "branch:       $name"; fi
echo "Install dependencies inside the worktree; it does not share node_modules or .venv."
echo "The worktree contains only committed files: commit .opencode/ and AGENTS.md first."

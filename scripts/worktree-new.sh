#!/usr/bin/env bash
# Local-only isolation: one worktree + branch per task, from a recorded base.
# Prefer a Cursor cloud agent (its own VM and branch) when you can; use this
# when the work must stay on your machine.
# usage: scripts/worktree-new.sh <branch-name> [<base-ref>]
# example: scripts/worktree-new.sh test/signin-retry origin/main
set -euo pipefail
branch="${1:?usage: worktree-new.sh <branch-name> [<base-ref>]}"
base="${2:-HEAD}"
root="$(git rev-parse --show-toplevel)"
dir="$root/.worktrees/$(echo "$branch" | tr '/' '-')"
git rev-parse --verify --quiet "$base^{commit}" >/dev/null || { echo "error: unknown base $base" >&2; exit 1; }
git worktree add -b "$branch" "$dir" "$base"
echo "base:     $(git rev-parse "$base")"
echo "worktree: $dir"
echo "branch:   $branch"
echo "Install dependencies inside the worktree; it does not share node_modules or .venv."

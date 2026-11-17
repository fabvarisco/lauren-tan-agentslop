#!/usr/bin/env bash
# Print the candidate commit that evidence and verdicts must be tied to.
# Refuses a dirty checkout so the SHA describes exactly what was tested.
# usage: scripts/record-sha.sh
set -euo pipefail
if [ -n "$(git status --porcelain)" ]; then
  echo "error: working tree is not clean; commit or stash first" >&2
  git status --short >&2
  exit 1
fi
echo "branch: $(git branch --show-current)"
echo "sha:    $(git rev-parse HEAD)"
git log --oneline -5

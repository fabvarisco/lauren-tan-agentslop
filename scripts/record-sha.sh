#!/usr/bin/env bash
# Record the candidate commit to give to test-engineer and code-reviewer.
# Requires a clean integration checkout (source article, section 5).
# usage: scripts/record-sha.sh
set -euo pipefail
if [ -n "$(git status --porcelain)" ]; then
  echo "error: integration checkout is not clean" >&2
  git status --short >&2
  exit 1
fi
echo "branch: $(git branch --show-current)"
echo "sha:    $(git rev-parse HEAD)"
git log --oneline -5

#!/usr/bin/env bash
# Records the candidate SHA (requires a clean checkout) to hand to the verifiers.
set -euo pipefail
[ -z "$(git status --porcelain)" ] || { echo "error: dirty checkout" >&2; exit 1; }
sha=$(git rev-parse HEAD)
echo "branch: $(git branch --show-current)"
echo "candidate SHA: $sha"
git log --oneline -5

#!/usr/bin/env bash
# Before a human merges: confirm Reviewer's PASS was for the PR's current head.
# usage: scripts/check-reviewed-sha.sh <reviewed-sha> [<pr-number-or-branch>]
#   With a PR argument, uses `gh pr view` to read the head SHA and draft state.
#   Without one, compares against local HEAD.
set -euo pipefail
reviewed="${1:?usage: check-reviewed-sha.sh <reviewed-sha> [<pr-number-or-branch>]}"
if [ -n "${2:-}" ]; then
  command -v gh >/dev/null || { echo "error: gh is required when a PR is given" >&2; exit 2; }
  head="$(gh pr view "$2" --json headRefOid --jq .headRefOid)"
  draft="$(gh pr view "$2" --json isDraft --jq .isDraft)"
  echo "PR $2 is draft: $draft"
else
  head="$(git rev-parse HEAD)"
fi
full_reviewed="$(git rev-parse --verify --quiet "$reviewed^{commit}" 2>/dev/null || echo "$reviewed")"
if [ "$full_reviewed" = "$head" ]; then
  echo "OK: reviewed SHA matches head ($head)"
else
  echo "MISMATCH: reviewed $reviewed, head is $head. Send the new SHA back to Reviewer." >&2
  exit 1
fi

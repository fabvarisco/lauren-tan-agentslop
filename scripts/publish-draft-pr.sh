#!/usr/bin/env bash
# Push the integration branch and open a DRAFT PR using .git/agent-pr.md
# (the commands from the source article's "Deliver" step).
# Runs the pre-publication checks first. Prints the commands and stops unless --yes is given.
# usage: scripts/publish-draft-pr.sh <branch> <base> <verified-sha> "<title>" [--yes]
set -euo pipefail
branch="${1:?usage: publish-draft-pr.sh <branch> <base> <verified-sha> <title> [--yes]}"
base="${2:?missing base branch}"
sha="${3:?missing verified sha}"
title="${4:?missing title}"
go="${5:-}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$here/check-delivery.sh" "$branch" "$sha"
body="$(git rev-parse --git-dir)/agent-pr.md"
push=(git push --set-upstream origin "$branch")
pr=(gh pr create --draft --base "$base" --head "$branch" --title "$title" --body-file "$body")
if [ "$go" != "--yes" ]; then
  echo "dry run. Would run:"; printf '  %q ' "${push[@]}"; echo; printf '  %q ' "${pr[@]}"; echo
  echo "Re-run with --yes to publish."
  exit 0
fi
"${push[@]}"
"${pr[@]}"
"$here/check-delivery.sh" "$branch" "$sha" --pr "$branch"

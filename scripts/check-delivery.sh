#!/usr/bin/env bash
# Pre-publication checks from the source article's Prompt 8, plus the post-publication
# `gh pr view` check ("isDraft is true and headRefOid matches the verified SHA").
# usage: scripts/check-delivery.sh <branch> <verified-sha> [--pr <number-or-branch>]
set -euo pipefail
branch="${1:?usage: check-delivery.sh <branch> <verified-sha> [--pr <n>]}"
verified="${2:?missing verified sha}"
pr=""
[ "${3:-}" = "--pr" ] && pr="${4:?missing PR after --pr}"
status=0

if [ -z "$pr" ]; then
  [ "$(git branch --show-current)" = "$branch" ] || { echo "FAIL not on branch $branch"; status=1; }
  [ -z "$(git status --porcelain)" ] && echo "ok   working tree clean" || { echo "FAIL working tree is not clean"; status=1; }
  head="$(git rev-parse HEAD)"
  full="$(git rev-parse --verify --quiet "$verified^{commit}" || true)"
  [ -n "$full" ] && [ "$full" = "$head" ] && echo "ok   HEAD matches verified SHA ($head)" || { echo "FAIL HEAD ($head) does not match verified SHA ($verified)"; status=1; }
  [ -f "$(git rev-parse --git-dir)/agent-pr.md" ] && echo "ok   .git/agent-pr.md exists" || { echo "FAIL .git/agent-pr.md is missing"; status=1; }
  if command -v gh >/dev/null 2>&1; then
    n="$(gh pr list --head "$branch" --state open --json number --jq 'length' 2>/dev/null || echo '?')"
    echo "info open PRs for $branch: $n (if > 0, update that PR instead of creating another)"
  else
    echo "warn gh not installed; cannot check for an existing PR"
  fi
else
  command -v gh >/dev/null || { echo "error: gh required for --pr" >&2; exit 2; }
  gh pr view "$pr" --json url,isDraft,baseRefName,headRefName,headRefOid
  [ "$(gh pr view "$pr" --json isDraft --jq .isDraft)" = "true" ] && echo "ok   isDraft is true" || { echo "FAIL PR is not a draft"; status=1; }
  oid="$(gh pr view "$pr" --json headRefOid --jq .headRefOid)"
  full="$(git rev-parse --verify --quiet "$verified^{commit}" 2>/dev/null || echo "$verified")"
  [ "$oid" = "$full" ] && echo "ok   headRefOid matches verified SHA" || { echo "FAIL headRefOid $oid != verified SHA $verified"; status=1; }
fi
exit $status

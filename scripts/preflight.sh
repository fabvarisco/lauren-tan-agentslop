#!/usr/bin/env bash
# Baseline check before the team touches the repository (source article, section 1).
# usage: scripts/preflight.sh
set -uo pipefail
fail=0
need() { command -v "$1" >/dev/null 2>&1 && echo "ok   $1: $("$1" --version 2>&1 | head -1)" || { echo "MISSING $1"; fail=1; }; }
need git; need gh; need "${OPENCODE_BIN:-opencode}"
if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then echo "ok   gh auth"; else echo "WARN gh is not authenticated (gh auth login --hostname github.com --git-protocol https --web)"; fi
fi
if git rev-parse --git-dir >/dev/null 2>&1; then
  echo "branch: $(git branch --show-current)"
  echo "HEAD:   $(git rev-parse --verify HEAD 2>/dev/null || echo 'no commits yet (worktrees need at least one commit)')"
  if [ -n "$(git status --short)" ]; then echo "WARN working tree is not clean:"; git status --short; fi
else
  echo "MISSING: not inside a git repository"; fail=1
fi
exit $fail

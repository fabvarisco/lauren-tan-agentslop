#!/usr/bin/env bash
# Copy this template's project files into another repository.
# usage: scripts/install-into.sh <target-repo-dir> [--force]
# Existing files are kept unless --force. CLAUDE.md and .claude/settings.json are never
# overwritten; if present in the target, the template's is written beside it as *.team.
set -euo pipefail
target="${1:?usage: install-into.sh <target-repo-dir> [--force]}"
force="${2:-}"
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -d "$target/.git" ] || { echo "error: $target is not a git repository" >&2; exit 1; }
target="$(cd "$target" && pwd)"

while IFS= read -r -d '' f; do
  rel="${f#"$src"/}"
  case "$rel" in README.md|.gitignore) continue ;; esac
  dest="$target/$rel"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ]; then
    case "$rel" in
      CLAUDE.md|.claude/settings.json)
        cp "$f" "$dest.team"; echo "note   $rel exists; wrote $rel.team. Merge by hand."; continue ;;
    esac
    [ "$force" = "--force" ] || { echo "skip   $rel (exists)"; continue; }
  fi
  cp -p "$f" "$dest"; echo "copied $rel"
done < <(cd "$src" && find CLAUDE.md .claude .github docs prompts scripts -type f -print0 | sed -z "s|^|$src/|")

grep -qxF ".claude/worktrees/" "$target/.gitignore" 2>/dev/null || echo ".claude/worktrees/" >> "$target/.gitignore"
echo
echo "Next: fill the TODO sections of CLAUDE.md (prompts/01-preflight.md), review the contract template,"
echo "then commit: git add .claude CLAUDE.md docs .gitignore && git commit -m 'Configure isolated development agents'"

#!/usr/bin/env bash
# Copy this template's project files into another repository.
# usage: scripts/install-into.sh <target-repo-dir> [--force]
# Existing files are kept unless --force is given. AGENTS.md is never overwritten:
# if the target has one, the template's is written next to it as AGENTS.team.md.
set -euo pipefail

target="${1:?usage: install-into.sh <target-repo-dir> [--force]}"
force="${2:-}"
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -d "$target/.git" ] || { echo "error: $target is not a git repository" >&2; exit 1; }
target="$(cd "$target" && pwd)"

copy() { # copy <relative-path>
  local rel="$1" dest="$target/$1"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ "$force" != "--force" ]; then
    echo "skip   $rel (exists)"
  else
    cp -p "$src/$rel" "$dest"
    echo "copied $rel"
  fi
}

# Project config and docs (README.md and examples/ are not installed).
while IFS= read -r -d '' f; do
  rel="${f#"$src"/}"
  case "$rel" in
    AGENTS.md|README.md|.gitignore) continue ;;
  esac
  copy "$rel"
done < <(find "$src/.cursor" "$src/docs" "$src/prompts" "$src/scripts" -type f -print0)

if [ -e "$target/AGENTS.md" ]; then
  cp "$src/AGENTS.md" "$target/AGENTS.team.md"
  echo "note   AGENTS.md exists in target; wrote AGENTS.team.md. Merge it by hand."
else
  cp -p "$src/AGENTS.md" "$target/AGENTS.md"; echo "copied AGENTS.md"
fi

# Ignore patterns, appended once.
for line in ".worktrees/" ".evidence/"; do
  grep -qxF "$line" "$target/.gitignore" 2>/dev/null || echo "$line" >> "$target/.gitignore"
done

echo
echo "Done. Next, in Cursor: /add-plugin pstack, /setup-pstack, /create-verification-skill (docs/pstack-setup.md)."

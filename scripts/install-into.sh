#!/usr/bin/env bash
# Copy this template's project files into another repository.
# usage: scripts/install-into.sh <target-repo-dir> [--force]
# Existing files are kept unless --force. AGENTS.md and opencode.jsonc are never overwritten:
# if the target has one, the template's copy is written beside it as *.team to merge by hand.
set -euo pipefail
target="${1:?usage: install-into.sh <target-repo-dir> [--force]}"
force="${2:-}"
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -d "$target/.git" ] || { echo "error: $target is not a git repository" >&2; exit 1; }
target="$(cd "$target" && pwd)"

while IFS= read -r -d '' rel; do
  case "$rel" in README.md|.gitignore) continue ;; esac
  dest="$target/$rel"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ]; then
    case "$rel" in
      AGENTS.md|opencode.jsonc)
        cp "$src/$rel" "$dest.team"; echo "note   $rel exists; wrote $rel.team. Merge by hand."; continue ;;
    esac
    [ "$force" = "--force" ] || { echo "skip   $rel (exists)"; continue; }
  fi
  cp -p "$src/$rel" "$dest"; echo "copied $rel"
done < <(cd "$src" && find AGENTS.md opencode.jsonc .opencode docs prompts scripts -type f -print0)

grep -qxF ".worktrees/" "$target/.gitignore" 2>/dev/null || echo ".worktrees/" >> "$target/.gitignore"
echo
echo "Next:"
echo "  1. Install OpenCode 2:  npm install -g @opencode/cli   (or: curl -fsSL https://opencode.ai/v2/install | bash)"
echo "  2. In $target: scripts/validate.sh"
echo "  3. Fill the TODO sections of AGENTS.md (run /team/preflight, then /team/agents), then commit .opencode, opencode.jsonc, AGENTS.md, docs, scripts and .gitignore"
echo "     BEFORE creating worker worktrees: worktrees contain only committed files."

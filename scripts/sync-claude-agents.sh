#!/usr/bin/env bash
# Generates .claude/agents/*.md (Claude Code: `claude --agent architect`) from .cursor/agents/*.md.
# Single source of truth = .cursor/agents. Adds `tools`, plus `isolation: worktree` for the workers.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .claude/agents

tools_for() {
  case "$1" in
    code-reviewer) echo "Read, Grep, Glob" ;;
    architect)     echo "Agent, Read, Grep, Glob, Write, Edit, Bash" ;;
    *)             echo "Read, Grep, Glob, Write, Edit, Bash" ;;
  esac
}
isolation_for() { case "$1" in implementer|test-engineer) echo "isolation: worktree" ;; esac; }

for f in .cursor/agents/*.md; do
  name=$(basename "$f" .md)
  out=".claude/agents/$name.md"
  {
    echo "---"
    # copy the Cursor frontmatter, except `readonly` (a Cursor-only concept)
    awk 'NR==1&&/^---$/{next} /^---$/{exit} !/^readonly:/{print}' "$f"
    echo "tools: $(tools_for "$name")"
    iso=$(isolation_for "$name"); [ -n "$iso" ] && echo "$iso"
    echo "---"
    # body (after the 2nd ---)
    awk 'c>=2{print} /^---$/{c++}' "$f"
  } > "$out"
  echo "generated $out"
done

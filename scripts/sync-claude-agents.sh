#!/usr/bin/env bash
# Gera .claude/agents/*.md (Claude Code: `claude --agent architect`) a partir de .cursor/agents/*.md.
# Fonte única = .cursor/agents. Adiciona `tools` e `isolation: worktree` para os workers.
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
    # copia frontmatter do Cursor, exceto `readonly` (conceito do Cursor)
    awk 'NR==1&&/^---$/{next} /^---$/{exit} !/^readonly:/{print}' "$f"
    echo "tools: $(tools_for "$name")"
    iso=$(isolation_for "$name"); [ -n "$iso" ] && echo "$iso"
    echo "---"
    # corpo (depois do 2º ---)
    awk 'c>=2{print} /^---$/{c++}' "$f"
  } > "$out"
  echo "gerado $out"
done

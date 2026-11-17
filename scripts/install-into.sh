#!/usr/bin/env bash
# Copia o setup de agentes para um repo alvo (NÃO sobrescreve arquivos existentes).
# uso: scripts/install-into.sh /caminho/do/repo
set -euo pipefail
src="$(cd "$(dirname "$0")/.." && pwd)"
dst="${1:?uso: install-into.sh /caminho/do/repo}"
[ -d "$dst/.git" ] || { echo "erro: $dst não é um repo git" >&2; exit 1; }

paths=(AGENTS.md .cursor .claude docs/templates docs/work-items/TEMPLATE.md prompts
       scripts/worktree-setup.sh scripts/worktree-clean.sh scripts/record-sha.sh scripts/sync-claude-agents.sh)

for p in "${paths[@]}"; do
  while IFS= read -r f; do
    if [ -e "$dst/$f" ]; then echo "mantido (já existe): $f"; continue; fi
    mkdir -p "$dst/$(dirname "$f")"
    cp -p "$src/$f" "$dst/$f"
  done < <(cd "$src" && find "$p" -type f)
done

for l in '.claude/worktrees/' '.worktrees/'; do
  grep -qxF "$l" "$dst/.gitignore" 2>/dev/null || echo "$l" >> "$dst/.gitignore"
done
echo "ok. Próximo: preflight (prompts/cursor/00-preflight.md). Commite config + contrato ANTES de criar worktrees."

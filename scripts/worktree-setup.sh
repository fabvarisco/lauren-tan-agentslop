#!/usr/bin/env bash
# Cria um worktree + branch por worker, todos a partir do mesmo SHA inicial.
# uso: scripts/worktree-setup.sh <issue> <worker> [<worker>...]
# ex.:  scripts/worktree-setup.sh 123 backend frontend tests
set -euo pipefail
issue="${1:?issue}"; shift
[ "$#" -ge 1 ] || { echo "informe ao menos um worker" >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "erro: working tree suja. Commite config + contrato antes." >&2; exit 1; }

base=$(git rev-parse HEAD)
root=$(git rev-parse --show-toplevel)
echo "SHA inicial: $base"
for w in "$@"; do
  dir="$root/.worktrees/issue-$issue-$w"
  git worktree add -b "ai-team/issue-$issue-$w" "$dir" "$base"
  echo "  $w -> $dir (branch ai-team/issue-$issue-$w)"
done
echo "Lembrete: instale dependências DENTRO de cada worktree (nix develop / pnpm i / uv sync...)."

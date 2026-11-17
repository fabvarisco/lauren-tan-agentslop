#!/usr/bin/env bash
# Registra o SHA candidato (exige checkout limpo) para dar aos verificadores.
set -euo pipefail
[ -z "$(git status --porcelain)" ] || { echo "erro: checkout sujo" >&2; exit 1; }
sha=$(git rev-parse HEAD)
echo "branch: $(git branch --show-current)"
echo "SHA candidato: $sha"
git log --oneline -5

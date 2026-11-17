Use o `release-engineer` para integrar o lote em `ai-team/issue-<n>`.

- Confirme que todos os workers partiram do SHA inicial registrado.
- Inspecione violações de ownership, mudanças de contrato e arquivos inesperados.
- Aplique os commits em ordem de dependência e registre quais foram integrados.
- Se houver conflito, reporte os arquivos ao architect. Não adivinhe qual implementação vence. Aborte o cherry-pick antes de reatribuir.
- Mantenha os worktrees até a integração terminar.
- Não faça push, não abra PR, não faça merge.

Devolva o SHA resultante, resumo dos arquivos e bloqueios. Depois rode `scripts/record-sha.sh`.

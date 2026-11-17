Use o subagent `architect`.

Peça o número da issue e leia-a. Crie `docs/work-items/issue-<n>.md` (a partir de `docs/work-items/TEMPLATE.md`) com:
- critérios de aceite
- contratos compartilhados (API/dados)
- ownership de arquivos por worker
- dependências entre tarefas
- checks exigidos e evidência no handoff

Sinalize requisitos faltando e ownership sobreposto. Mostre o contrato para aprovação **antes** de lançar workers.

Depois de aprovado: commite config + contrato e confirme `git status` limpo — worktrees partem de arquivos commitados.
```
git add .cursor .claude AGENTS.md docs && git commit -m "chore: config do time de agentes + contrato #<n>"
```

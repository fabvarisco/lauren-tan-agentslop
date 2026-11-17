Leia o contrato aprovado em `docs/work-items/issue-<n>.md`.

Registre o HEAD atual como SHA inicial do lote (`scripts/record-sha.sh`) e confirme que o checkout de integração está limpo.

Delegue ao `implementer` (tarefas de código) e ao `test-engineer` (testes de aceite), cada um em worktree/branch separado (`scripts/worktree-setup.sh <n> backend frontend tests`, ou isolation: worktree do Claude Code). Tarefas independentes em paralelo; dependentes em sequência.

Dê a cada worker:
- caminho do contrato e SHA inicial
- tarefa exata e arquivos que possui
- interfaces compartilhadas e critérios de aceite
- checks exigidos e formato de handoff (`docs/templates/handoff.md`)

Cada worker confirma o SHA inicial antes de editar e reporta divergência em vez de continuar. Workers não mudam contratos sozinhos: devolvem ambiguidade ao architect.
Mantenha a branch de integração intacta até os workers terminarem. Só aceite handoff com commit.

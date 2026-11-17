# Contrato — issue #<n>: <título>

> Copie para `docs/work-items/issue-<n>.md`. **Só implemente depois de aprovação humana** (campo abaixo).

- **Issue:** <url>
- **Repositório / branch base:** <owner/repo> / <main>
- **Branch de integração:** `ai-team/issue-<n>`
- **SHA inicial do lote:** `<git rev-parse HEAD>`
- **Aprovado por (humano) em:** <nome, data>  ← vazio = não lançar workers

## Problema e objetivo
<2–4 linhas>

## Critérios de aceite
- [ ] <verificável 1>
- [ ] <verificável 2>

## Contratos compartilhados (API / dados)
<endpoints, schemas, tipos, mensagens de erro — o que workers NÃO podem mudar sozinhos>

## Tarefas e ownership (sem sobreposição)
| Tarefa | Worker (agente) | Branch | Arquivos que possui | Depende de |
|---|---|---|---|---|
| T1 | implementer | `ai-team/issue-<n>-backend` | `src/api/**` | — |
| T2 | implementer | `ai-team/issue-<n>-frontend` | `src/ui/**` | contrato API |
| T3 | test-engineer | `ai-team/issue-<n>-tests` | `tests/**` | critérios |

## Checks exigidos
```bash
# exemplos — substitua pelos comandos reais do projeto (sem Docker; dentro do nix develop, se houver)
<lint> ; <tipos> ; <testes>
```

## Evidência esperada no handoff
Comandos + exit codes + saída relevante; SHA de cada commit; links de logs/artefatos.

## Limites
- Mudança fora do escopo/aplicação: **precisa de aprovação humana**.
- Não enfraquecer asserts; sem `sleep` arbitrário.
- Máx. 2 ciclos de correção. Sem merge. PR sempre draft.

## Perguntas em aberto
- <nenhuma | lista>

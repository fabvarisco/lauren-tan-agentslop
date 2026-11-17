# byanca-stuff — time de agentes (Cursor + Grok Bot)

Exemplo de setup de **time de agentes** para o Hitsu: a **Byanca (Grok Bot)** coordena e o **Cursor** (local ou cloud agents) escreve, testa e revisa código — da issue até um **draft PR com evidência**. Quem faz merge é humano.

> É um **template**: sem código de aplicação. Copie para o repo alvo com `scripts/install-into.sh /caminho/do/repo` (não sobrescreve nada que já exista). Cloud agents só enxergam o que está **commitado** no repo.

## 1. O método (o que dizem as fontes)

Fontes:
1. [@0xChaseTM — "Opus 5.5 + GitHub: Build Your Own Multi-Agent Development Team"](https://x.com/0xChaseTM/status/2109980695787454803) (X Article, Claude Code).
2. [@0xChonsy — "How to build an agent team in Grok Bot with Opus 5.5 + GitHub (Lauren Tan's Method)"](https://x.com/0xChonsy/status/2115445646169694321) (artigo: `x.com/i/article/2114725694865395712`).
3. Contexto sobre a Lauren Tan: [pstack](https://github.com/backnotprop/pstack) (plugin open source do Cursor, por ela; `/add-plugin pstack`, `/setup-pstack`, `/poteto-mode`), [post dela no LinkedIn](https://www.linkedin.com/posts/laurenelizabethtan_cursor-pstack-the-skills-behind-10000-activity-7465439429042737152-ADbv), [PR que adicionou o plugin ao marketplace do Cursor](https://github.com/cursor/plugins/pull/73), [deep dive do Flavio Copes](https://flaviocopes.com/pstack/).

Ideias comuns (o que este repo reaproveita):
- **Papéis com responsabilidades explícitas** e **um contrato** como centro dos handoffs (requisitos, ownership de arquivos, saídas esperadas, evidência).
- **Isolamento**: um escritor por branch; worktrees (fonte 1) ou VMs de cloud agents (fonte 2).
- **Verificação que se prova sozinha**: o agente roda o app, testa a feature e guarda evidência; a instrução fica no repo (`verify-*` skill; fonte 2, via `create-verification-skill` do pstack).
- **Aprovação pertence a um commit**: mudou o código → verifica e revisa de novo.
- **Draft PR** com a evidência anexada; humano decide o merge.
- **Automatizar só depois** de uma issue completar o ciclo manualmente; começar com uma issue pequena e medir.

Diferenças entre as fontes: a fonte 1 usa 6 subagents no **Claude Code** (architect, backend, frontend, test, reviewer, release) e uma Action do GitHub; a fonte 2 usa 4 **bots do Grok Bot** (Chief, Lead, Builder, Reviewer) com **Cursor cloud agents** como executores. Este template combina os dois. Quem fala em "2.500 PRs em um mês" é o autor da fonte 2 sobre a Lauren; não verifiquei esse número.

## 2. Papéis

| Papel | Onde vive | O que faz |
|---|---|---|
| **Chief** = Byanca | Grok Bot | Fala com o Hitsu, recebe o pedido, roteia, mantém links (issue/run/PR), escala decisões, roda rotinas |
| **Lead / Architect** | Grok Bot (Lead) + `.cursor/agents/architect.md` | Lê issue e código, escreve o **contrato**, define ownership e dependências, delega, coordena correções |
| **Worker(s)** (Builder) | Cursor cloud agents / `implementer` / `test-engineer` | Implementam sua tarefa (e testes de aceite) em branch/worktree próprio e commitam |
| **Reviewer / Verifier** | `test-engineer` (executa) + `code-reviewer` (lê) | Verificam o **SHA exato**; `PASS` / `FAIL` / `BLOCKED` |
| **Release engineer** | `.cursor/agents/release-engineer.md` | Integra commits, escreve corpo do PR, abre **draft PR**, nunca faz merge |
| **Hitsu** | humano | Aprova o contrato, aprova mudança de escopo, decide o merge |

Os prompts de papel do lado Grok Bot estão em [`docs/grok-bot-roles.md`](docs/grok-bot-roles.md). Setup mínimo: só a Byanca como Chief, com Lead/Builder/Reviewer sendo agentes Cursor separados — o importante é o **Reviewer não ser quem implementou**.

## 3. Fluxo

```mermaid
flowchart TD
    H([Hitsu]) -->|issue / pedido| C[Byanca · Chief<br/>Grok Bot]
    C -->|lança cloud agent| PF[Preflight: baseline<br/>setup + checks, sem mudar código]
    PF --> L[Lead / architect<br/>contrato docs/work-items/issue-n.md]
    L -->|contrato| H2{Hitsu aprova?}
    H2 -- não --> L
    H2 -- sim --> W
    subgraph W [Workers isolados — 1 escritor por branch]
        direction LR
        W1[implementer A<br/>branch/worktree/VM]
        W2[implementer B]
        W3[test-engineer<br/>testes de aceite]
    end
    W -->|commits + handoff| I[release-engineer<br/>integra em ai-team/issue-n]
    I -->|SHA candidato| V[test-engineer verifica]
    V --> R[code-reviewer<br/>PASS / FAIL / BLOCKED no mesmo SHA]
    R -- FAIL/BLOCKED<br/>máx. 2 ciclos --> L
    R -- PASS --> D[release-engineer<br/>draft PR + evidência]
    D --> C
    C -->|issue, PR, SHA, veredicto| H
    H -->|decide| M([Merge humano])
```

Passo a passo (cada passo tem prompt pronto em [`prompts/`](prompts/README.md)):
1. **Preflight** — baseline do repo (setup + checks); falhas existentes viram baseline, não regressão.
2. **Contrato** — `docs/work-items/issue-<n>.md` aprovado por você; commitar config + contrato antes de criar worktrees.
3. **Workers** — em paralelo só o que é independente; cada um confere o SHA inicial, edita só seus arquivos e **commita**.
4. **Integração** — release-engineer aplica commits em ordem de dependência; conflito volta ao architect.
5. **Verificação + review** — no SHA candidato exato, checkout limpo; novo commit invalida o veredicto.
6. **Draft PR** — corpo com evidência; confere `isDraft` e `headRefOid`; CI do GitHub relatado à parte.
7. **Humano** revisa e decide o merge.

## 4. Como o Grok Bot e o Cursor se encaixam

| | Grok Bot (Byanca) | Cursor |
|---|---|---|
| Papel | coordenação, conversa com você, memória de papéis, rotinas, acompanhamento de issues/PRs/runs | escrever, testar e revisar código |
| Isolamento | os bots compartilham **um** computador da conta | cloud agents rodam em **VMs separadas**; localmente, worktrees |
| Modelo | escolhido pelo Grok Bot (não dá para forçar) | escolhido no agent/subagent (`model: inherit` aqui) |
| Config no repo | — | `AGENTS.md`, `.cursor/rules`, `.cursor/agents`, `.cursor/skills` |

Duas formas de rodar:
- **A) Grok Bot + cloud agents (recomendada):** a Byanca lança os cloud agents (um por tarefa, VM + branch próprios), coleta PRs/resultados e te avisa. Prompts em `prompts/grok-bot/`.
- **B) Só Cursor local:** o agent principal usa os subagents de `.cursor/agents/` e worktrees (`scripts/worktree-setup.sh`). Prompts em `prompts/cursor/`.
- **Claude Code / opencode / Codex:** o Cursor lê `.claude/agents/` por compatibilidade; `scripts/sync-claude-agents.sh` gera essa pasta a partir de `.cursor/agents/` (fonte única) e adiciona `tools` e `isolation: worktree`. Rode `claude --agent architect` para o modo da fonte 1.

Opcional: instale o **pstack** no Cursor (`/add-plugin pstack`, `/setup-pstack`) e peça `/poteto-mode <objetivo> <como verificar>` dentro dos cloud agents; use o workflow `create-verification-skill` para transformar `.cursor/skills/verify-project/` (modelo) numa skill real do projeto. Quando o Reviewer errar/for corrigido, vale transformar a correção em check permanente (tipo, lint, teste) — ideia do `/correct` citada na fonte 2.

## 5. Guardrails

| Guardrail | Valor | Fonte |
|---|---|---|
| Ciclos de correção | **máx. 2**, depois reporta bloqueio | 1 e 2 |
| Merge | **nunca automático**; só humano; PR sempre **draft** | 1 e 2 |
| Contrato aprovado | obrigatório; sem ele, para | 1 |
| Escritores por branch | **1** | 2 |
| Paralelismo | só tarefas independentes | 1 e 2 |
| Escopo/aplicação fora do contrato | aprovação humana | 2 |
| Enfraquecer asserts / `sleep` arbitrário | proibido | 2 |
| Veredicto | `PASS` / `FAIL` / `BLOCKED`; evidência faltando = `BLOCKED`; novo commit invalida | 2 |
| Timeout do job (CI) | 30 min | 1 (exemplo `ai-team.yml`) |
| Max turns | 80 | 1 (`--max-turns 80`) |
| Orçamento por execução | US$ 10 (`--max-budget-usd 10`); pode estourar e diferir da fatura | 1 |
| Concorrência (CI) | 1 run por vez, fila, sem cancelar | 1 |
| Rotina de intake | dias úteis 9h, **1 issue por execução**, só label `agent-ready`, pula issues já em andamento | 2 |
| Teams experimentais do Claude | desligados | 1 |
| Retomada | reexecutar não pode duplicar PR; inspecionar branches/checkpoints/PR existentes | 1 |

Para o dia a dia sugiro (decisão minha, não das fontes): começar com **uma issue pequena**, medir tempo, custo, ciclos de correção e quantas vezes você precisou intervir, e só então aumentar o paralelismo.

## 6. Como usar (resumo)

```bash
# 1) instalar no repo alvo
scripts/install-into.sh ~/code/meu-projeto
cd ~/code/meu-projeto

# 2) gerar a pasta .claude/agents (se mexer em .cursor/agents)
scripts/sync-claude-agents.sh

# 3) seguir os prompts: preflight → contrato → (commit) → workers → integrar → verificar → draft PR
```
Depois cole `prompts/grok-bot/01-kickoff.md` no chat da Byanca (ou `prompts/cursor/00-preflight.md` no Cursor).
Automação por GitHub Actions (fonte 1) e um job de verificação por PR (fonte 2) ficam para **depois** de uma issue completar o ciclo; não estão incluídos aqui de propósito.

## 7. Estrutura

```
AGENTS.md                      convenções para qualquer agente
.cursor/rules/*.mdc            fluxo (sempre), verificação, stack Nix/Node/Python
.cursor/agents/*.md            architect, implementer, test-engineer, code-reviewer, release-engineer
.cursor/skills/verify-project/ modelo de skill de verificação
.claude/agents/*.md            gerado por scripts/sync-claude-agents.sh
.claude/settings.json          worktree.baseRef = head
docs/work-items/TEMPLATE.md    contrato
docs/templates/                handoff.md, pr-body.md
docs/grok-bot-roles.md         prompts de papel: Chief, Lead, Builder, Reviewer
prompts/grok-bot/, prompts/cursor/
scripts/                       worktree-setup/clean, record-sha, sync-claude-agents, install-into
```

Byanca, quero rodar o time de agentes numa issue.

Repositório: `<owner/repo>` (GitHub conectado). Issue: `#<n>` (<url>).
Branch base: `<main>`.

Faça, nesta ordem:
1. Confirme o repositório e a branch base. Se algo não bater, pare e me pergunte.
2. Lance um **Cursor cloud agent** (somente leitura, sem commit/push/PR) para o **preflight**: ler README/manifests/testes, rodar setup e checks de baseline, e reportar branch, SHA, stack, comandos com exit codes e pré-requisitos faltando. Sem Docker; use Nix se o projeto usar. Se não conseguir lançar o cloud agent, reporte o bloqueio.
3. Com o baseline em mãos, peça ao agente `architect` (veja `.cursor/agents/architect.md`) para criar `docs/work-items/issue-<n>.md` a partir do template: critérios de aceite, contratos, ownership de arquivos, dependências e checks.
4. **Me mostre o contrato e espere minha aprovação.** Não lance workers antes disso.

Limites: não faça merge, não mexa na branch padrão, máx. 2 ciclos de correção, mudança de escopo só com minha aprovação.
Relatório no formato: estado atual, dono, evidência (links/SHA), próxima ação.

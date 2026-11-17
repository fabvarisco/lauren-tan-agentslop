# AGENTS.md — convenções do time de agentes

Vale para qualquer agente (Cursor, Claude Code, Codex, opencode) que trabalhe neste repo.
Detalhes do fluxo: `README.md`. Regras do Cursor: `.cursor/rules/`.

## Regras de ouro
1. **Contrato primeiro.** Só se implementa o que está num `docs/work-items/issue-<n>.md` aprovado por humano. Sem contrato ou com requisito ambíguo: pare e pergunte.
2. **Um escritor por branch.** Cada worker tem branch e worktree/VM próprios e só edita os arquivos que o contrato atribui a ele.
3. **Nada é "pronto" sem evidência.** Comandos, exit codes e saída relevante. Falha conhecida = baseline, não regressão.
4. **Aprovação pertence a um commit.** Mudou o código depois do PASS → verifica e revisa de novo.
5. **No máximo 2 ciclos de correção.** Depois disso, pare e reporte o bloqueio.
6. **Nunca faça merge, push na branch padrão, nem force-push.** PR sempre *draft*; quem decide o merge é o humano.
7. **Não enfraqueça testes** (nem apague assert, nem `sleep` arbitrário) para fazer algo passar.
8. **Escopo novo precisa de aprovação humana.** Se achou um bug fora do contrato, documente e devolva.

## Stack (Hitsu)
- Node e Python. Ubuntu (trabalho), Fedora/NixOS com Nix em casa. **Sem Docker.**
- Se existir `flake.nix` / `devenv.nix`, rode tudo dentro de `nix develop` / `devenv shell`.
- Use o gerenciador que o lockfile indica (`pnpm-lock.yaml` → pnpm, `package-lock.json` → npm, `uv.lock` → uv, etc.). Não troque.
- Comandos de setup/build/teste vêm do README do projeto alvo — registre-os no `AGENTS.md` dele após o preflight.

## Handoff
Todo handoff entre papéis usa `docs/templates/handoff.md`: issue, dono atual, branch + SHA, critérios, comandos + exit codes, evidências, bloqueios, próxima ação.

## Idioma
Documentação e comentários de PR em pt-BR; identificadores, comandos e veredictos (`PASS`/`FAIL`/`BLOCKED`) em inglês.

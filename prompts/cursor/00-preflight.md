Inspecione este repositório antes de qualquer implementação.

Leia README, manifests de dependência e testes existentes. Identifique runtime exigido e os comandos documentados de setup, build e teste (sem Docker; use `nix develop`/`devenv shell` se existir). Rode o setup documentado e os checks de baseline.

Não mude código de aplicação nem tente consertar falhas ainda.

Reporte:
- Branch atual e SHA
- Stack e entrypoints principais
- Comandos executados e exit codes
- Pré-requisitos faltando ou checks falhando (isso é o baseline)

Depois, preencha em `AGENTS.md` do projeto a seção "Comandos" com o que funcionou.

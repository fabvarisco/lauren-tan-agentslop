Byanca, o review deu `PASS` para o SHA `<sha>`. Peça ao agente `release-engineer` (cloud agent do Cursor) para preparar o **draft PR**:
- confirmar working tree limpa, HEAD == `<sha>`, checks passaram, review `PASS` nesse SHA, repo/base corretos e se já existe PR aberto para a branch;
- corpo do PR em `.git/agent-pr.md` a partir de `docs/templates/pr-body.md` (issue, mudanças, critérios + resultados, SHA verificado, comandos/exit codes, limitações, o que revisar);
- `gh pr create --draft` e depois conferir `isDraft == true` e `headRefOid == <sha>`; relatar CI do GitHub à parte dos checks locais.

Sem commit novo de código, sem merge. Me devolva: link da issue, link do PR, SHA verificado, veredicto do Reviewer, nº de ciclos de correção e o que exigiu minha intervenção. **O merge é decisão minha.**

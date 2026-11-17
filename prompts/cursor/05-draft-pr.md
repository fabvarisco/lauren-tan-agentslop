Use o `release-engineer` para preparar o draft PR de `ai-team/issue-<n>`.

Antes de publicar, confirme:
- working tree limpa
- HEAD == SHA verificado
- checks exigidos passaram e o review deu PASS
- repositório e branch base corretos
- se já existe PR aberto para a branch (se sim, atualize a descrição)

Escreva o corpo em `.git/agent-pr.md` (checkout principal) a partir de `docs/templates/pr-body.md`: issue, mudanças, critérios + resultados, SHA verificado, comandos e exit codes, limitações, instruções para revisão humana. Mantenha esses metadados fora dos arquivos versionados.
Não crie outro commit de código nem faça merge. Reporte divergência ou evidência faltando antes de publicar.

Publicação (substitua `main`, `<n>` e o título):
```
git push --set-upstream origin ai-team/issue-<n>
gh pr create --draft --base main --head ai-team/issue-<n> \
  --title "Implementa #<n>: <título>" --body-file .git/agent-pr.md
gh pr view ai-team/issue-<n> --json url,isDraft,baseRefName,headRefName,headRefOid
```
`isDraft` deve ser `true` e `headRefOid` == SHA verificado.

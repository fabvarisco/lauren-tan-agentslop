<!-- Escreva em .git/agent-pr.md e use com `gh pr create --draft --body-file`. Não versionar. -->
## O que mudou
Closes #<n> — <problema resolvido em 1–2 linhas>

<resumo das mudanças finais, por arquivo/área>

## Verificação
**SHA verificado:** `<sha>` (== head do PR)

| Comando | Exit | Evidência |
|---|---|---|
| `<comando>` | 0 | <trecho/link> |

**Critérios de aceite**
- [x] <critério> — <evidência>

**Review:** `PASS` no SHA `<sha>` por code-reviewer (<link>)

## Limitações conhecidas
<o que não foi verificado e por quê>

## Para quem vai revisar (humano)
- Onde olhar primeiro: <arquivos>
- CI do GitHub é reportado à parte dos checks locais.
- Qualquer commit novo exige nova verificação + review.
- Merge: **decisão humana**.

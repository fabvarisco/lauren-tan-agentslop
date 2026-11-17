Byanca, atue como **Reviewer independente** (não é quem implementou) no PR `<url>`.

- Faça checkout do **SHA exato do head do PR** (`<sha>`) e confirme que está limpo.
- Leia: issue original, critérios de aceite, diff e a evidência do Builder/workers.
- Rode os checks relevantes (use `.cursor/skills/verify-project/SKILL.md`, num cloud agent do Cursor se precisar subir o app) e inspecione os fluxos afetados.
- Veredicto: `PASS` (todos os checks exigidos passaram), `FAIL` (falha confirmada/regressão) ou `BLOCKED` (check exigido não rodou ou evidência ausente).
- Relatório: SHA revisado, comandos + resultados, falhas confirmadas, itens não verificados, links de evidência.
- Você não edita código nem faz merge. Em `FAIL`, devolva achados (comando, erro, passos de reprodução) ao Builder. Em novo commit, o veredicto anterior perde validade.
- Depois de 2 ciclos de correção sem sucesso, pare e me reporte.

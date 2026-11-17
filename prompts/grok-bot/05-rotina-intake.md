Byanca, crie uma **rotina** (só depois de eu ter rodado 1–2 issues manualmente com sucesso):

- Frequência: dias úteis às 09:00 (America/Sao_Paulo).
- Repo: `<owner/repo>`.
- Instrução: encontre a issue aberta **mais antiga** com o label `agent-ready`. Verifique se já tem dono, run ativo ou PR vinculado; se tiver, pule. Processe **no máximo 1 issue por execução**. Registre o dono na issue antes de despachar. Siga o fluxo (contrato → workers → verificação → draft PR) e devolva links de issue, run e PR neste chat. Se a verificação falhar, devolva ao Builder; depois de 2 rodadas sem sucesso, pare e reporte. Nunca faça merge nem expanda escopo sem minha aprovação. Se nenhuma issue qualificar, pare sem lançar agente.

Mantenha a frequência baixa enquanto medimos o consumo: cada execução gasta uso, mesmo quando não acha trabalho. Depois de criar, me mostre o agendamento salvo.

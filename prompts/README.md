# Prompts prontos

Substitua `<...>`. Ordem recomendada: preflight → kickoff → contrato → workers → integração → verificação/review → draft PR.

| Passo | Grok Bot (Byanca) | Cursor (local / cloud agent) |
|---|---|---|
| 0. Preflight | `grok-bot/01-kickoff.md` (dispara o cloud agent) | `cursor/00-preflight.md` |
| 1. Contrato | `grok-bot/01-kickoff.md` | `cursor/01-contrato.md` |
| 2. Workers | `grok-bot/02-lancar-workers.md` | `cursor/02-lancar-workers.md` |
| 3. Integração | — | `cursor/03-integrar.md` |
| 4. Verificar + review | `grok-bot/03-review.md` | `cursor/04-verificar-e-revisar.md` |
| 5. Draft PR | `grok-bot/04-draft-pr.md` | `cursor/05-draft-pr.md` |
| Rotina | `grok-bot/05-rotina-intake.md` | — |

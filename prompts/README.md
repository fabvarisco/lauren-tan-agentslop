# Ready-made prompts

Replace `<...>`. Recommended order: preflight → kickoff → contract → workers → integration → verification/review → draft PR.

| Step | Grok Bot (Byanca) | Cursor (local / cloud agent) |
|---|---|---|
| 0. Preflight | `grok-bot/01-kickoff.md` (triggers the cloud agent) | `cursor/00-preflight.md` |
| 1. Contract | `grok-bot/01-kickoff.md` | `cursor/01-contract.md` |
| 2. Workers | `grok-bot/02-launch-workers.md` | `cursor/02-launch-workers.md` |
| 3. Integration | — | `cursor/03-integrate.md` |
| 4. Verify + review | `grok-bot/03-review.md` | `cursor/04-verify-and-review.md` |
| 5. Draft PR | `grok-bot/04-draft-pr.md` | `cursor/05-draft-pr.md` |
| Routine | `grok-bot/05-intake-routine.md` | — |

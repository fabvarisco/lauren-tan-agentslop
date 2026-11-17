Byanca, create a **routine** (only after I've successfully run 1–2 issues manually):

- Frequency: weekdays at 09:00 (America/Sao_Paulo).
- Repo: `<owner/repo>`.
- Instruction: find the **oldest** open issue with the `agent-ready` label. Check whether it already has an owner, an active run or a linked PR; if so, skip it. Process **at most 1 issue per run**. Record the owner on the issue before dispatching. Follow the flow (contract → workers → verification → draft PR) and send the issue, run and PR links back to this chat. If verification fails, return it to the Builder; after 2 unsuccessful rounds, stop and report. Never merge or expand scope without my approval. If no issue qualifies, stop without launching an agent.

Keep the frequency low while we measure consumption: each run uses quota, even when it finds no work. Once it's created, show me the saved schedule.

Use the `architect` subagent.

Ask for the issue number and read the issue. Create `docs/work-items/issue-<n>.md` (from `docs/work-items/TEMPLATE.md`) with:
- acceptance criteria
- shared contracts (API/data)
- file ownership per worker
- dependencies between tasks
- required checks and the evidence for the handoff

Flag missing requirements and overlapping ownership. Show the contract for approval **before** launching workers.

Once approved: commit config + contract and confirm `git status` is clean — worktrees start from committed files.
```
git add .cursor .claude AGENTS.md docs && git commit -m "chore: agent team config + contract #<n>"
```

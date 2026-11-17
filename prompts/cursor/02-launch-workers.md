Read the approved contract in `docs/work-items/issue-<n>.md`.

Record the current HEAD as the batch's starting SHA (`scripts/record-sha.sh`) and confirm the integration checkout is clean.

Delegate to the `implementer` (code tasks) and the `test-engineer` (acceptance tests), each on a separate worktree/branch (`scripts/worktree-setup.sh <n> backend frontend tests`, or Claude Code's isolation: worktree). Independent tasks in parallel; dependent ones in sequence.

Give each worker:
- contract path and starting SHA
- exact task and the files it owns
- shared interfaces and acceptance criteria
- required checks and handoff format (`docs/templates/handoff.md`)

Each worker confirms the starting SHA before editing and reports a mismatch instead of continuing. Workers don't change contracts on their own: they hand ambiguity back to the architect.
Keep the integration branch untouched until the workers finish. Only accept a handoff with a commit.

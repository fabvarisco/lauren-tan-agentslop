# Agent workflow (runbook)

Used by the Architect and by the unattended GitHub Actions workflow (`.github/workflows/ai-team.yml`). Prompts 1 to 8 in `prompts/` are the manual version of the same steps. This file follows the source article's Prompt 9 ("Package the workflow for unattended runs"); the section wording is mine.

## Preconditions
- A committed, pre-approved issue contract: `docs/work-items/issue-<number>.md`. **Stop if it is missing, or if requirements are missing or ambiguous.**
- The six role definitions in `.claude/agents/` and worktree isolation configured (`isolation: worktree` on backend, frontend and test engineers; `worktree.baseRef: "head"` in `.claude/settings.json`).

## Branches
- Integration branch: `ai-team/issue-<number>`.
- Workers run in separate worktrees, each on its own branch, all starting from one recorded SHA.

## Steps
1. **Contract.** Read the issue and the approved contract.
2. **Batch.** Record HEAD as the starting SHA; confirm the integration checkout is clean. Launch backend, frontend and test engineers in separate worktrees. Independent assignments run concurrently, dependent ones in sequence. Workers verify the starting SHA before editing and commit before handoff.
3. **Integrate.** `release-engineer` applies worker commits in dependency order on the integration branch. No push, no PR, no merge.
4. **Verify.** Record the candidate SHA. `test-engineer` verifies that SHA, then `code-reviewer` reviews it. Confirm the integration checkout is still clean and HEAD still matches the candidate.
5. **Repair.** On failure, assign each defect to the responsible implementation role, integrate the fix through `release-engineer`, record the new candidate SHA, and repeat verification and review. **At most two repair cycles, then report blockers.** Reverify whenever the implementation changes.
6. **Deliver.** `release-engineer` writes `.git/agent-pr.md`, pushes the branch and creates a **draft** PR (`scripts/publish-draft-pr.sh`). Confirm with `gh pr view` that `isDraft` is true and `headRefOid` equals the verified SHA. Report GitHub CI separately from local checks. If the branch already has an open PR, update its description instead of creating another.
7. **Stop.** Finish with a verified draft PR. Never merge automatically.

## Checkpoints and recovery
Define a checkpoint containing (`docs/templates/checkpoint.md`):

- starting SHA and worker branches
- completed worker commits
- integration status
- verification SHA, results, and review verdict
- existing draft PR, if any

Persist committed worker branches and checkpoint state **remotely**, so recovery does not depend on the runner's disk. Keep checkpoint metadata separate from the verified code. On reruns, inspect existing branches, checkpoints and PRs, resume incomplete work without duplicating delivery, and reverify whenever the implementation changes.

The source does not say where the checkpoint metadata should live. Reasonable options are a comment on the issue or a dedicated checkpoint branch; pick one and write it here: **TODO**.

## Operating limits (set in the workflow)
| Control | Purpose |
|---|---|
| 30-minute timeout | Bounds runner time |
| 80 agent turns | Limits the coordinator's run |
| $10 estimated API budget | Stops at the client's spending estimate (can overshoot and differ from the final bill) |
| Two repair cycles | Prevents endless correction loops |
| One active workflow | Serializes this workflow's repository writes |

## Signals that are not proof
| Signal | What still needs checking |
|---|---|
| Frontend passes with mocks | Compatibility with the real backend |
| Unit tests pass | The complete user flow |
| Existing suite stays green | Coverage of the new requirements |
| Tests cannot run | Missing prerequisites; verification remains blocked |

## First run
Pick one GitHub issue with clear acceptance criteria, run it through the team, inspect the draft PR. Track elapsed time, API cost, repair cycles, and how often you had to intervene. Test recovery on purpose: interrupt a small task after a saved checkpoint, rerun, and confirm it resumes without losing committed work or creating a duplicate PR.

# Agent workflow (runbook)

The same flow as the source course, expressed with OpenCode agents, commands and scripts. Each `/team/...` command is the manual version of one step. This file follows the intent of the source's Prompt 9; the wording is mine.

## Preconditions
- OpenCode 2 installed and `scripts/validate.sh` passing.
- A committed, pre-approved issue contract: `docs/work-items/issue-<number>.md`. **Stop if it is missing, or if requirements are missing or ambiguous.**
- `.opencode/agents/`, `opencode.jsonc`, `AGENTS.md` and the contract committed, so worktrees contain them.

## Branches
- Integration branch: `ai-team/issue-<number>`.
- Each writing worker has its own worktree and branch under `.worktrees/`, all created from one recorded SHA.

## Steps
1. **Preflight** (`/team/preflight`, `scripts/preflight.sh`): baseline commit, runtime, setup, existing failures.
2. **Team** (`/team/agents`): load check, fill `AGENTS.md`.
3. **Contract** (`/team/assign <n>`): read the issue, write the contract, get human approval, commit.
4. **Isolate** (`/team/isolate <n>`): check `.worktrees/` is ignored; commit config and contract.
5. **Batch** (`/team/launch <n>`): `scripts/record-sha.sh`, then per worker `scripts/worktree-new.sh ai-team/issue-<n>-<role> <sha>` and `scripts/run-worker.sh <agent> <worktree> <prompt-file>`. Independent assignments run concurrently, dependent ones in sequence. Workers verify the starting SHA before editing and commit before handoff.
6. **Integrate** (`/team/integrate <n>`): `release-engineer` applies worker commits in dependency order on the integration branch. No push, no PR, no merge.
7. **Verify** (`/team/verify <n>`): record the candidate SHA. `test-engineer` verifies it in a detached worktree at that SHA (`scripts/worktree-new.sh <name> <sha> --detach`), then `code-reviewer` reviews it. Confirm the integration checkout is still clean and HEAD still matches.
8. **Repair:** on failure, assign each defect to the responsible role, integrate the fix through `release-engineer`, record the new candidate SHA, and repeat verification and review. **At most two repair cycles, then report blockers.**
9. **Deliver** (`/team/deliver <n> <sha>`): `release-engineer` writes `.git/agent-pr.md`; `scripts/publish-draft-pr.sh <branch> <base> <sha> "<title>"` shows the commands (dry run), and `--yes` pushes and opens the **draft** PR. Confirm with `scripts/check-delivery.sh <branch> <sha> --pr <n>` that `isDraft` is true and `headRefOid` equals the verified SHA. Report GitHub CI separately from local checks. If the branch already has an open PR, update its description instead.
10. **Stop.** A verified draft PR is the end state. A human merges.

## Checkpoints and recovery
Checkpoint contents (`docs/templates/checkpoint.md`): starting SHA and worker branches; completed worker commits; integration status; verification SHA, results and review verdict; existing draft PR. Persist committed worker branches and checkpoint state **remotely** so recovery does not depend on one machine's disk; keep checkpoint metadata separate from the verified code. On reruns inspect existing branches, checkpoints and PRs, resume without duplicating delivery, and reverify whenever the implementation changes.

The source does not say where checkpoint metadata should live. Options: a comment on the issue, or a dedicated checkpoint branch. Pick one and write it here: **TODO**.

`scripts/run-worker.sh` keeps each worker's output under `<git-common-dir>/ai-team/` (inside `.git`, so it is never tracked).

## Operating limits
The source's workflow sets: 30-minute timeout, 80 agent turns, $10 estimated budget, two repair cycles, one active workflow. This template enforces only the repair-cycle limit, in prose. OpenCode agents accept a `steps` limit, and you can add it to an agent's frontmatter if you want a hard turn cap. A timeout, a budget cap and run serialization are not configured here.

## Signals that are not proof
| Signal | What still needs checking |
|---|---|
| Frontend passes with mocks | Compatibility with the real backend |
| Unit tests pass | The complete user flow |
| Existing suite stays green | Coverage of the new requirements |
| Tests cannot run | Missing prerequisites; verification remains blocked |

## First run
Pick one GitHub issue with clear acceptance criteria and run it through the team. Track elapsed time, cost, repair cycles, and how often you had to intervene. Test recovery on purpose: interrupt a small task after a saved checkpoint, rerun, and confirm it resumes without losing committed work or creating a duplicate PR.

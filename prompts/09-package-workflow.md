<!-- Prompt 9 · Package the workflow for unattended runs — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Create docs/agent-workflow.md from the established workflow.

Require a committed, pre-approved issue contract.
Stop if requirements are missing or ambiguous.

Use ai-team/issue-<number> as the integration branch.
Reuse the six existing role definitions and worktree isolation.

Define checkpoints containing:
- Starting SHA and worker branches.
- Completed worker commits.
- Integration status.
- Verification SHA, results, and review verdict.
- Existing draft PR, if any.

Persist committed worker branches and checkpoint state
remotely so recovery does not depend on the runner's disk.
Keep checkpoint metadata separate from the verified code.

On reruns, inspect existing branches, checkpoints, and PRs.
Resume incomplete work without duplicating delivery.
Reverify whenever the implementation changes.

Allow at most two repair cycles, then report blockers.
Finish with a verified draft PR. Never merge automatically.

---
description: "Step 9: write docs/agent-workflow.md, the runbook for repeatable runs."
agent: architect
---
<!-- Source Prompt 9 (Package the workflow for unattended runs). The source also adds a claude-code-action GitHub workflow; this template does not ship an equivalent CI workflow for OpenCode (see README). -->
Update docs/agent-workflow.md from the established workflow.

Require a committed, pre-approved issue contract.
Stop if requirements are missing or ambiguous.

Use ai-team/issue-<number> as the integration branch.
Reuse the six existing role definitions and the worktree scripts.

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

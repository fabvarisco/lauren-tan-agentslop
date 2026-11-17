---
description: "Step 5: launch the implementation batch in separate worktrees (usage: /team/launch <issue-number>)."
agent: architect
---
<!-- Source Prompt 5 (Launch the implementation batch). Workers are started with scripts/run-worker.sh inside their own worktree instead of the Claude Code Agent tool. -->
Read the approved contract in docs/work-items/issue-$1.md.

Record the current HEAD as the batch's starting SHA (scripts/record-sha.sh).
Confirm the integration checkout is clean.

For backend-engineer, frontend-engineer, and test-engineer: create a separate worktree from that SHA with scripts/worktree-new.sh, write the worker's prompt to a file, and start the worker with scripts/run-worker.sh. Run independent assignments concurrently; sequence dependent work.

Give each worker:
- The contract path and starting SHA.
- Its exact assignment and owned files.
- Shared interfaces and acceptance criteria.
- Required checks and expected handoff.

Each worker must verify its starting SHA before editing.
Report mismatches instead of continuing.

Workers must not change shared contracts unilaterally.
Return ambiguities to the Architect.

Keep the integration branch unchanged until workers finish.
Require committed changes before accepting a handoff.

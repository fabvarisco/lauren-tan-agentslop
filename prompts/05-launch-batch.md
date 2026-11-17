<!-- Prompt 5 · Launch the implementation batch — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Read the approved contract in docs/work-items/issue-<number>.md.

Record the current HEAD as the batch's starting SHA.
Confirm the integration checkout is clean.

Delegate to backend-engineer, frontend-engineer, and
test-engineer in separate worktrees. Run independent
assignments concurrently; sequence dependent work.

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

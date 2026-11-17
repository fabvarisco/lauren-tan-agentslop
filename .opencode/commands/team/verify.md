---
description: "Step 7: test, review, and repair the integrated candidate (usage: /team/verify <issue-number>)."
agent: architect
---
<!-- Source Prompt 7 (Test, review, and repair). test-engineer runs in a worktree at the candidate SHA; code-reviewer is a read-only subagent. -->
Verify the integrated implementation against the approved
issue contract in docs/work-items/issue-$1.md. Record the candidate commit SHA (scripts/record-sha.sh).

First, create a worktree at that SHA (scripts/worktree-new.sh --detach) and start test-engineer in it (scripts/run-worker.sh):
- Verify its worktree HEAD matches the candidate SHA.
- Run the required build, lint, type, and test commands.
- Exercise the acceptance criteria.
- Check real frontend/backend interactions where applicable.
- Return commands, exit codes, relevant output, and blockers.
- Do not modify source code during verification.

Then delegate to code-reviewer (subagent):
- Provide the contract, candidate SHA, changed-file list,
  and the Test Engineer's verification evidence.
- Inspect the integrated files for correctness, regressions,
  security problems, and missing acceptance criteria.
- Return PASS or CHANGES_REQUESTED with file locations,
  consequences, and required corrections.

Confirm the integration checkout stayed clean and its HEAD
still matches the candidate.

If verification fails:
1. Assign each defect to the responsible implementation role.
2. Integrate the correction through release-engineer.
3. Record the new candidate SHA.
4. Repeat verification and review.
At most two repair cycles, then report blockers.

Do not weaken tests to make a broken implementation pass.
Do not proceed to delivery while required checks are
failing, blocked, or unverified.

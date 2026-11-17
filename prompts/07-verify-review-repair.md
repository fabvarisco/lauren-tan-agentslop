<!-- Prompt 7 · Test, review, and repair — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Verify the integrated implementation against the approved
issue contract. Record the candidate commit SHA.

First, delegate to test-engineer:
- Verify its worktree HEAD matches the candidate SHA.
- Run the required build, lint, type, and test commands.
- Exercise the acceptance criteria.
- Check real frontend/backend interactions where applicable.
- Return commands, exit codes, relevant output, and blockers.
- Do not modify source code during verification.

Then delegate to code-reviewer:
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

Do not weaken tests to make a broken implementation pass.
Do not proceed to delivery while required checks are
failing, blocked, or unverified.

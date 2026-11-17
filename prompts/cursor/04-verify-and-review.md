Verify the integrated implementation against the approved contract. Candidate SHA: `<sha>` (from `scripts/record-sha.sh`).

1. Delegate to the `test-engineer`:
   - confirm HEAD == candidate SHA;
   - run the required build, lint, types and tests; exercise each criterion;
   - verify real frontend/backend interactions where applicable;
   - return commands, exit codes, relevant output and blockers; **don't modify code**.
2. Then delegate to the `code-reviewer`: contract, candidate SHA, file list and the test-engineer's evidence. Verdict `PASS`/`FAIL`/`BLOCKED`.
3. Confirm the checkout stayed clean and HEAD == candidate SHA.

If it fails: assign each defect to the responsible worker → integrate the fix via release-engineer → new SHA → repeat verification and review. **Max. 2 cycles.**
Don't weaken tests. Don't move on to delivery with a failing, blocked or unverified check.

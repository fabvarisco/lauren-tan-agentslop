# Measurements and stalls

From the source article (https://x.com/0xChonsy/status/2115445646169694321), sections 5 and 6.

## Record four measurements per run

| Measurement | How to record it |
|---|---|
| Human review time | Time yourself checking the PR and evidence |
| Correction rounds | Count returns from Reviewer to Builder |
| Completion | Compare the result with every acceptance criterion |
| Usage or spend | Read the account's usage and billing records |

Check usage before and after a dedicated run. Other activity affects the difference, so record an estimate as an estimate. Also note every point where you had to clarify a requirement, restart work, or correct an agent.

## If the run stalls

- **The agent cannot start the application.** Inspect its environment and setup logs. Reproduce the startup failure before changing product code.
- **Two runs touch the same work.** Identify the owner, stop the duplicate, confirm which branch and commit will continue.
- **Reviewer cannot execute a required check.** Keep the verdict at `BLOCKED`. Record the missing dependency, permission or service.
- **A new commit appears after PASS.** Send that SHA back to Reviewer. Check the latest CI results before approving a merge.

## Scaling

After several runs compare similar tasks. Look for less time spent reconstructing what happened, fewer repeated corrections, and evidence that stays easy to inspect. Then add one independent task in parallel with its own branch and environment, and keep measuring review time as concurrency grows. If it rises sharply, use the run records to find the slow handoff or missing check before expanding.

## Merge gate

The article's section 5: add a CI job (see `examples/cypress-realworld-app/auth-verification.yml` for the shape), then require it in the default branch's ruleset or protection settings. A workflow only becomes a merge gate once that requirement is configured. Reviewer's `PASS` is a separate report: compare its reviewed SHA with the PR's current head before merging (`scripts/check-reviewed-sha.sh`).

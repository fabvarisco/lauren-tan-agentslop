Use the `release-engineer` to integrate the batch into `ai-team/issue-<n>`.

- Confirm that all workers started from the recorded starting SHA.
- Inspect for ownership violations, contract changes and unexpected files.
- Apply the commits in dependency order and record which ones were integrated.
- If there is a conflict, report the files to the architect. Don't guess which implementation wins. Abort the cherry-pick before reassigning.
- Keep the worktrees until integration is finished.
- Don't push, don't open a PR, don't merge.

Return the resulting SHA, a summary of the files and blockers. Then run `scripts/record-sha.sh`.

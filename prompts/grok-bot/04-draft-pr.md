Byanca, the review gave `PASS` for SHA `<sha>`. Ask the `release-engineer` agent (Cursor cloud agent) to prepare the **draft PR**:
- confirm clean working tree, HEAD == `<sha>`, checks passed, review `PASS` on that SHA, correct repo/base, and whether a PR is already open for the branch;
- PR body in `.git/agent-pr.md` from `docs/templates/pr-body.md` (issue, changes, criteria + results, verified SHA, commands/exit codes, limitations, what to review);
- `gh pr create --draft` and then check `isDraft == true` and `headRefOid == <sha>`; report GitHub CI separately from local checks.

No new code commit, no merge. Send me back: issue link, PR link, verified SHA, Reviewer verdict, number of fix cycles and what required my intervention. **The merge is my decision.**

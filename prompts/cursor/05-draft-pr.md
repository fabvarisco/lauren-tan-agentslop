Use the `release-engineer` to prepare the draft PR for `ai-team/issue-<n>`.

Before publishing, confirm:
- clean working tree
- HEAD == verified SHA
- required checks passed and the review gave PASS
- correct repository and base branch
- whether a PR is already open for the branch (if so, update its description)

Write the body to `.git/agent-pr.md` (main checkout) from `docs/templates/pr-body.md`: issue, changes, criteria + results, verified SHA, commands and exit codes, limitations, instructions for human review. Keep this metadata out of versioned files.
Don't create another code commit or merge. Report any mismatch or missing evidence before publishing.

Publishing (replace `main`, `<n>` and the title):
```
git push --set-upstream origin ai-team/issue-<n>
gh pr create --draft --base main --head ai-team/issue-<n> \
  --title "Implement #<n>: <title>" --body-file .git/agent-pr.md
gh pr view ai-team/issue-<n> --json url,isDraft,baseRefName,headRefName,headRefOid
```
`isDraft` must be `true` and `headRefOid` == verified SHA.

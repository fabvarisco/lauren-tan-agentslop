---
description: "Step 8: prepare the draft PR from the verified commit (usage: /team/deliver <issue-number> <verified-sha>)."
agent: architect
---
<!-- Source Prompt 8 (Prepare the delivery). The push and `gh pr create --draft` are done by release-engineer through scripts/publish-draft-pr.sh. -->
Use release-engineer (subagent) to prepare the verified changes
on ai-team/issue-$1 (verified SHA: $2) for a draft PR.

Before publication:
- Confirm the working tree is clean.
- Confirm HEAD matches the verified SHA.
- Confirm required checks passed and review returned PASS.
- Confirm the intended repository and base branch.
- Check whether this branch already has an open PR.
(scripts/check-delivery.sh does the mechanical part.)

Write the PR body to .git/agent-pr.md in the main checkout:
- Issue reference and problem solved.
- Summary of the final changes.
- Acceptance criteria and verification results.
- Exact verified commit SHA.
- Test commands, exit codes, and relevant evidence.
- Known limitations and instructions for human review.

Keep this delivery metadata outside tracked source files.
Do not create another code commit or merge the PR.
Report any mismatch or missing evidence before publication.
Show me the proposed title, base branch and body, and wait for my go-ahead before pushing or creating the PR.

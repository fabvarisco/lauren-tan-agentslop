<!-- Prompt 8 · Prepare the delivery — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Use release-engineer to prepare the verified changes
on ai-team/demo for a draft PR.

Before publication:
- Confirm the working tree is clean.
- Confirm HEAD matches the verified SHA.
- Confirm required checks passed and review returned PASS.
- Confirm the intended repository and base branch.
- Check whether this branch already has an open PR.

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

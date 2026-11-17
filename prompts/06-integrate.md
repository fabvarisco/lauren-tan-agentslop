<!-- Prompt 6 · Integrate the worker commits — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Use release-engineer to integrate the completed batch
on ai-team/demo.

Confirm all workers started from the recorded baseline.
Inspect their changes for ownership violations,
contract changes, and unexpected files.

Apply their commits in dependency order.
Record which worker commits were integrated.

If integration conflicts, report the affected files to
the Architect. Do not guess which implementation wins.
Abort the conflicted cherry-pick before reassignment.

Keep worker worktrees until their changes are integrated.
Do not push, open a PR, or merge into the default branch.

Return the resulting commit SHA, changed-file summary,
and any remaining blockers.

---
description: "Step 6: integrate the completed worker commits on ai-team/issue-<number> (usage: /team/integrate <issue-number>)."
agent: architect
---
<!-- Source Prompt 6 (Integrate the worker commits). -->
Use release-engineer (subagent) to integrate the completed batch
on ai-team/issue-$1.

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

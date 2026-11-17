---
description: "Step 4: prepare workspace isolation and commit the approved config and contract (usage: /team/isolate <issue-number>)."
agent: architect
---
<!-- Source Prompt 4 (Configure workspace isolation). The source sets `isolation: worktree` on three agents and `worktree.baseRef: "head"`. OpenCode has neither, so isolation here is done with scripts/worktree-new.sh, which always branches from an exact SHA. -->
Prepare workspace isolation for issue $1. Do not launch workers yet.

Check that:
- .worktrees/ is in .gitignore and `worktree.directory` in opencode.jsonc is ".worktrees".
- The agents backend-engineer, frontend-engineer and test-engineer will each run in their own worktree created by scripts/worktree-new.sh and started by scripts/run-worker.sh.

Require every worker to:
- Report its working directory, branch, and starting SHA.
- Initialize dependencies using the documented setup, inside its own worktree.
- Edit only its assigned files.
- Commit completed changes and return the commit SHA.
- Report checks and blockers before handing off.

Keep the integration branch unchanged while the first parallel batch runs, so workers share one starting commit.

Then show me `git status --short` and the proposed commit for the agents, opencode.jsonc, AGENTS.md, docs/work-items and .gitignore. Worktrees start from committed files, so commit only after I approve.

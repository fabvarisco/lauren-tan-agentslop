<!-- Prompt 4 · Configure workspace isolation — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Configure worktree isolation for backend-engineer,
frontend-engineer, and test-engineer.

Preserve their existing tools, models, and instructions.
Set worktree.baseRef to "head" in project settings.
Add .claude/worktrees/ to .gitignore.

Require every worker to:
- Report its working directory, branch, and starting SHA.
- Initialize dependencies using the documented setup.
- Edit only its assigned files.
- Commit completed changes and return the commit SHA.
- Report checks and blockers before handing off.

Keep the integration branch unchanged while the first
parallel batch runs, so workers share one starting commit.

Do not launch workers yet.

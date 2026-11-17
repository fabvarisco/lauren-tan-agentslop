<!-- Prompt 2 · Create the team — verbatim from the source article (https://x.com/0xChaseTM/status/2109980695787454803). Paste into Claude Code. Replace <number>, branch names and paths as noted in README. -->

Create six project agent definitions in .claude/agents/:

architect
backend-engineer
frontend-engineer
test-engineer
code-reviewer
release-engineer

Use valid YAML frontmatter with name, description, tools,
and model: inherit, followed by Markdown instructions.

Responsibilities:
- Architect: define contracts, assign work, coordinate corrections.
- Backend Engineer: implement assigned backend changes.
- Frontend Engineer: implement assigned interface changes.
- Test Engineer: write acceptance tests and verify integrated changes.
- Code Reviewer: inspect the implementation and verification evidence.
- Release Engineer: integrate worker commits and prepare the draft PR.

Give the Architect Agent, Read, Grep, Glob, Write, Edit, and Bash.
Give implementation, test, and release workers
Read, Grep, Glob, Write, Edit, and Bash.
Give the Code Reviewer only Read, Grep, and Glob.

Workers must return changed files, commit SHA, checks performed,
and unresolved blockers. They must stay within their assignment.

Create CLAUDE.md using the preflight findings:
repository map, setup commands, checks, and completion rules.

Keep experimental Agent Teams disabled in project settings.
Preserve other existing settings.

Create the configuration only. Do not launch workers yet.

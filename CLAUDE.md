# CLAUDE.md

Project memory for Claude Code. **Fill the `TODO` sections from the preflight findings** (`prompts/01-preflight.md`), then commit. Do not leave guesses: if you could not observe it, write "unknown".

## What this repo is
TODO: one paragraph. Stack (Node and/or Python), main entry points.

## Repository map
TODO: top-level directories and what lives in each.

## Setup commands
TODO: documented install/setup commands, runtime versions. (Work platform is Ubuntu; no Docker.)

## Checks
TODO: the exact build, lint, type and test commands, and which ones were already failing at the baseline commit (baseline failures: TODO).

## The agent team
Six roles in `.claude/agents/`: `architect` (runs the main session), `backend-engineer`, `frontend-engineer`, `test-engineer`, `code-reviewer`, `release-engineer`. Start with:

```bash
claude --agent architect --model claude-opus-5-5 --effort medium
```

Workflow: `docs/agent-workflow.md`. Contract per issue: `docs/work-items/issue-<number>.md`. Handoff format: `docs/templates/handoff.md`.

## Completion rules
- Work from an approved, committed contract. If requirements are missing or ambiguous, stop and ask.
- One writer per worktree. Workers edit only the files the contract assigns to them and do not change shared contracts.
- Workers commit their changes and return: role, worktree path, branch, starting SHA, commit SHA(s), changed files, checks and exit codes, blockers.
- "Done" means verified: tests and review examine the integrated candidate commit, recorded with its SHA. Mock-only or unit-only results do not prove the full flow.
- Approval belongs to a commit. Any code change starts another verification cycle.
- Never weaken tests to make code pass. Do not proceed to delivery while required checks fail, are blocked, or are unverified.
- At most two repair cycles, then report blockers.
- Deliver a **draft** PR only. A human decides when to merge. Never merge automatically.
- Experimental Agent Teams stay disabled in this project's settings.

# AGENTS.md

Team rules for OpenCode. OpenCode loads this file for every agent in this repository. (OpenCode 2 reads `AGENTS.md` only; it does not fall back to `CLAUDE.md`.) **Fill the `TODO` sections from the preflight findings** (`/team/preflight`, then `/team/agents`) and commit. Do not leave guesses: if you could not observe it, write "unknown".

## What this repo is
TODO: one paragraph. Stack (Node and/or Python), main entry points.

## Repository map
TODO: top-level directories and what lives in each.

## Setup commands
TODO: documented install/setup commands, runtime versions. (Work platform is Ubuntu; no Docker.)

## Checks
TODO: the exact build, lint, type and test commands, and which ones were already failing at the baseline commit (baseline failures: TODO).

## The agent team
Six agents in `.opencode/agents/`:

| Agent | Mode | What it can do (from its `permissions`) |
|---|---|---|
| `architect` | primary (default) | read, glob, grep, edit, shell, ask questions; may launch `release-engineer` and `code-reviewer` as subagents; cannot push or touch PRs |
| `backend-engineer` | all | read, glob, grep, edit, shell; no push, no PRs |
| `frontend-engineer` | all | same as backend |
| `test-engineer` | all | same as backend |
| `code-reviewer` | subagent | **read, glob, grep only** |
| `release-engineer` | all | read, glob, grep, edit, shell; may `git push` and `gh pr create/edit/view/list` |

`gh pr merge` is denied for everyone by a policy in `opencode.jsonc`. Workflow: `docs/agent-workflow.md`. Slash commands for each step: `/team/preflight`, `/team/agents`, `/team/assign <issue>`, `/team/isolate <issue>`, `/team/launch <issue>`, `/team/integrate <issue>`, `/team/verify <issue>`, `/team/deliver <issue> <sha>`, `/team/automate`. Contract per issue: `docs/work-items/issue-<number>.md`. Handoff format: `docs/templates/handoff.md`.

## Isolation: one writer per worktree
OpenCode has no per-agent `isolation: worktree`. Writers are isolated by running each one inside its own git worktree:

- `scripts/worktree-new.sh <branch> <sha>` creates `.worktrees/<branch>` from the recorded starting SHA.
- `scripts/run-worker.sh <agent> <worktree> <prompt-file>` runs `opencode run --agent <agent>` inside it.
- Do **not** start `backend-engineer`, `frontend-engineer` or `test-engineer` through the `subagent` tool: a subagent shares its parent's checkout.
- Worktrees contain only committed files, so commit `.opencode/`, `opencode.jsonc`, `AGENTS.md` and the approved contract before creating them. Install dependencies inside each worktree.

## Completion rules
- Work from an approved, committed contract. If requirements are missing or ambiguous, stop and ask.
- One writer per worktree. Workers edit only the files the contract assigns to them and do not change shared contracts.
- Workers commit their changes and return: role, worktree path, branch, starting SHA, commit SHA(s), changed files, checks and exit codes, blockers.
- "Done" means verified: tests and review examine the integrated candidate commit, recorded with its SHA. Mock-only or unit-only results do not prove the full flow.
- Approval belongs to a commit. Any code change starts another verification cycle.
- Never weaken tests to make code pass. Do not proceed to delivery while required checks fail, are blocked, or are unverified.
- At most two repair cycles, then report blockers.
- Deliver a **draft** PR only. A human decides when to merge. Never merge automatically; never push to the default branch.
- Do not read or edit `.env` files (`.env.example` is fine).

## Optional: authority and proof
`prompts/authority-and-proof.md` is a structured prompt that binds a request to its authority, evidence and stop conditions. Use it when a run needs explicit permissions written down. It does not replace the permission rules in `opencode.jsonc`.

## Environment
- Node and Python. No Docker. Work machine is Ubuntu. The author edits with Zed, Neovim and herdr, so keep the repo editor-agnostic (no editor config committed).

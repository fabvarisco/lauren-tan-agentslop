# AGENTS.md

Project instructions for every agent in this repository (Cursor, Cursor cloud agents, and any tool that reads `AGENTS.md`).

## Team model

One request becomes one issue, one branch, one verified draft PR. A human merges.

| Role | Job | May write code? | May merge? |
|---|---|---|---|
| Chief | Receives the request, tracks owner, run, PR links and blockers. In this setup Chief is Grok Bot. | No | No |
| Lead | Reads the code, writes the plan with acceptance criteria, dependencies and checks per task. | No | No |
| Builder | Manages implementation. The Cursor cloud agent does the coding on one separate branch. | Yes, one branch | No |
| Reviewer | Independently checks the exact PR head commit against the original requirements. | No | No |
| Human | Approves scope changes and decides the merge. | - | Yes |

Cursor-side definitions of Lead, Builder and Reviewer are in `.cursor/agents/`. The original role cards are in `docs/roles.md`.

## Rules that always apply

1. **Verify before you hand over.** A typecheck can pass while login fails. Use the project's `verify-*` skill in `.cursor/skills/` to run the real app. If the project has none, run `/create-verification-skill` first (see `docs/pstack-setup.md`).
2. **One writer per branch.** Lead and Reviewer read; they do not change the implementation branch. Separate tasks get separate branches and separate environments.
3. **Evidence is tied to a commit SHA.** Commands, exit codes, logs and screenshots are recorded together with the SHA they ran against.
4. **A verdict belongs to a commit.** A new commit after `PASS` invalidates it. Send the new SHA back to Reviewer.
5. **Three verdicts only:** `PASS` (all required checks passed), `FAIL` (confirmed requirement failure or regression), `BLOCKED` (a required check could not run, or evidence is missing).
6. **Do not weaken checks.** No deleting assertions, no arbitrary sleeps, no skipped tests to get green.
7. **Scope is fixed by the issue.** Application changes outside the issue's scope need human approval. If a new test exposes an app bug, keep the reproduction and ask.
8. **Draft PRs only. Never merge. Never push to the default branch.**
9. **At most two correction rounds**, then stop and report the blocker.
10. **Every handoff carries:** issue URL, current owner, acceptance criteria, branch and commit, run or PR links, verification results, blockers. Template: `docs/templates/handoff.md`.

## Using pstack

pstack (Lauren Tan) is installed as a Cursor plugin, not copied into this repo. Typical entry points:

- `/poteto-mode <goal and how to check it>`: routes the task to the right playbook.
- `/architect`, `/arena`, `/swarm`, `/interrogate`: design and review skills. See `docs/pstack-skill-map.md`.
- `/create-verification-skill` and `/maintain-verification-skill`: create and maintain the project's `verify-*` skill.
- `/correct`: turn a repeated mistake into a structural fix. Keep the table below up to date.

## Rule table (kept by `/correct`)

Each rule is paired with what enforces it. Strongest enforcement first: architecture, then types, then lint or CI, then a test, then docs. Add a row when a correction repeats; drop a row once the mistake cannot happen.

| Rule | Enforced by |
|---|---|
| Draft PRs only, no merge | Docs only (this file), plus human merge approval. Candidate for a branch-protection ruleset. |
| Reviewed SHA must equal PR head before merge | `scripts/check-reviewed-sha.sh` (run by the human or Chief) |
| Verification files live in `.cursor/skills/verify-<app>/` | Convention; `/maintain-verification-skill` audits it |
| No Docker or editor-specific config in the repo | Docs only |

## Environment notes

- Languages: Node and Python. No Docker. Work machine is Ubuntu. The author edits with Zed, Neovim and herdr, so keep the repo editor-agnostic.
- Use the package manager the repo's lockfile names. Do not switch tools.

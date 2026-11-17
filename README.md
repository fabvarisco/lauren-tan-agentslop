# byanca-stuff

**Branch `claude-agent-team`: a Claude Code-only multi-agent development team, built from the course in the source post.**

Source: [Opus 5.5 + GitHub: Build Your Own Multi-Agent Development Team (Full Course)](https://x.com/0xChaseTM/status/2109980695787454803) by [@0xChaseTM](https://x.com/0xChaseTM). The post does not mention Lauren Tan or pstack, and this branch does not use them. (The Cursor / pstack version is on branch `cursor-pstack`.)

## What this is

One GitHub issue becomes coordinated assignments, parallel implementation in isolated Git worktrees, automated tests, independent review, and a **draft PR** with verification evidence attached. A human decides when to merge.

Six roles. The Architect runs the main Claude Code session; the other five are project subagents in `.claude/agents/`:

| Role | File | Tools (as specified in the post) | Worktree |
|---|---|---|---|
| Architect | `architect.md` | Agent, Read, Grep, Glob, Write, Edit, Bash | main session |
| Backend Engineer | `backend-engineer.md` | Read, Grep, Glob, Write, Edit, Bash | `isolation: worktree` |
| Frontend Engineer | `frontend-engineer.md` | Read, Grep, Glob, Write, Edit, Bash | `isolation: worktree` |
| Test Engineer | `test-engineer.md` | Read, Grep, Glob, Write, Edit, Bash | `isolation: worktree` |
| Code Reviewer | `code-reviewer.md` | Read, Grep, Glob (read-only) | no |
| Release Engineer | `release-engineer.md` | Read, Grep, Glob, Write, Edit, Bash | no |

All definitions use `model: inherit`. The handoffs revolve around one contract: requirements, file ownership, expected outputs, evidence of completion (`docs/work-items/issue-<number>.md`).

The seven steps of the course map to the files like this:

1. **Setup**: `scripts/preflight.sh`, `prompts/01-preflight.md` (baseline: repo you control, known commit, checks that already run).
2. **Team**: `prompts/02-create-team.md`, `.claude/agents/`, `CLAUDE.md`, then `prompts/03-define-assignment.md` for the contract.
3. **Isolation**: `isolation: worktree` on the three workers, `worktree.baseRef: "head"` in `.claude/settings.json`, `.claude/worktrees/` in `.gitignore` (`prompts/04-configure-isolation.md`).
4. **Build**: `prompts/05-launch-batch.md`, `prompts/06-integrate.md`, handoff format in `docs/templates/handoff.md`.
5. **Verify**: `scripts/record-sha.sh`, `prompts/07-verify-review-repair.md`.
6. **Deliver**: `prompts/08-prepare-delivery.md`, `scripts/check-delivery.sh`, `scripts/publish-draft-pr.sh`.
7. **Automate**: `docs/agent-workflow.md` (`prompts/09-package-workflow.md`), `.github/workflows/ai-team.yml`.

## Quick start (Ubuntu)

```bash
# tools (the post gives macOS/Homebrew commands; on Ubuntu install git and gh with apt or GitHub's instructions)
curl -fsSL https://claude.ai/install.sh | bash        # this line is from the post
gh auth login --hostname github.com --git-protocol https --web

scripts/install-into.sh /path/to/your/repo             # or use this repo as your project
cd /path/to/your/repo
scripts/preflight.sh
claude --model claude-opus-5-5 --effort medium         # run prompts/01-preflight.md, fill CLAUDE.md
# commit config + approved contract BEFORE creating worker worktrees
claude --agent architect --model claude-opus-5-5 --effort medium   # prompt 3, 5, 6, 7, 8
```

The prompts in `prompts/` are the post's prompts, verbatim except that a leading `#` that its code block rendering added to some of them was dropped. Replace `<number>`, `ai-team/demo`, `main` and `123` with your values.

## Taken directly from the source

- The six roles, their tool lists, `model: inherit`, valid-YAML-frontmatter requirement, and the one-line responsibilities.
- The Code Reviewer definition (`tools: Read, Grep, Glob`, "Return PASS or CHANGES_REQUESTED, identifying the reviewed SHA"), which the post shows in full.
- `isolation: worktree` on backend, frontend and test engineers; `worktree.baseRef: "head"`; `.claude/worktrees/` in `.gitignore`.
- `claude --agent architect --model claude-opus-5-5 --effort medium`.
- Contract file `docs/work-items/issue-<number>.md` with: acceptance criteria, shared API or data contracts, file ownership per worker, task dependencies, required checks and handoff evidence.
- The worker handoff fields (`docs/templates/handoff.md`).
- Prompts 1 to 9, including the delivery flow (`.git/agent-pr.md`, `git push --set-upstream`, `gh pr create --draft --base main --head ai-team/demo --body-file .git/agent-pr.md`, `gh pr view ... --json url,isDraft,baseRefName,headRefName,headRefOid`).
- `.github/workflows/ai-team.yml` as published (manual `workflow_dispatch` with an `issue` input, `claude-code-action@v1`, `--max-turns 80`, `--max-budget-usd 10`, 30-minute timeout).
- Operating limits table, "signals that are not proof" table, and the rules: verify against the integrated commit, approval belongs to a commit, never weaken tests, at most two repair cycles, draft PR only, a human merges.
- "Keep experimental Agent Teams disabled in project settings" and "Create CLAUDE.md using the preflight findings".

## Adapted by me (not in the source)

- **Agent bodies.** The post says what each role does and shows only the reviewer's body. The other five bodies are written from the post's prompts (Prompts 3 to 8) and the role responsibilities.
- `CLAUDE.md` is a template with `TODO` sections to fill from your own preflight; the post says what it should contain (repository map, setup commands, checks, completion rules) but shows no file.
- `docs/agent-workflow.md`: the post gives Prompt 9 (the instruction that generates this file), not the file. This is my writing of it, following that prompt.
- `docs/work-items/issue-TEMPLATE.md`, `docs/templates/checkpoint.md`.
- `scripts/`: `preflight.sh`, `record-sha.sh`, `check-delivery.sh`, `publish-draft-pr.sh` (dry run unless `--yes`) and `install-into.sh` automate checks the post describes in prose.
- Ubuntu notes (the post's install commands target macOS with Homebrew). Node and Python only; no Docker.
- `docs/driving-with-grok-bot.md`: optional note; the post does not involve Grok Bot.

## What the source is vague or silent on

- **How to disable Agent Teams.** It says to keep them disabled but gives no setting. This branch simply does not enable them (no `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS`), which is Claude Code's default as far as I could tell.
- **Slash commands and hooks.** The post uses none of its own. The only slash command it mentions is the built-in `/install-github-app`. So there is no `.claude/commands/` and no hooks here.
- **Where checkpoint metadata lives.** It requires remote, separate-from-code checkpoints but names no location. `docs/agent-workflow.md` leaves a `TODO` for you to choose.
- The post says Opus 5.5 solved more terminal tasks than Opus 5 (per a GitHub report it cites); I did not check this. Model ids such as `claude-opus-5-5` are used as written.
- Images and some tables in the post were not read as text. The text and every code block were.

## Checked against current docs

- Subagent frontmatter (`name`, `description`, `tools`, `model: inherit`, `isolation: worktree`): Claude Code docs, "Create custom subagents".
- `worktree.baseRef` accepts `"head"` (branch from local HEAD) or the default (remote default branch): Claude Code settings reference.
- `concurrency.queue: max` is valid GitHub Actions syntax (cannot be combined with `cancel-in-progress: true`; the workflow uses `false`).
- `--max-turns` and `--max-budget-usd` apply in print mode and are forwarded through `claude_args`.

I could not run Claude Code itself in the environment where this was built, so the team has not been exercised end to end.

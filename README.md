# byanca-stuff

**Branch `opencode-agent-team`: the multi-agent development team from the Claude Code course, rebuilt as native [OpenCode](https://opencode.ai) files.**

This is **OpenCode 2 only** (`@opencode/cli`, tested on v2.3.0). OpenCode 1 refuses to load it with a clear error, because the permission format changed in V2. Official docs: https://opencode.ai/docs/ . The facts used are listed in `docs/opencode-notes.md`.

## Sources

1. **Team structure and flow:** [Opus 5.5 + GitHub: Build Your Own Multi-Agent Development Team (Full Course)](https://x.com/0xChaseTM/status/2109980695787454803) by @0xChaseTM. One GitHub issue becomes a contract, parallel work in isolated worktrees, SHA-tied verification, independent review and a draft PR. This tree is a conversion of my `claude-agent-team` branch, which follows that post.
2. **Authority and proof prompt:** [@0xChonsy's post](https://x.com/0xChonsy/status/2122470816591892682), reproduced verbatim in `prompts/authority-and-proof.md`. The post says the method comes from "SpaceXAI engineer Lauren Tan". **That attribution is the poster's claim**; I could not confirm it (the `cursor/plugins` pstack repo does not contain this prompt).

## What this is

Six OpenCode agents in `.opencode/agents/`:

| Agent | Mode | Permissions (what it may do) |
|---|---|---|
| `architect` | primary, default | read, glob, grep, edit, shell, questions; may start `release-engineer` and `code-reviewer` as subagents; cannot push or use `gh pr` |
| `backend-engineer`, `frontend-engineer`, `test-engineer` | all | read, glob, grep, edit, shell; no push, no `gh pr` |
| `code-reviewer` | subagent | **read, glob, grep only** (everything else denied) |
| `release-engineer` | all | read, glob, grep, edit, shell; may `git push` and `gh pr create/edit/view/list`; `gh pr merge` denied |

The post gives the roles a `tools:` list. OpenCode has no `tools:` field in V2, so each list became ordered `permissions` rules: `* * deny` first, then an allow per tool, then `.env` guards. The agents do not set `model`, so they use whatever model you select (`/connect`, then pick a model). Subagents inherit the parent's model.

Slash commands in `.opencode/commands/team/` are the post's nine prompts (see below). `AGENTS.md` carries the team rules. `opencode.jsonc` sets `default_agent: architect`, an `external_directory` ask rule, hard-deny policies for `gh pr merge`, force pushes and pushes to `main`/`master`, and `worktree.directory`.

## Install

```bash
# 1. OpenCode 2 (V1 packages like `opencode-ai` will not work with this tree)
npm install -g @opencode/cli        # or: curl -fsSL https://opencode.ai/v2/install | bash
opencode                            # then /connect to add a provider

# 2. Copy the team into your repo (keeps existing files; AGENTS.md / opencode.jsonc go beside yours as *.team)
scripts/install-into.sh /path/to/your/repo

# 3. In your repo
cd /path/to/your/repo
scripts/validate.sh                 # loads the agents with `opencode debug agents`, checks the permission rules
opencode                            # starts in the architect agent
```

Then run `/team/preflight`, `/team/agents`, and so on through `/team/automate`. `gh` must be installed and authenticated for the delivery steps.

## The nine prompts as commands

| Source prompt | Command | Note |
|---|---|---|
| 1 Repository preflight | `/team/preflight` | text unchanged |
| 2 Create the team | `/team/agents` | the agents already exist here, so it validates them and fills in `AGENTS.md` |
| 3 Define the first assignment | `/team/assign <issue>` | issue number is an argument instead of "ask me" |
| 4 Configure workspace isolation | `/team/isolate <issue>` | rewritten for scripts, see below |
| 5 Launch the implementation batch | `/team/launch <issue>` | starts workers with `scripts/run-worker.sh` |
| 6 Integrate the worker commits | `/team/integrate <issue>` | text unchanged except branch naming |
| 7 Test, review, and repair | `/team/verify <issue>` | verification runs in a detached worktree at the candidate SHA |
| 8 Prepare the delivery | `/team/deliver <issue> <sha>` | stops for your go-ahead before pushing |
| 9 Package the workflow | `/team/automate` | writes `docs/agent-workflow.md`; no CI workflow, see below |

## Isolation: scripts, not `isolation: worktree`

The post sets `isolation: worktree` on three agents and `worktree.baseRef: "head"`. **OpenCode has no equivalent per-agent setting**, and a subagent runs in its parent's checkout. So isolation is done with the repo's scripts:

- `scripts/worktree-new.sh <branch> <sha> [--detach]` creates `.worktrees/<branch>` from an exact SHA.
- `scripts/run-worker.sh <agent> <worktree> <prompt-file>` runs `opencode run --standalone --agent <agent>` with the worktree as its working directory.
- `scripts/worktree-remove.sh` removes a worktree only when it has no uncommitted changes.

OpenCode 2 does have its own worktree tools (`worktree_create`, ...), a `worktree.directory` setting and `opencode run --worktree`, but the docs do not say which commit a new worktree starts from, and the post's flow needs every worker to start from one recorded SHA. I therefore used git directly. Worktrees contain only committed files, so commit `.opencode/` and the contract first.

## Taken directly from the sources

- The six roles and what each does; the Code Reviewer's text ("Return PASS or CHANGES_REQUESTED, identifying the reviewed SHA"); the Reviewer being read-only.
- The contract file `docs/work-items/issue-<number>.md` with acceptance criteria, shared contracts, file ownership, dependencies and checks; the handoff fields (`docs/templates/handoff.md`).
- The flow and nine prompts (see table), the SHA-tied verification, "approval belongs to a commit", at most two repair cycles, `.git/agent-pr.md`, `gh pr create --draft`, the `gh pr view` check of `isDraft` and `headRefOid`, and "a human merges".
- The "signals that are not proof" table and the first-run advice.
- `prompts/authority-and-proof.md`: verbatim from the post's `note_tweet` text, split only to put the credit and a short note above it.

## Adapted by me

- Everything OpenCode-native: file locations, frontmatter, the `permissions` rules (the post's `tools:` lists mapped to them), `opencode.jsonc`, and policies hard-denying `gh pr merge` and pushes to `main`/`master`.
- The nine prompts as commands, with the changes in the table above.
- `AGENTS.md` replaces the post's `CLAUDE.md` (OpenCode 2 does not read `CLAUDE.md`).
- Workers run through `scripts/run-worker.sh` instead of Claude Code's subagent isolation.
- Agent bodies for five roles (the post shows only the reviewer's), and `docs/agent-workflow.md`, written from the prompts.
- `scripts/validate.sh`, `preflight.sh`, `record-sha.sh`, `check-delivery.sh`, `publish-draft-pr.sh` (dry run unless `--yes`), `install-into.sh`.
- Ubuntu, Node/Python, no Docker.

## Not carried over

- **The GitHub Actions workflow** (`claude-code-action`, 30-minute timeout, 80 turns, $10 budget). I did not find a verified OpenCode equivalent, so I did not ship an untested one. `steps:` can cap an agent's turns.
- The post's model choice (Opus 5.5): no `model` is set. Add `"model": "<provider>/<model>"` to `opencode.jsonc`.

## What I could and could not verify

Verified on OpenCode v2.3.0: `opencode debug agents` and `opencode debug config` load all six agents without warnings; `scripts/validate.sh` checks their effective permission lists (my implementation of the documented "last match wins" rule, not OpenCode's own evaluator) and the policy; OpenCode 1.19.6 rejects the config. Scripts pass `bash -n` and were run in scratch repos (`run-worker.sh` against a stub `opencode`).

**Not verified** (no model credentials on the build machine, so no agent was run): that a worker started with `opencode run --agent <name>` behaves as its permissions say at run time; that the `/team/*` commands appear in the TUI (the debug CLI does not list commands); that `--standalone` runs in the worktree's directory as I expect; that policy patterns like `shell:git push * main` match real push commands; the Grok Bot flow in `docs/driving-with-grok-bot.md`; the post's claims about Opus 5.5.

## Grok Bot

Optional and short: Grok Bot can check the install (`scripts/validate.sh`), confirm an approved contract exists, start the Architect for you with your go-ahead, and report the draft PR link, verified SHA and reviewer verdict. It never merges and never pushes. See `docs/driving-with-grok-bot.md`.

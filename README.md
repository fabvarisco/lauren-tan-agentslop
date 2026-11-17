# byanca-stuff — agent team (Cursor + Grok Bot)

Example **agent team** setup for Hitsu: **Byanca (Grok Bot)** coordinates and **Cursor** (local or cloud agents) writes, tests and reviews code — from the issue all the way to a **draft PR with evidence**. A human does the merge.

> This is a **template**: no application code. Copy it into the target repo with `scripts/install-into.sh /path/to/repo` (it doesn't overwrite anything that already exists). Cloud agents only see what is **committed** to the repo.

## 1. The method (what the sources say)

Sources:
1. [@0xChaseTM — "Opus 5.5 + GitHub: Build Your Own Multi-Agent Development Team"](https://x.com/0xChaseTM/status/2109980695787454803) (X Article, Claude Code).
2. [@0xChonsy — "How to build an agent team in Grok Bot with Opus 5.5 + GitHub (Lauren Tan's Method)"](https://x.com/0xChonsy/status/2115445646169694321) (article: `x.com/i/article/2114725694865395712`).
3. Context on Lauren Tan: [pstack](https://github.com/backnotprop/pstack) (her open source Cursor plugin; `/add-plugin pstack`, `/setup-pstack`, `/poteto-mode`), [her LinkedIn post](https://www.linkedin.com/posts/laurenelizabethtan_cursor-pstack-the-skills-behind-10000-activity-7465439429042737152-ADbv), [the PR that added the plugin to the Cursor marketplace](https://github.com/cursor/plugins/pull/73), [Flavio Copes' deep dive](https://flaviocopes.com/pstack/).

Shared ideas (what this repo reuses):
- **Roles with explicit responsibilities** and **a contract** at the center of every handoff (requirements, file ownership, expected outputs, evidence).
- **Isolation**: one writer per branch; worktrees (source 1) or cloud agent VMs (source 2).
- **Self-proving verification**: the agent runs the app, tests the feature and keeps the evidence; the instructions live in the repo (`verify-*` skill; source 2, via pstack's `create-verification-skill`).
- **Approval belongs to a commit**: code changed → verify and review again.
- **Draft PR** with the evidence attached; a human decides the merge.
- **Automate only after** one issue has gone through the full cycle manually; start with a small issue and measure.

Differences between the sources: source 1 uses 6 subagents in **Claude Code** (architect, backend, frontend, test, reviewer, release) and a GitHub Action; source 2 uses 4 **Grok Bot bots** (Chief, Lead, Builder, Reviewer) with **Cursor cloud agents** as executors. This template combines both. The "2,500 PRs in one month" claim comes from the author of source 2, talking about Lauren; I haven't verified that number.

## 2. Roles

| Role | Where it lives | What it does |
|---|---|---|
| **Chief** = Byanca | Grok Bot | Talks to Hitsu, receives the request, routes it, keeps links (issue/run/PR), escalates decisions, runs routines |
| **Lead / Architect** | Grok Bot (Lead) + `.cursor/agents/architect.md` | Reads the issue and the code, writes the **contract**, defines ownership and dependencies, delegates, coordinates fixes |
| **Worker(s)** (Builder) | Cursor cloud agents / `implementer` / `test-engineer` | Implement their task (and acceptance tests) on their own branch/worktree and commit |
| **Reviewer / Verifier** | `test-engineer` (runs) + `code-reviewer` (reads) | Verify the **exact SHA**; `PASS` / `FAIL` / `BLOCKED` |
| **Release engineer** | `.cursor/agents/release-engineer.md` | Integrates commits, writes the PR body, opens a **draft PR**, never merges |
| **Hitsu** | human | Approves the contract, approves scope changes, decides the merge |

The role prompts for the Grok Bot side are in [`docs/grok-bot-roles.md`](docs/grok-bot-roles.md). Minimal setup: only Byanca as Chief, with Lead/Builder/Reviewer as separate Cursor agents — what matters is that the **Reviewer is not the one who implemented**.

## 3. Flow

```mermaid
flowchart TD
    H([Hitsu]) -->|issue / request| C[Byanca · Chief<br/>Grok Bot]
    C -->|launches cloud agent| PF[Preflight: baseline<br/>setup + checks, no code changes]
    PF --> L[Lead / architect<br/>contract docs/work-items/issue-n.md]
    L -->|contract| H2{Hitsu approves?}
    H2 -- no --> L
    H2 -- yes --> W
    subgraph W [Isolated workers — 1 writer per branch]
        direction LR
        W1[implementer A<br/>branch/worktree/VM]
        W2[implementer B]
        W3[test-engineer<br/>acceptance tests]
    end
    W -->|commits + handoff| I[release-engineer<br/>integrates into ai-team/issue-n]
    I -->|candidate SHA| V[test-engineer verifies]
    V --> R[code-reviewer<br/>PASS / FAIL / BLOCKED on the same SHA]
    R -- FAIL/BLOCKED<br/>max. 2 cycles --> L
    R -- PASS --> D[release-engineer<br/>draft PR + evidence]
    D --> C
    C -->|issue, PR, SHA, verdict| H
    H -->|decides| M([Human merge])
```

Step by step (each step has a ready-made prompt in [`prompts/`](prompts/README.md)):
1. **Preflight** — repo baseline (setup + checks); existing failures become the baseline, not regressions.
2. **Contract** — `docs/work-items/issue-<n>.md` approved by you; commit config + contract before creating worktrees.
3. **Workers** — only independent work runs in parallel; each one checks the starting SHA, edits only its own files and **commits**.
4. **Integration** — release-engineer applies commits in dependency order; conflicts go back to the architect.
5. **Verification + review** — on the exact candidate SHA, clean checkout; a new commit invalidates the verdict.
6. **Draft PR** — body with evidence; check `isDraft` and `headRefOid`; GitHub CI reported separately.
7. **Human** reviews and decides the merge.

## 4. How Grok Bot and Cursor fit together

| | Grok Bot (Byanca) | Cursor |
|---|---|---|
| Role | coordination, talking to you, role memory, routines, tracking issues/PRs/runs | writing, testing and reviewing code |
| Isolation | the bots share **one** computer on the account | cloud agents run on **separate VMs**; locally, worktrees |
| Model | chosen by Grok Bot (can't be forced) | chosen in the agent/subagent (`model: inherit` here) |
| Config in the repo | — | `AGENTS.md`, `.cursor/rules`, `.cursor/agents`, `.cursor/skills` |

Two ways to run it:
- **A) Grok Bot + cloud agents (recommended):** Byanca launches the cloud agents (one per task, each with its own VM + branch), collects PRs/results and lets you know. Prompts in `prompts/grok-bot/`.
- **B) Local Cursor only:** the main agent uses the subagents in `.cursor/agents/` and worktrees (`scripts/worktree-setup.sh`). Prompts in `prompts/cursor/`.
- **Claude Code / opencode / Codex:** Cursor reads `.claude/agents/` for compatibility; `scripts/sync-claude-agents.sh` generates that folder from `.cursor/agents/` (single source of truth) and adds `tools` and `isolation: worktree`. Run `claude --agent architect` for the source 1 mode.

Optional: install **pstack** in Cursor (`/add-plugin pstack`, `/setup-pstack`) and ask for `/poteto-mode <goal> <how to verify>` inside the cloud agents; use the `create-verification-skill` workflow to turn `.cursor/skills/verify-project/` (template) into a real project skill. When the Reviewer gets something wrong or is corrected, it's worth turning the correction into a permanent check (type, lint, test) — the `/correct` idea mentioned in source 2.

## 5. Guardrails

| Guardrail | Value | Source |
|---|---|---|
| Fix cycles | **max. 2**, then report the blocker | 1 and 2 |
| Merge | **never automatic**; human only; PR always **draft** | 1 and 2 |
| Approved contract | mandatory; without it, stop | 1 |
| Writers per branch | **1** | 2 |
| Parallelism | independent tasks only | 1 and 2 |
| Scope/application outside the contract | human approval | 2 |
| Weakening asserts / arbitrary `sleep` | forbidden | 2 |
| Verdict | `PASS` / `FAIL` / `BLOCKED`; missing evidence = `BLOCKED`; a new commit invalidates it | 2 |
| Job timeout (CI) | 30 min | 1 (`ai-team.yml` example) |
| Max turns | 80 | 1 (`--max-turns 80`) |
| Budget per run | US$ 10 (`--max-budget-usd 10`); may overshoot and differ from the bill | 1 |
| Concurrency (CI) | 1 run at a time, queued, no cancellation | 1 |
| Intake routine | weekdays 9am, **1 issue per run**, `agent-ready` label only, skips issues already in progress | 2 |
| Claude experimental teams | off | 1 |
| Resuming | re-running must not duplicate a PR; inspect existing branches/checkpoints/PRs | 1 |

For day-to-day use I suggest (my decision, not the sources'): start with **one small issue**, measure time, cost, fix cycles and how many times you had to step in, and only then increase parallelism.

## 6. How to use (summary)

```bash
# 1) install into the target repo
scripts/install-into.sh ~/code/my-project
cd ~/code/my-project

# 2) generate the .claude/agents folder (if you change .cursor/agents)
scripts/sync-claude-agents.sh

# 3) follow the prompts: preflight → contract → (commit) → workers → integrate → verify → draft PR
```
Then paste `prompts/grok-bot/01-kickoff.md` into Byanca's chat (or `prompts/cursor/00-preflight.md` into Cursor).
GitHub Actions automation (source 1) and a per-PR verification job (source 2) are left for **after** one issue completes the cycle; they're intentionally not included here.

## 7. Structure

```
AGENTS.md                      conventions for any agent
.cursor/rules/*.mdc            workflow (always), verification, Nix/Node/Python stack
.cursor/agents/*.md            architect, implementer, test-engineer, code-reviewer, release-engineer
.cursor/skills/verify-project/ verification skill template
.claude/agents/*.md            generated by scripts/sync-claude-agents.sh
.claude/settings.json          worktree.baseRef = head
docs/work-items/TEMPLATE.md    contract
docs/templates/                handoff.md, pr-body.md
docs/grok-bot-roles.md         role prompts: Chief, Lead, Builder, Reviewer
prompts/grok-bot/, prompts/cursor/
scripts/                       worktree-setup/clean, record-sha, sync-claude-agents, install-into
```

# Optional: driving this setup with Grok Bot

The source article is written for Grok Bot. Its architecture, as the article's component table states:

| Component | Job |
|---|---|
| Grok Bot | Receives requests and coordinates work |
| Cursor cloud agents | Run the code and prepare changes in separate environments |
| GitHub | Holds issues, branches, pull requests and CI results |

Grok Bot's bots share one account-level computer. Cursor cloud agents run in separate VMs, which is what lets several agents build and test at once.

## What the article does

- Four bots: **Chief** (point of contact), **Lead**, **Builder**, **Reviewer**, grouped in one chat called "Engineering". Each bot gets its role card (`docs/roles.md`) and is asked to remember it.
- Connect GitHub in **two** places: Grok Bot's connected apps, and Cursor Cloud Agents (which also needs the repository and the guided environment setup).
- Add the pstack plugin to Chief ("Add to Grok Bot"), and ask Chief to confirm the verification workflow is available.
- Chief passes the workflow instructions to a Cursor cloud agent and collects results. Verification runs in the cloud agent's checkout of the app.
- A routine (`prompts/04-intake-routine.yaml`) picks the oldest `agent-ready` issue on weekdays at 09:00 and processes at most one per run.

## Adapted here (single assistant)

You may have only one Grok Bot assistant. Use it as **Chief** and let Lead, Builder and Reviewer be Cursor roles instead (`.cursor/agents/lead.md`, `builder.md`, `reviewer.md`, or separate cloud agents). The part that matters is the article's: the **Reviewer must be independent of whoever implemented the change**. Run the Reviewer as its own agent that only receives the requirements, the PR with its exact head SHA, and Builder's evidence.

Suggested loop for Chief:

1. Receive the request. Create or confirm the GitHub issue (confirm the repository first).
2. Send `prompts/02-first-task.yaml` (filled in) to start Lead's planning. Show the human the plan.
3. Launch one Cursor cloud agent for Builder on a separate branch. Pass the acceptance criteria and `.cursor/skills/verify-<app>/SKILL.md`.
4. When Builder reports the draft PR and head SHA, launch an independent Reviewer run on that exact SHA.
5. Return issue link, PR link and Reviewer's verdict to the human. Do not merge.
6. Before the human merges: `scripts/check-reviewed-sha.sh <reviewed-sha> <pr-number>`.

Operating limits worth setting when Chief launches runs unattended (these come from the other article, https://x.com/0xChaseTM/status/2109980695787454803, and are **not** in the pstack article): 30-minute timeout, two repair cycles, one active workflow. The pstack article's own limits are two correction rounds and "at most one new issue per run".

## Tell Chief about drift

The article's "If the run stalls" list: if two runs touch the same work, identify the owner and stop the duplicate. If the reviewer cannot run a required check, keep the verdict at `BLOCKED`. If a new commit appears after `PASS`, send that SHA back to Reviewer and check the latest CI before approving a merge. See `docs/measurements-and-stalls.md`.

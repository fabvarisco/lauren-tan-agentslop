# Optional: driving this setup with Grok Bot

Neither source post involves Grok Bot; this note is my adaptation. The Architect's contract needs your approval, so Grok Bot's job is the parts around the interactive session:

1. **Check the install.** On the machine that will run the team: `scripts/validate.sh` and `scripts/preflight.sh`. Report failures; do not install tools or change credentials without asking.
2. **Intake.** Confirm the repository, the issue number, and that `docs/work-items/issue-<number>.md` exists and is approved. If not, say so; do not invent a contract. If you want explicit permissions written down, fill in `prompts/authority-and-proof.md` for the issue first.
3. **Run.** With your go-ahead, either open `opencode` for you in the project, or start the Architect non-interactively: `opencode run --standalone --agent architect "Follow docs/agent-workflow.md for issue 12. Stop at the contract approval step."`. `opencode run` accepts `--agent`, `--model`, `--auto`, `--worktree` and `--title` (checked with `opencode run --help` on v2.3.0). I did not verify that a `/team/...` slash command can be passed through `opencode run`, so use plain-text prompts there.
4. **Report back.** Return the draft PR link, the verified SHA and the reviewer verdict (PASS or CHANGES_REQUESTED). Run `scripts/check-delivery.sh <branch> <sha> --pr <n>` before saying it is ready.
5. **Stop.** Grok Bot never merges and never pushes. Ask before any run that spends money.

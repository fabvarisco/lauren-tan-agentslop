# Optional: driving this setup with Grok Bot

The source article does not involve Grok Bot; it is a Claude Code course. This note is my adaptation, for the case where Grok Bot (the assistant) is asked to start a run for you.

Claude Code's architect session is interactive and its contract needs your approval, so Grok Bot's job is limited to the parts around it:

1. **Intake.** Confirm the repository, the issue number and that `docs/work-items/issue-<number>.md` exists and is approved. If not, say so; do not invent a contract.
2. **Unattended run.** If `.github/workflows/ai-team.yml` and the `ANTHROPIC_API_KEY` secret are set up, Grok Bot may trigger it for an issue with an approved contract (`workflow_dispatch`, input `issue`). The workflow itself enforces the limits: 30 minutes, 80 turns, $10, one active run.
3. **Report back.** Return the run link, the draft PR link, the verified SHA, and the review verdict (PASS or CHANGES_REQUESTED). Check `scripts/check-delivery.sh <branch> <verified-sha> --pr <n>` before telling you it is ready: `isDraft` must be true and `headRefOid` must equal the verified SHA.
4. **Stop.** Grok Bot never merges. You decide.

Grok Bot should ask before triggering any run that costs money.

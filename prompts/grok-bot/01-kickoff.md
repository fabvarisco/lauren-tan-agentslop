Byanca, I want to run the agent team on an issue.

Repository: `<owner/repo>` (GitHub connected). Issue: `#<n>` (<url>).
Base branch: `<main>`.

Do the following, in this order:
1. Confirm the repository and the base branch. If something doesn't match, stop and ask me.
2. Launch a **Cursor cloud agent** (read-only, no commit/push/PR) for the **preflight**: read README/manifests/tests, run setup and baseline checks, and report branch, SHA, stack, commands with exit codes and missing prerequisites. No Docker; use Nix if the project does. If you can't launch the cloud agent, report the blocker.
3. With the baseline in hand, ask the `architect` agent (see `.cursor/agents/architect.md`) to create `docs/work-items/issue-<n>.md` from the template: acceptance criteria, contracts, file ownership, dependencies and checks.
4. **Show me the contract and wait for my approval.** Don't launch workers before that.

Limits: don't merge, don't touch the default branch, max. 2 fix cycles, scope changes only with my approval.
Report format: current state, owner, evidence (links/SHA), next action.

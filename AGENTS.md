# AGENTS.md — agent team conventions

Applies to any agent (Cursor, Claude Code, Codex, opencode) working in this repo.
Workflow details: `README.md`. Cursor rules: `.cursor/rules/`.

## Golden rules
1. **Contract first.** Only implement what is in a human-approved `docs/work-items/issue-<n>.md`. No contract, or an ambiguous requirement: stop and ask.
2. **One writer per branch.** Each worker has its own branch and worktree/VM and only edits the files the contract assigns to it.
3. **Nothing is "done" without evidence.** Commands, exit codes and relevant output. A known failure = baseline, not a regression.
4. **Approval belongs to a commit.** Code changed after the PASS → verify and review again.
5. **At most 2 fix cycles.** After that, stop and report the blocker.
6. **Never merge, push to the default branch, or force-push.** PRs are always *draft*; the human decides the merge.
7. **Don't weaken tests** (no deleting asserts, no arbitrary `sleep`) to make something pass.
8. **New scope needs human approval.** If you found a bug outside the contract, document it and hand it back.

## Stack (Hitsu)
- Node and Python. Ubuntu (work), Fedora/NixOS with Nix at home. **No Docker.**
- If there is a `flake.nix` / `devenv.nix`, run everything inside `nix develop` / `devenv shell`.
- Use the package manager the lockfile indicates (`pnpm-lock.yaml` → pnpm, `package-lock.json` → npm, `uv.lock` → uv, etc.). Don't switch.
- Setup/build/test commands come from the target project's README — record them in its `AGENTS.md` after the preflight.

## Handoff
Every handoff between roles uses `docs/templates/handoff.md`: issue, current owner, branch + SHA, criteria, commands + exit codes, evidence, blockers, next action.

## Language
Documentation, PR comments, identifiers, commands and verdicts (`PASS`/`FAIL`/`BLOCKED`) in English.

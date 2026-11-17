Byanca, the contract `docs/work-items/issue-<n>.md` is **approved by me** (starting SHA `<sha>`).

Launch the workers as **Cursor cloud agents**, one per contract task (each on its own VM and branch `ai-team/issue-<n>-<worker>`):
- independent tasks in parallel; dependent ones in sequence;
- each one receives: repo + base branch, starting SHA, contract path, exact task, files it owns, interfaces, criteria, required checks and the `docs/templates/handoff.md` format;
- each worker confirms the starting SHA matches before editing and **commits** what it delivers;
- a single writer per branch; contract or scope changes come back to me, the worker doesn't decide them.

You can use pstack's `/poteto-mode <task> <how to verify>` inside the cloud agent, if the plugin is installed.

Record for each run: run link, branch, owner and status. Stop duplicates (two runs on the same task). Let me know when they've all delivered or if any of them gets stuck.

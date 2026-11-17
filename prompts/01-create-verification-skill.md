Use pstack's create-verification-skill workflow.

Work in my connected copy of:
<https://github.com/OWNER/REPO>

Delegate generation and execution to a Cursor cloud agent.
If the workflow or launch tool is unavailable, report the blocker.

Create:
.cursor/skills/verify-<app>/SKILL.md

Include exact instructions for:
- Launch: dependencies, seed data, startup, readiness.
- Doctor: confirm the running instance belongs to this task.
- Drive: interact with the app using its existing test harness.
- Evidence: preserve commands, exit codes, logs, and screenshots.
- Cleanup: stop only processes created by this run.

Create a feature map under:
.cursor/skills/verify-<app>/features/

Start with <the first feature, e.g. authentication>. Read the existing <spec file>.
Document its entry points, actions, assertions, and prerequisites.
Use selectors found in the repository.

Execute the generated instructions once.
Check that <one expected behavior, e.g. invalid credentials produce the expected error>.
Preserve the evidence after cleanup.

Do not modify application code or weaken existing assertions.
Prepare the verification files on a separate branch.
Open a draft PR in my copy. Do not merge.

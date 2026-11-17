Use pstack's create-verification-skill workflow.

Work in my connected copy of:
https://github.com/cypress-io/cypress-realworld-app

Delegate generation and execution to a Cursor cloud agent.
If the workflow or launch tool is unavailable, report the blocker.

Create:
.cursor/skills/verify-rwa/SKILL.md

Include exact instructions for:
- Launch: dependencies, seed data, startup, readiness.
- Doctor: confirm the running instance belongs to this task.
- Drive: interact with the app using its existing test harness.
- Evidence: preserve commands, exit codes, logs, and screenshots.
- Cleanup: stop only processes created by this run.

Create a feature map under:
.cursor/skills/verify-rwa/features/

Start with authentication. Read the existing auth.spec.ts.
Document its entry points, actions, assertions, and prerequisites.
Use selectors found in the repository.

Execute the generated instructions once.
Check that invalid credentials produce the expected error.
Preserve the evidence after cleanup.

Do not modify application code or weaken existing assertions.
Prepare the verification files on a separate branch.
Open a draft PR in my copy. Do not merge.

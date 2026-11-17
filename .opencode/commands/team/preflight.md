---
description: "Step 1: repository preflight. Baseline commit and checks, no code changes."
agent: architect
---
<!-- Source Prompt 1 (Repository preflight), unchanged in substance. -->
Inspect this repository before implementation.

Read the README, dependency manifests, and existing tests.
Identify the required runtime and documented setup, build,
and test commands. Run the documented setup and baseline checks.

Do not change application code or repair failures yet.

Report:
- Current branch and commit SHA
- Application stack and main entry points
- Commands run and their exit codes
- Missing prerequisites or failing checks

$ARGUMENTS

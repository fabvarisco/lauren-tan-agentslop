Inspect this repository before any implementation.

Read the README, dependency manifests and existing tests. Identify the required runtime and the documented setup, build and test commands (no Docker; use `nix develop`/`devenv shell` if present). Run the documented setup and the baseline checks.

Don't change application code or try to fix failures yet.

Report:
- Current branch and SHA
- Stack and main entrypoints
- Commands run and exit codes
- Missing prerequisites or failing checks (this is the baseline)

Then fill in the "Commands" section of the project's `AGENTS.md` with what worked.

---
name: verify-project
description: Verification skill TEMPLATE — how to start the app, check the instance, exercise the feature, keep evidence and clean up. Generate the project's real version with pstack's create-verification-skill workflow.
---

> This file is a **template**. After the preflight in the target project, ask Cursor (with pstack installed): "use pstack's create-verification-skill workflow in this repo" and replace this content with the real instructions, **run end to end once**.

## Launch
- Enter the environment: `nix develop` / `devenv shell` (if present) — no Docker.
- Install dependencies: `<command from the README>`
- Seed data: `<command>`
- Start the app in the background: `<command>`; readiness: `<URL/port that responds>`

## Doctor
- Confirm the running instance belongs to this task (port, PID, SHA in use).
- Detect an unusable environment (missing seed, API down) and stop with `BLOCKED`.

## Drive
- How to exercise the feature: existing tests (`<command>`) or browser/CLI actions.

## Evidence
- Save commands, exit codes, logs and screenshots to `<folder>`; describe what demonstrates success.

## Cleanup
- Stop **only** the processes created by this run. Preserve the evidence.

## Features
- Per-feature map in `features/<name>.md`: initial state, route/entrypoint, selectors, actions, expected result, failure conditions.

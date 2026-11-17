# Prompts

Prompts for the Cursor-side flow and for Grok Bot (Chief) to send. Replace `<OWNER/REPO>` and friends before sending. They are written so a model reads them literally.

| File | Purpose | Origin |
|---|---|---|
| `00-verify-environment.yaml` | First task: prove an agent can install, start and test the app, and record the baseline. | Source article section 1 (generalized) |
| `01-create-verification-skill.md` | Generate `.cursor/skills/verify-<app>/` with pstack and prove it once. | Source article section 2 (generalized) |
| `02-first-task.yaml` | Structured first task: issue, plan, implement, review. | Source article section 4 (generalized) |
| `03-one-cycle.json` | "Complete one engineering cycle" instruction for an issue. | Source article section 5 (generalized) |
| `04-intake-routine.yaml` | Weekday routine that picks the oldest `agent-ready` issue. | Source article section 5 (generalized) |

The verbatim Cypress Real-World App versions are in `examples/cypress-realworld-app/`.

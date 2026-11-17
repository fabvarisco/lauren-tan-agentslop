# Worked example: Cypress Real-World App

The source article (https://x.com/0xChonsy/status/2115445646169694321) runs its whole setup against a copy of https://github.com/cypress-io/cypress-realworld-app. These files are the article's prompts and CI job **as published**, kept verbatim so you can see what was actually proposed. They are examples, not active configuration for this repo.

| File | Article section |
|---|---|
| `06-verify-environment.yaml` | 1. Setup: first task for Chief |
| `01-create-verify-rwa.md` | 2. Verification: generate `verify-rwa` |
| `02-shared-contract.yaml` | 3. Team: contract sent to the Engineering group |
| `03-first-task.yaml` | 4. Issue to PR: the structured task |
| `04-existing-checks.txt`, `05-new-spec-checks.txt` | 2 and 4: commands to run |
| `auth-verification.yml` | 5. Quality: required CI job (save as `.github/workflows/auth-verification.yml` in that repo) |
| `07-one-cycle.json`, `08-intake-routine.yaml` | 5 and 6: intake routine |

Details the article states about the app: it uses Yarn Classic, ports 3000 (frontend) and 3001 (API), the expected message is "Username or password is invalid.", and its authentication tests reseed the database, so simultaneous suites need isolated data.

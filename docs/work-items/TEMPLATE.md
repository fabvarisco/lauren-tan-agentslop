# Contract — issue #<n>: <title>

> Copy to `docs/work-items/issue-<n>.md`. **Only implement after human approval** (field below).

- **Issue:** <url>
- **Repository / base branch:** <owner/repo> / <main>
- **Integration branch:** `ai-team/issue-<n>`
- **Batch starting SHA:** `<git rev-parse HEAD>`
- **Approved by (human) on:** <name, date>  ← empty = don't launch workers

## Problem and goal
<2–4 lines>

## Acceptance criteria
- [ ] <verifiable 1>
- [ ] <verifiable 2>

## Shared contracts (API / data)
<endpoints, schemas, types, error messages — what workers CANNOT change on their own>

## Tasks and ownership (no overlap)
| Task | Worker (agent) | Branch | Files it owns | Depends on |
|---|---|---|---|---|
| T1 | implementer | `ai-team/issue-<n>-backend` | `src/api/**` | — |
| T2 | implementer | `ai-team/issue-<n>-frontend` | `src/ui/**` | API contract |
| T3 | test-engineer | `ai-team/issue-<n>-tests` | `tests/**` | criteria |

## Required checks
```bash
# examples — replace with the project's real commands (no Docker; inside nix develop, if present)
<lint> ; <types> ; <tests>
```

## Evidence expected in the handoff
Commands + exit codes + relevant output; SHA of each commit; links to logs/artifacts.

## Limits
- Changes outside the scope/application: **require human approval**.
- Don't weaken asserts; no arbitrary `sleep`.
- Max. 2 fix cycles. No merge. PR always draft.

## Open questions
- <none | list>

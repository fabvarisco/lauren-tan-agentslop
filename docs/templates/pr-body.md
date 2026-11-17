<!-- Write to .git/agent-pr.md and use with `gh pr create --draft --body-file`. Do not version it. -->
## What changed
Closes #<n> — <problem solved in 1–2 lines>

<summary of the final changes, by file/area>

## Verification
**Verified SHA:** `<sha>` (== PR head)

| Command | Exit | Evidence |
|---|---|---|
| `<command>` | 0 | <excerpt/link> |

**Acceptance criteria**
- [x] <criterion> — <evidence>

**Review:** `PASS` on SHA `<sha>` by code-reviewer (<link>)

## Known limitations
<what wasn't verified and why>

## For the (human) reviewer
- Where to look first: <files>
- GitHub CI is reported separately from local checks.
- Any new commit requires a new verification + review.
- Merge: **human decision**.

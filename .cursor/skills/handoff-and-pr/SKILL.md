---
name: handoff-and-pr
description: Write the handoff message between roles and the draft PR description for this repo's agent team. Use when a role finishes and passes work on, or when opening or updating a draft PR.
---

# Handoff and PR description

## Handoff

Every handoff states, in this order (see `docs/templates/handoff.md`):

1. issue URL
2. current owner
3. acceptance criteria
4. branch and commit (base SHA and head SHA)
5. run or PR links
6. verification results (commands, exit codes)
7. blockers

Get the SHAs with `scripts/record-sha.sh`. Do not paste a SHA from memory.

## Draft PR description

Use `docs/templates/pr-body.md`. Its sections are:

- **Change**: the scenario added and the files affected.
- **Verification**: commands, exit codes and the tested commit.
- **Evidence**: test output and captured browser or terminal results.
- **Limitations**: anything that could not be checked.

Open the PR as a **draft**. Never merge it. If a later commit lands, the old verdict no longer applies: ask Reviewer to check the new head SHA.

# Authority and proof

**Source:** [@0xChonsy's post, 2026-11-16](https://x.com/0xChonsy/status/2122470816591892682), read from the post's `note_tweet` text. The prompt is reproduced verbatim below.

**About the attribution.** The post says this is a method that "SpaceXAI engineer Lauren Tan shared". That is the poster's claim. I could not confirm it from Lauren Tan's own material: a search of the `cursor/plugins` checkout (commit e1cc031, 2026-11-16) for this prompt's keywords (`request.bind`, `authority.resolve`, `action.route`) found nothing. Treat the attribution as unverified.

**What it is.** A structured prompt for an agent that binds a request to its authority (who asked, what is permitted, what needs approval), inspects and routes each action, records per-check evidence tied to a commit and worktree state, and returns the result to the original thread. Replace each `[PLACEHOLDER]` before use. Nothing in it is OpenCode-specific.

**How it fits this team.** Paste it into the Architect's session before `/team/assign`, filled in for the issue, so permissions and stop conditions are explicit. It does not replace the contract in `docs/work-items/`, and it does not change what `opencode.jsonc` enforces: the permission rules and policies there are what actually block an action. `passing_checks != release_approval` is consistent with this repo's rule that a human merges.

## Post text before the prompt (verbatim)

```text
holy sh*t

SpaceXAI engineer Lauren Tan shared her method for keeping agent work tied to team decisions:

paste this into your agent to validate actions against permissions

Prompt:
```

## Prompt (verbatim)

```text
request.bind {
origin := [SLACK_THREAD]
requester := [REQUESTER]
repo := [REPO]
goal := [TASK]
acceptance := [OBSERVABLE_RESULT]
grants := [EXISTING_AUTHORIZATIONS]
paths := [PERMITTED_EDIT_PATHS]
stop_when := [LIMIT_OR_BLOCKER]
}

authority.resolve {
IDENTIFY requester from authorized context
READ repository rules and source-thread decisions
RESOLVE permitted actions, targets and required approvals
CHECK host tools and actual access
KEEP unresolved authority explicit

ASSERT understanding != authorization
ASSERT passing_checks != release_approval
REUSE existing grants without asking for them again
}

action.inspect {
verb := [PROPOSED_ACTION]
target := [FILE_SERVICE_OR_RESOURCE]
effect := [EXPECTED_STATE_CHANGE]
authority := [SUPPORTING_GRANT]
source := [REQUEST_OR_DECISION_LINK]
}

action.route {
ALLOW when:
requester authority covers the action
target and effects remain within scope
required tools and access are available
applicable approval conditions are satisfied

CLARIFY when:
goal or acceptance is ambiguous
instructions conflict
missing context changes the correct action
available authorized sources cannot resolve the question

ESCALATE when:
additional permission or access is required
sensitive infrastructure, database or deployment work lacks approval
the change expands into an unrelated redesign
a product or release decision remains unresolved
}

context.sync {
ASSIGN one accountable task owner
ATTACH thread links, repo constraints and acceptance checks
COORDINATE shared files before parallel edits
REFRESH the brief when team feedback changes the task
RETAIN the message supporting each scope change
REASSESS checks affected by revised requirements
}

worker.cycle {
PIN baseline.commit
PIN baseline.worktree_diff
SAVE reproduction inputs, setup and expected result
PRESERVE unrelated changes and a rollback path

READ relevant implementation
TRACE calls and data flow
SEPARATE observations from hypotheses
REPRODUCE before selecting a correction
PATCH one logically cohesive change
RUN the actual application
REPLAY the affected scenario
INSPECT outputs, errors and resulting state

ON mismatch -> diagnose cause -> correct -> replay
ON missing prerequisite -> record blocker and next action
ON stop condition -> halt and return collected evidence

CLEAN only resources created by this run
KEEP evidence artifacts
}

proof.match {
build -> compiler and build output
behavior -> executed user journey and observed result
performance -> equivalent baseline and candidate profiles
quality -> types, lint, dependency checks and relevant tests
intended_flow -> statechart compared with exercised behavior
acceptance -> team review against the requested product outcome

CONTROL profile build, input, workload and cache state
CAPTURE recordings or traces for interaction and timing changes
USE screenshots to document visible states

ASSERT import analysis establishes boundaries, not execution time
ASSERT a recording covers the demonstrated scenario
ASSERT tests establish the properties actually checked
ASSERT skills require available tools and working procedures
}

check.record {
requirement := [ACCEPTANCE_ITEM]
commit := [TESTED_COMMIT]
worktree := [TESTED_DIFF]
environment := [BUILD_AND_REQUIRED_STATE]
execution := [COMMAND_OR_ACTIONS]
expected := [REQUIRED_OBSERVATION]
observed := [ACTUAL_RESULT]
exit_code := [VALUE_IF_APPLICABLE]
artifacts := [EVIDENCE_PATHS]
status := PASS | FAIL | NOT_RUN
blocker := [MISSING_PREREQUISITE_IF_ANY]
}

result.route {
PASS -> retain current evidence and prepare required review
FAIL -> correct the demonstrated cause and rerun affected checks
NOT_RUN -> name the prerequisite, responsible owner and next action

ON code or environment change:
REASSESS prior evidence
RERUN checks whose assumptions or dependencies changed

ASSERT evidence.commit == returned.commit
ASSERT evidence.worktree == returned.worktree
}

repository.maintain {
FIND repeated corrections and obsolete implementation examples
ENCODE stable requirements in APIs or automated checks
MAKE diagnostics identify the violation and supported recovery
VERIFY the constraint catches the original failure
VERIFY permitted behavior still succeeds
MIGRATE obsolete examples
PRESERVE useful design rationale
AVOID unrelated redesign driven by broad model critique
}

return to_thread {
revision := tested commit and worktree state
change := cohesive diff or PR
checks := individual results and execution records
artifacts := screenshots, recordings, logs and traces
limits := uncovered cases, blockers and uncertainty
decisions := unresolved product or release questions
next_action := responsible owner and required action

RETURN the result for the original thread
SEND messages only when that action is authorized
FOLLOW repository review and merge policy
}

autonomy.expand {
REQUIRE repeatable verification before broader delegation
DEFINE permissions, isolation and stop conditions
KEEP a decision log and rollback options
EXPAND only within approved authority
}
```

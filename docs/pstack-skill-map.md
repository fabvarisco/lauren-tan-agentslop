# pstack skill map

Names below were read from `pstack/skills/` in https://github.com/cursor/plugins (v0.15.43). Descriptions are paraphrased from each skill's own frontmatter. Skills marked *manual* have `disable-model-invocation: true`, so you type them.

## Entry points
- `poteto-mode`: routes a goal to a playbook (feature, bug fix, refactor, investigation, shipping, ...), copies the playbook steps into a todo list.
- `poteto-help`: answers "which skill fits?" and hands you a prompt. Starts no work.
- `setup-pstack`: per-role model choices written to `~/.cursor/rules/pstack-models.mdc`.

## Design and review
- `architect` (*manual*): sketch types, signatures and module structure before code.
- `arena` (*manual*): N parallel candidates at one task; pick a base and graft strengths from the rest.
- `swarm` (*manual*): fan out N parallel workers and return one report.
- `interrogate`: adversarial multi-model review; only findings proven by a run survive.

## Verification
- `create-verification-skill` (*manual*), `maintain-verification-skill`: project-local `verify-<app>` skill and its feature map.
- `create-formal-verification-skill`, `maintain-formal-verification-skill`, `statechart`: formal checks for concurrency, retries, state machines and parsers.
- `benchmark-checklist`: vet a measured number.

## Quality loop
- `correct` (*manual*): find mistakes agents repeat and make each impossible. Order: architecture, then types, then lint with an actionable error, then a test, then docs last. Keeps a rule table in the agent instruction file (`AGENTS.md` here).
- `tdd`, `unslop`, `no-comments`, `blast-radius`.

## Long-running work
- `figure-it-out`, `show-me-your-work` (decision log), `automate-me`.

## Principles (24 leaf skills named `principle-*`)
Laziness Protocol, Foundational Thinking, Redesign from First Principles, Attack the Premise, Subtract Before You Add, Minimize Reader Load, Outcome-Oriented Execution, Experience First, Exhaust the Design Space, Build the Lever, Model the Domain, Boundary Discipline, Type System Discipline, Make Operations Idempotent, Migrate Callers Then Delete Legacy APIs, Separate Before Serializing Shared State, Prove It Works, Fix Root Causes, Sequence Work into Verifiable Units, Test Behavior Not Implementation, Explain the Number, Encode Lessons in Structure, Guard the Context Window, Never Block on the Human.

pstack's guide says you use their names to steer an agent, for example "apply prove it works. run the real import flow and show me the written records."

## Agents shipped by the plugin
`poteto-agent` (delegate for code-writing tasks inside a `/poteto-mode` run) and `comment-sicko`.

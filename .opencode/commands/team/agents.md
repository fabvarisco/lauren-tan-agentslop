---
description: "Step 2: check the six agent definitions and write the repository section of AGENTS.md from the preflight findings."
agent: architect
---
<!-- Source Prompt 2 (Create the team). In the source, Claude Code creates six agent files and CLAUDE.md. Here the six agents already exist in .opencode/agents/ and the team rules live in AGENTS.md, so this command verifies them and fills in AGENTS.md. -->
Run `scripts/validate.sh` and report which of these project agents are loaded, with their mode:
architect, backend-engineer, frontend-engineer, test-engineer, code-reviewer, release-engineer.
Confirm code-reviewer can only read, glob and grep.

Then update the TODO sections of AGENTS.md using the preflight findings:
repository map, setup commands, checks, and completion rules.
Preserve every existing rule in AGENTS.md.

Create the configuration only. Do not launch workers yet.

$ARGUMENTS

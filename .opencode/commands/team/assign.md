---
description: "Step 3: write the contract for a GitHub issue (usage: /team/assign <issue-number>). Needs your approval before anything launches."
agent: architect
---
<!-- Source Prompt 3 (Define the first assignment). "Ask me for the GitHub issue number" is replaced by the command argument. -->
The GitHub issue number is $1. If it is empty, ask me for it. Then read the issue.

Create docs/work-items/issue-$1.md (start from docs/work-items/issue-TEMPLATE.md) containing:
- Acceptance criteria
- Shared API or data contracts
- File ownership for each worker
- Task dependencies
- Required checks and handoff evidence

Flag missing requirements and overlapping ownership.
Show me the contract for approval before launching workers.

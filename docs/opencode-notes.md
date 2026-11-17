# OpenCode facts this template relies on

Read from the official OpenCode V2 docs (https://opencode.ai/docs/, index at https://opencode.ai/docs/llms.txt) on 2026-11-17, and checked against OpenCode v2.3.0 installed from `@opencode/cli`.

| Topic | Fact | Source |
|---|---|---|
| Install | `npm install -g @opencode/cli`, `curl -fsSL https://opencode.ai/v2/install \| bash`, or `brew install anomalyco/tap/opencode-v2`. The old `opencode-ai` npm package and `opencode.ai/install` are OpenCode 1. | https://opencode.ai/docs/ |
| Agent files | Preferred location `.opencode/agents/<name>.md`; the ID comes from the path. V2 also still discovers `agent/`, `mode/`, `modes/`. The body is the system prompt. | https://opencode.ai/docs/agents/ , https://opencode.ai/docs/migrate-v1/ |
| Agent frontmatter | `description`, `mode` (`primary`/`subagent`/`all`, default `primary`), `model` (`provider/model#variant`, inherited from the parent if omitted), `permissions` (ordered list), `steps`, `hidden`, `color`, `disabled`. V1 fields (`tools`, `permission`, `name`, `temperature`) are ignored with a warning in a file that uses a V2 field. | https://opencode.ai/docs/agents/ , https://opencode.ai/docs/migrate-v1/ |
| Permissions | Rules `{action, resource, effect}`, effect `allow`/`ask`/`deny`; last matching rule wins; no match means `ask`. Actions include `read`, `glob`, `grep`, `edit` (covers write and patch), `shell` (V1 `bash`), `subagent` (V1 `task`), `skill`, `webfetch`, `websearch`, `question`, `external_directory`. Order: base policy, then global, then agent rules. | https://opencode.ai/docs/permissions/ |
| Base policy | Every agent starts with `* * allow`, `.env` reads ask, `.env.example` allow. So a read-only agent needs `* * deny` first. | https://opencode.ai/docs/permissions/ |
| Policies | `policies` entries (`tool.use` + `shell:<command>`) hard-deny after agent rules and saved approvals; they never grant access. | https://opencode.ai/docs/policies/ |
| Config | `opencode.json(c)` at the project root or in `.opencode/`; `$schema` https://opencode.ai/config.json; `default_agent`; `worktree.directory`; `instructions`. | https://opencode.ai/docs/config/ |
| Commands | `.opencode/commands/<name>.md` (nested dirs give `/dir/name`); frontmatter `description`, `agent`, `model`, `subagent`; body is the template; `$ARGUMENTS`, `$1`, `$2`. `!` + backticks runs shell at expansion time (not used here). | https://opencode.ai/docs/commands/ |
| Subagents | The `subagent` tool starts a child session; they always run in the background; default nesting depth 1; only `subagent`/`all` agents; gated by the `subagent` permission. | https://opencode.ai/docs/tools/ , https://opencode.ai/docs/agents/ |
| Rules | `AGENTS.md` at the project root (and nested). **V2 does not use `CLAUDE.md` as a fallback.** (The older V1 rules page says it does.) | https://opencode.ai/docs/instructions/ , https://opencode.ai/docs/migrate-v1/ |
| Claude Code compatibility in V2 | Skills are also discovered from `.claude/skills` and `~/.claude/skills`. No `CLAUDE.md` fallback and no `.claude/agents` discovery are documented. | https://opencode.ai/docs/skills/ |
| Worktrees | No per-agent `isolation: worktree`. OpenCode has `worktree_create` / `worktree_list` / `worktree_remove` tools, a `worktree.directory` setting, and `opencode run --worktree[=name]`. The docs say the "worktree configuration selects the destination and strategy", and do not say which commit a new worktree starts from. | https://opencode.ai/docs/tools/ , https://opencode.ai/docs/config/ , `opencode run --help` |
| CLI checks | `opencode debug agents` (JSON of every agent with its effective permission list) and `opencode debug config` (config sources). OpenCode 1 has `opencode agent list`. | `opencode debug --help` (v2.3.0) |

## OpenCode 1 vs 2

This template is **V2-native**. OpenCode 1.19.6 refuses to load it:
`V2 permissions are not supported by OpenCode V1. Use V1 "permission" rules or run opencode2.` (This is a hard error, not a silent downgrade.) The npm package `@opencode/cli` installs the binaries `opencode` and `opencode2`.

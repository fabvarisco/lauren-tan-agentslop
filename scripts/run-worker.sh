#!/usr/bin/env bash
# Run one OpenCode agent non-interactively INSIDE a worker worktree.
# This is what gives each writer its own checkout: the agent's working directory is the worktree.
# usage: scripts/run-worker.sh <agent> <worktree-dir> <prompt-file> [--auto]
#   --auto   pass --auto to `opencode run` (auto-approve permissions not explicitly denied).
#            The agents' rules are explicit allow/deny lists, so little is left to ask.
# env: OPENCODE_BIN (default: opencode)
# Output is shown and also saved to <git-common-dir>/ai-team/<worktree-name>-<agent>.out
set -euo pipefail
agent="${1:?usage: run-worker.sh <agent> <worktree-dir> <prompt-file> [--auto]}"
dir="${2:?missing worktree dir}"
prompt_file="${3:?missing prompt file}"
auto="${4:-}"
bin="${OPENCODE_BIN:-opencode}"

command -v "$bin" >/dev/null || { echo "error: $bin not found (install OpenCode 2, see README)" >&2; exit 2; }
[ -f "$prompt_file" ] || { echo "error: prompt file $prompt_file not found" >&2; exit 1; }
top="$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null)" || { echo "error: $dir is not a git checkout" >&2; exit 1; }
[ "$(cd "$dir" && pwd -P)" = "$(cd "$top" && pwd -P)" ] || { echo "error: $dir is not the root of a worktree" >&2; exit 1; }
[ -f "$dir/.opencode/agents/$agent.md" ] || { echo "error: $dir/.opencode/agents/$agent.md is missing. Worktrees contain only committed files: commit .opencode/ first." >&2; exit 1; }

common="$(cd "$dir" && cd "$(git rev-parse --git-common-dir)" && pwd)"
mkdir -p "$common/ai-team"
out="$common/ai-team/$(basename "$dir")-$agent.out"
flags=(--standalone --agent "$agent" --title "$agent @ $(basename "$dir")")
[ "$auto" = "--auto" ] && flags+=(--auto)

echo "agent:    $agent"
echo "worktree: $dir"
echo "start:    $(git -C "$dir" rev-parse HEAD)"
echo "log:      $out"
cd "$dir"
"$bin" run "${flags[@]}" "$(cat "$prompt_file")" 2>&1 | tee "$out"

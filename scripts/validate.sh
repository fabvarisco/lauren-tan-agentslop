#!/usr/bin/env bash
# Check that OpenCode 2 loads this project's agents and that the permission rules do what the README says.
# Uses `opencode debug agents` and `opencode debug config` (read-only, no model calls).
# usage: scripts/validate.sh        env: OPENCODE_BIN (default: opencode)
set -euo pipefail
bin="${OPENCODE_BIN:-opencode}"
command -v "$bin" >/dev/null || { echo "error: $bin not found. Install OpenCode 2 (npm install -g @opencode/cli)." >&2; exit 2; }
command -v python3 >/dev/null || { echo "error: python3 is required for this check" >&2; exit 2; }
cd "$(git rev-parse --show-toplevel)"
ver="$("$bin" --version 2>&1 | head -1)"
echo "opencode: $ver"
case "$ver" in *v1.*|1.*) echo "error: OpenCode 1 does not read this V2-native agent format. Install OpenCode 2." >&2; exit 1 ;; esac

agents_json="$(mktemp)"; config_json="$(mktemp)"; trap 'rm -f "$agents_json" "$config_json"' EXIT
"$bin" debug agents >"$agents_json"
"$bin" debug config >"$config_json"

python3 - "$agents_json" "$config_json" <<'PY'
import json, re, sys
agents = {a["id"]: a for a in json.load(open(sys.argv[1]))}
config = json.load(open(sys.argv[2]))

def rx(p):  # whole-value wildcards: * = any run (incl. "/"), ? = one char
    return re.compile("^" + "".join(".*" if c == "*" else "." if c == "?" else re.escape(c) for c in p) + "$")

def effect(agent, action, resource):
    res = "ask"  # documented: no matching rule means ask
    for r in agent["permissions"]:
        if rx(r["action"]).match(action) and rx(r["resource"]).match(resource):
            res = r["effect"]
        elif r["resource"].endswith(" *") and rx(r["action"]).match(action) and resource == r["resource"][:-2]:
            res = r["effect"]
    return res

failures = []
def expect(agent, action, resource, want):
    got = effect(agents[agent], action, resource)
    ok = got == want
    print(("ok   " if ok else "FAIL ") + f"{agent:18} {action:8} {resource:28} -> {got} (want {want})")
    if not ok: failures.append((agent, action, resource))

modes = {"architect": "primary", "backend-engineer": "all", "frontend-engineer": "all",
         "test-engineer": "all", "code-reviewer": "subagent", "release-engineer": "all"}
for name, mode in modes.items():
    if name not in agents:
        print(f"FAIL agent {name} not loaded"); failures.append((name,)); continue
    ok = agents[name]["mode"] == mode
    print(("ok   " if ok else "FAIL ") + f"{name:18} mode {agents[name]['mode']} (want {mode})")
    if not ok: failures.append((name, "mode"))
if failures: sys.exit(1)

for a, act, res, want in [
    ("code-reviewer", "read", "src/app.ts", "allow"), ("code-reviewer", "glob", "**/*.ts", "allow"),
    ("code-reviewer", "grep", "TODO", "allow"), ("code-reviewer", "edit", "src/app.ts", "deny"),
    ("code-reviewer", "shell", "git status", "deny"), ("code-reviewer", "subagent", "explore", "deny"),
    ("code-reviewer", "webfetch", "https://example.com", "deny"), ("code-reviewer", "read", ".env", "deny"),
    ("architect", "edit", "docs/work-items/issue-1.md", "allow"), ("architect", "shell", "git status", "allow"),
    ("architect", "shell", "git push origin ai-team/x", "deny"), ("architect", "shell", "gh pr create --draft", "deny"),
    ("architect", "subagent", "release-engineer", "allow"), ("architect", "subagent", "code-reviewer", "allow"),
    ("architect", "subagent", "backend-engineer", "deny"),
    ("backend-engineer", "edit", "src/api.ts", "allow"), ("backend-engineer", "shell", "npm test", "allow"),
    ("backend-engineer", "shell", "git push origin x", "deny"), ("backend-engineer", "subagent", "explore", "deny"),
    ("frontend-engineer", "shell", "git push origin x", "deny"), ("test-engineer", "shell", "gh pr create", "deny"),
    ("release-engineer", "shell", "git push origin ai-team/issue-1", "allow"),
    ("release-engineer", "shell", "gh pr create --draft", "allow"), ("release-engineer", "shell", "gh pr merge 5", "deny"),
]:
    expect(a, act, res, want)

docs = [d["info"] for d in config if d.get("type") == "document" and "info" in d]
policies = {(p["action"], p["resource"], p["effect"]) for d in docs for p in d.get("policies", [])}
ok = ("tool.use", "shell:gh pr merge *", "deny") in policies
print(("ok   " if ok else "FAIL ") + "policy: gh pr merge is hard-denied for every agent")
if not ok: failures.append(("policy",))
default = [d.get("default_agent") for d in docs]
ok = "architect" in default
print(("ok   " if ok else "FAIL ") + f"default_agent = {default}")
if not ok: failures.append(("default_agent",))
sys.exit(1 if failures else 0)
PY

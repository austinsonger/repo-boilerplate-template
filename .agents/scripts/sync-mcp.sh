#!/usr/bin/env bash
# Render .agents/mcp/servers.json into agent-native MCP configs.
#
#   sync-mcp.sh                 write .mcp.json, .cursor/mcp.json, .codex/config.toml
#   sync-mcp.sh check           exit 1 if any generated file is stale
#   sync-mcp.sh install-codex   merge managed block into ~/.codex/config.toml
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
exec python3 - "$REPO_ROOT" "${1:-write}" <<'PY'
import json, os, sys

root, mode = sys.argv[1], sys.argv[2]
name = os.path.basename(root)
servers = json.load(open(os.path.join(root, ".agents/mcp/servers.json")))


def toml_value(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return str(v)
    if isinstance(v, list):
        return "[" + ", ".join(toml_value(i) for i in v) + "]"
    if isinstance(v, dict):
        return "{" + ", ".join(f"{k} = {toml_value(i)}" for k, i in v.items()) + "}"
    return json.dumps(str(v))


def codex_block():
    out = []
    for sname, cfg in servers.items():
        out.append(f"[mcp_servers.{sname}]")
        out += [f"{k} = {toml_value(v)}" for k, v in cfg.items() if k != "type"]
        out.append("")
    return "\n".join(out)


def cursor_config():
    # Cursor takes the definitions as-is, without Claude's `type` discriminator.
    return {n: {k: v for k, v in c.items() if k != "type"} for n, c in servers.items()}


def claude_config():
    out = {}
    for n, c in servers.items():
        c = dict(c)
        if "url" in c:
            c.setdefault("type", "http")
        out[n] = c
    return out


files = {
    ".mcp.json": json.dumps({"mcpServers": claude_config()}, indent=2) + "\n",
    ".cursor/mcp.json": json.dumps({"mcpServers": cursor_config()}, indent=2) + "\n",
    ".codex/config.toml": codex_block(),
}

BEGIN, END = f"# BEGIN {name} managed MCP", f"# END {name} managed MCP"

if mode == "install-codex":
    path = os.path.expanduser("~/.codex/config.toml")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    existing = open(path).read() if os.path.exists(path) else ""
    block = f"{BEGIN}\n{files['.codex/config.toml']}{END}\n"
    if BEGIN in existing and END in existing:
        head, rest = existing.split(BEGIN, 1)
        merged = head + block + rest.split(END, 1)[1].lstrip("\n")
    else:
        merged = (existing.rstrip("\n") + "\n\n" if existing.strip() else "") + block
    open(path, "w").write(merged)
    print(f"Installed managed block in {path}")
    sys.exit(0)

stale = []
for rel, content in files.items():
    path = os.path.join(root, rel)
    current = open(path).read() if os.path.exists(path) else None
    if current == content:
        continue
    if mode == "check":
        stale.append(rel)
        continue
    os.makedirs(os.path.dirname(path) or root, exist_ok=True)
    open(path, "w").write(content)
    print(f"Wrote: {rel}")

if stale:
    print("Stale MCP configs: " + ", ".join(stale), file=sys.stderr)
    print("Run .agents/scripts/sync-mcp.sh", file=sys.stderr)
    sys.exit(1)
PY

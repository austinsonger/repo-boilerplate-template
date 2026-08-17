# ADR-001: Agent Config Lives in `.agents/`, Agent Dirs Are Generated

## Status

Accepted (2026-08-17)

## Context

Agent tooling (Claude Code, Cursor, Codex) each want their own config directory.
Hand-maintaining the same skill or MCP server in three places drifts within a week,
and it ties the repo to whichever agent happened to be configured first.

## Decision

Follow the [agent-agnostic repository guide](https://gist.github.com/davidgibsonp/337be9b80b3f03eccd188235c287bb05).
Every piece of agent config is classified once:

- **Portable** (`AGENTS.md`, `SKILL.md`) — canonical copy in `.agents/`, symlinked
  into `.claude/skills/` and `.cursor/skills/` by `.agents/scripts/link-skills.sh`.
- **Generated** (MCP) — canonical `.agents/mcp/servers.json`; `.mcp.json`,
  `.cursor/mcp.json`, and `.codex/config.toml` are rendered by
  `.agents/scripts/sync-mcp.sh`.
- **Agent-specific** (`.cursor/rules/*.mdc`, `.claude/settings.json`) — left in place,
  never abstracted.

Knowledge meant for every agent goes in `AGENTS.md`, which all of them read.

## Consequences

### Positive

- One edit site per concern; drift is caught by pre-commit and CI, not by a human.
- Adding an agent means adding a render target, not re-authoring content.

### Negative

- Generated files are committed, so a sync run must accompany every MCP edit.
- Symlinks need `core.symlinks` on Windows checkouts.

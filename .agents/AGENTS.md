# .agents/

Agent-agnostic configuration following the [Agent Skills](https://agentskills.io)
open standard and [AGENTS.md](https://agents.md) conventions.

Source spec: [agent-agnostic repository guide](https://gist.github.com/davidgibsonp/337be9b80b3f03eccd188235c287bb05).
Rationale: [`docs/decisions/001-agent-agnostic-layout.md`](../docs/decisions/001-agent-agnostic-layout.md).

## Layout

- `skills/` — Shared skills (committed). Each is a directory with `SKILL.md`.
- `skills-local/` — Private skills (gitignored).
- `mcp/servers.json` — Canonical MCP server config.
- `scripts/` — Sync and validation scripts.

## Adding a skill

1. Create `.agents/skills/<name>/SKILL.md` with `name` + `description` frontmatter
2. Run `.agents/scripts/link-skills.sh`
3. Commit the skill directory and the new symlink

## Installing third-party skills

    npx skills add <repo>@<skill> -y

Commit the resulting `skills-lock.json` with the skill — it pins the upstream
source and content hash, so a vendored skill changing under you is visible in a diff.

## Adding an MCP server

1. Edit `.agents/mcp/servers.json`
2. Run `.agents/scripts/sync-mcp.sh`
3. Commit all generated files

## Rules

- Edit skills in `.agents/skills/`, never in `.claude/skills/` or `.cursor/skills/`
- Edit MCP in `.agents/mcp/servers.json`, never in `.mcp.json` or `.cursor/mcp.json`
- Pre-commit hooks enforce sync automatically

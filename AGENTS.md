# vizard.io

Universal agent instructions ([AGENTS.md](https://agents.md) standard). Every
agent reads this file; keep project knowledge here rather than in agent-specific
formats.

## Structure

```text
.agents/          Canonical agent config (skills, MCP, sync scripts)
.claude/          Claude Code: skill symlinks + settings.json
.cursor/          Cursor: skill symlinks + rules/ + mcp.json
.codex/           Codex: config.toml
docs/decisions/   ADRs — copy 000-template.md for a new one
plans/            One plan file per unit of work, written before the work
```

## Setup

```bash
make link    # symlink skills into agent dirs
make sync    # regenerate MCP configs
make check   # what CI runs: skills, MCP freshness, pre-commit hooks
```

## Conventions

- Edit skills in `.agents/skills/`, never in `.claude/skills/` or `.cursor/skills/`.
- Edit MCP servers in `.agents/mcp/servers.json`, never in generated files.
- Knowledge that should reach every agent goes here, not in `.cursor/rules/`.

## Git

- Commit messages: imperative mood, present tense.
- Commit generated MCP files and skill symlinks alongside their source.

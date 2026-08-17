# Front door for the agent-config chores. `make check` is exactly what CI runs.
.PHONY: help link sync check

PRE_COMMIT := $(shell command -v pre-commit || echo "pipx run pre-commit")

help:
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | sed 's/:.*##/ —/'

link: ## Symlink .agents/skills into the agent-native directories
	.agents/scripts/link-skills.sh

sync: ## Render .agents/mcp/servers.json into per-agent MCP configs
	.agents/scripts/sync-mcp.sh

check: ## Verify skills, MCP configs, and all pre-commit hooks
	.agents/scripts/link-skills.sh
	.agents/scripts/sync-mcp.sh check
	$(PRE_COMMIT) run --all-files

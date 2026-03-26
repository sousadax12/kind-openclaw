# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Environment

This is a Claude Code development sandbox configured for Kubernetes/DevOps work. It runs inside a devcontainer (Ubuntu 24.04) with:
- Node.js 22 LTS, npm, GitHub CLI (`gh`), jq, fzf
- Docker-in-Docker, kubectl, helm, KinD
- A KinD cluster named `openclaw` is created automatically on container start

## MCP Servers

**Context7** is configured (`.mcp.json`) for fetching up-to-date library documentation. Use `mcp__context7__resolve-library-id` then `mcp__context7__query-docs` when working with external libraries or frameworks.

## Skills

Skills live in `.agents/skills/` and are invokable via the Skill tool:

- **helm-chart-scaffolding** — Full Helm chart lifecycle: creation, templating, validation, and distribution. Includes a validation script at `.agents/skills/helm-chart-scaffolding/scripts/validate-chart.sh` and chart templates in `assets/`.
- **context7-mcp** — Workflow for resolving library IDs and querying documentation via Context7 MCP.

## Helm Development

```bash
# Validate a chart
.agents/skills/helm-chart-scaffolding/scripts/validate-chart.sh [chart-dir]

# Lint
helm lint ./chart

# Dry-run render
helm template test-release ./chart --dry-run --debug

# Install dry-run
helm install test-release ./chart --dry-run --debug
```

Chart templates and defaults: `.agents/skills/helm-chart-scaffolding/assets/`

## Code Style

VSCode is configured with Prettier (format on save) and ESLint (auto-fix on save). TypeScript workspace SDK is enabled.

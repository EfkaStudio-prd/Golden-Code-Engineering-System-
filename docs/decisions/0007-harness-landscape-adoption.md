# Harness landscape install and adoption review

Date: 2026-12-15

## Requested installs

| Tool | Pin | Scope | Fit | Check |
|---|---:|---|---|---|
| Agent Reach | 1.6.2 (GitHub release wheel) | WSL uv tool | Internet discovery/read channels; default setup also installed private bili-cli 0.6.2 and its WSL agent skill. Overlaps existing web search; invoke for channels/use cases where it adds reach. | PASS: version reports 1.6.2; setup returned ok=true. doctor lists defaults as unverified; no end-to-end online channel test. |
| Browser Use | 1.0.12 (`browser-harness` 0.1.16) | WSL uv tool | CDP browser automation. DSH CUA already covers desktop interaction; use Browser Use only for browser-specific persistent automation / test workflows. | PASS: version and CLI help. No browser session/API smoke test. |

Install commands executed:
```sh
uv tool install https://github.com/Panniantong/Agent-Reach/releases/download/v1.6.2/agent_reach-1.6.2-py3-none-any.whl
uv tool install browser-use==1.0.12
agent-reach setup
```

Rollback (tools only): `uv tool uninstall agent-reach browser-use`. Agent Reach setup created `~/.agent-reach/` configuration, a private `bili-cli` install, and installed its skill under `~/.agents/skills/agent-reach`; inspect the generated removal report before removing those separately.

## Category review (all requested categories)

| Category | Existing coverage | Gap / decision |
|---|---|---|
| Progressive disclosure harnesses | Skills catalog, prompt/tool discovery | Covered; no new package.
| Coding agent products (IDEs, CLIs, full suites) | DSH, opencode 2.5.1 + EES, mini-swe-agent 2.4.6 | Covered; avoid another agent product.
| Coding harness configs and SDKs | AGENTS.md, EES gates, golden bridge | Covered; defer config frameworks.
| Personal agent runtimes | DSH Windows orchestrator; WSL execution plane | Covered; no personal runtime needed.
| Frameworks | DSH + EES + mini-swe-agent | Covered; adding a general framework duplicates current control plane.
| Multi-agent and orchestration | DSH subagents, mini-swe-agent | Covered; no orchestration framework.
| Plugins, MCPs, CLI tools | Golden MCP, REA, Agent Reach CLI, Browser Use CLI | Requested additions now cover meaningful browser and web reach gaps; no plugin sprawl.
| Memory and state | repo `AGENTS.md`, `STATE.md`, handoffs, evidence | Covered; durable state already in system-of-record.
| Evaluation and benchmarking harnesses | EES doctor/fixtures, tests, evidence | Partial. Do not add a standalone eval product yet; adopt a small locked benchmark when recurring agent task quality needs comparison.
| Observability and eval-ops | DSH session logs, tool status, run evidence | Adequate for now; add trace backend only on a specific debugging/production need.
| Research and task-specific harnesses | REA for authorized RE; Agent Reach web/video/social; browser-use | Newly expanded; keep task-specific, no general research agent.
| Libraries and SDKs | WSL Python/Node + tool SDKs; Browser Use SDK | Covered for current task set; no new libraries.

## Adoption verdict

Do not force one new dependency into every catalog category. System already covers most categories. Highest-value next system-level gap is the explicitly recorded WSL tool-drift doctor (ADR 0001), not another agent framework. EES `bench/` can be revisited when we have stable representative tasks and locked scoring.

## Sources

- https://github.com/Panniantong/Agent-Reach (install docs: https://github.com/Panniantong/Agent-Reach/blob/main/docs/install.md; release v1.6.2)
- https://github.com/browser-use/browser-use (pyproject version 1.0.12; README; MIT)
- https://github.com/ai-boost/awesome-harness-engineering (curated taxonomy/reference, CC0)
- https://ryanalberts.github.io/best-of-Agent-Harnesses/ (self-described curated/ranked catalog; candidate discovery only)
- Existing baseline: `docs/STATE.md`, `docs/TOOLS.md`, decisions 0001, 0005, 0006.

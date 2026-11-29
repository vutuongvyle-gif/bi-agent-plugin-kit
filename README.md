<p align="center"><img src="assets/banner.svg" alt="agent-plugin-kit"></p>

# agent-plugin-kit

A **multi-agent system for data & analytics teams**, built as a set of independent plugins that share one rulebook, one hand-off contract and one organisation profile. It is organisation-agnostic: everything specific to your company (environments, naming, report design standard, platform names, who may change live items) is set once in `org-profile.yaml`.

> **Portfolio showcase only.** This repository exists to showcase my work on a multi-agent system design. It is not a working product and is not intended for installation or reuse. It publishes only the documentation and structure of the system: what each agent does, how the agents work together, and which parameters an organisation would set. The implementation files (skills, hooks and scripts) are not included because they contain confidential company information.

## The agents

| | Plugin | One-line purpose | Layer |
|---|---|---|---|
| <img src="assets/icons/agent-charter.svg" width="40"> | [`agent-charter`](plugins/agent-charter) | Shared rules, team-lead routing, hand-off contract | Foundation |
| <img src="assets/icons/pipeline-de.svg" width="40"> | [`pipeline-de`](plugins/pipeline-de) | Source systems → data factory → warehouse lineage and dev changes | Ingestion |
| <img src="assets/icons/snowflake-de.svg" width="40"> | [`snowflake-de`](plugins/snowflake-de) | Warehouse engineering, dev-first, prod-gated | Warehouse |
| <img src="assets/icons/fabric-ops.svg" width="40"> | [`fabric-ops`](plugins/fabric-ops) | Fabric warehouse, lakehouse, KQL, pipelines, gated changes | Platform ops |
| <img src="assets/icons/bi-agent.svg" width="40"> | [`bi-agent`](plugins/bi-agent) | Power BI reports to your design standard | Consumption |
| <img src="assets/icons/nlq-model.svg" width="40"> | [`nlq-model`](plugins/nlq-model) | Data dictionaries for natural-language querying | Meaning |
| <img src="assets/icons/power-automate.svg" width="40"> | [`power-automate`](plugins/power-automate) | Safe cloud-flow changes, tests, rollbacks | Automation |
| <img src="assets/icons/agent-office.svg" width="40"> | [`agent-office`](plugins/agent-office) | Live 3D view of agents at work (optional) | Observability |
| <img src="assets/icons/agent-maintainer.svg" width="40"> | [`agent-maintainer`](plugins/agent-maintainer) | Maintainer-only learnings review | Feedback loop |

## How the agents fit together

```mermaid
flowchart TB
  subgraph Found[Foundation]
    CH[agent-charter<br/>rules + team lead + hand-off contract]
  end
  subgraph Data[Data path]
    PD[pipeline-de<br/>sources to warehouse] --> SF[snowflake-de<br/>warehouse objects]
    SF --> FO[fabric-ops<br/>Fabric items]
  end
  FO --> BI[bi-agent<br/>reports]
  BI --> NLQ[nlq-model<br/>data dictionaries]
  SF -. prod promotion .-> NLQ
  PA[power-automate<br/>flows]
  OFF[agent-office<br/>live view]
  MT[agent-maintainer<br/>learnings review]
  CH -. applies to all .-> Data
  CH -.-> BI
  CH -.-> NLQ
  CH -.-> PA
  OFF -. watches .-> Data
  OFF -.-> BI
  MT -. improves .-> CH
```

**Design principles shared by every agent**
1. **Recap before acting**, minimal and surgical changes, plain-language summary with what was *not* done.
2. **Dev first**: production changes stop for explicit confirmation (`environments.prod_write_policy`).
3. **Per-person access**: agents use each person's own sign-in; the plugin never grants access.
4. **Backup, validate, confirm, verify** for every change; high-risk actions are always done by hand.
5. **One hand-off contract** between agents, so multi-system tasks stay auditable.

## Why one plugin per agent?
A plugin installs, updates and is removed as one unit, so each team only takes the agents it needs, each agent carries its own guardrails and hooks, and shared behaviour lives in a single charter instead of being copied.

## Getting started
> The plugin folders in this repository contain documentation only, so nothing can be installed from here. The steps below illustrate how an organisation would adopt the full system.

1. Install the marketplace (Claude Code shown; Codex and Antigravity packaging are planned):
   ```
   /plugin marketplace add <this-repo-url>
   /plugin install agent-charter@agent-plugin-kit
   /plugin install <the agents you need>@agent-plugin-kit
   ```
2. Copy [`org-profile/org-profile.template.yaml`](org-profile/org-profile.template.yaml) to `org-profile.yaml` and fill in the required values (`org.name`, `org.short_name`, plus the section for each agent you use).
3. Run each agent's `/set-up`. It validates the profile and asks for anything missing.

## Repository layout
```
agent-plugin-kit/
|- .claude-plugin/marketplace.json   plugin catalogue
|- org-profile/                      template for your parameters
|- plugins/<agent>/README.md         purpose, how it works, role, parameters
|- assets/                           icons and banner (regenerate: powershell -File assets/make_icons.ps1)
```

## Rights
All rights reserved. No licence is granted to copy, modify or redistribute this material. It is shared for viewing as part of a portfolio.

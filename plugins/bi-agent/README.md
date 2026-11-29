<p align="center"><img src="../../assets/icons/bi-agent.svg" width="96" alt="bi-agent icon"></p>

# bi-agent

> Builds and maintains Power BI reports on Microsoft Fabric, to **your** design standard.

| | |
|---|---|
| **Role in the system** | The consumer end: turns prepared data into reports. |
| **Audience** | BI analysts and report developers. |
| **Changes data?** | Edits report/model files locally or on a dev branch; publishing is a human step. |
| **Requires** | `agent-charter` |
| **Reads from `org-profile.yaml`** | `bi.*`, `environments.*`, `governance.*` |

## Purpose
Gives every analyst the same senior-BI-developer behaviour: consistent report design, safe model changes, correct business semantics and a full audit trail. **Organisation-specific design rules are not hard-coded**: they come from your profile (theme file, palette, fonts, layout limits).

## How it works
```mermaid
flowchart TD
  R([Request]) --> I[Intake questions]
  I --> D[Discovery & prototype]
  D --> A{User approves?}
  A -->|no| D
  A -->|yes| B[Build in local PBIP]
  B --> S{Stale-data risk?}
  S -->|yes: source, Power Query, relationship| P[Hand off: refresh and publish from Desktop]
  S -->|no| G[Commit to dev branch]
  P --> G
  G --> V[Verify actual effect] --> L[(Activity log)]
```

## Skills (auto-apply by relevance)
| Skill | What it enforces |
|---|---|
| `bi-conventions` | Workflow core: repo structure, guardrails, local vs Git mode, staging, activity logging, scope limits, closing summary |
| `data-semantics` | Your business meaning: identity levels, fiscal calendar, deprecated columns, glossary use, reuse-check before any new metric, shared-model impact check |
| `dax-conventions` | Measure patterns, filter context, refresh-safe Power Query |
| `ui-standards` | **Your** report design standard: theme, page chrome, KPI cards, tables, charts, number formats, layout. Driven by `bi.ui_standard` |
| `report-patterns` | Extendable pattern library (field-parameter columns, visual containers, tab toggles, verified build recipes) |
| `data-connections` | Allowed data sources (`bi.allowed_data_sources`); refuses and redirects anything else |
| `relationship-rules` | Relationship conventions and fact-grain rules, framed as priors to confirm against the live model |
| `legacy-report-inspection` | Inspect reports from a legacy BI tool and produce specs for the data and BI agents |
| `artifact-inspection` | BI side of a handover from an AI-built prototype report |
| `domain-research` | Web research for report design in unfamiliar domains |

## Commands
`/create-report`, `/update-report`, `/check-report-version`, `/build-glossary`, `/update-glossary`, `/build-relationships`, `/build-pq-patterns`, `/inspect-legacy-report`, `/inspect-artifact`, `/verify-setup`.

## Guardrails
- Scope: reporting only; declines and redirects out-of-scope work with a friendly message.
- No direct warehouse access beyond the allowed sources; no unapproved tools or external data in the model.
- Only the report, measure, relationship or connection actually requested is touched.
- Hooks block separate report copies, force the dev folder, limit retries and require a recap before acting.

## Parameters to set first
`bi.working_mode`, `bi.workspace_dev/prod`, `bi.ui_standard.*`, `bi.allowed_data_sources`, `bi.glossary_path`, `bi.legacy_reporting_tool`.

## Where it fits
Receives prepared views from [`snowflake-de`](../snowflake-de) / [`fabric-ops`](../fabric-ops), feeds report metadata to [`nlq-model`](../nlq-model).

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

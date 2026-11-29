<p align="center"><img src="../../assets/icons/nlq-model.svg" width="96" alt="nlq-model icon"></p>

# nlq-model

> Builds, checks, publishes and loads the data dictionaries behind a natural-language-query (NLQ) semantic model.

| | |
|---|---|
| **Role in the system** | The "meaning" layer: teaches an AI query assistant what each table and metric means. |
| **Audience** | Analysts (build, check, promote) and engineers (load into the registry). |
| **Changes data?** | Analysts: writes to a shared document library with backup and log. Engineers: loads the AI registry (dev, then prod via `snowflake-de`). |
| **Requires** | `agent-charter`; recommended `bi-agent`, `snowflake-de` |
| **Reads from `org-profile.yaml`** | `nlq.*`, `snowflake.*` |

## Flow
```mermaid
flowchart LR
  PB[BI report files] --> D
  XL[Excel workbook] --> D
  LG[Legacy report inspection] --> D
  V[View + data, read-only] --> D
  D[nlq-dictionary<br/>report-analyst, data-profiler, dictionary-reviewer] --> P[nlq-promote<br/>compare, backup, log]
  P --> A[Analyst: hand-off to engineers]
  P --> E[Engineer: nlq-registry-load<br/>dev run → prod via snowflake-de]
```

## Who can do what
| Mode | Who | Does |
|---|---|---|
| analyst | `nlq.analyst_role`, no writer connection | build, check, review, promote; then notify the engineers |
| engineer | `nlq.engineer_role`, writer connection works | all of the above + registry loads in dev and prod scripts for the deployment workflow |

## Commands
`/nlq-setup`, `/nlq-dictionary`, `/nlq-promote`, `/nlq-pending`, `/nlq-load` (engineers), `/nlq-checks` (engineers).

## What is inside
- **Skills:** `nlq-model-conventions`, `nlq-dictionary`, `nlq-promote`, `nlq-registry-load`.
- **Agents:** `report-analyst` (metrics from reports), `data-profiler` (read-only data facts), `dictionary-reviewer` (independent review before promotion).
- **Scripts:** metric extraction, validation and lint, compare/promote/pull, claim-checking against the data, registry SQL generation with dry run and backups, procedure drift checks.
- **Hook:** blocks writes to the shared prod folder except through the promote scripts, and blocks direct production registry writes.

## Parameters to set first
`nlq.registry_schema`, `nlq.document_library`, `nlq.analyst_role`, `nlq.engineer_role`.

## Not in scope
Changing reports (`bi-agent`), views and pipelines (`snowflake-de`, `pipeline-de`), Fabric items (`fabric-ops`), creating schemas/roles/grants (platform owner).

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

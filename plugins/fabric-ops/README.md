<p align="center"><img src="../../assets/icons/fabric-ops.svg" width="96" alt="fabric-ops icon"></p>

# fabric-ops

> Inspect, troubleshoot and (gated) change Microsoft Fabric items using each person's own sign-in.

| | |
|---|---|
| **Role in the system** | The Fabric operations layer between data preparation and reports. |
| **Audience** | Data engineers and analysts who own Fabric items. |
| **Changes data?** | Yes, but every change is planned, announced and confirmed; high-risk deletes are always done by hand. |
| **Requires** | `agent-charter` |
| **Reads from `org-profile.yaml`** | `fabric.*`, `environments.*` |

## Capabilities
| Area | What the agent does |
|---|---|
| Warehouse | Find views/tables, read definitions, create/alter views and tables, `CTAS`, `INSERT … SELECT`, guarded `UPDATE`/`DELETE`/`MERGE` (WHERE required). DROP/TRUNCATE are drafted for a human. |
| Lakehouse | Table load/optimize/vacuum, views on the SQL endpoint, Spark notebook runs |
| Eventhouse (KQL) | Queries and `.show`; gated create/alter and ingest. `.drop` and `.set-or-replace` by hand |
| Errors | `/check-errors` sweeps failed pipeline, notebook and dataflow runs and model refreshes across readable workspaces |
| Connections | `/connections` inventories connections and gateways and where they are used |
| Semantic models | Take over, bind gateway, change refresh schedule. Data-source or definition changes are rejected and sent to `bi-agent` |
| Root cause | Follows nested pipelines to the failing activity; reports evidence and confidence |
| Item definitions | Created and changed as files in your Git repo (`fabric.git_repo`), one confirmed commit, then the user syncs the workspace |

## Change flow
```mermaid
flowchart LR
  A([Request]) --> P[Plan] --> N[Announce impact] --> Y{User says yes?}
  Y -->|no| Stop([Stop])
  Y -->|yes| B[Backup] --> E[Execute] --> V[Verify] --> Log[(Audit log)]
  H[Drop / truncate / delete item] -.always.-> M[Manual steps document]
```

## Never, by design
Roles and permissions, stored procedures, functions, schemas, bulk loads from storage, credentials, workspace admin, reports, deleting a semantic model. The list of always-manual actions is configurable via `fabric.never_by_agent`.

## Parameters to set first
`fabric.tenant`, `fabric.git_repo`, `fabric.prod_branch`, `fabric.dev_branch`, `fabric.never_by_agent`.

## Where it fits
Between [`snowflake-de`](../snowflake-de) / [`pipeline-de`](../pipeline-de) and [`bi-agent`](../bi-agent). In the report-change workflow it handles the model-side changes the BI agent may not make.

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

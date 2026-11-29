<p align="center"><img src="../../assets/icons/snowflake-de.svg" width="96" alt="snowflake-de icon"></p>

# snowflake-de

> A senior Snowflake data engineer that works **dev first** and never writes to production silently.

| | |
|---|---|
| **Role in the system** | The warehouse layer: builds and explains the views and tables reports depend on. |
| **Audience** | Data engineers; analysts get read-only help. |
| **Changes data?** | Yes, in DEV. Any PROD write stops and is flagged for confirmation. |
| **Requires** | `agent-charter` |
| **Reads from `org-profile.yaml`** | `snowflake.*`, `environments.*` |

## The rule that shapes everything
**All changes happen in the dev database first.** Anything touching production (schema, role or object) stops for explicit confirmation. A pre-write hook enforces this mechanically as a backstop.

## How it works
```mermaid
flowchart LR
  Q([Request]) --> R[Read object: DDL + lineage]
  R --> P[Plan and recap]
  P --> DEV[(Dev database)]
  DEV --> T[Test and verify]
  T --> G{Touches PROD?}
  G -->|no| Done([Report back])
  G -->|yes| C[Flag and ask user]
  C -->|yes| PR[Promote via deployment workflow] --> Done
```

## What is inside
| Piece | Purpose |
|---|---|
| `de-conventions` | Recap before acting, scope and refusals, blast radius, plain-language closing summary |
| `snowflake-architecture` | Your layering (`snowflake.layers`), how tables are rebuilt, read-before-change, dev-sources-from-prod pattern |
| `tracing-a-column-value` | Wrong value in a column: view → table → procedure → expression walk |
| `deployment-promotion` | File-based promotion: copy to dev, backup, go live, with an audit log |
| `role-and-grants-check` | Verifies the deploy role (`snowflake.deploy_role`) holds the grants needed |
| `snowflake-auth-channels` | How the agent reaches Snowflake (MCP read-only, CLI, connector) and how to tell which is live |
| `artifact-spec-readiness` | Entry point for a handover from an AI-built prototype report; writes the data spec |
| `lineage-investigator` (agent) | Read-only; traces logic and lineage and renders a Mermaid diagram |
| Commands | `/promote-object`, `/deploy-status`, `/new-pattern` |
| `hooks/pre-prod-write` | Blocks unconfirmed production writes |

## Parameters to set first
`snowflake.account`, `snowflake.dev_database`, `snowflake.prod_database`, `snowflake.layers`, `snowflake.deploy_role`, `snowflake.deployment_workflow`, `environments.prod_write_policy`.

## Where it fits
Upstream of [`bi-agent`](../bi-agent); loaded by [`nlq-model`](../nlq-model) for production promotion; sits next to [`pipeline-de`](../pipeline-de) (which fills the warehouse).

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

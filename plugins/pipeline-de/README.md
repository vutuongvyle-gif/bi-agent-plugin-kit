<p align="center"><img src="../../assets/icons/pipeline-de.svg" width="96" alt="pipeline-de icon"></p>

# pipeline-de

> Explains and maintains how data moves from source systems into the warehouse.

| | |
|---|---|
| **Role in the system** | The ingestion layer: source systems → Azure Data Factory → warehouse. |
| **Audience** | People with data factory access (or a read-only login to a source system). |
| **Changes data?** | Dev factory: explore, edit, run. Prod factory: read-only. |
| **Requires** | `agent-charter` |
| **Reads from `org-profile.yaml`** | `pipeline.*`, `environments.*` |

## Purpose
Answers "how is X loaded?", "what feeds X?", "when does X run?" and "why is X late?" from a saved lineage graph, and offers a safe live-edit workflow for the dev factory.

## Access model (per person, never granted by the plugin)
```mermaid
flowchart TD
  S([Setup]) --> A{Factory access?}
  A -->|CONTRIBUTOR / READER| F[Full: graph, scripts, drift check, refresh]
  A -->|none| E{Source-system login?}
  E -->|yes| L[Lineage graph + read-only source tool]
  E -->|no| X[Gate blocks live use; agent tells user whom to ask]
```
The gate is a guardrail, not a security boundary: real access control stays in your cloud RBAC.

## What is inside
| Piece | Purpose |
|---|---|
| `platform-lineage` | Answers load/lineage questions from the saved graph, always stating graph date and gaps |
| `platform-refresh` | Re-collects from live systems (read-only), rebuilds and validates the graph, opens a PR for review |
| `source-db-reader` | Read-only access to a source database through a user-started session broker: named operations only, no free SQL |
| `remote-server-reader` | Read-only look at file-transfer servers through a user-started session broker |
| `adf-de` | Live workflow: check access, explore, plan and confirm, write with backup, re-verify |
| `/setup` | First-run access check and tool setup |
| Hooks | Access gate; blocks reading the large graph shards directly; session-start note on graph age |

The graph is stored as many shards and is only ever read through a query script, so it never floods the model's context.

## Parameters to set first
`pipeline.adf_dev`, `pipeline.adf_prod`, `pipeline.source_systems`, `pipeline.access_check_ttl_hours`.

## Where it fits
Upstream of [`snowflake-de`](../snowflake-de). See the [system overview](../../README.md#how-the-agents-fit-together).

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

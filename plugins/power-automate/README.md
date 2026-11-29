<p align="center"><img src="../../assets/icons/power-automate.svg" width="96" alt="power-automate icon"></p>

# power-automate

> List, explain, change, test and roll back the cloud flows **you own**, one flow at a time.

| | |
|---|---|
| **Role in the system** | Workflow automation support, independent of the data stack. |
| **Audience** | Flow owners. |
| **Changes data?** | Edits one flow at a time, only after backup, validation and a named yes. |
| **Requires** | `agent-charter`, Node 18+, signed-in cloud CLI |
| **Reads from `org-profile.yaml`** | `power_automate.*`, `environments.live_change_allowed_users` |

## Commands
| Command | What it does | Changes anything? |
|---|---|---|
| `/set-up` | First-time setup and checks | No |
| `/verify-setup` | Re-check sign-in and access | No |
| `/flows` | Your flows: on/off, live or dev, last run | No |
| `/inspect <flow>` | Plain-English explanation | No |
| `/runs <flow>` | Recent runs and why one failed | No |
| `/change <flow> <what>` | Backup → validate → your yes → verify | After your yes |
| `/test <flow>` | Safe test run with recipient check | After your yes |
| `/rollback <flow>` | Restore a backup | After your yes |

## How it keeps things safe
```mermaid
flowchart LR
  C([Change request]) --> BK[Fresh backup] --> VAL[Validate: connections, trigger, secrets untouched]
  VAL --> L[List new recipients + changed steps]
  L --> Y{Named yes, valid 10 min}
  Y -->|yes| W[Write one flow] --> VER[Verify] --> AU[(Audit log)]
  Y -->|no| S([Stop])
```
- **One flow at a time**; nothing is imported as a solution.
- **Live flows are protected**: a flow is live unless its name starts with a prefix in `power_automate.non_live_prefixes`. Only people listed in `environments.live_change_allowed_users` can change live flows; everyone else edits their dev copy and hands over the validated file.
- **Never**: connections, sharing, ownership, creating/deleting flows, solution import/delete, admin settings.

## Parameters to set first
`power_automate.environment`, `power_automate.non_live_prefixes`, `power_automate.confirmation_ttl_minutes`, `environments.live_change_allowed_users`.

## Known limits
Flows whose connections are run-only-user provided cannot be started by the agent. Only one environment is covered at a time.

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

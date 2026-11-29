<p align="center"><img src="../../assets/icons/agent-office.svg" width="96" alt="agent-office icon"></p>

# agent-office

> A live 3D "office" that shows which agent is working, what it hands over, and when it needs you.

| | |
|---|---|
| **Role in the system** | Observability and human-in-the-loop view across all agents. Optional. |
| **Audience** | Anyone running multi-agent tasks. |
| **Changes data?** | No. It listens to events and writes only to its own local folder. |
| **Privacy** | Runs on your own computer only (loopback address); nothing is uploaded. |
| **Reads from `org-profile.yaml`** | `office.mode` |

## What you see
- Each plugin has a **desk**; a slash command or skill puts that desk on the job.
- Sub-agents **walk to their own desks**; handoff files appear as **walks between desks**.
- Plain-English status per desk and speech bubbles for replies.
- An **amber desk with a sign** whenever the agent is waiting for your OK or an answer.

```mermaid
flowchart LR
  CC[Agent host hooks] -->|events, no model tokens| EM[office-emit]
  EM --> RL[Local relay 127.0.0.1]
  RL --> UI[3D office page in browser]
  RL --> REC[(Recordings, auto-pruned)]
  UI -.optional form.-> CC
```

## Commands
| Command | Effect |
|---|---|
| `/office on` / `off` / `ask` | Always open / never open / ask once per session (default) |
| `/office open` | Open now, e.g. to replay a run |
| `/office form on` | Answer agent decisions on the office page |
| `/office status` | Show settings |
| `/bo-convert`, `/new-report` | Team flows that hand work between desks |

## Cost and data
Ordinary sessions add no tokens (hooks forward events without the model). Team flows use more tokens because each desk agent works in its own context. Recordings contain file names and snippets of prompts and SQL, so keep the folder out of cloud-synced storage; old recordings are pruned automatically.

## Structure
`hooks/` event wiring, `agents/` desk agents, `commands/`, `app/` (page, relay, settings CLI, example runs; open-source 3D library bundled), `tests/`.

> **Status:** early release. **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

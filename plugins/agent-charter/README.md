<p align="center"><img src="../../assets/icons/agent-charter.svg" width="96" alt="agent-charter icon"></p>

# agent-charter

> The shared rulebook and team lead for every other agent.

| | |
|---|---|
| **Role in the system** | Foundation. Every other plugin declares it as a required companion. |
| **Audience** | Everyone using any agent; maintainers who evolve the rules. |
| **Changes data?** | No. It only shapes behaviour and routes work. |
| **Reads from `org-profile.yaml`** | `org.locale`, `governance.*` |

## Purpose
Domain agents (BI, Snowflake, Fabric, ...) differ in tools but should behave the same way. The charter holds those common rules in **one place**, so they cannot drift between plugins:

- 🧠 **Think before acting**: recap the request and the intended change first.
- ✂️ **Minimal, surgical changes**: touch only what was asked (blast-radius rule).
- ✅ **Confirm the done-state** before starting, and report back in plain language, including what was *not* done.
- 🗣️ **Plain workplace English** in the locale set in the org profile.

No platform specifics live here. Those stay in each domain plugin.

## How it works
```mermaid
flowchart LR
  U([User request]) --> TL{Team lead}
  TL -->|single system| P1[One domain agent]
  TL -->|spans systems| WF[Workflow a / b / c]
  WF --> H1[Agent 1] -->|handoff block| H2[Agent 2] -->|handoff block| H3[Agent 3]
  C[(Charter rules)] -.applies to.-> P1
  C -.applies to.-> H1
  C -.applies to.-> H2
  C -.applies to.-> H3
```

1. **Charter skill** is loaded alongside any domain skill and applies its rules to every task.
2. **Team lead skill** starts from a plain-English request or `/team [request or run folder]`. A routing table maps the request to a workflow or a single home plugin. If nothing fits, it says so, proposes a short plan and waits for a yes.
3. **Handoff contract** defines how one plugin hands work to the next: a run folder, ordered handoff files, a `## Handoff` block written by every step, and stages tracked in a status file. The lead stops on `stop` or `needs the user`.
4. **Lessons**: `/propose-lesson` lets any team member suggest a reusable lesson. The agent drafts it, shows it, and only after a yes opens a pull request for the reviewer.

## What is inside
| Part | Purpose |
|---|---|
| `skills/agent-charter` | The behavioural rules |
| `skills/team-lead` | Routing and workflow running |
| `workflows/` | Default multi-plugin orders (e.g. legacy-report conversion, new report from existing, report change needing a model change) |
| `reference/handoff-contract.md` | The handoff format |
| `skills/agent-learnings` | Curated known lessons applied on every task |
| `scripts/next-step.js` | Read-only helper that suggests the next step and flags contract mismatches |

## Parameters to set first
`org.locale`, `governance.recap_before_acting`, `governance.retry_limit`, `governance.lessons_repo`, `governance.lesson_reviewer`.

## Where it fits
The charter sits underneath everything else. See the [system overview](../../README.md#how-the-agents-fit-together).

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

<p align="center"><img src="../../assets/icons/agent-maintainer.svg" width="96" alt="agent-maintainer icon"></p>

# agent-maintainer

> Maintainer-only: turn what the agents learn into reviewed improvements.

| | |
|---|---|
| **Role in the system** | The feedback loop. Agents log learnings; the maintainer reviews them and drafts plugin changes. |
| **Audience** | The system maintainer only. Analysts do not install it. |
| **Changes data?** | Reads a learnings store; drafts prompts; uploads the approved lessons file. |
| **Reads from `org-profile.yaml`** | `governance.lessons_repo`, `governance.lesson_reviewer` |

```mermaid
flowchart LR
  A[Agents detect repeated mistakes] --> S[(Learnings store)]
  S --> N[Weekly digest to team]
  N --> R[/review-learnings/]
  R -->|accept| P[Draft change prompt] --> PR[Reviewed PR to the plugin repo]
  R -->|reject| X([Close])
  PR --> L[Sync known lessons] --> A
```

## Use
- `/review-learnings` lists open suggestions; with an id it reviews one.
- `/review-learnings health` checks whether logging is actually happening.
- A sync script publishes the approved lessons file after a charter release.

## Setup
A small maintainer config file records the learnings store connection, the local plugin-repo clone and where drafted prompts go. A template is printed when it is missing.

## Why it is separate
Plugin changes are gated by the repo: only the maintainer changes the plugins. This keeps the shared rules reviewed and consistent.

> **Documentation only:** this folder contains only this README. The skills, hooks, scripts and reference data are not published because they contain confidential company information.

# Select a worker by capability

Check the actual roster, role, tools and restrictions for this repo. Project definitions can shadow user agents. Prefer the first compatible choice; omit `agent` for OMP's generic default only if that default is appropriate. If no permitted worker fits, work inline and disclose lost independence. Role aliases below belong to agent definitions, not per-call selectors.

| Assignment | Preferred when available | Fallback | Effort if needed |
|---|---|---|---|
| Decisions, contracts, coordination, integration | lead | — | session |
| Locate unfamiliar files, extract facts | `scout` | lead | lo |
| Design, architecture, advisory analysis only | `architect` (@architect) | generic read-only by instruction | med/hi |
| Investigate, argue and score one hypothesis | `researcher` (@research) | generic read-only by instruction | med/hi |
| Code, UI, API, infrastructure, contract-file edits | `implementer` (@implement) | generic | med |
| Behavioral tests and debugging test failures | `tester` (@test) | generic | med |
| Mechanical edits with fixed solution | `sonic` | lead | lo |
| Independent critique, evaluation or review | `reviewer` | fresh read-only analyst or lead with disclosure | med/hi |
| Trust boundaries and resilience | `security-reviewer` | `reviewer` | med/hi |

Use `scout`/`sonic` only for retrieval or mechanical work, never to judge proposals. Use the lead for easy questions. A read-only architect advises, never owns files. No `write` means no outbound peer messages; it is not a sandbox: shell-capable workers can still modify files. Require read-only actions for analysis. Use a non-writing specialist or work inline when that boundary cannot be trusted.

Default to configured roles. Use `effort` lo/med/hi only if exposed; respect configured ceilings, prefer default effort unless there is a reason to override. Only use `model` if the live task schema offers it, per-call routing is on, there is a material benefit and no agent override or level-pinned mention conflict. Use one exact approved, available `provider/model-id[@upstream][:level]`, never a glob, alias or guessed ID. A pinned level supersedes effort. Respect user model tags; if an explicitly requested model is unavailable, report it rather than silently substituting. Omit unavailable controls. Never change settings. `tools` is not a permission filter; omit it for these workflows.

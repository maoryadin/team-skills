# Execution

## Roles (spawn only what the plan needs)
| Role | Owns | Agent / effort |
|---|---|---|
| Architect | advises only (contracts, boundaries, design); never writes files | `architect` `hi` or lead |
| UI Engineer | components, styling, client state, accessibility | `implementer` `med` |
| Business Logic Engineer | domain rules, state machines, validation | `implementer` `med` |
| API Integration Engineer | clients, endpoints, serialization, caching | `implementer` `med` |
| Infrastructure Engineer | build, config, CI, packaging, migrations | `implementer` `med` |
| Test Engineer | tests against the contract, fixtures, regression cases | `tester` `med` |
| Integration Engineer | wiring slices together | usually the lead |
| Mechanical edits | renames, boilerplate across many files | `sonic` `lo` |

Agent kinds are used when the live schema offers them; otherwise use the generic `task` agent with the same role text. No `task` tool → lead does the work solo. Concurrency: at most 6 unless the user explicitly allows more; honor a positive runtime limit (0 = unlimited).

Adapt role responsibilities to the detected stack (`skill://team/references/stack-adaptation.md`).

## Worker batch template
`context` (shared):
```
Goal: <feature> in <repo>. Acceptance criteria: <AC list>.
Conventions: <patterns to follow, utilities to reuse, test style>.
Contracts: <inline, or local://team-contracts.md>.
Ownership map: <Agent → paths>. Shared files and their owner: <…>.
Pre-existing user changes (never revert or reformat): <paths>.
Applicable instructions (copied explicitly, incl. nested AGENTS.md for owned paths): <rules>.
Rules: you are a worker led by the main agent. Edit only your own paths. Do not spawn agents, load skills, commit, push, reset, stash, checkout or clean. No new dependencies or unrelated refactors. If a contract must change, message its owner (write agent://<owner>) or report it to the lead (plan mode or no messaging: report only; lead relays); do not change it unilaterally. Run your verification before reporting.
Honor the supplied schema. Otherwise report STATUS (done/partial/blocked) · CHANGES (path — what) · EVIDENCE (commands → results) · DECISIONS or TEST FAILURES · RISKS.
```
Per-item `task`: objective, owned paths, the contract pieces it implements or consumes, acceptance, verification command. `solutionSpace` describes openness (`one fix: guard in parse(), location given` vs `design open within slice`), not size.

## Isolation
- Default to disjoint writes in the shared checkout. Only for requested isolation, check `omp config get task.isolation.enabled` and the live task schema. If disabled or `isolated` is absent, skip merge/apply checks. Otherwise verify effective `task.isolation.merge` and `task.isolation.apply` including session overrides. Require compatible Git, patch mode and known apply policy; branch mode can commit and stash. If required isolation is unavailable or unsafe, stop and report the blocker.
- With patch mode verify the applied result (`task.isolation.apply: true`) or report retained artifacts. Never land an apply-off patch without explicit user authorization.
- Isolated workspaces snapshot the current tree, including uncommitted user changes; the patch carries only the worker's delta.
- Not available in plan mode or outside Git. Fallback: disjoint scopes, one owner per shared file, serialize conflicting edits. Ownership stays disjoint in every mode.
- Do not combine isolated and non-isolated writers on the same paths.

## Coordination during execution
- Workers message each other directly only for contract changes, hand-offs and blockers (format in `skill://team/references/communication.md`).
- The lead answers blocked workers promptly; it does not relay routine chatter.
- A worker that drifts outside its scope is stopped or corrected with one message; repeated drift → kill and reassign.
- Do not let two workers implement the same helper: name the owner of shared utilities in the plan.

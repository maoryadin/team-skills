# Running parallel research

## Agent kinds
- `scout` — fact retrieval only (find, list, quote). Never analysis or recommendation.
- `researcher` — analysis of one hypothesis: reads code/docs/source, runs temp-dir experiments.
- `architect` — design and advisory directions (structure, contracts, migration).
- `reviewer` — Critical Evaluator, cross-check only.
- `task` — read-only fallback (by instruction) when a kind is unavailable; paste the kind's rules into it.
Where the schema allows, run agents without inherited memory, skills or history beyond `context`.

## Direction roles (choose by the question; each must own a different hypothesis)
| Role | Investigates | Agent |
|---|---|---|
| Existing Architecture Specialist | extending what the repo already does; migration-free path | `architect` (facts first via `scout` if large) |
| Alternative Architecture Specialist | a structurally different design or library | `architect` (design) or `researcher` (docs/source, prototype in temp) |
| Performance Specialist | throughput, latency, memory; measured, not guessed | `researcher` (needs shell) |
| Simplicity Advocate | the least-code / least-moving-parts option, incl. "do nothing" | `researcher` |
| Reliability Specialist | failure modes, recovery, operational burden | `researcher` |
| Critical Evaluator | cross-evaluation after the blind round only | `reviewer` |

Do not pair two agents on the same hypothesis. Do not give an agent the job of "research everything".

## Batch template
`context` (shared):
```
Research question: <…>   Decision it informs: <…>
Evaluation criteria (fixed, weighted): <list>
Constraints: <stack, versions, compatibility, budget>
Relevant code: <paths>
Applicable AGENTS.md rules: <copied, or "none">
Rules: read-only for project files. Run commands only in a temp dir outside the project (mktemp -d) on minimal copies; no project scripts/builds/tests/installs, no credentials; delete it when done. Work independently: do not message other agents or read their outputs. Do not spawn agents or load skills. Never invent benchmarks or citations; label each claim FACT (with evidence), ASSUMPTION or OPINION.
Honor the supplied schema, otherwise report (≤ ~500 words):
  STATUS: done | partial | blocked
  DIRECTION: <name>
  PROPOSAL: what the approach is, concretely, for this repo
  EVIDENCE: strings — file:line refs, doc/source URLs, experiment commands + output
  ASSUMPTIONS: strings
  RISKS: strings — failure modes, migration, operational, reversibility, unknowns that would change the conclusion
  SCORES: per criterion {criterion, score 1–5, reason}
```
Per-item `task`: the direction to develop and argue for, with any starting pointers. `solutionSpace`: e.g. `one hypothesis to develop: cache in-process; evidence open`.

## Evidence rules
- Repository claims cite `path:line`. Library/API claims cite official docs or source at the version in use (check the lockfile).
- Experiments: minimal, reproducible, with the exact command and output. Safe temp only (`mktemp -d` outside the project, minimal copies, removed afterwards); never isolated worktrees with apply on, never the user's tree, never project build/test/install commands.
- Benchmarks only when actually run, with environment noted; otherwise state "not measured".
- Web search results are leads, not evidence, until the primary source is read.

## Cross-check (bounded; separate from the blind round)
Runs once, only after all blind reports are collected.
1. Write `local://research-digest.md`: anonymized proposals A/B/C with their claims and evidence.
2. Option a: when messaging is available outside Plan Mode, reuse the original workers with `write agent://<id>`: "Challenge the strongest competitor and defend or revise yours. ≤200 words." Otherwise the lead compares evidence inline. Never restart all directions.
3. Option b (complex decision): one `reviewer` evaluator with the digest and the criteria, asked to find disqualifying flaws and score independently.
4. No second round. Remaining disagreement goes through the resolution rules below.

## Resolving conflicts (reproducible)
Record in the report which rule decided each conflict:
1. A hard constraint violation with evidence disqualifies.
2. Evidence rank: command output > code read at `path:line` > official docs/source > agent report. Higher rank wins.
3. Equal rank: run the smallest experiment in temp that discriminates, and cite command and output.
4. Still unresolved or too costly: score the claim as assumption (lowest supported score), list it under "Remaining uncertainty". No voting or averaging.
Scores are the lead's, derived from the fixed criteria and weights; never change weights after results without saying so.

## Stop rules
Stop a direction when it is disqualified by a hard constraint with evidence. Do not extend research to gather more support for an already-decided question. Unknowns that do not change the recommendation go to "Remaining uncertainty", not to more agents.

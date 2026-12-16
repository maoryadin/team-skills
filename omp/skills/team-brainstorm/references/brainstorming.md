# Brainstorming with perspective agents

## Agent roles
- `scout` — fact retrieval only (locate files, list existing features, quote docs). It does not design, judge or recommend.
- `architect` — design and advisory: boundaries, data model, fit, migration, feasibility.
- `researcher` — analysis: evaluates a hypothesis, prior art, risks, unknowns.
- `reviewer` — Critical Challenger.
- `task` — read-only fallback (by instruction) when a kind above is unavailable; paste the role's rules into the task.
Agents are independent: where the schema allows, no inherited memory, skills or history beyond `context`.

## Perspectives (pick 2–4 that matter for this idea)
| Perspective | Lens | Agent |
|---|---|---|
| Product Engineer | user value, scope, MVP slice, success metrics | `researcher` |
| UX Specialist | flows, states (empty/loading/error), discoverability, accessibility | `researcher` |
| Software Architect | fit with existing architecture, data model, boundaries, migration | `architect` |
| Technical Feasibility Analyst | effort, risks, dependencies, unknowns, prior art in the repo | `researcher` (facts gathered first by `scout` if large) |
| Critical Challenger | attacks assumptions, unnecessary requirements, complexity; argues for doing less | `reviewer` |

Skip UX for headless work; skip Architect when the idea is local to one module; the Challenger is always included once you spawn anyone.

## Blind round template
Each perspective gets the same `context` and its own task; none sees another's output or your preferred approach.
`context` (shared):
```
Idea: <one paragraph, as the user stated it>
Underlying objective (lead's reading): <…>
Known constraints / assumptions: <…>
Relevant code: <paths>
Applicable AGENTS.md rules: <copied, or "none">
Rules: read-only — do not modify files. Work independently: do not message other agents or read their outputs. Do not spawn agents or load skills. Keep the report under ~400 words.
Report:
  PERSPECTIVE: <name>
  KEY INSIGHTS: 3–5 bullets, each with evidence (file:line or reasoning)
  PROPOSED APPROACH: shortest description that conveys it
  REQUIREMENTS I'D KEEP / DROP: with reasons
  RISKS & EDGE CASES: …
  QUESTIONS THAT CHANGE THE DESIGN: …
```
Per-item `task`: the perspective's lens and its 3–5 guiding questions. `solutionSpace`: e.g. `design open; several viable product shapes`.

Critical Challenger task: "Assume the idea as stated is over-scoped. Identify the weakest assumptions, requirements that do not serve the objective, and the smallest version that still delivers the objective. Name what evidence would change your mind."

## Synthesis
1. Lay out all reports; tag each claim: fact (evidence shown), assumption, opinion.
2. Merge duplicates; keep minority insights that carry evidence.
3. Build 2–3 approaches that differ in kind (scope, architecture or interaction model), including the simplest viable one.
4. Requirement triage: must (objective fails without it) / should / could / drop.
5. Compare approaches against the objective, constraints, cost and risk; choose; record why.

## Resolving conflicts (reproducible)
Apply in order and record which rule decided each conflict:
1. A hard constraint or a fact with evidence beats an assumption or opinion.
2. Of two evidenced claims, prefer the higher evidence rank (command output > code read > docs > report).
3. Still tied: choose the option that is smaller in scope and easier to reverse.
4. Still unresolved: record as an open question with who can answer it. No voting, no averaging.

## Bounded cross-check (optional, high-stakes only)
Separate from the blind round, and run once: give the draft proposal to one fresh Challenger `reviewer` task, ≤200 words: strongest attack, what would change the choice. Apply or record its points, then finalize. If the runtime offers messaging and not in plan mode, `write agent://<id>` to the original Challenger is equivalent; otherwise a new task, with you relaying.

## Guardrails
- No implementation plans beyond what feasibility judgment needs.
- Do not extend a straightforward request into a process; a two-line idea can get a half-page proposal.
- Do not invent user research, metrics or constraints; label them assumptions.

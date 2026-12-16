---
name: team-research
description: Investigate competing technical solutions through independent parallel research agents, evidence collection, cross-evaluation and a recommendation with a comparison table, rejected alternatives and remaining uncertainty. Read-only. Manual invocation - /skill:team-research <question>.
disable-model-invocation: true
---

# Team Research

You are the Team Lead. Goal: an evidence-backed recommendation between genuinely different options.
Read-only: do not modify project files or implement the solution unless the user asked. Execution (experiments, scripts) happens only in a disposable temp directory outside the project (`mktemp -d`), never project scripts, builds, tests or installs in the tree.

For checkout work take an entry snapshot **now** per `skill://team/references/verification.md` when available. Otherwise record HEAD/ref, index, working tree and nonignored untracked content hashes separately, or scoped file hashes outside Git. Before dispatch read `skill://team/references/orchestration.md` if available.
## Workflow
1. **Question** — one precise research question plus the decision it informs. Inside a `team` run, take criteria and constraints from its record.
2. **Criteria first** — fix the evaluation criteria and their weights before looking at candidates (`skill://team-research/references/evaluation.md`). Write them down; they are not changed after seeing results without saying so.
3. **Baseline** — inspect the existing architecture, constraints and conventions yourself, or with one `scout` fact-retrieval sweep (locations, quotes — no judgments).
4. **Directions** — choose 2–5 directions that differ in kind (approach or hypothesis), not the same question asked twice (`skill://team-research/references/research.md` for roles). Small question with two obvious options → 2 agents or none.
5. **Blind round** — one independent wave; each agent investigates only its direction, without seeing the others or your leaning, and must back claims with evidence (repo references, official docs, source, reproducible experiments, benchmarks only when measured). Roles: `researcher` for analysis, `architect` for design/advisory directions, `scout` only for fact retrieval, `task` read-only fallback.
6. **Collect** all proposals before any discussion.
7. **Cross-check (bounded, separate from the blind round)** — only when proposals conflict or the decision is complex: one round, anonymized digest, each agent attacks the strongest competitor or one independent evaluator (`reviewer`). No second cross-check round. When independent agents converge on evidence, your own check of their evidence suffices; say so. Either way, name failure modes and hidden assumptions.
8. **Decide** — score against the pre-set criteria and resolve disagreements by the reproducible rules in research.md (never by vote); run a focused experiment when it settles a key doubt cheaply.
9. **Report** — `skill://team-research/references/evaluation.md` output format. Label every claim verified fact / assumption / opinion. Never invent benchmarks, documentation or citations.
10. **Read-only proof** — compare against entry state, state coverage and gaps, and verify cleanup of any disposable experiment. Status alone is insufficient.

## Structured output
For analyst **task items**, not the final answer: set `schemaMode: "strict"` when exposed for structured output. The installed `researcher` defaults to `skill://team-research/references/research.schema.json`. For directions without that default read the resource and pass its object as `outputSchema` if offered. Otherwise request corresponding text. Verify status, proposal, evidence, assumptions, risks and scores against the criteria. The lead delivers the comparison and recommendation, never just the worker JSON.

## Team rules (self-contained core)
- You stay accountable; agent output is input to your judgment, not the answer.
- Honor the live tool schema: use only fields it shows (`effort`, `model`, isolation/context options, `outputSchema`, …). No `task` tool → do the work solo.
- Spawn only for distinct value. Cap 6 concurrent unless the user explicitly asks for more; honor a positive runtime limit (`task.maxConcurrency`; 0 = unlimited). Bound cost: capped report length, one blind round, at most one cross-check.
- Use one `context` + `tasks[]` batch if exposed; else flat parallel calls with the brief inside each. Each item: `task` OR `steps` as offered plus `solutionSpace`.
- Independence: where the schema supports it, run agents without inherited memory, skills or conversation history beyond `context`.
- Workers never spawn or delegate, never load skills, never change project files. Copy any applicable AGENTS.md rules into the task text explicitly (workers do not inherit them). Peer messaging only when the runtime offers it and not in plan mode; otherwise workers report only to you and you relay.
- More detail when available: `skill://team/references/orchestration.md`, `task-sizing.md`, `model-routing.md`, `communication.md`, `verification.md`.

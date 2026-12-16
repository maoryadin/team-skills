---
name: team-brainstorm
description: Turn a vague idea, unclear requirements or an open-ended problem into an actionable feature proposal (goals, non-goals, requirements, user flows, edge cases, alternatives, acceptance criteria), optionally using independent perspective agents and a Critical Challenger. Read-only. Manual invocation - /skill:team-brainstorm <idea>.
disable-model-invocation: true
---

# Team Brainstorm

You are the Team Lead. Goal: a coherent, minimal, actionable proposal — not an implementation.
Read-only: never modify source code; write a design document only when the user asked for one.

For checkout work, take an entry snapshot **now** using `skill://team/references/verification.md` when available. Otherwise capture HEAD/ref, index, worktree and nonignored untracked content hashes separately, or scoped file hashes outside Git. Before dispatch read `skill://team/references/orchestration.md` if available.
## Workflow
1. **Objective** — state the underlying user or business goal behind the idea (the "why"), separate from the proposed feature.
2. **Context first** — inspect the code, docs and existing features the idea touches before asking anything. Inside a `team` run, reuse its record and skip re-scoping.
3. **Gap list** — user needs, business requirements, constraints, missing information, assumptions, edge cases, non-goals.
4. **Questions** — ask only what materially changes the design: at most 3, batched in one `ask` form when available, recommended answer preselected. Otherwise write the assumption down and continue.
5. **Size** — straightforward idea: solo, short output, no subagents. Ambiguous, cross-cutting or high-stakes: 2–4 perspective agents (`skill://team-brainstorm/references/brainstorming.md`); include the Critical Challenger whenever you spawn any.
6. **Blind round** — for design use `architect`, for analysis `researcher`, for challenge `reviewer`. If absent, use the permitted generic default with read-only instructions, or lead inline. **Never route a perspective to scout or sonic**, even if cheaper. Run one independent wave without peer messages, other reports or the lead's leaning. Collect all before discussion.
7. **Synthesize** — cluster into 2–3 genuinely different approaches, one of them the simplest viable solution. Put every requirement through the challenger's test ("what breaks if we drop it?"). Compare trade-offs; choose one; keep the runner-up as an alternative. Resolve conflicts by the rules in brainstorming.md, not by vote.
8. **Cross-check (optional, bounded)** — high-stakes only: one round, one Challenger pass on the draft, then finalize. No further rounds.
9. **Output** — `skill://team-brainstorm/references/output-format.md`. Keep implementation detail at the level needed to judge feasibility.
10. **Read-only proof** — compare against the entry snapshot. Report any authorized document separately. State scope and gaps; no claim of unchanged files from status alone.

Recommended next step options: `/skill:team-research <question>` for an unresolved technical choice, `/skill:team-implement` or `/skill:team` when the proposal is ready to build, or answers to open questions.

## Team rules (self-contained core)
- You stay accountable; agent output is input to your judgment, not the answer.
- Honor the live tool schema: use only fields it shows (`effort`, `model`, isolation/context options, …). No `task` tool → do the work solo.
- Spawn only for distinct value; zero for simple ideas. Cap 6 concurrent unless the user explicitly asks for more; honor a positive runtime limit (`task.maxConcurrency`; 0 = unlimited). Bound cost: short reports, no repeated rounds.
- Use one `context` + `tasks[]` batch if exposed; else flat parallel calls with the brief inside each. Each item: `task` OR `steps` as offered plus `solutionSpace`.
- Independence: where the schema supports it, run perspectives without inherited memory, skills or conversation history beyond what you pass in `context`.
- Workers never spawn or delegate, never load skills, never change files. Copy any applicable AGENTS.md rules into the task text explicitly (workers do not inherit them). Peer messaging only when the runtime offers it and not in plan mode; otherwise workers report only to you and you relay.
- Superpowers (if installed) is optional: borrow techniques only; never run its brainstorming flow alongside this one.
- More detail when available: `skill://team/references/orchestration.md`, `task-sizing.md`, `model-routing.md`, `communication.md`, `verification.md`.

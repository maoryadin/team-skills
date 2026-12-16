---
name: team-implement
description: Plan and deliver a feature or fix with domain owners, optional Git patch isolation, independent review and repository checks. Manual invocation - /skill:team-implement <feature>.
disable-model-invocation: true
---

# Team Implement

Lead the change. Preserve user work; never stage, commit, push or open a PR unless requested. Plan Mode stops before edits. If inside `team`, reuse prior discovery and let the same lead own Stage E once.

## A — Understand and protect
Read applicable root and nested AGENTS.md, conventions, dependencies, tests and check scripts. Establish acceptance criteria. Before writing use `skill://team/references/verification.md` if available; otherwise capture HEAD/ref, index, working tree and nonignored untracked content hashes separately. Keep private preimages outside the project for dirty paths that may overlap. Avoid overlap if unsafe. Reuse a valid baseline. Adapt to detected technologies (`skill://team/references/stack-adaptation.md` when relevant).

## B — Plan
For straightforward work stay inline with a short plan. Otherwise read `skill://team-implement/references/planning.md`: objective, files, owner, dependencies, acceptance and verification per task. Settle interfaces, critical path, shared owners and parallel waves. Ask only for material choices the evidence cannot resolve.

## C — Execute
Before delegation read `skill://team/references/orchestration.md` if available and `skill://team-implement/references/execution.md`. Prefer `architect` for advice only, `implementer` for code, `tester` for tests; use the permitted generic default with matching restrictions when a role is absent. No task tool → solo. Critical rules even without shared skills:
- Disjoint domains and exclusive paths in every mode. Pass applicable AGENTS.md rules explicitly per worker. No spawning, skill invocation, staging, commits, pushes, stash/reset/checkout/clean or unrelated changes. Reuse existing abstractions. No settings changes.
- Honor live schema. One wave per set of independent tasks: `context` + `tasks[]` only when exposed; otherwise parallel flat calls, brief inside each. Use `task` or `steps` as offered and `solutionSpace`. Six concurrent unless explicitly larger, honor smaller positive runtime limits (0 unlimited). One targeted follow-up for a blocked assignment, then lead resolves. Peer coordination only when supported, otherwise report through lead.
- For requested or useful isolation first check `omp config get task.isolation.merge` and `omp config get task.isolation.apply` or equivalent effective values. Use `isolated: true` if exposed in compatible Git with confirmed patch mode and known apply policy. Unknown or branch mode → omit and serialize conflicts; stop if isolation was mandatory. Never bypass apply-off.
- With structured output, set `schemaMode: "strict"` per worker when offered. Installed `implementer` and `tester` default to `skill://team-implement/references/implementation.schema.json` and `skill://team-implement/references/test.schema.json` respectively. For substitutes without matching defaults read and pass the appropriate schema object as `outputSchema` if offered. Else request equivalent text (status, changes, evidence, risks, decisions or failures). Verify output and artifacts yourself.

## D — Integrate
Use `skill://team-implement/references/integration.md`. Check merged files vs original preimages including new files, user work, ownership, shared contracts, duplication and criterion coverage. Report retained patches separately from integrated work.

## E — Verify and report
Standalone: use `skill://team-review` for one independent review of substantial or risky changes, even small diffs (fallback: fresh reviewer or disclose inline review). In a `team` run the parent owns that review. Fix confirmed issues only, two repair rounds maximum, recheck affected behavior after the last edit. Report decisions, changed paths, actual focused repo checks and outcomes, proven baseline failures separately, limitations and remaining risks.

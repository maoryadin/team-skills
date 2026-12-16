# Technical planning

## Inputs to collect (Stage A)
- Instructions: every applicable AGENTS.md (root and nested), CONTRIBUTING, lint/format configs.
- Structure: entry points, module boundaries, where similar features live (copy their shape).
- Conventions: naming, error handling, state management, test style and location.
- Dependencies: versions in the lockfile; prefer what is already installed.
- Tests: framework, helpers, fixtures, how to run one file.
- Working tree: `git status --short`, `git diff --stat`; note files the user already changed.
- Checks: exact commands for type check, lint, unit/integration tests, build.

## Plan format
```markdown
### Acceptance criteria
- AC1 … (testable)

### Contracts (settled before parallel work)
- `TypeName` / endpoint / event / schema — shape — owner — location

### Tasks
| ID | Objective | Files (write) | Owner | Depends on | Acceptance | Verification |
|----|-----------|---------------|-------|------------|------------|--------------|
| T1 | … | src/a/** | Lead | — | … | `npm test -- a` |

### Critical path
T1 → T3 → T5

### Waves
W0 (lead): contracts/scaffold · W1 (parallel): T2, T3, T4 · W2 (lead): integrate + verify
```

## Rules
- Brief for straightforward work: acceptance criteria + 2–5 bullet steps; no table.
- Contracts first: anything two tasks share (types, function signatures, API payloads, file ownership) is written down — often as real code stubs by the lead in W0 — before W1 starts.
- Domain ownership: a task owns a coherent slice (e.g. "data layer for X", "UI for X", "tests for X"), not a single file or function.
- Each task lists the files it may write; overlap between tasks in the same wave is a plan bug in every mode (isolated or not) — fix it, or assign the shared file to one owner and let others request changes. The Architect role advises and owns no paths.
- Snapshot dirty files as private preimages (outside the repo) before spawning; note applicable nested AGENTS.md per task so it can be passed to the worker.
- Critical path: start it first; keep the lead free to unblock it.
- Tests: either each domain owner writes tests for its slice, or a Test Engineer works against the contract in parallel — not both.
- Decisions that need the user: high-impact architecture, data migrations, public API changes, irreversible operations. Ask once, with a recommended option.
- Do not plan speculative extensibility, unrelated cleanups or new dependencies the acceptance criteria do not need.

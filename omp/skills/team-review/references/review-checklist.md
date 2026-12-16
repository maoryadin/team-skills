# Review lenses

Assign a lens only when the change gives it something to review. Each reviewer reads the diff plus enough surrounding code (callers, callees, types, tests) to judge behavior; findings must survive that context.

## Correctness
Functional correctness against the stated intent · business rules · edge cases (empty, null, boundaries, unicode, time zones, large inputs) · race conditions and ordering · error handling and propagation · missing requirements · regressions for existing callers.

## Architecture
Separation of concerns · fit with existing conventions and layers · unnecessary abstraction or indirection · duplication of existing utilities · API design (naming, shape, backward compatibility) · coupling and dependency direction.

## Performance
Unnecessary computation or allocation in hot paths · N+1 queries / request waterfalls · rendering behavior (re-renders, layout thrash) · memory leaks (listeners, timers, caches without bounds) · network request count and caching · resource management (handles, connections, streams).

## Security and reliability
Permission and trust boundaries · input validation and output encoding · injection (SQL, shell, path, template) · secrets and sensitive data in code, logs, errors · authn/authz checks on new paths · failure recovery, retries with bounds, timeouts · unsafe assumptions about environment or input.

## Testing
Missing regression coverage for changed behavior · assertions that do not check the behavior (tautologies, snapshot-only) · brittle tests (timing, order, implementation details) · untested failure paths introduced by the change · tests that pass for the wrong reason.

## Frontend and UX (when UI changes)
Accessibility (roles, labels, focus order, keyboard, contrast) · loading, empty and error states · responsive behavior · interaction consistency with the design system · state synchronization between views, caches and URL.

## Stack-specific lenses
Apply only what the repo uses: `skill://team/references/stack-adaptation.md` (React/TS, TanStack Query, XState, Electron, backend, CLI, testing). If unavailable, derive stack concerns from the repo's own conventions and configs.

## Reviewer batch template
Shared brief (batch context or included in each flat call):
```
Review scope: <target, exact before/after versions or full files>. Evidence: <scoped diff or paths>. Intent: <…>. Applicable AGENTS.md rules: <explicit constraints>.
Rules: strictly read-only (do not edit files, do not run commands that modify the repo). Work independently: no messages to other agents, do not read their outputs. Do not spawn agents or load team-* skills.
Report only defects you can support with code evidence. No style preferences. Zero findings is a valid result.
Honor your native report format if defined; give the evidence and attribution in each finding body. Otherwise use the supplied schema or equivalent text: STATUS (done/partial/blocked), EVIDENCE, RISKS and FINDINGS (may be empty). Per finding: SEVERITY (Critical/High/Medium/Low) · CONFIDENCE (High/Medium) · LOCATION file:line · PROBLEM · SCENARIO (input/sequence → wrong result) · IMPACT · ATTRIBUTION (before vs after or in-scope existing file) · FIX.
```
Per-item `task`: the lens checklist and the files most relevant to it. `solutionSpace`: `defects unknown; review lens <X>`.
For native reviewer reports use file_path and line_start/end for location, title/body for candidate and evidence, priority 0–3 for initial triage only. Reassess severity and confidence per `skill://team-review/references/severity.md`. Do not infer clearance from overall_correctness alone or invent missing fields.

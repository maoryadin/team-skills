# Team sizing and cost

Optimize time to a verified result, not simultaneous activity. Complete shared setup once. Counts below are additional workers, never quotas.

| Work | Typical workers |
|---|---|
| Trivial | 0 |
| Small | 0–1 |
| Medium, multiple independent domains | 2–3 |
| Large, distinct owners | 3–5 |
| Complex competing research | 3–6 including any evaluator |

Start with a ceiling of six concurrent workers. Replace it with a larger number only on explicit request; respect any smaller user budget. Clamp to a positive `task.maxConcurrency`; zero removes only the runtime cap. Subtract live workers, including follow-ups. Never queue excess work just to fill a quota. If capacity is unknown keep waves small and let the scheduler enforce its bound.

Before each spawn: what unique result, can it proceed independently, does parallelism save time or buy necessary independence, is that worth the cost, and is it still uncovered? Do simple or tightly coupled work inline. Share paths and neutral contracts instead of histories. No duplicate sweeps, per-file workers or repeated full diffs.

Lead records workers used/active, pending criteria, decisions, blockers, checks and repair rounds. Prefer configured role defaults and concise reports. Keep expensive analysts for judgment, not lookup. Set a result and stop condition per task. Reuse an existing worker for one targeted correction where supported. No novel evidence, no possible change to the decision or a failed hard constraint → close the direction. Stop and account for partial writes before replacing a worker. One cross-evaluation round; one full independent review; at most two focused repair rounds. Then report unresolved blockers, not success. Respect smaller explicit cost, time or worker budgets and do not edit runtime limits.

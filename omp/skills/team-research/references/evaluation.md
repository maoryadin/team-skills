# Evaluation criteria and report

## Criteria (choose the relevant ones; weight before research starts)
| Criterion | Question |
|---|---|
| Correctness | Does it meet the functional requirements, incl. edge cases? |
| Maintainability | Will the team understand and change it easily; fits conventions? |
| Complexity | Moving parts, concepts, code size added |
| Performance | Latency / throughput / memory where it matters, measured if claimed |
| Security | Attack surface, trust boundaries, secrets, dependencies |
| Developer experience | API ergonomics, tooling, debugging, test ease |
| Migration cost | Work and risk to move from the current state |
| Operational cost | Infra, runtime cost, on-call burden |
| Scalability | Behavior at expected growth, not hypothetical extremes |
| Compatibility | Platforms, versions, existing integrations, licenses |
| Reversibility | Cost to back out if wrong |

Weights: `high` (deciding), `medium`, `low`. Hard constraints are pass/fail, not weighted. Score 1–5 per criterion with a one-line justification; scores without evidence count as opinion.

## Claim labels
- **Fact** — verified: cites file:line, primary docs/source, or a command and its output.
- **Assumption** — plausible, unverified; state what would verify it.
- **Opinion** — judgment; attribute it.

## Per-agent structured result
When `outputSchema` is exposed: `skill://team-research/references/research.schema.json` — `status` (done/partial/blocked), `proposal`, `evidence[]`, `assumptions[]`, `risks[]` (strings), `scores[]` of `{criterion, score, reason}`. Criteria names must match the fixed list.

## Report format
```markdown
## Executive summary
Recommendation in 2–3 sentences, with the deciding reasons and confidence.

## Research question
Question · decision it informs · constraints.

## Evaluation criteria
Criterion — weight — why it matters here.

## Comparison
| Criterion (weight) | Option A | Option B | … |
|---|---|---|---|
| … | score + reason | … | … |

## Evidence
Per option: facts with references; experiments with commands and results.

## Advantages and disadvantages
Per option.

## Recommended approach
What, why, and under which conditions the recommendation would change.

## Rejected alternatives
Option — disqualifying reason (with evidence).

## Remaining uncertainty
Unknowns, their impact, and how to resolve them cheaply.

## Suggested implementation plan
3–7 ordered steps with the main risk of each; suitable input for /skill:team-implement.

## Verification of this research
Read-only proof per `skill://team/references/verification.md` (HEAD, index, worktree and untracked-content hashes before/after, not `git status` alone) with its limits; temp dir removed; which claims were verified vs. assumed.
```

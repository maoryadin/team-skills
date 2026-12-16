# Feature proposal format

Scale sections to the idea: one line each for simple ideas; omit a section only when it is truly empty and say so.

```markdown
## Problem statement
Who has which problem, why it matters now.

## Goals
- Measurable or observable outcomes.

## Non-goals
- Explicitly out of scope (and why, when not obvious).

## Functional requirements
- FR1 … (must / should / could)

## Non-functional requirements
Only the relevant ones: performance, security, privacy, accessibility, compatibility, operability.

## User flows
1. Primary flow, step by step.
2. Secondary / error flows.

## Edge cases
- Case → expected behavior.

## Proposed solution
Approach, key components, how it fits the existing system (paths), main risks.

## Alternative approaches
| Approach | Pros | Cons | Why not chosen |

## Acceptance criteria
- Testable statements (Given / When / Then or equivalent).

## Open questions
- Question — who can answer — what it changes.

## Assumptions
- Stated assumptions the proposal depends on.

## Recommended next step
One concrete action (e.g. `/skill:team-research <question>`, `/skill:team-implement`, answer Q1).
```

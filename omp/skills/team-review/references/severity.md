# Severity and confidence

## Severity (impact if the scenario happens)
| Level | Meaning | Examples |
|---|---|---|
| Critical | Severe security, data-integrity or availability risk; needs immediate attention | auth bypass, data loss/corruption, secret exposure, crash loop in a core path |
| High | Significant functional regression or failure in a supported user flow | main flow returns wrong result, unhandled error breaks a feature, breaking API change for existing callers |
| Medium | Meaningful issue in specific scenarios | wrong edge-case handling, missing invalidation causing stale data, leak under repeated use |
| Low | Minor actionable issue with limited impact | misleading error message, missing test for a minor branch, small inefficiency off the hot path |

Not a severity: style, naming taste, formatting, "I would have done it differently". Those go to optional improvements, or nowhere.

## Confidence (how sure the defect is real)
| Level | Requirement |
|---|---|
| High | Verified: traced the code path end to end, or reproduced. |
| Medium | Code strongly indicates it; one assumption remains (stated). |
| Low | Not confirmed; omit from defects. If consequential, note a verification gap without claiming a bug. |

## Rules
- Order confirmed defects by severity, then confidence. The lead verifies every one, regardless of severity.
- Every finding needs a concrete failure scenario (input or sequence → observable wrong result). No scenario → not a confirmed defect.
- Check guards elsewhere (callers, types, validation layers, tests) before reporting a missing check.
- One root cause = one finding, listing all affected locations.
- For a change review require evidence the change introduced, worsened or exposed the problem. Unrelated failures belong only in verification limits if they obstructed checks. For whole-file scope cite the actual in-scope failure.

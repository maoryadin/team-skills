# Review report format

```markdown
## Scope
What was reviewed (command / commits / files), size, lenses used and why.

## Verdict
One line: e.g. "2 confirmed defects (1 High, 1 Medium); safe to merge after fixing F1" or "No meaningful issues found."

## Confirmed findings
### F1 — <short title>
- Severity: High · Confidence: High
- Location: `path/to/file.ts:42` (+ other locations of the same root cause)
- Problem: what is wrong.
- Failure scenario: concrete input or sequence → observable wrong result.
- Impact: who or what is affected.
- Recommended fix: smallest correct change.
- Evidence and attribution: lead-verified path, caller and before/after behavior, or why it falls within a whole-file review.

## Optional improvements (not defects)
- … (max 3–5, each one line with location)

## Dismissed candidates (optional, brief)
- Claim — why dismissed (guarded at X, not reachable, style).

## Verification
Read-only comparison: HEAD/ref, index, working tree, untracked content or scoped non-Git hashes — state result and limits. Separate demonstrated baseline failures that blocked verification from introduced defects.
Checks run (if any): command → result.
```

Order findings by severity, then confidence. Keep each finding short; no reviewer transcripts. When no meaningful issues are found, the report is Scope + Verdict + Verification.

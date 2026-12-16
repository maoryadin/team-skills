# Integration and verification

## Stage D — Integrate (lead only)
1. Collect reports; treat each as a claim.
2. Inspect the real change: `git status --short`, `git diff --stat`, then every hunk. Confirm each worker stayed inside its owned paths and left pre-existing user changes intact. Dirty files: compare this run's actual hunks against private preimages (copies of those files taken before spawning, kept outside the repo), not against HEAD. No Git mutations.
3. For isolated workers check actual merged paths and native merge status, including nested repos and conflicts. If apply is off, report retained artifacts and stop short of landing them without explicit user authorization. Never double-apply. For a failed authorized merge, inspect the returned artifact and current hunks, check applicability, reconcile only owned edits or escalate. Never discard user changes.
4. Contracts: types, signatures, payloads, events and file names match on both sides; run the type checker as the cheapest contract test.
5. Duplicates: search for helpers, constants or components added twice under different names; keep one.
6. Coverage: map each acceptance criterion to code and to a test or check. Gaps → targeted follow-up to the agent that owns the area (`write agent://<id>`), or fix yourself if small.

## Stage E — Verify
Use the repository's commands, cheapest first:
1. Type check / compile.
2. Lint / format check on changed files.
3. Focused tests for changed behavior; new regression tests for fixed bugs.
4. Broader test suites only when the change is cross-cutting; build when packaging is affected.
5. Final read of the full diff.

Native merge verification: do it yourself, not by trusting worker or merge output. Use `skill://team/references/verification.md` (before/after Git snapshot). Manual fallback: record HEAD/ref, index and worktree separately plus content hashes of untracked files before and after; report limits of what was checked.

Failures: identify whether introduced or pre-existing (never stash/reset the user's tree). Fix introduced ones, re-run the affected checks only.

## Review handoff
- Standalone run with a substantial or risky change (even a small diff): one independent review via the `team-review` workflow (`read skill://team-review`) scoped to this run's changes; if unavailable, one `reviewer` agent with the diff saved to `local://`. The reviewer must not be an author of the change.
- Never review twice: inside a `team` run do not review here; the team workflow runs review next.
- Fix confirmed findings only; re-verify the affected area; targeted re-review of the fix only if it was non-trivial. At most two repair rounds.

## Output
```markdown
## Implementation summary
## Architectural decisions (decision — reason — alternative rejected)
## Changed files (path — purpose)
## Verification (command → result; mark pre-existing failures)
## Known limitations
## Remaining risks
```

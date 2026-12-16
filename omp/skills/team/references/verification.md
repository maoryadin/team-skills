# Verification and attribution

## Establish scope before action
For Git work capture the state **before** edits or workers. Reuse it through the run. For each read-only phase compare its own entry and exit states; never replace the original pre-edit baseline. For supplied text alone no checkout is needed. Never mutate the user's index, branch or settings to verify a claim.

In a trusted checkout run native Git from the repository root with `GIT_OPTIONAL_LOCKS=0`. Compare the following before and after; use `set -o pipefail` when hashing streams. Keep only digests in private session notes, never print secrets or raw patches.
- Revision and branch: `git rev-parse --verify --quiet HEAD` and `git symbolic-ref -q HEAD`. Distinguish unborn branches and detached HEAD from command errors.
- Index and tracked state: hash `git ls-files --stage -z`, `git status --porcelain=v1 -z -uall --no-renames` and `git diff --no-ext-diff --no-textconv --binary --no-renames` with `git hash-object --stdin`. Run the diff both with `--cached` and without it.
- Status alone misses edits to already-dirty files. For unstaged and nonignored untracked paths from `git ls-files -z --modified --others --exclude-standard`, use a NUL-safe loop. Hash path, mode and raw file content (`git hash-object --no-filters -- "$path"`), or the symlink target without following it. Record deletions explicitly. Do not traverse replaced parent symlinks.

Compare only successful captures. This covers final Git-visible state, not ignored files or transient changes. For untrusted repos, missing tools, special files, submodules or non-Git work use safe scoped file checks and disclose gaps. Never run untrusted hooks, filters or project code. Never certify unchanged without a matching baseline or undo unexpected changes.

## Editing and review handoff
- Snapshots detect change; they do **not** reconstruct hunks. Before writing identify existing modifications including staged-only and untracked paths. Preserve private exact preimages outside the tree for in-scope dirty files that may overlap, including untracked files, and record new-path absence. If unsafe to retain, avoid overlap. Respect secrets. Update scope before new writes. Never transmit unrelated user patches or credentials to workers.
- At join verify HEAD, ref and index remain intact unless authorized. Compare every changed path against its baseline: clean tracked files against original HEAD, dirty files against preimages, new files in full, including deletions and renames. Check unrelated paths and original user hunks survived. Review only the resulting run delta; if attribution is ambiguous, stop conflicting work and state the gap. Do not overwrite concurrent changes or use reset, checkout, stash or clean.
- Verify actual merge outcomes, including nested paths and retained patches. Check ownership, contracts, duplicates and acceptance coverage. A passing schema or a successful agent status is not evidence of correct behavior.

## Evidence and completion
Read the actual source/callers for every material claim. For authorized implementation use repository-defined focused checks for changed behavior and callers after the last edit, including specified boundary/error cases; typecheck, lint, integration and build where relevant. Verify UI on the real surface. Record commands, results and omissions. Reuse reliable results, not transcripts. One independent review after substantial work, rerun affected checks after fixes, two repair rounds at most.

Attribute failures by comparing identical inputs against the correct baseline or prior reliable evidence. HEAD is not the original dirty checkout. If necessary and permitted, reproduce in a disposable copy outside the project; never mutate the real tree. Separate introduced, demonstrated pre-existing and unresolved failures. For read-only review prefer source traces; never run commands that may write to the project. State observed vs static vs unverified, including what remains blocked.

# Team Skills for Oh My Pi

Native OMP skills and agents. No installer, plugin, Python, npm package or Superpowers required. Tested with OMP 19.7.0. Use an existing, authenticated OMP profile. Git is recommended for workspace checks and required for Git isolation.

## Install

These steps are for an OMP agent or a person. Paths on the left below are relative to this `omp/` directory. This is a **global, per-profile** import, not a project `.omp/` setup. The repository is not a Skillshare registry package.

### 1. Check the destination

- Record the source revision with `git rev-parse HEAD`. Check `omp --version` and `omp config path`. The latter prints the active **agent directory**, usually `~/.omp/agent`; call it `DEST`. For a named profile use that same profile for every command, e.g. set `OMP_PROFILE=work` in the importing shell.
- From outside the clone and any project, check `omp skill list --json` and inspect existing names at the destinations below. Review only relevant settings using `omp config get <key> --json` and filter `omp config list --scope global --json` to the example's keys to distinguish saved values from defaults. Never print a full user config, tokens or credentials.
- Check all conflicts **before** copying. Skip byte-identical entries. If a destination is a link, differs, or an existing provider owns the same name, stop and ask how to resolve it. Never overwrite unrelated files or follow unexpected links. Back up any approved replacements and the active config privately outside the repo and discovery paths.

### 2. Copy the native resources

Create missing `DEST/skills/` and `DEST/agents/` directories. Copy each of these entries directly, including every reference and JSON schema. Do not nest them under `omp/` in the destination.

| Source | Destination |
| --- | --- |
| `skills/team/` | `DEST/skills/team/` |
| `skills/team-brainstorm/` | `DEST/skills/team-brainstorm/` |
| `skills/team-research/` | `DEST/skills/team-research/` |
| `skills/team-implement/` | `DEST/skills/team-implement/` |
| `skills/team-review/` | `DEST/skills/team-review/` |
| `agents/architect.md` | `DEST/agents/architect.md` |
| `agents/researcher.md` | `DEST/agents/researcher.md` |
| `agents/implementer.md` | `DEST/agents/implementer.md` |
| `agents/tester.md` | `DEST/agents/tester.md` |

### 3. Merge recommended settings

Only when requested, apply [config.example.yml](config.example.yml) **by key**, never as a replacement file. These settings affect other tasks in the profile too. For supported unset scalar keys use `omp config set <key> <value>`, for example `omp config set task.maxConcurrency 9`. For the four custom `modelRoles` entries, merge only missing aliases into the existing mapping in `DEST/config.yml` (or the active `config.yaml`). Keep unrelated content and comments. Never send a partial object to a whole-map setter. Check alias chains for cycles first.

- Preserve explicit user choices, lower limits, policy restrictions and project overrides. Report differences rather than overriding them. Skip unsupported options. Do not change provider credentials, default models, permissions, `task.perCallModelAllow` or existing agent overrides.
- **Sizing:** nine concurrent workers is the recommended OMP ceiling, not a target. These skills normally cap at six or a lower runtime limit. Depth one keeps delegation with the lead. `autoParallel: suggest` is optional, can use a native judge on other prompts and can be left off to minimize cost.
- **Routing:** `architect` and `researcher` use the local `@slow` role via `@architect` and `@research`; `implementer` and `tester` use `@task` via `@implement` and `@test`. The example does not pin a provider. Per-call selection is optional and limited to approved models; keep it off if required. No additional model allowlist is necessary.
- **Shared checkout:** the recommended `task.isolation.enabled` is `false`. Parallel workers own disjoint paths; one owner edits each shared file. Existing profiles keep explicit overrides. To switch an older profile to this default, run `omp config set task.isolation.enabled false`. This leaves merge and apply preferences untouched. Without peer messaging, route reports through the lead.

### 4. Verify

From a second directory outside the clone and any project, run:

```sh
omp skill list --json
omp read skill://team/references/orchestration.md
omp read skill://team-implement/references/implementation.schema.json
omp config get task.maxConcurrency --json
```

Check that all five names resolve exactly once to the intended paths without collision warnings. `hide: true` is intentional: the skills are explicitly invoked. Compare the copied trees and agents to their sources, verify each example key's effective value and report deviations. Do not enable a disabled tool or widen permissions just to pass verification.

Start a **fresh OMP session**. Check the task roster for `architect`, `researcher`, `implementer` and `tester`; project agents can shadow user definitions. If a paid smoke test is authorized, try the first example below and confirm no worker was needed. Distinguish file checks from actual model runs.

## Usage

| Command | Scope |
| --- | --- |
| `/skill:team Explain the purpose of this repository in one sentence. Do not edit.` | Select the shortest appropriate workflow |
| `/skill:team-brainstorm Propose a minimal offline mode for this app.` | Proposal only |
| `/skill:team-research Compare polling and streaming for our status updates.` | Evidence and recommendation only |
| `/skill:team-implement Add a CSV export and test escaping and empty rows.` | Plan, implement, integrate and verify |
| `/skill:team-review Review staged changes for authorization regressions.` | Read-only review |

## Update or uninstall

Record the installed commit and the keys you added. For updates, compare the installed files against that revision first. Replace only unchanged managed entries with the approved revision; ask about local edits. Repeat verification. To uninstall, remove only these unmodified imported entries, restore any backups and revert only settings added by this import that are still unchanged. Leave shared directories and unrelated configuration intact. Restart OMP.

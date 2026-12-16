# Team Skills for Oh My Pi

`team-skills@maoryadin` is a user-scoped OMP marketplace plugin. It ships Markdown skills, agent definitions and JSON schemas, with no extension code, installer or extra runtime dependencies. Tested with OMP 19.7.0. Use Git and an OMP profile with model access for live tasks. For a named profile set `OMP_PROFILE` consistently in the importing shell.

## Install

Run `omp config path`, `omp skill list --json`, `omp plugin marketplace list` and `omp plugin list --json` outside a project. Check for existing user agents and skill names before installing. If you have manual copies, follow [migration](#migrate-manual-copies). If `maoryadin` points to another source, stop and resolve the conflict. Skip the `add` command if the correct source is already registered.

```sh
omp plugin marketplace add maoryadin/team-skills
omp plugin install team-skills@maoryadin
```

The default scope is the current user profile. Do not also copy or link `skills/` or `agents/`. Run `/reload-plugins` in open OMP sessions, or start fresh. Installing does not apply `config.example.yml`.

## Migrate manual copies

Manual files can silently shadow identical plugin entries. When a later release changes a skill, the updated copy may be namespaced while `/skill:team` still loads the old one. Project agents can also shadow plugin agents.

1. Locate the active agent directory with `omp config path` (usually `~/.omp/agent`). Record the pre-install settings you will change. Check **only** these entries relative to that directory:
   - `skills/team/`, `skills/team-brainstorm/`, `skills/team-research/`, `skills/team-implement/`, `skills/team-review/`
   - `agents/architect.md`, `agents/implementer.md`, `agents/researcher.md`, `agents/tester.md`
2. Install the plugin with the commands above. Use `omp plugin list --json` to locate its user `installPath`. Compare each existing entry to its matching path in that package, including nested references. Check for links and unexpected files. Stop on customizations or unknown ownership; never overwrite them.
3. Move only confirmed manual copies into a private, dated backup **outside discovery paths**, preserving the `skills/` and `agents/` layout. Leave unrelated files alone. Do not edit the cache.
4. Reload and [verify](#verify). Keep the backup until satisfied. If validation fails, disable or uninstall this plugin, restore only the backed-up paths to unoccupied destinations, then reload.

## Profile settings

When requested, merge [config.example.yml](config.example.yml) by key. Check supported values with `omp config get <key> --json` and filter `omp config list --scope global --json` to the relevant keys to distinguish saved settings from defaults. Do not print or replace the full configuration. Respect explicit values, project policy and lower limits. Skip unsupported settings and report differences.

Use `omp config set <key> <value>` for scalar settings. Merge only missing aliases into `modelRoles` in the active `config.yml` (or existing `config.yaml`); never replace the mapping. Avoid alias cycles. Preserve credentials, permissions, default models, agent overrides and model allowlists.

- `architect` and `researcher` use `@architect` and `@research` (recommended: `@slow`); `implementer` and `tester` use `@implement` and `@test` (recommended: `@task`). These aliases reuse local models. Per-call model selection is optional and restricted to approved models.
- `task.maxConcurrency: 9` is a runtime ceiling, not a target. The skills normally cap at six or a lower runtime limit. Depth one keeps delegation with the lead. `autoParallel: suggest` can involve a judge on other prompts; leave it off to minimize overhead.
- `task.isolation.enabled: false` uses a shared checkout with disjoint write scopes and a single owner for each shared file. To switch an older profile, use `omp config set task.isolation.enabled false`.

## Updates

For automatic updates on startup, run this once per profile **only if you trust all its marketplace sources**:

```sh
omp config set marketplace.autoUpdate auto
```

This affects all marketplace plugins in the profile. OMP refreshes catalogs older than 24 hours on a best-effort basis, not immediately after each push. Use `off` for manual control; on 19.7.0 the default `notify` logs availability rather than displaying a notification. Settings in the example are not reapplied by upgrades.

For an immediate update, refresh the catalog first, then upgrade the plugin:

```sh
omp plugin marketplace update maoryadin
omp plugin upgrade --dry-run
omp plugin upgrade team-skills@maoryadin
```

The preview lists outdated plugins across marketplaces. Skip the last command if already current: naming a plugin forces a reinstall of the catalog version. Run `/reload-plugins` after an update, including automatic ones, to refresh cached agent definitions and skills together. Start a new session if the roster is stale.

## Verify

From outside the source checkout and projects with local overrides:

```sh
omp plugin list --json
omp skill list --json
omp read skill://team/references/orchestration.md
omp read skill://team-implement/references/implementation.schema.json
omp render-system --tool task
```

Confirm `team-skills@maoryadin` has the expected user version. All five bare names below must resolve under its `installPath` without duplicate warnings. `hide: true` is intentional. Check the four agent names and model mappings in the task roster. If missing, inspect provider restrictions and project overrides; do not widen permissions. Native discovery checks do not run models.

| Command | Scope |
| --- | --- |
| `/skill:team Explain this repository in one sentence. Do not edit.` | Shortest appropriate workflow |
| `/skill:team-brainstorm Propose a minimal offline mode.` | Proposal only |
| `/skill:team-research Compare polling and streaming for status updates.` | Evidence and recommendation only |
| `/skill:team-implement Add CSV export and test escaping and empty rows.` | Plan, implement, integrate and verify |
| `/skill:team-review Review staged changes for authorization regressions.` | Read-only review |

## Disable or uninstall

Use `omp plugin disable team-skills@maoryadin` and `omp plugin enable team-skills@maoryadin` for a reversible toggle. To remove just this user install, run `omp plugin uninstall --scope user team-skills@maoryadin`. Optionally run `omp plugin marketplace remove maoryadin` if nothing else uses the catalog. Removing the catalog alone does not uninstall plugins. Restore only settings you changed if still appropriate; for a previously unset update policy use `omp config reset marketplace.autoUpdate`. Reload or restart after changes.

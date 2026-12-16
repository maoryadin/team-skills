# Maintaining Team Skills

This repository is the source of truth. Edit the checkout, never an installed plugin cache, a user's agent directory or a global configuration file. Check the working tree first and preserve unrelated work. Do not commit, push, publish or migrate a user profile without authorization.

## Layout and compatibility

- `.omp-plugin/marketplace.json` is the `maoryadin` catalog. `team-skills@maoryadin` ships the contents of `omp/`, not this repository's root. Keep `.github/` tooling out of the plugin. Put future harness ports in separate top-level directories.
- Keep the OMP package declarative: Markdown, JSON schemas and example YAML. No install hooks, executable extensions, provider credentials, machine paths or required third-party skills. Read `omp/README.md` before changing installation or update behavior.
- Preserve the five public `/skill:team*` commands, `skill://` resource paths, four agent names and existing report contracts. Treat removal, renaming and incompatible schema changes as breaking changes. For an intentional break, document migration and update the compatibility checks in the same change.
- Keep the lead accountable. Start solo, add workers for independent work or fresh review, avoid recursive delegation and serialize conflicting writes. Preserve read-only brainstorming, research and review. Never let a plugin instruction change profile settings or expand permissions.

## Extending the package

1. Add a skill at `omp/skills/<name>/SKILL.md` with matching lowercase hyphenated `name`, a useful `description` and `disable-model-invocation: true`. Keep entry instructions short. Put details in `references/` and link with `skill://<name>/references/<file>`. Make standalone invocation work without the lead, and update `team` routing when needed.
2. Add a specialist at `omp/agents/<name>.md`. Declare the matching name, description, least necessary tools, ownership limits and a quoted `@role`. Reuse local model roles; document new ones in `omp/config.example.yml`. Keep structured `output` identical to the corresponding JSON schema and add its binding to the validator. Do not ship model IDs or rewrite default roles.
3. Update `omp/README.md` for usage, settings and migration. Update the root README if cross-machine setup changes. Example settings are opt-in recommendations; upgrading a plugin does not reapply them.

## Validate before publishing

- Run `ruby .github/validate.rb` from the checkout with Ruby and OMP on PATH. CI runs the same check on pushes and pull requests, with a pinned OMP binary. It uses a disposable home, no API credentials and no model calls. To exercise the release guard locally, set `BASE_SHA` to the full SHA of the previous revision. Do not confuse discovery with a successful worker run.
- For plugin changes, test a fresh user install and an upgrade from the previous release in disposable profiles. Use a separate HOME, verify `omp config path`, and run from outside the checkout. Refresh the catalog, preview with `omp plugin upgrade --dry-run`, upgrade and reload. Check command paths, agent aliases and settings preservation. Verify disable, re-enable and uninstall if packaging changes. See `omp/README.md` for the commands.
- For behavior changes, exercise the affected workflow in a throwaway repo with staged, unstaged and untracked content. Check the actual result and preservation, not just the worker status. Use bounded live model tests only with authorization; avoid repeating unrelated benchmarks. Report what ran, what did not, and any cost or limitations.

## Release and rollback

1. For changes under `omp/` or to its catalog entry, increment **both** `.omp-plugin/marketplace.json` and `omp/.omp-plugin/plugin.json` in the same release. Use `MAJOR.MINOR.PATCH`: patch for fixes, minor for compatible additions, major for breaking changes. Do not bump for root docs, CI or unrelated harnesses alone. OMP uses the catalog version, not a Git tag.
2. Prefer a pull request. Require green validation before merging. The public default branch is a live marketplace source: a push can reach machines that enable automatic updates. Never place a test release there. Confirm the published revision and GitHub Actions result. For releases, verify a clean install from `maoryadin/team-skills` and the reported version.
3. For a bad release, disable it if needed, restore known-good package content and publish a **higher** version through the same checks. Never rewrite published history or reuse a released version. For a local migration failure, follow the backup and rollback instructions in `omp/README.md`; do not overwrite newer user edits.

# Team Skills

Five workflows for coding agents: brainstorm a feature, research alternatives, implement a change, review a diff, or choose the shortest route from a goal. Start with one lead and add specialists for independent work or a fresh review.

Each harness owns its directory. Only [Oh My Pi (OMP)](omp/README.md) is supported today. The root [marketplace catalog](.omp-plugin/marketplace.json) serves the `omp/` plugin; future ports can live alongside it.

## Install for Oh My Pi

If you previously copied the skills or agents manually, [migrate those copies](omp/README.md#migrate-manual-copies) instead of installing over them. For a new profile:

```sh
omp plugin marketplace add maoryadin/team-skills
omp plugin install team-skills@maoryadin
```

Run `/reload-plugins` in an open OMP session. For model roles, settings and automatic updates, see the [OMP guide](omp/README.md). The plugin does not write your configuration.

## Give this to an OMP agent on another machine

> Install `team-skills@maoryadin` from `https://github.com/maoryadin/team-skills` for my active OMP user profile. Follow `omp/README.md`, including the manual migration checks. Apply the supported recommendations from `omp/config.example.yml` and enable automatic marketplace updates, preserving explicit choices and stricter limits. Never overwrite credentials, default models, permissions, allowlists or local edits. Verify all five skills, four agents and the installed version. Report any differences and reload instructions.

## Maintain a release

See [AGENTS.md](AGENTS.md) for development and release instructions. Run `ruby .github/validate.rb` with OMP on your PATH to run the same package checks as [GitHub Actions](.github/workflows/validate.yml). Ruby is only needed for these maintainer checks, not to use the plugin.

For each OMP release, bump `version` in both `.omp-plugin/marketplace.json` and `omp/.omp-plugin/plugin.json` in the same commit as the changes. OMP checks the **catalog version**, not Git tags. Test installation and upgrades in a disposable profile before publishing. Avoid editing the installed cache: upgrades replace its contents.

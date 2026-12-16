# Team Skills

Five workflows for a coding agent: brainstorm a feature, research alternatives, implement a change, review a diff, or choose the shortest route from a goal. Start with one lead. Bring in specialists only for independent work or a fresh review.

Each supported harness has its own directory. Install only the one you use: skill discovery, task delegation, model routing and permissions differ between harnesses.

| Harness | Instructions | Contents |
| --- | --- | --- |
| [Oh My Pi (OMP)](omp/README.md) | [Install and verify](omp/README.md#install) | Five skills, four specialist agents, recommended settings |

## Give this to another OMP agent

> Import the OMP team skills globally for my active profile from `https://github.com/maoryadin/team-skills`. Read `omp/README.md` first. Install its five skills and four agents, merge the supported recommendations from `omp/config.example.yml`, preserve existing customizations and stricter limits, and verify discovery outside the clone. Report the source commit, any conflicts or skipped settings, and whether I need a new session. Do not change credentials, permissions, default models or allowlists.

On a machine with GitHub access, `gh repo clone maoryadin/team-skills` obtains a local copy. For a reproducible install, give the agent a specific trusted commit to check out before importing.

## Other harnesses

Only OMP is implemented today. A future Claude Code or Codex port should live alongside `omp/`, with its own installation instructions and native agent definitions. Do not point another harness at the OMP files: they use OMP-specific tools and resource URIs.

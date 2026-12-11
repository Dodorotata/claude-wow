# claude-wow

TL;DR: Plugin marketplace for my Claude Code workflow. Design in `DESIGN.md`, setup and release in `README.md`.

## Versions

- Any change under `plugins/<name>/` → bump that plugin's `version` in its `.claude-plugin/plugin.json`, in the same commit. Docs-only changes (README, DESIGN, RADAR) need no bump.
- Patch for wording, rule tweaks and fixes; minor for a new skill, agent or hook, or a changed flow.
- Commit subject ends with the bump: `..., bump wow to 0.3.3`. When suggesting a commit message for me, include it too.

# claude-wow

TL;DR: My Claude Code workflow as a plugin marketplace. Private repo `Dodorotata/claude-wow`. Core plugin `wow` plus optional add-ons. Run `/wow:help` for commands; design in `DESIGN.md`.

## New machine setup

The work SSH key belongs to another GitHub account, so each machine needs its own key for Dodorotata.

1. Create key:
   ```bash
   ssh-keygen -t ed25519 -C "dodorotata" -f ~/.ssh/id_dodorotata
   ```
2. Add host alias to `~/.ssh/config`:
   ```
   Host github-dodorotata
     HostName github.com
     User git
     IdentityFile ~/.ssh/id_dodorotata
     IdentitiesOnly yes
   ```
3. Add public key to GitHub, logged in as Dodorotata: Settings → SSH and GPG keys → New SSH key.
   ```bash
   cat ~/.ssh/id_dodorotata.pub
   ```
4. Test (should greet Dodorotata):
   ```bash
   ssh -T git@github-dodorotata
   ```
5. Prerequisites: `python3`, `git`. For graphify: Python 3.11+ and
   ```bash
   uv tool install "graphifyy[mcp]"
   ```
6. Install. Pick a scope: `user` (all your repos), or for one repo only, run inside it with `local` (just you) or `project` (committed, everyone).
   ```bash
   claude plugin marketplace add --scope user git@github-dodorotata:Dodorotata/claude-wow.git
   claude plugin install --scope user wow@claude-wow
   ```
   Optional add-ons (see `RADAR.md`):
   ```bash
   claude plugin install --scope user wow-context7@claude-wow
   claude plugin install --scope user wow-graphify@claude-wow
   ```

## In each project

1. `/wow:help` for an overview of commands.
2. `/wow:init` once.
3. Larger repos: `/wow:graph`. Its optional hook steps can be skipped for small repos.

Notes
- with `--scope user`, wow's rules (conversation, coding, wow), the no-push hook and all `/wow:*` commands apply in every repo without any setup.
- `/wow:init` is recommended before `/wow:plan`, `/wow:implement`, `/wow:ticket` or `/wow:ui`: it fills `CLAUDE.md` facts they would otherwise ask for.
- wow reminds you on each session start when `/wow:radar` is overdue (30+ days) and when user-level rules, skills or MCPs duplicate wow.
- add-ons installed with `--scope user`:
   - context7 works everywhere
   - graphify needs `/wow:graph` once per repo (With `wow-graphify`, the graphify MCP server shows as failed until `/wow:graph` has built `graphify-out/graph.json`. Restart the session after the first build.)

### Project-specific rules, skills, hooks

Keep them in the project, not in wow. Project rules and skills override wow.

`/wow:init` creates `CLAUDE.md` if missing, otherwise appends a `## wow` section with the facts wow needs (tickets, tests, architecture, UI). Your own project rules go elsewhere in `CLAUDE.md`.

| What | Shared with the team (commit) | Only you (gitignore) |
|---|---|---|
| Rules, conventions (e.g. commit format) | `CLAUDE.md` | `CLAUDE.local.md` |
| Critical technical docs | `@docs/<file>.md` import in `CLAUDE.md` | same, in `CLAUDE.local.md` |
| Skills | `.claude/skills/<name>/SKILL.md` | same path, added to `.gitignore` |
| Hooks | `.claude/settings.json` | `.claude/settings.local.json` |


## Editing claude-wow

1. Clone once, then work inside the clone:
   ```bash
   git clone git@github-dodorotata:Dodorotata/claude-wow.git
   ```
2. Edit. Try your edits before pushing (loads wow from the clone):
   ```bash
   claude --plugin-dir plugins/wow
   ```
3. Check the plugin files are well-formed:
   ```bash
   claude plugin validate .
   ```
4. Bump `version` in the changed plugin's `.claude-plugin/plugin.json` (`/wow:commit` checks it), commit, push.
5. On each machine, update and start a new session:
   ```bash
   claude plugin marketplace update claude-wow
   ```
   ```bash
   claude plugin update wow@claude-wow
   ```
   Check the installed version:
   ```bash
   claude plugin list
   ```

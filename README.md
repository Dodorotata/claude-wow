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

With `wow-graphify`, the graphify MCP server shows as failed until `/wow:graph` has built `graphify-out/graph.json`. Restart the session after the first build.

## Changing the workflow

1. Edit in this repo. Test without installing:
   ```bash
   claude --plugin-dir ~/own_projects/claude-wow/plugins/wow
   ```
2. Validate:
   ```bash
   claude plugin validate ~/own_projects/claude-wow
   ```
3. Bump `version` in the changed plugin's `.claude-plugin/plugin.json`, commit, push.
4. On each machine, update and start a new session:
   ```bash
   claude plugin marketplace update claude-wow
   claude plugin update wow@claude-wow
   ```
   Check the installed version with `claude plugin list`.

## Clone for editing

```bash
git clone git@github-dodorotata:Dodorotata/claude-wow.git
```

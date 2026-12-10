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
6. In Claude Code:
   ```
   /plugin marketplace add git@github-dodorotata:Dodorotata/claude-wow.git
   /plugin install wow@claude-wow
   ```
   Optional add-ons (see `RADAR.md`):
   ```
   /plugin install wow-context7@claude-wow
   /plugin install wow-graphify@claude-wow
   ```
7. Clean up duplicates once wow works:
   - Delete `~/.claude/rules/*.md` (wow injects the same rules).
   - Delete `~/.claude/skills/doc-update` and `~/.claude/skills/implement` (replaced by `/wow:doc-update`, `/wow:implement`).
   - With `wow-context7`: `claude mcp remove context7 -s user`.

## In each project

Run `/wow:init` once. For larger repos also `/wow:graph`.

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
4. On each machine: `/plugin marketplace update claude-wow`, then start a new session.

## Clone for editing

```bash
git clone git@github-dodorotata:Dodorotata/claude-wow.git
```

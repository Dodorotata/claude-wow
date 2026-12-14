# claude-wow design

TL;DR: One Claude Code plugin (`wow`) holding my rules, workflows and agents. Installed from private GitHub `Dodorotata/claude-wow` on every machine. Project-specific facts live in each project's own `CLAUDE.md`.

## Principles

- One source of truth: this repo. No copying files between projects.
- Reuse built-ins (`/code-review`, `/simplify`) instead of rewriting them.
- One set of instructions per task: no overlapping plugins (superpowers, caveman, OMC removed or skipped).
- Big workflows run only when invoked by slash command.
- `wow` holds only wow-specific parts. General tools (MCPs etc.) are separate add-on plugins in the same marketplace: optional, usable without wow.
- Agree before acting: questions one at a time, a recommendation first, short options only for real decisions, explicit yes before a plan is final. `/wow:plan` ask/grill keep full pros/cons.

## Repo layout

```
claude-wow/
  .claude-plugin/marketplace.json     marketplace name: claude-wow; lists all plugins
  plugins/wow/                        core
    .claude-plugin/plugin.json        bump version on every release
    hooks/                            session-start: rules + startup reminders; block-push: blocks push
    rules/                            conversation.md, coding.md, wow.md
    skills/<name>/SKILL.md
    agents/<name>.md
  plugins/wow-context7/               add-on: .mcp.json only
  plugins/wow-graphify/               add-on: .mcp.json, bin/graphify-mcp.sh
  CLAUDE.md                           instructions for Claude in this repo: version bumps
  README.md                           machine setup, release steps
  DESIGN.md                           this file
  RADAR.md                            plugins/MCPs watched: adopted / trying / skipped + reason
```

## Rules (injected every session by hook)

- From `plugins/wow/rules/`: conversation, coding, wow. A running wow skill's steps override the conversation rules. Project rules and skills override wow.
- Rules every session start; radar and duplicate reminders only on startup, not on resume, clear or compact.
- TL;DR first everywhere: chat, tickets, markdown, docstrings, commits. Docstrings one line unless needed.
- Never push. Enforced by a PreToolUse hook in the plugin: blocks `git push`, `gh pr create`, `gh repo sync`; blocks when the hook itself fails.
- Commits: all go through `/wow:commit` (stale-doc flags, version check, feature branch, message format).
- Stale docs: only `/wow:doc-update` finds them (changed names and the topics of changed rules, grepped across all docs). Inside `/wow:implement` it fixes directly; otherwise it proposes fixes and edits on my yes.
- Logs and docs: very short, timeless. Record decision + reason, never verdicts ("best"). No line numbers, counts, "currently". Logs are dated history, never edited; reversal = new entry "Replaces <date>". Docs describe current state.

## Commands

| Command | Purpose |
|---|---|
| `/wow:help` | List flows and commands |
| `/wow:init` | Prepare project: `CLAUDE.md` slots, `.claude/wow/` folders, gitignore entries |
| `/wow:plan [auto\|ask\|grill] <text or ticket>` | Research-backed plan, agreed with me |
| `/wow:implement <plan folder>` | Build stage by stage, verify, commit |
| `/wow:ui <what>` | Mockup before; screenshot vs mockup after |
| `/wow:ticket add\|update\|cleanup` | Manage tickets; show before changing |
| `/wow:decision-log [text]` | Log text, or extract decisions from chat for approval |
| `/wow:handoff` | Save session state to a new handoff file |
| `/wow:pickup` | List recent handoffs, load one, move it to `done/` |
| `/wow:commit` | Flag stale docs, check version and branch, then commit or give a commit line |
| `/wow:session-end` | Check for unfinished work before closing session |
| `/wow:graph` | Set up or refresh graphify for current project |
| `/wow:radar` | Search for new plugins/MCPs, compare with `RADAR.md`, propose additions |

Also `/wow:doc-update [all [path]]`: docs vs unpushed commits; `all` checks every doc against the code, `all <path>` only docs under it or mentioning it. Built-ins used: `/code-review`, `/simplify`.

## How skills connect

```
I run:  /wow:plan → /clear → /wow:implement → /wow:session-end → if open items: /wow:handoff → next session: /wow:pickup
```

- Runs by itself inside `/wow:plan`: `researcher` agent → questions to me → `/wow:ui` mockup if layout → `plan-reviewer` agent → my yes → decisions logged.
- Runs by itself inside `/wow:implement`: per stage `implementer` agent → check → `/wow:commit`; then `/code-review` (+ `code-reviewer` agent), `/simplify`, `/wow:doc-update`, hand over.

Who runs `/wow:doc-update`, and on what:

| Called by | Scope |
|---|---|
| `/wow:commit` | the change being committed |
| `/wow:session-end` | this session's changes |
| `/wow:implement` | the branch's commits |
| me | unpushed commits; `all`: every doc; `all <path>`: one part |

## Flows

**Quick fix:** ask in chat → fix → test → optional `/code-review low`.

**`/wow:plan`**
1. Mode: `auto` (no questions, log assumptions), `ask` (only questions that change scope/UX/architecture), `grill` (every branch until full agreement). No mode → propose one with reason. Stops for me in every mode (exception logged, or plan changed) when the plan breaks an architecture rule from `CLAUDE.md` or a public contract, migrates or destroys data, touches auth/secrets/crypto, adds a dependency, weakens tests/lint/types/CI, or changes CI/build/deploy config. Reviewer agents check the same list.
2. Input text, or ticket ref/URL → read via the project's ticket tool.
3. Outline `plan.md` (`status: research-pending`).
4. Researcher agent (background) unless trivial; wait for it before asking.
5. Questions one at a time: options, pros/cons, recommendation.
6. Layout change → `/wow:ui` mockup, agreed before continuing.
7. Ask whether to run plan-reviewer. Triage: factual errors fixed directly; decisions go to me. Max one re-review.
8. Shared-understanding summary: what is built, what is not, how we know it works, risks. Goals are acceptance criteria `R1`, `R2`, … each with a check; stages name the `R`s they cover; both reviewers check them. My explicit yes → `status: ready`, decisions logged. Then `/clear` before `/wow:implement`.

**`/wow:implement`**
1. Feature branch.
2. Per stage: `implementer` builds → main session runs check (failure → root cause → cause + fix back to implementer) → commit via `/wow:commit`, without asking.
3. Review: `/code-review medium` always; `code-reviewer` (Sonnet) too for `ask`/`grill` plans. Main session triages all findings: fix, ask me, or reject with reason. Then `/simplify`.
4. Docs sync: README, project docs, `CLAUDE.md` (`/wow:doc-update`).
5. Test/verify steps for me. No push.

**`/wow:session-end`:** this session only. Checks files this session edited but did not commit (git only if available), unfinished plan steps, open questions, unlogged decisions, stale docs, running background work, leftovers (temp files, debug code, added TODOs). Output: done / not done. Per open item: fix now, hand off, or ignore. Offers `/wow:handoff` if anything is open.

## Agents

Main session starts all subagents. Main session plans, judges, runs checks, finds root causes, commits; `implementer` writes code.

| Agent | Model | Tools | Gets |
|---|---|---|---|
| `researcher` | opus | read, search, web, context7; writes only `research.md` | request, components, `research.md` path |
| `plan-reviewer` | sonnet | read-only, fresh context | only my original request + plan/research paths; not main session's reasoning |
| `implementer` | sonnet | all; no commit | plan path, stage, repo rules, root cause + fix on retries |
| `code-reviewer` | sonnet | read-only, fresh context | diff, plan, my original request; not main session's reasoning |

Built-in `/code-review` stays main reviewer. Sonnet adds a different model's view; Opus judges.

## `/wow:init`

Never overwrites. Shows changes before writing.

| Situation | Action |
|---|---|
| No `CLAUDE.md` | Create with slots |
| `CLAUDE.md` exists | Append `## wow` section with missing slots only |
| Only `AGENTS.md` | Create `CLAUDE.md` starting with `@AGENTS.md` + wow section |
| Both exist | Leave `AGENTS.md`; add to `CLAUDE.md` |
| Project has own `.claude/` skills | Report overlaps with wow flows; I decide |

Fills slots from repo (ticket system from git remote, test commands from package files, architecture from folders, architecture rules proposed and confirmed by me). Unknowns become questions, not guesses. Warns if expected add-ons are missing.

## Add-ons

Separate plugins in the `claude-wow` marketplace. Each optional, works with or without `wow`. `RADAR.md` lists them with install lines.

- **wow-context7:** current library docs (`https://mcp.context7.com/mcp`, HTTP).
- **wow-graphify:** code knowledge graph MCP. Cuts exploratory reading ("where is X", "what calls Y", "what breaks if Z"). Files still read before editing.

## Graphify

- Prerequisite per machine: Python ≥3.11, `uv tool install "graphifyy[mcp]"` (package has double y), plus `wow-graphify` add-on.
- `/wow:graph` per project: `graphify extract --code-only` (local AST, no code leaves machine), `graphify claude install --project` (skill + search hooks), `graphify hook install` (git hook rebuilds graph on commit/checkout, keeps it fresh).
- Output `graphify-out/`: `graph.html` (visual map for me), `GRAPH_REPORT.md`, `graph.json`. Gitignored: derived, rebuilt by hook.
- Docs/PDF pass uses an LLM: only via the running Claude session, never headless with other providers.
- To verify when building: `graphify-mcp` arguments for graph path; whether `graphify claude install --project` edits `CLAUDE.md`/settings.

## Radar

- `RADAR.md`: one line per item, `Last checked: <date>` at top.
- SessionStart hook: one-line reminder when `~/.claude/wow/radar-last-checked` (per machine, touched by `/wow:radar`) is missing or older than 30 days. So a fresh install reminds at once. No automatic web search.

## Project files

In each project, under `.claude/wow/`:

```
plans/<yyyy-mm-dd-HHMM>-<slug>/   plan.md, research.md, mockup-*.html
handoffs/<yyyy-mm-dd-HHMM>-<slug>.md
handoffs/done/
mockups/<yyyy-mm-dd-HHMM>-<name>.html   /wow:ui mockups without a plan
decisions.md
```

`/wow:init` asks whether to commit `.claude/wow/` or gitignore it.

Project `CLAUDE.md` supplies: ticket system (GitHub / GitLab / Jira), architecture map, test/validation commands, UI tokens and worst-case content.

## Distribution

- Private repo `Dodorotata/claude-wow`, SSH alias `github-dodorotata` per machine (see README).
- Installed plugin always comes from GitHub, on every machine.
- Local testing: `claude --plugin-dir <repo>/plugins/wow`.
- Release: bump version → commit → I push → per machine `claude plugin marketplace update claude-wow` + `claude plugin update wow@claude-wow`.

## After install

The session-start hook flags user-level rules, skills and MCPs that duplicate wow.

## Later / not included

- Large-file reader (Spotify shunt idea): hook nudges, Sonnet agent reads. Add only if re-reading persists with graphify.
- Bug, refactor, spike flows: not defined; use chat or `/wow:plan`.
- Skipped: see `RADAR.md`.

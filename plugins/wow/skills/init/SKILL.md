---
name: init
description: Prepare a project for the wow workflow - CLAUDE.md slots, .claude/wow folders, gitignore entries. Safe on existing projects. Run as /wow:init.
disable-model-invocation: true
---

# Init

Never overwrite. Show every change before writing it.

## 1. Instruction files

| Situation | Action |
|---|---|
| No `CLAUDE.md` | Create it with the slots below |
| `CLAUDE.md` exists | Read it; append a `## wow` section with only the slots it does not already cover |
| Only `AGENTS.md` | Create `CLAUDE.md` starting with `@AGENTS.md`, then the missing slots |
| Both exist | Leave `AGENTS.md`; add missing slots to `CLAUDE.md` |

Slots (fill from the repo; unknowns become questions, never guesses):

```
## wow
Tickets: <GitHub | GitLab | Jira KEY | none>      (from git remote)
Test: <command>                                    (from package files, Makefile, CI)
Check: <full check command: lint, types, tests>
Architecture: <key folders and entry points, one line each>
Architecture rules: <constraints, e.g. "ui/ must not import db/"; or none>   (propose from the repo; the user confirms each)
UI: <tokens and shared components path; target width; worst-case content>   (only if the project has UI)
```

Keep it short and timeless: paths and commands, no counts or descriptions that go stale.

## 2. Folders and ignores

- Create `.claude/wow/plans/` and `.claude/wow/handoffs/done/` (add `.gitkeep` files).
- Add `graphify-out/` to `.gitignore` if not present.
- Ask: commit `.claude/wow/` (plans, handoffs and decisions shared across machines and teammates) or add it to `.gitignore` (repo stays clean; files stay on this machine only).

## 3. Report

- Project `.claude/skills/` or `.claude/agents/` overlapping wow flows (plan, implement, review, handoff) → list them; the user decides.
- Expected add-ons missing (`wow-context7`, `wow-graphify`) → mention, with install lines from the claude-wow `RADAR.md`.
- Suggest `/wow:graph` for larger repos.

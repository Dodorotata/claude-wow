---
name: help
description: Show the wow commands and flows. Run as /wow:help.
disable-model-invocation: true
---

Show this to the user as-is:

```
wow - TL;DR: plan → implement → session-end. Commit as you go, never push.

Setup
  /wow:init                       prepare project (CLAUDE.md slots, folders)
  /wow:graph                      build/refresh code graph (needs graphify)

Feature flow
  /wow:plan [auto|ask|grill] <text | #ticket>
                                  research, questions, mockups, review → agreed plan
  /wow:implement [plan folder]    stages: Sonnet builds, Opus verifies, commits
                                  → /code-review (+ Sonnet reviewer) → /simplify → docs
  /wow:ui <what> | check <mockup> mockup before, screenshot check after

Session
  /wow:commit                     doc/version/branch checks → commit or commit line
  /wow:session-end                anything unfinished?
  /wow:handoff [slug]             save state for next session
  /wow:pickup [file]              continue from a handoff

Records
  /wow:decision-log [text]        log a decision, or extract from chat
  /wow:ticket add|update|cleanup  tickets in the project's system
  /wow:doc-update [all [path]]    docs in line with unpushed commits (all: every doc vs code)

Maintenance
  /wow:radar                      look for new plugins/MCPs

Modes: auto = no questions · ask = important ones · grill = everything
Files: .claude/wow/{plans,handoffs,mockups,decisions.md}
```

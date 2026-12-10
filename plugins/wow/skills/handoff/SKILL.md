---
name: handoff
description: Save the session's state to a handoff file so a new session can continue. Run as /wow:handoff [slug].
argument-hint: "[slug]"
disable-model-invocation: true
---

# Handoff

Input: $ARGUMENTS

Write `.claude/wow/handoffs/<yyyy-mm-dd-HHMM>-<slug>.md` (local time; slug from the argument or a few words describing the work).

A fresh session knows only this file and the repo. Write only what it cannot find elsewhere; link plans, decisions, and files instead of copying them.

```
# <title>

TL;DR: <one or two lines: where things stand>

## Goal
## State        done / in progress / not started; branch; last commit
## Decisions    made this session (or link to decisions.md entries)
## Open         questions, blockers, risks
## Next step    concrete first action for the next session
## Files        paths that matter, one line each with why
```

Very short. Then tell the user the path and that `/wow:pickup` continues from it.

Log any unlogged decisions with `/wow:decision-log` first, after the user approves them.

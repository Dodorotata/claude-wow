---
name: session-end
description: Check for unfinished work before a session is closed. Run as /wow:session-end; also the last step of /wow:implement.
disable-model-invocation: true
---

# Session end

Scope: this session only. Ignore changes made before it or by the user.

Check, without changing anything:

| Check | How |
|---|---|
| Uncommitted edits | files this session edited, still uncommitted (`git status --short` filtered to them; skip if not a git repo) |
| Unfinished plan | plan worked on this session: stages not done |
| Open questions | asked this session, never answered |
| Unlogged decisions | made this session, not in `.claude/wow/decisions.md` |
| Stale docs | code this session changed, docs not updated |
| Running work | background agents, tasks, servers started this session |
| Leftovers | temp files, debug prints, TODOs added this session |

Report:

```
TL;DR: <all clear | N open items>
Done: <one line each>
Open: <one line each, with a proposed action: fix now / hand off / ignore>
```

Let the user choose per open item. If anything stays open, offer `/wow:handoff`.

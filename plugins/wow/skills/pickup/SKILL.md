---
name: pickup
description: Continue from a saved handoff. Run as /wow:pickup [handoff file].
argument-hint: "[handoff file]"
disable-model-invocation: true
---

# Pickup

Input: $ARGUMENTS

1. Argument given → use that handoff. Otherwise list `.claude/wow/handoffs/*.md` (not `done/`), newest first, one line each: date, slug, TL;DR. Ask which.
2. Read it and the files it links.
3. Check the repo matches: branch, last commit, working tree. Report any difference.
4. Move the handoff to `.claude/wow/handoffs/done/`.
5. Give the user a 3-line summary and the proposed next step. Wait for a go-ahead.

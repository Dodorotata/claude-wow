---
name: ticket
description: Add, update, or clean up tickets in the project's ticket system. Run as /wow:ticket add <text> | update <#id> <text> | cleanup.
argument-hint: "add <text> | update <#id> <text> | cleanup"
disable-model-invocation: true
---

# Ticket

Input: $ARGUMENTS

Ticket system: the `Tickets:` line in the project's `CLAUDE.md` (GitHub → `gh`, GitLab → `glab`, Jira → its MCP). Missing → ask, and offer to add the line.

Every change is shown to the user and confirmed before it is made.

## add <text>

Draft a short ticket: title (imperative, under 70 chars), body with TL;DR, context, acceptance criteria. Suggest labels if the project uses them. Show the draft; create on yes; return the link.

## update <#id> <text>

Read the ticket. Propose the change (comment, status, labels, body edit) in the fewest words. Apply on yes.

## cleanup

List open tickets. Propose, one line each, with reason:
- close: done (link the commit or PR), obsolete, or duplicate (link the original).
- update: stale wording, missing labels.
- keep: still valid.
Apply only the ones the user approves.

Writing: TL;DR first, very short, timeless.

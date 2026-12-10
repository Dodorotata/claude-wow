---
name: radar
description: Look for new Claude Code plugins, MCP servers and skills worth adding to claude-wow, compared against RADAR.md. Run as /wow:radar.
disable-model-invocation: true
---

# Radar

## 1. Read the current list

`RADAR.md` from the user's claude-wow clone: the current repo if it is one, else ask for its path. No clone → read `~/.claude/plugins/marketplaces/claude-wow/RADAR.md` (read-only).

## 2. Search

Web search for new or notable Claude Code plugins, MCP servers, and skills since the `Last checked` date, plus news on items already listed (major updates, deprecations). Prefer official sources and repos over reposts.

## 3. Propose

Only items relevant to the wow flows (planning, research, review, docs, tickets, UI, token savings) and not already listed. Per item, one line: name, link, what it does, overlap with wow, recommendation (adopt as add-on / try / skip) and why.

Data safety: flag anything that sends code to a third-party service.

## 4. Record

- With the user's approval, edit `RADAR.md` in the clone: add rows, update `Last checked`. The user commits and releases.
- Always: `mkdir -p ~/.claude/wow && touch ~/.claude/wow/radar-last-checked` (resets the 30-day reminder on this machine).

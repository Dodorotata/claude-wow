---
name: graph
description: Set up or refresh the graphify code graph for the current project, so code questions are answered from the graph instead of re-reading files. Run as /wow:graph.
disable-model-invocation: true
---

# Graph

## 1. Prerequisites

- `graphify` on PATH? No → tell the user to run `uv tool install "graphifyy[mcp]"` (Python 3.11+; package name has double y) and stop.
- `wow-graphify` add-on installed? No → mention `/plugin install wow-graphify@claude-wow` (gives the MCP server).

## 2. Build (code only, local)

Run `graphify extract . --code-only`. Local AST parsing: no code leaves the machine, no API key. Never run a headless semantic pass with other providers.

Graph already exists → this refreshes it.

## 3. First-time setup (ask before each)

- Search hooks + CLAUDE.md section: `graphify claude install --project` (check `--help` first). Show what it changed. If it wrote machine-specific absolute paths into a committed `.claude/settings.json`, tell the user and propose moving the hooks to `.claude/settings.local.json`.
- Keep the graph fresh: `graphify hook install` (git hooks rebuild after commit, checkout, merge, rebase). It also edits `.gitattributes` and local git config; say so.
- `.gitignore`: add `graphify-out/` if missing (graph is derived and rebuilt locally).

## 4. Report

TL;DR, then: graph path, `graphify-out/graph.html` to open as a visual map, and whether the MCP server will pick it up (restart the session if the add-on was just installed).

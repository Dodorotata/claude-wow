#!/usr/bin/env bash
# Starts graphify-mcp on the current project's graph (absolute path, as graphify requires).
graph="${CLAUDE_PROJECT_DIR:-$PWD}/graphify-out/graph.json"
if ! command -v graphify-mcp >/dev/null; then
  echo "graphify-mcp not found: uv tool install \"graphifyy[mcp]\"" >&2
  exit 1
fi
if [ ! -f "$graph" ]; then
  echo "No graph at $graph: run /wow:graph in this project" >&2
  exit 1
fi
exec graphify-mcp "$graph"

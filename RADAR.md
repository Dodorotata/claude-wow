# Radar

TL;DR: Plugins and MCPs considered for claude-wow, with status, reason and install line.

Last checked: 2026-12-10

## Add-ons (optional, work with or without wow)

| Item | Install | Reason |
|---|---|---|
| [context7](https://github.com/upstash/context7) | `/plugin install wow-context7@claude-wow` | Current library docs for research |
| [graphify](https://github.com/Graphify-Labs/graphify) | `uv tool install "graphifyy[mcp]"`, then `/plugin install wow-graphify@claude-wow` | Code graph cuts exploratory reading; local code-only extraction |

## Considered

| Item | Status | Reason |
|---|---|---|
| superpowers | skipped | Overlaps own plan/implement flows |
| caveman | skipped | Too terse for plans and discussions |
| oh-my-claudecode (OMC) | skipped | Large orchestration plugin, overlaps own flows |
| grill-me | skipped | Covered by `grill` mode in `/wow:plan` |
| [shunt](https://engineering.atspotify.com/2026/9/portal-by-spotify-cut-my-claude-code-token-usage-by-90/) | skipped | Needs Spotify Portal and a second AI provider; idea kept as later option |

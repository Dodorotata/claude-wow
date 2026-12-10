#!/usr/bin/env bash
# Injects wow rules into the session; on startup only, reminds about /wow:radar and duplicates.
root="${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}"
source=$(python3 -c 'import json, sys; print(json.load(sys.stdin).get("source", ""))' 2>/dev/null)

echo "# Rules from the wow plugin (always apply)"
for f in "$root"/rules/*.md; do
  echo
  cat "$f"
done

# Resume, clear and compact re-inject the rules but not the reminders.
[ -n "$source" ] && [ "$source" != startup ] && exit 0

stamp="$HOME/.claude/wow/radar-last-checked"
if [ ! -f "$stamp" ] || [ -n "$(find "$stamp" -mtime +30 2>/dev/null)" ]; then
  echo
  echo "Reminder for the user (mention once, briefly, in your first reply): /wow:radar has not run in 30+ days on this machine. Consider running it, and updating claude-wow, before starting new work."
fi

# User-level items that duplicate wow and can collide with it.
dups=()
for f in "$HOME"/.claude/rules/*.md; do [ -f "$f" ] && dups+=("$f (wow injects its own rules)"); done
for s in doc-update implement; do
  [ -d "$HOME/.claude/skills/$s" ] && dups+=("$HOME/.claude/skills/$s (replaced by /wow:$s)")
done
if python3 - <<'EOF' 2>/dev/null; then
import json, os, sys
home = os.path.expanduser("~")
enabled = json.load(open(f"{home}/.claude/settings.json")).get("enabledPlugins", {})
servers = json.load(open(f"{home}/.claude.json")).get("mcpServers", {})
sys.exit(0 if enabled.get("wow-context7@claude-wow") and "context7" in servers else 1)
EOF
  dups+=("user MCP context7 (provided by wow-context7; remove with: claude mcp remove context7 -s user)")
fi
if [ ${#dups[@]} -gt 0 ]; then
  echo
  echo "Reminder for the user (mention once, briefly, in your first reply): these duplicate wow and can collide with it. Ask whether to remove them:"
  printf -- "- %s\n" "${dups[@]}"
fi

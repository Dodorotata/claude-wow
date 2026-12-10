#!/usr/bin/env bash
# Injects wow rules into the session and reminds about /wow:radar when due.
root="${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}"

echo "# Rules from the wow plugin (always apply)"
for f in "$root"/rules/*.md; do
  echo
  cat "$f"
done

stamp="$HOME/.claude/wow/radar-last-checked"
if [ ! -f "$stamp" ] || [ -n "$(find "$stamp" -mtime +30 2>/dev/null)" ]; then
  echo
  echo "Reminder for the user (mention once, briefly, in your first reply): /wow:radar has not run in 30+ days on this machine. Consider running it, and updating claude-wow, before starting new work."
fi

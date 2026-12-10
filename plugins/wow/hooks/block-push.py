"""Blocks pushes from Claude (git push, gh pr create, gh repo sync): the user always pushes."""
import json
import re
import sys

try:
    command = json.load(sys.stdin).get("tool_input", {}).get("command", "")
except (json.JSONDecodeError, AttributeError):
    print("Blocked by wow: could not read the command to check for a push.", file=sys.stderr)
    sys.exit(2)

if re.search(r"\bgit\b(\s+-\S+(\s+\S+)?)*\s+push\b|\bgh\s+(pr\s+create|repo\s+sync)\b", command):
    print("Blocked by wow: never push. Tell the user the work is ready to push.", file=sys.stderr)
    sys.exit(2)

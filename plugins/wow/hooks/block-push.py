"""Blocks git push from Claude: the user always pushes."""
import json
import re
import sys

try:
    command = json.load(sys.stdin).get("tool_input", {}).get("command", "")
except (json.JSONDecodeError, AttributeError):
    sys.exit(0)

if re.search(r"\bgit\b(\s+-\S+(\s+\S+)?)*\s+push\b", command):
    print("Blocked by wow: never push. Tell the user the work is ready to push.", file=sys.stderr)
    sys.exit(2)

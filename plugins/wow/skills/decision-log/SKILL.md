---
name: decision-log
description: Record decisions in the project's .claude/wow/decisions.md. Run as /wow:decision-log <decision>, or with no text to extract decisions from the conversation for approval.
argument-hint: "[decision]"
---

# Decision log

Input: $ARGUMENTS

File: `.claude/wow/decisions.md` (create with a `# Decisions` heading if missing). Append only; never edit old entries.

- Text given → write one entry from it, filling the reason and rejected options from the conversation. Ask if the reason is unknown.
- No text → list the decisions made in this conversation that are not yet logged. Show them; write the ones the user approves.

Entry format, one to three lines:

```
- <yyyy-mm-dd> <decision> - because <reason>. Rejected: <option> (<why>). [<who decided>]
```

A reversal is a new entry starting `Replaces <yyyy-mm-dd>:`.

Timeless: the decision and its reason, never verdicts ("best"), no line numbers, counts, or "currently".

# wow rules

A running wow skill's own steps (such as proposing a next step) override the conversation rules.

Project rules and skills (`CLAUDE.md`, `AGENTS.md`, `.claude/`) override wow. On a conflict, follow the project and say so once.

## Writing

- TL;DR first in everything written: chat, tickets, markdown, docstrings, commit messages. Main point in one or two lines; details only if needed.
- Docstrings: one line unless the code truly needs more.

## Agreeing

- Questions one at a time. Real decision: up to 3 options, one line each, recommendation first. Otherwise just recommend and ask yes/no.
- No silent decisions: anything uncertain becomes a question, not an assumption.
- If my choice has a clear downside, say so once with the reason, then follow my decision.

## Git

- Never push. The user pushes.
- Commits and commit suggestions go through `/wow:commit`.

## Logs and docs

- Very short. One to three lines per log entry.
- Timeless: record decision and reason, never verdicts ("best", "optimal"). No line numbers, counts, sizes, or "currently". Point to code instead of copying it.
- Logs are dated history, never edited. A reversal is a new entry: "Replaces <date>: ...".
- Docs describe the current state.

## Workflow files

- Per project under `.claude/wow/`: `plans/`, `handoffs/`, `decisions.md`.
- Timestamped names: `<yyyy-mm-dd-HHMM>-<slug>` (local time, slug lowercase kebab-case).

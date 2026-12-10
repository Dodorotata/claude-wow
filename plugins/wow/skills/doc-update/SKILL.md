---
name: doc-update
description: Use when the user runs /wow:doc-update, or /wow:implement reaches its docs step, to bring the repository's documentation in line with unpushed commits.
model: sonnet
---

# Updating docs before a push

Docs describe what the code does now. The unpushed commits changed the code;
find every doc they made wrong or incomplete, and fix only those.

## 1. Know the repo's rules first

Read the repo's own instruction files (`AGENTS.md`, `CLAUDE.md`,
`CONTRIBUTING.md`, `README.md` , whichever exist). They decide:

- which files are generated or projected and must never be hand-edited;
- doc style and commit conventions;
- any doc the repo says to keep current (a skills list, a code map).

Repo rules win over this skill.

## 2. Find the changes

- Working tree dirty → stop and tell the user. This runs on committed work.
- Range: `git log --oneline @{upstream}..HEAD`. No upstream →
  `git merge-base HEAD origin/HEAD` (or the default branch) to `HEAD`.
- Read the full diff: `git diff <base>..HEAD`.

Nothing unpushed → say so and stop.

## 3. Find what the changes touch

From the diff, list what a reader could have learned elsewhere: renamed or
removed files, functions, commands, flags, env vars, config keys, routes, error
messages, and changed behaviour or rules.

Search the docs for each one (`git grep`). Docs are: README and other tracked
Markdown, the repo's skills, agent instruction files, `--help` text, docstrings
and comments that describe behaviour, and example config.

Also ask: does anything new need a sentence where similar things are already
documented? A new module in a code map, a new skill in a skills list, a new
command next to the others.

## 4. Edit

- Fix what is now false; add what is now missing. Nothing else.
- Minimum words, generic. No examples or history specific to this change.
- Cut text that is redundant or obsolete.
- Match the surrounding doc's voice, length, and format.
- No new doc files unless the user asks.
- No changelog-style "now does X" wording. Describe the current state.

## 5. Report

Leave the edits uncommitted and tell the user, in a few lines:

- each file changed and why;
- anything that looked stale but you were unsure about, unchanged;
- a suggested 1 line commit message in the repo's convention (e.g. `docs: ...`).

Inside `/wow:implement`, that flow commits the edits. Otherwise commit only when
the user confirms. If nothing needed changing, say that in one sentence.

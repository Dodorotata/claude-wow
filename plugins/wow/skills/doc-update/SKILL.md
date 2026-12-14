---
name: doc-update
description: Use when the user runs /wow:doc-update, or /wow:commit, /wow:session-end or /wow:implement checks docs, to find and fix documentation made stale by changes. With `all [path]` (or when the user asks to check all docs are up to date), checks every doc, or those for one part of the repo, against the current code.
model: sonnet
---

# Updating docs

Docs describe what the code does now. Find every doc the changes made wrong or
incomplete, and fix only those.

`all` mode: no diff. Every doc is checked against the current code, so staleness
from any past change is found too. `all <path>`: only docs under that path, plus
docs elsewhere that mention code under it.

## 1. Know the repo's rules first

Read the repo's own instruction files (`AGENTS.md`, `CLAUDE.md`,
`CONTRIBUTING.md`, `README.md` , whichever exist). They decide:

- which files are generated or projected and must never be hand-edited;
- doc style and commit conventions;
- any doc the repo says to keep current (a skills list, a code map).

Repo rules win over this skill.

## 2. Find the changes

Scope comes from the caller: the change being committed (`/wow:commit`), this
session's changes (`/wow:session-end`), the branch's commits (`/wow:implement`).

Run by the user without `all`: unpushed commits.
- Working tree dirty → stop and tell the user.
- Range: `git log --oneline @{upstream}..HEAD`. No upstream →
  `git merge-base HEAD origin/HEAD` (or the default branch) to `HEAD`.
- Nothing unpushed → say so and stop.

Read the full diff of the scope.

`all` mode: skip this step and step 3. Instead, read every doc (as listed in
step 3; with a path, only the docs in scope), list the claims it makes (names, commands, paths, behaviour, rules),
and check each against the current code.

## 3. Find what the changes touch

From the diff, list what a reader could have learned elsewhere: renamed or
removed files, functions, commands, flags, env vars, config keys, routes, error
messages, and changed behaviour or rules.

Search all docs (`git grep`) for each name, and for the topic of each changed
rule or behaviour (e.g. "commit message", "push", "version"), so docs the diff
did not touch are covered too. Docs are: README and other tracked Markdown, the
repo's skills, agents and rules files, agent instruction files, `--help` text,
docstrings and comments that describe behaviour, and example config.

Read each hit in context: does it still match?

Also ask: does anything new need a sentence where similar things are already
documented? A new module in a code map, a new skill in a skills list, a new
command next to the others.

## 4. Propose or edit

- Inside `/wow:implement`: edit directly; that flow commits the edits.
- Otherwise: list each stale line with a proposed fix. Edit only on the user's yes.

Editing:
- Fix what is now false; add what is now missing. Nothing else.
- Minimum words, generic. No examples or history specific to this change.
- Cut text that is redundant or obsolete.
- Match the surrounding doc's voice, length, and format.
- No new doc files unless the user asks.
- No changelog-style "now does X" wording. Describe the current state.

## 5. Report

Leave the edits uncommitted and tell the user, in a few lines:

- each file changed and why;
- anything that looked stale but you were unsure about, unchanged.

Commit only when the user confirms, via `/wow:commit`. If nothing needed
changing, say that in one sentence.

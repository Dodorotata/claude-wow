---
name: implement
description: Implement an approved /wow:plan stage by stage - Sonnet implements, main session verifies and commits, then review, docs and handoff to the user. Run as /wow:implement [plan folder].
argument-hint: "[plan folder]"
disable-model-invocation: true
---

# Implement

Input: $ARGUMENTS

The main session judges, runs checks, finds root causes, and commits. The `implementer` agent (Sonnet) writes the code. Never push.

## 1. Load

- Argument is a plan folder → use it. Empty → newest plan in `.claude/wow/plans/` with `status: ready` or `in-progress`; confirm with the user. None → ask.
- `status: in-progress` with work on the branch → ask which stage to resume.
- Read the project's `CLAUDE.md` / `AGENTS.md` / `CONTRIBUTING.md`: test and check commands, branch and commit conventions, invariants. Repo rules win over this skill.
- Working tree dirty → stop and ask.

## 2. Branch

On the default branch → create a feature branch named from the plan slug (repo convention if it has one). Set plan `status: in-progress`.

## 3. Stages

For each stage in the plan:
1. Start the `implementer` agent with the plan path, the stage, the repo's rules, and the check commands.
2. Run the stage's check yourself. Never report success without passing output.
3. Failing → find the root cause yourself, then send the implementer the cause and the intended fix, not the raw failure. Repeat.
4. Passing → commit via `/wow:commit` (stage summary). Mark the stage done in `plan.md`.

Plan proves wrong mid-way → stop, explain, and agree the change with the user before continuing. Log the decision.

## 4. Review

- Run `/code-review medium` on the branch.
- Plan mode `ask` or `grill` → also start the `code-reviewer` agent (Sonnet, fresh context) with only the user's original request, the plan path, and the git range.
- Triage all findings yourself: fix (send cause and fix to the implementer), ask the user (one at a time, with recommendation), or reject with a one-line reason.
- Rerun the full check. Commit via `/wow:commit`.

## 5. Simplify

Run `/simplify` on the branch's changes. Rerun the full check. Commit via `/wow:commit`.

## 6. Docs

Follow `/wow:doc-update` for the branch's commits. Also update the project's `CLAUDE.md` architecture map if structure changed. Commit via `/wow:commit`.

## 7. Hand over

- Set plan `status: done`.
- Give the user, short:
  - TL;DR of what was built.
  - How to test and verify it themselves: steps and expected results, per acceptance criterion.
  - PR title and description (what, why, how tested, `Closes #N` if from a ticket), each in a code block.
  - Reminder: `git reset --soft <base>` to review everything as one change.
- Run `/wow:session-end`.
- Say it is ready to push. Never push.

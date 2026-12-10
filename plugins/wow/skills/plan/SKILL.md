---
name: plan
description: Turn a feature request or ticket into a research-backed plan agreed with the user. Run as /wow:plan [auto|ask|grill] <description | #ticket | ticket URL>.
argument-hint: "[auto|ask|grill] <description | #ticket | URL>"
disable-model-invocation: true
---

# Plan

Input: $ARGUMENTS

Goal: a plan a separate session can implement without rediscovering anything, with as little ambiguity as practical, and explicit agreement from the user.

## 1. Parse

- First token `auto`, `ask` or `grill` (any case) is the mode; the rest is the request. No mode → propose one with a one-line reason and let the user confirm:
  - `auto`: small, clear change. No questions; every assumption written down.
  - `ask`: only questions that materially change scope, UX, architecture, data shape, migration or rollout.
  - `grill`: UI, architecture, or unclear scope. Every branch of the design, until full shared understanding.
- Request is `#123`, `123` or a ticket URL → read the ticket with the project's ticket tool (the `Tickets:` line in `CLAUDE.md`: GitHub → `gh issue view`, GitLab → `glab issue view`, Jira → its MCP). Unknown system → ask.
- Empty request → ask for one.
- Read the project's `CLAUDE.md` / `AGENTS.md`: architecture, architecture rules, conventions, test commands, UI tokens, worst-case content. No architecture rules → say so once under Risks.

## 2. Create the plan folder

`.claude/wow/plans/<yyyy-mm-dd-HHMM>-<slug>/` (local time; slug: a few words, lowercase kebab-case). A plan with a similar slug exists → ask whether to continue it or start a new one.

Write `plan.md` immediately as an outline: request summary, likely touch points, obvious constraints, `status: research-pending`. Decide nothing yet.

## 3. Research

Pick a depth and state it in the plan:
- Light: small change in code readable in minutes. Investigate yourself; add `## Findings` to the plan.
- Full: unfamiliar code, external library, several components. Start the `researcher` agent in the background, early, with the request, affected areas, and the `research.md` path in the plan folder. Wait for it before asking questions or finalizing.

## 4. Clarify (by mode)

- `auto`: ask only if a hard contradiction or missing prerequisite blocks you.
- `ask`: one question at a time, only high-impact ones. Each with options, pros/cons, and your recommendation. If code or research can answer it, answer it there instead.
- `grill`: interview the user relentlessly about every aspect of the plan until you reach a shared understanding. Walk down each branch of the design tree, resolving dependencies between decisions one by one. One question at a time, each with options, pros/cons and your recommendation. If the codebase can answer it, explore the codebase instead.

Update `plan.md` after each meaningful answer.

## 5. UI

If the plan adds or changes a layout (screen, card, list, row, dialog, or what one shows), follow `/wow:ui` before the review. The planner never settles a layout alone. Text-only changes skip the mockup but name their long-content case. In `auto`, write the layout as a proposal and say no mockup was agreed.

## 6. Plan review

In `ask` and `grill`, ask whether to run the `plan-reviewer` agent, with a recommendation (full research, several components, shared code, or data/protocol changes argue for it; a small fix rarely needs it). `auto` skips it unless asked.

If yes: start `plan-reviewer` in a fresh context with only the user's original request, the `plan.md` and `research.md` paths, and the repo root. Never pass your reasoning or what you want checked.

Triage each finding:
- fix: correct the plan (and `research.md` where the plan relies on it).
- research: answer from code or docs; if it becomes a decision, treat it as one.
- decide: ask the user, one at a time, with a recommendation. Never settle it by adding a constraint the user did not state.
- wrong: leave it out; give the reason in `## Plan review`.

Re-review only if triage changed the approach, sending only changed sections. No third round.

## 7. Shared understanding

Before finalizing, write a short summary and get the user's explicit yes:
- What will be built.
- What will not be built.
- How we will know it works: the acceptance criteria and their checks.
- Open risks.

## 8. Finalize

`status: ready` only after research, clarification, UI agreement, review (or its skip), and the user's yes. Append each decision to `.claude/wow/decisions.md` in the `/wow:decision-log` format. Tell the user: run `/clear`, then `/wow:implement <plan folder>` (a fresh context builds from the plan alone).

## plan.md format

```
---
status: research-pending | ready | in-progress | done
mode: auto | ask | grill
---
```
1. Title, TL;DR, request summary, research depth (link `research.md`)
2. Acceptance criteria `R1`, `R2`, …: one observable outcome each, with its check (test, command, or manual step). Non-goals
3. Decisions: resolved (with reason), open
4. Approach: per area, files and existing patterns to reuse
5. Stages: numbered, each small enough to verify and commit alone, each with its check and the `R`s it covers
6. UI surfaces (if any): user's decisions in their words, link to agreed mockup, unseen parts marked (proposal), long-content cases to test
7. Validation: test/check commands from `CLAUDE.md`, plus manual checks
8. Risks and follow-ups
9. Plan review: date, corrections, questions and their answers, rejected findings with reason; or one line saying it did not run

Short and timeless: no line numbers, no verdicts.

## Guardrails

- No questions or finalizing before research exists.
- No low-impact preference questions in `ask`. Layout questions are never low-impact.
- `auto` must not hide major assumptions.
- Stop and ask in every mode, `auto` included, when the plan:
  - breaks an architecture rule in `CLAUDE.md`
  - breaks a public contract (API, CLI flags, file or config formats, exports)
  - migrates or destructively changes data
  - touches auth, permissions, secrets or crypto
  - adds a dependency
  - weakens the safety net (removes or skips tests, suppresses lint/types, loosens CI)
  - changes CI, build or deploy config

  The user approves the exception (log it) or the plan changes.
- No product code edits, branches, or version bumps here.

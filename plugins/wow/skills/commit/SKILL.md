---
name: commit
description: Use whenever the user asks to commit or for a commit message, and for every commit in /wow:implement. Checks docs, version and branch, then commits or gives a one-line message. Run as /wow:commit.
---

# Commit

The only place commit steps live. Never push.

## 1. Check

- **Docs:** list doc lines the changes made stale, each with a proposed fix. Fix only on the user's yes.
- **Version:** repo `CLAUDE.md` has a version rule → check the bump is in the change; missing → propose the version.
- **Branch:** on the default branch → propose a feature branch name. Never commit there.

Inside `/wow:implement`: skip the docs check (its docs step covers it) and the question below; just commit.

## 2. Commit or suggest

Ask, one line: commit, or give a commit line?

Message: one line, TL;DR of the change, repo convention if it has one. Version bumped → end with `bump <plugin> to <version>`.
- Claude commits: subject starts with `claude: `, keep the Co-Authored-By trailer.
- Suggested for the user: neither.

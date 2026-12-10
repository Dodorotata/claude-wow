---
name: ui
description: Agree UI layouts with the user via mockups before building, and check the built UI against the agreed mockup after. Used by /wow:plan for layout changes; run as /wow:ui <what> or /wow:ui check <mockup>.
argument-hint: "<what to mock up> | check <mockup path>"
---

# UI

Input: $ARGUMENTS

Never settle a layout alone. Read the project's `CLAUDE.md` for UI tokens, shared components, target width, and worst-case content.

## Before: mockup

1. Ask, one at a time, each with a recommendation: where the user reaches it; layout and density; what each element shows and leaves out; what happens with long content.
2. Build a self-contained HTML mockup (inline CSS, no external assets) using the project's tokens and components. Fill it with worst-case content: longest real names and ids, 20+ list items, dialogs naming many items, longest translations. Target the project's width (phone width for mobile).
3. Show it (inline widget if the client supports it, else give the file path). Show alternatives when there is a real choice.
4. Save the agreed version as `mockup-<name>.html` in the plan folder (`.claude/wow/plans/...`), or `.claude/wow/mockups/<yyyy-mm-dd-HHMM>-<name>.html` without a plan.
5. Record in the plan: the user's decisions in their words, the mockup link, anything the user did not see marked (proposal), and the long-content cases to test.

## After: check

`/wow:ui check <mockup>` or at the end of a stage that built UI:
1. Get a screenshot of the real UI: browser or device tool if available, otherwise ask the user for one. Use the same worst-case content.
2. Compare with the agreed mockup. List differences, one line each: element, expected, actual.
3. Fix the ones that are bugs; ask the user about the ones that might be improvements.

---
name: grill-me-interactively
description: Grill me about a plan, decision, issue or idea, asking each round through the interactive selection UI. Use whenever the user asks to be grilled interactively ("grill me interactively", "grill me with the UI", "interactive grilling", "grill me via questions/picker"), even if a repository grilling skill also matches; this skill takes precedence over it.
---

## Rules

If the repository root has `.claude/skills/grilling/SKILL.md`, read it: its interviewing rules govern this session, and the presentation below replaces its text question format. Otherwise use these rules:

- Interview relentlessly until shared understanding. Map a **design tree**: each decision branches into the decisions that hang off it.
- Work in **rounds**. The **frontier** is every decision whose prerequisites are settled. Ask the whole frontier each round, then wait. A question depending on another open question belongs to a later round.
- Facts are your job: look up anything the environment can answer, via a background sub-agent when the lookup is broad. Only questions downstream of a running lookup wait for it. Decisions are the user's.
- Done when the frontier is empty: every branch visited, nothing silently assumed. Act only after the user confirms shared understanding.

## Presentation

Ask every question through `AskUserQuestion`:

- One frontier question per entry, up to 4 per call. A larger frontier takes consecutive calls within the same round; recompute the frontier only after all of them are answered.
- `header`: ≤12 chars. Options: 2–4, mutually exclusive, recommended one first with `(Recommended)` appended to its label. Each `description` carries the trade-off. "Other" is added automatically.
- `multiSelect: true` when options combine. `preview` when comparing concrete artifacts (layouts, snippets, config).
- An open-ended question still gets 2–4 plausible candidate answers; the user types a different one via "Other".
- Context too long for option descriptions goes in a short message right before the call.
- A rejected call where the user wants to clarify: ask what they want to clarify, answer, then re-pose the reformulated questions.

After each round, list the settled decisions one line each, then ask the next frontier.

When the frontier is empty, show every settled decision and confirm with one final `AskUserQuestion`: confirm shared understanding, or name a branch to revisit.

---
name: prototype
description: "Concept prototype - validate that the core idea is worth designing before writing GDDs. Run after $brainstorm and $setup-engine, or with --spike for a mid-production technical/design spike. Routes to HTML, Engine, or Paper path and produces a PROCEED/PIVOT/KILL verdict."
---
## Execution Metadata

These notes preserve the original CCGS execution intent. Codex uses only the frontmatter `name` and `description` for skill discovery; treat the entries below as workflow guidance, not runtime configuration.

- Argument hint: "[concept-description] [--path html|engine|paper] [--review full|lean|solo] [--spike]"
- User invocable: true
- Expected tools: read-files, search-with-rg, edit-with-apply-patch, run-shell, spawn-subagents, ask-user
- Intended model: gpt-5.5
- Intended lead agent: prototyper
- Isolation: worktree


# Prototype

This is the concept prototype workflow. It answers one question:
`Is this core idea actually fun or useful to interact with?`

Run it after `$brainstorm` and `$setup-engine`, before full GDD and architecture
work. It can also run later as a time-boxed spike with `--spike`.

Concept prototype outputs are throwaway artifacts under `prototypes/`. Production
code must never import from them, and prototype code must never import production
source.

## Phase 0: Parse Arguments

Extract:
- Concept description.
- `--path html|engine|paper` if provided.
- `--review full|lean|solo` if provided. Otherwise read `production/review-mode.txt`.
  If absent, default to `lean`.
- `--spike` if provided.

If `--spike` is present, jump to Spike Mode.

## Phase 1: Confirm Intent and Define the Question

Use Codex user input flow when available, otherwise present options in conversation:
- Prototype this concept: validate the core idea before writing GDDs.
- Skip because the concept is already proven: collect the evidence and stop.
- Mid-production spike: jump to Spike Mode.

If continuing, define a falsifiable hypothesis:

```text
If the player [does X], they will feel [Y]. We will know this is true if [measurable signal Z].
```

Also ask: `What is the riskiest assumption in this concept?`

If the concept is too vague to form a falsifiable hypothesis, stop and ask the user
to narrow the question. A prototype without a clear question is not useful.

Before building, mention that testing 2-3 small concept variants is often better
than iterating one weak concept repeatedly.

## Phase 2: Load Concept Context

Read these if present:
- `design/gdd/game-concept.md` for fantasy, pillars, and core loop.
- `AGENTS.md` for engine and project structure.
- `.codex/docs/technical-preferences.md` for engine, language, naming, and budgets.
- Existing `prototypes/**/PIVOT-NOTE.md` files when the new concept appears related.

## Phase 3: Choose the Prototype Path

If `--path` was provided, use it. Otherwise recommend a path and ask the user to
confirm.

Path guide:
- `engine`: platformer, action, racing, sports, top-down shooter, rhythm, horror,
  physics-heavy, or anything where feel/timing is the hypothesis.
- `html`: puzzle, word, card, idle, turn-based, or logic-first games where browser
  latency will not invalidate the result.
- `paper`: strategy, economy, progression, board-game-like rules, narrative branch
  structures, or any rules-first mechanic.

Use Codex user input flow when available:
- `HTML - browser prototype`: one self-contained file, fast to distribute, not for
  feel-sensitive mechanics.
- `Engine - native prototype`: validates feel, physics, and input timing; expects
  user-run iteration.
- `Paper - rules document + play log`: fastest rules validation; cannot validate
  moment-to-moment feel.

## Phase 4: Plan Scope

Define the minimum viable prototype in 3-5 bullets:
- Hypothesis.
- Riskiest assumption and how this prototype tests it first.
- Absolute minimum needed to answer the question.
- Explicit cuts: menus, save systems, production architecture, polish, and extra mechanics.

Scope rule: test one mechanic or one design question. If scope covers more than one,
cut it down.

Present the plan and get confirmation before writing files.

After confirmation, ask: `May I write the session checkpoint to production/session-state/active.md?`
If approved, write or update it with concept name, hypothesis, chosen path, scope,
and current phase.

## Phase 5: Implement

Ask: `May I create the prototype directory at prototypes/[concept-name]-concept/ and begin implementation?`

If approved, create the directory. Every source file should begin with:

```text
// PROTOTYPE - NOT FOR PRODUCTION
// Question: [Core question being tested]
// Date: [Current date]
```

Relaxed prototype standards:
- Hardcode values freely.
- Use placeholder art and debug shapes.
- Skip non-critical error handling.
- Use the simplest approach that answers the question.
- Copy code locally instead of importing production modules.
- Do not add polish, menus, music, save systems, or unrelated UI.

Path outputs:
- HTML: write `prototypes/[concept-name]-concept/prototype.html` with all CSS,
  JS, and placeholder assets inline. It must open by double-clicking, no server.
- Engine: write a minimal runnable engine project in
  `prototypes/[concept-name]-concept/`. Ask the user to run it and paste errors or
  observations. Iterate until playable or the sunk-cost rule triggers.
- Paper: write `rules.md` and `play-log.md`. The play log should walk through one
  complete simulated play cycle with decisions, random rolls if relevant, and outcomes.

Engine sunk-cost rule: if the build has not reached a playable state after roughly
2 hours of iteration, stop and reframe the hypothesis or switch path.

## Phase 6: Playtest Debrief

Do not generate a report until observations are collected.

Prompt by path:
- HTML: ask the user to open `prototype.html`, play as a new player, and return.
- Engine: ask the user to run through the playable build several times as a player.
- Paper: ask the user to read `rules.md` and walk through `play-log.md`, ideally
  with another tester.

Ask one question at a time:
1. Did the hypothesis hold: CONFIRMED, PARTIALLY CONFIRMED, or REFUTED? What did you see?
2. What was the moment, if any, where it worked?
3. What was the most frustrating, confusing, or broken moment?
4. What surprised you, good or bad?
5. Verdict: PROCEED, PIVOT, or KILL, and one sentence why.

If answers are vague, ask for the specific moment. Reports need concrete observations.

## Phase 7: Generate Prototype Report

Read `.codex/docs/templates/prototype-report.md` for structure.

Fill every section with session-specific observations. No generic filler.

Ask: `May I write this report to prototypes/[concept-name]-concept/REPORT.md?`

If approved:
- Write `REPORT.md`.
- Update `prototypes/index.md` (create if missing) with concept name, date, path,
  verdict, and a link to the report.
- If a pivot chain exists, note the chain.

## Phase 8: Creative Director Review

Review mode:
- `solo`: skip and note `CD-PLAYTEST skipped - Solo mode.`
- `lean`: skip and note `CD-PLAYTEST skipped - Lean mode.`
- `full`: if `design/gdd/game-concept.md` has game pillars, spawn
  `creative-director` via Codex subagent dispatch using gate `CD-PLAYTEST` from
  `.codex/docs/director-gates.md`.

Pass the report path/content, original hypothesis, and game pillars/core fantasy.
If the creative-director verdict differs, ask before updating `REPORT.md`.

## Phase 9: Summary and Next Steps

Output the hypothesis, result, final recommendation, and report path.

If `PROCEED`, recommend:
1. `$design-review design/gdd/game-concept.md`
2. `$gate-check`
3. `$art-bible` if visual identity is not defined
4. `$map-systems`
5. `$design-system [mechanic]`
6. `$review-all-gdds`

If `PIVOT`, ask:
1. What specifically worked that should carry forward?
2. What is the single most important thing to change?

Then ask: `May I write this to prototypes/[concept-name]-concept/PIVOT-NOTE.md?`
If approved, write the original hypothesis, what to keep, what to change, and the
revised hypothesis. Recommend `$prototype [revised-concept]` or `$brainstorm [hint]`.

If `KILL`, confirm the verdict with concrete evidence. If sound, ask:
`May I append this concept to prototypes/GRAVEYARD.md?`
If approved, add kill reason, what worked, what failed, and what to try differently.

## Spike Mode

Triggered by `--spike` or the Mid-production spike choice.

Purpose: answer a specific design or technical question in about 4 hours, without
GDD prerequisites or phase-gate implications.

Workflow:
1. Ask for the spike question in one sentence: `Can we [do X] using [approach Y]?`
2. Choose HTML, Engine, or Paper path.
3. Scope to 2-3 bullets and one question.
4. Build with prototype standards and a hard 4-hour cap.
5. Ask whether the spike answered the question: YES, NO, or PARTIAL, and why.
6. Ask: `May I write SPIKE-NOTE.md under prototypes/[concept-name]-spike-[date]/?`
7. If approved, write question, result, and next action.
8. Ask before updating `production/session-state/active.md` to clear the spike.

No creative-director gate. No phase gate. No PROCEED/PIVOT/KILL.

## Constraints

- Prototype code must never import from production source files.
- Production code must never import from `prototypes/`.
- If the recommendation is PROCEED, production implementation is rewritten from scratch.
- Total concept prototype effort is capped at one day.
- Test one mechanic or question.
- No polish unless polish is the mechanic being tested.
- Three PIVOT iterations on the same concept force a KILL discussion.
- Multiplayer/network feel requires real peers or simulated latency; local prototypes
  can validate interest, not network feel.

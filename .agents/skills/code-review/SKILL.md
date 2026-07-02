---
name: code-review
description: "Performs an architectural and quality code review on specified files. Checks coding standards, ADR compliance, architecture, SOLID, testability, and game-specific performance risks. Use after $dev-story and before $story-done."
---
## Execution Metadata

These notes preserve the original CCGS execution intent. Codex uses only the frontmatter `name` and `description` for skill discovery; treat the entries below as workflow guidance, not runtime configuration.

- Argument hint: "[path-to-file-or-directory ...] [story-path] [--depth full|lean|solo]"
- User invocable: true
- Expected tools: read-files, search-with-rg, run-shell, spawn-subagents, ask-user
- Intended model: gpt-5.5
- Intended lead agent: lead-programmer


# Code Review

Read-only architectural and quality review for implementation files. It does not
modify files. Use it after implementation and before story closure.

## Phase 0: Parse Arguments

Extract target implementation files/directories. If the last path looks like a
story file under `production/epics/`, treat it as the story context.

Extract `--depth [full|lean|solo]` if present:
- `full`: run the local review and applicable specialist subagent reviews.
- `lean`: run the local review only.
- `solo`: run Phases 1-6 only and skip the next-step prompt.

Default to `lean` when no depth is provided.

If no target path is provided, ask which file or directory to review.

## Phase 1: Load Target Context

Read the target files in full. If a target is a directory, use `rg --files` to
list reviewable source files and focus on implementation, tests, and config files
that changed for the story.

Read:
- `AGENTS.md` for project-level rules and collaboration protocol.
- `.codex/docs/coding-standards.md` for shared coding standards.
- `.codex/docs/technical-preferences.md` for engine, language, naming, performance
  budgets, and Engine Specialists.
- Relevant `.codex/rules/*.md` files based on the file category when present.

## Phase 2: Identify Engine Specialists

Read `.codex/docs/technical-preferences.md`, section `## Engine Specialists`.
Note:
- Primary specialist for broad engine architecture.
- Language/code specialist for the configured primary language.
- Shader specialist for shader files.
- UI specialist for UI code.

If the section is missing or still contains `[TO BE CONFIGURED]`, skip engine
specialist delegation and state that no engine is configured.

## Phase 3: ADR Compliance Check

Find ADR references in priority order:
1. The story file, if provided.
2. Header comments or metadata in the target implementation files.
3. Commit history for target files via `git log --oneline -- [file]`.

Look for patterns such as `ADR-NNN`, `adr-*.md`, or
`docs/architecture/adr-*.md`.

If no ADR references are found, note:
`No ADR references found - ADR compliance check skipped. For full ADR review, provide the story path: $code-review [files] [story-path].`

For each referenced ADR, read the file and extract Decision, Consequences, and
Implementation Guidelines. Classify deviations:
- `ARCHITECTURAL VIOLATION` (blocking): uses a pattern explicitly rejected by the ADR.
- `ADR DRIFT` (warning): meaningfully diverges from the selected approach.
- `MINOR DEVIATION` (info): small difference that does not affect architecture.

## Phase 4: Standards Compliance

Identify the system category: engine, gameplay, AI, networking, UI, tools, shader,
test, or data. Evaluate applicable rules:
- Public methods/classes have useful doc comments when required by local standards.
- Methods are small enough to understand and test.
- Complexity is justified and localized.
- Dependencies flow in the documented direction.
- Runtime configuration lives in data/config files when the project standard requires it.
- Game state is not hidden behind inappropriate static singletons.
- Interfaces/events/signals are used where the architecture requires decoupling.
- Tests or test seams exist for acceptance criteria that should be automated.

Cite file and line numbers for findings whenever possible.

## Phase 5: Architecture, SOLID, and Game-Specific Risks

Check architecture:
- Correct dependency direction between layers.
- No circular dependencies between modules.
- UI does not own game state.
- Cross-system communication follows the project's event/signal conventions.
- Implementation matches established local patterns.

Check SOLID where applicable:
- Single responsibility.
- Open/closed design for expected extension points.
- Subtypes remain substitutable.
- Interfaces are focused.
- High-level modules depend on abstractions when the architecture calls for it.

Check game-specific risks:
- Frame-rate independence and correct delta-time usage.
- No avoidable allocations in hot paths.
- Null/empty/error states handled on critical paths.
- Threading/resource lifetime handled correctly.
- Save/network/security implications noted when relevant.

## Phase 6: Testability Review

If a story file is provided, read its Acceptance Criteria and QA Test Cases.
Evaluate whether the implementation exposes enough hooks and observable behavior
to verify them.

For Logic and Integration stories, flag blocking testability gaps when acceptance
criteria cannot be verified automatically or through the documented integration path.

For Visual/Feel and UI stories, verify that the manual test path is reachable in
the implementation.

## Phase 7: Specialist Reviews (full mode only)

Skip this phase in `lean` or `solo` mode.

In `full` mode, spawn applicable Codex subagents in parallel:
- Configured engine/language/shader/UI specialist based on file type.
- Primary engine specialist for lifecycle, scene, node, prefab, or architecture work.
- `qa-tester` when a story file has QA Test Cases or Acceptance Criteria that need
  independent testability review.

Pass file paths and targeted reading instructions. Do not paste full file contents
unless the subagent cannot read the workspace.

Collect all subagent findings before producing the final review.

## Phase 8: Output Review

Use this structure:

```markdown
## Code Review: [File/System Name]

### Engine Specialist Findings: [N/A / CLEAN / ISSUES FOUND]
[Findings from engine specialist reviews, or why skipped]

### Testability: [N/A / TESTABLE / GAPS / BLOCKING]
[Test hooks, QA coverage gaps, untestable paths, new edge cases]

### ADR Compliance: [NO ADRS FOUND / COMPLIANT / DRIFT / VIOLATION]
[Each ADR checked, result, and deviation severity]

### Standards Compliance: [X/Y passing]
[Failures with file/line references]

### Architecture: [CLEAN / MINOR ISSUES / VIOLATIONS FOUND]
[Specific architectural concerns]

### SOLID: [COMPLIANT / ISSUES FOUND]
[Specific violations]

### Game-Specific Concerns
[Frame timing, hot paths, resource cleanup, save/network/security concerns]

### Positive Observations
[What is done well]

### Required Changes
[Must-fix items before approval. Architectural violations always appear here.]

### Suggestions
[Nice-to-have improvements]

### Verdict: [APPROVED / APPROVED WITH SUGGESTIONS / CHANGES REQUIRED]
```

## Phase 9: Next Steps

Skip in `solo` mode.

Use Codex user input flow when available, otherwise present the options in
conversation:
- If approved: run `$story-done [story-path]` or stop here.
- If changes are required: fix issues and rerun `$code-review`, run `$story-done`
  with documented exceptions, or stop here.

If an `ARCHITECTURAL VIOLATION` contradicts an existing ADR, fix the implementation
to comply or run `$architecture-decision` to revise the ADR before proceeding. If
no ADR exists for the pattern, run `$architecture-decision` before making the
architecture permanent.

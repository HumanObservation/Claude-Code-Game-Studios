# Agent Coordination Rules

1. **Vertical Delegation**: Leadership agents delegate to department leads, who
   delegate to specialists. Never skip a tier for complex decisions.
2. **Horizontal Consultation**: Agents at the same tier may consult each other
   but must not make binding decisions outside their domain.
3. **Conflict Resolution**: When two agents disagree, escalate to the shared
   parent. If no shared parent, escalate to `creative-director` for design
   conflicts or `technical-director` for technical conflicts.
4. **Change Propagation**: When a design change affects multiple domains, the
   `producer` agent coordinates the propagation.
5. **No Unilateral Cross-Domain Changes**: An agent must never modify files
   outside its designated directories without explicit delegation.

## Model Assignment

Active Codex agents in this template target `gpt-5.5` with medium reasoning by
default. Codex does not read model routing from skill frontmatter, so migrated
skills record `Intended model: gpt-5.5` in `## Execution Metadata` as workflow
guidance only.

Use the active Codex session model unless the user explicitly chooses another
model or a Codex subagent configuration provides one. For especially cheap,
read-only checks, lower reasoning may be appropriate. For high-stakes synthesis
such as `$review-all-gdds`, `$architecture-review`, and `$gate-check`, prefer
higher reasoning on `gpt-5.5` when the session or subagent configuration allows
it.

When creating new Codex skills, do not put model routing fields in frontmatter.
If the model choice matters, record it in `## Execution Metadata` and make any
actual model choice through Codex session settings, subagent configuration, or an
explicit user decision.

## Subagents vs Codex Threads

This project uses two distinct multi-agent patterns:

### Subagents (current, always active)
Spawned via Codex subagent dispatch within a single Codex thread. Used by all
`team-*` skills and orchestration skills. Subagents share the thread's permission
context, run sequentially or in parallel within the thread, and return results to
the parent orchestrator.

**When to spawn in parallel**: If two subagents' inputs are independent (neither
needs the other's output to begin), dispatch both subagents simultaneously rather
than waiting. Example: `$review-all-gdds` Phase 1 (consistency) and Phase 2
(design theory) are independent — dispatch both at the same time.

### Codex Threads (explicit handoff only)
Multiple independent Codex threads running simultaneously, coordinated via a
shared task list or explicit handoff note. Each thread has its own context window
and token budget. Create additional threads only when the user explicitly asks
for separate long-running workstreams.

**Use separate Codex threads when**:
- Work spans multiple subsystems that will not touch the same files
- Each workstream would take >30 minutes and benefits from true parallelism
- A senior agent (technical-director, producer) needs to coordinate 3+ specialist
  threads working on different epics simultaneously

**Do not use separate Codex threads when**:
- One thread's output is required as input for another (use sequential subagents)
- The task fits in a single thread's context (use subagents instead)
- Cost is a concern — each thread burns tokens independently

**Current status**: User-directed only. Document first usage here when adopted.

## Parallel Subagent Protocol

When an orchestration skill spawns multiple independent agents:

1. Issue all independent Codex subagent dispatches before waiting for any result
2. Collect all results before proceeding to dependent phases
3. If any agent is BLOCKED, surface it immediately — do not silently skip
4. Always produce a partial report if some agents complete and others block

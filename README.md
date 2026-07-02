<p align="center">
  <h1 align="center">Codex Game Studios</h1>
  <p align="center">
    Turn a single Codex workspace into a full game development studio.
    <br />
    49 agents. 73 migrated skills. 12 hooks. One coordinated AI team.
  </p>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href=".codex/agents"><img src="https://img.shields.io/badge/agents-49-blueviolet" alt="49 Agents"></a>
  <a href=".agents/skills"><img src="https://img.shields.io/badge/skills-73-green" alt="73 Skills"></a>
  <a href=".codex/hooks"><img src="https://img.shields.io/badge/hooks-12-orange" alt="12 Hooks"></a>
  <a href=".codex/rules"><img src="https://img.shields.io/badge/rules-11-red" alt="11 Rules"></a>
  <a href=".codex/docs/templates"><img src="https://img.shields.io/badge/templates-41-lightgrey" alt="41 Templates"></a>
</p>

---

## Why This Exists

Building a game solo with AI is powerful, but a single chat session has no studio structure. No one stops you from hardcoding magic numbers, skipping design docs, or writing spaghetti code. There is no QA pass, no design review, no one asking "does this actually fit the game's vision?"

**Codex Game Studios** gives your Codex workspace the structure of a real studio. Instead of one general-purpose assistant, you get specialized agents organized into a studio hierarchy: directors who guard the vision, department leads who own their domains, and specialists who do the hands-on work. Each agent has defined responsibilities, escalation paths, and quality gates.

The result: you still make every decision, but now you have a team that asks the right questions, catches mistakes early, and keeps your project organized from first brainstorm to launch.

---

## Migration Status

This repository is the Codex Game Studios template. The primary runtime assets are:

| Asset | Location | Status |
|-------|----------|--------|
| Agents | `.codex/agents/` | 49 TOML agent definitions |
| Skills | `.agents/skills/` | 73 migrated Codex skills |
| Hooks | `.codex/hooks/` and `.codex/hooks.json` | 12 hook scripts and Codex hook config |
| Rules | `.codex/rules/` | 11 path-oriented rule documents |
| Docs and templates | `.codex/docs/` | Workflow docs, references, and 41 templates |

New work should target `.codex/` and `.agents/skills/`.

---

## What's Included

| Category | Count | Description |
|----------|-------|-------------|
| **Agents** | 49 | Specialized subagents across design, programming, art, audio, narrative, QA, and production |
| **Skills** | 73 | Codex skill workflows for onboarding, design, architecture, implementation, QA, release, prototyping, and studio orchestration |
| **Hooks** | 12 | Validation and lifecycle scripts for commits, pushes, assets, session state, subagent audit trails, and gap detection |
| **Rules** | 11 | Path-oriented coding standards for gameplay, engine, AI, UI, networking, tests, prototypes, and design docs |
| **Templates** | 41 | Document templates for GDDs, UX specs, ADRs, sprint plans, HUD design, accessibility, release notes, and more |

## Studio Hierarchy

Agents are organized into three tiers, matching how real studios operate:

```text
Tier 1 - Directors
  creative-director    technical-director    producer

Tier 2 - Department Leads
  game-designer        lead-programmer       art-director
  audio-director       narrative-director    qa-lead
  release-manager      localization-lead

Tier 3 - Specialists
  gameplay-programmer  engine-programmer     ai-programmer
  network-programmer   tools-programmer      ui-programmer
  systems-designer     level-designer        economy-designer
  technical-artist     sound-designer        writer
  world-builder        ux-designer           prototyper
  performance-analyst  devops-engineer       analytics-engineer
  security-engineer    qa-tester             accessibility-specialist
  live-ops-designer    community-manager
```

### Engine Specialists

The template includes agent sets for all three major engines. Use the set that matches your project:

| Engine | Lead Agent | Sub-Specialists |
|--------|------------|-----------------|
| **Godot 4** | `godot-specialist` | GDScript, Shaders, GDExtension, C# |
| **Unity** | `unity-specialist` | DOTS/ECS, Shaders/VFX, Addressables, UI Toolkit |
| **Unreal Engine 5** | `unreal-specialist` | GAS, Blueprints, Replication, UMG/CommonUI |

## Codex Skills

Codex loads workflows from `.agents/skills/`. Use the `$command` shorthand in project docs, for example `$start` or `$setup-engine`, or ask Codex to use the skill by name.

**Onboarding & Navigation**
`start` `help` `project-stage-detect` `setup-engine` `adopt`

**Game Design**
`brainstorm` `map-systems` `design-system` `quick-design` `review-all-gdds` `propagate-design-change`

**Art & Assets**
`art-bible` `asset-spec` `asset-audit`

**UX & Interface Design**
`ux-design` `ux-review`

**Architecture**
`create-architecture` `architecture-decision` `architecture-review` `create-control-manifest`

**Stories & Sprints**
`create-epics` `create-stories` `dev-story` `sprint-plan` `sprint-status` `story-readiness` `story-done` `estimate`

**Reviews & Analysis**
`design-review` `balance-check` `content-audit` `scope-check` `perf-profile` `tech-debt` `gate-check` `consistency-check` `security-audit`

**QA & Testing**
`qa-plan` `smoke-check` `soak-test` `regression-suite` `test-setup` `test-helpers` `test-evidence-review` `test-flakiness` `skill-test` `skill-improve`

**Production**
`milestone-review` `retrospective` `bug-report` `bug-triage` `reverse-document` `playtest-report`

**Release**
`release-checklist` `launch-checklist` `changelog` `patch-notes` `hotfix` `day-one-patch`

**Creative & Content**
`onboard` `localize` `vertical-slice`

**Team Orchestration**
`team-combat` `team-narrative` `team-ui` `team-release` `team-polish` `team-audio` `team-level` `team-live-ops` `team-qa`

## Getting Started

### Prerequisites

- [Git](https://git-scm.com/)
- Codex with this repository opened as the workspace
- Recommended: [jq](https://jqlang.github.io/jq/) for hook validation and Python 3 for JSON validation

All hooks are intended to fail gracefully if optional tools are missing. Missing tools reduce validation coverage but should not block ordinary work.

### Setup

1. **Clone or use as template**:
   ```bash
   git clone https://github.com/Donchitos/Claude-Code-Game-Studios.git my-game
   cd my-game
   ```

2. **Open the folder in Codex**.

3. **Ask Codex to use the `start` skill**. The skill asks where you are: no idea, vague concept, clear design, or existing work. It then guides you to the right workflow.

   Or jump directly to a specific skill if you already know what you need:
   - `brainstorm` - explore game ideas from scratch
   - `setup-engine godot 4.6` - configure your engine if you already know
   - `project-stage-detect` - analyze an existing project

## Project Structure

```text
AGENTS.md                           # Codex workspace instructions
.codex/
  hooks.json                        # Codex hook registration
  agents/                           # 49 agent definitions (TOML)
  hooks/                            # 12 hook scripts
  rules/                            # 11 rule documents
  docs/
    workflow-catalog.yaml           # 7-phase pipeline definition
    templates/                      # 41 document templates
.agents/
  skills/                           # Codex skill workflows
src/                                # Game source code
assets/                             # Art, audio, VFX, shaders, data files
design/                             # GDDs, narrative docs, level designs
docs/                               # Technical documentation and ADRs
tests/                              # Test suites
tools/                              # Build and pipeline tools
prototypes/                         # Throwaway prototypes
production/                         # Sprint plans, milestones, release tracking
```

## How It Works

### Agent Coordination

Agents follow a structured delegation model:

1. **Vertical delegation** - directors delegate to leads, leads delegate to specialists
2. **Horizontal consultation** - same-tier agents can consult each other but cannot make binding cross-domain decisions
3. **Conflict resolution** - disagreements escalate up to the shared parent (`creative-director` for design, `technical-director` for technical)
4. **Change propagation** - cross-department changes are coordinated by `producer`
5. **Domain boundaries** - agents avoid modifying files outside their domain without explicit delegation

### Collaborative, Not Autonomous

This is **not** an auto-pilot system. Every agent follows a strict collaboration protocol:

1. **Ask** - agents ask questions before proposing solutions
2. **Present options** - agents show 2-4 options with pros/cons
3. **You decide** - the user always makes the call
4. **Draft** - agents show work before finalizing
5. **Approve** - nothing gets written without your sign-off

You stay in control. The agents provide structure and expertise, not autonomy.

### Automated Safety

Hooks are registered in `.codex/hooks.json` and live in `.codex/hooks/`:

| Hook | Trigger | What It Does |
|------|---------|--------------|
| `validate-commit.sh` | PreToolUse shell command | Checks for hardcoded values, TODO format, JSON validity, and design doc sections when relevant |
| `validate-push.sh` | PreToolUse shell command | Warns on pushes to protected branches when relevant |
| `validate-assets.sh` | PostToolUse file edit | Validates naming conventions and JSON structure for assets |
| `session-start.sh` | Session start | Shows current branch and recent commits for orientation |
| `detect-gaps.sh` | Session start | Detects fresh projects and missing design docs |
| `pre-compact.sh` | Before compaction | Preserves session progress notes |
| `post-compact.sh` | After compaction | Reminds Codex to restore session state from `active.md` |
| `notify.sh` | Notification event | Shows Windows toast notification via PowerShell where available |
| `session-stop.sh` | Session close | Archives `active.md` to session log and records git activity |
| `log-agent.sh` | Subagent start | Starts a subagent audit trail |
| `log-agent-stop.sh` | Subagent stop | Completes a subagent audit trail |
| `validate-skill-change.sh` | PostToolUse file edit | Advises running `skill-test` after `.agents/skills/` changes |

> **Note:** The hook migration is still being validated. Treat hook results as a safety net, not as the only source of truth, until the Codex runtime smoke tests are complete.

### Path-Oriented Rules

The rule documents in `.codex/rules/` capture standards by area:

| Path | Enforces |
|------|----------|
| `src/gameplay/**` | Data-driven values, delta time usage, no UI references |
| `src/core/**` | Zero allocations in hot paths, thread safety, API stability |
| `src/ai/**` | Performance budgets, debuggability, data-driven parameters |
| `src/networking/**` | Server-authoritative, versioned messages, security |
| `src/ui/**` | No game state ownership, localization-ready, accessibility |
| `design/gdd/**` | Required sections, formula format, edge cases |
| `tests/**` | Test naming, coverage requirements, fixture patterns |
| `prototypes/**` | Relaxed standards, README required, hypothesis documented |

## Design Philosophy

This template is grounded in professional game development practices:

- **MDA Framework** - Mechanics, Dynamics, Aesthetics analysis for game design
- **Self-Determination Theory** - Autonomy, Competence, Relatedness for player motivation
- **Flow State Design** - Challenge-skill balance for player engagement
- **Bartle Player Types** - Audience targeting and validation
- **Verification-Driven Development** - tests first, then implementation

## Customization

This is a **template**, not a locked framework. Everything is meant to be customized:

- **Add/remove agents** - delete agent files you do not need, add new ones for your domains
- **Edit agent prompts** - tune agent behavior, add project-specific knowledge
- **Modify skills** - adjust workflows to match your team's process
- **Add rules** - create new rule documents for your project's directory structure
- **Tune hooks** - adjust validation strictness, add new checks
- **Pick your engine** - use the Godot, Unity, or Unreal agent set
- **Set review intensity** - `full`, `lean`, or `solo`; set during `start` or edit `production/review-mode.txt`

## Platform Support

Primary development and testing has been on Windows with Git Bash and WSL-style paths. Hooks use POSIX-compatible shell patterns and include fallbacks for missing tools, so they should run on macOS and Linux once paths are configured correctly. Cross-platform testing is ongoing.

## Community

- **Discussions** - [GitHub Discussions](https://github.com/Donchitos/Claude-Code-Game-Studios/discussions) for questions, ideas, and showcasing what you have built
- **Issues** - [Bug reports and feature requests](https://github.com/Donchitos/Claude-Code-Game-Studios/issues)

---

## Supporting This Project

Codex Game Studios is free and open source. If it saves you time or helps you ship your game, consider supporting continued development:

<p>
  <a href="https://www.buymeacoffee.com/donchitos3"><img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black" alt="Buy Me a Coffee"></a>
  &nbsp;
  <a href="https://github.com/sponsors/Donchitos"><img src="https://img.shields.io/badge/GitHub%20Sponsors-ea4aaa?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="GitHub Sponsors"></a>
</p>

- **[Buy Me a Coffee](https://www.buymeacoffee.com/donchitos3)** - one-time support
- **[GitHub Sponsors](https://github.com/sponsors/Donchitos)** - recurring support through GitHub

Sponsorships help fund time spent maintaining skills, adding new agents, keeping up with Codex/runtime changes, and responding to community issues.

---

*Migrated for Codex. Maintained and extended; contributions welcome via [GitHub Discussions](https://github.com/Donchitos/Claude-Code-Game-Studios/discussions).*

## License

MIT License. See [LICENSE](LICENSE) for details.

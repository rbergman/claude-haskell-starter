# Haskell Starter

A minimal Haskell project scaffold with Claude Code integration.

## Prerequisites

- GHC 9.4+
- Cabal 3.8+
- Beads (see below)

## Beads (Issue Tracking)

### Install (macOS/Linux)
curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash

### Healthcheck

Run `bd doctor` and if issues are found, follow instructions.

## Quick Start

```bash
# First time: install hpack and hspec-discover
make setup

# Build
make build

# Test
make test

# Run
make run
```

Or without make:
```bash
cabal install hpack hspec-discover --ignore-project
hpack && cabal build
cabal test
cabal run haskell-starter
```

## Project Structure

```
haskell-starter/
├── src/Starter/      # Library source
├── app/              # Executable entry point
├── test/Starter/     # Tests (HSpec + QuickCheck)
├── .claude/          # Claude Code skills and commands
├── package.yaml      # Project config (hpack format)
├── Makefile          # Common commands
└── CLAUDE.md         # AI assistant instructions
```

## Make Targets

| Target | Action |
|--------|--------|
| `make setup` | Install hpack and hspec-discover |
| `make build` | Generate cabal file and build |
| `make test` | Run all tests |
| `make run` | Run the application |
| `make clean` | Remove build artifacts |

## Development with Claude Code

This repo includes skills for Claude Code:

- **haskell-pro** - Haskell language expertise
- **tdd** - Test-driven development
- **debugging** - Systematic bug investigation
- **orchestrator/subagents** - Session patterns

See `CLAUDE.md` for AI assistant setup.

---

## Appendix: Workflow Reference

### The Development Loop

**Phase 1 — Convergence:** Discuss until aligned. Activate `haskell-pro` for Haskell work. Use `/refine` for ambiguous specs.

**Phase 2 — Task Breakdown:** Create beads (`bd create`), set dependencies (`bd dep add`), identify parallelism.

**Phase 3 — Execution:** Use `/subagents` for multi-task orchestration. Review before commit. One commit per unit.

### Context Management

| Threshold | Action |
|-----------|--------|
| 80-150k tokens | Find pause point |
| Ready to pause | `/precompact` → copy → `/clear` → paste |
| New session | Paste precompact + `bd ready` |

**Cardinal Rule:** Never exceed one built-in compaction. Multiple compactions compound information loss.

### Quick Reference

| Situation | Action |
|-----------|--------|
| New idea | Conversation → convergence |
| Low-confidence spec | `/breakdown` or `/refine` |
| Ready to implement | `bd create` → `/subagents` |
| Context high | `/precompact` → `/clear` → paste |
| Task complete | Review, commit, `bd close <id>` |
| Session start | `bd ready` to find work |

### Local Commands

| Command | Purpose |
|---------|---------|
| `/breakdown` | Decompose specs → atomic tasks |
| `/refine` | Sharpen ambiguous requirements |
| `/precompact` | Generate handoff prompt |
| `/subagent` | Delegate single task |
| `/subagents` | Orchestrate parallel work |
| `/review` | Architecture/code review |

### Local Skills

| Skill | When to Use |
|-------|-------------|
| `haskell-pro` | Any Haskell code |
| `tdd` | Before implementing features/fixes |
| `debugging` | Before proposing bug fixes |
| `brainstorming` | Before creative/design work |
| `orchestrator` | Session start (primary) |
| `subagent` | When delegated |

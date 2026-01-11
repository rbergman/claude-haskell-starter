# Haskell Starter

A minimal Haskell project scaffold with Claude Code integration.

## Prerequisites

- GHC 9.4+
- Cabal 3.8+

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

## Beads (Issue Tracking)

### Install (macOS/Linux)
curl -fsSL https://raw.githubusercontent.com/steveyegge/beads/main/scripts/install.sh | bash

### Initialize (Humans run this once)
bd init

### Tell your agent
echo "Use 'bd' for task tracking" >> AGENTS.md

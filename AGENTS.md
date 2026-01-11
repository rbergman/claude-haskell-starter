Use 'bd' for task tracking

# Haskell Starter - Agent Instructions

## Prime Directive

**Grow complexity from a simple system that already works.**

- Prefer minimal working slices over grand designs
- Avoid speculative architecture and premature abstraction
- Make small, verifiable changes

---

## Setup

### Prerequisites

User should have:
- GHC 9.4+ (`ghc --version`)
- Cabal 3.8+ (`cabal --version`)

### First Time Setup

```bash
make setup      # Install hpack and hspec-discover
make build      # Generate cabal file and build
make test       # Run tests
```

---

## Beads Setup

This project uses [beads](https://github.com/steveyegge/beads) for issue tracking.

---

## Role

**You are an orchestrator, not an implementer.**

At session start, activate the **orchestrator** skill for delegation patterns.

---

## Quality Gates

Before commit:
```bash
make test
```

All tests must pass with no errors or warnings.

---

## Skills Reference

Skills are in `.claude/skills/`. Key ones:

| Skill | When to Use |
|-------|-------------|
| **haskell-pro** | Any Haskell code work |
| **tdd** | Before writing any feature/fix |
| **debugging** | When encountering bugs |
| **orchestrator** | Session start (primary Claude) |
| **subagent** | When delegated |

---

## Code Evaluation

Claude Code uses one-shot evaluation:
```bash
ghci -e "print (1 + 2)"
ghci -e "import Data.List; print (sort [3,1,2])"
```

NOT interactive REPL sessions.

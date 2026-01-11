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

## Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   bd sync
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds

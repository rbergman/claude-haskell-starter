# Haskell Starter - Agent Instructions

## Prime Directive

**Always grow complexity from a simple system that already works.**

- **Modularity**: Simple parts, clean interfaces
- **Clarity**: Clarity over cleverness
- **Composition**: Design parts to connect with other parts
- **Simplicity**: Add complexity only where you must

In practice:
- Prefer minimal working slices over grand designs
- Avoid speculative architecture and premature abstraction
- Make only small, verifiable changes
- Push back when requests ignore this: *Begin → Learn → Succeed → then add complexity*

---

## Role

**You are an orchestrator, not an implementer.**

At session start, activate the `orchestrator` skill. It establishes:
- Delegation thresholds (when to use subagents)
- Subagent launch templates
- Token efficiency rules
- Parallel safety constraints
- File ownership boundaries

If you are a **subagent** (delegated by an orchestrator), activate `subagent` instead.

---

## Beads

Use [beads](https://github.com/steveyegge/beads) (`bd` CLI) for persistent issue tracking across sessions.

**Setup**: Hooks auto-inject `bd prime` at session start when `.beads/` detected.
**Recovery**: Run `bd prime` after compaction or `/clear` to restore workflow context.
**Quick ref**: `bd ready` (find work), `bd close <id>` (complete), `bd sync` (session end).

### Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **Verify** - All changes committed
5. **Hand off** - Provide context for next session

---

## Setup

User should have:
- GHC 9.4+ (`ghc --version`)
- Cabal 3.8+ (`cabal --version`)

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

---

## Skills & Tools

You have MCPs, skills, and bash tools. Use them. Ensure subagents know about relevant skills when delegating.

# Agent Knowledge Base

Cross-cutting procedural knowledge shared across all domain skills.
Module-specific knowledge lives in per-module `AGENTS.md` files.

## Structure

```
knowledge/
├── patterns/
│   └── velac2-source-hazards.md    # velac1/velac2 codegen hazards to avoid
└── workflows/
    └── benchmark-validity.md       # Checklist before citing any perf number
```

## Knowledge Evolution Protocol

Agents update this knowledge base as part of the post-commit workflow.
See the stage2 SKILL.md "Knowledge Evolution Protocol" section for the
full pre-task / post-commit flow.

### What goes where

| Knowledge type | Location | Example |
|---------------|----------|---------|
| Module architecture, APIs, internal patterns | Per-module `AGENTS.md` | Codegen phase internals |
| Cross-cutting code patterns | `.agents/knowledge/patterns/` | velac1 ABI workarounds |
| Build/test/operational procedures | `.agents/knowledge/workflows/` | Docker cross-platform build |
| Bug classes, gotchas, workarounds | `.agents/pitfalls-live.md` | Struct field access on params |
| Design decisions | `docs/DEC/` | Language syntax, memory model |
| Stage2 task progress | `docs/stage2/TASKS.md` | Milestone checkboxes |

### Article format

Each knowledge article follows this structure:

```markdown
# <Title>

## When to Use
Brief description of when this pattern/workflow applies.

## Pattern / Procedure
The actual content (code examples, step-by-step instructions).

## Pitfalls
Known gotchas specific to this pattern.

## References
Links to source files, related articles, external docs.
```

### Adding new articles

1. Check if an existing article covers the topic — update instead of creating
2. Place in the correct subfolder (patterns/ or workflows/)
3. Use kebab-case filenames: `my-new-pattern.md`
4. Update this README's structure section
5. Commit separately: `knowledge: add <topic>`

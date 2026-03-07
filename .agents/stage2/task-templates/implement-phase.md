# Task Template: Implement Compiler Phase

Use this template when spawning a worker to implement an entire compiler phase
(e.g., all of `parser/` or all of `checker/`). This is for phases where files
are tightly coupled and benefit from being written together.

---

## Prompt Structure

```
You are implementing a complete compiler phase for the Vela stage2 compiler.

## Your Instructions
{paste full content of .agents/stage2/implement.md}

## Pitfalls to Avoid
{paste relevant sections from .agents/stage2/pitfalls.md}

## Task
- **Task ID:** {task_id}
- **Milestone:** M{N}
- **Phase:** {phase name, e.g., "parser", "checker", "codegen"}
- **DECs:** {list of ALL DECs this phase implements}
- **Files to create:**
  {list of ALL files in this phase with paths and estimated LOC}

## Architecture
{describe how the files in this phase interact}
{which file is the entry point}
{data flow: what comes in, what goes out}

## DEC Specifications
{paste ALL relevant DEC content}

## Dependencies
{paste public signatures from modules this phase imports}

## Stage1 Reference
{paste the corresponding stage1 phase directory contents}

## Expected Output
Create ALL files for this phase. Ensure:
1. Each file ≤ 500 LOC (700 max with justification)
2. Clear module boundaries between files
3. Entry point file (e.g., parser.vl) exports the public API
4. Helper files are imported by the entry point
5. Separate test files for each source file under tests/{phase}/

Write all files. Maintain consistency across the phase.
```

---

## When to Use This Template

- Parser phase: files are tightly coupled (parser.vl calls decl.vl, stmt.vl, etc.)
- Checker phase: all sub-checkers share context and report to main checker
- Runtime subsystem: allocator files work together

## When NOT to Use

- Files across different phases (use implement-file.md instead)
- Single complex file (use implement-file.md)
- Stdlib modules (independent, use implement-file.md)

# Task Template: Implement File(s)

Use this template when spawning a worker to implement one or more source files.

---

## Prompt Structure

```
You are implementing part of the Vela stage2 compiler.

## Your Instructions
{paste full content of .agents/stage2/implement.md}

## Pitfalls to Avoid
{paste relevant sections from .agents/stage2/pitfalls.md}

## Task
- **Task ID:** {task_id}
- **Milestone:** M{N}
- **DECs:** {list of DEC numbers to implement}
- **Source files to create:**
  {list of files with expected paths}
- **Test files to create:**
  {list of test file paths}

## DEC Specifications
{paste the relevant DEC content for each DEC listed}

## Dependencies (interfaces you can import)
{paste public signatures from dependency modules}

## Stage1 Reference Code
{paste the corresponding stage1 source file(s) for reference}
The stage1 code is reference only. Improve upon it — don't copy.
Key improvements stage2 should make:
- {specific improvements for this task}

## Expected Output
Create each file listed above. For each source file:
1. Implementation following the DEC specification
2. User-facing error messages with location + description + suggestions
3. All public functions documented with their purpose

For each test file:
1. Happy-path tests
2. Edge case tests (empty input, max values, deeply nested)
3. Error path tests (invalid input, type errors)
4. Error message tests (verify message content)

Write all files. Do not ask questions — implement based on the spec.
If something is genuinely ambiguous, document your choice with a comment.
```

---

## Variable Substitution Guide

| Variable | Source |
|----------|--------|
| `{task_id}` | From EXECUTION_PLAN.md task table |
| `{N}` | Milestone number |
| `{DEC numbers}` | From FEATURES.md mapping |
| `{file paths}` | From SOURCE_TREE.md |
| `{test file paths}` | Mirror source paths under `tests/` |
| `{DEC content}` | From `docs/DEC/NN.md` files |
| `{dependency signatures}` | From INTERFACES.md or source files |
| `{stage1 reference}` | From `bootstrap/stage1/src/` |

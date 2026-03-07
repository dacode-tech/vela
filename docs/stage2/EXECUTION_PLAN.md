# Stage 2 — Execution Plan

## Document Purpose

This document defines the complete execution plan for implementing the Vela stage2
compiler, including agent orchestration, task decomposition, verification gates,
and escalation procedures.

**Relationship to other docs:**
- `OVERVIEW.md` → Architecture and bootstrap phases
- `FEATURES.md` → DEC-to-milestone mapping (what to build)
- `SOURCE_TREE.md` → File layout (where code goes)
- `.agents/stage2/` → Agent instruction files (how agents work)

---

## 1. Execution Model

### 1.1 Two-Phase Approach

| Phase | Milestones | Method | Rationale |
|-------|-----------|--------|-----------|
| **Manual** | M0 | Interactive human+AI | Validates bootstrap, establishes patterns |
| **Orchestrated** | M1–M10 | Agent system with orchestrator | Parallelizable, repeatable |

### 1.2 Agent Roles

```
┌──────────────────────────────────────────────────────────┐
│              ORCHESTRATOR (claude-opus-4.6)               │
│  • Reads plan → decomposes into tasks                    │
│  • Spawns up to 2 parallel workers                       │
│  • Tracks progress via SQL todos                         │
│  • Manages escalation on failures                        │
│  • Commits reviewed code with milestone tags             │
└────────┬───────────────────────┬─────────────────────────┘
         │                       │
    ┌────▼────┐            ┌────▼────┐
    │ WORKER  │            │ WORKER  │    × 2 parallel max
    │ (model  │            │ (model  │
    │  varies)│            │  varies)│
    └────┬────┘            └────┬────┘
         │                       │
    ┌────▼────┐            ┌────▼────┐
    │ REVIEWER│            │ REVIEWER│    always opus-4.6
    │ (opus)  │            │ (opus)  │
    └─────────┘            └─────────┘
```

### 1.3 Model Assignment

| Task Type | Default Model | Override To |
|-----------|--------------|-------------|
| Orchestrator | claude-opus-4.6 | — |
| Lexer, token, simple AST | gpt-5.4 | — |
| Parser (expressions, patterns) | gpt-5.4 | opus if complex |
| Type checker, generics | claude-opus-4.6 | — |
| HIR/MIR lowering | claude-opus-4.6 | — |
| Codegen (IR emission) | gpt-5.4 | opus for intrinsics |
| Stdlib modules (straightforward) | gpt-5.4 | — |
| Runtime (allocators, panic) | claude-opus-4.6 | — |
| Security (trust tiers, sandbox) | claude-opus-4.6 | — |
| Tools (fmt, lint, bind) | gpt-5.4 | — |
| Tests (separate files) | gpt-5.4 | opus for fuzzing |
| All reviews | claude-opus-4.6 | — |

### 1.4 Parallelism

Default: **2 parallel workers** per milestone.

| Milestone | Recommended Workers | Notes |
|-----------|-------------------|-------|
| M0 | 1 (manual) | Sequential, interactive |
| M1 | 2 | Parser phases parallelizable |
| M2 | 2 | Analysis passes can parallel |
| M3 | 1–2 | Strong HIR→MIR dependency |
| M4 | 1 | Sequential FFI→LLVM API |
| M5 | 2 | Async runtime + channels parallel |
| M6 | 2 | FFI + security parallel |
| M7 | 2 | Cross-compilation targets parallel |
| M8 | 2 | Tools are independent |
| M9 | 2 | Stdlib modules independent |
| M10 | 1 | Self-host verification is sequential |

---

## 2. Escalation Model

When a worker's code fails review, the following escalation applies:

```
Worker implements → Reviewer rejects
        │
        ▼
┌─ PHASE 1: Same model, iterate ──────────────┐
│  Up to 5 review-fix cycles                   │
│  Worker receives reviewer notes + original   │
│  spec, re-implements                         │
└──────────────────┬───────────────────────────┘
                   │ Still failing after 5
                   ▼
┌─ PHASE 2: Switch model, iterate ─────────────┐
│  Switch worker model (opus↔gpt-5.4)          │
│  Up to 3 review-fix cycles with new model    │
│  Include all previous reviewer feedback      │
└──────────────────┬───────────────────────────┘
                   │ Still failing after 3
                   ▼
┌─ PHASE 3: Report + fresh worker ─────────────┐
│  Generate failure report:                     │
│   • Original spec                            │
│   • All review feedback                      │
│   • What was attempted                       │
│   • What specifically doesn't work           │
│  Fresh worker gets: spec + report             │
│  Iterate up to 5 + model switch + 3          │
└──────────────────┬───────────────────────────┘
                   │ Still failing
                   ▼
┌─ PHASE 4: Mark as FAILED ────────────────────┐
│  Update task status to 'failed'              │
│  Save failure report to:                     │
│    .agents/stage2/failures/<task-id>.md      │
│  Continue with other independent tasks       │
│  Requires manual intervention                │
└──────────────────────────────────────────────┘
```

**Total maximum attempts per task:** 5 + 3 + 5 + 3 = **16 review cycles**.

---

## 3. Task Decomposition

### 3.1 Granularity Rules

The orchestrator uses **hybrid granularity** — task size varies by complexity:

| Complexity | Task Scope | Example |
|-----------|-----------|---------|
| Simple | 2–4 files grouped | token.vl + span.vl + pos.vl |
| Medium | 1–2 files | parser/expr.vl + parser/expr_test.vl |
| Complex | 1 file + tests | checker/generics.vl + tests/ |

**Rules:**
- Source files target **500 LOC** (max 700 for complex logic)
- Each task produces **both source and separate test files**
- Test files live in `tests/` subdirectories mirroring source structure
- Agent writes user-facing error messages as part of implementation
- Agent writes tests for error messages too

### 3.2 Context Package Per Task

Each worker receives a **context package** containing:

1. **Language spec** — SKILL.md (always included, ~24 KB)
2. **Task spec** — What to implement, which DECs apply (~2–5 KB)
3. **Stage1 reference** — Relevant stage1 source files (~5–15 KB)
4. **Pitfalls KB** — Stage1 pitfalls relevant to the task (~3–5 KB)
5. **Dependencies** — Interfaces/signatures of code the task imports (~2–10 KB)
6. **Existing code** — Already-written stage2 files this task connects to

**Context growth mitigation:**
- Only include **signatures and types** from dependency files, not full implementations
- For large modules, provide a **summary document** of exports
- Orchestrator maintains a running `INTERFACES.md` file listing all public APIs

### 3.3 Test Strategy

Tests are **separate files**, not inline:

```
bootstrap/stage2/
├── src/
│   └── parser/
│       └── expr.vl              # Implementation (≤500 LOC)
└── tests/
    └── parser/
        ├── expr_basic_test.vl   # Basic expression parsing
        ├── expr_edge_test.vl    # Edge cases and error recovery
        ├── expr_error_test.vl   # Error message validation
        └── expr_fuzz_test.vl    # Fuzz targets (if applicable)
```

**Test requirements per task:**
- At least one test file per source file
- Cover: happy path, edge cases, error paths, error messages
- Complex features (async, security, sandboxing) get dedicated test subdirectories
- Reviewer checks test coverage as part of review

---

## 4. Milestone Execution Details

### M0 — Bootstrap Shell (MANUAL)

**Goal:** Minimal compiler that stage1 can compile. Proves the bootstrap chain works.

**Tasks (sequential, interactive):**
1. Create `bootstrap/stage2/` directory structure
2. Write `src/main.vl` — CLI driver, argument parsing
3. Write `src/token/token.vl` — Token enum, keyword map
4. Write `src/diagnostic/span.vl` — Source positions
5. Write `src/diagnostic/diagnostic.vl` — Diagnostic struct with severity
6. Write `src/lexer/lexer.vl` — Tokenizer (basic)
7. Write `src/ast/` — AST node definitions (decl, stmt, expr, type_expr)
8. Write `src/parser/parser.vl` — Parser shell (top-level dispatch)
9. Write `src/codegen/codegen.vl` — Minimal IR emitter (hello world)
10. Write build script — compile with stage1, link, verify
11. **Verification:** stage1 compiles stage2, stage2 produces valid IR for trivial input

**Subset constraint:** All M0 code must be valid Vela Subset 1 (what stage1 supports).

**Deliverable:** `velac2` binary that tokenizes, parses, and emits IR for `fn main()`.

### M1 — Core Language (ORCHESTRATED)

**Tasks (2 parallel workers):**

**Stream A (Parser Completion):**
| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m1-parser-decl | parser/decl.vl + tests | gpt-5.4 | M0 |
| m1-parser-stmt | parser/stmt.vl + tests | gpt-5.4 | M0 |
| m1-parser-expr | parser/expr.vl + tests | gpt-5.4 | M0 |
| m1-parser-type | parser/type_expr.vl + tests | gpt-5.4 | M0 |
| m1-parser-pattern | parser/pattern.vl + tests | gpt-5.4 | M0 |

**Stream B (Type System):**
| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m1-types-core | types/types.vl + types/builtin.vl + tests | gpt-5.4 | M0 |
| m1-types-display | types/display.vl + tests | gpt-5.4 | m1-types-core |
| m1-checker-resolve | checker/resolve.vl + tests | opus | m1-types-core |
| m1-checker-decl | checker/decl.vl + tests | opus | m1-checker-resolve |
| m1-checker-expr | checker/expr.vl + tests | opus | m1-checker-resolve |
| m1-checker-stmt | checker/stmt.vl + tests | opus | m1-checker-resolve |

**Integration gate:** All parser + checker tests pass; stage1 compiles stage2-M1 clean.

### M2 — Memory Safety

**Tasks (2 parallel workers):**

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m2-arena-core | runtime/alloc/arena.vl + tests | opus | M1 |
| m2-arena-bump | runtime/alloc/bump.vl + tests | gpt-5.4 | m2-arena-core |
| m2-bounds | checker/bounds.vl + tests | opus | M1 |
| m2-overflow | checker/overflow.vl + tests | opus | M1 |
| m2-escape | mir/escape_analysis.vl + tests | opus | M3-partial |
| m2-secret | types/secret.vl + runtime + tests | opus | m2-arena-core |

### M3 — HIR / MIR

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m3-hir-lower | hir/lower.vl + tests | opus | M1 |
| m3-hir-desugar | hir/desugar.vl + tests | gpt-5.4 | m3-hir-lower |
| m3-mir-builder | mir/builder.vl + tests | opus | m3-hir-lower |
| m3-mir-cfg | mir/cfg.vl + tests | opus | m3-mir-builder |
| m3-mir-analysis | mir/analysis.vl + tests | opus | m3-mir-cfg |

### M4 — LLVM C API Migration

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m4-ffi-core | ffi/core.vl + ffi/types.vl + tests | opus | M1 |
| m4-ffi-llvm-bind | ffi/llvm_bind.vl | gpt-5.4 | m4-ffi-core |
| m4-codegen-llvm | codegen/llvm_api.vl + tests | opus | m4-ffi-llvm-bind |
| m4-codegen-migrate | codegen/{decl,stmt,expr}.vl rewrite | opus | m4-codegen-llvm |

### M5 — Async / Concurrency

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m5-async-core | runtime/async/executor.vl + tests | opus | M2 |
| m5-channel | runtime/async/channel.vl + tests | opus | m5-async-core |
| m5-taskgroup | runtime/async/taskgroup.vl + tests | opus | m5-async-core |
| m5-select | runtime/async/select.vl + tests | opus | m5-channel |
| m5-checker-async | checker/async.vl + tests | opus | M1, m5-async-core |

### M6 — FFI / Security

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m6-trust-tiers | checker/trust.vl + tests | opus | M1 |
| m6-ffi-c | tools/bind/c_bind.vl + tests | gpt-5.4 | M4 |
| m6-sandbox | runtime/security/sandbox.vl + tests | opus | M2 |
| m6-syscall-filter | runtime/security/seccomp.vl + tests | opus | m6-sandbox |
| m6-ipc | runtime/ipc/ + tests | opus | m6-sandbox |

### M7 — Cross-Compilation

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m7-target-x86 | codegen/target/x86_64.vl + tests | gpt-5.4 | M4 |
| m7-target-arm | codegen/target/aarch64.vl + tests | gpt-5.4 | M4 |
| m7-target-wasm | codegen/target/wasm.vl + tests | gpt-5.4 | M4 |
| m7-target-avr | codegen/target/avr.vl + tests | opus | M4 |
| m7-runtime-baremetal | runtime/platform/bare_metal.vl + tests | opus | M2 |
| m7-runtime-wasm | runtime/platform/wasm.vl + tests | gpt-5.4 | M2 |

### M8 — Toolchain

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m8-fmt | tools/fmt/ + tests | gpt-5.4 | M1 |
| m8-lint | tools/lint/ + tests | gpt-5.4 | M1 |
| m8-mod | tools/mod/ + tests | gpt-5.4 | M1 |
| m8-audit | tools/audit/ + tests | opus | M6 |
| m8-bind | tools/bind/ improvements + tests | gpt-5.4 | M6 |
| m8-lsp | src/lsp/ + tests | opus | M1, M3 |
| m8-debug | src/debug/ + tests | opus | M3, DEC-129 |

### M9 — Stdlib Completion

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m9-collections | stdlib/collections/ + tests | gpt-5.4 | M2 |
| m9-io | stdlib/io/ + tests | gpt-5.4 | M2 |
| m9-fs | stdlib/fs/ + tests | gpt-5.4 | m9-io |
| m9-net | stdlib/net/ + tests | gpt-5.4 | m9-io, M5 |
| m9-json | stdlib/encoding/json/ + tests | gpt-5.4 | m9-collections |
| m9-protobuf | stdlib/encoding/protobuf/ + tests | gpt-5.4 | m9-collections |
| m9-crypto | stdlib/crypto/ + tests | opus | M6 |
| m9-time | stdlib/time/ + tests | gpt-5.4 | M2 |
| m9-math | stdlib/math/ + tests | gpt-5.4 | M1 |

### M10 — Self-Host & Verify

| Task | Files | Model | Depends On |
|------|-------|-------|-----------|
| m10-self-compile | Self-compilation pipeline | opus | M0–M9 |
| m10-triple-verify | Triple-build verification | opus | m10-self-compile |
| m10-full-retest | Re-run ALL tests on self-built | opus | m10-triple-verify |

---

## 5. Verification Gates

### Per-Task Verification
1. ✅ Source compiles under stage1 (or stage2 after M10)
2. ✅ All test files pass
3. ✅ Source LOC ≤ 500 (max 700 exception documented)
4. ✅ Review approved by reviewer agent

### Per-Milestone Verification
1. ✅ All tasks in milestone complete (or explicitly deferred)
2. ✅ Integration tests pass (cross-module interactions)
3. ✅ No regressions in previous milestone tests
4. ✅ Git tag applied: `stage2-mN`

### M10 Special Verification
1. ✅ Stage2 compiles itself (self-host)
2. ✅ Self-built stage2 compiles itself again (triple build)
3. ✅ Binary output matches between stage1-built and self-built (or differences explained)
4. ✅ ALL test suites re-run on self-built compiler
5. ✅ From this point: only self-built stage2 runs tests (no stage downgrade)

---

## 6. Git Workflow

### Commit Strategy
- Small, focused commits within each milestone
- Each reviewed+approved task → one commit
- Commit message format: `stage2/mN: <task-id> — <description>`
- All commits include co-author trailer

### Tags
- `stage2-m0` through `stage2-m10` at milestone boundaries
- Tags applied after all milestone verification gates pass

### Branch Strategy
- Work happens on a `stage2` branch (or `main` if preferred)
- No per-task branches (too much overhead for 2 workers)
- Workers must not modify the same files simultaneously

---

## 7. Tools Available to Agents

### Compilation
- `./bootstrap/stage1/velac1` — Stage1 compiler (compiles stage2 source)
- `llc` — LLVM static compiler (IR → object files)
- `clang` — Linker (object files → binary)

### Debugging
- `lldb` — LLVM debugger (primary)
- Command: `cd bootstrap/stage2 && lldb -b -Q -o 'run <test.vl>' -o 'thread backtrace all' -- ./velac2 </dev/null | cat`

### Testing
- Stage2's own test runner (once implemented)
- Until then: compile + run test binaries directly
- No stage downgrade: stage2 tests must compile with stage2 (after M10)

### Temporary Files
- Use `/Users/mouse/RPM/vela/tmp/` for debugging artifacts
- Never commit `tmp/` (in .gitignore)

---

## 8. Agent Instruction Files

```
.agents/
├── skills/
│   └── vela-language/SKILL.md          # Language spec (existing)
└── stage2/
    ├── orchestrator.md                 # Orchestrator instructions
    ├── implement.md                    # Worker agent instructions
    ├── reviewer.md                     # Reviewer agent instructions
    ├── pitfalls.md                     # Stage1 pitfalls knowledge base
    └── task-templates/
        ├── implement-file.md           # Template: implement a file
        ├── implement-phase.md          # Template: implement a compiler phase
        ├── review-code.md              # Template: review implementation
        └── write-tests.md             # Template: write tests for a module
```

See each file for detailed role-specific instructions.

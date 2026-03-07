# Stage 2 — Task Tracker

> **How to use:** The orchestrator updates this file as tasks complete.
> Each task has a checkbox. Check it off when reviewed and committed.
> This file is the persistent, human-readable record of progress.
> The SQL `todos` table mirrors this for programmatic querying.

---

## M0 — Bootstrap Shell (Manual)

- [x] `m0-dirs` — Create bootstrap/stage2/ directory structure
- [x] `m0-main` — src/main.vl — CLI driver, argument parsing
- [x] `m0-token` — src/token/token.vl — Token enum, keyword map
- [x] `m0-span` — src/diagnostic/span.vl — Source positions
- [x] `m0-diagnostic` — src/diagnostic/diagnostic.vl — Diagnostic struct
- [x] `m0-lexer` — src/lexer/lexer.vl — Tokenizer (basic)
- [x] `m0-ast` — src/ast/ — AST node definitions (decl, stmt, expr, type_expr)
- [x] `m0-parser` — src/parser/parser.vl — Parser shell (top-level dispatch)
- [x] `m0-codegen` — src/codegen/codegen.vl — Minimal IR emitter
- [x] `m0-build` — Build script — compile with stage1, link, verify
- [x] `m0-verify` — Verification: stage1 compiles stage2, valid IR output

## M1 — Core Language

### Stream A: Parser Completion
- [x] `m1-parser-decl` — parser/decl.vl + tests `[gpt-5.4]`
- [x] `m1-parser-stmt` — parser/stmt.vl + tests `[gpt-5.4]`
- [x] `m1-parser-expr` — parser/expr.vl + tests `[gpt-5.4]`
- [x] `m1-parser-type` — parser/type_expr.vl + tests `[gpt-5.4]`
- [x] `m1-parser-pattern` — parser/pattern.vl + tests `[gpt-5.4]`

### Stream B: Type System
- [x] `m1-types-core` — types/types.vl + types/builtin.vl + tests `[gpt-5.4]`
- [x] `m1-types-display` — types/display.vl + tests `[gpt-5.4]`
- [x] `m1-checker-resolve` — checker/resolve.vl + tests `[opus]`
- [x] `m1-checker-decl` — checker/decl.vl + tests `[opus]`
- [x] `m1-checker-expr` — checker/expr.vl + tests `[opus]`
- [x] `m1-checker-stmt` — checker/stmt (combined into expr.vl) `[opus]`

### Gate
- [x] `m1-gate` — All parser + checker tests pass; stage1 compiles stage2-M1

## M2 — Memory Safety

### Stream A: Core Safety Analysis
- [ ] `m2-bounds` — checker/bounds.vl — bounds check analysis (DEC-028) `[opus]`
- [ ] `m2-overflow` — checker/overflow.vl — integer overflow analysis (DEC-029) `[opus]`
- [ ] `m2-init` — checker/init.vl — definite initialization analysis (DEC-031) `[opus]`
- [ ] `m2-narrowing` — checker/narrowing.vl — integer narrowing rules (DEC-033) `[opus]`
- [ ] `m2-precedence` — parser/checker precedence enforcement (DEC-032) `[gpt-5.4]`

### Stream B: Arena & Memory Types
- [ ] `m2-arena-core` — types + checker arena support (DEC arena design) `[opus]`
- [ ] `m2-arena-bump` — runtime bump allocator + tests `[gpt-5.4]`
- [ ] `m2-secret` — types/secret.vl + checker support (DEC-030) `[opus]`
- [ ] `m2-escape` — mir/escape_analysis.vl + tests `[opus]` *(depends M3-partial)*

### Gate
- [ ] `m2-gate` — Memory safety tests pass; no regressions in M1

## M3 — HIR / MIR

- [ ] `m3-hir-lower` — hir/lower.vl + tests `[opus]`
- [ ] `m3-hir-desugar` — hir/desugar.vl + tests `[gpt-5.4]`
- [ ] `m3-mir-builder` — mir/builder.vl + tests `[opus]`
- [ ] `m3-mir-cfg` — mir/cfg.vl + tests `[opus]`
- [ ] `m3-mir-analysis` — mir/analysis.vl + tests `[opus]`

### Gate
- [ ] `m3-gate` — HIR/MIR pipeline tests pass; no regressions

## M4 — LLVM C API Migration

- [ ] `m4-ffi-core` — ffi/core.vl + ffi/types.vl + tests `[opus]`
- [ ] `m4-ffi-llvm-bind` — ffi/llvm_bind.vl `[gpt-5.4]`
- [ ] `m4-codegen-llvm` — codegen/llvm_api.vl + tests `[opus]`
- [ ] `m4-codegen-migrate` — codegen/{decl,stmt,expr}.vl rewrite `[opus]`

### Gate
- [ ] `m4-gate` — LLVM API codegen produces equivalent output to text IR

## M5 — Async / Concurrency

- [ ] `m5-async-core` — runtime/async/executor.vl + tests `[opus]`
- [ ] `m5-channel` — runtime/async/channel.vl + tests `[opus]`
- [ ] `m5-taskgroup` — runtime/async/taskgroup.vl + tests `[opus]`
- [ ] `m5-select` — runtime/async/select.vl + tests `[opus]`
- [ ] `m5-checker-async` — checker/async.vl + tests `[opus]`

### Gate
- [ ] `m5-gate` — Async tests pass; structured concurrency verified

## M6 — FFI / Security

- [ ] `m6-trust-tiers` — checker/trust.vl + tests `[opus]`
- [ ] `m6-ffi-c` — tools/bind/c_bind.vl + tests `[gpt-5.4]`
- [ ] `m6-sandbox` — runtime/security/sandbox.vl + tests `[opus]`
- [ ] `m6-syscall-filter` — runtime/security/seccomp.vl + tests `[opus]`
- [ ] `m6-ipc` — runtime/ipc/ + tests `[opus]`

### Gate
- [ ] `m6-gate` — Security features pass; FFI isolation verified

## M7 — Cross-Compilation

- [ ] `m7-target-x86` — codegen/target/x86_64.vl + tests `[gpt-5.4]`
- [ ] `m7-target-arm` — codegen/target/aarch64.vl + tests `[gpt-5.4]`
- [ ] `m7-target-wasm` — codegen/target/wasm.vl + tests `[gpt-5.4]`
- [ ] `m7-target-avr` — codegen/target/avr.vl + tests `[opus]`
- [ ] `m7-runtime-baremetal` — runtime/platform/bare_metal.vl + tests `[opus]`
- [ ] `m7-runtime-wasm` — runtime/platform/wasm.vl + tests `[gpt-5.4]`

### Gate
- [ ] `m7-gate` — Cross-compilation for x86-64, ARM64, WASM verified

## M8 — Toolchain

- [ ] `m8-fmt` — tools/fmt/ + tests `[gpt-5.4]`
- [ ] `m8-lint` — tools/lint/ + tests `[gpt-5.4]`
- [ ] `m8-mod` — tools/mod/ + tests `[gpt-5.4]`
- [ ] `m8-audit` — tools/audit/ + tests `[opus]`
- [ ] `m8-bind` — tools/bind/ improvements + tests `[gpt-5.4]`
- [ ] `m8-lsp` — src/lsp/ + tests `[opus]`
- [ ] `m8-debug` — src/debug/ + tests `[opus]`

### Gate
- [ ] `m8-gate` — All tools functional; `vela fmt/lint/mod/audit` work

## M9 — Stdlib Completion

- [ ] `m9-collections` — stdlib/collections/ + tests `[gpt-5.4]`
- [ ] `m9-io` — stdlib/io/ + tests `[gpt-5.4]`
- [ ] `m9-fs` — stdlib/fs/ + tests `[gpt-5.4]`
- [ ] `m9-net` — stdlib/net/ + tests `[gpt-5.4]`
- [ ] `m9-json` — stdlib/encoding/json/ + tests `[gpt-5.4]`
- [ ] `m9-protobuf` — stdlib/encoding/protobuf/ + tests `[gpt-5.4]`
- [ ] `m9-crypto` — stdlib/crypto/ + tests `[opus]`
- [ ] `m9-time` — stdlib/time/ + tests `[gpt-5.4]`
- [ ] `m9-math` — stdlib/math/ + tests `[gpt-5.4]`

### Gate
- [ ] `m9-gate` — All stdlib modules pass tests; API consistency verified

## M10 — Self-Host & Verify

- [ ] `m10-self-compile` — Stage2 compiles itself `[opus]`
- [ ] `m10-triple-verify` — Triple-build verification (binary match) `[opus]`
- [ ] `m10-full-retest` — Re-run ALL tests on self-built compiler `[opus]`

### Gate
- [ ] `m10-gate` — Self-hosted stage2 passes all tests; no stage downgrade from here

---

## Summary

| Milestone | Tasks | Status |
|-----------|-------|--------|
| M0 | 11 | ✅ Complete |
| M1 | 12 | ✅ Complete |
| M2 | 10 | 🔄 In progress (0/10 done) |
| M3 | 6 | ⬜ Not started |
| M4 | 5 | ⬜ Not started |
| M5 | 6 | ⬜ Not started |
| M6 | 6 | ⬜ Not started |
| M7 | 7 | ⬜ Not started |
| M8 | 8 | ⬜ Not started |
| M9 | 10 | ⬜ Not started |
| M10 | 4 | ⬜ Not started |
| **Total** | **82** | |

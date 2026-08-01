# Vela Compiler — Production Readiness Roadmap

> Tracks what's needed to grow velac2 into a production-ready single `vela` binary
> with compilation, LSP, linting, formatting, module management, and more.
>
> **Updated 2026-07-21:** P0.2 correctly records seed deletion. P0.3 entries
> referencing "seed needs refresh" are stale — the seed is deleted. See
> [`STATUS.md`](STATUS.md) for current state.

**Last updated:** 2026-05-04
**Current state:** 153 source files, 68K LOC, 185/185 tests passing, typed ABI default

---

## Executive Summary

The stage2 compiler (velac2) is **self-hosting** with a working compilation pipeline
(lexer → parser → checker → HIR → MIR → codegen → LLVM IR). However, the **seed
compiler** (used for bootstrap) still uses the legacy i64 ABI, creating correctness
issues for complex programs. Production readiness requires completing the typed ABI
migration, activating safety analysis passes, and adding toolchain features.

### Readiness by Component

| Component | Ready | Critical Gaps |
|-----------|-------|---------------|
| Lexer | 95% | Hex/binary literals, escape sequences |
| Parser | 78% | Async/await, annotations, inline asm syntax |
| Checker | 65% | Trait bounds, struct/enum ABI, borrow analysis |
| HIR | 60% | Async lowering, not in default path |
| MIR | 40% | Borrow/escape/lifetime blocked on enum ABI |
| Codegen | 55% | Type casts, 5+ arg calls, constant propagation |
| Self-hosting | 50% | Seed refresh needed for typed ABI |
| Stdlib | 70% | stdin, full JSON, HTTP, TOML missing |
| Tools | 60% | LSP basic, mod/lint/fmt shells only |
| Error reporting | 55% | No code snippets, no suggestions |
| Incremental build | 0% | Not started |
| Target support | 85% | 6 targets work; SIMD/BPF not started |

---

## Phase 0: Critical Blockers (Must Fix First)

These block everything downstream. Without them, the compiler cannot be trusted
for non-trivial programs.

### P0.1 — String Content Comparison ⬜
**Blocker:** velac1 compiles `==` on strings as pointer comparison (icmp eq i64).
Every subcommand (LSP, mod, lint, fmt) needs string matching.

- **Fix:** Emit `call @str_eq(ptr, ptr)` for string == in velac1 codegen
- **Files:** `bootstrap/stage1/src/codegen/expr.vl` (BinaryExpr == handling)
- **Risk:** Medium — velac0 already has this fix (commit 946ca05)
- **Test:** `"hello" == "hello"` must return true at runtime
- **Pitfall:** P-LIVE-005 (string equality), D5 seed sync blocker

### P0.2 — Seed → Bridge Migration ✅ DONE
**Resolved:** Replaced 149-file `seed/` directory with 5-file `bridge/` overlay.

- **Approach:** Bazel merges `src/` (144 files) + `bridge/` (5 overrides) at build time
- **Removed:** `bootstrap/stage2/seed/` — 144 duplicated files eliminated from git
- **Kept:** `bootstrap/stage2/bridge/` — 5 velac1-incompatible overrides (codegen core + main)
- **Next:** Shrink bridge/ toward zero by enhancing velac1 capabilities
- **Commit:** `0dd1fbe`

### P0.3 — Compiler Bug Fixes ⬜
Known bugs that produce incorrect code:

| Bug | Impact | Fix Complexity |
|-----|--------|---------------|
| P-LIVE-031: Escape sequences (`\n`) not processed | HIGH | Low — lexer fix |
| P-LIVE-033: Hex literals (`0xFF`) → 0 | MEDIUM | Low — lexer fix |
| P-LIVE-011/020: Module constants = 0 | HIGH | Medium — codegen constant propagation |
| P-LIVE-036: String interpolation always triggers `{` | MEDIUM | Medium — parser fix |
| P-LIVE-005: No `as` type cast operator | MEDIUM | Medium — parser + codegen |
| P-LIVE-016: 5+ arg method calls drop args | HIGH | Done in velac2; seed needs refresh |
| P-LIVE-013: Struct field reads lose type | HIGH | Done in velac2; seed needs refresh |

---

## Phase 1: Single Binary Foundation

### P1.1 — Stdin/Stdout Buffered I/O ⬜
**Needed for:** LSP (reads JSON-RPC from stdin), interactive tools

- Add `readline()` / `read_exact(fd, buf, n)` to stdlib
- Add `write_all(fd, buf, n)` for stdout
- Wrap libc `read(0, ...)` with buffering (LineReader exists in io.vl)
- **Files:** `bootstrap/stage2/src/stdlib/io.vl` (454 LOC, has ByteBuffer)
- **LOC estimate:** ~80 lines

### P1.2 — Full JSON Parser ⬜
**Needed for:** LSP protocol, config files, module manifests

Current: Primitives only (string, number, bool format/parse)
Missing: Object/array parsing, nested structures, proper error recovery

- Add `json_parse_value()` → recursive descent parser
- Add `json_parse_object()` → returns key-value pairs
- Add `json_parse_array()` → returns list of values
- **Files:** `bootstrap/stage2/src/stdlib/encoding/json.vl` (459 LOC)
- **LOC estimate:** ~200 lines
- **Depends on:** P0.1 (string comparison for key matching)

### P1.3 — CLI Subcommand Router ⬜
**Needed for:** `vela build`, `vela lsp`, `vela lint`, `vela fmt`, `vela mod`

Current: main.vl has `if first_arg == "fmt"` dispatch for 4 subcommands.
Missing: Help text per subcommand, flag parsing per subcommand, `--version`

- Extend main.vl dispatch with `lsp`, `test`, `build`, `audit`, `config`
- Add `run_lsp()` entry point → stdin/stdout JSON-RPC loop
- **Files:** `bootstrap/stage2/src/main.vl` (~900 LOC)
- **Depends on:** P0.1 (string comparison for arg matching)

### P1.4 — LSP Main Loop ⬜
**Needed for:** `vela lsp` command

Current: `server.vl` has protocol handlers (14 pub fns), but no stdin loop.
Missing: JSON-RPC framing (Content-Length header), request dispatch, response writing.

- Add `lsp_main_loop()`: read Content-Length, parse JSON, dispatch, respond
- Wire to `run_lsp()` in main.vl
- **Files:** `bootstrap/stage2/src/lsp/server.vl` (499 LOC)
- **LOC estimate:** ~150 lines
- **Depends on:** P1.1 (stdin I/O), P1.2 (JSON parser), P0.1 (string ==)

---

## Phase 2: Safety Analysis Activation

### P2.1 — HIR in Default Path ⬜
**Currently:** Diagnostic-only (opt-in via `--hir`)
**Target:** Default compilation path with `--no-hir` fallback

- Activate B.1 — HIR lowering in production path
- Depends on: P0.2 (bridge — done) to self-host with HIR enabled
- **Pitfall:** seed/bridge ABI layout sensitivity (bridge elimination blocker; separate from resolved CLI P-LIVE-040 crash)

### P2.2 — MIR Analysis Passes ⬜
**Currently:** CFG and dead-block detection work. Borrow/escape/lifetime blocked.
**Target:** Full MIR pipeline as default

| Pass | Status | Blocked By |
|------|--------|-----------|
| CFG construction | ✅ Active | — |
| Dead block detection (B.3d) | ✅ Stable, 20/20 tests | — |
| Borrow checking (B.3a) | ⬜ Code-complete | P0.2 (bridge — done) |
| Escape analysis (B.3b) | ⬜ Code-complete | P0.2 (bridge — done) |
| Lifetime analysis (B.3c) | ⬜ Code-complete | P0.2 (bridge — done) |
| Dead code elimination | ⬜ Written | P0.2 |

### P2.3 — Trait Bounds Checking ⬜
- Validate generic type parameters satisfy trait constraints
- **Files:** `bootstrap/stage2/src/checker/trait_check.vl`
- **Depends on:** P0.2 (bridge — done)

### P2.4 — Secret<T> Enforcement ⬜
- Prevent Secret values from leaking to logs, string interpolation, serialization
- **Files:** `bootstrap/stage2/src/checker/secret.vl` (495 LOC)
- **Depends on:** P0.2 (bridge — done)

---

## Phase 3: Toolchain Features

### P3.1 — Formatter (`vela fmt`) ⬜
**Current:** `tools/fmt/fmt_cli.vl` exists (shell only, 3 pub fns)
**Missing:** AST pretty-printer, whitespace normalization, configurable style

- Parse source → AST → re-emit with canonical formatting
- Handle comments preservation
- **LOC estimate:** ~400 lines

### P3.2 — Linter (`vela lint`) ⬜
**Current:** `tools/lint/lint_cli.vl` exists (shell only, 3 pub fns)
**Missing:** Lint rules, diagnostic output, config file support

- Implement lint rules: unused variables, unreachable code, naming conventions
- **LOC estimate:** ~300 lines

### P3.3 — Module Manager (`vela mod`) 🟢 **Phases A–D complete**
**Current:** Foundations (`fs_io`, TOML round-trip), `vela mod init`/`vela mod tidy`/`vela mod vendor`,
the on-disk compile cache (sharded objects + multi-writer safety), `vela mod build` with parallel
local execution and end-to-end RBE (loopback in-process and TCP via `vela worker serve` daemon)
are landed. All gated by `velac2_all` and `bootstrap_chain`.

| Sub-phase | Status | Commit | Notes |
|-----------|--------|--------|-------|
| A1 — `fs_io` (atomic write, sha256, mtime/size) | ✅ done | e62fe66 | foundation for cache + tidy |
| A2 — TOML parser (`stdlib/encoding/toml`, round-trip via codec in C1) | ✅ done | 8221411 | reused by manifest + cache index |
| B1 — `vela mod tidy` (resolve `vela.mod` → write `vela.lock`) | ✅ done | e3388ff | manifest is read-only; lockfile is the output |
| B2 — `vela mod vendor` (copy deps locally) | ✅ done | e3388ff | shares manifest reader with B1 |
| C1 — Cache index persistence (TOML on disk) | ✅ done | 9ffe7f8 | 10 parallel lists, FNV-1a-64 keys, `t757` 11 cases |
| C2 — Cache driver wired behind `--cache` flag | ✅ done | 647bce7 | `CACHE_FORMAT_VERSION=stage2-c2-v2`, paired `.vlmeta` storage |
| C3 — Reproducibility verification | ✅ done | dc646e2 | `t759_cache_repro` — 7 byte-diff pairs + `vela: cache hit` assertions |
| C4 — Objects sharding + multi-writer safety | ✅ done | cb6fcbb | `objects/<dd>/`, mkdir lockdir + reload-merge-write; abort+operator-rmdir on stale lock; `t760` 10 cases |
| D1 — `vela mod build` (sequential local + RBE seams) | ✅ done | 00c53ab | scan→topo→exec via fork/execve; per-source outputs; transitive `--dep-meta`; external-dep guard; `t761` 25 tests; `BuildAction.Remote` stub |
| D2A-W1 — TOML AOT + lockfile/vendor manifest parsers | ✅ done | — | replaces external-dep guard prep |
| D2A-W2 — Integrate readers into `mod_build.vl`; remove external-dep guard; `--dep-meta` plumbing | ✅ done | — | `vela.lock` + vendor `.vlmeta` flow into argv |
| D2B — Per-import dep edges in cache key (P6.2) | ✅ done | — | imports now invalidate the cache when their `.vlmeta` changes |
| D3A — Parallel local executor with `-j N` wavefront scheduling | ✅ done | — | `proc_spawn_local` + `proc_wait_blocking`; macOS-aware fork probe |
| D3B — `execute_plan_remote` → `tools/build/rbe.vl` wiring (stub) | ✅ done | — | stub error for non-loopback clusters |
| D4A — TOML loader for `--rbe-config` | ✅ done | 605e3fd | `[rbe]` + `[[worker]]` schema |
| D4B — `--rbe-add-worker host:port[:cap]` CLI flag | ✅ done | 605e3fd | repeatable, implies `--rbe`; auto-id `worker-N` |
| D4C — In-process loopback dispatch (workers with `loopback:` prefix) | ✅ done | a65ac25 | sequential fail-fast; macOS-aware fork probe; `t769` 8 cases |
| D4D-1 — `vela worker serve` daemon | ✅ done | f5a30f4 | text-headers + binary-payload wire; `serve_handle_buffer` for unit tests; `t770` 11 cases |
| D4D-2 — Client-side TCP dispatch | ✅ done | 5b9be7f | `brt_dispatch_tcp`; `wire_parse_response`; `t771` 14 cases incl. connect-refused |
| D4E — Per-worker mixed loopback+TCP cluster dispatch | ✅ done | a6d1f0c | `brm_dispatch_mixed`; round-robin per-unit; tightened mixed detection via `brt_resolve_address`; `t772` 12 cases |
| D4F — Parallel TCP dispatch (`-j N`, fork-per-unit) | ✅ done | e21e879 | `brp_dispatch_tcp_parallel`; per-worker capacity + global cap; activates only on all-TCP + `jobs > 1`; `t773` 6 cases (4 routing + 2 fork-gated) |
| D4G — Heartbeat / liveness + per-unit failover | ✅ done | d6cc472 | PING wire op; `ClusterHealth` tracker; brt/brm/brp skip down workers and retry on next healthy (bounded by wcount); network-failure heuristic; `t774` 14 cases |
| D4H — Worker-side artifact cache | ✅ done | d6cc472 | `--cache-dir DIR` flag; FNV1a-64 of `source‖\\0‖velac_path`; `<dir>/<2hex>/<14hex>.ll` fanout; cache hit short-circuits spawn; cache stats scoped to COMPILE; `t775` 10 cases |
| R1 — stdlib HTTP/1.1 GET client (plain TCP) | ✅ done | c68c571 | `http_get`/`http_parse_response` + `HttpResponse`; case-insensitive chunked rejection; needs_eof drain for no-CL responses (2xx + 4xx/5xx); reuses `tcp_*`/`net_url_*`; `t776` 17 cases |
| R3 — `vela registry serve` static HTTP server | ✅ done | c68c571 | GET/HEAD only; path traversal blocked (`..`/dotfiles/`//`); root-`/` containment fast-path; loop-strips trailing slashes; CT table; `t777` 17 unit + 1 env-gated E2E |
| R2 — Registry client (mod-side glue, wraps R1) | ✅ done | 552bc34 | `registry_client_fetch_index/_file`; pre-flight validators mirror R3 path-safety; `translate_fields` exposes pure 404/non-2xx mapping for unit tests; preserves real HTTP status; `t778` 24 unit + 3 env-gated E2E |
| R4-A — stdlib POSIX ustar tar reader | ✅ done | ff7cbb6 | `tar_parse`/`tar_archive_*`/`tar_name_is_safe`; PAX 'x'/'g' skip, 'L'/'K' rejected; DoS bounds 64 MiB/entry, 256 MiB/archive, 16384 entries; size-check before data read; trailing-slash dir name strip; `t779` 39 cases |
| R4-B — Wire registry fetch into `vela mod vendor` | ✅ done | d45f6ef | `RegistryFetchOpts` + `run_mod_vendor_with_opts` (legacy signature preserved); `[registry] url=` in vela.mod; `--registry URL` (true global, stripped before subcommand dispatch) + `--registry-fetch` (vendor only); precedence subcmd-pos > global > `VELA_REGISTRY_URL` > manifest; per-entry `tar_name_is_safe` before `fs_*`; `t780` 18 unit + env-gated E2E |

(Note: `vela mod init` shipped earlier alongside the original `mod_cli.vl` shell; see
`bootstrap/stage2/src/tools/mod/mod_init.vl` and the `init` subcommand in `mod_cli.vl`.)

**Routing matrix (`execute_plan_remote`):**
| Cluster | Behavior |
|---|---|
| Empty workers | Local stub (D4B) |
| All-loopback (`loopback:*` only) | `brl_dispatch_loopback` (D4C) |
| All-TCP (`host:port` only), `jobs <= 1` | `brt_dispatch_tcp` (D4D-2) — sequential per-unit |
| All-TCP (`host:port` only), `jobs > 1` | `brp_dispatch_tcp_parallel` (D4F) — fork-per-unit, capacity-aware |
| Mixed loopback + TCP | `brm_dispatch_mixed` (D4E) — round-robin per-unit |
| Malformed / unsupported | Defensive fallback stub |

**Remaining (non-blocking follow-ups):**

- HTTPS/TLS for registry (deferred until M9 crypto).
- Failure-path tests for vendor-extract (`http_get` non-2xx, `tar_parse` errors, partial `fs_write` rollback) — requires in-process HTTP server or extractor refactor.
- Wire registry into `vela mod add` / dependency resolver flow (R4-B covers `vendor`; `add` still TODO).
- Investigate the 3 disputed velac2 hazards surfaced during C1 review on a clean tree.

**Bootstrap-critical reminder:** `CACHE_FORMAT_VERSION` MUST be bumped on any IR-affecting compiler change.

### P3.4 — LSP Semantic Features ⬜
**Current:** Static keyword/type completions, empty hover/goto-def
**Missing:** Semantic analysis integration

| Feature | Priority | Depends On |
|---------|----------|-----------|
| Diagnostics publish | HIGH | Checker integration |
| Semantic completion | HIGH | Type-aware scope analysis |
| Hover with type info | MEDIUM | Checker integration |
| Goto definition | MEDIUM | Symbol table with locations |
| Find references | LOW | Reverse symbol index |
| Rename symbol | LOW | Multi-file refactoring |
| Document symbols | MEDIUM | AST visitor |
| Semantic tokens | LOW | Token classification |

### P3.5 — Test Runner (`vela test`) ⬜
**Current:** `--test` flag exists in velac2, runs inline test blocks
**Missing:** Test discovery across project, parallel execution, reporting

- Collect all `test "..." { }` blocks across project
- Run in isolation, report pass/fail/skip
- Support `--test-filter` for substring matching
- **LOC estimate:** ~200 lines

### P3.6 — Audit (`vela audit`) ⬜
- Supply chain security scanning
- Dependency vulnerability checking
- **Depends on:** P3.3 (module manager)

### P3.7 — Config Menu (`vela config`) ⬜
- Interactive configuration for project settings
- **Depends on:** TOML parser, terminal I/O

---

## Phase 4: Stdlib Completion

### P4.1 — Core (must-have for production)

| Module | File | Status | LOC | Notes |
|--------|------|--------|-----|-------|
| `io` | io.vl | ✅ Written | 454 | Needs stdin readline |
| `fs` | fs.vl | ✅ Written | 420 | File operations |
| `collections` | collections.vl | ✅ Written | 449 | List, Map, Set |
| `math` | math.vl | ✅ Written | 488 | Arithmetic, trig |
| `hash` | hash.vl | ✅ Written | 478 | FNV, SipHash, HMAC |
| `time` | time.vl | ✅ Written | 443 | Timestamp, duration |
| `process` | process.vl | ✅ Written | 485 | Spawn, wait, signal |
| `signal` | signal.vl | ✅ Written | 466 | Signal handling |

### P4.2 — Encoding (needed for tools)

| Module | File | Status | LOC | Notes |
|--------|------|--------|-----|-------|
| `json` | encoding/json.vl | ⚠️ Partial | 459 | Primitives only; needs object/array |
| `toml` | encoding/toml.vl | ✅ Written | 482 | Config file format |
| `protobuf` | encoding/protobuf.vl | ✅ Written | 474 | Wire format |

### P4.3 — Networking (needed for LSP TCP, mod registry)

| Module | File | Status | LOC | Notes |
|--------|------|--------|-----|-------|
| `net` | net.vl | ✅ Written | 477 | TCP/UDP sockets |
| `ipc` | ipc.vl | ✅ Written | 487 | Unix domain sockets, shared memory |
| `http` | — | ⬜ Not started | — | Needed for mod registry |

### P4.4 — Security (needed for trust/sandbox)

| Module | File | Status | LOC | Notes |
|--------|------|--------|-----|-------|
| `crypto` | crypto.vl | ✅ Written | 498 | ChaCha20, Poly1305, X25519, HKDF |
| `trust` | checker/trust.vl | ✅ Written | 496 | 4-level trust enforcement |
| `sandbox` | runtime/sandbox.vl | ✅ Written | 498 | Seccomp-BPF, pledge |
| `hardening` | runtime/hardening.vl | ✅ Written | 487 | CFI, PIE, stack canaries |

---

## Phase 5: Target Platform Support

### Current Target Status

| Target | Codegen | Tests | Runtime | Binary Size |
|--------|---------|-------|---------|-------------|
| aarch64-linux | ✅ | ✅ 185/185 | ✅ | 325 KB |
| aarch64-macos | ✅ | ✅ 185/185 | ✅ | 270 KB |
| x86_64-linux | ✅ | ⚠️ Cross only | ✅ | — |
| wasm32-wasi | ✅ | ⚠️ Object only | ⚠️ Partial | 2 KB .o |
| riscv64 | ✅ | ⚠️ Object only | ⬜ | — |
| avr (8-bit) | ✅ | ⚠️ Object only | ⬜ | 1.6-14 KB .o |

### Missing Target Work

| Task | Priority | Notes |
|------|----------|-------|
| WASM runtime (memory, I/O stubs) | HIGH | Needed for browser/edge |
| RISC-V runtime | MEDIUM | Growing embedded market |
| AVR runtime (no-alloc) | MEDIUM | 8-bit embedded |
| x86_64-macos native tests | LOW | Cross-compile works |
| BPF target | LOW | eBPF programs |
| Xtensa (ESP32) | LOW | IoT |

---

## Phase 6: Developer Experience

### P6.1 — Error Reporting ⬜
| Feature | Status | Priority |
|---------|--------|----------|
| Source location in errors | ✅ Line/column | — |
| Code snippet in errors | ⬜ Not started | HIGH |
| Multi-line error spans | ⬜ Not started | MEDIUM |
| Suggestions ("did you mean?") | ⬜ Not started | MEDIUM |
| ANSI color output | ⬜ Not started | LOW |
| Error code index (E0001) | ⬜ Not started | LOW |

### P6.2 — Incremental Compilation 🟡 **Cache infrastructure landed**
| Feature | Status | Priority | Notes |
|---------|--------|----------|-------|
| File hash invalidation | ✅ done | HIGH | FNV-1a-64 over `source_path`+`source_bytes`+`flags`+`manifests`+`dep_metas` (P3.3 C2) |
| Cached LLVM IR modules | ✅ done | MEDIUM | `--cache <dir>` opt-in; per-file `.ll` + paired `.vlmeta` (P3.3 C1+C2) |
| Reproducibility (cold == warm) | ✅ done | HIGH | `t759_cache_repro` proves byte-equality + actual hits (P3.3 C3) |
| Module dependency graph | ⬜ Not started | HIGH | Currently uses flat `dep_metas` blob; precise per-import edges TODO |
| Cached parse/check results | ⬜ Not started | MEDIUM | Cache currently keys whole-file IR; AST/HIR-level caching not yet split |
| Concurrent multi-writer safety | ⬜ Not started | MEDIUM | `cache_driver_finalize` is last-writer-wins (TODO in source) |
| Parallel compilation | ⬜ Not started | LOW | |

### P6.3 — Debug Info ⬜
- DWARF debug info in LLVM IR
- Source-level debugging in lldb/gdb
- Variable inspection, breakpoints in .vl source

---

## Dependency Graph

```
P0.1 (string ==)
  ├── P0.2 (bridge — done)
  │     ├── P2.1 (HIR default path)
  │     ├── P2.2 (MIR analysis passes)
  │     │     ├── P2.3 (trait bounds)
  │     │     └── P2.4 (Secret<T>)
  │     └── P5 (target runtime)
  ├── P1.2 (JSON parser)
  │     └── P1.4 (LSP main loop)
  │           └── P3.4 (LSP semantic features)
  ├── P1.3 (CLI router)
  │     ├── P3.1 (fmt)
  │     ├── P3.2 (lint)
  │     ├── P3.3 (mod)
  │     └── P3.5 (test runner)
  └── P1.1 (stdin I/O)
        └── P1.4 (LSP main loop)

P0.3 (bug fixes) — independent, can be done in parallel
P4 (stdlib) — independent, can be done in parallel
P6 (DX) — independent, can be done in parallel
```

---

## Priority Order

**Immediate (unblocks everything):**
1. P0.1 — String content comparison
2. P0.3 — Escape sequences, hex literals, constant propagation
3. P0.2 — Seed refresh

**Short-term (single binary MVP):**
4. P1.1 — Stdin I/O
5. P1.2 — Full JSON parser
6. P1.3 — CLI subcommand router
7. P1.4 — LSP main loop

**Medium-term (safety + tools):**
8. P2.1 — HIR default path
9. P2.2 — MIR analysis passes
10. P3.1–P3.5 — Toolchain features
11. P4.3 — HTTP client (for mod registry)

**Long-term (polish):**
12. P6.1 — Error reporting improvements
13. P6.2 — Incremental compilation
14. P6.3 — Debug info
15. P3.4 — LSP semantic features

---

## Related Documents

- [TECH_DEBT.md](TECH_DEBT.md) — Open pitfalls and known issues
- [FEATURES.md](FEATURES.md) — DEC mapping to milestones
- [SELFHOST_ROADMAP.md](SELFHOST_ROADMAP.md) — Self-hosting status
- [BENCHMARKS.md](BENCHMARKS.md) — Binary size and performance data
- [TARGETS.md](TARGETS.md) — Platform target details
- [STDLIB.md](STDLIB.md) — Standard library design
- [TASKS.md](TASKS.md) — Task checkbox tracker

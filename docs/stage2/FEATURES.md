# Stage 2 — Complete Feature Matrix and Prioritization

---

## 1. Implementation Milestones

Stage2 is implemented in progressive milestones. Each milestone produces a
working compiler that passes its test suite. Earlier milestones are **required**
before later ones — the dependency graph is strict.

```
M0: Bootstrap Shell ─── minimum to self-compile via text IR
 │
M1: Core Language ───── full Vela type system, generics, traits
 │
M2: Memory Safety ──── bounds checking, overflow, init analysis
 │
M3: HIR + MIR ──────── intermediate representations, escape analysis
 │
M4: LLVM C API ─────── in-memory IR, no intermediate .ll files
 │
M5: Async + Concurrency ── coroutines, taskgroup, channels
 │
M6: FFI + Security ──── trust tiers, syscall filtering, process isolation
 │
M7: Cross-Compilation ── multi-target, bare-metal, WASM, 8/16-bit
 │
M8: Toolchain ──────── fmt, mod, audit, bind, lsp, lint
 │
M9: Stdlib Completion ── encoding, crypto, networking, IPC
 │
M10: Self-Host + Verify ── triple build, performance optimization
```

---

## 2. Milestone Breakdown

### M0: Bootstrap Shell

**Goal:** Stage1 can compile stage2, stage2 can compile itself via text IR.

**Language features (Subset 1 only — must compile under stage1):**

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-001 | Variable declarations (`const`/`var`) | Required |
| DEC-002 | Error propagation (`??`) | Required |
| DEC-003 | Optional fallback (`or`) | Required |
| DEC-004 | `defer` / `errdefer` | Required |
| DEC-005 | Inline methods in struct bodies | Required |
| DEC-008 | `Result<T,E>` / `Option<T>` | Required |
| DEC-009 | User-defined generics | Required |
| DEC-010 | Newline-terminated statements | Required |
| DEC-016 | Struct literal defaults, spread, shorthand | Required |
| DEC-096 | Operator overloading (via traits) | Required |
| DEC-094 | Struct embedding | Required |
| DEC-029 | Wrapped/checked/saturating arithmetic | Required |

**Compiler phases:** Lexer → Parser → Resolver → Checker → Codegen (text IR)

**Tests:**
- All stage1 tests pass (bootstrap compatibility)
- Compiler can compile itself
- Basic type checking works

**Deliverable:** `velac-text` binary that compiles Vela Subset 1 → `.ll` files

---

### M1: Core Language

**Goal:** Full Vela type system, generic trait bounds, pattern matching.

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-006 | Inline test blocks | Required |
| DEC-007 | Explicit uninitialized (`undefined`) | Required |
| DEC-011 | Effect annotations (`io`, `alloc`, `async`, `blocking`) | Required |
| DEC-012 | Typed annotation system (`#[...]`) | Required |
| DEC-013 | Three-tier test framework | Required |
| DEC-015 | File extension conventions | Required |
| DEC-017 | Variable capture model (closures) | Required |
| DEC-018 | Arena-compatible closures | Required |
| DEC-019 | Refined `defer`/`errdefer` capture | Required |
| DEC-026 | Assignments are statements (not expressions) | Required |
| DEC-034 | Exhaustive `match` requirement | Required |
| DEC-035 | Unused `Result` is error | Required |
| DEC-041 | Multi-line comments, strings, raw strings | Required |
| DEC-095 | Generic trait bounds on methods | Required |
| DEC-097 | Method receivers (`&T`, `&mut T`, `T`) | Required |
| DEC-110 | String — one type, UTF-8 | Required |
| DEC-111 | Collections — arena-backed, generic | Required |
| DEC-112 | Core traits (Eq, Ord, Hash, Format, Clone, Copy) | Required |
| DEC-113 | Formatting and diagnostics (`std.fmt`) | Required |
| DEC-128 | Error model — Error trait, wrapping, chains | Required |

**Tests:**
- Generics with trait constraints
- Exhaustive match verification
- Effect annotation enforcement
- Closure capture correctness
- String interpolation with format traits

**Deliverable:** Compiler supports full Vela core language

---

### M2: Memory Safety

**Goal:** All memory safety checks enforced per DECs.

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-028 | Mandatory bounds checking (with elision) | Required |
| DEC-029 | Integer overflow — defined behavior (all operators) | Required |
| DEC-030 | `Secret<T>` — sensitive data type | High |
| DEC-031 | Definite initialization analysis | Required |
| DEC-032 | Mandatory precedence parentheses | Required |
| DEC-033 | Integer narrowing — explicit conversion only | Required |
| DEC-127 | String encoding, bytes↔string conversion | Required |

**Tests:**
- Bounds check insertion and elision verification
- Overflow behavior per build profile (panic/trap/wrap)
- Secret<T> volatile zeroing (check assembly output)
- Uninitialized read detection (compile-time rejection)
- Integer narrowing rejection without explicit cast
- Edge cases: empty slices, max-value overflow, zero-length arenas

**Deliverable:** Memory-safe compiler with defined behavior for all operations

---

### M3: HIR + MIR

**Goal:** Intermediate representations for analysis and optimization.

| Component | Description |
|-----------|-------------|
| HIR lowering | AST → HIR: desugar `??`, `or`, `for..in`, struct defaults |
| MIR construction | HIR → MIR: basic blocks, CFG, SSA form |
| Escape analysis | Prove arena allocations are stack-local → optimize |
| Borrow analysis | Shared/exclusive reference validation |
| Lifetime analysis | Arena lifetime correctness verification |
| Dead code elimination | Remove unreachable code in MIR |

**Tests:**
- HIR correctly desugars all syntactic sugar
- MIR CFG is well-formed (no unreachable blocks, dominance correct)
- Escape analysis correctly identifies stack-promotable allocations
- Borrow checker catches concurrent mutable references

**Deliverable:** Full compilation pipeline with analysis passes

---

### M4: LLVM C API Backend

**Goal:** Eliminate intermediate `.ll` files. Build IR in-memory via FFI.

| Component | Description |
|-----------|-------------|
| LLVM C bindings | FFI declarations for `LLVMContext`, `LLVMModule`, `LLVMBuilder`, etc. |
| In-memory IR build | Replace string concatenation with API calls |
| Optimization passes | Call LLVM optimization pipeline via C API |
| Object emission | Emit `.o` files directly (no `llc` invocation) |
| Linker invocation | Call `lld` or platform linker for final binary |
| `-emit-llvm` flag | Retain text IR output for debugging |

**FFI bootstrap:** This milestone requires a minimal `@extern("C")` working.
The FFI implementation is bootstrapped as follows:
1. Declare LLVM C API functions as `@extern("C", lib: "LLVM")`
2. Compile with text IR backend (which already works)
3. Link against `libLLVM` shared library
4. New LLVM C API backend becomes active
5. Self-host with LLVM C API backend

**Tests:**
- Same output for text IR vs LLVM C API backends
- Object files are valid (link successfully)
- `-emit-llvm` produces identical IR to text backend
- All previous test suites pass with new backend
- Performance: compilation time ≤ text IR mode

**Deliverable:** Production codegen backend, no intermediate files

---

### M5: Async and Concurrency

**Goal:** Full async/await, structured concurrency, channels.

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-020 | Stackless coroutines (state machine transform) | Required |
| DEC-021 | Postfix `await` keyword | Required |
| DEC-022 | `taskgroup` structured concurrency | Required |
| DEC-023 | Typed channels with `select` | Required |
| DEC-024 | Pluggable executor model | Required |
| DEC-118 | Scoped threads, join, thread builder | Required |
| DEC-119 | Sync primitives (Mutex, RwLock, Condvar, etc.) | Required |
| DEC-120 | Thread-local storage + arena integration | Required |
| DEC-125 | Bare-metal async (interrupt-driven executor) | High |

**Tests:**
- Coroutine state machine correctness (suspend/resume)
- Taskgroup cancellation (cooperative, at await points)
- Channel bounded backpressure
- Select multiplexing with timeout
- Thread safety: data race detection under stress
- Bare-metal executor with simulated interrupts
- Edge cases: empty taskgroup, single-element channel, recursive spawn rejection

**Deliverable:** Full concurrency support across OS and bare-metal profiles

---

### M6: FFI and Security

**Goal:** Safe foreign function interface with security enforcement.

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-025 | Unified trust tiers (4 levels) | Required |
| DEC-036 | Hardened binary defaults (CFI, PIE, W^X) | Required |
| DEC-037 | FFI boundary safety (arena isolation, validation) | Required |
| DEC-038 | Declarative syscall sandboxing (seccomp-bpf) | High |
| DEC-039 | Process-isolated FFI | High |
| DEC-040 | Capability-typed FFI modules | High |
| DEC-072 | Dependency permissions | High |

**Tests:**
- Trust tier enforcement (level N cannot call level N+1 without annotation)
- FFI type mapping correctness (i32 ↔ int32_t, etc.)
- Arena isolation: FFI call cannot corrupt caller's arena
- Seccomp filter generation and enforcement (Linux)
- Process isolation: FFI crash does not crash host
- Binary hardening verification (checksec or equivalent)
- Edge cases: FFI with null pointers, overlapping buffers, callback re-entry

**Deliverable:** Secure FFI with auditable trust boundaries

---

### M7: Cross-Compilation

**Goal:** Single binary targets 8-bit through 64-bit architectures.

| DEC | Feature | Priority |
|-----|---------|----------|
| DEC-042 | Endianness, packing, alignment control | Required |
| DEC-043 | MMIO and bitfield access | Required |
| DEC-045 | Inline assembly (DEC-045 syntax) | Required |
| DEC-046 | Boot sequence capability annotations | High |
| DEC-047 | Interrupt vector tables | High |
| DEC-048 | SVD as compiler input | Medium |
| DEC-049 | Allocator architecture (all layers) | Required |
| DEC-050 | Cross-compilation model | Required |
| DEC-051 | Standard library tiers | Required |
| DEC-052 | Runtime profiles (OS/bare-metal/WASM) | Required |
| DEC-122 | OS runtime lifecycle | Required |
| DEC-123 | MMU-less memory safety | Required |
| DEC-124 | Multi-core embedded arena strategies | High |

**Tests:**
- Cross-compile smoke test for every tier 1+2 target
- Bare-metal blinky LED program (ARM Cortex-M)
- WASM hello world (wasi-sdk)
- AVR minimal program (LED toggle)
- Data layout correctness per target (sizeof, alignof)
- Endianness handling (big/little/native)
- MMIO register access (simulated or on hardware)
- Edge cases: 8-bit i32 operations, 16-bit pointer overflow, WASM memory.grow failure

**Deliverable:** Full cross-compilation for all planned targets

---

### M8: Toolchain

**Goal:** Complete development tools beyond the compiler.

| Tool | DEC(s) | Priority |
|------|--------|----------|
| `vela fmt` | (canonical formatting) | Required |
| `vela test` | DEC-006, DEC-013 | Required |
| `vela test --fuzz` | DEC-014 | High |
| `vela mod init/add/tidy` | DEC-064, DEC-065, DEC-066 | Required |
| `vela mod vendor` | DEC-071 | Medium |
| `vela audit --security` | DEC-025, DEC-069 | Required |
| `vela audit --unsafe-reasons` | DEC-025 | Required |
| `vela bind header.h` | DEC-037 | High |
| `vela bind --svd file.svd` | DEC-048 | Medium |
| `vela lsp` | (LSP server) | High |
| `vela lint` | (linter integration) | Medium |
| `vela doc` | (documentation generator) | Medium |
| `vela rbe` | (remote build execution) | Medium |
| `vela cache` | DEC-057 | High |

**Tests:**
- Formatter idempotency (format twice = same output)
- Test runner discovers all test block types
- Fuzz runner generates valid inputs from type constraints
- Module resolver finds correct versions (MVS)
- Lockfile determinism (same input = same lock)
- LSP responds correctly to didOpen, completion, hover, definition
- Audit correctly enumerates trust tiers

**Deliverable:** Complete `vela` command with all subcommands

---

### M9: Stdlib Completion

**Goal:** Full standard library including encoding, crypto, networking.

| Module | DEC(s) | Reference Implementation | Priority |
|--------|--------|------------------------|----------|
| `std.encoding.json` | — | Go `encoding/json` | High |
| `std.encoding.toml` | — | Go `BurntSushi/toml` | Required (vela.mod) |
| `std.encoding.base64` | — | Go `encoding/base64` | Medium |
| `std.encoding.hex` | — | Go `encoding/hex` | Medium |
| `std.proto` | DEC-044 | Go `google.golang.org/protobuf` | Medium |
| `std.crypto.sha256` | — | C reference (FIPS) | High |
| `std.crypto.hmac` | — | C reference (RFC 2104) | High |
| `std.crypto.aes` | — | C reference (FIPS) / hardware intrinsics | Medium |
| `std.crypto.random` | — | OS CSPRNG (`getrandom`/`arc4random`) | High |
| `std.net` | — | Go `net` | High |
| `std.ipc` | DEC-121 | POSIX reference | Medium |
| `std.time` | — | Go `time` | High |
| `std.os.signal` | — | Go `os/signal` | Medium |
| `std.embedded.*` | DEC-043 | C HAL references (STM32 HAL, etc.) | Medium |

**Reference implementation strategy:** For JSON, protobuf, and crypto,
use existing well-tested C/Go implementations as exact optimization targets.
The Vela implementation should produce identical output and match performance
within 2× of the reference. This validates both correctness and codegen quality.

**Tests:**
- JSON: RFC 8259 conformance, roundtrip fuzz testing
- TOML: TOML v1.0 conformance (critical for vela.mod)
- Protobuf: Wire format compatibility with Go implementation
- Crypto: NIST test vectors, constant-time verification
- Network: TCP echo server, concurrent connections
- Edge cases: deeply nested JSON, malformed UTF-8 in JSON strings,
  protobuf unknown fields, crypto zero-length inputs

**Deliverable:** Production-ready standard library

---

### M10: Self-Host and Verification

**Goal:** Stage2 compiles itself, verified via triple-build test.

| Task | Description |
|------|-------------|
| Triple build | velac-A compiles velac-B, velac-B compiles velac-C; B == C |
| Performance tuning | Compilation speed competitive with Go |
| Binary size | Reasonable for all targets (esp. embedded) |
| Test suite | All tests green across all tier 1 targets |
| Documentation | All public APIs documented |
| Release packaging | Binary distribution for all tier 1 host platforms |

**Verification procedure:**
```sh
# Build A: stage1 → stage2 (text IR mode)
stage1/velac1 -o velac-A stage2/src/

# Build B: stage2 text IR self-hosts
velac-A -o velac-B stage2/src/

# Build C: stage2 LLVM API self-hosts
velac-B -o velac-C stage2/src/

# Verify: B and C produce identical output on test corpus
for test in tests/**/*.vl; do
    diff <(velac-B -emit-llvm $test) <(velac-C -emit-llvm $test)
done
```

**Deliverable:** Verified, production-ready `velac` binary

---

## 3. Complete DEC Feature Mapping

Every DEC mapped to its milestone and implementation status.

### Language Foundations (DEC-001–011) → M0/M1

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-001 | `const`/`var` declarations | M0 | Inherited from stage1 |
| DEC-002 | `??` error propagation | M0 | Inherited from stage1 |
| DEC-003 | `or` optional fallback | M0 | Inherited from stage1 |
| DEC-004 | `defer`/`errdefer` | M0 | Full capture semantics in M1 |
| DEC-005 | Inline methods | M0 | Inherited from stage1 |
| DEC-006 | Inline test blocks | M1 | Test runner in M8 |
| DEC-007 | `undefined` explicit uninit | M1 | Debug poisoning (0xAA) |
| DEC-008 | `Result<T,E>`/`Option<T>` | M0 | Inherited from stage1 |
| DEC-009 | Generics `<T>` | M0 | User-defined generics |
| DEC-010 | Newline-terminated | M0 | Inherited from stage1 |
| DEC-011 | Effect annotations | M1 | Enforcement, not just syntax |

### Annotations, Testing, Fuzzing (DEC-012–016) → M1/M8

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-012 | Typed annotation system | M1 | Schema validation |
| DEC-013 | Three-tier test framework | M1 (parse), M8 (runner) | |
| DEC-014 | Compiler-guided fuzzing | M8 | Fuzzable trait derivation |
| DEC-015 | `.vl` file extension | M0 | Already implemented |
| DEC-016 | Struct literal syntax | M0 | Defaults, spread, shorthand |

### Closures (DEC-017–019) → M1

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-017 | Variable capture model | M1 | Borrow/copy/move semantics |
| DEC-018 | Arena-compatible closures | M1 | Closure doesn't outlive arena |
| DEC-019 | Refined defer/errdefer | M1 | Capture in defer blocks |

### Async & Concurrency (DEC-020–024) → M5

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-020 | Stackless coroutines | M5 | State machine transformation |
| DEC-021 | Postfix `await` | M5 | Composes with `??` |
| DEC-022 | `taskgroup` | M5 | Structured concurrency |
| DEC-023 | Typed channels + `select` | M5 | Arena-allocated channels |
| DEC-024 | Pluggable executor | M5 | OS/bare-metal/WASM executors |

### Trust & Safety (DEC-025–027) → M2/M6

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-025 | Unified trust tiers | M6 | 4 levels with reason strings |
| DEC-026 | Assignments are statements | M1 | Compile error on `if (x=5)` |
| DEC-027 | Memory safety audit matrix | M2 | Verification of coverage |

### Memory Safety (DEC-028–035) → M2

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-028 | Bounds checking | M2 | With elision for proven safe |
| DEC-029 | Integer overflow behavior | M2 | All 4 operator families |
| DEC-030 | `Secret<T>` | M2 | Volatile zeroing, mlock |
| DEC-031 | Definite initialization | M2 | Compiler rejects uninit reads |
| DEC-032 | Precedence parentheses | M2 | Required for mixed operators |
| DEC-033 | Integer narrowing | M2 | Explicit conversion only |
| DEC-034 | Exhaustive match | M1 | Compile-time enforcement |
| DEC-035 | Unused Result is error | M1 | Already in Subset 1 |

### Security & FFI (DEC-036–040) → M6

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-036 | Hardened binary defaults | M6 | CFI, PIE, shadow stack, W^X |
| DEC-037 | FFI boundary safety | M4 (basic), M6 (full) | |
| DEC-038 | Syscall sandboxing | M6 | Seccomp-BPF, Linux-only initially |
| DEC-039 | Process-isolated FFI | M6 | Optional `@trust(ffi)` isolation |
| DEC-040 | Capability-typed FFI | M6 | Module capability declarations |

### Syntax (DEC-041) → M1

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-041 | Multi-line comments/strings/raw strings | M1 | `"""..."""`, `r"..."` |

### Data Layout (DEC-042–043) → M7

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-042 | Endianness, packing, alignment | M7 | `#big`, `#packed`, `#align` |
| DEC-043 | MMIO & bitfield access | M7 | `bitfield`, `register`, `periph` |

### Serialization (DEC-044) → M9

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-044 | Proto Any support | M9 | With protobuf stdlib |

### Bare-Metal & Boot (DEC-045–048) → M7

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-045 | Inline assembly | M7 | Intel syntax per DEC |
| DEC-046 | Boot capability annotations | M7 | `@entry`, `@naked`, `@startup_prio` |
| DEC-047 | Interrupt vector tables | M7 | `@interrupt(VECTOR_NAME)` |
| DEC-048 | SVD compiler input | M8 (bind tool) | Auto-generate peripherals |

### Runtime Architecture (DEC-049–052) → M7

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-049 | Allocator architecture | M7 | Four-layer model |
| DEC-050 | Cross-compilation model | M7 | `-target` flag |
| DEC-051 | Standard library tiers | M7 | Tier 0/1/2 gating |
| DEC-052 | Runtime profiles | M7 | OS/bare-metal/RTOS/WASM |

### Compiler & Tooling (DEC-053–055) → M8/Stage3

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-053 | Custom LLVM passes | Stage3 | Plugin architecture |
| DEC-054 | Profiling & PGO | Stage3 | Instrumentation |
| DEC-055 | Benchmark strategy | M8 | `bench` blocks in test runner |

### Android (DEC-056) → Stage3

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-056 | Android JVM interop | Stage3 | FFI foundation in M6 |

### Build System (DEC-057–063) → M8/Stage3

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-057 | Compilation caching | M8 | Content-addressed cache |
| DEC-058 | Bazel integration | Stage3 | Hermetic builds |
| DEC-059 | Gazelle plugin | Stage3 | Auto BUILD files |
| DEC-060 | VelaOS package model | Stage3 | Distribution |
| DEC-061 | Layer architecture | Stage3 | Yocto-inspired |
| DEC-062 | Kconfig distribution | Stage3 | Feature selection |
| DEC-063 | End-to-end pipeline | M8 (basic), Stage3 (full) | |

### Dependency Management (DEC-064–076) → M8

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-064 | `vela.mod` manifest | M8 | TOML format |
| DEC-065 | `vela.lock` lockfile | M8 | Deterministic |
| DEC-066 | MVS version resolution | M8 | Minimal version selection |
| DEC-067 | Rich version semantics | M8 | Pre-release, build metadata |
| DEC-068 | Variant-aware resolution | M8 | |
| DEC-069 | Supply-chain security | M8 | Hash verification |
| DEC-070 | Namespace verification | M8 | |
| DEC-071 | Vendoring & mirroring | M8 | Offline builds |
| DEC-072 | Dependency permissions | M6/M8 | |
| DEC-073 | Sandboxed code generation | M8 | |
| DEC-074 | BOM / version catalogs | M8 | |
| DEC-075 | Kconfig build config | Stage3 | |
| DEC-076 | Component metadata patching | M8 | |

### Safety-Critical (DEC-077–088) → Stage3

All deferred to stage3. See STAGE3_DEFERRED.md.

### Firmware & UEFI (DEC-089–093) → Stage3

All deferred to stage3. See STAGE3_DEFERRED.md.

### OOP & Type Dispatch (DEC-094–097) → M0/M1

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-094 | Struct embedding | M0 | Subset 1 feature |
| DEC-095 | Generic trait bounds on methods | M1 | |
| DEC-096 | Operator overloading | M0 | Subset 1 feature |
| DEC-097 | Method receivers | M1 | `&T`, `&mut T`, `T` |

### GPU (DEC-098–104) → Stage3

All deferred to stage3. See STAGE3_DEFERRED.md.

### JavaScript (DEC-105–109) → Stage3

All deferred to stage3. See STAGE3_DEFERRED.md.

### Stdlib Primitives (DEC-110–117) → M1/M9

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-110 | String type | M1 | One type, UTF-8 |
| DEC-111 | Collections | M1 | Arena-backed, generic |
| DEC-112 | Core traits | M1 | Eq, Ord, Hash, etc. |
| DEC-113 | Formatting | M1 | `std.fmt` |
| DEC-114 | File I/O | M9 | `std.os.file` |
| DEC-115 | Process & environment | M9 | `std.os` |
| DEC-116 | Hashing & interning | M1 (hash), M9 (intern) | |
| DEC-117 | Bytes & unicode | M1 (bytes), M9 (unicode) | |

### Threading & IPC (DEC-118–121) → M5/M9

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-118 | Threading model | M5 | Scoped threads |
| DEC-119 | Sync primitives | M5 | Mutex, RwLock, etc. |
| DEC-120 | TLS + arena integration | M5 | Per-thread arenas |
| DEC-121 | IPC | M9 | Unix sockets, pipes, mqueues |

### Runtime (DEC-122–125) → M5/M7

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-122 | OS/bare-metal lifecycle | M7 | Per-profile startup |
| DEC-123 | MMU-less memory safety | M7 | Software + hardware tiers |
| DEC-124 | Multi-core embedded arenas | M7 | Core-local + shared |
| DEC-125 | Bare-metal async executor | M5 | Interrupt-driven |

### Compiler Organization (DEC-126) → M0

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-126 | Source tree organization | M0 | 200–500 LOC per file |

### String Encoding (DEC-127) → M2

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-127 | String encoding profiles | M2 | unicode/unicode-basic/ascii |

### Error Model (DEC-128) → M1

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-128 | Error trait, wrapping, chains | M1 | `#[derive(Error)]` |

### Debug, Unwinding & Multi-Language FFI (DEC-129–131) → M3/M4/M5/M9

| DEC | Feature | Milestone | Notes |
|-----|---------|-----------|-------|
| DEC-129 | DWARF/CodeView debug info generation | M4 | DIBuilder via LLVM C API; line-only in M3 |
| DEC-130 | Stack unwinding and panic diagnostics | M5 (OS), M7 (bare-metal) | unwind/abort/halt strategies |
| DEC-131 | Multi-language FFI bindings (C, C++, Rust) | M8 (C), M9 (C++, Rust) | libclang for C++; cbindgen for Rust |

---

## 4. Implementation Priority Summary

| Priority | Milestones | DEC Count | Focus |
|----------|-----------|-----------|-------|
| **Critical Path** | M0, M1, M2 | 48 DECs | Core language, type safety, memory safety |
| **Infrastructure** | M3, M4 | 6 components + DEC-129 | HIR/MIR, LLVM C API, debug info |
| **Concurrency** | M5 | 14 DECs + DEC-130 | Async, threads, channels, panic unwinding |
| **Security** | M6 | 8 DECs | FFI, trust, sandboxing |
| **Portability** | M7 | 16 DECs | Cross-compilation, bare-metal, WASM |
| **Ecosystem** | M8, M9 | 25 DECs + DEC-131 | Tools, stdlib, encoding, multi-lang FFI |
| **Verification** | M10 | — | Self-host, triple build |
| **Deferred** | Stage3 | 40 DECs | GPU, JS, safety-critical, UEFI |

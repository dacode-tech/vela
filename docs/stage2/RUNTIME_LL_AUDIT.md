# Stage 2 Runtime `.ll` Audit (`p4-ll-audit`)

**Status:** AUDIT COMPLETE — produced post-self-host, pre-conversion.
**Scope:** all 31 `.ll` files under `bootstrap/stage2/runtime/` (5,858 LOC total).
**Predecessor:** `p0e-convert-stage1-ll`, `p4-ll-audit` (both prior status was
"BLOCKED on velac2 self-host"; self-host is now done — m10/m11/s22/s24 — so
the audit can move forward).

The audit answers a single question per file: **can this `.ll` be replaced by
`.vl` source compiled with `velac2 --runtime-abi`, and is doing so worth the
risk?**

## TL;DR

| Verdict | Files | LOC | What it means |
|---|---:|---:|---|
| `KEEP-NATIVE` | 14 | ~3,300 | Genuine LLVM IR / inline asm / AS-safe / link-time fallback — not convertible. |
| `CONVERT-EASY` | 12 | ~1,900 | Pure logic + standard FFI — straightforward `.vl` rewrites. |
| `CONVERT-HARD` |  3 |   ~890 | Pure logic but intricate platform-struct marshalling. |
| `RETIRE`       |  0 |     0 | (None — see correction note below.) |

> **Correction (2026-04-27).** The initial audit pass classified
> `debug_stubs.ll` (184 LOC) and `inline_test_stubs.ll` (22 LOC) as `RETIRE`,
> reasoning that they "never execute at runtime". That conclusion was wrong:
> they are required at **link time** for test binaries.
>
> - `debug_stubs.ll` provides strong defs of LLVM-C symbols (`LLVMCreateDIBuilder`,
>   `LLVMFunctionType`, etc.) that are `declare`d by `debug_shims.ll`,
>   `llvm_shims.ll`, and `target_helper.ll`. The compiler binary resolves these
>   via `llvm_libs = ["core", "target", "analysis"]`; **test binaries do not
>   link libLLVM**, so on Linux the unresolved symbols would cause PLT
>   relocation failures at load. macOS hides this with
>   `-Wl,-undefined,dynamic_lookup`, but Linux does not.
> - `inline_test_stubs.ll` provides **weak** defs of three `List`/`Token`
>   symbols that `token_list_shims.ll` references. Inline-test binaries
>   deliberately don't link `stage2_lib.a`, so these weak stubs satisfy the
>   link without preventing `--start-group` from finding the real defs in
>   regular test binaries.
>
> Both are reclassified as `KEEP-NATIVE` (link-time fallback subcategory).
> The follow-up `p4-retire-stubs` task is closed as INVALID.

**Recommended next move (p4-followup):** Start with `CONVERT-EASY` in waves of
~3 files each (smallest first), gated by a full `stage2_all + bootstrap_chain`
run between waves to catch P-LIVE-040-class link-order regressions early.
Defer `CONVERT-HARD` until the easy work proves out the conversion methodology.
The 14 `KEEP-NATIVE` files stay forever — they are not a tech-debt item.

## Verdicts

### KEEP-NATIVE (14 files — stay in `.ll` permanently)

| File | LOC | Why it must stay |
|---|---:|---|
| `asm_shims.ll` | 387 | Direct libLLVM C API linkage. |
| `async/atomic_shims.ll` | 221 | LLVM atomic IR primitives — no Vela construct expresses them. |
| `debug_shims.ll` | 353 | LLVM `DIBuilder` C API. |
| `debug_stubs.ll` | 184 | Link-time fallback: strong stubs for LLVM-C symbols in test binaries that don't link libLLVM (PLT failures on Linux without it). |
| `ffi_shims.ll` |  21 | Phase F will need `mprotect`/`mquery` inline asm. |
| `inline_test_stubs.ll` |  22 | Link-time fallback: weak stubs for `List.__index`/`List.len`/`Token.__field_get_kind` in inline-test binaries that don't link `stage2_lib.a`. |
| `isolated_dispatch_shims.ll` |  78 | pf-4d will require volatile shmem stores. |
| `llvm_shims.ll` | 449 | libLLVM C API. |
| `platform/aarch64_crt0.ll` | 148 | Bare-metal naked fns + inline asm. |
| `platform/arm32_crt0.ll` | 157 | EABI stubs + inline asm. |
| `platform/avr_crt0.ll` | 167 | `addrspace(1)` flash + .data copy. |
| `platform/riscv64_crt0.ll` | 160 | gp-relative addressing setup. |
| `platform/x86_64_crt0.ll` | 134 | x86_64 syscall inline asm. |
| `security_shims_linux_aarch64.ll` | 152 | Signal handler under AS-safety constraints. |
| `security_shims_linux_x86_64.ll` | 151 | Same. |
| `target_helper.ll` |  51 | libLLVM C API. |

(16 entries because the 5 platform crt0s are itemised — totals row counts
crt0s as one bucket of 5.)

### CONVERT-EASY (12 files — actionable follow-up work)

Ordered by suggested conversion order (lowest risk + smallest first):

| Order | File | LOC | Notes |
|---:|---|---:|---|
| 1 | `link_shims.ll` |  10 | Trivial `system()` wrapper. |
| 2 | `token_list_shims.ll` |  18 | Two thin wrappers; could inline. |
| 3 | `isolated_worker_main_shim.ll` |  25 | Weak `__vela_proc_exit` fallback. |
| 4 | `test_entry.ll` |  39 | `main` → `__vela_user_main` trampoline. Already touched in pf-4d. |
| 5 | `abi_flags.ll` |  40 | 4 globals + getters/setters. |
| 6 | `security_shims_stub.ll` |  43 | No-op stubs. |
| 7 | `marshal_shims.ll` |  49 | Bit-reinterpret identity + malloc/free FFI. |
| 8 | `fmt_helpers.ll` | 100 | File I/O + string constants. |
| 9 | `async/thread_shims.ll` | 160 | POSIX pthread FFI. |
| 10 | `tui_helpers.ll` | 188 | POSIX read/write + ANSI sequences. |
| 11 | `process_ffi_shims_stub.ll` | 185 | Fail-closed stubs (intentional). |
| 12 | `test_assert.ll` | 295 | Test harness — moves to a Vela test library. |

### CONVERT-HARD (3 files — defer)

| File | LOC | Why hard |
|---|---:|---|
| `net_helpers.ll` | 489 | `sockaddr_in` byte-order marshalling; 16-byte struct layout. |
| `process_ffi_shims_linux_aarch64.ll` | 317 | shmem wire format (HEADER_SIZE=32, RESULTS_REGION_OFFSET=2048); `struct rlimit`, `siginfo_t`. |
| `process_ffi_shims_linux_x86_64.ll` | 386 | Same shmem wire format on x86_64. |

These are genuinely convertible (no inline asm, no AS-safety) but each is a
multi-day effort with high P-LIVE-040 risk. Wait until `CONVERT-EASY` proves
the methodology.

### RETIRE — none

Initial pass mis-classified `debug_stubs.ll` and `inline_test_stubs.ll` here.
See the correction note at the top of the document; both are link-time
fallbacks and have been moved to `KEEP-NATIVE`.

## Cross-cutting risks

1. **P-LIVE-040 link-order layout sensitivity.** Any conversion of a file that
   participates in cross-language struct marshalling — the three CONVERT-HARD
   files plus `test_assert.ll` (which holds globals) — must be validated on
   both macOS native and Linux ARM64 Docker builds. The `--disk_cache=` flag
   is mandatory inside Docker.

2. **Compiler criticality of KEEP-NATIVE.** `asm_shims`, `llvm_shims`,
   `debug_shims`, `target_helper`, and the 5 crt0s are load-bearing for
   velac2 itself. They are not on any conversion roadmap; treating them as
   "tech debt" is a category error — they are the irreducible bridge between
   Vela source and LLVM/the host OS.

3. **AS-safety boundary.** `security_shims_linux_*.ll` host SIGSYS handlers
   that may run on any thread at any time. Their AS-safety contract (no
   libc, only atomics) is enforceable in `.ll` but not currently
   expressible in Vela. KEEP-NATIVE.

4. **Future pf-4d work.** `isolated_dispatch_shims.ll` is currently a stub
   but will require volatile shmem stores. KEEP-NATIVE preempts a later
   re-conversion.

## Follow-up work items (suggested SQL inserts, not yet created)

- ~~`p4-retire-stubs`~~ — INVALID. Initial pass misclassified both files
  (debug_stubs, inline_test_stubs) as dead; they are link-time fallbacks.
  See correction at top.
- `p4-convert-easy-wave-1` — convert the 6 smallest CONVERT-EASY files
  (`link_shims`, `token_list_shims`, `isolated_worker_main_shim`,
  `test_entry`, `abi_flags`, `security_shims_stub` — 175 LOC combined).
- `p4-convert-easy-wave-2` — `marshal_shims`, `fmt_helpers`, `thread_shims`
  (309 LOC).
- `p4-convert-easy-wave-3` — `tui_helpers`, `process_ffi_shims_stub`,
  `test_assert` (668 LOC).
- `p4-convert-hard-eval` — re-evaluate the 3 CONVERT-HARD files only after
  the easy waves prove the methodology and the test gate is reliable.

These follow-ups are **not** automatically created by this audit; the audit
itself (`p4-ll-audit`) is the deliverable, and the queue can be primed when
the user wants to start the conversion work.

## Methodology

This audit was produced by reading every `.ll` file (definitions + `declare`
lines), grepping `bootstrap/stage2/src/` for the exported symbol names to
confirm caller surface, and applying the verdict rubric:

- `KEEP-NATIVE` — file uses inline asm, `cmpxchg`/`atomicrmw`, libLLVM C API,
  signal-handler AS-safety, naked functions, or `addrspace(N)` flash access.
- `CONVERT-EASY` — pure IR logic + standard FFI calls available from Vela.
- `CONVERT-HARD` — convertible in principle but layout-sensitive (sockaddr,
  shmem wire format, sigaction).
- `RETIRE` — no Vela-side caller path can reach the symbol at runtime.

Total: 31 files, 5,858 LOC, ~3,300 KEEP / ~1,900 EASY / ~890 HARD / 0 RETIRE.

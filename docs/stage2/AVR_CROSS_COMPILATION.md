# AVR Native Cross-Compilation Roadmap

> Created: 2026-04-15
> Status: Planning — current AVR support uses post-hoc IR patcher (`vela_avr_patch.py`)
> Milestone: M7 (Cross-Compilation)
> Depends on: velac2 production compiler

---

## Current State

AVR bare-metal compilation works via a **text-based IR rewriter** (`bootstrap/avr/vela_avr_patch.py`)
that post-processes velac2's host-targeted (64-bit) LLVM IR into 16-bit AVR-compatible IR using
regex transformations. This is fragile — it breaks on new IR patterns (e.g., GEP-based string
pointers) and cannot handle complex control flow or type-dependent codegen.

The velac2 compiler already has partial AVR awareness:
- `TargetArch.AVR` enum variant in `codegen/target_init.vl`
- `target_pointer_bits(AVR) = 16`
- `target_arch_name(AVR) = "avr"`, default CPU `atmega328p`
- LLVM AVR backend initialization via `LLVMInitializeAVRTarget*()`
- Platform profiles and allocator config for AVR in runtime code

**What's missing**: the codegen pipeline doesn't use any of this to emit AVR-native IR.

---

## Tech Debt Items

### TD-AVR-01: Pointer-Width-Aware Codegen

**Priority**: HIGH — blocks all other AVR items
**Current**: velac2 represents all values as `i64` internally (`i64_to_typed_arg`, etc.)
**Required**: When `--target avr-atmel-none`, emit `i16` for pointer-typed values and `i16` for
`usize`/`isize`. The `target_pointer_bits()` function exists but codegen ignores it.

**Scope**: `codegen/expr.vl`, `codegen/decl.vl`, `codegen/typed_abi.vl`, `codegen/expr_calls.vl`
**Approach**: Introduce a `ctx.ptr_type` (i16/i32/i64 based on target) used wherever pointer or
size values are emitted, replacing hardcoded `ctx.ty_i64` in pointer contexts.

---

### TD-AVR-02: Harvard Architecture Address Spaces

**Priority**: HIGH — AVR correctness depends on this
**Current**: velac2 emits all functions and data in default address space (0)
**Required**: AVR uses Harvard architecture — code lives in `addrspace(1)` (program flash),
data in `addrspace(0)` (SRAM). All function definitions and calls must include `addrspace(1)`.

**Scope**: `codegen/decl.vl` (function definitions), `codegen/expr_calls.vl` (call instructions)
**LLVM detail**: `define void @foo() addrspace(1)`, `call addrspace(1) void @foo()`

---

### TD-AVR-03: Compact String Representation

**Priority**: MEDIUM — needed for practical AVR programs
**Current**: VelaString uses 8-byte header (i64 length) + data. On AVR with 2KB SRAM, a single
string header consumes 0.4% of total RAM.
**Required**: Target-dependent string layout:
- AVR (16-bit): 2-byte length (max 65535 chars) + data
- 32-bit targets: 4-byte length + data
- 64-bit targets: 8-byte length + data (current)

**Scope**: `codegen/expr_strings.vl`, `stdlib0/` runtime string functions
**Note**: This affects VelaString ABI — may need `#[repr(target)]` or conditional compilation.

---

### TD-AVR-04: Bare-Metal Entry Point

**Priority**: MEDIUM — needed to eliminate patch script
**Current**: velac2 always emits `__vela_user_main` called by a runtime init stub that sets up
arenas, panic handlers, etc. The patch script renames this to `main`.
**Required**: When `--target` is bare-metal (no OS), emit `main` directly with no runtime
preamble. The `@stackless` annotation and `unified_init.vl` checker already handle some of this
for `@stackless` functions — extend to bare-metal `main`.

**Scope**: `codegen/decl.vl` (entry point emission), `checker/unified_init.vl`

---

### TD-AVR-05: Platform-Conditional Runtime

**Priority**: MEDIUM — needed for stdlib on AVR
**Current**: The stdlib assumes host-class OS (libc printf, malloc, file I/O, threads).
AVR needs UART-based I/O, no heap (or tiny bump allocator), no threading.
**Required**: Runtime selection based on `--target`:
- Host/Linux/macOS: full runtime (current)
- AVR bare-metal: `uart.ll` I/O, static allocation only, no threads
- Other bare-metal: similar minimal runtimes per platform

**Scope**: Build system (`BUILD.bazel` runtime selection), `codegen/decl.vl` (extern declarations)
**Note**: The `bootstrap/avr/runtime/` directory already has `uart.ll` and `crt0.ll` — these
become the AVR runtime, selected at compile time rather than patched in post-hoc.

---

### TD-AVR-06: Cross-Linker Integration

**Priority**: LOW — build system handles this externally today
**Current**: `avr_test.bzl` and `qemu.bzl` rules invoke `avr-ld` / `ld.lld` directly.
**Required**: `velac2 --target avr-atmel-none -o program.elf source.vl` should find and invoke
the correct linker, or at minimum emit a linker invocation command.

**Scope**: New `codegen/link.vl` or `tools/link.vl` module

---

### TD-AVR-07: Integer Width Semantics

**Priority**: MEDIUM — correctness for arithmetic
**Current**: velac2 uses i64 for all integer operations. On AVR, `i64` operations are extremely
expensive (multi-instruction sequences). User-facing `i8`, `i16`, `i32` types should map to
native widths; `i64` should be available but known-expensive.
**Required**: Type-checker and codegen honor declared integer widths. Arithmetic on `i16` stays
`i16`, not promoted to `i64`.

**Scope**: `checker/types.vl`, `codegen/expr.vl` (binary operations)
**Note**: This partially overlaps with the typed ABI work already done in Phase A — the
`i64_to_typed_arg` / `i64_to_typed_ret` functions handle width conversion at call boundaries,
but internal operations still use i64.

---

## Elimination Plan

Once all TD-AVR items are resolved, `vela_avr_patch.py` can be deleted:

1. **TD-AVR-01 + TD-AVR-02** → velac2 emits valid AVR IR directly
2. **TD-AVR-04 + TD-AVR-05** → correct entry point and runtime without patching
3. **TD-AVR-03 + TD-AVR-07** → efficient codegen for constrained targets
4. **TD-AVR-06** → single-command compilation

The `bootstrap/avr/examples/` test files and `bazel/rules_vela/avr_test.bzl` remain useful —
they just switch from `velac2 + patch.py + llc` to `velac2 --target avr-atmel-none`.

---

## Dependencies on Other Milestones

| Item | Depends On | Notes |
|------|-----------|-------|
| TD-AVR-01 | M1 typed ABI (done) | Extends typed codegen to variable pointer widths |
| TD-AVR-02 | TD-AVR-01 | Address spaces need pointer-width-aware types |
| TD-AVR-03 | M9 stdlib | String layout is stdlib concern |
| TD-AVR-04 | M7 bare-metal support | Overlaps with `@stackless` / `@entry` work |
| TD-AVR-05 | M7 cross-compilation | Runtime selection is a cross-compilation feature |
| TD-AVR-06 | M8 toolchain | Linker integration is a toolchain feature |
| TD-AVR-07 | M1 type checker (done) | Extends existing type width infrastructure |

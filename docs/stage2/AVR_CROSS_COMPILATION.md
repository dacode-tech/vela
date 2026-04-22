# AVR Native Cross-Compilation Roadmap

> Created: 2026-04-15
> Status: Waves 1–5 complete — AVR cross-compilation works natively via velac2
> Milestone: M7 (Cross-Compilation)
> Depends on: velac2 production compiler

---

## Current State

AVR bare-metal compilation works **natively** via `velac2 --target avr-atmel-none`. The compiler
emits correct 16-bit AVR IR directly — no post-processing or patching needed.

Key infrastructure:
- `TargetArch.AVR` enum variant in `codegen/target_init.vl`
- `codegen_target_ty_size(ctx)` returns `i16` for AVR targets
- LLVM `P1` data layout automatically applies `addrspace(1)` to functions
- Target-width string headers (i16 length) in `codegen/expr_strings.vl`
- Native CRT0 in `bootstrap/stage2/runtime/platform/avr_crt0.ll`
- QEMU tests: t700–t703 via `vela_qemu_test` rule

**Remaining work**: TD-AVR-06 ✅ DONE.

---

## Tech Debt Items

### TD-AVR-01: Pointer-Width-Aware Codegen

**Priority**: HIGH — blocks all other AVR items
**Status**: ✅ DONE (Wave 3b, commit 2caf194)
**Implementation**: All 341 `ctx.ty_i64` sites migrated to `codegen_target_ty_size(ctx)`.
Returns i16 for AVR, i32 for ARM32, i64 for 64-bit targets.

---

### TD-AVR-02: Harvard Architecture Address Spaces

**Priority**: HIGH — AVR correctness depends on this
**Status**: ✅ DONE (automatic via LLVM `P1` data layout)
**Implementation**: LLVM handles `addrspace(1)` automatically when target datalayout includes
`P1` (program address space 1). velac2 emits the correct datalayout for AVR:
`e-P1-p:16:8-i8:8-i16:8-i32:8-i64:8-f32:8-f64:8-n8:16-a:8`. No manual annotation needed.

---

### TD-AVR-03: Compact String Representation

**Priority**: MEDIUM — needed for practical AVR programs
**Status**: ✅ DONE (Wave 3, commit 68adbdf)
**Implementation**: String headers use target-width length field: i16 on AVR, i32 on ARM32,
i64 on 64-bit. CRT0 string functions (len, byte_at, println) use matching types.

---

### TD-AVR-04: Bare-Metal Entry Point

**Priority**: MEDIUM — needed to eliminate patch script
**Status**: ✅ DONE (Wave 2, commit 68adbdf)
**Implementation**: `codegen_target_is_bare_metal(ctx)` check at `decl.vl:214-216` prevents
`main → __vela_user_main` rename on bare-metal targets (AVR, any `*-none-*`/`*-elf` triple).
CRT0 calls `main` directly. Verified by t750_avr_native and all t700-t704 QEMU tests.

---

### TD-AVR-05: Platform-Conditional Runtime

**Priority**: MEDIUM — needed for stdlib on AVR
**Status**: ✅ DONE (via `qemu.bzl` runtime selection)
**Implementation**: `vela_qemu_test` rule accepts a `runtime` attribute that selects the correct
CRT0 per target. Legacy `vela_avr_patch.py` pipeline deleted — velac2 compiles natively.
AVR tests: t700-t703 via `qemu.bzl` with `//bootstrap/stage2:avr_crt0`.

---

### TD-AVR-06: Cross-Linker Integration

**Priority**: LOW — build system handles this externally today
**Status**: ✅ DONE
**Implementation**: `velac2 --link <out.elf> --target <triple> [--linker-script <s>] obj1.o obj2.o ...`
resolves and execs the right cross-linker per target via `bootstrap/stage2/src/codegen/link.vl`.
Per-target table covers avr, riscv64, aarch64, arm32, x86_64. Exit code 99 is the
linker-not-found sentinel; `bazel/rules_vela/qemu.bzl` reads it to translate to
clean test SKIPs. Tests: `t705_avr_link_smoke` (end-to-end) +
`t619h_link_invoke_validation` (six negative cases for in-process validation).

---

### TD-AVR-07: Integer Width Semantics

**Priority**: MEDIUM — correctness for arithmetic
**Status**: ✅ DONE (typed ABI bidirectional conversion)
**Implementation**: All four typed ABI conversion functions (`typed_param_to_i64`,
`i64_to_typed_ret`, `typed_result_to_i64`, `i64_to_typed_arg`) now accept a `target_bits`
parameter and handle both directions: trunc when narrowing (native→smaller), zext when
widening (native→larger), identity when same width. The `ptype != "i64"` skip removed from
`expr_calls.vl` — all declared types are now converted correctly at call sites.
Test: t704_avr_typed_abi verifies i32 params work correctly on AVR's i16 native target.

---

## Elimination Plan

Once all TD-AVR items are resolved, `vela_avr_patch.py` can be deleted:

1. **TD-AVR-01 + TD-AVR-02** → ✅ velac2 emits valid AVR IR directly
2. **TD-AVR-04 + TD-AVR-05** → ✅ correct entry point and runtime without patching
3. **TD-AVR-03 + TD-AVR-07** → ✅ efficient codegen for constrained targets
4. **TD-AVR-06** → single-command compilation (low priority, build system handles linking)

The legacy `bootstrap/avr/` directory (avr_test.bzl, vela_avr_patch.py, old runtime) has been
deleted. All AVR tests now use `vela_qemu_test` (qemu.bzl) with velac2 `--target avr-atmel-none`.
Test files live under `bootstrap/tests/cross/t700-t704`.

---

## Dependencies on Other Milestones

| Item | Depends On | Notes |
|------|-----------|-------|
| TD-AVR-01 | M1 typed ABI (done) | Extends typed codegen to variable pointer widths |
| TD-AVR-02 | TD-AVR-01 | Address spaces need pointer-width-aware types |
| TD-AVR-03 | M9 stdlib | String layout is stdlib concern |
| TD-AVR-04 | M7 bare-metal support | Overlaps with `@stackless` / `@entry` work |
| TD-AVR-05 | M7 cross-compilation | Runtime selection is a cross-compilation feature |
| TD-AVR-06 | M8 toolchain | ✅ DONE — `velac2 --link` resolves and invokes per-target cross-linker; qemu.bzl migrated. Tests: t705_avr_link_smoke + t619h_link_invoke_validation. |
| TD-AVR-07 | M1 type checker (done) | Extends existing type width infrastructure |

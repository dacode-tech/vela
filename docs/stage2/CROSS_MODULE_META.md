# Cross-Module Interface Metadata (`.vlmeta`)

> **Status (Phase 5e, 2026-04-26)**: Production `compiler_ll` flipped to
> two-pass with `emit_meta=True` + `runtime_meta=[":runtime_header_metas"]`
> (commit 099bf80). P-LIVE-048 architecturally fixed in production.
> P-LIVE-055 (commit 9076f30) and P-LIVE-056 (commit 099bf80) cleared.
> Legacy awk extractors (`vela_struct_types_manifest`,
> `vela_enum_types_manifest`, `vela_library_xstruct`) deleted in 5d.5;
> `vela_func_types_manifest` retained for the velac1→velac2_seed
> bootstrap path only.

## Problem

velac2 compiles each `.vl` file independently. For cross-file calls,
the compiler does not see the callee's signature and historically
defaulted to `i64` return. Symptom: heap pointers silently rendered
as integers (P-LIVE-048: `"4295027840"` instead of a string).

The first-generation mitigation (Phase 1–4) was a set of **awk
extractors** scraping LLVM `.ll` files post-hoc. Limitation: awk only
sees LLVM-level types (`ptr`/`i64`/`void`), not Vela source types
(`string`/`Pair`/`List<T>`). The velac2 manifest loader had to skip
LLVM-scalar rows entirely, so the infrastructure existed but did
~nothing in production.

## Architecture

### Producer (`--emit-meta-dir`)

velac2 auto-emits a `<basename>.vlmeta` sidecar alongside each
`<basename>.ll` when invoked with `--emit-meta-dir <dir>`. Source:
`bootstrap/stage2/src/meta/emit.vl`.

Format (TAB-separated, line-oriented; `#` is a comment):

```
fn<TAB><name><TAB><ret-type><TAB><param0-type><TAB>...
struct<TAB><name><TAB><field0>:<type0><TAB>...
enum<TAB><name><TAB><variant0>=<tag0>[@<payload-type0>]<TAB>...
```

Types are **Vela source types** (`string`, `&u8`, `Pair`, `List<T>`,
`Result<T,E>`, ...) — not LLVM types. `type_expr_str` (emit.vl:61–103)
is the canonical serializer; it cannot emit TAB or `@`.

The `@<payload-type>` suffix on enum variants is Phase 5d.4. Empty
payload (unit variant) omits the `@`. Multi-tuple variants emit only
the first payload type — matches the single-slot
`enum_payload_types` registry shape.

### Consumer (`--dep-meta`)

velac2 accepts repeatable `--dep-meta <file>` flags. Each `.vlmeta`
is parsed and registered into the same maps that local `pub` decls
populate (`fn_ret_types`, `fn_struct_layouts`, `fn_enum_tags`).

**First-wins-by-skip semantics**: `load_fn_record`,
`load_struct_record`, `load_enum_record` (`manifest_meta.vl`) all
check whether the symbol is already registered and skip if so. This
matters because:
1. Local source decls register **after** dep metas.
2. `lookup_fn_ret_type` / `lookup_enum_payload_type` walk
   **back-to-front** (codegen.vl:599–608, 751–769).

The combination means **local decls shadow dep-meta entries**, which
is the correct precedence: a sibling `.vlmeta` is only consulted when
the local file doesn't redeclare the symbol.

### Pass Strategy (`vela_library` rule)

`bazel/rules_vela/defs.bzl::_vela_library_impl` is two-pass:

1. **Pass 1**: compile every `.vl` with `--emit-meta-dir` and
   `--p050-nonfatal`. The flag demotes cross-module field/enum errors
   from fatal to warnings — required because pass-1 is the very
   compile that **produces** the metas pass-2 will consume. Local
   parse, syntax, and type errors remain fatal.
2. **Pass 2**: re-compile every `.vl` with `--dep-meta` pointing at
   pass-1 sibling metas + transitive dep metas + runtime header
   metas. P-LIVE-050 fatality is fully re-asserted (no nonfatal flag).

#### `--p050-nonfatal` flag hygiene (5e.3)

The `--p050-nonfatal` CLI flag is **scaffolding**, not a feature.
It is the cycle-breaker for the pass-1 chicken-and-egg problem: pass-1
PRODUCES the metas pass-2 needs, so pass-1 must tolerate cross-file
references that don't yet have metadata.

**Only TWO build-system callers may set the flag:**
1. `_vela_library_impl` pass-1 (when `emit_meta=True`)
2. `_vela_runtime_header_meta_impl`

A guard in `defs.bzl::_reject_p050_nonfatal` rejects user-supplied
`compiler_flags=["--p050-nonfatal"]` at analysis time on
`vela_compile`, `vela_library`, and `vela_project`. Slipping the flag
into a production build would silently mask real cross-module bugs;
the analysis-time hard-fail prevents this.

The flag is intended to die in the long term — see "How Rust solves
it" discussion in session history. Three possible paths:
- **A (now, Phase 5e):** narrow + audit (this section).
- **B (mid-term):** new "metadata-only" compiler mode that runs the
  checker without lowering, eliminating the egg.
- **C (long-term):** real module system (post-stage3).

### Runtime Headers (`vela_runtime_header_meta`)

Hand-authored `.vl` files in `bootstrap/stage2/runtime/*.vl` declare
the public surface of each `*.ll` shim in idiomatic Vela types. The
companion `.ll` (handwritten) is the implementation.

`vela_runtime_header_meta(src, compiler)` compiles a header with
`--emit-meta-dir` + `--p050-nonfatal` and exposes only the resulting
`.vlmeta` via `DefaultInfo` (the throwaway `.ll` is declared but
discarded). The `runtime_header_metas` filegroup in
`bootstrap/stage2/BUILD.bazel` aggregates 13 unconditional headers +
2 platform-conditional `select()`s (security_shims, process_ffi_shims).

## Migration Status

| Component | Status |
|-----------|--------|
| `--emit-meta-dir` producer | ✅ Phase 5a |
| `--dep-meta` consumer | ✅ Phase 5b |
| Runtime `.vl` headers | ✅ Phase 5c |
| `vela_library` two-pass pipeline | ✅ Phase 5d.1 |
| `vela_runtime_header_meta` rule | ✅ Phase 5d.4 |
| `runtime_header_metas` filegroup | ✅ Phase 5d.4 |
| Enum-payload format extension | ✅ Phase 5d.4 |
| Vestigial xstruct/struct/enum manifest rules | ✅ deleted 5d.5 |
| `--p050-nonfatal` reject-guard on user rules | ✅ Phase 5e.3 |
| P-LIVE-048 reproducer test (`t914`) | ✅ Phase 5e.1 |
| `compiler_ll` flipped to two-pass | ✅ Phase 5e.4 (commit 099bf80) |
| `manifest_helpers.bzl` deletion | ⏳ Phase 5e follow-up |
| P-LIVE-048 fully FIXED in production | ✅ commit 099bf80 |
| Re-enable single-file P-LIVE-050 fatality | ⏳ Phase 5e |

## Why `vela_func_types_manifest` is Retained

The `seed_ll` target (`bootstrap/stage2/BUILD.bazel:182`) builds
`velac2_seed` from velac1. velac1 doesn't emit `.vlmeta` — it predates
the format. The awk-based `vela_func_types_manifest` extractor stays
in place to feed velac1's `--func-types` flag for that single
bootstrap path (used by the `bootstrap_chain` regression test).
This entire path can retire when velac1 itself is decommissioned
(post-stage3).

## `compiler_ll` Flip — Landed 2026-04-26

The flip path required three blockers to clear:

1. **P-LIVE-055** (commit 9076f30): three match-arm field-access sites
   in `bootstrap/stage2/src/ast/async_rewrite.vl` migrated to the
   canonical `Type.__field_get_field(&binder)` getter form.
2. **P-LIVE-056** (commit 099bf80): the auto-registration call site at
   `bootstrap/stage2/src/codegen/expr_compound.vl:535` was passing 3
   args to `register_struct_field` instead of 4 — the missing
   `field_type` slot read uninitialized register state, which surfaced
   as corrupted method-name symbols (`_.len`, `_h��.len`) when velac2
   self-compiled `hir/desugar.vl::simplify_block` under `emit_meta=True`.

With those fixed, `compiler_ll` carries
`emit_meta = True` + `runtime_meta = [":runtime_header_metas"]`. The
production compiler now consumes its own `.vlmeta` outputs across all
modules, so cross-file enum-returning `pub fn` callers see the proper
return type at codegen time — no more heap-pointer-as-int silent
miscompiles (P-LIVE-048).

## Files

| Path | Role |
|------|------|
| `bootstrap/stage2/src/meta/emit.vl` | Producer (`emit_fn_record`, `emit_struct_record`, `emit_enum_record`) |
| `bootstrap/stage2/src/manifest_meta.vl` | Consumer / loader |
| `bootstrap/stage2/src/codegen/enum_registry.vl` | Auto-generated concrete-enum payload registrations |
| `bazel/rules_vela/defs.bzl` | `vela_library` two-pass impl + `vela_runtime_header_meta` rule |
| `bootstrap/stage2/BUILD.bazel` | `runtime_header_metas` filegroup + `compiler_ll` (flipped) |
| `bootstrap/stage2/runtime/*.vl` | Hand-authored runtime headers (13 + 2 platform-conditional) |
| `.agents/stage2/pitfalls-live.md` | P-LIVE-050, P-LIVE-054, P-LIVE-055 (FIXED), P-LIVE-056 (FIXED) entries |

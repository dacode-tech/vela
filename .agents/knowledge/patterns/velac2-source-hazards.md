# velac2 Source-Code Hazards (post-Stage2.1)

> Scope: hazards that affect stage2 source code compiled by `velac2_frozen`
> (the default path after Stage 2.1). These are distinct from the frozen
> `pitfalls-live.md` (which applied only to velac1-compiled code).
>
> Add entries here when a new hazard is discovered during stage2 source work.

## H-S2-001: Cross-file `pub fn` name collisions silently link-corrupt velac2_frozen

**Symptom:** After splitting a file or adding a new `pub fn`, `velac2_frozen`
builds cleanly but crashes on unrelated inputs with `EXC_BAD_ACCESS` or
segfaults deep inside an unrelated pass (e.g., MIR liveness). Stack trace
often points to a struct field access hundreds of LOC away from the real
cause.

**Root cause:** Two `pub fn` definitions with the same simple name in
different files within `bootstrap/stage2/src/**` link to the same global
symbol. If their signatures or calling conventions differ even slightly,
calls from one module end up invoking the wrong implementation, corrupting
memory nondeterministically.

**Pre-commit check:**
```bash
grep -rh "^pub fn " bootstrap/stage2/src --include="*.vl" \
  | awk '{print $3}' | cut -d'(' -f1 | sort | uniq -d
```
Output must be empty for any new additions.

**Workaround:** Prefix new `pub fn` names with a module-scoped tag (e.g.
`ast_async_*`, `codegen_expr_*`). Discovered during async-codegen iter-2
when splitting `async_synth.vl` into sibling files leaked names
colliding with `mir/mir.vl` and `hir/lower_async.vl`.

**Known pre-existing dupes (P-LIVE-010 family, not to be disturbed):**
`json_*`, `align_up`, `const_int`, `capability_name`, `phase_name`, plus ~14 others.

## H-S2-002: `velac2_frozen` parses `a || b` as empty-closure + pipe

**Symptom:** A boolean expression `if cond1 || cond2 { ... }` compiles but
the parser enters an infinite loop (hits step budget) or emits malformed
IR. Trigger: any `||` outside a type-parameter context.

**Root cause:** `velac2_frozen`'s parser sees `||` and attempts empty-closure
`|| body |` lowering before considering the logical-or form.

**Workaround:** Rewrite as early-return conditional:
```vl
// Instead of: if a || b { return true }
if a { return true }
return b
```
Or:
```vl
var ok: bool = false
if a { ok = true } else { if b { ok = true } }
```

Discovered during async-codegen iter-3 inside `async_rewrite.vl::names_contains`.

## H-S2-003: P-LIVE-050 field-access discipline extends to more AST node types

**Symptom:** Cross-module reads of a struct field return garbage (not the
stored value) on self-hosted velac2. Previously documented for common nodes;
the list extends to:

- `MatchArm.pattern`, `MatchArm.body`, `MatchArm.arrow_pos`
- `RangeExpr.inclusive`
- `UnsafeExpr.reason`
- `ForRange.inclusive`
- (And likely more not yet empirically hit)

**Workaround:** Use the `__field_get_<StructName>_<field_name>()` accessor
for ANY cross-module struct field read. When in doubt, use the accessor.
Direct `s.field` access is only safe WITHIN the same module as the struct
declaration.

## H-S2-004: velac2 string interpolation only accepts simple identifiers

**Symptom:** String-interpolated expression like `"value: {f(x)}"` compiles
but emits literal `f(x)}` at runtime instead of invoking `f`. velac1 handles
nested-call interpolation fine — this is a velac2 regression.

**Repro:** `println("x: {f(1)}")` in a velac2-compiled program emits
`x: f(1)}` literally.

**Workaround:** Assign the call result to a local `const` first, then
interpolate the binding:
```vl
const v = f(x)
println("value: {v}")
```

Discovered during async-tests iter-1/iter-2 when writing runtime-API
tests with FFI helper calls inside interpolations.

## H-S2-005: List<T>[i].field reads unreliable after collection rebuild

**Symptom:** After pushing elements into a `List<ChildTask>` or
`List<SelectCase>` and then iterating `for c in list { read c.state }`,
reads of the per-element fields return stale or zero values even though
direct getter calls (`*_summary_at(list, i)`) observe the correct state.

**Root cause:** Likely an H-S2-003-family aliasing issue — `List<T>[i]`
loads a value copy whose internal pointers still reference a previous
allocation. Direct indexed-access APIs that read fields via explicit
`__field_get_*` accessors are safe; loop-local struct copies are not.

**Workaround:** Expose dedicated getter functions in the runtime
(`list_element_field_<name>_at(list, i)`) rather than returning the
element by value and reading its fields. See `select_set_case_summary_at`
/ `task_group_child_summary_at` for the pattern.

Affects: `task_group_is_all_done` and `task_group_check_completion`
(both no-op under this hazard); `select_set_try_poll` after
`select_set_case_mark_ready` (mutations invisible).

Observed: t509_taskgroup.vl (stage1), t510_select.vl (stage1), t668/t670
(velac2) all exhibit the same behavior.

**Status (2026-06-23): three-layer fix landed.**

- **Layer 1** — commit `716995a`: 12 confirmed call sites annotated with
  explicit struct types so codegen can emit a real GEP+store instead of
  silently dropping the assignment. t509 EXPECT lines updated to match
  the now-correct behaviour.
- **Layer 2** — commit `f1d507c`: codegen `infer_index_elem_type` recovers
  `T` from `var x = list[i]` when `list` is typed `List<T>`, so future
  Layer-1 misses are caught automatically. Regression test: t656.
- **Layer 3** — commit `0d9ea53`: `codegen_assign` Field-arm Ident-receiver
  path now hard-errors when `sym_type == ""` instead of silently emitting
  zero IR. Prerequisite: `codegen_module_var` was switched to
  `define_sym_typed` so top-level annotated globals (e.g.
  `var __PFM_SLOT_0: ProcessFfiManager = ...`) register their declared
  type. Regression caught by bootstrap_chain.

**Remaining (deferred):** the nested receiver path `a.b.field = val` in
`codegen_assign` is intentionally left as a silent skip with a prominent
KNOWN LIMITATION comment. ~59 sites in stage2/src use this pattern and
remediation requires either implementing nested-store codegen
(GEP-of-GEP) or refactoring the call sites to introduce typed locals.
Track as a separate hazard if/when a real silent-drop bug is observed
through this path; today's documented occurrence
(`cluster.stats.total_jobs += 1` in `tools/build/rbe.vl:189`) is benign
in practice (RBE stats are advisory).

**Cross-ref: see H-S2-006 below for the full nested-field-assign hazard
write-up and remediation plan.**

## H-S2-006: Nested field assignment (`a.b.c = expr`) silently drops the store

**Symptom:** Code that writes to a nested struct field like
`config.target.arch = arch` or `cluster.stats.total_jobs += 1` compiles
without error, runs to completion, but the underlying field is never
updated. Subsequent reads return the previous value.

The bug is **silent** — no warning, no diagnostic, no IR for the store
appears in the emitted `.ll`. Only side-channels (logged counters,
serialized output, observed downstream behavior) reveal the drop.

**Root cause:** `bootstrap/stage2/src/codegen/stmt.vl` `codegen_assign`,
field-arm: when the assignment target's receiver is anything other than
a simple `Ident` (i.e. another `Field`, an `Index`, a `Method` call,
etc.), the catch-all branch evaluates the receiver expression for side
effects and returns — emitting **no GEP and no store**:

```
_ => {
    // Nested field assign (a.b.field = val) — codegen target, GEP + store
    // KNOWN LIMITATION (H-S2-005 deferred subset): this path
    // does not actually emit a store today; ...
    const _target = codegen_expr(ctx, &s.target)
}
```

The Ident-receiver path was tightened to a hard error by H-S2-005 Layer 3
(commit `0d9ea53`). The nested path was intentionally left as a
silent-skip with a prominent KNOWN LIMITATION comment because promoting
it to an error would require reworking 59 call sites in stage2/src.

**Affected sites (audit 2026-04-22):** 59 sites across 7 files.

| File | Sites | Examples |
|---|---|---|
| `runtime/alloc/alloc.vl` | many | `profile.alloc_config.chunk_size_min = 65536` |
| `runtime/ipc/ipc_types.vl` | few | nested IPC config initialization |
| `runtime/platform/profile.vl` | many | platform-specific profile setup |
| `runtime/platform/wasm.vl` | few | WASM page-size config |
| `tools/bind/c_bind.vl` | several | `gen.output.foreign_block = ...` |
| `tools/build/kconfig.vl` | few | `config.target.arch = arch` |
| `tools/build/rbe.vl` | 1 | `cluster.stats.total_jobs += 1` |

Audit query (recompute on demand):
```bash
grep -rE "^\s+[a-z_][a-z0-9_]*\.[a-z_][a-z0-9_]*\.[a-z_][a-z0-9_]* *=" \
  bootstrap/stage2/src/ | grep -v "://"
```

**Severity assessment:**

- **Today: latent.** Stage2 self-host and bootstrap_chain pass with all
  59 sites silently no-opping. None of the affected fields are observed
  through critical control flow:
  - Platform profile / alloc_config setup is build-time configuration
    consumed by code paths not yet exercised in tests.
  - `rbe.stats.total_jobs` is advisory telemetry.
  - kconfig nested writes are followed by direct reads in the same
    function, but only inside `--mir`-only build tooling.
- **Tomorrow: bug-class.** Any new code that uses `a.b.c = expr` for
  semantically meaningful state will silently drop. New contributors
  have no warning that the pattern is broken.

**Workaround for new code (hard rule):**

Rewrite as a typed-local round-trip:

```vela
// BAD — silent no-op
config.target.arch = arch

// GOOD — explicit local with annotation, then write-back
var t: TargetConfig = config.target
t.arch = arch
config = Config { target: t, ..config }
```

For struct-update syntax (`..config`) availability, see DEC-014. If the
parent struct doesn't support struct-literal-with-spread, reconstruct
explicitly.

**Remediation plan (deferred):**

Two acceptable end states:

1. **Codegen path:** implement proper nested-store lowering in
   `codegen_assign`. Build a chain of GEPs from the outer-most receiver
   inward, then emit the final store. Requires:
   - Recursive codegen returning an *address* (alloca-pointer or
     GEP result) for any chain of `Field`/`Index` whose root is an
     addressable lvalue (`Ident` to a `var`, deref of `&mut`).
   - Type recovery at each step (consult struct field registry).
   - Refuse to lower if the chain root is a non-lvalue expression
     (e.g. function-call result) — surfaces as a checker error.
2. **Source path:** mechanically refactor all 59 sites to typed locals
   (workaround above). After zero remaining sites, promote the
   silent-skip to a hard error in `codegen_assign` to lock in the
   invariant.

Either path is a multi-day effort. Path 1 is the better long-term fix
because it aligns velac2 semantics with what users naturally write.
Path 2 is faster to land but burdens future contributors.

**Tracking:**

- Layer 1/2/3 of H-S2-005 (commits `716995a`, `f1d507c`, `0d9ea53`) caught
  the simple `var x = list[i]; x.field = expr` subset.
- This hazard (H-S2-006) covers the orthogonal `a.b.c = expr` subset.
- A new test should be added once codegen path lowering lands:
  asserts that `cfg.inner.field = 7` followed by `read(cfg.inner.field) == 7`.


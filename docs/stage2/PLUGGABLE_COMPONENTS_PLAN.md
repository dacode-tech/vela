# Pluggable Components — Implementation Plan

> **Related DEC:** DEC-075 (`choice` primitive, added 2026-07-03 — `docs/DEC/22.md`
> §"`choice` — Select-One-of-N Components"), DEC-134 (generic trait impls —
> the contract mechanism), DEC-122 (runtime model — to reframe as a `choice`).
>
> **Goal:** A uniform, config-driven, zero-overhead drop-in mechanism for
> swappable library/system implementations (JSON, protobuf, IP stack, runtime,
> allocator, …). One `[choice]` config key per component selects which impl is
> compiled; a trait enforces the API contract; third-party packages can extend
> any choice with additional options across the dependency graph.
>
> **Status:** Planning. DEC-075 `choice` section written; implementation not
> started. This doc tracks the task breakdown.
>
> **Note (2026-07-21):** P0.2/P0.3 below reference "seed refresh" and
> `velac2_frozen`. These are **obsolete** — the frozen seed is deleted
> (seedless bootstrap). The real blocker for P0.3 (moving `impl<T>
> JsonSerializable for List<T>` into `serializable.vl`) is the bridge
> codegen's lack of generic impl support, not the seed. See
> [`STATUS.md`](STATUS.md) and [`J7_GENERIC_LIST_PLAN.md`](J7_GENERIC_LIST_PLAN.md).

## Why (the problem this solves)

Today, "pick one of N implementations" is encoded as either:
- Bazel `select()` + tier directories (Bazel-specific, not config-driven, conflates algorithm with level — `tier0/1/2/3/`), OR
- mutually-exclusive boolean `@feature` flags (brittle — the `json_config.vl`
  `@feature` registration is currently BROKEN and blocks the bootstrap
  refresh; boolean matrices don't express "one of N" cleanly).

Neither is seamless: the Bazel path isn't vela-native; the boolean path is
broken and awkward. DEC-075's `choice` primitive (ported from Linux kconfig's
`choice` block) is the missing piece.

## Design summary (from DEC-075 §choice)

- **`[component.<name>]` in `vela.mod`**: the owning package (stdlib) declares
  `trait` + `default` + built-in `options`; any package extends with `options +=`.
- **`[choice]` in `.velaconfig`** + `--choice k=v` CLI: selects one option per
  component.
- **Aggregation** (build-time): merge all `[component.<name>]` across the dep
  graph → one option set per component; validate the selection; include only
  the selected option's source dir.
- **Contract**: each option `impl <trait> for <ImplType>` (DEC-134). Compile-time
  check, NOT dispatch — zero overhead.
- **`<component>/mod.vl`**: build-generated re-export of the selected impl's API;
  callers do `use json { parse }`, never name the impl.
- **`when choice("k") == "v"`**: optional source-level conditional for rare
  cross-impl branching (mirrors `when feature(...)` / `when target(...)`).
- **Collision policy**: duplicate option names across packages → error (DEC-068
  capability-conflict policy). `trait`/`default` owned by the declaring package
  only (third-party can't hijack).

## Task breakdown

### Phase 0 — Prerequisites (unblock + foundation)

- [x] **P0.1 Fix `@feature` registration** (the bootstrap-refresh blocker).
  `@feature("json_simd", default=false)` at `json_config.vl:11` doesn't
  produce a `Decl.Feature` that the `parse_file` features-map arm at
  `parser.vl:447` matches. Investigate why (likely the top-level annotation
  parser routes it as an annotation on the following decl, not a standalone
  FeatureDecl). Fix so `when feature(...)` works end-to-end. This is orthogonal
  to `choice` (it's for within-impl boolean conditionals) but blocks the
  bootstrap refresh, which blocks moving serde into the stdlib.
  - **Root cause**: `Map<string, bool>.get()` codegen returned raw value (0
    for false), indistinguishable from "not found" (0) in Option matching.
    Parser-level fix: use `features.has()` (returns 0/1, not Option) for
    existence + `true_features.has()` for value. Works with old codegen.
  - **Codegen fix deferred to P0.2**: `codegen_typed_map_get` constructing
    proper `Option<V>` via `__typed_map_has` + bit-packing. Requires
    bootstrap refresh + updating t968/t969 (which treat Map.get() as raw).
  - Verify: 7/7 feature tests pass (t482-t488, t815).

- [ ] **P0.2 Bootstrap refresh** (after P0.1). Run STAGE21_PLAN.md §7 protocol:
  build `velac2_self`, verify fixedpoint, copy `selfcompile_ll/*.ll → seed/`,
  rebuild, full test suite. Commit `seed: refresh frozen IR`. This lands the
  Gap A/B/C fixes in `velac2_frozen`, unblocking `json_serialize<T>` +
  `impl<T> JsonSerializable for List<T>` in `serializable.vl`.
  - **BLOCKED**: `velac2_self` segfaults during MIR analysis. Root cause is a
    bootstrap inconsistency: velac2 (built by velac2_frozen from current source)
    has different codegen than velac2_frozen (built from the old seed). This
    causes velac2_self (built by velac2) to produce null enum values in the
    HIR/MIR builder, leading to cascading null pointer segfaults.
  - **Partial fix applied**: match codegen now guards payload extraction
    against null subjects (sentinel tag + null-payload phi). Fixes simple
    files but complex files still crash (null List pointers, etc.).
    Full fix requires regenerating the seed from current source.
  - Also includes the deferred codegen fix (`codegen_typed_map_get` Option
    construction) + updating t968/t969 to use Option matching.

- [ ] **P0.3 Move serde to stdlib** (after P0.2). Move `json_serialize<T>` +
  add `impl<T> JsonSerializable for List<T>` to `serializable.vl`. Remove the
  test-file copies (t737/t742 keep the cross-cutting tests, but the impl
  moves to the stdlib).

### Phase 0b — Mono coverage extensions (Gap A Part 2 follow-ups)

> These extend the generic-impl monomorphization landed in commit `b26206a`
> (Gap A Part 2) to cover more receiver shapes. They are PREREQUISITES for the
> full generic-impl serde in P3 (e.g. `impl<T> JsonSerializable for Map<K,T>`,
> nested/chained generic impls) and for any pluggable backend whose impl
> methods call other generic-impl methods on non-List receivers.
>
> Tracked as the "Minor Part 2 gaps" from the Gap A/B/C work; documented in
> `docs/stage2/TECH_DEBT.md` under "Remaining Part 2 follow-ups".

- [x] **P0b.1 Generic type-arg registry for non-List types**. Today the
  instance-method call-site dispatch (`expr_calls.vl:~456`) is List-only — it
  derives type args from `lookup_sym_list_elem_type`, which is List-specific.
  A user-defined `struct Foo<T>` with `impl<T> Trait for Foo<T>` won't trigger
  generic-impl dispatch. Fix: a generic type-arg registry that records, per
  variable, the full type-arg list (not just the List elem type). Populate at
  param/var declaration when the type is `Foo<T>` (extract T from the
  TypeExpr). The call site derives type args from this registry for ANY
  generic receiver type, then checks `find_generic_impl_type_params`.
  - Files: `codegen/codegen.vl` (registry), `codegen/decl.vl` (populate at
    param/var decl), `codegen/expr_calls.vl` (call-site: replace the List-only
    check with a general check).
  - Test: `t7XX_generic_impl_user_struct.vl` — `struct Box<T> { val: T }` +
    `impl<T: Ser> Ser for Box<T> { fn ser(self: &Box<T>) string { ... } }` +
    `box_of_i64.ser()` → `@Box__i64.ser`.
  - **DONE (2026-07-09)**: added `sym_generic_type_args` registry (parallel
    to `sym_list_elem_types`) + `extract_generic_type_args_from_te` /
    `set`/`lookup_sym_generic_type_args` in `list_elem_types.vl`; populated
    at param (`decl.vl`) + let/var/const (`stmt.vl`) decl; call-site branch
    in `expr_calls.vl` after the List cases. Also fixed a surfacing gap:
    mono'd generic struct field getters (`@Box__i64.__field_get_val`) were
    declared-but-undefined → added `register_mono_struct_fields` (decl_types.vl)
    wired into `mono_emit_pass3` Worklist 2 so the body's `self.val` field
    access resolves via the typed-GEP path. Test `t743_generic_impl_user_struct`
    passes (`box_of_i64.ser()` → "42"); t734-t742 (List generic-impl) + struct
    field-access tests pass fresh (no regressions). **Known follow-up**: the
    impl body still can't do `self.val.ser()` (method dispatch on a
    field-access RESULT) — that's P0b.3 (chained-call dispatch); the test
    body uses `__vela_i64_to_string(self.val)` directly. Also the mangled
    struct's LLVM type falls back to `vela_make_struct_type_i64` (correct for
    word-sized fields; non-word-sized typed-ABI fields would need the real
    substituted struct type registered).

- [x] **P0b.2 Map<K,V> generic-impl dispatch**. Extends P0b.1 for two-type-arg
  generics. The call site derives type args `[key_type, val_type]` from the
  receiver (using `lookup_sym_map_key_type` + `lookup_sym_map_val_type`; the
  val-type registry exists — the key-type registry may need adding). Mangles
  `Map__string__i64.method`.
  - Files: `codegen/expr_calls.vl` (Map dispatch branch), `codegen/codegen.vl`
    (key-type registry if missing).
  - Test: `t7XX_generic_impl_map.vl` — `impl<V: Ser> Ser for Map<string,V>`
    (or `impl<K,V> ... for Map<K,V>`).
  - **DONE (2026-07-09)**: required NO code changes — P0b.1's general
    `sym_generic_type_args` registry already joins multi-arg type args
    ("string__i64" for `Map<string,i64>`), so the call-site branch mangles
    `Map__string__i64.method` directly. No separate key-type registry needed.
    Test `t744_generic_impl_map` passes (`m.ser()` → "map_ser"; IR confirms
    `@Map__string__i64.ser` is both called AND defined). t966-t969 (typed-map)
    + t741/t743 pass fresh. **Known follow-up**: the impl body still can't
    call `self.len()`/`self.get()` (the typed-Map interception checks
    `sym_type=="Map"` but self's sym_type is the mangled `Map__string__i64`
    in the mono body) — same mangled-sym_type limitation as List; a realistic
    serde body iterating entries needs that case handled (or Map iteration
    API support).

- [x] **P0b.3 Chained-call dispatch** (`obj.field.ser()`). Today the generic-
  impl dispatch is only in the `Expr.Field(fe)` + `Expr.Ident(id)` path (the
  instance-method receiver is a bare variable). Chained calls where the
  receiver is a field access (`obj.field.ser()`) go through the `Expr.Field` +
  non-Ident branch (`expr_calls.vl:~519-544`) which doesn't route through
  `codegen_mono_call` / generic-impl dispatch. Fix: extend the chained path
  to detect generic-impl methods on the field's resolved type.
  - Files: `codegen/expr_calls.vl` (chained-call branch).
  - Test: `t7XX_generic_impl_chained.vl` — `struct Wrapper { items: List<i64> }`
    + `wrapper.items.ser()` → `@List__i64.ser`.
  - **DONE (2026-07-09)**: added a List branch in the chained-call `_ =>` arm
    of `codegen_call` (expr_calls.vl). When `infer_field_expr_type` resolves
    the field-access receiver to "List", derive the elem type from the
    struct-field list-elem-type registry (`lookup_struct_field_list_elem_type`
    via the inner field's receiver type + name; falls back to
    `lookup_sym_list_elem_type` for bare-Ident receivers), check
    `find_generic_impl_type_params("List", method)`, mangle `List__<elem>.method`,
    register + call via `codegen_method_call_expr`. Test `t745_generic_impl_chained`
    passes (`wrapper.items.ser()` → "[1,2,3]"). t741-t744 + t422/t735/t975 pass
    fresh. **Scope**: handles `var.field.method()` where field is `List<T>`
    (the spec's test). `obj.field.method()` on a user-defined `Box<T>` field
    would need a struct-field generic-type-args registry (parallel to
    `sym_generic_type_args` but for struct fields) -- not implemented; the
    `self.val.ser()` case inside a mono'd generic-struct impl body is now
    reachable via the existing `ct_method = chain_type + "." + method` path
    (chain_type resolves to the substituted concrete type via
    `register_mono_struct_fields`).

- [ ] **P0b.4 Generic method CALL detection (`obj.foo<i64>()`)**. The Part 1
  generic-FN call detection (`codegen_mono_call`) only matches `Expr.Ident`
  receivers, not `Expr.Field`. A generic method `impl Foo { fn m<T>(...) }`
  called as `obj.m<i64>(...)` isn't routed through mono. Registration is wired
  (P1 of Gap A registered generic methods in Impl/Struct branches), but the
  call-site routing isn't. Fix: extend `codegen_mono_call` detection to the
  `Expr.Field` + `Expr.Ident` method-call path.
  - Files: `codegen/expr_calls.vl`.
  - Test: `t7XX_generic_method_call.vl` — `obj.m<i64>(...)`.

### Phase 1 — `choice` config primitive (DEC-075 implementation)

- [x] **P1.1 Extend `parse_velaconfig`** (`parser/parser.vl:606`) to parse a
  `[choice]` section: `key = "value"` pairs into a `Map<string, string>`
  (choices), parallel to the existing `features` map. Thread the choices map
  through `parse_file` alongside `features`.
  - **DONE (2026-07-09, with P1.3)**: parse_velaconfig parses `[choice]` (quoted-string
    values, quotes stripped). Storage deviation: choices is a `Map<string, bool>`
    keyed by the composed pair `"k=v"` (not `Map<string, string>` as originally
    specced) — this lets `when choice("k") == "v"` (P1.3) evaluate with a plain
    `has()` check, avoiding the `Map.get` Option-decode gap (P0.1/P0.2 deferred
    codegen fix; `has()` works correctly on bool maps, verified by the features
    path). P1.4/P1.5 (component aggregation) will split the "k=v" keys to
    recover key + selected value. Threaded through `load_cli_features` →
    `parse_file` → `parse_when_block`.
- [ ] **P1.2 Add `--choice k=v` CLI flag** (`main.vl` arg parsing) → overrides
  `.velaconfig [choice]`. Precedence: CLI > `.velaconfig.local` > `.velaconfig`
  > declaring-package `default`.
- [x] **P1.3 `when choice("k") == "v"` parser support**: extend `parse_when_block`
  (`parser/parser.vl:484`) with a `choice` condition kind (alongside `feature`/
  `debug`). Evaluate against the choices map. Compile-time include/exclude.
  - **DONE (2026-07-09, with P1.1)**: parse_when_block handles `when choice("k") == "v"`
    — parses the key string, `RParen`, `==`, the value string, composes
    `"k=v"`, and evaluates `choices.has(pair_key)` (compile-time include/exclude,
    mirroring `when feature()`). An unknown/absent key → not enabled (the
    declaring-package default applies elsewhere, P1.4/P1.5). Test `t489b_when_choice`
    passes (4 when-blocks: 2 match the config → included, 2 don't → skipped).
- [ ] **P1.4 `[component.<name>]` manifest parsing**: extend `vela.mod` parsing
  (DEC-064) to read `[component.<name>]` blocks: `trait`, `default`, `options`
  (built-in), `options +=` (extension). Store in a component registry
  (per-package).
- [ ] **P1.5 Aggregation pass**: a build-time step that walks the resolved dep
  graph (DEC-066), collects all `[component.<name>]` declarations, merges
  (built-in `options` + all `options +=`; `trait`/`default` from declaring
  pkg only; collision-check option names). Output: a resolved `Map<component,
  (trait, default, options[], selected)>`.
- [ ] **P1.6 Selection validation**: the resolved selection (from `.velaconfig`
  `[choice]` / CLI / default) must be in the aggregated options. Unknown →
  error with the list of valid options + which package contributes each.

### Phase 2 — Source-set wiring (build rule)

- [ ] **P2.1 Source-selection build rule**: a Bazel rule (or vela-native build
  step) that, given the resolved choices, globs `<pkg>/<component>/<selected>/*.vl`
  and EXCLUDES the other options' dirs for that component. Transitional: a
  `select()` keyed on `--define choice_<component>=<option>` (rename the
  existing `json_tier` select). Target: the build reads the aggregated
  registry directly.
- [ ] **P2.2 `mod.vl` generation**: the build generates `<component>/mod.vl`
  re-exporting the selected option's public API (`use <selected> { ... }`).
  Callers do `use <component> { parse }` and get the selected impl statically.
- [ ] **P2.3 Trait compliance check**: the build verifies the selected option's
  sources contain `impl <trait> for <ImplType>` (DEC-134). Missing impl →
  compile error pointing at the option's source dir.

### Phase 3 — Migrate JSON as the first application (proves the pattern)

- [ ] **P3.1 Rename tier dirs → algorithm names**:
  `tier0/+tier1/` → `naive/`, `tier2/` → `simdjson/`, `tier3/` → `yyjson/`.
  File moves only, no logic change. Update globs.
- [ ] **P3.2 Define `JsonBackend` trait** in `json/common.vl`:
  `parse`, `parse_value`, `serialize`, `deserialize`. Add `impl JsonBackend
  for NaiveBackend/SimdjsonBackend/YyjsonBackend` in each dir.
- [ ] **P3.3 Declare `[component.json]`** in `@vela/json`'s `vela.mod` (or the
  stdlib manifest): `trait="JsonBackend"`, `default="naive"`,
  `options=["naive","simdjson","yyjson"]`.
- [ ] **P3.4 Strip `@feature`/`when` from `json_config.vl`**: it becomes a thin
  shim (`json_backend_name()` reads the resolved selection for diagnostics).
  The backend swap is now module-level (`[choice]`), not source-level `when`.
- [ ] **P3.5 Replace `json_tier` Bazel `select()`** with the `choice`-driven
  source-selection rule (P2.1). `--define json_tier=2` → `--choice json=simdjson`.
- [ ] **P3.6 Tests**: `t7XX_json_choice_naive.vl`, `t7XX_json_choice_simdjson.vl`
  (build with each `--choice json=`, verify the right backend's symbols are
  linked, API identical). A third-party-drop-in test (a fake `@test/json-fast`
  with `options += ["fast"]`, select it, verify).

### Phase 4 — Reframe DEC-122 runtime as a `choice` (second application)

- [ ] **P4.1 Declare `[component.runtime]`**: `trait="Runtime"`, `default="os"`,
  `options=["os","baremetal","rtos"]`. The runtime impls become drop-in modules
  under `runtime/os/`, `runtime/baremetal/`, `runtime/rtos/`.
- [ ] **P4.2 `impl Runtime for OsRuntime/BaremetalRuntime/RtosRuntime`**.
- [ ] **P4.3 Migrate the runtime selection** from the current special-casing
  to `[choice] runtime = "baremetal"`. Verify baremetal/WASM/OS targets still
  build.
- [ ] **P4.4 DEC-122 update**: reframe the DEC as "runtime is a `choice`
  component" rather than a special-case. Note the trait + options.

### Phase 5 — Generalize (protobuf / IP / allocator follow the recipe)

- [ ] **P5.1 Documentation**: write a "Pluggable Components HOWTO" (a new doc
  under `docs/`) — the recipe: create `<dir>/` impl, `impl <trait>`, add
  `[component.<name>] options += [...]` to `vela.mod`, select via `[choice]`.
- [ ] **P5.2 Apply to protobuf** (when protobuf lands): `[component.protobuf]`.
- [ ] **P5.3 Apply to IP stack** (when net lands): `[component.ip]`.
- [ ] **P5.4 Apply to allocator**: `[component.alloc]` (arena/mimalloc/...).

### Phase 6 — Polish

- [ ] **P6.1 `vela config` TUI**: interactive `vela configure` showing choices
  (not just features) — list options per component with source package +
  trait, toggle selection. Mirrors `make menuconfig`.
- [ ] **P6.2 LOC refactors** (orthogonal cleanup): extract mono helpers to
  `codegen_mono.vl` (codegen.vl 1301, decl.vl 1149, expr_calls.vl 1261 — all
  over the 800 soft cap from the Gap A/B/C work).
- [ ] **P6.3 `>>` parser fix** (orthogonal): `wrapper<List<i64>>` shouldn't
  need a space. Virtual-`Gt`-split mechanism in the type-args-closing sites.

## Dependency graph

```
P0.1 (@feature fix) ──► P0.2 (bootstrap refresh) ──► P0.3 (serde to stdlib)
                                                            │
P0b.1-P0b.4 (mono coverage ext) ──► P3.1-P3.6 (JSON migration, needs full generic-impl coverage) ──┐
                                                            │                                     │
P1.1-P1.6 (choice primitive) ──► P2.1-P2.3 (build wiring) ──┤                                     │
                                                            ▼                                     │
                                            P3.1-P3.6 (JSON migration) ◄───────────────────────────┘
                                                            │
                                                            ▼
                                            P4.1-P4.4 (runtime reframe)
                                                            │
                                                            ▼
                                            P5.1-P5.4 (other components)
                                                            │
                                                            ▼
                                            P6.1-P6.3 (polish)
```

P0 (prereqs), P0b (mono coverage), and P1 (choice primitive) can proceed in
parallel — P0 fixes the existing `@feature` system + bootstrap; P0b extends
the Gap A Part 2 monomorphization to non-List/chained/Map; P1 builds the new
`choice` system. P0b and P1 converge at P3 (JSON migration needs both the
full generic-impl coverage AND the choice-driven source selection). P0.3
(serde to stdlib) is the non-choice serde move (uses the existing Gap A/B/C
fixes once the bootstrap is refreshed); P3 is the choice-driven restructure
(rename tiers → algorithm dirs, `impl JsonBackend`, wire via `choice`).

## Verification gates

- After P0.2: bootstrap refresh protocol passes; `velac2_frozen` has Gap A/B/C.
- After P0b: generic-impl dispatch works for user-defined `Foo<T>`, `Map<K,V>`,
  chained receivers, and generic method calls — `t7XX` tests for each pass.
- After P1.6: `vela build --choice foo=bar` validates + rejects unknown options
  with a diagnostic listing valid options + contributing packages.
- After P3.6: JSON builds with any of naive/simdjson/yyjson via `--choice`;
  the same test passes against all three; a third-party drop-in works.
- After P4.4: baremetal/RTOS/OS runtimes all build via `--choice runtime=`;
  no regression in cross-compilation targets.
- Throughout: full `bazel test //bootstrap/...` suite passes; no regression in
  the Gap A/B/C tests (t700-t742).

## Open questions (resolve during P1)

1. **`options +=` syntax in `vela.mod`**: does DEC-064's manifest format
   support `+=` extension, or do we need a separate `[component.<name>.
   extend]` block? Check the manifest parser.
2. **`mod.vl` generation vs hand-written**: build-generated `mod.vl` is cleaner
   but needs a build rule that writes a .vl file. Hand-written `mod.vl` with
   `when choice(...)` blocks avoids generation but adds source conditionals.
   Decide during P2.2.
3. **Cross-package option source paths**: when a third-party `@acme/json-fast`
   contributes option `acme`, where do its sources live? Vendored under
   `vendor/@acme/json-fast/json/acme/`? Fetched? Need to align with DEC-071
   (vendoring).
4. **Trait dispatch vs static**: confirm the build-time-selected impl needs NO
   vtable (the `mod.vl` re-export calls the impl's fns directly; the trait is
   a compile-time check only). Verify no `&dyn JsonBackend` is required on the
   hot path.

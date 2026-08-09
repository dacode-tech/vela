# velac2 Source-Code Hazards (post-Stage2.1)

> Scope: hazards that affect stage2 source code compiled by `velac2_bootstrap`
> (the seedless bootstrap path; built by velac1 via the bridge codegen).
> These are distinct from the frozen `pitfalls-live.md` (which applied only
> to velac1-compiled code).
>
> **Note (2026-07-21):** This file previously scoped to `velac2_frozen`
> (the frozen-seed compiler). `velac2_frozen` is deleted; the current
> compiler path is `velac2_bootstrap → velac2`. The hazards below still
> apply — they're about velac1/bridge codegen limitations, not the seed.
>
> Add entries here when a new hazard is discovered during stage2 source work.

## H-S2-001: Cross-file `pub fn` name collisions silently link-corrupt velac2_frozen

**Status:** ✅ Pre-commit guard landed in commit 9f12f0b. The bazel
test `//bootstrap/stage2:pub_fn_no_new_dupes_test` extracts the
duplicate-name list at build time and fails when any new dupe appears
outside the 19-name pre-existing allowlist. New `pub fn` additions
that collide with another file are caught immediately — no runtime
symptom required.

**Symptom (historical, when guard wasn't running):** After splitting a
file or adding a new `pub fn`, `velac2_frozen` builds cleanly but
crashes on unrelated inputs with `EXC_BAD_ACCESS` or segfaults deep
inside an unrelated pass (e.g., MIR liveness). Stack trace often
points to a struct field access hundreds of LOC away from the real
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

## H-S2-002: ✅ FIXED — `&&` no longer accepted by lexer; `||` is valid closure syntax

**Status:** FIXED in commit b90adc1 (stage2/m4: H-S2-002 fix — lexer
rejects `&&` with clear diagnostic).

**Symptom (historical):** A boolean expression `if cond1 || cond2 { ... }`
caused the parser to misinterpret `||` as a zero-arg closure delimiter.
`if a == 1 && b == 1 { ... }` made the parser bail with literal-template
error messages, suggesting its error-format substitution itself broke
on the `&&` token sequence.

**Resolution:**
- Vela uses the `and` keyword for boolean conjunction. There is no
  `&&` operator in the language.
- Both lexers (stage1, stage2) now detect doubled `&` via peek(),
  print `vela: error: '&&' is not a Vela operator; use 'and' instead`
  to stderr, consume both chars, and emit a single `Illegal` token.
- `||` is **valid Vela syntax** for a zero-argument closure (e.g.
  `const f = || 42` in `bootstrap/tests/velac2/t325_closure.vl`). The
  lexer leaves `||` alone — there is no analogous ambiguity to fix
  for `||` because there is no `||` operator either, and any user
  who writes `if a || b` will simply get the existing closure-parse
  error.

**Regression test:** `bootstrap/tests/stage2/t672_lexer_rejects_andand.vl`
(vela_check_test, expects "use 'and' instead" on stderr).

**Historical workaround (no longer needed for new code):** Rewrite
`a && b` and `a || b` as nested or sequential `if`s. Existing source
that used the workaround does not need to be undone.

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

## H-S2-004: velac2 string interpolation only accepts simple identifiers — **FIXED** (commits 30455b4, d631206)

**Resolution:** Parser pre-parses each `{...}` slot into an
`Expr.InterpStr(InterpStrExpr{ parts, exprs, pos })` AST variant so calls,
field chains, and arbitrary expressions inside interpolation slots evaluate
at runtime. Brace-finder is string-literal aware (handles `"..."`, `\"...\"`,
and `r"..."` inside slots). Empty `{}`, unterminated `{`, and trailing-token
slots are now hard parser errors (negative coverage in
`bootstrap/tests/stage2/t675_interp_*.vl`). Type-driven `interp_to_string`
applies for arbitrary expressions; bool slots print `true`/`false`.

**Known remaining gaps:**
- f64 slots: no `__vela_f64_to_string` runtime helper exists yet — falls
  through to i64 path (use explicit conversion until runtime gap closed).
- Brace-string-with-`\"` inside slot text: sub-parser does not unescape
  backslashes from outer string lexing — write the inner string
  unescaped via raw `r"..."` if you need braces inside the slot.
- Multi-line `"""..."""` interpolation: the lexer always emits these as
  `MultiLineRawStringLit`, so interpolation is single-line-only.

**Original symptom (pre-fix):** `println("x: {f(1)}")` emitted `x: f(1)}`
literally. The workaround `const v = f(x); println("v: {v}")` is no longer
required for new code.

Discovered during async-tests iter-1/iter-2; resolved as part of the
H-S2-* hazard sweep.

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

**Status:** ✅ FIXED via codegen path (commit pending). Regression test
`bootstrap/tests/velac2/t617_nested_field_assign.vl` locks in the invariant.

**Symptom (historical):** Code that writes to a nested struct field like
`config.target.arch = arch` or `cluster.stats.total_jobs += 1` compiled
without error, ran to completion, but the underlying field was never
updated. Subsequent reads returned the previous value.

The bug was **silent** — no warning, no diagnostic, no IR for the store
appeared in the emitted `.ll`. Only side-channels (logged counters,
serialized output, observed downstream behavior) revealed the drop.

**Root cause:** `bootstrap/stage2/src/codegen/stmt.vl` `codegen_assign`,
field-arm: when the assignment target's receiver was anything other than
a simple `Ident` (i.e. another `Field`, an `Index`, a `Method` call,
etc.), the catch-all branch evaluated the receiver expression for side
effects and returned — emitting **no GEP and no store**.

The Ident-receiver path was tightened to a hard error by H-S2-005 Layer 3
(commit `0d9ea53`). The nested path was previously left as a silent-skip
because promoting it to an error would have required reworking 59 call
sites in stage2/src.

**Fix (codegen path):** the catch-all branch now mirrors the Ident-receiver
path using `infer_field_expr_type(ctx, &inner_x)` to recover the parent
struct type from arbitrary chains (Field/Index/Call receivers). For
in-module structs it builds an `IntToPtr → struct_gep → store` sequence
(with compound-op load+RMW); for cross-module structs it calls the
generated `@Type.__field_set_<f>(obj, val)` setter. If type recovery
fails, the assignment is now a hard `ctx.error` instead of a silent skip.

**Affected sites (audit 2026-04-22):** 59 sites across 7 files. All were
silently no-op'ing pre-fix; they now emit real stores. Spot-checked
`tools/build/rbe.vl::cluster.stats.total_jobs += 1` — IR shows
`load → add → store` chain on the inner stats struct.

**Post-fix semantic audit (2026-04-22):** All 59 sites verified as
author-intentional writes. Four risk classes:

- **Class A (52 sites)** — builder/setup functions returning a freshly
  configured struct (e.g. `profile_for_target`). Pre-fix returned
  default-initialised structs regardless of the apparent overrides;
  post-fix returns properly configured structs. `emit_alloc_globals`
  now produces target-specific LLVM globals for the first time.
- **Class B (5 sites)** — `pub fn` setters (`kconfig::set_target`,
  `profile::runtime_profile_config_set_threads`, etc.) that were
  complete no-ops pre-fix.
- **Class C (1 site)** — telemetry counter (`rbe::total_jobs += 1`).
- **Class D (3 sites)** — code-generator output assembly in
  `c_bind::bind_generator_generate`. Pre-fix emitted empty bindings.

No surprising semantic changes. The reason 110/110 tests passed pre-fix
is the **dead test code masking effect**: inline `test "..."` blocks in
`bootstrap/stage2/src/runtime/*` are not wired to any Bazel target. They
were written assuming the writes worked but never actually executed.
Wiring those into the suite is queued as `hs006-defensive`.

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

**Pre-fix workaround (no longer required, kept for historical reference):**

Rewrite as a typed-local round-trip:

```vela
// BAD — silent no-op (FIXED post H-S2-006)
config.target.arch = arch

// GOOD — explicit local with annotation, then write-back
var t: TargetConfig = config.target
t.arch = arch
config = Config { target: t, ..config }
```

**Tracking:**

- Layer 1/2/3 of H-S2-005 (commits `716995a`, `f1d507c`, `0d9ea53`) caught
  the simple `var x = list[i]; x.field = expr` subset.
- H-S2-006 (this entry) covers the orthogonal `<chain>.field = expr` subset.
- The fix introduces a shared helper `codegen_field_store_at` that both
  the Ident-receiver path (H-S2-005) and the nested-chain path (H-S2-006)
  delegate to, eliminating ~70 lines of duplicated code.
- **Supported chain roots** for the nested path (resolved via
  `infer_field_expr_type` in `bootstrap/stage2/src/codegen/expr.vl`):
  - `Ident` → `lookup_sym_type` (covers `local.field.field = ...` — the
    common case in the 59 audited sites).
  - `Field` → recursive descent (covers arbitrary depth, e.g.
    `region.primary.stats.total = X`; verified by t617 3-level case).
  - `Index` → `infer_index_elem_type` (covers `list[i].field = X` for
    locals declared `: List<T>`; the helper path was added by
    P-LIVE-050 Phase 4).
  - `Call` → `lookup_fn_ret_type` (works for non-nested chains; for
    `make_foo().field = X` codegen lowers, but mutating an rvalue
    return is a logical no-op — the GEP+store hits a temporary).
- **Hard-error cases** (no longer silent):
  - Receiver chain whose root type cannot be inferred → `ctx.error`
    with diagnostic pointing at the chain.
  - Field name not registered for the inferred parent type → `ctx.error`.
  - All deref-rooted chains (`(*p).field.x = X`) — there is no `Deref`
    arm in `infer_field_expr_type` today, so they fall through to "".
- **Test coverage:** `bootstrap/tests/velac2/t617_nested_field_assign.vl`
  exercises 2-level and 3-level chains with `=` and `+=` on local
  structs. The cross-module setter branch of `codegen_field_store_at`
  is exercised indirectly by every Ident-rooted cross-module test
  (e.g. t415) since both code paths now share the helper. A direct
  test for `local.crossmod_struct.field = ...` would require a new
  multi-file fixture and is deferred (no production consumer exists
  in the 59-site audit; all sites use in-module structs).



## H-S2-007: `List<StructT>.push` stores struct elements by value (heap-pointer-fragile)

**Symptom (today, latent):** `list.push(s)` where `s : SomeStruct` stores the
i64 value of `s` into the list. Today every `s` is a heap pointer because
struct literals already heap-allocate (`expr_compound.vl:535`, `LLVMBuildMalloc`)
and struct returns/params propagate that pointer as i64. So pushes work and
reads-back work. **No active corruption is observed in the 178-test suite.**

**Latent landmine:** Any future codegen change that hands a *non-heap*
i64 to `push` silently corrupts the list. Triggers we know of:
- An escape-analysis "optimization" that lowers a struct literal to `alloca`.
- A new sret/by-value calling-convention path that returns the struct in a
  register pair instead of returning the heap pointer.
- A scratch-buffer optimization that aliases two `s` values onto the same
  alloca slot.
- Manual codegen of new struct-construction nodes that forget the malloc.

**Blast radius (audit 2026-04-21):** 171 `List<StructT>` field declarations
across ~50 modules — the entire AST/HIR/MIR/types/checker/codegen pipeline
plus runtime (async, channel, security, ipc, thread, panic). Highest-risk
named sites:

| Container.field | File | Notes |
|---|---|---|
| `BpfFilter.insns` (`List<BpfInstruction>`) | runtime/security/bpf_filter.vl:61 | build-then-install across fns |
| `SeccompChecker.profiles` (`List<SandboxProfile>`) | runtime/security/seccomp.vl:89 | + `violations: List<SeccompViolation>` |
| `ProcessFfiManager.{worker_handles,buffers,descriptors}` | runtime/security/process_ffi.vl | spawn/dispatch cross-fn |
| `Parser.tokens`, `File.decls`, `HirFile.decls`, `MirBody.{params,locals,blocks}` | parser/ast/hir/mir | every compile depends on these |

**Why "heap copy" is the long-term fix:** `List<StructT>.push(s)` should
either (a) refuse non-heap operands at codegen, or (b) emit a defensive
`memcpy` into a fresh malloc and store the *new* pointer. Option (b) is
the long-term plan because it removes the structural assumption that all
struct values are heap-borne.

**Workaround until fix lands:**
- Always construct list elements via struct literals (which malloc).
- Never push a value whose source is `alloca` or sret-by-register.
- Prefer per-field accessor APIs over `for elem in list { elem.field }`
  (cf. H-S2-005 — same root cause family).

**Why it isn't fixed today:** The push call site (`codegen_method_call`)
has the receiver Vela type (`List<BpfInstruction>`), but extracting `T`
and emitting a `memcpy(malloc(sizeof(T)), s, sizeof(T))` requires:
1. Parsing `T` out of the receiver type string (helper missing).
2. A `sizeof(T)` resolver — `StructLayout.size_bytes` exists but is not
   wired to the push path.
3. A guard that the operand is non-null + actually a struct (not e.g.
   already an i64 primitive that happens to be in a `List<i64>`).

Full audit + codegen capability summary lives in the session-state file
`files/list-struct-fix-scope-report.md` (171-row table, push/read site
counts, cross-fn analysis, codegen-capability matrix).

**Status (2026-04-22): documented; remediation deferred.**

- Fix is a velac2 codegen change in `expr_calls.vl::codegen_method_call`
  (the `push` arm) and a small helper in `types/layout.vl` (sizeof by
  receiver-type string).
- Triggered when escape-analysis or new ABI work changes struct lowering.
- Until then, treat any new `List<StructT>` as latent and route element
  construction through struct literals only.

**Cross-ref:** H-S2-005 (same family for the read side, FIXED);
P-LIVE-050 (cross-module field access, FIXED Phase 5).

---

## H-S2-008 — Field-rooted `List<string>` indexing loses element type

**Status (2026-04-26): documented; workaround simple.**

When a `List<string>` value is read out of a struct field and immediately
indexed via `const x = list[i]`, the inferred type of `x` is lost — calls
like `x.len()` lower to `List.len` (the wrong method) instead of the
string `len`. At runtime this typically produces a small/zero result and
the caller mis-handles the value.

### Repro (minimal)

```vela
struct Bag { items: List<string> }

fn use_bag(b: &Bag) i64 {
    var i: i64 = 0
    var total: i64 = 0
    while i < b.items.len() {
        const x = b.items[i]        // <-- type info lost
        total = total + x.len()     //     lowers to List.len, not string len
        i = i + 1
    }
    total
}
```

### Confirmed by gpt-5.4 reviewer (2026-04-26)

> Minimal repro showed `const k = keys[i]` lowers `k.len()` to `List.len`;
> `const k: string = keys[i]` lowers to string `len`.

### Workaround — explicit type annotation on the binding

```vela
const x: string = b.items[i]        // OK
```

If you also need to pass the list to a helper, bind the list itself to a
typed local first to keep the element type intact across the boundary:

```vela
const items: List<string> = b.items
const x = items[0]                  // OK after typed-local rebind
```

### Where it bites

Every cross-module accessor returning `List<string>` where the caller
indexes a field-rooted result. Examples in the codebase:

- `bootstrap/stage2/src/stdlib/encoding/toml_parse.vl` — keys iteration
  in section/inline-table walk (added 2026-04-26).
- `bootstrap/stage2/src/stdlib/fs_io.vl::fs_list_contains` —
  field-rooted `r.entries[i] == name` works because the comparison RHS
  forces string typing; pure `.len()` on the binding would not.

### Why it happens (preliminary)

`infer_expr_value_kind` in `checker/expr.vl` likely propagates the
`List` type from the receiver but doesn't peel the generic argument
when the receiver is a field-load operand. The `.len()` method
resolution then picks `List.len` because the binding is opaque.

### Fix priority

Low — workaround is one extra annotation. Document each instance with
an inline comment `// H-S2-008` so it's grep-able when the compiler
fix lands.

**Cross-ref:** H-S2-005 (`List<T>.push` of stack values), H-S2-007
(read side of structured List elements), P-LIVE-050 (cross-module
struct field access — FIXED Phase 5, but related).

---

## H-S2-009 — Enum-typed fn parameters produce call-site/callee type mismatch (`ptr` vs `i64`) — ✅ FIXED

**Status (2026-08-09): FIXED by TD-OPT-01.** `-O2` over all 495 files in
`bootstrap/tests/velac2/` now yields **0 compiler crashes** (was 10) and **0
`unreachable` bodies** (was 2: `t429_http_method`, `t437_region_lookup`).
Regression guard: `bootstrap/tests/velac2/t999_enum_param_abi.vl`, wired into
`velac2_all` twice (`:t999_enum_param_abi` at the default level and
`:t999_enum_param_abi_opt` at `-O2` — only the `-O2` variant reproduces).

**Confirmed root cause.** Two functions disagreed about the LLVM type of a Vela
type name:

* `CodegenCtx.resolve_vela_to_llvm_type` (`codegen/codegen.vl:932`), which builds
  every function signature, returns `get_ty_size()` for an enum with no
  payload-carrying variant — `pre_register_payload_enum_types`
  (`codegen/codegen.vl:1272`) only registers an LLVM struct type for enums with
  at least one payload variant, so `lookup_enum_llvm_type("Perm") == 0`.
* `is_ptr_type` (`codegen/typed_abi.vl`) ended in "first byte is A-Z ⇒ struct ⇒
  ptr", so it said `ptr` for the same name. That predicate drove the parameter
  alloca (`decl.vl`) and the call-site argument (`i64_to_typed_arg`).

`is_ptr_type` was the wrong side: a no-payload enum is an integer tag, its ctor
is `define <int> @Enum.Variant() { ret <int> tag }`, and variant values are
materialised with `LLVMConstInt(codegen_target_ty_size(ctx), tag, 0)`.

**The fix (two layers).**

1. `ctx_is_ptr_type(ctx, name)` in `codegen/typed_abi.vl` — `is_ptr_type` plus a
   narrow override for names that `ctx_is_tag_only_enum` proves are registered
   enums with no payload variant. Adopted at `decl.vl` (param alloca),
   `stmt.vl:288/295/646` (var alloca, assign store), `expr.vl:250` (ident load)
   + `expr.vl:869` (address-of primitive set), `expr_strings.vl:946/980`
   (interpolation loads), `expr_calls.vl:459` (`ptr.offset` receiver).
   Deliberately narrow, so type parameters (`T`), `Self` and unregistered
   cross-module names keep their previous classification.
2. Signature-driven, heuristic-free reconciliation at both ABI boundaries: the
   parameter alloca now comes from `LLVMTypeOf(LLVMGetParam(fn_val, i))`, and
   every typed argument is coerced to
   `vela_fn_type_get_param_type(typed_fn_ty, i)` (`ctx_typed_arg_at` for the
   name-lowered args, `ctx_coerce_args` as a final gate covering closure
   captures, dyn fat pointers, receivers and params past the `digit_str(0-9)`
   limit).

**Do NOT "fix" this by making `resolve_vela_to_llvm_type` return `ptr` for all
uppercase names.** That changes the ABI of every no-payload enum (`TokenKind`,
`Type`, …) and contradicts the `ret i64` ctor; see P-LIVE-029 for why the enum
representation cannot be flipped unilaterally.

**Remaining, larger population of the same UB class (NOT H-S2-009).** A direct
scan of the 490 emitted default-level modules for `call` operands that disagree
with the callee's own `define`/`declare` finds **3136** remaining mismatches
(down from 3394). They come from lowering paths that do not go through the four
typed-argument sites in `expr_calls.vl` and are unchanged by this fix:

| callee | param | declared | passed | count |
|---|---|---|---|---|
| `str_eq` | 1 / 0 | `ptr` | `i64` | 497 / 287 |
| `List.push` | 0 / 1 | `i64` | `ptr` | 372 / 86 |
| `__vela_string_concat` | 0 / 1 | `ptr` | `i64` | 294 / 104 |
| `fs_path_join` | 0 / 1 | `i64` | `ptr` | 156 / 57 |
| `build_plan_add_unit` | 0,2,3 | `i64` | `ptr` | 56 each |
| `List.__index` | 0 | `i64` | `ptr` | 48 |

These do **not** crash the in-process `-O2` pipeline today and the whole suite
passes, but they are the same species of UB and should be closed by extending
the `ctx_coerce_args` gate to the string/collection/`vela_make_fn_type_i64`
fallback call paths. Note that for `List.*` the *declaration* looks like the
wrong side (all-i64 auto-declare against a `ptr`-taking runtime definition), so
that one needs the declaration fixed, not the call.

> ⚠️ **SUPERSEDED — retained for history only. DO NOT ACT ON THE TEXT BELOW.**
> The "Root cause (to confirm during the fix)" and "Workaround until fixed"
> paragraphs that follow are both **wrong/obsolete**: the root cause was
> confirmed to be the `is_ptr_type` / `resolve_vela_to_llvm_type` disagreement
> documented above, not a `decl.vl` ⇄ `expr_calls.vl` split, and the workaround
> ("do not use `-O`") no longer applies — H-S2-009 is FIXED.

**Original write-up follows.**

**Symptom.** For a function whose parameter is an enum type, velac2 emits
the *definition* with an `i64` parameter but the *call site* with a `ptr`
argument (or vice versa):

```llvm
define internal ptr @method_name(i64 %0)              ; definition
...
%a.ptr = inttoptr i64 %call to ptr
%call1 = call ptr @method_name(ptr %a.ptr)            ; call site
```

Same shape for a no-payload variant used as an argument:

```llvm
define internal i64 @g(i64 %0)
%call = call i64 @g(ptr null)                          ; Perm.Read -> ptr null
```

**Why it is invisible today.** On AArch64/x86-64 both `i64` and `ptr` are
passed in the same register, so `-O0` code works. Round-tripping through
`.ll` also hides it: the textual parser rebuilds the call site's own
`FunctionType` from the printed operand types, so `opt -passes=verify`
and standalone `opt -O2` on the emitted `.ll` both pass. The mismatch only
exists in the *in-memory* module, which is exactly what the newly wired
in-process optimiser sees.

**What it breaks at `-O1`+.**

1. **Compiler SIGSEGV.** 10 of 495 files in `bootstrap/tests/velac2/`
   crash velac2 at `-O2` (t309, t311, t312, t432, t434, t459, t491,
   t494, t505, t506). Verified: exactly those 10, no more, no fewer.

   > **Crash signature — corrected 2026-08-08.** An earlier revision of
   > this entry reported the stack as
   > `ConstantFoldCastOperand <- SCCPInstVisitor::visitCastInst <-
   > IPSCCPPass::run`. Re-measured, the observed stack is
   > `llvm::APFloat::Storage::~Storage <- llvm::LLVMContextImpl::~LLVMContextImpl
   > <- LLVMContextDispose <- CodegenCtx.dispose` — i.e. it fires at
   > **teardown, after a correct `.ll` has already been written**. That
   > points at heap corruption in the context's constant tables rather
   > than a constant-fold of mismatched cast types. The trigger
   > (enum-by-value, `-O1`+) is confirmed either way; the mechanism
   > above should not be relied on.
2. **Runtime trap (miscompile).** Calling a function through an
   incompatible function type is UB in LLVM, so the optimiser is entitled
   to replace the call's continuation with `unreachable`. t429 and t437
   compile clean at `-O2` and then execute `brk #0x1` (exit 133):
   `__vela_user_main` collapses to `call @parse_method(...)` +
   `unreachable`.

**A module-verifier gate does NOT mitigate this.** `OptPipeline.verify_only`
exists and the obvious idea is to run it before the pass pipeline and reject
with a clean diagnostic instead of crashing. Measured: it does not work, in
both directions.

* `opt -passes=verify` returns **rc=0** on both the reproducer and on
  `t429_http_method`. Under opaque pointers a direct call whose
  `FunctionType` disagrees with the callee is *legal IR* — UB at execution,
  not a verifier error. So the gate would not catch H-S2-009 at all.
* Conversely, once the missing `"Debug Info Version"` module flag
  (H-S2-010) is added, the verifier **rejects nearly every velac2 module**
  with `!dbg attachment points at wrong subprogram for function`. The gate
  would then reject almost everything.

This also explains why out-of-process `opt` succeeds where the in-process
pipeline fails: `opt` runs `UpgradeDebugInfo` at parse time, sees version 0,
and strips all DI. The in-process path has no such step. Corollary: the
existing bazel `optimize = True` path (`llvm-link` + `opt -O2` on textual
`.ll`) is **not** equivalent to in-process `-O2` and is not affected by this.

**Minimal reproducer** (crashes `velac2 -O2`, fine at default/`-O0`):

```vela
enum Perm {
    Read
    Write
}

fn g(p: Perm) i64 {
    match p {
        Perm.Read => { return 1 }
        Perm.Write => { return 2 }
    }
    return 0
}

fn main() i32 {
    if g(Perm.Read) != 1 { return 1 }
    return 0
}
```

**Root cause (to confirm during the fix).** The enum ABI is decided
independently on the two sides: the parameter lowering in
`codegen/decl.vl` picks `i64` for an enum-typed parameter, while the
argument lowering in `codegen/expr_calls.vl` produces the enum value as a
`ptr` (no-payload variants are materialised as `ptr null` / `inttoptr`
of the tag). They must agree on a single representation.

**Workaround until fixed.** Do not use `-O1`/`-O2`/`-O3`/`-Os`/`-Oz` on
sources that pass an enum by value to a function. The default (no `-O`)
path is unaffected.

**Cross-ref:** P-LIVE-029 (enum representation dual-path), H-S2-003.

## H-S2-010 — velac2 never emits the `"Debug Info Version"` module flag

**Status (2026-08-08): documented. NOT worked around — see the correction
at the end of this entry.**

`CodegenCtx.new` builds a `DICompileUnit`/`DIFile` and attaches `!dbg` to
every instruction, but never adds
`!llvm.module.flags = !{!{i32 2, !"Debug Info Version", i32 3}}`.

Consequences:

* Every out-of-process consumer prints
  `warning: ignoring debug info with an invalid version (0)` and
  **discards all DWARF**. `llvm-objdump --section-headers` on any velac2
  object shows no `__DWARF` sections. velac2's debug info has therefore
  never reached a binary.
* In-process there is no such upgrade/strip step, so the malformed
  metadata reaches the backend. `velac2 --emit obj bootstrap/tests/velac2/
  t433_ring_buffer.vl` SIGSEGVs in
  `DwarfDebug::finalizeModuleInfo` <- `AsmPrinter::doFinalization`
  <- `LLVMTargetMachineEmitToFile`, after writing a truncated file.
  **This is pre-existing and reproduces at HEAD** (before the `-O` work).

### Correction (measured, same day)

An earlier revision of this entry claimed `optimize_module` had to call
`LLVMStripModuleDebugInfo` to keep `-O2 --emit obj` working, and that the
malformed DI was what crashed the pass pipeline. **Both claims were tested
and are false.** Building velac2 with and without the strip and running
both `--emit llvm-ir` and `--emit obj` over the affected files gives
byte-identical crash/success sets:

| file | `--emit llvm-ir` -O2 | `--emit obj` default | `--emit obj` -O2 |
|---|---|---|---|
| `t309_match` | SIGSEGV | — | — |
| `t432_expr_eval` | SIGSEGV | — | — |
| `t434_bit_flags` | SIGSEGV | — | — |
| `t429_http_method` | ok | — | — |
| `t433_ring_buffer` | ok | **SIGSEGV** | ok |
| `bench_async` | ok | **SIGSEGV** | ok |

with and without the strip, identically. The strip was therefore removed:
it discarded debug info for no measurable benefit.

Two real facts survive:

1. The `--emit obj` default-path SIGSEGV in `DwarfDebug::finalizeModuleInfo`
   is genuine and pre-existing, and affects `t433_ring_buffer` and
   `bench_async` among others.
2. **`-O2` makes that crash go away** — the `default<O2>` pipeline
   normalises or drops the offending metadata on its own. That is a useful
   diagnostic signal, not a fix.

The `-O` crashes are caused by **H-S2-009** (enum parameter ptr/i64
mismatch), which is independent of debug info. The real fix for H-S2-010
remains: emit the module flag, then fix whatever DI bugs that surfaces.

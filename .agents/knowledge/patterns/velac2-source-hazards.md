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

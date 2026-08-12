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

**Status:** ✅ Pre-commit guard landed in commit 9f12f0b; **scope corrected and
a bridge twin added 2026-08-10 (TD-OPT-05f).** Two bazel tests extract the
duplicate-name list at build time and fail when any new dupe appears outside a
pre-existing allowlist:

| target | source set | allowlist |
|---|---|---|
| `//bootstrap/stage2:pub_fn_no_new_dupes_test` | `_COMPILER_LL_SRCS` (316 files, the velac2 unit) | 7 |
| `//bootstrap/stage2:pub_fn_no_new_dupes_bridge_test` | `_BRIDGE_SRCS` (286 files, the velac1 bootstrap unit) | 7, the same 7 |

New `pub fn` additions that collide with another file in **either** unit are
caught immediately — no runtime symptom required. A `bridge/` file colliding
with a compiled `src/` file was unguarded until the second target existed.

**The first target used to glob the union of `src/**` and was therefore
permanently RED on 16 false positives** (12 `tui_backend_*` from two files that
are *both* excluded from the compilation unit, 4 `json_*` from tier1/2/3 of
which exactly one is compiled), with a 19-name allowlist of which 12 were
tier artefacts. A collision question is only well posed against one link: give
these guards the exact `vela_library` source list, never a union. See
**P-LIVE-069**.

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

**Pre-commit check:** run the two bazel targets — they hold the source lists.

```bash
bazel test //bootstrap/stage2:pub_fn_no_new_dupes_test \
           //bootstrap/stage2:pub_fn_no_new_dupes_bridge_test --nocache_test_results
```

The ad-hoc form below is the **union** of `src/`, which is not any compilation
unit. Be precise about which way it is wrong (P-LIVE-069):

- **For the velac2 unit** it is a strict **superset** of `_COMPILER_LL_SRCS`
  (338 files vs 316), so it has **no false negatives** there and is a sound
  *screen* — anything it does not report cannot collide in `compiler_ll`. What
  it has is false *positives*: it reports the 12 `tui_backend_*` and 4
  tier-`json_*` names as dupes when none of them can ever collide.
- **For the bridge unit it is unsound in the false-negative direction too.** It
  cannot see `bridge/**` at all, so it is not a superset of `_BRIDGE_SRCS` and
  will silently miss a bridge/-vs-src/ or bridge/-vs-bridge/ collision entirely.

So: usable to see which *files* define a name, and as a never-miss screen for
`compiler_ll` only. Never a pass/fail signal, and never any signal at all about
the bridge.

```bash
grep -rh "^pub fn " bootstrap/stage2/src --include="*.vl" \
  | awk '{print $3}' | cut -d'(' -f1 | sort | uniq -d
```

**Workaround:** Prefix new `pub fn` names with a module-scoped tag (e.g.
`ast_async_*`, `codegen_expr_*`). Discovered during async-codegen iter-2
when splitting `async_synth.vl` into sibling files leaked names
colliding with `mir/mir.vl` and `hir/lower_async.vl`.

**Known pre-existing dupes (P-LIVE-010 family) — exactly seven, identical in
both compilation units:** `align_up`, `capability_name`, `const_int`,
`format_mode_name`, `is_power_of_two`, `phase_name`, `profile_for_target`.
(This line used to read "`json_*` ... plus ~14 others", matching the 19-name
union-derived allowlist. The `json_*` names were never real: only one JSON tier
is ever compiled.)

**The allowlist is not to be silently extended — but the code is not to be left
alone either.** These seven are real collisions inside one link, and an audit
against emitted IR found **six of the seven are live or latent bugs — 3
live-or-live-conditional, 3 latent — and only `is_power_of_two` is benign.**
The three sharpest: `capability_name` (two different lookup tables, 3 live call
sites from *both* definers, so at least one necessarily resolves wrong whichever
`define` wins the link), `phase_name` (`BootPhase` vs `StateMachinePhase`, 1
live call site — wrong *iff* the other definition wins) and `const_int` (an
**arity mismatch** on one symbol — `define i64 @const_int(i64, i64, i64)` and
`define i64 @const_int(i64, i64)`, latent only because it has 0 call sites).
`align_up` is ABI-compatible but has two *different* bodies behind one symbol
and 10 live call sites. Tracked as **TD-DUP-01**
in `docs/stage2/TECH_DEBT.md`; the fix is the usual module prefix, and it is a
source change with its own review, not something to fold into a guard edit.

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

**See also H-S2-011**, the *same-file* half of this rule: a field read on a
value produced by a function defined later in the same file is resolved by a
name-and-fewest-fields heuristic over the struct registry, and silently reads
another struct's field or the receiver pointer itself. H-S2-003 covers reads
across module boundaries; H-S2-011 covers reads within one file that velac1
cannot type. The mitigation is identical, and it is why "when in doubt, use the
accessor" is the only advice that never depends on a heuristic.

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
- Multi-line `"""..."""` interpolation: the lexer emits `MultiLineStringLit`
  for the unprefixed form (`lexer.vl:423`) and `MultiLineRawStringLit` for
  `r"""` (`lexer.vl:461`) — an earlier draft said "always
  `MultiLineRawStringLit`", which is wrong. Neither is interpolated, so
  interpolation is single-line-only either way.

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

## H-S2-011 — a field read on a value produced by a fn defined later in the file is silently miscompiled by the bridge

> Read with **H-S2-003** (P-LIVE-050 field-access discipline) above. H-S2-003 is
> the cross-module half of the same rule; this is the same-file half.

**Status (2026-08-10): ✅ FIXED at all four known live sites
(`src/manifest_meta.vl`, `src/mir/analysis.vl`, `src/mir/escape.vl`,
`src/stdlib/fs_io.vl`). The bridge fallback that causes it is unchanged and is
now tracked as TD-FIELD-01, with a ratcheting guard
(`//bootstrap/stage2:t931_field_getter_compiler_ll`) holding the count at 0.**

Found by the TD-STRUCT-01 hard error, which fired on
`//bootstrap/tests:t912_vlmeta_consume_method` with

```
codegen: struct 'Holder' has no registered field 'value' -- ... (TD-STRUCT-01)
```

even though the `.vlmeta` sidecar was correct
(`struct<TAB>Holder<TAB>value:i64`) and the loader reported
`loaded vlmeta: fn=1 struct=1`.

### Mechanism

`bridge/codegen/expr_compound.vl` `codegen_field` (~:262-297) cannot type the
receiver of `recv.field` when `recv` came from a call whose return type is not
yet known. Instead of failing, it guesses by **name**:

1. scan `ctx.struct_field_names` **backwards** for any struct having a field of
   that name whose `<T>.__field_get_<field>` already exists in the module
   (resolved with `LLVMGetNamedFunction`);
2. among those, prefer the struct with the **fewest fields**
   (`fc < best_fcount` — a strict `<`, so a tie keeps the one found first in the
   backwards scan, i.e. the **last-registered** one);
3. if no struct supplies the name at all, `return obj` — hand back the receiver
   pointer as if it were the field value.

`src/codegen/expr_compound.vl` handles the same code correctly (direct GEP), so
this class of bug **self-heals at `velac2_self`** and is only visible in the
velac1-built `compiler_ll` IR — i.e. in the production `velac2`. That is exactly
what makes it hard to see.

**Two distinct failure modes follow, and the dominant one is (1):**

**Mode 1 — a different struct's getter is used.** It GEPs *its own* field index
into *its own* LLVM struct type. The read silently returns a different field, or
runs off the end of the allocation when the impostor is the larger type.

```vela
fn strlen(s: string) u64
struct Other { tag: u64  name: string }        // declared ABOVE the use
fn use_it() u64 {
    const p = mk("hello")
    const n = p.name                            // FP.name is index 0 ...
    return strlen(n)
}
pub fn mk(s: string) FP { return FP{ name: s, type_str: "x" } }
struct FP { name: string  type_str: string }    // declared BELOW the use
```

```llvm
%call = call i64 @mk(...)
%fget = call i64 @Other.__field_get_name(i64 %call)   ; GEPs index 1, not 0
%call1 = call i64 @strlen(i64 %fget)                  ; reads FP.type_str
```

**Mode 2 — `return obj`.** No struct supplies the field name, so the receiver
pointer itself is returned. Drop `struct Other` from the repro above and it
becomes:

```llvm
%call  = call i64 @mk(...)
%call1 = call i64 @strlen(i64 %call)   ; p.name == p
```

### Trigger condition

The *function* producing the value must be **defined later in the file** than
the use, so its return type is not in the registry at the use site.

`private` is **not** required, despite what an earlier version of this entry
said: making `mk` a `pub fn` while leaving it below the use reproduces both
modes byte-for-byte (verified with `velac2_bootstrap` on the repro above).
Only file position matters.

Which mode you get depends on the *struct* declaration position, and for a
subtle reason. `codegen_file` Pass 1g (the `// Pass 1g:` block in
`codegen_helpers.vl`; this said `:127-135`, which is four lines into Pass 2 —
it is `:122-131` today, which is why the comment and not the range is cited) calls
`pre_register_struct_fields` over every `Decl.Struct` before Pass 2, so the
field *registry* is complete regardless of position — but the
`T.__field_get_f` **accessor functions** are emitted by `codegen_struct_decl`
in Pass 2, in file order. So:

* struct declared **above** the use → its own getter exists → the fewest-fields
  scan usually picks it and the code is correct;
* struct declared **below** the use → only *other* structs' getters exist →
  mode 1 if any of them has a field of that name, mode 2 if none does.

That is why moving the struct declaration up is a sufficient fix — but note it
works by *winning a heuristic*, not by resolving the type. Moving the *function*
above the use is the stronger fix (it yields a direct GEP), and an explicit
`T.__field_get_f(&r)` call is stronger still.

### Sites found

Detected by SSA-tracking `compiler_ll`'s IR: for `%r = call @f(..)` followed by
`@S.__field_get_k(%r)`, flag any `S` that is not `f`'s source-declared return
struct (`scripts/check_field_getter.py`).

That found **nine mode-1 sites**: 4 in `manifest_meta.vl`, 2 in
`mir/analysis.vl`, 3 in `stdlib/fs_io.vl`. Of those, the 2 in `mir/analysis.vl`
were a live miscompile and the other 7 were benign index coincidences. **Nine is
the number to quote** — `check_field_getter.py`, `field_getter_test.bzl` and the
`t931_field_getter_compiler_ll` comment in `bootstrap/stage2/BUILD.bazel` all say
nine. An earlier draft said "7", counting only the benign ones; that reads as
"mode 1 is cosmetic", which the `analysis.vl` pair disproves. Triage every
finding as a real bug until the two field indices are shown to be equal.

The guard does not see mode 2, so it missed the 5 sites in `mir/escape.vl` and
the original catastrophic `manifest_meta.vl` breakage — both found by reading
the IR by hand. All are fixed; the guard now reports 0.

**Guard coverage is ~2%, not a general invariant.** Measured over `compiler_ll`:
5,471 `__field_get_` call sites exist, 979 have a receiver from a tracked
`%r = call`, and 111 (2.0%) are actually compared. 868 are dropped because the
callee is a mangled `Type.method` whose declared return type the scanner cannot
resolve, and the remaining ~4,500 have a receiver that is a load, a parameter or
a phi rather than a call result. Keying `rets` on `Type.method` as well as the
bare name is what lifted this from 60 sites (1.1%) to 111 with **0** additional
findings. The run prints the breakdown; do not cite the much larger
`modules scanned: 316` as coverage.

**`src/manifest_meta.vl` — mode 2, catastrophic (fixed).** `struct FieldPair`
and `struct VariantPair` were declared at the *bottom* of the file, below
`load_struct_record` / `load_enum_record`. Every `pair.name`, `pair.type_str`,
`pair.tag`, `pair.payload` lowered to the struct *pointer*:

```llvm
; before
%call26 = call i64 @parse_field_pair(i64 %idx25)
%call27 = call i64 @strlen(i64 %call26)                     ; strlen(struct ptr)
%call64 = call i64 @CodegenCtx.register_struct_field(..., i64 %call26, ...)
; after
%call68 = call i64 @CodegenCtx.register_struct_field(..., i64 %fget65, ...)
```

So the entire `--dep-meta` struct **and** enum loader registered pointer bits as
field/variant names. `register_struct_count` was correct (it uses `fields[1]`
directly), so consumers got the right *field count* with garbage *field names* —
the worst combination. `strlen(pair.name) > 0` passed only because it was
reading the pointer's own bytes as a C string. Broken since Phase 5b and
invisible: `t912`/`t916` only grep the IR for a call-signature substring, which
comes from the `fn` records, not the `struct`/`enum` records.

Moving both declarations above their use fixed mode 2, but left **mode 1** on
`.name`: `FieldPair` also has a `name` field and has fewer fields, so it won the
fewest-fields scan and `parse_variant_pair(..).name` compiled to
`FieldPair.__field_get_name`. Benign only because `name` is index 0 in both.
Now read through an explicit `VariantPair.__field_get_name(&pair)`.

**`src/mir/analysis.vl` — mode 1, a live heap over-read (fixed).**
`struct GenKill` was declared at :135, below its use at :73-75:

```vela
const gk = block_gen_kill(&blk, num_locals)   // fn defined at :140
gen.push(gk.gen)
kill.push(gk.kill)
```

```llvm
; before
%call18 = call i64 @block_gen_kill(i64 %idx, i64 %call)
%fget20 = call i64 @LivenessInfo.__field_get_gen(i64 %call18)   ; index 2 of {i64 x6}
%fget23 = call i64 @LivenessInfo.__field_get_kill(i64 %call18)  ; index 3 of {i64 x6}
; after
%fget20 = call i64 @GenKill.__field_get_gen(i64 %call18)        ; index 0 of {i64,i64}
%fget23 = call i64 @GenKill.__field_get_kill(i64 %call18)       ; index 1 of {i64,i64}
```

`gk` is a two-word `GenKill`, so `compute_liveness` was reading bytes **16..32
of a 16-byte allocation**. The gen/kill sets were garbage for *every* basic
block, and they feed dead-code elimination via `mir/dce.vl`.

**`src/mir/escape.vl` — mode 2, escape analysis was a no-op (fixed).**
`struct StmtResult` (:231) and `struct PropResult` (:579) sat below their uses
at :195, :209 and :341, :381, :492. No other struct in the module has a field
named `esc_changed` / `changed`, so codegen fell all the way through to
`return obj`:

```llvm
; before
%call90 = call i64 @process_stmt(...)
%cond91 = trunc i64 %call90 to i1        ; r.esc_changed == low bit of a malloc ptr
...
store i64 %call90, ptr %escape_of        ; escape_of = the pointer, not the list
; after
%fget91 = call i64 @StmtResult.__field_get_esc_changed(i64 %call90)
%cond92 = trunc i64 %fget91 to i1
```

`malloc` is at least 16-byte aligned, so `trunc <ptr> to i1` is **constantly
false** and the escape fixed-point loop never propagated anything — escape
analysis silently returned its initial state. Note this mode is *invisible* to
the IR guard, because a receiver pointer and a field value are both `i64`.

**`src/stdlib/fs_io.vl` — mode 1, benign by coincidence (fixed anyway).**
`const r = fs_io_walk_into(...)` at :619 with the fn at :636 resolved `.ok`,
`.error_code`, `.error_path` through `FsPathResult.__field_get_*` applied to an
`FsWriteResult`. Correct only because `FsWriteResult{ok,bytes,error_code,
error_path}` and `FsPathResult{ok,path,error_code,error_path}` both have four
fields with `ok`/`error_code`/`error_path` at 0/2/3. `FsPathResult` won the
4-vs-4 tie purely by being declared later (:93 vs :70), which is what the
backwards scan plus strict `<` selects. Any field added or reordered in either
struct would have silently broken `fs_walk`. Now read through explicit
`FsWriteResult.__field_get_*(&r)`.

### Rule

In any file velac1 compiles, when a value comes from a call:

* declare the struct **above** its first use, and
* prefer defining the producing function above its use, or read the field with
  an explicit `T.__field_get_f(&r)`.

An explicit getter is the only form that does not depend on a heuristic. The
`P-LIVE-050` comment style already in `mir/analysis.vl` is the house precedent.

### Which fix to use, and why the four sites were fixed differently

A declaration move is cheaper to read but it works by *winning a heuristic*; an
explicit getter does not depend on one. The rule actually applied here, and the
one to follow:

**Move the declaration when the field names are unique in the file.** Then no
other struct can enter the fewest-fields scan at all, so winning it is not luck.
That is why `mir/analysis.vl` (`gen`/`kill` — no other struct in the file has
either) and `mir/escape.vl` (`esc_changed`/`pts_changed`/`changed`) were fixed by
moving `struct GenKill`, `StmtResult` and `PropResult` above their uses.

**Use an explicit getter when a move cannot help.** A move only guarantees that
*your* struct's accessor has been emitted; it does not stop a *smaller* struct
that also has the field from winning. In `manifest_meta.vl`, `FieldPair` (2
fields) shadows `VariantPair` (2 fields, `name` in both) whichever order they
are declared in, so `parse_variant_pair(..).name` is read through an explicit
`VariantPair.__field_get_name(&pair)`. In `stdlib/fs_io.vl`, `FsWriteResult`
(:70) was *already above* its use at :619 and still lost the 4-vs-4 tie to
`FsPathResult` (:93), because the scan runs backwards and the comparison is a
strict `<`; that one is now an explicit `FsWriteResult.__field_get_*(&r)` too.

**Corollary — a move is not a permanent fix.** Adding *any* new struct to one of
these files with a field of the same name and fewer fields silently takes the
scan back over, with the declarations exactly where they are. The
"MUST stay above" comments in `mir/analysis.vl` and `mir/escape.vl` say so
explicitly. If you need such a struct, rename the field or switch the read to an
explicit getter.

### Remaining risk — TD-FIELD-01

The bridge fallback is unchanged: it still resolves field reads by name and
still ends in `return obj`, with no diagnostic in either case. It is now tracked
as **TD-FIELD-01** in `docs/stage2/TECH_DEBT.md`, guarded by
`//bootstrap/stage2:t931_field_getter_compiler_ll` at threshold 0.

Guard coverage is partial by construction:

* mode 1 is caught (the wrong `S` is named in the IR) — but only on the ~2% of
  getter sites the scanner can attribute to a call with a known return type;
* **mode 2 is not *reliably* detectable** — `return obj` produces no getter call
  to inspect, and a receiver pointer and a field value are both `i64`. It is not
  *undetectable*, though: `trunc i64 %<result of a struct-returning call> to i1`
  is exactly the pattern that found the dead escape fixed point in
  `mir/escape.vl` by hand, and it is sound because a `malloc` result is at least
  16-byte aligned so the trunc is constantly false. Bool fields are the
  highest-value half of mode 2. Recording that subset in the scanner is a filed
  follow-up under TD-FIELD-01.

Filed follow-ups under **TD-FIELD-01**:

1. the `trunc <struct-returning call result> to i1` mode-2 subset above;
2. porting the P-LIVE-050 hard error into `bridge/codegen/expr_compound.vl`,
   which needs a survey first: src files may be relying on the fallback, and the
   bridge is what builds the compiler;
3. lifting guard coverage above 2% — the receiver-not-from-a-call majority needs
   real def-use tracking through loads and phis, not a per-function `%r = call`
   map.

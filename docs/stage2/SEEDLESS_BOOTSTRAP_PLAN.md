# Seedless Bootstrap — Design Plan

> **Goal:** Eliminate the frozen seed dependency. Build velac2 directly from
> velac1 without a pre-compiled seed, removing the chicken-and-egg problem
> that blocks P0.2 (bootstrap refresh).
>
> **Status:** Phase A-D COMPLETE. velac2 builds from velac2_bootstrap (no frozen seed).
> **t815 fix DONE** (2026-07-09): switched all 99 velac2_frozen test compilers
> to velac2. The frozen seed was stale (link errors). Fixed ~10+ tests.
> 2 tests still fail at runtime (t817/t818) on the bridge escape-sequence gap
> (Challenge 8).
> **Phase E.1 COMPLETE** (2026-07-09): `velac2_self` builds via the seedless
> chain, unblocked by the bridge `Expr.InterpStr` codegen fix (Challenge 6).
> **Phase E.2 COMPLETE** (2026-07-09): the lexer.vl cascade crash is FIXED.
> Root cause: the for-iter bound struct elements in an alloca and `&element`
> returned the slot address (holding the ptr) instead of the ptr -- crashing
> velac2_self's `lower_struct_decl` (`for m in d.methods { lower_fn_decl(&m) }`)
> and mis-compiling user `for t in list { f(&t) }`. Fix: the for-iter now binds
> the element SSA-direct (is_alloca=false, no alloca/store), so `&element` =
> the element ptr (lookup_sym) and `item` uses = the ptr (codegen_ident, no
> load) -- equivalent for normal uses, correct for `&item`. List.__index always
> returns a ptr, so this works for all element kinds (struct/enum/primitive).
> **Fixedpoint verified**: velac2 == velac2_self (byte-identical IR) for lexer,
> parser, expr, lower; fixedpoint_lexer/token/main tests pass; bootstrap_chain
> passes all 6 compilers. (t661_async_countdown was a pre-existing crash,
> unrelated.) t857_for_iter_ref regression test added.
> **Phase E.3 DONE** (2026-07-09): full test suite. 458/525 pass initially;
> the Challenge 8 escape fix fixed 5 more (t817/t818/t520/t535/t764), so
> **463/525 pass**. 48 pre-existing failures remain, **ALL pre-existing**
> (0 regressions from this session's fixes). Causes (investigated):
> - **mod/build/cache/rbe/vendor/net** (29, t752-t784+t826): infrastructure-
>   dependent (RBE, registry, HTTP, mod-build, vendoring need network/services
>   or external tools; t752 toml_parse fails on "missing string key name").
> - **async** (6, t509/t640/t660-t662/t668/t669): velac2 SEGFAULTS compiling
>   async files (t660 FTB) — the bridge mis-compiles velac2's async codegen
>   (same class as the InterpStr/escape gaps). Most impactful fixable cause.
>   **Update (2026-07-09)**: the segfault was `has_json_annotation` crashing
>   on null annotations (async-rewrite-created frame structs have
>   annotations=null). Fixed with a null guard (commit e4580da) -- t640_await_parse
>   now PASSES. The remaining 5 (t509/t660/t661/t662/t668/t669) produce
>   **wrong runtime output** (not segfault) -- e.g. t661 missing "poll 3:
>   ready=7". The async executor (src/runtime/async/executor*.vl, in stage2_lib,
>   bridge-compiled) produces incorrect polling results. Same class as the
>   InterpStr/escape/for-iter bridge gaps but more complex (state machines,
>   polling logic). Needs a focused investigation of the executor's codegen.
> - **json** (2): t507 FTB — velac2 parser `{"{"` parse bug ("unterminated
>   interpolation", P-LIVE-036 class in velac2); t732 — f64_serialize (JSON
>   f64 issue, not escape-related).
> - **runtime-header** (4, t920_runtime_header_*): runtime header meta out of
>   sync (function counts/names differ from actual runtime).
> - **misc** (7): t201 — interpolation garbage (pointer values instead of
>   numbers, an interp_to_string issue); t391/t392 — debug-info/EXPECT
>   mismatch; t228/t521/t623 — various runtime/IO issues.
> **Challenge 8 FIXED** (2026-07-09): bridge escape-sequence processing.
> t817_json_emit + t818_json_roundtrip now PASS (were failing -- the stdlib
> JSON pretty-print code compiled by the bridge had literal `\n`). Ported
> `process_escape_sequences` to the bridge's `emit_raw_string` (bridge/codegen/
> expr_strings.vl), using u64 (not &u8) for the buffer (velac1 can't handle
> &u8 pointer arithmetic) and `strlen(processed)` for the length (NOT a
> module global -- velac1 mis-handles module globals, reading a stale/wrong
> value; the real codegen uses a `g_escape_out_len` global but is compiled by
> the BRIDGE, not velac1). 14/15 regression sample pass (t732 pre-existing
> f64_serialize, unrelated); fixedpoint holds.

## Problem

The frozen seed (`bootstrap/stage2/seed/*.ll`) is a shortcut that bypasses
velac1's compilation of the stage2 source. It creates:

1. **Staleness**: Source changes (new functions, renamed symbols) make the
   seed stale. The seed must be refreshed manually.
2. **Chicken-and-egg**: Refreshing the seed requires velac2_self (to produce
   self-compiled IR). But velac2_self requires velac2, which requires
   velac2_frozen, which requires the seed.
3. **Fragility**: `bazel clean` destroys the cached velac2_frozen binary,
   exposing the stale seed and breaking the build entirely.
4. **Maintenance burden**: 11 bridge/ override files (~4,013 LOC) exist to
   work around velac1 codegen limitations. The seed avoids them in the
   default path but they're still needed for the full bootstrap chain.

## Current Bootstrap Chain

```
velac0 (Go) → velac1 (stage1) → velac1_self (self-hosted stage1)
                                        ↓
                               velac2_bootstrap (bridge codegen + src)
                                        ↓
                               velac2_frozen (from frozen seed)  ← SHORTCUT
                                        ↓
                                    velac2 (production)
                                        ↓
                               velac2_self (self-hosted, proof only)
```

The **shortcut** is velac2_frozen: instead of velac1 compiling the stage2
source (slow, has bridge limitations), the seed provides pre-compiled IR.

## Proposed Seedless Bootstrap

```
velac0 (Go) → velac1 (stage1) → velac1_self (self-hosted)
                                        ↓
                               velac2_bootstrap (bridge codegen + src)
                                        ↓
                                    velac2 (production)
                                        ↓
                               velac2_self (self-hosted)
```

**No frozen seed.** velac2_bootstrap (built by velac1) compiles the full stage2
source to produce velac2. The build is slower (velac1 compiles ~317 files)
but has no chicken-and-egg problem.

## Challenges

### 1. velac1 parser limitations (P-LIVE issues)

velac1's parser (from stage1 source) can't handle:
- `when feature(...)` blocks (P0.1 feature — json_config.vl)
- Em-dashes `—` in comments (P-LIVE-008)
- Multi-line function signatures with first param on next line (P-LIVE-002)
- Multi-line function calls with first arg on next line (P-LIVE-002)

**Fix**: Source-level fixes (replace em-dashes, reformat signatures/calls).
For `when feature`: either fix velac1's parser (stage1 source) or exclude
json_config.vl from velac2_bootstrap and provide a stub.

### 2. Bridge codegen segfault on lexer.vl/parser.vl

The bridge codegen (simplified codegen in bridge/) segfaults during IR
generation for lexer.vl and parser.vl.

**Investigation findings:**
- Segfault is in `_platform_strlen` (strlen on null pointer, address 0x0)
- Occurs during IR generation phase (after MIR analysis, before any IR output)
- Zero bytes of IR output produced before crash
- Simple files (fn main, json_config) compile fine
- The crash is likely in the codegen setup (module init, struct registration,
  enum registration) where a string variable is null

**Next steps:**
- Get deeper backtrace (stack may be corrupted — try `register read lr`)
- Try binary search: compile minimal files with struct/enum/match to isolate
- Check bridge/codegen/decl_types.vl (struct/enum registration) for null strings
- Compare bridge/codegen/expr_match.vl null guard vs src version (7 vs 10 matches)

### 3. linkonce_odr weak symbol issue

velac1 generates `define linkonce_odr` for `pub fn`. The macOS linker
discards `linkonce_odr` (weak) symbols, causing undefined symbol errors.

**Fix**: Change `linkonce_odr` to `weak` in the vela_library rule output,
or use `llvm-link` to merge .ll files before compilation.

### 4. `__` prefix stripping

velac1 strips `__` from function definitions (e.g., `__json_pool_acquire`
→ `@json_pool_acquire`) but preserves `__` in calls. The names don't match.

**Fix**: Add alias stubs for `__`-prefixed functions, or fix velac1's
codegen to preserve `__` in definitions.

### 5. Method call interception on parameters

The bridge codegen intercepts `Map.has()` on local variables but not on
function parameters. This generates `@features.has(key)` (broken) instead
of `@Map.has(features, key)` (correct).

**Fix**: Copy parameters to local variables at function entry (already
implemented in parser.vl for P0.1).

### 6. Bridge missing `Expr.InterpStr` codegen (Phase E.1 blocker) — ✅ FIXED

The bridge codegen's `codegen_expr` match (bridge/codegen/expr.vl) had no
case for `Expr.InterpStr`. The parser produces `InterpStrExpr` for `"{...}"`
strings (the modern H-S2-004 path), so every interpolated string in velac2's
own source fell through to the match default and returned `i64 0` (null).
The bridge's `codegen_string_lit` interpolation branch was dead code (parser
uses `InterpStr`, not `StringLit`-with-`{`).

**Symptom**: velac2 (built by the bridge) segfaulted compiling lexer.vl at
`codegen_int_lit` → `parse_int_value` → `strlen(NULL)`. Root cause: velac2's
`scan_char_literal` builds the IntLit lexeme via `const val_str = "{val}"`
(lexer.vl:561); the null from the bridge's InterpStr default propagated to
the token lexeme → `IntLitExpr.value` was null → codegen crashed. 764
interpolation sites across 73 src files were affected.

**Fix** (2026-07-09): added `Expr.InterpStr` case to bridge `codegen_expr`
delegating to a new `codegen_interpolated_string_expr` in
bridge/codegen/expr_strings.vl, mirroring the real codegen's handler but on
the bridge's i64 ABI (uses the existing `interp_concat`/`interp_to_string`/
`emit_raw_string` + `expr_is_string` for type inference). Embedded `Call`
exprs (e.g. `"{pos.format()}"`) are placeholdered to empty — the bridge's
`codegen_call` can't mangle chained receiver methods (auto-declares bare
`@format` → undefined symbol); only 3 such sites exist, all in
diagnostic/reporting paths, never on the compile hot path. The old
text-based `interp_eval_expr` did the same via `interp_has_paren`.

**Verified**: velac2_bootstrap + velac2 PASS bootstrap_chain; 8/9 feature
tests pass (t815 fails only on the pre-existing stale velac2_frozen seed);
velac2-compiler interpolation tests (t675_*) pass fresh.

### 7. Cascading bridge mis-compile of HIR lowerer (Phase E.2 blocker) — OPEN

After Challenge 6, velac2_self BUILDS and links, but segfaults compiling
non-trivial files (lexer.vl, t001_int_arith.vl) during HIR validation:

```
frame #0: velac2_self`List.len            # ldr x0, [x0, #0x8] on bad ptr
frame #1: velac2_self`Lowerer.lower_block
frame #2: velac2_self`Lowerer.lower_fn_decl
frame #3: velac2_self`Lowerer.lower_struct_decl
frame #4: velac2_self`Lowerer.lower_file
```

`x0` = 0x646e655f76657278 (ASCII "dne_verx" — a string pointer misread as a
List). So `lower_block` passes a string where a `List` is expected. This is
a **cascading bootstrap inconsistency**: velac2 (built by the bridge) mis-
compiled some function in the HIR lowerer source (hir/lower.vl), so velac2_self
(the self-hosted binary built by that velac2) reads the wrong struct field.

**Note**: velac2 (bridge-built) itself compiles lexer.vl fine (224KB IR) —
the mis-compile only manifests in velac2_self's HIR pass, not velac2's.
The fixedpoint was previously proven at tag stage2-t8 when velac2 was built
by velac2_frozen (seed); the bridge's codegen diverges from velac2_frozen's
in some way that mis-compiles the lowerer.

**Investigation (2026-07-09)**: a 12-field `FnDecl` repro (block_repro2.vl,
body_block at index 8) crashed velac2_self; binary-search found the
threshold is struct field **index ≥ 6** (index ≤ 5 works). HOWEVER, this
turned out to be a SEPARATE bug (Challenge 9 below, name collision), NOT
the lexer.vl cascade: lexer.vl doesn't define a user `FnDecl`, and a minimal
`struct Lexer` + method compiles fine in velac2_self.

**Root cause FOUND (2026-07-09, deeper)**: the lexer.vl crash IS reproduced
by a minimal `struct Lexer { ...; fn m(...) {...} }` with ANY method — the
trigger is the **struct-method path** (`lower_struct_decl`'s `for m in
d.methods { self.lower_fn_decl(&m) }`). The bug: **`&for_iter_element`
passes the alloca SLOT address instead of the element ptr**. In the i64
ABI, the for-iter element `m` (a struct) is stored as a heap ptr in an
alloca; `&m` should LOAD the alloca (return the heap ptr = `&FnDecl`), but
the codegen returns the slot address. So `lower_fn_decl(d)` gets `&&FnDecl`
(slot), and `FnDecl.__field_get_body_block(d)` GEPs field 8 of an 8-byte
slot → reads adjacent stack → garbage ("dne_verx" ASCII) → `List.len` crash.

**Confirmed at runtime** via a user repro: `for t in list { take_ref(&t) }`
(struct element) prints the Thing *ptr* (105553178132512) instead of `val`
(42) — `take_ref(d)` reads field 0 of the slot (the ptr), not `d.val`. This
affects BOTH velac2 (bridge) and velac2_self (real codegen) — both emit
`call f(ptr %t)` (slot) instead of the loaded ptr. velac2 doesn't CRASH on
lexer.vl only because its stack layout happens to read a non-crashing
value; velac2_self's reads a string ptr ("dne_verx") → segfault.

**Codegen location**: the `&` (TokenKind.Amp) handler:
- Real codegen (`src/codegen/expr.vl:846`): LOADS the alloca for ptr-typed
  vars, but **gated on `abi_is_typed() != 0`** — so i64 ABI returns the
  slot (`return alloca_ptr`). Removing the gate is the fix direction.
- Bridge (`bridge/codegen/expr.vl:378`): just `return operand` (the
  alloca) — needs the same load logic.

**Fix attempted + REVERTED (too broad)**: removed the `abi_is_typed` gate
(real) / added a load for `is_ptr_type` vars (bridge). This fixed struct
elements BUT broke **enum** elements: in the i64 ABI, enums are stored
inline (`{tag, payload}`, 16 bytes), so loading 8 bytes (i64) loses the
payload → `MirBuilder.build_stmt` got a null/corrupted Stmt → segfault.

A second attempt added an enum guard (`is_ptr_type AND
lookup_enum_llvm_type == 0`): this fixed the enum case (MIR builder) BUT
broke `async_synth.vl` (segfault during HIR) — the i64 ABI also has
**inline structs** (not just inline enums), so loading them is wrong too.
Reverted; rebuild + tests verified clean both times.

**Why the fix is hard**: the `&` handler must LOAD for **heap-ptr** vars
(structs stored as ptrs) but NOT for **inline** vars (i64-ABI inline
structs AND inline enums). `is_ptr_type` returns true for all uppercase
types (heap struct, inline struct, AND inline enum) — it can't distinguish
heap-ptr from inline. A correct fix needs either (a) a representation flag
on each sym recording heap-vs-inline, or (b) checking the LLVM type /
sizeof, or (c) fixing the for-iter to store struct elements as the ptr
directly (SSA-direct, no alloca) so `&element` = the ptr without a load.
Option (c) is likely cleanest (the for-iter currently allocas the element,
then `&element` returns the alloca; storing the ptr directly would make
`&element` correct). All require more careful work than a quick `&`-handler
patch.

**Status**: root cause precisely identified and runtime-confirmed; the fix
is non-trivial (needs heap-vs-inline distinction, not a simple type-name
check). Not yet fixed.

### 9. Name collision: user structs named after AST internal types — OPEN

A user struct named `FnDecl` (or `Block`, etc.) with a field whose accessor
name collides with velac2_self's internal AST accessor crashes velac2_self.
Repro: `struct FnDecl { ...; body_block: Block }` (7 fields, body_block at
index 6) → velac2_self segfaults. Renaming EITHER the struct (`MyFnDecl`) OR
the field (`bb`) makes it compile fine. So the collision is specifically on
the accessor `FnDecl.__field_get_body_block` (user field 6) shadowing
velac2_self's internal AST `FnDecl.__field_get_body_block` (field 8).

Confirmed: the AST accessor is emitted correctly (GEP index 8 in
selfcompile/ast.ll), and the lowerer calls it via `@FnDecl.__field_get_body_block`.
The collision mechanism is unclear (the user's accessor is in the OUTPUT
.ll, the lowerer's call is in velac2_self's binary — they shouldn't
collide at link), but the empirical result is solid and reproducible.
Possibly an in-process LLVM symbol-resolution issue during velac2_self's
own codegen pass.

This is a velac2_self (real-codegen) bug, NOT the lexer.vl cascade (which
has no user `FnDecl`). velac2 (bridge-built) compiles the repro fine (the
bridge codegen doesn't manifest it). **Fix path**: namespace internal AST
type accessors (e.g. `__vela_ast.FnDecl.__field_get_body_block`) OR detect
the collision and mangle. Lower priority than Challenge 7 (only triggers
when user code reuses AST type names, which is rare).

### 8. Bridge missing escape-sequence processing (t817/t818) — OPEN

The bridge codegen's `emit_raw_string` (bridge/codegen/expr_strings.vl:95)
does NOT process escape sequences — it stores the raw lexed string value
(with literal `\n`, `\t`, etc.) into the global. The stdlib JSON
pretty-print code (compiled by the bridge into `stage2_lib`/`stdlib_lib`)
uses `"\n"` for newlines; the bridge emits literal backslash-n, so
`t817_json_emit` / `t818_json_roundtrip` (which link stage2_lib and call
the JSON emit functions) output `{\n  "a": 1\n}` instead of pretty-printed
JSON with real newlines.

Note: velac2 itself (the binary) DOES process escapes (its real codegen has
`process_escape_sequences`), so test files compiled BY velac2 are fine
(t397_escape_sequences passes). The gap is only in the stdlib/runtime
objects compiled BY the bridge.

**Fix attempted (2026-07-09, REVERTED)**: ported `process_escape_sequences`
+ `g_escape_out_len` from src/codegen/expr_strings.vl to the bridge and
wired it into `emit_raw_string`. The fastbuild velac2 worked, but the
opt-exec velac2 (the config used by test compiles) then failed to BUILD
t817/t818 (compile/segfault under sandbox). Cause unclear (possibly
velac1 mis-compiling the ported `process_escape_sequences` runtime helpers
— `__vela_page_alloc`/`memset`/`__vela_string_from_ptr_len` — in a
config-sensitive way, or an opt-exec staleness issue). Reverted to keep
the bulk switch (t815 fix) a net win.

**Next steps**: re-attempt with the runtime helpers declared with the
exact signatures from src/codegen/expr_strings.vl (`&u8`-based, not u64);
verify in BOTH fastbuild and opt-exec configs before committing. Or add
a `process_escape_sequences` test that runs under the opt-exec config.

**Update (2026-07-09, attempt 3 — REVERTED)**: re-ported
`process_escape_sequences` to the bridge with `&u8` runtime declarations
(matching the real codegen exactly). The bridge BUILDS, but when it runs
(compiling a simple `var s = "x\ny"`), `process_escape_sequences` produces
a **1-byte zero-initialized string** instead of the correct 3-byte
"x<newline>y". So velac1 mis-compiles the bridge's `process_escape_sequences`
(despite it being byte-identical to the real one in src/codegen/, which
velac1 compiles correctly into velac2 -- t397 passes). The mis-compilation
is context-sensitive: likely the `g_escape_out_len` module global (the
bridge's global handling differs) OR the `__vela_page_alloc`/`memset`/
`__vela_string_from_ptr_len` runtime calls in the bridge's link context.
Reverted; build clean. **Needs**: diff the bridge-compiled IR for
`process_escape_sequences` vs the real-compiled IR (in selfcompile_ll) to
find the velac1 mis-compilation.

## Implementation Steps

### Phase A: Fix velac1 compatibility (source-level)

- [ ] A.1: Fix em-dashes in all stage2 source files (sed `—` → `--`)
- [ ] A.2: Fix multi-line function signatures (put first param on `fn` line)
- [ ] A.3: Fix multi-line function calls (put first arg on same line)
- [ ] A.4: Exclude json_config.vl from velac2_bootstrap (or strip `when feature`)
- [ ] A.5: Add `Map.has` to stage1 runtime (for P0.1 parser fix)
- [ ] A.6: Add `UseDecl.len` stub to stage1 runtime
- [ ] A.7: Add `__`-prefix alias stubs for runtime functions

### Phase B: Fix bridge codegen segfault

- [ ] B.1: Get lldb backtrace for lexer.vl segfault
- [ ] B.2: Identify the broken bridge codegen function
- [ ] B.3: Fix the bridge source
- [ ] B.4: Verify velac2_bootstrap can compile lexer.vl and parser.vl

### Phase C: Fix linkonce_odr linking

- [ ] C.1: Add post-processing step to change `linkonce_odr` → `weak`
- [ ] C.2: Or modify vela_library rule to use `weak` instead of `linkonce_odr`
- [ ] C.3: Verify velac2_bootstrap links successfully

### Phase D: Build velac2 from velac2_bootstrap

- [ ] D.1: Build velac2_bootstrap (legacy bootstrap path)
- [ ] D.2: Use velac2_bootstrap to compile all stage2 source → velac2
- [ ] D.3: Verify velac2 works (compile simple files, json_config, etc.)
- [ ] D.4: Run feature tests (t482-t488, t815)

### Phase E: Self-hosting verification

- [x] **E.1: Build velac2_self** (velac2 compiles itself) — ✅ DONE 2026-07-09.
  Unblocked by Challenge 6 fix (bridge `Expr.InterpStr` codegen). velac2_self
  links and runs; the bootstrap_chain test passes velac0→velac1→velac1_self
  →velac2_bootstrap→velac2 (all PASS); velac2_self compiles simple files.
- [ ] **E.2: Verify fixedpoint** (velac2 == velac2_self output) — ❌ BLOCKED.
  velac2_self segfaults compiling lexer.vl (and t001_int_arith.vl) during HIR
  validation: `Lowerer.lower_block` → `List.len` on a corrupted pointer
  (0x646e655f76657278, ASCII "dne_verx" — a string misread as a List). Root
  cause: a cascading bootstrap inconsistency — velac2 (built by the bridge)
  mis-compiled some HIR-lowerer function in velac2_self's source. See
  Challenge 7. The chain test's velac2_self probe fails (empty output).
- [ ] E.3: Run full test suite (blocked on E.2)

### Phase F: Remove frozen seed

- [ ] F.1: Change `compiler_ll` to use `velac2_bootstrap` instead of `velac2_frozen`
- [ ] F.2: Remove `bootstrap/stage2/seed/` directory
- [ ] F.3: Remove `velac2_frozen` target
- [ ] F.4: Update STAGE21_PLAN.md
- [ ] F.5: Update BUILD.bazel (remove seed-related targets)

## Trade-offs

| | Frozen seed (current) | Seedless (proposed) |
|---|---|---|
| Build speed | Fast (pre-compiled IR) | Slow (velac1 compiles ~317 files) |
| Maintenance | High (must refresh seed) | Low (no seed to refresh) |
| Chicken-and-egg | Yes (seed refresh blocked) | No (direct bootstrap) |
| velac1 workarounds | Bypassed in default path | Always needed |
| `bazel clean` safety | Fragile (exposes stale seed) | Safe (rebuilds from velac1) |

The main trade-off is build speed: the seedless approach is slower because
velac1 must compile all stage2 source files. But the maintenance burden is
much lower, and the build is more robust.

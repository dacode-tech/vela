# Vela Stage2 — Tech Debt & Bootstrap Completion Plan

> Created: 2025-03-15
> Updated: 2026-08-13 (EM2 slices; TD-OPT-03 + TD-VAR-01 + self-host CI gap FIXED; TD-STRUCT-01 FIXED; TD-TYPES-02/TD-FIELD-01 filed; TD-ALLOCA-01 filed; **TD-OPT-04 largely FIXED**, **TD-OPT-05 PARTIAL — return 6355 → 1552 → 663 → 286, parameters 11627 → 3580 → 2800 → 2423 → 1387**, **TD-OPT-05b + TD-OPT-05f + TD-OPT-05c DONE**, **TD-OPT-05e PHASE 1 DONE — and it refuted its own filed premise**, **TD-OPT-05n + TD-OPT-05e PHASE 2A DONE 2026-08-12 — `slice` closed, 663 → 286 / 2800 → 2423; the filed premise was wrong a second time and the real blocker was the METHOD LOWERING PATH, not Pass 1b, not bareness, not criterion (c)**, **TD-OPT-05g + TD-OPT-05h DONE — and 05h's first write-up invented a velac1 limitation that does not exist; corrected 2026-08-12**, **TD-OPT-05l filed; TD-OPT-05m DONE 2026-08-12 — `typed_abi_rt.vl` split 700 → 551 + the new `bridge/codegen/typed_abi_call.vl`, zero IR delta, and the seam the row itself proposed was the wrong one**, **TD-OPT-05e PHASE 2B DONE 2026-08-12 — `byte_at` closed, 2423 → 1387; the filed criterion-(c) blocker was a SOURCE-SPELLING artefact (P-LIVE-074), the gate had a fail-open hole for a new return kind (P-LIVE-075), and the crt0 target-isolation invariant is now an analysis-time guard (P-LIVE-076)**, **TD-DUP-01 + TD-GUARD-01 + TD-XTARGET-01 + TD-OPT-05q filed**, **TD-OPT-05p PHASE 1 DONE 2026-08-13 — criterion (b) is machine-checked for the first time via a checked-in 56-row evidence TSV; it shipped comparing only the RETURN type and dual review caught that the PARAMETER half — the half phase 2b was entirely about — was unchecked, plus a silent fail-open reading quoted `@"name"` defines as whitespace; the row's own LOC premise is refuted (652 → 675) and its proposed corpus was wrong for phase 1**, **TD-GUARD-02 + TD-DOC-01 DONE 2026-08-12 — the struct-lit checker's same-file exemption is now a per-unit `--same-file` switch with the bridge on `decl-above`, and the suite envelope is a stated invariant plus a four-row flake table**, **TD-OPT-05e PHASE 2C CLOSED AS A NON-TASK — `str_eq` is 0 in both residuals because its strong Vela `define` wins the link; registering it is a +3942-site regression (TD-OPT-05r, P-LIVE-077), and the real lever `len` (818, 59%) is filed on its own as TD-OPT-05t**, TD-ENUM-02/TD-GEN-01 filed; **TD-MISCOMPILE-01 DONE 2026-08-15 — nine sites swept and the shape gated, and the row was filed on five claims measurement refuted: it is BOTH compilers not velac1, the discriminator is a TRAILING `else` block not `else`, nine sites not seven, `(` is a second trigger that SIGSEGVs velac2, and the first cut of the fix shipped a reachable SIGSEGV that review caught and the suite did not; TD-PARSER-ASI-01 + TD-VELAC1-DEREF-01 + TD-STORE-WIDTH-01 + TD-LOC-03 filed**; **TD-OPT-05u DONE 2026-08-13 — filed as one character, delivered as NINE fail-open holes across three modules, eight found by review and the ninth by the new `//bootstrap/tests:mask_lexer_oracle` on its first run; and it turned up **TD-MISCOMPILE-01 / P-LIVE-079**, a velac1 silent statement deletion that has left SEVEN read-failure guards out of the emitted IR including one in `bridge/**`**; TD-ORACLE-01 + TD-LOC-02 filed) (seedless bootstrap — frozen seed removed)
> Status: Active — Phases A–D complete; seedless bootstrap landed (seed/ deleted, velac2_frozen removed)
> Last tag: stage2-m1. **Measured 2026-08-12** after TD-OPT-05e phase 2b
> (`t921_call_abi_linked` 2423 → **1387**, tight at 1386;
> `t941_return_abi_linked` **unmoved at 286**, tight at 285;
> `rt_typed_names_test` **51 names, 20 ptr / 1 i64 / 30 void**, 691 declarations
> of which 397 are (c)-checked; digest `e73ca15f…` → `a17dd8c9…`; same
> 791 / 747 / 37; `typed_abi_rt.vl` **675** of 700 — **25** lines of headroom
> (this line said **639**, which was already stale at **652** before TD-OPT-05p
> phase 1 added 23 comment lines; `wc -l`), and before that after
> TD-OPT-05m (which added
> no targets and moved no count — same 791 / 747 / 37, digest unmoved at
> `e73ca15f…`; `rt_typed_names_test` now scans 389 files rather than 388,
> which is the glob growing by one bridge file, not a behaviour change), and
> **2026-08-11** after TD-OPT-05g/h (which added
> no targets and moved no count — same 791 / 747 / 37, same
> `a3299742…` IR digest, superseded by 05n/05e-2a's `e73ca15f…`) and TD-OPT-05e phase 1 before it, with
> `bazel test //bootstrap/... --keep_going`: `747 tests pass, 2 fail to build,
> 35 fail locally, and 7 were skipped` out of 791 — the +1 over TD-OPT-05c's
> `746 / 2 / 35 / 7` out of 790 is `//bootstrap/tests:t942_bridge_pass1b_ir`,
> green on its first run. The failure list is unchanged at 37 entries. (Was `744 / 2 / 35 / 7` out of
> 788 after TD-OPT-05b/f: +2 new targets, `//bootstrap/stage2:rt_typed_names_test`
> and its checker self-test `//bootstrap/tests:check_rt_typed_names_selftest`,
> both green on their first run; and before that `741 / 2 / 36 / 7` out of 786
> at `cedcd0b`). The 37-entry failure list is byte-identical to the 788-target
> run. The old "192/193 velac2 tests
> pass; 1 pre-existing t386 timeout" line was a tag-era figure over a smaller
> target set and is retired. Read the `Executed` line, not the exit status.
>
> **THE ENVELOPE (rewritten 2026-08-12, TD-DOC-01 — do not quote a four-number
> split without its `pass` count).** What holds is:
> 1. `pass + fail-to-build + local-fail + skipped = 791`, exactly, always;
>    `fail-to-build` is **2** (`t507_json_parse`, `t759_cache_repro`) and does not
>    move.
> 2. The **failure list is the invariant**, not the split: the canonical **37**
>    entries (`STATUS.md` §6), plus `t524_executor_mt` when it flakes, minus
>    `t386_net_basic` if it passes. Regenerate it from your own log and diff it.
>
> Two flakes move the columns, and they move *different* columns, which is why the
> split has four observed values on one unchanged tree:
>
> | `t524_executor_mt` | `t386_net_basic` | pass | build-fail | local-fail | skipped | list |
> |---|---|---|---|---|---|---|
> | PASSED | `FAILED`/`TIMEOUT` | 747 | 2 | 35 | 7 | **37** |
> | FAILED | `FAILED`/`TIMEOUT` | 746 | 2 | 36 | 7 | 38 |
> | PASSED | `NO STATUS` | 747 | 2 | 34 | 8 | **37** |
> | FAILED | `NO STATUS` | 746 | 2 | 35 | 8 | 38 |
>
> `t524_executor_mt` is ~47% flaky (P-LIVE-068: 8/15 at `481c706`; 2/5 and 4/5 in
> two five-run batches at `5eceaed`) and moves a target between **pass** and
> **local-fail**, adding a 38th list entry when it fails. `t386_net_basic` is a
> real network test that is *already in the 37* and is reported `TIMEOUT` (300 s),
> `FAILED` or **`NO STATUS`** depending on the machine. **Which bazel status it
> gets decides which column it lands in**, and both halves are measured:
> `FAILED` and `TIMEOUT` are counted in **fail locally** (a run reporting 34
> `FAILED in` + 1 `TIMEOUT in` is summarised as `35 fail locally`), while
> `NO STATUS` is counted in **were skipped** — so `35/7` becomes `34/8` and the
> target stays in the list either way, because the diff pattern matches all
> three. **All four rows are measured at `5eceaed`**: rows 1, 2 and 4 in this
> session's runs, row 3 by review in the same session. Row 4's accounting is the
> one that pins the `NO STATUS` half — 745 `(cached) PASSED` + 1 `PASSED in` +
> 35 `FAILED in` + 2 `FAILED TO BUILD` + 7 `SKIPPED` + 1 `NO STATUS` = 791,
> reported as `746 / 2 / 35 / 8`. A fifth row is predictable and unobserved: if
> `t386` *passes*, `748/2/34/7` with a 36-entry list.
> **`36/8` alongside `747` passing remains impossible** — 747+2+36+8 = 793 — and
> the earlier text that quoted it held the pass count fixed while moving the
> split. It is not impossible *in general*: it needs 745 passing, i.e. two further
> independent flakes, which nobody has observed or logged.
>
> **Diff recipe that is robust to both** (P-LIVE-068's hygiene lesson):
> keep the **full log**, in a directory you own, and derive the list from it at
> diff time — never write to a fixed `/tmp` name, because a concurrent run of the
> same recipe silently rewrites it and the diff then compares against someone
> else's tree.
> ```bash
> D=$(mktemp -d)                      # NOT /tmp/before.txt — see P-LIVE-068
> bazel test //bootstrap/... --keep_going > "$D/full.log" 2>&1
> grep -E '^Executed' "$D/full.log"   # the four numbers, for the record
> grep -E '^//.*(FAILED|NO STATUS|TIMEOUT)' "$D/full.log" \
>   | sed 's/ .*//' | sort -u > "$D/list.txt"   # expect 37, or 38 with t524
> ```
> Re-run a single new failure N times in **both** trees (`git worktree`, not
> `git stash`) before calling it a regression.
>
> **Note:** The "Current Architecture" diagram below may still reference
> `velac2_frozen` and `seed/`. These are **stale** — the current path is
> `velac2_bootstrap → velac2` (no seed). See [`STATUS.md`](STATUS.md).

---

## Executive Summary

The Vela stage2 compiler **self-hosts** with a **typed ABI** (Phase A complete).
The original universal i64 ABI has been replaced with typed function signatures,
LLVM struct types, proper enum tagged unions, and ptr-based strings. This resolved
the majority of the original 38 pitfalls.

**Current status:**
- **Phase A (Typed ABI)**: ✅ COMPLETE — all 8 subtasks done
- **Phase B (Pipeline)**: ✅ COMPLETE (B.1–B.3, B.5) — B.4 self-host verification deferred
- **Phase C (Compiler Polish)**: ✅ COMPLETE — escape sequences, hex literals, constants, braces
- **Phase D (Enhancements)**: 🔄 IN PROGRESS — JSON types+parse done
- **M1 (Core Language)**: ✅ COMPLETE — tagged `stage2-m1`
- **Pitfalls**: 28+ resolved, 4 open (LOW/MEDIUM), 5 unconfirmed

---

## ✅ TD-OPT-01 — Enum-typed fn parameters miscompile at `-O1`+ (H-S2-009) — FIXED

**Status: FIXED.** Measured after the fix, over all 495 files in
`bootstrap/tests/velac2/` at `-O2`: **0 compiler crashes** (was 10) and
**0 `unreachable` bodies** (was 2). `velac2_all` failing list unchanged from
HEAD; guarded by `t999_enum_param_abi` and `t999_enum_param_abi_opt` (`-O2`).

> ### ⚠️ What this did NOT fix — read TD-OPT-03 before acting on this entry
>
> TD-OPT-01 closed the **`define internal`** subset of the ptr/int mismatch
> class (0 sites remain) — the only subset that interprocedural passes can
> exploit, hence the only one that crashed. **~3136 mismatches remain** on
> `declare`-only and externally-linked callees.
>
> **`-O` is therefore still NOT safe as a default**, and the CLI still warns.
> The remaining blocker is **TD-OPT-03**, which also documents why a naive fix
> would make ~887 sites worse.

**Severity was: HIGH.** Blocked making any `-O` level the default. That block is
**not yet lifted** — it moved from TD-OPT-01 to TD-OPT-03.

**Symptom.** velac2 emits a function whose *definition* takes `i64` but whose
*call site* passes `ptr`:

```llvm
define internal i64 @g(i64 %0)          ; definition
%call = call i64 @g(ptr null)           ; call site — Perm.Read
```

**Impact at `-O1` and above** (measured over all 495 files in
`bootstrap/tests/velac2/`):

- **10 files SIGSEGV the compiler**: `t309_match`, `t311_match_wildcard`,
  `t312_match_dispatch`, `t432_expr_eval`, `t434_bit_flags`,
  `t459_check_enum_variant`, `t491_error_model`, `t494_exhaustive_match_ok`,
  `t505_fmt_basic`, `t506_json_types`.
- **2 files silently miscompile**: `t429_http_method`, `t437_region_lookup`
  compile clean (exit 0) and then trap at runtime — the optimizer replaces the
  function body with `unreachable`, which is legal because calling through a
  mismatched `FunctionType` is UB.

**Why it went unnoticed.** On AArch64/x86-64 both `i64` and `ptr` are passed in
the same register, so `-O0` code works. Round-tripping through textual `.ll`
also hides it: the parser rebuilds the call site's `FunctionType` from the
printed operands, so external `opt`/`llc` never see the mismatch. It exists
only in the **in-memory** module — exactly what the newly wired in-process
optimizer consumes. This also means the existing bazel `optimize = True` path
(`llvm-link` + `opt -O2` on text) is **not** affected and is not equivalent.

**A verifier gate does not mitigate it.** `opt -passes=verify` returns 0 on the
affected IR (legal under opaque pointers). And adding the missing
`"Debug Info Version"` module flag makes the verifier reject nearly *every*
velac2 module for an unrelated DI reason. Both measured.

**Resolution.** Root cause was a disagreement between two functions about how a
Vela type name maps to an LLVM type:

- `CodegenCtx.resolve_vela_to_llvm_type` (`codegen/codegen.vl`) — used to build
  every function signature — maps an enum with **no payload-carrying variant**
  to the target integer type, because `pre_register_payload_enum_types` only
  registers an LLVM struct type for enums that have at least one payload
  variant.
- `is_ptr_type` (`codegen/typed_abi.vl`) — used to pick the parameter alloca and
  to lower call arguments — ends in a heuristic "any name starting with an
  uppercase letter is a struct, therefore `ptr`".

A no-payload enum is an integer tag (its ctor is `ret <int> tag`, and both
`expr_compound.vl` and `expr_calls.vl` materialise a variant with
`LLVMConstInt(codegen_target_ty_size(ctx), tag, 0)`), so `is_ptr_type` was the
wrong side. Two complementary changes:

1. **Root cause.** New ctx-aware `ctx_is_ptr_type(ctx, name)` in
   `codegen/typed_abi.vl` overrides the uppercase heuristic for names the enum
   registry knows to be tag-only (`ctx_is_tag_only_enum`). Adopted at every site
   that classifies a value's representation by type name: the parameter alloca
   (`decl.vl`), local `var`/`const` allocas and assignment stores (`stmt.vl`),
   identifier loads (`expr.vl`), interpolation loads (`expr_strings.vl`) and the
   `ptr.offset` receiver (`expr_calls.vl`). The override is deliberately narrow,
   so type parameters (`T`), `Self` and unregistered names keep their old
   classification.
2. **Structural guard.** The parameter alloca is now derived from
   `LLVMTypeOf(LLVMGetParam(...))` — i.e. from the signature itself — and every
   typed call argument is coerced to
   `vela_fn_type_get_param_type(typed_fn_ty, i)` via `ctx_typed_arg_at` /
   `ctx_coerce_args`. Signature, alloca and call operand therefore agree by
   construction, not by two heuristics happening to match.

Side effect: the same guard removed 258 pre-existing call/callee type mismatches
of other flavours (notably `call i64 @len(i64 ...)` against
`declare i64 @len(ptr)`, and every bare-`self` method receiver).

**Reproducer** (before the fix: `-O2` → exit 139, default → exit 0; after: all
levels exit 0). Locked in by `bootstrap/tests/velac2/t999_enum_param_abi.vl`,
built at both the default level and `-O2`:

```vela
enum Perm { Read  Write }
fn g(p: Perm) i64 {
    match p { Perm.Read => { return 1 }  Perm.Write => { return 2 } }
    return 0
}
fn main() i32 { if g(Perm.Read) != 1 { return 1 }  return 0 }
```

Full detail: `.agents/knowledge/patterns/velac2-source-hazards.md` H-S2-009.

## ✅ TD-OPT-03 — call/callee ABI mismatches — FIXED

**Status: FIXED.** Intra-module `call`-operand vs callee-signature mismatches
went **6029 → 0** across all 503 test modules, and the compiler's own 316
modules stayed at 0. Under `llvm-link` (the LTO case this entry existed for)
a representative module went **44 → 0**.

Guarded permanently by `scripts/check_call_abi.py` and three Bazel targets at
threshold **0**: `//bootstrap/stage2:t921_call_abi_compiler_ll`,
`//bootstrap/tests:t921_call_abi_default`, `:t921_call_abi_test_mode` (the
last two in `velac2_all`).

### How it was fixed

**Structural fix (closed ~5900 sites).** `vela_build_call`
(`runtime/llvm_shims.ll`) is the single chokepoint every direct call in codegen
goes through. It now reads the callee's own type via `LLVMGlobalGetValueType`
and coerces each operand to the declared parameter type — int↔ptr, int width,
f64↔i64 by bitcast — then rebuilds the call's `FunctionType` from the
reconciled operands. Anything it cannot reconcile safely (float↔int across
register banks) is passed through rather than mis-coerced. Indirect calls,
inline asm and >256 args fall through untouched.

**Declaration fixes (the rest).** Seven runtime functions whose *declaration*
was provably wrong against their real `define` were registered in
`register_runtime_typed_fns`: `__vela_test_set_loc`, `__vela_test_set_name`,
`__vela_test_assert_contains`, `__vela_test_fail`, `__vela_bool_to_string`,
`puts`, `__vela_raw_cstr`. Also `get_or_declare_test_fn` (`codegen/test_gen.vl`)
was a **second, undocumented declaration path** that always emitted all-i64 and
bypassed `auto_declare_fn` — it is what declares `puts`. It now consults the
typed registry first.

### ⚠️ The original triage in this entry was INVERTED — read this before touching it

An earlier revision of TD-OPT-03 (and the task brief derived from it) claimed
that `declared=i64, passed=ptr` meant **the declaration was wrong**, and
proposed synthesising declarations from call-site argument types. That is
backwards for the largest families. Resolved against the real cross-module
`define`:

| direction | sites | reality |
|---|---|---|
| declaration right, **call** wrong | 3331 | `List.push` really is `define i64 @List.push(i64, i64)` — as are `fs_path_join`, `build_plan_add_unit`, `cache_driver_compose_key`, `List.__index`, `__typed_list_*` |
| ambiguous (two ABI-compatible defs) | 1062 | `str_eq` has both `(ptr,ptr)` and `(i64,i64)` definitions — **not co-equal, re-measured 2026-08-12 (TD-OPT-05r): the `(i64,i64)` one (`src/types/types.vl:85`) is *external* and the `(ptr,ptr)` one (`string_ops.ll:223`) is `linkonce_odr`, so the former wins the link in both orders and today's all-i64 call sites match it. `str_eq` is 0 in both residuals** |
| call right, **declaration** wrong | 979 | `__vela_test_set_loc`, `__vela_test_set_name`, … |
| no definition reachable | 627 | `puts` (libc `int puts(const char*)`), `clock_gettime`, `free` |

Following the original advice would have emitted
`declare i64 @List.push(ptr, ptr)` against a real `define i64 @List.push(i64,
i64)` — **creating 3331 new post-link mismatches.**

**Lesson: an intra-module scanner cannot tell which side is authoritative.**
Always resolve against the actual `define`, cross-module, before choosing a
direction.

### The return side — see TD-OPT-04 below

The return-type half is TD-OPT-04. **The family table that used to live here
was superseded on 2026-08-10 and has been removed rather than left to mislead:**
it reported one "260 intra-module" figure that was actually three different
corpora with three different family sets, and it listed a 15-site `malloc`
family that does not exist (LLVM 22 parses `i8*` and prints `ptr`, so
`declare i8* @malloc` vs `call ptr @malloc` is not a mismatch). See TD-OPT-04
for the measured numbers.

The one claim from that table that survived verification, and is worth keeping
here because it is counter-intuitive: **the `json_*` group runs the opposite way
to the `__vela_string_*` group** — there the *definition* needs typing, not the
declaration. Root cause is P-LIVE-059: velac2 types a `string` **parameter** as
`ptr` but lowers a `string` **return** to the native integer, so a hand-written
`.ll` runtime fn returning a string (`define ptr`) and a Vela fn returning
`string` (`define i64`) have opposite authoritative return types while producing
an identical scanner signature.

## ✅ TD-OPT-04 — call/callee **return**-type mismatches — LARGELY FIXED

**Status: the per-module invariant is closed and guarded; one whole-program
family remains and is now measured.** The return-side twin of TD-OPT-03. Same
UB: calling through a `FunctionType` that disagrees with the callee is
undefined in LLVM even under opaque pointers, and `ptr` vs the native word is
invisible at `-O0` on x86-64/AArch64 only because they share a register class.

### Measured, before → after

| corpus | before | after | guard |
|---|---|---|---|
| `compiler_ll`, 316 modules, intra-module | 140 | **0** | `//bootstrap/stage2:t941_return_abi_compiler_ll` |
| `compiler_ll`, cross-module DECLARATION WRONG | 25 | **5** | same target, `max_xmodule_wrong` |
| test IR, default mode, 510 modules | 142 | **56** | `//bootstrap/tests:t941_return_abi_default` (48 over its 15-file corpus) |
| test IR, `--test` mode, 527 modules | 174 | **32** | `//bootstrap/tests:t941_return_abi_test_mode` (32) |
| **linked** production object set, 1 module | 6355 | **286** | `//bootstrap/stage2:t941_return_abi_linked` — TD-OPT-05 2026-08-10 (→1552), TD-OPT-05c 2026-08-11 (→663), then TD-OPT-05n + TD-OPT-05e phase 2a 2026-08-12 (→**286**, the whole 377-site `slice` family). **Unmoved by TD-OPT-05e phase 2b** — `byte_at`'s real `define` returns `i64`, so that entry is parameter-side only; demonstrated tight at 285 |
| parameter mismatches (TD-OPT-03), per module | 0 | **0** | `t921_call_abi_*`, unchanged |
| **linked** production object set, parameters | 11627 | **1387** | `//bootstrap/stage2:t921_call_abi_linked` — second-order effect of TD-OPT-05 (→3580, ratcheted by TD-OPT-05b) then TD-OPT-05c (→2800), then TD-OPT-05e phase 2a (→2423, `slice p0` 377), then phase 2b (→**1387**, `byte_at p0` 1036) |

Scanner: `scripts/check_return_abi.py`, self-tested by
`//bootstrap/tests:check_return_abi_selftest` (40 cases) because three of these
are threshold-0 gates over ordinary IR and a scanner false positive would break
the build on innocent code.

### What was actually wrong (four independent root causes)

1. **`stdlib_declare_fn` was a THIRD all-i64 declaration path.** TD-OPT-03 found
   and fixed `auto_declare_fn` and `get_or_declare_test_fn`; this one was
   missed. It declares all 179 stdlib functions on `use std.X` and ignored the
   typed fn-type registry that Pass 1b had already populated, so `use std.fs`
   emitted `declare i64 @fs_path_join(i64, i64)` against a real
   `define ptr @fs_path_join(ptr, ptr)`. **52 sites.** Fix:
   `codegen/stdlib_registry.vl` consults `ctx.lookup_fn_type` first.

2. **`enum_registry.vl` was stale, and incomplete by design.** Two bugs in one
   file. (a) The registry only listed *payload-bearing* variants, but
   `codegen_enum_decl` emits **every** variant of a payload enum as a
   ptr-returning ctor — `ptr ()` for a bare one. (b) It was 13 entries stale
   because the generator's body matcher was `\{([^}]*)\}`, which truncates at
   the first nested `}`. 123 → 174 entries. **89 of the 140.** Fix:
   `bazel/rules_vela/gen_enum_types.py` emits all variants of a payload enum and
   uses a brace-balanced scan. See **TD-GEN-01** for the rot guard.

3. **`bridge/codegen/expr_compound.vl::resolve_cross_module_enum` had no typed
   branch**, unlike its `src/` twin, so it emitted `i64 ()` for a payload-enum
   ctor. **51 call sites agreed with the wrong declaration and were therefore
   invisible to the intra-module scanner** — fixing only (2) would have
   converted them into 51 new mismatches. This is P-LIVE-058.

4. **Call sites that built an all-i64 fn type against a correctly-typed `ptr`
   declaration.** `__vela_string_concat` (39), `__vela_string_from_ptr_len`
   (34), `__vela_i64_to_string` (26) really return `ptr`
   (`stdlib0/runtime/string_ops.ll:55,141,100`) and were declared that way, but
   `test_gen.vl` and `expr_compound.vl` restated the type locally as all-i64.
   `vela_build_call` reconciles operands but deliberately keeps the caller's
   return type, so the mismatch survived. Fix: new `ctx_call_declared`
   (`codegen/typed_abi.vl`) reads the declaration via
   `LLVMGlobalGetValueType` and delegates to the existing
   `call_with_actual_fn_type`, which ptrtoints the result back into the
   native-integer pipeline.

### Why the chokepoint fix was rejected

Making `vela_build_call` adopt the callee's return type and coerce the result
back would have zeroed every per-module count in one place. It was evaluated and
**rejected.** For `fs_path_join` it would have adopted the *wrong* local
`declare i64`, making the call newly disagree with the real cross-module
`define ptr` where it currently agreed — TD-OPT-03's inverted-triage trap with a
passing test on top. Each family must be fixed where its authority lies. The
same reasoning is why `ctx_call_declared` carries an explicit precondition and
why `json_serialize.vl` deliberately does not use it.

### Residual, with the fix direction per family

Counts are over the two `//bootstrap/tests` guard corpora (48 default / 32
`--test`), which is where they are ratcheted.

| sites | family | direction |
|---|---|---|
| 18 | `log_a/log_b/log_c` — `define void` called as `i64` | **not coercible.** There is no value to cast; the void must be known at the call site |
| 13 (8 in `--test`) | `*_json_serialize` — `define i64` called as `ptr` | definition-side typing |
| 4 | `json_build2_finish` — `declare ptr`, `call i64` | **the declaration is the WRONG side.** Every `define` in the tree returns `i64`. Do **not** "fix" the call; see P-LIVE-059 |
| 8 (2 in `--test`) | `str_eq`, `Vec2.eq`, `Point.eq`, `Color.eq` — `i1` vs `i64` | zext at the call, or register the `bool` return; note the TD-VAR-01 "known residue" note first. **`str_eq`'s 2 sites here are the only place it is a mismatch anywhere (2026-08-12, TD-OPT-05r): these corpora are compiled by `velac2`, which DOES type an extern declaration from its `bool` annotation (`declare i1 @str_eq(ptr, ptr)`), unlike the bridge, which hard-codes `i64`. A Pass 1c table entry cannot reach them — the bridge does not compile these programs** |
| 5 | `slice` — `define i64` called as `ptr` | resolve against the bare-metal vs host definitions |
| 5 | `MirConstKind.{Int,Bool,Str,Float,Unit}` (cross-module, so counted by `max_xmodule_wrong` on `compiler_ll`, not in the 48/32) | **TD-ENUM-02** — a dual-*representation* bug, not a declaration typo |
| — | `puts`, `__vela_raw_cstr` | deliberate; documented at `typed_abi.vl:583-594`. Not part of the 48/32 above — they contribute 0 to all three per-module guards |

### TD-ENUM-02 — `MirConstKind` uses two different representations

`MirConstKind` is a payload enum in its declaring module (primitive payloads, so
`define weak ptr @MirConstKind.Int(i64)`), but every other module both declares
**and calls** it as a 0-arg `i64` using the legacy `payload<<8|tag` packing:

```llvm
mir_mir.ll:595          define weak ptr @MirConstKind.Int(i64 %0)
mir_builder_expr.ll:51  declare i64 @MirConstKind.Int()        ; 0 params
mir_builder_expr.ll:35    %tag = call i64 @MirConstKind.Int()
                          %enum = or i64 (shl i64 %value1, 8), %tag
```

At link time `%tag` is a `malloc` pointer OR'd into a shifted value. Dormant
only because nothing outside `mir/mir.vl` matches on `MirConstKind`. Registering
it in `enum_registry.vl` would change the representation at 5 construction
sites, so it is an ABI change, not a declaration fix (H-S2-009 territory).
Pinned at 5 by `t941_return_abi_compiler_ll`'s `max_xmodule_wrong`.

### 🟠 TD-OPT-05 (PARTIAL) — the linked program had 6355 return mismatches; 6069 are now closed, 286 remain

**Status: PARTIALLY FIXED 2026-08-10 (6355 → 1552), 2026-08-11 by TD-OPT-05c
(1552 → 663, its own section below) and 2026-08-12 by TD-OPT-05n + TD-OPT-05e
phase 2a (663 → 286, the `slice` family), ratcheted at 286 by
`//bootstrap/stage2:t941_return_abi_linked`.**

**This was never a regression from TD-OPT-04 and was unchanged by it.** Per
module the compiler's IR is clean (0 both pre- and post-injection). Linking
exposes it, because this is not one module contradicting itself but *different
modules disagreeing with each other* — invisible to every per-module scan by
construction (P-LIVE-063).

**Root cause.** `velac2`'s own IR is emitted by `velac2_bootstrap`, whose source
list excludes `src/codegen/typed_abi.vl` (`_SRC_ONLY_EXCLUDES`), so the bridge
compiler never ran `register_runtime_typed_fns` — there was no Pass 1c in the
bridge at all. Every compiler module therefore declared *and* called
`__vela_string_concat` as all-i64: self-consistent, hence 0 per module, and
wrong against the real `define ptr @__vela_string_concat(ptr, ptr)`
(`bootstrap/stage1/stdlib0/runtime/string_ops.ll:55`).

Before (6355):

```
ptr_vs_int 5294, void_vs_value 963 (not coercible), int_width 98
3735 __vela_string_concat  declared=ptr  called=i64
 768 __vela_i64_to_string  declared=ptr  called=i64
 377 slice                 declared=ptr  called=i64
 290 eprintln              declared=void called=i64
 182 vela_str_concat3      declared=ptr  called=i64
```

#### What was fixed

`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` (new, 314 LOC) gives the
bridge a Pass 1c, wired into both `codegen_file` and `codegen_decls`
(`bridge/codegen/codegen.vl`). **CORRECTED 2026-08-11 (TD-OPT-05g/h): there is
now exactly ONE wiring point, `codegen_decls`, and it lives in the new
`bridge/codegen/codegen_passes.vl`.** `codegen_file` was dead code in the bridge
(zero `call` sites across the 287 `seed_ll` modules) and was deleted rather than
relocated, precisely because it carried a duplicate copy of this pass sequence.
It is **not** a port of
`register_runtime_typed_fns`; three things differ, each for a reason:

1. **The registered set is restricted to 19 `__vela_*` / `vela_*` / `fmt_*_str`
   names.** `src/`'s `register_rt*` guard with
   `if ctx.lookup_fn_type(name) != 0 { return }`, which works there only because
   `pre_register_fn_types` (Pass 1b) has already registered every fn in the
   file. **The bridge has no Pass 1b** — `bridge/codegen/codegen.vl` goes
   straight from the Pass 1 enum-tag scan to Pass 1d
   `pre_register_payload_enum_types`. (Both halves of that sentence are now
   historical: TD-OPT-05e phase 1 gave the bridge a Pass 1b, and TD-OPT-05h moved
   the whole sequence to `bridge/codegen/codegen_passes.vl`.)
   So that guard is largely ineffective here
   and bare names would shadow user code. Verified as the concrete hazard:
   `strlen` is declared `-> u64` in 56 files under `src/` but `-> i64` in five —
   `checker/tier_gate.vl:16`, `parser/decl_annotations.vl:18`,
   `runtime/alloc/arena_ops.vl:11`, `stdlib/dual_buffer.vl:24` and
   `stdlib/encoding/json/emit_v2.vl:12`;
   `types/types.vl:85` *defines* `pub fn str_eq(..) bool`; `lsp/resolve.vl:16`
   declares `fn slice(s: string, start: i64, end: i64) string`. Every registered
   name was checked to have **no** definition in any `.vl` under `src/` or
   `bridge/`.
2. **Pass 1c EMITS the declaration** (`LLVMAddFunction`), it does not only
   register the type. This is load bearing: for `vela_str_concat3`,
   `__vela_page_alloc`, `__vela_get_arg_cstr` and the `fmt_*_str` family,
   **100%** of the call sites in `compiler_ll` live in a module that also
   carries a source-level `fn <name>(..)` extern decl, and `codegen_fn_decl`
   (`bridge/codegen/decl.vl:105-136`) builds that declaration with
   `make_fn_type_all_i64`, consulting only `LLVMGetNamedFunction`. Registering
   the type alone would have been silently overwritten. (Measured:
   `__vela_string_concat` had 506 of its 3764 sites in such modules,
   `__vela_i64_to_string` 162 of 773.)
3. **`register_fn_ret_type` is deliberately NOT called.** That registry drives
   Vela-level type inference (`expr_is_string`, `guess_receiver_type`, the
   interpolation type hints), not the ABI, and every module that needs an entry
   already gets one from its own extern decl in Pass 2.

On the call side, `rt_declared_ret_ty` / `rt_result_to_native` read the return
type off `LLVMGlobalGetValueType` instead of restating it, at six lowering
sites in five functions (the "five" here read "five lowering sites" until
TD-OPT-05c had to count them; `interp_to_string` has two arms):
`interp_concat` and both arms of `interp_to_string`
(`bridge/codegen/expr_strings.vl`), the `string{ptr:,len:}` literal
(`bridge/codegen/expr_compound.vl`), and the two generic call tails
`codegen_call` / `codegen_call_with_fn` (`bridge/codegen/expr_calls.vl`).
`vela_build_call` (`runtime/llvm_shims.ll`) already reconciles the *arguments*
against the callee (TD-OPT-03) but **deliberately keeps the caller's return
type**, so a lowering site is the only place the return side can be closed.

**Why touching the two generic call tails was safe, and how that was
established rather than assumed** (this adopts the declaration, so per
P-LIVE-064 the intra-module gate is blind to a mistake here): measured over the
316 modules of `compiler_ll` *before* the change, the bridge emitted **8103
`declare i64`, 889 `declare ptr` and zero `declare void`**, and every one of the
889 was a `Type.Variant` payload-enum constructor from Pass 1d — authoritative,
since `codegen_enum_decl` emits `define ptr` for them under the typed ABI. The
5 families that *are* declaration-wrong in that corpus
(`MirConstKind.{Int,Bool,Str,Float,Unit}`, TD-ENUM-02) are declared `i64`, so
the helpers are a no-op for them. `rt_declared_ret_ty` additionally whitelists
the return types it will adopt — exactly `ptr`, `i1`, `i8`, `i16`, `i32`, `i64`,
`f64` — and falls back to the native integer for anything else, so an aggregate
or an `f32` return cannot be adopted into a pipeline that has no conversion for
it. **`void` is deliberately NOT on that list**: naming a void call is invalid
IR (`llvm-as`: *instructions returning void cannot have a name*), and every
lowering site here passes a name. Do not add it — see the residual table's
`void_vs_value` row for what closing that family actually requires.

> **SUPERSEDED 2026-08-11 by TD-OPT-05c.** The paragraph above is the state at
> `cedcd0b` and is kept for the history; read it in the past tense. `void` **is**
> on the whitelist now, all eight lowering sites (six at the time; TD-OPT-05n added the two method-path ones) take their name from
> `rt_call_name` (which returns `""` for a void return), and "Do not add it" no
> longer applies. What *does* still apply is the reason: adding `void` without
> the empty call name emits invalid IR — and per **P-LIVE-070** an
> assertions-off LLVM will emit it and let `bazel build` succeed anyway. See
> the TD-OPT-05c section below.

Verified structurally rather than by trusting the ratchets: a before/after diff
of all 316 `compiler_ll` modules shows **exactly 17 callee names changed return
type, all i64 → ptr, all 4844 of their call sites, and no other name's return
type moved at all.** That is a statement about the *return* side only — the
**parameter** side did move, deliberately and in the right direction; see
"Second-order" below. The `declare` histogram over `compiler_ll` went
`8103 i64 / 889 ptr / 0 void` → `7676 i64 / 6893 ptr / 0 void`, and all 316
modules plus all 30 of `stdlib_ll_raw` still parse under `llvm-as` (LLVM 22.1.3).

#### Residual 1552 as measured 2026-08-10, with a fix direction per family

The `void_vs_value` row is now closed to 74 — see TD-OPT-05c below. The rest is
unchanged, which is itself the check that TD-OPT-05c moved nothing else.

| sites | family | direction |
|---|---|---|
| ~~963~~ **74** | `void_vs_value`, 56 families — `eprintln` 290, `eprint` 180, `__libc_exit` 111, `println` 108, `print` 70, `__vela_volatile_store` 42, `__vela_atomic_store_u64` 28, `__vela_store_byte` 16, `free` 8 (`declared=i64 called=void`, a `[declare]`), … | ✅ **889 closed 2026-08-11 by TD-OPT-05c** (own section below). The diagnosis in this row was right about the blocker — `vela_build_call` forwards its `name` to `LLVMBuildCall2` with no void guard and `%call = call void @f()` is invalid IR — but **incomplete**: threading an empty name is necessary and not sufficient, because the bridge emitted no `declare void` at all for a call site to adopt. 74 remain (59 + 12 + 2 + 1): 59 bare stdlib-shim names held back deliberately, 12 `[declare]`-only (`free` + 4 LLVM-C families), 2 `List.clear` (~~method path, never reaches `rt_declared_ret_ty`~~ — **corrected 2026-08-12, TD-OPT-05n: the method path now DOES reach it; `List.clear` is simply absent from the Pass 1c table, so it still declares `i64`**), 1 `__vela_user_main` (definition is the wrong side) |
| ~~377~~ **0** | `slice` — was `declare ptr`, `call i64` | ✅ **CLOSED 2026-08-12 by TD-OPT-05n + TD-OPT-05e phase 2a.** **Read the two struck-through diagnoses below as a record of how this row was wrong twice.** ~~Blocked on the bridge gaining a Pass 1b (or on the seedless bootstrap); registering it today would shadow `lsp/resolve.vl:16`~~ — corrected 2026-08-11 (phase 1): `lsp/resolve.vl:16` is a *declaration*, not a definition, which `codegen_fn_decl` builds all-i64, i.e. the **wrong side**, and overriding those is exactly what Pass 1c does. ~~What it still needs is criterion (c) applied to that one declaration and a phase-2 IR diff~~ — **corrected again 2026-08-12 (phase 2a), and this second diagnosis was also wrong.** `slice` **passes** criterion (c): it has exactly ONE extern declaration, and one declaration cannot disagree with itself; the claim that it failed (c) conflated declaration-vs-**table** with declaration-vs-**declaration**, which is what (c) measures (`strlen` 56 `-> u64` / 5 `-> i64` and `str_eq` 11 `-> bool` / 17 `-> i64` really do fail it). **The real blocker was never Pass 1b, never bareness and never criterion (c) — it was the METHOD LOWERING PATH.** `slice` is spelled `s.slice(a, b)`, so **366 of its 382 `compiler_ll` call sites** lower through `codegen_method_call` / `codegen_method_call_expr`, which hard-coded `vela_make_fn_type_i64(ctx.ty_i64, ..)` and never consulted `rt_declared_ret_ty` — the same exclusion this file already recorded for `List.clear`, applied to a name nobody had classified by lowering path. Registering `slice` **alone** is therefore worse than nothing: it takes `t941_return_abi_compiler_ll` from its hard **0 to 366** and the linked count only **663 → 647**. **TD-OPT-05n** (own row above) fixes the path as a provable zero-IR-delta change; **with** it, registering `slice` as `ptr (ptr, i64, i64)` via the new `register_rt_ptr3` gives per-module **0** and linked **663 → 286** (−377, exactly this row) and parameters **2800 → 2423**. IR diff: exactly **ONE** callee name changed its call signature at all, all **382/382** sites `i64 → ptr`; instruction delta 460 removed / 1421 added, fully accounted (316 `declare ptr` + 382 `call ptr` + 382 `ptrtoint` + 341 argument `inttoptr`); `declare` histogram `i64` −78, `ptr` +316, `void` and `noalias ptr` unmoved; digest `a3299742…` → `e73ca15f…` |
| 98 | `int_width`, 15 families — `__libc_close` 45, `__vela_close` 17, `__libc_open` 13, `__vela_munmap` 7, … (those four are 82 of the 98) | real `i32` returns on libc/syscall wrappers. Same mechanism as the ptr families, just a different whitelist entry — but a plain `zext` is **wrong for signed C returns**: `__libc_open`, `__libc_close` and `__libc_lseek` return a signed `int` where `-1` is the error value, and `zext i32 -1 → i64` gives `4294967295`, breaking every `if fd < 0` (e.g. `src/tools/lint/lint_cli.vl:38`). Signedness must be resolved **per symbol** — `sext` for libc `int`, `zext` only where the C type is unsigned. (`rt_result_to_native`'s existing `zext` is not the bug: it mirrors `src/codegen/expr_calls.vl:1012-1015` and is out of scope until a symbol with an `i32` return is actually whitelisted) |
| 16 | `__vela_raw_cstr` | **deliberate**, documented at `src/codegen/typed_abi.vl:589-594`: every call site feeds the result straight into another call, so narrowing the return only moves the mismatch |
| 7 | `__vela_string_concat` | in `bootstrap/stage2/runtime/asm_shims.ll`, a hand-written `.ll`. Not bridge-emitted, so out of reach of any codegen fix |
| 91 | the rest of `ptr_vs_int`, measured as **62 `declare`-only + 29 with a real `define` in the link** | Only the **62** — `memset` 10, `LLVMFunctionType` 9, `LLVMBuildCall2` 5, `LLVMInt64TypeInContext` 5, … 28 LLVM-C/libc families — have no `define` at all (`_verdict` → NO-DEFINITION), and those are the ones needing a curated table of C prototypes. The other **29 do have a `define`**: `__vela_malloc` 5, `vela_fn_type_get_param_type` 4, `__vela_memcpy` 4, `fs_cstr_to_string` 3, `tui_esc_str` 3, `MirConstKind.*` 6, `fs_make_string` 2, `__vela_mmap_shared_rw` 1, `__vela_string_data_ptr` 1. The **23 non-`MirConstKind`** of those are `define ptr` runtime symbols — *exactly the class Pass 1c just closed*, merely absent from its 19-name whitelist, so a cheap follow-up (**TD-OPT-05a**). The 6 `MirConstKind.*` are TD-ENUM-02, where the declaration is the wrong side |

An earlier version of this table read `~90` for the last row, claimed "no
`define` is in the link at all" for all of it, and listed `free 8` in it. All
three were wrong: the count is exactly 91, 29 of them do have a `define`, and
`free`'s bucket is `void_vs_value` (row 1), so listing it here double-counted it.

Fully closing this still wants either a Pass 1b in the bridge or the seedless
bootstrap that retires the bridge entirely
(`docs/stage2/SEEDLESS_BOOTSTRAP_PLAN.md`).

#### Correction: the `253 free declared=void called=i64` row is gone, and that is a fix to the *measurement*

This entry used to list `253 free declared=void called=i64` among the top
families of the 6355. It is not a family at all. Of the 362 linked modules, **15
declare `i64 @free(i64)` and 5 declare `void @free(ptr)`**; `llvm-link` keeps the
first definition it sees, so in `t941_return_abi_linked`'s order (bazel's
declared order, compiler modules first) the `i64` declaration survives and the
253 `call i64 @free(...)` **match** their callee. Only the 8 `call void @free(...)`
are mismatches, and they sit in `void_vs_value`. `253 free declared=void
called=i64` was therefore an artefact of the **alphabetical-order (6598)**
measurement, not something TD-OPT-05 closed. Recorded in place rather than
deleted silently, per the convention P-LIVE-063 already follows for its own
corrections.

#### Second-order: the parameter side improved too, and it is now guarded

Not stated in the first draft of this entry, and worth attributing. Because the
Pass 1c declarations gained typed **parameters**, `vela_build_call`'s TD-OPT-03
argument reconciliation engaged at the same sites. Over the same linked module,
whole-program **parameter** mismatches dropped **11627 → 3580**
(`scripts/check_call_abi.py`; `__vela_string_concat` p0/p1 and
`vela_str_concat3` p0/p1/p2 eliminated entirely). An IR opcode histogram
confirms the shape and confirms that nothing else moved: `+4844 ptrtoint`
(return side, one per retyped call), `+5165 inttoptr` and `+22 trunc`
(parameter side), and **zero delta on all 20 other opcodes**. So "nothing else
changed" is only true of the *return* side — the parameter side moved, in the
right direction, by construction.

This win was **unguarded** when first measured — `vela_call_abi_test` had no
`link` attribute, unlike `return_abi_test.bzl`. **Closed 2026-08-10
(TD-OPT-05b):** the attribute is ported and
`//bootstrap/stage2:t921_call_abi_linked` ratchets the number at the
independently re-measured **3580**. It is order-sensitive like its return-side
twin: **3580** in bazel's declared order, **5593** alphabetical, over the same
362 files.

> **SUPERSEDED 2026-08-11 by TD-OPT-05c.** Read the two numbers above as the
> state at `5887196`. ~~The target now ratchets at **2800**, and the order pair is
> **2800 / 4813**~~ — ~~as of TD-OPT-05e phase 2a it ratchets at **2423** and the
> order pair is **2423 / 4436**~~ — as of phase 2b it ratchets at **1387** and
> the order pair is **1387 / 3400** over the same 362 files — a further second-order effect of the
> void half of Pass 1c, which retyped the `eprintln` / `eprint` / `__libc_exit`
> / `println` / `print` `p0` families out of existence. The 2013-site gap
> between the two orders is unchanged, because the three families that cause it
> (`malloc`, `free`, `strlen`) are untouched by either round.

#### Correction: "velac1 cannot compile `src/codegen/typed_abi.vl`" was never established

Verified carriers, grepped rather than assumed — every place that asserted it
for **this file**, at `481c706`:

- `bootstrap/stage2/BUILD.bazel:30-32` — the file header's `src/-only files
  excluded from bridge build (velac1 can't compile):` list, which named
  `codegen/typed_abi.vl` explicitly. The most visible carrier.
- `bootstrap/stage2/BUILD.bazel:137` — the `_SRC_ONLY_EXCLUDES` header,
  `Files only in src/ that velac1 cannot compile`.
- `bootstrap/stage2/BUILD.bazel:10-12` — `bridge/ contains ONLY the files where
  src/ uses features that velac1 cannot compile`, which implied it for the whole
  arrangement.
- `docs/stage2/TECH_DEBT.md` — this entry's own root-cause paragraph, which read
  `(velac1 cannot compile it — see _SRC_ONLY_EXCLUDES)`.
- `.agents/stage2/pitfalls-live.md` P-LIVE-063 — the parenthetical
  `(velac1 cannot compile it)`.

`docs/stage2/BRIDGE_ELIMINATION.md:15` says `velac1 cannot compile them
correctly`, but scoped to the bridge's **override** files, where the claim *is*
supported (that document's own §29-37 names the string-`==` miscompile). It is
adjacent, not a carrier for `typed_abi.vl`.

**`NEXT_SESSION.md:169` is NOT a carrier**, contrary to the first draft of this
entry and of P-LIVE-065. That line reads only "whose sources exclude
`src/codegen/typed_abi.vl`" — a true statement about the build. Overclaiming how
widely an unsupported claim is asserted is the same failure mode as the
unsupported claim itself, in an entry whose thesis is that exclusion-list
entries are load-bearing.

Across all of those, **no file named a single blocking feature.** Git
archaeology: the file was
created in `cbc3e6c` in `src/` only, at a time when the velac1-compatible
sources lived in a separate `seed/` tree that never contained it, and the
`_SRC_ONLY_EXCLUDES` entry was added in `01f356e` with no supporting evidence.
velac1 was simply never given the file.

The four *real* blockers, identified while doing this work, are all link-level
or miscompile issues rather than parser gaps:

1. `codegen_target_ptr_bits` (used at `typed_abi.vl:362`) is defined only in
   `src/codegen/codegen_helpers.vl`, which is itself excluded.
2. `call_with_actual_fn_type` (used at `typed_abi.vl:443`) is defined only in
   `src/codegen/expr_calls.vl`, which `bridge/codegen/expr_calls.vl` overrides
   without providing it.
3. `typed_abi.vl:295` uses `==` on a list-index string
   (`ctx.enum_type_names[i] == name`). velac1's `infer_expr_value_kind()`
   returns `"i64"` for `Expr.Index`, so that compiles to a *pointer* comparison
   and is silently always false — see `docs/stage2/BRIDGE_ELIMINATION.md:29-37`.
4. `typed_abi.vl:378` uses `List<u64>` as a by-value parameter *and* return
   type (`ctx_coerce_args`); the bridge only ever uses `List<u64>` as a local.

This is recorded as **P-LIVE-065**. Whether the whole file could be made
bridge-compatible was deliberately not attempted here — (1) and (2) need
bridge-local equivalents, (3) is a one-line `str_eq` fix and (4) needs the list
threaded differently, so it looks tractable, but it is a separate task and
carries the risk of a much larger IR diff than the 17-symbol one above.

**`-O` cannot become the default until TD-OPT-05, not merely TD-OPT-04.** That
is a correction to the earlier claim that TD-OPT-04 was the last blocker, and it
still holds at 286.

#### Follow-ups filed out of this round

Two of them — **TD-OPT-05b** and **TD-OPT-05f** — were implemented immediately
afterwards, as a separate guard/test-only change with zero IR delta, and are
struck through below. The rest remain open.

| id | what | why not now |
|---|---|---|
| **TD-OPT-05a** | Extend the Pass 1c whitelist to the 23 `define ptr` runtime symbols still in the 91-site `ptr_vs_int` residue (`__vela_malloc`, `vela_fn_type_get_param_type`, `__vela_memcpy`, `fs_cstr_to_string`, `tui_esc_str`, `fs_make_string`, `__vela_mmap_shared_rw`, `__vela_string_data_ptr`) | mechanically identical to what landed; held back only to keep this change's IR diff auditable at exactly 17 symbols |
| ~~**TD-OPT-05b**~~ | ✅ **DONE 2026-08-10.** `vela_call_abi_test` gained the `link` attribute ported from `return_abi_test.bzl`, and `//bootstrap/stage2:t921_call_abi_linked` (`ll_srcs = [":injected_ll"]`, `link = True`, `size = "medium"`) now ratchets the whole-program parameter count at the **measured 3580**. Re-derived independently and confirmed by the target itself. The count is **input-order sensitive**, measured: 3580 in bazel's declared order vs **5593** alphabetical. The 2013-site gap is exactly three families, with every other family moving by ≤ 3: `malloc p0` 37 → 1613, `free p0` 8 → 253, `strlen p0` 16 → 213 — the same first-definition-wins mechanism as the return side's `free` worked example. Per-module is **0** on both `compiler_ll` (316) and `injected_ll` (362), which is exactly why the target exists. Failure was demonstrated by temporarily setting the threshold to 3579 | — |
| ~~**TD-OPT-05c**~~ | ✅ **DONE 2026-08-11. 1552 → 663 (889 of the 963 `void_vs_value` sites), parameter side 3580 → 2800.** As filed this was only half the work, and the filed half would have been a **no-op on its own** — see the dedicated section below. `rt_call_name` landed as specified and `void` joined `rt_declared_ret_ty`'s whitelist, but before this change the bridge emitted **zero `declare void` and zero `define void`** across all 316 modules of `compiler_ll`, so there was no void declaration for any call site to adopt. Closing the family also needed a **void half of Pass 1c** — 30 names in `register_runtime_void_fns` — which the filed description did not mention. New guard: `//bootstrap/stage2:rt_typed_names_test` | — |
| **TD-OPT-05d** | **`int_width` whitelist entry with per-symbol signedness** — `sext` for libc `int` (`__libc_open`/`close`/`lseek`), `zext` only where the C type is unsigned. See the residual table | needs a per-symbol signedness table that does not exist yet; a blanket `zext` is a correctness regression, not a fix |
| **TD-OPT-05e** | **PHASE 2A DONE 2026-08-12 — and the filed premise was wrong a SECOND time, in a new way. `slice` is closed: 663 → 286, 2800 → 2423.** Phase 1's own correction (below) established that `slice` was blocked by a *declaration*, not a definition, and inferred that criterion (c) was therefore what it needed. **Both halves of that inference are wrong.** `slice` *passes* criterion (c) — one declaration cannot disagree with itself — and the actual blocker was the **method lowering path**: `s.slice(a, b)` lowers through `codegen_method_call`, which never consulted `rt_declared_ret_ty`, so **366 of 382** call sites could not adopt the table's return type. Registering `slice` alone takes `t941_return_abi_compiler_ll` from **0 to 366**. Split into **TD-OPT-05n** (the method path, provable zero IR delta, own row) + this (the table entry). Landed here: `register_rt_ptr3` — `register_rt_ptr3ptr` **generalised** to explicit `p0/p1/p2` rather than a duplicate sibling, since its one call site (`vela_str_concat3`) is that shape with three `ctx.ty_ptr` and a sibling would cost 8 lines in a file at its cap — plus the `slice` entry `ptr (ptr, i64, i64)` (`stdlib0/string/string_shims.ll:66`), `expect_names` **49 → 50** (20 ptr / 30 void) and both ratchets, each demonstrated tight at N−1 (285 / 2422). Exactly **ONE** callee name moved in the IR. Header corrections in `typed_abi_rt.vl`: the prefix rule is dead (`slice` is the first BARE entry outside 05c's four io names) and the “`slice` … still fail (c)” sentence is struck. ~~**`bridge/codegen/typed_abi_rt.vl` is now 700/700 — at the hard cap, zero headroom — which makes TD-OPT-05m a hard blocker for phase 2b.**~~ **TD-OPT-05m landed 2026-08-12: the file is 551 with 149 lines of headroom, and the call-side helpers moved to `bridge/codegen/typed_abi_call.vl`. Phase 2b is unblocked on LOC.** | ~~phase 2b (`byte_at`)~~ **DONE 2026-08-12 — own row below.** Both blockers this cell filed were wrong or spent: the criterion-(c) "answer" is that the 45/8 split is not a disagreement, and the `i64 (ptr, i64)` helper is 7 lines. Next: **phase 2c**, `len p0` 818, the last parameter lever |
| **TD-OPT-05e** | ~~**A bridge Pass 1b** (`pre_register_fn_types`), which is what the `slice` family (377 sites) and the bare-name half of `register_runtime_typed_fns` are blocked on~~ **PHASE 1 DONE 2026-08-11, and the filed premise was wrong about which names it unblocks.** `bootstrap/stage2/bridge/codegen/local_fn_defs.vl` gives the bridge a Pass 1b, wired at the `register_runtime_typed_fns_bridge` call site and threaded to `rt_declare` as `local_defs`. **CORRECTED 2026-08-11 by TD-OPT-05h: this row said "wired at both `register_runtime_typed_fns_bridge` call sites in `bridge/codegen/codegen.vl`". There is now exactly ONE, in `codegen_decls`, which moved to `bridge/codegen/codegen_passes.vl`; the other lived in the dead `codegen_file` that TD-OPT-05g deleted.** It is deliberately **not** a port of `pre_register_fn_types`: it collects the LLVM symbol names of bodied top-level `Decl.Fn`s and writes nothing into any `CodegenCtx` registry, so it does not retype what the bridge emits and does not arm the `auto_declare_fn` path P-LIVE-064's last bullet warns a Pass 1b would arm. **Bodied definitions only, never extern declarations** -- overriding those is Pass 1c's purpose (293 of them for the 30 void names over 158 of the 316 modules). Impl/struct methods are excluded because `codegen_fn_decl` mangles them to `Type.method` and no table name contains a `.`. Zero IR delta: all 316 `compiler_ll` modules byte-identical (`a3299742...`), which is expected because `rt_typed_names_test` already asserts no registered name has a bodied definition. New behavioural guard `//bootstrap/tests:t942_bridge_pass1b_ir` pins both directions of the discrimination (demonstrated to fail 3 assertions when `local_fn_defs_contains` is neutered, while the extern-declaration assertions keep passing) **and, since the 2026-08-11 review, the guard's PLACEMENT**: its fixture calls `__vela_thread_yield` from a function declared ABOVE the definition, so moving the guard from before `ctx.register_fn_type` to after it makes `auto_declare_fn` (`bridge/codegen/expr_calls.vl:407-420`) adopt the registered `void ()` and `codegen_fn_decl` hang the i64 body off it — `define void @__vela_thread_yield() { ret i64 0 }`, P-LIVE-070. Measured both ways: 3 assertions fire with the caller first, **all nine pass with the definition first**. That ordering is load-bearing and is commented as such in both the fixture and the BUILD file. **CORRECTION to the filed text:** re-measured, `slice` has **0** bodied `.vl` definitions and exactly one `define ptr @slice(ptr,i64,i64)` in the link -- it was blocked by a single extern *declaration* (`lsp/resolve.vl:16`), which is the thing Pass 1c overrides, not by anything Pass 1b sees. `byte_at` is the same **on the definition side only** (0 defs, one `define i64 @byte_at(ptr,i64)`) and must not be read as the same size of job: `slice` has exactly **1** extern declaration, `byte_at` has **53**, split **45 `-> u64` / 8 `-> i64`**, ~~so it fails criterion (c) in the same way `strlen` (61/5) and `str_eq` (28, 11 `-> bool` / 17 `-> i64`) do. Only `slice` is a one-declaration fix.~~ **CORRECTED 2026-08-12 BY PHASE 2B, and this sentence is the exact claim that row had to refute (see its own note naming "TD-OPT-05e's own row" as a carrier): `byte_at` does NOT fail criterion (c), and neither does `strlen`.** `u64` and `i64` are the SAME LLVM type -- `resolve_vela_to_llvm_type` maps both to `ty_i64` and `codegen_fn_decl` does not read the annotation at all -- so 45/8 and 61/5 are SOURCE-SPELLING differences, not disagreements, and all 127 `byte_at` declarations `compiler_ll` emits are byte-identical. Of the four, only **`str_eq`** genuinely fails (c), because `bool` is `ty_i1`; `strlen`'s real blocker is that it has NO `define` in the link, and `len`'s is two competing `define`s. P-LIVE-074. All four figures measured 2026-08-11 over the gate's 387 files with `check_rt_typed_names.py`'s own classifier (the glob is **389** since TD-OPT-05h and TD-OPT-05m; neither added file declares a table name, so all four stand). The name Pass 1b genuinely makes safe is **`str_eq`** (`types/types.vl:85` is a real bodied `pub fn`) — but **only against the definition hazard**, and ~~it is still not registrable because over the same 387 files (389 post-05h and 05m) it has **28 extern declarations that disagree, 11 `-> bool` against 17 `-> i64`**, so it fails criterion (c) exactly as `slice` and `strlen` do~~ — **CORRECTED 2026-08-12 (phase 2c): the 28/11/17 figures stand and every conclusion drawn from them was beside the point. `str_eq` must not be registered because it is ALREADY RIGHT: 0 sites in both residuals because its own definition wins the link, so an entry is a **+3942-site regression**. Closed as a non-task, TD-OPT-05r; **P-LIVE-077** canonical.** Phase 1 closes one of its blockers and it is the one that never mattered. `len` is blocked by neither: it has **two** `define`s in `injected_ll` disagreeing on the parameter type (`i64 @len(ptr)` at `string/string_shims.ll:19`, `weak i64 @len(i64)` at `runtime/runtime_shims.ll:54`), so phase 2 must resolve which survives the link first (P-LIVE-063: name the order). **That question is answered, and by the same mechanism P-LIVE-071 documents from the other end (added 2026-08-12) — one story, not two.** A `weak` stub against a strong definition always loses: the strong `string_shims.ll:19` wins, confirmed in `velac2_bootstrap` itself (`otool -tvV`: `_len` is the LPS read `ldur x0, [x8, #-0x8]` behind a null and a `<4096` guard, not the stub's `mov x0, xzr`). P-LIVE-071 reaches the identical pair from the *emitter* side — a bare `@len` emitted because a receiver lost its type — and tabulates all four bare shim names (`push` and `set` are silent no-ops because the weak stub is the *only* definition; `get` and `len` are not, because a strong definition wins). Phase 2 should read that table rather than re-deriving link order. See also the "WHAT PHASE 1 ACTUALLY UNBLOCKS" block in `local_fn_defs.vl` | phase 2 -- actually registering the bare names -- is still open, and now has a per-name prerequisite each rather than one shared blocker |
| ~~**TD-OPT-05f**~~ | ✅ **DONE 2026-08-10, and it was worse than filed.** As filed this read "a **missing guard, not a live bug**". The missing-guard half is closed by the new `//bootstrap/stage2:pub_fn_no_new_dupes_bridge_test` over `_BRIDGE_SRCS` (precedent: `struct_lit_layout_bridge_test`), which **passes on its first run** — confirming by machine the hand-check of `typed_abi_rt.vl`'s 8 new top-level names, and more generally that there are **zero** bridge/-vs-src/ `pub fn` collisions today. But the description understated the problem: **the existing `pub_fn_no_new_dupes_test` was itself RED at `cedcd0b`** — one of the 38 baseline failures — reporting **16 false positives**, because it globbed the *union* of `src/**` instead of the compilation unit. 12 `tui_backend_*` come from `backend_ansi.vl` + `backend_ncurses.vl`, both of which `_COMPILER_LL_SRCS` excludes, so neither is compiled; `json_extract_string`, `json_parse_value_at`, `json_skip_array` and `json_skip_object` come from tier1/2/3, of which `_JSON_TIER_EXCLUDE` drops all and `_JSON_TIER_SRCS` adds back exactly one. Fixed by giving it `_COMPILER_LL_SRCS` (cf. `t931_field_getter_compiler_ll`, commit `cfb197d`). It now passes, removing a baseline failure, and the allowlist shrank **19 → 7** (the 12 `json_*` entries were artefacts of the same union). Recorded as **P-LIVE-069** — the third occurrence of this class; the first two, struct-lit and field-getter, both landed in `cfb197d` | — |
| ~~**TD-OPT-05g**~~ | ✅ **DONE 2026-08-11 (with TD-OPT-05h), and the filed description was right about the risk and slightly wrong about the record.** `codegen_file` is **deleted**, not relocated: the whole complaint was that it carried a duplicate copy of the pass sequence, so relocating that trap into the new `bridge/codegen/codegen_passes.vl` would have been worse than leaving it. Deadness proved mechanically, not by grep. **All figures re-measured 2026-08-12 by rebuilding `04d9756`'s source, because the first draft of this row mixed two corpora and was off by one:** it said "333 of the **362** modules", but 362 is `:injected_ll` (the set `t941_return_abi_linked` links), a *different* target. At `04d9756`, `:seed_ll` was **287** modules and `:seed_injected` **333** (287 bridge-unit modules + 46 runtime); `codegen_file` occurred in `:seed_ll` **exactly once**, as its own `define linkonce_odr ptr @codegen_file(ptr, ptr)`, with **zero** `call` sites, and after declaration injection **332 of the 333** carried a blanket `declare ptr @codegen_file(ptr, ptr)` — every module *except* the definer, which is how injection works — with still **zero** `call`s. Today it appears in **0** of the 288 `:seed_ll` and **0** of the 334 `:seed_injected` modules, and `nm bazel-bin/bootstrap/stage2/velac2_bootstrap` has no `_codegen_file` (it does have `_codegen_decls` and `_pre_register_enum`). So the row's "nothing in the bridge source set calls it" was correct. **What the row got wrong:** it said "Both are kept, because `register_runtime_typed_fns_bridge` is idempotent" — idempotence was never the reason the dead one could be kept; it had no caller, so it never ran at all. Consequence for the docs: **every claim that Pass 1b or Pass 1c is "wired at BOTH call sites" is now false** — there is exactly one, in `codegen_decls`. Swept in this change: `bridge/codegen/typed_abi_rt.vl`, `bridge/codegen/local_fn_defs.vl`, `bootstrap/stage2/BUILD.bazel` (the `codegen_helpers.vl` exclusion reason no longer names a bridge `codegen_file`), TD-OPT-05e's row and the TD-OPT-05 "What was fixed" section above, `.agents/stage2/pitfalls-live.md` P-LIVE-066 and P-LIVE-070, `docs/stage2/STATUS.md`, `docs/stage2/NEXT_SESSION.md`. **Zero IR delta, and the evidence that shows it is the SEED-side one** — see TD-OPT-05h's row for the full statement and for why the `compiler_ll` digest cannot carry this claim (it holds 0 of 316 bridge modules). For 05g specifically: `codegen_file` is one of exactly **three** `define`s that leave `bootstrap_stage2_bridge_codegen_codegen.ll`, the whole-module diff is **266 deleted / 0 added**, and the other **121** `define`s in that module are byte-identical. Corroborating: same `a3299742…` `compiler_ll` digest, `diff -rq` silent against the pre-change tree, 346 modules clean under `llvm-as` 22.1.3, 663 / 2800 unmoved, 791 tests / 747 pass / 37-entry failure list byte-identical | — |
| ~~**TD-OPT-05h**~~ | ✅ **DONE 2026-08-11 — 700 → 661.** `bridge/codegen/codegen_passes.vl` (new, **135 LOC — 21 code, 111 comment, 3 blank**) takes `codegen_decls` and `codegen_target_ty_size`; `codegen_file` was deleted with it (TD-OPT-05g). `bridge/codegen/codegen.vl` is **661 — 483 code, 111 comment, 67 blank**, down from 700 = 523/106/71. `pub struct CodegenCtx` and its 40 methods are 545 of those lines (`:56-600`) and did **not** move. **CORRECTED 2026-08-12 after review — the reason first given here was fabricated and is retracted.** This row said "velac1 supports inherent methods only when written inside the struct body (Subset 1)", so "~600 LOC is the practical floor" and "DEC-126's 500-LOC target cannot be met without a language change". **Measured: velac1 accepts a cross-file `impl CodegenCtx` perfectly well.** **The full measurement, the four-shim hazard table and the reproduction recipe are in P-LIVE-071 (`.agents/stage2/pitfalls-live.md`), which is the single canonical statement — read it there, and do not re-derive it from this row.** In brief: the split compiles and links and is a **silent miscompile** — the field loses its `List<T>` type, **32 of the 35** `<field>.push(v)` sites become the no-op bare `@push`, ten of the forty methods then record nothing, and no gate counts it — and the one rescue a reader will reach for, duplicating the `struct` declaration into both files, restores all 35 `@List.push` and then **fails to link**. So the conclusion "the block stays, 500 is not free" survives, but it is a *cost* conclusion, not an impossibility: a real split has to rewrite every `<field>.push(v)` as `List.push(<field>, v)` first (the same workaround as the `.len()` → `List.len(x)` sweep, P-LIVE-013), move `CodegenCtx.new`'s struct literal out of the same-file exemption `scripts/check_struct_lit.py` grants it, and put **208** today-intra-module `CodegenCtx.*` call sites onto the cross-module path `t921`/`t941` score — **197 accessor + 10 method-to-method + 1 `CodegenCtx.__alloc`**; the first draft of this row split the 208 as "197 accessor, 11 method-to-method", which double-counted the allocator as a method. Not attempted here; not mechanical; not impossible. **The row's other suggested seam — lifting the three inline `test` blocks — was deliberately NOT taken**: they test `CodegenCtx` (type resolution, symbol table, scope depth), which stays, so filing them under a passes file would mis-place them and a third file for 39 lines is churn. Headroom is now **39** lines, which is thin; the next structural change to this file has to address the struct body itself. No BUILD edit was needed — `_BRIDGE_SRCS` globs `bridge/**/*.vl` — but the file-count comments did need one: `BUILD.bazel`'s bridge inventory said **13** while the tree held 14 (TD-OPT-05e phase 1 added `local_fn_defs.vl` without updating it) and is now 15, and `rt_typed_names_test.bzl`'s canonical glob figure went **387 → 388**. **Zero IR delta — and the evidence for it is SEED-side, not the `compiler_ll` digest. Corrected 2026-08-12: this row (and 05g's, and `NEXT_SESSION.md`'s tree-state header) led with the digest, which for *this* change is true but structurally incapable of detecting a regression.** `_COMPILER_LL_SRCS` is `glob(["src/**/*.vl"])` plus `src/main.vl` and the json tier; it never globs `bridge/**`, so `compiler_ll` contains **0 of 316** bridge modules (verified: `ls bazel-bin/bootstrap/stage2/compiler_ll/*.ll \| grep -c bridge` = 0, and no `codegen_passes`/`local_fn_defs`/`typed_abi_rt` module exists in it). ~~A bridge-only change cannot move that digest whatever it does to the bridge.~~ **CORRECTED 2026-08-12 (TD-OPT-05m): that sentence over-generalises and is false.** What is true is the *source*-glob point above: no bridge module's TEXT is in `compiler_ll`. But `compiler_ll` is what `velac2_bootstrap` EMITS, so a bridge change that alters emitted IR moves the digest — TD-OPT-05e phase 2a is a bridge-only edit and took it `a3299742…` → `e73ca15f…`. For a bridge change the digest is therefore a real behavioural check, and TD-OPT-05m leads with it. It remains true that for *this* change (05h) the seed-side evidence is the sharper one. **The load-bearing evidence is byte-identity of the moved functions on the seed side**, which `codegen_passes.vl`'s own header already states correctly and is the place to re-derive from: recompiled by the same velac1 with the same `--typed-abi --func-types bazel-bin/bootstrap/stage2/seed_func_types.tsv`, `codegen_decls` (**3373 bytes**) and `codegen_target_ty_size` (**404 bytes**) are byte-identical before and after the move, **register numbering included**; `codegen.ll`'s whole-module diff is **266 deleted / 0 added** — pure excision — with exactly three `define`s leaving (`codegen_decls`, `codegen_target_ty_size`, `codegen_file`) and all **121** survivors byte-identical. That check *would* fail on a real regression. Corroborating, in that order: the `compiler_ll` digest unmoved, `diff -rq` silent, `llvm-as` 346/346, 663 / 2800 unmoved, the 37-entry failure list byte-identical. The digest recipe is still worth recording because a bare hash nobody can reproduce is not evidence: `cd bazel-bin/bootstrap/stage2/compiler_ll && shasum -a 256 *.ll | shasum -a 256` = `a3299742736ab188c8e6772adb9da5e74407b08be47d19b0635bbeb392f7797e` — per-file sha256 in basename-sorted order, then a digest of that listing. The plausible "hashes only" variant (`| awk '{print $1}' | shasum -a 256`) gives `df0f6eb1…` and `cat *.ll | shasum -a 256` gives `15f3ad0b…`; neither is a regression. | — |
| **TD-OPT-05i** | **No test fixture for `rt_declared_ret_ty`'s fallback whitelist.** The aggregate / `f32` / indirect-callee / non-function fallbacks are asserted in comments, not pinned by anything. A `check_return_abi`-style self-test (cf. `check_return_abi_selftest.py`) over a hand-written `.ll` would have caught the `void` case before review | needs a new self-test harness shape; the `void` case was caught by review instead |
| **TD-OPT-05j** | **A `bootstrap/tests/velac2/` case interpolating a bool literal**, to give `interp_to_string`'s bool arm any coverage at all — it has **0** call sites in `compiler_ll` (316 modules) and `stdlib_ll_raw` (30), so no gate and no corpus touch it | a new test case, not a compiler change |
| **TD-OPT-05k** | **`//bootstrap/tests:t524_executor_mt` is ~47% flaky** at baseline (P-LIVE-068: 8/15 pass at `481c706`, 10/15 with this change). Deliberately not fixed here: changing the stress assertion from a fixed spawn count to `spawned == completed and active == 0` is a test-semantics change deserving its own review, and `flaky = True` would mask real nondeterminism | see P-LIVE-068 |
| **TD-OPT-05l** | **The 19 bare stdlib-shim void names** — `conf_buf_set` 9, `net_exit` 8, `tui_move_cursor` 7, `abi_set_fn_ret` 5, `stackless_pre_stack_set` 5, `conf_buf_set_str` 4, `net_sleep_ms` 4, `fs_buf_store_byte` 3, `fs_buf_free` 2, `tcp_store_byte_at` 2, `abi_set_typed` 2, `fs_libc_free` 1, `udp_store_byte_at` 1, `conf_fclose` 1, `tui_clear_screen` 1, `tui_enter_raw_mode` 1, `tui_hide_cursor` 1, `tui_show_cursor` 1, `tui_exit_raw_mode` 1 = **59 sites**. All 19 were audited to the same standard as the 30 that landed: a single `define void` in a hand-written runtime `.ll`, zero bodied `.vl` definitions anywhere under `src/`/`bridge/`, and one declaration shape each. Adding them is 19 lines in `register_runtime_void_fns` | mechanically identical to what landed, and held back for the same reason TD-OPT-05a was: to keep this change's IR diff auditable. Each name also costs 316 unused `declare` lines, which is why the cutoff was drawn at a family's site count rather than "register everything that passes" |
| ~~**TD-OPT-05m**~~ | ✅ **DONE 2026-08-12 — 700 → 551, and the seam this row proposed was the wrong one.** `bridge/codegen/typed_abi_call.vl` (new, **265 LOC — 43 code / 216 comment / 6 blank**; this row said 248 = 43/199/6, which was already 17 comment lines stale when written — re-measured from `git show HEAD:` during TD-OPT-05e phase 2b) takes the CALL side of the typed-ABI rule: `rt_declared_ret_ty`, `rt_call_name`, `rt_result_to_native`, their ~87-line PRECONDITION block and the `declare` histogram. `bridge/codegen/typed_abi_rt.vl` is **551 — 119 code / 394 comment / 38 blank**, down from 700 = 162/496/42, and keeps Pass 1c: `rt_declare`, the nine `register_rt_*` helpers, `register_runtime_typed_fns_bridge`, `register_runtime_void_fns` and all 50 registered names. **551 is over the 500 target and is stated as such rather than claimed as met** — same situation as `bridge/codegen/codegen.vl` at 661 (TD-OPT-05h) for a different, documented reason. Here the reason is that the surviving file is 394 lines of comment against 119 of code: the remaining prose is the criteria that license each of the 50 names into the table, and it belongs beside the table. Headroom **149**, which is what TD-OPT-05e phase 2b needed. **WHAT THIS ROW GOT RIGHT:** that the growth is comment, not code (of TD-OPT-05e phase 1's 93 added lines, 92 were comment), and therefore that a useful split has to move a prose block. **WHAT IT GOT WRONG:** the seam it named. It proposed `register_runtime_void_fns` + the four `register_rt_void*` helpers into `typed_abi_rt_void.vl` and dismissed that itself as moving ~55 code lines and no prose — correct, and it did not name the seam that does work. The `void` half is not separable from the `ptr` half in any case: they share `rt_declare`, they are one pass behind one `abi_is_typed()` gate, and `register_runtime_void_fns`'s own comment says calling it from anywhere else would skip that gate. **THE SEAM TAKEN, and why it is a real boundary and not a line count:** what stays is *the signature table* — what the bridge declares and on what evidence — and what moves is *how a call site reads a return type back off one of those declarations*. Three measured properties, each verified in this change rather than transcribed: (i) the ~87-line PRECONDITION block documents exactly those three functions and nothing else, so it moved with them, which is what this row demanded; (ii) the **extern declarations divide with ZERO overlap** — counted per name over both line ranges before the move and again after: `LLVMAddFunction`, `LLVMGetNamedFunction`, `abi_is_typed`, `vela_make_fn_type_typed` are used only by the table (1/1/1/8 uses) and `LLVMGlobalGetValueType`, `LLVMGetReturnType`, `LLVMIsAFunction`, `LLVMBuildPtrToInt`, `LLVMBuildZExt`, `LLVMBuildBitCast`, `LLVMConstInt` only by the call side (1/1/1/1/4/1/1); neither half inherited a declaration it does not call; (iii) the coupling that remains is one-directional and is documented at both ends — the PRECONDITION's clauses (b) and (c) are claims about what the table registers, so both files cross-reference, per the `codegen_passes.vl` precedent and P-LIVE-060's rule. **Zero IR delta.** `compiler_ll` digest **unmoved at `e73ca15f5ed035873b6e4162203496c3af6bbe106f00782662b890c624e22d97`** (recipe: `cd bazel-bin/bootstrap/stage2/compiler_ll && shasum -a 256 *.ll | shasum -a 256` — per-file sha256 in basename-sorted order, then a digest of that listing; the `cat *.ll` variant gives a different value and is not a regression). **For this change the digest IS load-bearing, unlike TD-OPT-05h's** — that row's “a bridge-only change cannot move that digest” is about the SOURCE glob, and is refuted as a general claim by TD-OPT-05e phase 2a, which moved it from a bridge-only edit. `compiler_ll` is what `velac2_bootstrap` EMITS, so a behavioural change to Pass 1c or to the call helpers shows up in it. Seed-side corroboration, the TD-OPT-05h recipe: recompiled by the same velac1 with the same `--typed-abi --func-types bazel-bin/bootstrap/stage2/seed_func_types.tsv`, `typed_abi_rt.ll`'s whole-module diff is **478 deleted / 0 added** — pure excision — with exactly three `define`s leaving and all **11** survivors byte-identical; `rt_declared_ret_ty` is byte-identical (6303 bytes) in its new module. `rt_call_name` and `rt_result_to_native` are byte-identical **except for the `@.vstr.N` index** (`.51-.57` → `.1-.7`), which is a per-module private-constant counter with identical payloads — filed as **P-LIVE-073**, because TD-OPT-05h's “byte-identical, register numbering included” standard only held there because those two functions happened to contain no string literal. **New module is genuinely in the unit, checked three ways** (a file that is not would give the same byte-identical result while the moved functions resolved to nothing): `bazel query 'labels(srcs, //bootstrap/stage2:seed_ll)'` lists it; `bazel-bin/bootstrap/stage2/seed_ll/bootstrap_stage2_bridge_codegen_typed_abi_call.ll` exists with the three `define linkonce_odr`s; `nm bazel-bin/bootstrap/stage2/velac2_bootstrap` has `_rt_declared_ret_ty`, `_rt_call_name`, `_rt_result_to_native`. **No BUILD edit needed** — `_BRIDGE_SRCS` is `glob(["bridge/**/*.vl"])`; only comments changed there. **No new H-S2-001 surface** — the three names were already `pub` and are moved, not added; `//bootstrap/stage2:pub_fn_no_new_dupes_bridge_test` green. `scripts/check_rt_typed_names.py` needed no change: its `--table` still points at `typed_abi_rt.vl` and all 50 `register_rt_*` calls stayed there — **50 names (20 ptr / 30 void), now 389 scanned files**, 638 declarations, 0 definitions, 344 void declarations all agreeing. **The two documentation fixes this row was holding are landed**, both in the PRECONDITION block's new home. (i) The `declare` histogram gains its measured current row — `after 05n+05e-2a  7301 i64 / 7209 ptr / 9480 void`, with `noalias ptr` re-measured at **189** and still counted separately — and the `<- STALE, see 05m` marker on the 05c row is removed. All four numbers re-measured over `bazel-bin/bootstrap/stage2/compiler_ll/*.ll`, 316 modules, and the four shapes are **exhaustive** (7301 + 7209 + 189 + 9480 is every `declare` in the corpus), which is new: the row now says so, so a future reader knows it is not a selection. The delta is annotated — `slice` puts `declare ptr @slice(ptr, i64, i64)` in all 316 modules (+316 ptr) against 78 modules that had carried an all-i64 extern decl (−78 i64), and 0 `declare i64 @slice` survive. (ii) The criterion-(c) note goes in `typed_abi_rt.vl`'s header, immediately after the `slice` (c) bullet, because that is where (c) is defined and where `slice` is claimed to pass it: `rt_typed_names_test` compares declared return types for the 30 `void` names ONLY (`check_rt_typed_names.py:366`), deliberately, per P-LIVE-059 — so `slice` passing (c) is a hand count of one declaration that no build re-checks, and what actually holds it is criterion (a) (0 definitions over 389 files, every build, plus Pass 1b per file) and (b), the artifact. P-LIVE-066's 05c update says not to admit a bare name without extending the gate; that was not done, so `slice` is **no worse guarded than the other 19 ptr entries but does not pass a checked criterion**, and the header now says so instead of listing (c) as satisfied. The sentence two paragraphs down that read “Criteria (a) and this third one are machine-checked” is corrected to scope the third to `void`. **Sibling LOC re-measured in passing** and two filed figures were stale: `bridge/codegen/local_fn_defs.vl` is **252 = 29/219/4** (this row said 249 = 29/216/4; it grew 1 comment line here and was already 2 over) — **re-measured 2026-08-12 (phase 2c): it was **255 = 29/222/4** at `5eceaed`, i.e. this figure was already 3 stale, and phase 2c's rewrite of its `str_eq` block leaves it at **253 = 29/220/4**. Nowhere near a cap; recorded because this workstream records sibling LOC when it moves**, and `bridge/codegen/codegen_passes.vl` is **135 = 21/111/3**, unchanged. `bridge/codegen/expr_calls.vl` is unchanged at **534 = 377/128/29** — still over the 500 target, still the second file in `bridge/codegen/` past it; the three edits it and `expr_strings.vl` took here were one-for-one line replacements precisely so the `rt_call_name` census's eight cited line numbers stay valid, and they were re-verified line by line afterwards. Bridge overlay: **16 files / 5773 LOC** (was 15 / 5673; `STATUS.md` said 5578, itself stale by 95 before this change). | — |
| ~~**TD-OPT-05e phase 2b**~~ | ✅ **DONE 2026-08-12 — `byte_at` closed, 2423 → 1387 on the parameter side, and BOTH of the blockers this row carried for three filings dissolved under measurement.** Landed: `register_rt_i64_2` (the table's first non-`ptr`/non-`void` return kind, 7 lines) plus the entry `i64 (ptr, i64)` (`bootstrap/stage1/stdlib0/string/string_shims.ll:43`), `expect_names` **50 → 51** (20 ptr / **1 i64** / 30 void), and `t921_call_abi_linked` **2423 → 1387**, demonstrated tight at 1386. `t941_return_abi_linked` **unmoved at 286**, demonstrated tight at 285 — that is the check that this is a parameter-side entry: `byte_at`'s real `define` returns `i64`, so `rt_declared_ret_ty` resolves it to `ctx.ty_i64` via its whitelist arm and, identically, via its fallback, and TD-OPT-05n bought this name nothing on the return side. **THE CRITERION-(c) CLAIM WAS A MEASUREMENT ARTEFACT.** "53 declarations, 45 `-> u64` / 8 `-> i64`, fails (c)" was carried by TD-OPT-05e's own row, by `typed_abi_rt.vl`'s header, by `BUILD.bazel` and by P-LIVE-066, without anyone asking what the split *means*. It means nothing at the ABI: `CodegenCtx.resolve_vela_to_llvm_type` (`bridge/codegen/codegen.vl:472`) maps `i64` and `u64` to the **same** `self.ty_i64`, and `codegen_fn_decl` never reads the annotation at all — `const ret_ty = ctx.ty_i64`, `decl.vl:96`. Measured over the artifact rather than argued: all 53 spell p0 `s: string`, and every one of the **127** `byte_at` declarations `compiler_ll` emits is the byte-identical `declare i64 @byte_at(i64, i64)`, from both spellings. **Review added the strongest form of the refutation, which this change had missed:** `build_and_register_typed_fn_type` (`bridge/codegen/decl.vl:231`) *does* read the annotation, and for **either** spelling registers `i64 (ptr, i64)` — identical to the Pass 1c entry — so the refutation survives the one path that reads it. Compare `str_eq`'s 11 `-> bool` / 17 `-> i64`, which **is** a real disagreement, because `bool` is `ctx.ty_i1`. **`strlen` has since been re-measured too (66 declarations = 61 `u64` / 5 `i64`, 0 bodied definitions) and does NOT fail (c) either** — three of the four names the criterion was ever invoked against turn out to pass it; `strlen`'s real blocker is that it has **no `define` in the link at all** (`strlen p0: declared=i64 passed=ptr [declare]`, and it moves 16 → 213 between link orders). **Generalised lesson: criterion (c) is a claim about LLVM types, so normalise the spelling before comparing — P-LIVE-074, same family as P-LIVE-062's `i8*`/`ptr`.** **THE GATE HAD A FAIL-OPEN HOLE. THE FIRST FIX CLOSED ONLY THE `i64` INSTANCE; THE CLASS IS CLOSED NOW.** `check_rt_typed_names.py`'s `_REGISTER_CALL_RE` was `register_rt_(ptr|void)\w*`, which `register_rt_i64_2` does not match. With `expect_names` left at 50 that prints `PASS: … all 344 declarations of its 30 void names agree` over a table of 51. The first fix added `i64` to the alternation and asserted the alternation against `_KIND_RETURN_SPELLINGS` — **two internal lists, which is not where the hole is.** Review demonstrated the general case: add `register_rt_i32_2(ctx, "str_eq", ..)` beside `byte_at`, keep `--expect-names 51`, and an alternation-based pattern reports `51 names … PASS`, rc 0 — one entry invisible, one new, **count unchanged**, so the author never even sees a number to bump, while `str_eq` (real bodied definition at `src/types/types.vl:85`, 11 `bool` / 17 `i64`) is registered over it in silence. Reproduced. Fix: the pattern is now `\bregister_rt_(\w+)[ \t]*\([ \t]*ctx[ \t]*,` — it enumerates nothing — and `resolve_kind()` maps the captured suffix to a kind by longest known prefix, with `parse_table` **hard-failing** on an unrecognised one. Verified over the real table: **51 matches, 0 unrecognised, no false hits**; the 9 `fn register_rt_*(ctx: &mut CodegenCtx, ..)` definitions and the 12 in-comment mentions all still miss, because `ctx[ \t]*,` requires `ctx,` and a definition has `ctx:`. So the widening costs no precision and there is no longer any way to add a kind silently. Criterion (c) also now runs for **every kind except `ptr`** against a per-kind set of allowed source spellings (`void` → `{void}`, `i64` → `{i64, u64}`), deliberately **not** derived from `resolve_vela_to_llvm_type`, whose unrecognised-name fallback also lands on `ty_i64` and would silently accept `fn byte_at(..) SomeType`. `byte_at` is therefore **the first table entry passing a MACHINE-CHECKED criterion (c)** — what P-LIVE-066's 05c update demanded and `slice` never got; `slice` and the other 19 `ptr` entries still rest on (a) and (b). Self-test **28 → 38 cases + 3 direct assertions**: the u64-is-fine case (which stops a future "tightening" turning the real gate red on 45 innocent declarations), `bool`/`string`/unknown-type/unannotated disagreements, a bodied `i64`-name definition, an end-to-end unknown-kind table run **at the unchanged `--expect-names`** asserting the failure names the kind and is *not* reported as a count mismatch, and — structural — an assertion that the pattern **matches a kind it has never heard of** (`register_rt_zzz9`) with `resolve_kind` returning `None`. That last replaces the two-internal-lists assertion and is verified load-bearing: re-narrowing the pattern to the alternation fails the self-test on its second line. P-LIVE-075. **TARGET ISOLATION: THE PROSE INVARIANT IS NOW A MACHINE GUARD, AND THE FIRST CUT MISSED THE RULE THAT MATTERED.** `byte_at` is defined by all five bare-metal crt0s at `i16` (avr), `i32` (arm32) and `i64` (aarch64/x86_64/riscv64), all taking `i64` at p0 — a **width** mismatch plus ptr-vs-i64 against the host's `i64 (ptr, i64)`, where the crt0 `println`/`eprintln` mismatch the table already documented is only void-vs-value. `len` has the identical split. The bridge's Pass 1c has **no bare-metal guard and structurally cannot have one** (`CodegenCtx` has no `target_flags`), so the safety is a property of the build graph. Verified: all **17** `vela_qemu_test`/`vela_cross_test` targets carry `compiler = "//bootstrap/stage2:velac2"`, whose Pass 1c is behind `not codegen_target_is_bare_metal`; **no crt0 is reachable from `deps()` of any of the 28 `compiler = velac2_bootstrap` targets** and none sets a `target`. Converted to analysis-time `fail()`s in the new `bazel/rules_vela/bootstrap_target_isolation.bzl`. **Two absolutes in the first cut of that file were FALSE and had been copied into four places:** "the ONLY two rules that link a crt0" — `vela_cross_test` has no `runtime` attribute and links nothing; and "the ONLY two that pass `--target` to a compiler" — `cli_test.bzl:87` passes one, quite apart from the guard's own second function existing *because* `defs.bzl` rules can, which made the claim self-contradicting. Replaced by a measured census (`grep -l '\"compiler\": attr' bazel/rules_vela/*.bzl`, three properties per rule, and beware the clang `--target=$VELA_CROSS_TARGET` decoy in `defs.bzl`/`test.bzl`): **`vela_qemu_test` is the only rule whose instances link a crt0** (`rdeps` of the five crt0 targets returns 16 `vela_qemu_test` labels and nothing else); three rules hand the compiler a `--target` unconditionally (`vela_qemu_test`, `vela_cross_test`, `vela_cli_test`); and **seven** have a free-form `compiler_flags` (`vela_compile`, `vela_library`, `vela_project`, `vela_ir_test`, `vela_test`, `vela_multi_test`, `vela_qemu_test`). **All are now hooked: 9 distinct rules across 6 rule files. The first cut hooked 5 of the 9 in 3 files** (`vela_qemu_test`, `vela_cross_test`, and `defs.bzl`'s three), missing `vela_cli_test`, **`vela_ir_test`**, `vela_test` and `vela_multi_test`. **`vela_ir_test` was the uncovered rule and is the exact intersection of both risks:** the **only** `--target`-in-`compiler_flags` uses anywhere in the tree are six `vela_ir_test` targets (`bootstrap/tests/BUILD.bazel:2093, 2109, 2127, 2143, 7193, 7208`), **and** `//bootstrap/tests:t942_bridge_pass1b_ir` is a `vela_ir_test` with `compiler = velac2_bootstrap` — the tree's only such compile edge outside `defs.bzl`, and a fixture that exists to pin bridge behaviour, so adding a `--target` to it is a plausible next edit. It was silently accepted. `vela_test`/`vela_multi_test` are hooked for symmetry, not a live risk (same two attributes, so the same edit is expressible, and the predicate is a no-op unless the compiler is the bridge). Also recorded: **a 32-bit HOSTED triple is a hazard with no crt0 involved**, because `src/` sizes its native integer with `codegen_target_ptr_bits` while the bridge hard-codes `ctx.ty_i64` — which is why the flag check rejects every `--target`, not just bare-metal ones. Probes, all demonstrated then reverted: `compiler = velac2_bootstrap` on `t700_avr_hello` fails analysis; `compiler_flags = ["--target", …]` on `compiler_ll` and on `t942_bridge_pass1b_ir` fail analysis; the same flag on `selfcompile_ll` (compiled by `velac2`) and the six existing `vela_ir_test` `--target` uses analyse **clean**, which is required. **A `genquery` test was tried first and rejected:** its `scope` must be a concrete label list, so the guard's universe — exactly the thing that must not rot — would be hardcoded (P-LIVE-069). Note also that the invariant is **not** "no target depends on both `velac2_bootstrap` and a crt0": all 17 cross targets *do*, because `velac2` is built by `velac2_bootstrap`. It is about the **compilation** edge. P-LIVE-076. **Isolation also confirmed from the emitted IR, three widths:** a probe declaring no table name (so Pass 1c is the only possible source) compiled by `velac2` gives `declare i64 @byte_at(ptr, i64)` on the host, `declare i16 @byte_at(i16, i16) addrspace(1)` under `--target avr-atmel-none` and `declare i64 @byte_at(i64, i64)` under `--target aarch64-none-elf` — each matching its crt0's `define` exactly. **IR diff, exactly one name:** `declare` lines 24179 → 24368 (+189) and **two shapes move, both `byte_at`** — −127 `(i64, i64)`, +316 `(ptr, i64)`, zero of the old shape surviving; **all 1066/1066** call sites move p0 `i64` → `ptr`; **zero** call return types change anywhere in the 316 modules (the whole `call <ty> @<name>(` census is byte-identical, which is the return-side no-op made mechanical); and the instruction delta is **one opcode** — `inttoptr` 19601 → 20667, **+1066**, nothing removed. Total line delta +1444 = 1066 instructions + 189 `declare`s + 189 blank lines. **No site-count gap, unlike phase 2a's 341-vs-382:** every one of the 1066 p0 operands is an SSA register (`i64 %…`) before and after, never a folded string-literal constant expression. **The 1066-in-`compiler_ll` vs 1036-in-the-linked-module gap is NOT `linkonce_odr` dedup** — that was this change's first (wrong) attribution and review corrected it. Measured: all 30 lost sites are in **`internal`, i.e. module-private, functions that `llvm-link` drops as unreferenced**, **zero** of them `linkonce_odr`. Ten functions lose sites; `str_has` alone is 8 internal copies → 1 and 16 sites → 2, and the other nine (`find_next_section`, `str_eq_impl`, `ends_with`, `_aead_hex_to_buf`, `join_path`, `rbe_escape_json`, `hash_fnv1a_seeded`, `fs_last_byte_pos`, `__cgi_caps_find_semi`) go to 0 defs outright. A property of dead private copies, not of methods or of ODR merging. `declare` histogram **7301 → 7490 i64**, with `ptr` 7209, `noalias ptr` 189 and `void` 9480 **all unmoved** — the shape that distinguishes a parameter entry from `slice`'s return entry; a `ptr` delta would have meant something other than p0 changed. Digest `e73ca15f…` → `a17dd8c9…`. 346 modules clean under `llvm-as` 22.1.3. Per-module gates 0/0 with the cross-module DECLARATION-WRONG families still pinned at 5. Both link orders moved by the same 1036 (bazel 2423 → 1387, alphabetical 4436 → 3400), mirroring `slice`'s 377-in-both; the return side is unmoved in both orders (286 / 529). 791 tests / 747 pass / 37-entry failure list byte-identical; all 17 cross/QEMU green. **LOC.** The first cut took `typed_abi_rt.vl` 551 → 686 — spending **135 of the 149 lines TD-OPT-05m bought**, 136 of 144 added lines being comment, in the commit right after the split filed to fix exactly that. Both reviewers said another split was the wrong prescription **because the prose was duplicated**, so a split yields two files with the same problem: the crt0 width table, the 45/8 refutation and the false "only rules that pass `--target`" sentence each existed in 3–5 copies across `.vl`, `.bzl`, this file and `pitfalls-live.md`, and that duplication is the direct cause of the four-copy error above. So the pass taken was **de-duplication, not relocation**: the P-LIVE entries and `bootstrap_target_isolation.bzl` are canonical and the in-source blocks are now pointers. `typed_abi_rt.vl` **686 → 639** (127 code / 472 comment / 40 blank), **61 lines under the 700 cap** and 88 under where the first cut left it. `resolve_vela_to_llvm_type` is now mentioned **0** times in that file, against 4 before. `typed_abi_call.vl` **265 → 280** (43/231/6) — note the baseline is **265**, not the 248 TD-OPT-05m's row records, which was already 17 comment lines stale when written; both carriers corrected. | **phase 2c turned out to be a NON-TASK and is closed as TD-OPT-05r** — it was queued as "register `str_eq`", and `str_eq` is **0** of this row's 1387 in both link orders because its own `define` wins the link and the call sites already match it; an entry is a **+3942-site regression** (TD-OPT-05r, P-LIVE-077). The real remaining lever is `len`, 818 sites — now **TD-OPT-05t**, filed on its own. Its blocker is real and is *not* criterion (c): `len` has **two** `define`s in the link disagreeing on p0 (`i64 @len(ptr)` strong at `string_shims.ll:19`, `weak i64 @len(i64)` at `runtime_shims.ll:54`). P-LIVE-071 resolves the order — strong beats weak — but the weak stub is a *wrong-semantics* LPS read for a non-string receiver, so registering `ptr` on p0 is only correct for receivers that really are strings. Two follow-ups filed below: **TD-OPT-05p** (a TSV of per-name evidence, which would make criterion (b) machine-checked for the first time) and **TD-OPT-05q** (the table-vs-mechanism seam, if a code split is ever needed) |
| ~~**TD-OPT-05e phase 2c**~~ / **TD-OPT-05r** | ❌ **NON-TASK, established by measurement 2026-08-12, and this row is the DEBT RECORD -- P-LIVE-077 is canonical for the evidence and is the only other place the before/after pair is written down.** Phase 2c was queued as "register `str_eq`" and the first measurement ended it: **`str_eq` does not appear in either residual at all** -- 0 of `t921_call_abi_linked`'s 1387 and 0 of `t941_return_abi_linked`'s 286, in **both** link orders. It has **1971** call sites in the linked module and **1992** in `compiler_ll`, every one `call i64 @str_eq(i64, i64)`, and every one **matches its callee**, because the strong `define i64 @str_eq(i64 %0, i64 %1)` from `src/types/types.vl:85` beats the runtime's `define linkonce_odr i64 @str_eq(ptr, ptr)` (`stdlib0/runtime/string_ops.ll:223`) **order-independently** — alphabetically the `linkonce_odr` one is input **#15** and the strong one **#332**, so it is seen 317 modules earlier and still loses, which falsifies "first definition wins" directly. **Counterfactual, measured in-tree at `5eceaed` and reverted:** `t921_call_abi_linked` **1387 → 5329**, i.e. **+3942 = 2 × 1971** -- the delta is the durable figure, the pair goes stale when TD-OPT-05t moves the 1387 baseline -- with `t941_return_abi_linked` unmoved at 286, **both per-module gates still green at 0** (the damage is only visible after linking), and the digest `a17dd8c9…` → `c5ddd28a…` and back on revert. `rt_typed_names_test` refuses it on **two** criteria, (a) 1 definition and (c) 11 of 28 declarations spelling the return `bool` -- but with `--expect-names` left at 51 its *first* message is `registers 52 names, expected 51`, the misleading count failure P-LIVE-075 warns about, seen live. **The criterion-(c) failure is real, machine-checked, and NOT the reason** -- it is the third wrong reason this name has been refused for, after "bare-name/Pass 1b" and "criterion (c)". **The real defect is the duplicate definition, and it is not one of TD-DUP-01's seven** -- see the scope-gap section on that row. **What IS real about the 11-`bool`/17-`i64` split, and is the one thing here that is NOT in P-LIVE-077's remit as a lesson:** nothing in the bridge (all 182 declarations `compiler_ll` emits are byte-identical, `codegen_fn_decl` hard-codes `ctx.ty_i64`), but velac2 *does* read the annotation -- `velac2 --emit llvm-ir` on `src/checker/infer.vl` gives `declare i1 @str_eq(ptr, ptr)` with `call i1` sites and on `src/parser/parser.vl` `declare i64 @str_eq(ptr, ptr)`; each module is self-consistent, they disagree with each other, and both disagree with the winning `define` on the parameters. The two test-corpus guards already count 2 sites each of the return half. **Nothing links and scans `selfcompile_ll`, so the size of that on velac2's own output is unmeasured** -- that is the follow-up worth having, and a Pass 1c entry is not it and could not touch it | ❌ closed as a non-task. Do not re-queue this name. If a fourth filing appears, it will be because someone read the criterion-(c) sentence and not the site count |
| **TD-OPT-05t** | **`len` — the one real remaining parameter lever, 818 of 1387 (59%), and it needs its own task.** Filed separately from phase 2c because it is the *only* thing phase 2c's queue should have contained. Its blocker is real and is neither Pass 1b nor criterion (c): `len` has **two** `define`s in the link disagreeing on p0 — strong `i64 @len(ptr)` (`stdlib0/string/string_shims.ll:19`) and `weak i64 @len(i64)` (`stdlib0/runtime/runtime_shims.ll:54`) — and the strong one wins (P-LIVE-071, re-confirmed order-independently in phase 2c's probe). **That is what makes it hard, not what makes it easy:** the winning definition is a *string*-length LPS read (`ldur x0, [x8, #-0x8]` behind a null and a `<4096` guard), so declaring `ptr` at p0 is only correct for receivers that really are strings, and the 818 sites are `x.len()` on both strings and `List`s (P-LIVE-045's ambiguity, P-LIVE-013's crash). A table entry alone would retype `List` receivers' p0 as well. So a `len` task needs, in order: (1) a classification of the 818 sites by receiver type, from the artifact — the call sites are already distinguishable where the receiver's type is known, and the ones that are not are the hazard; (2) a decision on whether the *right* fix is a table entry at all or the `List.len(x)` rewrite the bridge already applies elsewhere (P-LIVE-013); (3) if a table entry, `rt_typed_names_test` coverage for a name whose (a) is a false positive (`src/diagnostic/diagnostic.vl:99` is a struct-body method mangling to `DiagnosticList.len`, so the gate's definition scan needs impl context or an exemption with evidence); and (4) the five bare-metal crt0 `@len` definitions, which are the same five-way width split as `byte_at`'s and are covered by the same build-graph guard (P-LIVE-076). Also note `len`'s pair is `.ll`-vs-`.ll`, so like `str_eq` it is invisible to TD-DUP-01's gate | filed 2026-08-12 out of the phase-2c non-task. Not started; needs a receiver-type classification before any table edit |
| ~~**TD-OPT-05u**~~ | DONE 2026-08-13 -- **filed as “one character plus a fixture”, delivered as NINE fail-open holes across THREE modules and the first machine check under any of them.** The filed item (`_REGISTER_CALL_RE`'s `ctx[ \t]*,` -> `ctx\s*,`) is one of nine: **five** in the registration pattern (`vela_rt_registrations.py`), **one** in the `fn`-header scan (`vela_vl_fn_classify.py`), **three** in the shared masker (`vela_source_mask.py`). All silent, all with a threshold-0 gate reporting PASS over them. **EIGHT were found by review and NONE by the suite; the ninth was found by machine**, by the target this task created, on its first run. `scripts/vela_rt_registrations.py`'s docstring is the canonical list -- do not restate the rows here. **Five of the nine are ONE misunderstanding**: `ends_stmt` decides whether a newline becomes a token, `KwFn` is not in it, and a block comment's own newlines are consumed before the ASI check, so the correct whitespace class differs at every boundary and is a property of the PRECEDING token. **Eight of the nine were not reachable on the tree when found**; only hole 1 was. **THE AXIS WAS WRONG TWICE** -- “mask more when in doubt” is safe only for a finding-emitting gate, and once a token-ACCOUNTING caller exists an over-mask is fail-OPEN because its input IS the masked buffer; then hole 8 refuted the replacement too, because what classifies a masker bug is whether its literal END POSITION agrees with the lexer's -- disagree and the scanners resynchronise one delimiter out of phase and the polarity INVERTS for the rest of the region. **Delivered:** three extractions, each proved inert first (`check_rt_typed_names.py` **700 -> 369**); two new shared modules; **six runners plus an oracle**, all seven enrolled in `//bootstrap/tests:velac2_all` in the edit that creates them; a new Bazel rule; and the workstream's first `.vl` fixture that is not an `// EXPECT:` test. **THE MECHANISM IS THE POINT:** a fixture list holds only shapes somebody thought of, and eight of nine were shapes nobody had. `//bootstrap/tests:mask_lexer_oracle` compiles `bootstrap/tests/tools/token_dump.vl` with velac1, links it against `//bootstrap/stage2:stage2_lib` (the SHIPPED lexer, not a second build of its source), drives `Lexer.next_token` over **1257 tree `.vl` plus a 2398-file generated adversarial cross**, and asserts **every byte inside a real CODE token is LIVE in the masked buffer**. Evidence, and the whole grid-vs-fixture-list argument in one line: with hole 9 reopened the grid reports **3412 violations across 326 files while the tree reports 0 and PASSES**, and `mask_code`'s output over all **1281** tracked `.vl` is **byte-identical** before and after all three masker fixes. **Counts deliberately NOT recorded here**: two that were both re-measured wrong within one round, and three of this task's own figures did not reproduce. Re-derive by reverting the branch and running the target. **The oracle itself had to be made fail-closed about its own inputs, and both gaps were review findings:** it reported **PASS over a truncated token stream** (guard down to 50 moved the census 193 -> 4160888 and still passed -- it checked exit status and header but never that the stream TERMINATED), and its grid **could not see a +/-1 end-position error** because every probe was followed by a space. Fixed by a terminator assertion (0 exceptions over 3655 paths) and by making separation an AXIS (grid 1199 -> 2398). `min_files` 1200 -> **1250**, derived, because at 1200 two of four filegroups could vanish entirely and still PASS. **Evidence:** 13 targets green; `compiler_ll` digest **unmoved at `a17dd8c9...`** over 316 modules; ratchets **1387 / 286**; suite and failure list exactly baseline. | done. Three residuals filed below: **TD-ORACLE-01** (the stage2/velac1 gap, and the oracle sitting one level below the parsers so holes 1-6 remain review-only finds), **TD-LOC-02**, and **TD-MISCOMPILE-01** -- a velac1 silent miscompile found while implementing this, which is worth more than the oracle |
| ~~**TD-MISCOMPILE-01**~~ | DONE 2026-08-15 -- **nine sites swept and the shape gated; the parser is NOT fixed, and this row was filed on claims that measurement refuted FIVE times.** **THIS ROW'S OWN INSTRUCTION WAS DELIBERATELY INVERTED, AND THAT IS THE FINDING.** It said *"Do NOT fix the seven instances as a drive-by -- fix the parser, then sweep, then gate the shape"*, on the reading that this was velac1's bug and velac2 merely unchecked. **velac2 has it too and it is LIVE**: at HEAD all seven `src/**` sites reached `compiler_ll` with the guard intact and the NUL store absent. Seven read paths in the shipped self-hosted compiler allocated `size + 1` and never terminated the buffer. A parser change touches the ASI rule under every `if` in both stages and cannot be a prerequisite for closing seven live holes, so the order was reversed: **sites first, gate in the same commit, parser filed as TD-PARSER-ASI-01**. **REFUTED WHEN FILED, all by measurement:** (1) ~~velac1-only~~ -- both parsers, same `skip_newlines()` line (`stage1/src/parser/expr.vl:532`, `stage2/src/parser/expr.vl:534`), and they lose DIFFERENT halves (velac1 the whole statement via `stage1/src/codegen/stmt.vl:462`'s `_ =>` arm, velac2 the store) -- which is exactly why the gate is over SOURCE and not over IR; (2) ~~the discriminator is `else`~~ -- it is a **trailing `else` block**; `} else if b { }` with no final `else` is equally vulnerable, so the wrong version would have had a maintainer "fix" an `else if` site and stay broken; (3) ~~velac1's own guard is deleted by velac1's own bug~~ -- `bootstrap/stage1/**` is compiled by **velac0** (`bootstrap/stage1/BUILD.bazel:81`), which emits guard and store; (4) ~~seven sites~~ -- **nine**, the filing review missed `src/lsp/resolve.vl:51` and `src/tools/mod/mod_cli.vl:104`, both one-line guards; (5) ~~the store lands at a negative offset~~ -- nothing is stored at all under velac1. **`(` is a second trigger and velac2 SIGSEGVs on it (rc 139).** **THE FIRST CUT OF THE FIX SHIPPED A REACHABLE SIGSEGV, AND REVIEW CAUGHT IT, NOT THE SUITE.** Restoring the store exposed TD-STORE-WIDTH-01: `*p = 0` on a `&u8` lowers as an 8-byte `store i64 0` into an `mmap(size+1)` region, faulting for **7 residues out of every page**. `velac2_self` went rc 139 at 16377 and 16383 where HEAD was rc 0, and the LSP path died on an attacker-chosen `Content-Length`. Closed by allocating `+ 8`; `//bootstrap/tests:store_width_page_edge` pins it at all seven residues on both paths. **Landed:** eight sites bound to `const nul_at = buf + n` with a two-line pointer comment (NOT an empty `else` -- a reader deletes that as dead); `scripts/check_stmt_continuation.py` + selftest + `bazel/rules_vela/stmt_continuation_test.bzl` + `page_edge_test.bzl` + 14 fixtures; three targets, all enrolled in `velac2_all` in the creating edit. The gate brace-matches back to the opening `{` and asks whether it opens an `if` branch, because "the previous line ends in `}`" is wrong in both directions. **Evidence:** gate 1200 files / 19134 no-trailing-else closers / 0 findings / 1 allowlisted, RED on a reverted site; `compiler_ll` digest `a17dd8c9...` -> `962f95f3...`, delta exactly 7 modules and +1/-2 lines each; `%store.p` 0 in `seed_ll` / 0 in `compiler_ll` / 7 in `selfcompile_ll`; ratchets 1387 / 286; suite 798 -> **801**, 754 -> **757**, 37-entry failure list byte-identical. | done. **Four residuals filed below: TD-PARSER-ASI-01, TD-VELAC1-DEREF-01, TD-STORE-WIDTH-01, TD-LOC-03.** |
| **TD-PARSER-ASI-01** | **Neither parser is fixed, and stage2's is a LIVE defect rather than a latent one.** `parse_if_expr` calls `skip_newlines()` before testing for `else` -- `stage1/src/parser/expr.vl:532`, `stage2/src/parser/expr.vl:534`, the same line in both -- so with no trailing `else` the Newline after `}` is consumed and a `*`- or `(`-initial statement is absorbed into the `if` expression. **Nothing is diagnosed; both compilers exit 0.** TD-MISCOMPILE-01 closed the nine source sites and gated the shape, but the gate is **containment, not a fix**: it sees only the spellings and line layouts it was written for, and **it does nothing for user programs compiled by a shipped `vela`** -- which is the part that matters, because stage2's parser is the one that ships. The fix is to not consume a statement-terminating Newline unless an `else` follows (the parser already does the save/restore dance at `parse_match_expr`). Blast radius: every `if` in the tree. Needs a zero-IR-delta proof on `compiler_ll` and `seed_ll`, a velac2 fixed-point re-run, and the stage1 half can only land via a velac0 rebuild since `bootstrap/stage1/**` is frozen | filed 2026-08-15 out of TD-MISCOMPILE-01. **Do not close `//bootstrap/tests:stmt_continuation` when this lands** -- it also covers the `(` trigger's velac2 segfault and any future ASI regression |
| **TD-VELAC1-DEREF-01** | **velac1 emits NO STORE for a deref-assignment `*p = v`, at all -- and neither does `velac2_bootstrap`.** `Stmt.Assign` with a non-Ident, non-Field target falls into the `_ =>` arm of `bootstrap/stage1/src/codegen/stmt.vl:462`, commented `// Field/index assignment -- TODO`, which emits only the RHS. **Measured on the FIXED source with an explicit `} else { }`, so no P-LIVE-079 mis-parse is possible**: velac1 emits the guard, binds `nul_at` into an alloca, and never loads it. Whole-artefact agreement: `%store.p` is **0 in `seed_ll`, 0 in `compiler_ll`, 7 in `selfcompile_ll`** -- the deref-store path first exists in a `src/**`-built compiler, so the defect is only reachable in `velac2_self` / `vela`. Consequence: `bridge/**` has never written a NUL terminator and still does not after TD-MISCOMPILE-01; that change wins back its read-failure **guard** (a failed `__libc_read` now exits instead of building a negative-length `string`) and nothing else. **It is safe only because `__vela_page_alloc` is anonymous `mmap`, which is zero-filled** -- an invisible dependency that would break the day it became a pooled allocator | filed 2026-08-15 by review of TD-MISCOMPILE-01, which had not measured the velac1 side of its own fix. Blocks nothing today; it means "the bridge is fixed" must never be written without "its guard is" |
| **TD-STORE-WIDTH-01** | **A one-byte NUL terminator is emitted as an eight-byte store, and the tree already knew.** `*p = v` lowers from the RHS type, never the pointee (`src/codegen/stmt.vl`, `LLVMBuildStore(ctx.builder, effective_rhs, ptr_val)`), so `*nul_at = 0` on a `&u8` is `store i64 0, align 8`. Into an `mmap(size+1)` region that faults for **7 residues out of every page** -- the SIGSEGV TD-MISCOMPILE-01's first cut shipped. **This is a REDISCOVERY**: `bootstrap/stage2/runtime/fmt_helpers.ll:100-102` already carries the comment *"Needed because Vela's `*(ptr + offset) = val` stores i64 (8 bytes), which corrupts adjacent memory"*, and `__vela_store_byte` (`trunc i64 to i8; store i8`) already has **17 call sites**; the eight sites under review are the ones that never adopted it. **PREFERRED RESOLUTION, both reviewers concurring: `__vela_store_byte(buf, len, 0)` at all eight sites, reverting `+ 8` back to `+ 1`.** It writes 1 byte where 1 byte is meant, it is **not a P-LIVE-079 shape at all** (the statement starts with `_`, so the eight binds and their comments dissolve), and it would give `bridge/**` a real terminator for the first time -- linkage confirmed: `__vela_store_byte` is in `fmt_helpers.ll` -> `stage2_runtime_ll` -> `runtime_ll` -> `seed_injected`, and `nm velac2_bootstrap` shows `T ___vela_store_byte`. `features_cli.vl:103` is the working precedent. If the codegen fix lands first, `+ 8` becomes eight lines of dead padding under a comment that is then false. **CONSIDERED AND REJECTED: delete the store entirely** -- `__vela_page_alloc` is zero-filled `mmap` and `bytes_read <= size`, so `buf[bytes_read]` is already 0 (`src/parser/parser.vl:637` is the existence proof: it allocates `size + 1`, reads, and writes no terminator at all). Rejected because it makes every site silently depend on the allocator never becoming pooled, invisibly, at nine sites. **Nine instances, two of them frozen**: the seven `src/**` sites, `bootstrap/tests/tools/token_dump.vl:117/155` (found in review after the change asserted there were only eight), and `bootstrap/stage1/src/main.vl` at **:128 AND :173** -- two, not one -- where velac0 emits both guard and store, so **`velac1_self` performs an 8-byte OOB write on every invocation** and exits 0 only because the successor page happens to be mapped | filed 2026-08-15. The debt is not confined to these sites: `*p = v` through any narrow pointer is 8 bytes everywhere in velac2, and the new gate catches the PARSE shape, not the width |
| **TD-LOC-03** | **`bootstrap/stage2/src/tools/mod/mod_cli.vl` is 778 against the 700 hard max** (775 before this workstream; +3, which is the floor for the two-line pointer comment plus the bind/store split -- 777 is arithmetically unreachable). **But singling it out is the wrong frame, measured: 24 `bootstrap/stage2` `.vl` files are already over 700, up to `expr_calls.vl` at 1404.** The 700 cap is systemically unenforced for stage2 sources and there is no machine gate for it; record that rather than treating one +3 as the finding. Sibling pressure from the same change: `src/lsp/resolve.vl` 566 and `src/manifest_meta.vl` 541, both over the 500 soft target, both pre-existing. On the checker side `scripts/check_stmt_continuation.py` at **553** joins TD-LOC-02's pre-filed trio (`check_struct_lit.py` 738, `check_rt_typed_names_selftest.py` 670, `check_mask_lexer_oracle.py` 639) -- it is the smallest of the four; take the seam when the next axis lands | filed 2026-08-15. The systemic half is the actionable one: either enforce the cap with a gate or stop quoting it as a rule |
| **TD-ORACLE-01** | **The masker oracle's authority stops at stage2's lexer, and the gap it leaves is the compiler that actually builds the guarded file.** `//bootstrap/tests:mask_lexer_oracle` drives stage2's `Lexer`; `bridge/codegen/typed_abi_rt.vl` -- the file the gate exists for -- is compiled by **velac1**. What covers the velac1 side is one hand-run probe per shape, tabulated once in `scripts/vela_source_mask.py`'s docstring: **one surviving divergence row** (a parser row, `f(a` NL `, b)`: stage2 accepts, velac1 rejects) plus **two it refutes** by measurement. Closing it needs a velac1 token dump, and velac1 has no linkable lexer archive. **Second residual, separate and larger: the oracle sits one level BELOW the parsers.** It checks the masker, so **holes 1-6 remain review-only finds** covered by fixture lists. The analogous mechanism one level up -- drive the real parser, assert a property over the gate's input -- is a much bigger build | filed 2026-08-13 out of TD-OPT-05u's iteration-4/5 reviews, both reviewers concurring. Stated in-source so “the class is machine-checked” is not read as covering more than the masker |
| **TD-LOC-02** | **`scripts/check_struct_lit.py` is 738 against the 700 hard max, and was already over before this workstream touched it** (**735** at `d72e614` and at HEAD). TD-OPT-05u added 3 lines for a required clause: it is one of exactly two sites where the “mask more when in doubt” edit gets made, and both must say a wrongly blanked token is fail-**OPEN** for `vela_rt_registrations`, not a lost finding. **Ruling: accept the clause, file the split; do not resolve this by trimming the clause.** Seam: the report/policy half vs the scan half, mirroring `check_rt_typed_names`'s. Also pre-filed, not yet needed: `check_rt_typed_names_selftest.py` **670**/700 and `check_mask_lexer_oracle.py` **639**/700, whose seam is the grid banner -- **take it when the next axis lands, not when the cap is hit** | filed 2026-08-13. `bazel/rules_vela/defs.bzl` at 1098 is also over the cap, untouched and out of scope |
| ~~**TD-OPT-05p phase 1**~~ | ✅ **DONE 2026-08-13 — criterion (b) is machine-checked for the first time, against the hand-written `.ll`. It shipped checking only HALF the signature and dual review caught it.** Landed: `bridge/codegen/rt_typed_names.generated.tsv` — **56 rows for 51 names** (`name, kind, define_file, define_line, signature`), generated by `scripts/gen_rt_typed_names_tsv.py`, read by `//bootstrap/stage2:rt_typed_names_test --evidence` and diffed by the new `//bootstrap/stage2:rt_typed_names_tsv_regen_test` (a `vela_generated_src_test` instance, the `enum_registry_regen_test` precedent — so the TSV is a checked-in file with a regenerator, not TD-GEN-01 / P-LIVE-057 again). **Rows exceed names because three names are `select()`-dependent** — `__vela_page_alloc` and `__vela_free` (2 rows each, `platform.ll` vs `platform_linux.ll`) and `__vela_eventfd_signal_fd` (4, one per platform variant) — and recording that the branches **agree** is the point: the table's comment previously said “All four platform variants carry the identical signature (checked)”, where “checked” meant “once, by hand”. `--expect-evidence-rows` pins the count because set equality cannot see a lost DUPLICATE row, and set equality runs BOTH ways so a row for an unregistered name and a registered name with no row are both failures. **THIS ROW NAMED THE WRONG CORPUS FOR PHASE 1.** It proposed checking against `//bootstrap/stage2:injected_ll`. The evidence a table entry rests on is the `.ll` a name is *defined* in, which is readable with no link at all; `injected_ll` is what tells you which definition **wins**, which is a different and later question. Phase 1 therefore checks the hand-written `.ll` and phase 2 adds the artifact edge — which means `len`'s `.ll`-vs-`.ll` pair and `str_eq`'s `.vl`-vs-`.ll` one (P-LIVE-077) still pass phase 1, and the scope gap this file records below is NOT closed yet. The orchestrator also split the build edge off deliberately: `rt_typed_names_test` is a cheap text scan over 389 `.vl` files and putting a full compiler build behind it would mean a broken compiler masks every source-side finding. **(b) NOW COMPARES BOTH HALVES OF THE SIGNATURE, AND DID NOT WHEN IT SHIPPED.** The first cut compared only the return type: `parse_table` returned `{name: kind}` and discarded the arity suffix, so the TSV's parameter list was compared against the `.ll` it was generated from — circular — and against nothing else. **Both reviewers independently demonstrated `slice` registered `(i64, i64, i64)` against its real `ptr (ptr, i64, i64)`, and `__vela_eventfd_signal_fd` registered `(ptr, ptr)` against `void (i32, i64)`, passing GREEN.** That is this row's own premise failing: the class 05p exists to mechanise — phase 2b, `byte_at` p0 `i64` → `ptr`, 1036 call sites — is a **parameter** entry, so as shipped it would not have caught the thing the row promised. Fixed by `parse_registrations`, which captures the `ctx.ty_*` argument list (`ty_ptr/ty_i64/ty_i32/ty_i1/ty_void`; `i1` and `i32` are both live — `__vela_bool_to_string` is `ptr (i1)`, and four names take `i32`) and hard-fails on an unrecognised spelling rather than skipping a parameter, with `parse_table` reduced to a kind-only VIEW of it so the two cannot fork. It also cross-checks the helper's arity suffix against the argument count **independently of the `.ll`**, so `register_rt_ptr3` with two arguments is a defect whatever the runtime says. All three mutations are red, including the hard one: an internally-consistent SHORT list (`register_rt_ptr2` + 2 args against a 3-parameter `define`). **A SILENT FAIL-OPEN IN THE `.ll` PARSER, FOUND BY BOTH REVIEWERS, AND THE CORPUS ALREADY CONTAINED IT.** `vela_ll_defines.py` matched the function name against the MASKED buffer, and `mask_ll` blanks string contents — including a quoted name — so `define … @"List.len"(…)` yielded a name that was a run of spaces: not reported, not raised on, silently gone. Three such headers are live in `bootstrap/stage2/runtime/inline_test_stubs.ll`. LLVM treats `@"slice"` and `@slice` as ONE symbol (`llvm-as` rejects the pair as `invalid redefinition`), so a competing definition written in the quoted style was invisible: appending `define weak i64 @slice(i64,i64,i64)` hard-fails the generator, and the identical line as `@"slice"` left both gates green with a byte-identical TSV. Fixed by the raw/masked offset transfer `parse_table` already used (`mask_ll` is length-preserving), raising on a blank or backslash-escaped name. **The lesson is the one P-LIVE-057 already records and this change had to relearn: “0 raises over 36877 headers” is not evidence of no mis-parse, because this mis-parse raises nothing.** **DECOYS ARE THE REAL DIFFICULTY OF THE TASK AND THE ROW DID NOT MENTION THEM.** `bootstrap/stage1/build/` is **untracked** (0 files in `git ls-files`) and holds stale pre-typed-ABI copies: 36 `.ll`, **14** table names with a copy, **12 byte-identical**, **2** differing (`slice`, `byte_at`) and **1** — `slice`, `i64 (i64, i64, i64)` against the real `ptr (ptr, i64, i64)` — differing in its RETURN type. A filesystem-glob regenerator picks the decoy and writes phase 2a's and phase 2b's fixes silently un-made. Plus the five bare-metal crt0s (`byte_at`/`println`/`eprintln` at i16/i32/i64, P-LIVE-076) and `bootstrap/stage2/build/` (135 `.ll`, 0 table names today). So the corpus is an **allowlist of two roots**, not a glob minus exclusions — exclusions only protect against the decoys you already know — and the excluded set is printed as a **census on stderr on every run** (41 files / 29 `define`s), because a scanner that silently omits something is P-LIVE-075. **THIS ROW'S LOC PREMISE IS REFUTED.** It predicted the TSV would replace ~150 lines of per-group prose. The prose was deliberately **KEPT**: it is the same evidence in the form a reader adding an entry actually sees, and it stays until phase 2 makes the artifact side checked. So `typed_abi_rt.vl` went **652 → 675** (127 code / 508 comment / 40 blank), headroom 48 → **25** — 05p *increased* LOC pressure rather than relieving it, and **TD-OPT-05q is therefore not superseded**. New shared modules: `scripts/vela_rt_evidence.py` (canonical for what (b) covers and does not) and `scripts/vela_ll_defines.py` (the one `define`-header parser, shared by generator and checker so a disagreement cannot be an artefact of two parsers). Three self-test targets, all enrolled in `//bootstrap/tests:velac2_all`: `:check_rt_typed_names_selftest` (38 cases + 9 assertions, 700 → 580 → 686 after new fixtures), the new `:check_rt_typed_names_evidence_selftest` (30) and the new `:vela_ll_defines_selftest` (38) — the last exists because that parser had **zero** direct tests, which is precisely why the quoted-name hole survived to review. **Zero IR delta**, verified live after `bazel clean --expunge` (1309 sandboxed actions, 0 cache hits): `compiler_ll` digest `a17dd8c9…` unmoved over 316 modules, `diff -rq` silent, ratchets unmoved at 1387 / 286, and `typed_abi_rt.vl`'s diff has zero non-comment lines. Suite 791 → 794 targets (the 3 new tests), 747 → 750 pass, 37-entry failure list byte-identical | ✅ phase 1 done. **Phase 2 is open and is the half that closes the scope gap**: the `//bootstrap/stage2:injected_ll` edge, checking that each name has exactly ONE `define` in the link, that it is STRONG, and that its signature is the TSV's. That predicate was measured during phase 1's design and it mechanically reproduces every hand-investigation this workstream has done — `len` ndef=2 (`weak i64 (i64)` + strong `i64 (ptr)`, TD-OPT-05t), `str_eq` ndef=2 (`linkonce_odr` + strong, TD-OPT-05r), `const_int` ndef=2 (TD-DUP-01), `__vela_user_main` ndef=2, and `strlen`/`free`/`puts` **ndef=0**, the P-LIVE-064 “no authoritative side to adopt” class. It must be verified on macOS **and** Linux ARM64 under Docker, because the three `select()`-dependent names are the whole reason the TSV has multi-row support and macOS never exercises the `platform_linux.ll` rows |
| **TD-OPT-05q** | **If `bridge/codegen/typed_abi_rt.vl` ever needs a CODE split, the seam is table-vs-mechanism, not `void`-vs-`ptr`.** TD-OPT-05m already established the `void`/`ptr` seam is wrong (they share `rt_declare`, they are one pass behind one `abi_is_typed()` gate). The remaining seam is the nine `register_rt_*` helpers + `rt_declare` (the mechanism) on one side and `register_runtime_typed_fns_bridge` + `register_runtime_void_fns` (the 51-name table) on the other. **Two hazards, both measured rather than assumed before it is attempted.** P-LIVE-071 does **not** apply — checked: the file contains no `struct` or `impl` block and `rt_declare` is a free function, so there is no field-method retargeting. **P-LIVE-016 DOES**, and the file's own comment is the reason to be careful: it argues `register_rt_void3` is a working **6-arg same-file** call, and this seam makes it a 6-arg **cross-module** one, which is exactly the shape P-LIVE-016 scopes its “5+ args silently dropped” finding to. That must be measured on the emitted IR, not reasoned about. Second: **P-LIVE-073 will hit both halves**, because all 51 name literals live in the moving half, so `@.vstr.N` renumbering is guaranteed and byte-identity is the wrong bar — use the arithmetic form (byte delta = references × index-width change) | filed 2026-08-12 out of TD-OPT-05e phase 2b review, not implemented. **De-duplication was taken instead and bought 47 lines (686 → 639) with no code motion at all.** **TD-OPT-05p phase 1 landed and did NOT relieve this — it went the other way**: headroom 48 → 25, because the per-group evidence prose was deliberately kept until phase 2. This seam is now the live option if a code split is needed |
| ~~**TD-OPT-05n**~~ | ✅ **DONE 2026-08-12 — the bridge's method-call lowering path now adopts the callee's declared return type, and it is a provable byte-for-byte no-op on its own.** `codegen_method_call` and `codegen_method_call_expr` (`bridge/codegen/expr_calls.vl`) hard-coded `vela_make_fn_type_i64(ctx.ty_i64, ..)` and never consulted `rt_declared_ret_ty`, so a Pass 1c table entry could fix a **free-function** call of a symbol and not a **method** call of the same symbol. Both now route through `rt_declared_ret_ty` / `rt_call_name` / `rt_result_to_native`, exactly as `codegen_call` has since TD-OPT-05. **Filed and landed as its own change, split out of TD-OPT-05e phase 2a on review, precisely so the widening could be proved inert INDEPENDENTLY of what the Pass 1c table holds** — a strictly stronger claim than “it is inert alongside the `slice` entry”. **Zero IR delta:** all 316 `compiler_ll`, 30 `stdlib_ll_raw` and 362 `injected_ll` modules byte-identical (`diff -rq` silent), digest still `a3299742736ab188c8e6772adb9da5e74407b08be47d19b0635bbeb392f7797e`, `t941_return_abi_linked` / `t921_call_abi_linked` unmoved at **663 / 2800**, `rt_typed_names_test` still 49 names, 346 modules clean under `llvm-as` 22.1.3, 791 tests / 747 pass / 37-entry failure list byte-identical. **A zero delta is not evidence the code runs** (the same trap `local_fn_defs.vl`'s header records), so the change is justified two ways instead. *Reachability:* renaming both sites' value name `"call"` → `"mcall"` moves **8140** SSA names across **252 of the 316** modules (`%call` defs 28904 → 20764, `%mcall` 0 → 8140) — demonstrated, then reverted. *Effect:* registering `slice` in Pass 1c **without** this change puts `declare ptr @slice(ptr, i64, i64)` in all 316 modules while **366 of its 382** call sites still say `call i64`, taking `//bootstrap/stage2:t941_return_abi_compiler_ll` from its hard **0 to 366** and the linked count only **663 → 647**; **with** it, per-module **0** and linked **663 → 286**. That contrast is this change's whole justification and is why TD-OPT-05e phase 2a cannot land without it. **What it exposes:** any non-i64 declaration of a `Type.method`-mangled name now flows into its calls. Today the only such declarations are Pass 1d's payload-enum constructors (`ptr ()` / `ptr (word)`), and the before/after diff shows them unaffected — as it shows `List.clear` unaffected, which is the check that this is the **declaration** talking and not the **path** (`List.clear` is absent from the table, so it still declares and calls `i64`). The `List.clear` bullet in `typed_abi_rt.vl`'s “Out of scope on purpose” list said the opposite and was corrected here, in the change that makes it false. `rt_call_name`'s census in that file's PRECONDITION block goes **six call sites in five functions → eight in seven** | — |

### ✅ TD-OPT-05c (DONE 2026-08-11) — the 963 `void_vs_value` sites: 889 closed, and the filed task was half the fix

**`//bootstrap/stage2:t941_return_abi_linked` 1552 → 663; the parameter-side
twin `:t921_call_abi_linked` 3580 → 2800 as a second-order effect.** Both
re-ratcheted, both demonstrated to fail at *N*−1.

#### The filed task would have been a no-op on its own

TD-OPT-05c was filed as "thread an empty value name through every bridge
lowering site so the 963 `void_vs_value` sites can adopt a `void` return …
only then may `void` join `rt_declared_ret_ty`'s whitelist". That is exactly
half of what closing the family takes, and doing only that half changes **zero
bytes of IR**. `rt_declared_ret_ty` reads the return type off the callee's
declaration *in the module being compiled*, and measured before this change the
bridge emitted, over all 316 modules of `compiler_ll`:

```
7676 declare i64    6893 declare ptr    0 declare void    0 define void
```

`codegen_fn_decl` (`bridge/codegen/decl.vl:94`) hard-codes `ret_ty = ctx.ty_i64`
for every function it emits, declaration or definition. So there was no `void`
in the whole compilation unit for a lowering site to adopt, and whitelisting
`void` would have been dead code. **The 963 sites are a declaration problem
wearing a call-site problem's clothes**; the call name is the *precondition*,
not the fix.

#### Both halves

1. **`rt_call_name(ctx, ret_ty, name)`** — in `bridge/codegen/typed_abi_rt.vl`
   when this was written, moved to `bridge/codegen/typed_abi_call.vl` by
   TD-OPT-05m —
   returns `""` when `ret_ty` is `ctx.ty_void` and `name` otherwise. **All six**
   lowering sites route their call name through it — six sites in **five**
   functions, because `interp_to_string` has two arms, and the two counts get
   conflated every time this is written down: `interp_concat`
   (`expr_strings.vl:344`), `interp_to_string`'s bool arm (`:428`) and its i64
   arm (`:438`), the `string{ptr:,len:}` literal (`expr_compound.vl:362`), and
   `codegen_call` (`expr_calls.vl:341`) / `codegen_call_with_fn` (`:363`).
   Four of the six can never see a void callee today, and are threaded anyway:
   the rule is per call site, not per callee. `void` then joined
   `rt_declared_ret_ty`'s whitelist.
2. **A void half of Pass 1c**, `register_runtime_void_fns`, registering and
   eagerly declaring **30** void-returning runtime names. This is what makes
   the caller's declaration agree with the real `define`.

#### The failure mode this prevents is deferred, and that is measured

Worth recording because it dictates how a regression here is caught. Setting
`rt_call_name` to `return name` unconditionally and rebuilding **does not
fail**: LLVM's C API accepts a name on a void call, and the textual printer
emits `%call = call void @eprintln(..)`, so
`bazel build //bootstrap/stage2:compiler_ll` reports success over 316 invalid
modules. Only a consumer of the IR objects —

```
llvm-as: …_src_driver.ll:198:3: error: instructions returning void cannot have a name
  %call = call void @eprintln(ptr inttoptr (…))
```

— i.e. `llc`, or an assertions-ON LLVM at build time. The toolchain here
(LLVM 22.1.3, Homebrew) is assertions-OFF. **Verification of this class must
run `llvm-as` over the emitted modules; a green `bazel build` proves nothing.**
Done here for all 346 modules of `compiler_ll` (316) + `stdlib_ll_raw` (30).

#### The registered void set, and the criteria every name met

30 names: `print`, `println`, `eprint`, `eprintln`, `__libc_exit`,
`__vela_free`, `__vela_volatile_store`, `__vela_atomic_store_u64`,
`__vela_store_byte`, `__vela_store_i64`, `__vela_thread_yield`,
`__vela_thread_sleep_ns`, `__vela_tls_set`, `__vela_tls_key_delete`,
`__vela_call_wake_fn`, `__vela_eventfd_signal_fd`, `__vela_proc_exit`,
`vela_tbaa_init`, `vela_tbaa_tag_i64`, `vela_tbaa_tag_f64`,
`vela_tbaa_tag_ptr`, the eight `vela_fn_add_*` / `vela_fn_set_section` attribute
shims, and `vela_opt_set_level`.

Each was checked against three things, and the third is new — the ptr set of
TD-OPT-05 did not need it:

1. **Its real `define`**, return *and* parameter types, read off the built
   artifact and transcribed into the comment above its group in the table.
   P-LIVE-064/P-LIVE-059: a source-level extern decl is not evidence and points
   the other way.
2. **No bodied `fn <name>(..) { .. }`** anywhere the bridge compiler is handed
   source. Zero found across all of `src/**` + `bridge/**` + `runtime/**` —
   **389** files, the union the gate scans (386 before TD-OPT-05e phase 1 added
   `bridge/codegen/local_fn_defs.vl`, 387 before TD-OPT-05h added
   `bridge/codegen/codegen_passes.vl`, 388 before TD-OPT-05m added
   `bridge/codegen/typed_abi_call.vl`; none of the three declares a table name,
   so the 344 below is unmoved — re-measured after each).
3. **Every extern declaration of the name agrees on `void`.** 293 declarations
   over 158 of the 316 `_COMPILER_LL_SRCS` modules — of which 226 are the four
   io names (`println` 116, `eprintln` 79, `eprint` 19, `print` 12) — one shape
   each. This matters because `print` / `println` / `eprint` / `eprintln` are
   the **only registered names that are not prefix-reserved**; TD-OPT-05 was
   able to restrict itself to `__vela_*` / `vela_*` / `__libc_*` / `fmt_*_str`
   and this cannot.

(1) is unmechanisable from `.vl` sources; (2) and (3) are now machine-checked
on every `bazel test //bootstrap/...` by **`//bootstrap/stage2:rt_typed_names_test`**
(`scripts/check_rt_typed_names.py`, `bazel/rules_vela/rt_typed_names_test.bzl`).
It passes on its first run and reported **344** declarations over the 387 files
it scanned at that date (**389** since TD-OPT-05h and TD-OPT-05m; still 344,
re-measured), all `void` — a different corpus from the 293 above, and the two are
named separately on purpose. **Since TD-OPT-05e phase 2b the return-type
comparison covers every kind except `ptr`, so the checked total is 397 of 691
declarations — the 344 `void` plus `byte_at`'s 53 — and all agree.**
`expect_names = 51` is its fail-closed pin, and it
pins the **count, not the set**: swapping one name for another still passes
there, and the definition/return-type scans against the new name are what
actually protect. **It also does NOT catch a scanner that misses one new return
kind** — see P-LIVE-075 and the note beside the attribute in `BUILD.bazel`.

The gate globs `src/**` + `bridge/**` + `runtime/**`, a **superset** of any one
`vela_library`'s srcs, and that is deliberate — the discriminator is
P-LIVE-069's (a new row was added to its table for this shape). Its invariant is
not "does this one link collide?" but "for any file the bridge is ever handed,
no definition shadows the table", and grepping every
`compiler = ":velac2_bootstrap"` gives **six** independently drifting lists plus
one probe: `_COMPILER_LL_SRCS` (316); `_STDLIB_MODULES` (30, a *subset* of it,
not an addition); `compiler_ll_json_tier2` (6) and `_tier3` (3), which are two
lists rather than one; the five `prof_*` singletons; the **18** `runtime/*.vl`
per config behind `vela_runtime_header_meta` (15 `_RUNTIME_HEADERS` plus three
one-file `select()`s — 26 distinct across all branches, and 35 is the *glob*,
not the list); and `//bootstrap/tests:bootstrap_chain`, which hands the bridge
an arbitrary user program. Src-side union: **330** under the default json tier,
out of the 338 `src/**/*.vl` in the tree — the 7 `tui/*` files are the only ones
no configuration compiles. The gate's glob is a deliberately wider **389**
(387 before TD-OPT-05h, 388 before TD-OPT-05m). The canonical statement of that
figure is
`bazel/rules_vela/rt_typed_names_test.bzl` — update it there first.
The first draft of the glob omitted `runtime/**` and that was a live
hole — `runtime/process_ffi_shims_*.vl:28` declares `__vela_eventfd_signal_fd`,
a registered name. The `bootstrap_chain` probe is not covered and cannot be;
that test only greps its output for `^define `.

#### The checker had three false negatives of its own, over two review rounds

All three were found in review, and all three hid a **definition** — the one
thing the gate exists to find — while reporting PASS. They are listed in the
order they were found because the third was *introduced by the fix for the
first two*, which is the part worth remembering:

* `pub fn println(s: string) void` with the `{` on the **next line** was
  classified as an extern declaration. The tree already writes signatures that
  way (`src/tools/mod/namespace.vl`).
* `pub fn println<T>(s: T) void {` matched nothing at all, so it was invisible
  rather than misfiled.
* the fix for those two anchored its head match on
  `^[ \t]*(?:pub[ \t]+)?fn`, which silently drops **every other modifier the
  grammar allows before `fn`**. `src/parser/decl.vl` accepts a DEC-011 effect
  ident there — `is_effect_ident` (`src/parser/parser.vl:107-136`) returns true
  for `io`, `async`, `alloc`, `blocking` — and annotations need not be on their
  own line. So `async fn println(s: string) void { .. }` was invisible again,
  and `--max-unparsed` could not help because nothing matched at all.

`field_getter_test.bzl` records that *its* checker's first version shipped with
the same class of defect. The fix is two splits, not one:

* **find, then classify the signature** — anchor on `fn <table name>` and
  classify with a balanced `<>`/`()` walk that spans lines, rather than one
  regex that does both;
* **find, then classify the prefix** — the head match is deliberately *not*
  `^`-anchored. It matches `fn <name>` anywhere and validates the text between
  start-of-line and `fn` separately (`_FN_PREFIX_RE`: annotations, then `pub`,
  then one effect ident). **An unrecognised prefix is UNPARSED, never
  invisible**, which is what stops modifier number five becoming hole number
  four. Do not re-anchor this regex.

A `--max-unparsed` counter defaulting to 0 backs both: an unclassifiable
signature is a failure, not an assumed declaration, mirroring
`check_struct_lit.py`'s discipline.
**`//bootstrap/tests:check_rt_typed_names_selftest`** pins **29 assertions** (28
countable fixture cases plus a direct `parse_table` check that short-circuits):
all
three false negatives, the two return-type rot modes, the **five**
lexical-masking false-positive shapes (including the DEC-041 triple-quoted
branch of `vela_source_mask.py`, which nothing else in the repo's self-tests
reaches), multi-line/generic/annotated/effect-qualified signatures, and every
fail-closed counter. It is the **fourth** self-test for the fourth threshold-0
gate, and every branch was verified load-bearing by mutation: identity-masking
fails six cases (the five masking fixtures plus `trailing_comment_after_decl`,
whose unmasked `// stdlib0/io/io.ll:38` lands in the return-type slice), dropping the effect-ident alternative fails two, making the
prefix check fail-open fails one, re-enabling Python's universal-newline
translation fails one, and reverting either signature-classifier branch fails
its own case. The two `unparsed` fixtures assert `could not be classified` and
`1 unparsed`, never the bare word `unparsed` — the summary line always contains
`N unparsed`, so a bare substring assertion passes under a fail-open mutation.
Review caught that too.

#### Why `println` / `eprintln` are safe despite five non-void definitions

`runtime/platform/{riscv64,x86_64,arm32,avr,aarch64}_crt0.ll` define
`i64 @println(i64)`, `i32 @println(i32)` and `i16 @println(i16)`. They are never
in the same link as this table: `crt0` reaches only `vela_qemu_test`, whose
`compiler` attribute is `//bootstrap/stage2:velac2` — the `src/` compiler, whose
own Pass 1c sits behind `not codegen_target_is_bare_metal`, the guard this
bridge file structurally cannot express (its `CodegenCtx` has no `target_flags`
field). `velac2_bootstrap` builds the host compiler and host stdlib and nothing
else. **If the bridge ever gains a target, this group must move behind that
guard first**, and that is the one hazard this change adds.

#### Structural verification, not just green ratchets

Per P-LIVE-064 the intra-module gate is blind to a mistake in a declaration
this change *adopts*, so the result was checked directly:

| check | before | after |
|---|---|---|
| `declare` histogram over `compiler_ll` | 7676 i64 / 6893 ptr / **0 void** | 7379 i64 / **6893 ptr** / 9480 void |
| distinct names with `declare void` | 0 | **exactly the 30 registered**, 316 modules each (30 × 316 = 9480) |
| `define void` in `compiler_ll` | 0 | **0** |
| `llvm-as` over `compiler_ll` + `stdlib_ll_raw` | 346/346 | **346/346** |
| per-module return mismatches (`compiler_ll`) | 0 | **0** |
| per-module parameter mismatches (`compiler_ll`) | 0 | **0** |
| cross-module DECLARATION WRONG families | 5 (`MirConstKind.*`) | **5, unchanged** |

`declare ptr` unchanged at 6893 is the check that none of TD-OPT-05's 17 retyped
symbols moved. (`declare noalias ptr`, 189, is counted separately from
`declare ptr` in every row here; keep that convention or the "unchanged" claim
stops meaning anything.) The 297 `declare i64` that disappeared are these 30
names and only these: 293 are source-level extern decls `codegen_fn_decl` no
longer builds all-i64, counted independently over `_COMPILER_LL_SRCS` — **not**
the figure the gate prints, which is 344 over a wider corpus — and the other 4
are modules that *call* one of the names without declaring it, where
`auto_declare_fn` used to invent the signature.

#### Residual 74, and the order-sensitivity pair

| sites | what | why still here |
|---|---|---|
| 59 | the 19 bare stdlib-shim names | deliberate — **TD-OPT-05l** |
| 12 | `free` 8 + `LLVMSetLinkage` / `LLVMSetInitializer` / `LLVMSetGlobalConstant` / `LLVMDisposeMessage` | `[declare]`-only: no `define` exists anywhere in the link, so there is no authoritative side to adopt (P-LIVE-064). Wants the curated table of real C prototypes the `ptr_vs_int` residue also wants. `free` additionally would flip which declaration wins the link for its 253 matching sites |
| 2 | `List.clear` | ~~reached via `codegen_method_call`, which builds its own all-i64 fn type and never calls `rt_declared_ret_ty`~~ **corrected 2026-08-12 (TD-OPT-05n): that helper now DOES call it. `List.clear` is simply absent from the Pass 1c table, so it still declares `i64` and these 2 sites stand** |
| 1 | `__vela_user_main` | `declared=i64 called=void`: the **definition** is the wrong side, and no declaration table can fix that |

Input order still matters and the pair was re-measured over the same 362 files:
bazel's declared order **663** (this target at the time), alphabetical **906**.
The parameter side: **2800** vs **4813** — a 2013-site gap that is *identical* to
the pre-TD-OPT-05c one (5593 − 3580), as expected, since `malloc`/`free`/`strlen`
are untouched by this table.

**`-O` as default is still blocked**, now at **286** rather than 1552.
~~The two largest remaining levers are both TD-OPT-05e (a bridge Pass 1b):
`slice` alone is 377 of the 663 on the return side~~ **SUPERSEDED 2026-08-12
(TD-OPT-05n + TD-OPT-05e phase 2a): `slice`'s 377 are closed, and a Pass 1b was
never the blocker — the METHOD LOWERING PATH was.** ~~`byte_at`/`len` are 1854 of
the remaining 2423 on the parameter side.~~ ~~`byte_at` needs TD-OPT-05m landed
first (`typed_abi_rt.vl` is at 700/700)~~ — **TD-OPT-05m landed 2026-08-12.**
~~What `byte_at` still needs is a criterion-(c) answer (53 declarations,
45 `-> u64` / 8 `-> i64`) and an `i64 (ptr, i64)` helper shape the table has no
category for.~~ **SUPERSEDED 2026-08-12 (TD-OPT-05e phase 2b): `byte_at`'s 1036
are closed, 2423 → 1387, and the criterion-(c) "answer" it needed was that the
45/8 split IS NOT A DISAGREEMENT — see the row.** `len p0` 818 is now the whole
of the remaining parameter lever, 818 of 1387.

#### The remaining parameter levers, re-measured 2026-08-12 (phase 2c)

The 1387 is **one** big family plus a 139-family tail, and **`str_eq` is not in it
at all** — which is what phase 2c established (**TD-OPT-05r**, and **P-LIVE-077**
for the lesson). Complete bucketing of
`//bootstrap/stage2:t921_call_abi_linked`'s 1387 at `5eceaed` over the **140**
families `--top 0` reports, callee kind `{'define': 1145, 'declare': 242}`:

| sites | families | bucket | disposition |
|---|---|---|---|
| **818** (59%) | 1 | `len p0`: `declared=ptr passed=i64` `[define]` | the one large lever, and **blocked for a real reason** — **TD-OPT-05t** |
| **242** | 80 | `[declare]`-only (`malloc p0` 37, `strlen p0` 16, `memset p0/p1` 20, `free p0` 8, the `LLVM*` C-API families, …) | **no `define` exists in the link at all**, so there is no authoritative side to adopt (P-LIVE-064). Wants the curated table of real C prototypes — the same want as the return side's 12, i.e. **TD-OPT-05a**. `malloc`/`free`/`strlen` are also the whole of the 2013-site gap between the two link orders |
| **169** | 18 | `[define]`, int-vs-int width (`__libc_close p0` 45, `__libc_lseek p0/p2` 44, `__vela_close p0` 17, `__libc_open p1/p2` 26, `__libc_read p0` 13, `__libc_write p0` 5, …) | **TD-OPT-05d** already describes these: they need per-symbol *signedness*, because a libc `int` return uses −1 as its error value and a blanket `zext` breaks `if fd < 0` |
| **158** | 41 | `[define]`, `ptr`-vs-`i64` (`__vela_raw_cstr p0` 16, `__libc_strlen p0` 14, `__libc_open p0` 13, `__libc_read p1` 13, `conf_buf_get p0` 10, `conf_buf_set p0` 9, `__vela_string_concat p0/p1` 14, …) | mechanically the **TD-OPT-05l** class on the parameter side: each is one table line, and the tail is long — 41 families for 158 sites, mean 3.9 |
| **0** | 0 | `str_eq` | **not a lever, in either link order** — 1971 matching call sites, and an entry is a +3942-site regression. **TD-OPT-05r**, P-LIVE-077 |

818 + 242 + 169 + 158 = 1387, so the four buckets are **exhaustive**, not a
selection.

Two things follow for whoever picks this up. First, the full 140-family list is
one command — `python3 scripts/check_call_abi.py --glob '<the linked module>'
--max 99999 --top 0` (the linked module is
`bazel-bin/bootstrap/stage2/t921_call_abi_linked_linked.ll`, which the target
leaves behind) — so **grep the residual for a candidate name before planning
anything**; that step is what turned phase 2c from a task into a non-task.
Second, `len` at 59% means there is no second lever of comparable size: after
`len`, closing *everything* else is **569** sites over **139** families — mean
4.1 — and most of them need the signedness decision or the C-prototype table
rather than a line in `typed_abi_rt.vl`.

### 🟡 TD-XTARGET-01 — a bare-metal program's own extern declaration is typed from its source annotation, ignoring the target

**Filed 2026-08-12, out of TD-OPT-05e phase 2b's target-isolation verification.
PRE-EXISTING and not touched by that change** — nothing under `src/` was edited,
and this is entirely `src/`-side.

`src/codegen/codegen_helpers.vl:110-113` skips Pass 1c
(`register_runtime_typed_fns`) for a bare-metal target, precisely because the
host runtime shims are not linked and the table would describe functions that are
not there. Verified working: a probe declaring no runtime name compiles to
`declare i64 @byte_at(ptr, i64)` on the host, `declare i16 @byte_at(i16, i16)
addrspace(1)` under `--target avr-atmel-none` and `declare i64 @byte_at(i64,
i64)` under `--target aarch64-none-elf` — each matching its crt0's `define`
exactly.

**But Pass 1b is not skipped, and it does not need Pass 1c to type a
declaration.** If the bare-metal program *itself* writes `fn <name>(..) <ty>`,
`pre_register_fn_types` types that extern declaration from its source annotation
regardless of target, and `codegen_fn_decl` keeps it. Live instance in the tree:

| | |
|---|---|
| source | `bootstrap/tests/cross/t711_riscv_stackless.vl:10` — `fn println(s: string) void` |
| emitted, `--target riscv64-unknown-elf` | `declare void @println(ptr)` |
| the crt0 it links against | `runtime/platform/riscv64_crt0.ll:122` — `define i64 @println(i64 %s_i64)` |

So the declaration is `void (ptr)` against a `define i64 (i64)`: void-vs-value
*and* ptr-vs-i64. It does not currently break `t711_riscv_stackless`, which
passes (the link is skipped on this host for want of a cross linker, and the
value is discarded anyway), and the fifteen other programs under
`bootstrap/tests/cross/` (16 in total, measured) declare no table name at all — so the blast radius today is one declaration in one test.

Two candidate fixes, neither attempted here: give the bare-metal path a
crt0-signature table analogous to Pass 1c's host one, or make a bare-metal target
fall back to the all-native-integer shape for any extern declaration of a name
the crt0 defines. The first is more correct and needs the five crt0 signatures
per name; the second is a one-line predicate and is the same "narrow rather than
widen" move P-LIVE-069 recommends.

Note the Pass 1c bare-metal guard is **not** what covers this, and P-LIVE-076
says so explicitly, because reading it as if it did is how this went unnoticed.

### TD-GEN-01 — a checked-in generated file with no regeneration guard

`enum_registry.vl` is marked "AUTO-GENERATED … DO NOT EDIT", is checked in, and
had rotted 13 entries stale for an unknown number of commits — costing 89 of the
140 mismatches above *and* leaving `lookup_enum_payload_type` returning `""`
cross-module for `Expr.Await`, `TypeExpr.RawPtr`, `HirStmt.*` and five `Decl.*`
variants (`Bitfield`, `Feature`, `ForeignBlock`, `Periph`, `Register`), which is the match-arm payload resolution the registry exists to
provide.

**Fixed 2026-08-10** by `//bootstrap/stage2:enum_registry_regen_test`
(`bazel/rules_vela/generated_src_test.bzl`), which regenerates and diffs on
every `bazel test //bootstrap/...`; verified to fail when one entry is removed.

Note this catches a class the t941 ratchets cannot: if a *whole enum* rots out,
`enum_type_has_payload` goes false and the call site and the declaration revert
to `i64` **together**, staying self-consistent in every module while the
declaring module still emits `define weak ptr`. Every t941 target would stay
green. `enum_registry.vl` is the only checked-in generated `.vl` **source** file
in the repo (audited). Since TD-OPT-05p phase 1 there is a second checked-in
generated file, `bootstrap/stage2/bridge/codegen/rt_typed_names.generated.tsv`,
which is DATA rather than source and is guarded the same way. **P-LIVE-057 in
`.agents/stage2/pitfalls-live.md` is canonical for that inventory and for where
the AUTO-GENERATED notice belongs in each case** — do not re-derive it here; two
copies of this audit sentence is what let it go stale in the first place.

### Corrections to earlier notes in this file

- **`malloc` 15 sites: does not exist.** LLVM 22 parses `i8*` and prints it back
  as `ptr` (verified with `llvm-as`/`llvm-dis`), so `declare i8* @malloc` vs
  `call ptr @malloc` is not a mismatch. Normalise a trailing `*` to `ptr` before
  comparing. P-LIVE-062.
- **"260 intra-module sites" conflated three corpora.** They are 140 / 142 / 174
  over `compiler_ll` / default test IR / `--test` test IR, with largely disjoint
  family sets. `fs_path_join` appears only in default mode,
  `__vela_string_concat` only under `--test`, and the enum-ctor family only in
  the compiler's own IR — which had never been scanned.
- **"LTO makes this IPO-visible" is only half true.** For a family whose
  *declaration* is wrong and whose calls are already right, `llvm-link` discards
  the `declare` and *heals* it. For a family whose *calls* are wrong it exposes
  it, hard (6355 above). Always say which side the call sites were on.
  P-LIVE-063.

## 🟠 TD-DUP-01 — six of the seven allowlisted `pub fn` dupes are real H-S2-001 bugs

**Filed 2026-08-10, out of TD-OPT-05f's review. Pre-existing — none of this was
introduced by that change, which is guard/test-only with zero IR delta. Nothing
is renamed here: renaming a `pub fn` is a source change with its own review.**

TD-OPT-05f rescoped `//bootstrap/stage2:pub_fn_no_new_dupes_test` from a union
glob of `src/**` to `_COMPILER_LL_SRCS` and shrank its allowlist 19 → 7. The 12
entries it removed were **false positives** (P-LIVE-069). The **7 that survive
are real** — every one is defined 2–3 times inside a single compilation unit —
and the allowlist's job is only "already here, do not add more". It was never a
statement that they are harmless. An audit of all seven against source *and*
emitted IR says three of them are not.

Method: definitions from `grep -rn "^pub fn <name>(" bootstrap/stage2/src/`;
emitted symbols and call counts from
`bazel-bin/bootstrap/stage2/compiler_ll/*.ll` (316 modules), counting
`define …@<name>(` and `call …@<name>(`.

| symbol | definitions (velac2 unit) | emitted IR | call sites in `compiler_ll` | verdict |
|---|---|---|---|---|
| `capability_name` | `checker/dep_perms.vl:83` `(cap: u64) string` — 12-entry `CAP_*` table; `runtime/async/executor_variants.vl:105` `(cap: ExecutorCapability) string` — 4-variant enum table | 2 × `define i64 @capability_name(i64)` | **3**, from *both* definers (`dep_perms` 2, `executor_variants` 1) | 🔴 **live wrong answer.** One symbol survives the link, so at least one definer's calls read the *other* file's table. Which side wins is link-order-dependent and pinned by nothing |
| `phase_name` | `runtime/platform/bare_metal.vl:68` `(phase: BootPhase) string`; `runtime/async/await_state.vl:214` `(phase: StateMachinePhase) string` — two unrelated enums, disjoint strings | 2 × `define i64 @phase_name(i64)` | **1**, from `await_state` | 🔴 **live wrong answer iff `bare_metal`'s definition wins the link.** Nothing decides that deliberately |
| `align_up` | `types/layout.vl:107` and `runtime/arena_bump.vl:41` — `offset % align`, identical modulo formatting, correct for *any* alignment; `runtime/alloc/arena_ops.vl:124` — `(addr + mask) & (0 - align)`, correct **only for powers of two** | 3 × `define i64 @align_up(i64, i64)` | **10** (`layout` 8, `arena_bump` 1, `arena_ops` 1) | 🟠 **ABI-compatible, semantics differ.** Two distinct bodies behind one symbol. Benign only while every live `align` argument is a power of two — which nothing checks |
| `const_int` | `codegen/llvm_api.vl:395` `(ty: u64, val: u64, sign_extend: u64) u64`; `mir/mir.vl:305` `(value: i64, typ: Type) MirOp` | `define i64 @const_int(i64, i64, i64)` **and** `define i64 @const_int(i64, i64)` — **arity mismatch on one symbol** | **0** | 🟡 **latent, and the sharpest of the seven.** The moment either is called cross-module the callee reads an argument that was never passed |
| `profile_for_target` | `runtime/alloc/alloc.vl:256` → `AllocProfile`; `stdlib/tier_registry.vl:151` → `TargetProfile` — genuinely different return structs | 2 × `define i64 @profile_for_target(i64)` (both structs lower to `i64`) | **0** | 🟡 **latent.** A cross-file call gets a pointer to the wrong struct; every subsequent field read is a wild offset |
| `format_mode_name` | `tools/fmt/formatter.vl:339` and `stdlib/fmt.vl:57`, both `(mode: FormatMode) string` — but **two different `FormatMode` enums** (`FmtWrite/FmtCheck/FmtDiff` vs `Display/Debug/Compact`) | 2 × `define i64 @format_mode_name(i64)` | **0** | 🟡 **latent wrong answer**, same shape as `phase_name` |
| `is_power_of_two` | `types/layout.vl:94` and `runtime/arena_bump.vl:52` | 2 × `define i64 @is_power_of_two(i64)` | **17** (`layout` 15, `arena_bump` 2) | ✅ **genuinely benign** — the two bodies are identical modulo formatting |

**Live / latent split:** 3 live-or-live-conditional (`capability_name`,
`phase_name`, `align_up`), 3 latent with 0 call sites today (`const_int`,
`profile_for_target`, `format_mode_name`), 1 benign (`is_power_of_two`).

Someone had already noticed one of these and worked around it rather than
fixing it: `runtime/async/executor_variants.vl:114` defines
`executor_capability_name` whose entire body is `return capability_name(cap)`,
commented *"provides a unique exported symbol for tests"*.

**Fix path:** module-prefix the loser in each pair — the P-LIVE-010 remedy —
e.g. `dep_perms_capability_name`, `bare_metal_phase_name`,
`arena_align_up_pow2`, `mir_const_int`, `alloc_profile_for_target`,
`fmt_format_mode_name`. Then delete the corresponding allowlist entry from
**both** `pub_fn_no_new_dupes_test` and `pub_fn_no_new_dupes_bridge_test` (the
two lists are deliberately literal and deliberately separate) and re-run both.

**Why not now:** this touches `.vl` source in six files across `checker/`,
`codegen/`, `mir/`, `runtime/` and `stdlib/`, so it changes emitted IR and must
be reviewed against the ABI ratchets (`t921_call_abi_linked` 1387,
`t941_return_abi_linked` 286) rather than folded into a zero-IR-change guard
commit. It is also not obviously a pure rename: `align_up`'s two bodies are
*not* equivalent, so picking a winner per call site is a semantic decision, not
a mechanical one.

### The gate's SCOPE gap, measured 2026-08-12 (TD-OPT-05e phase 2c)

This row is about the seven names the gate *reports*. There is a class it cannot
report at all, and `str_eq` is in it. `pub_fn_dup_test` runs
`grep -h "^pub fn " <the unit's .vl files> | awk '{print $3}' | … | uniq -d`, so
its universe is `pub fn` declarations in `.vl` files of one unit. Measured over
`//bootstrap/stage2:injected_ll`'s 362 modules: **104** names have more than one
`define`, and exactly **4** have two *link-visible* definitions whose
**signatures differ**:

| name | the two definitions | in this gate's universe? |
|---|---|---|
| `__vela_user_main` | `i64 ()` (`src/main.vl`) vs `weak void ()` (`runtime_shims.ll`) | **no** — `.vl` vs hand-written `.ll` |
| `const_int` | `i64 (i64,i64,i64)` vs `linkonce_odr i64 (i64,i64)` | **yes**, and it is the row above |
| `len` | `i64 (ptr)` (`string_shims.ll`) vs `weak i64 (i64)` (`runtime_shims.ll`) | **no** — `.ll` vs `.ll` |
| `str_eq` | `i64 (i64,i64)` (`src/types/types.vl:85`) vs `linkonce_odr i64 (ptr,ptr)` (`string_ops.ll:223`) | **no** — `.vl` vs hand-written `.ll` |

So the gate sees **one of the four**. The uncovered class is "a `.vl` definition
against a hand-written runtime `.ll` definition" (and `.ll`-vs-`.ll`). It is not
hypothetical: `str_eq`'s pair is the reason TD-OPT-05e phase 2c exists at all
(**TD-OPT-05r**), and `len`'s is what makes **TD-OPT-05t** hard. Neither is fixed
by renaming a `pub fn`. Closing the class needs a scanner over the `.ll` set —
which is cheap, because `injected_ll` is already built and already linked by
`t941_return_abi_linked`. **TD-OPT-05p PHASE 1 LANDED AND DOES NOT CLOSE THIS CLASS** — it reads the hand-written `.ll`, where linkage is not visible, so `str_eq`'s and `len`'s pairs still pass it. The `injected_ll` edge is **TD-OPT-05p PHASE 2**, and that is the build edge
criterion (b) would carry it.

**And a refutation of the obvious next suspicion, because it is the mistake a
reader will make.** Five more names have two same-name definitions with
*different arities* in that set — `build_ctor_fn`, `build_frame_struct`,
`build_poll_fn`, `parse_array`, `parse_value` — and they look exactly like
H-S2-001 bugs the `^pub fn` filter misses. **They are not.** Every one of those
definitions is `define internal`, i.e. module-private, because the sources spell
them `fn` and not `pub fn`. The `^pub fn` filter is **correct**: a non-`pub`
function cannot collide. Check the LINKAGE in the artifact before calling a
repeated `define` a collision.

## 🟡 TD-GUARD-01 — `pub_fn_dup_test` does not fail closed

**Filed 2026-08-10, out of TD-OPT-05f's review. Pre-existing.** It is filed now
because TD-OPT-05f is what makes the target load-bearing (it went from
permanently red and ignored to green and trusted) *and* swapped a self-evident
`glob()` for a `_COMPILER_LL_SRCS` / `_BRIDGE_SRCS` variable that could silently
become empty after an unrelated edit.

`bazel/rules_vela/pub_fn_dup_test.bzl:12-19` builds the dupe list with:

```python
command = ('grep -h "^pub fn " "$@" | awk \'{print $3}\' | ' +
           "cut -d'(' -f1 | sort | uniq -d > " + dupes_file.path),
```

Two ways this passes while having checked nothing:

1. **`run_shell` has no `set -e`, and a pipeline's exit status is the last
   command's** — `uniq`'s. If `grep` partially fails (an unreadable or missing
   file operand) the action still succeeds and simply emits a *smaller* dupe
   set. A smaller dupe set is indistinguishable from "no new collisions".
2. **If `srcs` ever resolves empty**, `grep` gets no file operands and reads
   **stdin**, which is `/dev/null` under the sandbox. Output is empty, the
   action succeeds, and the test **passes having scanned zero files**.

There is no counter to catch either, unlike `scripts/check_struct_lit.py`, which
has a `--max-unparsed` threshold precisely so an unreadable corpus cannot look
clean.

**Suggested fix:** have the action emit a scanned-file count alongside the dupe
list and have the test assert it equals `len(ctx.files.srcs)`. At minimum,
`[ $# -gt 0 ] || exit 1` at the top of the `command`, plus `set -o pipefail`.
A self-test in the shape of `check_struct_lit_selftest` would be better still.

**Not implemented** — a `.bzl` behaviour change deserves its own baseline run.

## ~~🟠 TD-GUARD-02~~ ✅ **DONE 2026-08-12** — `check_struct_lit.py`'s same-file exemption was unsound for the bridge; it is now a per-unit switch, and the population it was unsound for is **1**

**Filed 2026-08-12 out of TD-OPT-05h's review; closed the same day.** The filed
text was right about the defect and right to file it 🟠 rather than 🔴, and the
unchecked fact it hung that colour on has now been checked.

### What landed

1. `scripts/check_struct_lit.py` gains **`--same-file {exempt,decl-above,check}`**
   (default `exempt`, i.e. today's behaviour) and prints, in every mode,
   `same-file literals: N (declaration below the literal: M)`. The mode is a
   property of the **scanned unit's compiler**, not a strictness dial:
   * `exempt` — the unit runs a pre-pass that registers every declaration before
     any expression is lowered. True of velac2: the `// Pass 1g:` block in
     `src/codegen/codegen_helpers.vl` (cited by comment, not by line range —
     `:127-135` was carried by the checker's docstring and by
     `.agents/knowledge/patterns/velac2-source-hazards.md`, and it is `:122-131`,
     four lines of it being Pass 2. Both corrected).
   * `decl-above` — the unit has **no** such pre-pass, so only a declaration
     lexically *above* the literal has been registered when it is lowered.
     Everything else is checked exactly like a cross-module literal.
   * `check` — check every same-file literal. A **diagnostic, not a gate mode**:
     in either unit a literal *below* its declaration is lowered against the
     declared layout, so a partial one is not a layout hazard, and using this as
     a threshold-0 gate would fail on correct code the day someone writes one.
2. `vela_struct_lit_test` gains a `same_file` attribute (`values = [...]`,
   default `"exempt"`), and
   **`//bootstrap/stage2:struct_lit_layout_bridge_test` passes `"decl-above"`.**
   The src-side target keeps the default, and both targets now say why in a
   comment. This is the same "give the guard the unit's own semantics" move as
   P-LIVE-069's `srcs` discriminator, one level down: same checker, same source
   list, different *premise*.
3. The docstring's "LOAD-BEARING PREMISE" block is replaced by the measured
   statement of both units, and `BUILD.bazel`'s `_SRC_ONLY_EXCLUDES` note — which
   already said the checker asserted the opposite — now points at the switch
   instead of at a defect.
4. `check_struct_lit_selftest.py` gains **6 mode cases over 2 fixtures** (the new
   `same_file_above`, plus the existing `same_file`) plus an unknown-mode
   assertion: **26 → 34** cases (the `CASES` table goes 22 → 23; 26 and 34 are
   the totals the runner prints, which is the number to quote). The two fixtures are chosen so that **no mode can
   collapse onto another** without a failure, and that is demonstrated in both
   directions — making `decl-above` behave like `exempt` fails
   `same_file_above --same-file=decl-above`; making it behave like `check` fails
   `same_file --same-file=decl-above`. An unrecognised mode raises rather than
   falling through to the permissive branch (the P-LIVE-075 shape).

### What the filed text got right

* The bolded sentence in the docstring really was false, and really was a
  **category error**: `src/codegen/codegen_helpers.vl` is in
  `_SRC_ONLY_EXCLUDES` — *excluded*, not *overridden* — so the bridge unit does
  not contain it and inherits nothing from it. Confirmed against the artifact,
  not the source list: `nm bazel-bin/bootstrap/stage2/velac2_bootstrap` has no
  `_pre_register_struct_fields`, no `_pre_register_fn_types` and no
  `_fa_prescan_module_consts` (it has `_codegen_decls` and `_pre_register_enum`).
* The mechanism it predicted is real: `bridge/codegen/decl_types.vl:62`
  `codegen_struct_decl` registers a struct's fields during **Pass 2, in file
  order** (`bridge/codegen/codegen_passes.vl` runs Pass 1 → 1b → 1c → 1d → 2),
  and a literal lowered before that point auto-registers the layout from itself
  at `bridge/codegen/expr_compound.vl:387`.
* Its own line citation was already stale when written — it cited
  `BUILD.bazel:210` for an entry that sat at `:220` at `5eceaed` — and it said so
  itself. **The illustration then rotted a third time inside this very fix:** the
  six-line note this change adds above that entry moved it to `:226`. So the
  corrected text cites the `_SRC_ONLY_EXCLUDES` entry **by name and gives no
  current line number at all** — the only version that cannot go stale again, and
  TD-DOC-01's "was at / now at" rule taken one step further: where the citation's
  own change moves the target, drop the number.

### What it got wrong, and the measurement

* **"Every same-file literal in that unit is exempted on a premise that does not
  hold there" overstates it by three orders of magnitude.** The premise fails only
  for a literal whose declaration is *below* it. Measured at `5eceaed` over the
  **289** files `_BRIDGE_SRCS` resolves to in the host configuration: **1034**
  same-file literals, of which **1** has its declaration below it —
  `src/codegen/llvm_api.vl:236`, `IrModule{ handle: h, ctx: self.handle }`, against
  `pub struct IrModule` at `:258` — and that literal **names both declared fields
  in declaration order**, so the layout it auto-registers is the declared one.
  Nothing in the tree relies on the unsound half of the exemption. (The src-side
  unit's 338 files give 1063 same-file literals and the same single above-use site,
  which is harmless there by Pass 1g.)
* **The suggested `--no-same-file-exemption` trial reports 0** — that is
  `--same-file=check` here, and `decl-above` reports 0 as well. Both are 0 for the
  same reason: there are currently **no partial same-file literals at all** in
  either unit. So the trial cannot distinguish the two modes on this tree; the
  discrimination is in the mechanism, and it is pinned by the self-test rather
  than by today's numbers.
* **Step (3) of the filed fix — "if it reports nothing, keep it on permanently as
  a ratchet" — is right for `decl-above` and wrong for `check`.** Turning off the
  exemption wholesale would put a threshold-0 gate on a population that is correct
  in both units. `decl-above` is the version that is sound *and* free of false
  positives, which is why it is the one wired.
* **A `bazel query 'labels(srcs, …)'` on the bridge target answers 299, not 289** —
  the union over the json-tier `select()`, while the configured target takes one
  branch. Read the count off the target's own `*_vls.txt`, or the `files scanned:`
  line in its log. All figures above were re-measured on the 289 and are unchanged
  from the 299 run. It matters beyond this row because **every glob size in this
  workstream came from that query** and the over-count is silent — and because it
  is **specific to a `select()`-bearing `srcs`**: the src-side twin answers **338**
  either way, its `srcs` being a plain `glob`. Recorded in **P-LIVE-069**, which is
  where a future counter will look.

### Evidence

`//bootstrap/stage2:struct_lit_layout_test`,
`:struct_lit_layout_bridge_test` and `//bootstrap/tests:check_struct_lit_selftest`
all green, with the bridge target's log now carrying
`mode: --same-file=decl-above` (a mode that never reached the checker would leave
that line reading `exempt`, so the log is the wiring check). Violations 0 and
`unparsed (exempts a real literal)` 0 in all three modes over both units. No
`.vl` was touched and no IR moved: `compiler_ll` digest
`a17dd8c965cce79e2a892f56bb8e208ef8423702932cff2cf3a3054670ce111d`.

### What is NOT closed

If a bridge file ever *does* put a same-file literal above its declaration and
truncate it, the bridge gate now fails — and the fix is a source change of the
TD-STRUCT-01 kind (complete the literal, or move the declaration above it), not a
threshold bump. `llvm_api.vl:236` is one edit away from being that case, so
`IrModule`'s literal is now load-bearing; it is a two-field struct and the gate
holds it.

## ~~🟡 TD-DOC-01~~ ✅ **DONE 2026-08-12** — the recorded test-suite envelope was arithmetically impossible; it is now a stated invariant plus a flake table

**Filed 2026-08-12 out of TD-OPT-05h's review; the arithmetic half was corrected
the same day in three places, and the envelope itself was rewritten 2026-08-12
(phase 2c) after a fourth column-moving mechanism was measured.** Documentation
only; no code was ever wrong.

**THREE places, not two.** The first draft of this entry listed `STATUS.md` and
`NEXT_SESSION.md` and closed with "corrected in both places". It missed the third,
which is **this file, 13 lines below its own header block** — `TECH_DEBT.md`
carried the identical *"the count moves between 35 and 36 (and the skipped count
between 7 and 8)"* sentence, in the same document as this entry. That miss is
itself the fan-out pattern TD-OPT-05h exists to sweep, and it is the reason to
grep the whole `docs/stage2/` tree for a figure before declaring a sweep complete,
rather than trusting the list in the entry.

The carriers, **with line numbers given for the tree the defect was in** — a
correction that lengthens a paragraph invalidates its own citation, which happened
to this entry's first draft twice:

| file | was at | corrected text now at | text |
|---|---|---|---|
| `docs/stage2/STATUS.md` | `:260` at `04d9756` | §6 "Known Test Failures" | *"(35/7 and 36/8 both observed)"* |
| `docs/stage2/NEXT_SESSION.md` | `:43-44` at `04d9756` | §0 "Sixty-second orientation" | *"the local-failure count moves between 35 and 36 and the skipped count between 7 and 8"* |
| `docs/stage2/TECH_DEBT.md` | `:18-19` at `04d9756` (`:20-26` before the first correction) | the header block, "THE ENVELOPE" | *"the count moves between 35 and 36 (and the skipped count between 7 and 8)"* |

The first draft cited `STATUS.md:260` and `NEXT_SESSION.md:50-51`. `:260` was
right for `04d9756` but by the time it was read it pointed at the *corrected* text
it quotes as the defect; `:50-51` was right for neither tree. **Both citations are
now section names rather than line numbers**, which is the only form that survives
its own correction. (The 2026-08-12 rewrite lengthened all three again, which is
the proof of the point.)

### Why the filed figure was impossible

All three sites presented their split as two splits of one envelope alongside a
fixed **747 pass / 2 fail-to-build out of 791**. Those cannot all be true:
791 − 747 − 2 = **42**, so if 747 pass then local-fail + skipped must sum to 42.
`35/7` sums to 42; **`36/8` sums to 44** and would require 745 passing. It is not
impossible in general — 745 passing needs two further independent flakes — but
nobody has observed or logged it, and the defect was quoting a *fixed* pass count
next to a *moving* split.

### What the envelope actually is

The canonical statement is now the header block of this file ("THE ENVELOPE"),
mirrored in `STATUS.md` §6 and `NEXT_SESSION.md` §0. In brief: the four numbers
sum to 791 always, `fail-to-build` is a fixed 2, the **37-entry failure list is
the invariant**, and **two flakes move two different pairs of columns**:

| `t524_executor_mt` | `t386_net_basic` | pass | build-fail | local-fail | skipped | list | source |
|---|---|---|---|---|---|---|---|
| PASSED | `FAILED`/`TIMEOUT` | 747 | 2 | 35 | 7 | **37** | measured, the canonical baseline |
| FAILED | `FAILED`/`TIMEOUT` | 746 | 2 | 36 | 7 | 38 | measured (run B, and the orchestrator's saved log at `5eceaed`) |
| PASSED | `NO STATUS` | 747 | 2 | 34 | 8 | **37** | measured by review 2026-08-12 at `5eceaed` (37-entry list, empty diff vs the canonical 37) |
| FAILED | `NO STATUS` | 746 | 2 | 35 | 8 | 38 | measured 2026-08-12 at `5eceaed` |

**The `34/8` a reviewer reported when this row was filed is not a mystery and not
a contradiction** — it sums to 42, the mechanism is that `NO STATUS` is counted in
the **skipped** column and `FAILED`/`TIMEOUT` in the local-fail one, and review
then reproduced the whole row directly (2026-08-12: `747 / 2 / 34 / 8`, `t524`
PASSED, `t386` NO STATUS, 37-entry list, empty diff against the canonical 37). Row 4 pins it by full accounting of one log: 745 `(cached) PASSED`
+ 1 `PASSED in` + 35 `FAILED in` + 2 `FAILED TO BUILD` + 7 `SKIPPED` + 1
`NO STATUS` = 791, reported as `746 tests pass, 2 fail to build, 35 fail locally,
and 8 were skipped`, with a **38-entry** list (canonical 37 + `t524_executor_mt`)
because the diff pattern matches `NO STATUS` as well as `FAILED` and `TIMEOUT`.
`t386_net_basic` therefore has **two** effects and only one of them changes the
list: its status shape moves it between the local-fail and skipped columns while
it stays in the list; passing outright removes it. `t524_executor_mt` re-measured
at `5eceaed`: **2/5** (orchestrator) and **4/5** (this session), i.e. inside
P-LIVE-068's recorded ~47% band and not a regression.

### Filed as fixed, with one thing deliberately not chased

**Which run produced the original `36/8` and what its pass count was** is still
unknown, and is now uninteresting: `34/8` — the shape a reviewer actually saw — is
explained, and `36/8` is most plausibly a `34/8` observation with the local-fail
number copied from a different run. Nobody has the log. Do not re-derive it; the
fix is the invariant plus the table above, and the rule that a split is meaningless
without its `pass` count.

**P-LIVE-068's hygiene lesson is folded into all three carriers** as a runnable
recipe: keep the full `bazel test` **log** in a directory you own (`mktemp -d`),
derive the failure list from it at diff time, and never write to `/tmp/before.txt`
— that path belongs to nobody, and a concurrent run of the same recipe overwriting
it once made a change look like it had *fixed* a test.

## ✅ TD-VAR-01 — `var x: T = <expr>` ignored the type annotation — FIXED

**Status: FIXED.** This silently broke `//bootstrap/stage2:velac2_self`
(self-hosting) for several commits.

**Root cause.** `detect_struct_type` (`codegen/stmt.vl`) assumed **every
`Type.method(...)` call returns `Type`** — true for `List.new()`, false for
`List.len()`, which returns `i64`. `detect_expr_type` returned that guess
unconditionally, and `codegen_var_decl` consulted the explicit annotation only
when inference returned `""`. So:

```vela
var a: i64 = List.len(xs)     // -> alloca ptr   WRONG
const b: i64 = List.len(xs)   // -> alloca i64   correct (const path is SSA-direct)
var c: i64 = 5                // -> alloca i64   correct (inference returns "")
```

The `ptr` alloca then produced `icmp slt i64 %i, ptr %count`, which `llc`
rejects outright — which is how it broke the self-compile.

**Fix, two parts:**
1. **Root cause** — `detect_type_from_callee` now consults
   `ctx.lookup_fn_ret_type("Type.method")` first and falls back to the
   receiver-name guess only when nothing is registered (`Self` excluded, since
   it *is* the receiver; `subst_type` applied for mono). Four return types were
   genuinely unregistered and are now declared: `List.len`, `List.push`,
   `Map.len`, `Map.set` — as return-*names* only, since the real definitions
   are already `define i64`, so registering a fn type would have been pointless
   ABI risk. This also fixes the *unannotated* `var n = List.len(xs)`.
2. **General guard** — in `codegen_var_decl`, an explicit annotation now
   outranks inference **when inference produced a pointer type and the
   annotation is a scalar**.

**Why the narrow rule rather than "annotation always wins".** Measured: both
forms produce byte-identical IR over `bootstrap/tests/velac2/*.vl` (538 files)
and `bootstrap/stage2/src/**` (366 files), so the corpus cannot distinguish
them — and therefore cannot rule out the general form's hazard. `type_name` is
not only the alloca class; it is also what `define_sym_typed` records for later
method and field resolution. For `var s: Shape = Circle.new()` the *inferred*
name is the more specific one, and the general form would discard it. The
narrow rule captures 100% of the measured benefit and structurally cannot touch
List/Map/struct/generic paths.

**Known residue** (deliberate, not blocking): `List.is_empty`, `Map.contains`
and `Map.is_empty` return `i1`, not `i64`. Registering `"bool"` would make
`typed_result_to_i64` emit a `zext` from a value the auto-declare types as
`i64` — trading one mismatch for another. So the *unannotated*
`var e = xs.is_empty()` still infers `List` and gets a `ptr` alloca. It does
not crash (uses go through `ptrtoint`), and the annotated `var e: bool = …` is
correct. A proper fix changes the declaration and the return name together.

`codegen_const_decl` and the `@stackless` path did not get part 2 — both are
SSA-direct so the crash class cannot occur there, though a `void`
`Type.method` could still record a wrong symbol type. No instances found in
either corpus.

## ✅ Self-host CI gap — FIXED

`bazel test //bootstrap/...` — the project's canonical, documented test command
(`.agents/config/agent-rules.yaml`) — **aborted at analysis and executed 0
tests.** One `llc_object` list comprehension in `bootstrap/stage2/BUILD.bazel`
was missing the `visibility = ["//bootstrap:__subpackages__"]` that both of its
sibling comprehensions carry, so every `s2rt_*` target it generates was
package-private. `//bootstrap/tests:t327_closure_edge` links
`s2rt_isolated_dispatch_shims`, failed **analysis**, and aborted the whole
build.

That is why a broken `velac2_self` went unnoticed across several commits, and
why a backlog of failures accumulated unchallenged.

After the one-line fix: **769 tests executed, 724 pass**, and
`t327_closure_edge` itself passes. Separately, `repro_all` — which carries the
self-host guards `fixedpoint_*` and `repro_velac2_*` — was an **orphan suite**
referenced by nothing; it is now in `:all`.

**Lesson:** a Bazel *analysis* error is silent-by-default at the suite level —
it does not fail a test, it prevents every test from running. Worth a periodic
`bazel test //bootstrap/... 2>&1 | grep "Executed"` sanity check.

## 🟠 TD-ARR-01 — no bounds check on dynamic `[N]T` / `&[T]` indices

**Severity: HIGH.** `xs[i]` with a runtime `i` lowers to a bare
`getelementptr inbounds`. Out-of-range access is UB (the `inbounds` makes it
immediate UB, not merely a wild access), and `-O2` may delete the surrounding
code. Constant indices *are* checked, in both the checker and — since M1's
follow-up — on the codegen path.

This matches the pre-existing `List` behaviour (stage1 `List.__index` is
documented "unchecked raw index access"), so it is not a regression relative to
`List`. But it means DEC-028's `arr.get(i) -> Option` has nothing behind it, and
it is a stack-corruption vector rather than a heap one. `codegen/bounds_check.vl`
(DEC-123) already exists for other constructs and is the natural home.

Not caught by the constant check: `xs[0 - 1]` and `xs[N + 1]`, because the
folder handles `IntLit`, `BoolLit` and unary-minus-`IntLit` only, not binary
arithmetic. `xs[-1]` *is* caught. Matching `checker/bounds.vl` exactly needs a
real constant folder.

**EM2 widened the surface for indices but NOT for ranges.** A slice's length is
a runtime value, so `s[i]` has no compile-time extent to check against at all.
Dynamic slice *ranges* (`xs[lo..hi]`) are **clamped** to `0 <= lo <= hi <= N`,
so `len()` can never lie and a length-driven loop (including `for x in s`)
cannot walk off the end — that hole was found in review and closed. Only the
element index remains unchecked, matching `List`.

## ✅ TD-STRUCT-01 — cross-module struct-literal auto-registration truncated the layout — FIXED

**Status: FIXED.** All 7 truncating literals now name every declared field at
its declaration-order position, the silent store-drop is a hard error, and a
threshold-0 static guard keeps it that way. Direction 3 below (register layouts
from `.vlmeta`) remains open and is still blocked on `emit_meta`.

**Root cause.** `codegen/expr_compound.vl` — when a struct literal named a type
whose layout was not registered in the current module (the normal cross-module
case, since `CodegenCtx` is per source file and `compiler_ll` ships
`emit_meta = False`), codegen auto-registered the layout **from the first
literal it happened to see**. If that literal omitted any field:

- `malloc` was sized to the literal's field count, not the declared count;
- field indices were assigned by **literal position**, not declaration order,
  so omitting a non-trailing field **shifted every later index**;
- the generated `T.__field_get_f` accessors GEP the *declared* index of the
  *declared* type, so reads past the truncated allocation were a heap over-read,
  and reads of shifted fields silently returned the wrong field.

**Instances** (survey of all 628 structs):

| struct | declared | first foreign literal | consequence |
|---|---|---|---|
| `UnaryExpr` (`ast/ast.vl:454`) | 4 | `parser/expr.vl:143` built `{op, op_pos, x}` | `is_mut` store dropped; `UnaryExpr.__field_get_is_mut` loaded at offset 24 of a 24-byte `malloc` |
| `Pos` (`token/token.vl:9`) | 4 | `mir/escape.vl:628` built `{line, col, offset}` | **`file` is field 0** — every later index shifted by one; `__field_get_offset` over-read. Benign only because all three values were `0` |
| `Pos` | 4 | `mir/lifetime.vl:151` | same |

**User-visible consequence.** `checker/expr.vl:361` reads `u.is_mut` to build
`Type.Ref(RefTypeInfo{ mutable: ... })`. It always read false, so `&mut x` typed
as `&T` and **`&mut` was unusable in any annotated binding**
(`const a: &mut i64 = &mut x` was rejected). This is why EM2 derives slice
mutability from the array's storage class rather than the `mut` token — the
token was unreadable.

**What was done:**

- All 7 sites now name every declared field at its declaration-order position
  (`is_mut: false` at `parser/expr.vl:143,147,151,164`; `file: ""` **first** in
  the `Pos` literals at `mir/escape.vl:628,651` and `mir/lifetime.vl:151`).
- `codegen_struct_lit` no longer skips a store when the field is absent from the
  registered layout — it is a hard `ctx.error` naming struct and field (same
  policy as H-S2-006). The message covers both causes, because a same-file typo
  reaches it too and `--check` does *not* reject unknown struct-literal fields.
- Ratcheting static guard `scripts/check_struct_lit.py`, wired as
  `//bootstrap/stage2:struct_lit_layout_test` and
  `:struct_lit_layout_bridge_test` at threshold 0. It flags foreign-file
  literals that omit a declared field, order the common fields differently from
  the declaration, or name an undeclared field. A foreign `P{}` naming *no*
  field is a `missing-field` violation, not a skip: it registers a zero-field
  layout, which is the worst case of all. Everything the checker cannot parse is
  counted and also fails the gate via `--max-unparsed 0` — printing the counters
  was not enough, because `.bazelrc` sets `test --test_output=errors` so the log
  is invisible on PASS.
- The checker itself is tested by `//bootstrap/tests:check_struct_lit_selftest`
  (22 fixture cases + 4 end-to-end checks). It is a threshold-0 gate over
  ordinary source, so a false positive breaks the build on innocent code, and
  it previously did exactly that
  for any literal mentioned inside a `//` comment, a string, a `/* */` block
  comment (which the lexer *nests*) or a DEC-041 triple-quoted / `r"""` raw
  multi-line string, and for an `impl Trait for S {` header. The lexical masker
  is shared with `check_field_getter.py` (`scripts/vela_source_mask.py`) and
  fails **closed** *for the forms it models*: an unterminated string, char
  literal, block comment or triple-quoted string masks to end of line/file
  rather than resuming as code. That guarantee is only as good as its coverage
  of the lexer — each of the three false-positive classes found in review was a
  string or comment form the masker did not yet know about, and the triple-quote
  hole was leaking a bare brace from `tools/mod/namespace.vl:431-436` into the
  code stream. If a new literal form is added to `lexer.vl`, `mask_code` must
  learn it in the same commit. The self-test target lives under `//bootstrap/tests` and not
  `//scripts` on purpose — the canonical command is `bazel test //bootstrap/...`
  and there are no CI workflows, so a `//scripts` test target never runs (the
  same orphan-suite failure recorded in STATUS.md for `repro_all`).
- Regression tests: `//bootstrap/tests:t931_check_mut_ref{,_err}`,
  `:t931_check_ref_narrow_err`, `:t931_struct_field_typo`,
  `:t931_xfile_struct_layout`, `:t931_xfile_struct_trunc`.

**Residual limitation — read this before trusting the diagnostic.** The hard
error only fires when a *later* literal in the same file names the omitted
field (the `UnaryExpr` shape: one truncating literal, then a complete one). If
**every** literal of a struct in a file omits the same field, nothing ever asks
for the missing index, so there is **no diagnostic at any stage** — undersized
`malloc`, silent over-read in the declaring module, exactly as before the fix.
For that shape `check_struct_lit.py` is the *only* guard, which is why it is
wired at threshold 0 and why its own self-test exists (see the `uniform_trunc`
fixture). Note also that `t931_xfile_struct_layout`'s negative direction is
**not** deterministic: truncating its literal makes `w_s` read 8 bytes past a
24-byte `malloc`, which may or may not observably fail.

**~~`src/codegen/expr_compound.vl` is at exactly 700 lines — the DEC-126 hard cap,
zero headroom.~~ STALE SINCE `481c706`, corrected 2026-08-12.** It was 700 at
`e6e6778`, when this paragraph was written; TD-OPT-04 took it to **678**, where it
still is, so there are 22 lines of headroom and the "next change has to split it"
urgency is gone. The seam below is still the right seam and is kept for that
reason. (The only file under `src/` + `bridge/` at *exactly* 700 today is
`src/tools/configure/configure_cli.vl`. Note also that 700 is a cap on new work,
not a description of the tree: **23** of the 353 files exceed it, up to
`src/codegen/expr_calls.vl` at 1404 — do not quote "the hard cap" as though it
were enforced.) When it is split it cannot be split naively: `BUILD.bazel:121` lists it in `_BRIDGE_OVERRIDES` and both
`srcs` globs are `glob(["src/**/*.vl"])`, so a new src file exporting
`pub fn codegen_struct_lit` would duplicate the bridge's symbol (H-S2-001) and
silently corrupt calls. The natural seam, recorded now so it is not discovered
under time pressure: **`codegen_struct_lit` (:557-647) plus the field-store
block, into a new `src/codegen/expr_struct_lit.vl`, adding it to
`_BRIDGE_OVERRIDES` in the same commit.** That is also where the next fix
lands: `t931_struct_field_typo/main.vl:11-13` documents that `--check` still
does **not** reject an unknown struct-literal field, so the diagnostic only
appears at codegen time.

**Follow-ons filed from this work:** TD-TYPES-02 (the `&mut` narrowing
behaviour change) and TD-FIELD-01 (the bridge's silent field-getter fallback,
found by the new hard error). The latter turned out to be a live heap over-read
in `mir/analysis.vl` and a dead escape-analysis fixed point in `mir/escape.vl`;
full write-up as H-S2-011 in
`.agents/knowledge/patterns/velac2-source-hazards.md`.

**Fix directions**, cheapest first — 2 done, 3 open:
1. ~~**Guard.** Cross-check the auto-registered count against `.vlmeta`.~~ Not
   viable on this path: there is no `.vlmeta` when `emit_meta = False`, which is
   the only case that reaches auto-registration. Superseded by the hard error
   plus the static guard above.
2. ✅ **Source fix.** Every literal names every field, held by
   `check_struct_lit.py` at threshold 0.
3. 🔴 **Real fix.** Register layouts from `.vlmeta` struct records for every
   module and make auto-registration *error* rather than guess. Blocked on
   `emit_meta = True` for `compiler_ll` (P-LIVE-055/056). Until then the
   uniform-truncation gap above stays open.

## 🟠 TD-TYPES-02 — no `&mut T` → `&T` / `&mut [T]` → `&[T]` narrowing coercion

**Severity: MEDIUM.** Binding a mutable borrow to a shared-reference annotation
is rejected:

```
const d: &i64 = &mut x        -> "type mismatch"   (valid code, rejected)
const s: &[i64] = &mut arr    -> "type mismatch"   (same, for slices)
```

`types_equal` (`types/builtin.vl:42-53`) compares `RefTypeInfo.mutable` as part
of the reference type and there is no subtyping step, so `&mut T` and `&T` are
simply different types. This is **sound** — it loses completeness, never
soundness — and it is deliberate, but it is over-strict: `&mut T` should be
usable everywhere `&T` is.

**Why it appeared now.** It was always the rule; it was just unreachable.
Before TD-STRUCT-01, `UnaryExpr.is_mut` was hard-false, so every `&mut x` typed
as `&x` and the comparison never had two different mutabilities to compare.
Making `is_mut` readable made the existing rule bite. The slice half has been
locked by `t996_check_slice_mut` since EM2 landed, so the two halves are the
same missing feature and are tracked together here.

**Blast radius is small:** call arguments are not checked against parameter
types at all today, so `f(&mut x)` into `f(p: &T)` is unaffected. Only annotated
bindings and returns hit it.

**Fix:** a one-way coercion at the `types_equal` call sites that accept a value
into an expected type (not in `types_equal` itself, which must stay an
equivalence for inference). Must cover refs and slices together.

Pinned by `//bootstrap/tests:t931_check_ref_narrow_err` and
`:t996_check_slice_mut` so the current behaviour cannot drift silently.

## 🟠 TD-FIELD-01 — bridge `codegen_field` resolves fields by name, silently

**Severity: HIGH** (currently 0 known live sites, but the mechanism is intact
and produces no diagnostic).

`bridge/codegen/expr_compound.vl` `codegen_field` (~:262-297) cannot type the
receiver of `r.field` when `r` came from a function defined *later in the same
file*. Rather than failing, it guesses by name: it scans the struct registry for
any struct having a field of that name whose `__field_get_` accessor has already
been emitted, prefers the fewest fields, and calls that accessor. If no struct
supplies the name it returns the **receiver pointer** as the field value. Both
outcomes are silent.

`src/codegen/expr_compound.vl` handles the same code correctly, so the bug
**self-heals at `velac2_self`** and is only present in the velac1-built
`compiler_ll` — i.e. in the production compiler. That is why it survived so
long.

Found via TD-STRUCT-01's new hard error. Four live sites, all now fixed:

| site | mode | consequence |
|---|---|---|
| `manifest_meta.vl` | receiver pointer, **then** wrong getter | whole `--dep-meta` struct/enum loader registered pointer bits as field names; hoisting the declarations cured that (mode 2) but left 4 mode-1 reads resolving `VariantPair.name` through `FieldPair`'s getter, benign only because `name` is index 0 in both — those needed explicit getters |
| `mir/analysis.vl` | wrong getter | `LivenessInfo` getters on a `GenKill` value read bytes 16..32 of a 16-byte `malloc`; gen/kill garbage for every block, feeding `mir/dce.vl` |
| `mir/escape.vl` | receiver pointer | `if r.esc_changed` became `trunc <malloc ptr> to i1` — constantly false, so escape analysis never propagated |
| `stdlib/fs_io.vl` | wrong getter | `FsPathResult` getters on an `FsWriteResult`; benign only because 3 fields share indices |

Nine mode-1 sites were found in total (4 in `manifest_meta.vl`, 2 in
`mir/analysis.vl`, 3 in `stdlib/fs_io.vl`). **Quote nine, not seven** — an
earlier draft counted only the benign ones, which reads as "mode 1 is cosmetic",
and the `mir/analysis.vl` pair was the worst bug in this task.

**Guard:** `scripts/check_field_getter.py`, wired as
`//bootstrap/stage2:t931_field_getter_compiler_ll` at threshold 0. It
SSA-tracks each `.ll` module: for `%r = call @f(..)` followed by
`@S.__field_get_k(%r)`, it flags any `S` that is not `f`'s source-declared
return struct. The scanner itself is tested by
`//bootstrap/tests:check_field_getter_selftest` (7 fixture cases + 3 end-to-end
checks) — same argument as the struct-literal self-test, and the two defects
that shipped in the scanner's first version (a signature-join loop with no
terminator for a brace-less `fn f(..) T` declaration, which fabricated 686
return types; and `SRC_FN_RE` run over raw source, which read a `pub fn` out of
a block comment) would both have been caught by it.

**Guard coverage is ~2%, and partial by construction.** Do not read a pass as a
general invariant:

- 5,471 `__field_get_` sites exist in `compiler_ll`; 111 (2.0%) are compared.
  868 are dropped because the callee is a mangled `Type.method` the scanner
  cannot resolve, and ~4,500 because the receiver is a load, a parameter or a phi
  rather than a call result. The run prints the breakdown; `modules scanned: 316`
  is not coverage. Keying `rets` on `Type.method` as well as the bare name lifted
  this from 60 sites (1.1%) to 111 with 0 additional findings — done.
- The wrong-getter mode is caught. The receiver-pointer mode is **not reliably**
  detectable, because `return obj` emits no getter call and both a pointer and a
  field value are `i64`. It is not undetectable: `trunc i64 %<result of a
  struct-returning call> to i1` is exactly the pattern that found the dead escape
  fixed point by hand, and it is sound because a `malloc` result is 16-byte
  aligned so the trunc is constantly false. Bool fields are the highest-value
  half of mode 2. **Follow-up: add that subset to the scanner.**
- The gate has **no coverage floor**: it would still PASS if `compared` collapsed
  from 111 to 0, which is the same silent-coverage-loss mode that
  `check_field_getter/multiline_string_fn` pins at the fixture level (it asserts
  `compared: 1`, not merely 0 findings). It is not ratcheted because `compared`
  has no correct invariant value — a hard 111 would break on any added function.
  **Follow-up: a loose `--min-compared` floor.**

**Real fix:** port the P-LIVE-050 hard error into
`bridge/codegen/expr_compound.vl`. Needs a survey first — src files may be
relying on the fallback, and the bridge is what builds the compiler, so a wrong
move here breaks the bootstrap. Deferred deliberately.

**Also filed here:**

- **`analyze_escapes` now really runs.** Before the `mir/escape.vl` fix,
  `changed` was the low bit of a `malloc` pointer, so it was constantly false and
  the loop exited after one pass. It now runs up to 20 RPO passes, each
  allocating two `copy_u64_list` per statement — for a result nothing reads:
  `mir_result_struct_escape_errors()` has no caller in `src/` or `bridge/`. It is
  on the default compile path (`enable_mir: true`, `main.vl:201`). Measured on
  the largest source file in the tree (`codegen/expr_calls.vl`, 1404 lines,
  6 interleaved trials of 10 runs): **0.267 s/run at one pass vs 0.307 s/run at
  twenty, +0.040 s, +14.9%**. Across a realistic 106-file / 42,783-line sweep the
  delta is ~0.07 s of ~4.0 s (≈1.7%) and sits inside run-to-run noise. So: real
  but small, and pure waste until EM3 consumes the result. Either wire the errors
  into diagnostics or gate the pass.
- **Lifting coverage above 2%** needs real def-use tracking through loads and
  phis, not a per-function `%r = call` map.

Full mechanism, minimal repros for both modes, and before/after IR for every
site: H-S2-011 in `.agents/knowledge/patterns/velac2-source-hazards.md`.

## 🟠 TD-ALLOCA-01 — `alloca` is emitted at the insert point, not the entry block

**Severity: MEDIUM-HIGH.** Every `LLVMBuildAlloca` in codegen is emitted at the
builder's current position. LLVM's SelectionDAG only turns **entry-block**
allocas into static frame objects; elsewhere a static-size alloca lowers to a
dynamic stack adjustment that is never released. Any allocation in a loop body
grows the stack without bound.

Measured (arm64, 8 MB stack, `-O0` — velac2's default):

| construct | site | result |
|---|---|---|
| `var t: i64 = 3` in a loop | `codegen/stmt.vl` var-decl path | SIGSEGV |
| `var xs: [4]i64` in a loop | `codegen/array_fixed.vl` (EM1) | SIGSEGV |
| `&dyn` coercion in a loop | `codegen/dyn_dispatch.vl` | same shape |

Crash threshold matches exactly: clean at 100 000 iterations, SIGSEGV at
600 000 (8 MB / 16 B = 524 288). Generated asm shows `mov sp, x0` in the loop
body with no matching restore. `-O2` hides it (SROA removes the alloca), which
is why it went unnoticed.

**EM2's slice header is already fixed** (`sl_entry_alloca` positions the builder
at the entry block), so slices are strictly better than their surroundings. The
general fix is an entry-block alloca helper used by every alloca site.

## 🟡 TD-DIAG-01 — `Checker.error` discards the source position

`checker/checker.vl:239-241` — `fn error(self, pos: Pos, msg: string)` pushes
only `msg`; `pos` is dropped. `warning` does the same, and `CodegenCtx.error`
never had a position parameter. **No diagnostic in velac2 carries a source
location.** Pre-existing, but M1 added ~16 type-position diagnostics whose
usability depends on it: "fixed-size array types are not supported as a struct
field yet" names neither the struct nor the field.

## 🟠 TD-OPT-02 — velac2 never emits the `"Debug Info Version"` module flag (H-S2-010)

**Severity: MEDIUM.** velac2 builds a `DICompileUnit` and attaches `!dbg`
everywhere, but never adds `!{i32 2, !"Debug Info Version", i32 3}` to
`!llvm.module.flags`. Consequences:

- Every downstream consumer prints `ignoring debug info with an invalid
  version (0)` and **discards all DWARF**. velac2's debug info has never
  reached a binary; objects have no `__DWARF` sections.
- `--emit obj` SIGSEGVs at the **default** level on some inputs
  (`t433_ring_buffer`, `bench_async`) in `DwarfDebug::finalizeModuleInfo`.
  Curiously `-O2` makes that crash go away.

**Fix.** Emit the module flag, then fix whatever DI bugs that surfaces — adding
the flag alone makes the verifier report `!dbg attachment points at wrong
subprogram for function` on essentially every module.

---

## Current Architecture

```
velac0 (Go) ──→ velac1 (Vela, i64 ABI) ──→ velac2_seed (test-only, bootstrap_chain)

Default build (post Stage 2.1):
velac2_frozen (checked-in seed/*.ll) ──→ velac2 (178 .vl + 12 .ll, ~74 KLOC)
                                              │
                                              ▼
                                        velac2_self (self-hosted, typed ABI)
```

**Typed ABI** is active: velac2 emits LLVM struct types, typed function
signatures, proper enum tagged unions, and ptr-based strings.

---

## Phase A — Typed ABI ✅ COMPLETE

All 8 subtasks completed. Typed function signatures, struct types, enum tagged
unions, string type, runtime updates, inject updates, and self-host v2 verified.

| Task | Description | Status | Commit/Tag |
|------|-------------|--------|------------|
| A.1 | Typed function signatures | ✅ | s224-fn-sigs |
| A.2 | Typed call sites | ✅ | s224-call-sites |
| A.3 | LLVM struct types for Vela structs | ✅ | s224-struct-types |
| A.4 | Proper enum tagged unions | ✅ | s224-enum-repr |
| A.5 | String as ptr (not i64) | ✅ | s224-string-type |
| A.6 | Runtime .ll signature updates | ✅ | s224-runtime-update |
| A.7 | Runtime typed fn registration | ✅ | s224-inject-update |
| A.8 | Self-host v2 + triple build verification | ✅ | s224-selfhost-v2 |

**Issues resolved by Phase A:**
P-LIVE-013, P-LIVE-015, P-LIVE-016, P-LIVE-019, P-LIVE-021, P-LIVE-022 (partial),
P-LIVE-023, P-LIVE-024, P-LIVE-025, P-LIVE-027, P-LIVE-028, P-LIVE-029,
P-LIVE-030, P-LIVE-032, P-LIVE-038

---

## Phase B — Codegen Correctness ✅ COMPLETE

All codegen correctness issues resolved with passing tests.

| ID | Issue | Status | Test |
|----|-------|--------|------|
| P-LIVE-031 | Escape sequences (`\n` → literal) | ✅ RESOLVED | t397_escape_sequences |
| P-LIVE-033 | Hex literals (`0xFF`) | ✅ RESOLVED | t399_hex_literals |
| P-LIVE-036 | `{` triggers interpolation | ✅ RESOLVED | t403_brace_escape |
| P-LIVE-011 | Module-level const = 0 | ✅ RESOLVED | t404_module_const_values |
| P-LIVE-020 | Cross-module constants = 0 | ✅ RESOLVED | t405_cross_module_const |
| P-LIVE-010 | linkonce_odr silent collisions | ⚠️ DESIGN LIMITATION | Mitigated by inject.bzl |

---

## Phase C — Pipeline Activation ✅ COMPLETE

HIR and MIR are wired into the production compilation path.
Analysis passes (borrow, escape, lifetime, DCE, dead-block) all activated.

| Task | Status | Notes |
|------|--------|-------|
| B.1 HIR in production path | ✅ | --hir flag, validates before codegen |
| B.2 MIR in production path | ✅ | --mir flag (auto-enables HIR), CFG analysis |
| B.3a Borrow checking | ✅ | 9fb2cdb (explicit getter pattern) |
| B.3b Escape analysis | ✅ | 9fb2cdb (explicit getter pattern) |
| B.3c Lifetime analysis | ✅ | 9fb2cdb (str_eq fix for arena names) |
| B.3d Dead block detection | ✅ | CFG reachability, t396_mir_dead_blocks |
| B.3e DCE | ✅ | run_dce(), t476_dce, t477_dce_intrablock |
| B.4 Self-host with HIR+MIR | ⏳ | Deferred — not blocking any current work |
| B.5 Linux ARM64 portability | ✅ | P-LINUX-001 (8e96e13), P-LINUX-002 (c23612e) |

---

## Phase D — Safety & Analysis Features ✅ ACTIVATED

| Task | Feature | Status | Commit |
|------|---------|--------|--------|
| s216-borrow | Borrow analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-escape | Escape analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-lifetime | Lifetime analysis | ✅ ACTIVATED | 9fb2cdb (str_eq fix for arena names) |
| s216-dce | Dead code elimination | ✅ ACTIVATED | DCE wired via run_dce() |
| s213-trait-bound | Trait bounds checking | ✅ DONE | Earlier commit |
| s214-secret | Secret\<T\> enforcement | ✅ DONE | Earlier commit |

---

## M1 Core Language ✅ COMPLETE (tagged stage2-m1)

| Task | DEC | Status |
|------|-----|--------|
| m1-error-model | DEC-128 | ✅ |
| m1-effect-wire | DEC-011 | ✅ |
| m1-exhaustive-match | DEC-034 | ✅ |
| m1-unused-result | DEC-035 | ✅ f66dc3d |
| m1-annotations | DEC-012 | ✅ 2daae42 |
| m1-std-fmt | DEC-113 | ✅ f679f54 |

---

## Phase E — Enhancements (Post-Bootstrap)

### Toolchain (implemented, working)
- [x] S2.18 vela fmt — source formatter
- [x] S2.19 vela mod — module manager init/add
- [x] S2.20 vela lint — source linter
- [x] S2.23 std.net — TCP/UDP networking

### s221 JSON Library (partially complete — remainder unblocked by Stage 2.1)
- [x] s221-json-types — JsonValue enum, JsonObject, JsonArray (bcb8dd2)
- [x] s221-json-parse — naive RFC 8259 parser (b941360)
- [ ] s221-json-emit — **unblocked** (default path no longer velac1; ready to pick up)
- [~] s221-json-serde — **part 1 done** (DEC-134, commit 766c959): `trait JsonSerializable` + i64/string/bool/f64/Foo impls + `json_parse_value` + roundtrip tests (t732/t733/t734). Part 2 (generic `impl<T> ... for List<T>`, Foo.deserialize) blocked on velac2 mono gap (Gap A below).
- [ ] s221-json-simd — **unblocked** (LLVM intrinsics available)
- [ ] s221-verify — queued behind s221-json-emit (needs emit for roundtrip tests)

### velac2 Trait/Generics Codegen Gaps (discovered during DEC-134, 2026-07-03)
All four block DEC-134 part 2 (generic `impl<T> JsonSerializable for List<T>`)
and broader generic-trait usage. Tracked in `docs/DEC/37.md`.

- **Gap A (CRITICAL)**: velac2 monomorphizer does NOT substitute type params
  in trait-bounded generic method calls. ~~`fn f<T: JsonSerializable>(v: &T) {
  return v.serialize() }` lowers to `call @T.serialize(...)` (undefined symbol).~~
  → **Part 1 RESOLVED** (commit f88e5a6): generic FUNCTION calls with explicit
  type args (`foo<i64>(x)`) monomorphize via Pass 3 re-codegen with a type-param
  →concrete substitution map. Verified by t736-t740 (transitive, multi-typearg,
  List<T> param).
  → **Part 2 RESOLVED** (commit pending): generic IMPL methods
  (`impl<T> Trait for List<T>` called as `list.serialize()`) monomorphize via
  a generic-impl registry + call-site detection (derive type args from the
  receiver's List elem type) + a second Pass 3 worklist. Verified by t741/t742
  (`list_of_i64.ser()` → `[1,2,3]`; `wrapper<List<i64>>` composing Part 1+2).
  The two worklists alternate to a fixed point so cross-registry discoveries
  (generic-impl body calling a generic fn, and vice versa) are processed.
  **Remaining Part 2 follow-ups** (latent, not exercised by current tests;
  tracked with full task breakdown in `docs/stage2/PLUGGABLE_COMPONENTS_PLAN.md`
  Phase 0b):
  - ~~Call-site dispatch is List-only; a user-defined generic struct `Foo<T>`
    with `impl<T> Trait for Foo<T>` needs a generic type-arg registry (the
    elem-type mechanism is List-specific).~~ **RESOLVED** (P0b.1, 2026-07-09):
    added `sym_generic_type_args` registry + call-site dispatch in
    expr_calls.vl + `register_mono_struct_fields` for mono'd struct field
    getters. Test t743 passes. Body still can't do `self.val.ser()` (P0b.3).
  - Map<K,V> generic-impl dispatch (needs both key + val types) — P0b.2 RESOLVED
    (covered by P0b.1's general multi-arg registry; t744 passes). Body still
    can't call self.len()/get() (mangled sym_type; separate follow-up).
  - Chained calls (`obj.field.ser()`) not routed through generic-impl dispatch —
    P0b.3 RESOLVED (List field case; t745 passes). `obj.field.method()` on a
    user-defined `Box<T>` field needs a struct-field generic-type-args registry
    (follow-up).
  - `>>` tokenization: `wrapper<List<i64>>` needs a space (`> >`) because the
    lexer tokenizes `>>` as Shr (parser limitation, pre-existing).
- ~~**Gap B (MAJOR)**: direct `string.serialize()` resolves to bare `@serialize`
  instead of `@string.serialize`~~ → **RESOLVED** (commit pending): expr_calls.vl
  now tries mangled `string.<method>` before bare `@<method>`; verified via
  t735_string_direct_dispatch.
- ~~**Gap C (MAJOR)**: `Self`-returning trait method emits i64 return instead of
  double for f64~~ → **RESOLVED** (commit pending): `pre_register_trait` now
  registers trait-method return/param types; `register_trait_method_typed_sig`
  substitutes `Self → Type` and builds a typed LLVM fn type; verified via
  t732 (f64.deserialize returns correct double).
- **Foo.deserialize / JsonObject navigation (DESIGN)**: the trait signature
  `fn deserialize(json: &JsonValue) Self` only receives `&JsonValue`; parsed
  objects live in a per-parse `JsonParseResult.objects` list indexed by
  `container_id`. Navigation requires threading a document/arena handle through
  the trait signature (DEC-134 §4 spec includes `arena: &Arena` — add it in
  part 2). Not a bug; an API-design follow-up.

**Latent follow-up (from Gap B/C review)**: `find_trait_for_method` returns ANY
trait defining the method name, regardless of receiver. If a future runtime
bare-name string method (e.g. `len`) collides with a trait method name,
`string.len()` could route to `@string.len` (nonexistent). Currently safe (no
trait registers `len`/`byte_at`). Fix when a collision arises: pass receiver
type into the lookup to disambiguate.

### velac2 Parser Gap (pre-existing, surfaced 2026-07-03)
- **t507 `"{"` parse bug**: `const result = json_parse("{")` at
  `bootstrap/tests/velac2/t507_json_parse.vl:267` triggers velac2's string
  interpolation parser ("unterminated interpolation"). P-LIVE-036 class issue
  but in velac2 (not velac1). Surfaced when a stdlib_lib edit invalidated
  t507's stale cache. Fix: velac2 lexer should not activate interpolation on
  `{` inside a non-raw string literal (or the test should use a raw string /
  helper). Low priority — only affects the test, not production code.

### Bootstrap refresh BLOCKED (pre-existing, surfaced 2026-07-03)
The frozen-seed refresh protocol (STAGE21_PLAN.md §7) fails at step 1
(`bazel build //bootstrap/stage2:selfcompile_ll`) on
`stdlib/encoding/json/json_config.vl:40` — `when feature("json_simd")`
errors "unknown feature in when condition". The `@feature("json_simd",
default=false)` declared at json_config.vl:11 is NOT registered as a
`Decl.Feature` by the time the `when` block at line 40 is parsed
(`parse_file` at parser.vl:427 threads a per-file `features` map, but the
`@feature` top-level annotation isn't producing a `Decl.Feature` that the
map-register arm at parser.vl:447 matches). This is a pre-existing gap in
the `@feature` conditional-compilation pipeline, independent of the
DEC-134/Gap A/B/C work. Reproduces with all Gap A/B/C commits stashed.
**Impact**: blocks moving `json_serialize<T>` + `impl<T> JsonSerializable
for List<T>` into `serializable.vl` (which is compiled by velac2_frozen,
which can't self-refresh until this is fixed). Fix path: investigate why
`@feature(...)` at json_config.vl:11 doesn't produce a `Decl.Feature`
(likely the top-level annotation parser routes it as an annotation on the
following decl rather than a standalone FeatureDecl); wire it to populate
the `features` map before `when` evaluation.

### Not yet implemented
- [ ] S2.22 SHA-256, HMAC, CSPRNG — tests exist (s222), stubs only
- [x] S2.24 Async/concurrency — ✅ Done (s224, 10 tests t501-t510)
- [x] S2.25 FFI/security — ✅ Done (s225, 5 tests t511-t515)
- [x] S2.26 Bare-metal + WASM runtimes — ✅ Done (s226, 8 tests t516-t523)

### Dependency Management
- [ ] s219-mvs — Minimum Version Selection
- [ ] s219-mod-vendor — Package vendoring (needs HTTP client)
- [ ] s219-mod-tidy — Unused dep removal (needs import analysis)

---

## Pitfall Registry — Audit Results (2026-06-17)

### ✅ Resolved (25 issues)

All verified with passing tests.

| # | Issue | Resolution | Test |
|---|-------|------------|------|
| P-LIVE-013 | Struct field reads lose type | Typed ABI (GEP-based field access) | t389, t406, t422 |
| P-LIVE-015 | string[i] → List.__index | Typed ABI (byte_at dispatch) | t402 |
| P-LIVE-016 | 5+ arg method calls drop args | Typed ABI (typed fn sigs) | t410, t411 |
| P-LIVE-019 | Enum payload heuristic | Typed ABI (enum_registry.vl) | t390, t408 |
| P-LIVE-021 | List.len(&list) wrong pointer | Typed ABI (ptr semantics) | t401 |
| P-LIVE-023 | types_equal crashes compound types | Name-based equality | t420, t421 |
| P-LIVE-024 | Method call on match-extracted crash | Typed ABI (IntToPtr) | t419 |
| P-LIVE-025 | TraitDecl multi-field crash | Typed ABI (struct fields) | t440–t445 |
| P-LIVE-027 | type_name + concat crash | String type fix | t407 |
| P-LIVE-028 | Large enum params corrupt | Typed ABI (tagged unions) | t390, t413 |
| P-LIVE-029 | Heap-allocated enums | Typed ABI (ptr constructors + GEP) | t390 |
| P-LIVE-030 | string + = add i64 | String type (string_concat) | t398 |
| P-LIVE-032 | .len() → List.len in nested if | String type fix | t400 |
| P-LIVE-037 | `impl` reserved keyword | impl works as keyword | t440–t445 |
| P-LIVE-038 | slice.len() → List.len | String type fix | t401 |
| P-LIVE-031 | Escape sequences not processed | Codegen escape processing | t397 |
| P-LIVE-033 | No hex literals | Lexer hex parsing | t399 |
| P-LIVE-036 | `{` triggers interpolation | Brace escape `\{` | t403 |
| P-LIVE-011 | Module-level const = 0 | Codegen constant emission | t404 |
| P-LIVE-020 | Cross-module constants = 0 | Inject constant preservation | t405 |
| P-LINUX-001 | Hardcoded macOS triple | LLVMGetDefaultTargetTriple() | 8e96e13 |
| P-LINUX-002 | Nested enum ashr corruption | Typed ABI enum in seed | c23612e |
| P-LINUX-003 | Wrong data layout | Fixed with triple fix | 8e96e13 |
| P-LIVE-039 | (struct ABI subset) | Typed ABI | t412–t416 |
| P-LIVE-040 | (struct ABI subset) | Typed ABI | t412–t416 |

### ⚠️ Partially Resolved (1 issue)

| # | Issue | Status | Notes |
|---|-------|--------|-------|
| P-LIVE-022 | Map\<K,V\> struct fields | Tests pass (t412, t413) | Workaround in mod_init.vl avoids List\<string\> |

### 🔴 Still Open — Low Severity (3 issues)

These are velac1 parser/codegen limitations with known workarounds, not correctness bugs.
They go away when velac2 self-hosts.

| # | Issue | Severity | Workaround |
|---|-------|----------|------------|
| P-LIVE-003 | Trailing comma parse error | LOW | Omit trailing commas |
| P-LIVE-004 | Missing comma confusing error | LOW | Parser limitation, not blocking |
| P-LIVE-045 | guess_receiver_type ambiguity | LOW | Use explicit `List.len(x)` / bare `len(s)` |

### ⚠️ Codegen — `call_with_actual_fn_type` ZExt default (partially fixed)

`bootstrap/stage2/src/codegen/expr_calls.vl` `call_with_actual_fn_type`
unconditionally `LLVMBuildZExt`s narrow C return values to i64. This is
incorrect for signed C returns (e.g. an i32 -1 surfaces as i64
0x00000000FFFFFFFF instead of 0xFFFFFFFFFFFFFFFF).

- **Fixed (2026-04-22, commit `c1eaa88`)**: `@capabilities(trap)` FFI
  path applies a Trunc+SExt fixup based on the registered inner T name.
- **Still latent**: 4 other `call_with_actual_fn_type` callers in
  `expr_calls.vl` (typed-ABI fallback paths) still ZExt unconditionally.
  No test triggers the bug today because typed registration normally
  succeeds before falling through. Future fix: thread an optional
  `fn_name` parameter and consult `lookup_fn_ret_type` for signedness;
  or add a name-aware variant.


### ✅ Recently Resolved (moved from Open)

| # | Issue | Resolution |
|---|-------|-----------|
| P-LIVE-001 | No `!` operator | BY DESIGN — DEC-06 defines `not` keyword |
| P-LIVE-005 | No `as` type cast | BY DESIGN — use typed variable declarations |
| P-LIVE-012 | for-in ref = 0 iterations | RESOLVED — codegen_for_iter() (t406) |
| P-LIVE-042 | type_name workarounds | RESOLVED — all 9 sites use types_equal() (f15a34c) |
| P-LIVE-043 | Unwired checker functions | RESOLVED — narrowing (3 sites), secret (2 sites), compatible (7 sites, 9dca3c0) |

### ❓ Unconfirmed / Not Tested (5 issues)

These may be resolved by typed ABI but have no specific test coverage.

| # | Issue | Severity | Notes |
|---|-------|----------|-------|
| P-LIVE-034 | open() mode_t corrupted | MEDIUM | No filesystem test; typed ABI may fix |
| P-LIVE-006 | List.clone() missing | LOW | Not implemented in stdlib |
| P-LIVE-014 | Cannot construct C arrays | LOW | No array construction test |
| P-LIVE-026 | Nested generics parse error | LOW | No specific test |
| P-LIVE-035 | String literal memory read-only | LOW | No mutability test |

### 📝 Design Limitations (not bugs)

| # | Issue | Type |
|---|-------|------|
| P-LIVE-010 | linkonce_odr collisions | Mitigated by inject.bzl |
| P-LIVE-017 | Enum sentinel value 0 | Convention |
| P-LIVE-018 | Debug self-hosted: compare IR | Technique |
| P-LIVE-002 | Multi-line fn params | Likely resolved (parser has skip_newlines) |
| P-LIVE-007 | Raw string in interpolation | Edge case |
| P-LIVE-008 | Em dash in comments | Unicode edge case |
| P-LIVE-009 | `@` in interpolated strings | Edge case |

### Testing Gap: Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot import
multi-module stdlib. This means checker tests (e.g., t506_json_types) reimplement
type stubs locally rather than validating the actual stdlib API surface. Runtime
behavior of stdlib modules is validated by velac1 compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker tests
to import real stdlib modules instead of reimplementing types inline.

### JSON Parser Known Limitations (s221-json-parse)

1. ~~**f64 arithmetic broken**~~ ✅ RESOLVED (095871a) — `expr_is_float()` detection
   + `float_binop()`/`float_cmp()` dispatch to `LLVMBuildFAdd`/`FSub`/`FMul`/`FDiv`/`FCmp`.
   Test: t508_float_arith.

2. **Integer limit at 18 digits**: Conservative bound to prevent silent overflow
   without checked arithmetic. Rejects valid 19-digit i64 values like
   `9223372036854775807`. Fix when velac2 supports checked arithmetic or typed ABI
   enables proper overflow detection.

3. **Non-ASCII \uXXXX → "?"**: Codepoints > 127 produce placeholder "?" because
   velac1 has no UTF-8 byte-sequence encoding helper. Fix by adding
   `__vela_utf8_encode(codepoint: i64) string` to runtime.

---

## Execution History

All phases listed with final status. See git tags for detailed commits.

```
Phase A: Typed ABI ✅ COMPLETE
  A.1–A.8: All done. Typed function signatures, struct types, enum tagged
  unions, string type, runtime updates, inject updates, self-host v2.

Phase B: Pipeline Activation ✅ COMPLETE
  B.1 ✅ HIR in production path (--hir flag)
  B.2 ✅ MIR in production path (--mir flag, auto-enables HIR)
  B.3 ✅ Analysis passes: borrow, escape, lifetime, dead-block, DCE
  B.4 ⏳ Self-host with HIR+MIR — deferred (not blocking)
  B.5 ✅ Linux ARM64 portability (triple fix + typed ABI enum in seed)

Phase C: Compiler Polish ✅ COMPLETE
  C.1 ✅ Escape sequences (P-LIVE-031) — t397
  C.2 ✅ Hex literals (P-LIVE-033) — t399
  C.3 ✅ Module constants (P-LIVE-011, P-LIVE-020) — t404, t405
  C.4 ✅ Brace escape (P-LIVE-036) — t403

Phase D: Enhancements — COMPLETE (except stage2.1 deferred items)
  D.1 🟡 JSON library (types+parse done; emit/serde/simd deferred to stage2.1)
  D.2 🟡 Crypto (SHA-256, HMAC) — stubs + tests exist (s222)
  D.3 ⬜ HTTP client + registry protocol — deferred to stage2.1
  D.4 ✅ Async/concurrency — done (s224, 10 tests)
  D.5 ✅ FFI/security/sandbox — done (s225, 5 tests)
  D.6 ✅ Bare-metal + WASM runtimes — done (s226, 8 tests)

M1: Core Language ✅ COMPLETE (tagged stage2-m1)
  Error model, effect annotations, exhaustive match, unused result,
  annotations, std.fmt — all committed.

R1: Async benchmark self-verification ✅ LANDED (f6a765b)
  bench_async silently dropped 99744/100000 tasks and reported a per-op
  figure for work it never did. Now asserts completed == n and
  sum == n(n+1)/2, prints timings only after verification, and runs in
  velac2_all. Re-baselined 85 -> 18 ns/task (4.7x), replacing a retracted
  8.3x claim. Guard: bench_async, bench_async_lto.

R2: LLVM middle-end optimizer + -O flags ✅ LANDED (5d27c23)
  OptPipeline had zero call sites; velac2 shipped unoptimized IR. Now
  -O0..-Oz are wired in both compile paths. Default UNCHANGED and
  byte-identical. Exposed TD-OPT-01 and TD-OPT-02.
  Guard: t998_opt_flag, t998_opt_flag_default.

TD-OPT-03: call/callee ABI mismatches ✅ FIXED
  vela_build_call now coerces every direct call's operands to the callee's
  actual LLVM param types; 7 runtime declarations corrected; the second
  declaration path (get_or_declare_test_fn) now consults the typed registry.
  6029 -> 0 across 503 test modules; compiler_ll stays 0; llvm-link case
  44 -> 0. Guarded at threshold 0 by scripts/check_call_abi.py + 3 targets.
  The original triage was INVERTED for ~3300 sites -- see the entry.
  Return-type mismatches: TD-OPT-04, largely FIXED 2026-08-10
  (compiler_ll 140 -> 0, test IR 142 -> 56 / 174 -> 32). Remaining:
  TD-OPT-05 (whole-program, pre-existing, blocks default -O; PARTIAL
  2026-08-10: 6355 -> 1552 by giving the bridge a Pass 1c, 4844 call
  sites over 17 symbols; whole-program PARAMETER mismatches also fell
  11627 -> 3580 as a second-order effect, now ratcheted by
  t921_call_abi_linked -- TD-OPT-05b, DONE 2026-08-10; then 1552 -> 663
  and 3580 -> 2800 on 2026-08-11 by TD-OPT-05c, which gave Pass 1c a
  void half (30 names) and the lowering sites a void-aware call name),
  TD-ENUM-02, and the residual families in the TD-OPT-04 table.

TD-VAR-01 ✅ FIXED: detect_struct_type assumed every Type.method() returns
  Type, so `var n: i64 = List.len(xs)` allocated a ptr and emitted IR llc
  rejects. Now the registered return type wins over the guess (4 runtime
  return types registered), plus a scalar annotation outranks a pointer
  inference. Pre-existing (reproduced at 989f1d4) but EM1 tripped it,
  silently breaking velac2_self. Workaround reverted.

Self-host CI gap ✅ FIXED: `bazel test //bootstrap/...` aborted at ANALYSIS
  (one llc_object comprehension missing visibility) and ran 0 tests. Now 769
  execute, 724 pass. repro_all -- which carries fixedpoint_*/repro_velac2_* --
  was an orphan suite and is now in :all.

TD-OPT-01: Enum param ptr/i64 ABI ✅ FIXED
  is_ptr_type's "uppercase => pointer" heuristic disagreed with
  resolve_vela_to_llvm_type for no-payload enums. Fixed via ctx-aware
  ctx_is_ptr_type + signature-driven argument coercion + deriving the
  param alloca from the actual LLVM signature. -O2 crashes 10 -> 0;
  silent miscompiles 2 -> 0; define-internal mismatches -> 0.
  ~3136 declare-only mismatches remain -> TD-OPT-03.
  Guard: t999_enum_param_abi, t999_enum_param_abi_opt.

EM1: [N]T fixed-size arrays ✅ LANDED
  The extent was discarded by the checker and the type lowered to a
  pointer, so `const xs: [4]i64` emitted two heap allocations. Now the
  extent is const-folded and codegen emits a real [N x T] alloca (or a
  .rodata constant) with GEP indexing — zero heap, zero List.* calls.
  Also revived compile-time bounds checking, which was INVERTED (it had
  rejected every valid constant index against size 0).
  Scope: local var/const bindings only; every escaping position is a hard
  error. Follow-ups: EM2 ✅ LANDED, TD-ARR-01 (dynamic index bounds).
  Guard: t997_fixed_array{,_ir,_opt,_oob,_oob_codegen,_nonconst_size}
  plus 5 negative escape tests.

EM2: &[T] fat-pointer slices ✅ LANDED
  EM1 gave [N]T inline storage but no extent, so nothing could cross a
  function boundary. A slice is now a pointer to a 2-word {ptr,len} header
  alloca'd in the creating frame's ENTRY BLOCK -- one word on the wire,
  zero ABI change, same mechanism as DEC-094's build_dyn_fat_ptr. Enables
  &xs, &mut xs, xs[a..b], s[i], s[i] = v, s.len(), `for x in s`, and
  temporaries like xs[a..b][i].
  Also closed a latent H-S2-009: resolve_type_expr_to_llvm had no Slice arm
  and lowered &[T] to a native int while ffi.vl lowered it to ptr; and
  checker/resolve.vl was dropping SliceTypeExpr.mutable, so &[T] and
  &mut [T] compared equal.
  Review found 7 holes in the first cut, all closed: two classifiers had
  drifted (Ident-only vs full), so temporaries fell through to
  List.__index -- a silent wrong answer and a silently dropped store;
  dangling headers via enum payload, field/global assign and List.push;
  a &[T] annotation laundering an arbitrary integer; cross-module
  mutability checks inert (wrote to .rodata, SIGBUS); and dynamic ranges
  producing a len() that lied. Dynamic ranges are now clamped.
  Exposed TD-STRUCT-01 and TD-ALLOCA-01.
  Guard: t996_slice{,_opt,_opt_ir,_ir,_temp,_range_dyn} + 14 negatives
  + t996_check_slice_mut{,_ok} + 2 cross-module tests.
```

---

## P-LINUX: Linux ARM64 Portability ✅ RESOLVED

> Added: 2026-03-16
> Resolved: 2026-03-16 (B.5c seed refresh with typed ABI enum handling)

All three Linux issues resolved:
- **P-LINUX-001**: Hardcoded macOS triple → `LLVMGetDefaultTargetTriple()` (8e96e13)
- **P-LINUX-002**: Nested enum `ashr` corruption → typed ABI enum in seed (c23612e)
- **P-LINUX-003**: Wrong data layout → fixed with triple fix (8e96e13)

Docker test suite verified: HIR/MIR tests pass, bootstrap chain verified on Linux ARM64.

### Historical Context (P-LINUX-002 Root Cause)

The original i64 ABI encoded enum payloads via shift/or: `(value << 8) | tag`.
Nested enums double-shifted, pushing 48-bit Linux pointers into the sign position.
`ashr` extraction sign-extended, producing invalid kernel-space addresses.
Typed ABI eliminated this by using GEP-based extraction from tagged unions.
See commit c23612e for the seed refresh that fixed this.

---

## Known Limitations (Non-Pitfall)

### Testing Gap: Latent inline-test failures (TD-INLINE-01)

Discovered 2026-04-22 during H-S2-006 follow-up audit. When wiring
`stage2/src/runtime/*.vl` and `stage2/src/tools/*.vl` inline `test`
blocks into Bazel via `vela_inline_test`, four files surface latent
failures unrelated to H-S2-006:

| File | Failure | Notes |
|---|---|---|
| `runtime/security/bpf_filter.vl` | Segfault on test 1 (`bpf_encode_profile`) | Likely pointer/list issue in encoder |
| `runtime/security/process_ffi.vl` | Segfault on test 2 (`pool init and worker states`) | Worker state struct |
| `tools/build/kconfig.vl` | Segfault on test 3 (`add and query features`) | Feature list manipulation |
| `tools/build/rbe.vl` | Assertion fail on `rbe_format_cluster_text contents` (line 477) | Worker `address` field not appearing in formatted output |

These tests were never run before (no Bazel target referenced them),
so the bugs went undetected. Wiring is **excluded** from
`//bootstrap/tests:stage2_runtime_inline_tests` until each is
investigated. Fix-then-wire each as a separate task.

### Testing Gap: Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot import
multi-module stdlib. Checker tests reimplement type stubs locally rather than
validating the actual stdlib API surface. Runtime behavior is validated by velac1
compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker tests
to import real stdlib modules.

### JSON Parser Known Limitations (s221-json-parse)

1. ~~**f64 arithmetic wrong**~~ ✅ RESOLVED (095871a) — `expr_is_float()` + float
   LLVM instruction dispatch. Test: t508_float_arith.

2. **Integer limit at 18 digits**: Conservative bound to prevent silent overflow.
   Rejects valid 19-digit i64 values like `9223372036854775807`.

3. **Non-ASCII \uXXXX → "?"**: Codepoints > 127 produce placeholder "?" because
   no UTF-8 byte-sequence encoding helper exists. Fix by adding
   `__vela_utf8_encode(codepoint: i64) string` to runtime.

### Workaround Cleanup Opportunity

Now that escape sequences work (t397), the `fmt_newline_str()` / `fmt_tab_str()`
workaround pattern in ~15 files can be gradually replaced with direct `"\n"` /
`"\t"` string literals. Not urgent — workarounds still function correctly.

---

## Metrics (2026-04-11)

| Metric | Value |
|--------|-------|
| Source files (.vl) | 178 |
| Runtime files (.ll) | 12 |
| Total LOC | ~74,500 |
| velac2 tests passing | 61/62 (1 pre-existing t201_version) |
| Known pitfalls | 39 original — 30 resolved, 3 open (LOW), 5 unconfirmed, 3 design |
| Linux portability | ✅ All P-LINUX issues resolved |
| MIR passes active | 5 (borrow, lifetime, escape, DCE, dead-block) |
| Phase status | A ✅ B ✅ C ✅ D 🔄 M1 ✅ |
| Sprints complete | s210–s227 (all tagged) |

---

## Blocked Tech Debt — Root Cause Analysis

> **Status update (2026-04-17 — Stage 2.1 Phase 3 landed):** All items in this
> section are **UNBLOCKED on the default build path**. `compiler_ll` and
> `stdlib_ll_raw` are compiled by `velac2_frozen` (from checked-in seed .ll
> files), so velac1 is no longer in the default chain. The items remain listed
> here for historical context; pick-up of each is tracked separately as
> post-Stage-2.1 follow-up work (Phase 5 in `STAGE21_PLAN.md`).

Three tech debt items were permanently blocked by velac1 (stage1 compiler)
limitations. Per project rules, stage1 source is never modified.

### p0d: Platform .ll → C conversion — CANCELLED
User vetoed C code approach. Options: (a) keep as .ll, (b) rewrite in Vela
with FFI when velac2 self-hosts. Not actionable now.

### p3: Split codegen.vl (893 LOC) — ✅ UNBLOCKED (post Stage 2.1)
velac1 only generates struct field accessors in the struct-defining file.
Splitting codegen.vl across files would require workarounds for every field
access. With velac2_frozen on the default path this constraint is gone; the
split is queued as a Phase 5 follow-up.

### p4: Audit/rewrite runtime .ll files — ✅ UNBLOCKED (post Stage 2.1)
Converting .ll files to .vl previously broke the Docker (Linux ARM64) binary
layout, causing velac2 to segfault during codegen. That was the P-LIVE-040
class of issue — the self-hosted binary was sensitive to link-time object
ordering introduced by velac1's i64 ABI. With velac2_frozen (ptr ABI) on the
default path, this layout dependency is eliminated and the audit can proceed.

### p0c/p0e: Stage1 .ll → .vl conversion — STALLED (now obsolete on default path)
These were attempts to improve stage1's runtime by converting hand-written
.ll to compiled .vl. Progress: 4/18 files converted. Stalled because the
remaining files need velac0 features. **Default path no longer uses stage1**,
so the remaining conversions are low priority — stage1 is exercised only by
the `bootstrap_chain` test.

### Summary
All blocked items shared one root cause: **velac1's limitations**. Stage 2.1
broke the default build's dependency on velac1, unblocking each item for
follow-up work at its own cadence.

---

## Stage 2.1 — ✅ LANDED (Phase 3 in commit e3b9020, 2026-04-17)

### What it is
Replace `velac2_seed` (produced by velac1) with `velac2_frozen` (rebuilt from
checked-in .ll files under `bootstrap/stage2/seed/`) as the compiler used for
`compiler_ll` and `stdlib_ll_raw`. This breaks the default-path dependency
on velac1 entirely. `bootstrap_chain` still verifies full boot from
`velac0 → velac1 → velac2_seed`.

### Old default chain
```
velac1 → velac2_seed → velac2 → velac2_self (proof only, not used)
```

### New default chain (post Stage 2.1)
```
velac2_frozen (checked-in seed/*.ll) → velac2 (production)
```

### What it unblocked
| Item | Why blocked previously | Status after Stage 2.1 |
|------|----------------------|------------------------|
| s221-json-emit | Throwaway code under velac2_seed limits | ✅ unblocked; full string handling, closures available |
| s221-json-serde | Needed generics + trait dispatch | ✅ unblocked |
| s221-json-simd | Needed LLVM intrinsics | ✅ unblocked |
| p3 (split codegen) | velac1 field accessor limitation | ✅ unblocked |
| p4 (.ll audit) | Binary layout sensitivity | ✅ unblocked |
| p0c/p0e (stage1 .ll→.vl) | Stage1 improvements pointless | ✅ low priority (stage1 test-only) |
| All default-path tech debt | velac1 limitations propagated | ✅ clean break from velac1 on default path |

### Prerequisites (all met — historical record)
1. ✅ velac2_self produces byte-identical output to velac2 (fixed-point proven at tag stage2-t8)
2. ✅ velac2_frozen binary rebuilt from checked-in seed .ll files (`bootstrap/stage2/seed/`)
3. ✅ Build rules switched from `velac1 → seed` to `frozen_seed → velac2` in `e3b9020`
4. ✅ Full test suite passes with new chain on macOS + Docker

### Historical risk (now resolved)
The fixed-point was proven at tag stage2-t8 but broke after s217 source changes
(P-LIVE-039 ABI layout sensitivity). That was ultimately resolved via the
p30-hir and p30-catB task series before the Phase 3 swap.

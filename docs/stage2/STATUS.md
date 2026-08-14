# Stage 2 — Status & Unfinished Work

> **Last updated:** 2026-08-11
> **Purpose:** Single-source-of-truth for what's done, what's broken, and what's
> next. This is the **TOC (table of contents)** for all stage2 work — every
> detailed plan doc links from here, and every status change flows back here.
> **Maintained by:** the stage2 orchestrator (or any developer). Update when
> status changes. Exempt from dual-model review (docs-only change).

---

## Maintenance Protocol — Read This First

### How this doc relates to the detailed docs

```
STATUS.md (this file)
  ├── §1–§5: Area summaries (bootstrap, compiler, async, JSON, platform)
  │         Each links to detailed plan docs.
  ├── §6: Known test failures (links to PREEXISTING_FAILURES_TODO.md)
  ├── §7: Unfinished work — prioritized (P0→P3) with links
  └── §8: Documentation index — every .md file with ✅/⚠️/📦 status
```

**STATUS.md is the index.** The detailed docs (`SEEDLESS_BOOTSTRAP_PLAN.md`,
`ASYNC_LOWERING_DESIGN.md`, `JSON_IMPROVEMENT_PLAN.md`, etc.) are the
*implementation records*. When a feature is implemented, both the detail
doc and STATUS.md should be updated in the same commit.

### Status legend

| Marker | Meaning | Action |
|--------|---------|--------|
| ✅ | Done / current / passing | No action needed. |
| ⚠️ | Stale or partially done | Update the doc (see below) or finish the work. |
| ❌ | Not implemented / broken | Implement or fix (see §7 for priorities). |
| 📦 | Historical / archived | Add a superseded banner; don't delete. |

### When you complete a task (implement a feature, fix a bug, etc.)

1. **Update the detailed doc** for that area (e.g.,
   `JSON_IMPROVEMENT_PLAN.md` for JSON work, `ASYNC_LOWERING_DESIGN.md`
   for async). Check the box, update the status line, add the commit hash.
2. **Update STATUS.md** — the relevant §1–§5 area summary and, if the
   doc's status changed, the §8 documentation index table.
3. **Update the "Last updated" date** in the STATUS.md header.
4. **Commit both together** — `docs(stage2): update <area> status — <task>`.
   Reference the implementation commit in the doc.

### When you supersede a doc (e.g., a plan is replaced by a newer approach)

Add a **superseded banner** at the top of the old doc, following the
pattern established in `STAGE21_PLAN.md`:

```markdown
> **SUPERSEDED YYYY-MM-DD:** <one-line reason>. See [`<NEW_DOC>.md`](<NEW_DOC>.md)
> for the current approach. This document is retained as a historical record.
```

Then mark the doc as 📦 in the §8 index.

### When you discover a new pre-existing test failure

1. Add a row to **§6 (Known Test Failures)** with the test name, platform,
   root cause, and fix path.
2. Add details to [`PREEXISTING_FAILURES_TODO.md`](PREEXISTING_FAILURES_TODO.md).
3. If the failure blocks other work, add it to **§7 (Unfinished Work)**.

### When you update a stale (⚠️) doc to current

1. Fix the stale content (e.g., replace `velac2_frozen` references with
   `velac2_bootstrap`, update chain diagrams).
2. Change the doc's status in **§8** from ⚠️ to ✅.
3. Commit: `docs(stage2): refresh <doc> — seedless status`.

### Feature tracking conventions

- **Commit hashes**: include in the detailed doc's status line (e.g.,
  "Done: commit `769a47e`"). This lets `git log --grep` find them.
- **Test names**: reference by full target (e.g., `t878_json_list_fields`).
  STATUS.md §6 and `PREEXISTING_FAILURES_TODO.md` are the homes for these.
- **Follow-up TODOs**: use `<!-- TODO: <description> -->` comments in the
  detailed docs; collect them in §7 (Unfinished Work) with a link.

---

## Quick Facts

| Metric | Value |
|--------|-------|
| Source files | 154 `.vl` + 9 `.ll` runtime |
| Source LOC | ~67K (`.vl` only) |
| Test files | 250+ (velac2/) |
| Tests passing (macOS arm64) | 223 / 231 (`stage2_all`) |
| Bootstrap | ✅ Seedless — no frozen seed |
| Self-host | ✅ velac2 compiles itself |
| Triple build | ✅ Fixed point proven |
| HIR validation | ✅ 153/153 |
| MIR analysis | ✅ 153/153 (macOS + Linux ARM64) |
| Async runtime | ✅ Single-threaded executor_v2 + channel_v2 |
| Cross-compilation | ✅ ARM64, x86-64, WASM, AVR |

---

## 1. Bootstrap Chain (✅ Complete)

```
velac0 (Go, in git)
  ↓ compiles
velac1 (Vela stage1, in git)
  ↓ compiles (src/ + bridge/)
velac2_bootstrap (bridge codegen, Bazel artifact)
  ↓ compiles src/ (full codegen)
velac2 (production compiler, Bazel artifact)
  ↓ compiles src/ again
velac2_self (self-host proof, Bazel artifact)
```

**No frozen seed.** The `seed/` directory and `velac2_frozen` target were
removed (commit `d8b5e5f`). `velac2_bootstrap` (built by velac1 via the bridge)
compiles `src/` directly.

- **Done:** Seedless bootstrap Phases A–E (`SEEDLESS_BOOTSTRAP_PLAN.md`)
- **Done:** `bootstrap_chain` test passes (all 6 compilers)
- **Done:** Fixedpoint verified (velac2 == velac2_self for core files)
- **Remaining:** Phase F cleanup is mostly done; a few stale doc references
  remain (see §6 below)

**Key docs:**
- [`SEEDLESS_BOOTSTRAP_PLAN.md`](SEEDLESS_BOOTSTRAP_PLAN.md) — design + phases
- [`BOOTSTRAP.md`](../../bootstrap/BOOTSTRAP.md) — 3-stage overview
- [`SELFHOST_ROADMAP.md`](SELFHOST_ROADMAP.md) — self-host completion

---

## 2. Compiler (✅ Self-Hosted)

| Capability | Status | Details |
|-----------|--------|---------|
| Lexer + Parser | ✅ | Full Vela syntax |
| Type checker | ✅ | With narrowing, secret, trait bounds |
| HIR lowering | ✅ | 153/153 files pass `--hir` |
| MIR analysis | ✅ | Borrow, escape, lifetime, DCE passes |
| Codegen (LLVM IR) | ✅ | i64 ABI default; typed ABI optional |
| Optimizer (`-O0`..`-Oz`) | ⚠️ | In-process LLVM pass manager wired (R2). **Opt-in; default unchanged and byte-identical.** Parameter-side call/callee ABI is now a guarded invariant at 0 (TD-OPT-03 fixed); return-side mismatches remain before `-O` can be the default — **TD-OPT-05**, not TD-OPT-04: per module 0, whole-program **286** (was 6355) as of TD-OPT-05e phase 2a |
| Fixed arrays `[N]T` | ⚠️ | Real `[N x T]` via `alloca`/`.rodata` + GEP, zero heap (EM1). Local `var`/`const` bindings; **borrowable as `&[T]`** (EM2). Still invalid as a by-value parameter, return type, struct field, closure capture or bare call argument; no whole-array copy |
| Slices `&[T]` / `&mut [T]` | ⚠️ | EM2 fat pointer: 2-word `{ptr,len}` header in the creator's entry block, address on the wire (zero ABI change). `&xs`, `xs[a..b]`, `s[i]`, `s[i] = v`, `s.len()`, `for x in s`, temporaries. Dynamic ranges clamped. **Hard errors:** return, struct field, enum payload, global/field assign, closure capture, re-slice, non-int/bool elements, writes through a shared `&[T]`. No dynamic *index* check (TD-ARR-01); `&mut [T]` does not narrow to `&[T]` (TD-TYPES-02) |
| Self-host | ✅ | velac2 compiles itself (fixed point). **Guarded**: `fixedpoint_*`, `repro_velac2_*` and `bootstrap_chain` are in `:all` as of 2026-08-10 — previously `repro_all` was an orphan suite and `bazel test //bootstrap/...` aborted at analysis, so nothing guarded self-hosting |
| Triple build | ✅ | velac2_self == velac2_v3 (byte-identical) |
| Bridge codegen | ⚠️ | **16**-file simplified overlay, **5930** LOC (re-measured 2026-08-13 after TD-OPT-05p phase 1 added 23 comment lines to `typed_abi_rt.vl`; **this row said 5773 while the tree already held 5907** — the FOURTH consecutive time this figure was stale when read, so re-measure with the recipe below rather than trusting it. Previously re-measured 2026-08-12 after TD-OPT-05m split `bridge/codegen/typed_abi_call.vl` out of `typed_abi_rt.vl`; **this row said 15 / 5578 while the tree already held 15 / 5673** — the third time running that this figure was stale when read. The 95-line gap splits **92 + 3**, measured per commit: TD-OPT-05n added 61 and TD-OPT-05e phase 2a 31 (5581 → 5642 → 5673), and the remaining 3 are TD-OPT-05h's own filing error, which recorded 5578 for a tree that measured 5581. Attributing all 95 to 05n/05e-2a, as this row first did, was wrong. `find bootstrap/stage2/bridge -name '*.vl' | xargs wc -l`. Earlier: 14 / **5472** at `04d9756`, filed as 14 / 5467; "~4K" before that was stale by ~1500); has codegen gaps (async, interp) |

**Known bridge codegen gaps** (affect velac2_bootstrap, not velac2):
- Async executor mis-compiles polling logic (wrong runtime output)
- `Expr.InterpStr` was fixed; escape sequences partially fixed (reverted)
- For-iter `&element` slot-vs-ptr was fixed (SSA-direct binding)

**Key docs:**
- [`BRIDGE_ELIMINATION.md`](BRIDGE_ELIMINATION.md) — plan to retire bridge
- [`HIR_COVERAGE_AUDIT.md`](HIR_COVERAGE_AUDIT.md) — HIR marker coverage
- [`TECH_DEBT.md`](TECH_DEBT.md) — known issues + priorities

---

## 3. Async / Concurrency (⚠️ Single-Threaded Only)

| Component | Status | File(s) |
|-----------|--------|---------|
| executor_v2 (indirect dispatch) | ✅ Working | `runtime/async/executor_v2.vl` |
| channel_v2 (bounded MPSC) | ✅ Working | `runtime/async/channel_v2.vl` |
| timer (min-heap) | ✅ Working | `runtime/async/timer.vl` |
| taskgroup (structured concurrency) | ✅ Working | `runtime/async/taskgroup.vl` |
| select (multiplexing) | ✅ Data model | `runtime/channel/select.vl` |
| run queue (work-stealing) | ✅ Implemented | `runtime/async/queue.vl` |
| Multi-threaded executor | ✅ Working | `runtime/async/executor_mt.vl` |
| `async gen fn` → Stream<T> | ✅ Phase 1 | `ast/async_gen_synth.vl`, `runtime/async/stream.vl` |
| `async fn` → state machine | ✅ AST synthesis | `ast/async_synth.vl`, `ast/async_rewrite.vl` |
| HIR async markers | ⚠️ Orphaned | `hir/lower_async.vl` (codegen doesn't consume) |
| `await ??` error propagation | ❌ Poison externs | — |

**Benchmarks (100K tasks, single-threaded):**

| Runtime | Time | Per-task | Tasks/sec | Peak RSS |
|---------|------|----------|-----------|----------|
| Vela executor_v2 | 5ms | 51ns | 19.5M | 2.0 MB |
| Rust (std mpsc) | 2ms | 21ns | 46.2M | 2.1 MB |
| C++ (std::async) | 21ms | 211ns | 4.7M | 3.7 MB |
| Go (GOMAXPROCS=1) | 67ms | 678ns | 1.5M | 1.0 MB |

**Next steps:** Phase 2 condvar park (replace spin-yield), recursive yield
extraction (yields inside for/if blocks), `await` inside generators,
`for v in stream` codegen desugaring, `stream_next(s) await` routing.

**Key docs:**
- [`ASYNC_LOWERING_DESIGN.md`](ASYNC_LOWERING_DESIGN.md) — async transformation design
- [`EXECUTION_PLAN.md`](EXECUTION_PLAN.md) — M5 milestone tasks

---

## 4. JSON / Encoding (✅ Core Done)

| Feature | Status | Test |
|---------|--------|------|
| Tier 3 pool parser | ✅ | t843, t845 |
| DualBuffer builder (json_build2_*) | ✅ | t872, t873 |
| @json auto serialize/deserialize | ✅ | t830 |
| Field renaming (`#[json{name}]`) | ✅ | t875 |
| `rename_all: "camelCase"` | ✅ | t876 |
| `omit_empty` | ✅ | t877 |
| `List<T>` serialize/deserialize (codegen) | ✅ | t878 (list_fields) |
| `impl<T: JsonSer> JsonSer for List<T>` (trait) | ✅ | t878 (generic_list) |
| `impl<T> JsonSerializable for List<T>` in stdlib | ❌ Blocked | Bridge can't compile generic impls |
| f64 float formatting | ❌ Pre-existing | t871 (produces `5.21e-310`) |
| Conformance suite | ✅ | t879 |

**Key docs:**
- [`JSON_IMPROVEMENT_PLAN.md`](JSON_IMPROVEMENT_PLAN.md) — J1–J8 task list
- [`J7_GENERIC_LIST_PLAN.md`](J7_GENERIC_LIST_PLAN.md) — List<T> impl plan
- [`JSON_DESIGN.md`](JSON_DESIGN.md) — architecture

---

## 5. Cross-Platform / Cross-Compilation (⚠️ AMD64 Issues)

| Platform | Build | Tests | Notes |
|----------|-------|-------|-------|
| macOS arm64 (native) | ✅ | 223/231 pass | 1 pre-existing (t871 f64) |
| Linux ARM64 (Docker) | ✅ | 105/231 pass | PLT reloc linking issues |
| Linux AMD64 (Docker) | ✅ | 188/231 pass | 1 real crash (t972 platform), rest linking |
| WASM | ✅ | t921 | Memory model + WASI |
| AVR | ✅ | t919, t920 | 8-bit target, I32 ops |
| bare-metal ARM/RISC-V | ✅ | t922 | MMIO, interrupt vectors |

**Known issues:**
- `t972_platform` SIGSEGV on non-darwin/aarch64 — `@platform` body skipped on
  mismatch but `main()` calls it unconditionally. Test design issue, not codegen.
- "unexpected PLT reloc type 0x00" on Docker — dynamic linker issue, not codegen.
- `s2rt_isolated_dispatch_shims` target removed (DEC-039) but filegroup refs
  not cleaned up — causes ~120 test skips in Docker arm64.

**Key docs:**
- [`TARGETS.md`](TARGETS.md) — target platforms
- [`AVR_CROSS_COMPILATION.md`](AVR_CROSS_COMPILATION.md) — AVR roadmap

---

## 6. Known Test Failures (Pre-Existing)

**37 entries** in the full-suite failure list, re-measured 2026-08-11 with
`bazel test //bootstrap/... --keep_going` over 801 targets:
`Executed 35 out of 801 tests: 757 tests pass, 2 fail to build, 35 fail
locally, and 7 were skipped`. The list is **byte-identical** to the earlier
2026-08-11 run over 790 targets (`746 / 2 / 35 / 7`) and to the 2026-08-10 one
over 788 (`744 / 2 / 35 / 7`); TD-OPT-05e phase 1 added one target,
`//bootstrap/tests:t942_bridge_pass1b_ir`, and TD-OPT-05c before it added two,
`//bootstrap/stage2:rt_typed_names_test` and
`//bootstrap/tests:check_rt_typed_names_selftest` — all three pass. It was **38** through
`cedcd0b`;
`//bootstrap/stage2:pub_fn_no_new_dupes_test` left the list under TD-OPT-05f
(row below), and that is the *only* difference. Two of the local failures are
flaky, so the split moves and the list length can move by one on an unchanged
tree.

**The envelope (rewritten 2026-08-12, TD-DOC-01 — canonical statement in
`TECH_DEBT.md`'s header block).** What holds:
`pass + fail-to-build + local-fail + skipped = **801**`, exactly, always;
`fail-to-build` is a fixed **2** (`t507_json_parse`, `t759_cache_repro`); and the
**37-entry failure list is the invariant to compare, never the split**. Two flakes
move two *different* pairs of columns, which is why one unchanged tree has four
observed splits:

| `t524_executor_mt` | `t386_net_basic` | pass | build-fail | local-fail | skipped | list |
|---|---|---|---|---|---|---|
| PASSED | `FAILED`/`TIMEOUT` | 757 | 2 | 35 | 7 | **37** |

> **Re-measured 2026-08-15.** 791 -> 801 over three commits that the intervening
> rows recorded only partially: TD-OPT-05p phase 1 (+2), TD-OPT-05u (+4:
> `:vela_vl_fn_classify_selftest`, `:check_rt_typed_names_policy_selftest`,
> `:vela_source_mask_selftest`, `:mask_lexer_oracle` -- that row says "suite and
> failure list exactly baseline", which was true of the LIST and not of the
> suite), and TD-MISCOMPILE-01 (+3). Derivable without a full run:
> `bazel query 'kind(".*_test rule", //bootstrap/...)'` = 810, minus 9
> `manual`-tagged = **801**. The 37-entry failure list is unmoved throughout.
| FAILED | `FAILED`/`TIMEOUT` | 746 | 2 | 36 | 7 | 38 |
| PASSED | `NO STATUS` | 757 | 2 | 34 | 8 | **37** |
| FAILED | `NO STATUS` | 746 | 2 | 35 | 8 | 38 |

`t524_executor_mt` is ~47% flaky (P-LIVE-068; 2/5 and 4/5 in two five-run batches
at `5eceaed`) and moves between **pass** and **local-fail**, adding a 38th list
entry. `t386_net_basic` is a real network test **already in the 37** whose bazel
*status* varies, and the status decides the column: `FAILED` and `TIMEOUT` (300 s)
are counted in **fail locally** — a run printing 34 `FAILED in` + 1 `TIMEOUT in`
is summarised as `35 fail locally` — while `NO STATUS` is counted in **were
skipped**, so `35/7` becomes `34/8`. It stays in the list either way, because the
diff pattern matches all three. All four rows were measured at `5eceaed`
(2026-08-12). If it ever *passes*: `748/2/34/7` with a 36-entry list;
predictable, unobserved. (Corrected 2026-08-12: this said
"35/7 and 36/8 both observed", which holds the pass count fixed at 757 while
moving the split — `36/8` needs 745 passing, i.e. two further flakes. See
TD-DOC-01.)

**Diff recipe, robust to both flakes** (P-LIVE-068: the derived list is a cache
with no owner, the log is the evidence — never write to `/tmp/before.txt`):

```bash
D=$(mktemp -d)
bazel test //bootstrap/... --keep_going > "$D/full.log" 2>&1
grep -E '^Executed' "$D/full.log"
grep -E '^//.*(FAILED|NO STATUS|TIMEOUT)' "$D/full.log" \
  | sed 's/ .*//' | sort -u > "$D/list.txt"    # 37, or 38 with t524_executor_mt
```

Check those two targets, N times in **both** trees (`git worktree`, not
`git stash`), before calling a single new entry a regression.

| Test | Platform | Root Cause | Fix Path |
|------|----------|------------|----------|
| t871_json_build_float | All | f64 formatting: produces `5.21e-310` instead of negative number | `__vela_f64_to_string` codegen bug |
| t972_platform | Linux | `@platform` body skipped on mismatch; `main()` calls it → SIGSEGV | Tag test as darwin/aarch64-only |
| ~~pub_fn_no_new_dupes_test~~ | All | ✅ **FIXED 2026-08-10 (TD-OPT-05f).** All 16 reported dupes (`json_extract_string`, `json_parse_value_at`, `json_skip_array`, `json_skip_object`, 12 × `tui_backend_*`) were **false positives**: the rule globbed the union of `src/**` instead of `_COMPILER_LL_SRCS`, and neither family has two definitions inside the real compilation unit. Fixed by scoping it to `_COMPILER_LL_SRCS`; allowlist 19 → 7. A `:pub_fn_no_new_dupes_bridge_test` twin now covers `_BRIDGE_SRCS`. Do **not** re-file this, and do **not** "fix" a union false positive by renaming source — see **P-LIVE-069** | — |
| ~120 tests skipped (Docker arm64) | Linux | `s2rt_isolated_dispatch_shims` target removed (DEC-039), refs not cleaned | Remove dead filegroup refs |
| t621/t634/t636/t637 | Linux | Isolated worker / process spawn — container environment | Linux-specific runtime |
| t849/t850 | Linux | Test output format mismatch (`key: value` not `PASS`) | Fix EXPECT comments |
| t651/t651b/t653 | Docker | PLT reloc linking issue | Docker linker config |

**Key doc:**
- [`PREEXISTING_FAILURES_TODO.md`](PREEXISTING_FAILURES_TODO.md) — detailed investigation

---

## 7. Unfinished Work — Priority Order

> **Resuming after a break?** Read `NEXT_SESSION.md` first — it carries the
> pick-up context for the top two items below, with the measurements already
> done.

### P0: Highest value now
1. ~~**TD-STRUCT-01 — struct-literal layout truncation**~~ — ✅ FIXED
   2026-08-10. All 7 truncating literals name every field, the silent
   store-drop is a hard error, and `//bootstrap/stage2:struct_lit_layout_test`
   holds it at 0. Two follow-ons filed: **TD-TYPES-02** (🟠 `&mut T` does not
   narrow to `&T`) and **TD-FIELD-01** (🟠 the bridge's silent field-getter
   fallback, which was a live heap over-read in `mir/analysis.vl` and a dead
   escape-analysis fixed point in `mir/escape.vl` — both fixed, mechanism
   guarded at 0 by `:t931_field_getter_compiler_ll`).
2. **TD-OPT-05 — whole-program return-type mismatches** 🟠 **the last blocker
   for `-O` as default**, and it is TD-OPT-05, not TD-OPT-04 (that correction
   was made 2026-08-10). Per module the count is **0**; *linked*, which is what
   an LTO build sees, it is **286** — down from 6355 via TD-OPT-05 (Pass 1c,
   19 ptr names), TD-OPT-05c (its void half, 30 names, 2026-08-11) and
   TD-OPT-05n + TD-OPT-05e phase 2a (`slice`, 2026-08-12, −377).
   Ratcheted by `//bootstrap/stage2:t941_return_abi_linked`. No single
   chokepoint, and the fix direction differs per family — resolve against the
   real `define` before choosing. ~~The largest remaining lever by far is
   **TD-OPT-05e, a bridge Pass 1b**: `slice` is 377 of the 663 on the return
   side~~ **SUPERSEDED 2026-08-12 (TD-OPT-05e phase 2a): `slice`'s 377 are
   closed, and a Pass 1b was never what they were blocked on — the blocker was
   the METHOD LOWERING PATH (TD-OPT-05n), because `s.slice(a, b)` lowers
   through `codegen_method_call`, which never consulted `rt_declared_ret_ty`.
   Classify a candidate name by its lowering path, not by bareness.**
   ~~`byte_at` + `len` remain 1854 of the 2423 on the parameter
   side.~~ **SUPERSEDED 2026-08-12 by TD-OPT-05e phase 2b: `byte_at`'s 1036 are
   closed, parameters 2423 -> 1387, and its filed criterion-(c) blocker was a
   source-spelling artefact (P-LIVE-074). `len p0` 818 is the whole of the
   remaining parameter lever, 818 of 1387.** **TD-OPT-05e phase 1 landed 2026-08-11 and moved none of those numbers,
   by design** — it adds the Pass 1b guard (`bridge/codegen/local_fn_defs.vl`,
   byte-for-byte zero IR delta) but does not widen the table. It also refuted the
   premise: `slice` and `byte_at` have **no** bodied definition anywhere and were
   never blocked by a Pass 1b at all; only `str_eq` was, and it still fails the
   declarations-agree criterion. Phase 2 now has a per-name prerequisite each
   rather than one shared blocker — read the TD-OPT-05e row in `TECH_DEBT.md`
   before planning it.
   **Phase 2c (2026-08-12) was queued as "register `str_eq`" and is CLOSED AS A
   NON-TASK (TD-OPT-05r).** `str_eq` has **0** sites in either residual, in both
   link orders, because its own definition wins the link and the call sites
   already match it — so an entry is a **+3942-site regression** (measured
   in-tree at `5eceaed` and reverted). Its criterion-(c) failure is real,
   machine-checked and irrelevant; the real defect is a duplicate definition
   TD-DUP-01's gate cannot see. **`len` (818, 59% of the 1387) is the one real
   lever and is now filed on its own as TD-OPT-05t** — do not fold it into a
   phase; its winning `define` is a *string*-length read, so `ptr` on p0 is wrong
   for `List` receivers. **P-LIVE-077** is canonical for both.
3. **EM3 — consume the escape analysis that already runs.** MIR reports ~479
   stack-promotable allocations per compile and codegen ignores all of them,
   heap-allocating every struct literal. Pure win on every target.

### P0b: Cleanup (mechanical)
1. ~~**Fix `s2rt_isolated_dispatch_shims` broken refs**~~ — ✅ DONE 2026-08-10.
   The real cause was a missing `visibility` attribute, which made
   `bazel test //bootstrap/...` abort at *analysis* and run **0 tests**.
2. **Tag `t972_platform` as darwin/aarch64-only** — add `tags = ["darwin_arm64"]`
   or conditional test logic
3. **Update stale docs** — 18 files still reference frozen seed as current
   (see §8 below for the list)

### P1: Feature gaps
1. **Multi-threaded work-stealing executor** — ✅ DONE (S2.28, commit b8cf2c5).
   Phase 2 condvar park pending.
2. **`await ??` error propagation** — currently poison externs (link fails).
   Needs Result-type support in async lowering.
3. **Move `impl<T> JsonSerializable for List<T>` into `serializable.vl`** —
   requires bridge codegen to support generic impls (or bridge retirement)
4. **f64 formatting fix** — `__vela_f64_to_string` produces wrong output for
   negative/decimal numbers (t871)
5. **Async generators — recursive yield** — yields inside for/if blocks not
   yet segmented (Phase 1: top-level yields only). Phase 2 will add.

### P2: Robustness
1. **Return-type mismatches (TD-OPT-04 / TD-OPT-05)** — per module **0** on
   `compiler_ll` since TD-OPT-04; whole-program **286** (was 6355) and
   parameter-side **1387** (was 11627), both ratcheted, re-measured 2026-08-12
   after TD-OPT-05e phase 2b (which moved the parameter side 2423 -> 1387 and
   left the return side at 286 -- `byte_at`'s `define` returns `i64`, so it is a
   parameter-side entry only). See P0 above.
2. **`List.is_empty` / `Map.contains` return `i1`, not `i64`** (TD-VAR-01
   residue) — an *unannotated* `var e = xs.is_empty()` still infers `List` and
   gets a `ptr` alloca. Does not crash; the annotated form is correct.
3. **No dynamic index bounds check on `[N]T` / `&[T]` (TD-ARR-01)** — `xs[i]`
   and `s[i]` with a runtime `i` lower to a bare `getelementptr inbounds`;
   out-of-range writes corrupt the stack silently. Constant indices, and
   dynamic slice *ranges*, are checked/clamped.
4. **Struct-literal layout truncation (TD-STRUCT-01)** — ✅ FIXED. Residual
   gap: the hard error only fires when a *later* literal in the same file names
   the omitted field. If **every** literal of a struct in a file omits the same
   field there is still no diagnostic, and the static guard
   `scripts/check_struct_lit.py` (threshold 0) is the only protection. Related
   open items: **TD-TYPES-02** (`&mut T` does not narrow to `&T`, so
   `const d: &i64 = &mut x` is rejected) and **TD-FIELD-01** (bridge
   `codegen_field` resolves fields by name, silently; the guard covers ~2% of
   getter sites and the receiver-pointer half is not *reliably* detectable from
   IR, though the `trunc <struct-returning call> to i1` subset is and is filed).
5. **Non-entry-block allocas (TD-ALLOCA-01)** — any `alloca` in a loop body
   leaks stack until return; SIGSEGV at ~524k iterations at `-O0`.
6. **Bridge codegen gaps** — async executor mis-compiles polling logic;
   escape-sequence processing reverted. Blocks bridge retirement.
7. **velac2_self full fixedpoint** — currently verified for core files only
   (lexer/parser/expr/lower). Need ALL 153 source files.
8. **AMD64 codegen audit** — t972 crash is a test issue, but AMD64 hasn't
   been comprehensively tested for codegen correctness.

### P3: Future
1. **Bridge retirement** — once velac2_self reaches full fixedpoint, the
   bridge/ overlay (**16** files, **5930** LOC — re-measured 2026-08-13; the
   long-quoted "~4K" was already stale before TD-OPT-05e phase 1 added
   `bridge/codegen/local_fn_defs.vl` (the 14th), TD-OPT-05h added
   `bridge/codegen/codegen_passes.vl` (the 15th) and TD-OPT-05m added
   `bridge/codegen/typed_abi_call.vl` (the 16th)) can be deleted
2. **HIR async marker consumption** — codegen doesn't consume
   `HirAwaitPoint`/`Suspend`/`Resume`; currently using AST synthesis instead
3. **Typed ABI as default** — currently i64 ABI default; typed ABI is opt-in

---

## 8. Documentation Index

### Status & planning
| Doc | Last updated | Status |
|-----|-------------|--------|
| **This file** (`STATUS.md`) | 2026-08-11 | ✅ Current |
| `SEEDLESS_BOOTSTRAP_PLAN.md` | 2026-07-10 | ✅ Current (completion record) |
| `SELFHOST_ROADMAP.md` | 2026-04-19 | ⚠️ Stale (frozen-seed chain diagram) |
| `TECH_DEBT.md` | 2026-08-11 | ✅ Current for TD-OPT-01/02/03 (01+03 FIXED), TD-OPT-04/05 (05b + 05c + 05f DONE; 05l/05m filed), TD-VAR-01, TD-STRUCT-01 (FIXED), TD-TYPES-02, TD-FIELD-01, TD-ARR-01, TD-ALLOCA-01, TD-DIAG-01, TD-ENUM-02, TD-GEN-01, TD-DUP-01, TD-GUARD-01; ⚠️ frozen-seed diagram still stale |
| `ROADMAP.md` | 2026-04-17 | ⚠️ Stale (frozen-seed phases) |
| `EXECUTION_PLAN.md` | 2026-04-19 | ✅ M1–M10 task decomposition |
| `TASKS.md` | 2026-07-11 | ⚠️ Stale (Stage 2.2 "frozen seed") |
| `FEATURES.md` | 2026-03-07 | ✅ DEC matrix |
| `DEC_ROADMAP.md` | 2026-06-03 | ✅ DEC implementation status |
| `ASYNC_PERF_ANALYSIS.md` | 2026-08-09 | ✅ Current (2026-08-02 LTO claim retracted, §0) |
| `ASYNC_PROFILES.md` | 2026-08-09 | ✅ Current (design; throughput/balanced/compact profiles) |
| `EMBEDDED_MEMORY.md` | 2026-08-10 | ✅ Current (arena + container analysis; EM1 + EM2 done) |
| `NEXT_SESSION.md` | 2026-08-11 | ✅ Current — session pick-up guide; read first when resuming |

### Bootstrap
| Doc | Status |
|-----|--------|
| `../../bootstrap/BOOTSTRAP.md` | ✅ Current (seedless banner) |
| `STAGE21_PLAN.md` | ⚠️ Stale (entire doc is superseded frozen-seed plan) |
| `P02_SEED_CONSILIUM.md` | 📦 Historical (pre-2026-07-09 analysis) |
| `P30_DIAGNOSIS.md` | ⚠️ Stale (treats velac2_frozen as current) |
| `BRIDGE_ELIMINATION.md` | ⚠️ Stale (blocked on seed/bridge ABI) |
| `TYPED_ABI_ACTIVATION.md` | ✅ Partially disclaimed |
| `CLEANUP_PLAN.md` | ⚠️ Minor stale |

### Async
| Doc | Status |
|-----|--------|
| `ASYNC_LOWERING_DESIGN.md` | ✅ Current |
| `HIR_COVERAGE_AUDIT.md` | ✅ Current |

### JSON
| Doc | Status |
|-----|--------|
| `JSON_IMPROVEMENT_PLAN.md` | ⚠️ Track 3 framing stale |
| `J7_GENERIC_LIST_PLAN.md` | ⚠️ Track 3 framing stale |
| `JSON_DESIGN.md` | ✅ Current |
| `P1_2_JSON_TIERS.md` | ✅ Current |

### Testing & failures
| Doc | Status |
|-----|--------|
| `PREEXISTING_FAILURES_TODO.md` | ⚠️ Missing t871/t972/s2rt; has stale seed-refresh recipe |
| `TESTING.md` | ✅ Current |
| `BENCHMARKS.md` | ✅ Current |

### Architecture & design
| Doc | Status |
|-----|--------|
| `OVERVIEW.md` | ⚠️ Stale (frozen-seed header) |
| `SOURCE_TREE.md` | ✅ Current |
| `INTERFACES.md` | ✅ Current |
| `STAGE3_DEFERRED.md` | ✅ Current |
| `CROSS_MODULE_META.md` | ✅ Current |

### Platform & tools
| Doc | Status |
|-----|--------|
| `TARGETS.md` | ✅ Current |
| `AVR_CROSS_COMPILATION.md` | ✅ Current |
| `TOOLCHAIN.md` | ✅ Current |
| `SECURITY.md` | ✅ Current |
| `STDLIB.md` | ✅ Current |

### Agent infrastructure
| Doc | Status |
|-----|--------|
| `.agents/stage2/pitfalls-live.md` | ⚠️ Stale (velac2_frozen references) |
| `.agents/knowledge/patterns/velac2-source-hazards.md` | ⚠️ Stale (velac2_frozen scope) |
| `.agents/skills/stage2/SKILL.md` | ✅ Current |

---

## 9. Maintenance Checklist

See the **Maintenance Protocol** at the top of this file for the full
workflow. Quick reference:

### When a task completes
- [ ] Update the **detailed doc** (check box, status line, commit hash)
- [ ] Update **STATUS.md** §1–§5 area summary
- [ ] Update **STATUS.md** §8 doc index if the doc's status changed (⚠️→✅)
- [ ] Update the **"Last updated"** date in the header
- [ ] Commit both: `docs(stage2): update <area> status — <task>`

### When a doc is superseded
- [ ] Add a **superseded banner** at the top of the old doc
- [ ] Mark it as 📦 in §8
- [ ] Point to the replacement doc

### When a new test failure is discovered
- [ ] Add a row to **§6** (test name, platform, root cause, fix path)
- [ ] Add investigation details to `PREEXISTING_FAILURES_TODO.md`
- [ ] If it blocks other work, add to **§7**

### Stale doc cleanup tracker

The following ⚠️ docs need updating to reflect the seedless bootstrap.
Strike through as they're fixed:

- [x] `bootstrap/BOOTSTRAP.md` — updated 2026-07-21
- [x] `docs/stage2/STAGE21_PLAN.md` — superseded banner added 2026-07-21
- [ ] `docs/stage2/OVERVIEW.md` — frozen-seed header
- [ ] `docs/stage2/TECH_DEBT.md` — frozen-seed architecture diagram
- [ ] `docs/stage2/ROADMAP.md` — frozen-seed phase table
- [ ] `docs/stage2/SELFHOST_ROADMAP.md` — frozen-seed chain diagram
- [ ] `docs/stage2/TASKS.md` — Stage 2.2 "frozen seed bridges the gap"
- [ ] `.agents/knowledge/patterns/velac2-source-hazards.md` — velac2_frozen scope
- [ ] `.agents/stage2/pitfalls-live.md` — seed refresh workflow obsolete
- [ ] `docs/stage2/PREEXISTING_FAILURES_TODO.md` — drop seed-refresh recipe; add t871/t972/s2rt
- [ ] `docs/stage2/J7_GENERIC_LIST_PLAN.md` — reframe Track 3 away from seed refresh
- [ ] `docs/stage2/JSON_IMPROVEMENT_PLAN.md` — reframe Track 3
- [ ] `docs/stage2/PLUGGABLE_COMPONENTS_PLAN.md` — drop seed-refresh action items
- [ ] `docs/stage2/P30_DIAGNOSIS.md` — mark as historical
- [ ] `docs/stage2/BRIDGE_ELIMINATION.md` — update blocker status
- [ ] `docs/stage2/PRODUCTION_ROADMAP.md` — drop "seed needs refresh" entries
- [ ] `docs/stage2/TYPED_ABI_ACTIVATION.md` — light touch (already disclaimed)
- [ ] `docs/stage2/CLEANUP_PLAN.md` — minor status update
- [ ] `docs/stage2/P02_SEED_CONSILIUM.md` — add archived header note
- [ ] `docs/stage2/README.md` — add STATUS.md to the index

**Priority:** P0 items in §7 should be done first. The stale doc cleanup is
mechanical but important for new contributors — stale docs cause confusion
about which build path is active.

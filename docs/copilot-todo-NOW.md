# Copilot Todo — NOW (Actionable Shortlist)

> Last reviewed: 2026-07-01 (reconciled against actual codebase + git history)
> Purpose: The prioritized list of **genuinely-remaining** work. Start here.
> For full context per category, see the other `copilot-todo-*.md` files.

This file was created because the existing todo files were stale — they
claimed many done items as "not started" (JSON emit/serde/SIMD, TCP/UDP,
base64/hex/toml/time/signal, ty_i64 waves 3b-5/6, Stage 2.1 Phase 4). The
items below are the **real** remaining work, verified against code on
2026-07-01.

Legend: ⬜ not started · 🟡 in progress · ✅ done · ⛔ blocked

---

## TIER 1 — High value, no blockers (start here)

| # | Task | Category | Effort | Notes |
|---|------|----------|--------|-------|
| 1 | **Promote crypto algorithms into `src/stdlib/crypto/`** | stdlib | ✅ DONE | All 14 algorithms promoted (SHA-256/512, HMAC, HKDF, BigInt, AES, ChaCha20, Poly1305, AEAD, fe25519, X25519, Ed25519, P-256, ECDSA verify, RSA). CSPRNG + ECDSA sign remain. |
| 2 | **Implement CSPRNG** (`getrandom`/`arc4random` or CTR-DRBG/HMAC-DRBG) | stdlib/crypto | M | The only genuinely-not-implemented crypto piece. t938 has only xoshiro256** (non-crypto). Add syscall shim + DRBG. |
| 3 | **Fix TD-INLINE-01 latent segfaults** (4 files) | tech debt | M | `runtime/security/bpf_filter.vl` (segfault test 1), `runtime/security/process_ffi.vl` (segfault test 2), `tools/build/kconfig.vl` (segfault test 3), `tools/build/rbe.vl` (assert fail line 477). Blocks security wiring for 2 files. Fix-then-wire each. |
| 4 | **Wire FFI user syntax** (`foreign` blocks) | features | L | Infrastructure 100% ready (trust tiers, safety, capability, C binding gen). Parser + codegen for user-level FFI calls. Prereq (Stage 2.1) DONE. |
| 5 | **Wire async user syntax** (`async fn`) | features | L | Infrastructure 100% ready (executor, state machine, channels, t659–t670). Parser wiring + HIR/codegen activation. |
| 6 | **Wire security runtime** | features | L | Infrastructure ready (BPF, process FFI, IPC). Blocked by TD-INLINE-01 for 2 files (#3 above). |

## TIER 2 — Cleanup / debt (no blockers, medium value)

| # | Task | Category | Effort | Notes |
|---|------|----------|--------|-------|
| 7 | **Split `codegen.vl`** (p3) — 1056 LOC, exceeds 800 LOC DEC-126 | tech debt | M | Top remaining debt. velac1 field-accessor limitation is gone. |
| 8 | **Audit/rewrite runtime `.ll` files** (p4) | tech debt | M | Binary layout sensitivity gone with ptr ABI. |
| 9 | **ZExt residual** — 4 `call_with_actual_fn_type` callers in `expr_calls.vl` | tech debt | S | Thread `fn_name` param, consult `lookup_fn_ret_type` for signedness. No test triggers today. |
| 10 | **Investigate `t201_version`** | tests | S | Written for old velac1 i64 ABI; all FFI sigs use `i64`. Likely needs rewrite for typed ABI. |
| 11 | **Investigate `t386_net_basic`** | tests | S | `vela_net_test` rule runs `velac2 net-test` requiring loopback; sandboxed CI denies network. May need `--nointernal_runfiles` or network tag. |

## TIER 3 — Parallel / anytime (no blockers, lower urgency)

| # | Task | Category | Effort | Notes |
|---|------|----------|--------|-------|
| 12 | **`std.regex`** | stdlib | M | Genuinely missing — no `.vl` regex stdlib exists. |
| 13 | **SVD integration** (DEC-048) | features | L | MMIO types + access validation + bitfields ready. Need: SVD XML parser, codegen from SVD, `.velachip` cache. |
| 14 | **Dependency mgmt** — MVS, vendor, tidy | stdlib | M | `vela mod` has init/add. MVS unblocked; vendor blocked on HTTP client; tidy blocked on import analysis. |
| 15 | **TD-AVR-06** cross-linker integration | tech debt | M | LOW priority. `velac2 --link`. |
| 16 | **`m8-bzl-ci`** GitHub Actions CI | infra | S | Deferred, not blocking. |
| 17 | **Workaround cleanup** — replace `fmt_newline_str()`/`fmt_tab_str()` with `"\n"`/`"\t"` | stdlib | S | ~15 files. Low priority, workarounds still function. |
| 18 | **Stage1 `.ll` → `.vl` conversion** (p0c/p0e, 4/18 done) | tech debt | M | Low priority — stage1 is test-only now. |
| 19 | **JSON naive-parser limits** — 18-digit int cap + `\uXXXX`→`?` | stdlib | S | Add checked arithmetic (int) + `__vela_utf8_encode` runtime helper (unicode). Naive parser only; tier2/tier3 may be unaffected. |

## TIER 4 — Docs housekeeping (no review needed)

| # | Task | Notes |
|---|------|-------|
| 20 | **Reconcile `ROADMAP.md` §8** with actual stdlib state | Marks JSON emit/TCP/UDP/base64/hex/toml/time/signal as stubs — all done. |
| 21 | **Update `TECH_DEBT.md`** stdlib section to match code | std.net marked done ✓; verify other rows. |
| 22 | **Refresh `SOURCE_TREE.md`** | Stale since 2026-03-07. Describes planned dirs that don't exist; misses real ones (stdlib is under `src/stdlib/`, not top-level). |
| 23 | **Fix `docs/DEC/INDEX.md` header count** | Says "126 Design Decisions" — actually 133 (DEC-133 added). |
| 24 | **Fix `STAGE21_PLAN.md` header** | Says "PHASE 4 IN PROGRESS" but all P4 boxes checked — should say COMPLETE. |
| 25 | **Fix `TASKS.md` summary table** | Says "Total: 374" — actual is 440 checkboxes (418 done + 4 deferred + 18 open). |

## TIER 5 — Stage 3 (deferred, ~38 DECs)

Not actionable now. See `copilot-todo-stage3.md` for Groups A–G:
- **A** GPU (DEC-098–104) — new backend
- **B** JS transpilation (DEC-105–109) — new backend
- **C** Safety-critical (DEC-077–088) — priority 1 within stage3
- **D** Firmware/UEFI (DEC-089–093) — priority 2
- **E** Android (DEC-056)
- **F** Advanced build (DEC-058–063)
- **G** Advanced compiler (DEC-053–054)

---

## Quick stats (verified 2026-07-01)

- **Milestones:** M0–M11 all ✅ (12/12)
- **TASKS.md:** 418 done `[x]` + 4 deferred `[~]` + 18 open `[ ]` = 440
- **DECs:** 16 ACCEPTED + 117 PROPOSED = 133 total; ~31 implemented in code; ~38 Stage-3-deferred; ~64 Stage-2-planned-not-done
- **Tests:** 369/370 passing (`t201_version`, `t386_net_basic` failing)
- **ty_i64 migration:** ✅ complete (waves 3b-1..3b-6)
- **Stage 2.1:** ✅ complete (tag `stage2.1`, 2026-04-17)
- **Self-hosting:** ✅ fixed-point proven (M11)

---

## Done since last review (was incorrectly listed as open)

These were marked "not done" in the 2026-06-28 todo files but are actually
**complete in the codebase** — listed here for the record:

- ✅ std.crypto ALL 14 algorithms PROMOTED (`crypto/*.vl`, ~5400 LOC, 15 tests t998/t999/t960/t1000-t1011 verified vs shasum/openssl/Python) — 2026-07-01. CSPRNG + ECDSA sign remain.
- ✅ JSON emit (`emit.vl`, `emit_v2.vl`) + tests t817/t818/t872
- ✅ JSON serde (`serde.vl` + `codegen/json_serialize.vl` `@json` codegen) + tests t825/t830/t873/t978
- ✅ JSON SIMD backend (`tier2/structural_simd.vl`, branchless + 2x-unrolled) + tests t859/t811/t813/t816
- ✅ TCP (`net_tcp.vl` + `net_helpers.ll`) + tests net_test/t771/t773
- ✅ UDP (`net_udp.vl` + `net_helpers.ll`) + tests net_test
- ✅ base64 (`encoding/base64.vl`, 20 inline tests)
- ✅ hex (`encoding/hex.vl`, 19 inline tests + t991)
- ✅ toml full (`toml.vl`/`toml_parse.vl`/`toml_lex.vl`) + tests t752/t762
- ✅ time full (`time.vl`, DEC-116) + test t216
- ✅ signal (`signal.vl`, DEC-116) + test t218
- ✅ protobuf wire format (`encoding/protobuf.vl`, 15 inline tests)
- ✅ ty_i64 waves 3b-5, 3b-6 (140+25 `codegen_target_ty_size` sites; only 4 legit type-arg residuals)
- ✅ Stage 2.1 Phase 4 (bridge/ tagged manual, docs swept, tag `stage2.1`)

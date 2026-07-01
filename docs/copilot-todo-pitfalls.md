# Copilot Todo — Live Pitfalls

> Source: `docs/stage2/TECH_DEBT.md` Pitfall Registry, `docs/stage2/ROADMAP.md` §4
> Last reviewed: 2026-07-01 (reconciled against codebase)
> Status: 25 resolved, 9 by-design, 3 open (LOW), 5 unconfirmed.

These are runtime/codegen pitfalls tracked across the bootstrap chain. Most
were resolved by the typed ABI (Phase A). The remaining open items are LOW
severity with known workarounds — they go away when velac2 fully self-hosts.

---

## 🔴 Still Open — Low Severity (3 issues)

These are velac1 parser/codegen limitations with known workarounds, not
correctness bugs. They go away when velac2 self-hosts.

| # | Issue | Severity | Workaround |
|---|-------|----------|------------|
| `P-LIVE-003` | Trailing comma parse error | LOW | Omit trailing commas |
| `P-LIVE-004` | Missing comma confusing error | LOW | Parser limitation, not blocking |
| `P-LIVE-045` | `guess_receiver_type` ambiguity | LOW | Use explicit `List.len(x)` / bare `len(s)` |

---

## ⚠️ Partially Resolved (1 issue)

| # | Issue | Status | Notes |
|---|-------|--------|-------|
| `P-LIVE-022` | `Map<K,V>` struct fields | Tests pass (`t412`, `t413`) | Workaround in `mod_init.vl` avoids `List<string>` |

---

## ⚠️ Codegen — `call_with_actual_fn_type` ZExt default (partially fixed)

See `copilot-todo-techdebt.md` §4 for full details.

- **Fixed**: `@capabilities(trap)` FFI path (commit `c1eaa88`, 2026-04-22).
- **Still latent**: 4 other callers in `expr_calls.vl` (typed-ABI fallback
  paths) still ZExt unconditionally. No test triggers the bug today.

---

## ❓ Unconfirmed / Not Tested (5 issues)

These may be resolved by typed ABI but have no specific test coverage. Each
needs a regression test written to confirm resolution.

| # | Issue | Severity | Notes | Action |
|---|-------|----------|-------|--------|
| `P-LIVE-034` | `open()` mode_t corrupted | MEDIUM | No filesystem test; typed ABI may fix | Write filesystem test |
| `P-LIVE-006` | `List.clone()` missing | LOW | Not implemented in stdlib | Implement `List.clone()` |
| `P-LIVE-014` | Cannot construct C arrays | LOW | No array construction test | Add test |
| `P-LIVE-026` | Nested generics parse error | LOW | No specific test | Add test |
| `P-LIVE-035` | String literal memory read-only | LOW | No mutability test | Add test |

---

## 📝 Design Limitations (not bugs — do not fix)

| # | Issue | Type |
|---|-------|------|
| `P-LIVE-010` | `linkonce_odr` collisions | Mitigated by `inject.bzl` |
| `P-LIVE-017` | Enum sentinel value 0 | Convention |
| `P-LIVE-018` | Debug self-hosted: compare IR | Technique |
| `P-LIVE-002` | Multi-line fn params | Likely resolved (parser has `skip_newlines`) |
| `P-LIVE-007` | Raw string in interpolation | Edge case |
| `P-LIVE-008` | Em dash in comments | Unicode edge case |
| `P-LIVE-009` | `@` in interpolated strings | Edge case |

---

## ✅ Resolved Pitfalls (25 issues — for reference)

All verified with passing tests. See `docs/stage2/TECH_DEBT.md` "Resolved"
section for the full table with test references. Highlights:

- `P-LIVE-013` Struct field reads lose type → Typed ABI (GEP-based field access)
- `P-LIVE-015` `string[i]` → `List.__index` → Typed ABI (`byte_at` dispatch)
- `P-LIVE-016` 5+ arg method calls drop args → Typed ABI (typed fn sigs)
- `P-LIVE-019` Enum payload heuristic → Typed ABI (`enum_registry.vl`)
- `P-LIVE-028` Large enum params corrupt → Typed ABI (tagged unions)
- `P-LIVE-030` `string +` = `add i64` → String type (`string_concat`)
- `P-LIVE-031` Escape sequences not processed → Codegen escape processing
- `P-LIVE-033` No hex literals → Lexer hex parsing
- `P-LIVE-036` `{` triggers interpolation → Brace escape `\{`
- `P-LIVE-011` Module-level const = 0 → Codegen constant emission
- `P-LIVE-020` Cross-module constants = 0 → Inject constant preservation
- `P-LINUX-001/002/003` Linux ARM64 portability → Triple fix + typed ABI enum in seed

---

## By-Design Non-Bugs (9 issues)

| # | Issue | Resolution |
|---|-------|-----------|
| `P-LIVE-001` | No `!` operator | BY DESIGN — DEC-06 defines `not` keyword |
| `P-LIVE-005` | No `as` type cast | BY DESIGN — use typed variable declarations |
| `P-LIVE-012` | `for-in` ref = 0 iterations | RESOLVED — `codegen_for_iter()` (`t406`) |
| `P-LIVE-042` | `type_name` workarounds | RESOLVED — all 9 sites use `types_equal()` (`f15a34c`) |
| `P-LIVE-043` | Unwired checker functions | RESOLVED — narrowing (3 sites), secret (2 sites), compatible (7 sites, `9dca3c0`) |

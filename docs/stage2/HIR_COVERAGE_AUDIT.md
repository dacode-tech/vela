# HIR Coverage Audit (stage2)

**Task:** `async-codegen-arch-1` — coverage-gap audit for switching codegen
from AST→HIR consumption.
**Scope:** Compare `bootstrap/stage2/src/ast/ast.vl` (74 top-level decls)
against `bootstrap/stage2/src/hir/hir.vl` (50 top-level decls) plus the
lowering pass in `bootstrap/stage2/src/hir/{lower,lower_expr,desugar,lower_async}.vl`,
and itemise gaps codegen will hit when migrated.
**Output is read-only.** No source files touched.

Numbers from `wc -l`:
- `ast/ast.vl` = 573 lines
- `hir/hir.vl` = 506 lines
- `hir/lower.vl` = 727, `lower_expr.vl` = 531, `desugar.vl` = 718,
  `lower_async.vl` = 643
- 18 codegen files import `ast` (confirmed via `rg '^use ast' codegen/`)

> **Conventions in tables.**
> ✅ covered = HIR has 1:1 (or near-1:1) variant.
> 🟡 partial = HIR has variant but lossy / TODO present in lowering.
> ❌ missing = no HIR variant at all.
> 🧹 stripped = AST node intentionally dropped at lowering (not needed
> by codegen, OR codegen handles it from a side channel).

---

## Section 1 — Inventory Tables

### 1.1 Top-level Decls

AST `enum Decl` has 15 variants. HIR `enum HirDecl` has 5.

| AST variant | HIR variant | Status | Notes |
|---|---|---|---|
| `Decl.Fn(FnDecl)` | `HirDecl.Fn(FnHirDecl)` | ✅ covered | `lower_fn_decl` in `lower.vl:151+`. Async fns also generate `frame_struct_name` + `is_async` (`lower_async.vl`). HIR drops `where_clauses`, `type_params`, `annotations`, `effect`, `default_value` on params. |
| `Decl.Struct(StructDecl)` | `HirDecl.Struct(StructHirDecl)` | 🟡 partial | `lower.vl:179`. HIR drops `type_params`, `embeds`, field `default_value`. Codegen (decl.vl, decl_types.vl) consults defaults for struct lit completion and embeds for method-on-embedded resolution. |
| `Decl.Enum(EnumDecl)` | `HirDecl.Enum(EnumHirDecl)` | ✅ covered | `lower.vl:182`. `type_params` dropped. `enum_registry.vl` re-derives variant tag table. |
| `Decl.Bitfield(BitfieldDecl)` | — | ❌ missing | Used by `codegen/decl.vl` (`Decl.Bitfield` arm) and `codegen/mmio.vl` for accessor synthesis. **Complexity:** moderate (1:1 mirror, but needs `BitfieldHirDecl` + `BitfieldFieldHirDecl`, no semantic change). |
| `Decl.Register(RegisterDecl)` | — | ❌ missing | Used by `decl.vl`, `mmio.vl` for `__reg_*_read/write` lowering. **Complexity:** trivial (3 fields). |
| `Decl.Periph(PeriphDecl)` | — | ❌ missing | Used by `decl.vl`, `mmio.vl`. **Complexity:** trivial (4 fields + entry list). |
| `Decl.Impl(ImplDecl)` | `HirDecl.Impl(ImplHirDecl)` | ✅ RESOLVED (DEC-134) | `lower.vl` now preserves `type_params`/`where_clauses` via `HirTypeParam`/`HirWhereClause`. Codegen skips vtable for template impls; mono keys on mangled concrete type (`List__i64`). Bounds resolve to `Type.Error` pending checker wiring. |
| `Decl.Trait(TraitDecl)` | `HirDecl.Trait(TraitHirDecl)` | ✅ RESOLVED (DEC-134) | `lower.vl` now preserves `type_params`/`where_clauses`. Default-method bodies survive in `methods` since `FnHirDecl` always has a `body`. |
| `Decl.Use(UseDecl)` | (stripped) | 🧹 N/A — intentional | `lower.vl:191`. Resolution already happened in name-resolver before codegen sees decls. Codegen `decl.vl:Decl.Use` arm is a no-op. |
| `Decl.Test(TestDecl)` | — | ❌ missing | `codegen/test_gen.vl` (427 LOC) walks AST `Decl.Test` to synthesise `__test_main`. **Complexity:** trivial (description + body). Without it, `--test` mode breaks. |
| `Decl.TypeAlias(TypeAliasDecl)` | (stripped) | 🧹 N/A | `lower.vl:193`. Aliases resolved in type-checker. Codegen `decl.vl:Decl.TypeAlias` arm is a no-op. |
| `Decl.Const(ModuleConst)` | — | ❌ missing | `decl.vl` emits an LLVM global. AST already flattens to `int_value: i64` (no `Expr`!). **Complexity:** trivial — direct mirror. |
| `Decl.Var(ModuleVar)` | — | ❌ missing | Same shape as `ModuleConst`. **Complexity:** trivial. |
| `Decl.Feature(FeatureDecl)` | — | ❌ missing | `decl.vl:Decl.Feature` arm currently no-op (gate handled by parser). Could be 🧹 stripped, but include to preserve `--dump-hir` round-trip. **Complexity:** trivial. |
| `Decl.ForeignBlock(ForeignBlockDecl)` | — | ❌ missing | Heavy consumer: `ffi.vl`, `ffi_capabilities.vl`, `ffi_isolated.vl`, `ffi_isolated_worker.vl`. Includes encoded `annotations: List<string>` (isolated transport spec) + nested `ForeignFnDecl`s with `TypeExpr` params. **Complexity:** hard — TypeExpr→Type conversion plus must preserve isolated annotation strings. |

### 1.2 Statements

AST `enum Stmt` has 10 variants. HIR `enum HirStmt` has 14 (10 ordinary + 4 async markers).

| AST variant | HIR variant | Status | Notes |
|---|---|---|---|
| `Stmt.Expr(ExprStmt)` | `HirStmt.Expr(ExprHirStmt)` | ✅ covered | `lower.vl:306`. |
| `Stmt.Return(ReturnStmt)` | `HirStmt.Return(ReturnHirStmt)` | ✅ covered | `lower_return` `lower.vl:367`. |
| `Stmt.Assign(AssignStmt)` | `HirStmt.Assign(AssignHirStmt)` | ✅ covered | Compound `+=`/`-=` desugared to read+op+write at `lower.vl:355-362`. AST `op: TokenKind` lost (intentional). |
| `Stmt.VarDecl(VarDeclStmt)` | `HirStmt.VarDecl(VarDeclHirStmt)` | ✅ covered | `lower.vl:312`. `type_expr` resolved to `Type`; init optional. |
| `Stmt.ConstDecl(ConstDeclStmt)` | `HirStmt.ConstDecl(ConstDeclHirStmt)` | ✅ covered | `lower.vl:313`. |
| `Stmt.For(ForStmt)` | `HirStmt.Loop(LoopHirStmt)` | ✅ covered (desugared) | `lower.vl:380+` — three shapes (cond-only, range, iter) all rewrite to `Loop` with explicit counter VarDecl + Assign. Codegen needs nothing for-specific. |
| `Stmt.Break(BreakStmt)` | `HirStmt.Break(BreakHirStmt)` | ✅ covered |  |
| `Stmt.Continue(ContinueStmt)` | `HirStmt.Continue(ContinueHirStmt)` | ✅ covered |  |
| `Stmt.Defer(DeferStmt)` | `HirStmt.Defer(DeferHirStmt)` | ✅ covered | AST holds an `Expr`; HIR holds a `BlockHirExpr`. Lowering wraps single expr → block (`lower.vl:548-555`). Codegen path consumes the AST expr directly today; will need to consume HIR block. |
| `Stmt.Errdefer(ErrdeferStmt)` | `HirStmt.Errdefer(ErrdeferHirStmt)` | ✅ covered | Same shape as Defer. |
| — | `HirStmt.AwaitPoint`, `Suspend`, `Resume`, `EntrySwitch` | (HIR-only) | Emitted by `lower_async.vl`. No AST counterpart; treated as opaque by `desugar.vl` and `mir/builder.vl`. **Codegen does not yet consume these** — that's the whole arch-2/-3/-emit chain. |

### 1.3 Expressions

AST `enum Expr` has 24 variants. HIR `enum HirExpr` has 16 (rest desugared).

| AST variant | HIR variant | Status | Notes |
|---|---|---|---|
| `Expr.Ident(IdentExpr)` | `HirExpr.Ident(IdentHirExpr)` | ✅ covered | Adds resolved `id: u64`. |
| `Expr.IntLit(IntLitExpr)` | `HirExpr.IntLit(IntLitHirExpr)` | ✅ covered | AST `value: string` → HIR `value: i64` (parsed via `parse_int_literal`). Loses original radix/source. |
| `Expr.FloatLit(FloatLitExpr)` | `HirExpr.FloatLit(FloatLitHirExpr)` | ✅ covered | Same: `string` → `f64`. |
| `Expr.StringLit(StringLitExpr)` | `HirExpr.StringLit(StringLitHirExpr)` | 🟡 partial | HIR drops `raw: bool` and `multiline: bool`. `expr_strings.vl` needs the unescaped value only, so probably fine, **but** confirm interpolation handling in stage2 (none in Subset-1 — OK). |
| `Expr.BoolLit(BoolLitExpr)` | `HirExpr.BoolLit(BoolLitHirExpr)` | ✅ covered |  |
| `Expr.Binary(BinaryExpr)` | `HirExpr.Binary(BinaryHirExpr)` | ✅ covered | AST `op_pos` → HIR `pos`. Token kind preserved. |
| `Expr.Unary(UnaryExpr)` | `HirExpr.Unary(UnaryHirExpr)` | 🟡 partial | HIR drops `is_mut: bool` (used by AST `&mut x` parsing). Codegen `expr.vl:Expr.Unary` reads `is_mut` to pick between LLVM load/addr-of. **Add `is_mut` to `UnaryHirExpr` or split into `Ref`/`Deref` HIR variants.** |
| `Expr.Call(CallExpr)` | `HirExpr.Call(CallHirExpr)` | 🟡 partial | HIR drops `type_args: List<TypeExpr>` (turbofish). Codegen `expr_calls.vl` uses type_args to pick monomorphisation. **Add `type_args: List<Type>` to `CallHirExpr`.** |
| `Expr.Field(FieldExpr)` | `HirExpr.FieldAccess(FieldAccessHirExpr)` | ✅ covered | HIR adds `field_index: u64` (resolved). |
| `Expr.Index(IndexExpr)` | `HirExpr.Index(IndexHirExpr)` | ✅ covered |  |
| `Expr.Slice(SliceExpr)` | — | ❌ missing | `lower_expr.vl:62-66` reports `"slice expressions not yet lowered"`. Codegen `expr.vl:Expr.Slice` lowers `xs[a..b]` to a runtime slice ctor. **Complexity:** moderate (need `SliceHirExpr` with `low/high: Option<HirExpr>`). |
| `Expr.BitSlice(BitSliceExpr)` | — | ❌ missing | `lower_expr.vl:73-79` returns dummy zero. Codegen `expr.vl`+`stmt.vl` handle bit-extract. **Complexity:** moderate (DEC-043 — also intersects bitfield decls). |
| `Expr.Propagate(PropagateExpr)` | (desugared → `HirExpr.Match`) | ✅ covered | `lower_expr.vl:262` → `match x { Ok(v)=>v, Err(e)=>return Err(e) }`. Loses the original `?` token but match shape is sufficient for codegen. |
| `Expr.Fallback(FallbackExpr)` | (desugared → `HirExpr.Match`) | ✅ covered | `lower_expr.vl:308`. `is_or` selects between Option-match and Result-match. |
| `Expr.StructLiteral(StructLitExpr)` | `HirExpr.StructLit(StructLitHirExpr)` | 🟡 partial | HIR drops `spread: Option<Expr>` (record update). Codegen `expr_compound.vl` handles spread. **Add `spread: Option<HirExpr>`** OR have lowering expand spread fully (preferred — less codegen surface). |
| `Expr.ArrayLiteral(ArrayLitExpr)` | `HirExpr.ArrayLit(ArrayLitHirExpr)` | ✅ covered |  |
| `Expr.If(IfExpr)` | `HirExpr.If(IfHirExpr)` | ✅ covered | `else_branch` is another `HirExpr.If` for else-if chains. |
| `Expr.Match(MatchExpr)` | `HirExpr.Match(MatchHirExpr)` | 🟡 partial | HIR `HirPattern` enum has only 4 variants (Ident, Variant, Literal, Wildcard). AST patterns are *expressions* (`MatchArm.pattern: Expr`); codegen `expr_match.vl` handles patterns including struct-lit pattern, range-in-pattern, ident-as-binding. Verify HIR's `Variant` covers nested ctors and that ranges are turned into guards. **Likely additions: `RangeHirPattern`, `StructHirPattern`.** |
| `Expr.Block(Block)` | `HirExpr.Block(BlockHirExpr)` | ✅ covered |  |
| `Expr.Range(RangeExpr)` | (desugared) | 🟡 partial | `lower_range` (`lower_expr.vl:374`) — turns into a `Range` struct-lit call. Verify codegen for standalone `1..n` (currently in `expr.vl:Expr.Range`). |
| `Expr.Closure(ClosureExpr)` | `HirExpr.Closure(ClosureHirExpr)` | ✅ covered | HIR enriches with `captures: List<HirCapture>` (closure conversion already done at lowering). Codegen `expr.vl:Expr.Closure` does its own escape analysis today; switching saves effort. |
| `Expr.Spread(SpreadExpr)` | — | ❌ rejected | `lower_expr.vl:67-72` errors `"spread expressions not supported in HIR"`. Codegen `expr.vl:Expr.Spread` handles `...xs` in calls and array lits. **Complexity:** moderate — either model directly (`SpreadHirExpr`) or expand at lowering. |
| `Expr.Unsafe(UnsafeExpr)` | (lowered to bare `HirExpr.Block`) | 🟡 partial | `lower_expr.vl:55-58` strips the `reason: string`. Codegen `expr.vl:Expr.Unsafe` doesn't emit anything special today, so safe in practice — but `--dump-hir` loses the `unsafe` marker, hurting diagnostics. **Add `is_unsafe: bool` to `BlockHirExpr` or new `UnsafeHirExpr`.** |
| `Expr.Await(AwaitExpr)` | (pass-through, see TODO) | 🟡 partial | `lower_expr.vl:80-93` currently strips `await`, treating it as identity. The real lowering is staged through `lower_async.vl`'s `HirAwaitPoint`/`Suspend`/`Resume`/`EntrySwitch` markers, but the *expression* end is still a TODO. Codegen `expr.vl:Expr.Await` matches today; arch-emit needs to flip both sides. |

### Per-gap actionable summary

For each ❌/🟡 with codegen impact, the (a)/(b)/(c) tuple requested:

| Gap | (a) AST variant to lower | (b) Codegen file(s) emitting today | (c) Complexity |
|---|---|---|---|
| Bitfield decl | `Decl.Bitfield` | `decl.vl:~Decl.Bitfield`, `mmio.vl` | moderate |
| Register decl | `Decl.Register` | `decl.vl`, `mmio.vl` | trivial |
| Periph decl | `Decl.Periph` | `decl.vl`, `mmio.vl` | trivial |
| Const/Var module | `Decl.Const`, `Decl.Var` | `decl.vl` | trivial |
| Feature decl | `Decl.Feature` | `decl.vl` (no-op) | trivial |
| ForeignBlock decl | `Decl.ForeignBlock` | `ffi.vl`, `ffi_capabilities.vl`, `ffi_isolated.vl`, `ffi_isolated_worker.vl` | hard |
| Test decl | `Decl.Test` | `test_gen.vl` (whole file) | trivial-moderate (preserve Block) |
| Slice expr | `Expr.Slice` | `expr.vl`, `expr_compound.vl` | moderate |
| BitSlice expr | `Expr.BitSlice` | `expr.vl`, `stmt.vl`, `expr_compound.vl` | moderate |
| Spread expr | `Expr.Spread` | `expr.vl`, `expr_compound.vl` (call/array sites) | moderate |
| Unsafe expr (lossy) | `Expr.Unsafe` | none material; `--dump-hir` only | trivial |
| Struct-lit spread | `StructLitExpr.spread` | `expr_compound.vl` | moderate |
| Call type_args | `CallExpr.type_args` | `expr_calls.vl`, `expr_intrinsics.vl` | moderate |
| Unary `is_mut` | `UnaryExpr.is_mut` | `expr.vl` | trivial |
| Match patterns (struct/range) | `MatchArm.pattern` | `expr_match.vl` | hard (design) |
| Await reification | `Expr.Await` | `expr.vl`, `lower_async.vl` (HIR side WIP) | hard (DEC-020/021 design already done) |

---

## Section 2 — Codegen Surface Inventory

All 18 codegen files importing `ast`, with imported AST node types and LOC.
LOC from `wc -l`. AST surface is the **import list** plus AST variants
matched in the file.

| File | LOC | AST imports / handled variants |
|---|---:|---|
| `codegen.vl` | 1206 | `Decl, FnDecl, StructDecl, EnumDecl, TraitDecl, TypeExpr, File`. Match-arms touch `Decl.Enum`, `Decl.Trait`, all `TypeExpr.*`. Top-level driver — walks decls, emits LLVM module. |
| `decl.vl` | 778 | `Decl, FnDecl, StructDecl, EnumDecl, ImplDecl, TraitDecl, TestDecl, Param, FieldDecl, VariantDecl, TypeExpr, RefTypeExpr, Block, ModuleConst, ModuleVar, BitfieldDecl, RegisterDecl, PeriphDecl, ForeignBlockDecl`. Matches **every** `Decl.*` variant. The big migration target. |
| `decl_types.vl` | 388 | Same import surface as `decl.vl` minus bitfield/foreign. Type-table builder. |
| `expr.vl` | 676 | All 24 `Expr.*` variants (including `BitSlice`, `Unsafe`, `Await`, `Spread`). Master expression emitter. |
| `expr_calls.vl` | 681 | Call/method dispatch. Reads `CallExpr.type_args`. |
| `expr_compound.vl` | 626 | Range, Spread, BitSlice, struct-lit-with-spread. |
| `expr_error.vl` | 460 | `Propagate`/`Fallback` codegen (today already match-based, so a HIR-Match path will collapse this naturally). |
| `expr_intrinsics.vl` | 349 | `__intrinsic_*`/builtin calls; matches `Expr.IntLit`, `Expr.StringLit` for arg parsing. |
| `expr_match.vl` | 466 | Pattern compilation. Reads pattern Exprs (`Expr.Call` for ctor patterns, `Expr.Ident`, `Expr.Field`). |
| `expr_strings.vl` | 577 | String lit / concat / interpolation helpers. No direct `Expr.X` match arms — works on lowered string vals. |
| `stmt.vl` | 774 | Drives **all** `Stmt.*` variants + many `Expr.*` (assignment targets). |
| `stmt_control.vl` | 490 | for/while/break/continue. Matches `Expr.Call/Field/Ident/StringLit` for iter targets. |
| `mmio.vl` | 339 | Bitfield/Register/Periph accessor synthesis. Pure decl-walk, no expr handling. |
| `ffi.vl` | 264 | TypeExpr → LLVM type for foreign signatures. |
| `ffi_capabilities.vl` | 477 | DEC-038: capability gating on foreign blocks; matches `Decl.ForeignBlock`, `TypeExpr.{Generic,Named,RawPtr}`. |
| `ffi_isolated.vl` | 699 | DEC-039 isolated transport. Matches `Decl.ForeignBlock` + nearly all `TypeExpr.*`. Largest FFI consumer. |
| `ffi_isolated_worker.vl` | 388 | Worker-side `main` synthesis for isolated mode. Imports same set; doesn't match `Decl.X` directly (uses helper-extracted scalar accessors). |
| `test_gen.vl` | 427 | `Decl, TestDecl, Block`. Synthesises `__test_main` from `Decl.Test`. |

**Files NOT importing AST** (already AST-free; out of arch-2 scope):
`boot.vl, emit.vl, enum_registry.vl, hardening.vl, inline_asm.vl,
interrupt.vl, ir_builder.vl, list_elem_types.vl, llvm_api.vl, opt.vl,
stdlib_registry.vl, target_init.vl, typed_abi.vl, utils.vl`. Several of
these consume side tables (`enum_registry`, `stdlib_registry`,
`list_elem_types`) populated by the AST-aware files; HIR migration must
keep those tables populated.

**Codegen surface totals:**
- 18 files importing AST, ~9.6k LOC total.
- Heavy lifting concentrated in 5 files: `codegen.vl`, `decl.vl`, `expr.vl`,
  `stmt.vl`, `ffi_isolated.vl` (= 4133 LOC, 43% of surface).

---

## Section 3 — Special / Subset-1 Constructs

| Construct | Modelled in HIR? | Recommendation |
|---|---|---|
| `effect: Option<string>` (`io`/`async`/`blocking`/`alloc`) on `FnDecl` | ❌ no | `lower.vl` reads `effect` only to dispatch async lowering (`lower_async.vl`). `is_async: bool` is the only surviving signal. **Add `effect: Option<string>` to `FnHirDecl`** so `--dump-hir` and codegen capability checks (`ffi_capabilities.vl`) don't have to consult AST. Trivial. |
| `ForeignBlock` / FFI | ❌ no | Highest-priority gap. Annotations are pre-encoded strings — easy to copy. `ForeignFnDecl.params: List<Param>` carries `TypeExpr` that needs `Type` resolution. Add `ForeignBlockHirDecl`/`ForeignFnHirDecl`. **Hard** because four codegen files consume it; consider a thin `HirForeignSig` shape mirroring AST 1:1 to minimise churn. |
| `Bitfield`/`Register`/`Periph` (MMIO, DEC-043) | ❌ no | Add three decl variants. Lowering is straightforward (no `Expr` payloads, all integers + strings). Codegen `mmio.vl` already operates as a separate pass — it just needs `&HirMmioDecl` instead of `&Decl`. |
| Inline asm (`asm{}` blocks) | n/a | No AST node (`Expr.Asm` does not exist). `inline_asm.vl` is invoked via intrinsic call paths (`__asm_*`). Out of scope for this audit. |
| `Test` blocks | ❌ no | Add `TestHirDecl { description, body: BlockHirExpr }`. `test_gen.vl` then walks HIR. |
| `TypeAlias` | 🧹 stripped | Resolved before lowering. Keep stripped. |
| Annotations on `FnDecl` (`@inline`, `@no_mangle`, etc.) | ❌ no | `FnDecl.annotations: List<string>` not propagated. `decl.vl` and `hardening.vl` consult them. **Add `annotations: List<string>` to `FnHirDecl`.** Trivial. |
| Trait/Impl edge cases (default methods, where clauses) | ✅ RESOLVED (DEC-134) | Default-method bodies survive (FnHirDecl always has body). `where_clauses` and `type_params` now preserved on `ImplHirDecl`/`TraitHirDecl` as `List<HirTypeParam>`/`List<HirWhereClause>` (bounds as `Type.Error` pending checker resolver). |
| `pos_pos`/Token positions | ✅ kept | Most HIR variants carry `pos: Pos`. Token-level positions like `op_pos`, `lp_pos`, `dot_pos` are coalesced to `pos`. Acceptable. |
| `default_value: Option<Expr>` on `Param`/`FieldDecl` | ❌ dropped | Used by struct-lit completion in `expr_compound.vl`. **Either** expand defaults at struct-lit-lowering time **or** add `default_value: Option<HirExpr>` to `HirFieldDecl`/`HirParam`. Recommend expansion (no surface growth). |

---

## Section 4 — Closure Plan

### Phase A — Trivial gaps (1:1 mirroring, no semantic change)

Files modified: `hir/hir.vl`, `hir/lower.vl` (+ `lower_expr.vl` for the unary fix).

| Item | New HIR | Lowering work | Est. LOC |
|---|---|---|---|
| Module Const | `ConstHirDecl { is_pub, name, type_name, int_value }` mirror of `ModuleConst` | `Decl.Const` arm in `lower.vl` | +30 |
| Module Var | `VarHirDecl` mirror | same | +30 |
| Feature decl | `FeatureHirDecl` | `lower.vl` | +25 |
| Register decl | `RegisterHirDecl` mirror | `lower.vl` | +25 |
| Periph decl | `PeriphHirDecl` + `PeriphRegEntryHir` | `lower.vl` | +60 |
| `FnHirDecl.effect` | add field | propagate from `FnDecl.effect` | +10 |
| `FnHirDecl.annotations` | add field | propagate | +10 |
| `UnaryHirExpr.is_mut` | add field | propagate from `UnaryExpr.is_mut` | +5 |
| `StringLitHirExpr.{raw, multiline}` | add fields | propagate | +5 |

**Phase A total:** ~200 LOC, single worker iteration, low risk (additive).

### Phase B — Moderate gaps (small new shape or desugaring)

Files modified: `hir/hir.vl`, `hir/lower.vl`, `hir/lower_expr.vl`, `hir/desugar.vl` (visitor extension), `mir/builder*.vl` (add no-op arms).

| Item | New HIR | Notes / desugar option | Est. LOC |
|---|---|---|---|
| Bitfield decl | `BitfieldHirDecl`, `BitfieldFieldHir` | direct mirror | +60 |
| Test decl | `TestHirDecl { description, body: BlockHirExpr }` | mirror | +35 |
| Slice expr | `SliceHirExpr { object, low: Option<HirExpr>, high: Option<HirExpr>, typ }` | replace TODO at `lower_expr.vl:62` | +60 |
| BitSlice expr | `BitSliceHirExpr { x, hi, lo, typ }` | replace TODO at `lower_expr.vl:73` | +60 |
| Spread expr | `SpreadHirExpr { x, typ }` (preferred over rejection) | propagate; codegen call/array can iterate spread arms | +50 |
| StructLit spread | extend `StructLitHirExpr.spread: Option<HirExpr>` OR expand at lowering | recommend **expansion at lowering** (no shape change in HIR) | +80 (lowering) |
| Param/Field defaults | expand at struct-lit lowering | requires field-default lookup table during lowering | +100 |
| `CallHirExpr.type_args` | add `type_args: List<Type>` | propagate; needed before generics work | +25 |
| `BlockHirExpr.is_unsafe` (or new `UnsafeHirExpr`) | add | preserve `unsafe` reason for diagnostics | +30 |
| `desugar.vl`/`mir/builder*.vl` no-op arms for new HIR variants | — | add fall-through arms so MIR builder still compiles | +60 |

**Phase B total:** ~560 LOC, **2 worker iterations** (split: decls+exprs; mir update), medium risk (touches `mir/builder.vl` + dump-hir golden tests).

### Phase C — Hard gaps (need design decision; each = its own sub-task)

Each of these should be a separate `async-codegen-arch-2.X` ticket so the
orchestrator can sequence design review.

#### C1. ForeignBlock / FFI in HIR
- **What:** `ForeignBlockHirDecl { abi, link_lib, funcs: List<ForeignFnHirDecl>, annotations: List<string> }` plus `ForeignFnHirDecl { name, params: List<HirParam>, ret_type: Type }`.
- **Why hard:** four codegen consumers (`ffi.vl`, `ffi_capabilities.vl`, `ffi_isolated.vl`, `ffi_isolated_worker.vl`) — 1828 LOC. Isolated annotations are pre-encoded strings (see `ast.vl:262-267`); preserve verbatim.
- **Risk:** med-high (FFI tests in `tests/ffi/*` exist and run end-to-end).
- **Iterations:** 2 (design+impl, then codegen migration).
- **LOC:** +250 HIR/lowering, +150 visitor scaffolding.

#### C2. Match patterns beyond Ident/Variant/Literal/Wildcard
- **What:** Add `RangeHirPattern { lo, hi, inclusive }`, `StructHirPattern { name, fields }`, possibly `OrHirPattern`. Audit `expr_match.vl` to enumerate exact pattern shapes used in stdlib.
- **Why hard:** patterns in AST are *expressions*; pattern semantics needs disambiguation (a `Foo{x}` pattern vs struct lit). Need an explicit pattern recogniser in `lower_expr.vl`.
- **Risk:** high (pattern exhaustiveness checks may regress).
- **Iterations:** 2.
- **LOC:** +200 HIR, +400 lowering+disambiguation.

#### C3. Real `await` reification (close out lower_async TODO)
- **What:** make `lower_expr.vl:80` actually emit `HirAwaitPoint`/`HirSuspend`/`HirResume` + frame field references; remove the pass-through.
- **Why hard:** design already exists (`docs/stage2/ASYNC_LOWERING_DESIGN.md`, DEC-020/021); this is the implementation pivot point of arch-emit.
- **Risk:** high — async tests at runtime.
- **Iterations:** 2 (HIR-side reification, codegen-side consumption).
- **LOC:** +400 across `lower_expr.vl`, `lower_async.vl`, codegen.

#### C4. Generic type-param propagation (Trait/Impl/Struct/Enum/Fn `type_params`, `where_clauses`)
- **Status:** ✅ DONE for Trait/Impl (DEC-134, task `s2-hir-impl-typeparams`). `ImplHirDecl`/`TraitHirDecl` carry `type_params: List<HirTypeParam>` + `where_clauses: List<HirWhereClause>`. Struct/Enum/Fn still pending (no consumer yet).
- **What:** add `type_params: List<HirTypeParam>` and `where_clauses: List<HirWhereClause>` to `FnHirDecl`, `StructHirDecl`, `EnumHirDecl`, `TraitHirDecl`, `ImplHirDecl`.
- **Why hard:** stage2 codegen does monomorphisation eagerly today by reading AST; needs a Type-resolution detour. Out of MVP for arch-emit unless generics tests fail.
- **Risk:** medium (regression surface but limited tests).
- **Iterations:** 1-2.
- **LOC:** +180.

---

## Section 5 — Existing HIR Quality Issues

Notes spotted while auditing — file separately from the gap list.

1. **`lower_expr.vl:62-78` `Slice`/`BitSlice` are stubbed to `0_i64`.** They emit an `error` diagnostic but still return a dummy literal — meaning a buggy program reaches MIR with totally wrong shape. Either fail-fast or implement (Phase B).
2. **`lower_expr.vl:67-72` `Spread` is rejected outright.** Any program using `...xs` cannot be HIR-lowered. Codegen, however, supports it. So today HIR is already strictly less capable than AST → hard blocker for switching codegen.
3. **`lower_expr.vl:80-93` `Await` is silently identity.** Comment acknowledges TODO (DEC-020/021). Lossy but documented.
4. **`Unsafe` blocks lose `reason: string`** — small DX/diagnostics regression.
5. **`StringLitHirExpr` drops `raw`/`multiline`.** Currently fine (no interpolation in Subset-1) but will need re-adding when string interpolation lands.
6. **`UnaryHirExpr` drops `is_mut: bool`.** Codegen relies on this to distinguish `&x` vs `&mut x`. **Latent bug** for any consumer that already uses HIR.
7. **`CallHirExpr` drops `type_args`.** Same as above for turbofish.
8. **`StructLitHirExpr` drops `spread`.** Same.
9. ~~**Struct/Enum/Trait/Impl/Fn drop `type_params` + `where_clauses`.**~~ ✅ RESOLVED for Impl/Trait (DEC-134, task `s2-hir-impl-typeparams`): `ImplHirDecl`/`TraitHirDecl` now carry `type_params: List<HirTypeParam>` + `where_clauses: List<HirWhereClause>`; `lower_impl_decl`/`lower_trait_decl`/`desugar_impl_decl`/`desugar_trait_decl` preserve them. Struct/Enum/Fn type_params still dropped — lower priority (no generic-struct codegen consumer yet).
10. ~~**`ImplHirDecl` drops `type_params` and `where_clauses`**~~ ✅ RESOLVED (DEC-134). Fields added; bounds preserved as `Type.Error` (count survives) pending checker type-expr resolver wiring. Methods still reference generic type names; codegen skips vtable for template impls, mono keys on mangled `List__i64`.
11. **`TYPE_VOID` is used as "I don't know yet" placeholder** all over `lower_expr.vl` (lines 280-305, 320-341, 346-360 in `build_*_match`). MIR builder will see `TYPE_VOID` for non-void expressions. Should be `Type.Unknown` or a real inferred type via the type checker.
12. **Field/Param `default_value` totally dropped.** Codegen `expr_compound.vl` synthesises defaults from AST today; HIR consumer would emit malformed struct lits.
13. **`ModuleConst.int_value: i64` only.** Already a Subset-1 limitation — no string/array consts. HIR mirror should match AST limitation (don't widen).
14. **`hir.vl` exposes `__field_get_*` accessors for some structs but not all.** `BlockHirExpr.__field_get_result` exists (used by `mir/builder.vl:94`); but no equivalents emitted for, e.g., `HirAwaitPoint` fields. Mostly OK because velac1 quirk only requires accessors when match-binding then chaining; document the rule.
15. ~~**`HirDecl.Impl` has no `type_params` accessor at all`**~~ ✅ RESOLVED (DEC-134): `ImplHirDecl`/`TraitHirDecl` now have `type_params: List<HirTypeParam>` + `where_clauses: List<HirWhereClause>` fields; `--dump-hir` reports the count via `driver.vl::print_hir_decl_names`. Generic vtable emit enabled via `mangle_type_key` (codegen) + `mangle_concrete_type` (checker) twins.
16. **No HIR variant carries the `pos` of subordinate tokens** (e.g., `BinaryHirExpr.pos` collapses both `op_pos` and operand bracket positions). Diagnostics from MIR/codegen passes will point at the operator only.

---

## Section 6 — Risk / Scope Estimate

### Worker-iteration estimate
*One iteration = one worker run + dual review pass.*

| Phase | Work | Iterations | LOC delta (HIR-side) |
|---|---|---:|---:|
| A | trivial 1:1 mirroring | **1** | ~200 |
| B | moderate gaps (decls + exprs + mir no-op arms) | **2** | ~560 |
| C1 | ForeignBlock in HIR | **2** | ~400 |
| C2 | Pattern HIR (Range/Struct) | **2** | ~600 |
| C3 | Real `await` reification | **2** | ~400 |
| C4 | Generic params propagation (deferable) | **1-2** | ~180 |
| **Total before codegen migration** | | **10-11** | ~2300 |

The follow-on `async-codegen-arch-2/-3/-emit` chain (codegen migration
itself) is *additional* — estimated separately at ~3000 LOC churn over
8-10 iterations split per-codegen-file.

### Per-codegen-file regression risk

Risk reflects density of integration tests touching the IR each file
emits. Test suite scan: `tests/codegen/` has 2 files; `tests/mir/` 1
file; broader behaviour validated indirectly via `tests/runtime/*` and
`tests/ffi/*` (~10 files combined) and the bootstrap self-host build.

| File | Risk | Reason |
|---|---|---|
| `codegen.vl` | high | Top-level driver; bootstrap self-host depends on it. |
| `decl.vl` | high | Touches every Decl variant; bootstrap fns/types live here. |
| `expr.vl` | high | All expr lowering; broadest test surface. |
| `stmt.vl` | high | All statement lowering. |
| `ffi_isolated.vl` | high | DEC-039 has dedicated isolated tests in `tests/ffi/`. |
| `ffi.vl`, `ffi_capabilities.vl`, `ffi_isolated_worker.vl` | med-high | FFI tests cover happy path; capability gating less covered. |
| `expr_calls.vl`, `expr_match.vl`, `expr_compound.vl` | med | Exercised by stdlib + bootstrap, no targeted unit tests. |
| `expr_error.vl` | med | `?`/`or`/`??` heavily used by stdlib (Result/Option). |
| `expr_strings.vl`, `expr_intrinsics.vl` | med | Used by every program's println path. |
| `stmt_control.vl` | med | for/while widely used. |
| `decl_types.vl` | low-med | Type-table builder; failures surface as type errors. |
| `mmio.vl` | low | Optional feature, few tests; failures localised. |
| `test_gen.vl` | low | Only affects `--test`; broken `--test` caught by CI quickly. |

### Recommended dispatch order for arch-2

1. **Ship Phase A** first (single iteration, additive, zero risk).
2. **Ship Phase B in two iterations**, golden-file `--dump-hir` after each.
3. **Begin C1 (ForeignBlock) and C2 (Patterns) in parallel** — independent
   surfaces, different reviewers possible.
4. **C3 (await) only after C1+C2 land**, since it depends on the full HIR
   shape being stable to avoid re-flowing through `lower_async.vl` twice.
5. **Defer C4 (generics) until after arch-emit** — codegen doesn't
   monomorphise generically today, so it's not blocking.

---

## Appendix — Quick coverage checklist (for arch-2 dispatch)

```
Decl: ✅ Fn  ✅ Struct  ✅ Enum  ❌ Bitfield  ❌ Register  ❌ Periph
      🟡 Impl 🟡 Trait  🧹 Use  ❌ Test  🧹 TypeAlias
      ❌ Const ❌ Var ❌ Feature ❌ ForeignBlock

Stmt: ✅ Expr ✅ Return ✅ Assign ✅ VarDecl ✅ ConstDecl
      ✅ For(→Loop) ✅ Break ✅ Continue ✅ Defer ✅ Errdefer
      [HIR-only] AwaitPoint Suspend Resume EntrySwitch

Expr: ✅ Ident ✅ IntLit ✅ FloatLit 🟡 StringLit ✅ BoolLit
      ✅ Binary 🟡 Unary 🟡 Call ✅ Field ✅ Index
      ❌ Slice ❌ BitSlice ✅(desugared) Propagate ✅(desugared) Fallback
      🟡 StructLiteral ✅ ArrayLiteral ✅ If 🟡 Match ✅ Block
      🟡 Range ✅ Closure ❌ Spread 🟡 Unsafe 🟡 Await
```

End of audit.

---

## Status update — superseded by AST-level pivot

**`async-codegen-arch-1` (this audit) — DONE.** The audit shipped and informed the
go/no-go on a full HIR migration.

**`async-codegen-arch-2` (close HIR coverage gaps) — SUPERSEDED, closed.**
The follow-on plan to add `BitfieldHirDecl`, `RegisterHirDecl`, `PeriphHirDecl`,
`TestHirDecl`, `ConstHirDecl`, `VarHirDecl`, `FeatureHirDecl`, `ForeignBlockHirDecl`,
plus expression-level gaps (`Slice`, `BitSlice`, `Spread`, full `Match`/`Range`/
`Unsafe`/`Await` shape) and the MIR-side handling of the four async marker
statements (`AwaitPoint`/`Suspend`/`Resume`/`EntrySwitch`) was estimated at
~18–21 implement-review iterations and would not have produced any user-visible
behavior change on its own — codegen was still going to consume AST until
`arch-3` (the actual switch) shipped.

Instead, the project pivoted to **AST-level async synthesis** (`async-codegen-emit`,
commits across `bootstrap/stage2/src/ast/async_synth.vl`,
`async_rewrite.vl`, `async_ast_helpers.vl`; tests t660–t670). That delivered a
working executor + taskgroup + channel + select pipeline directly from AST,
sidestepping the HIR refactor entirely. See
[ASYNC_LOWERING_DESIGN.md](ASYNC_LOWERING_DESIGN.md) §9 ("AST-layer pivot")
for the design rationale.

**`async-codegen-arch-3` (switch codegen to consume HIR) — BLOCKED, intentional.**
Re-opening this only makes sense if a future need for HIR-level optimization
passes (escape analysis on async frames, monomorphization, etc.) appears. At
that point this audit document is the starting point for the dispatch plan
in §"Recommended dispatch order for arch-2" above.

The audit content above remains accurate as a reference for any future
HIR-migration effort — none of the gaps it lists have been closed.

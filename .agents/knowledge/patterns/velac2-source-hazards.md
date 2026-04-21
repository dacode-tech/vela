# velac2 Source-Code Hazards (post-Stage2.1)

> Scope: hazards that affect stage2 source code compiled by `velac2_frozen`
> (the default path after Stage 2.1). These are distinct from the frozen
> `pitfalls-live.md` (which applied only to velac1-compiled code).
>
> Add entries here when a new hazard is discovered during stage2 source work.

## H-S2-001: Cross-file `pub fn` name collisions silently link-corrupt velac2_frozen

**Symptom:** After splitting a file or adding a new `pub fn`, `velac2_frozen`
builds cleanly but crashes on unrelated inputs with `EXC_BAD_ACCESS` or
segfaults deep inside an unrelated pass (e.g., MIR liveness). Stack trace
often points to a struct field access hundreds of LOC away from the real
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

## H-S2-002: `velac2_frozen` parses `a || b` as empty-closure + pipe

**Symptom:** A boolean expression `if cond1 || cond2 { ... }` compiles but
the parser enters an infinite loop (hits step budget) or emits malformed
IR. Trigger: any `||` outside a type-parameter context.

**Root cause:** `velac2_frozen`'s parser sees `||` and attempts empty-closure
`|| body |` lowering before considering the logical-or form.

**Workaround:** Rewrite as early-return conditional:
```vl
// Instead of: if a || b { return true }
if a { return true }
return b
```
Or:
```vl
var ok: bool = false
if a { ok = true } else { if b { ok = true } }
```

Discovered during async-codegen iter-3 inside `async_rewrite.vl::names_contains`.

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

Discovered during async-codegen iter-3 inside `async_rewrite.vl`.

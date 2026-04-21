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

## H-S2-004: velac2 string interpolation only accepts simple identifiers

**Symptom:** String-interpolated expression like `"value: {f(x)}"` compiles
but emits literal `f(x)}` at runtime instead of invoking `f`. velac1 handles
nested-call interpolation fine — this is a velac2 regression.

**Repro:** `println("x: {f(1)}")` in a velac2-compiled program emits
`x: f(1)}` literally.

**Workaround:** Assign the call result to a local `const` first, then
interpolate the binding:
```vl
const v = f(x)
println("value: {v}")
```

Discovered during async-tests iter-1/iter-2 when writing runtime-API
tests with FFI helper calls inside interpolations.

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

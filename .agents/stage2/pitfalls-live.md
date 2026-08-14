# Stage 2 — Live Pitfalls (Auto-Updated)

> **Scope: velac1 bootstrap only.** These pitfalls apply ONLY to Vela source
> code compiled by velac1 (the stage1 compiler). They are temporary workarounds
> for velac1's parser/runtime limitations. They do NOT reflect Vela language
> design — stage2 will implement proper support for `!`, `as`, `.clone()`, etc.
>
> **Do not carry these restrictions into:**
> - The Vela language specification or DECs
> - Stage2's own stdlib, runtime, or codegen design
> - User-facing documentation or error messages
> - Any code that will be compiled by stage2 itself (M10+)
>
> **Note (2026-07-21):** P-LIVE entries referencing "seed refresh" (P-LIVE-052,
> etc.) are obsolete — the frozen seed is deleted (seedless bootstrap, commit
> `d8b5e5f`). The velac1 codegen limitations described here still apply to the
> bridge path (velac2_bootstrap). See `docs/stage2/STATUS.md`.
>
> ### Status after Stage 2.1 (2026-04-17)
>
> **The default build path no longer uses velac1.** `compiler_ll` and
> `stdlib_ll_raw` are both compiled by `velac2_frozen` (see `STAGE21_PLAN.md`).
> All `P-LIVE-*` entries below are therefore **OBSOLETE ON THE DEFAULT PATH**
> — new stage2 source code (`bootstrap/stage2/src/**`) does not need to observe
> these restrictions.
>
> They remain relevant only for the `bootstrap_chain` test target, which still
> exercises the full `velac0 → velac1 → velac2_seed` chain to verify end-to-end
> boot from the Go compiler. When editing `bridge/` shims or files inside
> `bootstrap/tests/bootstrap_chain/`, the velac1 constraints still apply.
>
> Consolidation into static `pitfalls.md` is pending (P4.x follow-up); do not
> add new `P-LIVE-*` entries for stage2 source code work.

---

## How This Works

1. **Post-struggle**: When a build/fix cycle reveals a new velac1 limitation
   or coding pattern issue, the orchestrator appends an entry here.
2. **Post-review**: When a reviewer flags a bug class that workers should
   avoid, it gets recorded here too.
3. **Worker prompts**: Include both `pitfalls.md` (static) and
   `pitfalls-live.md` (this file) — workers see the latest known issues.
4. **Consolidation**: At each milestone gate, merge confirmed entries into
   `pitfalls.md` and reset this file.

### Quality Gate for New Entries

Before adding or committing a new pitfall entry, verify:

- [ ] **Scoped correctly** — States explicitly that this applies to
  "code compiled by velac1" or "velac1 bootstrap phase", not to Vela in general.
- [ ] **Fix doesn't harm the language** — The workaround is a build/dev
  process constraint, not a language design change. If the workaround would
  change user-facing semantics, flag it for human review instead.
- [ ] **Temporary** — The entry notes what stage2 feature will make this
  obsolete (e.g., "stage2 parser will support `!`").

Entry format:
```
### P-LIVE-NNN: <short title>
- **Scope**: velac1-compiled code only
- **Discovered**: <task-id>, <date>
- **Symptom**: What went wrong (error message, crash, etc.)
- **Root cause**: Why it happened
- **Workaround**: What to do instead (in velac1 bootstrap phase)
- **Obsoleted by**: Which stage2 feature removes this limitation
- **Source**: struggle | review
```

---

## Entries

### P-LIVE-001: No `!` boolean negation operator
- **Scope**: velac1-compiled code only
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected expression` parse error from velac1
- **Root cause**: velac1's parser does not implement the `!` prefix operator for boolean negation.
- **Workaround**: Use explicit comparison: `if changed == false {`, `assert(result == false)`. Vela the language supports `!` — this is purely a velac1 parser gap.
- **Obsoleted by**: stage2 parser (M1 — already implements UnaryNot)
- **Source**: struggle (3 build cycles)

### P-LIVE-002: Multi-line fn params must start on same line as fn name
- **Scope**: velac1-compiled code only
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` parse errors from velac1
- **Root cause**: velac1's parser expects the first parameter on the same line as `fn name(`. The style `fn name(\n    param1,\n)` is not supported.
- **Workaround**: Put at least the first param on the `fn` line:
  ```
  // WRONG — velac1 rejects
  fn process(
      body: &MirBody,
      cfg: &CfgInfo
  ) Result {

  // CORRECT — first param on same line
  fn process(body: &MirBody, cfg: &CfgInfo,
             num_locals: u64) Result {
  ```
  Vela's grammar allows both styles — this is a velac1 parser limitation.
- **Obsoleted by**: stage2 parser (M1)
- **Source**: struggle (4 build cycles)

### P-LIVE-003: Trailing comma on last fn parameter before closing paren
- **Scope**: velac1-compiled code only
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` or `expected expression` parse error
- **Root cause**: velac1 does not allow a trailing comma after the last parameter when `)` is on the next line.
- **Workaround**: Remove trailing comma from the last parameter, or keep signatures on fewer lines per P-LIVE-002. Vela allows trailing commas — velac1 does not.
- **Obsoleted by**: stage2 parser (M1)
- **Source**: struggle (2 build cycles)

### P-LIVE-004: Missing comma between fn parameters causes confusing errors
- **Scope**: velac1-compiled code only
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `expected token` reported deep inside function body, far from the actual missing comma
- **Root cause**: velac1's error recovery after a missing comma in a parameter list produces misleading error locations.
- **Workaround**: Double-check parameter lists for missing commas, especially in multi-line signatures. Prefer shorter signatures.
- **Obsoleted by**: stage2 parser with better error recovery (M1)
- **Source**: struggle

### P-LIVE-005: `as` type cast syntax not supported
- **Scope**: velac1-compiled code only
- **Discovered**: m3-mir-builder, 2026-03-08
- **Symptom**: `expected newline` parse error on `0 as u64`
- **Root cause**: velac1 does not implement the `as` cast expression.
- **Workaround**: Use typed variable declarations: `var x: u64 = 0` instead of `var x = 0 as u64`. Vela supports `as` casts per DEC-009 — velac1 simply doesn't parse them.
- **Obsoleted by**: stage2 parser (M1)
- **Source**: struggle (prior session, confirmed this session)

### P-LIVE-006: `List.clone()` does not exist in velac1 runtime
- **Scope**: velac1-compiled code only
- **Discovered**: m2-escape, 2026-03-08
- **Symptom**: `Undefined symbols: _List.clone` linker error
- **Root cause**: velac1's List runtime (`stdlib0/collections/list.ll`) has no `clone` method. Available: `new`, `with_capacity`, `push`, `get`, `__index`, `len`, `pop`, `is_empty`, `clear`, `last`, `first`, `contains`, `reverse`.
- **Workaround**: Write a manual copy helper: `fn copy_u64_list(src: &List<u64>, len: u64) List<u64> { ... push each element ... }`. Stage2's stdlib (M9) will implement `.clone()` as a proper trait method.
- **Obsoleted by**: stage2 stdlib `Clone` trait (M9)
- **Source**: struggle (2 build cycles)

### P-LIVE-007: Raw strings `r"{"` inside string interpolation cause parse failure
- **Scope**: velac1-compiled code only
- **Discovered**: m4-ffi-core, 2026-03-09
- **Symptom**: `expected newline` / `expected expression` parse error on `"{r"{"} text {r"}"}"` 
- **Root cause**: velac1's lexer doesn't handle raw string literals inside interpolation braces. The inner `"` from `r"{"` is interpreted as closing the outer string.
- **Workaround**: Store raw strings in variables first, then interpolate: `const lb = r"{"` / `const rb = r"}"` / `return "{lb} text {rb}"`. See `src/codegen/codegen.vl` lines 29-31 for the established pattern.
- **Obsoleted by**: stage2 lexer with proper nested delimiter tracking (M1)
- **Source**: struggle (5+ build cycles)

### P-LIVE-008: Em dash `—` (U+2014) in comments causes parse failure
- **Scope**: velac1-compiled code only
- **Discovered**: m4-ffi-core, 2026-03-09
- **Symptom**: `expected newline` or garbled parse errors in lines following an em dash in a comment
- **Root cause**: velac1's lexer doesn't handle multi-byte UTF-8 characters in comments. The 3-byte em dash sequence (0xE2 0x80 0x94) confuses the byte-at-a-time comment scanner.
- **Workaround**: Use ASCII only in comments. Replace `—` with `--`, `–` with `-`, and avoid any non-ASCII characters. Stage2's lexer handles UTF-8 correctly.
- **Obsoleted by**: stage2 lexer with UTF-8 support (M1)
- **Source**: struggle (2 build cycles)

### P-LIVE-009: `@` in interpolated strings emits stray LLVM IR declarations
- **Scope**: velac1-compiled code only
- **Discovered**: m6-trust-tiers, 2026-03-10
- **Symptom**: `llc` error like `declare requires @trust(ffi)` — velac1 emits text after `@` as an IR-level declaration
- **Root cause**: velac1's string codegen misinterprets `@` inside interpolated string literals. When it encounters `@name(args)` inside a string with `{var}` interpolation, it emits the `@name(args)` as a forward declaration instead of encoding it as string data.
- **Workaround**: Remove `@` from interpolated strings. Use plain text like `trust(ffi)` instead of `@trust(ffi)`. Non-interpolated strings (no `{var}`) are unaffected.
- **Obsoleted by**: stage2 lexer/codegen with proper string handling (M1)
- **Source**: struggle (1 build cycle)

### P-LIVE-010: `linkonce_odr` causes silent symbol collisions across modules
- **Scope**: velac1-compiled code only (stage2 multi-file builds)
- **Discovered**: m8-audit, 2026-03-10
- **Symptom**: Function returns wrong results (e.g., `compare_versions` always returns 0)
- **Root cause**: The build converts duplicate `define` functions to `linkonce_odr`. When two modules define a function with the same name but different semantics (e.g., `compare_versions(a: string, b: string)` vs `compare_versions(a: &SemVer, b: &SemVer)`), velac1 compiles both to `i64 @compare_versions(i64, i64)` — identical IR signatures. The linker picks one arbitrarily and discards the other.
- **Workaround**: Use module-prefixed names for all public functions: `audit_format_json` not `format_report_json`, `sc_status_name` not `status_name`. Before adding new source files, scan all existing `pub fn` names for collisions.
- **Obsoleted by**: stage2 proper module system with namespaced symbols (M8)
- **Source**: struggle (3 debug cycles)

### P-LIVE-011: Module-level `const` with large i64 values compiles to 0
- **Scope**: velac1-compiled code only
- **Discovered**: m9-hash, 2026-03-10
- **RESOLVED**: S2.3 fix-const — `codegen_module_const` now registers values in symbol table via `define_sym(name, init, false)`
- **Symptom**: Module-level `const MY_VAL: i64 = 1099511628211` compiles to `store i64 0` in IR. Hash functions produce identical output for all inputs.
- **Root cause**: `codegen_module_const` created LLVM globals with correct values but never called `ctx.define_sym()` — so `codegen_ident` → `lookup_sym` returned 0.
- **Source**: struggle (2 debug cycles)

### P-LIVE-012: `for x in ref` and `for x in ref.field` produce zero iterations
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **RESOLVED**: S2.3 fix-for-iter — implemented `codegen_for_iter()` that desugars to index loop (0..len with byte_at/List.__index)
- **Symptom**: `for decl in decls` where `decls: &List<Decl>` iterates zero times. Codegen produces no output.
- **Root cause**: for-in codegen was a stub that returned 0 (no iteration). Now properly evaluates collection, gets length, loops with indexing.
- **Source**: struggle (6+ debug cycles)

### P-LIVE-013: Struct field reads lose type info; `.len()` calls strlen — **PARTIALLY RESOLVED (W1.5 + LPS fix)**
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **Symptom**: `list.len()` returns garbage when `list` was read from a struct field.
- **Root cause**: Field access result had no type tracking. `detect_expr_type` and chained call handler didn't look up struct field types from registry.
- **Partial fix (W1.5)**: `infer_field_expr_type()` recursively resolves field types. `detect_expr_type` and chained call handler use it before heuristic fallbacks. `expr_is_string` early-returns for known non-string types. Works for some patterns but **not all** — see LPS regression below.
- **LPS regression (2026-04-07)**: After switching from C-strings to length-prefix strings (LPS), the W1.5 fix proved insufficient for bridge/ code. With C-strings, `len()` called `strlen()` on List pointers → returned small garbage (4–8) → loops usually found elements. With LPS, `len()` reads `*(i64*)(ptr-8)` → gets heap metadata (32–48 on Linux glibc) → massive out-of-bounds access → SIGSEGV in `strcmp(0x1, ...)`. macOS worked by luck (different malloc metadata layout).
- **LPS workaround (2026-04-07)**: Changed all `.len()` → `List.len(x)` in bridge/codegen/codegen.vl (10 sites), bridge/codegen/expr.vl (1 site), bridge/main.vl (1 site). (2026-08-11, TD-OPT-05h: two of the `codegen.vl` sites moved to the new `bridge/codegen/codegen_passes.vl` — one with `codegen_decls`, one deleted with the dead `codegen_file`. The rule is unchanged and applies to the new file: `List.len(x)`, never `x.len()`.) This is a **call-site workaround**, not a root cause fix.
- **Remaining risk**: Any NEW `.len()` call on a List field in bridge/ code will silently call string `len()` and crash on Linux. See P-LIVE-045 for the `guess_receiver_type` ambiguity in src/ code.
- **True fix**: Requires velac2 self-hosting with proper type resolution, or fixing velac1's `infer_field_expr_type` to cover all patterns.
- **Test**: t406_struct_field_type (8 assertions incl. chained c.items.len(), c.name.len())
- **Source**: struggle (10+ debug cycles original, 5+ debug cycles LPS regression)

### P-LIVE-014: Cannot construct C arrays for LLVM API calls
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **Symptom**: `LLVMFunctionType` and `LLVMBuildCall2` crash with null pointer when count > 0 but args is 0.
- **Root cause**: velac1 passes all values as i64. LLVM C API functions expect `LLVMTypeRef*` and `LLVMValueRef*` arrays. velac1 cannot construct these arrays from Vela code.
- **Workaround**: Use LLVM IR shims (`runtime/llvm_shims.ll`) that accept i64 values or List pointers and construct the required arrays internally. `vela_make_fn_type_i64(ret, elem, count, vararg)` for function types, `vela_build_call(builder, fn_ty, callee, args_list, name)` for calls (pass List<u64> as args_list).
- **Obsoleted by**: stage2 proper LLVM bindings with typed pointers (M4)
- **Source**: struggle (3 build cycles)

### P-LIVE-015: `string[i]` calls `List.__index` — use `.byte_at(i)` instead

- **Status**: ✅ **RESOLVED** by W1.4 (commit c265a2f). No code change needed — W1.2's `detect_expr_type` fix propagates string type correctly, so `codegen_index` dispatches to `byte_at`.
- **Symptom**: Segfault in `List.__index` at address like `0x676e69727473` (ASCII string content). Crashes velac2 on every file if any code path uses `str[i]`.
- **Root cause**: velac1 compiles `string[i]` as `List.__index(string_ptr, i)`, which treats the string pointer as a `List` struct `{data: *i64, len: i64}`. It reads the first 8 bytes of string content as a data pointer and dereferences it.
- **Workaround**: Always use `my_string.byte_at(i)` for character access. Never use `my_string[i]`.
- **Obsoleted by**: stage2 with proper string indexing
- **Source**: bisected during M10 self-compile (lexer.vl change: `tok.lexeme[0]` → `tok.lexeme.byte_at(0)`)

### P-LIVE-016: Cross-module 5+ arg method calls silently drop arguments
- **Scope**: velac1-compiled code only
- **Discovered**: m11-velac2-self, 2026-03-11
- **Symptom**: A 5-argument cross-module method call like `ctx.register_enum_tag(a, b, c, d, e)` generates IR with only 4 arguments. The 5th argument is silently dropped. Same-file 5-arg method calls work fine.
- **Root cause**: velac1's cross-module call codegen has a fence-post error or hard-coded limit when emitting `call i64 @Type.method(i64, i64, i64, i64, i64)` from a different .vl file. The declaration is emitted with 5 params but the call site only passes 4.
- **Workaround**: Restructure APIs to use max 4 arguments for any cross-module method call. Split into two calls, merge parameters, or use a wrapper that takes fewer args. Example: `register_enum_payload(ctx, type, variant, payload)` instead of `register_enum_tag(ctx, type, variant, tag, payload)`.
- **Obsoleted by**: stage2 proper cross-module call codegen (M4)
- **Source**: struggle (2 debug cycles, confirmed via IR diff)

### P-LIVE-017: Enum registry sentinel — never use 0 as a "dummy" tag value
- **Scope**: velac1-compiled code only (self-hosting context)
- **Discovered**: m11-velac2-self, 2026-03-11
- **Symptom**: All match arms compare `icmp eq i64 %tag, 0` — only the first variant ever matches. Functions with `return` crash because `codegen_stmt` always takes the first arm (VarDecl) regardless of actual statement type.
- **Root cause**: When pre-registering cross-module enum payload types, tag=0 was used as a "don't care" value. But 0 is a valid tag (the first variant). `lookup_enum_tag("Stmt", "Return")` returned 0 instead of "not found", so the code used `LLVMConstInt(i64, 0)` instead of calling the constructor function at runtime.
- **Workaround**: Always use `0 - 1` (max u64) as the sentinel for "tag not known". The match codegen checks `arm_tag_val == (0 - 1)` to decide whether to emit a runtime constructor call or a constant comparison. Any registry entry with tag = 0-1 will correctly trigger the runtime path.
- **Obsoleted by**: stage2 proper enum type system with compile-time tag resolution (M2)
- **Source**: struggle (root cause of velac2_self crash — 8+ debug cycles across two sessions)

### P-LIVE-018: Debugging self-hosted compiler — compare IR, not behavior
- **Scope**: self-hosting debugging methodology
- **Discovered**: m11-velac2-self, 2026-03-11
- **Symptom**: velac2_self crashes on inputs that velac2 handles fine. No useful error message.
- **Root cause**: N/A (methodology entry)
- **Workaround**: The most effective debugging technique for self-hosting issues:
  1. **Minimize the input** — strip the test file to the smallest crashing case (e.g., `fn f() i64 { return 42 }`)
  2. **Compare generated IR** — have both velac2 and velac2_self compile the SAME source, diff the IR output
  3. **Look for constant patterns** — if all match arms use `icmp eq i64 %tag, 0`, the match dispatch is broken
  4. **Check enum constructor calls** — correct IR has `call i64 @Stmt.Return()`, broken IR has `i64 0`
  5. **Fixed-point test** — if velac2 and velac2_self produce identical IR for all source files, self-hosting is correct
  6. **IR grep** — `grep "icmp eq i64 %tag" output.ll | sort -u` quickly reveals if all tag comparisons are identical
- **Obsoleted by**: N/A (always useful)
- **Source**: methodology developed during M11 (10+ debug cycles)

### P-LIVE-019: Cross-module enum payload type heuristic is unreliable
- **Scope**: velac1-compiled code only (stage2 codegen)
- **Discovered**: m11-velac2-self, 2026-03-11
- **Symptom**: 34 undefined symbols after linking velac2_self — all wrong struct getter names like `RefType.__field_get_inner` (should be `RefTypeInfo.__field_get_inner`), `ArrayLiteralExpr.__field_get_elements` (should be `ArrayLitExpr.__field_get_elements`).
- **Root cause**: Cross-module match arm codegen tried to guess payload struct names by concatenating `variant_name + enum_type_name` (e.g., "Ref" + "Type" = "RefType"). This heuristic fails for: (a) names with suffixes (RefTypeInfo), (b) abbreviated names (ArrayLitExpr), (c) non-type enums (Option.Some → "SomeOption" — meaningless).
- **Workaround**: Use a manifest approach: scan all .vl files for enum declarations, generate a registry file mapping every `EnumType.Variant → PayloadType`. Call `register_all_enum_types()` at startup. See `gen_enum_types.py` and `enum_registry.vl`.
- **Obsoleted by**: stage2 proper type system with enum variant metadata (M2)
- **Source**: struggle (5+ debug cycles, led to the manifest/registry approach)

### P-LIVE-020: Cross-module constants evaluate to 0 — **RESOLVED (W2.5)**
- **Scope**: velac1-compiled code only
- **Discovered**: s212-checker-activation, 2026-03-19
- **Symptom**: `use types { TYPE_I64 }` — TYPE_I64 evaluates to 0 at runtime.
- **Root cause**: codegen_use_decl skipped non-std imports. No external global declaration emitted.
- **Fix**: W2.5 — codegen_use_decl now emits LLVMAddGlobal with external linkage for SCREAMING_SNAKE_CASE imports. Linker resolves from defining module. Note: TYPE_* constants (enum payloads, not i64 literals) still need factory function workaround.
- **Test**: t405_cross_module_const (10 assertions)
- **Source**: type checker activation (bus error on first --check run)

### P-LIVE-021: List.len(&list) passes wrong pointer (value vs reference)
- **Scope**: velac1-compiled code only
- **Discovered**: s212-checker-activation, 2026-03-19
- **Symptom**: `List.len(&list_var)` crashes or returns garbage. `for x in list` also crashes.
- **Root cause**: `List.len(&local_var)` passes pointer-to-alloca; List.len interprets this as the List data pointer. Similarly `List.get(&list, i)` and `for x in list` (which internally uses reference-based access).
- **Workaround**: Always use value-based access: `List.len(list)` (no &), `list[i]` (direct indexing), manual indexed while-loops instead of for-in.
- **Correct pattern**: `const count = List.len(list); var i: i64 = 0; for i < count { const item = list[i]; ...; i = i + 1 }`
- **Obsoleted by**: stage2 proper reference semantics (S2.27)
- **Source**: checker param registration crash

### P-LIVE-022: Custom struct fields corrupted from Map retrieval — VALIDATED
- **Scope**: velac1-compiled code only
- **Status**: VALIDATED — typed ABI struct codegen correct (t412, t415 cross-module)
- **Discovered**: s212-checker-activation, 2026-03-19
- **Symptom**: `Map<string, Symbol>.get()` returns corrupted field data. `sym.name` returns garbled bytes, `sym.typ` returns unrecognizable Type.
- **Root cause**: Multi-field struct values stored in Maps lose their field layout when retrieved cross-module. Simple values (i64, Type enum) work correctly.
- **Workaround**: Only store simple values in Maps. For the checker: bypass Scope (Map<string, Symbol>) entirely, store variable types in `self.types` (Map<string, Type>) which works correctly.
- **Validated by**: t415_struct_cross_module (cross-module struct field access via .ll provider), t412 (multi-field struct field access)
- **Source**: checker symbol lookup returning garbled data

### P-LIVE-023: types_equal crashes on compound types (field list iteration)
- **Scope**: velac1-compiled code only
- **Discovered**: s212-checker-activation, 2026-03-19
- **Symptom**: `compatible(&t1, &t2)` crashes when either type is Struct, Enum, or any type with List fields (type_params, fields, variants).
- **Root cause**: `types_equal` for Struct calls `field_list_equal(&sa.fields, &sb.fields)` which passes references to List fields extracted from match payloads — triggers P-LIVE-021 (value vs reference bug).
- **Workaround**: Use name-based comparison via `type_name()` instead of `compatible()` or `types_equal()`. E.g., `type_name(&t1) != type_name(&t2)` for type mismatch detection.
- **Obsoleted by**: stage2 proper type comparison (S2.27)
- **Source**: checker return type validation crash on struct types

### P-LIVE-024: Pos.format() method call on match-extracted struct crashes
- **Scope**: velac1-compiled code only
- **Discovered**: s212-checker-activation, 2026-03-19
- **Symptom**: Calling `pos.format()` where `pos` is a Pos struct passed as parameter or extracted from a match crashes with segfault.
- **Root cause**: Method calls on structs that were extracted from cross-module match payloads or passed through complex paths may have corrupted self pointers due to the i64 ABI.
- **Workaround**: Avoid method calls on cross-module structs in error reporting. Use simple string messages without source locations for now.
- **Obsoleted by**: stage2 proper method dispatch (S2.27)
- **Source**: checker error formatting crash

### P-LIVE-025: TraitDecl multi-field access after Decl.Trait match crashes — VALIDATED
- **Scope**: velac1-compiled code only
- **Status**: VALIDATED — typed ABI struct codegen correct (t413 mixed-type multi-field access)
- **Discovered**: s213-generics-traits, 2026-03-19
- **Symptom**: Accessing `TraitDecl.__field_get_methods(d)` or any field beyond `name` on a TraitDecl extracted from `Decl.Trait(d)` match crashes in `__map_hash_str` with garbage pointer.
- **Root cause**: TraitDecl has 6 fields including nested Lists (methods, type_params, where_clauses). When extracted from a Decl enum variant under velac1's i64 ABI, fields beyond the first string (name) are corrupted. The crash depends on function code size — adding more code after the access changes the crash behavior.
- **Workaround**: Only access `TraitDecl.__field_get_name(d)` for trait registration. Skip method introspection entirely. Defer trait conformance checking to velac2-compiled checker.
- **Obsoleted by**: velac2-compiled checker (S2.27)
- **Source**: checker trait registration crash

### P-LIVE-026: Nested generic types in struct fields cause parse error in velac1
- **Scope**: velac1 parser
- **Discovered**: s213-generics-traits, 2026-03-19
- **Symptom**: `Map<string, List<string>>` as a struct field type causes velac1 parse error.
- **Root cause**: velac1's parser cannot handle nested generic type expressions (e.g., `Map<A, List<B>>`). Single-level generics like `Map<string, string>` work fine.
- **Workaround**: Use flat data structures. Instead of `Map<string, List<string>>`, use `Map<string, string>` with encoded values (e.g., pipe-separated) or parallel maps with key conventions.
- **Obsoleted by**: velac2-compiled checker (S2.27)
- **Source**: checker struct field type parse failure

---

## P-LIVE-027: type_name return values crash string concatenation — RESOLVED

- **Severity**: HIGH — prevents including type names in error messages
- **Symptom**: `self.error(pos, "msg: " + vn + " vs " + rn)` crashes in strlen when vn/rn come from `type_name()`. String comparison (`==`, `!=`) works fine.
- **Root cause**: `type_name()` and `digit_str()` are cross-module functions whose return types aren't registered in `fn_ret_types`, so `expr_is_string` didn't detect their return values as strings, causing `+` to compile as `add i64` instead of `__vela_string_concat`.
- **Fix**: Added `type_name` and `digit_str` to hardcoded string-returning function list in `expr_is_string`. Changed `detect_expr_type` Ident callee to conditional return (enables future fallback). Test t407 validates with 14 assertions.
- **Commit**: 171ce45

---

## P-LIVE-028: Large enum types (>8 i64 words) corrupt when passed as function parameters

- **Severity**: ~~CRITICAL~~ **RESOLVED** (2026-03-30, commit 9fb2cdb)
- **Resolution**: Structured MIR analysis passes now use explicit getter pattern (`Type.__field_get_field(obj)`) to avoid cross-module field access failures. All passes (borrow, lifetime, escape, DCE) wired into pipeline. 275/276 tests pass.
- **Original symptom**: Calling `fn foo(t: Type)` across module boundaries crashes; the callee sees corrupted data (only first i64 word arrives).
- **Root cause**: Under velac1's i64 ABI, all function parameters are single `i64` values. Large enum types like `Type` cannot fit in a single parameter slot.
- **Fix applied**: Instead of passing large structs/enums cross-module, use explicit field getter/setter calls. Builder safe-wrapper pattern (`safe_const_int`) remains for MirOp construction.
- **Source**: S2.16 MIR builder — const_int(value, typ) crash, discovered via bisect

## P-LIVE-029: Enum ABI — heap-allocated tagged unions blocked by dual-path resolution

- **Severity**: TECH-DEBT — no runtime bug, but blocks future enum ABI improvements
- **Symptom**: Changing enum constructors to return heap-allocated `{tag, payload}` pointers breaks the parser. All `Parser.check(TokenKind.X)` comparisons fail because same-module and cross-module paths return different representations.
- **Root cause**: The codegen resolves enum variants through TWO inconsistent paths:
  1. **Same-module** (`codegen_field`, `codegen_call` with local enum): uses `ctx.lookup_enum_tag()` → returns **integer tag** directly via `LLVMConstInt`.
  2. **Cross-module** (`resolve_cross_module_enum`): calls **constructor function** `@EnumName.Variant()` → returns whatever the constructor returns.
  With current ABI (constructors return integer tags), both paths agree. If constructors are changed to return pointers, cross-module gets a pointer while same-module still inlines the integer tag → `icmp eq` fails.
- **Additional finding**: Making no-payload constructors heap-allocate (`LLVMBuildMalloc` per call) causes 12GB+ memory consumption in seconds during lexing (millions of TokenKind allocations). Global constant approach (`linkonce_odr constant {i64, i64}`) was attempted but fails for the same dual-path reason.
- **Affected**: Any attempt to change enum representation from integer tags to pointers.
- **Not affected**: Current bit-packed ABI `(payload << 8) | tag` works correctly for all 171/172 tests.
- **Fix path**: Before changing enum representation, unify both paths to ALWAYS call the constructor function (remove the `lookup_enum_tag` shortcut in `codegen_field` and `codegen_call`). Then constructors can return any representation consistently. This is a prerequisite for heap-allocated enums (S2.27).
- **Workaround**: Keep current bit-packing ABI. P-LIVE-028 workaround (inline construction for large enums) remains effective.
- **Source**: S2.17 enum ABI investigation — global constant approach broke velac2 parser, bisected to seed/codegen/decl.vl changes

## P-LIVE-030: String `+` operator compiles to `add i64` in some files

- **Severity**: HIGH — silent data corruption, produces garbage values
- **Symptom**: `a + b` where both are strings generates `add i64 %a, %b` (pointer addition) instead of `call @__vela_string_concat`. Output is a garbage integer, not a valid string pointer.
- **Root cause**: velac2 type inference doesn't recognize operands as strings in certain files/functions. Checker modules (arena.vl, bounds.vl) correctly generate `__vela_string_concat`, but tools/fmt files do not. Cause unknown — possibly related to module compilation order or type context propagation.
- **Affected**: String concatenation via `+` in tools/fmt/formatter.vl, tools/fmt/style.vl.
- **Not affected**: Checker modules, codegen modules where `+` on strings works correctly.
- **Workaround**: Declare `fn __vela_string_concat(a: string, b: string) string` and create `scat(a, b)` wrapper. Replace ALL `+` on strings with `scat()` calls.
- **Pattern**: `fn scat(a: string, b: string) string { return __vela_string_concat(a, b) }`
- **Source**: S2.18 vela fmt — `output + "\n"` compiled to `add i64` instead of concat

## P-LIVE-031: velac2 doesn't process escape sequences in string literals

- **Severity**: HIGH — `"\n"` produces literal backslash-n, not newline byte
- **Symptom**: `"\n"` compiles to `c"\\n\00"` (3 bytes: `\`, `n`, null) instead of `c"\0A\00"` (2 bytes: newline, null). All escape sequences (`\n`, `\t`, `\\`, etc.) are broken.
- **Root cause**: velac2 codegen emits string literals verbatim without processing escape characters. The lexer/parser may parse them correctly, but codegen doesn't translate escape codes to actual bytes.
- **Affected**: ALL string literals containing escape sequences across entire codebase.
- **Workaround**: Create LLVM IR helper file (`runtime/fmt_helpers.ll`) with pre-built byte constants and accessor functions. E.g., `fmt_newline_str()` returns pointer to `c"\0A\00"`.
- **Source**: S2.18 vela fmt — formatted output had literal `\n` instead of real newlines

## P-LIVE-032: `.len()` on strings resolves to `List.len` in nested if blocks

- **Status**: ✅ **RESOLVED** by W1.2 (commit 501ecc8)
- **Fix**: Enhanced `detect_expr_type()` in stmt.vl to track string types through StringLit, Ident, and Binary expressions. Fixed early return bug in `lookup_fn_ret_type`. Added `is_string_method()` for fallback detection.
- **Severity**: MEDIUM — returns garbage value instead of string length
- **Symptom**: `content.len() > 0` returns unexpected values, causing indentation logic to be skipped. IR shows `call i64 @List.len(i64 %content)` instead of `call i64 @len(i64 %content)` (which maps to strlen).
- **Root cause**: velac2 method resolution for `.len()` defaults to `List.len` instead of string `len` (strlen) in certain contexts, particularly inside nested `if` blocks. Top-level `.len()` calls resolve correctly.
- **Affected**: String `.len()` calls inside nested control flow in the same function.
- **Workaround**: Use `content != ""` instead of `content.len() > 0` for non-empty checks. Use `__libc_strlen(s)` for explicit string length.
- **Source**: S2.18 vela fmt — struct fields not indented because `content.len()` returned 0 via List.len

## P-LIVE-033: velac2 doesn't parse hex literals (0x...)

- **Severity**: MEDIUM — `0x601` is parsed as decimal `601`, not hex 1537
- **Symptom**: `__libc_open(path, 0x601, 0x1A4)` passes decimal 601 (= 0x259) as flags instead of hex 0x601 (= 1537). This caused O_TRUNC to be missing and O_APPEND to be present, so files were appended to instead of truncated.
- **Root cause**: velac2 integer literal parser doesn't handle `0x` prefix. The `0x` is silently dropped or causes incorrect parsing, resulting in the decimal value.
- **Affected**: ALL hex literals in source code. Any use of `0x...` produces wrong values.
- **Workaround**: Use decimal equivalents. E.g., `1537` instead of `0x601`, `420` instead of `0x1A4`.
- **Source**: S2.18 vela fmt — write_file didn't truncate because O_TRUNC flag was missing

## P-LIVE-034: open() mode_t parameter corrupted under i64 ABI

- **Severity**: MEDIUM — File creation with O_CREAT uses wrong permissions (e.g., 0040 instead of 0644)
- **Symptom**: `__libc_open(path, 1537, 420)` creates files with `----r-----` (octal 0040) instead of `-rw-r--r--` (octal 0644). Mode value 420 is passed as i64 but kernel expects i32 mode_t (16-bit on macOS).
- **Root cause**: velac2 i64 ABI passes all arguments as 64-bit. The variadic `open()` syscall's third argument (mode_t) is only used for O_CREAT and must be i32. The i64 value may be misinterpreted by the kernel's variadic argument handling.
- **Affected**: Any file creation via `open()` with O_CREAT flag. `open()` on existing files with O_TRUNC works fine because mode is ignored.
- **Workaround**: Use LLVM IR helper with explicit `i32` parameter types: `call i32 (ptr, i32, ...) @open(ptr %p, i32 1537, i32 420)`. See `mod_create_file()` in `fmt_helpers.ll`.
- **Source**: S2.19 vela mod — mod init created files with wrong permissions

## P-LIVE-035: String literal memory is read-only — writes silently fail

- **Severity**: HIGH — Silent data corruption; no crash, just wrong values
- **Symptom**: `int_to_str` used `var buf = "00000000000000000000"` as a mutable buffer, wrote digits via `*(buf + pos) = 48 + digit`. All writes were silently ignored (no segfault). Function always returned "0".
- **Root cause**: String literals are placed in read-only `.rodata` section. velac2's `*(ptr + offset) = value` compiles to store instructions, but the OS silently ignores writes to read-only pages (no SIGSEGV on macOS for this pattern).
- **Workaround**: Use `__vela_page_alloc()` for mutable buffers, or use string concatenation pattern: `digit_char()` lookup + `eng_scat()`.
- **Source**: S2.20 vela lint — int_to_str always returned "0"

## P-LIVE-036: `{` in string literals triggers interpolation

- **Status**: ✅ **RESOLVED** by W2.3 (commit c265a2f). No code change needed — W2.1's escape processing already handles `\{` and `\}` in both `string_has_interpolation()` and `process_escape_sequences()`.
- **Severity**: MEDIUM — `"{"` produces empty/wrong string
- **Symptom**: `var out = "{"` is parsed by velac2 as interpolation start `"{...}"`, consuming following code as the interpolation expression. Results in empty string or parse error.
- **Root cause**: velac2 string interpolation parser activates on any `{` in a non-raw string literal. There is no way to escape `{` within interpolated strings.
- **Workaround**: Use LLVM IR helper: `fn fmt_lbrace_str() string` returns `"{"`, `fn fmt_rbrace_str() string` returns `"}"`. Defined in `fmt_helpers.ll`.
- **Source**: S2.20 vela lint — JSON output missing opening brace

## P-LIVE-037: `impl` is a reserved keyword

- **Severity**: LOW — Parse error, easily caught
- **Symptom**: `const impl = rule_implemented(id)` causes parse error. `impl` is reserved for trait implementations.
- **Workaround**: Use alternative names: `is_impl`, `is_implemented`, `has_impl`.
- **Source**: S2.20 vela lint — rules.vl variable naming

## P-LIVE-038: `.len()` on slice result calls `List.len` instead of `strlen`

- **Status**: ✅ **RESOLVED** by W1.3 (commit 501ecc8)
- **Fix**: Enhanced `expr_is_string()` in expr.vl with known string methods. Added pre-check in chained call dispatch to use bare string method names before `guess_receiver_type` heuristic.
- **Severity**: HIGH — Silent wrong result (returns garbage or 0 instead of string length)
- **Symptom**: `url.slice(a, b).len()` compiles to `call i64 @List.len(...)` instead of `call i64 @len(...)`. The compiler loses type info for return values of method calls.
- **Workaround**: Don't call `.len()` on the result of `.slice()` or other method calls. Either: (1) inline the computation, (2) assign to a variable first and use `len(variable)`, or (3) parse the data inline without `.len()`.
- **Source**: S2.23 net.vl — `net_url_port` returned default port because `port_str.len()` was 0

## P-LIVE-039: Adding fields to large cross-module structs causes ABI corruption — VALIDATED

- **Severity**: CRITICAL — Bus error / segfault in unrelated code
- **Status**: VALIDATED — typed ABI struct codegen correct for 10-field structs (t414), velac1 limitation remains for self-hosting
- **Symptom**: Adding `use_typed_abi: bool` to `CodegenCtx` struct (already 20+ fields) causes bus error during type checking of `impl Clone for Point` — a completely unrelated operation. The crash is in `strlen` with a garbage address, indicating i64/pointer type confusion.
- **Root cause**: velac1's i64 ABI corrupts field offsets when large cross-module structs gain fields. The field index calculation in `__field_get_*`/`__field_set_*` is fragile — adding a field at the END shifts internal layout in ways that break existing field accesses when the struct crosses module boundaries.
- **Workaround**: Use global LLVM IR variables instead of struct fields. Created `runtime/abi_flags.ll` with `@.abi_use_typed` global and accessor functions `abi_set_typed()`/`abi_is_typed()`. Small local structs (like CliOptions in main.vl) are safe for field additions.
- **Key distinction**: Cross-module structs (CodegenCtx, used in codegen.vl, decl.vl, expr.vl, stmt.vl) = UNSAFE for field addition. Local structs (CliOptions, used only in main.vl) = SAFE.
- **Source**: S2.24 Phase A — attempting to thread `--typed-abi` flag through CodegenCtx

## P-LIVE-040: FnDecl.name on List-extracted values returns ""

- **Severity**: HIGH — Silent empty string instead of function name
- **Symptom**: `m.name` on FnDecl extracted from `imp.methods` List returns "" (empty string). Direct field access on stack-local copies of multi-field structs extracted from List fails under velac1 ABI.
- **Root cause**: Same class as P-LIVE-025 (TraitDecl multi-field access). The i64 ABI loses field data when complex structs are copied out of List storage onto the stack. Only the first field (or accessor functions) work reliably.
- **Workaround**: Use `FnDecl.__field_get_name(m)` accessor function instead of `m.name`.
- **Pattern**: Any `StructType.field` on a value extracted from `List<StructType>` → use `StructType.__field_get_field(value)` instead.
- **Source**: S2.24 Phase A.2 — `pre_register_fn_types` in decl.vl needed impl method names
- **Status (2026-04-22): partial fix landed.** `codegen_for_iter` now infers
  the collection's element type via the new `infer_iter_elem_type` helper
  (mirrors `infer_index_elem_type` for Ident/Field/Call) and registers the
  loop variable with `define_sym_typed`. `for m in ms { m.field }` now uses
  the typed fast-path GEP instead of the fragile field-name string scan in
  codegen_field. Regression: t671_for_iter_typed_field. Existing
  `__field_get_name` workarounds still work and were not removed
  (replacing them is risky for no functional gain — they take the same
  fast path either way once the loop var is typed).
- **Remaining**: requires the collection symbol to have a known element
  type (declared with `: List<T>` annotation, or returned by a fn whose
  ret-type registry has the elem-type). Cross-module fns returning
  `List<T>` may still hit the fallback if the elem-type column was never
  populated for them.

## P-LIVE-041: t379_mir_multi flaky Bus error in CFG analysis — RESOLVED

- **Severity**: ~~MEDIUM~~ RESOLVED
- **Status**: ✅ **RESOLVED** (2026-03-28). Match null guard fix in codegen_match() eliminated the crash. velac2 20/20 stable, velac2_self 20/20 stable.
- **Original symptom**: `velac2 --emit mir` crashes with "Bus error: 10" during CFG analysis phase. Fails ~60% of runs on both clean tree and after code changes.
- **Root cause**: Payload enum match codegen dereferenced null/0 values (no-payload variants stored as i64 0) without a null guard. The null guard fix in expr.vl:2013-2042 resolves this.
- **Source**: S2.24 — observed during Phase A.2 testing. Fixed 2026-03-28 T.5 retest.

### P-LIVE-040: i64 ABI instability with multi-flag CLI parsing — RESOLVED
- **Severity**: ~~HIGH~~ RESOLVED
- **Status**: ✅ **RESOLVED** (2026-03-28). Both velac2 and velac2_self pass `--hir --mir` 20/20 after match null guard fix.
- **Original symptom**: `velac2 --hir --mir` crashes with SIGSEGV at `mir_build_and_cfg+236`. ANY two-flag combination with `--mir` crashed.
- **Root cause**: Same as P-LIVE-041. The match on `Type` enum in MIR builder dereferenced `TYPE_VOID` (constant i64 0) as a heap pointer without null guard.
- **Source**: S2.24 Phase B.2 → deep investigation (2026-03-20). Fixed 2026-03-28 T.5 retest.

## P-LINUX-001: Hardcoded macOS default target triple

- **Severity**: CRITICAL — velac2 uses wrong LLVM target on Linux
- **Symptom**: velac2 running on Linux ARM64 creates LLVM target machine for macOS, applies Mach-O data layout (`e-m:o-`) to all generated IR. Affects struct layout calculations, symbol mangling, and any LLVM analysis during codegen.
- **Root cause**: `main.vl:231-233` returns hardcoded `"arm64-apple-macosx14.0.0"` from `default_target_triple()`.
- **Fix**: COMMITTED (8e96e13) — Replaced with `get_default_triple()` call via `LLVMGetDefaultTargetTriple()`.
- **Source**: T.3 Docker cross-platform verification (2026-03-16)

---

## T.5 Retest Results (post B.5c typed ABI enum fix)

**Date**: 2026-03-16
**Context**: B.5c added typed ABI enum handling to seed — GEP-based tag/payload extraction
replaces shift/or for enums. Seed now uses `abi_set_typed(1)`.

### Resolved (2)
| # | Issue | Notes |
|---|-------|-------|
| P-LIVE-028 | Large enum params corrupt | Enums use heap-allocated {i8, i64} tagged unions. Cross-module passing works. HIR/MIR tests pass. |
| P-LIVE-029 | Heap-allocated enums blocked | Both seed and velac2 use ptr-returning constructors + GEP extraction. Dual-path issue eliminated. |

### Partially Improved (4)
| # | Issue | Notes |
|---|-------|-------|
| P-LIVE-019 | Enum payload heuristic | ✅ **RESOLVED** — W1.7 (eef9799, registry validated by t408) |
| P-LIVE-023 | types_equal crashes | ✅ **RESOLVED** — W3.4: name-only comparison for Struct/Enum/Trait. See P-LIVE-042 for checker workarounds. |
| P-LIVE-024 | Match-extracted method crash | Struct field access validated (t419). Method calls still broken (no current usage). |
| P-LIVE-041 | mir_multi flaky | ~~Failure rate improved from ~60% to ~29%.~~ ✅ **RESOLVED** (T.5 final, 2026-03-28). See below. |

### Still Open (18) → Most Resolved
**Seed struct/function ABI unchanged** — B.5c only fixed enum ABI:
| # | Issue | Status |
|---|-------|--------|
| P-LIVE-013 | Struct field type loss | ⚠️ **PARTIAL** — W1.5 covers some patterns; bridge `.len()` manually fixed for LPS; root cause unfixed |
| P-LIVE-015 | string[i] → List.__index | ✅ **RESOLVED** — W1.4 (commit c265a2f) |
| P-LIVE-016 | 5+ arg drops | ✅ **RESOLVED** — W3.1 (all APIs ≤4 args + typed ABI, t410/t411) |
| P-LIVE-021 | List.len wrong ptr | ✅ **RESOLVED** — W1.8 (eef9799, t409) |
| P-LIVE-022 | Map fields corrupted | ✅ **RESOLVED** — typed ABI codegen correct (t415) |
| P-LIVE-025 | TraitDecl multi-field | ✅ **RESOLVED** — typed ABI codegen correct (t413) |
| P-LIVE-027 | type_name + concat crash | ✅ **RESOLVED** (W1.6, 171ce45) |
| P-LIVE-030 | string + = add i64 | ✅ **RESOLVED** — W1.1 (commit dbbad0d) |
| P-LIVE-032 | .len() → List.len | ✅ **RESOLVED** — W1.2 (commit 501ecc8) |
| P-LIVE-034 | open() mode_t | ✅ **RESOLVED** — mod_create_file() LLVM IR helper uses explicit i32 |
| P-LIVE-038 | slice.len() → List.len | ✅ **RESOLVED** — W1.3 (commit 501ecc8) |
| P-LIVE-039 | Large struct field add | ✅ **RESOLVED** — typed ABI codegen correct (t414) |
| P-LIVE-040 | --hir --mir crash | ✅ **RESOLVED** (T.5 final, 2026-03-28). See below. |
| P-LIVE-045 | guess_receiver_type ambiguity | ⚠️ **OPEN** — `len`→List, `slice`→string; wrong for opposite types |

**Compiler bugs** (not ABI-related, independently fixed):
| # | Issue | Notes |
|---|-------|-------|
| P-LIVE-011 | Module const = 0 | ✅ **RESOLVED** — S2.3 fix-const + W2.4 (t404) |
| P-LIVE-020 | Cross-module const = 0 | ✅ **RESOLVED** W2.5 (external globals) |
| P-LIVE-031 | No escape processing | ✅ **RESOLVED** — W2.1 (commit 2c50454) |
| P-LIVE-033 | No hex literals | ✅ **RESOLVED** — W2.2 (commit dbbad0d) |
| P-LIVE-036 | `{` triggers interp | ✅ **RESOLVED** — W2.3 (commit c265a2f) |

---

## T.5 Final Retest (2026-03-28) — Match Null Guard Fix

**Context**: T.1–T.4 verified typed ABI self-hosting. velac2_self built and reached
fixed point (velac2_self == velac2_v3). However, velac2_self crashed deterministically
on MIR tests involving function calls (t375–t379).

**Root cause found**: velac2's match codegen for payload enums directly dereferences
the subject as a heap pointer (via IntToPtr + GEP) without checking for null/0 values.
No-payload enum variants like `Type.Void` are stored as `constant i64 0` in module globals,
so dereferencing crashes. The bridge/velac1 codegen included a null guard that velac2 lacked.

**Fix**: Added null guard in `codegen_match()` (expr.vl:2013-2042). Before GEP-based tag
extraction, check `icmp eq subject, 0`. If null → use AND-mask approach (tag = val & 0xFF).
If non-null → GEP to read tag byte. Merge via phi node.

### Results (20-run stability tests on velac2_self)

| Pitfall | Before Fix | After Fix | Status |
|---------|-----------|-----------|--------|
| P-LIVE-040 (--hir --mir) | 20/20 crash (velac2_self) | 20/20 pass ✅ | **RESOLVED** |
| P-LIVE-041 (mir_multi) | 20/20 crash (velac2_self) | 20/20 pass ✅ | **RESOLVED** |
| P-LIVE-044 (chained field) | crash (velac2_self) | pass ✅ | **RESOLVED** |

### Full verification
- 247/247 bootstrap tests pass (macOS native)
- velac2_self builds successfully
- Triple build: velac2_self == velac2_v3 (fixed point)
- All 7 MIR tests pass on velac2_self (t374–t380)

### Remaining open (non-ABI)
| # | Issue | Status |
|---|-------|--------|
| P-LIVE-042 | Checker type_name workarounds | LOW — functional, blocks deeper type validation |
| P-LIVE-043 | Unwired checker functions | MEDIUM — blocks DEC-033, DEC-030 |

---

## P-LIVE-042: Checker uses type_name workarounds instead of types_equal

- **Severity**: MEDIUM — functional correctness maintained, but blocks deeper type validation
- **Symptom**: 9 locations in `checker/expr.vl` use `type_name()` string comparison instead of `types_equal()` / `compatible()`. These workarounds were added because `types_equal` crashed on struct types from match-extracted payloads (P-LIVE-023).
- **Root cause**: P-LIVE-023 (now fixed by W3.4 name-only comparison). The workarounds were not removed after the fix because wiring up `types_equal` requires broader checker integration testing.
- **Affected locations** (all in `checker/expr.vl`):
  1. Lines 76-78: Return statement type checking
  2. Lines 138-140: VarDecl type annotation vs initializer
  3. Lines 170-171: ConstDecl type annotation vs initializer
  4. Lines 296, 300: Logical AND operand validation
  5. Lines 307, 311: Logical OR operand validation
  6. Lines 328-329: Binary operator operand type mismatch
- **Impact**: String-based comparison works but is fragile — cannot distinguish generic instantiations (e.g., `List<i64>` vs `List<string>` if `type_name` returns same string). Prevents deeper type checking improvements.
- **Fix**: Replace `type_name()` workarounds with `types_equal()` or `compatible()` calls. Now safe after W3.4. Requires incremental testing of each call site.
- **Priority**: LOW — current behavior is correct for all existing code. Becomes important when generics or advanced type checking is added.
- **Source**: GPT-5.4 code review of W3.4 (identified during dual-model review process).

## P-LIVE-043: Unwired checker functions (narrowing, secret, compatible) — RESOLVED

- **Severity**: ~~MEDIUM~~ RESOLVED
- **Status**: ✅ All three subsystems are now wired into the main checker:
  1. `check_narrowing_conversion()` — wired at 3 sites: Return (expr.vl:81), VarDecl (expr.vl:129), ConstDecl (expr.vl:154)
  2. `check_secret_method_call()` — wired at 2 sites: direct method (expr.vl:374), trait method (expr.vl:383)
  3. `compatible()` — wired at 7 sites (9dca3c0): Return, VarDecl, ConstDecl, For-cond, Binary-mismatch, Not-operand, If-cond. Replaced manual triple/double-nested `types_equal` + `mk_void()` patterns.
- **Resolution date**: 2026-04-10 (compatible wiring). Narrowing and secret were wired in earlier M1 work.
- **Source**: GPT-5.4 code review of W3.4 + explore agent analysis of checker architecture.

---

## P-LINUX-002: Nested enum shift/or encoding corrupts pointers on Linux ARM64

- **Severity**: ~~CRITICAL~~ RESOLVED
- **Status**: FIXED — typed ABI default (00d1105) uses GEP-based enum extraction, bypassing shift/or encoding entirely. Verified 153/153 MIR on Linux ARM64 Docker (2026-03-22).
- **Original symptom**: velac2 crashes in `NamedTypeExpr.__field_get_name` during codegen (`pre_register_fn_types → build_and_register_typed_fn_type → ret_ty_name`). GDB shows x0 = `0xFFFF_AAAA_...` (sign-extended pointer, kernel address space).
- **Root cause**: The i64 ABI encodes enum payloads via shift/or: `(value << 8) | tag`. Extraction uses `ashr i64 %v, 8` (arithmetic right shift). For NESTED enums, the double-shift sets bit 63 when the pointer has bit 47+ set. On Linux ARM64 with ASLR, `ashr` sign-extends, producing invalid kernel addresses. On macOS, pointers never have bit 47 set, so `ashr` is a no-op for the sign extension.
- **Fix applied**: Typed ABI (default since 00d1105) uses GEP-based struct extraction for enum payloads, completely avoiding the shift/or encoding path.
- **Non-typed path still broken**: The `ashr` fallback in seed/codegen/expr.vl:1486 and src/codegen/expr.vl:2185,2340,2401 remains. If typed ABI is ever disabled, this bug would resurface.
- **Source**: B.5a GDB investigation (2026-03-16). Resolution verified 2026-03-22.

## P-LINUX-003: Wrong data layout (derived from P-LINUX-001)

- **Severity**: HIGH — Fixed by P-LINUX-001 fix
- **Fix**: COMMITTED (8e96e13) — data layout derived from target triple, fixed when triple fixed.
- **Source**: T.3 Docker cross-platform verification (2026-03-16)

## P-LIVE-044: Chained struct field access crash (typed ABI gap) — RESOLVED

- **Severity**: ~~CRITICAL~~ RESOLVED
- **Status**: ✅ **RESOLVED** (2026-03-28). Match null guard fix in codegen_match() prevents the crash path. velac2_self handles chained field access correctly (tested with `o.inner.val` pattern).
- **Original symptom**: Crashes when accessing fields on struct values returned from expressions (not direct identifiers). Examples: `o.inner.val`, `make_foo().x`, `c.items.len()`, module-level `_body.params.push(x)`.
- **Root cause**: In `codegen_field()` general fallback path (expr.vl:1676-1695), the i64 value from `codegen_expr()` is passed directly to a typed-ABI getter expecting `ptr` — no `LLVMBuildIntToPtr` conversion. The direct-identifier path (expr.vl:1650-1658) correctly does inttoptr, but the fallback for non-identifier expressions does not.
- **Resolution**: The match null guard fix (expr.vl:2013-2042) prevents the downstream crash that manifested as P-LIVE-044 symptoms. The underlying inttoptr gap may still exist but doesn't trigger crashes with the null guard in place.
- **Source**: T.8 investigation (2026-03-19). Resolved 2026-03-28 T.5 final retest.

## P-LIVE-045: `guess_receiver_type` len/slice ambiguity (string vs List)

- **Severity**: MEDIUM — latent correctness bug, no crash yet
- **Scope**: src/ code compiled by velac2_seed (bridge codegen)
- **Discovered**: 2026-04-07, during P-LIVE-013 LPS regression analysis
- **Symptom**: None observed yet. The bug is that `guess_receiver_type("len", 0)` returns `"List"` (line 918 of expr.vl), so ALL `.len()` calls — including on strings — get resolved to `List.len()` instead of bare `len()`.
- **Root cause**: velac2_seed's bridge codegen cannot determine the receiver type for chained method calls (e.g., `obj.field.len()`). It uses a heuristic table (`guess_receiver_type`) that maps method names to likely types. For `len` and `slice`, both List and string are valid receivers, but only one can win.
- **Current heuristic**: `len` → `List`, `slice` → `string`. This means:
  - `list.len()` → `List.len(list)` ✅ correct
  - `str.len()` → `List.len(str)` ❌ wrong (should be bare `len(str)`)
  - `str.slice(a,b)` → `slice(str,a,b)` ✅ correct
  - `list.slice(a,b)` → `slice(list,a,b)` ❌ wrong (should be `List.slice(list,a,b)`)
- **Why no crash yet**: In practice, string `.len()` in src/ code is called on local variables (not struct fields), so it goes through the direct `Ident` path in codegen_call, not the chained `Field.Field` path that hits `guess_receiver_type`. Also, `List.len()` and string `len()` both return an integer, so even if the wrong one is called, it may return a plausible value (List.len reads field at offset 8; string len reads ptr-8 for LPS).
- **Workaround**: Use explicit `List.len(x)` for Lists and bare `len(s)` for strings when writing src/ code that goes through velac2_seed codegen.
- **True fix**: velac2 self-hosted with proper type resolution, or add type-tracking to velac2_seed's bridge codegen (sym_type propagation through chained expressions).
- **Source**: P-LIVE-013 LPS regression analysis (2026-04-07).

---

## P-LIVE-046: List<T>.new().len() returns non-zero on Linux ARM64 — RESOLVED

- **Severity**: ~~CRITICAL~~ RESOLVED
- **Status**: FIXED (83d74de) — has_annotations bool flag bypasses buggy List.len() check.
- **Original symptom**: velac2_seed (compiled by velac0) emits false "annotations are not supported on this declaration" errors for every enum, struct, trait, use, const, var declaration on Linux ARM64. Docker builds fail 0/194.
- **Root cause**: List<string>.new() under velac0-compiled binary on Linux ARM64 returns a list whose .len() reads as non-zero. The warn_unsupported_annotations() function checks self.pending_annotations.len() > 0 and falsely triggers.
- **Fix**: Track @-token parsing with a local has_annotations bool variable in parse_decl(). Only call warn_unsupported_annotations() when has_annotations is true.
- **Impact of fix**: Docker builds restored: 0/194 to 192/194 (2 pre-existing: t386 timeout, t338 cross-compile).
- **Workaround pattern**: In any code compiled by velac2_seed, use local bool flags instead of List.len() for empty-list detection.
- **Source**: Docker build investigation (2026-04-10).

## P-LIVE-047: velac2_seed struct literal field limit (~58 fields) — OPEN

- **Symptom**: Adding a 59th field to CodegenCtx struct causes velac2_seed to segfault in `LLVMBuildCall` during codegen (near-null access at 0x14).
- **Root cause**: Unknown. velac2_seed (the frozen compiler) crashes when constructing struct literals with more than ~58 fields. The crash is in LLVM's `IRBuilderBase::CreateCall`.
- **Workaround**: Pack multiple properties into a single `u64` using bit encoding. For target_flags: bits 0-7 = pointer width, bit 8 = bare-metal flag.
- **Impact**: Any struct approaching 58 fields cannot have new fields added directly. Must pack or split.
- **Affected structs**: CodegenCtx (57 fields before Wave 1, now 58 with target_flags).
- **Source**: AVR Wave 1 investigation (2025-07-14).

## P-LIVE-048: Cross-file enum-returning `pub fn` returns garbage (interpolated string) — ARCHITECTURE FIXED IN PHASE 5; PRODUCTION FIX LANDED 2026-04-26 (commit 099bf80)

- **Severity**: MEDIUM — blocks decomposition of state-mutator helpers across files.
- **Symptom**: A `pub fn` that takes/returns an enum (e.g. `pub fn worker_state_name(s: WorkerState) string`) when *called from another `.vl` file in the same package* returns a garbage value (raw heap-pointer integer) when the result is used in string interpolation. Defining the function in the same file as the caller works correctly.
- **Status (Phase 5e, 2026-04-26)**: FIXED in production. After P-LIVE-055
  (commit 9076f30) and P-LIVE-056 (commit 099bf80) cleared, `compiler_ll`
  flipped to `emit_meta=True` + `runtime_meta=[":runtime_header_metas"]`
  in `bootstrap/stage2/BUILD.bazel`. The `.vlmeta` two-pass pipeline
  (Phase 5d) is now active for the production compiler, eliminating the
  bug architecturally. Reference test: `bootstrap/tests:t914_p_live_048_repro`.
- **Repro confirmed (2026-04-22)**: extracted `process_ffi_test_worker_transition_report` (verbatim body) into a sibling `process_ffi_reports.vl`, made the original delegate via `return process_ffi_test_worker_transition_report_split()`. t513 went from PASS to FAIL with output `busy_state=4295027840` (= 0x100004040, a heap-ptr) instead of `busy_state=busy`, plus `crash_kind=0` instead of `crash_kind=worker_crash`.
- **Root cause** (2026-04-22): cross-module fn return-type registry only knows LLVM-level types extracted from `.ll` files via `vela_func_types_manifest` (defs.bzl). Per the comment in `manifest.vl:188-200` (`load_func_types_manifest`), the loader **deliberately skips** any LLVM-typed entries (`ptr`, `i64`, `void`) because registering "ptr" as a Vela ret type would actively poison `resolve_fn_ret_llvm_type` (it expects Vela source-level names like "string", "Pair"). With nothing registered, `worker_state_name`'s ret type defaults to `i64` at the cross-file call site — codegen emits `call i64 @worker_state_name(...)`, stores the heap pointer as i64, and string-interpolation `{busy_state}` dispatches to the int formatter. The injected `declare i64 @worker_state_name(i64)` (per the explicit decision in `bazel/rules_vela/inject.bzl:184-198` to keep local declares to "match call sites in this file") bypasses LLVM's type checker — the linker resolves by name only.
- **Why same-file works**: `pre_register_fn_types` (`bootstrap/stage2/src/codegen/decl.vl:544`) registers the Vela source-level ret type ("string") for every fn declared in the current file's AST. Cross-file callers don't get this.
- **Fix (Phase 5 architecture, landed 2026-04-26)**: velac2 emits Vela-source-level fn signatures (ret + param types) into per-file `.vlmeta` sidecars via `--emit-meta-dir`; the `vela_library` two-pass pipeline forwards them via `--dep-meta` so cross-module callers see the proper return type. Production `compiler_ll` consumes this pipeline as of commit 099bf80. The legacy LLVM-skipping awk path (`vela_func_types_manifest`) is retained only for the velac1→velac2_seed bootstrap. Reference test: `bootstrap/tests:t914_p_live_048_repro`. See `docs/stage2/CROSS_MODULE_META.md`.
- **Latent same-file workaround sites**: documented in
  `.agents/knowledge/patterns/velac2-source-hazards.md` alongside
  H-S2-007. Now safe to refactor (decompose) — but no urgent reason to
  do so until a specific LOC pressure motivates it.
- **Discovered**: 2026-04-12 during pf-2 review (process_ffi.vl LOC pressure refactor attempt). Root-caused 2026-04-22. Production fix landed 2026-04-26.

## P-LIVE-049: velac2_frozen segfaults compiling codegen.vl on Linux ARM64 — FIXED 2026-04-19

- **Root cause** (confirmed via gdb on Linux ARM64): Two runtime shims in
  `bootstrap/stage2/runtime/llvm_shims.ll` —
  `vela_make_struct_type_i64` and `vela_make_fn_type_i64` —
  used a hardcoded 64-slot stack `alloca` for the LLVM type-array argument with
  **no bounds check**. When called with `count > 64`, the loop wrote past the
  alloca and corrupted the caller's stack frame (saved x29/x30 etc.). On Linux
  ARM64 this manifested as a NULL `self` after the call (the spilled
  `&StructDecl` slot at `[x29-8]` got clobbered, and the next `bl
  StructDecl.__field_get_name` faulted on `ldr x0, [x0, #16]` with x0=0).
  macOS happened not to crash because of different stack layout (heap-vs-stack
  collision didn't land on a critical slot).
- **Fix**: bumped both shims to a 256-slot alloca *with* an in-bounds guard in
  the loop, and capped `count` passed to LLVM at 256. See
  `bootstrap/stage2/runtime/llvm_shims.ll:17-43, 110-141`.
  This is a defensive cap; if a struct/fn-type ever needs >256 elements the
  shim should switch to heap allocation, but no current Vela source comes close.
- **Verification**:
  - Linux ARM64 Docker: `bazel build //bootstrap/stage2:velac2 --disk_cache=`
    succeeds end-to-end (was failing in `compiler_ll`).
  - Linux ARM64 stage2 tests: 71/72 pass (the one failure, `t621_process_spawn_smoke_linux`,
    is an unrelated pre-existing platform-detection issue).
  - macOS native: 80/82 stage2 tests pass (unchanged).
- **Why the prior diagnosis ("specific name-hash collision at field 52")
  looked plausible but was wrong**: the bisect data was misleading because
  changing field names changed (a) the *number of struct decls* compiled
  (different stdlib code paths), (b) the *number of i64 arguments* produced by
  the struct-type call site, and (c) the resulting stack layout. The
  *true* trigger was simply: any call to `vela_make_struct_type_i64` or
  `vela_make_fn_type_i64` with `count > 64`.
- **Original observations** (kept for archive):
  - Symptom: PC == LR == x29 == heap address; corrupted frame in
    `codegen_struct_decl`'s typed-ABI branch.
  - Bisect: `head -234 codegen.vl` (52nd field = `target_flags`) crashed,
    `head -232` did not. Renaming all fields to `f1..fN` masked the bug.
  - Reverse field order also masked it (different stack pressure).
  - Discovered earlier in development; root-caused & fixed: 2026-04-19.

## P-LIVE-050: Cross-module field access silently returns receiver pointer (codegen miscompilation) — FIXED (Phase 5)

- **Status (Phase 5)**: single-file `velac2 file.vl` now exits
  with `__libc_exit(1)` when codegen emits ≥ 1 P-LIVE-050 error, matching
  the existing `--emit-dir` fatality. A new `--p050-nonfatal` CLI flag
  exists for the narrow case of two-pass builds where pass-1 is the very
  compile that generates the manifests that fix the latent sites — but
  `selfcompile_ll` no longer uses it: ALL latent cross-module field-access
  sites in `bootstrap/stage2/src/**` were surgically fixed by switching
  to explicit `<Type>.__field_get_<field>(binder)` getters (~80 rewrites
  across 27 files, including `checker/{async_calls,arena,ffi,init,expr}.vl`,
  `codegen/{decl,expr}.vl`, `hir/lower_expr.vl`, `parser/parser.vl`,
  `mir/{analysis,borrow,builder,builder_expr,cfg,dce,escape,lifetime}.vl`,
  `runtime/async/executor.vl`, `runtime/security/{marshal_call,marshal_call_pool,process_ffi_spawn}.vl`,
  `tools/lint/lint_cli.vl`, `types/builtin.vl`, `main.vl`).
  The three-manifest infrastructure (`vela_struct_types_manifest`,
  `vela_func_types_manifest`, `vela_enum_types_manifest` in
  `bazel/rules_vela/defs.bzl`) plus the `vela_library_xstruct` two-pass
  macro all ship for future use, but production targets now build clean
  via plain `vela_library` thanks to the surgical fixes.
  **Verified gates**: `v3_ll`, `selfcompile_ll`, `velac2_v3` (fixedpoint
  binary), `stage2_all` (94/94 + 7 skipped), `bootstrap_chain` all PASS.
  Side-effect bug fixes: (a) `t533_foreign_check` now PASSES; (b) two
  silent 8-byte clobbers in `lint_cli.vl` and `main.vl` (`*(buf) = 0`
  miscompiled as 8-byte store) fixed by switching to `__vela_store_byte`;
  (c) cross-file `callee.has_async` async-misuse detection (which had
  been silently dead due to FnDecl having no such field) now correctly
  derives via `EffectSet.has_async`.
- **Follow-ups (non-blocking)**:
  1. `codegen_unary` lacks Star/deref handler — `*ptr = val` should
     either work or be a hard error (today it silently miscompiles).
  2. `__field_get_<list_field>(binder).len()` resolves to wrong symbol
     (e.g., `_MirBlock.len`); workaround: use free-fn form `List.len(x)`.
     Real fix is in dispatch resolution.
  3. **(closed in Phase 5)** AWK extractors in `manifest_helpers.bzl`
     emitted LLVM-level types (`i64`/`ptr`/`void`); the velac2 manifest
     loaders skipped those rows. **Resolved by Phase 5a–5d**: velac2
     now emits proper `.vlmeta` sidecars at Vela-source-level types
     (see `docs/stage2/CROSS_MODULE_META.md`) and the `vela_library`
     two-pass pipeline consumes them via `--dep-meta`. The vestigial
     `vela_library_xstruct` macro and `vela_struct_types_manifest` /
     `vela_enum_types_manifest` rules were deleted in 5d.5; only
     `vela_func_types_manifest` survives for the single-file velac1
     bootstrap path. Production `compiler_ll` flip pending P-LIVE-055.
  4. Audit for other typo'd `obj.field` reads against types lacking
     that field (the `FnDecl.has_async` discovery suggests more may be
     latent, masked by the same silent fallback now eliminated).
- **Previous status (Phase 3 PARTIAL)**: silent miscompilation now produces a hard compile-time error
  in `--emit-dir` builds (where every stage2 production compile runs).
  **Single-file `velac2 file.vl`** invocations remain non-fatal **on
  purpose** — Phase 0 of the architectural fix deliberately defers
  single-file fatality until Phase 5 so `bootstrap_chain` (which uses
  single-file mode for stage2_seed) stays green while phases 1–4 land.
  See `/Users/mouse/.copilot/session-state/cd4105eb-dafc-40d2-b941-6f5a5536af30/plan.md`
  for the full 5-phase plan. Until the cross-module pub-fn return-type
  registry (Phases 1–4) lands, cross-file `list[i].field` and
  `xfile_call().field` patterns must continue to use the parallel-list
  workaround (e.g., commit d6224e7 in `runtime/security/seccomp.vl` and
  `runtime/security/bpf_filter.vl`).
- **Severity (pre-fix)**: HIGH — silent miscompilation; no error, no
  runtime check. Affected any `expr.field` where the compiler could not
  determine `expr`'s struct type AND the current module had no
  `__field_get_<field>` getter for any registered struct with that field
  name.
- **Severity (Phase 0 post-detection)**:
  - `--emit-dir` mode: LOUD at compile time. Any reachable occurrence of
    the same pattern aborts the build with `codegen: field access
    '.<field>' on unknown type — possible cross-module struct not in
    current scope (P-LIVE-050)`. The per-file loop tallies
    `fctx.errors > 0` into `error_count`, then exits non-zero at line
    ~363 of `main.vl`.
  - Single-file mode: STILL SILENT at runtime, but `ctx.error` now
    prints the diagnostic to stderr. Build still exits 0 and writes
    `.ll`. Re-enabling the `__libc_exit(1)` here is Phase 5 work and is
    explicitly commented at `bootstrap/stage2/src/main.vl:854-857`.
- **Symptom (pre-fix)**: `obj.field` evaluated to `obj` (the receiver
  pointer as i64), not the field value. Downstream uses saw heap-pointer
  bits instead of the intended scalar — e.g.,
  `bpf_instruction_new(..., rule.syscall_num)` passed the rule's heap
  address as `k`, producing a malformed BPF filter.
- **Root cause**: `bootstrap/stage2/src/codegen/expr_compound.vl`
  `codegen_field` line 381: `return obj` was reached when (a) the
  receiver had no recorded type via `ctx.lookup_sym_type`
  (`detect_expr_type` in `stmt.vl:561` had no `Expr.Index` case, so
  `const x = list[i]` was untyped), and (b) the current module's
  per-`CodegenCtx` registry didn't hold the receiver's struct, so the
  fallback scan (lines 360–380) found no matching `__field_get_*` to
  call. Per-file `CodegenCtx`s under `velac2 --emit-dir`
  (`bazel/rules_vela/defs.bzl:668`) make this trivially reachable across
  files.
- **Trigger**: any cross-file `list[i].field` or
  `expr_returning_struct().field` where the receiver type is not
  introduced into the current file via a struct decl or struct literal.
- **Workaround (proven, ships in d6224e7)**: split `List<UserStruct>`
  into parallel `List<u64>`/`List<string>` fields so no struct field
  access is needed at the read site. Read fields into u64/string locals
  **before** any function-call boundary so the compiler only ever sees
  stable scalar slot values, never struct values flowing across function
  returns into a generic List.
- **What Phase 0 actually does** (Changes A + B + main.vl + test):
  - Change A — `detect_expr_type` in
    `bootstrap/stage2/src/codegen/stmt.vl` now recognises `Expr.Index`
    and propagates `T` from a `List<T>` receiver. This makes
    `const x = list[i]; x.field` route through the typed-GEP branch
    when `T` is declared in the same file (the common case).
  - Change B — the silent `return obj` fallback in `codegen_field`
    (`bootstrap/stage2/src/codegen/expr_compound.vl`) now emits
    `ctx.error("field access '.' + field + "' on unknown type ...
    (P-LIVE-050)")`. The trailing `return obj` is kept so downstream
    phases still see valid IR; the recorded `ctx.error` already breaks
    `--emit-dir` builds via the change in main.vl.
  - main.vl wiring — the `--emit-dir` loop tallies
    `fctx.errors > 0` into `error_count` (existing exit-with-non-zero
    logic at line ~363 then triggers). The single-file codegen path is
    **deliberately** left non-fatal in Phase 0 (see comment at
    `main.vl:854-857`); a future Phase 5 commit will re-enable
    `__libc_exit(1)` there once Phases 1–4 eliminate the latent sites.
  - Regression test — `bootstrap/tests:t650_xfile_list_field`
    (`vela_multi_test` with `expect_compile_fail = True`,
    `expect_compile_stderr = "P-LIVE-050"`) compiles a true cross-file
    `list[i].field` pattern (`lib.vl` declares `R`, `main.vl` indexes
    `make_r_list()`) and asserts that velac2 rejects it with the
    P-LIVE-050 diagnostic.
- **Architectural follow-up (Phases 1–5)**: see plan.md.
  - **Phase 1 (PARTIAL — iter-2 status, 2026-04-20)**: cross-module struct
    field-types manifest pipeline.
    - New Bazel rule `vela_struct_types_manifest` in
      `bazel/rules_vela/defs.bzl` extracts `__field_get_<F>` getters
      from input `.ll` files into a TSV (`Type<TAB>Field<TAB>FieldType<TAB>Index`).
    - velac2 accepts `--struct-types <tsv>` and pre-populates each
      per-file CodegenCtx via `load_struct_types_manifest`
      (`bootstrap/stage2/src/manifest.vl`) BEFORE `codegen_decls`
      runs, in BOTH the single-file and `--emit-dir` paths.
      Local struct decls registered later shadow manifest entries
      because `lookup_struct_field_*` walks back-to-front.
    - `vela_multi_test` gained a `cross_struct_types = True` two-pass
      mode (pass 1 emits .ll's into `_pass1_emit/`, awk extracts the
      manifest, pass 2 re-emits with `--struct-types`).
    - The awk extractor is shared between defs.bzl, multi_test.bzl, and
      tests via `bazel/rules_vela/manifest_helpers.bzl`
      (`AWK_STRUCT_TYPES_EXTRACTOR`) to prevent drift.
    - Positive regression: `t651_xfile_struct_types` (sister of t650).
      Same cross-file struct/list/index/field-read pattern, but with
      the manifest the build SUCCEEDS and the program returns 42.
      Note: t651 must use an explicit `: R` annotation on the indexed
      const because Phase 2 (cross-module fn return-types) hasn't
      landed yet; without the annotation, the receiver type isn't
      tracked locally and the field lookup still falls through.
    - IR-level negative-control: `t651b_xfile_struct_types_ir_diff`
      (custom rule `vela_xstruct_ir_diff_test`) compiles the same
      main.vl twice with the same velac2 — once without and once with
      `--struct-types <lib's manifest>` — and asserts pass A uses
      `call i64 @R.__field_get_v(...)` while pass B uses
      `getelementptr inbounds ... { i64 }, ptr ...` + `load i64, ptr ...`.
      This proves the manifest is *necessary*, not merely *consumed*.
    - **Seed refresh (DONE in iter-2)**: `bootstrap/stage2/seed/`
      regenerated from the new velac2 (now 206 .ll files vs the
      original 184). The refreshed velac2_frozen accepts
      `--struct-types`, unblocking Phase 2 work.
    - **Production two-pass wiring (DEFERRED)**: a `vela_library_xstruct`
      macro is provided in `defs.bzl` for two-pass builds, but the
      stage2 self-build targets (`compiler_ll`, `selfcompile_ll`,
      `v3_ll`) are intentionally NOT switched to it yet. Reason: the
      manifest's `FieldType` column records the LLVM-level return type
      of the `__field_get_*` getter (always `"i64"` for the typed-ABI
      scalar/pointer-as-int values), not the source-level Vela type. If
      that string is propagated through `register_struct_field` and
      later consulted via `lookup_struct_field_type`, downstream
      codegen treats e.g. `body.locals` as having Vela type `"i64"` and
      emits `call i64 @i64.len(i64 %locals)` for `body.locals.len()` —
      a link error. A whole-stage2 two-pass build self-hosts via
      `selfcompile_ll`, so any such miscompile in the new pass-2 IR
      surfaces as a segfault inside the next velac2_frozen. Workarounds
      attempted in iter-2 (registering field type as `""` to suppress
      type propagation) introduced a separate self-hosting bug whose
      root cause was not isolated within the iter-2 timebox. The
      production wiring is therefore left for Phase 2 once a properly
      Vela-typed cross-module field manifest exists. The latent ~101
      cross-module field-access sites in `bootstrap/stage2/src/**`
      remain — but they are SILENT in single-file mode (which is what
      compiler_ll uses) and the parallel-list workaround in
      `seccomp.vl` / `bpf_filter.vl` / `process_ffi.vl` continues to
      hold those particular hot paths.
    - velac1 / velac0 do NOT understand `--struct-types`: callers gate
      by only setting `struct_types` on velac2-driven targets.
  - **Phase 2 (PARTIAL — 2026-04-20)**: `--func-types` manifest consumer
    in velac2 (mirrors velac1's pattern; see velac1
    `bootstrap/stage1/src/codegen/codegen.vl:760-849`).
    - velac2 main.vl now parses `--func-types <tsv>` (rejects duplicate
      flag, plumbs cstr+path through `compile_multi`, loads in BOTH
      single-file and `--emit-dir` paths BEFORE `codegen_decls` so
      local FnDecl registrations shadow manifest entries).
    - `bootstrap/stage2/src/manifest.vl` extended (now 320 LOC; under
      the 800 LOC hard cap and chosen over a sibling file to avoid a
      second seed refresh — Phase 1's reseed already shipped both pub
      fns from the same module). New public functions:
      `read_func_types_file(path_cstr, path) -> string`,
      `load_func_types_manifest(ctx, content) -> void`.
    - The TSV parser tolerates blank lines, `#` comments, and trailing
      `\r` (CRLF). It only consumes columns 0 (fn_name) and 1
      (ret_type); param-type columns are left for Phase 5 since velac2
      already derives param types from local FnDecl signatures.
    - **Critical safety filter**: the loader SKIPS any row where
      `ret_type` is a known LLVM scalar/ptr/void name
      (`{i1,i8,i16,i32,i64,i128,ptr,void,f32,f64}`). Reason: velac2
      stores Vela source-level type names ("Pair", "List", "string")
      in `fn_ret_types`, NOT LLVM names. Registering "ptr" or "i64"
      would actively poison downstream — `resolve_fn_ret_llvm_type`,
      `is_ptr_type`, `infer_field_expr_type` all assume Vela names. The
      `is_llvm_scalar_type` filter in `manifest.vl` is the same
      "skip-when-poisons-risk" approach Phase 1 used for FieldType.
      The loader also defers to local registry entries (skip when
      `lookup_fn_ret_type(name) != ""`) — local FnDecls always win.
    - Practical consequence: for the current awk-extracted TSV (which
      emits LLVM-level types), almost every row is skipped. Stderr
      reports `loaded N func-type entries (skipped M scalar/ptr LLVM
      types)`. Phase 5 will add a Vela-source-level column to the awk
      and the loader will then start populating the registry
      meaningfully — Phase 2's deliverable is the consumer-side
      flag/parser/skip-decision plumbing that Phase 5 needs.
    - `vela_multi_test` gained a `cross_func_types = True` attr that
      mirrors `cross_struct_types`. Both flags may be set
      simultaneously; a single shared pass-1 feeds both awk
      extractors, and pass-2 receives both `--struct-types` and
      `--func-types`. The combined-flag invocation is exercised by
      `t652_xfile_func_ret_type`.
    - Shared awk constant `AWK_FUNC_TYPES_EXTRACTOR` lives in
      `bazel/rules_vela/manifest_helpers.bzl` — single source of truth
      with `vela_func_types_manifest` (defs.bzl).
    - Positive regression test: `t652_xfile_func_ret_type`. Same
      cross-file pattern as t651 plus a cross-module call to
      `r_color() -> string` so the func-types TSV has at least one
      non-trivial row. Expected exit: 42. Compile stderr confirms
      `loaded 0 func-type entries (skipped 3 scalar/ptr LLVM types)
      (P-LIVE-050 Phase 2)` — proving the parse path executes.
    - **Production wiring DEFERRED (per Phase 1 reviewer guidance)**:
      `compiler_ll`/`selfcompile_ll`/`v3_ll` are NOT switched to
      two-pass. Phase 5 is the cleanup phase that will restore
      single-file fatality and address production wiring once the
      manifest format gains a Vela-source-level type column.
    - velac1 / velac2_frozen / velac0 still don't understand
      `--func-types` (well, velac1 does — but with different
      semantics). Callers gate by only setting `func_types` on
      velac2-driven targets.
    - **No seed refresh needed** (deliberate): Phase 2 only added new
      pub fns to an existing file (`manifest.vl`) that velac2_frozen
      already knows how to compile. Confirmed by `bazel build
      //bootstrap/stage2:velac2_frozen` post-change.
  - **Phase 3 PARTIAL (committed)** — `--enum-types` manifest consumer
    landed end-to-end:
    - velac2 gained `--enum-types <path>` (CLI in `main.vl`); manifest
      loaded BEFORE `codegen_decls` in BOTH single-file and `compile_multi`
      paths. Manifest is a 3-column TSV
      (`enum_type<TAB>variant_name<TAB>payload_type`) consumed by
      `manifest.vl::load_enum_types_manifest`. Each row that survives the
      shared safety filter (`is_llvm_scalar_type` — same as Phase 2) calls
      `register_enum_payload(enum_type, variant, payload_type)` unless the
      pair is already registered locally (defer-to-local via
      `lookup_enum_payload_type`).
    - **Same PARTIAL framing as Phase 2**: the awk extractor
      (`AWK_ENUM_TYPES_EXTRACTOR` in `manifest_helpers.bzl`) pulls types
      from the LLVM constructor signature
      (e.g. `define ptr @Box.Item(i64 %0)`), so every emitted row is an
      LLVM scalar/ptr — and the safety filter skips all of them. Loader
      stderr proves the path runs:
      `loaded 0 enum-payload entries (skipped N scalar/ptr LLVM types)
      (P-LIVE-050 Phase 3)`. Phase 5 will add a Vela-source-level type
      column so the registry can finally be populated meaningfully.
    - `vela_multi_test` gained a `cross_enum_types = True` attr that
      composes with `cross_struct_types` and `cross_func_types`; a single
      shared pass-1 emit now feeds **all three** awk extractors in
      parallel, and pass-2 receives `--struct-types --func-types
      --enum-types` together. The combined-flag invocation is exercised
      by `t653_xfile_enum_payload`.
    - Positive regression test: `t653_xfile_enum_payload`. Cross-file
      `pub enum Box { Item(MyStruct) Empty }` returned by `pub fn
      new_box() Box`, then `pub fn unbox(b: Box) i64` runs the match
      arm in lib.vl. Expected exit: 42. The match was deliberately moved
      into `lib.vl::unbox` because main.vl declares `Box.Item` as a
      zero-arg `declare` while lib.vl emits `define ptr @Box.Item(i64)`
      — calling-convention mismatch. This is consistent with the Phase
      1/2 PARTIAL framing (the test exercises the *manifest pipeline*
      end-to-end, not the cross-module match payload bug Phase 5 must
      fix).
    - **Production wiring DEFERRED (per Phase 1/2 reviewer guidance)**:
      `compiler_ll`/`selfcompile_ll`/`v3_ll` are NOT switched to
      two-pass. Phase 5 is the cleanup phase.
    - velac2_frozen still doesn't understand `--enum-types`; only
      velac2-driven targets set the new attr. **No seed refresh
      needed** — Phase 3 only added new pub fns to existing
      `manifest.vl`; `velac2_frozen` builds clean post-change.
    - Latent footgun: `enum_registry.vl` preloads ~120 compiler-AST
      enums via `register_enum_payload`. The loader's defer-to-local
      check would silently skip user-defined collisions if Phase 5's
      awk gets more permissive. Revisit when Phase 5 lands the
      Vela-source type column.
  - **Phase 4 PARTIAL (committed)** — List-index receiver-type recovery
    via three parallel-list registries `sym_list_elem_types` /
    `struct_field_list_elem_types` / `fn_ret_list_elem_types` (kept
    lock-step with the existing sym/struct/fn-ret name lists by
    pushing "" at every registration site). `extract_list_elem_type_*`
    derives `T` from a `List<T>` annotation; `infer_field_expr_type`
    grows an `Expr.Index` arm that recovers `T` by dispatching through
    the three registries based on the indexed sub-expression
    (`Ident` → sym, `Field` → struct-field, `Call` → fn-ret).
    - Registry code and extractors live in
      `bootstrap/stage2/src/codegen/list_elem_types.vl` (free
      functions, not CodegenCtx methods) to keep `codegen.vl` and
      `stmt.vl` under DEC-126's 800 LOC cap. Call sites use
      `set_sym_list_elem_type(ctx, name, t)` (free-function form);
      each caller has a top-of-file forward declaration.
    - The bridge codegen.vl used by the velac1-built `velac2_seed`
      (bootstrap_chain only) does **not** expose the Phase 4 fields;
      therefore `src/codegen/list_elem_types.vl` is in
      `_SRC_ONLY_EXCLUDES` (mirrors ffi.vl / marshal.vl excludes).
      Production velac2 (`compiler_ll` built by `velac2_frozen`) sees
      the file normally.
    - **Locally-registered paths only**: Phase 4 covers cases where
      the indexed value's `List<T>` origin was seen by codegen in the
      current file (var/const annotation, param annotation, struct
      field declared in this file, or a fn declared in this file).
      Cross-module list-index recovery requires the `<T>` column in
      the `--struct-types` / `--func-types` manifests — deferred to
      Phase 5.
    - Regression test: `bootstrap/tests/velac2/t654_list_index_field_local.vl`
      exercises the sym-local path. Must link via the
      `stage2_test_runtime_objs` aggregate (not `s2rt_test_entry +
      s2rt_collections_list` alone) because the List<struct> store
      path calls through the isolated-worker dispatch shim; mirror the
      t424_list_struct_field wiring.
  - **Phase 5** restores single-file fatality, lands the Vela-source
    manifest column, and removes the parallel-list workaround in
    `seccomp.vl` / `bpf_filter.vl` / `process_ffi.vl`.
- **Discovered**: ~2026-04 during sec-wire Linux verification
  (instrumented seccomp shim dumped `insn[1].k = 0xd77092f0` instead of
  `172`). Initial diagnosis attributed it to "List storing dangling
  stack pointer" — that diagnosis was incorrect; `codegen_struct_lit`
  (`expr_compound.vl:535`) already mallocs every struct literal
  unconditionally and there is no current sret path. Re-investigated
  and corrected during Phase 0 work (forensics report:
  `/Users/mouse/.copilot/session-state/cd4105eb-dafc-40d2-b941-6f5a5536af30/files/p-live-050-rootcause.md`).
  Phase 0 detection commit: ce79871; see `git log --grep=p050`.
- **Known still-vulnerable sites (latent — same bug pattern)**:
  - `BpfFilter.insns: List<BpfInstruction>` in
    `bootstrap/stage2/src/runtime/security/bpf_filter.vl` —
    `bpf_encode_profile` pushes `BpfInstruction` returns into the
    list, then the kernel-install path reads `filter.insns[i].code/k`.
    Currently passes only because `BpfInstruction` is registered in
    the same module; cross-module reads would now hard-error.
  - `SeccompChecker.profiles: List<SandboxProfile>` and
    `SeccompChecker.violations: List<SeccompViolation>` in
    `bootstrap/stage2/src/runtime/security/seccomp.vl` (lines ~88,
    ~92, ~377, ~388). Refactor to parallel-list pattern when next
    touched if cross-file reads are introduced.
  - General rule: any time you see `List<UserStruct>` used across
    file boundaries, audit it. Search:
    `rg 'List<[A-Z][a-zA-Z]*>' --type=vela`. Until the cross-module
    return-type registry lands, prefer the parallel-list workaround
    for cross-file consumers.

## P-LIVE-051: Process exit code is 8-bit on Unix — exit-code assertions truncate >255

- **Status**: documentation pitfall; no compiler change required.
- **Severity**: LOW — only bites tests that assert exit codes.
- **Symptom**: a Vela test that returns `303` from `main` exits with code
  `47` (303 % 256). Bazel `vela_test` / `vela_multi_test` matches the
  observed exit code against `// EXPECT: exit:N`, so any expectation
  larger than 255 silently wraps and the assertion appears to fail or
  pass for the wrong reason.
- **Trigger**: Vela `fn main() i64 { return N }` where `N >= 256`.
  Discovered while drafting `t651_xfile_struct_types` — the original
  draft returned 303 to make the value visually distinctive; the test
  binary actually exited with 47.
- **Fix**: pick a small distinct value (`< 256`) for exit-code-based
  assertions. The convention in the bootstrap test suite is `42`, `7`,
  `13`, etc. Use stdout for any assertion that needs more bits.
- **References**: POSIX `_exit(int status)` masks `status & 0xFF` into
  the 8-bit `wstatus` slot; `WEXITSTATUS(s) = (s >> 8) & 0xff`. Linux
  and Darwin both implement this. (See `wait(2)`.)

## P-LIVE-052: velac2_frozen rejects unknown CLI flags — adding a new flag requires a seed refresh BEFORE downstream consumers can use it

- **Status**: process pitfall; affects every new compiler flag.
- **Severity**: MEDIUM — easy to miss; the failure mode is a confusing
  Bazel error far from the flag's source change.
- **Symptom**: a fresh velac2 (built from current `src/`) accepts the
  new flag, but anything compiled by `velac2_frozen` (the seed-built
  compiler used as the bootstrap step for `compiler_ll`,
  `selfcompile_ll`, etc.) fails with `unknown flag: --new-flag` or just
  exits non-zero from the CLI prelude.
- **Cause**: `velac2_frozen` is linked from the `.ll` files in
  `bootstrap/stage2/seed/`. Those files are a frozen snapshot of a
  prior `selfcompile_ll`. The seed knows only the flags that existed
  when it was last regenerated; any new flag added in `src/main.vl`
  goes into `velac2` but NOT into `velac2_frozen` until a seed refresh
  is committed.
- **Discovered**: P-LIVE-050 Phase 1 iter-2 — the `--struct-types`
  flag added to `src/main.vl` worked under `bazel test //...` (which
  runs against `velac2`) but the moment `vela_library_xstruct` tried
  to use `velac2_frozen` as the pass-2 compiler, every pass-2 action
  errored.
- **Workflow** (per `docs/stage2/STAGE21_PLAN.md` §3):
  1. Implement the flag in `bootstrap/stage2/src/main.vl` (and
     supporting modules — e.g., a manifest loader).
  2. `bazel build //bootstrap/stage2:velac2 //bootstrap/stage2:selfcompile_ll`
     — this produces `bazel-bin/bootstrap/stage2/selfcompile_ll/*.ll`.
  3. `rm -f bootstrap/stage2/seed/*.ll && cp bazel-bin/bootstrap/stage2/selfcompile_ll/*.ll bootstrap/stage2/seed/`.
  4. `bazel build //bootstrap/stage2:velac2_frozen` — should rebuild
     against the new seed.
  5. `bazel test //bootstrap/...` — verifies self-consistency.
  6. **Commit the seed refresh as its own commit** before wiring any
     downstream consumer of the new flag. This keeps the bisect
     bisectable: a `velac2_frozen` regression always points at the
     seed bump, not at a mixed flag/wiring change.
- **Special hazard — typed self-host**: if the new flag changes
  codegen behavior (not just a no-op CLI parse), the seed will embed
  that new behavior. A bug in the new codegen path makes the *next*
  velac2_frozen miscompile the next round of `selfcompile_ll`,
  yielding a segfaulting compiler that cannot be debugged from inside
  itself. Always verify (1) the unfrozen velac2 binary works first,
  (2) `selfcompile_ll`'s output runs as a usable compiler before you
  copy it over the seed.

## P-LIVE-053: u64()/i64() are not built-in casts in stage2 — emit as undefined `_u64` / `_i64` calls

- **Status**: OPEN — language gap; affects code that needs explicit
  numeric conversion between `i64` and `u64`.
- **Severity**: MEDIUM — link-time failure with an unhelpful message.
- **Symptom**: `const x = u64(some_i64_expr)` compiles to
  `call i64 @_u64(i64 ...)` and the link step fails with
  `Undefined symbols: "_u64"`. Same for `i64(...)`.
- **Cause**: stage2's checker/codegen treats `u64(x)` as a regular
  function call, not as a primitive cast. `_u64` / `_i64` are not
  defined in the stage2 runtime; the checker should either lower the
  call to a no-op (i64/u64 share the same LLVM type and the difference
  is purely a checker-level signedness annotation) or to a bitcast.
- **Discovered**: P-LIVE-050 Phase 1 iter-1 while drafting candidate
  test variants for cross-module struct field types.
- **Workaround**: rely on the fact that `i64` and `u64` share the same
  LLVM representation (`i64` in the typed ABI, opaque-as-i64 in the
  legacy ABI) — assign across the boundary without an explicit cast,
  or mask via bitwise patterns when truncation is needed:
  ```
  const u32_mask: i64 = 0xFFFF_FFFF
  const truncated = (x as i64) & u32_mask
  ```
  In test fixtures, prefer types that don't require the cast in the
  first place (use `i64` everywhere unless you specifically need
  unsigned semantics).
- **Proper fix**: add `u64`/`i64`/`u32`/`i32`/etc. as recognised
  built-in cast forms in the checker and lower to `bitcast`
  (same-width) or `zext`/`trunc` (different width) in codegen. Out of
  scope for the P-LIVE-050 phases.

## P-LIVE-054: select_set_try_poll crashes when a SelectCase is in Ready state — segfault in __safe_len

- **Symptom**: `bazel test //bootstrap/tests:t510_select` and
  `:t670_async_select_smoke` segfault (exit 139) at `__safe_len + 4`,
  with x0 = 0x301 (small int used as pointer). Crash happens when the
  test calls `select_set_try_poll(set)` after `select_set_case_mark_ready`
  has marked at least one case as `Ready`.
- **Behavior**: `select_set_try_poll` (`bootstrap/stage2/src/runtime/channel/select.vl:458`)
  iterates `set.cases`, finds the Ready case, calls `select_set_resolve`
  which mutates the set, then attempts `make_result(best_index, winning_case)`.
  Crash appears between resolve and make_result.
- **When introduced**: surfaced after P-LIVE-050 Phase 5d seed refresh
  (2026-04-26). Old seed masked the crash; new seed (built from current
  src/) exposes it. Likely interaction with H-S2-007 (List<StructT>.push
  heap-pointer-fragility) — `winning_case` is a struct copy from
  `set.cases[best_index]` whose heap-allocated fields may share storage
  with the list; when `select_set_resolve` mutates, the copy aliases.
- **Workaround**: `t510_select` and `t670_async_select_smoke` are tagged
  `manual` in `bootstrap/tests/BUILD.bazel` to keep them out of the
  default test suite while the regression is investigated.
- **Fix path**: 
  1. Reproduce with minimal test case (single-Ready case poll loop).
  2. Inspect generated IR for `set.cases[best_index]` — verify struct
     copy semantics (memcpy vs aliased pointer).
  3. If heap-fragile struct copy, fix codegen for `List<StructT>.__index`
     to deep-copy out string/list fields (parallel to H-S2-007 push fix).
  4. Alternative: rewrite `select_set_try_poll` to access fields directly
     without the intermediate `winning_case` copy.
- **Status**: OPEN, P-LIVE-050 Phase 5d follow-up.

---

## P-LIVE-055 — async_rewrite.vl Option<T>/Range bindings unknown under pass-2 .vlmeta — FIXED 2026-04-26

- **Discovered**: 2026-06-22, P-LIVE-050 Phase 5d.4 attempted compiler_ll flip
- **Class**: Codegen — match-arm payload type lookup gap
- **Symptom**: When `compiler_ll` is built with `emit_meta=True` (two-pass
  `.vlmeta` pipeline), pass-2 of `bootstrap/stage2/src/ast/async_rewrite.vl`
  emitted 2 fatal errors:

  ```
  codegen: field access '.start' on unknown type — possible cross-module
           struct not in current scope (P-LIVE-050)
  codegen: field access '.end' on unknown type — possible cross-module
           struct not in current scope (P-LIVE-050)
  ```

  The hazard sites were three match-arm binders with direct `.field` access:
  `Expr.Range(r)` (concrete enum payload RangeExpr, registered in
  `enum_registry.vl::register_all_enum_types`), `Option.Some(fr)` for
  `Option<ForRange>` and `Option.Some(fi)` for `Option<ForIter>` (generic
  Option — payload registry can't carry generic instantiations).

- **Why it didn't trigger before 5d.4**: pre-Phase-5 these field accesses
  silently fell through with i64 default; pre-5d compiler_ll didn't load
  any `.vlmeta` so the path that surfaces the error wasn't exercised.
- **Why the .vlmeta flip exposed it**: pass-2 loads sibling metas which
  populate the cross-module struct/enum registries; the field-access
  codegen now reaches its strict P-LIVE-050 fatal path when the binding's
  type can't be resolved to a registered struct.
- **Fix landed (2026-04-26, commit 9076f30)**: migrated all three sites to
  the canonical `Type.__field_get_field(&binder)` getter pattern already
  used widely in `bootstrap/stage2/src/checker/`. Concrete-payload
  `Expr.Range(r)` uses `RangeExpr.__field_get_*(r)` (no `&`, matching the
  adjacent existing `__field_get_inclusive(r)` form); generic-payload
  `Option.Some(fr|fi)` uses `ForRange.__field_get_*(&fr)` /
  `ForIter.__field_get_*(&fi)` (with `&`, matching adjacent forms).
- **Underlying root cause (NOT fixed by workaround)**: the cross-module
  struct registry comparison in
  `bootstrap/stage2/src/codegen/codegen.vl::lookup_struct_field_index`
  (~line 780-789) uses `==` not `str_eq` on type names. Under
  `--dep-meta`-loaded data the registry may receive name strings that
  fail pointer-identity but pass content-equality. Worth a follow-up to
  canonicalize struct-name interning so the workaround isn't needed for
  every new match-arm binder. Tracking: `vlmeta-coverage-gaps` todo.
- **Status**: FIXED via workaround. Generic-Option payload registration
  remains unimplemented (`enum_registry.vl` only knows concrete enums).
  Documented for future generic-payload registry work.

## P-LIVE-056 — compiler_ll emit_meta flip surfaces .len symbol corruption in selfcompile (hir/desugar.vl) — FIXED 2026-04-26 (commit 099bf80)

- **Discovered**: 2026-04-26, after P-LIVE-055 fix unblocked compiler_ll codegen
- **Class**: ABI / arity mismatch (P-LIVE-040 family — call site passing
  fewer args than callee expects → uninitialized register state read as
  a string pointer)
- **Root cause**: `bootstrap/stage2/src/codegen/expr_compound.vl:535`
  was calling `ctx.register_struct_field(sname, rname, ri)` with 3
  trailing args, but `register_struct_field` (codegen.vl:766) takes
  4 (`type_name, field_name, index, field_type`). velac2 codegen does
  not enforce arity match, so the missing `field_type` argument slot
  (x4 on AArch64) received whatever pointer-shaped garbage was already
  there. That garbage was pushed into `struct_field_types` and later
  returned by `lookup_struct_field_type("BlockHirExpr", "stmts")` as
  a corrupted string, which became `chain_type` in
  `infer_field_expr_type` and was concatenated with `".len"` to
  produce the bogus `@".len"` / `@"h\\15\\A6.len"` symbols at
  `simplify_block`'s `blk.stmts.len()` call sites.
- **Why emit_meta=True triggered it**: the bug exists in BOTH builds.
  Without emit_meta, `--dep-meta` was OFF, so x4 at the buggy call site
  happened to hold zero/empty handles (different surrounding code in
  velac2_frozen). Flipping emit_meta=True changed the surrounding code
  enough that x4 began holding pointers to live-but-wrong strings,
  surfacing the latent bug.
- **Why this only manifested for `BlockHirExpr.stmts`**: it's the one
  cross-module struct that has BOTH a struct literal in
  desugar.vl:149 (triggering the `expr_compound.vl:520-538`
  auto-registration path with the buggy 3-arg call) AND a chained
  `.len()` method call on its field. Other structs hit different
  registration paths (e.g. `manifest_meta.vl:318` already passes 4 args).
- **Fix**: pass `""` as the 4th `field_type` arg. Semantically correct
  — at literal-registration time we don't know the field type, and
  `lookup_struct_field_type` already uses `""` as its not-found
  fallback, restoring the deterministic
  "fall through to `guess_receiver_type`" behavior.
- **Status**: FIXED — commit 099bf80. compiler_ll now ships with
  `emit_meta=True` + `runtime_meta=[":runtime_header_metas"]`. The
  full .vlmeta two-pass pipeline is live in production. P-LIVE-048
  is now architecturally fixed in production (no longer dependent on
  any same-file workaround). 146 PASS / 7 skipped on
  fixedpoint_build + bootstrap_chain + vlmeta_all + stage2_all.
- **Architectural follow-up (separate task)**: velac2 silently accepts
  arg-count mismatches at call sites — recurring source of bugs
  (P-LIVE-040 family). Add a checker pass to enforce arity match.

### Original investigation notes (pre-fix)

- **Class**: ABI / string handling (likely P-LIVE-040 family — corrupted
  function-name strings emitted as call targets)
- **Symptom**: After P-LIVE-055 fix lands and `compiler_ll` flips to
  `emit_meta=True`, `compiler_ll` itself builds cleanly (no more codegen
  errors). But the resulting production velac2 binary, when used to
  self-compile `bootstrap/stage2/src/hir/desugar.vl`, emits CALL
  instructions with corrupted symbol names that fail to link:

  ```
  Undefined symbols for architecture arm64:
    "_.len", referenced from:
        _HirDesugar.simplify_block in ...desugar.o
    "_h��.len", referenced from:
        _HirDesugar.simplify_block in ...desugar.o
  ld: symbol(s) not found for architecture arm64
  ```

  The hazard sites are inside `simplify_block` at
  `bootstrap/stage2/src/hir/desugar.vl:489-517`:
  - L491: `if blk.stmts.len() == 0 {`
  - L501: `if blk.stmts.len() == 1 {`

  where `blk: BlockHirExpr` has field `stmts: List<HirStmt>`.

- **Why it didn't trigger before**: same answer as P-LIVE-055 — without
  `--dep-meta`, the cross-module field type for `BlockHirExpr.stmts`
  defaulted to i64 and `.len()` resolved to a different (working)
  receiver type. With `.vlmeta` loaded, the field type is now correctly
  `List<HirStmt>` but the method-dispatch path produces a corrupted
  symbol string somewhere between dispatch resolution and IR emission.
- **First-glance hypothesis** (NOT yet confirmed): when the receiver type
  is a generic `List<T>` resolved via `--dep-meta` data, the mangled
  method symbol string is constructed from a partially-uninitialized
  buffer or uses a string slot that's read past its allocation (P-LIVE-049
  family). The corrupted prefix `_h��` looks like "h" + 2 high bytes —
  could be a UTF-8/byte-buffer truncation at offset 1.
- **Workaround currently in tree**: `compiler_ll` keeps `emit_meta=False`
  with explanatory comments (the 2 commented-out lines in
  `bootstrap/stage2/BUILD.bazel:286-287`). Phase 5d.4 wiring is fully
  landed and exercised by `t655_xfile_emit_meta` and the
  `runtime_header_metas` build target; flip is one block of uncomments
  away once P-LIVE-056 is fixed.
- **Next steps**:
  1. Reproduce in isolation: emit IR for `hir/desugar.vl::simplify_block`
     under both `emit_meta=False` and `emit_meta=True` compiler_ll, diff
     the IR, identify the call instruction whose function-name operand
     differs.
  2. Trace backwards in velac2 codegen to find where the corrupted name
     string is constructed (likely method-dispatch name mangling,
     possibly involves a List<T> generic-instance lookup).
  3. Fix at the corruption source. Workarounds in desugar.vl
     (e.g. `List.len(blk.stmts)` free-fn form per the H-S2-006 pattern)
     would dodge the issue but would not address the underlying bug —
     and it likely appears in many other `.len()` sites.
- **Status**: OPEN — sole remaining blocker for compiler_ll emit_meta
  flip, which would close P-LIVE-048 in production and unblock
  Phase 5e.4 (final cleanup of vestigial manifest plumbing).

---

## P-LIVE-057 — A checked-in generated file with no regeneration guard silently rots

- **Discovered**: 2026-08-10, TD-OPT-04.
- **Symptom**: `bootstrap/stage2/src/codegen/enum_registry.vl` is marked
  "AUTO-GENERATED … DO NOT EDIT", is checked in, and had been stale for an
  unknown number of commits. Its header claimed "121 mappings", the file held
  123, and the current sources yield 174.
- **Cost**: 89 of TD-OPT-04's 140 return-ABI mismatches. Worse than the ABI
  bug, `lookup_enum_payload_type` returned `""` cross-module for
  `Expr.Await`, `Expr.Unsafe`, `Expr.Cast`, `TypeExpr.RawPtr`,
  `Decl.ForeignBlock/Feature/Bitfield/Register/Periph` and
  `HirStmt.AwaitPoint/Suspend/Resume/EntrySwitch` — which is precisely the
  match-arm payload resolution the registry exists to provide.
- **Rule**: any checked-in generated file needs either a build-time genrule or
  a test that regenerates and diffs.
- **Status**: **FIXED 2026-08-10.** `gen_enum_types.py` gained `--root` and
  `//bootstrap/stage2:enum_registry_regen_test` regenerates and diffs on every
  `bazel test //bootstrap/...` (rule: `bazel/rules_vela/generated_src_test.bzl`).
  Verified to fail when one entry is removed. Filed as **TD-GEN-01**.
- **Note the class the t941 ratchets could NOT catch**, which is why the diff
  test was required rather than nice-to-have: if a *bare variant* rots out, the
  call emits `ptr` and the declaration `i64` in the same module, so the
  intra-module gate fires. But if a *whole enum* rots out,
  `enum_type_has_payload` goes false and the call site and the declaration
  revert to `i64` **together** — self-consistent in every module, while the
  declaring module still emits `define weak ptr` from the AST. Every t941
  target stays green. `enum_registry.vl` is the only checked-in generated `.vl`
  **source** file in the repo (audited: the other `AUTO-GENERATED` headers are
  repo-rule outputs that are not checked in). **Since TD-OPT-05p phase 1 there
  is a second checked-in generated file, and it is DATA rather than source:**
  `bootstrap/stage2/bridge/codegen/rt_typed_names.generated.tsv`, guarded the
  same way by `//bootstrap/stage2:rt_typed_names_tsv_regen_test`, another
  `vela_generated_src_test` instance. This is the canonical inventory; the copy
  in `docs/stage2/TECH_DEBT.md` points here.
- **Where the AUTO-GENERATED notice lives**, now that there are two and they
  differ: in the **file** for a format that has a comment syntax the consumer
  already parses (`enum_registry.vl`, a `.vl`, which cannot carry it in the
  name); in the **filename**, as a `.generated.` infix, for a data format whose
  parser deliberately has **no** comment branch
  (`rt_typed_names.generated.tsv`). Adding a comment branch purely to carry a
  notice would create the "input I did not understand" branch that lets a gate
  report PASS over a row it dropped — the P-LIVE-075 shape. Either way it is
  the regenerate-and-diff test that actually holds the file, not the notice.
- **Related**: the generator's body matcher was `\{([^}]*)\}`, which truncates
  at the first `}`. That is not a body matcher. Any ad-hoc `.vl` scanner under
  `bazel/rules_vela/` or `scripts/` that uses the same shape has the same bug;
  use a brace-balance scan plus anchored per-line patterns.

## P-LIVE-058 — "Self-consistent" is not "correct", and an intra-module scanner cannot tell the difference

- **Discovered**: 2026-08-10, TD-OPT-04. This is the return-side restatement of the
  lesson TECH_DEBT records as TD-OPT-03's "INVERTED triage".
- **Symptom**: `bridge/codegen/expr_compound.vl::resolve_cross_module_enum`
  emitted `call i64` against `declare i64` against a real
  `define weak ptr @Enum.Variant()`. Because the call and the declaration
  agreed, `check_return_abi.py --glob ... ` reported **zero** mismatches for
  those 51 sites. Fixing only the declaration would have converted them into
  51 *new* mismatches.
- **Rule**: before fixing a declaration family, count the call sites that
  currently **agree with the wrong declaration**. That number is your
  regression risk and it is *not* in the headline count.
  `check_return_abi.py --xmodule` surfaces it as the `call={...}` split.
- **Corollary**: always resolve direction against the real `define`,
  cross-module. `--xmodule` prints a verdict per family for exactly this.

## P-LIVE-059 — A `string`-returning Vela fn compiles to `define i64`, not `define ptr`

- **Discovered**: 2026-08-10, TD-OPT-04, by a worker refusing an incorrect brief.
- **Symptom**: the typed ABI types string *parameters* as `ptr` but lowers a
  `string` **return** to the native integer. So a hand-written `.ll` runtime
  function returning a string (`define ptr @__vela_string_concat`) and a Vela
  function returning `string` (`define i64 @json_build2_finish`) have
  **opposite** authoritative return types while producing an identical
  scanner signature.
- **Consequence**: `__vela_string_*` and `json_*` point in opposite
  directions. For the former the `declare ptr` is right and the call was
  wrong; for the latter the `declare ptr` is the wrong side and the
  `call i64` was already right. Splitting a TD-OPT-04 family on this axis is
  mandatory before choosing a fix direction.
- **Rule**: a source-level extern declaration (`fn f(..) string`, no body) is
  **not** evidence that the declaration is right — it produces
  `declare ptr @f(ptr)` from the caller's view while the real definition is
  `define i64`. Resolve against built artifacts, never source-level decls.

## P-LIVE-060 — `bridge/` and `src/` drift, and the compiler_ll guards measure the *bridge*

- **Discovered**: 2026-08-10, TD-OPT-04.
- **Symptom**: `resolve_cross_module_enum` had a typed-ABI branch in
  `src/codegen/expr_compound.vl` and **none** in its `bridge/` twin.
- **Why it matters**: `compiler_ll` — and therefore `t921_call_abi_compiler_ll`,
  `t931_field_getter_compiler_ll` and `t941_return_abi_compiler_ll` — is
  emitted by `velac2_bootstrap`, whose codegen comes from
  `bridge/codegen/**` per `_BRIDGE_OVERRIDES`. A fix applied only to `src/`
  **moves those guard numbers by zero**; a fix applied only to `bridge/`
  leaves `velac2_self` broken.
- **Rule**: any codegen change to a file listed in `_BRIDGE_OVERRIDES` must be
  checked against its bridge twin. A "which bridge/src pairs have diverged"
  audit would be worth its cost.
- **Extension (2026-08-10, TD-OPT-05): there is a second twin shape, and
  `_BRIDGE_OVERRIDES` does not list it.** A `bridge/` file can twin a `src/`
  file that is in `_SRC_ONLY_EXCLUDES` — i.e. one with *no* counterpart in the
  bridge build at all, so it is by definition absent from `_BRIDGE_OVERRIDES`
  and an audit driven off that list will never see it.
  `bridge/codegen/typed_abi_rt.vl` twins the excluded
  `src/codegen/typed_abi.vl` this way — **since 2026-08-12 (TD-OPT-05m) it is a
  TWO-file twin**: `typed_abi_rt.vl` holds the signature table and
  `bridge/codegen/typed_abi_call.vl` the call-side helpers that twin
  `call_with_actual_fn_type`. So the "both files must cross-reference" rule
  below now needs **four** directed cross-references, not two — a two-file half
  is two twin pairs — and all four exist as of 2026-08-12:
  `src/codegen/typed_abi.vl:524` → `typed_abi_rt.vl`, `:439` → `typed_abi_call.vl`,
  and the reciprocal TWIN blocks in each of those two headers. Review first
  counted three and found the `typed_abi_call.vl` → `src/` direction missing;
  that is the direction that matters, because the bridge is what emits
  `compiler_ll`, so an audit starting from a bridge file must reach the src/
  side. It is worse than an override twin in two
  respects: the pair is invisible to any `_BRIDGE_OVERRIDES`-based check, and
  the two implementations are *deliberately not equivalent* (the bridge's
  registered set is smaller — see P-LIVE-066; the reason stated here until
  2026-08-11, "because the bridge has no Pass 1b", is superseded by TD-OPT-05e
  phase 1, which added one. ~~The set is still smaller, because the surviving
  blocker is disagreeing extern *declarations*, which Pass 1b does not touch~~
  — **superseded again 2026-08-12 (TD-OPT-05e phase 2a): disagreeing
  declarations block `strlen`/`str_eq`/`byte_at`, but they did NOT block
  `slice`, which has one declaration and was registered; its blocker was the
  method lowering path, P-LIVE-072. The set is 51 names since TD-OPT-05e
  phase 2b added `byte_at` (20 ptr / 1 i64 / 30 void), still smaller**),
  so "make them match" is the wrong repair. Both files must carry an explicit
  cross-reference stating why they differ; they now do.

## P-LIVE-061 — `.ll` scanners must strip comments and string-constant payloads

- **Discovered**: 2026-08-10, TD-OPT-04. Same class as the `/* */` block comment
  that broke `check_field_getter.py`.
- **Symptom**: both of these lines make a line-based scanner invent a call
  site against a real `declare`:
  ```llvm
  @.s = private constant [24 x i8] c"  %x = call i64 @f(ptr)\00"
  ; %z = call i64 @f()
  ```
  Reproduced as 2 phantom mismatches. On a **threshold-0** gate that fails the
  build on innocent IR.
  There is a **third** shape, found in review: a metadata string,
  `!0 = !{!"  %x = call i64 @f()"}`. TBAA emission is written but not yet
  switched on and `--emit-debug` already produces `!DI*` nodes, so it is
  reachable soon.
- **Fix**: `strip_ir_noise` in `scripts/check_call_abi.py`, shared by
  `check_return_abi.py`. Blank `c"..."` and `!"..."` payloads, then truncate at
  the first `;` **outside** a quoted identifier — LLVM permits `@"Type.Void"`,
  so a naive `line.split(';')[0]` corrupts those.
- **The `c"` pattern needs a lookbehind.** `c"(?:[^"\\]|\\.)*"` also matches
  starting at the `c` *inside* a quoted identifier that ends in `c`:
  `@"Foo.alloc"(ptr @"g")` collapsed two operands into one, silently dropping a
  real parameter mismatch. An earlier version of this entry claimed "LLVM always
  prefixes a string constant with `c`, so this cannot eat a quoted identifier" —
  **that was false.** Correct pattern: `(?<![\w$.])c"..."`.
- **Rule**: every threshold-0 gate needs a self-test containing a
  false-positive fixture — **and the fixture must actually distinguish the fix
  from the bug.** The first `quoted_identifier` case here was vacuous:
  `DEF_RE`/`CALL_RE` are `@([\w.$]+)` and cannot match `@"Type.Void"` at all,
  so it passed with the naive stripper too. The case that works uses a quoted
  *local* name containing `;` (`%"a;b" = call i64 @f()`), and
  `check_return_abi_selftest.py` now asserts `strip_ir_noise` directly plus a
  meta-assertion that the naive version fails it.

## P-LIVE-062 — LLVM 22 normalises `i8*` to `ptr`, so typed pointers are not a mismatch

- **Discovered**: 2026-08-10, TD-OPT-04.
- **Symptom**: TD-OPT-04's opening notes listed a 15-site `malloc` family
  ("declared `i8*`, called as `ptr`"). It does not exist. `llvm-as` accepts
  `declare i8* @malloc(i64)` and `llvm-dis` prints it back as
  `declare ptr @malloc(i64)` — verified directly.
- **Rule**: normalise a trailing `*` to `ptr` before comparing LLVM types, and
  do not trust an ad-hoc `grep` for ABI counts. Two of the six families in
  TD-OPT-04's original table were measurement artifacts.

## P-LIVE-063 — LTO heals a wrong-`declare` family only when the call sites already agree with the `define`; otherwise it exposes it, massively

- **Discovered**: 2026-08-10, TD-OPT-04. First stated as the flat generalisation
  "for a return-side declaration bug LTO *heals* rather than exposes", which
  **review measured and refuted**. Recorded here in corrected form because the
  narrow claim is true and useful and the general one is dangerous.
- **True, narrow**: `llvm-link` discards a `declare` when a `define` of the
  same symbol is in the link. So for the **cross-module payload-enum ctor**
  family, where the call sites were *already* `ptr` and only the `declare` was
  wrong, linking removes the disagreement. Measured on
  `types_types.ll + types_builtin.ll`: 0 after linking, before and after the
  fix.
- **False, general**: for a family whose **call sites** are the wrong side,
  linking does exactly what the standard LTO argument says. Measured over the
  production post-injection set (`injected_ll`, one linked module):

  | `injected_ll`, 362 modules | per-module | linked |
  |---|---|---|
  | intra-module return mismatches | **0** | **6355** |

  `ptr_vs_int` 5294, `void_vs_value` 963 (**not coercible at all**),
  `int_width` 98. Largest: `__vela_string_concat` 3735,
  `__vela_i64_to_string` 768, `slice` 377, all `declared=ptr called=i64`; then
  `eprintln` 290 and `eprint` 180, `declared=void called=i64`.
- **CORRECTION (2026-08-10)**: an earlier version of this entry named `free` as a
  top family of the 6355, with `253 free declared=void called=i64`. That was an
  **input-order artefact of the 6598 measurement below, not a family.** Of the
  362 modules, 15 declare `i64 @free(i64)` and 5 declare `void @free(ptr)`. In
  bazel's declared order the `i64` one survives the link, so the 253
  `call i64 @free(...)` **match** their callee and are not mismatches at all;
  only the 8 `call void @free(...)` are, and they sit in `void_vs_value`.
  Alphabetically the `void` declaration survives and all 253 flip. This is the
  sharpest available illustration of the "name the ORDER" rule below.
- **Why per-module is 0 on both sets**: this is not one module contradicting
  itself, it is *different modules disagreeing with each other* about the same
  symbol. Invisible to every per-module scan by construction. Now guarded by
  `//bootstrap/stage2:t941_return_abi_linked` (`link = True`) so the number is
  ratcheted rather than rediscovered.
- **Name the set AND THE ORDER you linked.** Naming the set is not enough:
  `llvm-link` keeps the *first* definition it encounters, so which side of a
  disagreement survives depends on argument order. Over the **identical 362
  files** of `injected_ll`:

  | order | result |
  |---|---|
  | bazel's declared order (compiler modules first) | **6355** |
  | alphabetical glob order (`stdlib0/*` first) | **6598** |

  Both are legitimate; neither is a regression against the other. The guard
  pins bazel's order, so re-measure by re-running the target, not by globbing
  `bazel-bin`.

  Two further traps in the same area: `injected_ll` (362) **already contains**
  `runtime_ll` (46), so adding `runtime_ll` to a link duplicates them and
  `stdlib0/runtime/entry.ll` — the only module defining `@main` — collides with
  itself (`Linking globals named 'main': symbol multiply defined!`); and
  `compiler_ll` (316, pre-injection) cannot be linked at all
  (`Linking globals named 'ICMP_SLT': symbol multiply defined!`).
  An earlier version of this entry attributed the 6355/6598 difference to the
  file set and the `main` collision to "per-platform crt0 entry points". Both
  were wrong.
- **Rule**: never present a per-module 0 as "this program's return ABI is
  clean", and never restate "LTO heals" without saying *which side the call
  sites were on*.
- **Status**: the 6355 are real and pre-date TD-OPT-04. Root cause:
  `velac2`'s own IR is emitted by `velac2_bootstrap`, whose sources exclude
  `src/codegen/typed_abi.vl`, so the bridge compiler never ran
  `register_runtime_typed_fns` — there was no Pass 1c in the bridge at all.
  Filed as **TD-OPT-05**; **PARTIALLY CLOSED 2026-08-10, 6355 → 1552** by
  `bridge/codegen/typed_abi_rt.vl` (19 verified runtime names, 4844 call sites
  over 17 symbols), then **→ 663 on 2026-08-11 by TD-OPT-05c** (a void half of
  the same table, 30 more names, plus `rt_call_name` at all six lowering sites;
  889 of the 963 `void_vs_value` sites). Whole-program parameters followed:
  11627 → 3580 → **2800**. The parenthetical "(velac1 cannot compile it)" that
  used to appear here was **unsupported** — see **P-LIVE-065**.

## P-LIVE-064 — `call_with_actual_fn_type` / `ctx_call_declared` adopt the declaration, so only use them when it is authoritative

- **Discovered**: 2026-08-10, TD-OPT-04.
- **Symptom**: both helpers read the callee's declared signature via
  `LLVMGlobalGetValueType` and call through it. If the declaration is the
  wrong side, they propagate the error into the call **and hide it from the
  intra-module scanner** — a green ratchet over a worse program.
- **Rule**: confirm the declaration against the real `define` before routing a
  call site through either helper. This is why
  `json_serialize.vl::emit_json_serialize` deliberately does **not** use
  `ctx_call_declared` and carries a comment saying so.
- **Minor**: `call_with_actual_fn_type` discards the caller's value name
  (always `"call"`). Harmless, but an IR-text golden test comparing SSA names
  would break.
- **A NAMED VOID CALL IS INVALID IR, and nothing in the pipeline guards it.**
  `call_with_actual_fn_type` handles a `void` return in **two** places
  (`src/codegen/expr_calls.vl:993-1002`): it returns a constant 0 *and* it sets
  `call_name = ""`. The second half is easy to miss when porting — the bridge's
  first cut of `rt_declared_ret_ty` whitelisted `ctx.ty_void` while every caller
  still passed `"call"`/`"concat"`/`"istr"`. `vela_build_call`
  (`runtime/llvm_shims.ll`, its `cdone:`/`emit:` and `plain:` blocks) forwards
  `%nm` to `LLVMBuildCall2` with **no void guard**, so the result is
  `%call = call void @f()`: `llvm-as` rejects it (*instructions returning void
  cannot have a name*) and an assertions-ON LLVM aborts. On LLVM 22.1.3 with
  assertions OFF it is emitted silently and only fails when something re-parses
  the module. It was unreachable in the bridge only by accident — 0
  `declare void` in `compiler_ll`'s 316 modules — but `auto_declare_fn`
  (`bridge/codegen/expr_calls.vl:409-414`) emits straight from the fn-type
  registry, and `build_and_register_typed_fn_type` (`bridge/codegen/decl.vl:231-238`)
  *does* register `void` fn types (`var typed_ret = ctx.ty_void` when there is no
  return annotation); only `get_or_declare_fn`'s
  `LLVMGetNamedFunction` short-circuit keeps it out, and **adding a bridge
  Pass 1b arms it.** Rule: if you widen a return-type whitelist to include
  `void`, you must thread an empty value name through every call site in the same
  change.
- **Update 2026-08-11 (TD-OPT-05c): the rule was followed; the supporting fact
  above has rotted and is kept only for the history.** `compiler_ll` now has
  **9480** `declare void`, not 0 — exactly the 30 names of Pass 1c's void half,
  316 modules each. `rt_call_name` (`bridge/codegen/typed_abi_call.vl` since
  TD-OPT-05m; it was `typed_abi_rt.vl` when this was written) supplies
  the empty name at all six `rt_declared_ret_ty` call sites — **eight in seven
  functions since TD-OPT-05n added the method path**; the census is in that
  file's PRECONDITION block — and `void` joined
  the whitelist **in the same change**, which is what this bullet asked for.
  What did NOT change is the `auto_declare_fn` /
  `build_and_register_typed_fn_type` path: it still never fires, and a bridge
  Pass 1b (TD-OPT-05e) still arms it — but its failure mode is now WORSE, not
  better. Before 05c a stray `void` declaration fell back to `i64` and produced
  a countable ABI mismatch; now it produces `call void` plus a constant zero,
  i.e. a **silently discarded return value**. Re-read this bullet before
  landing Pass 1b. See also **P-LIVE-070** for why "the build was green" is not
  evidence that any of this is right.

## P-LIVE-065 — "velac1 cannot compile `src/codegen/typed_abi.vl`" was never established, and the real blockers are link-level

- **Discovered**: 2026-08-10, TD-OPT-05.
- **Scope**: velac1 bootstrap (the `bridge/` path only).
- **Symptom**: the claim was stated as fact, and **no file in the repo named a
  single blocking language feature.** It cost the bridge its entire Pass 1c and,
  through that, 6355 whole-program return-ABI mismatches. The carriers, grepped
  at `481c706` (all four now corrected):
  1. `bootstrap/stage2/BUILD.bazel:30-32` — the file header's
     `src/-only files excluded from bridge build (velac1 can't compile):` list,
     which named `codegen/typed_abi.vl` explicitly. The most visible one, and it
     sat ~110 lines above the code that refutes it.
  2. `bootstrap/stage2/BUILD.bazel:137` — the `_SRC_ONLY_EXCLUDES` header,
     `Files only in src/ that velac1 cannot compile`.
  3. `bootstrap/stage2/BUILD.bazel:10-12` — `bridge/ contains ONLY the files
     where src/ uses features that velac1 cannot compile`.
  4. `docs/stage2/TECH_DEBT.md` TD-OPT-05, `(velac1 cannot compile it — see
     _SRC_ONLY_EXCLUDES)`, and `P-LIVE-063` above, `(velac1 cannot compile it)`.
- **CORRECTION to this entry's own first draft**: it cited `NEXT_SESSION.md:169`
  as a carrier. **It is not.** That line reads only "whose sources exclude
  `src/codegen/typed_abi.vl`", which is a true statement about the build.
  `docs/stage2/BRIDGE_ELIMINATION.md:15` does say "velac1 cannot compile them
  correctly", but scoped to the bridge's **override** files, where the claim *is*
  supported by that document's own §29-37. In an entry whose thesis is that an
  exclusion-list entry is a load-bearing claim, overclaiming how widely the claim
  is asserted is exactly the wrong error.
- **Archaeology**: `src/codegen/typed_abi.vl` was created in `cbc3e6c` in `src/`
  only, at a time when the velac1-compatible sources lived in a separate `seed/`
  tree that never contained it. The `_SRC_ONLY_EXCLUDES` entry was added later
  in `01f356e` with no supporting evidence. velac1 was never given the file, so
  "cannot compile" was never tested.
- **The four real blockers** (all link-level or miscompile, none a parser gap):
  1. `codegen_target_ptr_bits` (`typed_abi.vl:362`) is defined only in
     `src/codegen/codegen_helpers.vl`, itself excluded → undefined symbol.
  2. `call_with_actual_fn_type` (`typed_abi.vl:443`) is defined only in
     `src/codegen/expr_calls.vl`, which `bridge/codegen/expr_calls.vl` overrides
     without providing it → undefined symbol.
  3. `typed_abi.vl:295` is `ctx.enum_type_names[i] == name`. velac1's
     `infer_expr_value_kind()` returns `"i64"` for `Expr.Index`, so this
     compiles to a **pointer** comparison and is silently always false. Use
     `str_eq(..)` (see `docs/stage2/BRIDGE_ELIMINATION.md:29-37`).
  4. `typed_abi.vl:378` (`ctx_coerce_args`) takes **and returns** `List<u64>` by
     value; the bridge only ever uses `List<u64>` as a local.
- **Rule**: an exclusion list entry is a load-bearing claim about the compiler.
  Record *which* construct blocks the file, or the exclusion becomes permanent
  by default and nobody can cost it. All four blockers above look tractable, so
  the file may well be portable — but that is a separate task from TD-OPT-05.
- **Status**: partially routed around. `bridge/codegen/typed_abi_rt.vl` supplies
  a restricted, verified subset of `register_runtime_typed_fns` — **49 names as
  of 2026-08-11**: 19 ptr-returning (TD-OPT-05) plus 30 void-returning
  (TD-OPT-05c). The prefix rule is *no longer* `__vela_*` / `vela_*` /
  `fmt_*_str` only: `__libc_exit` and the four bare io names
  (`print`/`println`/`eprint`/`eprintln`) are in it too — see P-LIVE-066 for the
  extra criterion that buys. Blockers (1) and (2) are sidestepped rather than
  solved: `rt_result_to_native` covers only the *return* half of
  `call_with_actual_fn_type` (`vela_build_call` already does the argument half),
  and `codegen_target_ptr_bits` is not needed at all because the bridge's native
  integer is the fixed `ctx.ty_i64`. 6355 → 1552 → **663**.

## P-LIVE-066 — the bridge has no Pass 1b, so `src/`'s "user definition wins" guard does not transfer

> **TITLE SUPERSEDED 2026-08-11 by TD-OPT-05e phase 1. The bridge now HAS a Pass
> 1b** (`bootstrap/stage2/bridge/codegen/local_fn_defs.vl`,
> `collect_local_fn_defs`), wired at the `register_runtime_typed_fns_bridge`
> call site and threaded to `rt_declare` as `local_defs`.
> **CORRECTED 2026-08-11 (TD-OPT-05h): "wired at BOTH call sites in
> `bridge/codegen/codegen.vl`" — as this read until then — is now wrong in both
> halves.** There is exactly ONE wiring point, and it is in the new
> `bridge/codegen/codegen_passes.vl`. The second site was the duplicate pass
> sequence inside `codegen_file`, which had zero callers in the bridge source set
> and was deleted (TD-OPT-05g). Anywhere in this file or in `docs/stage2/` that
> still says "both call sites" or "both wiring points", read it as pre-05h.
> Read the title and the "Detail" section below in the past tense.
> Three things this does **not** change, because getting any of them wrong
> re-opens the whole of TD-OPT-05:
> 1. It is **not** a port of `pre_register_fn_types`. It collects LLVM symbol
>    names of bodied top-level `Decl.Fn`s and writes nothing into any
>    `CodegenCtx` registry, so it does **not** arm the `auto_declare_fn` /
>    `build_and_register_typed_fn_type` path that **P-LIVE-064**'s last bullet
>    says "adding a bridge Pass 1b arms". That warning is still correct — for a
>    *registering* Pass 1b, which this is not.
> 2. It covers **bodied definitions only**, never extern declarations. Pass 1c
>    exists to override those, so criterion (c) of P-LIVE-066's own 2026-08-11
>    update — every extern declaration in the whole set agrees on the return
>    type — is still **required** for every non-prefix-reserved name.
> 3. The registered set is **unchanged**: still exactly 49 names.
>
> **THIRD LAYER, 2026-08-12 (TD-OPT-05n + TD-OPT-05e phase 2a). Point 3 is now
> false and, more importantly, the 2026-08-11 update's own conclusion was wrong.**
> The table is **50 names** (20 ptr / 30 void): `slice` is registered, and it is
> the first BARE, non-prefix-reserved entry outside TD-OPT-05c's four io names.
> The update above says the surviving blocker is criterion (c), "every extern
> declaration in the whole set agrees on the return type". **`slice` passes (c)**
> — it has exactly ONE declaration, and one declaration cannot disagree with
> itself; the claim conflated declaration-vs-**table** with
> declaration-vs-**declaration**. Its real blocker was the **method lowering
> path** (`s.slice(a, b)` → `codegen_method_call`, which never consulted
> `rt_declared_ret_ty`), fixed separately by **TD-OPT-05n**. Criterion (c) is
> still required for a name whose declarations genuinely disagree — `strlen`
> 56/5, `str_eq` 11/17, `byte_at` 45/8 — but it was never what held `slice`.
> **The generalisable lesson is P-LIVE-072: classify by lowering path first.**
>
> **FOURTH LAYER, 2026-08-12 (TD-OPT-05e PHASE 2B). The table is 51 names
> (20 ptr / 1 i64 / 30 void): `byte_at` is registered, and the `byte_at 45/8` in
> the sentence above is WRONG in the same way the `slice` claim was, for a new
> reason.** It is not a disagreement at all: `resolve_vela_to_llvm_type` maps
> `i64` and `u64` to the same `ty_i64`, so all 53 declarations agree once
> normalised, and every one of the 127 `declare`s the bridge emits for the name
> is byte-identical. Strike `byte_at` from that list; **`str_eq` 11/17 stands,
> because `bool` is `ty_i1` and that IS a different LLVM type**, and `strlen`
> 61/5 is the same shape as `byte_at` and has not been re-measured. Full
> statement in **P-LIVE-074**.
>
> **FIFTH LAYER, 2026-08-12 (phase 2c): `str_eq`'s (c) failure is real, still,
> and IRRELEVANT — the name must never be registered, and every argument in this
> entry, in all four layers, is about whether a bare name CAN be registered while
> none asks whether it HELPS.** It contributes **0** to both ratchets and an entry
> is a +3942-site regression. **P-LIVE-077** below is canonical. `byte_at` is also the first table entry whose
> criterion (c) is MACHINE-CHECKED -- what this entry's 05c update demanded and
> `slice` never got -- because `check_rt_typed_names.py` now compares declared
> return types for every kind except `ptr`. And widening it to that kind exposed
> a fail-open hole in the gate itself: **P-LIVE-075**.
>
> **And the counter-example list below is now measurably wrong about which names
> it applies to.** Re-measured with `check_rt_typed_names.py`'s own classifier
> over the 387 files `//bootstrap/stage2:rt_typed_names_test` scanned at that
> date (**389 since TD-OPT-05h added `bridge/codegen/codegen_passes.vl` and
> TD-OPT-05m added `bridge/codegen/typed_abi_call.vl`; neither declares or
> defines a table name, so every figure below stands as measured**), against the
> real `define`s in `//bootstrap/stage2:injected_ll`:
> `slice` has **0** bodied `.vl` definitions (one `define ptr @slice(ptr,i64,i64)`)
> and `byte_at` **0** (one `define i64 @byte_at(ptr,i64)`) — both were blocked by
> *declarations*, which is Pass 1c's job, not by anything a Pass 1b sees.
> `len`'s single hit is a **false positive**: `src/diagnostic/diagnostic.vl:99`
> is a struct-body method mangling to `DiagnosticList.len`. The only name in the
> list this entry gets right is **`str_eq`**, which `types/types.vl:85` really
> does define. `len` additionally has **two** `define`s in the link disagreeing
> on the parameter type (`i64 @len(ptr)`, `weak i64 @len(i64)`), which no
> declaration table can resolve without naming the link order (P-LIVE-063).
> The lesson generalises: "would shadow real user code" is a claim about a
> *definition*, and this entry asserted it for a list assembled from
> declarations. Split the two before quoting either.

- **Discovered**: 2026-08-10, TD-OPT-05.
- **Scope**: velac1 bootstrap (`bridge/codegen/**`).
- **Symptom**: none observed — this is the reason a tempting change was **not**
  made, recorded so the next worker does not make it.
- **Detail**: `src/codegen/typed_abi.vl`'s `register_rt1/2/3` all open with
  `if ctx.lookup_fn_type(name) != 0 { return }`. That reads as "never shadow a
  user definition", and in `src/` it is, because `pre_register_fn_types`
  (Pass 1b, `src/codegen/codegen_helpers.vl`) has already registered every fn in
  the file. **`bridge/codegen/codegen.vl` has no Pass 1b at all** — it goes
  straight from the Pass 1 enum-tag scan to Pass 1d
  `pre_register_payload_enum_types`. So in the bridge the guard only catches
  payload-enum ctors, and copying `register_runtime_typed_fns` wholesale would
  register the bare names `len`, `slice`, `eq`, `is_empty`, `str_eq`, `strlen`
  and `byte_at` over real user code. Verified inconsistencies that would be
  silently resolved the wrong way, counted over `bootstrap/stage2/src/**.vl`:
  `strlen` is declared **`-> u64` in 56 files and `-> i64` in 5** —
  `checker/tier_gate.vl:16`, `runtime/alloc/arena_ops.vl:11`,
  `parser/decl_annotations.vl:18`, `stdlib/encoding/json/emit_v2.vl:12`,
  `stdlib/dual_buffer.vl:24`. (**CORRECTION**: the first draft of this entry said
  "`-> u64` in ~30 files" and listed only four `-> i64` files, omitting
  `emit_v2.vl:12`. A `-> u64`/`-> i64` count of 61/5 also appeared in review;
  61 is the figure for `src/` **plus** `bridge/`: the bridge adds 5
  (`expr.vl:70`, `expr_calls.vl:68`, `expr_compound.vl:75`, `expr_match.vl:68`,
  `expr_strings.vl:68`), and 56 + 5 = 61. Bridge decls are not candidates for
  shadowing. The `src/`-only figure, 56, is the relevant one.)
  Also `types/types.vl:85` *defines* `pub fn str_eq(..) bool`; `lsp/resolve.vl:16`
  declares `fn slice(s: string, start: i64, end: i64) string`.
- **Rule**: when porting a `src/` pass to `bridge/`, list the passes it depends
  on and check each one exists in the bridge. `src/codegen/codegen_helpers.vl`
  has Pass 0, 1, 1b, 1c, 1d, 1e, 1f, 1g, 2 and 3 — **there is no Pass 1a; an
  earlier version of this entry invented one, and a second version then omitted
  Pass 0 (`fa_prescan_module_consts`, `codegen_helpers.vl:95`).**
  `bridge/codegen/codegen.vl` implements Pass 1, Pass 1c (new), Pass 1d and
  Pass 2; **0, 1e, 1f, 1g and 3 have no bridge counterpart.**
  (Two updates since: 1b landed as `bridge/codegen/local_fn_defs.vl`
  (TD-OPT-05e phase 1), and **the whole sequence moved out of
  `bridge/codegen/codegen.vl` into `bridge/codegen/codegen_passes.vl` on
  2026-08-11, TD-OPT-05h** — `codegen.vl` is now `CodegenCtx` and nothing else.
  An earlier revision of this line also listed 1b as missing.)
- **Update 2026-08-11 (TD-OPT-05c): a bare name CAN be registered without Pass
  1b — but only under a third criterion, and only with a gate enforcing it.**
  This entry's examples (`len`, `slice`, `eq`, `is_empty`, `str_eq`, `strlen`,
  `byte_at`) are all still excluded and the reasoning above is unchanged; what
  the entry did not say is *what would make a bare name safe*. TD-OPT-05c
  registered four — `print`, `println`, `eprint`, `eprintln` — on this basis:
  (a) no bodied definition anywhere the bridge is handed source; (b) the real
  `define` read off the built artifact; and **(c) every extern declaration of
  the name in that whole set agrees on the return type**. It is (c) that
  substitutes for the missing Pass 1b, and it is exactly the criterion `slice`
  and `strlen` fail — which is why the counter-examples above are still
  counter-examples. (c) is only trustworthy because it is machine-checked on
  every build by `//bootstrap/stage2:rt_typed_names_test`; without that gate it
  is a hand audit that rots on the next commit, so do not apply this update to
  a new name without extending the gate's coverage to it.

## P-LIVE-067 — registering a typed signature is not enough: `codegen_fn_decl` re-declares from the extern decl

- **Discovered**: 2026-08-10, TD-OPT-05.
- **Scope**: velac1 bootstrap (`bridge/codegen/**`).
- **Symptom**: a Pass-1c `ctx.register_fn_type("vela_str_concat3", ptr(ptr,ptr,ptr))`
  had **zero** effect on the emitted declaration in every module that mattered.
- **Root cause**: `auto_declare_fn` consults `ctx.lookup_fn_type`, but
  `codegen_fn_decl` (`bridge/codegen/decl.vl:105-136`) does not — it builds the
  type with `make_fn_type_all_i64` and only checks `LLVMGetNamedFunction`. A
  source-level extern decl (`fn vela_str_concat3(a: string, b: string, c: string) string`)
  near the top of the file therefore wins the race and emits
  `declare i64 @vela_str_concat3(i64, i64, i64)`. Measured: **100%** of the
  `vela_str_concat3`, `__vela_page_alloc`, `__vela_get_arg_cstr` and
  `fmt_*_str` call sites in `compiler_ll` are in such modules, as are 506 of
  `__vela_string_concat`'s 3764 and 162 of `__vela_i64_to_string`'s 773.
- **Workaround**: Pass 1c must **emit** the declaration (`LLVMAddFunction`), not
  merely register the type, so `codegen_fn_decl` takes its `existing != 0` path.
  See `bridge/codegen/typed_abi_rt.vl::rt_declare`.
- **Corollary**: do **not** "fix" this by making `codegen_fn_decl`'s no-body path
  use `lookup_fn_type` generally. `build_and_register_typed_fn_type` runs at
  `decl.vl:129`, i.e. immediately before, so that would type **every** extern
  declaration in the bridge — including `fn f(..) string`, which would emit
  `declare ptr @f(ptr)` against the real `define i64 @f(i64)` that velac2
  produces for a `string` return (P-LIVE-059). Net effect: many *new*
  mismatches.

## P-LIVE-068 — `//bootstrap/tests:t524_executor_mt` is flaky and is not in the recorded baseline

- **Discovered**: 2026-08-10, TD-OPT-05 verification.
- **Scope**: test infrastructure, not a compiler bug.
- **Symptom**: `t524_stress_10k_8workers` prints e.g. `stress spawned: 9702`
  where the `// EXPECT:` line says `10000`, and the run fails. It appears as a
  single new entry when diffing a full-suite failure list, which reads as a
  regression.
- **Root cause**: the test spawns 10000 tasks into an executor slot ring while 8
  worker threads drain it. `executor_mt_spawn` returns 0 when the ring reports
  full, and the test counts only non-zero returns, so the expected count is
  scheduling-dependent. Nothing about it is deterministic.
- **Measured** (15 `--nocache_test_results` runs each, same machine):
  | tree | pass | fail |
  |---|---|---|
  | `481c706` (baseline, in a clean `git worktree`) | 8 | 7 |
  | `481c706` + TD-OPT-05 | 10 | 5 |
- **Rule**: when a full-suite diff shows one new failure, re-run it N times in
  **both** trees before calling it a regression — and use `git worktree` rather
  than `git stash` so an unrelated pre-existing stash is never disturbed. Also
  note `t386_net_basic` (a real network test) flips the other way and can
  *disappear* from the failure list.
- **AND THE BASELINE FILE ITSELF IS A SHARED, UNOWNED PATH. Hit 2026-08-12,
  TD-OPT-05e phase 2b re-verification.** The standard recipe writes the baseline
  list to `/tmp/before.txt`. That path belongs to nobody, so a *concurrent* run
  of the same recipe — a reviewer re-deriving the numbers, another agent, a
  second terminal — silently overwrites it, and the final
  `diff /tmp/before.txt /tmp/after.txt` then compares against **someone else's
  run**. Observed exactly that: the file's mtime moved mid-session and it gained a
  38th entry, `t524_executor_mt`, making the diff read
  `6d5 < //bootstrap/tests:t524_executor_mt` — i.e. superficially like this change
  had *fixed* a test, and in the other flake direction it would have read like a
  regression. Resolved by regenerating the baseline from the **saved full log**
  (`grep -E '^//.*(FAILED|NO STATUS|TIMEOUT)' before_full.log | sed 's/ .*//' |
  sort -u`), which gave the original 37 and an empty diff; `t524_executor_mt` was
  `PASSED` in that log, and re-measured 8 times on the post-change tree it is
  **5 pass / 3 fail**, squarely in this entry's recorded band.
- **Rule**: keep the full `bazel test` **log**, not just the derived list, and
  regenerate the list from it at diff time. The log is the evidence; a derived
  file in `/tmp` is a cache with no owner. Prefer a session-unique directory
  (`mktemp -d`) over a fixed `/tmp` name for anything a later step compares
  against.
- **Fix path**: either tag `t524_executor_mt` `flaky = True`, or change the
  stress case to assert `spawned == completed` and `active == 0` rather than a
  fixed spawn count.

## P-LIVE-069 — a source-scanning guard must be given the exact list the compiler compiles, and a permanently-red guard is worse than none

- **Discovered**: 2026-08-10, TD-OPT-05f. **Third occurrence of this class** —
  the first two, struct-lit and field-getter, both landed in `cfb197d`
  (`stage2/m1: TD-STRUCT-01/TD-FIELD-01 — static guards and their self-tests`)
  and are named below.
- **Scope**: build-graph / guard infrastructure. Applies to a check that
  derives a **link-level** invariant from `.vl` source — today
  `pub_fn_dup_test` and `vela_field_getter_test`'s `srcs`. It does **not**
  apply to every guard with a `srcs` glob; see *"When a superset IS correct"*
  below, which is the part that is easy to over-apply.
- **Symptom**: `//bootstrap/stage2:pub_fn_no_new_dupes_test` **failed at
  `cedcd0b`** — it was one of the 38 recorded baseline failures — reporting 16
  `pub fn` collisions of which **all 16 were false positives**:
  ```
  json_extract_string, json_parse_value_at, json_skip_array, json_skip_object,
  tui_backend_{clear,flush,has_colors,init,move_cursor,print,print_at,
               read_key,set_attr,set_color,shutdown,size}
  ```
- **Root cause**: the rule was `srcs = glob(["src/**/*.vl"])`, i.e. the **union**
  of the source tree, while the compiler's actual compilation unit is
  `_COMPILER_LL_SRCS`. Both families are *mutually exclusive by construction* in
  that unit:
  - the 12 `tui_backend_*` are defined in `src/stdlib/tui/backend_ansi.vl` **and**
    `src/stdlib/tui/backend_ncurses.vl`, and `_COMPILER_LL_SRCS` **excludes
    both** — neither file is compiled, so there is not even one symbol;
  - the 4 `json_*` are defined in `tier1/`, `tier2/` and `tier3/parse.vl`, of
    which `_JSON_TIER_EXCLUDE` drops all and `_JSON_TIER_SRCS` adds back
    **exactly one**.
  A union scan cannot see either exclusion, so it manufactures a collision out
  of two files that never coexist.
- **The general rule**: the question "do two definitions collide at link time?"
  is only well posed against **one link**. Give a source-scanning guard the same
  list the `vela_library` it is guarding is built from — `_COMPILER_LL_SRCS` for
  the velac2 unit, `_BRIDGE_SRCS` for the velac1 bootstrap unit — and add a
  *second target* for the second unit rather than unioning the two. A union is
  not "the same check, only stronger": it is a different and wrong question. It
  can be wrong in **both** directions:
  - **false positive** (this entry, and `struct_lit_layout_bridge_test`): two
    files that are never linked together are reported as colliding;
  - **false negative** (`t931_field_getter_compiler_ll`, commit `cfb197d`): a
    name with two declared return types is *skipped*, so unioning `src/` with
    `bridge/` silently **weakens** the check on exactly the overridden codegen
    files the hazard lives in.
- **When a superset IS correct — read this before "fixing" the next glob.** The
  rule above is about *which* guards, not *all* guards. The discriminator is the
  guard's invariant, and it is already written down in `BUILD.bazel` next to the
  three targets it exempts:
  | the invariant is… | source set | why |
  |---|---|---|
  | **one link** — "do two definitions collide?" (`pub_fn_dup_test`) | **exact** `vela_library` unit | a collision only exists inside a link; a union invents them |
  | **attributing emitted IR back to source** (`vela_field_getter_test`) | **exact** unit that produced the `.ll` | a wider list resolves a name to the wrong declaration and silently skips or mis-answers |
  | **per-file self-consistency** (`vela_struct_lit_test`'s src-side target) | **superset is strictly better** | a struct literal must agree with the declaration it names regardless of which unit either lands in — `struct_lit_layout_test` argues exactly this in-file |
  | **`srcs` mirror a generator's own inputs** (`vela_generated_src_test`) | **whatever the generator reads**, i.e. `glob(["src/**/*.vl"])` | `enum_registry_regen_test`'s own comment: *"If this list drifts from the generator's own glob the test passes while the tree has moved."* Narrowing it to `_COMPILER_LL_SRCS` reintroduces the exact rot **TD-GEN-01** exists to stop |
  | **"anywhere the compiler is HANDED source"** (`vela_rt_typed_names_test`, added 2026-08-11) | **union of every `compiler = ":velac2_bootstrap"` input**, i.e. `glob(["src/**", "bridge/**", "runtime/**"])` | the invariant is about the compiler's *inputs*, not about any one link. There are **six** such lists and they drift independently; the first draft of this glob named four and omitted `runtime/**`, which is where `runtime/process_ffi_shims_*.vl:28` declares a registered table name. Note this row is only fail-closed for the *definition* half — a stray **declaration** in a never-compiled file could still false-positive, which is the ordinary P-LIVE-069 class. 35 of the 344 scanned void declarations are from such files today (25 bridge/, 7 src/ = 6 tui/\* + tier0, 3 the unpicked `process_ffi_shims_*` variants) and all agree; if one ever disagrees, narrow the glob rather than widen the table |
  So `struct_lit_layout_test` and `enum_registry_regen_test` keep
  `glob(["src/**/*.vl"])` **deliberately**, and narrowing either is a
  regression, not an application of this pitfall. Note the split inside one
  rule family: `struct_lit_layout_test` (src, superset, self-consistency) and
  `struct_lit_layout_bridge_test` (exact `_BRIDGE_SRCS`, because the bridge's
  *overrides* make the union manufacture duplicate declarations). Ask what the
  guard asserts before you touch its `srcs`.
- **`srcs` IS NOT THE ONLY PER-UNIT AXIS. Added 2026-08-12 out of TD-GUARD-02,
  where the same checker over the same list needed a different PREMISE for each
  unit.** `check_struct_lit.py` exempts a literal whose struct is declared in
  the same file, because velac2's Pass 1g registers every declaration before
  Pass 2 lowers anything. The bridge unit **has no Pass 1g** —
  `src/codegen/codegen_helpers.vl` is in `_SRC_ONLY_EXCLUDES`, i.e. *excluded*,
  not *overridden*, so nothing is inherited from it (`nm velac2_bootstrap` has
  no `_pre_register_struct_fields`) — so there only a declaration lexically
  *above* the literal has been registered when the literal is lowered. Same
  checker, same `srcs` policy (per-file self-consistency, superset fine),
  **different premise**, and the fix is a per-target switch
  (`same_file = "decl-above"` on the bridge instance), not a different source
  list. When auditing a guard, ask both questions: *which files*, and *which of
  the unit's compiler passes it is assuming*. The second is invisible in the
  BUILD file unless someone writes it down.
- **`bazel query 'labels(srcs, …)'` OVER-COUNTS A `select()`-BEARING `srcs`, and
  every glob size in this workstream came from that query. Measured 2026-08-12
  (TD-GUARD-02).** For `//bootstrap/stage2:struct_lit_layout_bridge_test` the
  query answers **299** and the target actually scans **289**: the difference is
  exactly the 10 json-tier alternates, because `bazel query` unions every branch
  of a `select()` while the configured target takes one. It is **specific to
  `select()`** — the src-side twin answers **338** either way, its `srcs`
  being a plain `glob`. Read a rule's real input count off the artifact it writes (here
  `bazel-bin/…/struct_lit_layout_bridge_test_vls.txt`, or the `files scanned:`
  line in its own log), not off a query. This is the same "the union is a
  different question" failure as the rest of this entry, one layer down in the
  tooling, and it is silent: both numbers look plausible and neither is flagged.
- **Prior instances**: the struct-literal checker and the field-getter guard,
  both `cfb197d`. `docs/stage2/NEXT_SESSION.md`
  §6 already says *"Prefer the bazel targets: they scan src/ and the
  `_BRIDGE_SRCS` set separately, which is what the compiler actually compiles.
  Scanning the union by hand invents a duplicate declaration for every
  bridge-overridden struct."* `struct_lit_layout_test` + `struct_lit_layout_bridge_test`
  are the pattern; `pub_fn_no_new_dupes_test` + `pub_fn_no_new_dupes_bridge_test`
  now follow it. **The advice existed and was not applied to the neighbouring
  guard** — when you fix a guard's source set, grep for every other rule in the
  same BUILD file that takes a `srcs` glob, then run each one through the
  discriminator table above. Two of them come out as *correct supersets*.
- **A permanently-red guard is worse than no guard.** It trains everyone to read
  "38 baseline failures" as noise, and a *real* 17th collision would have
  arrived inside that noise and been ignored. This one had sat red long enough
  to be written into the recorded baseline list as expected. If a guard cannot
  be made green today, the honest move is to narrow its scope until it is, not
  to leave it failing and document the failure.
- **Measured consequences of the fix** (`cedcd0b` → this change):
  | set | files | dupes |
  |---|---|---|
  | union `glob(["src/**/*.vl"])` (the bug) | 338 | 35 |
  | `_COMPILER_LL_SRCS` (velac2 unit) | 316 | **7** |
  | `_BRIDGE_SRCS` (velac1 bootstrap unit) | 286 | **7**, the same 7 |
  The allowlist shrank **19 → 7**; the 12 removed entries were all `json_*`
  tier artefacts. The remaining 7 (`align_up`, `capability_name`, `const_int`,
  `format_mode_name`, `is_power_of_two`, `phase_name`, `profile_for_target`) are
  genuine src/-vs-src/ pairs present in both units — and an audit of all seven
  against emitted IR found **six of the seven are live or latent H-S2-001
  bugs** (3 live-or-conditional, 3 latent; only `is_power_of_two` is benign).
  The three sharpest:
  (`capability_name`, 3 live call sites from *both* definers, so at least one
  necessarily reads the other file's table; `phase_name`, 1 live call site,
  wrong iff the other definition wins the link; `const_int`, an arity mismatch
  on one symbol, latent at 0 call sites). Allowlisted ≠
  benign; filed as **TD-DUP-01**, and not fixed here because renaming is a
  source change with its own review. **Zero** bridge/-vs-src/
  collisions exist, which is the machine confirmation of the hand-check of the
  8 top-level names TD-OPT-05 added in `bridge/codegen/typed_abi_rt.vl`.
- **Do not "fix" a union false positive by renaming source.** The 16 names were
  fine; the source set was wrong. Renaming would have churned working code and
  left the actual defect — the wrong `srcs` — in place. This is the opposite of
  the advice for a *true* positive: the 7 that survive the narrowing are real,
  and for those (TD-DUP-01) renaming is exactly the right fix. Establish which
  kind you have by checking whether both files are in one compilation unit.
- **Obsoleted by**: nothing. This is a build-graph discipline, not a velac1
  limitation; it applies equally after the bridge is retired (at which point the
  `_BRIDGE_SRCS` twin goes away with it, and only then).
- **Source**: struggle + review (TD-OPT-05f).

## P-LIVE-070 — a green `bazel build` does not mean the emitted IR is valid; LLVM's C API is assertions-OFF here

- **Discovered**: 2026-08-11, TD-OPT-05c, while trying to *demonstrate* that a
  guard was load-bearing. The demonstration is the finding.
- **Scope**: any change to what the compiler emits — an SSA value name, a
  return type, an operand type. Applies to both `src/codegen` and
  `bridge/codegen`, and to every stage that produces `.ll` without immediately
  feeding it to `llc`.
- **Symptom**: `rt_call_name` was temporarily neutered to `return name`, so
  every void call would be named. `%call = call void @f()` is **invalid LLVM
  IR**. Expected: a build failure. Actual:

  ```
  $ bazel build //bootstrap/stage2:compiler_ll
  INFO: Build completed successfully, 323 total actions
  ```

  316 modules of invalid IR, produced and written out without a complaint.
- **Root cause**: `LLVMBuildCall2` forwards the name to `Value::setName`, whose
  "instructions returning void cannot have a name" check is an **assertion**.
  The toolchain here (Homebrew LLVM 22.1.3) is an optimised, assertions-OFF
  build, so the check is compiled out and the textual printer emits the illegal
  form verbatim. `vela_build_call`
  (`bootstrap/stage2/runtime/llvm_shims.ll:243`) adds no guard of its own —
  deliberately, it is a thin shim — so nothing in the pipeline objects.
  The error surfaces only in a **consumer** of the IR:

  ```
  llvm-as: ..._src_driver.ll:198:3: error: instructions returning void cannot have a name
    %call = call void @eprintln(ptr inttoptr (...))
  ```

  i.e. at `llc`, in some other target, possibly in someone else's change.
- **Rule**: **verify emitted IR by parsing it, not by building it.**

  ```bash
  bazel build //bootstrap/stage2:compiler_ll //bootstrap/stage2:stdlib_ll_raw
  for f in bazel-bin/bootstrap/stage2/{compiler_ll,stdlib_ll_raw}/*.ll; do
    llvm-as "$f" -o /dev/null || echo "INVALID: $f"
  done   # 346 modules; silence is the pass condition
  ```

  This is already the habit for *counting* things (`check_return_abi.py` and
  friends all read `.ll`), and the same reflex has to extend to *validity*. The
  ABI scanners cannot substitute: they compare declared-vs-called types and are
  perfectly happy with a named void call.
- **Corollary for "prove the guard is load-bearing"**, which is a standing
  review demand on this project: for a codegen guard, "I deleted it and the
  build failed" may be **unavailable as evidence**. Delete it and run the IR
  through `llvm-as` instead. The TD-OPT-05 round's own demonstration —
  *"deleting the `codegen_decls` wiring fails `t941_return_abi_linked`"* — works
  only because that guard's effect is something a scanner counts. A validity
  guard has no such counter.
  **Note 2026-08-11 (TD-OPT-05h): that demonstration was originally stated as a
  contrast between TWO wiring points** — deleting the `codegen_decls` one moved
  the count, deleting the `codegen_file` one moved nothing. There is now only
  one: `codegen_file` was provably dead (zero `call` sites over the 287
  `seed_ll` modules) and has been deleted. The demonstration itself is
  unaffected — `codegen_decls` is still the wiring `t941_return_abi_linked`
  reacts to — but it can no longer be phrased as a two-point comparison, and the
  "moves nothing" half is exactly why the second point was removable at all.
- **Do not conclude "so build with assertions ON".** That would catch it at the
  right moment, but an assertions-ON LLVM is a different toolchain from the one
  the project ships against, and swapping it is not a substitute for parsing the
  artifact you actually produced. Both, ideally; the `llvm-as` loop costs ~40s
  and needs no new dependency.
- **Obsoleted by**: nothing. It is a property of LLVM's C API and of release
  builds of LLVM generally, not of velac1 or of the bridge.
- **Source**: struggle (TD-OPT-05c).

## P-LIVE-071 — moving a method out of its struct body silently retargets field-method calls to the bare runtime shims, and those shims behave in three different ways

- **Discovered**: 2026-08-12, in review of TD-OPT-05h, while testing a claim the
  change had asserted without measuring (that velac1 rejects a cross-file
  `impl`). The claim was false; this is what is actually true, and it is worse.
- **Scope**: velac1 only, i.e. everything under `bootstrap/stage2/bridge/` and
  the whole `_BRIDGE_SRCS` unit, whenever a struct's methods are relocated to a
  different file from its `struct` declaration. A live hazard for any future
  LOC-driven split of `bridge/codegen/codegen.vl`.
- **velac1 DOES accept a cross-file `impl T`.** Measured on the real
  `CodegenCtx` block: split into a fields-only `struct CodegenCtx` file plus an
  `impl CodegenCtx` file, compiled with `velac1 --typed-abi --func-types
  bazel-bin/bootstrap/stage2/seed_func_types.tsv`. All **40** methods emitted,
  same `CodegenCtx.<m>` mangling, and field access resolved cross-module in both
  directions — **77** accessor `declare`s in the impl module against the **80**
  `define`s in the struct's, reads *and* writes. velac1 synthesises those
  accessor declarations from the field-access form itself; they are **not** in
  `seed_func_types.tsv`, which carries only the 40 method signatures. A minimal
  `impl Ctx { fn get(self: &Ctx) u64 { return self.ty_i64 } }` with **no**
  `struct Ctx` anywhere in the file compiles and emits
  `%r = call i64 @Ctx.__field_get_ty_i64(ptr %..)` plus a matching `declare`.
- **Symptom**: the split compiles clean, `llvm-as` accepts every module, the
  link succeeds, and the compiler's registries are silently never written.
  **32 of the 35** `<field>.push(v)` sites in those 40 methods lower to
  `call i64 @push(i64, i64)` instead of `call i64 @List.push(i64, i64)`, and
  bare `@push` resolves in the link to
  `define weak i64 @push(i64 %self, i64 %a) { entry: ret i64 0 }` in
  `bootstrap/stage1/stdlib0/runtime/runtime_shims.ll:49` — a **no-op stub**.
  (The 3 survivors are the locals in `pre_register_payload_enum_types`,
  `var etypes = List<u64>.new()` and friends, whose type is known from the
  binding rather than from the struct.)
  10 of the 40 methods change (`define_sym`, `define_sym_typed`, `push_loop`,
  `register_fn_ret_type`, `register_enum_tag`, `register_enum_payload`,
  `register_struct_field`, `register_struct_count`, `register_fn_type`,
  `register_enum_llvm_type`); the other 30 are byte-identical.
- **THE FOUR SHIM NAMES ARE NOT INTERCHANGEABLE — three hazard classes, not one.**
  An earlier revision of this entry said only "the weak no-op shims", which
  implies `push`/`set`/`get`/`len` all fail the same way. They do not, and which
  one you hit decides whether the bug is a silent zero, a right answer by
  accident, or the P-LIVE-013 crash.
  Measured 2026-08-12 by `grep 'define[^@]*@<name>('` over every `.ll` in the
  tree, then `nm`/`otool -tvV bazel-bin/bootstrap/stage2/velac2_bootstrap`:

  | bare name | `define`s in the tree | linkage | wins the link | body in `velac2_bootstrap` | hazard class |
  |---|---|---|---|---|---|
  | `push` | 1 — `runtime_shims.ll:49` | `weak` | the weak stub, by default (nothing else defines it) | `_push: mov x0, xzr ; ret` | **silent no-op.** Returns 0, writes nothing |
  | `set` | 1 — `runtime_shims.ll:39` | `weak` | same | `_set: mov x0, xzr ; ret` | **silent no-op**, identical to `push` |
  | `get` | 2 — `runtime_shims.ll:44` (`weak`) and `collections/list.ll:125` | `weak` + **external** | the **strong** `list.ll` forwarder | `_get: bl _List.get` | **accidentally correct** for a `List` receiver; wrong for any other (reads a `List` header) |
  | `len` | 2 in the host link — `runtime_shims.ll:54` (`weak`) and `string/string_shims.ll:19` — plus 5 bare-metal `crt0` copies not in this link | `weak` + **external** | the **strong** `string_shims.ll` LPS read | `_len: … cbz x8 / cmp #0xfff / ldur x0, [x8, #-0x8]` | **wrong semantics** — reads a *string* length word off a `List` header. This is P-LIVE-013's original crash, not a zero |

  The five `runtime/platform/*_crt0.ll` `@len` definitions are bare-metal only
  (`//bootstrap/stage2:aarch64_crt0` and siblings are consumed by the QEMU tests,
  not by `velac2_bootstrap`); they are all *string*-length reads too, so the
  conclusion holds under every configuration.
  Demonstrated end to end rather than argued, with a 10-line probe compiled by
  the same velac1 both ways:

  ```
  # probe_same.vl:  pub struct Ctx { xs: List<u64>   pub fn probe(..) { self.xs.push/set/get/len } }
  # probe_split.vl: impl Ctx { pub fn probe(..) { self.xs.push/set/get/len } }   -- no `struct Ctx`
  same-file : @List.push  @List.set  @List.get  @List.len
  split     : @push       @set       @get       @len
  ```
  So **`<field>.set(i, v)` is exposed to exactly the hazard `<field>.push(v)` is**,
  and this entry used to omit it. One asymmetry worth knowing before writing the
  workaround: **there is no `@List.set` anywhere in the tree** (`list.ll` defines
  `List.push`, `List.get`, `List.len` and no `List.set`; `nm velac2_bootstrap`
  agrees), so for `set` the *correctly typed* form is an undefined symbol at final
  link — loud — while the mistyped bare form is the silent zero. It is moot today
  (there are zero `.set(` call sites under `bridge/`), but it means "rewrite it as
  `List.set(f, i, v)`" is not available as the fix.
- **This is the same mechanism TD-OPT-05e phase 2 is blocked on for `len`, seen
  from the other end.** That row records `len` as having two conflicting
  `define`s — `i64 @len(ptr)` (`string_shims.ll:19`) and `weak i64 @len(i64)`
  (`runtime_shims.ll:54`) — and says phase 2 must resolve which survives the link
  (P-LIVE-063: name the order). It is resolved, and by the rule in the table
  above: **strong beats weak, so `string_shims.ll:19` wins**, confirmed in the
  linked binary. Phase 2's `len` question and this pitfall are one story, not
  two: a bare name in a `weak`-stub-plus-strong-definition pair always resolves to
  the strong definition — re-confirmed order-independently in 2026-08-12's phase-2c
  `llvm-link` probe, and the same rule disposes of `str_eq` (P-LIVE-077) — which is
  why `len` is a wrong-semantics hazard and
  `push`/`set` are silent-zero ones.
- **Root cause**: this is **P-LIVE-013** reached by a new route. The receiver of
  `<field>.push(v)` is typed from the struct's field registry, which is
  populated from the `struct` declaration **in the file being compiled**. With
  the declaration elsewhere, the field has no known type, so the method name is
  emitted bare instead of `List.`-qualified — the same failure as `x.len()`
  calling `strlen`, which bridge/ already works around by writing
  `List.len(x)` everywhere.
- **Not caught by anything.** `llvm-as` is happy (the bare call is well-typed
  against the weak stub), the two ABI ratchets are happy (no declare/call
  mismatch — the stub *is* all-i64), and no gate counts `@push` vs `@List.push`.
  A `bootstrap_chain` failure is the earliest signal, and only if the missing
  registry writes happen to break the compile of a test program.
- **THE ONE ESCAPE HATCH IS CLOSED: the configuration that types correctly does
  not link, and the configuration that links miscompiles silently.** The obvious
  rescue is to leave the `struct CodegenCtx` declaration in the impl file *as
  well* — duplicate it — so the field types are in scope on both sides. It works,
  as far as typing goes, and then fails at `llvm-link`. Measured 2026-08-12,
  four modules from the real 545-line block:

  | config | files linked | `@List.push` | bare `@push` | `llvm-link` |
  |---|---|---|---|---|
  | baseline (unsplit) | `sp_base.ll` | 35 | 0 | n/a — one module |
  | clean split | `sp_impl.bc` + `sp_struct2.bc` | 3 | **32** | **exit 0** |
  | duplicated declaration | `sp_impl3.bc` + `sp_struct2.bc` | **35** | **0** | **exit 1** |

  ```
  $ llvm-link sp_impl3.bc sp_struct2.bc -o dup.bc
  error: Linking globals named 'CodegenCtx.__alloc': symbol multiply defined!
  $ echo $?
  1
  ```
  The reason is a linkage asymmetry in what velac1 emits for a struct
  declaration. Of the **81** `CodegenCtx.*` symbols a `struct` block produces —
  40 `__field_get_*`, 40 `__field_set_*` and `CodegenCtx.__alloc`, for 40 fields —
  **every one is `external`**; `grep -c '^define linkonce_odr' sp_struct2.ll` is
  **0**. Only the **40 methods** are `linkonce_odr`
  (`define linkonce_odr void @CodegenCtx.define_sym(...)`), which is why
  duplicating the *methods* would be harmless and duplicating the *declaration*
  is not. `CodegenCtx.__alloc` is simply the first collision `llvm-link` reports;
  all 81 collide. So the two configurations are mutually exclusive by
  construction, and there is no third one: keep the declaration in one file and
  the calls are silently retargeted, put it in both and the unit does not link.
- **Workaround, if such a split is ever wanted**: rewrite every
  `<field>.push(v)` as `List.push(<field>, v)` and every `<field>.set(i, v)`
  **first**, in the same shape as the `.len()` sweep — see the `set` asymmetry
  above, which needs a different rewrite because `@List.set` does not exist — and
  diff the emitted IR of every moved method against the pre-split build,
  byte-identical or explain each difference. Do not reach for the duplicated
  declaration; it does not link. Also note `T.new`'s struct literal loses
  `scripts/check_struct_lit.py`'s same-file exemption when it moves, and every
  intra-module `T.*` call becomes a cross-module one — **208** of them for
  `CodegenCtx`, and the breakdown is **197 accessor + 10 method-to-method + 1
  `CodegenCtx.__alloc`** (an earlier revision said "197 accessor + 11
  method-to-method"; the total and the 197 were right, the remainder was not —
  `grep -oE 'call [^@]*@CodegenCtx\.[A-Za-z_0-9]+' sp_base.ll` and bucket it).
- **Reproducing all of the above**, ~30 seconds, no bazel build needed:
  ```
  V=bazel-bin/bootstrap/stage1/velac1
  FT=bazel-bin/bootstrap/stage2/seed_func_types.tsv
  CG=bootstrap/stage2/bridge/codegen/codegen.vl
  # header = the use/extern prologue, :1-55 minus comments
  # sp_base    = header + CG:56-600                      (unsplit)
  # sp_struct2 = header + CG:56-119 + "}"                 (fields only)
  # sp_impl    = header + "impl CodegenCtx {" + CG:120-599 + "}"
  # sp_impl3   = header + CG:56-119 + "}" + "impl CodegenCtx {" + CG:120-599 + "}"
  $V --typed-abi --func-types $FT sp_<x>.vl > sp_<x>.ll
  # llvm-as / llvm-link are NOT on PATH; 22.1.3 lives here
  /opt/homebrew/opt/llvm/bin/llvm-as   sp_<x>.ll -o sp_<x>.bc
  /opt/homebrew/opt/llvm/bin/llvm-link sp_impl.bc  sp_struct2.bc -o clean.bc  # exit 0
  /opt/homebrew/opt/llvm/bin/llvm-link sp_impl3.bc sp_struct2.bc -o dup.bc    # exit 1
  ```
- **Obsoleted by**: velac2 self-hosting with real field-type resolution.
- **Source**: review (TD-OPT-05h, second round).

## P-LIVE-072 — classify a Pass 1c candidate by its LOWERING PATH, not by bareness, prefix or declaration count

- **Discovered**: 2026-08-12, TD-OPT-05n / TD-OPT-05e phase 2a. The lesson cost
  two wrong diagnoses of the same name, filed a year apart in the same tree.
- **Scope**: `bootstrap/stage2/bridge/codegen/**` — anything deciding whether a
  name belongs in the Pass 1c signature table (`typed_abi_rt.vl`; the call-side
  helpers it has to reach are in `typed_abi_call.vl` since TD-OPT-05m).
- **Symptom**: `slice` was 377 of the 663 whole-program return mismatches and was
  blocked, on the record, by three different things in succession — **all three
  wrong**:
  1. *"registering it would shadow `lsp/resolve.vl:16`"* — refuted by TD-OPT-05e
     phase 1: that is a **declaration**, not a definition, and overriding all-i64
     extern declarations is what Pass 1c is FOR.
  2. *"it needs a bridge Pass 1b"* — refuted by the same change: `slice` has
     **0** bodied `.vl` definitions anywhere, so Pass 1b never touched it.
  3. *"it fails criterion (c), declarations must agree"* — refuted by phase 2a:
     `slice` has exactly **one** declaration, and one declaration cannot
     disagree with itself. It **passes** (c). The claim conflated
     declaration-vs-**table** with declaration-vs-**declaration**.
- **Root cause**: every one of those is a property of the name's *source
  declarations*. The property that actually decided the outcome is how its call
  sites are **lowered**. `slice` is spelled `s.slice(a, b)` — 409 method-form
  call sites over 84 files under `src/` — so **366 of its 382** `compiler_ll`
  sites went through `codegen_method_call` / `codegen_method_call_expr`, which
  hard-coded `vela_make_fn_type_i64(ctx.ty_i64, ..)` and never consulted
  `rt_declared_ret_ty`. A table entry could not reach them. Registering the name
  **alone was worse than not registering it**: it put `declare ptr @slice(ptr,
  i64, i64)` in all 316 modules against 366 call sites still saying `call i64`,
  taking the threshold-0 `//bootstrap/stage2:t941_return_abi_compiler_ll` from
  **0 to 366** while moving the linked count only 663 → 647.
- **The tell was in the tree the whole time.** `typed_abi_rt.vl`'s own "Out of
  scope on purpose" list already recorded exactly this mechanism — for
  `List.clear`, and for no other name: *"reached through codegen_method_call,
  which builds its own all-i64 fn type and never consults rt_declared_ret_ty"*.
  Nobody generalised the one-line note into a criterion, so it read as a quirk
  of one symbol instead of a property of a whole lowering path.
- **Rule**: before proposing a name for the Pass 1c table, grep for how it is
  CALLED, not only how it is declared. `rg '\.<name>\('` versus
  `rg '(^|[^.\w])<name>\('`. If the method form dominates, the table entry is
  **necessary but not sufficient**, and registering it without fixing the path
  is a regression against a threshold-0 gate, not a partial win.
- **Corollary for the other bare names**: `byte_at` (`s.byte_at(i)`) and `len`
  (`x.len()`) are method-shaped too. TD-OPT-05n fixed the path once, for all of
  them, so this specific blocker is now spent — but the *habit* is the point:
  the axis is the lowering path, and the next table candidate should be
  classified on it first.
- **Confirmed for `byte_at`, 2026-08-12 (TD-OPT-05e phase 2b), and with a twist
  worth knowing.** Registering it moved `t921_call_abi_linked` 2423 → 1387 (all
  1036 `byte_at p0` sites) and `t941_return_abi_compiler_ll` **not at all** —
  still a hard 0, no repeat of `slice`'s 0-to-366. The reason is that `byte_at`'s
  `define` returns `i64`, so there was no return type for a lowering path to fail
  to adopt: **the method-path hazard this entry is about is invisible for a name
  whose return type already matches the default, and the whole win is on the
  PARAMETER side, which `vela_build_call` reconciles on every path anyway
  (TD-OPT-03).** So classify by lowering path first, but then ask which SIDE the
  entry moves. For a parameter-only entry the answer is "no path work needed";
  for `slice` it was "the entry is a regression without it".
- **Obsoleted by**: nothing. It is a property of how the bridge lowers calls.
- **Source**: struggle (TD-OPT-05e phase 2a, after the same name was misfiled
  twice).

## P-LIVE-073 — a function moved to a NEW module is not byte-identical if it holds a string literal; the `@.vstr.N` counter is per module

- **Discovered**: 2026-08-12, TD-OPT-05m, while applying TD-OPT-05h's
  verification recipe to a second bridge split.
- **Scope**: velac1 (`bootstrap/stage2/bridge/**`, and any `_BRIDGE_SRCS`
  relocation). It is a property of how velac1 numbers module-private constants,
  not of the code being moved.
- **Symptom**: TD-OPT-05h's standard of evidence for a pure relocation is
  "recompile the moved functions from their new home with the same velac1 and
  the same `seed_func_types.tsv`; they come out **byte-identical**, register
  numbering included". TD-OPT-05m moved three functions and **two of the three
  were not**, while behaving identically:

  ```
  rt_declared_ret_ty   IDENTICAL   6303 bytes
  rt_call_name         DIFFERS      997 -> 996
  rt_result_to_native  DIFFERS     8113 -> 8107
  ```

  Every difference is one token:
  `getelementptr (i8, ptr @.vstr.51, ...)` → `@.vstr.1`,
  `@.vstr.52..57` → `@.vstr.2..7`.
- **Root cause**: `@.vstr.N` is a `private unnamed_addr constant` numbered by a
  **per-module** counter. `rt_declared_ret_ty` has no string literal and is
  therefore genuinely byte-identical; `rt_call_name`'s `""` and
  `rt_result_to_native`'s six `"r.nat"` markers were the 51st–57th literals in
  the old module and are the 1st–7th in the new one. The constants' **payloads**
  are identical (`<{ i64 0, [1 x i8] c"\00" }>`, six copies of
  `<{ i64 5, [6 x i8] c"r.nat\00" }>`), and `private` symbols cannot collide
  across modules, so nothing observable changes.
- **Why TD-OPT-05h did not hit it**: `codegen_decls` and
  `codegen_target_ty_size` contain no string literal at all. Its claim was true
  *and* its recipe was under-specified — it read as a general standard when it
  had only been tested on the easy case.
- **Mechanical form of the check** (added 2026-08-12 out of review, which
  derived it independently and used it to *prove* the claim rather than eyeball
  it): the byte-length delta of a moved body must equal
  **(number of `@.vstr` references) × (index-width change)**. Measured here:
  `rt_call_name` has one reference and went 997 → 996; `rt_result_to_native`
  has six and went 8113 → 8107, i.e. 1×1 and 6×1 as the indices narrowed from
  two digits to one. If the delta does not match that product, something other
  than the counter moved and the relocation is not pure. Prefer this to a
  normalised diff — it is arithmetic, it needs no tooling, and it fails loudly.
- **Rule**: for a relocation, compare moved function bodies **modulo the
  `@.vstr.N` index**, and check the constants' payloads separately. Byte
  identity is the right bar only for a function with no string literal; demand
  it blindly and you will either force a wrong conclusion ("the move changed
  codegen") or, worse, weaken the check to something that would not catch a real
  regression. The other half of the recipe is unaffected and is the stronger
  half anyway: the **source** module's whole-module diff must be pure excision
  (TD-OPT-05m: 478 deleted / 0 added on `typed_abi_rt.ll`, exactly three
  `define`s leaving, all 11 survivors byte-identical), and for a bridge change
  the `compiler_ll` digest must not move — for a *behavioural* bridge change it
  does, which is exactly how TD-OPT-05e phase 2a was measured, so it is real
  evidence here and not merely corroboration.
- **Obsoleted by**: nothing. It is a property of velac1's constant emission.
- **Source**: struggle (TD-OPT-05m).

## P-LIVE-074 — a "declarations must agree" criterion must compare LLVM types, not source spellings

- **Discovered**: 2026-08-12, TD-OPT-05e phase 2b. Cost: `byte_at` was filed as
  blocked on this for three separate rounds and it was never blocked at all.
- **Scope**: `scripts/check_rt_typed_names.py` and the Pass 1c criteria in
  `bootstrap/stage2/bridge/codegen/typed_abi_rt.vl`; generally, any check that
  compares a Vela type ANNOTATION against a claim about the emitted LLVM type.
- **Symptom**: criterion (c) — "every extern declaration of a table name agrees
  on the return type" — was recorded as FAILED for `byte_at` with **53
  declarations split 45 `-> u64` / 8 `-> i64`**. That figure is correct and the
  conclusion drawn from it is not. `CodegenCtx.resolve_vela_to_llvm_type`
  (`bridge/codegen/codegen.vl:472`) maps `i64` and `u64` to the **same**
  `self.ty_i64`, and `codegen_fn_decl` does not read the annotation at all — it
  hard-codes `const ret_ty = ctx.ty_i64` (`bridge/codegen/decl.vl:96`). Measured
  on the artifact: all **127** `byte_at` declarations `compiler_ll` emits are the
  byte-identical `declare i64 @byte_at(i64, i64)`, from both spellings. The 45/8
  is a **source-spelling** difference with no ABI consequence.
- **THE STRONGEST FORM OF THE REFUTATION, added in review because the first
  version had missed it.** "`codegen_fn_decl` does not read the annotation" is a
  fact about the path that *emits* the declaration, and a sceptic can reasonably
  ask whether some other path does. One does:
  `build_and_register_typed_fn_type` (`bridge/codegen/decl.vl:231`) reads the
  annotation and registers a typed fn type from it. **For either spelling it
  registers `i64 (ptr, i64)`** -- byte-identical to the Pass 1c entry, because
  `resolve_vela_to_llvm_type` collapses them and the `s: string` parameter
  resolves to `ty_ptr`. So the refutation holds on the one path that reads the
  annotation, not merely on the paths that ignore it. When refuting a claim about
  a source annotation, find every reader of it; "nothing reads it" is a weaker
  and more fragile argument than "every reader agrees".
- **The contrast that makes it a rule and not an excuse**: `str_eq`'s 11
  `-> bool` / 17 `-> i64` **is** a real disagreement, because `bool` is
  `ctx.ty_i1` — a different LLVM type. Same shape of count, opposite verdict. So
  the count alone is not evidence in either direction; only the resolution is.
  (Two additions from 2026-08-12, phase 2c, both measured. **Where the split has
  a consequence is velac2, not the bridge**: `codegen_fn_decl` hard-codes
  `ctx.ty_i64`, so all 182 `str_eq` declarations `compiler_ll` emits are the
  byte-identical `declare i64 @str_eq(i64, i64)` and the spelling is invisible
  there — but `velac2 --emit llvm-ir` on `src/checker/infer.vl` gives
  `declare i1 @str_eq(ptr, ptr)` and on `src/parser/parser.vl`
  `declare i64 @str_eq(ptr, ptr)`. And **the verdict, though correct, is moot**:
  `str_eq` must not be registered whatever (c) says, because it contributes 0 to
  both ratchets already. P-LIVE-077.)
- **Rule**: normalise both sides through the compiler's own
  source-type-to-LLVM-type mapping before comparing. This is **P-LIVE-062 one
  level up** — there the lesson was `i8*` normalises to `ptr` inside LLVM, here it
  is `u64` normalises to `i64` on the way in.
- **But do NOT derive the allowed set from that mapping's FALLBACK.**
  `resolve_vela_to_llvm_type` returns `ty_i64` for any name it does not
  recognise, so a set derived from its behaviour accepts
  `fn byte_at(..) SomeRandomType` silently. `check_rt_typed_names.py`'s
  `_KIND_RETURN_SPELLINGS` therefore writes the sets out explicitly — `void` →
  `{void}`, `i64` → `{i64, u64}` — and reports anything else. Fail-closed on an
  unanticipated spelling; the person who introduces it decides whether it is a
  synonym. There is a self-test case for exactly this (`Whatever` is a finding
  even though the compiler would treat it as i64).
- **`strlen` HAS now been re-measured, out of review, so this is settled rather
  than left open.** Over the gate's 389 files with its own classifier: **66
  declarations = 61 `-> u64` / 5 `-> i64`** (56/5 excluding `bridge/`), and **0**
  bodied definitions anywhere. Same source-spelling axis as `byte_at`, so
  **`strlen` does not fail criterion (c) either** — three of the four names this
  criterion was ever invoked against turn out not to fail it. Its real blocker is
  elsewhere and is a different mechanism: its `t921` family is
  `strlen p0: declared=i64 passed=ptr [declare]`, i.e. **no `define` exists in
  the link at all**, so there is no authoritative side to adopt (P-LIVE-064) and
  the surviving declaration is link-order-dependent — `strlen p0` moves 16 → 213
  between bazel's order and alphabetical (P-LIVE-063). `str_eq` (11 `bool` / 17
  `i64`) is the only genuine (c) failure of the four, and it additionally has a
  real bodied definition at `src/types/types.vl:85` — **which is the fact that
  matters, and not for the reason this sentence implies. That definition WINS the
  link and the call sites already agree with it, so `str_eq` is 0 in both
  residuals and registering it is a +3942 regression: P-LIVE-077.** Its (c)
  failure is real, machine-checked, and irrelevant.
- **Obsoleted by**: nothing. It is a property of any check that reads a source
  annotation and asserts something about emitted IR.
- **Source**: struggle (TD-OPT-05e phase 2b).

## P-LIVE-075 — a gate that classifies by an ENUMERATED kind is fail-open the moment the thing it classifies gains a kind, and a count pin does not catch it

- **Discovered**: 2026-08-12, TD-OPT-05e phase 2b, before the change landed —
  i.e. the hole was found by reading the checker rather than by it firing, which
  is the only way this class is ever found.
- **Scope**: `scripts/check_rt_typed_names.py`, and every threshold-0 checker in
  this repo whose scanner enumerates a closed set of shapes.
- **Symptom**: the Pass 1c table gained an `i64` return kind
  (`register_rt_i64_2`, for `byte_at`). `_REGISTER_CALL_RE` was
  `\bregister_rt_(ptr|void)\w*[ \t]*\([ \t]*ctx[ \t]*,`. It does not match.
  Consequence, demonstrated by running it: the checker parses **50** names, not
  51, so the new entry is
  - absent from the table dict, therefore **not counted** by `--expect-names`,
  - **not scanned** for a bodied definition anywhere in the 389 files,
  - **not checked** for declaration agreement,
  and with `expect_names` left at 50 the gate prints
  `PASS: … all 344 declarations of its 30 void names agree` while the compiler
  registers 51 names. Exactly the fail-open class the checker's own FAIL-CLOSED
  docstring was written against.
- **THE WORSE CASE, AND THE GENERAL ONE. Found in review of the first fix, which
  had only closed the `i64` instance.** The symptom above is the *easy* shape,
  because the count moved 51 → 50 and `--expect-names` therefore said something.
  Swap a kind instead of only adding one and it says nothing at all. Add
  `register_rt_i32_2(ctx, "str_eq", ..)` beside the `byte_at` entry, keep
  `--expect-names 51`, and an alternation-based pattern reports:

  ```
  table: 51 names (1 i64, 20 ptr, 30 void)
  PASS: no definition shadows the table, and all 397 declarations of its
        31 i64/void names agree                                        rc=0
  ```

  One entry invisible, one new, count unchanged. `str_eq` has a **real bodied
  definition** (`src/types/types.vl:85`) and 11 `bool` / 17 `i64` declarations;
  it was registered over that definition and the gate said PASS. Reproduced
  end to end.
- **`--expect-names` DOES NOT COVER THIS, and reading it as if it does is the
  trap.** That pin exists so a regex which stops matching **entirely** cannot
  scan nothing and pass. It catches a total break. It catches a partial one only
  by accident, *if* the count happens to move — and for a new kind the count
  need not move at all, so the author never sees a number to bump. Worse: when
  the count *does* move, bumping the pin to whatever the tool prints — the
  obvious action — actively confirms the wrong answer.
- **Rule (REWRITTEN; the first version of this entry got it wrong).** The first
  fix asserted the pattern's kind alternation against `_KIND_RETURN_SPELLINGS`'s
  keys — **two internal lists**. That measures self-consistency, and the hole is
  not there: it is between the scanner and **the artifact it scans**. Two
  internal lists can agree perfectly while the file holds a third kind neither
  has heard of.
  **So do not enumerate at all.** Match the whole token and resolve it
  afterwards, making an unrecognised value a hard failure:

  ```python
  _REGISTER_CALL_RE = re.compile(r'\bregister_rt_(\w+)[ \t]*\([ \t]*ctx[ \t]*,')
  kind = resolve_kind(raw_kind)          # longest known prefix, else None
  if kind is None: raise SystemExit("FAIL: ... unknown return kind %r" % raw_kind)
  ```

  Measured over the real table: **51 matches, 0 unrecognised, no false hits** —
  the 9 `fn register_rt_*(ctx: &mut CodegenCtx, ..)` definitions and the 12
  in-comment mentions all still miss, because `[ \t]*ctx[ \t]*,` requires
  `ctx,` and a definition has `ctx:`. The widening therefore costs no precision.
  There is now no way to add a kind without editing the policy dict.
- **What the self-test should assert.** Not "the two lists agree" but "the
  pattern matches a kind it has never heard of" — `register_rt_zzz9(ctx, "n", a)`
  must match, and `resolve_kind('zzz9')` must be `None`. Verified load-bearing:
  re-narrowing the pattern to the alternation makes the self-test fail on its
  second line. Plus an end-to-end fixture on a table containing an unknown kind,
  run at the UNCHANGED `--expect-names`, asserting the failure names the kind and
  is *not* reported as a count mismatch (which would send the reader to the BUILD
  file instead of to the policy dict).
- **Corollary for the BUILD comment**: `expect_names`'s doc now says bumping the
  number is *not sufficient* when a kind is added. A number that is only ever
  set to whatever the tool prints is not a check.
- **A small thing that helps**: print every kind's count including zeros
  (`51 names: 1 i64, 20 ptr, 30 void`). In the un-widened state the log would
  have read `0 i64` beside a table that plainly has an `i64` entry — the cheapest
  possible tell, and it costs one `sorted()`.
- **Obsoleted by**: nothing.
- **Source**: struggle + spec review (TD-OPT-05e phase 2b).

## P-LIVE-076 — an invariant that holds by BUILD-GRAPH SHAPE belongs in the rule that owns the edge; `genquery` cannot express it

- **Discovered**: 2026-08-12, TD-OPT-05e phase 2b, converting the bridge's
  "never compiles for a non-host target" assumption into a check.
- **Scope**: build-graph discipline. Sibling of P-LIVE-069.
- **The invariant**: the bridge's Pass 1c signature table
  (`bridge/codegen/typed_abi_rt.vl`) declares ~51 **host** runtime symbols in
  every module it compiles and has **no bare-metal guard** — the bridge's
  `CodegenCtx` has no `target_flags` field, so it cannot express one. `src/`
  wraps the same pass in `if not codegen_target_is_bare_metal(&ctx)`. So the
  table's safety is *only* that `velac2_bootstrap` is never handed a non-host
  target. That matters concretely: all five `runtime/platform/*_crt0.ll` define
  `@byte_at` and `@len` at `i16` (avr), `i32` (arm32) and `i64`
  (aarch64/x86_64/riscv64), **all taking `i64` at p0**, against the host's
  `i64 (ptr, i64)` — a WIDTH mismatch plus ptr-vs-i64, not the void-vs-value the
  crt0 `println` note describes.
- **Three formulations, two of them wrong**:
  1. *"No target depends on both `velac2_bootstrap` and a crt0."* **False as a
     restatement** — measured, all 17 cross/QEMU targets DO depend on
     `velac2_bootstrap`, because `velac2` (the compiler they use) is built by it.
     The invariant is about the **compilation** edge (`compiler = `), not the
     dependency edge. Getting this wrong makes the check report all 17.
  2. *a `genquery` test.* The exact query exists and is empty today —
     `deps(attr(compiler, "velac2_bootstrap", //bootstrap/...)) intersect <the
     five crt0 targets>` — but `genquery`'s `scope` **must be a concrete label
     list**, and the universe here is precisely the thing that must not rot: a
     new `compiler = velac2_bootstrap` target added outside the hardcoded scope
     is unscanned while the test stays green. That is the P-LIVE-069 shape.
     (`scope = ["//bootstrap/stage2:all"]` does not even load — `:all` is not a
     label.)
  3. **An analysis-time `fail()` in the rule that owns the edge.** Taken:
     `bazel/rules_vela/bootstrap_target_isolation.bzl`, hooked into the rules
     below.
- **HOOK EVERY RULE THAT CAN EXPRESS THE EDGE, and derive that set by census
  rather than by intuition. The first cut did not, and it missed the one that
  mattered.** It claimed `qemu.bzl` + `cross_test.bzl` were "the only two rules
  that link a crt0 and the only two that pass `--target` to a compiler". **Both
  halves false**, and the sentence had been copied into four files:
  `vela_cross_test` has no `runtime` attribute and links nothing (it runs
  `--emit obj|asm`), and `cli_test.bzl` passes
  `--target x86_64-unknown-linux-gnu` — quite apart from the guard's own second
  function existing *because* `defs.bzl` rules can pass it, which made the claim
  self-contradicting. The census, from
  `grep -l '"compiler": attr' bazel/rules_vela/*.bzl` and three properties per
  rule:

  | check | rules | hooked |
  |---|---|---|
  | reject `compiler = velac2_bootstrap` — hands the compiler a `--target` unconditionally, or links a crt0 | `vela_qemu_test` (the **only** rule whose instances link a crt0 — `rdeps` of the five crt0 targets returns 16 `vela_qemu_test` labels and nothing else), `vela_cross_test`, `vela_cli_test` | all 3 |
  | reject `--target` in `compiler_flags` — free-form string list | `vela_compile`, `vela_library`, `vela_project` (defs.bzl), **`vela_ir_test`**, `vela_test`, `vela_multi_test` | all 6 (+`vela_qemu_test`, which takes the stronger check instead) |

  Beware the clang decoy: `defs.bzl` and `test.bzl` both contain
  `--target=$VELA_CROSS_TARGET`, which is a **linker** flag, not a vela one. Grep
  for `--target` and you will over-count by two rules.
- **`vela_ir_test` was the uncovered rule and it is the exact intersection of
  both risks.** The **only** `--target`-in-`compiler_flags` uses anywhere in the
  tree are six `vela_ir_test` targets (`bootstrap/tests/BUILD.bazel:2093, 2109,
  2127, 2143, 7193, 7208`), **and**
  `//bootstrap/tests:t942_bridge_pass1b_ir` is a `vela_ir_test` with
  `compiler = velac2_bootstrap` — the tree's only velac2_bootstrap compile edge
  outside `defs.bzl`, and a fixture that exists precisely to pin bridge
  behaviour, so adding a `--target` to it is a plausible next edit. It was
  silently accepted. `vela_test` and `vela_multi_test` are hooked for symmetry,
  not for a live risk: they take the same two attributes, so the same edit is
  expressible, and an unhooked rule beside hooked ones is a boundary the next
  author cannot infer. The predicate is a no-op unless the compiler is the
  bridge, so symmetry is free.
  Final coverage: **9 distinct rules across 6 rule files.** The first cut hooked
  **5 in 3** (`vela_qemu_test`, `vela_cross_test`, and `defs.bzl`'s three).
  **Generalisable**: when a guard belongs "in the rule that owns the edge", the
  set of such rules is a *measurement*. Write the census down beside the guard;
  an absolute ("the only rule that…") in a comment is a claim that rots on the
  next rule file — and if you must state one, state the *property* you measured
  (`rdeps` of the crt0 targets returns only `vela_qemu_test`) rather than the
  conclusion.
- **Why (3) beats a test even though it is not a test target**: it needs no
  list, it is evaluated for **every** instance of those rules on every
  `bazel build` and every `bazel test //bootstrap/...`, and it fires when the bad
  edge is *created* rather than in a later run. The cost is that it never appears
  as a green name in a test log, so it must be documented where a reader will
  meet it — at the registration in `typed_abi_rt.vl`, which is where it is.
- **Prove it fires, and prove it does not over-fire.** Both directions were
  demonstrated and reverted: `compiler = velac2_bootstrap` on
  `//bootstrap/tests:t700_avr_hello` fails analysis; `compiler_flags =
  ["--target", "avr-atmel-none"]` on `//bootstrap/stage2:compiler_ll` fails
  analysis; the same flag on `//bootstrap/stage2:selfcompile_ll` (compiled by
  `velac2`) analyses clean, which is required — passing `--target` to `velac2` is
  exactly what `vela_qemu_test` and `t338_cross_compile` do.
- **THE HAZARD IS NOT LIMITED TO BARE METAL, which is why the flag check is not
  scoped to bare-metal triples.** `src/` sizes its native integer with
  `codegen_target_ptr_bits(ctx)`; the bridge hard-codes `ctx.ty_i64`. So a **32-bit
  HOSTED** triple makes the table's `i64`/`ptr` claims wrong for the bridge with
  no crt0 anywhere in the link. Latent — no such target exists today — but it is
  the reason `reject_cross_target_flag_for_bootstrap_compiler` rejects every
  `--target`, not just the bare-metal ones.
- **A guard on the graph is not a substitute for reading the artifact.** The
  isolation was also confirmed from emitted IR at three widths, with a probe that
  declares no table name so Pass 1c is the only possible source:
  `velac2` gives `declare i64 @byte_at(ptr, i64)` on the host,
  `declare i16 @byte_at(i16, i16) addrspace(1)` under `--target avr-atmel-none`
  and `declare i64 @byte_at(i64, i64)` under `--target aarch64-none-elf` — each
  matching its crt0's `define` exactly.
- **A separate, PRE-EXISTING hazard found while doing this, and it is not the
  one above.** If a bare-metal program *itself* declares a runtime name, `src/`'s
  Pass 1b types that extern declaration from its source annotation regardless of
  target, and the bare-metal Pass 1c guard does nothing about it.
  `bootstrap/tests/cross/t711_riscv_stackless.vl:10` writes
  `fn println(s: string) void` and gets `declare void @println(ptr)` against
  `riscv64_crt0.ll:122 define i64 @println(i64)`. It is the only one of the
  **16** programs under `bootstrap/tests/cross/` that declares a table name.
  Untouched by this change (nothing under `src/` was edited) and filed as
  **TD-XTARGET-01**. Do not read the Pass 1c guard as covering it.
- **Obsoleted by**: the bridge gaining a `target_flags` field, at which point the
  table moves behind a real bare-metal guard and these checks become belt.
- **Source**: struggle + spec review (TD-OPT-05e phase 2b).

## P-LIVE-077 — a DUPLICATE DEFINITION can make a bare name's call sites already right, so registering it is a regression; and a family that is 0 in the residual is not a lever at all

- **Discovered**: 2026-08-12, TD-OPT-05e phase 2c, which turned out to be a
  NON-TASK. `str_eq` had by then been misfiled **three** times: as a
  bare-name/Pass-1b blocker, as a criterion-(c) blocker, and finally as a phase
  2c candidate. All three arguments were about whether it *could* be registered.
  Nobody asked whether registering it would **help**, and the answer is that it
  costs **+3942** mismatches.
- **Scope**: the Pass 1c table
  (`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl`) and any future "which name
  is the next lever" triage. Generalises P-LIVE-072 (classify by lowering path)
  and P-LIVE-063 (name the link order) to the case where the *definition set* is
  what decides.
- **THE FIRST QUESTION IS THE SITE COUNT IN THE RESIDUAL, AND IT IS ONE GREP.**
  `str_eq` appears **0** times in `//bootstrap/stage2:t921_call_abi_linked`'s
  1387 and **0** times in `//bootstrap/stage2:t941_return_abi_linked`'s 286, in
  BOTH link orders (bazel's 1387 / alphabetical 3400, and 286 / 529). It has
  **1971** call sites in the linked module and **1992** in `compiler_ll`'s 316
  modules; every one of them is `call i64 @str_eq(i64, i64)` and every one
  **matches its callee**. A name with 1971 matching call sites is not a lever;
  it is a name that is already right.
- **WHY it is already right — the duplicate definition, and the rule that
  resolves it.** Two definitions of `@str_eq` reach the link:

  | module | definition | linkage |
  |---|---|---|
  | `compiler_ll/..._src_types_types.ll` (from `src/types/types.vl:85`) | `define i64 @str_eq(i64 %0, i64 %1)` | **external (strong)** |
  | `bootstrap/stage1/stdlib0/runtime/string_ops.ll:223` | `define linkonce_odr i64 @str_eq(ptr %a, ptr %b)` | `linkonce_odr` |

  A strong definition beats `linkonce_odr`, and — unlike the `free` case in
  P-LIVE-063 — **order-independently**. Demonstrated three ways rather than
  argued: a two-module `llvm-link` probe keeps the strong one in *both* argument
  orders; the real 362-module link keeps `define i64 @str_eq(i64, i64)` in
  bazel's declared order and in alphabetical order alike — and review supplied
  the datum that makes the second one decisive rather than merely consistent:
  **alphabetically `string_ops.ll` is input #15 and `types_types.ll` is #332**,
  so `llvm-link` meets the `linkonce_odr` definition **317 modules earlier** and
  still discards it. "First definition wins" is falsified directly here, not
  argued around; and
  `otool -tvV bazel-bin/bootstrap/stage2/velac2` shows the single `T _str_eq`
  calling `_len` and `_byte_at`, i.e. the Vela body, with no `strcmp` anywhere
  in it. So the all-i64 call sites agree with the definition that survives, and
  registering `i64 (ptr, ptr)` moves 1971 sites *away* from it.
- **Measured counterfactual, in-tree and reverted.** Added
  `register_rt_i64_2(ctx, "str_eq", ctx.ty_ptr, ctx.ty_ptr, local_defs)` beside
  the `byte_at` entry, rebuilt, measured, reverted, and confirmed the
  `compiler_ll` digest returned to `a17dd8c9…`.
  **THIS ENTRY AND `TECH_DEBT.md`'s TD-OPT-05r ROW ARE THE ONLY TWO PLACES
  `1387 → 5329` IS WRITTEN DOWN, ON PURPOSE.**
  The durable figure is the **delta, +3942 = 2 × 1971** (one mismatch per
  parameter per surviving call site); the *pair* is pinned to `5eceaed` and goes
  stale the moment **TD-OPT-05t** closes `len` and moves the 1387 baseline. So
  every other carrier — `typed_abi_rt.vl`, `local_fn_defs.vl`, `BUILD.bazel`,
  `STATUS.md`, `NEXT_SESSION.md`, `BRIDGE_ELIMINATION.md` and P-LIVE-066's fifth
  layer — states the **delta** and points here, and the first
  draft of this change did the opposite: it re-derived the pair in eight files
  at once, in the very change that cites phase 2b's "de-duplicate, do not
  relocate" prescription. Fixed out of review. If you are updating the pair, you
  are editing one entry and one TECH_DEBT row, which is the point.

  | | at `5eceaed` | with `str_eq` registered |
  |---|---|---|
  | `declare` shape in `compiler_ll` | 182 × `declare i64 @str_eq(i64, i64)` | **315** × `declare i64 @str_eq(ptr, ptr)` |
  | call sites passing `ptr` at p0 | 0 of 1992 | **1992** of 1992 |
  | `t921_call_abi_linked` | 1387 | **5329** (`str_eq p0` 1971 + `str_eq p1` 1971 — the two largest families) |
  | `t941_return_abi_linked` | 286 | 286 (unmoved; the `define` returns `i64` either way) |
  | `t921_call_abi_compiler_ll` / `t941_return_abi_compiler_ll` | 0 / 0 | **0 / 0 — still green** |
  | `rt_typed_names_test` | PASS, 51 names | FAIL |
  | `compiler_ll` digest | `a17dd8c9…` | `c5ddd28a…` |

  Note the third-from-last row: **both per-module gates stay at 0**, because
  every module is internally consistent — the damage is only visible after
  linking. This is P-LIVE-063's shape reached from the opposite direction, and
  it is why "per-module 0" must never be quoted as evidence. **It is also
  P-LIVE-064 verbatim, and that is the sharper framing of the two**: the
  mechanism by which all 1992 sites move is that `vela_build_call` reconciles
  each argument
  *against the callee's declaration* (TD-OPT-03; stated at
  `bootstrap/stage2/BUILD.bazel`'s `t921_call_abi_linked` comment), so a table
  entry that declares the wrong signature makes every call site adopt it — the
  error is propagated into the calls **and hidden from the intra-module
  scanner**, which is 064's sentence with a different symbol in it. 064 says
  "confirm the declaration against the real `define` before routing a call site
  through it"; a Pass 1c entry *is* such a routing decision, taken for 316
  modules at once.
  315 and not 316: Pass 1b (`local_fn_defs.vl`) correctly suppresses the
  declaration in `types_types.ll` itself, which is the one module that defines
  the name — so the *definition* survives intact and every *other* module
  disagrees with it. Pass 1b working as designed is what makes the regression
  maximal rather than a loud `llvm-as` failure.
- **THE GATE DOES REFUSE IT, on two independent criteria, and its FIRST message
  is the least useful one.** With `--expect-names` left at 51 the failure is
  `registers 52 names, expected 51` — a count mismatch, which sends the reader
  to the BUILD file. Bumped to 52, the real answers appear: criterion (a), **1
  DEFINITION** (`src/types/types.vl:85`), and criterion (c), **11 declarations**
  spelling the return `bool` where the table says `i64` (28 declarations over
  the gate's 389 files: 11 `bool`, 17 `i64`). So P-LIVE-074's verdict — `str_eq`
  is the one genuine criterion-(c) failure of the four names (c) was invoked
  against — **stands and is machine-checked**; it is simply not the reason not
  to do it. The reason is that the entry has negative value.
- **THE REAL DEFECT IS THE DUPLICATE DEFINITION, AND IT IS NOT ONE OF
  TD-DUP-01's SEVEN.** `//bootstrap/stage2:pub_fn_no_new_dupes_test` runs
  `grep -h "^pub fn " <the unit's .vl files> | awk '{print $3}' | … | uniq -d`.
  Two consequences, both measured over `injected_ll`'s 362 modules: 104 names
  have more than one `define`, and **exactly 4** have two *link-visible*
  definitions with **different signatures**:

  | name | definitions | seen by TD-DUP-01's gate? |
  |---|---|---|
  | `__vela_user_main` | `i64 ()` (`src/main.vl`) vs `weak void ()` (`runtime_shims.ll`) | **no** — `.vl` vs hand-written `.ll` |
  | `const_int` | `i64 (i64,i64,i64)` vs `linkonce_odr i64 (i64,i64)` | **yes** — it is one of the seven |
  | `len` | `i64 (ptr)` (`string_shims.ll`) vs `weak i64 (i64)` (`runtime_shims.ll`) | **no** — `.ll` vs `.ll` |
  | `str_eq` | `i64 (i64,i64)` (`src/types/types.vl`) vs `linkonce_odr i64 (ptr,ptr)` (`string_ops.ll`) | **no** — `.vl` vs hand-written `.ll` |

  So the gate covers **one of the four**, and the uncovered class is
  "a `.vl` definition against a hand-written `.ll` one" (plus `.ll`-vs-`.ll`).
  Recorded as a gap on TD-DUP-01; not closed here, because the fix is either a
  rename (a source change) or a new scanner over the `.ll` set.
  **A refutation of my own first draft, kept because it is the more likely
  mistake:** five further names have two same-name definitions with different
  arities — `build_ctor_fn`, `build_frame_struct`, `build_poll_fn`,
  `parse_array`, `parse_value` — and they look like exactly the H-S2-001 bugs
  the `^pub fn` filter misses. They are not. Every one of those definitions is
  `define internal`, i.e. module-private, because the sources spell them `fn`
  and not `pub fn`. **The `^pub fn` filter is right**: a non-`pub` function
  cannot collide. Check the LINKAGE in the artifact before calling a repeated
  `define` a collision.
- **The other collision-handling machinery does not cover this pair either, and
  the two `str_eq` pairs are DIFFERENT pairs.** `inject.bzl`'s "Phase 3.5b
  privatization" exists for this very symbol (see
  `docs/stage2/BRIDGE_ELIMINATION.md`), but it only downgrades a **compiled
  `linkonce_odr`** whose **return type** differs from the runtime one's. In
  `seed_injected` it fires: velac1 compiles `types.vl` to
  `define linkonce_odr i1 @str_eq(ptr, ptr)`, the return type differs from the
  runtime `i64`, and the artifact really does hold
  `define internal i1 @str_eq(ptr, ptr)` beside
  `define linkonce_odr i64 @str_eq(ptr, ptr)` — which is why
  `nm velac2_bootstrap` shows **two** `_str_eq`, one `t` and one `T`. In
  `injected_ll` it cannot fire: velac2 emits the definition `external`, not
  `linkonce_odr`, and the two return types **agree** (`i64`/`i64`) while the
  PARAMETERS differ. A guard keyed on the return type is blind to a parameter
  disagreement. Do not read "str_eq is handled by Phase 3.5b" as covering the
  velac2 pipeline; it is a statement about the seed one.
- **WHAT *IS* REAL ABOUT THE 11-`bool`/17-`i64` SPLIT — it just is not a bridge
  problem.** `codegen_fn_decl` in the bridge hard-codes `ctx.ty_i64`, so all 182
  `str_eq` declarations `compiler_ll` emits are byte-identical
  `declare i64 @str_eq(i64, i64)` and the spelling is invisible there. **velac2
  does read the annotation.** Measured with `velac2 --emit llvm-ir` on one file
  of each spelling: `src/checker/infer.vl` (`bool`) gives
  `declare i1 @str_eq(ptr, ptr)` and `call i1` sites; `src/parser/parser.vl`
  (`i64`) gives `declare i64 @str_eq(ptr, ptr)` and `call i64`. Each module is
  self-consistent — so every per-module gate is 0 — but they disagree with each
  other and both disagree with the surviving `define i64 @str_eq(i64, i64)` on
  the parameters as well as, for 11 of them, the return. The two test-corpus
  guards already count the return half: `str_eq declared=i1 called=i64` is 2 of
  `//bootstrap/tests:t941_return_abi_default`'s 48 and 2 of
  `:t941_return_abi_test_mode`'s 32. Nothing links and scans `selfcompile_ll`,
  so the size of this on velac2's own output is unmeasured. That is the
  follow-up worth having; a Pass 1c table entry is not, and cannot touch it —
  the bridge does not compile those programs.
- **Rule**: before proposing a Pass 1c entry, in this order: (1) grep the
  residual for the name — if it is 0, stop; (2) enumerate every `define` of it
  in the link *with its linkage*, and settle which one wins; (3) only then ask
  about declarations and lowering paths. Steps (1) and (2) are minutes of grep
  and they are the two that can turn the task into a non-task or a regression.
- **Obsoleted by**: nothing. Duplicate definitions between `.vl` and
  hand-written `.ll` are structural until the runtime shims are generated from
  one source of truth.
- **Source**: struggle + measurement (TD-OPT-05e phase 2c, filed as a NON-TASK).

## P-LIVE-078 — a scanner's own INPUT is the half that ships missing, and the entry ends in a differential oracle

- **Discovered**: 2026-08-13, TD-OPT-05u. Nine fail-open holes in one gate family;
  **eight found by humans reading a Python transcription against
  `src/lexer/lexer.vl`, none by the suite**, because nothing ever ran the two side
  by side. The ninth was found by the oracle below, on its first run.
- **THE AXIS IS THE LITERAL'S END POSITION, IN EITHER DIRECTION.** Two earlier
  framings were wrong and each was refuted by the next hole:
  - ~~"mask more when in doubt; an over-mask is a missed finding on a tree already
    at 0"~~ — false as soon as a **token-accounting** caller exists. Its input *is*
    the masked buffer, so a token inside an over-masked span is not unaccounted —
    **it does not exist**. A backstop cannot be its own backstop.
  - ~~"so an over-mask is fail-open but an under-mask is still cheap"~~ — **also
    false.** What classifies a masker bug is whether its literal end position
    agrees with the lexer's. Agree, and any interior difference is confined to the
    literal. **Disagree, and the two scanners resynchronise one delimiter out of
    phase, so the code/literal polarity INVERTS for the rest of the region** —
    additive on one side of the resync and **subtractive** on the other, and the
    subtractive half deletes live code. There is no safe direction to round
    toward. Settle every branch against the lexer, position by position.
- **The whitespace class is a property of the PRECEDING token, not of the file.**
  `ends_stmt` (`src/token/token.vl:395-421`) decides whether a `\n` becomes a
  token; otherwise `next_token` consumes it and recurses. `Ident` is in it, so
  `register_rt_ptr1` NL `(ctx,` is not a call. **`KwFn` is not**, so `pub fn` NL
  `str_eq(..)` IS a definition. Same rule, opposite answers, in two files. And a
  `/* */` comment's own newlines are consumed *before* the ASI check while a `//`
  comment's is handed over — so a block comment is inline whitespace and a line
  comment is not. Five of the nine holes are that one fact.
- **A count pin cannot see any of it.** `--expect-names` reacts to a count moving;
  a dropped registration and an added one leave it unmoved, and a missed `fn`
  header never touches it.
- **THE MECHANISM, WHICH IS THE PART THAT IS NEW.** An entry whose rules are all
  "read carefully" is what produced eight of these. So:

  > **If a gate rests on a transcription of the compiler's lexer, ship a
  > differential oracle against the real one in the same change, and let the
  > oracle's corpus be GENERATED rather than listed.**

  `//bootstrap/tests:mask_lexer_oracle` is the reference implementation:
  `bootstrap/tests/tools/token_dump.vl` drives the **shipped** `Lexer` (linked
  against `:stage2_lib`, not a rebuild of its source, and a fixture rather than an
  `--emit` mode so no IR digest moves), and the checker asserts *every byte inside
  a real code token is live in the masked buffer* over the tree **plus a
  systematic cross** of delimiters x prefixes x escape runs x newline placements x
  closure x separation. **The generated cross is the load-bearing half**: it found
  hole 9 in a branch four review rounds had not named, and with hole 9 reopened it
  reports **3412 violations across 326 grid files while the tree reports 0 and
  PASSES**. It grows by editing an axis list, not by remembering to add a file.
- **AND THE ORACLE MUST BE FAIL-CLOSED ABOUT ITS OWN INPUTS.** All three of these
  were missing on the first implementation and all three were review findings:
  1. **The corpus did not collapse** — a minimum file count *derived* from the
     per-filegroup split, not rounded. At a round 1200 against 1257, two of four
     filegroups could vanish entirely and still PASS.
  2. **Each invocation produced a WHOLE stream** — exit status, header, **and the
     documented terminator**. Without the terminator check, truncating every file
     to its first 50 tokens moved the census 193 -> 4160888 and **passed**. Two
     live routes reach it: a runaway guard tripping, and a short `read(2)`, which
     is legal on a regular file and produced no message at all.
  3. **Pin the census on the half that cannot move for innocent reasons** — the
     generated corpus, whose value depends on nothing else in the repo. Do **not**
     pin the tree's: it moves whenever any file gains a raw string. And note a
     census is a REPORT and cannot be the thing that notices a truncated input —
     under the 50-token truncation the grid census did not move at all.
- **Report the instrument's failures in their own bucket.** Truncated dumps were
  first counted as live-byte violations under "Fix the masker, not this test" —
  the instrument's fault attributed to the subject. Three buckets, three fixes.
  And keep the tool's stderr: the one message explaining a self-truncation was
  being routed to `DEVNULL` by design.
- **Say where its authority stops.** It drives ONE lexer. `bridge/**` is compiled
  by velac1, and "the grid's velac1 probes cover it" is a claim no such file can
  support.
- **Do not record counts that move.** Two recorded counts re-measured wrong within
  one round of being written, and three of the task's own figures did not
  reproduce. Prefer deletion plus a reproduction recipe to a fresher number.
- **Related**: P-LIVE-075 (close the class, not the shape — this is that principle
  applied to the scanner *under* the parser), P-LIVE-057 ("0 raises over N inputs"
  is not evidence when the mis-parse raises nothing), P-LIVE-077 (`str_eq`, the
  name all three masker exploits smuggled).

## P-LIVE-079 — a `*`- or `(`-initial statement after an `if` chain with NO TRAILING `else` is absorbed into that expression; BOTH compilers miscompile it, silently, and they lose DIFFERENT halves

- **Discovered**: 2026-08-13, TD-OPT-05u, while implementing something else.
  **Sites fixed and gated 2026-08-15 (TD-MISCOMPILE-01). THIS ENTRY WAS WRONG IN
  FIVE PLACES WHEN FILED**; each was refuted by measurement and each is marked
  below, because the wrong version is what the in-source comments and the gate
  were first written against.
- **Symptom**: a statement beginning with `*` or `(`, on the line after the `}`
  of an `if` chain that has no trailing `else`, is parsed as a CONTINUATION of
  that `if` expression. `parse_if_expr` calls `skip_newlines()` before testing
  for `else` — stage1 `src/parser/expr.vl:532` and stage2 `src/parser/expr.vl:534`,
  **the same line in both** — and `ends_stmt(RBrace)` is true, so the Newline the
  lexer emitted after `}` is already eaten when `parse_mul_div` looks for a
  `Star`. **Neither compiler diagnoses it. Both exit 0.**
- **Repro** (rc 0, no diagnostic):

  ```vela
  fn eprintln(s: string) void
  fn __vela_page_alloc(size: u64) &u8
  fn opaque(n: i64) i64 { return n }
  pub fn main() void {
      const p = __vela_page_alloc(16)
      const x = opaque(3)
      if x != 7 { eprintln("GUARD_FIRED") }
      *(p + 1) = 0
  }
  ```
  Use a runtime-opaque value; `const x: i64 = 3` folds and the probe measures
  nothing.
- **CORRECTION 1 — TITLE. NOT "velac1 SILENTLY DELETES". BOTH compilers.** The
  `skip_newlines()` line is identical in both parsers.
- **CORRECTION 2 — THEY LOSE DIFFERENT HALVES, so neither artefact check alone
  sees it.**
  - **velac1** drops the whole statement: `Stmt.Assign` with a non-Ident,
    non-Field target falls into the `_ =>` arm of
    `bootstrap/stage1/src/codegen/stmt.vl:462`, which emits only the RHS — taking
    the folded-in `if` with it. The **guard** disappears.
  - **velac2** keeps the guard (it is a live operand) and drops the **store**,
    leaving `%mul = mul i64 <0|%ifvalN>, %addN`.
  - So **"the guard is in the IR" is not evidence, and neither is "the store is
    in the IR"** — which is exactly why the gate is over SOURCE SHAPE.
- **CORRECTION 3 — THE DISCRIMINATOR IS A TRAILING `else` BLOCK, NOT `else`.**
  ~~"an `if`/`else` survives; an else-less `if` does not"~~ — refuted.
  `} else if b { .. }` with **no final `else`** recurses into `parse_if_expr`,
  hits the same `skip_newlines()` before ITS `else` test, and loses the statement
  identically. Measured: no trailing else → `%store.p` 0, dead mul 1; trailing
  else block → `%store.p` 2, dead mul 0. **As the wrong version read, a maintainer
  "fixes" an `else if` site and is still broken.** Blank lines, comments, body
  content and parenthesisation are all irrelevant. `match` / `while` / `for` /
  struct-literal / closure closers are all SAFE, so "the previous line ends in
  `}`" is not the rule either.
- **CORRECTION 4 — NINE instances, not seven.** The filed list missed
  `src/lsp/resolve.vl:51` and `src/tools/mod/mod_cli.vl:104`, both the one-line
  `if n < 0 { return "" }` spelling — exactly what a hand scan for "a bare `}` on
  its own line" misses, which is why the `one_line_guard` fixture exists.
- **CORRECTION 5 — NOTHING "STORES AT A NEGATIVE OFFSET".** ~~"the store lands at
  a negative offset"~~ — refuted. velac1 emits **no deref store at all**
  (TD-VELAC1-DEREF-01), so nothing is stored anywhere. The only consequence of
  the lost guard is `string{ptr: buf, len: bytes_read}` built with a **negative
  length**.
- **`(` IS A SECOND TRIGGER, AND velac2 SEGFAULTS ON IT.** `if x != 7 { .. }` +
  newline + `(take(1, 2))`: velac1 rc 0 with the function body gone, velac2
  **rc 139**. Both go away with a trailing `else` or a bound local. `-`, `&`,
  `[`, `.`, `?`, `as`, `and`, `or` and the comparison and shift spellings were
  scanned alongside `*` over the tracked tree: **the count is 9 either way**, so
  widening the trigger set buys nothing but false positives.
- **THIS IS LIVE IN THE SHIPPED SELF-HOSTED COMPILER.** At HEAD all seven
  `src/**` sites reached `compiler_ll` with the guard intact and no NUL store —
  seven read paths allocated `size + 1` and never terminated the buffer. Note the
  artefact signature is version-dependent: the dead `mul` is `compiler_ll`'s HEAD
  signature and is **gone on a fixed tree**, so a reader must `git stash` and
  rebuild to see it.
- **Workaround — bind the address.** `const nul_at = buf + n` then `*nul_at = 0`.
  Any statement between the `}` and the trigger restores the parse. **NOT an
  empty `else`**: a future reader deletes it as dead and the guard silently
  disappears again.
- **AND THE WORKAROUND DOES NOT RESTORE THE WRITE UNDER velac1 OR
  velac2_bootstrap** — TD-VELAC1-DEREF-01. `%store.p` is **0 in `seed_ll`, 0 in
  `compiler_ll`, 7 in `selfcompile_ll`**. So `bridge/**` gets its read-failure
  **guard** back — a real win — and still writes no terminator, because it never
  had one. "The bridge is fixed" is true only of its guard.
- **RESTORING THE STORE EXPOSED A SECOND DEFECT AND THE FIRST CUT SHIPPED A
  SIGSEGV** — TD-STORE-WIDTH-01. `*p = 0` on a `&u8` lowers as `store i64 0`
  (8 bytes) into an `mmap(size+1)` region, so it faults for **7 residues out of
  every page**: `velac2_self` went rc 139 at 16377 and 16383 where HEAD was rc 0,
  and the LSP path died on an attacker-chosen `Content-Length`. Caught in review,
  not by the suite. Closed for now by allocating `+ 8`.
- **Gate**: `//bootstrap/tests:stmt_continuation` (threshold 0, one allowlisted
  frozen site, reason mandatory, stale entry fails) with
  `:check_stmt_continuation_selftest` under it, plus
  `:store_width_page_edge` for the store width.
- **Status**: nine sites swept, shape gated. **THE PARSER IS NOT FIXED IN EITHER
  STAGE** — TD-PARSER-ASI-01. The gate is containment, not a fix, and does
  nothing for user programs compiled by a shipped `vela`.
- **Source**: struggle (TD-OPT-05u) + review, corrected five times by measurement
  in TD-MISCOMPILE-01.
- **Related**: P-LIVE-075, P-LIVE-078 (a scanner's own inputs), P-LIVE-057.

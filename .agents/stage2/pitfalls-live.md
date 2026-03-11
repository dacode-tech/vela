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
- **Root cause**: build.sh converts duplicate `define` functions to `linkonce_odr`. When two modules define a function with the same name but different semantics (e.g., `compare_versions(a: string, b: string)` vs `compare_versions(a: &SemVer, b: &SemVer)`), velac1 compiles both to `i64 @compare_versions(i64, i64)` — identical IR signatures. The linker picks one arbitrarily and discards the other.
- **Workaround**: Use module-prefixed names for all public functions: `audit_format_json` not `format_report_json`, `sc_status_name` not `status_name`. Before adding new files to build.sh, scan all existing `pub fn` names for collisions.
- **Obsoleted by**: stage2 proper module system with namespaced symbols (M8)
- **Source**: struggle (3 debug cycles)

### P-LIVE-011: Module-level `const` with large i64 values compiles to 0
- **Scope**: velac1-compiled code only
- **Discovered**: m9-hash, 2026-03-10
- **Symptom**: Module-level `const MY_VAL: i64 = 1099511628211` compiles to `store i64 0` in IR. Hash functions produce identical output for all inputs.
- **Root cause**: velac1 does not properly handle module-level `const` declarations for large integer values. The value is lost during compilation and replaced with 0. Local `const` inside functions works correctly even with large values.
- **Workaround**: Inline all large numeric constants directly in function bodies. Use `var h: i64 = 0 - 3750763034362895579` instead of referencing a module-level constant. Small values (e.g., 5381) also fail at module level -- inline ALL numeric constants.
- **Obsoleted by**: stage2 proper const evaluation (M2 checker)
- **Source**: struggle (2 debug cycles)

### P-LIVE-012: `for x in ref` and `for x in ref.field` produce zero iterations
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **Symptom**: `for decl in decls` where `decls: &List<Decl>` iterates zero times. Codegen produces no output.
- **Root cause**: velac1's for-in loop codegen doesn't correctly handle iteration over reference types or reference field accesses. The iterator setup produces a zero-length range.
- **Workaround**: Use indexed loops with local copies: `const n = List.len(list)` / `for i in 0..n { const item = list[i] ... }`. Always copy ref.field to a local before indexing.
- **Obsoleted by**: stage2 proper for-in codegen (M1 parser + M4 codegen)
- **Source**: struggle (6+ debug cycles)

### P-LIVE-013: Struct field reads lose type info; `.len()` calls strlen, field access is no-op
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **Symptom**: `list.len()` returns garbage (random byte counts) when `list` was read from a struct field. Field chains like `x.field1.field2` silently return `x.field1` without reading field2.
- **Root cause**: velac1's `__field_get_*` accessors return untyped `i64`. When calling `.len()` on this untyped value, velac1 dispatches to `@len` (which is `strlen` from string_shims.ll) instead of `@List.len`. Similarly, chained field access `x.y` where `x` is untyped is compiled as a no-op (just copies the value).
- **Workaround**: (1) Use `List.len(list)` instead of `list.len()` for any List obtained from a struct field. (2) Use `StructName.__field_get_fieldname(value)` for chained field access. (3) Indexing (`list[i]`) works correctly via `List.__index` dispatch. (4) String `.len()` is unaffected (correctly calls strlen).
- **Obsoleted by**: stage2 proper type inference through field access (M2 checker)
- **Source**: struggle (10+ debug cycles, root cause of the "empty IR" and "struct literal corruption" issues)

### P-LIVE-014: Cannot construct C arrays for LLVM API calls
- **Scope**: velac1-compiled code only
- **Discovered**: m10-self-compile, 2026-03-11
- **Symptom**: `LLVMFunctionType` and `LLVMBuildCall2` crash with null pointer when count > 0 but args is 0.
- **Root cause**: velac1 passes all values as i64. LLVM C API functions expect `LLVMTypeRef*` and `LLVMValueRef*` arrays. velac1 cannot construct these arrays from Vela code.
- **Workaround**: Use LLVM IR shims (`runtime/llvm_shims.ll`) that accept i64 values or List pointers and construct the required arrays internally. `vela_make_fn_type_i64(ret, elem, count, vararg)` for function types, `vela_build_call(builder, fn_ty, callee, args_list, name)` for calls (pass List<u64> as args_list).
- **Obsoleted by**: stage2 proper LLVM bindings with typed pointers (M4)
- **Source**: struggle (3 build cycles)

### P-LIVE-015: `string[i]` calls `List.__index` — use `.byte_at(i)` instead

- **Symptom**: Segfault in `List.__index` at address like `0x676e69727473` (ASCII string content). Crashes velac2 on every file if any code path uses `str[i]`.
- **Root cause**: velac1 compiles `string[i]` as `List.__index(string_ptr, i)`, which treats the string pointer as a `List` struct `{data: *i64, len: i64}`. It reads the first 8 bytes of string content as a data pointer and dereferences it.
- **Workaround**: Always use `my_string.byte_at(i)` for character access. Never use `my_string[i]`.
- **Obsoleted by**: stage2 with proper string indexing
- **Source**: bisected during M10 self-compile (lexer.vl change: `tok.lexeme[0]` → `tok.lexeme.byte_at(0)`)

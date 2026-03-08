# Stage 2 — Workaround Catalog

**Purpose:** Comprehensive catalog of all workarounds, limitations, and
postponed features in stage2 source code caused by velac1 (stage1) constraints.
Each entry documents the limitation, affected files, workaround pattern, proper
implementation, and planned resolution stage.

**Resolution stages:**
- **stage2.1** — Compiled by velac2; same source tree with compat layer swapped
- **stage3** — Full production compiler with extended features

---

## Summary

| ID | Category | Severity | Files Affected | Resolution |
|----|----------|----------|----------------|------------|
| W-001 | String comparison | Critical | 10+ files | stage2.1 |
| W-002 | No index assignment | High | 3 files | stage2.1 |
| W-003 | u64 for all pointers | High | FFI + codegen | stage2.1 |
| W-004 | Runtime shims | High | 5+ files | stage2.1 |
| W-005 | Cross-module decl injection | High | build.sh | stage2.1 |
| W-006 | No `as` casts | Medium | main.vl + others | stage2.1 |
| W-007 | No `!` negation operator | Medium | checker, parser | stage2.1 |
| W-008 | No `.clone()` method | Medium | MIR files | stage2.1 |
| W-009 | Raw strings in interpolation | Low | codegen, ffi | stage2.1 |
| W-010 | Em dashes in comments | Low | all files | stage2.1 |
| W-011 | Multi-line call trailing comma | Low | all files | stage2.1 |
| W-012 | Borrow checker stubs | High | mir/borrow.vl | stage2.1 |
| W-013 | No map iteration | Medium | checker/init.vl | stage2.1 |
| W-014 | No nested generics | Medium | checker/init.vl | stage2.1 |
| W-015 | Float storage as strings | Low | mir/builder_expr.vl | stage2.1 |
| W-016 | Reference assignment | Medium | ffi/core.vl | stage2.1 |
| W-017 | Enum payload struct naming | Medium | ffi/types.vl + others | stage2.1 |
| W-018 | Extern fn redeclaration | Low | all files | stage2.1 |

---

## W-001: String Comparison is Pointer Equality

**velac1 limitation:** `==` on strings compiles to `icmp eq i64` (pointer
comparison), not content comparison.

**Workaround:** All code uses `str_eq(a, b)` from the types module for
string comparisons. This is a runtime function that compares byte-by-byte.

**Affected files:**
- `token/token.vl` — keyword lookup
- `types/builtin.vl` — type name resolution (~8 call sites)
- `types/display.vl` — type display formatting
- `checker/checker.vl` — scope lookup
- `checker/resolve.vl` — type resolution
- `checker/init.vl` — variable tracking
- `checker/decl.vl` — declaration processing
- `checker/expr.vl` — expression checking
- `checker/secret.vl` — secret type detection
- `checker/encoding.vl` — encoding type checks
- `ffi/core.vl` — calling convention lookup
- `ffi/types.vl` — type name matching
- `ffi/llvm_bind.vl` — predicate/linkage helpers

**Current pattern:**
```vela
// WORKAROUND: must use str_eq, not ==
if str_eq(name, "i32") { return builtin_i32() }
```

**Proper implementation (stage2.1):**
```vela
if name == "i32" { return builtin_i32() }
```

**Resolution:** stage2.1 — velac2 implements proper string value comparison.
Compat layer: `string_equal(a, b)` function that maps to `str_eq()` in stage2
and `==` in stage2.1. During stage2.1 migration, replace all `str_eq()` calls
with `==` directly since velac2 handles it correctly.

---

## W-002: No Index Assignment on Lists

**velac1 limitation:** `list[i] = value` is not supported. Lists are immutable
once elements are added.

**Workaround:** Rebuild the entire list with the modified element. Helper
functions `set_u64()` and `set_bool()` are duplicated across files.

**Affected files:**
- `mir/escape.vl:672-685` — `set_u64()` helper
- `mir/analysis.vl:477-489` — `set_u64()` helper (duplicate)
- `mir/cfg.vl:553-590` — both `set_u64()` and `set_bool()` helpers

**Current pattern:**
```vela
fn set_u64(list: &List<u64>, index: i64, value: u64) List<u64> {
    var result = List<u64>.new()
    for i in 0..list.len() {
        if i == index {
            result.push(value)
        } else {
            result.push(list[i])
        }
    }
    return result
}
```

**Proper implementation (stage2.1):**
```vela
list[index] = value
```

**Resolution:** stage2.1 — velac2 implements index assignment on List.
Remove all `set_u64`/`set_bool` helpers and replace with direct assignment.
This also eliminates O(n) overhead per element update.

---

## W-003: u64 for All Pointer Types

**velac1 limitation:** No pointer types (`*T`, `&T` at the IR level).
All LLVM opaque handles (LLVMContextRef, LLVMModuleRef, etc.) and C
pointers are represented as `u64`.

**Workaround:** All FFI function declarations use `u64` for pointer params
and return types. Wrapper structs hold `handle: u64` fields.

**Affected files:**
- `ffi/llvm_bind.vl` — all 141 declarations use u64
- `codegen/llvm_api.vl` — IrContext, IrModule structs with u64 handles
- `codegen/ir_builder.vl` — IrBuilder with u64 handle
- `ffi/types.vl` — CType uses u64 for pointers
- `ffi/core.vl` — FfiFuncDecl uses u64

**Current pattern:**
```vela
pub fn LLVMContextCreate() u64  // actually returns LLVMContextRef (ptr)
pub struct IrContext { handle: u64 }
```

**Proper implementation (stage2.1):**
```vela
pub fn LLVMContextCreate() *opaque  // or typed pointer
pub struct IrContext { handle: *LLVMOpaqueContext }
```

**Resolution:** stage2.1 — velac2 implements pointer types per DEC-037.
The wrapper structs can use typed pointers for better safety.

---

## W-004: Runtime Shim Functions

**velac1 limitation:** Cannot pattern-match on complex enums or access
struct fields through enum payloads. Cannot call libc functions directly.

**Workaround:** Assembly-level shim functions prefixed with `__` that
extract enum tags, payloads, and struct fields. Implemented in `.ll` files
in stdlib0.

**Affected shims:**
- Enum access: `__decl_tag()`, `__decl_payload()`, `__as_fndecl()`,
  `__fndecl_name()`, `__fndecl_has_body()`, `__fndecl_params()`,
  `__fndecl_body_block()`
- Type access: `__param_name()`, `__param_type_expr()`,
  `__named_type_name()`
- Generic enum: `__enum_tag()`, `__enum_payload()`
- List: `__list_len()`, `__list_get()`, `__token_list_len()`
- Platform: `__vela_get_argc()`, `__vela_get_argv()`,
  `__vela_page_alloc()`, `__libc_open()`, `__libc_read()`,
  `__libc_write()`, `__libc_close()`

**Affected files:**
- `codegen/codegen.vl:12-25` — 14 shim declarations
- `main.vl:10-18` — platform/libc shims
- `parser/expr.vl:14-15` — token list shims
- Various files throughout

**Proper implementation (stage2.1):**
```vela
// Direct match on enum — no shim needed
match decl {
    FnDecl(fd) => emit_fn(fd)
    StructDecl(sd) => emit_struct(sd)
}
```

**Resolution:** stage2.1 — velac2 supports proper pattern matching on
complex enums with payload access. All `__` shim functions become unnecessary.
The stdlib0 `.ll` shim files can be retired.

---

## W-005: Cross-Module Declaration Injection (build.sh)

**velac1 limitation:** Each `.vl` file is compiled independently. There is
no module system — files cannot see declarations from other files.

**Workaround:** build.sh phase 3 (lines 188-271) extracts all function
definitions from compiled `.ll` files, converts them to declarations, and
injects them into every other file. Then deduplicates by function name.

**Current build process:**
1. Compile each `.vl` → `.ll` independently
2. Extract all `define` signatures → create `declare` versions
3. Inject declarations into every `.ll` file
4. Deduplicate (remove declares that conflict with defines in same file)
5. Compile `.ll` → `.o` → link

**Proper implementation (stage2.1):**
```vela
use checker.resolve { resolve_type }
use types.builtin { lookup_builtin }
```

**Resolution:** stage2.1 — velac2 implements proper module system with
`use` imports per DEC-015. The entire declaration injection phase in
build.sh becomes unnecessary. Build simplifies to:
compile all `.vl` → `.ll` (with import resolution) → `.o` → link.

---

## W-006: No `as` Type Casts

**velac1 limitation:** The `as` keyword for type conversion is not
supported. Must use constructor-style casts like `u64(expr)`.

**Affected files:**
- `main.vl:55` — `u64(size + 1)` instead of `(size + 1) as u64`
- Various files using `i64()`, `u64()`, `i32()` constructor casts

**Proper implementation (stage2.1):**
```vela
const size = (input.len() + 1) as u64
```

**Resolution:** stage2.1 — velac2 implements `as` casts per DEC-029.

---

## W-007: No `!` Negation Operator

**velac1 limitation:** The `!` boolean negation operator is not supported.
Must use `not` keyword or comparison patterns.

**Affected files:**
- `checker/expr.vl` — `not is_valid` instead of `!is_valid`
- `parser/parser.vl` — various boolean negation patterns
- Throughout codebase

**Current pattern:**
```vela
if not has_body { return }
```

**Proper implementation (stage2.1):**
Both `not` and `!` will be supported. `not` is already the canonical Vela
keyword, so this is a style preference rather than a functional limitation.
No migration needed.

**Resolution:** stage2.1 — velac2 supports both `!` and `not`.

---

## W-008: No `.clone()` Method

**velac1 limitation:** Cannot call `.clone()` on values. Must manually
reconstruct or copy through assignment.

**Affected files:**
- `mir/builder.vl` — manual struct reconstruction
- `mir/analysis.vl` — list copying via iteration

**Resolution:** stage2.1 — velac2 implements Clone trait.

---

## W-009: Raw Strings in Interpolation Break Parser

**velac1 limitation:** `r"{"` inside string interpolation causes parse
failure. velac1's lexer interprets the inner `"` as closing the outer string.

**Workaround:** Store raw strings in variables first, then interpolate.

**Affected files:**
- `codegen/codegen.vl:35-36` — `lb: r"{"`, `rb: r"}"`
- `ffi/types.vl` — LLVM struct syntax

**Current pattern:**
```vela
const lb = r"{"
const rb = r"}"
println("define i64 @main() {lb}")
```

**Proper implementation (stage2.1):**
```vela
println("define i64 @main() {r\"{\"}")
// Or with escape: println("define i64 @main() \{")
```

**Resolution:** stage2.1 — velac2 handles nested string lexing correctly.

---

## W-010: Em Dashes in Comments Break Lexer

**velac1 limitation:** Multi-byte UTF-8 characters (like `—`, U+2014,
3-byte sequence) in comments cause parse failure. velac1's byte-at-a-time
lexer cannot handle multi-byte characters.

**Workaround:** Use ASCII only in comments. Replace `—` with `--`.

**Resolution:** stage2.1 — velac2 has proper UTF-8 lexer per DEC-019.

---

## W-011: Multi-Line Call Trailing Comma

**velac1 limitation:** Function calls with arguments on separate lines
fail if a trailing comma appears before the closing paren.

**Workaround:** Keep calls single-line or avoid trailing commas.

**Resolution:** stage2.1 — velac2 parser handles trailing commas.

---

## W-012: Borrow Checker State Stubs

**velac1 limitation:** Cannot modify through `&mut List` properly.
Borrow state accumulation across CFG blocks is non-functional.

**Workaround:** `set_borrow()` and `release_borrow()` in `mir/borrow.vl`
are stub functions that don't actually modify state.

**Affected files:**
- `mir/borrow.vl:170-179` — stub implementations

**Resolution:** stage2.1 — velac2 supports mutable reference semantics.
Borrow checker becomes fully functional with proper state propagation.

---

## W-013: No Map Iteration

**velac1 limitation:** `for entry in map` is not supported. Cannot
iterate over Map entries.

**Workaround:** Use parallel Lists instead of Map.

**Affected files:**
- `checker/init.vl:22-70` — `InitTracker` uses `List<string>` +
  `List<i64>` instead of `Map<string, i64>`

**Resolution:** stage2.1 — velac2 supports Map iteration.

---

## W-014: No Nested Generics

**velac1 limitation:** `List<List<T>>` and similar nested generic types
are not supported.

**Workaround:** Flatten data structures or use multiple parallel lists.

**Resolution:** stage2.1 — velac2 supports nested generics.

---

## W-015: Float Storage as Strings in MIR

**velac1 limitation:** Proper float literal handling in MIR is incomplete.

**Workaround:** Float values stored as strings: `const s = "{e.value}"`.

**Affected files:**
- `mir/builder_expr.vl:75`

**Resolution:** stage2.1 — velac2 handles float literals natively in MIR.

---

## W-016: Reference Assignment Limitations

**velac1 limitation:** Cannot assign through references cleanly.
`&mut` semantics are limited.

**Workaround:** Return new values instead of modifying through references.

**Affected files:**
- `ffi/core.vl:220` — documented workaround comment

**Resolution:** stage2.1 — velac2 implements full mutable reference semantics.

---

## W-017: Enum Payload Struct Naming Convention

**velac1 limitation:** velac1 synthesizes match-extracted type names as
`{VariantName}{EnumName}`. Struct payloads in enums MUST follow this
naming pattern or field access generates undefined symbols.

**Workaround:** Name enum payload structs as `{VariantName}{EnumName}`:
`PtrCType` (not `CPtrInfo`), `ArrayCType` (not `CArrayInfo`).

**Affected files:**
- `ffi/types.vl` — CType enum payload structs
- `hir/hir.vl` — HirExpr payload structs
- `ast/ast.vl` — Expr/Stmt/Decl payload structs

**Resolution:** stage2.1 — velac2 uses proper pattern matching with
user-defined struct names. No naming convention constraint.

---

## W-018: Extern Function Redeclaration Across Files

**velac1 limitation:** Each file compiled independently; cannot see
declarations from other files. Functions used across files must be
redeclared as bodyless `fn` in each file.

**Workaround:** Every file that calls an extern function (println,
str_eq, LLVM functions, shims) must redeclare it at the top.

**Affected files:** Virtually every `.vl` file in stage2.

**Current pattern (every file):**
```vela
fn println(s: string) void
fn eprintln(s: string) void
fn str_eq(a: string, b: string) bool
```

**Resolution:** stage2.1 — velac2's module system eliminates this.
Functions imported via `use` statements.

---

## Migration Priority

### Phase 1 — High-Impact, Easy Migration (stage2.1 initial)
1. **W-001** String comparison — global search-replace str_eq → ==
2. **W-018** Extern redeclarations — add proper `use` imports
3. **W-006** `as` casts — syntactic improvement
4. **W-011** Trailing commas — format with `vela fmt`

### Phase 2 — Structural Improvements (stage2.1 core)
5. **W-005** Module system — remove build.sh injection phase
6. **W-004** Runtime shims — replace with proper pattern matching
7. **W-002** Index assignment — remove set_u64/set_bool helpers
8. **W-013** Map iteration — rewrite InitTracker with Map
9. **W-014** Nested generics — simplify data structures

### Phase 3 — Deep Improvements (stage2.1 advanced)
10. **W-003** Pointer types — retype FFI layer
11. **W-012** Borrow checker — make fully functional
12. **W-017** Enum naming — use natural struct names
13. **W-016** Reference assignment — enable &mut semantics
14. **W-009** Raw string interpolation — remove variable workaround
15. **W-010** UTF-8 comments — use Unicode freely
16. **W-015** Float MIR — native float handling

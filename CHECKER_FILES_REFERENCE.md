# Vela Stage2 Checker Files - Complete Reference

## All Checker Files (13 total)

Located in: `/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/`

### 1. **checker.vl** - Core Infrastructure
- **Purpose**: Main Checker struct, scopes, symbols, type/function registry
- **Key Types**:
  - `Checker` struct (errors, scope, types map, funcs map)
  - `Scope` struct (parent, symbols map)
  - `Symbol` struct (name, type, mutable flag)
  - `ImplRecord` struct (trait implementation tracking)
- **Key Methods**:
  - `Checker.new()` - constructor
  - `error(pos, msg)` - error reporting
  - `register_struct()`, `register_enum()`, `register_func()` - Pass 1
  - `check()` - two-pass checking
- **Pattern Source**: Error accumulation example in documentation

### 2. **bounds.vl** - Array/Slice/String Index Bounds Checking
- **Purpose**: Validates indexing and slicing per DEC-028
- **Key Functions**:
  - `check_index_bounds()` - validates array/slice/string indices
  - `check_slice_bounds()` - validates slice bounds (low <= high)
  - `is_indexable()` - checks if type can be indexed
  - `element_type()` - returns element type of indexable
  - `try_extract_int_literal()` - compile-time bounds checking
  - Integer literal parsers (hex, binary, decimal)
- **Pattern Source**: String interpolation, str_eq usage, error messages

### 3. **overflow.vl** - Integer Overflow and Arithmetic Safety (DEC-029)
- **Purpose**: Operator family validation (standard, wrapping, saturating, division)
- **Key Functions**:
  - `check_overflow()` - main entry point
  - `check_division_by_zero()` - detects literal 0 divisors
  - `check_shift_bounds()` - validates shift amounts
  - Helper functions: `is_arithmetic_op()`, `is_wrapping_op()`, etc.
- **Notable Pattern**: Free functions for operator classification
- **Pattern Source**: Control flow, string interpolation in errors

### 4. **encoding.vl** - String Encoding Type Checking (DEC-127)
- **Purpose**: UTF-8/ASCII conversion validation, profile-gated functions
- **Key Functions**:
  - `make_result_type()` - constructs Result<T, E> types
  - `make_error_struct()` - creates error struct types
  - `profile_name()`, `profile_from_name()` - profile handling
  - `gated_function_names()`, `gated_min_profiles()` - function registry
  - `find_gated_index()` - manual list iteration for gated functions
  - `register_encoding_types()` - registers conversion functions
  - `check_encoding_call()` - dispatches encoding validation
- **Pattern Source**: List operations, type construction, string comparison

### 5. **secret.vl** - Secret<T> Type Checking (DEC-030)
- **Purpose**: Secret wrapper type validation (prevents information leaks)
- **Key Functions**:
  - `make_secret_type()` - constructs Secret<T>
  - `is_secret_type()` - checks if type is Secret
  - `unwrap_secret_inner()` - extracts T from Secret<T>
  - `register_secret_type()` - registers Secret and methods
- **Notable Pattern**: Generic type handling, type predicates

### 6. **async_check.vl** - Async/Await Effect Validation (DEC-011, 020, 021)
- **Purpose**: Validates async contexts, effect annotations, await placement
- **Key Types**:
  - `EffectKind` enum - 6 effect categories (Pure, IO, Async, Blocking, NoPanic, Alloc)
  - `AsyncContext` enum - 4 context types
  - `AsyncCheckError` enum - 6 error types
  - `AsyncCheckResult` struct - violation result
  - `AsyncChecker` struct - stateful checker
  - `EffectSet` struct - tracks active effects
- **Key Functions**:
  - `check_await_valid()` - await placement validation
  - `check_async_call()` - async call validation
  - `check_spawn_valid()` - taskgroup.spawn validation
  - `check_effect_propagation()` - effect annotation checking
  - Context management: `checker_enter_async()`, `checker_exit_async()`
- **Pattern Source**: COMPLETE VIOLATION PATTERN EXAMPLE
  - Demonstrates full 6-part pattern with enums, structs, validators, helpers

### 7. **arena.vl** - Arena Type Checking
- **Purpose**: Arena allocation method validation
- **Key Functions**:
  - `register_arena_type()` - registers Arena and methods
  - `make_arena_type()` - constructs Arena struct
  - Arena method validators for: `create()`, `destroy()`, `alloc()`, `alloc_slice()`, `reset()`
- **Notable Pattern**: Type construction, generic instantiation

### 8. **expr.vl** - Expression Type Checking
- **Purpose**: Type checking for expressions
- **Key Operations**: Likely handles:
  - Operator type checking
  - Function call validation
  - Literal type inference
  - Binary/unary operations

### 9. **decl.vl** - Declaration Checking
- **Purpose**: Function, impl, and test declaration validation
- **Key Functions**:
  - `check_fn_decl()` - function body checking with scope
  - `check_impl_decl()` - impl block validation
  - `check_test_decl()` - test block checking
- **Pattern Source**: Scope management, Option matching, early error return

### 10. **init.vl** - Initialization Checking
- **Purpose**: Struct/enum initialization validation
- **Key Operations**: Likely validates:
  - All required fields initialized
  - No duplicate field initialization
  - Type compatibility of init values

### 11. **resolve.vl** - Name Resolution
- **Purpose**: Symbol resolution and type lookup
- **Key Operations**:
  - Variable/function/type name resolution
  - Scope traversal
  - Shadowing detection

### 12. **precedence.vl** - Operator Precedence Checking
- **Purpose**: Validates operator precedence rules
- **Key Operations**:
  - Expression association validation
  - Precedence conflict detection

### 13. **narrowing.vl** - Type Narrowing
- **Purpose**: Type narrowing in conditional branches
- **Key Operations**:
  - Narrowing in `if` blocks
  - Guard pattern handling

---

## Checker Method Organization

### In checker.vl (impl Checker blocks):
- Error reporting: `error(pos, msg)`
- Registration (Pass 1): `register_struct()`, `register_enum()`, `register_func()`, etc.
- Checking (Pass 2): `check_fn_decl()`, `check_impl_decl()`, `check_test_decl()`
- Utility: `resolve_type()`, scope management

### In bounds.vl (impl Checker blocks):
- Index bounds validation: `check_index_bounds()`
- Slice bounds validation: `check_slice_bounds()`
- Indexable checks: `is_indexable()`, `element_type()`

### In overflow.vl (impl Checker blocks):
- Overflow checking: `check_overflow()`
- Division validation: `check_division_by_zero()`
- Shift validation: `check_shift_bounds()`

### In async_check.vl (impl Checker):
- Async validation functions

### In secret.vl (impl Checker):
- Secret type registration

### In encoding.vl (impl Checker):
- Encoding validation
- Profile checking

### In arena.vl (impl Checker):
- Arena method validation

---

## Key Patterns by File

### bounds.vl
```vl
// String comparison
if str_eq(p.name, "string") { ... }

// Error with interpolation
self.error(idx.lb_pos, "index {val} out of bounds for array of size {arr.size}")

// Type name in message
"cannot index into type '{type_name(base_type)}'"

// Option matching
match index_val {
    Option.Some(val) => { ... }
    Option.None => { ... }
}

// Nested matching
match base_type {
    Type.Array(arr) => { ... }
    Type.Slice(_) => { ... }
    _ => { }
}
```

### async_check.vl
```vl
// Error enum
pub enum AsyncCheckError {
    AwaitOutsideAsync
    AsyncCallWithoutAwait
    // ...
}

// Result struct
pub struct AsyncCheckResult {
    is_valid: bool
    error_kind: AsyncCheckError
    message: string
}

// Validation function
pub fn check_await_valid(...) AsyncCheckResult {
    if condition {
        return AsyncCheckResult{ is_valid: true, ... message: "" }
    }
    return AsyncCheckResult{ is_valid: false, ... message: "..." }
}

// Name helper
pub fn async_check_error_name(err: AsyncCheckError) string {
    match err {
        AsyncCheckError.Type => { return "Type" }
    }
}
```

### encoding.vl
```vl
// List creation
var args = List<Type>.new()
args.push(ok_type)

// Struct with List fields
FuncTypeInfo{
    name: "from_utf8",
    params: from_utf8_params,
    ret: make_result_type(TYPE_STRING, utf8_err),
    type_params: List<string>.new(),
    effects: List<string>.new(),
}

// List indexing
const profiles = gated_min_profiles()
const required = profiles[idx]
```

---

## File Dependencies

```
checker.vl (core)
├── bounds.vl (uses Checker)
├── overflow.vl (uses Checker)
├── async_check.vl (uses Checker)
├── encoding.vl (uses Checker)
├── secret.vl (uses Checker)
├── arena.vl (uses Checker)
├── expr.vl (uses Checker)
├── decl.vl (uses Checker)
├── init.vl (uses Checker)
├── resolve.vl (uses Checker)
├── precedence.vl (uses Checker)
└── narrowing.vl (uses Checker)

Common dependencies:
- types.vl (str_eq, type_name, Type definitions)
- ast.vl (AST node definitions)
- token.vl (Pos, TokenKind)
- diagnostic.vl (Diagnostic structures)
```

---

## Two-Pass Checking Strategy

### Pass 1 (Registration)
All checker files call registration functions in checker.vl:
- `register_struct()` - from StructDecl
- `register_enum()` - from EnumDecl
- `register_func()` - from FnDecl
- `register_trait()` - from TraitDecl
- `register_type_alias()` - from TypeAliasDecl

This builds the type registry before checking bodies.

### Pass 2 (Checking)
Specific checkers validate semantics:
- bounds.vl validates indexing
- overflow.vl validates arithmetic
- async_check.vl validates async contexts
- encoding.vl validates encoding operations
- secret.vl validates secret types
- etc.

---

## Reading Order for Understanding

1. **checker.vl** - Understand core Checker struct and two-pass design
2. **async_check.vl** - Study complete violation pattern
3. **bounds.vl** - See string/error patterns in practice
4. **encoding.vl** - See list operations in practice
5. **Other files** - Study specific check implementations

---

## When Adding a New Violation Check

1. Choose or create an error enum (see async_check.vl)
2. Create a result struct with `is_valid`, `error_kind`, `message`
3. Write validation functions returning the result struct
4. Add helper function mapping enum variants to strings
5. Implement in Checker using `impl Checker { ... }` block
6. Call from appropriate parent checker function
7. Accumulate errors in Checker.errors list

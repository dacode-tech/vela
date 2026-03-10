# VELA STAGE2 COMPILER CONVENTIONS - COMPLETE DOCUMENTATION INDEX

This directory contains comprehensive documentation of the Vela stage2 compiler conventions used in the checker package and throughout the codebase.

## Quick Start Files

### 1. **QUICK_REFERENCE.md** ⭐ START HERE
   - **Purpose**: Fast lookup reference for common patterns
   - **Content**: 
     - String comparison with `str_eq()`
     - String interpolation with `{}`
     - List operations (create, push, iterate, index)
     - Enum pattern for violations/errors
     - Error message conventions
     - Function signatures
     - Struct initialization
     - Control flow patterns
   - **Best for**: Quick syntax checks while coding

### 2. **REAL_CODE_EXAMPLES.md** ⭐ LEARN BY EXAMPLE
   - **Purpose**: Real examples copied directly from the codebase
   - **Content**:
     - Complete violation pattern from async_check.vl (enum + struct + validation + helper)
     - String interpolation examples from bounds.vl
     - String comparison with str_eq from bounds.vl
     - List operations from encoding.vl
     - Enum matching patterns from async_check.vl
     - Struct with methods from diagnostic.vl
     - Checker error accumulation from checker.vl
     - Option pattern usage
     - Multiple error check patterns from overflow.vl
   - **Best for**: Understanding real-world code patterns

## Comprehensive References

### 3. **VELA_CONVENTIONS.md** 📚 COMPLETE GUIDE
   - **Purpose**: Exhaustive reference for all conventions
   - **Sections** (15 total):
     1. All .vl files list
     2. Import patterns
     3. Struct definitions (3 examples)
     4. Enum definitions (5 examples)
     5. Matching on enums (3 patterns)
     6. Function signatures (3 patterns)
     7. String operations & concatenation
     8. List operations (5 patterns)
     9. Error/violation types
     10. Diagnostic enum naming
     11. Optional/Option types
     12. Type system
     13. Control flow
     14. Mutable vs immutable references
     15. Complete violation pattern example
   - **Best for**: Deep understanding and reference lookup

## Directory Structure

```
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/
├── arena.vl              (Arena type checking)
├── async_check.vl        (Async/await validation)
├── bounds.vl             (Index bounds checking)
├── checker.vl            (Main checker infrastructure)
├── decl.vl               (Declaration checking)
├── encoding.vl           (String encoding validation)
├── expr.vl               (Expression checking)
├── init.vl               (Initialization checking)
├── narrowing.vl          (Type narrowing)
├── overflow.vl           (Integer overflow checking)
├── precedence.vl         (Operator precedence)
├── resolve.vl            (Name resolution)
└── secret.vl             (Secret type checking)
```

## Key Patterns At A Glance

### String Handling
```vl
// COMPARISON - use str_eq():
if str_eq(name, "target") { }

// CONCATENATION - use {} interpolation:
"value: {val}, type: {type_name(t)}"

// NO string_concat function
// NO + operator for strings
// NO == for string comparison
```

### List Operations
```vl
var list = List<Type>.new()   // Create
list.push(item)                // Add
for x in list { }              // Iterate
const len = list.len()         // Length
const val = list[i]            // Index (0-based)
```

### Enum Pattern for Violations
1. **Define Error Enum**: `pub enum MyError { Type1 Type2 }`
2. **Define Result Struct**: Fields for `is_valid`, `error_kind`, `message`, etc.
3. **Create Validators**: Return Result struct with both success and failure cases
4. **Add Name Helper**: Function mapping enum variants to strings
5. **Accumulate**: Store results in List field

### Error Messages
- No period at end
- Single quotes for code: `'typename'`
- Include context: `"expected X, got Y"`
- Use interpolation: `"size {val}"`
- Format: `"{pos.format()}: {message}"`

## Vela Language Restrictions (Subset 1)

### Not Supported
- ❌ Closures
- ❌ `async`/`await` syntax (yet)
- ❌ `!` negation operator (use `not`)
- ❌ `as` type casts (use typed declarations)
- ❌ Index assignment
- ❌ String `==` equality (use `str_eq()`)
- ❌ String `+` concatenation (use `{}` interpolation)
- ❌ Non-ASCII comments

### Always Use
- ✅ `match` for pattern matching
- ✅ `const` for immutable bindings
- ✅ `var` for mutable bindings
- ✅ `if` for conditionals (no parens)
- ✅ `for` with `in` for iteration
- ✅ `not` for negation
- ✅ `&Type` and `&mut Type` for references
- ✅ `pub fn` and `fn` for functions
- ✅ `impl Type { }` for methods
- ✅ `use` for imports

## Common Type Aliases

```vl
// Import from types module:
use types {
    Type, PrimType, RefTypeInfo, SliceTypeInfo,
    ArrayTypeInfo, StructTypeInfo, EnumTypeInfo,
    FuncTypeInfo, GenericInstInfo, TypeParamInfo,
    str_eq, type_name, is_integer, is_numeric,
    TYPE_I8, TYPE_I16, TYPE_I32, TYPE_I64,
    TYPE_U8, TYPE_U16, TYPE_U32, TYPE_U64,
    TYPE_F32, TYPE_F64, TYPE_BOOL, TYPE_STRING,
    TYPE_BYTE, TYPE_VOID,
}

// Use Option<T> for nullable:
parent: Option<&Scope>
match opt {
    Option.Some(val) => { }
    Option.None => { }
}

// Use List<T> for collections:
errors: List<string>
variants: List<VariantInfo>

// Use Map<K, V> for maps:
types: Map<string, Type>
```

## Examples by File

### async_check.vl - Complete Violation Pattern
- Error enum: `AsyncCheckError` (6 variants)
- Result struct: `AsyncCheckResult` (with is_valid, error_kind, message)
- Validators: `check_await_valid`, `check_async_call`, `check_spawn_valid`, `check_effect_propagation`
- Name helpers: `async_check_error_name`, `async_context_name`, `effect_kind_name`
- Accumulation: `checker_add_error`, `checker_add_warning`

### bounds.vl - String & Error Handling
- String comparison: `str_eq(p.name, "string")`
- Error messages with interpolation: `"index {val} out of bounds for array of size {arr.size}"`
- Type name in messages: `'{type_name(base_type)}'`
- Match on Option: `match index_val { Option.Some(val) => ... }`

### encoding.vl - List Operations
- Creating: `var args = List<Type>.new()`
- Adding: `args.push(ok_type)`
- Indexing: `const required = profiles[idx]`
- Length check: `if i < len { }`
- String comparison: `if str_eq(names[i], func_name)`

### diagnostic.vl - Struct with Methods
- Method inside struct definition
- Mutable method: `pub fn with_suggestion(self: &mut Diagnostic, ...)`
- Immutable method: `pub fn format(self: &Diagnostic) string`
- Enum matching in methods

### checker.vl - Checker Infrastructure
- Struct with List and Map fields
- Constructor pattern with initialization
- Method on struct: `fn error(self: &mut Checker, pos: Pos, msg: string)`
- Error accumulation: `self.errors.push("{pos.format()}: {msg}")`

## File-by-File Quick Lookup

| File | Key Patterns | Examples |
|------|--------------|----------|
| **bounds.vl** | String comparison, error messages, Option matching | `str_eq()`, interpolation, nested match |
| **async_check.vl** | Complete violation pattern, enum matching | Error enum, result struct, validators |
| **encoding.vl** | List operations, string in errors | List.new(), push, indexing |
| **overflow.vl** | Multiple validation checks, early return | Error handling, type checking |
| **diagnostic.vl** | Struct methods, enum matching | Mutable/immutable methods, match patterns |
| **checker.vl** | Checker infrastructure, error accumulation | Struct with fields, error method |
| **decl.vl** | Scope management, function declarations | Option matching, scope nesting |
| **arena.vl** | Type construction, generic instantiation | List creation, type builders |

## When Writing New Checker Violation Checks

1. **Define your error enum** - what kinds of violations exist?
2. **Define result struct** - `is_valid`, `error_kind`, `message`, position info
3. **Write validators** - return both success (empty message) and error cases
4. **Add name helper** - convert enum variants to readable strings
5. **Implement in Checker** - add `impl Checker { ... }` methods
6. **Use consistent messaging** - follow conventions for error messages
7. **Test with examples** - add test cases in test blocks

## Building a Complete Check

From async_check.vl as template:

```vl
// 1. Define error enum
pub enum MyCheckError {
    ViolationType1
    ViolationType2
}

// 2. Define result struct
pub struct MyCheckResult {
    is_valid: bool
    error_kind: MyCheckError
    source_line: u64
    source_col: u64
    message: string
}

// 3. Write validators (free functions)
pub fn check_violation(/* args */) MyCheckResult {
    if condition {
        return MyCheckResult{ is_valid: true, ... message: "" }
    }
    return MyCheckResult{ is_valid: false, ... message: "error text" }
}

// 4. Name helper
pub fn my_check_error_name(err: MyCheckError) string {
    match err {
        MyCheckError.ViolationType1 => { return "ViolationType1" }
    }
}

// 5. Checker impl block
impl Checker {
    pub fn check_my_violations(self: &mut Checker) void {
        let result = check_violation(...)
        if not result.is_valid {
            self.error(pos, result.message)
        }
    }
}
```

## Common Pitfalls to Avoid

1. **String comparison**: Use `str_eq()`, NOT `==`
2. **String concat**: Use `{}` interpolation, NOT `+`
3. **Negation**: Use `not`, NOT `!`
4. **Casts**: Use typed declaration, NOT `as`
5. **List mutation**: Use `.push()`, NOT index assignment
6. **Option unwrapping**: Use `match`, NOT direct access
7. **Mutable references**: Use `&mut` in method signature when modifying
8. **Error messages**: No period, single quotes for code, include context

## Files You Should Read

**In Order:**
1. **QUICK_REFERENCE.md** - Get syntax patterns (15 min)
2. **REAL_CODE_EXAMPLES.md** - See real implementations (20 min)
3. **async_check.vl** - Study complete example (20 min)
4. **bounds.vl** - Study string/list patterns (15 min)
5. **VELA_CONVENTIONS.md** - Full reference when needed (reference)

**Total Time to Proficiency**: ~90 minutes

## Key Files in Codebase

- `/Users/mouse/RPM/vela/bootstrap/stage2/src/types/types.vl` - Type system definitions
- `/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/async_check.vl` - Best example of violation pattern
- `/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/bounds.vl` - String/error patterns
- `/Users/mouse/RPM/vela/bootstrap/stage2/src/diagnostic/diagnostic.vl` - Diagnostic system
- `/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/checker.vl` - Core checker infrastructure

## Version Info

- **Vela Stage 2**: Compiler written in Vela (subset 1)
- **Language Subset**: Excludes closures, async/await syntax, `!` operator, `as` casts, string `==`, string `+`
- **Documentation Date**: March 2025
- **All Examples**: Actual code from production checker

---

**Questions?** Check REAL_CODE_EXAMPLES.md for the exact pattern you need, or VELA_CONVENTIONS.md for detailed explanation.

**Ready to code?** Use QUICK_REFERENCE.md alongside the real examples and you're good to go!

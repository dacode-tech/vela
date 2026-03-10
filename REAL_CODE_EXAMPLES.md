# REAL CODE EXAMPLES FROM VELA CHECKER

## EXAMPLE 1: Complete Violation Pattern (from async_check.vl)

### Error Enum Definition (lines 69-76)
```vl
pub enum AsyncCheckError {
    AwaitOutsideAsync
    AsyncCallWithoutAwait
    BlockingInAsync
    IOWithoutAnnotation
    SpawnOutsideTaskGroup
    EffectMismatch
}
```

### Result Struct Definition (lines 86-92)
```vl
pub struct AsyncCheckResult {
    is_valid: bool
    error_kind: AsyncCheckError
    source_line: u64
    source_col: u64
    message: string
}
```

### Validation Function Creating Both Valid and Invalid Results (lines 298-315)
```vl
pub fn check_await_valid(checker: &AsyncChecker, line: u64, col: u64) AsyncCheckResult {
    if checker_is_in_async(checker) {
        return AsyncCheckResult{
            is_valid: true,
            error_kind: AsyncCheckError.AwaitOutsideAsync,
            source_line: line,
            source_col: col,
            message: ""
        }
    }
    return AsyncCheckResult{
        is_valid: false,
        error_kind: AsyncCheckError.AwaitOutsideAsync,
        source_line: line,
        source_col: col,
        message: "await can only be used inside async functions"
    }
}
```

### Error Name Helper (lines 139-148)
```vl
pub fn async_check_error_name(err: AsyncCheckError) string {
    match err {
        AsyncCheckError.AwaitOutsideAsync => { return "AwaitOutsideAsync" }
        AsyncCheckError.AsyncCallWithoutAwait => { return "AsyncCallWithoutAwait" }
        AsyncCheckError.BlockingInAsync => { return "BlockingInAsync" }
        AsyncCheckError.IOWithoutAnnotation => { return "IOWithoutAnnotation" }
        AsyncCheckError.SpawnOutsideTaskGroup => { return "SpawnOutsideTaskGroup" }
        AsyncCheckError.EffectMismatch => { return "EffectMismatch" }
    }
}
```

### Accumulating Errors (lines 456-463)
```vl
pub fn checker_add_error(checker: &mut AsyncChecker, result: AsyncCheckResult) void {
    checker.errors.push(result)
}

pub fn checker_add_warning(checker: &mut AsyncChecker, result: AsyncCheckResult) void {
    checker.warnings.push(result)
}
```

---

## EXAMPLE 2: String Interpolation for Error Messages (from bounds.vl)

### File Header and Imports (lines 1-12)
```vl
// checker/bounds.vl — Bounds checking analysis for velac2.
// Validates array/slice/string indexing and slicing operations per DEC-028.
// Static bounds checks for constant indices; type validation for all index ops.

use token { Pos, TokenKind }
use ast { IndexExpr, SliceExpr, Expr, IntLitExpr, UnaryExpr }
use types {
    Type, ArrayTypeInfo, SliceTypeInfo, PrimType,
    str_eq, type_name, is_integer,
    TYPE_BYTE, TYPE_VOID,
}
use checker { Checker }
```

### Error Messages with Interpolation (lines 21-58)
```vl
pub fn check_index_bounds(self: &mut Checker, idx: &IndexExpr, base_type: &Type, index_type: &Type) void {
    if not self.is_indexable(base_type) {
        self.error(idx.lb_pos, "cannot index into type '{type_name(base_type)}'; expected array, slice, or string")
        return
    }

    if not is_integer(index_type) {
        match index_type {
            Type.Void => {}
            Type.Error => {}
            _ => {
                self.error(idx.lb_pos, "index must be an integer type, got '{type_name(index_type)}'")
            }
        }
        return
    }

    const index_val = self.try_extract_int_literal(&idx.index)
    match index_val {
        Option.Some(val) => {
            if val < 0 {
                self.error(idx.lb_pos, "negative index {val} is out of bounds")
                return
            }
            match base_type {
                Type.Array(arr) => {
                    if val >= arr.size {
                        self.error(idx.lb_pos, "index {val} out of bounds for array of size {arr.size}")
                    }
                }
                _ => {}
            }
        }
        Option.None => {}
    }
}
```

Note the patterns:
- `'{type_name(base_type)}'` - function call inside interpolation with quotes
- `{val}` - variable interpolation
- `{arr.size}` - field access interpolation
- No `+` operator, no string_concat function

---

## EXAMPLE 3: String Comparison with str_eq (from bounds.vl)

### is_indexable Implementation (lines 168-182)
```vl
fn is_indexable(self: &Checker, t: &Type) bool {
    match t {
        Type.Array(_) => { return true }
        Type.Slice(_) => { return true }
        Type.Prim(p) => {
            return str_eq(p.name, "string")
        }
        Type.Ref(r) => {
            return self.is_indexable(&r.elem)
        }
        Type.Void => { return true }
        Type.Error => { return true }
        _ => { return false }
    }
}
```

### Another str_eq usage (bounds.vl, lines 193-195)
```vl
Type.Prim(p) => {
    if str_eq(p.name, "string") {
        return TYPE_BYTE
    }
```

---

## EXAMPLE 4: List Operations (from encoding.vl)

### Creating and Populating Lists (lines 42-45)
```vl
fn make_result_type(ok_type: Type, err_type: Type) Type {
    var args = List<Type>.new()
    args.push(ok_type)
    args.push(err_type)
    return Type.GenericInst(GenericInstInfo{ name: "Result", args: args })
}
```

### List in Function Parameters (lines 244-252)
```vl
var from_utf8_params = List<Type>.new()
from_utf8_params.push(byte_slice)
self.funcs.set("from_utf8", FuncTypeInfo{
    name: "from_utf8",
    params: from_utf8_params,
    ret: make_result_type(TYPE_STRING, utf8_err),
    type_params: List<string>.new(),
    effects: List<string>.new(),
})
```

### List Indexing (lines 332-337)
```vl
const idx = find_gated_index(func_name)
if idx < 0 {
    return true
}
const profiles = gated_min_profiles()
const required = profiles[idx]
```

### Manual List Iteration with Index (lines 164-217)
```vl
fn find_gated_index(func_name: string) i64 {
    const names = gated_function_names()
    var i: i64 = 0
    const len = names.len()
    // Manual iteration — no Map iteration available
    if i < len {
        if str_eq(names[i], func_name) { return i }
        i = i + 1
    }
    if i < len {
        if str_eq(names[i], func_name) { return i }
        i = i + 1
    }
    // ... more iterations ...
    return -1
}
```

---

## EXAMPLE 5: Enum Variant Matching (from async_check.vl)

### Match on Error Kind (lines 139-148)
```vl
pub fn async_check_error_name(err: AsyncCheckError) string {
    match err {
        AsyncCheckError.AwaitOutsideAsync => { return "AwaitOutsideAsync" }
        AsyncCheckError.AsyncCallWithoutAwait => { return "AsyncCallWithoutAwait" }
        AsyncCheckError.BlockingInAsync => { return "BlockingInAsync" }
        AsyncCheckError.IOWithoutAnnotation => { return "IOWithoutAnnotation" }
        AsyncCheckError.SpawnOutsideTaskGroup => { return "SpawnOutsideTaskGroup" }
        AsyncCheckError.EffectMismatch => { return "EffectMismatch" }
    }
}
```

### Match on Context (lines 128-135)
```vl
pub fn async_context_name(ctx: AsyncContext) string {
    match ctx {
        AsyncContext.SyncFunction => { return "SyncFunction" }
        AsyncContext.AsyncFunction => { return "AsyncFunction" }
        AsyncContext.TaskGroupBody => { return "TaskGroupBody" }
        AsyncContext.TopLevel => { return "TopLevel" }
    }
}
```

---

## EXAMPLE 6: Struct with Methods (from diagnostic.vl)

```vl
pub struct Diagnostic {
    level: DiagnosticLevel
    span: Span
    message: string
    suggestions: List<string>

    pub fn error(span: Span, message: string) Diagnostic {
        return Diagnostic{
            level: DiagnosticLevel.Error,
            span: span,
            message: message,
            suggestions: List<string>.new(),
        }
    }

    pub fn warning(span: Span, message: string) Diagnostic {
        return Diagnostic{
            level: DiagnosticLevel.Warning,
            span: span,
            message: message,
            suggestions: List<string>.new(),
        }
    }

    pub fn with_suggestion(self: &mut Diagnostic, suggestion: string) void {
        self.suggestions.push(suggestion)
    }

    pub fn format(self: &Diagnostic) string {
        var level_str = "error"
        if self.level == DiagnosticLevel.Warning {
            level_str = "warning"
        }
        if self.level == DiagnosticLevel.Note {
            level_str = "note"
        }
        if self.level == DiagnosticLevel.Help {
            level_str = "help"
        }
        return "{self.span.format()}: {level_str}: {self.message}"
    }
}
```

Key patterns:
- Struct methods defined inside struct block
- Constructor functions returning Diagnostic
- Mutable method with `self: &mut`
- String interpolation with field access

---

## EXAMPLE 7: Checker Error Accumulation (from checker.vl)

### Checker Struct (lines 68-90)
```vl
pub struct Checker {
    errors: List<string>
    scope: Scope
    types: Map<string, Type>
    funcs: Map<string, FuncTypeInfo>
    traits: Map<string, TraitTypeInfo>
    impls: List<ImplRecord>
    ret_type: Type
    in_loop: bool
    type_aliases: Map<string, Type>

    pub fn new() Checker {
        var c = Checker{
            errors: List<string>.new(),
            scope: Scope.new(Option<&Scope>.None),
            types: Map<string, Type>.new(),
            funcs: Map<string, FuncTypeInfo>.new(),
            traits: Map<string, TraitTypeInfo>.new(),
            impls: List<ImplRecord>.new(),
            ret_type: TYPE_VOID,
            in_loop: false,
            type_aliases: Map<string, Type>.new(),
        }
        c.define_builtins()
        return c
    }
}
```

### Error Method (lines 116-118)
```vl
fn error(self: &mut Checker, pos: Pos, msg: string) void {
    self.errors.push("{pos.format()}: {msg}")
}
```

### Usage Pattern (from decl.vl, lines 50-52)
```vl
Option.None => {
    self.error(d.pos, "unknown type '{d.type_name}' in impl")
}
```

---

## EXAMPLE 8: Option Pattern (from checker.vl)

```vl
pub fn lookup(self: &Scope, name: string) Option<Symbol> {
    const found = self.symbols.get(name)
    match found {
        Option.Some(s) => {
            return Option<Symbol>.Some(s)
        }
        Option.None => {
            match self.parent {
                Option.Some(p) => {
                    return Scope.lookup(p, name)
                }
                Option.None => {
                    return Option<Symbol>.None
                }
            }
        }
    }
}
```

Patterns:
- Option<T> for nullable values
- Option<T>.Some(value) to wrap
- Option<T>.None for null case
- Match on both branches

---

## EXAMPLE 9: Multiple Error Check (from overflow.vl)

```vl
pub fn check_overflow(self: &mut Checker, b: &BinaryExpr, lt: &Type, rt: &Type) void {
    const op = b.op

    if not is_arithmetic_op(op) {
        if is_shift_op(op) {
            self.check_shift_bounds(b, lt, rt)
        }
        return
    }

    if not is_numeric(lt) {
        self.error(b.op_pos, "arithmetic operator requires numeric operands, got {type_name(lt)}")
        return
    }
    if not is_numeric(rt) {
        self.error(b.op_pos, "arithmetic operator requires numeric operands, got {type_name(rt)}")
        return
    }
    // ... more checks ...
}
```

Patterns:
- Early return on error
- Multiple validation checks
- String interpolation with type_name()
- No `!` operator, use `not`


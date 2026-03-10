# VELA STAGE2 - QUICK REFERENCE FOR NEW CHECKER VIOLATIONS

## 1. STRING OPERATIONS (CRITICAL)

### String Comparison - ALWAYS use str_eq()
```vl
use types { str_eq }

// CORRECT:
if str_eq(p.name, "string") {
    return TYPE_BYTE
}

// WRONG: if p.name == "string" (not supported)
// WRONG: if p.name != "string" (not supported)
```

### String Concatenation - use {} interpolation
```vl
// CORRECT - string interpolation with curly braces:
self.error(idx.lb_pos, "cannot index into type '{type_name(base_type)}'; expected array, slice, or string")
self.error(sl.lb_pos, "index {val} out of bounds for array of size {arr.size}")

// String template in error message:
"await can only be used inside async functions"
"function '{func_name}' requires string_encoding = '{req_name}'"

// NO + OPERATOR:
// WRONG: return msg + " more"
// CORRECT: return "{msg} more"

// NO string_concat function needed
```

### String Methods Available
```vl
const len = s.len()              // Get length
const byte_val = s.byte_at(i)    // Get byte at index i
```

---

## 2. LIST OPERATIONS

### Creating and Adding Items
```vl
var args = List<Type>.new()      // Create empty list
args.push(ok_type)               // Add item
args.push(err_type)              // Add another item

var names = List<string>.new()
names.push("func_name")
```

### Iterating
```vl
for item in list {
    // use item
}

for i in 0..len {
    const c = s.byte_at(i)
}
```

### Indexing and Length
```vl
const len = names.len()          // Get length
const required = profiles[idx]   // Index access (0-based)
if idx < 0 {
    // Handle not found case
}
```

---

## 3. ENUM PATTERN FOR VIOLATIONS/ERRORS

### Step 1: Define Error Enum
```vl
pub enum MyCheckError {
    ViolationType1
    ViolationType2
    ViolationType3
}
```

### Step 2: Define Result Struct
```vl
pub struct MyCheckResult {
    is_valid: bool
    error_kind: MyCheckError
    source_line: u64
    source_col: u64
    message: string
}
```

### Step 3: Create Validation Functions
```vl
pub fn check_something(checker: &Checker, line: u64, col: u64) MyCheckResult {
    if condition_ok {
        return MyCheckResult{
            is_valid: true,
            error_kind: MyCheckError.ViolationType1,
            source_line: line,
            source_col: col,
            message: ""
        }
    }
    return MyCheckResult{
        is_valid: false,
        error_kind: MyCheckError.ViolationType1,
        source_line: line,
        source_col: col,
        message: "detailed error message here"
    }
}
```

### Step 4: Add Enum Name Helper
```vl
pub fn my_check_error_name(err: MyCheckError) string {
    match err {
        MyCheckError.ViolationType1 => { return "ViolationType1" }
        MyCheckError.ViolationType2 => { return "ViolationType2" }
        MyCheckError.ViolationType3 => { return "ViolationType3" }
    }
}
```

### Step 5: Accumulate Results (impl block)
```vl
impl Checker {
    pub fn check_my_violations(self: &mut Checker) void {
        const result = check_something(self, line, col)
        if not result.is_valid {
            self.error(pos, result.message)
        }
    }
}
```

---

## 4. ERROR MESSAGE CONVENTIONS

### Formatting Rules
- **No period at end** of message
- **Single quotes for code**: `'typename'`, `'func_name'`
- **Include context**: `"expected X, got Y"`
- **Use interpolation for values**: `"size {val}"`
- **Full format**: `"{pos.format()}: {message}"`
- **Location format**: `"file.vl:42:15: error message"`

### Examples
```vl
self.error(idx.lb_pos, "cannot index into type '{type_name(base_type)}'")
self.error(idx.lb_pos, "negative index {val} is out of bounds")
self.error(call.lp_pos, "{method_label}() requires &mut Arena, got &Arena")
self.error(pos, "unknown type '{d.type_name}' in impl")
self.error(call.lp_pos, "function '{func_name}' requires string_encoding = '{req_name}', current profile: {cur_name}")
```

---

## 5. MATCH/ENUM PATTERNS

### Simple Match
```vl
match err {
    MyCheckError.Type1 => { return "Type1" }
    MyCheckError.Type2 => { return "Type2" }
}
```

### Match with Data Extraction
```vl
match t {
    Type.Array(arr) => {
        if val >= arr.size {
            self.error(idx.lb_pos, "index {val} out of bounds for array of size {arr.size}")
        }
    }
    Type.Slice(sl) => {
        return sl.elem
    }
    _ => { }
}
```

### Match with Option
```vl
match found {
    Option.Some(s) => {
        return Option<Symbol>.Some(s)
    }
    Option.None => {
        return Option<Symbol>.None
    }
}
```

---

## 6. FUNCTION SIGNATURES

### Method on Checker (mutating)
```vl
impl Checker {
    fn error(self: &mut Checker, pos: Pos, msg: string) void {
        self.errors.push("{pos.format()}: {msg}")
    }
}
```

### Method on Checker (immutable)
```vl
impl Checker {
    fn is_indexable(self: &Checker, t: &Type) bool {
        match t {
            Type.Array(_) => { return true }
            Type.Slice(_) => { return true }
            _ => { return false }
        }
    }
}
```

### Free Function
```vl
pub fn effect_kind_name(kind: EffectKind) string {
    match kind {
        EffectKind.Pure => { return "Pure" }
        EffectKind.IO => { return "IO" }
    }
}
```

---

## 7. STRUCT INITIALIZATION

### Creating Struct Instance
```vl
return MyStruct{
    field1: value1,
    field2: value2,
    field3: List<Type>.new(),
}

return Diagnostic{
    level: DiagnosticLevel.Error,
    span: span,
    message: message,
    suggestions: List<string>.new(),
}
```

---

## 8. IMPORTS FOR NEW CHECKER FILES

### Typical Imports
```vl
use token { Pos, TokenKind }
use ast { SomeExpr }
use types {
    Type, SomeTypeInfo,
    str_eq, type_name,
    TYPE_I64, TYPE_VOID,
}
use checker { Checker }
```

---

## 9. CONST VS VAR

```vl
const len = s.len()           // Immutable, cannot change
var result: i64 = 0           // Mutable, needs explicit type
var names = List<string>.new() // Type inferred from right side

// Later:
result = result * 10 + digit  // OK, result is var
```

---

## 10. CONTROL FLOW

### If/Not
```vl
if not is_integer(index_type) {
    self.error(idx.lb_pos, "index must be an integer type")
    return
}

// NO ! operator - use "not"
```

### Early Return Pattern
```vl
if error_condition {
    self.error(pos, "error message")
    return
}
// Continue with normal logic
```

### Range Iteration
```vl
for i in 0..len {
    const c = s.byte_at(i)
}
```

### Collection Iteration
```vl
for item in collection {
    // use item
}
```

---

## 11. KEY RESTRICTIONS (Vela subset 1)

- ❌ No closures
- ❌ No async/await syntax
- ❌ No `!` negation (use `not` and `== false`)
- ❌ No `as` casts (use typed declarations)
- ❌ No index assignment (rebuild lists)
- ❌ No string `==` (use `str_eq()`)
- ❌ No `+` for strings (use `{}` interpolation)
- ✅ ASCII-only comments
- ✅ First function parameter on same line as `fn` name


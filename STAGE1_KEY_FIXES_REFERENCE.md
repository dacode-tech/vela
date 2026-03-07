# Stage1 Key Fixes - Code Reference Guide

This document provides exact code examples from the major fixes, enabling Stage2 developers to understand and replicate the solutions.

---

## Fix #1: String Concatenation Type Propagation (Commit 6e2545b)

### The Problem
```vl
// This generated 'add i64' instead of calling __vela_string_concat
const a = "hello" + " " + "world"
```

### The Solution
**File**: `bootstrap/stage1/src/codegen/expr.vl:316-361`

**Key Method**: `infer_expr_value_kind()`
```vl
pub fn infer_expr_value_kind(self: &Emitter, expr: Expr) string {
    // ... handle different expression types ...
    
    // For BinaryExpr: check BOTH operands for string type
    if tag == 4 {  // BinaryExpr
        const b = __expr_binary(expr)
        const left_k = self.infer_expr_value_kind(__binaryexpr_left(b))
        const right_k = self.infer_expr_value_kind(__binaryexpr_right(b))
        
        // If EITHER operand is string, propagate string type
        if left_k.len() > 0 {
            return left_k
        }
        return right_k
    }
}
```

**Usage in Codegen** (bootstrap/stage1/src/codegen/expr.vl:696-700):
```vl
const left_kind = self.infer_expr_value_kind(__binaryexpr_left(b))
const right_kind = self.infer_expr_value_kind(__binaryexpr_right(b))

// If both operands are strings, emit __vela_string_concat call
if left_kind == "string" && right_kind == "string" {
    self.emit_string_concat_values(...)
}
```

---

## Fix #2: Variable Type Tracking System (Commit 6e2545b)

### The Problem
```vl
fn process(data: MyStruct) void {
    data.field()  // FAILED: couldn't find MyStruct type for data
}
```

### The Solution
**File**: `bootstrap/stage1/src/codegen/codegen.vl:436-469`

**Added to Emitter struct**:
```vl
pub struct Emitter {
    // ... existing fields ...
    var_type_keys: List<string>     // Names of variables
    var_type_vals: List<string>     // Their types (e.g., "MyStruct")
    
    pub fn register_var_type(self: &mut Emitter, name: string, type_kind: string) void {
        self.var_type_keys.push(name)
        self.var_type_vals.push(type_kind)
    }
    
    pub fn lookup_var_type(self: &Emitter, name: string) string {
        // Search backwards so inner scopes shadow outer ones
        const n = __string_list_len(self.var_type_keys)
        var i = n - 1
        for i >= 0 {
            match __string_list_get(self.var_type_keys, i) {
                Option.Some(k) => {
                    if __local_string_eq(k, name) {
                        match __string_list_get(self.var_type_vals, i) {
                            Option.Some(v) => { return v }
                            Option.None => { return "" }
                        }
                    }
                }
                Option.None => {}
            }
            i = i - 1
        }
        return ""
    }
    
    pub fn clear_var_types(self: &mut Emitter) void {
        self.var_type_keys = List<string>.new()
        self.var_type_vals = List<string>.new()
    }
}
```

**Usage** (bootstrap/stage1/src/codegen/stmt.vl):
```vl
// When emitting a variable declaration:
self.register_var_type(var_name, type_kind)

// When emitting an identifier expression:
const recv_type = self.lookup_var_type(ident_name)
if recv_type.len() > 0 {
    // Use recv_type to resolve method calls
}
```

---

## Fix #3: Field Type Registration (Commit 6e2545b)

### The Problem
```vl
const my_struct: MyStruct = ...
const value = my_struct.field  // Couldn't find field type for method resolution
```

### The Solution
**File**: `bootstrap/stage1/src/codegen/codegen.vl:704-730`

```vl
pub struct Emitter {
    field_type_keys: List<string>   // Keys: "StructName.fieldName"
    field_type_vals: List<string>   // Values: type kind (e.g., "i64", "string")
    
    pub fn register_field_type(
        self: &mut Emitter, 
        struct_name: string, 
        field_name: string, 
        type_kind: string
    ) void {
        const key = __vela_concat2(__vela_concat2(struct_name, "."), field_name)
        self.field_type_keys.push(key)
        self.field_type_vals.push(type_kind)
    }
    
    pub fn lookup_field_type(
        self: &Emitter, 
        struct_name: string, 
        field_name: string
    ) string {
        const key = __vela_concat2(__vela_concat2(struct_name, "."), field_name)
        const n = __string_list_len(self.field_type_keys)
        for i in 0..n {
            match __string_list_get(self.field_type_keys, i) {
                Option.Some(k) => {
                    if __local_string_eq(k, key) {
                        match __string_list_get(self.field_type_vals, i) {
                            Option.Some(v) => { return v }
                            Option.None => { return "" }
                        }
                    }
                }
                Option.None => {}
            }
        }
        return ""
    }
}
```

**Registration** (bootstrap/stage1/src/codegen/codegen.vl:1200-1215):
```vl
fn register_struct_field_types(self: &mut Emitter, d_raw: i64) void {
    const struct_name = __structdecl_name(d_raw)
    const field_list = __structdecl_fields(d_raw)
    const num_fields = __list_len(field_list)
    for i in 0..num_fields {
        const f = __list_get(field_list, i)
        const f_name = __fielddecl_name(f)
        const f_type_raw = __fielddecl_type_expr(f)
        const kind = self.type_expr_to_kind_raw(f_type_raw)
        if kind.len() > 0 {
            self.register_field_type(struct_name, f_name, kind)
        }
    }
}
```

---

## Fix #4: Empty String OOB Read (Commit 2886eff)

### The Problem
```c
// Runtime function crashed on empty strings
define ptr @__vela_raw_cstr(ptr %obj) {
    %first = load i8, ptr %obj  // Empty string is 1 byte; next load is OOB!
    %first_extended = zext i8 %first to i64
    %cmp = icmp sgt i64 %first_extended, 127
    br i1 %cmp, label %is_boxed, label %is_cstr
is_boxed:
    %ptr_val = load i64, ptr %obj  // If obj is 1-byte allocation, this reads OOB!
}
```

### The Solution
**File**: `bootstrap/stage1/stdlib0/runtime/string_ops.ll`

```c
define ptr @__vela_raw_cstr(ptr %obj) {
entry:
    ; Early exit: if obj is null, return empty string
    %null_check = icmp eq ptr %obj, null
    br i1 %null_check, label %is_null, label %check_content
    
check_content:
    ; Load first byte to check type
    %first = load i8, ptr %obj
    
    ; FIX: Check for null byte FIRST (valid empty C string)
    %is_null_byte = icmp eq i8 %first, 0
    br i1 %is_null_byte, label %is_cstr, label %check_boxed
    
check_boxed:
    ; Only dereference if first byte is not null
    %first_extended = zext i8 %first to i64
    %cmp = icmp sgt i64 %first_extended, 127
    br i1 %cmp, label %is_boxed, label %is_cstr
    
is_null:
    ret ptr @.__str_empty
is_cstr:
    ret ptr %obj
is_boxed:
    %ptr_val = load i64, ptr %obj
    %as_ptr = inttoptr i64 %ptr_val to ptr
    ret ptr %as_ptr
}
```

---

## Fix #5: Pointer Range Check (Commit 307b0d0)

### The Problem
```c
// Hardcoded range check failed on ARM64 macOS
bool is_pointer = (addr >= 0x100000000) && (addr < 0x200000000)  // Only 4-8GB range
// ARM64 macOS uses 0x600000000000+, so all pointers returned empty strings
```

### The Solution

**Before**:
```c
// Old range: 0x100000000..0x200000000 (4-8GB only)
let is_ptr = (addr >= 0x100000000) && (addr < 0x200000000)
```

**After** (commit 307b0d0):
```c
// Widened to full user-space canonical range: 0xFFF..0x7FFFFFFFFFFF
// Plus added first-byte validation
bool is_likely_pointer(uint64_t addr, uint8_t first_byte) {
    // Must be in valid user-space range
    if (addr < 0xFFF || addr > 0x7FFFFFFFFFFF) {
        return false;
    }
    
    // First byte should not be null or high bytes (0x80+) if interpreted as i64
    if (first_byte == 0x00 || first_byte >= 0x80) {
        return false;
    }
    
    return true;
}
```

---

## Fix #6: Missing Register Types (Commit 307b0d0)

### The Problem
```go
// Go stage0 compiler was missing regTypes entries for complex expressions
case "field_get_on_call_return":
    // Emitted: %result = call i64 @Foo.get_field(i64 %self)
    // Then: %loaded = load i64, ptr %result  <- Type mismatch! Need regType entry
    
case "gep_on_call_return":
    // Similar: GEP requires knowing the underlying struct type
```

### The Solution
**File**: `bootstrap/stage0/codegen/expr_compound.go`

**Added Five regType Registrations**:

```go
// 1. Cross-module field getter on call return value
regTypes[reg] = fieldType

// 2. GEP load on call return value
regTypes[gepReg] = fieldType

// 3. .ptr inttoptr result
regTypes[ptrReg] = "ptr"

// 4. .len strlen result
regTypes[lenReg] = "i64"

// 5. ptrtoint for unknown field access
regTypes[ptrintReg] = "i64"
```

**Impact**: Without these entries, `emitCoerce()` couldn't detect ptr→i64 or i64→ptr mismatches, producing invalid LLVM IR.

---

## Fix #7: Emit Buffer Consistency (Commit 307b0d0)

### The Problem
```vl
// emit() wrote to stdout but emit_missing_call_decls() scanned self.buf
pub fn emit(self: &Emitter, line: string) void {
    print(line)  // Goes to stdout, not self.buf!
}

pub fn emit_missing_call_decls(self: &Emitter) void {
    // Scans self.buf for function calls
    for i in 0..__string_list_len(self.buf) {
        // But emit() never added anything to self.buf!
    }
}
```

### The Solution
```vl
pub fn emit(self: &mut Emitter, line: string) void {
    // FIX: Add to buffer in addition to stdout
    self.buf.push(line)
    print(line)  // Still output to stdout for debugging
}

pub fn emit_file(self: &mut Emitter) void {
    // ... other code ...
    
    // FIX: Now emit_missing_call_decls() will find declarations in self.buf
    self.emit_missing_call_decls()
    
    // Write entire buffer to file
    write_file(output_path, self.buf)
}
```

---

## Fix #8: Struct Field Alignment (Commit 6e2545b - Go stage0)

### The Problem
```go
// Go code: summing raw field sizes without padding
structSize := 0
for _, field := range fields {
    structSize += sizeOf(field.Type)  // No alignment accounting!
}
// Result: struct { u8, i64, u8 } = 1 + 8 + 1 = 10 bytes
// Actual LLVM: 24 bytes (1 + 7 padding + 8 + 1 + 7 padding)
```

### The Solution
```go
// Compute actual struct size by inspecting LLVM struct definition
func (c *Compiler) computeStructSize(structName string) int64 {
    // Parse LLVM struct definition: %S = type { i8, i64, i8 }
    // Calculate with proper alignment:
    offset := int64(0)
    for _, fieldType := range llvmFieldTypes {
        // Align offset to field alignment
        alignment := getAlignment(fieldType)
        offset = (offset + alignment - 1) / alignment * alignment
        offset += getSize(fieldType)
    }
    // Final padding to end of struct
    return (offset + maxFieldAlignment - 1) / maxFieldAlignment * maxFieldAlignment
}
```

---

## Test Cases That Verify These Fixes

### Test: t101_string_concat.vl (Fix #1)
```vl
// EXPECT: === t101_string_concat ===
// EXPECT: Hello, World!
// EXPECT: abc
// EXPECT: prefix_middle_suffix

const greeting = "Hello, " + "World!"
println(greeting)

const a = "a" + "b" + "c"
println(a)

const prefix = "prefix"
const middle = "_middle_"
const suffix = "suffix"
println(prefix + middle + suffix)
```

### Test: Empty String Handling (Fix #4)
```vl
// Ensure __vela_raw_cstr handles empty strings
const empty = ""
println(empty)  // Should not crash, output nothing
```

### Test: Parameter Type Tracking (Fix #2)
```vl
struct MyStruct {
    value: i64
    
    pub fn get_value(self: &MyStruct) i64 {
        return self.value
    }
}

fn process(data: MyStruct) void {
    const x = data.get_value()  // Requires tracking data's type
    println(x)
}
```

---

## Code Metrics

| Fix | Files Modified | Lines Changed | Complexity | Impact |
|-----|---------------|---------------|-----------|--------|
| #1: String concat type | 1 (expr.vl) | ~20 | Medium | Critical |
| #2: Var type tracking | 2 (codegen.vl, stmt.vl) | ~65 | Medium | Critical |
| #3: Field type tracking | 2 (codegen.vl) | ~40 | Low | High |
| #4: Empty string OOB | 1 (string_ops.ll) | ~10 | Low | Critical |
| #5: Pointer range | 2 (Go + LLVM IR) | ~15 | Low | High |
| #6: Register types | 1 (expr_compound.go) | ~5 per case | Low | High |
| #7: Emit buffer | 2 (codegen.vl) | ~5 | Low | Medium |
| #8: Struct alignment | 1 (Go stage0) | ~20 | Medium | High |

---

## Integration Pattern for Stage2

When implementing a new feature in Stage2:

1. **Type Tracking First**
   - Add to symbol table: `register_var_type()`, `register_field_type()`
   - Don't rely on inference for scoped types

2. **Test Expression Types**
   - Verify `infer_expr_value_kind()` handles all operand combinations
   - Test chained operators: `a + b + c`, `a * b + c`, etc.

3. **Two-Stage Build**
   - Compile with stage0-built velac1
   - Recompile with self-hosted velac1
   - Compare IR outputs (should be identical except debug comments)

4. **Edge Cases**
   - Empty strings
   - Single-character strings
   - Null pointers
   - Mixed-type struct layouts
   - Shadowed variables

5. **Test Coverage**
   - Add to `bootstrap/tests/stage1/` directory
   - Use `// EXPECT:` comment format
   - Run `./run_tests.sh` to validate


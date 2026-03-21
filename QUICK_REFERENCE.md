# Quick Reference: Key Line Numbers & Changes

## Critical Infrastructure Already in Place

### Type Registries (codegen.vl)
- **Field types**: Lines 436-437, 829-856 (register/lookup)
- **Variable types**: Lines 438-439, 858-891 (register/lookup/clear)
- **Function params**: Lines 443-444, 894-921 (register/lookup)
- **Function returns**: Lines 430-431, 1399-1421 (record/lookup)

### Type Conversion Functions (codegen.vl)
- **kind_to_llvm_abi()**: Line 926 - maps Vela types to LLVM (bool→i1, i32→i32, string→ptr)
- **type_expr_to_llvm()**: Line 1730 - converts TypeExpr to LLVM for struct fields
- **type_expr_to_kind_raw()**: Line 1702 - extracts Vela type name from raw TypeExpr
- **emit_i64_to_typed()**: Line 947 - converts i64 value to typed LLVM value
- **emit_typed_to_i64()**: Line 973 - converts typed LLVM value back to i64

## What's Currently Always i64 (NEEDS CHANGE)

| Item | Current Location | Issue |
|------|-----------------|-------|
| Variable allocation | stmt.vl:303, decl.vl:273 | `alloca i64` (hardcoded) |
| Variable load | codegen.vl:659, 670 | `load i64, i64*` (hardcoded) |
| Variable store | stmt.vl:310, 375 | `store i64 ... i64*` (hardcoded) |
| Parameter storage | decl.vl:273 | `alloca i64` (hardcoded) |
| Field getter calls | expr.vl:1025 | Always `i64 @Type.__field_get_name(i64)` |
| Field setter calls | stmt.vl:416, 434 | Always `void @Type.__field_set_name(i64, i64)` |

## Parameter Handling Already Typed ✅

- **Pre-registration**: decl.vl:71-139 (called at codegen.vl:1046)
- **Function signature**: decl.vl:207-226 (uses kind_to_llvm_abi)
- **Entry conversion**: decl.vl:266-335 (converts typed params to i64)
- **Call emission**: expr.vl:1136-1183 (emit_typed_ident_call)

## Return Handling Already Typed ✅

- **Function signature**: decl.vl:194-199 (uses kind_to_llvm_abi)
- **Return conversion**: stmt.vl:223-250 (converts i64 to typed return)

## Example Changes Needed

### 1. Variable Declaration (stmt.vl:303)
```vl
// BEFORE
self.emit("  {reg} = alloca i64")

// AFTER
const llvm_type = self.kind_to_llvm_abi(ll_type)
self.emit("  {reg} = alloca {llvm_type}")
```

### 2. Variable Store (stmt.vl:375)
```vl
// BEFORE
self.emit("  store i64 {val}, i64* {v_reg}")

// AFTER
const v_type = self.lookup_var_type(key)
if v_type.len() > 0 {
    const llvm_type = self.kind_to_llvm_abi(v_type)
    const typed_val = self.emit_i64_to_typed(val, llvm_type, v_type)
    self.emit("  store {llvm_type} {typed_val}, {llvm_type}* {v_reg}")
} else {
    self.emit("  store i64 {val}, i64* {v_reg}")
}
```

### 3. Variable Load (codegen.vl:659)
```vl
// BEFORE
self.emit("  %r{reg} = load i64, i64* {v_reg}")

// AFTER
const v_type = self.lookup_var_type(key)
if v_type.len() > 0 {
    const llvm_type = self.kind_to_llvm_abi(v_type)
    self.emit("  %r{reg} = load {llvm_type}, {llvm_type}* {v_reg}")
    const i64_reg = self.emit_typed_to_i64("%r{reg}", llvm_type, v_type)
    return i64_reg  // Convert back to i64 for internal use
} else {
    self.emit("  %r{reg} = load i64, i64* {v_reg}")
    return reg
}
```

### 4. Field Getters (codegen.vl:1586-1627)

Add typed version alongside i64 version:
```vl
fn emit_field_getter_typed(self: &mut Emitter, name: string, struct_name: string, ll_type: string, idx: i64) void {
    self.emit("define {ll_type} @{name}_typed(ptr %self) {")
    self.emit("  %gep = getelementptr %{struct_name}, ptr %self, i32 0, i32 {idx}")
    // Load as native type, NOT i64
    if ll_type == "i64" {
        self.emit("  %val = load i64, ptr %gep")
        self.emit("  ret i64 %val")
    } else if ll_type == "i32" {
        self.emit("  %val = load i32, ptr %gep")
        self.emit("  ret i32 %val")
    }
    // ... etc for all types ...
    self.emit("}")
}
```

Then call typed version from expr.vl when is_typed_abi().

## Field Type Lookup Example

```vl
// In expr.vl line 386:
const ft_kind = self.lookup_field_type(owner_kind, field_name)
// Result: "i32" or "string" or "Parser", etc.

const ft_llvm = self.kind_to_llvm_abi(ft_kind)
// Result: "i32" or "ptr" or "ptr", etc.

// Use ft_llvm to route to typed getter
```

## Variable Type Lookup Example

```vl
// In stmt.vl, when storing to variable:
const v_type = self.lookup_var_type(var_name)
// Result: "i32" or "Parser" or "List", etc.

if v_type.len() > 0 {
    const v_llvm = self.kind_to_llvm_abi(v_type)
    // Use v_llvm for typed alloca/load/store
}
```

## Reference: stage2/typed_abi.vl Helper Functions

These exist in stage2 and show the CORRECT conversion patterns to replicate in stage1:

- `typed_param_to_i64()`: Line 22 - convert typed param to i64 (with sext/zext/bitcast)
- `i64_to_typed_ret()`: Line 62 - convert i64 to typed return (keep ptr as-is)
- `typed_result_to_i64()`: Line 91 - convert typed call result to i64 (ptrtoint for ptr)
- `i64_to_typed_arg()`: Line 107 - convert i64 to typed arg (inttoptr for ptr)
- `is_ptr_type()`: Line 134 - heuristic to detect pointer types

## Guards for Typed Mode

```vl
// Current guard pattern in codegen.vl:1032
pub fn is_typed_abi(self: &Emitter) bool {
    return self.use_typed_abi
}

// Use this to wrap all typed-only logic:
if self.is_typed_abi() {
    // typed logic
} else {
    // current i64-only logic
}
```

---

## Testing Strategy

1. **Without --typed-abi**: All changes should be gated by `is_typed_abi()` returning false
2. **With --typed-abi**: Variables should use typed allocas/loads/stores
3. **Mixed**: Typed variables calling untyped functions should still work (conversion at call site)
4. **Field access**: Both typed getters and i64 wrappers should exist and be routed correctly

---

## Files to Modify (Priority Order)

1. **stmt.vl** - Variable allocation/store (critical, 2 changes)
2. **codegen.vl** - Variable load (critical, 1 change) + field getters/setters (medium, emit dual versions)
3. **decl.vl** - Parameter allocation (non-critical, already has conversion logic)
4. **expr.vl** - Field access routing (medium, route to typed getters)


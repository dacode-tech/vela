# Vela Stage1 Compiler - Pitfalls Knowledge Base

## Executive Summary

This knowledge base distills lessons from the stage1 bootstrap compiler development, based on analysis of git history, fixed bugs, TODOs, and testing artifacts. Stage1 development revealed critical issues in:

1. **String/Memory Operations** (most costly)
2. **Type Tracking & Inference** (silent correctness bugs)
3. **Pointer Semantics** (platform-dependent crashes)
4. **Codegen Cross-Module Issues** (self-hosting specific)
5. **Runtime Type Detection** (heuristics fragility)

---

## Category 1: String & Memory Operations

### Pitfall 1.1: String Concatenation with Wrong Operator
**Problem**: BinaryExpr '+' on strings was emitting `add i64` (integer pointer addition) instead of calling `__vela_string_concat`.
- **Root Cause**: `infer_expr_value_kind()` didn't propagate string type through binary '+' chains
- **Symptom**: `a + b + c` where a, b, c are strings → type confusion, garbage addresses, segfault in velac1B
- **Fix Applied** (commit 6e2545b): 
  - Check both left and right operands of BinaryExpr '+' via `infer_expr_value_kind()`
  - If either is "string", route to `emit_string_concat_values()` (emits inttoptr + call concat + ptrtoint)
  - Propagate "string" type through chains of '+' expressions

**How Stage2 Should Avoid It**:
- Add unit tests for chained string concat (a + b + c, a + (b + c), etc.) in test suite
- Implement expression type tracking that follows operator precedence and associativity
- Verify that all BinaryExpr '+' operations check operand types before emitting primitive add
- Test both stage0-compiled and self-hosted binaries (they may use different IR representations)

**Test Case** (from t101_string_concat.vl):
```vl
const a = "a" + "b" + "c"  // Should output "abc", not crash
println(a)
```

---

### Pitfall 1.2: Empty String Out-of-Bounds Read
**Problem**: `__vela_raw_cstr()` runtime function crashed on empty strings ("").
- **Root Cause**: 
  - Empty strings have a null byte as the first character (valid empty C string)
  - Runtime heuristic checked first byte to detect boxed objects vs C strings
  - Treated null byte as an object indicator, attempted 8-byte speculative load
  - On empty string's 1-byte allocation, this read past allocation boundary
  - Layout-dependent crashes (works on stage0-compiled, crashes on velac1B with different IR)
- **Symptom**: velac1B segfault during self-hosting when compiling functions that reference empty strings
- **Fix Applied** (commit 2886eff):
  - Added explicit null-byte check before try_deref path in `__vela_raw_cstr`
  - Check `if (first_byte == 0) return empty_cstr` before attempting speculative load

**How Stage2 Should Avoid It**:
- Document the exact behavior of runtime type detection heuristics in comments
- For empty string tests, ensure the runtime special-cases the null terminator correctly
- Test string operations on: empty strings, single-char strings, long strings
- Add property-based tests: `for all strings s: raw_cstr(boxed(s)) == s` and `for all s: len(empty) == 0`

**Test Case** (from known pitfalls in BOOTSTRAP.md):
```vl
const empty = ""
// This should not crash in self-hosted build
println(empty)
```

---

### Pitfall 1.3: Struct Field Size Calculation with Alignment Padding
**Problem**: Stage0 Go compiler summed raw field sizes without accounting for LLVM alignment padding.
- **Root Cause**: 
  - LLVM aligns struct fields to 4/8-byte boundaries
  - Going from u8 → i64 field silently pads the u8 to align the i64
  - Size calculation: sum of field byte sizes ≠ actual LLVM struct size
  - Generated code attempted to read fields at wrong offsets
- **Symptom**: Method calls on struct fields returned garbage values, type confusion
- **Fix Applied** (commit 6e2545b in Go bootstrap stage0):
  - Compute actual struct size by examining LLVM struct definition
  - Account for implicit padding between fields

**How Stage2 Should Avoid It**:
- Maintain strict invariant: struct size in codegen = actual LLVM struct size
- For each field access, verify: offset = sum of previous field sizes + alignment padding
- Test with mixed-type structs: `struct { a: u8, b: i64, c: u8 }` (has padding)
- Validate via LLVM IR inspection: `%S = type { i8, i64, i8 }` should be 24 bytes (not 17)

---

## Category 2: Type Tracking & Inference

### Pitfall 2.1: Lost Type Information in Scope
**Problem**: Variable and parameter types weren't tracked across codegen phases.
- **Root Cause**:
  - Parser → Checker determines types, stores in AST
  - Codegen emits LLVM IR but lost the Vela-level type information
  - Method calls on local variables failed type inference (couldn't find receiver type)
  - Parameters received types only at function entry, not in inner scopes
- **Symptom**: Method calls on function parameters crashed; `infer_expr_value_kind()` returned empty string
- **Fix Applied** (commit 6e2545b):
  - Added `var_type_keys` / `var_type_vals` parallel arrays in Emitter struct
  - Added `register_var_type()` and `lookup_var_type()` methods
  - Register types for all local variables and parameters at declaration
  - Search backwards in `lookup_var_type()` so inner scopes shadow outer ones
  - Call `clear_var_types()` between function codegen to isolate scopes

**How Stage2 Should Avoid It**:
- Maintain type symbol table throughout codegen, not just in type checker
- For every VarDecl/Parameter, emit and register its type immediately
- When emitting expressions, always consult type table before falling back to inference
- Test: `fn f(x: MyStruct) void { x.method() }` must track x's type through to method call
- Add regression test for parameter type tracking

**Related Code** (from codegen/expr.vl):
```vl
// Fallback: check Vela-level var type tracking
const recv_type = self.lookup_var_type(ident_name)
```

---

### Pitfall 2.2: Incomplete Type Inference Fallback Chains
**Problem**: When `infer_expr_value_kind()` hit an unknown expression, it returned "", causing downstream crashes.
- **Root Cause**:
  - Multiple codepaths for determining expression type: scope table, AST annotations, runtime inspection
  - Not all codepaths were checked in all contexts
  - Missing fallback for identifiers whose scope entry had no ll_type (parameters, vars)
- **Symptom**: Segfault when emitting method calls with inferred parameter types
- **Fix Applied** (commit 0258688):
  - Added `lookup_var_type()` fallback in `infer_expr_value_kind()` for Ident case
  - Check scope ll_type first, then var_type_keys/vals, then return ""

**How Stage2 Should Avoid It**:
- Document fallback chain for type inference in comments
- Never return empty string from type inference for valid expressions (assert or emit error)
- Test with: `fn f(x: T) void { g(x) }` where T is custom type — ensure x's type flows to g
- Add assertions: if an expression is used but type is "", fail at codegen time, not runtime

---

## Category 3: Pointer Semantics & Platform Differences

### Pitfall 3.1: Hardcoded Pointer Range Heuristic
**Problem**: Runtime type detection checked if values fell in range `0x100000000..0x200000000` (4-8GB).
- **Root Cause**:
  - ARM64 macOS heap addresses are at `0x600000000000+` (far higher)
  - Go bootstrap was tested on development machine (macOS), but heuristic was platform-specific
  - All string/ident normalization returned empty strings on ARM64 macOS
  - Worked on Linux x86-64 or if values were cached from stage0-compiled binary
- **Symptom**: Cross-compile or new platform → all strings become empty; parsing fails silently
- **Fix Applied** (commit 307b0d0):
  - Widened range check to full user-space canonical address range: `0xFFF..0x7FFFFFFFFFFF`
  - Added first-byte ident check before attempting deref heuristic (skip if not printable)

**How Stage2 Should Avoid It**:
- **Never hardcode memory addresses.** Use platform detection or robust heuristics.
- For runtime type detection, use: bit patterns in type tags, object headers, or GC metadata—not heap addresses
- Test on: Linux x86-64, ARM64 Linux, ARM64 macOS, x86-64 macOS
- Consider using a proper GC or reference-counting scheme instead of heuristics

---

### Pitfall 3.2: Type Representation Mismatch Between Stages
**Problem**: velac0 (Go) emits `ptr` in LLVM IR; velac1 emits `i64` with explicit casts. Runtime code assumes one representation.
- **Root Cause**:
  - Go LLVM IR uses opaque `ptr` type
  - Vela-in-Vela codegen uses `i64` (portable, manual casting)
  - Runtime type checks made assumptions about which representation was used
  - Heuristics like "deref this value as a pointer" crash if it's really a 64-bit integer
- **Symptom**: velac1A (stage0-compiled) works; velac1B (self-hosted) crashes on same input
- **Fix Applied** (commit 307b0d0):
  - Added first-byte ident check: before dereferencing, verify first byte is valid (0x00–0x7F, not 0xFF...)
  - This filters out misinterpreted i64 values being used as pointers

**How Stage2 Should Avoid It**:
- Document pointer representation (ptr vs i64) at module boundaries
- Use type tags or headers that don't depend on address layout
- Test **two-stage build**: compile velac with velac1 (both self-hosted), compare outputs
- Implement robust coercion between pointer and i64 representations

---

## Category 4: Code Generation Cross-Module Issues

### Pitfall 4.1: Missing Register Types in Compound Expressions
**Problem**: velac0 missing type information for compound expressions (field access on call return, GEP on call, etc.).
- **Root Cause**:
  - Codegen tracked register types for simple operations (add, load, etc.)
  - But cross-module calls return i64; accessing fields requires knowing the struct type
  - GEP (getelementptr) instructions assumed ptr type but i64 was used; type mismatch
  - Stage0 couldn't validate the type coercion without regTypes entry
- **Symptom**: Invalid LLVM IR with type mismatches; velac1 generates broken IR; llc rejects it
- **Fix Applied** (commit 307b0d0, five cases added to emitFieldExpr):
  - Cross-module field getter on call return value: added regType entry
  - GEP load on call return value: added regType
  - .ptr inttoptr result: added regType
  - .len strlen result: added regType
  - ptrtoint for unknown field access: added regType

**How Stage2 Should Avoid It**:
- Maintain register type table throughout codegen
- For every variable, call return, or complex expression, register its type immediately after emission
- Add assertion: before using a register in type-dependent operation (inttoptr, load, etc.), verify it has a regType entry
- Test with cross-module struct access: `let x = another_module.make_struct(); println(x.field)`

---

### Pitfall 4.2: Dual-Output Code Generation Bug
**Problem**: Self-hosted `emit_missing_call_decls()` wrote to stdout AND scanned internal buffer.
- **Root Cause**:
  - `emit()` method designed for REPL/testing, wrote directly to stdout
  - Function then tried to scan `self.buf` for generated declarations
  - Declarations written to stdout never made it into IR buffer
  - Self-hosted build produced invalid IR (missing function declarations)
- **Symptom**: Stage0-built velac1A works; velac1B (self-hosted) generates incomplete LLVM IR; linker errors
- **Fix Applied** (commit 307b0d0):
  - Modified `emit()` to push all output to `self.buf` in addition to (or instead of) stdout
  - Added call to `emit_missing_call_decls()` in `emit_file()`

**How Stage2 Should Avoid It**:
- Maintain single source of truth for generated code (buffer or file, not both)
- If dual-output needed (debug output + IR), have explicit separate methods
- Test self-hosted build: compare IR output of stage0-compiled and self-hosted binaries
- Add integration test: compile velac with itself, verify IR is valid

---

## Category 5: Parser & Lexer Pitfalls

### Pitfall 5.1: String Literal Interpolation Interference
**Problem**: `{` in string literals triggers interpolation parsing, breaking test strings like `print("{")`.
- **Root Cause**: Lexer doesn't distinguish between `"literal {"` and `"{interpolated expr}"`
- **Symptom**: Test output contains `"{"` literally → test fails
- **Workaround** (documented in BOOTSTRAP.md): Use string concat `"" + "{"` or raw strings
- **Documented in Known Pitfalls**

**How Stage2 Should Avoid It**:
- Implement proper escape sequences: `\{` for literal brace, or `\${}` for interpolation delimiters
- Add lexer test: `print("{\n}")` should output exactly `{` then newline, not trigger interp parser
- Document: in Subset 1, which string literal forms support interpolation (raw strings don't)

---

### Pitfall 5.2: Expression Interpolation Not Evaluating in velac0
**Problem**: `print("{a + b}")` doesn't evaluate `a + b` in stage0 compiler.
- **Root Cause**: String interpolation in stage0 only handles simple identifiers, not full expressions
- **Symptom**: Test EXPECT fails because interpolation didn't evaluate
- **Workaround** (documented in BOOTSTRAP.md): `const tmp = a + b; print("{tmp}")`

**How Stage2 Should Avoid It**:
- Implement full expression parser inside `{}` delimiters
- Test: `print("{a + b}")` should output the sum, not the expression string
- This was acceptable in stage0 (subset limitation) but stage1 should support it

---

## Category 6: Variable Scoping & Control Flow

### Pitfall 6.1: Variable Shadowing & "Does Not Dominate" Errors
**Problem**: velac1 allocates all local variables at function level, causing LLVM validation errors on shadowing.
- **Root Cause**:
  - SSA form requires definitions to dominate all uses
  - If inner scope redefines a variable, the outer alloca doesn't dominate the inner load
- **Symptom**: `llc` rejects IR: "instruction does not dominate all uses!"
- **Documented in Known Pitfalls**

**How Stage2 Should Avoid It**:
- Either: allocate variables at point of definition (inner scopes get separate allocas)
- Or: implement variable renaming (SSA) to avoid shadowing altogether
- Test case: `fn f() void { { var x = 1; } { var x = 2; } }`
- Verify LLVM IR passes structural validation

---

### Pitfall 6.2: Iterator Loop Not Yet Implemented
**Problem**: Iterator loops (for-in style) emit TODO comment instead of actual code.
- **Status**: Documented incomplete feature in codegen/stmt.vl line 419
- **Impact**: Tests using iterator loops will fail silently (emit `;TODO` in IR)

**How Stage2 Should Avoid It**:
- Implement iterator loop lowering: desugar to while loop with .next() calls
- Test: `for item in list { print(item) }` should work correctly
- Add to test suite if not already present

---

## Integration & Testing Patterns

### Testing Methodology (Evidence from Test Suite)
The successful test suite (40/40 passing) uses this pattern:

1. **Test Structure**: Each `.vl` file contains code with `// EXPECT:` comments
2. **Test Runner**: Bash script extracts EXPECT lines, compiles, links, runs, diffs output
3. **Coverage**: 15 stage0 tests + 10 stage1 tests covering:
   - **Stage0**: arithmetic, booleans, strings, variables, control flow, functions, recursion
   - **Stage1**: string concat, interpolation, complex control flow, algorithms

### Critical Test Cases for Stage2

**Must include**:
- Chained string concat: `a + b + c` with various nesting
- Empty strings and null handling
- Mixed-type structs with padding
- Cross-module function calls and field access
- Self-hosted bootstrap build (compile velac with velac1, verify identical IR)
- Parameter and local variable type tracking
- Expression interpolation in strings
- Iterator loops (once implemented)

---

## Debugging Methodology (from BOOTSTRAP.md)

### Two-Stage Verification (Critical!)
After any codegen change:
```bash
# Stage 1: velac0 → velac1
bash build.sh

# Stage 2: velac1 → velac1 (self-hosted)
VELA_BOOTSTRAP_STAGE=stage1 bash build.sh

# Must produce identical outputs (except debug comments)
diff <(stage0-built velac1 source.vl) <(self-hosted velac1 source.vl)
```

**Why**: velac1 uses i64 IR; velac0 uses ptr IR. Runtime crashes may only manifest in one.

### Crash Diagnosis with lldb
```bash
lldb -b -Q \
  -o 'run test.vl' \
  -o 'register read x0 x1 pc lr' \
  -o 'thread backtrace all' \
  -- ./velac1 </dev/null | cat
```

**Note**: Without debug symbols, only 1-2 frames visible. Focus on PC (program counter) value and arguments.

### IR Inspection
If self-hosted crashes:
1. Save `velac1A.ll` (stage0-built output)
2. Save `velac1B.ll` (self-hosted output)
3. Diff to find divergence point
4. The last valid function in velac1B IR shows where codegen stopped

---

## Summary Table: Pitfalls by Category

| Pitfall | Category | Cost | Fix Complexity | How to Test |
|---------|----------|------|---------------|-----------| 
| String concat operator | Codegen | Critical | Medium | t101_string_concat.vl |
| Empty string OOB read | Memory | Critical | Low | Empty string test |
| Struct field padding | Type System | High | Medium | Mixed-type struct test |
| Lost var types | Type Tracking | High | Medium | Parameter method calls |
| Incomplete type inference | Type Tracking | High | Low | Custom type inference test |
| Hardcoded ptr range | Platform | High | Medium | Cross-platform test |
| IR representation mismatch | Codegen | High | High | Two-stage build test |
| Missing regTypes | Codegen | High | Low | Cross-module field access |
| Dual-output emit | Codegen | Medium | Low | IR validation test |
| String interpolation braces | Lexer | Low | Medium | String literal test |
| Expression interp eval | Lexer | Low | Medium | Interpolation test |
| Variable shadowing | Codegen | Medium | High | Nested scope test |
| Iterator loops unimplemented | Parser | Low | High | Iterator test (once impl) |

---

## Agent Training Notes

For sub-agents working on Stage2:

1. **Start with tests**: Before implementing a feature, write 2-3 test cases covering happy path and edge cases
2. **Two-stage test always**: If you modify codegen, run self-hosted build and compare outputs
3. **Type tracking is not optional**: Maintain symbol table through entire codegen pipeline
4. **Runtime heuristics are fragile**: Avoid hardcoded addresses; use type tags and headers
5. **String operations are complex**: Test empty, single-char, long, interpolated, concatenated strings separately
6. **Platform differences matter**: Test on at least Linux + macOS, x86-64 + ARM64
7. **Document workarounds**: If you find a limitation, document it in README and Known Pitfalls table
8. **Bootstrap verification is essential**: Always verify triple build: velac0 → velac1 → velac1 produces identical output


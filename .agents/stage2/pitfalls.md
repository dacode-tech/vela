# Stage 2 — Stage1 Pitfalls Knowledge Base

## Purpose

This document captures lessons learned from stage1 development. Workers
implementing stage2 should read the section relevant to their task to avoid
repeating the same mistakes.

---

## Category 1: String & Memory Operations

### Pitfall 1.1: String Concatenation Type Confusion

**What happened:** Stage1 emitted `add i64` for string concatenation instead of
calling `__vela_string_concat`. The type tracker lost the "string" type when
processing binary `+` expressions.

**Root cause:** Expression type not propagated through binary operators. The emitter
checked operand types but didn't track that `string + string = string`.

**How to avoid:**
- Every binary operator evaluation must propagate the result type
- After evaluating `left + right`, check: if left is string AND right is string,
  result is string (not integer)
- Add explicit type assertions in codegen: `assert(result_type == expected_type)`
- **Write a test:** `"hello" + " " + "world"` must produce string, not i64

### Pitfall 1.2: Empty String Out-of-Bounds

**What happened:** Empty string `""` allocated 1 byte (null terminator). Code that
read the "first character" read 8 bytes from a 1-byte allocation → crash.

**Root cause:** String length check didn't account for the null-terminated
representation. `str.len()` returned 0 but pointer dereference read `i64`.

**How to avoid:**
- Always check `str.len() > 0` before any character access
- Use `str.get(0)` which returns `Option<byte>` instead of raw pointer deref
- For IR emission: when loading from string pointer, use the actual string length
  as the bounds check, not a fixed 8-byte load
- **Write a test:** `""`, `"a"`, `"\0"` all handled correctly

### Pitfall 1.3: Struct Field Alignment

**What happened:** Struct fields with different sizes (i8 + i64) had incorrect
padding, causing field access to read wrong memory.

**Root cause:** LLVM's data layout was not considered when calculating field offsets.
Manual offset calculation diverged from LLVM's struct layout.

**How to avoid:**
- Use LLVM's `getelementptr` for field access (it handles padding)
- If calculating offsets manually, use the target data layout string
- Never assume fields are packed unless explicitly declared
- **Write a test:** Struct with mixed-size fields, verify each field value

---

## Category 2: Type Tracking & Inference

### Pitfall 2.1: Lost Variable Types in Codegen

**What happened:** Variable types were known at parse/check time but lost by the
time codegen ran. Codegen emitted wrong IR instructions (e.g., `add` for strings).

**Root cause:** Symbol table from type checker wasn't passed to codegen. Codegen
had its own type tracking that was incomplete.

**How to avoid:**
- Thread the type-checked AST through to codegen (don't strip type info)
- Every expression node should carry its resolved type
- In stage2: the checker annotates AST nodes with types BEFORE codegen sees them
- Codegen should NEVER need to infer types — just read the annotations
- **Write a test:** Variable of type T used in expression must emit T-appropriate IR

### Pitfall 2.2: Generic Type Instantiation Missing

**What happened:** Stage1 doesn't monomorphize generics. `List<string>` and
`List<i64>` share the same code, causing type confusion.

**Root cause:** Stage1 was designed without generic instantiation for simplicity.
This meant generic containers couldn't have type-specific behavior.

**How to avoid:**
- Stage2 must implement monomorphization for generics
- Each concrete instantiation (`List<i64>`, `List<string>`) gets its own IR
- Track all instantiations to avoid duplicate emission
- **Write a test:** `List<i64>` and `List<string>` produce different, correct IR

### Pitfall 2.3: Type Fallback to i64

**What happened:** When type was unknown, stage1 defaulted everything to `i64`.
This silently produced wrong code instead of reporting an error.

**Root cause:** Error recovery strategy was "assume i64" instead of "report
unknown type error".

**How to avoid:**
- Use `Type.Error` as the fallback for unknown types (like stage1's type enum)
- `Type.Error` propagates through expressions without cascading errors
- But `Type.Error` should NEVER reach codegen — checker must catch it
- **Write a test:** Unknown type reference produces a diagnostic, not silent i64

---

## Category 3: Pointer & Address Semantics

### Pitfall 3.1: Hardcoded Address Ranges

**What happened:** Stage1 used hardcoded range `0x100000000..0x200000000` to
detect "is this a pointer or an integer?". This failed on ARM64 macOS where
heap addresses start at different ranges.

**Root cause:** Heuristic-based type detection instead of proper type tracking.
Different OSes and architectures have different memory layouts.

**How to avoid:**
- NEVER use address ranges to determine types
- Use the type system — if a value is a pointer, its type is `*T`, not `i64`
- Stage2 must use LLVM's `ptr` type (opaque pointers) instead of `i64` for pointers
- **Write a test:** Pointer operations work correctly on x86-64, ARM64, 32-bit targets

### Pitfall 3.2: i64 vs ptr Type Mismatch

**What happened:** Stage1 emits all pointers as `i64`, but LLVM expects `ptr` type
for memory operations. This caused "type mismatch" errors in optimized builds.

**Root cause:** Stage0 (Go compiler) used `i64` for everything, and stage1
inherited this pattern.

**How to avoid:**
- Stage2 must use LLVM's native `ptr` type for all pointers
- Use `ptrtoint`/`inttoptr` only when genuinely converting between int and pointer
- GEP instructions require `ptr` input — don't cast to `i64` first
- **Write a test:** Verify IR output uses `ptr` type for pointer values

---

## Category 4: Code Generation

### Pitfall 4.1: Missing Register Type Tracking

**What happened:** After `%r42 = add i64 %r40, %r41`, the type of `%r42` was
unknown to subsequent code. Complex expressions lost track of intermediate types.

**Root cause:** Register allocator tracked register numbers but not their types.
Later code couldn't emit correct instructions for registers with unknown types.

**How to avoid:**
- Every emitted register must have an associated type in a register-type map
- When emitting `%rN = <op> <type> ...`, record `rN → type` in the map
- All subsequent uses of `%rN` look up the type from the map
- **Write a test:** Chain of operations (`a + b * c / d`) preserves types throughout

### Pitfall 4.2: Cross-Module Symbol Resolution

**What happened:** Functions defined in one module couldn't find types defined in
another. The manifest system (Python script) extracted type info but was fragile.

**Root cause:** No proper module system in stage1. Cross-module references relied
on text-based extraction of function signatures.

**How to avoid:**
- Stage2 must have a proper module system with import/export tracking
- Resolution happens in the checker phase, before codegen
- Codegen receives fully-resolved, cross-module-linked AST
- **Write a test:** Function in module A calls function in module B with correct types

### Pitfall 4.3: IR Buffer Management

**What happened:** Large IR output caused the string buffer to grow unpredictably.
Some builds hit memory limits when emitting IR for large modules.

**How to avoid:**
- Use streaming IR emission (write to file/arena) instead of building one huge string
- For stage2 with LLVM C API (M4+): IR is in-memory LLVM module, not a string
- Before M4: estimate buffer size based on AST node count, pre-allocate
- **Write a test:** Compile a module with 1000+ functions without OOM

---

## Category 5: Parser & Lexer

### Pitfall 5.1: String Interpolation Parsing

**What happened:** String interpolation `"hello {name}"` required the lexer to
switch between string-literal mode and expression mode. Edge cases like nested
strings or `{` in format specifiers caused incorrect tokenization.

**Root cause:** Lexer state machine didn't handle recursive interpolation correctly.

**How to avoid:**
- Use a stack-based lexer state for string interpolation
- When encountering `{` inside a string, push "interpolation" state
- When encountering matching `}`, pop back to "string" state
- Handle nested: `"outer {inner("nested {x}")}"` — track brace depth
- **Write a test:** Nested interpolation, escaped braces, empty interpolation

### Pitfall 5.2: Step Budget Exhaustion

**What happened:** Parser entered infinite loops on malformed input. No recovery
mechanism — the process hung until killed.

**Root cause:** Error recovery consumed zero tokens in some cases, causing the
parser to retry the same position infinitely.

**How to avoid:**
- Every error recovery path MUST consume at least one token
- Add step budgets to all loops: `if steps > MAX_STEPS { break }`
- stage1's `200000` step budget is a good starting point
- **Write a test:** Malformed input terminates with error, doesn't hang

---

## Category 6: Variable Scoping

### Pitfall 6.1: LLVM Dominance Violations

**What happened:** Variables defined in one branch of an `if` were used outside
the branch. LLVM reported "instruction does not dominate all uses".

**Root cause:** Codegen didn't properly scope registers to their defining block.
A register defined in `then_block` was referenced in the `merge_block` without
a phi node.

**How to avoid:**
- Use SSA-correct phi nodes at merge points
- Every variable defined in a conditional branch needs a phi in the merge block
- Better: use MIR (M3) which handles SSA construction properly
- Before M3: manually insert phi nodes for all cross-block variable references
- **Write a test:** `var x; if cond { x = 1 } else { x = 2 }; use(x)` emits phi

---

## Category 7: Bootstrap & Build

### Pitfall 7.1: Triple-Build Divergence

**What happened:** Stage1 compiled by stage0 produced slightly different output
than stage1 compiled by stage1. This made it hard to verify correctness.

**Root cause:** Differences in how stage0 (Go) and stage1 (Vela) handle some
edge cases (floating-point formatting, string escaping, etc.).

**How to avoid:**
- Define exact output format for all compiler outputs
- Use deterministic ordering for all collections (no hash-map iteration order)
- Pin LLVM version and flags for reproducible builds
- Triple-build verification: A builds B, B builds B', compare B and B'
- **Write a test:** Compile same source twice, verify IR output is identical

### Pitfall 7.2: Platform-Specific Build Failures

**What happened:** Build scripts assumed Linux paths or tools. macOS builds
required different flags, library paths, and linker invocations.

**How to avoid:**
- Abstract platform differences into a `target` module
- Use `@platform(os: "...")` for platform-specific code
- Test on all supported platforms (at minimum: Linux x86-64, macOS ARM64)
- Build scripts should detect platform and adjust flags
- **Write a test:** Cross-compile for at least 2 different targets

---

## Quick Reference: Top 10 Rules

1. **Propagate types** through ALL expression operators
2. **Never use address ranges** for type detection
3. **Always bounds-check** before string/array access
4. **Track register types** in a map alongside register numbers
5. **Use LLVM ptr type** for pointers, not i64
6. **Add step budgets** to every parser/analysis loop
7. **Error recovery must consume** at least one token
8. **Use Type.Error** for unknown types, never default to i64
9. **Thread type-checked AST** to codegen (don't strip annotations)
10. **Test on multiple platforms** — don't assume x86-64 memory layout

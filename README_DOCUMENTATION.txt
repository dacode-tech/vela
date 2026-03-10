================================================================================
                VELA STAGE2 COMPILER CONVENTIONS DOCUMENTATION
================================================================================

This directory contains complete documentation of Vela stage2 compiler 
conventions for the checker package, with 2,500+ lines of examples and patterns.

================================================================================
FILES CREATED
================================================================================

START HERE:
  1. START_HERE.md (7.9 KB) ⭐ READ THIS FIRST
     - Overview of all documentation
     - 30-second cheat sheet
     - Learning paths for different speeds
     - Quick answer to "where is X?"

WHILE CODING:
  2. QUICK_REFERENCE.md (6.8 KB) ⭐ KEEP OPEN
     - Copy-paste syntax patterns
     - String, list, enum, error patterns
     - Control flow, struct, function signatures
     - Critical restrictions (what NOT to do)

LEARNING:
  3. REAL_CODE_EXAMPLES.md (11 KB) ⭐ LEARN BY EXAMPLE
     - 9 complete examples from actual code
     - Example 1: Full 6-part violation pattern
     - String interpolation, list ops, matching
     - Real error messages

REFERENCES:
  4. VELA_CONVENTIONS.md (24 KB)
     - 753 lines of comprehensive reference
     - 15 sections, all patterns detailed
     - Multiple examples per pattern
     - Deep explanations

  5. CONVENTIONS_INDEX.md (11 KB)
     - Navigation guide
     - Learning paths
     - Common pitfalls
     - File-by-file breakdown

  6. CHECKER_FILES_REFERENCE.md (11 KB)
     - All 13 checker files documented
     - Purpose, key functions, dependencies
     - File organization

================================================================================
QUICK START (5 MINUTES)
================================================================================

1. Open: START_HERE.md
2. Read: 30-second cheat sheet
3. Understand: What patterns are available
4. Start: Keep QUICK_REFERENCE.md open while coding

================================================================================
YOUR QUESTIONS ANSWERED
================================================================================

Q: Where are all the .vl files?
A: VELA_CONVENTIONS.md section 1

Q: How do I compare strings?
A: use types { str_eq }
   if str_eq(a, b) { ... }
   See: QUICK_REFERENCE.md section 1

Q: How do I concatenate strings?
A: Use {} interpolation: "text {var}"
   NO + operator
   NO string_concat function
   See: QUICK_REFERENCE.md section 1 (CRITICAL!)

Q: How do List<T> work?
A: List<T>.new()  - create
   list.push(item) - add
   for x in list   - iterate
   list[i]         - index (0-based)
   list.len()      - length
   See: QUICK_REFERENCE.md section 2 + REAL_CODE_EXAMPLES.md Example 4

Q: Show me the violation pattern
A: Complete 5-part example in REAL_CODE_EXAMPLES.md Example 1
   Also: VELA_CONVENTIONS.md section 15

Q: How do I format error messages?
A: self.error(pos, "message with '{code}' and {val}")
   Rules: No period, single quotes for code, {} for values
   See: QUICK_REFERENCE.md section 4

Q: What enums are available?
A: 5 patterns shown in VELA_CONVENTIONS.md sections 4-5
   See: REAL_CODE_EXAMPLES.md Examples 1, 2, 5 for real usage

Q: What checker files exist?
A: 13 files documented in CHECKER_FILES_REFERENCE.md
   Key: async_check.vl, bounds.vl, encoding.vl

Q: Which patterns should I copy?
A: Use REAL_CODE_EXAMPLES.md - copy from actual code

Q: What's not allowed?
A: QUICK_REFERENCE.md section 11
   - No !, use not
   - No ==, use str_eq()
   - No +, use {}
   - No as, use typed declaration
   - No closures, async/await, index assignment

Q: How do I write a new violation check?
A: Follow 5-part pattern:
   1. Define error enum
   2. Define result struct
   3. Write validators (return both success and error)
   4. Add name helper function
   5. Implement in Checker using impl block
   See: REAL_CODE_EXAMPLES.md Example 1

================================================================================
RECOMMENDED READING ORDER
================================================================================

FAST (20 minutes):
  1. START_HERE.md (5 min) - understand scope
  2. QUICK_REFERENCE.md (5 min) - skim patterns
  3. REAL_CODE_EXAMPLES.md (10 min) - Example 1

THOROUGH (90 minutes):
  1. START_HERE.md (5 min)
  2. QUICK_REFERENCE.md (15 min) - careful read
  3. REAL_CODE_EXAMPLES.md (20 min) - all examples
  4. Read actual files: async_check.vl (20 min), bounds.vl (15 min)
  5. VELA_CONVENTIONS.md (20 min) - sections of interest

REFERENCE WHILE CODING:
  Left window:  QUICK_REFERENCE.md (copy patterns)
  Right window: REAL_CODE_EXAMPLES.md (verify with real code)
  Editor:       Current file you're editing

================================================================================
KEY PATTERNS (CHEAT SHEET)
================================================================================

STRING COMPARISON:
  use types { str_eq }
  if str_eq(name, "target") { }

STRING INTERPOLATION:
  "value is {var}, type is {type_name(t)}"
  NOTE: NO + operator, use {} instead

LISTS:
  var list = List<Type>.new()
  list.push(item)
  for x in list { }
  const val = list[i]
  const len = list.len()

ENUMS:
  pub enum MyError { Type1 Type2 }
  match err { MyError.Type1 => ... }

VIOLATION PATTERN (5 PARTS):
  1. pub enum MyError { Type1 Type2 }
  2. pub struct MyResult { is_valid: bool, error_kind: MyError, message: string }
  3. pub fn check() MyResult { return MyResult{...} }
  4. pub fn error_name(e: MyError) string { match e { ... } }
  5. impl Checker { pub fn check() void { ... } }

ERROR MESSAGES:
  self.error(pos, "message with '{code}' and {value}")
  - No period
  - Single quotes for code
  - {} for values

FUNCTIONS:
  impl Checker {
    pub fn method(self: &mut Checker, arg: &Type) void { ... }
    fn helper(self: &Checker, arg: &Type) bool { ... }
  }

MATCH:
  match thing {
    Type.Variant(x) => { ... }
    Option.Some(y) => { ... }
    _ => { }
  }

================================================================================
FILE SIZES & LINE COUNTS
================================================================================

START_HERE.md                 7.9 KB   ~200 lines
QUICK_REFERENCE.md            6.8 KB   ~339 lines
REAL_CODE_EXAMPLES.md         11 KB    ~426 lines
VELA_CONVENTIONS.md           24 KB    ~753 lines
CONVENTIONS_INDEX.md          11 KB    ~400 lines
CHECKER_FILES_REFERENCE.md    11 KB    ~250 lines
────────────────────────────────────────────────
TOTAL                         84 KB    ~2,500 lines

================================================================================
WHERE TO FIND SPECIFIC PATTERNS
================================================================================

Pattern                              File & Section
────────────────────────────────────────────────────────────────
String comparison (str_eq)           QUICK_REFERENCE.md §1
String interpolation ({})            QUICK_REFERENCE.md §1
List<T> operations                   QUICK_REFERENCE.md §2
Enum definitions                     VELA_CONVENTIONS.md §4
Complete violation pattern           REAL_CODE_EXAMPLES.md Example 1
Error message formatting             QUICK_REFERENCE.md §4
Function signatures                  QUICK_REFERENCE.md §6
Struct with methods                  REAL_CODE_EXAMPLES.md Example 6
Match patterns                       VELA_CONVENTIONS.md §5
Option<T> usage                      VELA_CONVENTIONS.md §11
All .vl files                        VELA_CONVENTIONS.md §1
Checker files breakdown              CHECKER_FILES_REFERENCE.md
Control flow (if, for, match)        VELA_CONVENTIONS.md §13
Mutable vs immutable references      VELA_CONVENTIONS.md §14
Async/await async_check.vl           REAL_CODE_EXAMPLES.md Example 1
Bounds checking bounds.vl            REAL_CODE_EXAMPLES.md Example 2-3
List operations encoding.vl          REAL_CODE_EXAMPLES.md Example 4
Struct diagnostics Example 6         REAL_CODE_EXAMPLES.md Example 6
Type system                          VELA_CONVENTIONS.md §12
Restrictions and "don'ts"            QUICK_REFERENCE.md §11

================================================================================
CRITICAL PATTERNS (DON'T GET WRONG)
================================================================================

❌ WRONG: if name == "target"    →    ✅ RIGHT: if str_eq(name, "target")
❌ WRONG: msg + " text"          →    ✅ RIGHT: "{msg} text"
❌ WRONG: if !condition          →    ✅ RIGHT: if not condition
❌ WRONG: val as Type            →    ✅ RIGHT: var x: Type = val
❌ WRONG: list[i] = value        →    ✅ RIGHT: var list = List.new(); list.push(value)
❌ WRONG: Map<K,V>.new()         →    ✅ RIGHT: Use existing maps from Checker

================================================================================
EXAMPLES PROVIDED
================================================================================

1. Complete Violation Pattern (async_check.vl)
   - Error enum + Result struct + validators + helpers + impl

2. String Interpolation (bounds.vl)
   - Multiple error messages with values and types

3. String Comparison (bounds.vl)
   - str_eq() usage with pattern matching

4. List Operations (encoding.vl)
   - Create, push, iterate, index, length

5. Enum Variant Matching (async_check.vl)
   - Simple and nested match patterns

6. Struct with Methods (diagnostic.vl)
   - Methods inside struct definition

7. Checker Infrastructure (checker.vl)
   - Error accumulation pattern

8. Option Pattern (checker.vl)
   - Some/None matching

9. Multiple Error Checks (overflow.vl)
   - Validation with early returns

================================================================================
VELA RESTRICTIONS (SUBSET 1)
================================================================================

NOT ALLOWED:
  ✗ Closures
  ✗ async/await syntax
  ✗ ! negation (use "not")
  ✗ as type casts (use typed declaration)
  ✗ Index assignment (rebuild lists)
  ✗ == string comparison (use str_eq)
  ✗ + string concatenation (use {} interpolation)
  ✗ Non-ASCII comments

ALWAYS USED:
  ✓ match for pattern matching
  ✓ const for immutable
  ✓ var for mutable
  ✓ if for conditionals
  ✓ for x in collection
  ✓ pub fn / fn
  ✓ impl Type { }
  ✓ use for imports
  ✓ & and &mut references

================================================================================
NEXT STEPS
================================================================================

1. Open START_HERE.md in your editor
2. Skim the "Quick Start" section
3. Understand the file organization
4. Open QUICK_REFERENCE.md alongside your code
5. Refer to REAL_CODE_EXAMPLES.md when you need exact patterns
6. Use VELA_CONVENTIONS.md for deep dives

You're ready to code! 🚀

================================================================================

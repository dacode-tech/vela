# 🚀 VELA STAGE2 CONVENTIONS - START HERE

You asked for a complete understanding of the Vela stage2 compiler conventions. This is what you get:

## 📁 Documentation Files (All in `/Users/mouse/RPM/vela/`)

### For Quick Coding Reference
1. **QUICK_REFERENCE.md** ⭐ MOST USEFUL WHILE CODING
   - Open this FIRST when coding
   - Copy-paste syntax patterns
   - 5-10 minute lookup time

2. **REAL_CODE_EXAMPLES.md** ⭐ BEST FOR LEARNING
   - 9 real examples from actual checker files
   - Complete violation pattern breakdown
   - 15-20 minute read

### For Deep Understanding  
3. **VELA_CONVENTIONS.md** - 753 lines of detailed reference
   - 15 sections covering all patterns
   - Multiple examples per pattern
   - Search for any convention

4. **CONVENTIONS_INDEX.md** - Navigation and learning path
   - Quick lookup tables
   - File-by-file breakdown
   - Common pitfalls

5. **CHECKER_FILES_REFERENCE.md** - What's in each checker file
   - 13 checker files documented
   - Key functions per file
   - Dependencies and usage patterns

---

## ⚡ 30-SECOND CHEAT SHEET

```vl
// STRING COMPARISON - always use str_eq()
use types { str_eq }
if str_eq(name, "target") { }

// STRING CONCATENATION - use {} interpolation
"value is {val}, type is {type_name(t)}"

// LISTS
var list = List<Type>.new()
list.push(item)
for x in list { }
const val = list[i]

// ENUMS - the full violation pattern
pub enum MyError { Type1 Type2 }
pub struct MyResult { is_valid: bool, error_kind: MyError, message: string }
pub fn validate() MyResult { return MyResult{...} }
pub fn error_name(e: MyError) string { match e { MyError.Type1 => "Type1" } }

// ERROR MESSAGES
self.error(pos, "message with '{code}' and {value}")
// No period, single quotes for code, {} for values

// MATCH/PATTERN
match thing {
    Type.Variant(x) => { use x }
    Option.Some(y) => { use y }
    _ => { }
}

// NO + for strings, NO ! for negation, NO == for strings, NO as for casts
```

---

## 🎯 WHAT YOU GET

### ✅ Complete File Listing
All .vl files in stage2 src with full paths - from VELA_CONVENTIONS.md section 1

### ✅ Struct Patterns
3 complete examples showing:
- Simple structs with basic fields
- Structs with List and Map fields  
- Structs with internal methods

### ✅ Enum Patterns
5 different enum types:
- Simple variants (no data)
- Data-carrying variants
- Error types
- Context/state types

### ✅ String Operations
- str_eq() import and usage - **CRITICAL**
- {} interpolation syntax - **CRITICAL**
- Explicitly: NO + operator, NO string_concat
- String methods: .len(), .byte_at()

### ✅ List Operations
- Creation: List<T>.new()
- Adding: .push()
- Iteration: for x in list
- Indexing: list[i]
- Length: .len()

### ✅ Complete Error Pattern
The full 6-part violation pattern with real code:
1. Define error enum
2. Define result struct
3. Create validators
4. Add name helpers
5. Implement in Checker
6. Accumulate in lists

### ✅ Real Code Examples
9 examples copied from actual files:
- async_check.vl (best example)
- bounds.vl (string patterns)
- encoding.vl (list patterns)
- diagnostic.vl (struct patterns)
- overflow.vl (control flow)

---

## 📖 RECOMMENDED READING PATH

**For impatient people (20 minutes):**
1. Read QUICK_REFERENCE.md (10 min) - skim all sections
2. Read REAL_CODE_EXAMPLES.md (10 min) - focus on Example 1

**For thorough understanding (90 minutes):**
1. QUICK_REFERENCE.md (15 min) - careful read
2. REAL_CODE_EXAMPLES.md (20 min) - all examples
3. async_check.vl (20 min) - read actual file
4. bounds.vl (15 min) - read actual file
5. VELA_CONVENTIONS.md (20 min) - skim for details

**For reference while coding:**
- Keep QUICK_REFERENCE.md open in one window
- Keep REAL_CODE_EXAMPLES.md in another
- Copy patterns directly

---

## 🎯 COMMON PATTERNS YOU'LL USE

### Creating an Error Type
From REAL_CODE_EXAMPLES.md Example 1:
```vl
pub enum MyCheckError {
    Violation1
    Violation2
}

pub struct MyCheckResult {
    is_valid: bool
    error_kind: MyCheckError
    source_line: u64
    source_col: u64
    message: string
}

pub fn check_something() MyCheckResult {
    if ok {
        return MyCheckResult{ is_valid: true, ... message: "" }
    }
    return MyCheckResult{ is_valid: false, ... message: "error text" }
}
```

### Adding to Checker
```vl
impl Checker {
    pub fn check_my_violations(self: &mut Checker) void {
        // call check functions, report errors
        self.error(pos, "message")
    }
}
```

### String Messages
```vl
self.error(idx.lb_pos, "cannot index type '{type_name(t)}'; expected array")
// Result: "file.vl:42:15: cannot index type 'string'; expected array"
```

---

## ⚠️ CRITICAL PATTERNS - DO THIS RIGHT

| What | Right | Wrong |
|------|-------|-------|
| String == | `str_eq(a, "x")` | `a == "x"` |
| String concat | `"{a} and {b}"` | `a + " and " + b` |
| Negation | `if not x { }` | `if !x { }` |
| List create | `List<T>.new()` | `[]` or `new List<T>` |
| List add | `list.push(x)` | `list[i] = x` |
| Casting | `var x: Type = val` | `val as Type` |
| Option | `Option.Some(x)` | `Just(x)` or `x?` |

---

## 📊 DOCUMENTATION STATS

| File | Lines | Best For |
|------|-------|----------|
| QUICK_REFERENCE.md | 339 | Quick lookup while coding |
| REAL_CODE_EXAMPLES.md | 426 | Learning real patterns |
| VELA_CONVENTIONS.md | 753 | Comprehensive reference |
| CONVENTIONS_INDEX.md | 400+ | Navigation guide |
| CHECKER_FILES_REFERENCE.md | 250+ | File-by-file breakdown |

**Total**: ~2,200 lines of documentation covering every pattern you need

---

## 🔍 FIND WHAT YOU NEED

**"How do I compare strings?"**
→ QUICK_REFERENCE.md section 1 (also in all other docs)

**"Show me the violation pattern"**
→ REAL_CODE_EXAMPLES.md Example 1 (BEST) or VELA_CONVENTIONS.md section 15

**"How do lists work?"**
→ QUICK_REFERENCE.md section 2 or REAL_CODE_EXAMPLES.md Example 4

**"What's in each checker file?"**
→ CHECKER_FILES_REFERENCE.md (each file described with functions)

**"How do I write error messages?"**
→ QUICK_REFERENCE.md section 4 (rules) + REAL_CODE_EXAMPLES.md (examples)

**"What's not allowed in Vela?"**
→ QUICK_REFERENCE.md section 11 or CONVENTIONS_INDEX.md limitations

**"I need everything about X"**
→ VELA_CONVENTIONS.md (search for X)

---

## 💡 KEY INSIGHTS

1. **String handling is different**: No ==, no +, use str_eq() and {}
2. **Lists are simple**: new(), push(), iteration, indexing
3. **Error pattern is standard**: Enum + Result struct + validators + helpers
4. **Checker accumulates errors**: Build result structs, push to self.errors
5. **Type system is explicit**: Everything typed, no inference
6. **Pattern matching everywhere**: match for enums, types, options
7. **Mutable references explicit**: self: &mut for mutation, self: & for reading
8. **Two-pass checking**: Pass 1 registers, Pass 2 validates

---

## ✅ ALL YOUR QUESTIONS ANSWERED

✅ **All .vl files listed** → VELA_CONVENTIONS.md section 1
✅ **Show full content** → REAL_CODE_EXAMPLES.md (9 examples from actual files)
✅ **List<T> patterns** → Section 2 + Examples 4
✅ **str_eq import/usage** → Section 1 + Examples 2
✅ **Enum pattern** → Sections 4-5 + Examples
✅ **String concat** → Explicitly shown as NO + operator, use {} instead
✅ **Error formatting** → Section 9-10 + Examples with real error messages

---

## 🚀 READY TO CODE?

1. **Open QUICK_REFERENCE.md in one window**
2. **Have REAL_CODE_EXAMPLES.md open for reference**
3. **Copy patterns from examples**
4. **Use VELA_CONVENTIONS.md when you need deep details**
5. **Check CHECKER_FILES_REFERENCE.md to understand file organization**

**You have EVERYTHING you need. Go write great checker violations! 💪**

---

**Files to keep open:**
- `/Users/mouse/RPM/vela/QUICK_REFERENCE.md` ← Copy patterns from here
- `/Users/mouse/RPM/vela/REAL_CODE_EXAMPLES.md` ← See real implementations
- Current checker file you're editing in another window

**You're all set!** 🎉

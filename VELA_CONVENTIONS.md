# VELA STAGE2 COMPILER CONVENTIONS GUIDE
## Checker Package (/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/)

========================================================================
1. ALL .vl FILES IN CHECKER DIRECTORY
========================================================================

/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/arena.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/async_check.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/bounds.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/checker.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/decl.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/encoding.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/expr.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/init.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/narrowing.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/overflow.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/precedence.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/resolve.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/checker/secret.vl

ALL .vl FILES ACROSS STAGE2 SRC:
/Users/mouse/RPM/vela/bootstrap/stage2/src/token/token.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/types/builtin.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/types/display.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/types/types.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/hir/lower.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/hir/desugar.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/hir/hir.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/hir/lower_expr.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/lexer/lexer.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/ast/ast.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/diagnostic/diagnostic.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/diagnostic/span.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/parser/*.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/codegen/*.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/ffi/*.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/mir/*.vl
/Users/mouse/RPM/vela/bootstrap/stage2/src/runtime/*.vl

========================================================================
2. IMPORT PATTERNS & FILE STRUCTURE
========================================================================

Standard import pattern (from bounds.vl):
    use token { Pos, TokenKind }
    use ast { IndexExpr, SliceExpr, Expr, IntLitExpr, UnaryExpr }
    use types {
        Type, ArrayTypeInfo, SliceTypeInfo, PrimType,
        str_eq, type_name, is_integer,
        TYPE_BYTE, TYPE_VOID,
    }
    use checker { Checker }

Pattern:
- use keyword to import modules
- Imported items in braces {}
- Each import on separate line or grouped logically
- Comments describe file purpose at top
- Markers like "impl Checker { ... }" group methods

========================================================================
3. STRUCT DEFINITIONS - PATTERNS
========================================================================

EXAMPLE 1: Simple struct with basic fields (checker.vl):
    pub struct Symbol {
        name: string
        typ: Type
        mutable: bool
    }

EXAMPLE 2: Struct with List and Map fields (checker.vl):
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

PATTERN NOTES:
- pub keyword makes struct public
- Type annotations explicit (no inference)
- Can have pub fn methods inside
- Constructor using fieldname: value syntax
- Option<&Type> used for nullable references
- List<Type> for dynamic arrays
- Map<K,V> for dictionaries

EXAMPLE 3: Struct with diagnostic-related methods (diagnostic.vl):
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

        pub fn with_suggestion(self: &mut Diagnostic, suggestion: string) void {
            self.suggestions.push(suggestion)
        }

        pub fn format(self: &Diagnostic) string {
            var level_str = "error"
            if self.level == DiagnosticLevel.Warning {
                level_str = "warning"
            }
            return "{self.span.format()}: {level_str}: {self.message}"
        }
    }

========================================================================
4. ENUM DEFINITIONS - PATTERNS
========================================================================

EXAMPLE 1: Simple variant enum (types.vl):
    pub enum Type {
        Prim(PrimType)
        Void
        Ref(RefTypeInfo)
        Slice(SliceTypeInfo)
        Array(ArrayTypeInfo)
        Struct(StructTypeInfo)
        Enum(EnumTypeInfo)
        Func(FuncTypeInfo)
        GenericInst(GenericInstInfo)
        TypeParam(TypeParamInfo)
        Trait(TraitTypeInfo)
        Error
    }

PATTERN: VariantName(AssociatedDataType) or just VariantName

EXAMPLE 2: Simple enumeration (diagnostic.vl):
    pub enum DiagnosticLevel {
        Error
        Warning
        Note
        Help
    }

EXAMPLE 3: Error type enum (async_check.vl):
    pub enum AsyncCheckError {
        AwaitOutsideAsync
        AsyncCallWithoutAwait
        BlockingInAsync
        IOWithoutAnnotation
        SpawnOutsideTaskGroup
        EffectMismatch
    }

PATTERN FOR ERROR VARIANTS:
- EnumName: ErrorCategory (without "Error" suffix in variant)
- Variant names are PascalCase
- No suffix like "Error" on variant names (enum name has it)

ENUM NAMING CONVENTION:
- Enum names often follow pattern: {Category}Error or {Category}Kind
- Examples: AsyncCheckError, EffectKind, AsyncContext

EXAMPLE 4: Context/State enum (async_check.vl):
    pub enum AsyncContext {
        SyncFunction
        AsyncFunction
        TaskGroupBody
        TopLevel
    }

EXAMPLE 5: Enum type definitions in types module:
    pub struct EnumTypeInfo {
        name: string
        variants: List<VariantInfo>
        type_params: List<string>
    }

    pub struct VariantInfo {
        name: string
        types: List<Type>
    }

========================================================================
5. MATCHING ON ENUMS - PATTERNS
========================================================================

PATTERN 1: Match with variant extraction (types.vl):
    match t {
        Type.Prim(p) => {
            return p.name
        }
        Type.Void => {
            return "void"
        }
        Type.Ref(r) => {
            if r.mutable {
                return "&mut {type_name(&r.elem)}"
            }
            return "&{type_name(&r.elem)}"
        }
        Type.Slice(s) => {
            return "&[{type_name(&s.elem)}]"
        }
        _ => {
            return "<error>"
        }
    }

PATTERN 2: Match for simple variants (async_check.vl):
    match err {
        AsyncCheckError.AwaitOutsideAsync => { return "AwaitOutsideAsync" }
        AsyncCheckError.AsyncCallWithoutAwait => { return "AsyncCallWithoutAwait" }
        AsyncCheckError.BlockingInAsync => { return "BlockingInAsync" }
        _ => { return "Unknown" }
    }

PATTERN 3: Nested matches (bounds.vl):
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

KEY PATTERNS:
- match expr { pattern => { body } }
- Type.VariantName to access variants
- Type.VariantName(binding) to destructure
- => { } block syntax
- _ for catch-all pattern
- Option<T> used for Maybe types

========================================================================
6. FUNCTION SIGNATURES - PATTERNS
========================================================================

PATTERN 1: impl block with methods on struct (checker.vl):
    impl Checker {
        pub fn check_index_bounds(self: &mut Checker, idx: &IndexExpr, base_type: &Type, index_type: &Type) void {
            // mutates self, takes references to immutable args
        }

        fn is_indexable(self: &Checker, t: &Type) bool {
            // borrows self immutably, returns bool
        }

        fn element_type(self: &Checker, t: &Type) Type {
            // returns Type by value
        }
    }

PATTERN 2: Free functions (async_check.vl):
    pub fn effect_kind_name(kind: EffectKind) string {
        match kind {
            EffectKind.Pure => { return "Pure" }
            EffectKind.IO => { return "IO" }
        }
    }

    fn effect_set_is_pure(set: &EffectSet) bool {
        if set.has_io { return false }
        return true
    }

PATTERN 3: Function with constructor pattern (async_check.vl):
    pub fn new_async_checker() AsyncChecker {
        return AsyncChecker{
            context: AsyncContext.TopLevel,
            current_effects: new_effect_set(),
            errors: List<AsyncCheckResult>.new(),
            warnings: List<AsyncCheckResult>.new(),
            taskgroup_depth: 0,
            async_depth: 0
        }
    }

KEY PATTERNS:
- self: &mut Type for mutable receiver
- self: &Type for immutable receiver
- &Type for immutable reference parameter
- &mut Type for mutable reference parameter
- Type for value (by ownership)
- void for no return
- pub fn for public, fn for private
- Type name for return type
- No explicit return type inference needed

========================================================================
7. STRING OPERATIONS & CONCATENATION
========================================================================

PATTERN 1: String comparison using str_eq (bounds.vl):
    use types { str_eq }
    
    if str_eq(p.name, "string") {
        return TYPE_BYTE
    }

str_eq definition (types.vl):
    pub fn str_eq(a: string, b: string) bool {
        if a.len() != b.len() {
            return false
        }
        for i in 0..a.len() {
            if a.byte_at(i) != b.byte_at(i) {
                return false
            }
        }
        return true
    }

PATTERN 2: String concatenation with {} interpolation (bounds.vl):
    self.error(idx.lb_pos, "cannot index into type '{type_name(base_type)}'; expected array, slice, or string")
    self.error(idx.lb_pos, "index {val} out of bounds for array of size {arr.size}")
    self.error(sl.lb_pos, "negative index {lv}")

PATTERN 3: String building via interpolation (checker.vl):
    self.errors.push("{pos.format()}: {msg}")

PATTERN 4: String methods (types.vl):
    const len = s.len()
    for i in 0..len {
        const c = s.byte_at(i)
    }

AVAILABLE STRING METHODS:
- .len() → i64
- .byte_at(i64) → i64 (returns byte value 0-255)

STRING INTERPOLATION:
- Use {} for interpolation inside string literals
- Example: "value is {val}, type is {type_name(&t)}"
- Works with any expression returning a stringifiable type

NO + OPERATOR:
- Strings are NOT concatenated with +
- Use {} interpolation in string literals instead

========================================================================
8. LIST OPERATIONS - PATTERNS
========================================================================

PATTERN 1: List creation (encoding.vl):
    var args = List<Type>.new()
    args.push(ok_type)
    args.push(err_type)

PATTERN 2: List iteration (checker.vl):
    for f in d.fields {
        const ft = self.resolve_type(&f.type_expr)
    }
    
    for v in d.variants {
        var vtypes = List<Type>.new()
        for t in v.types {
            vtypes.push(self.resolve_type(&t))
        }
    }

PATTERN 3: List indexing (encoding.vl):
    const idx = find_gated_index(func_name)
    if idx < 0 {
        return true
    }
    const profiles = gated_min_profiles()
    const required = profiles[idx]

    // Later:
    if str_eq(names[i], func_name) { return i }

PATTERN 4: List length (encoding.vl):
    const len = names.len()
    if i < len {
        if str_eq(names[i], func_name) { return i }
    }

PATTERN 5: List field access in structs (checker.vl):
    self.impls.push(ImplRecord{
        type_name: d.type_name,
        trait_name: d.trait_name,
    })

KEY PATTERNS:
- List<Type>.new() to create empty list
- .push(item) to add item
- for x in list { } to iterate
- list[i] to index (0-based)
- .len() to get length
- No negative indexing
- No slicing

========================================================================
9. ERROR/VIOLATION TYPES AND FORMATTING
========================================================================

PATTERN 1: Error enum variant (async_check.vl):
    pub enum AsyncCheckError {
        AwaitOutsideAsync
        AsyncCallWithoutAwait
        BlockingInAsync
        IOWithoutAnnotation
        SpawnOutsideTaskGroup
        EffectMismatch
    }

PATTERN 2: Violation/Result struct (async_check.vl):
    pub struct AsyncCheckResult {
        is_valid: bool
        error_kind: AsyncCheckError
        source_line: u64
        source_col: u64
        message: string
    }

PATTERN 3: Creating violations (async_check.vl):
    return AsyncCheckResult{
        is_valid: false,
        error_kind: AsyncCheckError.AwaitOutsideAsync,
        source_line: line,
        source_col: col,
        message: "await can only be used inside async functions"
    }

    return AsyncCheckResult{
        is_valid: true,
        error_kind: AsyncCheckError.AwaitOutsideAsync,
        source_line: line,
        source_col: col,
        message: ""
    }

PATTERN 4: Formatting diagnostic messages (diagnostic.vl):
    pub fn format(self: &Diagnostic) string {
        var level_str = "error"
        if self.level == DiagnosticLevel.Warning {
            level_str = "warning"
        }
        return "{self.span.format()}: {level_str}: {self.message}"
    }

PATTERN 5: Error reporting in Checker (checker.vl):
    fn error(self: &mut Checker, pos: Pos, msg: string) void {
        self.errors.push("{pos.format()}: {msg}")
    }

    // Usage:
    self.error(d.pos, "unknown type '{d.type_name}' in impl")

PATTERN 6: Checker error accumulation:
    pub struct Checker {
        errors: List<string>
        ...
        pub fn get_errors(self: &Checker) List<string> {
            return self.errors
        }
    }

ERROR MESSAGE CONVENTIONS:
1. No period at end
2. Use single quotes for code: 'typename'
3. Include context: "expected X, got Y"
4. Use string interpolation for values
5. Message format: "{pos.format()}: {message}"
6. pos.format() gives location like "file.vl:42:15"

========================================================================
10. DIAGNOSTIC/VIOLATION ENUM NAMING CONVENTION
========================================================================

Payload pattern noted in encoding.vl:
    // profile_name: converts enum variant to readable string
    pub fn profile_name(profile: i64) string {
        if profile == PROFILE_UNICODE {
            return "unicode"
        }
    }

For violation enums, the naming follows:
    EnumName: ViolationCategory (e.g., AsyncCheckError.AwaitOutsideAsync)
    
Helper function pattern:
    pub fn enum_name_to_string(variant: EnumType) string {
        match variant {
            EnumType.VariantOne => { return "VariantOne" }
            EnumType.VariantTwo => { return "VariantTwo" }
        }
    }

This provides the "payload naming" - variant names map to string representations.

========================================================================
11. OPTIONAL/OPTION TYPES - PATTERNS
========================================================================

PATTERN 1: Option usage (checker.vl):
    parent: Option<&Scope>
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

PATTERN 2: Option in struct fields (decl.vl):
    ret_type: Option<TypeExpr>
    trait_name: Option<string>

PATTERN 3: Constructing None (checker.vl):
    scope: Scope.new(Option<&Scope>.None)

PATTERN 4: Constructing Some (checker.vl):
    var child = Scope.new(Option<&Scope>.Some(&self.scope))

KEY PATTERNS:
- Option<T> is the Maybe type
- Option<T>.Some(value) creates Some variant
- Option<T>.None creates None variant
- Match on both branches
- No null, explicit optional

========================================================================
12. TYPE SYSTEM - PATTERNS
========================================================================

Type representation (types.vl):
    pub enum Type {
        Prim(PrimType)
        Void
        Ref(RefTypeInfo)
        Slice(SliceTypeInfo)
        Array(ArrayTypeInfo)
        Struct(StructTypeInfo)
        Enum(EnumTypeInfo)
        Func(FuncTypeInfo)
        GenericInst(GenericInstInfo)
        TypeParam(TypeParamInfo)
        Trait(TraitTypeInfo)
        Error
    }

Built-in constants:
    TYPE_I8, TYPE_I16, TYPE_I32, TYPE_I64
    TYPE_U8, TYPE_U16, TYPE_U32, TYPE_U64
    TYPE_F32, TYPE_F64
    TYPE_BOOL, TYPE_STRING, TYPE_BYTE, TYPE_VOID

Type helper functions:
    pub fn str_eq(a: string, b: string) bool { ... }
    pub fn type_name(t: &Type) string { ... }
    pub fn types_equal(a: &Type, b: &Type) bool { ... }
    pub fn compatible(a: &Type, b: &Type) bool { ... }
    pub fn is_integer(t: &Type) bool { ... }

========================================================================
13. CONTROL FLOW PATTERNS
========================================================================

PATTERN 1: For loops (bounds.vl):
    for i in 0..len {
        const c = s.byte_at(i)
    }

    for tp in d.type_params {
        tparams.push(tp.name)
    }

PATTERN 2: If statements (bounds.vl):
    if not is_integer(index_type) {
        self.error(idx.lb_pos, "index must be an integer type")
        return
    }

PATTERN 3: Early return (bounds.vl):
    if val < 0 {
        self.error(idx.lb_pos, "negative index {val} is out of bounds")
        return
    }

PATTERN 4: Const vs var (bounds.vl):
    const len = s.len()  // Immutable
    var result: i64 = 0  // Mutable, needs type
    
    const found = self.types.get(d.type_name)  // Get Option
    match found {
        Option.Some(_) => {}
        Option.None => {}
    }

KEY PATTERNS:
- if condition { } (no parens needed)
- for i in start..end { } (range iteration)
- for item in collection { } (iteration)
- match expr { pattern => { } } (pattern matching)
- const for immutable
- var for mutable
- return with/without value
- no break/continue in examples
- not keyword for negation (no !)

========================================================================
14. MUTABLE VS IMMUTABLE REFERENCES
========================================================================

PATTERN 1: Immutable borrow (checker.vl):
    fn is_indexable(self: &Checker, t: &Type) bool {
        // Can read self and t, cannot modify
    }

PATTERN 2: Mutable borrow (checker.vl):
    pub fn define(self: &mut Scope, name: string, sym: Symbol) void {
        self.symbols.set(name, sym)
    }

    fn error(self: &mut Checker, pos: Pos, msg: string) void {
        self.errors.push("{pos.format()}: {msg}")
    }

PATTERN 3: Taking references in calls:
    self.check_index_bounds(self: &mut Checker, idx: &IndexExpr, base_type: &Type, ...)
    
    // When using methods:
    self.is_indexable(&base_type)  // Pass immutable reference
    self.error(idx.lb_pos, msg)    // self is already &mut

PATTERN 4: Extracting mutable vs immutable:
    const found = self.types.get(d.type_name)
    match found {
        Option.Some(_) => {}  // ignore the value
    }

KEY PATTERNS:
- self: &Type for reading-only methods
- self: &mut Type for mutating methods
- &Type in parameters for immutable references
- &mut Type in parameters for mutable references
- Map and List mutations use methods on &mut self
- Avoid cascading mutable borrows (save state first)

========================================================================
15. COMPLETE EXAMPLE: A CHECKER VIOLATION PATTERN
========================================================================

From encoding.vl and async_check.vl, the full pattern is:

1. DEFINE ERROR ENUM:
    pub enum AsyncCheckError {
        AwaitOutsideAsync
        AsyncCallWithoutAwait
        BlockingInAsync
        IOWithoutAnnotation
        SpawnOutsideTaskGroup
        EffectMismatch
    }

2. DEFINE VIOLATION/RESULT STRUCT:
    pub struct AsyncCheckResult {
        is_valid: bool
        error_kind: AsyncCheckError
        source_line: u64
        source_col: u64
        message: string
    }

3. IMPLEMENT VALIDATION FUNCTION:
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

4. ACCUMULATE IN CHECKER:
    pub fn checker_add_error(checker: &mut AsyncChecker, result: AsyncCheckResult) void {
        checker.errors.push(result)
    }

5. PROVIDE DISPLAY HELPER:
    pub fn async_check_error_name(err: AsyncCheckError) string {
        match err {
            AsyncCheckError.AwaitOutsideAsync => { return "AwaitOutsideAsync" }
            AsyncCheckError.AsyncCallWithoutAwait => { return "AsyncCallWithoutAwait" }
            ...
        }
    }

6. OPTIONAL: SUMMARY/FORMAT:
    pub fn checker_summary(checker: &AsyncChecker) string {
        const ctx = async_context_name(checker.context)
        const effs = effect_set_summary(&checker.current_effects)
        const err_count = checker.errors.len()
        const warn_count = checker.warnings.len()
        return "AsyncChecker(context={ctx}, effects={effs}, errors={err_count}, warnings={warn_count}, depth={checker.async_depth})"
    }

========================================================================

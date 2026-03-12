; debug_shims.ll — LLVM DIBuilder C API wrappers for velac2 debug info
;
; velac1-compiled code passes all values as i64. LLVM DIBuilder functions
; expect typed pointers with up to 19 parameters. These shims bridge the
; gap by accepting ≤5 i64 args, converting via inttoptr, hardcoding
; sensible defaults, and calling the real LLVM C API.
;
; Naming: vela_di_* (all return i64 for velac1 ABI compatibility)

; ============================================================
; External LLVM C API declarations
; ============================================================

declare ptr @LLVMCreateDIBuilder(ptr)
declare void @LLVMDisposeDIBuilder(ptr)
declare void @LLVMDIBuilderFinalize(ptr)

declare ptr @LLVMDIBuilderCreateFile(ptr, ptr, i64, ptr, i64)

; 19 params: builder, lang, file, producer, prodLen, isOpt, flags, flagsLen,
;            rtVer, splitName, splitNameLen, kind, dwoId, splitInline,
;            debugForProf, sysRoot, sysRootLen, sdk, sdkLen
declare ptr @LLVMDIBuilderCreateCompileUnit(
    ptr, i32, ptr, ptr, i64, i32, ptr, i64, i32, ptr, i64, i32, i32, i32, i32,
    ptr, i64, ptr, i64)

; 14 params: builder, scope, name, nameLen, linkName, linkNameLen,
;            file, line, type, isLocal, isDef, scopeLine, flags, isOpt
declare ptr @LLVMDIBuilderCreateFunction(
    ptr, ptr, ptr, i64, ptr, i64, ptr, i32, ptr, i32, i32, i32, i32, i32)

declare ptr @LLVMDIBuilderCreateSubroutineType(ptr, ptr, ptr, i32, i32)

; 6 params: builder, name, nameLen, sizeInBits, encoding, flags
declare ptr @LLVMDIBuilderCreateBasicType(ptr, ptr, i64, i64, i32, i32)

declare ptr @LLVMDIBuilderCreatePointerType(ptr, ptr, i64, i32, i32, ptr, i64)

; 10 params: builder, scope, name, nameLen, file, line, type, preserve, flags, align
declare ptr @LLVMDIBuilderCreateAutoVariable(
    ptr, ptr, ptr, i64, ptr, i32, ptr, i32, i32, i32)

declare ptr @LLVMDIBuilderCreateExpression(ptr, ptr, i64)

; 6 params: builder, storage, varInfo, expr, debugLoc, block
declare ptr @LLVMDIBuilderInsertDeclareRecordAtEnd(ptr, ptr, ptr, ptr, ptr, ptr)

; LLVM 19+ new debug format check (returns true by default in LLVM 22+)
declare i1 @LLVMIsNewDbgInfoFormat(ptr)

; 5 params: ctx, line, col, scope, inlinedAt
declare ptr @LLVMDIBuilderCreateDebugLocation(ptr, i32, i32, ptr, ptr)

declare void @LLVMSetCurrentDebugLocation2(ptr, ptr)
declare void @LLVMSetSubprogram(ptr, ptr)

declare i64 @strlen(ptr)

; ============================================================
; Module-level state
; ============================================================

; Current DIFile — set once per compilation unit via vela_di_set_file.
; Used by shims that need file but can't fit it in 5 args.
@.current_di_file = global ptr null

; Current module — set via vela_di_set_module for format checks.
@.current_module = global ptr null

; Producer string constant
@.producer = private unnamed_addr constant [7 x i8] c"velac2\00"

; ============================================================
; Shim implementations
; ============================================================

; vela_di_create_builder(module) → DIBuilderRef
; 1 arg
define i64 @vela_di_create_builder(i64 %mod) {
entry:
    %m = inttoptr i64 %mod to ptr
    %r = call ptr @LLVMCreateDIBuilder(ptr %m)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_finalize(builder) → 0
; Must be called before module disposal to complete debug info
; 1 arg
define i64 @vela_di_finalize(i64 %builder) {
entry:
    %b = inttoptr i64 %builder to ptr
    call void @LLVMDIBuilderFinalize(ptr %b)
    ret i64 0
}

; vela_di_dispose(builder) → 0
; Frees the DIBuilder. Call after finalize.
; 1 arg
define i64 @vela_di_dispose(i64 %builder) {
entry:
    %b = inttoptr i64 %builder to ptr
    call void @LLVMDisposeDIBuilder(ptr %b)
    ret i64 0
}

; vela_di_create_file(builder, filename, directory) → DIFile
; filename and directory are null-terminated C strings; strlen computed internally
; 3 args
define i64 @vela_di_create_file(i64 %builder, i64 %name, i64 %dir) {
entry:
    %b = inttoptr i64 %builder to ptr
    %n = inttoptr i64 %name to ptr
    %d = inttoptr i64 %dir to ptr
    %nlen = call i64 @strlen(ptr %n)
    %dlen = call i64 @strlen(ptr %d)
    %r = call ptr @LLVMDIBuilderCreateFile(ptr %b, ptr %n, i64 %nlen, ptr %d, i64 %dlen)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_create_compile_unit(builder, file) → DICompileUnit
; Hardcodes: lang=C, producer="velac2", optimized=false, emission=Full
; 2 args
define i64 @vela_di_create_compile_unit(i64 %builder, i64 %file) {
entry:
    %b = inttoptr i64 %builder to ptr
    %f = inttoptr i64 %file to ptr
    %r = call ptr @LLVMDIBuilderCreateCompileUnit(
        ptr %b,
        i32 1,                    ; LLVMDWARFSourceLanguageC
        ptr %f,
        ptr @.producer, i64 6,    ; producer = "velac2"
        i32 0,                    ; isOptimized = false
        ptr null, i64 0,          ; flags = ""
        i32 0,                    ; runtimeVer = 0
        ptr null, i64 0,          ; splitName = ""
        i32 1,                    ; LLVMDWARFEmissionFull
        i32 0,                    ; DWOId = 0
        i32 1,                    ; splitDebugInlining = true
        i32 0,                    ; debugInfoForProfiling = false
        ptr null, i64 0,          ; sysRoot = ""
        ptr null, i64 0           ; SDK = ""
    )
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_create_function(builder, scope, name, file, line) → DISubprogram
; Creates function debug entry with void() subroutine type.
; name is a null-terminated C string; strlen computed internally.
; linkageName = name, isDefinition = true, flags = 0, isOptimized = false
; 5 args
define i64 @vela_di_create_function(i64 %builder, i64 %scope, i64 %name, i64 %file, i64 %line) {
entry:
    %b = inttoptr i64 %builder to ptr
    %sc = inttoptr i64 %scope to ptr
    %n = inttoptr i64 %name to ptr
    %f = inttoptr i64 %file to ptr
    %ln = trunc i64 %line to i32
    %nlen = call i64 @strlen(ptr %n)

    ; Create void() subroutine type (no params, no return type info)
    %fn_ty = call ptr @LLVMDIBuilderCreateSubroutineType(
        ptr %b, ptr %f, ptr null, i32 0, i32 0)

    %r = call ptr @LLVMDIBuilderCreateFunction(
        ptr %b,
        ptr %sc,                  ; scope (compile unit or namespace)
        ptr %n, i64 %nlen,        ; name
        ptr %n, i64 %nlen,        ; linkageName = name
        ptr %f,                   ; file
        i32 %ln,                  ; lineNo
        ptr %fn_ty,               ; subroutine type
        i32 0,                    ; isLocalToUnit = false
        i32 1,                    ; isDefinition = true
        i32 %ln,                  ; scopeLine = lineNo
        i32 0,                    ; flags = DIFlagZero
        i32 0                     ; isOptimized = false
    )
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_set_subprogram(func, sp) → 0
; Attaches a DISubprogram to an LLVM function value
; 2 args
define i64 @vela_di_set_subprogram(i64 %func, i64 %sp) {
entry:
    %f = inttoptr i64 %func to ptr
    %s = inttoptr i64 %sp to ptr
    call void @LLVMSetSubprogram(ptr %f, ptr %s)
    ret i64 0
}

; vela_di_create_basic_type(builder, name, size_bits, encoding) → DIBasicType
; name is null-terminated C string; strlen computed internally
; DWARF encodings: 2=boolean, 4=float, 5=signed, 7=unsigned
; 4 args
define i64 @vela_di_create_basic_type(i64 %builder, i64 %name, i64 %size, i64 %enc) {
entry:
    %b = inttoptr i64 %builder to ptr
    %n = inttoptr i64 %name to ptr
    %nlen = call i64 @strlen(ptr %n)
    %e = trunc i64 %enc to i32
    %r = call ptr @LLVMDIBuilderCreateBasicType(
        ptr %b, ptr %n, i64 %nlen, i64 %size, i32 %e, i32 0)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_create_pointer_type(builder, pointee, size_bits) → DIPointerType
; 3 args (align=0, addrSpace=0, name="")
define i64 @vela_di_create_pointer_type(i64 %builder, i64 %pointee, i64 %size) {
entry:
    %b = inttoptr i64 %builder to ptr
    %p = inttoptr i64 %pointee to ptr
    %r = call ptr @LLVMDIBuilderCreatePointerType(
        ptr %b, ptr %p, i64 %size, i32 0, i32 0, ptr null, i64 0)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_create_debug_location(ctx, line, col, scope) → DILocation
; ctx is LLVMContextRef (not DIBuilder). inlinedAt = null.
; 4 args
define i64 @vela_di_create_debug_location(i64 %ctx, i64 %line, i64 %col, i64 %scope) {
entry:
    %c = inttoptr i64 %ctx to ptr
    %ln = trunc i64 %line to i32
    %cl = trunc i64 %col to i32
    %sc = inttoptr i64 %scope to ptr
    %r = call ptr @LLVMDIBuilderCreateDebugLocation(
        ptr %c, i32 %ln, i32 %cl, ptr %sc, ptr null)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_set_location(irbuilder, loc) → 0
; Sets the current debug location on an IRBuilder
; 2 args
define i64 @vela_di_set_location(i64 %irbuilder, i64 %loc) {
entry:
    %b = inttoptr i64 %irbuilder to ptr
    %l = inttoptr i64 %loc to ptr
    call void @LLVMSetCurrentDebugLocation2(ptr %b, ptr %l)
    ret i64 0
}

; vela_di_clear_location(irbuilder) → 0
; Clears the current debug location (sets to null)
; 1 arg
define i64 @vela_di_clear_location(i64 %irbuilder) {
entry:
    %b = inttoptr i64 %irbuilder to ptr
    call void @LLVMSetCurrentDebugLocation2(ptr %b, ptr null)
    ret i64 0
}

; vela_di_set_file(file) → 0
; Stores the current DIFile in module-level state.
; Must be called before vela_di_create_auto_variable.
; 1 arg
define i64 @vela_di_set_file(i64 %file) {
entry:
    %f = inttoptr i64 %file to ptr
    store ptr %f, ptr @.current_di_file
    ret i64 0
}

; vela_di_set_module(module) → 0
; Stores the current LLVMModuleRef for debug format checks.
; Must be called before vela_di_insert_declare.
; 1 arg
define i64 @vela_di_set_module(i64 %mod) {
entry:
    %m = inttoptr i64 %mod to ptr
    store ptr %m, ptr @.current_module
    ret i64 0
}

; vela_di_create_auto_variable(builder, scope, name, type, line) → DILocalVariable
; name is null-terminated C string; strlen computed internally.
; Uses @.current_di_file (set via vela_di_set_file). alwaysPreserve=true, flags=0, align=0
; Returns 0 if @.current_di_file was not set (null guard).
; 5 args
define i64 @vela_di_create_auto_variable(i64 %builder, i64 %scope, i64 %name, i64 %type, i64 %line) {
entry:
    %f = load ptr, ptr @.current_di_file
    %f_null = icmp eq ptr %f, null
    br i1 %f_null, label %no_file, label %has_file

no_file:
    ret i64 0

has_file:
    %b = inttoptr i64 %builder to ptr
    %sc = inttoptr i64 %scope to ptr
    %n = inttoptr i64 %name to ptr
    %t = inttoptr i64 %type to ptr
    %ln = trunc i64 %line to i32
    %nlen = call i64 @strlen(ptr %n)
    %r = call ptr @LLVMDIBuilderCreateAutoVariable(
        ptr %b, ptr %sc, ptr %n, i64 %nlen, ptr %f, i32 %ln,
        ptr %t, i32 1, i32 0, i32 0)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_empty_expression(builder) → DIExpression
; Creates an empty expression (no DWARF operators). Used for simple variable locations.
; 1 arg
define i64 @vela_di_empty_expression(i64 %builder) {
entry:
    %b = inttoptr i64 %builder to ptr
    %r = call ptr @LLVMDIBuilderCreateExpression(ptr %b, ptr null, i64 0)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

; vela_di_insert_declare(builder, alloca, var_info, loc, bb) → DbgRecord
; Inserts a debug variable declaration at the end of a basic block.
; Creates an empty expression internally.
; Uses LLVMDIBuilderInsertDeclareRecordAtEnd (LLVM 19+ new debug format).
; Returns 0 if module is not in new debug format (checked via @.current_module).
; Requires vela_di_set_module to be called first.
; 5 args
define i64 @vela_di_insert_declare(i64 %builder, i64 %alloca, i64 %var_info, i64 %loc, i64 %bb) {
entry:
    ; Check new debug format via stored module
    %mod = load ptr, ptr @.current_module
    %mod_null = icmp eq ptr %mod, null
    br i1 %mod_null, label %skip, label %check_fmt

check_fmt:
    %is_new = call i1 @LLVMIsNewDbgInfoFormat(ptr %mod)
    br i1 %is_new, label %do_insert, label %skip

skip:
    ret i64 0

do_insert:
    %b = inttoptr i64 %builder to ptr
    %a = inttoptr i64 %alloca to ptr
    %v = inttoptr i64 %var_info to ptr
    %l = inttoptr i64 %loc to ptr
    %bl = inttoptr i64 %bb to ptr
    %expr = call ptr @LLVMDIBuilderCreateExpression(ptr %b, ptr null, i64 0)
    %r = call ptr @LLVMDIBuilderInsertDeclareRecordAtEnd(
        ptr %b, ptr %a, ptr %v, ptr %expr, ptr %l, ptr %bl)
    %rv = ptrtoint ptr %r to i64
    ret i64 %rv
}

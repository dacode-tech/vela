; debug_stubs.ll — No-op stubs for LLVM-C functions in test binaries
;
; Runtime .ll files (debug_shims, llvm_shims, target_helper) declare external
; LLVM-C functions. The real compiler links libLLVM, but test binaries do not.
; On macOS, -Wl,-undefined,dynamic_lookup handles this. On Linux, unresolved
; symbols cause PLT relocation failures at load time.
;
; These stubs provide linkable definitions that return null/0. They are never
; called at runtime — test programs don't invoke LLVM-C functions.
; Included ONLY in test runtime targets, not in the compiler binary.

; ============================================================
; Stubs for debug_shims.ll (LLVM DIBuilder API)
; ============================================================

define ptr @LLVMCreateDIBuilder(ptr %m) {
    ret ptr null
}

define void @LLVMDisposeDIBuilder(ptr %b) {
    ret void
}

define void @LLVMDIBuilderFinalize(ptr %b) {
    ret void
}

define ptr @LLVMDIBuilderCreateFile(ptr %b, ptr %n, i64 %nl, ptr %d, i64 %dl) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateCompileUnit(
    ptr %b, i32 %lang, ptr %f, ptr %prod, i64 %pl, i32 %opt,
    ptr %flags, i64 %fl, i32 %rv, ptr %split, i64 %sl,
    i32 %kind, i32 %dwo, i32 %si, i32 %dp,
    ptr %sr, i64 %srl, ptr %sdk, i64 %sdkl) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateFunction(
    ptr %b, ptr %sc, ptr %n, i64 %nl, ptr %ln, i64 %lnl,
    ptr %f, i32 %line, ptr %ty, i32 %local, i32 %def,
    i32 %scopeline, i32 %flags, i32 %opt) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateSubroutineType(ptr %b, ptr %f, ptr %pt, i32 %n, i32 %flags) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateBasicType(ptr %b, ptr %n, i64 %nl, i64 %sz, i32 %enc, i32 %flags) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreatePointerType(ptr %b, ptr %pt, i64 %sz, i32 %al, i32 %as, ptr %n, i64 %nl) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateAutoVariable(
    ptr %b, ptr %sc, ptr %n, i64 %nl, ptr %f, i32 %line,
    ptr %ty, i32 %pres, i32 %flags, i32 %align) {
    ret ptr null
}

define ptr @LLVMDIBuilderCreateExpression(ptr %b, ptr %ops, i64 %n) {
    ret ptr null
}

define ptr @LLVMDIBuilderInsertDeclareRecordAtEnd(ptr %b, ptr %a, ptr %v, ptr %e, ptr %l, ptr %bl) {
    ret ptr null
}

define i1 @LLVMIsNewDbgInfoFormat(ptr %m) {
    ret i1 false
}

define ptr @LLVMDIBuilderCreateDebugLocation(ptr %c, i32 %line, i32 %col, ptr %sc, ptr %ia) {
    ret ptr null
}

define void @LLVMSetCurrentDebugLocation2(ptr %b, ptr %l) {
    ret void
}

define void @LLVMSetSubprogram(ptr %f, ptr %sp) {
    ret void
}

; ============================================================
; Stubs for llvm_shims.ll (LLVM Core API)
; ============================================================

define ptr @LLVMFunctionType(ptr %ret, ptr %params, i32 %count, i32 %vararg) {
    ret ptr null
}

define ptr @LLVMBuildCall2(ptr %builder, ptr %fn_ty, ptr %callee, ptr %args, i32 %count, ptr %name) {
    ret ptr null
}

define ptr @LLVMAddIncoming(ptr %phi, ptr %vals, ptr %blocks, i32 %count) {
    ret ptr null
}

define ptr @LLVMInt64TypeInContext(ptr %ctx) {
    ret ptr null
}

define ptr @LLVMStructTypeInContext(ptr %ctx, ptr %elems, i32 %count, i32 %packed) {
    ret ptr null
}

define ptr @LLVMBuildStructGEP2(ptr %builder, ptr %ty, ptr %ptr, i32 %idx, ptr %name) {
    ret ptr null
}

define ptr @LLVMBuildInBoundsGEP2(ptr %builder, ptr %ty, ptr %ptr, ptr %indices, i32 %num, ptr %name) {
    ret ptr null
}

define ptr @LLVMStructCreateNamed(ptr %ctx, ptr %name) {
    ret ptr null
}

define void @LLVMStructSetBody(ptr %ty, ptr %elems, i32 %count, i32 %packed) {
    ret void
}

define void @LLVMGetParamTypes(ptr %fn, ptr %dest) {
    ret void
}

define i32 @LLVMCountParamTypes(ptr %fn) {
    ret i32 0
}

; Stubs for vela_make_lps_global (length-prefixed string creation)
define ptr @LLVMConstStringInContext(ptr %c, ptr %s, i32 %len, i32 %nt) {
    ret ptr null
}

define ptr @LLVMConstInt(ptr %ty, i64 %val, i32 %se) {
    ret ptr null
}

define ptr @LLVMConstStructInContext(ptr %c, ptr %v, i32 %n, i32 %p) {
    ret ptr null
}

define ptr @LLVMAddGlobal(ptr %m, ptr %ty, ptr %name) {
    ret ptr null
}

define void @LLVMSetInitializer(ptr %g, ptr %v) {
    ret void
}

define void @LLVMSetGlobalConstant(ptr %g, i32 %c) {
    ret void
}

define void @LLVMSetLinkage(ptr %g, i32 %l) {
    ret void
}

define ptr @LLVMArrayType2(ptr %ty, i64 %n) {
    ret ptr null
}

define ptr @LLVMBuildPtrToInt(ptr %b, ptr %v, ptr %ty, ptr %name) {
    ret ptr null
}

define ptr @LLVMInt8TypeInContext(ptr %c) {
    ret ptr null
}

; ============================================================
; Stubs for target_helper.ll (LLVM Target API)
; ============================================================

define i32 @LLVMGetTargetFromTriple(ptr %triple, ptr %target, ptr %err) {
    ret i32 1
}

define void @LLVMDisposeMessage(ptr %msg) {
    ret void
}

; ============================================================
; Stubs for tbaa_shims.ll (LLVM Metadata API)
; ============================================================

define ptr @LLVMMDStringInContext(ptr %ctx, ptr %str, i32 %len) {
    ret ptr null
}

define ptr @LLVMMDNodeInContext(ptr %ctx, ptr %vals, i32 %count) {
    ret ptr null
}

define i32 @LLVMGetMDKindIDInContext(ptr %ctx, ptr %name, i32 %len) {
    ret i32 0
}

define void @LLVMSetMetadata(ptr %val, i32 %kind, ptr %node) {
    ret void
}

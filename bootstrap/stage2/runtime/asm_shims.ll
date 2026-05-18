; asm_shims.ll — LLVM C API helpers for inline assembly and function attributes
;
; DEC-045: Inline asm support.
; velac1 passes all values as i64; these shims bridge to typed LLVM C API calls.

; -- External LLVM C API --
declare ptr @LLVMGetInlineAsm(ptr %fty, ptr %asm_str, i64 %asm_len, ptr %constraints, i64 %constraints_len, i1 %has_side_effects, i1 %is_align_stack, i32 %dialect, i1 %can_throw)
declare ptr @LLVMBuildCall2(ptr %builder, ptr %fn_ty, ptr %callee, ptr %args, i32 %count, ptr %name)
declare ptr @LLVMFunctionType(ptr %ret, ptr %params, i32 %count, i32 %vararg)
declare ptr @LLVMVoidTypeInContext(ptr %ctx)
declare ptr @LLVMInt64TypeInContext(ptr %ctx)
declare void @LLVMSetSection(ptr %val, ptr %section)
declare i32 @LLVMGetEnumAttributeKindForName(ptr %name, i64 %len)
declare ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %kind_id, i64 %val)
declare ptr @LLVMCreateStringAttribute(ptr %ctx, ptr %key, i32 %key_len, ptr %val, i32 %val_len)
declare void @LLVMAddAttributeAtIndex(ptr %fn_val, i32 %idx, ptr %attr)
declare i64 @llvm.umin.i64(i64, i64)

; String length helper — reads vela string length from ptr-8 prefix.
define internal i64 @_vela_str_len(ptr %s) {
entry:
  %is_null = icmp eq ptr %s, null
  br i1 %is_null, label %ret_zero, label %read_len
read_len:
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %len = load i64, ptr %len_ptr
  ret i64 %len
ret_zero:
  ret i64 0
}

; vela_build_inline_asm — Build an LLVM inline asm call (void, no operands).
; Args: builder, llvm_ctx, asm_str, constraints, has_side_effects
; Returns: 0 (void asm)
define i64 @vela_build_inline_asm_void(i64 %builder, i64 %llvm_ctx, i64 %asm_str, i64 %constraints, i64 %side_effects) {
entry:
  %b = inttoptr i64 %builder to ptr
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %as_ptr = inttoptr i64 %asm_str to ptr
  %cs_ptr = inttoptr i64 %constraints to ptr

  ; Get string lengths
  %asm_len = call i64 @_vela_str_len(ptr %as_ptr)
  %cs_len = call i64 @_vela_str_len(ptr %cs_ptr)

  ; Get void type for the asm function type
  %void_ty = call ptr @LLVMVoidTypeInContext(ptr %ctx)
  %fn_ty = call ptr @LLVMFunctionType(ptr %void_ty, ptr null, i32 0, i32 0)

  ; Build side_effects flag
  %se = trunc i64 %side_effects to i1

  ; Create inline asm value
  %asm_val = call ptr @LLVMGetInlineAsm(ptr %fn_ty, ptr %as_ptr, i64 %asm_len, ptr %cs_ptr, i64 %cs_len, i1 %se, i1 false, i32 0, i1 false)

  ; Build the call (no args, void return, empty name — must be valid C string not null)
  call ptr @LLVMBuildCall2(ptr %b, ptr %fn_ty, ptr %asm_val, ptr null, i32 0, ptr @.str.empty)

  ret i64 0
}

; vela_build_inline_asm_i64 — Build inline asm that returns i64 and takes i64 args.
; Args: builder, llvm_ctx, asm_str, constraints, side_effects, n_outputs, args_list
; args_list: Vela List<u64> of input LLVMValueRef values (or 0 for no inputs).
; Returns: i64 result of asm call (or 0 for void asm).
define i64 @vela_build_inline_asm_i64(i64 %builder, i64 %llvm_ctx, i64 %asm_str, i64 %constraints, i64 %side_effects, i64 %n_outputs, i64 %args_list) {
entry:
  %b = inttoptr i64 %builder to ptr
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %as_ptr = inttoptr i64 %asm_str to ptr
  %cs_ptr = inttoptr i64 %constraints to ptr

  %asm_len = call i64 @_vela_str_len(ptr %as_ptr)
  %cs_len = call i64 @_vela_str_len(ptr %cs_ptr)

  ; Get i64 type for params and return
  %i64_ty = call ptr @LLVMInt64TypeInContext(ptr %ctx)

  ; Read input args from Vela List<u64>
  %has_args = icmp ne i64 %args_list, 0
  br i1 %has_args, label %read_args, label %no_input_args

read_args:
  %list_ptr = inttoptr i64 %args_list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr_r = load ptr, ptr %data_ptr_ptr
  %len_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 1
  %n_in_raw = load i64, ptr %len_ptr
  br label %build_type

no_input_args:
  br label %build_type

build_type:
  %n_inputs = phi i64 [ %n_in_raw, %read_args ], [ 0, %no_input_args ]
  %args_data = phi ptr [ %data_ptr_r, %read_args ], [ null, %no_input_args ]
  ; Clamp inputs to 8 max (params buffer size)
  %clamped = call i64 @llvm.umin.i64(i64 %n_inputs, i64 8)
  %n_in_i32 = trunc i64 %clamped to i32

  ; Build params array — all i64 type, up to 8 slots
  %params = alloca ptr, i32 8
  store ptr %i64_ty, ptr %params
  %p1 = getelementptr ptr, ptr %params, i32 1
  store ptr %i64_ty, ptr %p1
  %p2 = getelementptr ptr, ptr %params, i32 2
  store ptr %i64_ty, ptr %p2
  %p3 = getelementptr ptr, ptr %params, i32 3
  store ptr %i64_ty, ptr %p3
  %p4 = getelementptr ptr, ptr %params, i32 4
  store ptr %i64_ty, ptr %p4
  %p5 = getelementptr ptr, ptr %params, i32 5
  store ptr %i64_ty, ptr %p5
  %p6 = getelementptr ptr, ptr %params, i32 6
  store ptr %i64_ty, ptr %p6
  %p7 = getelementptr ptr, ptr %params, i32 7
  store ptr %i64_ty, ptr %p7

  ; Build return type: i64 for 1 output, void for 0 outputs
  %has_output = icmp sgt i64 %n_outputs, 0
  br i1 %has_output, label %ret_i64, label %ret_void

ret_i64:
  %fn_ty_out = call ptr @LLVMFunctionType(ptr %i64_ty, ptr %params, i32 %n_in_i32, i32 0)
  br label %build_asm

ret_void:
  %void_ty = call ptr @LLVMVoidTypeInContext(ptr %ctx)
  %fn_ty_void = call ptr @LLVMFunctionType(ptr %void_ty, ptr %params, i32 %n_in_i32, i32 0)
  br label %build_asm

build_asm:
  %fn_ty = phi ptr [ %fn_ty_out, %ret_i64 ], [ %fn_ty_void, %ret_void ]

  %se = trunc i64 %side_effects to i1
  %asm_val = call ptr @LLVMGetInlineAsm(ptr %fn_ty, ptr %as_ptr, i64 %asm_len, ptr %cs_ptr, i64 %cs_len, i1 %se, i1 false, i32 0, i1 false)

  ; Build call — args_data points to i64[] (== ptr[] on 64-bit)
  %result = call ptr @LLVMBuildCall2(ptr %b, ptr %fn_ty, ptr %asm_val, ptr %args_data, i32 %n_in_i32, ptr @.str.empty)

  br i1 %has_output, label %has_result, label %no_result

has_result:
  %rv = ptrtoint ptr %result to i64
  ret i64 %rv

no_result:
  ret i64 0
}

; vela_asm_wrap_brace — Build "prefix{name}" string for LLVM constraint syntax.
; Solves the brace escaping problem: Vela string literals cannot contain literal { or }
; because { triggers interpolation. These helpers construct brace-containing strings
; in .ll where braces are just bytes.
; Args: prefix (vela string, e.g. "~", "=", "+", ""), name (vela string, e.g. "memory", "eax")
; Returns: vela string e.g. "~{memory}", "={eax}", "+{x0}"
define i64 @vela_asm_wrap_brace(i64 %prefix, i64 %name) {
entry:
  %lb_body = getelementptr i8, ptr @.vela_lbrace_storage, i64 8
  %lb_i64 = ptrtoint ptr %lb_body to i64
  %rb_body = getelementptr i8, ptr @.vela_rbrace_storage, i64 8
  %rb_i64 = ptrtoint ptr %rb_body to i64
  %r1 = call i64 @__vela_string_concat(i64 %prefix, i64 %lb_i64)
  %r2 = call i64 @__vela_string_concat(i64 %r1, i64 %name)
  %r3 = call i64 @__vela_string_concat(i64 %r2, i64 %rb_i64)
  ret i64 %r3
}

; vela_asm_comma_join — Join two constraint strings with "," separator.
; Args: a, b (vela strings). Returns concatenation "a,b".
define i64 @vela_asm_comma_join(i64 %a, i64 %b) {
entry:
  %cm_body = getelementptr i8, ptr @.vela_comma_storage, i64 8
  %cm_i64 = ptrtoint ptr %cm_body to i64
  %r1 = call i64 @__vela_string_concat(i64 %a, i64 %cm_i64)
  %r2 = call i64 @__vela_string_concat(i64 %r1, i64 %b)
  ret i64 %r2
}

; Brace and comma as vela length-prefixed strings
@.vela_lbrace_storage = private unnamed_addr constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vela_rbrace_storage = private unnamed_addr constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vela_comma_storage = private unnamed_addr constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>

; vela_fn_add_naked — Add "naked" + "nounwind" + "noinline" attributes to a function.
; Args: llvm_ctx (LLVMContextRef as i64), fn_val (LLVMValueRef as i64)
define void @vela_fn_add_naked(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  ; "naked" attribute
  %naked_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.naked, i64 5)
  %naked_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %naked_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %naked_attr)

  ; "nounwind" attribute
  %nuw_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.nounwind, i64 8)
  %nuw_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nuw_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nuw_attr)

  ; "noinline" attribute
  %nil_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noinline, i64 8)
  %nil_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nil_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nil_attr)

  ret void
}

; vela_fn_add_stackless — DEC-045: @stackless function attributes.
; No "naked" (LLVM forbids param use in naked). Instead: noinline + nounwind +
; "frame-pointer"="none" (suppresses frame pointer setup).
; Combined with register-only codegen (no alloca), LLVM produces frameless code.
@.str.fp_key = private unnamed_addr constant [14 x i8] c"frame-pointer\00"
@.str.fp_none = private unnamed_addr constant [5 x i8] c"none\00"

define void @vela_fn_add_stackless(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  ; "nounwind" attribute
  %nuw_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.nounwind, i64 8)
  %nuw_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nuw_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nuw_attr)

  ; "noinline" attribute
  %nil_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noinline, i64 8)
  %nil_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nil_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nil_attr)

  ; "frame-pointer"="none" string attribute (suppresses prologue frame setup)
  %fp_attr = call ptr @LLVMCreateStringAttribute(ptr %ctx, ptr @.str.fp_key, i32 13, ptr @.str.fp_none, i32 4)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %fp_attr)

  ret void
}

; vela_fn_add_entry_attrs — Add "noreturn" + "nounwind" + "noinline" for @entry functions.
; @entry functions have normal prologue/epilogue (not naked) but don't return.
define void @vela_fn_add_entry_attrs(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  %noret_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noreturn, i64 8)
  %noret_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %noret_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %noret_attr)

  %nuw_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.nounwind, i64 8)
  %nuw_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nuw_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nuw_attr)

  %nil_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noinline, i64 8)
  %nil_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nil_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nil_attr)

  ret void
}

; vela_fn_add_isr_attrs — Add "nounwind" + "noinline" for @interrupt handlers.
; ISRs have normal save/restore prologue but must not unwind or be inlined.
define void @vela_fn_add_isr_attrs(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  %nuw_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.nounwind, i64 8)
  %nuw_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nuw_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nuw_attr)

  %nil_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noinline, i64 8)
  %nil_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nil_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nil_attr)

  ret void
}

; vela_fn_add_inline_hint — Add "inlinehint" attribute for @inline functions.
; Tells LLVM's inliner to prefer inlining this function when possible.
define void @vela_fn_add_inline_hint(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  %hint_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.inlinehint, i64 10)
  %hint_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %hint_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %hint_attr)

  ret void
}

; vela_fn_add_alwaysinline — Add "alwaysinline" attribute for @always_inline functions.
; Forces LLVM to inline this function at every call site.
define void @vela_fn_add_alwaysinline(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  %ai_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.alwaysinline, i64 12)
  %ai_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %ai_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %ai_attr)

  ret void
}

; vela_fn_add_noinline — Add "noinline" attribute for @noinline functions.
; Prevents LLVM from inlining this function regardless of optimization level.
define void @vela_fn_add_noinline(i64 %llvm_ctx, i64 %fn_val) {
entry:
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %fn = inttoptr i64 %fn_val to ptr

  %nil_kind = call i32 @LLVMGetEnumAttributeKindForName(ptr @.str.noinline, i64 8)
  %nil_attr = call ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %nil_kind, i64 0)
  call void @LLVMAddAttributeAtIndex(ptr %fn, i32 -1, ptr %nil_attr)

  ret void
}

; vela_fn_set_section — Set the section attribute on a function.
; Args: fn_val (LLVMValueRef as i64), section_name (vela string as i64)
define void @vela_fn_set_section(i64 %fn_val, i64 %section_name) {
entry:
  %fn = inttoptr i64 %fn_val to ptr
  %sec = inttoptr i64 %section_name to ptr
  call void @LLVMSetSection(ptr %fn, ptr %sec)
  ret void
}

; vela_asm_join — Join two asm instruction strings with a newline separator.
; Uses __vela_string_concat to produce proper vela length-prefixed strings.
declare i64 @__vela_string_concat(i64 %a, i64 %b)

; __vela_substr_after — Extract substring after byte offset from a vela string.
; Creates a new vela length-prefixed string from s[offset..].
; Uses malloc for the new string allocation (same as __vela_string_concat).
declare ptr @malloc(i64)
define i64 @__vela_substr_after(i64 %s_i64, i64 %offset) {
entry:
  %s = inttoptr i64 %s_i64 to ptr
  %is_null = icmp eq ptr %s, null
  br i1 %is_null, label %ret_empty, label %compute

compute:
  ; Read original length
  %len_ptr = getelementptr i8, ptr %s, i64 -8
  %orig_len = load i64, ptr %len_ptr
  ; New length = orig_len - offset
  %new_len = sub i64 %orig_len, %offset
  %valid = icmp sgt i64 %new_len, 0
  br i1 %valid, label %do_alloc, label %ret_empty

do_alloc:
  ; Allocate: 8 (length prefix) + new_len + 1 (null terminator)
  %alloc_size = add i64 %new_len, 9
  %raw = call ptr @malloc(i64 %alloc_size)
  ; Write length prefix
  store i64 %new_len, ptr %raw
  ; Copy bytes from s[offset..]
  %body = getelementptr i8, ptr %raw, i64 8
  %src = getelementptr i8, ptr %s, i64 %offset
  call void @llvm.memcpy.p0.p0.i64(ptr %body, ptr %src, i64 %new_len, i1 false)
  ; Null terminate
  %term = getelementptr i8, ptr %body, i64 %new_len
  store i8 0, ptr %term
  %result = ptrtoint ptr %body to i64
  ret i64 %result

ret_empty:
  ; Return empty string constant
  %empty_body = getelementptr i8, ptr @.vela_empty_storage, i64 8
  %empty_i64 = ptrtoint ptr %empty_body to i64
  ret i64 %empty_i64
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
@.vela_empty_storage = private unnamed_addr constant <{ i64, [1 x i8] }> <{ i64 0, [1 x i8] c"\00" }>

define i64 @vela_asm_join(i64 %a, i64 %b) {
entry:
  %nl_body = getelementptr i8, ptr @.vela_nl_storage, i64 8
  %nl_i64 = ptrtoint ptr %nl_body to i64
  %with_nl = call i64 @__vela_string_concat(i64 %a, i64 %nl_i64)
  %result = call i64 @__vela_string_concat(i64 %with_nl, i64 %b)
  ret i64 %result
}

; Newline as vela length-prefixed string: [i64 length=1]["\n\0"]
@.vela_nl_storage = private unnamed_addr constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

; String constants for attribute names
@.str.naked = private unnamed_addr constant [6 x i8] c"naked\00"
@.str.noreturn = private unnamed_addr constant [9 x i8] c"noreturn\00"
@.str.nounwind = private unnamed_addr constant [9 x i8] c"nounwind\00"
@.str.noinline = private unnamed_addr constant [9 x i8] c"noinline\00"
@.str.inlinehint = private unnamed_addr constant [11 x i8] c"inlinehint\00"
@.str.alwaysinline = private unnamed_addr constant [13 x i8] c"alwaysinline\00"
@.str.empty = private unnamed_addr constant [1 x i8] c"\00"

; ============================================================
; DEC-045: Module-level state for @stackless register-only codegen.
; Avoids adding a struct field to CodegenCtx (which crashes velac2_seed on Linux ARM64).
; ============================================================

@__stackless_pre_stack = internal global i64 0

define i64 @stackless_pre_stack_get() {
  %v = load i64, ptr @__stackless_pre_stack
  ret i64 %v
}

define void @stackless_pre_stack_set(i64 %val) {
  store i64 %val, ptr @__stackless_pre_stack
  ret void
}

; DEC-045 Wave D: check if an LLVM value is addressable storage
; Returns non-zero if it's an alloca or global variable, zero if SSA-direct.
declare ptr @LLVMIsAAllocaInst(ptr)
declare ptr @LLVMIsAGlobalVariable(ptr)

define i64 @vela_is_addressable(i64 %val) {
  %p = inttoptr i64 %val to ptr
  %a = call ptr @LLVMIsAAllocaInst(ptr %p)
  %ai = ptrtoint ptr %a to i64
  %g = call ptr @LLVMIsAGlobalVariable(ptr %p)
  %gi = ptrtoint ptr %g to i64
  %r = or i64 %ai, %gi
  ret i64 %r
}

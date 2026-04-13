; asm_shims.ll — LLVM C API helpers for inline assembly and function attributes
;
; DEC-045: Inline asm support.
; velac1 passes all values as i64; these shims bridge to typed LLVM C API calls.

; -- External LLVM C API --
declare ptr @LLVMGetInlineAsm(ptr %fty, ptr %asm_str, i64 %asm_len, ptr %constraints, i64 %constraints_len, i1 %has_side_effects, i1 %is_align_stack, i32 %dialect, i1 %can_throw)
declare ptr @LLVMBuildCall2(ptr %builder, ptr %fn_ty, ptr %callee, ptr %args, i32 %count, ptr %name)
declare ptr @LLVMFunctionType(ptr %ret, ptr %params, i32 %count, i32 %vararg)
declare ptr @LLVMVoidTypeInContext(ptr %ctx)
declare void @LLVMSetSection(ptr %val, ptr %section)
declare i32 @LLVMGetEnumAttributeKindForName(ptr %name, i64 %len)
declare ptr @LLVMCreateEnumAttribute(ptr %ctx, i32 %kind_id, i64 %val)
declare void @LLVMAddAttributeAtIndex(ptr %fn_val, i32 %idx, ptr %attr)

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
; Args: builder, llvm_ctx, asm_str, constraints, side_effects, args_list, arg_count
; Returns: i64 result of asm call
define i64 @vela_build_inline_asm_i64(i64 %builder, i64 %llvm_ctx, i64 %asm_str, i64 %constraints, i64 %side_effects, i64 %args_list, i64 %arg_count) {
entry:
  %b = inttoptr i64 %builder to ptr
  %ctx = inttoptr i64 %llvm_ctx to ptr
  %as_ptr = inttoptr i64 %asm_str to ptr
  %cs_ptr = inttoptr i64 %constraints to ptr

  %asm_len = call i64 @_vela_str_len(ptr %as_ptr)
  %cs_len = call i64 @_vela_str_len(ptr %cs_ptr)

  ; For now, just build void asm (output binding handled later)
  %void_ty = call ptr @LLVMVoidTypeInContext(ptr %ctx)
  %fn_ty = call ptr @LLVMFunctionType(ptr %void_ty, ptr null, i32 0, i32 0)

  %se = trunc i64 %side_effects to i1
  %asm_val = call ptr @LLVMGetInlineAsm(ptr %fn_ty, ptr %as_ptr, i64 %asm_len, ptr %cs_ptr, i64 %cs_len, i1 %se, i1 false, i32 0, i1 false)

  call ptr @LLVMBuildCall2(ptr %b, ptr %fn_ty, ptr %asm_val, ptr null, i32 0, ptr @.str.empty)

  ret i64 0
}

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
@.str.nounwind = private unnamed_addr constant [9 x i8] c"nounwind\00"
@.str.noinline = private unnamed_addr constant [9 x i8] c"noinline\00"
@.str.empty = private unnamed_addr constant [1 x i8] c"\00"

; ModuleID = 'bootstrap/stage2/src/codegen/decl.vl'
source_filename = "bootstrap/stage2/src/codegen/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"std\00" }>
@.vstr.2 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela: warning: unknown stdlib module '\00" }>
@.vstr.3 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' in use statement\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.7 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.17 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.18 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.int\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ptr\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.40 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.63 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.64 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.66 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"always_inline\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"noinline\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"platform:\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arch\00" }>
@.vstr.74 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.76 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.77 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"amd64\00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.81 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"amd64\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @clear_defers(i64)

declare i64 @eprint(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @mmio_register_bitfield(i64)

declare i64 @mmio_register_register(i64)

declare i64 @mmio_register_periph(i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMSetValueName2(i64, i64, i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMGetNamedGlobal(i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildMalloc(i64, i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @extract_list_elem_type_annotation(i64)

declare i64 @extract_list_elem_type_from_te(i64)

declare i64 @set_sym_list_elem_type(i64, i64, i64)

declare i64 @set_fn_ret_list_elem_type(i64, i64, i64)

declare i64 @extract_map_val_type_from_te(i64)

declare i64 @set_sym_map_val_type(i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @vela_fn_add_naked(i64, i64)

declare i64 @vela_fn_add_stackless(i64, i64)

declare i64 @vela_fn_add_entry_attrs(i64, i64)

declare i64 @vela_fn_add_isr_attrs(i64, i64)

declare i64 @vela_fn_add_inline_hint(i64, i64)

declare i64 @vela_fn_add_alwaysinline(i64, i64)

declare i64 @vela_fn_add_noinline(i64, i64)

declare i64 @vela_fn_set_section(i64, i64)

declare i64 @__vela_substr_after(i64, i64)

declare i64 @stackless_pre_stack_get()

declare i64 @stackless_pre_stack_set(i64)

declare i64 @codegen_target_is_bare_metal(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @typed_param_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_ret(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @is_ptr_type(i64)

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @vela_di_create_function(i64, i64, i64, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare i64 @codegen_test_decl(i64, i64, i64)

declare i64 @codegen_foreign_block(i64, i64)

declare i64 @emit_isolated_module_registration(i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @define_sym(i64, i64, i64, i64)

declare i64 @define_sym_typed(i64, i64, i64, i64, i64)

define i64 @codegen_decl(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %decl = alloca i64, align 8
  store i64 %1, ptr %decl, align 8
  %decl1 = load i64, ptr %decl, align 8, !tbaa !8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %decl1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm89, %match.next87, %match.arm85, %match.arm79, %match.arm73, %match.arm68, %match.arm63, %match.arm58, %match.arm54, %merge47, %match.arm30, %match.arm24, %match.arm18, %match.arm12, %match.arm6, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 %match.val, !dbg !12

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %decl1, 8
  %ctx2 = load i64, ptr %ctx, align 8, !tbaa !8
  %s.ptr = inttoptr i64 %ctx2 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 70
  %test_mode = load i64, ptr %field, align 8
  %and.l = trunc i64 %test_mode to i1
  br i1 %and.l, label %and.rhs, label %and.merge

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !13

and.rhs:                                          ; preds = %match.arm
  %s.ptr3 = inttoptr i64 %payload to ptr
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2
  %name = load i64, ptr %field4, align 8
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %and.r = trunc i64 %streq to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %streq, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  ret i64 0, !dbg !13

else:                                             ; preds = %and.merge
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call = call i64 @codegen_fn_decl(i64 %ctx5, i64 %payload), !dbg !13
  store i64 %call, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.arm6:                                       ; preds = %match.next
  %payload9 = ashr i64 %decl1, 8, !dbg !13
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call11 = call i64 @codegen_struct_decl(i64 %ctx10, i64 %payload9), !dbg !13
  store i64 %call11, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.next8:                                      ; preds = %match.next
  %match.cmp13 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !13

match.arm12:                                      ; preds = %match.next8
  %payload15 = ashr i64 %decl1, 8, !dbg !13
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call17 = call i64 @codegen_enum_decl(i64 %ctx16, i64 %payload15), !dbg !13
  store i64 %call17, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.next14:                                     ; preds = %match.next8
  %match.cmp19 = icmp eq i64 %tag, 6, !dbg !13
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !13

match.arm18:                                      ; preds = %match.next14
  %payload21 = ashr i64 %decl1, 8, !dbg !13
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call23 = call i64 @codegen_impl_decl(i64 %ctx22, i64 %payload21), !dbg !13
  store i64 %call23, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.next20:                                     ; preds = %match.next14
  %match.cmp25 = icmp eq i64 %tag, 7, !dbg !13
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !13

match.arm24:                                      ; preds = %match.next20
  %payload27 = ashr i64 %decl1, 8, !dbg !13
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call29 = call i64 @codegen_trait_decl(i64 %ctx28, i64 %payload27), !dbg !13
  store i64 %call29, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.next26:                                     ; preds = %match.next20
  %match.cmp31 = icmp eq i64 %tag, 8, !dbg !13
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !13

match.arm30:                                      ; preds = %match.next26
  %payload33 = ashr i64 %decl1, 8, !dbg !13
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %call35 = call i64 @codegen_use_decl(i64 %ctx34, i64 %payload33), !dbg !13
  store i64 %call35, ptr %match.res, align 8, !dbg !13
  br label %match.end, !dbg !13

match.next32:                                     ; preds = %match.next26
  %match.cmp37 = icmp eq i64 %tag, 9, !dbg !13
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !13

match.arm36:                                      ; preds = %match.next32
  %payload39 = ashr i64 %decl1, 8, !dbg !13
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !13
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 70, !dbg !13
  %test_mode43 = load i64, ptr %field42, align 8, !dbg !13
  %cond44 = trunc i64 %test_mode43 to i1, !dbg !13
  br i1 %cond44, label %then45, label %else46, !dbg !13

match.next38:                                     ; preds = %match.next32
  %match.cmp55 = icmp eq i64 %tag, 10, !dbg !12
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !12

then45:                                           ; preds = %match.arm36
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !12
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 72, !dbg !12
  %test_names = load i64, ptr %field50, align 8, !dbg !12
  %call51 = call i64 @List.len(i64 %test_names), !dbg !12
  %idx = alloca i64, align 8, !dbg !12
  store i64 %call51, ptr %idx, align 8, !dbg !12
    #dbg_declare(ptr %idx, !6, !DIExpression(), !14)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %call53 = call i64 @codegen_test_decl(i64 %ctx52, i64 %payload39, i64 %call51), !dbg !12
  br label %merge47, !dbg !12

else46:                                           ; preds = %match.arm36
  br label %merge47, !dbg !12

merge47:                                          ; preds = %else46, %then45
  %ifval = phi i64 [ %call53, %then45 ], [ 0, %else46 ], !dbg !12
  store i64 %ifval, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.arm54:                                      ; preds = %match.next38
  %payload57 = ashr i64 %decl1, 8, !dbg !12
  br label %match.end, !dbg !12

match.next56:                                     ; preds = %match.next38
  %match.cmp59 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp59, label %match.arm58, label %match.next60, !dbg !12

match.arm58:                                      ; preds = %match.next56
  %payload61 = ashr i64 %decl1, 8, !dbg !12
  %call62 = call i64 @mmio_register_bitfield(i64 %payload61), !dbg !12
  store i64 %call62, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.next60:                                     ; preds = %match.next56
  %match.cmp64 = icmp eq i64 %tag, 4, !dbg !12
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !12

match.arm63:                                      ; preds = %match.next60
  %payload66 = ashr i64 %decl1, 8, !dbg !12
  %call67 = call i64 @mmio_register_register(i64 %payload66), !dbg !12
  store i64 %call67, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.next65:                                     ; preds = %match.next60
  %match.cmp69 = icmp eq i64 %tag, 5, !dbg !12
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !12

match.arm68:                                      ; preds = %match.next65
  %payload71 = ashr i64 %decl1, 8, !dbg !12
  %call72 = call i64 @mmio_register_periph(i64 %payload71), !dbg !12
  store i64 %call72, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.next70:                                     ; preds = %match.next65
  %match.cmp74 = icmp eq i64 %tag, 11, !dbg !12
  br i1 %match.cmp74, label %match.arm73, label %match.next75, !dbg !12

match.arm73:                                      ; preds = %match.next70
  %payload76 = ashr i64 %decl1, 8, !dbg !12
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %call78 = call i64 @codegen_module_const(i64 %ctx77, i64 %payload76), !dbg !12
  store i64 %call78, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.next75:                                     ; preds = %match.next70
  %match.cmp80 = icmp eq i64 %tag, 12, !dbg !12
  br i1 %match.cmp80, label %match.arm79, label %match.next81, !dbg !12

match.arm79:                                      ; preds = %match.next75
  %payload82 = ashr i64 %decl1, 8, !dbg !12
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %call84 = call i64 @codegen_module_var(i64 %ctx83, i64 %payload82), !dbg !12
  store i64 %call84, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12

match.next81:                                     ; preds = %match.next75
  %match.cmp86 = icmp eq i64 %tag, 13, !dbg !12
  br i1 %match.cmp86, label %match.arm85, label %match.next87, !dbg !12

match.arm85:                                      ; preds = %match.next81
  %payload88 = ashr i64 %decl1, 8, !dbg !12
  br label %match.end, !dbg !12

match.next87:                                     ; preds = %match.next81
  %match.cmp90 = icmp eq i64 %tag, 14, !dbg !12
  br i1 %match.cmp90, label %match.arm89, label %match.end, !dbg !12

match.arm89:                                      ; preds = %match.next87
  %payload91 = ashr i64 %decl1, 8, !dbg !12
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %call93 = call i64 @codegen_foreign_block(i64 %ctx92, i64 %payload91), !dbg !12
  store i64 %call93, ptr %match.res, align 8, !dbg !12
  br label %match.end, !dbg !12
}

declare i64 @str_eq(i64, i64)

define i64 @codegen_fn_decl(i64 %0, i64 %1) !dbg !15 {
entry:
  %ctx = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %ctx, align 8, !dbg !54
  %d = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %d, align 8, !dbg !54
  %d1 = load i64, ptr %d, align 8, !dbg !61, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !61
  %params = load i64, ptr %field, align 8, !dbg !61
  %params2 = alloca i64, align 8, !dbg !61
  store i64 %params, ptr %params2, align 8, !dbg !61
    #dbg_declare(ptr %params2, !17, !DIExpression(), !62)
  %call = call i64 @List.len(i64 %params), !dbg !63
  %param_count = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %param_count, align 8, !dbg !63
    #dbg_declare(ptr %param_count, !18, !DIExpression(), !64)
  %fn_name = alloca i64, align 8, !dbg !65
  %d3 = load i64, ptr %d, align 8, !dbg !65, !tbaa !8
  %s.ptr4 = inttoptr i64 %d3 to ptr, !dbg !65
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !65
  %name = load i64, ptr %field5, align 8, !dbg !65
  store i64 %name, ptr %fn_name, align 8, !dbg !65, !tbaa !8
    #dbg_declare(ptr %fn_name, !19, !DIExpression(), !66)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !65, !tbaa !8
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !65
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 44, !dbg !65
  %current_impl_type = load i64, ptr %field8, align 8, !dbg !65
  %streq = call i64 @str_eq(i64 %current_impl_type, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !65
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !65
  %strne = zext i1 %strne.cmp to i64, !dbg !65
  %cond = trunc i64 %strne to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !8
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !67
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 44, !dbg !67
  %current_impl_type12 = load i64, ptr %field11, align 8, !dbg !67
  %d13 = load i64, ptr %d, align 8, !dbg !67, !tbaa !8
  %s.ptr14 = inttoptr i64 %d13 to ptr, !dbg !67
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !67
  %name16 = load i64, ptr %field15, align 8, !dbg !67
  %call17 = call i64 @vela_str_concat3(i64 %current_impl_type12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %name16), !dbg !67
  store i64 %call17, ptr %fn_name, align 8, !dbg !67, !tbaa !8
  br label %merge, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !67
  %fn_name18 = load i64, ptr %fn_name, align 8, !dbg !67, !tbaa !8
  %streq19 = call i64 @str_eq(i64 %fn_name18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !67
  %and.l = trunc i64 %streq19 to i1, !dbg !67
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !67

and.rhs:                                          ; preds = %merge
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !67, !tbaa !8
  %call21 = call i64 @codegen_target_is_bare_metal(i64 %ctx20), !dbg !67
  %not.cmp = icmp eq i64 %call21, 0, !dbg !67
  %not = zext i1 %not.cmp to i64, !dbg !67
  %and.r = trunc i64 %not to i1, !dbg !67
  br label %and.merge, !dbg !67

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %not, %and.rhs ], !dbg !67
  %cond22 = trunc i64 %and to i1, !dbg !67
  br i1 %cond22, label %then23, label %else24, !dbg !67

then23:                                           ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !68, !tbaa !8
  br label %merge25, !dbg !68

else24:                                           ; preds = %and.merge
  br label %merge25, !dbg !68

merge25:                                          ; preds = %else24, %then23
  %ifval26 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), %then23 ], [ 0, %else24 ], !dbg !68
  %d27 = load i64, ptr %d, align 8, !dbg !69, !tbaa !8
  %call28 = call i64 @ret_ty_name(i64 %d27), !dbg !69
  %fn_ret = alloca i64, align 8, !dbg !69
  store i64 %call28, ptr %fn_ret, align 8, !dbg !69
    #dbg_declare(ptr %fn_ret, !20, !DIExpression(), !70)
  %streq29 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !69
  %strne.cmp30 = icmp eq i64 %streq29, 0, !dbg !69
  %strne31 = zext i1 %strne.cmp30 to i64, !dbg !69
  %cond32 = trunc i64 %strne31 to i1, !dbg !69
  br i1 %cond32, label %then33, label %else34, !dbg !69

then33:                                           ; preds = %merge25
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !8
  %fn_name37 = load i64, ptr %fn_name, align 8, !dbg !69, !tbaa !8
  %call38 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx36, i64 %fn_name37, i64 %call28), !dbg !69
  %d39 = load i64, ptr %d, align 8, !dbg !71, !tbaa !8
  %s.ptr40 = inttoptr i64 %d39 to ptr, !dbg !71
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 5, !dbg !71
  %ret_type = load i64, ptr %field41, align 8, !dbg !71
  %call42 = call i64 @extract_list_elem_type_annotation(i64 %ret_type), !dbg !71
  %ret_elem_t = alloca i64, align 8, !dbg !71
  store i64 %call42, ptr %ret_elem_t, align 8, !dbg !71
    #dbg_declare(ptr %ret_elem_t, !21, !DIExpression(), !72)
  %streq43 = call i64 @str_eq(i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !71
  %strne.cmp44 = icmp eq i64 %streq43, 0, !dbg !71
  %strne45 = zext i1 %strne.cmp44 to i64, !dbg !71
  %cond46 = trunc i64 %strne45 to i1, !dbg !71
  br i1 %cond46, label %then47, label %else48, !dbg !71

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !71

merge35:                                          ; preds = %else34, %merge49
  %ifval54 = phi i64 [ %ifval53, %merge49 ], [ 0, %else34 ], !dbg !71
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !8
  %fn_name56 = load i64, ptr %fn_name, align 8, !dbg !71, !tbaa !8
  %d57 = load i64, ptr %d, align 8, !dbg !71, !tbaa !8
  %call58 = call i64 @build_and_register_typed_fn_type(i64 %ctx55, i64 %fn_name56, i64 %d57), !dbg !71
  %fn_ty = alloca i64, align 8, !dbg !73
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !73, !tbaa !8
  %call60 = call i64 @codegen_target_ty_size(i64 %ctx59), !dbg !73
  %call61 = call i64 @LLVMFunctionType(i64 %call60, i64 0, i64 0, i64 0), !dbg !73
  store i64 %call61, ptr %fn_ty, align 8, !dbg !73, !tbaa !8
    #dbg_declare(ptr %fn_ty, !22, !DIExpression(), !74)
  %use_typed = alloca i64, align 8, !dbg !75
  store i64 0, ptr %use_typed, align 8, !dbg !75, !tbaa !8
    #dbg_declare(ptr %use_typed, !23, !DIExpression(), !76)
  %call62 = call i64 @abi_is_typed(), !dbg !75
  %ne = icmp ne i64 %call62, 0, !dbg !75
  %ne.i64 = zext i1 %ne to i64, !dbg !75
  %cond63 = trunc i64 %ne.i64 to i1, !dbg !75
  br i1 %cond63, label %then64, label %else65, !dbg !75

then47:                                           ; preds = %then33
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !8
  %fn_name51 = load i64, ptr %fn_name, align 8, !dbg !71, !tbaa !8
  %call52 = call i64 @set_fn_ret_list_elem_type(i64 %ctx50, i64 %fn_name51, i64 %call42), !dbg !71
  br label %merge49, !dbg !71

else48:                                           ; preds = %then33
  br label %merge49, !dbg !71

merge49:                                          ; preds = %else48, %then47
  %ifval53 = phi i64 [ %call52, %then47 ], [ 0, %else48 ], !dbg !71
  br label %merge35, !dbg !71

then64:                                           ; preds = %merge35
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !77, !tbaa !8
  %fn_name68 = load i64, ptr %fn_name, align 8, !dbg !77, !tbaa !8
  %call69 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx67, i64 %fn_name68), !dbg !77
  %typed_fn_ty = alloca i64, align 8, !dbg !77
  store i64 %call69, ptr %typed_fn_ty, align 8, !dbg !77
    #dbg_declare(ptr %typed_fn_ty, !24, !DIExpression(), !78)
  %ne70 = icmp ne i64 %call69, 0, !dbg !77
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !77
  %cond72 = trunc i64 %ne.i6471 to i1, !dbg !77
  br i1 %cond72, label %then73, label %else74, !dbg !77

else65:                                           ; preds = %merge35
  %gt86 = icmp sgt i64 %call, 0, !dbg !79
  %gt.i6487 = zext i1 %gt86 to i64, !dbg !79
  %cond88 = trunc i64 %gt.i6487 to i1, !dbg !79
  br i1 %cond88, label %then89, label %else90, !dbg !79

merge66:                                          ; preds = %merge91, %merge75
  %ifval97 = phi i64 [ %ifval85, %merge75 ], [ %ifval96, %merge91 ], !dbg !80
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !8
  %s.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !81
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !81
  %module = load i64, ptr %field100, align 8, !dbg !81
  %fn_name101 = load i64, ptr %fn_name, align 8, !dbg !81, !tbaa !8
  %call102 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %fn_name101), !dbg !81
  %existing = alloca i64, align 8, !dbg !81
  store i64 %call102, ptr %existing, align 8, !dbg !81
    #dbg_declare(ptr %existing, !25, !DIExpression(), !82)
  %fn_val = alloca i64, align 8, !dbg !83
  store i64 %call102, ptr %fn_val, align 8, !dbg !83, !tbaa !8
    #dbg_declare(ptr %fn_val, !26, !DIExpression(), !84)
  %eq = icmp eq i64 %call102, 0, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond103 = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond103, label %then104, label %else105, !dbg !83

then73:                                           ; preds = %then64
  store i64 %call69, ptr %fn_ty, align 8, !dbg !85, !tbaa !8
  store i64 1, ptr %use_typed, align 8, !dbg !86, !tbaa !8
  br label %merge75, !dbg !86

else74:                                           ; preds = %then64
  %gt = icmp sgt i64 %call, 0, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %cond76 = trunc i64 %gt.i64 to i1, !dbg !86
  br i1 %cond76, label %then77, label %else78, !dbg !86

merge75:                                          ; preds = %merge79, %then73
  %ifval85 = phi i64 [ 1, %then73 ], [ %ifval84, %merge79 ], !dbg !79
  br label %merge66, !dbg !79

then77:                                           ; preds = %else74
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !8
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !8
  %call82 = call i64 @codegen_target_ty_size(i64 %ctx81), !dbg !79
  %call83 = call i64 @make_fn_type_all_i64(i64 %ctx80, i64 %call82, i64 %call), !dbg !79
  store i64 %call83, ptr %fn_ty, align 8, !dbg !79, !tbaa !8
  br label %merge79, !dbg !79

else78:                                           ; preds = %else74
  br label %merge79, !dbg !79

merge79:                                          ; preds = %else78, %then77
  %ifval84 = phi i64 [ %call83, %then77 ], [ 0, %else78 ], !dbg !79
  br label %merge75, !dbg !79

then89:                                           ; preds = %else65
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !8
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !8
  %call94 = call i64 @codegen_target_ty_size(i64 %ctx93), !dbg !80
  %call95 = call i64 @make_fn_type_all_i64(i64 %ctx92, i64 %call94, i64 %call), !dbg !80
  store i64 %call95, ptr %fn_ty, align 8, !dbg !80, !tbaa !8
  br label %merge91, !dbg !80

else90:                                           ; preds = %else65
  br label %merge91, !dbg !80

merge91:                                          ; preds = %else90, %then89
  %ifval96 = phi i64 [ %call95, %then89 ], [ 0, %else90 ], !dbg !80
  br label %merge66, !dbg !80

then104:                                          ; preds = %merge66
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !8
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !87
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 1, !dbg !87
  %module110 = load i64, ptr %field109, align 8, !dbg !87
  %fn_name111 = load i64, ptr %fn_name, align 8, !dbg !87, !tbaa !8
  %fn_ty112 = load i64, ptr %fn_ty, align 8, !dbg !87, !tbaa !8
  %call113 = call i64 @LLVMAddFunction(i64 %module110, i64 %fn_name111, i64 %fn_ty112), !dbg !87
  store i64 %call113, ptr %fn_val, align 8, !dbg !87, !tbaa !8
  br label %merge106, !dbg !87

else105:                                          ; preds = %merge66
  br label %merge106, !dbg !87

merge106:                                         ; preds = %else105, %then104
  %ifval114 = phi i64 [ %call113, %then104 ], [ 0, %else105 ], !dbg !87
  %d115 = load i64, ptr %d, align 8, !dbg !87, !tbaa !8
  %s.ptr116 = inttoptr i64 %d115 to ptr, !dbg !87
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 0, !dbg !87
  %is_pub = load i64, ptr %field117, align 8, !dbg !87
  %or.l = trunc i64 %is_pub to i1, !dbg !87
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !87

or.rhs:                                           ; preds = %merge106
  %d118 = load i64, ptr %d, align 8, !dbg !87, !tbaa !8
  %s.ptr119 = inttoptr i64 %d118 to ptr, !dbg !87
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 2, !dbg !87
  %name121 = load i64, ptr %field120, align 8, !dbg !87
  %streq122 = call i64 @str_eq(i64 %name121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !87
  br label %or.merge, !dbg !87

or.merge:                                         ; preds = %or.rhs, %merge106
  %or = phi i64 [ 1, %merge106 ], [ %streq122, %or.rhs ], !dbg !87
  %or.l123 = trunc i64 %or to i1, !dbg !87
  br i1 %or.l123, label %or.merge125, label %or.rhs124, !dbg !87

or.rhs124:                                        ; preds = %or.merge
  %d126 = load i64, ptr %d, align 8, !dbg !87, !tbaa !8
  %s.ptr127 = inttoptr i64 %d126 to ptr, !dbg !87
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 7, !dbg !87
  %has_body = load i64, ptr %field128, align 8, !dbg !87
  %not.cmp129 = icmp eq i64 %has_body, 0, !dbg !87
  %not130 = zext i1 %not.cmp129 to i64, !dbg !87
  br label %or.merge125, !dbg !87

or.merge125:                                      ; preds = %or.rhs124, %or.merge
  %or131 = phi i64 [ 1, %or.merge ], [ %not130, %or.rhs124 ], !dbg !87
  %cond132 = trunc i64 %or131 to i1, !dbg !87
  br i1 %cond132, label %then133, label %else134, !dbg !87

then133:                                          ; preds = %or.merge125
  %fn_val136 = load i64, ptr %fn_val, align 8, !dbg !87, !tbaa !8
  %call137 = call i64 @LLVMSetLinkage(i64 %fn_val136, i64 0), !dbg !87
  br label %merge135, !dbg !87

else134:                                          ; preds = %or.merge125
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !8
  %s.ptr139 = inttoptr i64 %ctx138 to ptr, !dbg !87
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 44, !dbg !87
  %current_impl_type141 = load i64, ptr %field140, align 8, !dbg !87
  %streq142 = call i64 @str_eq(i64 %current_impl_type141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !87
  %strne.cmp143 = icmp eq i64 %streq142, 0, !dbg !87
  %strne144 = zext i1 %strne.cmp143 to i64, !dbg !87
  %cond145 = trunc i64 %strne144 to i1, !dbg !87
  br i1 %cond145, label %then146, label %else147, !dbg !87

merge135:                                         ; preds = %merge148, %then133
  %ifval154 = phi i64 [ %call137, %then133 ], [ %ifval153, %merge148 ], !dbg !87
  %d155 = load i64, ptr %d, align 8, !dbg !87, !tbaa !8
  %s.ptr156 = inttoptr i64 %d155 to ptr, !dbg !87
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 7, !dbg !87
  %has_body158 = load i64, ptr %field157, align 8, !dbg !87
  %not.cmp159 = icmp eq i64 %has_body158, 0, !dbg !87
  %not160 = zext i1 %not.cmp159 to i64, !dbg !87
  %cond161 = trunc i64 %not160 to i1, !dbg !87
  br i1 %cond161, label %then162, label %else163, !dbg !87

then146:                                          ; preds = %else134
  %fn_val149 = load i64, ptr %fn_val, align 8, !dbg !87, !tbaa !8
  %call150 = call i64 @LLVMSetLinkage(i64 %fn_val149, i64 0), !dbg !87
  br label %merge148, !dbg !87

else147:                                          ; preds = %else134
  %fn_val151 = load i64, ptr %fn_val, align 8, !dbg !87, !tbaa !8
  %call152 = call i64 @LLVMSetLinkage(i64 %fn_val151, i64 8), !dbg !87
  br label %merge148, !dbg !87

merge148:                                         ; preds = %else147, %then146
  %ifval153 = phi i64 [ %call150, %then146 ], [ %call152, %else147 ], !dbg !87
  br label %merge135, !dbg !87

then162:                                          ; preds = %merge135
  ret i64 0, !dbg !88

else163:                                          ; preds = %merge135
  br label %merge164, !dbg !88

merge164:                                         ; preds = %else163
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !8
  %d166 = load i64, ptr %d, align 8, !dbg !88, !tbaa !8
  %call167 = call i64 @fn_platform_mismatch(i64 %ctx165, i64 %d166), !dbg !88
  %cond168 = trunc i64 %call167 to i1, !dbg !88
  br i1 %cond168, label %then169, label %else170, !dbg !88

then169:                                          ; preds = %merge164
  %fn_val172 = load i64, ptr %fn_val, align 8, !dbg !88, !tbaa !8
  %call173 = call i64 @LLVMSetLinkage(i64 %fn_val172, i64 0), !dbg !88
  ret i64 0, !dbg !89

else170:                                          ; preds = %merge164
  br label %merge171, !dbg !89

merge171:                                         ; preds = %else170
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !8
  %fn_val175 = load i64, ptr %fn_val, align 8, !dbg !89, !tbaa !8
  %d176 = load i64, ptr %d, align 8, !dbg !89, !tbaa !8
  %call177 = call i64 @apply_fn_annotations(i64 %ctx174, i64 %fn_val175, i64 %d176), !dbg !89
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !8
  %s.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !90
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 63, !dbg !90
  %di_scope = load i64, ptr %field180, align 8, !dbg !90
  %prev_di_scope = alloca i64, align 8, !dbg !90
  store i64 %di_scope, ptr %prev_di_scope, align 8, !dbg !90
    #dbg_declare(ptr %prev_di_scope, !27, !DIExpression(), !91)
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !90, !tbaa !8
  %s.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !90
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 64, !dbg !90
  %enable_debug = load i64, ptr %field183, align 8, !dbg !90
  %cond184 = trunc i64 %enable_debug to i1, !dbg !90
  br i1 %cond184, label %then185, label %else186, !dbg !90

then185:                                          ; preds = %merge171
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !8
  %s.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !92
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 60, !dbg !92
  %di_builder = load i64, ptr %field190, align 8, !dbg !92
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !8
  %s.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !92
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 61, !dbg !92
  %di_file = load i64, ptr %field193, align 8, !dbg !92
  %fn_name194 = load i64, ptr %fn_name, align 8, !dbg !92, !tbaa !8
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !92, !tbaa !8
  %s.ptr196 = inttoptr i64 %ctx195 to ptr, !dbg !92
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 61, !dbg !92
  %di_file198 = load i64, ptr %field197, align 8, !dbg !92
  %call199 = call i64 @vela_di_create_function(i64 %di_builder, i64 %di_file, i64 %fn_name194, i64 %di_file198, i64 0), !dbg !92
  %di_sp = alloca i64, align 8, !dbg !92
  store i64 %call199, ptr %di_sp, align 8, !dbg !92
    #dbg_declare(ptr %di_sp, !28, !DIExpression(), !93)
  %fn_val200 = load i64, ptr %fn_val, align 8, !dbg !92, !tbaa !8
  %call201 = call i64 @vela_di_set_subprogram(i64 %fn_val200, i64 %call199), !dbg !92
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !94, !tbaa !8
  %s.ptr203 = inttoptr i64 %ctx202 to ptr, !dbg !94
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr203, i32 0, i32 63, !dbg !94
  store i64 %call199, ptr %field204, align 8, !dbg !94
  br label %merge187, !dbg !94

else186:                                          ; preds = %merge171
  br label %merge187, !dbg !94

merge187:                                         ; preds = %else186, %then185
  %ifval205 = phi i64 [ %call199, %then185 ], [ 0, %else186 ], !dbg !94
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !95, !tbaa !8
  %s.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !95
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 22, !dbg !95
  %current_fn = load i64, ptr %field208, align 8, !dbg !95
  %prev_fn = alloca i64, align 8, !dbg !95
  store i64 %current_fn, ptr %prev_fn, align 8, !dbg !95
    #dbg_declare(ptr %prev_fn, !29, !DIExpression(), !96)
  %fn_val209 = load i64, ptr %fn_val, align 8, !dbg !97, !tbaa !8
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !97, !tbaa !8
  %s.ptr211 = inttoptr i64 %ctx210 to ptr, !dbg !97
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 22, !dbg !97
  store i64 %fn_val209, ptr %field212, align 8, !dbg !97
  %call213 = call i64 @abi_is_typed(), !dbg !97
  %ne214 = icmp ne i64 %call213, 0, !dbg !97
  %ne.i64215 = zext i1 %ne214 to i64, !dbg !97
  %cond216 = trunc i64 %ne.i64215 to i1, !dbg !97
  br i1 %cond216, label %then217, label %else218, !dbg !97

then217:                                          ; preds = %merge187
  %use_typed220 = load i64, ptr %use_typed, align 8, !dbg !97, !tbaa !8
  %and.l221 = trunc i64 %use_typed220 to i1, !dbg !97
  br i1 %and.l221, label %and.rhs222, label %and.merge223, !dbg !97

else218:                                          ; preds = %merge187
  br label %merge219, !dbg !97

merge219:                                         ; preds = %else218, %merge240
  %ifval253 = phi i64 [ %ifval252, %merge240 ], [ 0, %else218 ], !dbg !97
  %ctx254 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !8
  %s.ptr255 = inttoptr i64 %ctx254 to ptr, !dbg !98
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 0, !dbg !98
  %llvm_ctx = load i64, ptr %field256, align 8, !dbg !98
  %fn_val257 = load i64, ptr %fn_val, align 8, !dbg !98, !tbaa !8
  %call258 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %fn_val257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !98
  %entry259 = alloca i64, align 8, !dbg !98
  store i64 %call258, ptr %entry259, align 8, !dbg !98
    #dbg_declare(ptr %entry259, !30, !DIExpression(), !99)
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !8
  %s.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !98
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 2, !dbg !98
  %builder = load i64, ptr %field262, align 8, !dbg !98
  %call263 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call258), !dbg !98
  %fn_name264 = load i64, ptr %fn_name, align 8, !dbg !98, !tbaa !8
  %streq265 = call i64 @str_eq(i64 %fn_name264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !98
  %cond266 = trunc i64 %streq265 to i1, !dbg !98
  br i1 %cond266, label %then267, label %else268, !dbg !98

and.rhs222:                                       ; preds = %then217
  %streq224 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !97
  %strne.cmp225 = icmp eq i64 %streq224, 0, !dbg !97
  %strne226 = zext i1 %strne.cmp225 to i64, !dbg !97
  %and.r227 = trunc i64 %strne226 to i1, !dbg !97
  br label %and.merge223, !dbg !97

and.merge223:                                     ; preds = %and.rhs222, %then217
  %and228 = phi i64 [ 0, %then217 ], [ %strne226, %and.rhs222 ], !dbg !97
  %and.l229 = trunc i64 %and228 to i1, !dbg !97
  br i1 %and.l229, label %and.rhs230, label %and.merge231, !dbg !97

and.rhs230:                                       ; preds = %and.merge223
  %streq232 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !97
  %strne.cmp233 = icmp eq i64 %streq232, 0, !dbg !97
  %strne234 = zext i1 %strne.cmp233 to i64, !dbg !97
  %and.r235 = trunc i64 %strne234 to i1, !dbg !97
  br label %and.merge231, !dbg !97

and.merge231:                                     ; preds = %and.rhs230, %and.merge223
  %and236 = phi i64 [ 0, %and.merge223 ], [ %strne234, %and.rhs230 ], !dbg !97
  %cond237 = trunc i64 %and236 to i1, !dbg !97
  br i1 %cond237, label %then238, label %else239, !dbg !97

then238:                                          ; preds = %and.merge231
  %call241 = call i64 @abi_set_fn_ret(i64 %call28), !dbg !97
  br label %merge240, !dbg !97

else239:                                          ; preds = %and.merge231
  %use_typed242 = load i64, ptr %use_typed, align 8, !dbg !97, !tbaa !8
  %not.cmp243 = icmp eq i64 %use_typed242, 0, !dbg !97
  %not244 = zext i1 %not.cmp243 to i64, !dbg !97
  %cond245 = trunc i64 %not244 to i1, !dbg !97
  br i1 %cond245, label %then246, label %else247, !dbg !97

merge240:                                         ; preds = %merge248, %then238
  %ifval252 = phi i64 [ %call241, %then238 ], [ %ifval251, %merge248 ], !dbg !97
  br label %merge219, !dbg !97

then246:                                          ; preds = %else239
  %call249 = call i64 @abi_set_fn_ret(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !97
  br label %merge248, !dbg !97

else247:                                          ; preds = %else239
  %call250 = call i64 @abi_set_fn_ret(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !97
  br label %merge248, !dbg !97

merge248:                                         ; preds = %else247, %then246
  %ifval251 = phi i64 [ %call249, %then246 ], [ %call250, %else247 ], !dbg !97
  br label %merge240, !dbg !97

then267:                                          ; preds = %merge219
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !8
  %call271 = call i64 @emit_isolated_module_registration(i64 %ctx270), !dbg !98
  br label %merge269, !dbg !98

else268:                                          ; preds = %merge219
  br label %merge269, !dbg !98

merge269:                                         ; preds = %else268, %then267
  %ifval272 = phi i64 [ %call271, %then267 ], [ 0, %else268 ], !dbg !98
  %ctx273 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !8
  %call274 = call i64 @push_scope(i64 %ctx273), !dbg !98
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !98, !tbaa !8
  %call276 = call i64 @clear_defers(i64 %ctx275), !dbg !98
  %call277 = call i64 @stackless_pre_stack_get(), !dbg !100
  %saved_stackless = alloca i64, align 8, !dbg !100
  store i64 %call277, ptr %saved_stackless, align 8, !dbg !100
    #dbg_declare(ptr %saved_stackless, !31, !DIExpression(), !101)
  %call278 = call i64 @stackless_pre_stack_set(i64 0), !dbg !100
  %d279 = load i64, ptr %d, align 8, !dbg !102, !tbaa !8
  %s.ptr280 = inttoptr i64 %d279 to ptr, !dbg !102
  %field281 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr280, i32 0, i32 11, !dbg !102
  %annotations = load i64, ptr %field281, align 8, !dbg !102
  %anns2 = alloca i64, align 8, !dbg !102
  store i64 %annotations, ptr %anns2, align 8, !dbg !102
    #dbg_declare(ptr %anns2, !32, !DIExpression(), !103)
  %call282 = call i64 @List.len(i64 %annotations), !dbg !104
  %ann_count2 = alloca i64, align 8, !dbg !104
  store i64 %call282, ptr %ann_count2, align 8, !dbg !104
    #dbg_declare(ptr %ann_count2, !33, !DIExpression(), !105)
  %aidx = alloca i64, align 8, !dbg !106
  store i64 0, ptr %aidx, align 8, !dbg !106, !tbaa !8
    #dbg_declare(ptr %aidx, !34, !DIExpression(), !107)
  br label %while.cond, !dbg !108

while.cond:                                       ; preds = %merge290, %merge269
  %aidx283 = load i64, ptr %aidx, align 8, !dbg !108, !tbaa !8
  %lt = icmp slt i64 %aidx283, %call282, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond284 = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond284, label %while.body, label %while.end, !dbg !108

while.body:                                       ; preds = %while.cond
  %aidx285 = load i64, ptr %aidx, align 8, !dbg !108, !tbaa !8
  %idx = call i64 @List.__index(i64 %annotations, i64 %aidx285), !dbg !108
  %call286 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !108
  %cond287 = trunc i64 %call286 to i1, !dbg !108
  br i1 %cond287, label %then288, label %else289, !dbg !108

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i, align 8, !dbg !109
  br label %for.cond, !dbg !109

then288:                                          ; preds = %while.body
  %call291 = call i64 @stackless_pre_stack_set(i64 1), !dbg !108
  br label %merge290, !dbg !108

else289:                                          ; preds = %while.body
  br label %merge290, !dbg !108

merge290:                                         ; preds = %else289, %then288
  %ifval292 = phi i64 [ %call291, %then288 ], [ 0, %else289 ], !dbg !108
  %aidx293 = load i64, ptr %aidx, align 8, !dbg !110, !tbaa !8
  %add = add i64 %aidx293, 1, !dbg !110
  store i64 %add, ptr %aidx, align 8, !dbg !110, !tbaa !8
  br label %while.cond, !dbg !110

for.cond:                                         ; preds = %for.inc, %while.end
  %i294 = load i64, ptr %i, align 8, !dbg !109
  %cmp = icmp slt i64 %i294, %call, !dbg !109
  br i1 %cmp, label %for.body, label %for.end, !dbg !109

for.body:                                         ; preds = %for.cond
  %fn_val295 = load i64, ptr %fn_val, align 8, !dbg !111, !tbaa !8
  %i296 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %call297 = call i64 @LLVMGetParam(i64 %fn_val295, i64 %i296), !dbg !111
  %param_val = alloca i64, align 8, !dbg !111
  store i64 %call297, ptr %param_val, align 8, !dbg !111
    #dbg_declare(ptr %param_val, !35, !DIExpression(), !112)
  %i298 = load i64, ptr %i, align 8, !dbg !113, !tbaa !8
  %idx299 = call i64 @List.__index(i64 %params, i64 %i298), !dbg !113
  %call300 = call i64 @Param.__field_get_name(i64 %idx299), !dbg !113
  %param_name = alloca i64, align 8, !dbg !113
  store i64 %call300, ptr %param_name, align 8, !dbg !113
    #dbg_declare(ptr %param_name, !36, !DIExpression(), !114)
  %i301 = load i64, ptr %i, align 8, !dbg !115, !tbaa !8
  %idx302 = call i64 @List.__index(i64 %params, i64 %i301), !dbg !115
  %call303 = call i64 @Param.__field_get_type_expr(i64 %idx302), !dbg !115
  %pte = alloca i64, align 8, !dbg !115
  store i64 %call303, ptr %pte, align 8, !dbg !115
    #dbg_declare(ptr %pte, !37, !DIExpression(), !116)
  %call304 = call i64 @resolve_param_type_name(i64 %call303), !dbg !117
  %param_type_name = alloca i64, align 8, !dbg !117
  store i64 %call304, ptr %param_type_name, align 8, !dbg !117
    #dbg_declare(ptr %param_type_name, !38, !DIExpression(), !118)
  %call305 = call i64 @resolve_param_type_for_abi(i64 %call303), !dbg !119
  %param_abi_name = alloca i64, align 8, !dbg !119
  store i64 %call305, ptr %param_abi_name, align 8, !dbg !119
    #dbg_declare(ptr %param_abi_name, !39, !DIExpression(), !120)
  %call306 = call i64 @extract_list_elem_type_from_te(i64 %call303), !dbg !121
  %param_elem_t = alloca i64, align 8, !dbg !121
  store i64 %call306, ptr %param_elem_t, align 8, !dbg !121
    #dbg_declare(ptr %param_elem_t, !40, !DIExpression(), !122)
  %call307 = call i64 @stackless_pre_stack_get(), !dbg !121
  %ne308 = icmp ne i64 %call307, 0, !dbg !121
  %ne.i64309 = zext i1 %ne308 to i64, !dbg !121
  %cond310 = trunc i64 %ne.i64309 to i1, !dbg !121
  br i1 %cond310, label %then311, label %else312, !dbg !121

for.inc:                                          ; preds = %merge419
  %i.cur = load i64, ptr %i, align 8, !dbg !123
  %i.next = add i64 %i.cur, 1, !dbg !123
  store i64 %i.next, ptr %i, align 8, !dbg !123
  br label %for.cond, !dbg !123

for.end:                                          ; preds = %for.cond
  %d423 = load i64, ptr %d, align 8, !dbg !124, !tbaa !8
  %s.ptr424 = inttoptr i64 %d423 to ptr, !dbg !124
  %field425 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr424, i32 0, i32 8, !dbg !124
  %body_block = load i64, ptr %field425, align 8, !dbg !124
  %body = alloca i64, align 8, !dbg !124
  store i64 %body_block, ptr %body, align 8, !dbg !124
    #dbg_declare(ptr %body, !47, !DIExpression(), !125)
  %ctx426 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !8
  %call427 = call i64 @codegen_block(i64 %ctx426, i64 %body_block), !dbg !126
  %body_result = alloca i64, align 8, !dbg !126
  store i64 %call427, ptr %body_result, align 8, !dbg !126
    #dbg_declare(ptr %body_result, !48, !DIExpression(), !127)
  %ctx428 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !8
  %call429 = call i64 @block_has_terminator(i64 %ctx428), !dbg !126
  %not.cmp430 = icmp eq i64 %call429, 0, !dbg !126
  %not431 = zext i1 %not.cmp430 to i64, !dbg !126
  %cond432 = trunc i64 %not431 to i1, !dbg !126
  br i1 %cond432, label %then433, label %else434, !dbg !126

then311:                                          ; preds = %for.body
  %use_typed314 = load i64, ptr %use_typed, align 8, !dbg !121, !tbaa !8
  %cond315 = trunc i64 %use_typed314 to i1, !dbg !121
  br i1 %cond315, label %then316, label %else317, !dbg !121

else312:                                          ; preds = %for.body
  %use_typed336 = load i64, ptr %use_typed, align 8, !dbg !128, !tbaa !8
  %cond337 = trunc i64 %use_typed336 to i1, !dbg !128
  br i1 %cond337, label %then338, label %else339, !dbg !128

merge313:                                         ; preds = %merge340, %merge318
  %ifval401 = phi i64 [ %ifval335, %merge318 ], [ %ifval400, %merge340 ], !dbg !129
  %streq402 = call i64 @str_eq(i64 %call306, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !129
  %strne.cmp403 = icmp eq i64 %streq402, 0, !dbg !129
  %strne404 = zext i1 %strne.cmp403 to i64, !dbg !129
  %cond405 = trunc i64 %strne404 to i1, !dbg !129
  br i1 %cond405, label %then406, label %else407, !dbg !129

then316:                                          ; preds = %then311
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %s.ptr320 = inttoptr i64 %ctx319 to ptr, !dbg !128
  %field321 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr320, i32 0, i32 2, !dbg !128
  %builder322 = load i64, ptr %field321, align 8, !dbg !128
  %ctx323 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %call324 = call i64 @codegen_target_ty_size(i64 %ctx323), !dbg !128
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %s.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !128
  %field327 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr326, i32 0, i32 13, !dbg !128
  %ty_ptr = load i64, ptr %field327, align 8, !dbg !128
  %ctx328 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %call329 = call i64 @codegen_target_ptr_bits(i64 %ctx328), !dbg !128
  %call330 = call i64 @typed_param_to_i64(i64 %builder322, i64 %call297, i64 %call305, i64 %call324, i64 %ty_ptr, i64 %call329), !dbg !128
  %as_internal = alloca i64, align 8, !dbg !128
  store i64 %call330, ptr %as_internal, align 8, !dbg !128
    #dbg_declare(ptr %as_internal, !41, !DIExpression(), !130)
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %call332 = call i64 @define_sym_typed(i64 %ctx331, i64 %call300, i64 %call330, i64 0, i64 %call304), !dbg !128
  br label %merge318, !dbg !128

else317:                                          ; preds = %then311
  %ctx333 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !8
  %call334 = call i64 @define_sym_typed(i64 %ctx333, i64 %call300, i64 %call297, i64 0, i64 %call304), !dbg !128
  br label %merge318, !dbg !128

merge318:                                         ; preds = %else317, %then316
  %ifval335 = phi i64 [ %call332, %then316 ], [ %call334, %else317 ], !dbg !128
  br label %merge313, !dbg !128

then338:                                          ; preds = %else312
  %alloca_ty = alloca i64, align 8, !dbg !131
  %ctx341 = load i64, ptr %ctx, align 8, !dbg !131, !tbaa !8
  %call342 = call i64 @codegen_target_ty_size(i64 %ctx341), !dbg !131
  store i64 %call342, ptr %alloca_ty, align 8, !dbg !131, !tbaa !8
    #dbg_declare(ptr %alloca_ty, !42, !DIExpression(), !132)
  %call343 = call i64 @is_ptr_type(i64 %call304), !dbg !131
  %or.l344 = trunc i64 %call343 to i1, !dbg !131
  br i1 %or.l344, label %or.merge346, label %or.rhs345, !dbg !131

else339:                                          ; preds = %else312
  %ctx385 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %s.ptr386 = inttoptr i64 %ctx385 to ptr, !dbg !129
  %field387 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr386, i32 0, i32 2, !dbg !129
  %builder388 = load i64, ptr %field387, align 8, !dbg !129
  %ctx389 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %call390 = call i64 @codegen_target_ty_size(i64 %ctx389), !dbg !129
  %call391 = call i64 @LLVMBuildAlloca(i64 %builder388, i64 %call390, i64 %call300), !dbg !129
  %alloca392 = alloca i64, align 8, !dbg !129
  store i64 %call391, ptr %alloca392, align 8, !dbg !129
    #dbg_declare(ptr %alloca392, !45, !DIExpression(), !133)
  %ctx393 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %s.ptr394 = inttoptr i64 %ctx393 to ptr, !dbg !129
  %field395 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr394, i32 0, i32 2, !dbg !129
  %builder396 = load i64, ptr %field395, align 8, !dbg !129
  %call397 = call i64 @LLVMBuildStore(i64 %builder396, i64 %call297, i64 %call391), !dbg !129
  %ctx398 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %call399 = call i64 @define_sym_typed(i64 %ctx398, i64 %call300, i64 %call391, i64 1, i64 %call304), !dbg !129
  br label %merge340, !dbg !129

merge340:                                         ; preds = %else339, %merge352
  %ifval400 = phi i64 [ %call384, %merge352 ], [ %call399, %else339 ], !dbg !129
  br label %merge313, !dbg !129

or.rhs345:                                        ; preds = %then338
  %streq347 = call i64 @str_eq(i64 %call305, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !131
  br label %or.merge346, !dbg !131

or.merge346:                                      ; preds = %or.rhs345, %then338
  %or348 = phi i64 [ 1, %then338 ], [ %streq347, %or.rhs345 ], !dbg !131
  %cond349 = trunc i64 %or348 to i1, !dbg !131
  br i1 %cond349, label %then350, label %else351, !dbg !131

then350:                                          ; preds = %or.merge346
  %ctx353 = load i64, ptr %ctx, align 8, !dbg !134, !tbaa !8
  %s.ptr354 = inttoptr i64 %ctx353 to ptr, !dbg !134
  %field355 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr354, i32 0, i32 13, !dbg !134
  %ty_ptr356 = load i64, ptr %field355, align 8, !dbg !134
  store i64 %ty_ptr356, ptr %alloca_ty, align 8, !dbg !134, !tbaa !8
  br label %merge352, !dbg !134

else351:                                          ; preds = %or.merge346
  br label %merge352, !dbg !134

merge352:                                         ; preds = %else351, %then350
  %ifval357 = phi i64 [ %ty_ptr356, %then350 ], [ 0, %else351 ], !dbg !134
  %ctx358 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !8
  %s.ptr359 = inttoptr i64 %ctx358 to ptr, !dbg !135
  %field360 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr359, i32 0, i32 2, !dbg !135
  %builder361 = load i64, ptr %field360, align 8, !dbg !135
  %alloca_ty362 = load i64, ptr %alloca_ty, align 8, !dbg !135, !tbaa !8
  %call363 = call i64 @LLVMBuildAlloca(i64 %builder361, i64 %alloca_ty362, i64 %call300), !dbg !135
  %alloca = alloca i64, align 8, !dbg !135
  store i64 %call363, ptr %alloca, align 8, !dbg !135
    #dbg_declare(ptr %alloca, !43, !DIExpression(), !136)
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %s.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !137
  %field366 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr365, i32 0, i32 2, !dbg !137
  %builder367 = load i64, ptr %field366, align 8, !dbg !137
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %call369 = call i64 @codegen_target_ty_size(i64 %ctx368), !dbg !137
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %s.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !137
  %field372 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr371, i32 0, i32 13, !dbg !137
  %ty_ptr373 = load i64, ptr %field372, align 8, !dbg !137
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %call375 = call i64 @codegen_target_ptr_bits(i64 %ctx374), !dbg !137
  %call376 = call i64 @typed_param_to_i64(i64 %builder367, i64 %call297, i64 %call305, i64 %call369, i64 %ty_ptr373, i64 %call375), !dbg !137
  %as_internal377 = alloca i64, align 8, !dbg !137
  store i64 %call376, ptr %as_internal377, align 8, !dbg !137
    #dbg_declare(ptr %as_internal377, !44, !DIExpression(), !138)
  %ctx378 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %s.ptr379 = inttoptr i64 %ctx378 to ptr, !dbg !137
  %field380 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr379, i32 0, i32 2, !dbg !137
  %builder381 = load i64, ptr %field380, align 8, !dbg !137
  %call382 = call i64 @LLVMBuildStore(i64 %builder381, i64 %call376, i64 %call363), !dbg !137
  %ctx383 = load i64, ptr %ctx, align 8, !dbg !137, !tbaa !8
  %call384 = call i64 @define_sym_typed(i64 %ctx383, i64 %call300, i64 %call363, i64 1, i64 %call304), !dbg !137
  br label %merge340, !dbg !137

then406:                                          ; preds = %merge313
  %ctx409 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %call410 = call i64 @set_sym_list_elem_type(i64 %ctx409, i64 %call300, i64 %call306), !dbg !129
  br label %merge408, !dbg !129

else407:                                          ; preds = %merge313
  br label %merge408, !dbg !129

merge408:                                         ; preds = %else407, %then406
  %ifval411 = phi i64 [ %call410, %then406 ], [ 0, %else407 ], !dbg !129
  %call412 = call i64 @extract_map_val_type_from_te(i64 %call303), !dbg !123
  %param_map_vt = alloca i64, align 8, !dbg !123
  store i64 %call412, ptr %param_map_vt, align 8, !dbg !123
    #dbg_declare(ptr %param_map_vt, !46, !DIExpression(), !139)
  %streq413 = call i64 @str_eq(i64 %call412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !123
  %strne.cmp414 = icmp eq i64 %streq413, 0, !dbg !123
  %strne415 = zext i1 %strne.cmp414 to i64, !dbg !123
  %cond416 = trunc i64 %strne415 to i1, !dbg !123
  br i1 %cond416, label %then417, label %else418, !dbg !123

then417:                                          ; preds = %merge408
  %ctx420 = load i64, ptr %ctx, align 8, !dbg !123, !tbaa !8
  %call421 = call i64 @set_sym_map_val_type(i64 %ctx420, i64 %call300, i64 %call412), !dbg !123
  br label %merge419, !dbg !123

else418:                                          ; preds = %merge408
  br label %merge419, !dbg !123

merge419:                                         ; preds = %else418, %then417
  %ifval422 = phi i64 [ %call421, %then417 ], [ 0, %else418 ], !dbg !123
  br label %for.inc, !dbg !123

then433:                                          ; preds = %for.end
  %use_typed436 = load i64, ptr %use_typed, align 8, !dbg !126, !tbaa !8
  %and.l437 = trunc i64 %use_typed436 to i1, !dbg !126
  br i1 %and.l437, label %and.rhs438, label %and.merge439, !dbg !126

else434:                                          ; preds = %for.end
  br label %merge435, !dbg !140

merge435:                                         ; preds = %else434, %merge451
  %ifval601 = phi i64 [ %ifval600, %merge451 ], [ 0, %else434 ], !dbg !140
  %ctx602 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !8
  %call603 = call i64 @pop_scope(i64 %ctx602), !dbg !140
  %call604 = call i64 @stackless_pre_stack_set(i64 %call277), !dbg !140
  %ctx605 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !8
  %s.ptr606 = inttoptr i64 %ctx605 to ptr, !dbg !141
  %field607 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr606, i32 0, i32 63, !dbg !141
  store i64 %di_scope, ptr %field607, align 8, !dbg !141
  %ctx608 = load i64, ptr %ctx, align 8, !dbg !142, !tbaa !8
  %s.ptr609 = inttoptr i64 %ctx608 to ptr, !dbg !142
  %field610 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr609, i32 0, i32 22, !dbg !142
  store i64 %current_fn, ptr %field610, align 8, !dbg !142
  ret i64 %current_fn, !dbg !142

and.rhs438:                                       ; preds = %then433
  %streq440 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !126
  %or.l441 = trunc i64 %streq440 to i1, !dbg !126
  br i1 %or.l441, label %or.merge443, label %or.rhs442, !dbg !126

and.merge439:                                     ; preds = %or.merge443, %then433
  %and447 = phi i64 [ 0, %then433 ], [ %or445, %or.merge443 ], !dbg !126
  %cond448 = trunc i64 %and447 to i1, !dbg !126
  br i1 %cond448, label %then449, label %else450, !dbg !126

or.rhs442:                                        ; preds = %and.rhs438
  %streq444 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !126
  br label %or.merge443, !dbg !126

or.merge443:                                      ; preds = %or.rhs442, %and.rhs438
  %or445 = phi i64 [ 1, %and.rhs438 ], [ %streq444, %or.rhs442 ], !dbg !126
  %and.r446 = trunc i64 %or445 to i1, !dbg !126
  br label %and.merge439, !dbg !126

then449:                                          ; preds = %and.merge439
  %ctx452 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !8
  %call453 = call i64 @emit_defer_cleanup(i64 %ctx452, i64 0), !dbg !126
  %ctx454 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !8
  %s.ptr455 = inttoptr i64 %ctx454 to ptr, !dbg !126
  %field456 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr455, i32 0, i32 2, !dbg !126
  %builder457 = load i64, ptr %field456, align 8, !dbg !126
  %call458 = call i64 @LLVMBuildRetVoid(i64 %builder457), !dbg !126
  br label %merge451, !dbg !126

else450:                                          ; preds = %and.merge439
  %ret_val = alloca i64, align 8, !dbg !143
  store i64 %call427, ptr %ret_val, align 8, !dbg !143, !tbaa !8
    #dbg_declare(ptr %ret_val, !49, !DIExpression(), !144)
  %ret_val459 = load i64, ptr %ret_val, align 8, !dbg !143, !tbaa !8
  %eq460 = icmp eq i64 %ret_val459, 0, !dbg !143
  %eq.i64461 = zext i1 %eq460 to i64, !dbg !143
  %cond462 = trunc i64 %eq.i64461 to i1, !dbg !143
  br i1 %cond462, label %then463, label %else464, !dbg !143

merge451:                                         ; preds = %merge485, %then449
  %ifval600 = phi i64 [ %call458, %then449 ], [ %ifval599, %merge485 ], !dbg !140
  br label %merge435, !dbg !140

then463:                                          ; preds = %else450
  %ctx466 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !8
  %call467 = call i64 @codegen_target_ty_size(i64 %ctx466), !dbg !145
  %call468 = call i64 @LLVMConstInt(i64 %call467, i64 0, i64 0), !dbg !145
  store i64 %call468, ptr %ret_val, align 8, !dbg !145, !tbaa !8
  br label %merge465, !dbg !145

else464:                                          ; preds = %else450
  br label %merge465, !dbg !145

merge465:                                         ; preds = %else464, %then463
  %ifval469 = phi i64 [ %call468, %then463 ], [ 0, %else464 ], !dbg !145
  %ctx470 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !8
  %ret_val471 = load i64, ptr %ret_val, align 8, !dbg !145, !tbaa !8
  %call472 = call i64 @emit_defer_cleanup(i64 %ctx470, i64 %ret_val471), !dbg !145
  %use_typed473 = load i64, ptr %use_typed, align 8, !dbg !145, !tbaa !8
  %and.l474 = trunc i64 %use_typed473 to i1, !dbg !145
  br i1 %and.l474, label %and.rhs475, label %and.merge476, !dbg !145

and.rhs475:                                       ; preds = %merge465
  %streq477 = call i64 @str_eq(i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !145
  %strne.cmp478 = icmp eq i64 %streq477, 0, !dbg !145
  %strne479 = zext i1 %strne.cmp478 to i64, !dbg !145
  %and.r480 = trunc i64 %strne479 to i1, !dbg !145
  br label %and.merge476, !dbg !145

and.merge476:                                     ; preds = %and.rhs475, %merge465
  %and481 = phi i64 [ 0, %merge465 ], [ %strne479, %and.rhs475 ], !dbg !145
  %cond482 = trunc i64 %and481 to i1, !dbg !145
  br i1 %cond482, label %then483, label %else484, !dbg !145

then483:                                          ; preds = %and.merge476
  %typed_ret = alloca i64, align 8, !dbg !146
  %ctx486 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr487 = inttoptr i64 %ctx486 to ptr, !dbg !146
  %field488 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr487, i32 0, i32 2, !dbg !146
  %builder489 = load i64, ptr %field488, align 8, !dbg !146
  %ret_val490 = load i64, ptr %ret_val, align 8, !dbg !146, !tbaa !8
  %ctx491 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr492 = inttoptr i64 %ctx491 to ptr, !dbg !146
  %field493 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr492, i32 0, i32 6, !dbg !146
  %ty_i1 = load i64, ptr %field493, align 8, !dbg !146
  %ctx494 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr495 = inttoptr i64 %ctx494 to ptr, !dbg !146
  %field496 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr495, i32 0, i32 7, !dbg !146
  %ty_i8 = load i64, ptr %field496, align 8, !dbg !146
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr498 = inttoptr i64 %ctx497 to ptr, !dbg !146
  %field499 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr498, i32 0, i32 8, !dbg !146
  %ty_i16 = load i64, ptr %field499, align 8, !dbg !146
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr501 = inttoptr i64 %ctx500 to ptr, !dbg !146
  %field502 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr501, i32 0, i32 9, !dbg !146
  %ty_i32 = load i64, ptr %field502, align 8, !dbg !146
  %ctx503 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr504 = inttoptr i64 %ctx503 to ptr, !dbg !146
  %field505 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr504, i32 0, i32 10, !dbg !146
  %ty_i64 = load i64, ptr %field505, align 8, !dbg !146
  %ctx506 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr507 = inttoptr i64 %ctx506 to ptr, !dbg !146
  %field508 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr507, i32 0, i32 12, !dbg !146
  %ty_f64 = load i64, ptr %field508, align 8, !dbg !146
  %ctx509 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %s.ptr510 = inttoptr i64 %ctx509 to ptr, !dbg !146
  %field511 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr510, i32 0, i32 13, !dbg !146
  %ty_ptr512 = load i64, ptr %field511, align 8, !dbg !146
  %ctx513 = load i64, ptr %ctx, align 8, !dbg !146, !tbaa !8
  %call514 = call i64 @codegen_target_ptr_bits(i64 %ctx513), !dbg !146
  %call515 = call i64 @i64_to_typed_ret(i64 %builder489, i64 %ret_val490, i64 %call28, i64 %ty_i1, i64 %ty_i8, i64 %ty_i16, i64 %ty_i32, i64 %ty_i64, i64 %ty_f64, i64 %ty_ptr512, i64 %call514), !dbg !146
  store i64 %call515, ptr %typed_ret, align 8, !dbg !146, !tbaa !8
    #dbg_declare(ptr %typed_ret, !50, !DIExpression(), !147)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !148
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !148, !tbaa !8
    #dbg_declare(ptr %actual_ret_is_ptr, !51, !DIExpression(), !149)
  %fn_val516 = load i64, ptr %fn_val, align 8, !dbg !148, !tbaa !8
  %ne517 = icmp ne i64 %fn_val516, 0, !dbg !148
  %ne.i64518 = zext i1 %ne517 to i64, !dbg !148
  %cond519 = trunc i64 %ne.i64518 to i1, !dbg !148
  br i1 %cond519, label %then520, label %else521, !dbg !148

else484:                                          ; preds = %and.merge476
  %ctx593 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !8
  %s.ptr594 = inttoptr i64 %ctx593 to ptr, !dbg !140
  %field595 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr594, i32 0, i32 2, !dbg !140
  %builder596 = load i64, ptr %field595, align 8, !dbg !140
  %ret_val597 = load i64, ptr %ret_val, align 8, !dbg !140, !tbaa !8
  %call598 = call i64 @LLVMBuildRet(i64 %builder596, i64 %ret_val597), !dbg !140
  br label %merge485, !dbg !140

merge485:                                         ; preds = %else484, %merge577
  %ifval599 = phi i64 [ %call592, %merge577 ], [ %call598, %else484 ], !dbg !140
  br label %merge451, !dbg !140

then520:                                          ; preds = %then483
  %fn_val523 = load i64, ptr %fn_val, align 8, !dbg !150, !tbaa !8
  %call524 = call i64 @LLVMGlobalGetValueType(i64 %fn_val523), !dbg !150
  %fn_llvm_ty = alloca i64, align 8, !dbg !150
  store i64 %call524, ptr %fn_llvm_ty, align 8, !dbg !150
    #dbg_declare(ptr %fn_llvm_ty, !52, !DIExpression(), !151)
  %call525 = call i64 @LLVMGetReturnType(i64 %call524), !dbg !152
  %fn_ret_llvm = alloca i64, align 8, !dbg !152
  store i64 %call525, ptr %fn_ret_llvm, align 8, !dbg !152
    #dbg_declare(ptr %fn_ret_llvm, !53, !DIExpression(), !153)
  %ctx526 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !8
  %s.ptr527 = inttoptr i64 %ctx526 to ptr, !dbg !154
  %field528 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr527, i32 0, i32 13, !dbg !154
  %ty_ptr529 = load i64, ptr %field528, align 8, !dbg !154
  %eq530 = icmp eq i64 %call525, %ty_ptr529, !dbg !154
  %eq.i64531 = zext i1 %eq530 to i64, !dbg !154
  store i64 %eq.i64531, ptr %actual_ret_is_ptr, align 8, !dbg !154, !tbaa !8
  br label %merge522, !dbg !154

else521:                                          ; preds = %then483
  br label %merge522, !dbg !154

merge522:                                         ; preds = %else521, %then520
  %ifval532 = phi i64 [ %eq.i64531, %then520 ], [ 0, %else521 ], !dbg !154
  %actual_ret_is_ptr533 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !154, !tbaa !8
  %and.l534 = trunc i64 %actual_ret_is_ptr533 to i1, !dbg !154
  br i1 %and.l534, label %and.rhs535, label %and.merge536, !dbg !154

and.rhs535:                                       ; preds = %merge522
  %typed_ret537 = load i64, ptr %typed_ret, align 8, !dbg !154, !tbaa !8
  %ret_val538 = load i64, ptr %ret_val, align 8, !dbg !154, !tbaa !8
  %eq539 = icmp eq i64 %typed_ret537, %ret_val538, !dbg !154
  %eq.i64540 = zext i1 %eq539 to i64, !dbg !154
  %and.r541 = trunc i64 %eq.i64540 to i1, !dbg !154
  br label %and.merge536, !dbg !154

and.merge536:                                     ; preds = %and.rhs535, %merge522
  %and542 = phi i64 [ 0, %merge522 ], [ %eq.i64540, %and.rhs535 ], !dbg !154
  %cond543 = trunc i64 %and542 to i1, !dbg !154
  br i1 %cond543, label %then544, label %else545, !dbg !154

then544:                                          ; preds = %and.merge536
  %ctx547 = load i64, ptr %ctx, align 8, !dbg !155, !tbaa !8
  %s.ptr548 = inttoptr i64 %ctx547 to ptr, !dbg !155
  %field549 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr548, i32 0, i32 2, !dbg !155
  %builder550 = load i64, ptr %field549, align 8, !dbg !155
  %ret_val551 = load i64, ptr %ret_val, align 8, !dbg !155, !tbaa !8
  %ctx552 = load i64, ptr %ctx, align 8, !dbg !155, !tbaa !8
  %s.ptr553 = inttoptr i64 %ctx552 to ptr, !dbg !155
  %field554 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr553, i32 0, i32 13, !dbg !155
  %ty_ptr555 = load i64, ptr %field554, align 8, !dbg !155
  %call556 = call i64 @LLVMBuildIntToPtr(i64 %builder550, i64 %ret_val551, i64 %ty_ptr555, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !155
  store i64 %call556, ptr %typed_ret, align 8, !dbg !155, !tbaa !8
  br label %merge546, !dbg !155

else545:                                          ; preds = %and.merge536
  br label %merge546, !dbg !155

merge546:                                         ; preds = %else545, %then544
  %ifval557 = phi i64 [ %call556, %then544 ], [ 0, %else545 ], !dbg !155
  %actual_ret_is_ptr558 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !155, !tbaa !8
  %eq559 = icmp eq i64 %actual_ret_is_ptr558, 0, !dbg !155
  %eq.i64560 = zext i1 %eq559 to i64, !dbg !155
  %and.l561 = trunc i64 %eq.i64560 to i1, !dbg !155
  br i1 %and.l561, label %and.rhs562, label %and.merge563, !dbg !155

and.rhs562:                                       ; preds = %merge546
  %typed_ret564 = load i64, ptr %typed_ret, align 8, !dbg !155, !tbaa !8
  %call565 = call i64 @LLVMTypeOf(i64 %typed_ret564), !dbg !155
  %ctx566 = load i64, ptr %ctx, align 8, !dbg !155, !tbaa !8
  %s.ptr567 = inttoptr i64 %ctx566 to ptr, !dbg !155
  %field568 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr567, i32 0, i32 13, !dbg !155
  %ty_ptr569 = load i64, ptr %field568, align 8, !dbg !155
  %eq570 = icmp eq i64 %call565, %ty_ptr569, !dbg !155
  %eq.i64571 = zext i1 %eq570 to i64, !dbg !155
  %and.r572 = trunc i64 %eq.i64571 to i1, !dbg !155
  br label %and.merge563, !dbg !155

and.merge563:                                     ; preds = %and.rhs562, %merge546
  %and573 = phi i64 [ 0, %merge546 ], [ %eq.i64571, %and.rhs562 ], !dbg !155
  %cond574 = trunc i64 %and573 to i1, !dbg !155
  br i1 %cond574, label %then575, label %else576, !dbg !155

then575:                                          ; preds = %and.merge563
  %ctx578 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !8
  %s.ptr579 = inttoptr i64 %ctx578 to ptr, !dbg !140
  %field580 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr579, i32 0, i32 2, !dbg !140
  %builder581 = load i64, ptr %field580, align 8, !dbg !140
  %typed_ret582 = load i64, ptr %typed_ret, align 8, !dbg !140, !tbaa !8
  %ctx583 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !8
  %call584 = call i64 @codegen_target_ty_size(i64 %ctx583), !dbg !140
  %call585 = call i64 @LLVMBuildPtrToInt(i64 %builder581, i64 %typed_ret582, i64 %call584, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !140
  store i64 %call585, ptr %typed_ret, align 8, !dbg !140, !tbaa !8
  br label %merge577, !dbg !140

else576:                                          ; preds = %and.merge563
  br label %merge577, !dbg !140

merge577:                                         ; preds = %else576, %then575
  %ifval586 = phi i64 [ %call585, %then575 ], [ 0, %else576 ], !dbg !140
  %ctx587 = load i64, ptr %ctx, align 8, !dbg !140, !tbaa !8
  %s.ptr588 = inttoptr i64 %ctx587 to ptr, !dbg !140
  %field589 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr588, i32 0, i32 2, !dbg !140
  %builder590 = load i64, ptr %field589, align 8, !dbg !140
  %typed_ret591 = load i64, ptr %typed_ret, align 8, !dbg !140, !tbaa !8
  %call592 = call i64 @LLVMBuildRet(i64 %builder590, i64 %typed_ret591), !dbg !140
  br label %merge485, !dbg !140
}

declare i64 @codegen_struct_decl(i64, i64)

declare i64 @codegen_enum_decl(i64, i64)

define internal i64 @codegen_impl_decl(i64 %0, i64 %1) !dbg !156 {
entry:
  %ctx = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %ctx, align 8, !dbg !160
  %d = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %d, align 8, !dbg !160
  %d1 = load i64, ptr %d, align 8, !dbg !162, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !162
  %type_name = load i64, ptr %field, align 8, !dbg !162
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !8
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !162
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 44, !dbg !162
  store i64 %type_name, ptr %field4, align 8, !dbg !162
  %d5 = load i64, ptr %d, align 8, !dbg !163, !tbaa !8
  %s.ptr6 = inttoptr i64 %d5 to ptr, !dbg !163
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !163
  %methods = load i64, ptr %field7, align 8, !dbg !163
  %methods8 = alloca i64, align 8, !dbg !163
  store i64 %methods, ptr %methods8, align 8, !dbg !163
    #dbg_declare(ptr %methods8, !158, !DIExpression(), !164)
  %call = call i64 @List.len(i64 %methods), !dbg !165
  %mi = alloca i64, align 8, !dbg !165
  store i64 0, ptr %mi, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %mi, align 8, !dbg !165
  %cmp = icmp slt i64 %i, %call, !dbg !165
  br i1 %cmp, label %for.body, label %for.end, !dbg !165

for.body:                                         ; preds = %for.cond
  %mi9 = load i64, ptr %mi, align 8, !dbg !166, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods, i64 %mi9), !dbg !166
  %method = alloca i64, align 8, !dbg !166
  store i64 %idx, ptr %method, align 8, !dbg !166
    #dbg_declare(ptr %method, !159, !DIExpression(), !167)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !8
  %call11 = call i64 @codegen_fn_decl(i64 %ctx10, i64 %idx), !dbg !166
  br label %for.inc, !dbg !166

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %mi, align 8, !dbg !166
  %i.next = add i64 %i.cur, 1, !dbg !166
  store i64 %i.next, ptr %mi, align 8, !dbg !166
  br label %for.cond, !dbg !166

for.end:                                          ; preds = %for.cond
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !168, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !168
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 44, !dbg !168
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !168
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !168
}

define internal i64 @codegen_trait_decl(i64 %0, i64 %1) !dbg !169 {
entry:
  %ctx = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %ctx, align 8, !dbg !170
  %d = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %d, align 8, !dbg !170
  ret i64 0, !dbg !170
}

define i64 @codegen_use_decl(i64 %0, i64 %1) !dbg !179 {
entry:
  %ctx = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %ctx, align 8, !dbg !12
  %u = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %u, align 8, !dbg !12
  %u1 = load i64, ptr %u, align 8, !dbg !190, !tbaa !8
  %s.ptr = inttoptr i64 %u1 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !190
  %path = load i64, ptr %field, align 8, !dbg !190
  %path2 = alloca i64, align 8, !dbg !190
  store i64 %path, ptr %path2, align 8, !dbg !190
    #dbg_declare(ptr %path2, !181, !DIExpression(), !191)
  %call = call i64 @List.len(i64 %path), !dbg !192
  %path_len = alloca i64, align 8, !dbg !192
  store i64 %call, ptr %path_len, align 8, !dbg !192
    #dbg_declare(ptr %path_len, !182, !DIExpression(), !193)
  %lt = icmp slt i64 %call, 1, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 0, !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %path, i64 0), !dbg !195
  %first = alloca i64, align 8, !dbg !195
  store i64 %idx, ptr %first, align 8, !dbg !195
    #dbg_declare(ptr %first, !183, !DIExpression(), !196)
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !195
  %and.l = trunc i64 %streq to i1, !dbg !195
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !195

and.rhs:                                          ; preds = %merge
  %ge = icmp sge i64 %call, 2, !dbg !195
  %ge.i64 = zext i1 %ge to i64, !dbg !195
  %and.r = trunc i64 %ge.i64 to i1, !dbg !195
  br label %and.merge, !dbg !195

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ge.i64, %and.rhs ], !dbg !195
  %cond3 = trunc i64 %and to i1, !dbg !195
  br i1 %cond3, label %then4, label %else5, !dbg !195

then4:                                            ; preds = %and.merge
  %idx7 = call i64 @List.__index(i64 %path, i64 1), !dbg !197
  %module_name = alloca i64, align 8, !dbg !197
  store i64 %idx7, ptr %module_name, align 8, !dbg !197
    #dbg_declare(ptr %module_name, !184, !DIExpression(), !198)
  %call8 = call i64 @stdlib_is_known_module(i64 %idx7), !dbg !197
  %not.cmp = icmp eq i64 %call8, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %cond9 = trunc i64 %not to i1, !dbg !197
  br i1 %cond9, label %then10, label %else11, !dbg !197

else5:                                            ; preds = %and.merge
  br label %merge6, !dbg !199

merge6:                                           ; preds = %else5
  %u18 = load i64, ptr %u, align 8, !dbg !200, !tbaa !8
  %s.ptr19 = inttoptr i64 %u18 to ptr, !dbg !200
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !200
  %names = load i64, ptr %field20, align 8, !dbg !200
  %names21 = alloca i64, align 8, !dbg !200
  store i64 %names, ptr %names21, align 8, !dbg !200
    #dbg_declare(ptr %names21, !185, !DIExpression(), !201)
  %call22 = call i64 @List.len(i64 %names), !dbg !202
  %name_count = alloca i64, align 8, !dbg !202
  store i64 %call22, ptr %name_count, align 8, !dbg !202
    #dbg_declare(ptr %name_count, !186, !DIExpression(), !203)
  %i = alloca i64, align 8, !dbg !204
  store i64 0, ptr %i, align 8, !dbg !204, !tbaa !8
    #dbg_declare(ptr %i, !187, !DIExpression(), !205)
  br label %while.cond, !dbg !206

then10:                                           ; preds = %then4
  %call13 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !197
  %call14 = call i64 @eprint(i64 %idx7), !dbg !197
  %call15 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !197
  br label %merge12, !dbg !197

else11:                                           ; preds = %then4
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !8
  %call17 = call i64 @stdlib_declare_module(i64 %ctx16, i64 %idx7), !dbg !197
  br label %merge12, !dbg !197

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call15, %then10 ], [ %call17, %else11 ], !dbg !197
  ret i64 0, !dbg !199

while.cond:                                       ; preds = %merge33, %merge6
  %i23 = load i64, ptr %i, align 8, !dbg !206, !tbaa !8
  %lt24 = icmp slt i64 %i23, %call22, !dbg !206
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !206
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !206
  br i1 %cond26, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %i27 = load i64, ptr %i, align 8, !dbg !207, !tbaa !8
  %idx28 = call i64 @List.__index(i64 %names, i64 %i27), !dbg !207
  %name = alloca i64, align 8, !dbg !207
  store i64 %idx28, ptr %name, align 8, !dbg !207
    #dbg_declare(ptr %name, !188, !DIExpression(), !208)
  %call29 = call i64 @is_screaming_case(i64 %idx28), !dbg !207
  %cond30 = trunc i64 %call29 to i1, !dbg !207
  br i1 %cond30, label %then31, label %else32, !dbg !207

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !209

then31:                                           ; preds = %while.body
  %global = alloca i64, align 8, !dbg !210
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !210, !tbaa !8
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !210
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !210
  %module = load i64, ptr %field36, align 8, !dbg !210
  %call37 = call i64 @LLVMGetNamedGlobal(i64 %module, i64 %idx28), !dbg !210
  store i64 %call37, ptr %global, align 8, !dbg !210, !tbaa !8
    #dbg_declare(ptr %global, !189, !DIExpression(), !211)
  %global38 = load i64, ptr %global, align 8, !dbg !210, !tbaa !8
  %eq = icmp eq i64 %global38, 0, !dbg !210
  %eq.i64 = zext i1 %eq to i64, !dbg !210
  %cond39 = trunc i64 %eq.i64 to i1, !dbg !210
  br i1 %cond39, label %then40, label %else41, !dbg !210

else32:                                           ; preds = %while.body
  br label %merge33, !dbg !212

merge33:                                          ; preds = %else32, %merge42
  %ifval56 = phi i64 [ %call55, %merge42 ], [ 0, %else32 ], !dbg !212
  %i57 = load i64, ptr %i, align 8, !dbg !209, !tbaa !8
  %add = add i64 %i57, 1, !dbg !209
  store i64 %add, ptr %i, align 8, !dbg !209, !tbaa !8
  br label %while.cond, !dbg !209

then40:                                           ; preds = %then31
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !8
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !212
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !212
  %module46 = load i64, ptr %field45, align 8, !dbg !212
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !8
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !212
  %call49 = call i64 @LLVMAddGlobal(i64 %module46, i64 %call48, i64 %idx28), !dbg !212
  store i64 %call49, ptr %global, align 8, !dbg !212, !tbaa !8
  %global50 = load i64, ptr %global, align 8, !dbg !212, !tbaa !8
  %call51 = call i64 @LLVMSetLinkage(i64 %global50, i64 0), !dbg !212
  br label %merge42, !dbg !212

else41:                                           ; preds = %then31
  br label %merge42, !dbg !212

merge42:                                          ; preds = %else41, %then40
  %ifval52 = phi i64 [ %call51, %then40 ], [ 0, %else41 ], !dbg !212
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !212, !tbaa !8
  %global54 = load i64, ptr %global, align 8, !dbg !212, !tbaa !8
  %call55 = call i64 @define_sym(i64 %ctx53, i64 %idx28, i64 %global54, i64 1), !dbg !212
  br label %merge33, !dbg !212
}

declare i64 @List.len(i64)

define internal i64 @codegen_module_const(i64 %0, i64 %1) !dbg !213 {
entry:
  %ctx = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %ctx, align 8, !dbg !217
  %d = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %d, align 8, !dbg !217
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !222
  %module = load i64, ptr %field, align 8, !dbg !222
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !8
  %call = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !222
  %d3 = load i64, ptr %d, align 8, !dbg !222, !tbaa !8
  %s.ptr4 = inttoptr i64 %d3 to ptr, !dbg !222
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !222
  %name = load i64, ptr %field5, align 8, !dbg !222
  %call6 = call i64 @LLVMAddGlobal(i64 %module, i64 %call, i64 %name), !dbg !222
  %global = alloca i64, align 8, !dbg !222
  store i64 %call6, ptr %global, align 8, !dbg !222
    #dbg_declare(ptr %global, !215, !DIExpression(), !223)
  %call7 = call i64 @LLVMSetLinkage(i64 %call6, i64 0), !dbg !222
  %call8 = call i64 @LLVMSetGlobalConstant(i64 %call6, i64 1), !dbg !222
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !8
  %call10 = call i64 @codegen_target_ty_size(i64 %ctx9), !dbg !224
  %d11 = load i64, ptr %d, align 8, !dbg !224, !tbaa !8
  %s.ptr12 = inttoptr i64 %d11 to ptr, !dbg !224
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !224
  %int_value = load i64, ptr %field13, align 8, !dbg !224
  %call14 = call i64 @LLVMConstInt(i64 %call10, i64 %int_value, i64 0), !dbg !224
  %init = alloca i64, align 8, !dbg !224
  store i64 %call14, ptr %init, align 8, !dbg !224
    #dbg_declare(ptr %init, !216, !DIExpression(), !225)
  %call15 = call i64 @LLVMSetInitializer(i64 %call6, i64 %call14), !dbg !224
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !8
  %d17 = load i64, ptr %d, align 8, !dbg !224, !tbaa !8
  %s.ptr18 = inttoptr i64 %d17 to ptr, !dbg !224
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !224
  %name20 = load i64, ptr %field19, align 8, !dbg !224
  %call21 = call i64 @define_sym(i64 %ctx16, i64 %name20, i64 %call14, i64 0), !dbg !224
  ret i64 %call21, !dbg !224
}

define internal i64 @codegen_module_var(i64 %0, i64 %1) !dbg !226 {
entry:
  %ctx = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %ctx, align 8, !dbg !224
  %d = alloca i64, align 8, !dbg !224
  store i64 %1, ptr %d, align 8, !dbg !224
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !230
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !230
  %module = load i64, ptr %field, align 8, !dbg !230
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !8
  %call = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !230
  %d3 = load i64, ptr %d, align 8, !dbg !230, !tbaa !8
  %s.ptr4 = inttoptr i64 %d3 to ptr, !dbg !230
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !230
  %name = load i64, ptr %field5, align 8, !dbg !230
  %call6 = call i64 @LLVMAddGlobal(i64 %module, i64 %call, i64 %name), !dbg !230
  %global = alloca i64, align 8, !dbg !230
  store i64 %call6, ptr %global, align 8, !dbg !230
    #dbg_declare(ptr %global, !228, !DIExpression(), !231)
  %call7 = call i64 @LLVMSetLinkage(i64 %call6, i64 0), !dbg !230
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !8
  %call9 = call i64 @codegen_target_ty_size(i64 %ctx8), !dbg !232
  %d10 = load i64, ptr %d, align 8, !dbg !232, !tbaa !8
  %s.ptr11 = inttoptr i64 %d10 to ptr, !dbg !232
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !232
  %int_value = load i64, ptr %field12, align 8, !dbg !232
  %call13 = call i64 @LLVMConstInt(i64 %call9, i64 %int_value, i64 0), !dbg !232
  %init = alloca i64, align 8, !dbg !232
  store i64 %call13, ptr %init, align 8, !dbg !232
    #dbg_declare(ptr %init, !229, !DIExpression(), !233)
  %call14 = call i64 @LLVMSetInitializer(i64 %call6, i64 %call13), !dbg !232
  %d15 = load i64, ptr %d, align 8, !dbg !232, !tbaa !8
  %s.ptr16 = inttoptr i64 %d15 to ptr, !dbg !232
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !232
  %type_name = load i64, ptr %field17, align 8, !dbg !232
  %streq = call i64 @str_eq(i64 %type_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !232
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !232
  %strne = zext i1 %strne.cmp to i64, !dbg !232
  %cond = trunc i64 %strne to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

then:                                             ; preds = %entry
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !8
  %d19 = load i64, ptr %d, align 8, !dbg !232, !tbaa !8
  %s.ptr20 = inttoptr i64 %d19 to ptr, !dbg !232
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !232
  %name22 = load i64, ptr %field21, align 8, !dbg !232
  %d23 = load i64, ptr %d, align 8, !dbg !232, !tbaa !8
  %s.ptr24 = inttoptr i64 %d23 to ptr, !dbg !232
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !232
  %type_name26 = load i64, ptr %field25, align 8, !dbg !232
  %call27 = call i64 @define_sym_typed(i64 %ctx18, i64 %name22, i64 %call6, i64 1, i64 %type_name26), !dbg !232
  br label %merge, !dbg !232

else:                                             ; preds = %entry
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !8
  %d29 = load i64, ptr %d, align 8, !dbg !232, !tbaa !8
  %s.ptr30 = inttoptr i64 %d29 to ptr, !dbg !232
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !232
  %name32 = load i64, ptr %field31, align 8, !dbg !232
  %call33 = call i64 @define_sym(i64 %ctx28, i64 %name32, i64 %call6, i64 1), !dbg !232
  br label %merge, !dbg !232

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ %call33, %else ], !dbg !232
  ret i64 %ifval, !dbg !232
}

declare i64 @List.__index(i64, i64)

declare i64 @stdlib_is_known_module(i64)

declare i64 @stdlib_declare_module(i64, i64)

define i64 @is_screaming_case(i64 %0) !dbg !55 {
entry:
  %name = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %name, align 8, !dbg !209
  %name1 = load i64, ptr %name, align 8, !dbg !234, !tbaa !8
  %call = call i64 @strlen(i64 %name1), !dbg !234
  %n = alloca i64, align 8, !dbg !234
  store i64 %call, ptr %n, align 8, !dbg !234
    #dbg_declare(ptr %n, !57, !DIExpression(), !235)
  %eq = icmp eq i64 %call, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond, label %then, label %else, !dbg !234

then:                                             ; preds = %entry
  ret i64 0, !dbg !236

else:                                             ; preds = %entry
  br label %merge, !dbg !236

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !237, !tbaa !8
  %call3 = call i64 @byte_at(i64 %name2, i64 0), !dbg !237
  %first = alloca i64, align 8, !dbg !237
  store i64 %call3, ptr %first, align 8, !dbg !237
    #dbg_declare(ptr %first, !58, !DIExpression(), !238)
  %lt = icmp slt i64 %call3, 65, !dbg !237
  %lt.i64 = zext i1 %lt to i64, !dbg !237
  %or.l = trunc i64 %lt.i64 to i1, !dbg !237
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !237

or.rhs:                                           ; preds = %merge
  %gt = icmp sgt i64 %call3, 90, !dbg !237
  %gt.i64 = zext i1 %gt to i64, !dbg !237
  br label %or.merge, !dbg !237

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %gt.i64, %or.rhs ], !dbg !237
  %cond4 = trunc i64 %or to i1, !dbg !237
  br i1 %cond4, label %then5, label %else6, !dbg !237

then5:                                            ; preds = %or.merge
  ret i64 0, !dbg !239

else6:                                            ; preds = %or.merge
  br label %merge7, !dbg !239

merge7:                                           ; preds = %else6
  %i = alloca i64, align 8, !dbg !240
  store i64 1, ptr %i, align 8, !dbg !240, !tbaa !8
    #dbg_declare(ptr %i, !59, !DIExpression(), !241)
  br label %while.cond, !dbg !242

while.cond:                                       ; preds = %merge18, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !242, !tbaa !8
  %lt9 = icmp slt i64 %i8, %call, !dbg !242
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !242
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !242
  br i1 %cond11, label %while.body, label %while.end, !dbg !242

while.body:                                       ; preds = %while.cond
  %name12 = load i64, ptr %name, align 8, !dbg !243, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !243, !tbaa !8
  %call14 = call i64 @byte_at(i64 %name12, i64 %i13), !dbg !243
  %c = alloca i64, align 8, !dbg !243
  store i64 %call14, ptr %c, align 8, !dbg !243
    #dbg_declare(ptr %c, !60, !DIExpression(), !244)
  %ge = icmp sge i64 %call14, 65, !dbg !243
  %ge.i64 = zext i1 %ge to i64, !dbg !243
  %and.l = trunc i64 %ge.i64 to i1, !dbg !243
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !243

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !54

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call14, 90, !dbg !243
  %le.i64 = zext i1 %le to i64, !dbg !243
  %and.r = trunc i64 %le.i64 to i1, !dbg !243
  br label %and.merge, !dbg !243

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !243
  %cond15 = trunc i64 %and to i1, !dbg !243
  br i1 %cond15, label %then16, label %else17, !dbg !243

then16:                                           ; preds = %and.merge
  %i19 = load i64, ptr %i, align 8, !dbg !245, !tbaa !8
  %add = add i64 %i19, 1, !dbg !245
  store i64 %add, ptr %i, align 8, !dbg !245, !tbaa !8
  br label %merge18, !dbg !245

else17:                                           ; preds = %and.merge
  %ge20 = icmp sge i64 %call14, 48, !dbg !245
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !245
  %and.l22 = trunc i64 %ge.i6421 to i1, !dbg !245
  br i1 %and.l22, label %and.rhs23, label %and.merge24, !dbg !245

merge18:                                          ; preds = %merge32, %then16
  %ifval43 = phi i64 [ %add, %then16 ], [ %ifval, %merge32 ], !dbg !246
  br label %while.cond, !dbg !246

and.rhs23:                                        ; preds = %else17
  %le25 = icmp sle i64 %call14, 57, !dbg !245
  %le.i6426 = zext i1 %le25 to i64, !dbg !245
  %and.r27 = trunc i64 %le.i6426 to i1, !dbg !245
  br label %and.merge24, !dbg !245

and.merge24:                                      ; preds = %and.rhs23, %else17
  %and28 = phi i64 [ 0, %else17 ], [ %le.i6426, %and.rhs23 ], !dbg !245
  %cond29 = trunc i64 %and28 to i1, !dbg !245
  br i1 %cond29, label %then30, label %else31, !dbg !245

then30:                                           ; preds = %and.merge24
  %i33 = load i64, ptr %i, align 8, !dbg !247, !tbaa !8
  %add34 = add i64 %i33, 1, !dbg !247
  store i64 %add34, ptr %i, align 8, !dbg !247, !tbaa !8
  br label %merge32, !dbg !247

else31:                                           ; preds = %and.merge24
  %eq35 = icmp eq i64 %call14, 95, !dbg !247
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !247
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !247
  br i1 %cond37, label %then38, label %else39, !dbg !247

merge32:                                          ; preds = %merge40, %then30
  %ifval = phi i64 [ %add34, %then30 ], [ %add42, %merge40 ], !dbg !246
  br label %merge18, !dbg !246

then38:                                           ; preds = %else31
  %i41 = load i64, ptr %i, align 8, !dbg !248, !tbaa !8
  %add42 = add i64 %i41, 1, !dbg !248
  store i64 %add42, ptr %i, align 8, !dbg !248, !tbaa !8
  br label %merge40, !dbg !248

else39:                                           ; preds = %else31
  ret i64 0, !dbg !246

merge40:                                          ; preds = %then38
  br label %merge32, !dbg !246
}

define internal i64 @ret_ty_name(i64 %0) !dbg !249 {
entry:
  %d = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %d, align 8, !dbg !142
  %d1 = load i64, ptr %d, align 8, !dbg !142, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !142
  %ret_type = load i64, ptr %field, align 8, !dbg !142
  %match.res = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res, align 8, !dbg !142
  %tag = and i64 %ret_type, 255, !dbg !142
  %tag.val = call i64 @Option.Some(), !dbg !142
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !142
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !142

match.end:                                        ; preds = %match.next, %match.end4
  %match.val30 = load i64, ptr %match.res, align 8, !dbg !250
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !251

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %ret_type, 8, !dbg !142
  %match.res2 = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res2, align 8, !dbg !142
  %tag3 = and i64 %payload, 255, !dbg !142
  %match.cmp6 = icmp eq i64 %tag3, 0, !dbg !142
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !142

match.next:                                       ; preds = %entry
  %tag.val28 = call i64 @Option.None(), !dbg !252
  %match.cmp29 = icmp eq i64 %tag, %tag.val28, !dbg !252
  br i1 %match.cmp29, label %match.arm27, label %match.end, !dbg !252

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !252
  store i64 %match.val, ptr %match.res, align 8, !dbg !252
  br label %match.end, !dbg !252

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %payload, 8, !dbg !142
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !253
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !253
  %name = load i64, ptr %field10, align 8, !dbg !253
  ret i64 %name, !dbg !253

match.next7:                                      ; preds = %match.arm
  %match.cmp12 = icmp eq i64 %tag3, 2, !dbg !253
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !253

match.arm11:                                      ; preds = %match.next7
  %payload14 = ashr i64 %payload, 8, !dbg !253
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !254

match.next13:                                     ; preds = %match.next7
  %match.cmp16 = icmp eq i64 %tag3, 3, !dbg !254
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !254

match.arm15:                                      ; preds = %match.next13
  %payload18 = ashr i64 %payload, 8, !dbg !254
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !255

match.next17:                                     ; preds = %match.next13
  %match.cmp20 = icmp eq i64 %tag3, 1, !dbg !255
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !255

match.arm19:                                      ; preds = %match.next17
  %payload22 = ashr i64 %payload, 8, !dbg !255
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !256
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !256
  %name25 = load i64, ptr %field24, align 8, !dbg !256
  ret i64 %name25, !dbg !256

match.next21:                                     ; preds = %match.next17
  br label %match.arm26, !dbg !256

match.arm26:                                      ; preds = %match.next21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !252

match.arm27:                                      ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !250
}

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal i64 @build_and_register_typed_fn_type(i64 %0, i64 %1, i64 %2) !dbg !257 {
entry:
  %ctx = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %ctx, align 8, !dbg !266
  %fn_name = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %fn_name, align 8, !dbg !266
  %d = alloca i64, align 8, !dbg !266
  store i64 %2, ptr %d, align 8, !dbg !266
  %d1 = load i64, ptr %d, align 8, !dbg !268, !tbaa !8
  %call = call i64 @ret_ty_name(i64 %d1), !dbg !268
  %ret_name = alloca i64, align 8, !dbg !268
  store i64 %call, ptr %ret_name, align 8, !dbg !268
    #dbg_declare(ptr %ret_name, !259, !DIExpression(), !269)
  %typed_ret = alloca i64, align 8, !dbg !270
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !8
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !270
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !270
  %ty_void = load i64, ptr %field, align 8, !dbg !270
  store i64 %ty_void, ptr %typed_ret, align 8, !dbg !270, !tbaa !8
    #dbg_declare(ptr %typed_ret, !260, !DIExpression(), !271)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !270
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !270
  %strne = zext i1 %strne.cmp to i64, !dbg !270
  %cond = trunc i64 %strne to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !272, !tbaa !8
  %call4 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx3, i64 %call), !dbg !272
  store i64 %call4, ptr %typed_ret, align 8, !dbg !272, !tbaa !8
  br label %merge, !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !272
  %d5 = load i64, ptr %d, align 8, !dbg !273, !tbaa !8
  %s.ptr6 = inttoptr i64 %d5 to ptr, !dbg !273
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !273
  %params = load i64, ptr %field7, align 8, !dbg !273
  %params8 = alloca i64, align 8, !dbg !273
  store i64 %params, ptr %params8, align 8, !dbg !273
    #dbg_declare(ptr %params8, !261, !DIExpression(), !274)
  %call9 = call i64 @List.len(i64 %params), !dbg !275
  %pc = alloca i64, align 8, !dbg !275
  store i64 %call9, ptr %pc, align 8, !dbg !275
    #dbg_declare(ptr %pc, !262, !DIExpression(), !276)
  %typed_params = alloca i64, align 8, !dbg !277
  %call10 = call i64 @List.new(), !dbg !277
  store i64 %call10, ptr %typed_params, align 8, !dbg !277, !tbaa !8
    #dbg_declare(ptr %typed_params, !263, !DIExpression(), !278)
  %pi = alloca i64, align 8, !dbg !279
  store i64 0, ptr %pi, align 8, !dbg !279
  br label %for.cond, !dbg !279

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !279
  %cmp = icmp slt i64 %i, %call9, !dbg !279
  br i1 %cmp, label %for.body, label %for.end, !dbg !279

for.body:                                         ; preds = %for.cond
  %pi11 = load i64, ptr %pi, align 8, !dbg !280, !tbaa !8
  %idx = call i64 @List.__index(i64 %params, i64 %pi11), !dbg !280
  %call12 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !280
  %pte = alloca i64, align 8, !dbg !280
  store i64 %call12, ptr %pte, align 8, !dbg !280
    #dbg_declare(ptr %pte, !264, !DIExpression(), !281)
  %typed_params13 = load i64, ptr %typed_params, align 8, !dbg !280, !tbaa !8
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !280, !tbaa !8
  %call15 = call i64 @resolve_type_expr_to_llvm(i64 %ctx14, i64 %call12), !dbg !280
  %call16 = call i64 @List.push(i64 %typed_params13, i64 %call15), !dbg !280
  br label %for.inc, !dbg !280

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %pi, align 8, !dbg !280
  %i.next = add i64 %i.cur, 1, !dbg !280
  store i64 %i.next, ptr %pi, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.end:                                          ; preds = %for.cond
  %typed_fn_ty = alloca i64, align 8, !dbg !282
  %typed_ret17 = load i64, ptr %typed_ret, align 8, !dbg !282, !tbaa !8
  %call18 = call i64 @vela_make_fn_type_typed(i64 %typed_ret17, i64 0, i64 0), !dbg !282
  store i64 %call18, ptr %typed_fn_ty, align 8, !dbg !282, !tbaa !8
    #dbg_declare(ptr %typed_fn_ty, !265, !DIExpression(), !283)
  %gt = icmp sgt i64 %call9, 0, !dbg !282
  %gt.i64 = zext i1 %gt to i64, !dbg !282
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !282
  br i1 %cond19, label %then20, label %else21, !dbg !282

then20:                                           ; preds = %for.end
  %typed_ret23 = load i64, ptr %typed_ret, align 8, !dbg !284, !tbaa !8
  %typed_params24 = load i64, ptr %typed_params, align 8, !dbg !284, !tbaa !8
  %call25 = call i64 @vela_make_fn_type_typed(i64 %typed_ret23, i64 %typed_params24, i64 0), !dbg !284
  store i64 %call25, ptr %typed_fn_ty, align 8, !dbg !284, !tbaa !8
  br label %merge22, !dbg !284

else21:                                           ; preds = %for.end
  br label %merge22, !dbg !284

merge22:                                          ; preds = %else21, %then20
  %ifval26 = phi i64 [ %call25, %then20 ], [ 0, %else21 ], !dbg !284
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !8
  %fn_name28 = load i64, ptr %fn_name, align 8, !dbg !284, !tbaa !8
  %typed_fn_ty29 = load i64, ptr %typed_fn_ty, align 8, !dbg !284, !tbaa !8
  %call30 = call i64 @CodegenCtx.register_fn_type(i64 %ctx27, i64 %fn_name28, i64 %typed_fn_ty29), !dbg !284
  ret i64 %call30, !dbg !284
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

define internal i64 @make_fn_type_all_i64(i64 %0, i64 %1, i64 %2) !dbg !267 {
entry:
  %ctx = alloca i64, align 8, !dbg !285
  store i64 %0, ptr %ctx, align 8, !dbg !285
  %ret = alloca i64, align 8, !dbg !285
  store i64 %1, ptr %ret, align 8, !dbg !285
  %count = alloca i64, align 8, !dbg !285
  store i64 %2, ptr %count, align 8, !dbg !285
  %ret1 = load i64, ptr %ret, align 8, !dbg !266, !tbaa !8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !266, !tbaa !8
  %call = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !266
  %count3 = load i64, ptr %count, align 8, !dbg !266, !tbaa !8
  %call4 = call i64 @vela_make_fn_type_i64(i64 %ret1, i64 %call, i64 %count3, i64 0), !dbg !266
  ret i64 %call4, !dbg !266
}

define internal i64 @fn_platform_mismatch(i64 %0, i64 %1) !dbg !287 {
entry:
  %ctx = alloca i64, align 8, !dbg !293
  store i64 %0, ptr %ctx, align 8, !dbg !293
  %d = alloca i64, align 8, !dbg !293
  store i64 %1, ptr %d, align 8, !dbg !293
  %d1 = load i64, ptr %d, align 8, !dbg !297, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !297
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !297
  %annotations = load i64, ptr %field, align 8, !dbg !297
  %anns = alloca i64, align 8, !dbg !297
  store i64 %annotations, ptr %anns, align 8, !dbg !297
    #dbg_declare(ptr %anns, !289, !DIExpression(), !298)
  %call = call i64 @List.len(i64 %annotations), !dbg !299
  %ann_count = alloca i64, align 8, !dbg !299
  store i64 %call, ptr %ann_count, align 8, !dbg !299
    #dbg_declare(ptr %ann_count, !290, !DIExpression(), !300)
  %eq = icmp eq i64 %call, 0, !dbg !299
  %eq.i64 = zext i1 %eq to i64, !dbg !299
  %cond = trunc i64 %eq.i64 to i1, !dbg !299
  br i1 %cond, label %then, label %else, !dbg !299

then:                                             ; preds = %entry
  ret i64 0, !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  %ai = alloca i64, align 8, !dbg !302
  store i64 0, ptr %ai, align 8, !dbg !302
  br label %for.cond, !dbg !302

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !302
  %cmp = icmp slt i64 %i, %call, !dbg !302
  br i1 %cmp, label %for.body, label %for.end, !dbg !302

for.body:                                         ; preds = %for.cond
  %ai2 = load i64, ptr %ai, align 8, !dbg !303, !tbaa !8
  %idx = call i64 @List.__index(i64 %annotations, i64 %ai2), !dbg !303
  %ann = alloca i64, align 8, !dbg !303
  store i64 %idx, ptr %ann, align 8, !dbg !303
    #dbg_declare(ptr %ann, !291, !DIExpression(), !304)
  %call3 = call i64 @__decl_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !303
  %cond4 = trunc i64 %call3 to i1, !dbg !303
  br i1 %cond4, label %then5, label %else6, !dbg !303

for.inc:                                          ; preds = %merge7
  %i.cur = load i64, ptr %ai, align 8, !dbg !305
  %i.next = add i64 %i.cur, 1, !dbg !305
  store i64 %i.next, ptr %ai, align 8, !dbg !305
  br label %for.cond, !dbg !305

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !306

then5:                                            ; preds = %for.body
  %call8 = call i64 @__decl_str_after_colon(i64 %idx), !dbg !307
  %spec = alloca i64, align 8, !dbg !307
  store i64 %call8, ptr %spec, align 8, !dbg !307
    #dbg_declare(ptr %spec, !292, !DIExpression(), !308)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !8
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !305
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !305
  %target_triple = load i64, ptr %field11, align 8, !dbg !305
  %call12 = call i64 @platform_spec_matches(i64 %target_triple, i64 %call8), !dbg !305
  %not.cmp = icmp eq i64 %call12, 0, !dbg !305
  %not = zext i1 %not.cmp to i64, !dbg !305
  ret i64 %not, !dbg !305

else6:                                            ; preds = %for.body
  br label %merge7, !dbg !305

merge7:                                           ; preds = %else6
  br label %for.inc, !dbg !305
}

define internal i64 @apply_fn_annotations(i64 %0, i64 %1, i64 %2) !dbg !309 {
entry:
  %ctx = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %ctx, align 8, !dbg !232
  %fn_val = alloca i64, align 8, !dbg !232
  store i64 %1, ptr %fn_val, align 8, !dbg !232
  %d = alloca i64, align 8, !dbg !232
  store i64 %2, ptr %d, align 8, !dbg !232
  %d1 = load i64, ptr %d, align 8, !dbg !315, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !315
  %annotations = load i64, ptr %field, align 8, !dbg !315
  %anns = alloca i64, align 8, !dbg !315
  store i64 %annotations, ptr %anns, align 8, !dbg !315
    #dbg_declare(ptr %anns, !311, !DIExpression(), !316)
  %call = call i64 @List.len(i64 %annotations), !dbg !317
  %ann_count = alloca i64, align 8, !dbg !317
  store i64 %call, ptr %ann_count, align 8, !dbg !317
    #dbg_declare(ptr %ann_count, !312, !DIExpression(), !318)
  %eq = icmp eq i64 %call, 0, !dbg !317
  %eq.i64 = zext i1 %eq to i64, !dbg !317
  %cond = trunc i64 %eq.i64 to i1, !dbg !317
  br i1 %cond, label %then, label %else, !dbg !317

then:                                             ; preds = %entry
  ret i64 0, !dbg !319

else:                                             ; preds = %entry
  br label %merge, !dbg !319

merge:                                            ; preds = %else
  %ai = alloca i64, align 8, !dbg !320
  store i64 0, ptr %ai, align 8, !dbg !320
  br label %for.cond, !dbg !320

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !320
  %cmp = icmp slt i64 %i, %call, !dbg !320
  br i1 %cmp, label %for.body, label %for.end, !dbg !320

for.body:                                         ; preds = %for.cond
  %ai2 = load i64, ptr %ai, align 8, !dbg !321, !tbaa !8
  %idx = call i64 @List.__index(i64 %annotations, i64 %ai2), !dbg !321
  %ann = alloca i64, align 8, !dbg !321
  store i64 %idx, ptr %ann, align 8, !dbg !321
    #dbg_declare(ptr %ann, !313, !DIExpression(), !322)
  %call3 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !321
  %cond4 = trunc i64 %call3 to i1, !dbg !321
  br i1 %cond4, label %then5, label %else6, !dbg !321

for.inc:                                          ; preds = %merge7
  %i.cur = load i64, ptr %ai, align 8, !dbg !323
  %i.next = add i64 %i.cur, 1, !dbg !323
  store i64 %i.next, ptr %ai, align 8, !dbg !323
  br label %for.cond, !dbg !323

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !323

then5:                                            ; preds = %for.body
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !8
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !321
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !321
  %llvm_ctx = load i64, ptr %field10, align 8, !dbg !321
  %fn_val11 = load i64, ptr %fn_val, align 8, !dbg !321, !tbaa !8
  %call12 = call i64 @vela_fn_add_naked(i64 %llvm_ctx, i64 %fn_val11), !dbg !321
  br label %merge7, !dbg !321

else6:                                            ; preds = %for.body
  %call13 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !321
  %cond14 = trunc i64 %call13 to i1, !dbg !321
  br i1 %cond14, label %then15, label %else16, !dbg !321

merge7:                                           ; preds = %merge17, %then5
  %ifval99 = phi i64 [ %call12, %then5 ], [ %ifval98, %merge17 ], !dbg !323
  br label %for.inc, !dbg !323

then15:                                           ; preds = %else6
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !8
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !321
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !321
  %llvm_ctx21 = load i64, ptr %field20, align 8, !dbg !321
  %fn_val22 = load i64, ptr %fn_val, align 8, !dbg !321, !tbaa !8
  %call23 = call i64 @vela_fn_add_entry_attrs(i64 %llvm_ctx21, i64 %fn_val22), !dbg !321
  br label %merge17, !dbg !321

else16:                                           ; preds = %else6
  %call24 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !321
  %cond25 = trunc i64 %call24 to i1, !dbg !321
  br i1 %cond25, label %then26, label %else27, !dbg !321

merge17:                                          ; preds = %merge28, %then15
  %ifval98 = phi i64 [ %call23, %then15 ], [ %ifval97, %merge28 ], !dbg !323
  br label %merge7, !dbg !323

then26:                                           ; preds = %else16
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !8
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !321
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !321
  %llvm_ctx32 = load i64, ptr %field31, align 8, !dbg !321
  %fn_val33 = load i64, ptr %fn_val, align 8, !dbg !321, !tbaa !8
  %call34 = call i64 @vela_fn_add_isr_attrs(i64 %llvm_ctx32, i64 %fn_val33), !dbg !321
  br label %merge28, !dbg !321

else27:                                           ; preds = %else16
  %call35 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !321
  %cond36 = trunc i64 %call35 to i1, !dbg !321
  br i1 %cond36, label %then37, label %else38, !dbg !321

merge28:                                          ; preds = %merge39, %then26
  %ifval97 = phi i64 [ %call34, %then26 ], [ %ifval96, %merge39 ], !dbg !323
  br label %merge17, !dbg !323

then37:                                           ; preds = %else27
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !8
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !321
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !321
  %llvm_ctx43 = load i64, ptr %field42, align 8, !dbg !321
  %fn_val44 = load i64, ptr %fn_val, align 8, !dbg !321, !tbaa !8
  %call45 = call i64 @vela_fn_add_stackless(i64 %llvm_ctx43, i64 %fn_val44), !dbg !321
  br label %merge39, !dbg !321

else38:                                           ; preds = %else27
  %call46 = call i64 @__decl_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !321
  %cond47 = trunc i64 %call46 to i1, !dbg !321
  br i1 %cond47, label %then48, label %else49, !dbg !321

merge39:                                          ; preds = %merge50, %then37
  %ifval96 = phi i64 [ %call45, %then37 ], [ %ifval95, %merge50 ], !dbg !323
  br label %merge28, !dbg !323

then48:                                           ; preds = %else38
  %call51 = call i64 @__decl_str_after_colon(i64 %idx), !dbg !323
  %section = alloca i64, align 8, !dbg !323
  store i64 %call51, ptr %section, align 8, !dbg !323
    #dbg_declare(ptr %section, !314, !DIExpression(), !324)
  %call52 = call i64 @strlen(i64 %call51), !dbg !323
  %gt = icmp sgt i64 %call52, 0, !dbg !323
  %gt.i64 = zext i1 %gt to i64, !dbg !323
  %cond53 = trunc i64 %gt.i64 to i1, !dbg !323
  br i1 %cond53, label %then54, label %else55, !dbg !323

else49:                                           ; preds = %else38
  %call59 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !323
  %cond60 = trunc i64 %call59 to i1, !dbg !323
  br i1 %cond60, label %then61, label %else62, !dbg !323

merge50:                                          ; preds = %merge63, %merge56
  %ifval95 = phi i64 [ %ifval, %merge56 ], [ %ifval94, %merge63 ], !dbg !323
  br label %merge39, !dbg !323

then54:                                           ; preds = %then48
  %fn_val57 = load i64, ptr %fn_val, align 8, !dbg !323, !tbaa !8
  %call58 = call i64 @vela_fn_set_section(i64 %fn_val57, i64 %call51), !dbg !323
  br label %merge56, !dbg !323

else55:                                           ; preds = %then48
  br label %merge56, !dbg !323

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ %call58, %then54 ], [ 0, %else55 ], !dbg !323
  br label %merge50, !dbg !323

then61:                                           ; preds = %else49
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !8
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !323
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !323
  %llvm_ctx67 = load i64, ptr %field66, align 8, !dbg !323
  %fn_val68 = load i64, ptr %fn_val, align 8, !dbg !323, !tbaa !8
  %call69 = call i64 @vela_fn_add_inline_hint(i64 %llvm_ctx67, i64 %fn_val68), !dbg !323
  br label %merge63, !dbg !323

else62:                                           ; preds = %else49
  %call70 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !323
  %cond71 = trunc i64 %call70 to i1, !dbg !323
  br i1 %cond71, label %then72, label %else73, !dbg !323

merge63:                                          ; preds = %merge74, %then61
  %ifval94 = phi i64 [ %call69, %then61 ], [ %ifval93, %merge74 ], !dbg !323
  br label %merge50, !dbg !323

then72:                                           ; preds = %else62
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !8
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !323
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 0, !dbg !323
  %llvm_ctx78 = load i64, ptr %field77, align 8, !dbg !323
  %fn_val79 = load i64, ptr %fn_val, align 8, !dbg !323, !tbaa !8
  %call80 = call i64 @vela_fn_add_alwaysinline(i64 %llvm_ctx78, i64 %fn_val79), !dbg !323
  br label %merge74, !dbg !323

else73:                                           ; preds = %else62
  %call81 = call i64 @__decl_str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !323
  %cond82 = trunc i64 %call81 to i1, !dbg !323
  br i1 %cond82, label %then83, label %else84, !dbg !323

merge74:                                          ; preds = %merge85, %then72
  %ifval93 = phi i64 [ %call80, %then72 ], [ %ifval92, %merge85 ], !dbg !323
  br label %merge63, !dbg !323

then83:                                           ; preds = %else73
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !8
  %s.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !323
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !323
  %llvm_ctx89 = load i64, ptr %field88, align 8, !dbg !323
  %fn_val90 = load i64, ptr %fn_val, align 8, !dbg !323, !tbaa !8
  %call91 = call i64 @vela_fn_add_noinline(i64 %llvm_ctx89, i64 %fn_val90), !dbg !323
  br label %merge85, !dbg !323

else84:                                           ; preds = %else73
  br label %merge85, !dbg !323

merge85:                                          ; preds = %else84, %then83
  %ifval92 = phi i64 [ %call91, %then83 ], [ 0, %else84 ], !dbg !323
  br label %merge74, !dbg !323
}

define internal i64 @__decl_str_eq(i64 %0, i64 %1) !dbg !325 {
entry:
  %a = alloca i64, align 8, !dbg !323
  store i64 %0, ptr %a, align 8, !dbg !323
  %b = alloca i64, align 8, !dbg !323
  store i64 %1, ptr %b, align 8, !dbg !323
  %a1 = load i64, ptr %a, align 8, !dbg !323, !tbaa !8
  %call = call i64 @strlen(i64 %a1), !dbg !323
  %b2 = load i64, ptr %b, align 8, !dbg !323, !tbaa !8
  %call3 = call i64 @strlen(i64 %b2), !dbg !323
  %ne = icmp ne i64 %call, %call3, !dbg !323
  %ne.i64 = zext i1 %ne to i64, !dbg !323
  %cond = trunc i64 %ne.i64 to i1, !dbg !323
  br i1 %cond, label %then, label %else, !dbg !323

then:                                             ; preds = %entry
  ret i64 0, !dbg !326

else:                                             ; preds = %entry
  br label %merge, !dbg !326

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !327, !tbaa !8
  %call5 = call i64 @strlen(i64 %a4), !dbg !327
  %i = alloca i64, align 8, !dbg !327
  store i64 0, ptr %i, align 8, !dbg !327
  br label %for.cond, !dbg !327

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !327
  %cmp = icmp slt i64 %i6, %call5, !dbg !327
  br i1 %cmp, label %for.body, label %for.end, !dbg !327

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !327, !tbaa !8
  %i8 = load i64, ptr %i, align 8, !dbg !327, !tbaa !8
  %call9 = call i64 @byte_at(i64 %a7, i64 %i8), !dbg !327
  %b10 = load i64, ptr %b, align 8, !dbg !327, !tbaa !8
  %i11 = load i64, ptr %i, align 8, !dbg !327, !tbaa !8
  %call12 = call i64 @byte_at(i64 %b10, i64 %i11), !dbg !327
  %ne13 = icmp ne i64 %call9, %call12, !dbg !327
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !327
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !327
  br i1 %cond15, label %then16, label %else17, !dbg !327

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %i, align 8, !dbg !328
  %i.next = add i64 %i.cur, 1, !dbg !328
  store i64 %i.next, ptr %i, align 8, !dbg !328
  br label %for.cond, !dbg !328

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !329

then16:                                           ; preds = %for.body
  ret i64 0, !dbg !328

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !328

merge18:                                          ; preds = %else17
  br label %for.inc, !dbg !328
}

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

define i64 @resolve_param_type_name(i64 %0) !dbg !330 {
entry:
  %te = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %te, align 8, !dbg !251
  %te1 = load i64, ptr %te, align 8, !dbg !251, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  %tag = and i64 %te1, 255, !dbg !251
  %match.cmp = icmp eq i64 %tag, 0, !dbg !251
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !251

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !333
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !334

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !251
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !335
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !335
  %name = load i64, ptr %field, align 8, !dbg !335
  ret i64 %name, !dbg !335

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !335
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !335

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !335
  %call = call i64 @RefTypeExpr.__field_get_elem(i64 %payload5), !dbg !336
  %inner = alloca i64, align 8, !dbg !336
  store i64 %call, ptr %inner, align 8, !dbg !336
    #dbg_declare(ptr %inner, !332, !DIExpression(), !337)
  %call6 = call i64 @resolve_param_type_name(i64 %call), !dbg !338
  ret i64 %call6, !dbg !338

match.next4:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 1, !dbg !338
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !338

match.arm7:                                       ; preds = %match.next4
  %payload10 = ashr i64 %te1, 8, !dbg !338
  %s.ptr11 = inttoptr i64 %payload10 to ptr, !dbg !339
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !339
  %name13 = load i64, ptr %field12, align 8, !dbg !339
  ret i64 %name13, !dbg !339

match.next9:                                      ; preds = %match.next4
  br label %match.arm14, !dbg !339

match.arm14:                                      ; preds = %match.next9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !333
}

define internal i64 @resolve_param_type_for_abi(i64 %0) !dbg !286 {
entry:
  %te = alloca i64, align 8, !dbg !340
  store i64 %0, ptr %te, align 8, !dbg !340
  %te1 = load i64, ptr %te, align 8, !dbg !340, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !340
  store i64 0, ptr %match.res, align 8, !dbg !340
  %tag = and i64 %te1, 255, !dbg !340
  %match.cmp = icmp eq i64 %tag, 2, !dbg !340
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !340

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !342
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !285

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !340
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !343

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !343
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !343

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !343
  %s.ptr = inttoptr i64 %payload5 to ptr, !dbg !344
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !344
  %name = load i64, ptr %field, align 8, !dbg !344
  ret i64 %name, !dbg !344

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !344
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !344

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %te1, 8, !dbg !344
  %s.ptr10 = inttoptr i64 %payload9 to ptr, !dbg !345
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !345
  %name12 = load i64, ptr %field11, align 8, !dbg !345
  ret i64 %name12, !dbg !345

match.next8:                                      ; preds = %match.next4
  br label %match.arm13, !dbg !345

match.arm13:                                      ; preds = %match.next8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !342
}

declare i64 @LLVMBuildAlloca(i64, i64, i64)

define i64 @codegen_block(i64 %0, i64 %1) !dbg !346 {
entry:
  %ctx = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %ctx, align 8, !dbg !170
  %block = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %block, align 8, !dbg !170
  %last_val = alloca i64, align 8, !dbg !352
  store i64 0, ptr %last_val, align 8, !dbg !352, !tbaa !8
    #dbg_declare(ptr %last_val, !348, !DIExpression(), !353)
  %block1 = load i64, ptr %block, align 8, !dbg !354, !tbaa !8
  %s.ptr = inttoptr i64 %block1 to ptr, !dbg !354
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !354
  %stmts = load i64, ptr %field, align 8, !dbg !354
  %stmts2 = alloca i64, align 8, !dbg !354
  store i64 %stmts, ptr %stmts2, align 8, !dbg !354
    #dbg_declare(ptr %stmts2, !349, !DIExpression(), !355)
  %call = call i64 @List.len(i64 %stmts), !dbg !356
  %stmt_count = alloca i64, align 8, !dbg !356
  store i64 %call, ptr %stmt_count, align 8, !dbg !356
    #dbg_declare(ptr %stmt_count, !350, !DIExpression(), !357)
  %si = alloca i64, align 8, !dbg !358
  store i64 0, ptr %si, align 8, !dbg !358
  br label %for.cond, !dbg !358

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !358
  %cmp = icmp slt i64 %i, %call, !dbg !358
  br i1 %cmp, label %for.body, label %for.end, !dbg !358

for.body:                                         ; preds = %for.cond
  %si3 = load i64, ptr %si, align 8, !dbg !359, !tbaa !8
  %idx = call i64 @List.__index(i64 %stmts, i64 %si3), !dbg !359
  %stmt = alloca i64, align 8, !dbg !359
  store i64 %idx, ptr %stmt, align 8, !dbg !359
    #dbg_declare(ptr %stmt, !351, !DIExpression(), !360)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !8
  %call5 = call i64 @codegen_stmt(i64 %ctx4, i64 %idx), !dbg !361
  store i64 %call5, ptr %last_val, align 8, !dbg !361, !tbaa !8
  br label %for.inc, !dbg !361

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !361
  %i.next = add i64 %i.cur, 1, !dbg !361
  store i64 %i.next, ptr %si, align 8, !dbg !361
  br label %for.cond, !dbg !361

for.end:                                          ; preds = %for.cond
  %last_val6 = load i64, ptr %last_val, align 8, !dbg !362, !tbaa !8
  ret i64 %last_val6, !dbg !362
}

define internal i64 @block_has_terminator(i64 %0) !dbg !218 {
entry:
  %ctx = alloca i64, align 8, !dbg !362
  store i64 %0, ptr %ctx, align 8, !dbg !362
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !363, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !363
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !363
  %builder = load i64, ptr %field, align 8, !dbg !363
  %call = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !363
  %bb = alloca i64, align 8, !dbg !363
  store i64 %call, ptr %bb, align 8, !dbg !363
    #dbg_declare(ptr %bb, !220, !DIExpression(), !364)
  %eq = icmp eq i64 %call, 0, !dbg !363
  %eq.i64 = zext i1 %eq to i64, !dbg !363
  %cond = trunc i64 %eq.i64 to i1, !dbg !363
  br i1 %cond, label %then, label %else, !dbg !363

then:                                             ; preds = %entry
  ret i64 0, !dbg !365

else:                                             ; preds = %entry
  br label %merge, !dbg !365

merge:                                            ; preds = %else
  %call2 = call i64 @LLVMGetBasicBlockTerminator(i64 %call), !dbg !366
  %term = alloca i64, align 8, !dbg !366
  store i64 %call2, ptr %term, align 8, !dbg !366
    #dbg_declare(ptr %term, !221, !DIExpression(), !367)
  %ne = icmp ne i64 %call2, 0, !dbg !217
  %ne.i64 = zext i1 %ne to i64, !dbg !217
  ret i64 %ne.i64, !dbg !217
}

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @RefTypeExpr.__field_get_elem(i64)

define i64 @resolve_type_expr_to_llvm(i64 %0, i64 %1) !dbg !341 {
entry:
  %ctx = alloca i64, align 8, !dbg !334
  store i64 %0, ptr %ctx, align 8, !dbg !334
  %te = alloca i64, align 8, !dbg !334
  store i64 %1, ptr %te, align 8, !dbg !334
  %te1 = load i64, ptr %te, align 8, !dbg !334, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !334
  store i64 0, ptr %match.res, align 8, !dbg !334
  %tag = and i64 %te1, 255, !dbg !334
  %match.cmp = icmp eq i64 %tag, 2, !dbg !334
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !334

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !368
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !340, !tbaa !8
  %call35 = call i64 @codegen_target_ty_size(i64 %ctx34), !dbg !340
  ret i64 %call35, !dbg !340

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !334
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !8
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !369
  %ty_ptr = load i64, ptr %field, align 8, !dbg !369
  ret i64 %ty_ptr, !dbg !369

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 3, !dbg !369
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !369

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %te1, 8, !dbg !369
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !370, !tbaa !8
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !370
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 13, !dbg !370
  %ty_ptr10 = load i64, ptr %field9, align 8, !dbg !370
  ret i64 %ty_ptr10, !dbg !370

match.next5:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 1, !dbg !370
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !370

match.arm11:                                      ; preds = %match.next5
  %payload14 = ashr i64 %te1, 8, !dbg !370
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !371, !tbaa !8
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !371
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 13, !dbg !371
  %ty_ptr18 = load i64, ptr %field17, align 8, !dbg !371
  ret i64 %ty_ptr18, !dbg !371

match.next13:                                     ; preds = %match.next5
  %match.cmp20 = icmp eq i64 %tag, 0, !dbg !371
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !371

match.arm19:                                      ; preds = %match.next13
  %payload22 = ashr i64 %te1, 8, !dbg !371
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !371
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !371
  %name = load i64, ptr %field24, align 8, !dbg !371
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !371
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !371
  %strne = zext i1 %strne.cmp to i64, !dbg !371
  %cond = trunc i64 %strne to i1, !dbg !371
  br i1 %cond, label %then, label %else, !dbg !371

match.next21:                                     ; preds = %match.next13
  br label %match.arm31, !dbg !372

then:                                             ; preds = %match.arm19
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !373, !tbaa !8
  %s.ptr26 = inttoptr i64 %payload22 to ptr, !dbg !373
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !373
  %name28 = load i64, ptr %field27, align 8, !dbg !373
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx25, i64 %name28), !dbg !373
  ret i64 %call, !dbg !373

else:                                             ; preds = %match.arm19
  br label %merge, !dbg !373

merge:                                            ; preds = %else
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !372, !tbaa !8
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !372
  ret i64 %call30, !dbg !372

match.arm31:                                      ; preds = %match.next21
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !368, !tbaa !8
  %call33 = call i64 @codegen_target_ty_size(i64 %ctx32), !dbg !368
  ret i64 %call33, !dbg !368
}

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define i64 @pre_register_fn_types(i64 %0, i64 %1) !dbg !374 {
entry:
  %ctx = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %ctx, align 8, !dbg !284
  %decls = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %decls, align 8, !dbg !284
  %call = call i64 @abi_is_typed(), !dbg !284
  %eq = icmp eq i64 %call, 0, !dbg !284
  %eq.i64 = zext i1 %eq to i64, !dbg !284
  %cond = trunc i64 %eq.i64 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  ret i64 0, !dbg !387

else:                                             ; preds = %entry
  br label %merge, !dbg !387

merge:                                            ; preds = %else
  %decls1 = load i64, ptr %decls, align 8, !dbg !388, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !388
  %n = alloca i64, align 8, !dbg !388
  store i64 %tlen, ptr %n, align 8, !dbg !388
    #dbg_declare(ptr %n, !376, !DIExpression(), !389)
  %i = alloca i64, align 8, !dbg !390
  store i64 0, ptr %i, align 8, !dbg !390
  br label %for.cond, !dbg !390

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !390
  %cmp = icmp slt i64 %i2, %tlen, !dbg !390
  br i1 %cmp, label %for.body, label %for.end, !dbg !390

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !391, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !391, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %decls3, i64 %i4), !dbg !391
  %decl = alloca i64, align 8, !dbg !391
  store i64 %tget, ptr %decl, align 8, !dbg !391
    #dbg_declare(ptr %decl, !377, !DIExpression(), !392)
  %match.res = alloca i64, align 8, !dbg !391
  store i64 0, ptr %match.res, align 8, !dbg !391
  %tag = and i64 %tget, 255, !dbg !391
  %match.cmp = icmp eq i64 %tag, 0, !dbg !391
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !391

for.inc:                                          ; preds = %match.end
  %i.cur69 = load i64, ptr %i, align 8, !dbg !393
  %i.next70 = add i64 %i.cur69, 1, !dbg !393
  store i64 %i.next70, ptr %i, align 8, !dbg !393
  br label %for.cond, !dbg !393

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !393

match.end:                                        ; preds = %match.arm68, %for.end52, %for.end29, %merge11
  %match.val = load i64, ptr %match.res, align 8, !dbg !393
  br label %for.inc, !dbg !393

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %tget, 8, !dbg !391
  %fn_name = alloca i64, align 8, !dbg !394
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !394
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !394
  %name = load i64, ptr %field, align 8, !dbg !394
  store i64 %name, ptr %fn_name, align 8, !dbg !394, !tbaa !8
    #dbg_declare(ptr %fn_name, !378, !DIExpression(), !395)
  %fn_name5 = load i64, ptr %fn_name, align 8, !dbg !394, !tbaa !8
  %streq = call i64 @str_eq(i64 %fn_name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !394
  %and.l = trunc i64 %streq to i1, !dbg !394
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !394

match.next:                                       ; preds = %for.body
  %match.cmp19 = icmp eq i64 %tag, 6, !dbg !396
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !396

and.rhs:                                          ; preds = %match.arm
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !394, !tbaa !8
  %call7 = call i64 @codegen_target_is_bare_metal(i64 %ctx6), !dbg !394
  %not.cmp = icmp eq i64 %call7, 0, !dbg !394
  %not = zext i1 %not.cmp to i64, !dbg !394
  %and.r = trunc i64 %not to i1, !dbg !394
  br label %and.merge, !dbg !394

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %not, %and.rhs ], !dbg !394
  %cond8 = trunc i64 %and to i1, !dbg !394
  br i1 %cond8, label %then9, label %else10, !dbg !394

then9:                                            ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !396, !tbaa !8
  br label %merge11, !dbg !396

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !396

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), %then9 ], [ 0, %else10 ], !dbg !396
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !8
  %fn_name13 = load i64, ptr %fn_name, align 8, !dbg !396, !tbaa !8
  %call14 = call i64 @build_and_register_typed_fn_type(i64 %ctx12, i64 %fn_name13, i64 %payload), !dbg !396
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !8
  %fn_name16 = load i64, ptr %fn_name, align 8, !dbg !396, !tbaa !8
  %call17 = call i64 @register_fn_param_types(i64 %ctx15, i64 %fn_name16, i64 %payload), !dbg !396
  store i64 %call17, ptr %match.res, align 8, !dbg !396
  br label %match.end, !dbg !396

match.arm18:                                      ; preds = %match.next
  %payload21 = ashr i64 %tget, 8, !dbg !396
  %s.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !397
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !397
  %methods = load i64, ptr %field23, align 8, !dbg !397
  %methods24 = alloca i64, align 8, !dbg !397
  store i64 %methods, ptr %methods24, align 8, !dbg !397
    #dbg_declare(ptr %methods24, !379, !DIExpression(), !398)
  %call25 = call i64 @List.len(i64 %methods), !dbg !399
  %mi = alloca i64, align 8, !dbg !399
  store i64 0, ptr %mi, align 8, !dbg !399
  br label %for.cond26, !dbg !399

match.next20:                                     ; preds = %match.next
  %match.cmp42 = icmp eq i64 %tag, 1, !dbg !400
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !400

for.cond26:                                       ; preds = %for.inc28, %match.arm18
  %i30 = load i64, ptr %mi, align 8, !dbg !399
  %cmp31 = icmp slt i64 %i30, %call25, !dbg !399
  br i1 %cmp31, label %for.body27, label %for.end29, !dbg !399

for.body27:                                       ; preds = %for.cond26
  %mi32 = load i64, ptr %mi, align 8, !dbg !401, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods, i64 %mi32), !dbg !401
  %m = alloca i64, align 8, !dbg !401
  store i64 %idx, ptr %m, align 8, !dbg !401
    #dbg_declare(ptr %m, !380, !DIExpression(), !402)
  %call33 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !403
  %m_name = alloca i64, align 8, !dbg !403
  store i64 %call33, ptr %m_name, align 8, !dbg !403
    #dbg_declare(ptr %m_name, !381, !DIExpression(), !404)
  %s.ptr34 = inttoptr i64 %payload21 to ptr, !dbg !400
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !400
  %type_name = load i64, ptr %field35, align 8, !dbg !400
  %call36 = call i64 @vela_str_concat3(i64 %type_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call33), !dbg !400
  %method_name = alloca i64, align 8, !dbg !400
  store i64 %call36, ptr %method_name, align 8, !dbg !400
    #dbg_declare(ptr %method_name, !382, !DIExpression(), !405)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !8
  %call38 = call i64 @build_and_register_typed_fn_type(i64 %ctx37, i64 %call36, i64 %idx), !dbg !400
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !8
  %call40 = call i64 @register_fn_param_types(i64 %ctx39, i64 %call36, i64 %idx), !dbg !400
  br label %for.inc28, !dbg !400

for.inc28:                                        ; preds = %for.body27
  %i.cur = load i64, ptr %mi, align 8, !dbg !400
  %i.next = add i64 %i.cur, 1, !dbg !400
  store i64 %i.next, ptr %mi, align 8, !dbg !400
  br label %for.cond26, !dbg !400

for.end29:                                        ; preds = %for.cond26
  br label %match.end, !dbg !400

match.arm41:                                      ; preds = %match.next20
  %payload44 = ashr i64 %tget, 8, !dbg !400
  %s.ptr45 = inttoptr i64 %payload44 to ptr, !dbg !406
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 5, !dbg !406
  %methods47 = load i64, ptr %field46, align 8, !dbg !406
  %smethods = alloca i64, align 8, !dbg !406
  store i64 %methods47, ptr %smethods, align 8, !dbg !406
    #dbg_declare(ptr %smethods, !383, !DIExpression(), !407)
  %call48 = call i64 @List.len(i64 %methods47), !dbg !408
  %smi = alloca i64, align 8, !dbg !408
  store i64 0, ptr %smi, align 8, !dbg !408
  br label %for.cond49, !dbg !408

match.next43:                                     ; preds = %match.next20
  br label %match.arm68, !dbg !393

for.cond49:                                       ; preds = %for.inc51, %match.arm41
  %i53 = load i64, ptr %smi, align 8, !dbg !408
  %cmp54 = icmp slt i64 %i53, %call48, !dbg !408
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !408

for.body50:                                       ; preds = %for.cond49
  %smi55 = load i64, ptr %smi, align 8, !dbg !409, !tbaa !8
  %idx56 = call i64 @List.__index(i64 %methods47, i64 %smi55), !dbg !409
  %sm = alloca i64, align 8, !dbg !409
  store i64 %idx56, ptr %sm, align 8, !dbg !409
    #dbg_declare(ptr %sm, !384, !DIExpression(), !410)
  %call57 = call i64 @FnDecl.__field_get_name(i64 %idx56), !dbg !411
  %sm_name = alloca i64, align 8, !dbg !411
  store i64 %call57, ptr %sm_name, align 8, !dbg !411
    #dbg_declare(ptr %sm_name, !385, !DIExpression(), !412)
  %s.ptr58 = inttoptr i64 %payload44 to ptr, !dbg !393
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !393
  %name60 = load i64, ptr %field59, align 8, !dbg !393
  %call61 = call i64 @vela_str_concat3(i64 %name60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call57), !dbg !393
  %smethod_name = alloca i64, align 8, !dbg !393
  store i64 %call61, ptr %smethod_name, align 8, !dbg !393
    #dbg_declare(ptr %smethod_name, !386, !DIExpression(), !413)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !8
  %call63 = call i64 @build_and_register_typed_fn_type(i64 %ctx62, i64 %call61, i64 %idx56), !dbg !393
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !8
  %call65 = call i64 @register_fn_param_types(i64 %ctx64, i64 %call61, i64 %idx56), !dbg !393
  br label %for.inc51, !dbg !393

for.inc51:                                        ; preds = %for.body50
  %i.cur66 = load i64, ptr %smi, align 8, !dbg !393
  %i.next67 = add i64 %i.cur66, 1, !dbg !393
  store i64 %i.next67, ptr %smi, align 8, !dbg !393
  br label %for.cond49, !dbg !393

for.end52:                                        ; preds = %for.cond49
  br label %match.end, !dbg !393

match.arm68:                                      ; preds = %match.next43
  br label %match.end, !dbg !393
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @register_fn_param_types(i64 %0, i64 %1, i64 %2) !dbg !414 {
entry:
  %ctx = alloca i64, align 8, !dbg !393
  store i64 %0, ptr %ctx, align 8, !dbg !393
  %fn_name = alloca i64, align 8, !dbg !393
  store i64 %1, ptr %fn_name, align 8, !dbg !393
  %d = alloca i64, align 8, !dbg !393
  store i64 %2, ptr %d, align 8, !dbg !393
  %d1 = load i64, ptr %d, align 8, !dbg !423, !tbaa !8
  %call = call i64 @ret_ty_name(i64 %d1), !dbg !423
  %fn_ret = alloca i64, align 8, !dbg !423
  store i64 %call, ptr %fn_ret, align 8, !dbg !423
    #dbg_declare(ptr %fn_ret, !416, !DIExpression(), !424)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !423
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !423
  %strne = zext i1 %strne.cmp to i64, !dbg !423
  %cond = trunc i64 %strne to i1, !dbg !423
  br i1 %cond, label %then, label %else, !dbg !423

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !423, !tbaa !8
  %fn_name3 = load i64, ptr %fn_name, align 8, !dbg !423, !tbaa !8
  %call4 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx2, i64 %fn_name3, i64 %call), !dbg !423
  %d5 = load i64, ptr %d, align 8, !dbg !425, !tbaa !8
  %s.ptr = inttoptr i64 %d5 to ptr, !dbg !425
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !425
  %ret_type = load i64, ptr %field, align 8, !dbg !425
  %call6 = call i64 @extract_list_elem_type_annotation(i64 %ret_type), !dbg !425
  %ret_elem_t = alloca i64, align 8, !dbg !425
  store i64 %call6, ptr %ret_elem_t, align 8, !dbg !425
    #dbg_declare(ptr %ret_elem_t, !417, !DIExpression(), !426)
  %streq7 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !425
  %strne.cmp8 = icmp eq i64 %streq7, 0, !dbg !425
  %strne9 = zext i1 %strne.cmp8 to i64, !dbg !425
  %cond10 = trunc i64 %strne9 to i1, !dbg !425
  br i1 %cond10, label %then11, label %else12, !dbg !425

else:                                             ; preds = %entry
  br label %merge, !dbg !425

merge:                                            ; preds = %else, %merge13
  %ifval17 = phi i64 [ %ifval, %merge13 ], [ 0, %else ], !dbg !425
  %d18 = load i64, ptr %d, align 8, !dbg !427, !tbaa !8
  %s.ptr19 = inttoptr i64 %d18 to ptr, !dbg !427
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !427
  %params = load i64, ptr %field20, align 8, !dbg !427
  %params21 = alloca i64, align 8, !dbg !427
  store i64 %params, ptr %params21, align 8, !dbg !427
    #dbg_declare(ptr %params21, !418, !DIExpression(), !428)
  %call22 = call i64 @List.len(i64 %params), !dbg !429
  %pc = alloca i64, align 8, !dbg !429
  store i64 %call22, ptr %pc, align 8, !dbg !429
    #dbg_declare(ptr %pc, !419, !DIExpression(), !430)
  %pi = alloca i64, align 8, !dbg !431
  store i64 0, ptr %pi, align 8, !dbg !431
  br label %for.cond, !dbg !431

then11:                                           ; preds = %then
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !8
  %fn_name15 = load i64, ptr %fn_name, align 8, !dbg !425, !tbaa !8
  %call16 = call i64 @set_fn_ret_list_elem_type(i64 %ctx14, i64 %fn_name15, i64 %call6), !dbg !425
  br label %merge13, !dbg !425

else12:                                           ; preds = %then
  br label %merge13, !dbg !425

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call16, %then11 ], [ 0, %else12 ], !dbg !425
  br label %merge, !dbg !425

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !431
  %cmp = icmp slt i64 %i, %call22, !dbg !431
  br i1 %cmp, label %for.body, label %for.end, !dbg !431

for.body:                                         ; preds = %for.cond
  %pi23 = load i64, ptr %pi, align 8, !dbg !432, !tbaa !8
  %idx = call i64 @List.__index(i64 %params, i64 %pi23), !dbg !432
  %call24 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !432
  %pte = alloca i64, align 8, !dbg !432
  store i64 %call24, ptr %pte, align 8, !dbg !432
    #dbg_declare(ptr %pte, !420, !DIExpression(), !433)
  %call25 = call i64 @resolve_param_type_for_abi(i64 %call24), !dbg !434
  %pname = alloca i64, align 8, !dbg !434
  store i64 %call25, ptr %pname, align 8, !dbg !434
    #dbg_declare(ptr %pname, !421, !DIExpression(), !435)
  %streq26 = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !434
  %strne.cmp27 = icmp eq i64 %streq26, 0, !dbg !434
  %strne28 = zext i1 %strne.cmp27 to i64, !dbg !434
  %cond29 = trunc i64 %strne28 to i1, !dbg !434
  br i1 %cond29, label %then30, label %else31, !dbg !434

for.inc:                                          ; preds = %merge32
  %i.cur = load i64, ptr %pi, align 8, !dbg !436
  %i.next = add i64 %i.cur, 1, !dbg !436
  store i64 %i.next, ptr %pi, align 8, !dbg !436
  br label %for.cond, !dbg !436

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !436

then30:                                           ; preds = %for.body
  %fn_name33 = load i64, ptr %fn_name, align 8, !dbg !436, !tbaa !8
  %pi34 = load i64, ptr %pi, align 8, !dbg !436, !tbaa !8
  %call35 = call i64 @digit_str(i64 %pi34), !dbg !436
  %call36 = call i64 @vela_str_concat3(i64 %fn_name33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call35), !dbg !436
  %key = alloca i64, align 8, !dbg !436
  store i64 %call36, ptr %key, align 8, !dbg !436
    #dbg_declare(ptr %key, !422, !DIExpression(), !437)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !436, !tbaa !8
  %call38 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx37, i64 %call36, i64 %call25), !dbg !436
  br label %merge32, !dbg !436

else31:                                           ; preds = %for.body
  br label %merge32, !dbg !436

merge32:                                          ; preds = %else31, %then30
  %ifval39 = phi i64 [ %call38, %then30 ], [ 0, %else31 ], !dbg !436
  br label %for.inc, !dbg !436
}

declare i64 @FnDecl.__field_get_name(i64)

define i64 @digit_str(i64 %0) !dbg !161 {
entry:
  %n = alloca i64, align 8, !dbg !436
  store i64 %0, ptr %n, align 8, !dbg !436
  %n1 = load i64, ptr %n, align 8, !dbg !436, !tbaa !8
  %eq = icmp eq i64 %n1, 0, !dbg !436
  %eq.i64 = zext i1 %eq to i64, !dbg !436
  %cond = trunc i64 %eq.i64 to i1, !dbg !436
  br i1 %cond, label %then, label %else, !dbg !436

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !438

else:                                             ; preds = %entry
  br label %merge, !dbg !438

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !438, !tbaa !8
  %eq3 = icmp eq i64 %n2, 1, !dbg !438
  %eq.i644 = zext i1 %eq3 to i64, !dbg !438
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !438
  br i1 %cond5, label %then6, label %else7, !dbg !438

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !439

else7:                                            ; preds = %merge
  br label %merge8, !dbg !439

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !439, !tbaa !8
  %eq10 = icmp eq i64 %n9, 2, !dbg !439
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !439
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !439
  br i1 %cond12, label %then13, label %else14, !dbg !439

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !440

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !440

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !440, !tbaa !8
  %eq17 = icmp eq i64 %n16, 3, !dbg !440
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !440
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !440
  br i1 %cond19, label %then20, label %else21, !dbg !440

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !441

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !441

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !441, !tbaa !8
  %eq24 = icmp eq i64 %n23, 4, !dbg !441
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !441
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !441
  br i1 %cond26, label %then27, label %else28, !dbg !441

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !442

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !442

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !442, !tbaa !8
  %eq31 = icmp eq i64 %n30, 5, !dbg !442
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !442
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !442
  br i1 %cond33, label %then34, label %else35, !dbg !442

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !443

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !443

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !443, !tbaa !8
  %eq38 = icmp eq i64 %n37, 6, !dbg !443
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !443
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !443
  br i1 %cond40, label %then41, label %else42, !dbg !443

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !444

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !444

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !444, !tbaa !8
  %eq45 = icmp eq i64 %n44, 7, !dbg !444
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !444
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !444
  br i1 %cond47, label %then48, label %else49, !dbg !444

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !445

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !445

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !445, !tbaa !8
  %eq52 = icmp eq i64 %n51, 8, !dbg !445
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !445
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !445
  br i1 %cond54, label %then55, label %else56, !dbg !445

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !446

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !446

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !446, !tbaa !8
  %eq59 = icmp eq i64 %n58, 9, !dbg !446
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !446
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !446
  br i1 %cond61, label %then62, label %else63, !dbg !446

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !447

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !447

merge64:                                          ; preds = %else63
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !160
}

define i64 @pre_register_trait(i64 %0, i64 %1) !dbg !171 {
entry:
  %ctx = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %ctx, align 8, !dbg !168
  %d = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %d, align 8, !dbg !168
  %d1 = load i64, ptr %d, align 8, !dbg !448, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !448
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !448
  %methods = load i64, ptr %field, align 8, !dbg !448
  %methods2 = alloca i64, align 8, !dbg !448
  store i64 %methods, ptr %methods2, align 8, !dbg !448
    #dbg_declare(ptr %methods2, !173, !DIExpression(), !449)
  %call = call i64 @List.len(i64 %methods), !dbg !450
  %n = alloca i64, align 8, !dbg !450
  store i64 %call, ptr %n, align 8, !dbg !450
    #dbg_declare(ptr %n, !174, !DIExpression(), !451)
  %i = alloca i64, align 8, !dbg !452
  store i64 0, ptr %i, align 8, !dbg !452
  br label %for.cond, !dbg !452

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !452
  %cmp = icmp slt i64 %i3, %call, !dbg !452
  br i1 %cmp, label %for.body, label %for.end, !dbg !452

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !453, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods, i64 %i4), !dbg !453
  %m = alloca i64, align 8, !dbg !453
  store i64 %idx, ptr %m, align 8, !dbg !453
    #dbg_declare(ptr %m, !175, !DIExpression(), !454)
  %call5 = call i64 @FnDecl.__field_get_params(i64 %idx), !dbg !455
  %m_params = alloca i64, align 8, !dbg !455
  store i64 %call5, ptr %m_params, align 8, !dbg !455
    #dbg_declare(ptr %m_params, !176, !DIExpression(), !456)
  %call6 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !457
  %m_name = alloca i64, align 8, !dbg !457
  store i64 %call6, ptr %m_name, align 8, !dbg !457
    #dbg_declare(ptr %m_name, !177, !DIExpression(), !458)
  %call7 = call i64 @List.len(i64 %call5), !dbg !170
  %param_count = alloca i64, align 8, !dbg !170
  store i64 %call7, ptr %param_count, align 8, !dbg !170
    #dbg_declare(ptr %param_count, !178, !DIExpression(), !459)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !170, !tbaa !8
  %d9 = load i64, ptr %d, align 8, !dbg !170, !tbaa !8
  %s.ptr10 = inttoptr i64 %d9 to ptr, !dbg !170
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !170
  %name = load i64, ptr %field11, align 8, !dbg !170
  %call12 = call i64 @CodegenCtx.register_trait_method(i64 %ctx8, i64 %name, i64 %call6, i64 %call7), !dbg !170
  br label %for.inc, !dbg !170

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !170
  %i.next = add i64 %i.cur, 1, !dbg !170
  store i64 %i.next, ptr %i, align 8, !dbg !170
  br label %for.cond, !dbg !170

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !170
}

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @CodegenCtx.register_trait_method(i64, i64, i64, i64)

declare i64 @codegen_stmt(i64, i64)

define internal i64 @__decl_str_starts_with(i64 %0, i64 %1) !dbg !460 {
entry:
  %s = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %s, align 8, !dbg !329
  %prefix = alloca i64, align 8, !dbg !329
  store i64 %1, ptr %prefix, align 8, !dbg !329
  %s1 = load i64, ptr %s, align 8, !dbg !464, !tbaa !8
  %call = call i64 @strlen(i64 %s1), !dbg !464
  %slen = alloca i64, align 8, !dbg !464
  store i64 %call, ptr %slen, align 8, !dbg !464
    #dbg_declare(ptr %slen, !462, !DIExpression(), !465)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !466, !tbaa !8
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !466
  %plen = alloca i64, align 8, !dbg !466
  store i64 %call3, ptr %plen, align 8, !dbg !466
    #dbg_declare(ptr %plen, !463, !DIExpression(), !467)
  %lt = icmp slt i64 %call, %call3, !dbg !466
  %lt.i64 = zext i1 %lt to i64, !dbg !466
  %cond = trunc i64 %lt.i64 to i1, !dbg !466
  br i1 %cond, label %then, label %else, !dbg !466

then:                                             ; preds = %entry
  ret i64 0, !dbg !468

else:                                             ; preds = %entry
  br label %merge, !dbg !468

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !469
  store i64 0, ptr %i, align 8, !dbg !469
  br label %for.cond, !dbg !469

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !469
  %cmp = icmp slt i64 %i4, %call3, !dbg !469
  br i1 %cmp, label %for.body, label %for.end, !dbg !469

for.body:                                         ; preds = %for.cond
  %s5 = load i64, ptr %s, align 8, !dbg !469, !tbaa !8
  %i6 = load i64, ptr %i, align 8, !dbg !469, !tbaa !8
  %call7 = call i64 @byte_at(i64 %s5, i64 %i6), !dbg !469
  %prefix8 = load i64, ptr %prefix, align 8, !dbg !469, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !469, !tbaa !8
  %call10 = call i64 @byte_at(i64 %prefix8, i64 %i9), !dbg !469
  %ne = icmp ne i64 %call7, %call10, !dbg !469
  %ne.i64 = zext i1 %ne to i64, !dbg !469
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !469
  br i1 %cond11, label %then12, label %else13, !dbg !469

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !470
  %i.next = add i64 %i.cur, 1, !dbg !470
  store i64 %i.next, ptr %i, align 8, !dbg !470
  br label %for.cond, !dbg !470

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !471

then12:                                           ; preds = %for.body
  ret i64 0, !dbg !470

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !470

merge14:                                          ; preds = %else13
  br label %for.inc, !dbg !470
}

define internal i64 @__decl_str_after_colon(i64 %0) !dbg !294 {
entry:
  %s = alloca i64, align 8, !dbg !471
  store i64 %0, ptr %s, align 8, !dbg !471
  %s1 = load i64, ptr %s, align 8, !dbg !472, !tbaa !8
  %call = call i64 @strlen(i64 %s1), !dbg !472
  %slen = alloca i64, align 8, !dbg !472
  store i64 %call, ptr %slen, align 8, !dbg !472
    #dbg_declare(ptr %slen, !296, !DIExpression(), !473)
  %i = alloca i64, align 8, !dbg !474
  store i64 0, ptr %i, align 8, !dbg !474
  br label %for.cond, !dbg !474

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !474
  %cmp = icmp slt i64 %i2, %call, !dbg !474
  br i1 %cmp, label %for.body, label %for.end, !dbg !474

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !474, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !474, !tbaa !8
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !474
  %eq = icmp eq i64 %call5, 58, !dbg !474
  %eq.i64 = zext i1 %eq to i64, !dbg !474
  %cond = trunc i64 %eq.i64 to i1, !dbg !474
  br i1 %cond, label %then, label %else, !dbg !474

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !475
  %i.next = add i64 %i.cur, 1, !dbg !475
  store i64 %i.next, ptr %i, align 8, !dbg !475
  br label %for.cond, !dbg !475

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !293

then:                                             ; preds = %for.body
  %s6 = load i64, ptr %s, align 8, !dbg !475, !tbaa !8
  %i7 = load i64, ptr %i, align 8, !dbg !475, !tbaa !8
  %add = add i64 %i7, 1, !dbg !475
  %call8 = call i64 @__vela_substr_after(i64 %s6, i64 %add), !dbg !475
  ret i64 %call8, !dbg !475

else:                                             ; preds = %for.body
  br label %merge, !dbg !475

merge:                                            ; preds = %else
  br label %for.inc, !dbg !475
}

define internal i64 @platform_spec_matches(i64 %0, i64 %1) !dbg !476 {
entry:
  %triple = alloca i64, align 8, !dbg !306
  store i64 %0, ptr %triple, align 8, !dbg !306
  %spec = alloca i64, align 8, !dbg !306
  store i64 %1, ptr %spec, align 8, !dbg !306
  %spec1 = load i64, ptr %spec, align 8, !dbg !486, !tbaa !8
  %call = call i64 @strlen(i64 %spec1), !dbg !486
  %slen = alloca i64, align 8, !dbg !486
  store i64 %call, ptr %slen, align 8, !dbg !486
    #dbg_declare(ptr %slen, !478, !DIExpression(), !487)
  %eq = icmp eq i64 %call, 0, !dbg !486
  %eq.i64 = zext i1 %eq to i64, !dbg !486
  %cond = trunc i64 %eq.i64 to i1, !dbg !486
  br i1 %cond, label %then, label %else, !dbg !486

then:                                             ; preds = %entry
  ret i64 0, !dbg !488

else:                                             ; preds = %entry
  br label %merge, !dbg !488

merge:                                            ; preds = %else
  %plat_os = alloca i64, align 8, !dbg !489
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), ptr %plat_os, align 8, !dbg !489, !tbaa !8
    #dbg_declare(ptr %plat_os, !479, !DIExpression(), !490)
  %plat_arch = alloca i64, align 8, !dbg !491
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %plat_arch, align 8, !dbg !491, !tbaa !8
    #dbg_declare(ptr %plat_arch, !480, !DIExpression(), !492)
  %i = alloca i64, align 8, !dbg !493
  store i64 0, ptr %i, align 8, !dbg !493, !tbaa !8
    #dbg_declare(ptr %i, !481, !DIExpression(), !494)
  br label %while.cond, !dbg !495

while.cond:                                       ; preds = %merge73, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !495, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !495
  %lt.i64 = zext i1 %lt to i64, !dbg !495
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !495
  br i1 %cond3, label %while.body, label %while.end, !dbg !495

while.body:                                       ; preds = %while.cond
  %key_start = alloca i64, align 8, !dbg !496
  %i4 = load i64, ptr %i, align 8, !dbg !496, !tbaa !8
  store i64 %i4, ptr %key_start, align 8, !dbg !496, !tbaa !8
    #dbg_declare(ptr %key_start, !482, !DIExpression(), !497)
  br label %while.cond5, !dbg !498

while.end:                                        ; preds = %while.cond
  %plat_os75 = load i64, ptr %plat_os, align 8, !dbg !499, !tbaa !8
  %call76 = call i64 @strlen(i64 %plat_os75), !dbg !499
  %gt = icmp sgt i64 %call76, 0, !dbg !499
  %gt.i64 = zext i1 %gt to i64, !dbg !499
  %cond77 = trunc i64 %gt.i64 to i1, !dbg !499
  br i1 %cond77, label %then78, label %else79, !dbg !499

while.cond5:                                      ; preds = %while.body6, %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !498, !tbaa !8
  %lt9 = icmp slt i64 %i8, %call, !dbg !498
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !498
  %and.l = trunc i64 %lt.i6410 to i1, !dbg !498
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !498

while.body6:                                      ; preds = %and.merge
  %i15 = load i64, ptr %i, align 8, !dbg !500, !tbaa !8
  %add = add i64 %i15, 1, !dbg !500
  store i64 %add, ptr %i, align 8, !dbg !500, !tbaa !8
  br label %while.cond5, !dbg !500

while.end7:                                       ; preds = %and.merge
  %spec16 = load i64, ptr %spec, align 8, !dbg !501, !tbaa !8
  %key_start17 = load i64, ptr %key_start, align 8, !dbg !501, !tbaa !8
  %i18 = load i64, ptr %i, align 8, !dbg !501, !tbaa !8
  %call19 = call i64 @__decl_substr(i64 %spec16, i64 %key_start17, i64 %i18), !dbg !501
  %key = alloca i64, align 8, !dbg !501
  store i64 %call19, ptr %key, align 8, !dbg !501
    #dbg_declare(ptr %key, !483, !DIExpression(), !502)
  %i20 = load i64, ptr %i, align 8, !dbg !501, !tbaa !8
  %lt21 = icmp slt i64 %i20, %call, !dbg !501
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !501
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !501
  br i1 %cond23, label %then24, label %else25, !dbg !501

and.rhs:                                          ; preds = %while.cond5
  %spec11 = load i64, ptr %spec, align 8, !dbg !498, !tbaa !8
  %i12 = load i64, ptr %i, align 8, !dbg !498, !tbaa !8
  %call13 = call i64 @byte_at(i64 %spec11, i64 %i12), !dbg !498
  %ne = icmp ne i64 %call13, 61, !dbg !498
  %ne.i64 = zext i1 %ne to i64, !dbg !498
  %and.r = trunc i64 %ne.i64 to i1, !dbg !498
  br label %and.merge, !dbg !498

and.merge:                                        ; preds = %and.rhs, %while.cond5
  %and = phi i64 [ 0, %while.cond5 ], [ %ne.i64, %and.rhs ], !dbg !498
  %cond14 = trunc i64 %and to i1, !dbg !498
  br i1 %cond14, label %while.body6, label %while.end7, !dbg !498

then24:                                           ; preds = %while.end7
  %i27 = load i64, ptr %i, align 8, !dbg !503, !tbaa !8
  %add28 = add i64 %i27, 1, !dbg !503
  store i64 %add28, ptr %i, align 8, !dbg !503, !tbaa !8
  br label %merge26, !dbg !503

else25:                                           ; preds = %while.end7
  br label %merge26, !dbg !503

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ %add28, %then24 ], [ 0, %else25 ], !dbg !503
  %val_start = alloca i64, align 8, !dbg !504
  %i29 = load i64, ptr %i, align 8, !dbg !504, !tbaa !8
  store i64 %i29, ptr %val_start, align 8, !dbg !504, !tbaa !8
    #dbg_declare(ptr %val_start, !484, !DIExpression(), !505)
  br label %while.cond30, !dbg !506

while.cond30:                                     ; preds = %while.body31, %merge26
  %i33 = load i64, ptr %i, align 8, !dbg !506, !tbaa !8
  %lt34 = icmp slt i64 %i33, %call, !dbg !506
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !506
  %and.l36 = trunc i64 %lt.i6435 to i1, !dbg !506
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !506

while.body31:                                     ; preds = %and.merge38
  %i47 = load i64, ptr %i, align 8, !dbg !507, !tbaa !8
  %add48 = add i64 %i47, 1, !dbg !507
  store i64 %add48, ptr %i, align 8, !dbg !507, !tbaa !8
  br label %while.cond30, !dbg !507

while.end32:                                      ; preds = %and.merge38
  %spec49 = load i64, ptr %spec, align 8, !dbg !508, !tbaa !8
  %val_start50 = load i64, ptr %val_start, align 8, !dbg !508, !tbaa !8
  %i51 = load i64, ptr %i, align 8, !dbg !508, !tbaa !8
  %call52 = call i64 @__decl_substr(i64 %spec49, i64 %val_start50, i64 %i51), !dbg !508
  %val = alloca i64, align 8, !dbg !508
  store i64 %call52, ptr %val, align 8, !dbg !508
    #dbg_declare(ptr %val, !485, !DIExpression(), !509)
  %i53 = load i64, ptr %i, align 8, !dbg !508, !tbaa !8
  %lt54 = icmp slt i64 %i53, %call, !dbg !508
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !508
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !508
  br i1 %cond56, label %then57, label %else58, !dbg !508

and.rhs37:                                        ; preds = %while.cond30
  %spec39 = load i64, ptr %spec, align 8, !dbg !506, !tbaa !8
  %i40 = load i64, ptr %i, align 8, !dbg !506, !tbaa !8
  %call41 = call i64 @byte_at(i64 %spec39, i64 %i40), !dbg !506
  %ne42 = icmp ne i64 %call41, 44, !dbg !506
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !506
  %and.r44 = trunc i64 %ne.i6443 to i1, !dbg !506
  br label %and.merge38, !dbg !506

and.merge38:                                      ; preds = %and.rhs37, %while.cond30
  %and45 = phi i64 [ 0, %while.cond30 ], [ %ne.i6443, %and.rhs37 ], !dbg !506
  %cond46 = trunc i64 %and45 to i1, !dbg !506
  br i1 %cond46, label %while.body31, label %while.end32, !dbg !506

then57:                                           ; preds = %while.end32
  %i60 = load i64, ptr %i, align 8, !dbg !510, !tbaa !8
  %add61 = add i64 %i60, 1, !dbg !510
  store i64 %add61, ptr %i, align 8, !dbg !510, !tbaa !8
  br label %merge59, !dbg !510

else58:                                           ; preds = %while.end32
  br label %merge59, !dbg !510

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !510
  %call63 = call i64 @__decl_str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !510
  %cond64 = trunc i64 %call63 to i1, !dbg !510
  br i1 %cond64, label %then65, label %else66, !dbg !510

then65:                                           ; preds = %merge59
  store i64 %call52, ptr %plat_os, align 8, !dbg !511, !tbaa !8
  br label %merge67, !dbg !511

else66:                                           ; preds = %merge59
  br label %merge67, !dbg !511

merge67:                                          ; preds = %else66, %then65
  %ifval68 = phi i64 [ %call52, %then65 ], [ 0, %else66 ], !dbg !511
  %call69 = call i64 @__decl_str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !511
  %cond70 = trunc i64 %call69 to i1, !dbg !511
  br i1 %cond70, label %then71, label %else72, !dbg !511

then71:                                           ; preds = %merge67
  store i64 %call52, ptr %plat_arch, align 8, !dbg !499, !tbaa !8
  br label %merge73, !dbg !499

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !499

merge73:                                          ; preds = %else72, %then71
  %ifval74 = phi i64 [ %call52, %then71 ], [ 0, %else72 ], !dbg !499
  br label %while.cond, !dbg !499

then78:                                           ; preds = %while.end
  %triple81 = load i64, ptr %triple, align 8, !dbg !499, !tbaa !8
  %plat_os82 = load i64, ptr %plat_os, align 8, !dbg !499, !tbaa !8
  %call83 = call i64 @__decl_triple_contains(i64 %triple81, i64 %plat_os82), !dbg !499
  %not.cmp = icmp eq i64 %call83, 0, !dbg !499
  %not = zext i1 %not.cmp to i64, !dbg !499
  %cond84 = trunc i64 %not to i1, !dbg !499
  br i1 %cond84, label %then85, label %else86, !dbg !499

else79:                                           ; preds = %while.end
  br label %merge80, !dbg !512

merge80:                                          ; preds = %else79, %merge87
  %ifval88 = phi i64 [ 0, %merge87 ], [ 0, %else79 ], !dbg !512
  %plat_arch89 = load i64, ptr %plat_arch, align 8, !dbg !512, !tbaa !8
  %call90 = call i64 @strlen(i64 %plat_arch89), !dbg !512
  %gt91 = icmp sgt i64 %call90, 0, !dbg !512
  %gt.i6492 = zext i1 %gt91 to i64, !dbg !512
  %cond93 = trunc i64 %gt.i6492 to i1, !dbg !512
  br i1 %cond93, label %then94, label %else95, !dbg !512

then85:                                           ; preds = %then78
  ret i64 0, !dbg !512

else86:                                           ; preds = %then78
  br label %merge87, !dbg !512

merge87:                                          ; preds = %else86
  br label %merge80, !dbg !512

then94:                                           ; preds = %merge80
  %triple97 = load i64, ptr %triple, align 8, !dbg !512, !tbaa !8
  %plat_arch98 = load i64, ptr %plat_arch, align 8, !dbg !512, !tbaa !8
  %call99 = call i64 @__decl_arch_matches(i64 %triple97, i64 %plat_arch98), !dbg !512
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !512
  %not101 = zext i1 %not.cmp100 to i64, !dbg !512
  %cond102 = trunc i64 %not101 to i1, !dbg !512
  br i1 %cond102, label %then103, label %else104, !dbg !512

else95:                                           ; preds = %merge80
  br label %merge96, !dbg !513

merge96:                                          ; preds = %else95, %merge105
  %ifval106 = phi i64 [ 0, %merge105 ], [ 0, %else95 ], !dbg !513
  ret i64 1, !dbg !514

then103:                                          ; preds = %then94
  ret i64 0, !dbg !513

else104:                                          ; preds = %then94
  br label %merge105, !dbg !513

merge105:                                         ; preds = %else104
  br label %merge96, !dbg !513
}

define internal i64 @__decl_substr(i64 %0, i64 %1, i64 %2) !dbg !515 {
entry:
  %s = alloca i64, align 8, !dbg !516
  store i64 %0, ptr %s, align 8, !dbg !516
  %start = alloca i64, align 8, !dbg !516
  store i64 %1, ptr %start, align 8, !dbg !516
  %end = alloca i64, align 8, !dbg !516
  store i64 %2, ptr %end, align 8, !dbg !516
  %s1 = load i64, ptr %s, align 8, !dbg !518, !tbaa !8
  %start2 = load i64, ptr %start, align 8, !dbg !518, !tbaa !8
  %end3 = load i64, ptr %end, align 8, !dbg !518, !tbaa !8
  %call = call i64 @slice(i64 %s1, i64 %start2, i64 %end3), !dbg !518
  ret i64 %call, !dbg !518
}

define internal i64 @__decl_triple_contains(i64 %0, i64 %1) !dbg !519 {
entry:
  %triple = alloca i64, align 8, !dbg !514
  store i64 %0, ptr %triple, align 8, !dbg !514
  %sub = alloca i64, align 8, !dbg !514
  store i64 %1, ptr %sub, align 8, !dbg !514
  %triple1 = load i64, ptr %triple, align 8, !dbg !525, !tbaa !8
  %call = call i64 @strlen(i64 %triple1), !dbg !525
  %tlen = alloca i64, align 8, !dbg !525
  store i64 %call, ptr %tlen, align 8, !dbg !525
    #dbg_declare(ptr %tlen, !521, !DIExpression(), !526)
  %sub2 = load i64, ptr %sub, align 8, !dbg !527, !tbaa !8
  %call3 = call i64 @strlen(i64 %sub2), !dbg !527
  %slen = alloca i64, align 8, !dbg !527
  store i64 %call3, ptr %slen, align 8, !dbg !527
    #dbg_declare(ptr %slen, !522, !DIExpression(), !528)
  %gt = icmp sgt i64 %call3, %call, !dbg !527
  %gt.i64 = zext i1 %gt to i64, !dbg !527
  %cond = trunc i64 %gt.i64 to i1, !dbg !527
  br i1 %cond, label %then, label %else, !dbg !527

then:                                             ; preds = %entry
  ret i64 0, !dbg !529

else:                                             ; preds = %entry
  br label %merge, !dbg !529

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !530
  store i64 0, ptr %i, align 8, !dbg !530, !tbaa !8
    #dbg_declare(ptr %i, !523, !DIExpression(), !531)
  br label %while.cond, !dbg !532

while.cond:                                       ; preds = %merge23, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !532, !tbaa !8
  %sub5 = sub i64 %call, %call3, !dbg !532
  %le = icmp sle i64 %i4, %sub5, !dbg !532
  %le.i64 = zext i1 %le to i64, !dbg !532
  %cond6 = trunc i64 %le.i64 to i1, !dbg !532
  br i1 %cond6, label %while.body, label %while.end, !dbg !532

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !533
  store i64 1, ptr %matched, align 8, !dbg !533, !tbaa !8
    #dbg_declare(ptr %matched, !524, !DIExpression(), !534)
  %j = alloca i64, align 8, !dbg !535
  store i64 0, ptr %j, align 8, !dbg !535
  br label %for.cond, !dbg !535

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !536

for.cond:                                         ; preds = %for.inc, %while.body
  %i7 = load i64, ptr %j, align 8, !dbg !535
  %cmp = icmp slt i64 %i7, %call3, !dbg !535
  br i1 %cmp, label %for.body, label %for.end, !dbg !535

for.body:                                         ; preds = %for.cond
  %triple8 = load i64, ptr %triple, align 8, !dbg !535, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !535, !tbaa !8
  %j10 = load i64, ptr %j, align 8, !dbg !535, !tbaa !8
  %add = add i64 %i9, %j10, !dbg !535
  %call11 = call i64 @byte_at(i64 %triple8, i64 %add), !dbg !535
  %sub12 = load i64, ptr %sub, align 8, !dbg !535, !tbaa !8
  %j13 = load i64, ptr %j, align 8, !dbg !535, !tbaa !8
  %call14 = call i64 @byte_at(i64 %sub12, i64 %j13), !dbg !535
  %ne = icmp ne i64 %call11, %call14, !dbg !535
  %ne.i64 = zext i1 %ne to i64, !dbg !535
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !535
  br i1 %cond15, label %then16, label %else17, !dbg !535

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %j, align 8, !dbg !537
  %i.next = add i64 %i.cur, 1, !dbg !537
  store i64 %i.next, ptr %j, align 8, !dbg !537
  br label %for.cond, !dbg !537

for.end:                                          ; preds = %for.cond
  %matched19 = load i64, ptr %matched, align 8, !dbg !537, !tbaa !8
  %cond20 = trunc i64 %matched19 to i1, !dbg !537
  br i1 %cond20, label %then21, label %else22, !dbg !537

then16:                                           ; preds = %for.body
  store i64 0, ptr %matched, align 8, !dbg !537, !tbaa !8
  br label %merge18, !dbg !537

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !537

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 0, %then16 ], [ 0, %else17 ], !dbg !537
  br label %for.inc, !dbg !537

then21:                                           ; preds = %for.end
  ret i64 1, !dbg !538

else22:                                           ; preds = %for.end
  br label %merge23, !dbg !538

merge23:                                          ; preds = %else22
  %i24 = load i64, ptr %i, align 8, !dbg !539, !tbaa !8
  %add25 = add i64 %i24, 1, !dbg !539
  store i64 %add25, ptr %i, align 8, !dbg !539, !tbaa !8
  br label %while.cond, !dbg !539
}

define internal i64 @__decl_arch_matches(i64 %0, i64 %1) !dbg !540 {
entry:
  %triple = alloca i64, align 8, !dbg !536
  store i64 %0, ptr %triple, align 8, !dbg !536
  %arch_spec = alloca i64, align 8, !dbg !536
  store i64 %1, ptr %arch_spec, align 8, !dbg !536
  %arch_spec1 = load i64, ptr %arch_spec, align 8, !dbg !548, !tbaa !8
  %call = call i64 @strlen(i64 %arch_spec1), !dbg !548
  %slen = alloca i64, align 8, !dbg !548
  store i64 %call, ptr %slen, align 8, !dbg !548
    #dbg_declare(ptr %slen, !542, !DIExpression(), !549)
  %start = alloca i64, align 8, !dbg !550
  store i64 0, ptr %start, align 8, !dbg !550, !tbaa !8
    #dbg_declare(ptr %start, !543, !DIExpression(), !551)
  %i = alloca i64, align 8, !dbg !552
  store i64 0, ptr %i, align 8, !dbg !552, !tbaa !8
    #dbg_declare(ptr %i, !544, !DIExpression(), !553)
  br label %while.cond, !dbg !554

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !554, !tbaa !8
  %le = icmp sle i64 %i2, %call, !dbg !554
  %le.i64 = zext i1 %le to i64, !dbg !554
  %cond = trunc i64 %le.i64 to i1, !dbg !554
  br i1 %cond, label %while.body, label %while.end, !dbg !554

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !554, !tbaa !8
  %eq = icmp eq i64 %i3, %call, !dbg !554
  %eq.i64 = zext i1 %eq to i64, !dbg !554
  %or.l = trunc i64 %eq.i64 to i1, !dbg !554
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !554

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !555

or.rhs:                                           ; preds = %while.body
  %arch_spec4 = load i64, ptr %arch_spec, align 8, !dbg !554, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !554, !tbaa !8
  %call6 = call i64 @byte_at(i64 %arch_spec4, i64 %i5), !dbg !554
  %eq7 = icmp eq i64 %call6, 124, !dbg !554
  %eq.i648 = zext i1 %eq7 to i64, !dbg !554
  br label %or.merge, !dbg !554

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i648, %or.rhs ], !dbg !554
  %cond9 = trunc i64 %or to i1, !dbg !554
  br i1 %cond9, label %then, label %else, !dbg !554

then:                                             ; preds = %or.merge
  %s = alloca i64, align 8, !dbg !556
  %start10 = load i64, ptr %start, align 8, !dbg !556, !tbaa !8
  store i64 %start10, ptr %s, align 8, !dbg !556, !tbaa !8
    #dbg_declare(ptr %s, !545, !DIExpression(), !557)
  %e = alloca i64, align 8, !dbg !558
  %i11 = load i64, ptr %i, align 8, !dbg !558, !tbaa !8
  store i64 %i11, ptr %e, align 8, !dbg !558, !tbaa !8
    #dbg_declare(ptr %e, !546, !DIExpression(), !559)
  br label %while.cond12, !dbg !560

else:                                             ; preds = %or.merge
  br label %merge, !dbg !561

merge:                                            ; preds = %else, %merge49
  %ifval62 = phi i64 [ %add61, %merge49 ], [ 0, %else ], !dbg !561
  %i63 = load i64, ptr %i, align 8, !dbg !562, !tbaa !8
  %add64 = add i64 %i63, 1, !dbg !562
  store i64 %add64, ptr %i, align 8, !dbg !562, !tbaa !8
  br label %while.cond, !dbg !562

while.cond12:                                     ; preds = %while.body13, %then
  %s15 = load i64, ptr %s, align 8, !dbg !560, !tbaa !8
  %e16 = load i64, ptr %e, align 8, !dbg !560, !tbaa !8
  %lt = icmp slt i64 %s15, %e16, !dbg !560
  %lt.i64 = zext i1 %lt to i64, !dbg !560
  %and.l = trunc i64 %lt.i64 to i1, !dbg !560
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !560

while.body13:                                     ; preds = %and.merge
  %s23 = load i64, ptr %s, align 8, !dbg !563, !tbaa !8
  %add = add i64 %s23, 1, !dbg !563
  store i64 %add, ptr %s, align 8, !dbg !563, !tbaa !8
  br label %while.cond12, !dbg !563

while.end14:                                      ; preds = %and.merge
  br label %while.cond24, !dbg !564

and.rhs:                                          ; preds = %while.cond12
  %arch_spec17 = load i64, ptr %arch_spec, align 8, !dbg !560, !tbaa !8
  %s18 = load i64, ptr %s, align 8, !dbg !560, !tbaa !8
  %call19 = call i64 @byte_at(i64 %arch_spec17, i64 %s18), !dbg !560
  %eq20 = icmp eq i64 %call19, 32, !dbg !560
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !560
  %and.r = trunc i64 %eq.i6421 to i1, !dbg !560
  br label %and.merge, !dbg !560

and.merge:                                        ; preds = %and.rhs, %while.cond12
  %and = phi i64 [ 0, %while.cond12 ], [ %eq.i6421, %and.rhs ], !dbg !560
  %cond22 = trunc i64 %and to i1, !dbg !560
  br i1 %cond22, label %while.body13, label %while.end14, !dbg !560

while.cond24:                                     ; preds = %while.body25, %while.end14
  %e27 = load i64, ptr %e, align 8, !dbg !564, !tbaa !8
  %s28 = load i64, ptr %s, align 8, !dbg !564, !tbaa !8
  %gt = icmp sgt i64 %e27, %s28, !dbg !564
  %gt.i64 = zext i1 %gt to i64, !dbg !564
  %and.l29 = trunc i64 %gt.i64 to i1, !dbg !564
  br i1 %and.l29, label %and.rhs30, label %and.merge31, !dbg !564

while.body25:                                     ; preds = %and.merge31
  %e40 = load i64, ptr %e, align 8, !dbg !565, !tbaa !8
  %sub41 = sub i64 %e40, 1, !dbg !565
  store i64 %sub41, ptr %e, align 8, !dbg !565, !tbaa !8
  br label %while.cond24, !dbg !565

while.end26:                                      ; preds = %and.merge31
  %e42 = load i64, ptr %e, align 8, !dbg !565, !tbaa !8
  %s43 = load i64, ptr %s, align 8, !dbg !565, !tbaa !8
  %gt44 = icmp sgt i64 %e42, %s43, !dbg !565
  %gt.i6445 = zext i1 %gt44 to i64, !dbg !565
  %cond46 = trunc i64 %gt.i6445 to i1, !dbg !565
  br i1 %cond46, label %then47, label %else48, !dbg !565

and.rhs30:                                        ; preds = %while.cond24
  %arch_spec32 = load i64, ptr %arch_spec, align 8, !dbg !564, !tbaa !8
  %e33 = load i64, ptr %e, align 8, !dbg !564, !tbaa !8
  %sub = sub i64 %e33, 1, !dbg !564
  %call34 = call i64 @byte_at(i64 %arch_spec32, i64 %sub), !dbg !564
  %eq35 = icmp eq i64 %call34, 32, !dbg !564
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !564
  %and.r37 = trunc i64 %eq.i6436 to i1, !dbg !564
  br label %and.merge31, !dbg !564

and.merge31:                                      ; preds = %and.rhs30, %while.cond24
  %and38 = phi i64 [ 0, %while.cond24 ], [ %eq.i6436, %and.rhs30 ], !dbg !564
  %cond39 = trunc i64 %and38 to i1, !dbg !564
  br i1 %cond39, label %while.body25, label %while.end26, !dbg !564

then47:                                           ; preds = %while.end26
  %arch_spec50 = load i64, ptr %arch_spec, align 8, !dbg !566, !tbaa !8
  %s51 = load i64, ptr %s, align 8, !dbg !566, !tbaa !8
  %e52 = load i64, ptr %e, align 8, !dbg !566, !tbaa !8
  %call53 = call i64 @__decl_substr(i64 %arch_spec50, i64 %s51, i64 %e52), !dbg !566
  %arch = alloca i64, align 8, !dbg !566
  store i64 %call53, ptr %arch, align 8, !dbg !566
    #dbg_declare(ptr %arch, !547, !DIExpression(), !567)
  %triple54 = load i64, ptr %triple, align 8, !dbg !566, !tbaa !8
  %call55 = call i64 @__decl_triple_starts_with(i64 %triple54, i64 %call53), !dbg !566
  %cond56 = trunc i64 %call55 to i1, !dbg !566
  br i1 %cond56, label %then57, label %else58, !dbg !566

else48:                                           ; preds = %while.end26
  br label %merge49, !dbg !568

merge49:                                          ; preds = %else48, %merge59
  %ifval = phi i64 [ 0, %merge59 ], [ 0, %else48 ], !dbg !568
  %i60 = load i64, ptr %i, align 8, !dbg !561, !tbaa !8
  %add61 = add i64 %i60, 1, !dbg !561
  store i64 %add61, ptr %start, align 8, !dbg !561, !tbaa !8
  br label %merge, !dbg !561

then57:                                           ; preds = %then47
  ret i64 1, !dbg !568

else58:                                           ; preds = %then47
  br label %merge59, !dbg !568

merge59:                                          ; preds = %else58
  br label %merge49, !dbg !568
}

define internal i64 @__decl_triple_starts_with(i64 %0, i64 %1) !dbg !517 {
entry:
  %triple = alloca i64, align 8, !dbg !569
  store i64 %0, ptr %triple, align 8, !dbg !569
  %arch = alloca i64, align 8, !dbg !569
  store i64 %1, ptr %arch, align 8, !dbg !569
  %triple1 = load i64, ptr %triple, align 8, !dbg !569, !tbaa !8
  %arch2 = load i64, ptr %arch, align 8, !dbg !569, !tbaa !8
  %call = call i64 @__decl_triple_prefix_match(i64 %triple1, i64 %arch2), !dbg !569
  %cond = trunc i64 %call to i1, !dbg !569
  br i1 %cond, label %then, label %else, !dbg !569

then:                                             ; preds = %entry
  ret i64 1, !dbg !574

else:                                             ; preds = %entry
  br label %merge, !dbg !574

merge:                                            ; preds = %else
  %arch3 = load i64, ptr %arch, align 8, !dbg !574, !tbaa !8
  %call4 = call i64 @__decl_str_eq(i64 %arch3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !574
  %cond5 = trunc i64 %call4 to i1, !dbg !574
  br i1 %cond5, label %then6, label %else7, !dbg !574

then6:                                            ; preds = %merge
  %triple9 = load i64, ptr %triple, align 8, !dbg !575, !tbaa !8
  %call10 = call i64 @__decl_triple_prefix_match(i64 %triple9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !575
  ret i64 %call10, !dbg !575

else7:                                            ; preds = %merge
  br label %merge8, !dbg !575

merge8:                                           ; preds = %else7
  %arch11 = load i64, ptr %arch, align 8, !dbg !575, !tbaa !8
  %call12 = call i64 @__decl_str_eq(i64 %arch11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !575
  %cond13 = trunc i64 %call12 to i1, !dbg !575
  br i1 %cond13, label %then14, label %else15, !dbg !575

then14:                                           ; preds = %merge8
  %triple17 = load i64, ptr %triple, align 8, !dbg !576, !tbaa !8
  %call18 = call i64 @__decl_triple_prefix_match(i64 %triple17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !576
  ret i64 %call18, !dbg !576

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !576

merge16:                                          ; preds = %else15
  %arch19 = load i64, ptr %arch, align 8, !dbg !576, !tbaa !8
  %call20 = call i64 @__decl_str_eq(i64 %arch19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !576
  %cond21 = trunc i64 %call20 to i1, !dbg !576
  br i1 %cond21, label %then22, label %else23, !dbg !576

then22:                                           ; preds = %merge16
  %triple25 = load i64, ptr %triple, align 8, !dbg !577, !tbaa !8
  %call26 = call i64 @__decl_triple_prefix_match(i64 %triple25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !577
  ret i64 %call26, !dbg !577

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !577

merge24:                                          ; preds = %else23
  %arch27 = load i64, ptr %arch, align 8, !dbg !577, !tbaa !8
  %call28 = call i64 @__decl_str_eq(i64 %arch27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !577
  %cond29 = trunc i64 %call28 to i1, !dbg !577
  br i1 %cond29, label %then30, label %else31, !dbg !577

then30:                                           ; preds = %merge24
  %triple33 = load i64, ptr %triple, align 8, !dbg !578, !tbaa !8
  %call34 = call i64 @__decl_triple_prefix_match(i64 %triple33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !578
  ret i64 %call34, !dbg !578

else31:                                           ; preds = %merge24
  br label %merge32, !dbg !578

merge32:                                          ; preds = %else31
  ret i64 0, !dbg !516
}

define internal i64 @__decl_triple_prefix_match(i64 %0, i64 %1) !dbg !570 {
entry:
  %triple = alloca i64, align 8, !dbg !555
  store i64 %0, ptr %triple, align 8, !dbg !555
  %prefix = alloca i64, align 8, !dbg !555
  store i64 %1, ptr %prefix, align 8, !dbg !555
  %triple1 = load i64, ptr %triple, align 8, !dbg !579, !tbaa !8
  %call = call i64 @strlen(i64 %triple1), !dbg !579
  %tlen = alloca i64, align 8, !dbg !579
  store i64 %call, ptr %tlen, align 8, !dbg !579
    #dbg_declare(ptr %tlen, !572, !DIExpression(), !580)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !581, !tbaa !8
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !581
  %plen = alloca i64, align 8, !dbg !581
  store i64 %call3, ptr %plen, align 8, !dbg !581
    #dbg_declare(ptr %plen, !573, !DIExpression(), !582)
  %gt = icmp sgt i64 %call3, %call, !dbg !581
  %gt.i64 = zext i1 %gt to i64, !dbg !581
  %cond = trunc i64 %gt.i64 to i1, !dbg !581
  br i1 %cond, label %then, label %else, !dbg !581

then:                                             ; preds = %entry
  ret i64 0, !dbg !583

else:                                             ; preds = %entry
  br label %merge, !dbg !583

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !584
  store i64 0, ptr %i, align 8, !dbg !584
  br label %for.cond, !dbg !584

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !584
  %cmp = icmp slt i64 %i4, %call3, !dbg !584
  br i1 %cmp, label %for.body, label %for.end, !dbg !584

for.body:                                         ; preds = %for.cond
  %triple5 = load i64, ptr %triple, align 8, !dbg !584, !tbaa !8
  %i6 = load i64, ptr %i, align 8, !dbg !584, !tbaa !8
  %call7 = call i64 @byte_at(i64 %triple5, i64 %i6), !dbg !584
  %prefix8 = load i64, ptr %prefix, align 8, !dbg !584, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !584, !tbaa !8
  %call10 = call i64 @byte_at(i64 %prefix8, i64 %i9), !dbg !584
  %ne = icmp ne i64 %call7, %call10, !dbg !584
  %ne.i64 = zext i1 %ne to i64, !dbg !584
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !584
  br i1 %cond11, label %then12, label %else13, !dbg !584

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !585
  %i.next = add i64 %i.cur, 1, !dbg !585
  store i64 %i.next, ptr %i, align 8, !dbg !585
  br label %for.cond, !dbg !585

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !569

then12:                                           ; preds = %for.body
  ret i64 0, !dbg !585

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !585

merge14:                                          ; preds = %else13
  br label %for.inc, !dbg !585
}

declare i64 @slice(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_decl", linkageName: "codegen_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "idx", scope: !2, file: !1, line: 152, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 152, column: 17, scope: !2)
!13 = !DILocation(line: 142, column: 53, scope: !2)
!14 = !DILocation(line: 152, scope: !2)
!15 = distinct !DISubprogram(name: "codegen_fn_decl", linkageName: "codegen_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53}
!17 = !DILocalVariable(name: "params", scope: !15, file: !1, line: 238, type: !7)
!18 = !DILocalVariable(name: "param_count", scope: !15, file: !1, line: 239, type: !7)
!19 = !DILocalVariable(name: "fn_name", scope: !15, file: !1, line: 242, type: !7)
!20 = !DILocalVariable(name: "fn_ret", scope: !15, file: !1, line: 254, type: !7)
!21 = !DILocalVariable(name: "ret_elem_t", scope: !15, file: !1, line: 258, type: !7)
!22 = !DILocalVariable(name: "fn_ty", scope: !15, file: !1, line: 268, type: !7)
!23 = !DILocalVariable(name: "use_typed", scope: !15, file: !1, line: 269, type: !7)
!24 = !DILocalVariable(name: "typed_fn_ty", scope: !15, file: !1, line: 271, type: !7)
!25 = !DILocalVariable(name: "existing", scope: !15, file: !1, line: 283, type: !7)
!26 = !DILocalVariable(name: "fn_val", scope: !15, file: !1, line: 284, type: !7)
!27 = !DILocalVariable(name: "prev_di_scope", scope: !15, file: !1, line: 313, type: !7)
!28 = !DILocalVariable(name: "di_sp", scope: !15, file: !1, line: 315, type: !7)
!29 = !DILocalVariable(name: "prev_fn", scope: !15, file: !1, line: 321, type: !7)
!30 = !DILocalVariable(name: "entry", scope: !15, file: !1, line: 340, type: !7)
!31 = !DILocalVariable(name: "saved_stackless", scope: !15, file: !1, line: 355, type: !7)
!32 = !DILocalVariable(name: "anns2", scope: !15, file: !1, line: 357, type: !7)
!33 = !DILocalVariable(name: "ann_count2", scope: !15, file: !1, line: 358, type: !7)
!34 = !DILocalVariable(name: "aidx", scope: !15, file: !1, line: 359, type: !7)
!35 = !DILocalVariable(name: "param_val", scope: !15, file: !1, line: 372, type: !7)
!36 = !DILocalVariable(name: "param_name", scope: !15, file: !1, line: 373, type: !7)
!37 = !DILocalVariable(name: "pte", scope: !15, file: !1, line: 374, type: !7)
!38 = !DILocalVariable(name: "param_type_name", scope: !15, file: !1, line: 375, type: !7)
!39 = !DILocalVariable(name: "param_abi_name", scope: !15, file: !1, line: 376, type: !7)
!40 = !DILocalVariable(name: "param_elem_t", scope: !15, file: !1, line: 377, type: !7)
!41 = !DILocalVariable(name: "as_internal", scope: !15, file: !1, line: 381, type: !7)
!42 = !DILocalVariable(name: "alloca_ty", scope: !15, file: !1, line: 388, type: !7)
!43 = !DILocalVariable(name: "alloca", scope: !15, file: !1, line: 392, type: !7)
!44 = !DILocalVariable(name: "as_internal", scope: !15, file: !1, line: 394, type: !7)
!45 = !DILocalVariable(name: "alloca", scope: !15, file: !1, line: 398, type: !7)
!46 = !DILocalVariable(name: "param_map_vt", scope: !15, file: !1, line: 410, type: !7)
!47 = !DILocalVariable(name: "body", scope: !15, file: !1, line: 417, type: !7)
!48 = !DILocalVariable(name: "body_result", scope: !15, file: !1, line: 418, type: !7)
!49 = !DILocalVariable(name: "ret_val", scope: !15, file: !1, line: 428, type: !7)
!50 = !DILocalVariable(name: "typed_ret", scope: !15, file: !1, line: 432, type: !7)
!51 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !15, file: !1, line: 435, type: !7)
!52 = !DILocalVariable(name: "fn_llvm_ty", scope: !15, file: !1, line: 437, type: !7)
!53 = !DILocalVariable(name: "fn_ret_llvm", scope: !15, file: !1, line: 438, type: !7)
!54 = !DILocation(line: 229, column: 5, scope: !55)
!55 = distinct !DISubprogram(name: "is_screaming_case", linkageName: "is_screaming_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DILocalVariable(name: "n", scope: !55, file: !1, line: 215, type: !7)
!58 = !DILocalVariable(name: "first", scope: !55, file: !1, line: 217, type: !7)
!59 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 220, type: !7)
!60 = !DILocalVariable(name: "c", scope: !55, file: !1, line: 222, type: !7)
!61 = !DILocation(line: 238, column: 5, scope: !15)
!62 = !DILocation(line: 238, scope: !15)
!63 = !DILocation(line: 239, column: 5, scope: !15)
!64 = !DILocation(line: 239, scope: !15)
!65 = !DILocation(line: 242, column: 5, scope: !15)
!66 = !DILocation(line: 242, scope: !15)
!67 = !DILocation(line: 244, column: 17, scope: !15)
!68 = !DILocation(line: 250, column: 17, scope: !15)
!69 = !DILocation(line: 254, column: 5, scope: !15)
!70 = !DILocation(line: 254, scope: !15)
!71 = !DILocation(line: 258, column: 9, scope: !15)
!72 = !DILocation(line: 258, scope: !15)
!73 = !DILocation(line: 268, column: 5, scope: !15)
!74 = !DILocation(line: 268, scope: !15)
!75 = !DILocation(line: 269, column: 5, scope: !15)
!76 = !DILocation(line: 269, scope: !15)
!77 = !DILocation(line: 271, column: 9, scope: !15)
!78 = !DILocation(line: 271, scope: !15)
!79 = !DILocation(line: 276, column: 19, scope: !15)
!80 = !DILocation(line: 279, column: 15, scope: !15)
!81 = !DILocation(line: 283, column: 5, scope: !15)
!82 = !DILocation(line: 283, scope: !15)
!83 = !DILocation(line: 284, column: 5, scope: !15)
!84 = !DILocation(line: 284, scope: !15)
!85 = !DILocation(line: 273, column: 19, scope: !15)
!86 = !DILocation(line: 274, column: 23, scope: !15)
!87 = !DILocation(line: 286, column: 16, scope: !15)
!88 = !DILocation(line: 300, column: 25, scope: !15)
!89 = !DILocation(line: 306, column: 9, scope: !15)
!90 = !DILocation(line: 313, column: 5, scope: !15)
!91 = !DILocation(line: 313, scope: !15)
!92 = !DILocation(line: 315, column: 9, scope: !15)
!93 = !DILocation(line: 315, scope: !15)
!94 = !DILocation(line: 317, column: 22, scope: !15)
!95 = !DILocation(line: 321, column: 5, scope: !15)
!96 = !DILocation(line: 321, scope: !15)
!97 = !DILocation(line: 322, column: 20, scope: !15)
!98 = !DILocation(line: 340, column: 5, scope: !15)
!99 = !DILocation(line: 340, scope: !15)
!100 = !DILocation(line: 355, column: 5, scope: !15)
!101 = !DILocation(line: 355, scope: !15)
!102 = !DILocation(line: 357, column: 5, scope: !15)
!103 = !DILocation(line: 357, scope: !15)
!104 = !DILocation(line: 358, column: 5, scope: !15)
!105 = !DILocation(line: 358, scope: !15)
!106 = !DILocation(line: 359, column: 5, scope: !15)
!107 = !DILocation(line: 359, scope: !15)
!108 = !DILocation(line: 360, column: 5, scope: !15)
!109 = !DILocation(line: 371, column: 5, scope: !15)
!110 = !DILocation(line: 364, column: 14, scope: !15)
!111 = !DILocation(line: 372, column: 9, scope: !15)
!112 = !DILocation(line: 372, scope: !15)
!113 = !DILocation(line: 373, column: 9, scope: !15)
!114 = !DILocation(line: 373, scope: !15)
!115 = !DILocation(line: 374, column: 9, scope: !15)
!116 = !DILocation(line: 374, scope: !15)
!117 = !DILocation(line: 375, column: 9, scope: !15)
!118 = !DILocation(line: 375, scope: !15)
!119 = !DILocation(line: 376, column: 9, scope: !15)
!120 = !DILocation(line: 376, scope: !15)
!121 = !DILocation(line: 377, column: 9, scope: !15)
!122 = !DILocation(line: 377, scope: !15)
!123 = !DILocation(line: 410, column: 9, scope: !15)
!124 = !DILocation(line: 417, column: 5, scope: !15)
!125 = !DILocation(line: 417, scope: !15)
!126 = !DILocation(line: 418, column: 5, scope: !15)
!127 = !DILocation(line: 418, scope: !15)
!128 = !DILocation(line: 381, column: 17, scope: !15)
!129 = !DILocation(line: 398, column: 13, scope: !15)
!130 = !DILocation(line: 381, scope: !15)
!131 = !DILocation(line: 388, column: 13, scope: !15)
!132 = !DILocation(line: 388, scope: !15)
!133 = !DILocation(line: 398, scope: !15)
!134 = !DILocation(line: 390, column: 27, scope: !15)
!135 = !DILocation(line: 392, column: 13, scope: !15)
!136 = !DILocation(line: 392, scope: !15)
!137 = !DILocation(line: 394, column: 13, scope: !15)
!138 = !DILocation(line: 394, scope: !15)
!139 = !DILocation(line: 410, scope: !15)
!140 = !DILocation(line: 446, column: 31, scope: !15)
!141 = !DILocation(line: 458, column: 18, scope: !15)
!142 = !DILocation(line: 459, column: 20, scope: !15)
!143 = !DILocation(line: 428, column: 13, scope: !15)
!144 = !DILocation(line: 428, scope: !15)
!145 = !DILocation(line: 429, column: 39, scope: !15)
!146 = !DILocation(line: 432, column: 17, scope: !15)
!147 = !DILocation(line: 432, scope: !15)
!148 = !DILocation(line: 435, column: 17, scope: !15)
!149 = !DILocation(line: 435, scope: !15)
!150 = !DILocation(line: 437, column: 21, scope: !15)
!151 = !DILocation(line: 437, scope: !15)
!152 = !DILocation(line: 438, column: 21, scope: !15)
!153 = !DILocation(line: 438, scope: !15)
!154 = !DILocation(line: 439, column: 39, scope: !15)
!155 = !DILocation(line: 442, column: 31, scope: !15)
!156 = distinct !DISubprogram(name: "codegen_impl_decl", linkageName: "codegen_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159}
!158 = !DILocalVariable(name: "methods", scope: !156, file: !1, line: 668, type: !7)
!159 = !DILocalVariable(name: "method", scope: !156, file: !1, line: 670, type: !7)
!160 = !DILocation(line: 658, column: 5, scope: !161)
!161 = distinct !DISubprogram(name: "digit_str", linkageName: "digit_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 667, column: 27, scope: !156)
!163 = !DILocation(line: 668, column: 5, scope: !156)
!164 = !DILocation(line: 668, scope: !156)
!165 = !DILocation(line: 669, column: 5, scope: !156)
!166 = !DILocation(line: 670, column: 9, scope: !156)
!167 = !DILocation(line: 670, scope: !156)
!168 = !DILocation(line: 673, column: 27, scope: !156)
!169 = distinct !DISubprogram(name: "codegen_trait_decl", linkageName: "codegen_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 690, column: 9, scope: !171)
!171 = distinct !DISubprogram(name: "pre_register_trait", linkageName: "pre_register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176, !177, !178}
!173 = !DILocalVariable(name: "methods", scope: !171, file: !1, line: 683, type: !7)
!174 = !DILocalVariable(name: "n", scope: !171, file: !1, line: 684, type: !7)
!175 = !DILocalVariable(name: "m", scope: !171, file: !1, line: 686, type: !7)
!176 = !DILocalVariable(name: "m_params", scope: !171, file: !1, line: 688, type: !7)
!177 = !DILocalVariable(name: "m_name", scope: !171, file: !1, line: 689, type: !7)
!178 = !DILocalVariable(name: "param_count", scope: !171, file: !1, line: 690, type: !7)
!179 = distinct !DISubprogram(name: "codegen_use_decl", linkageName: "codegen_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182, !183, !184, !185, !186, !187, !188, !189}
!181 = !DILocalVariable(name: "path", scope: !179, file: !1, line: 172, type: !7)
!182 = !DILocalVariable(name: "path_len", scope: !179, file: !1, line: 173, type: !7)
!183 = !DILocalVariable(name: "first", scope: !179, file: !1, line: 175, type: !7)
!184 = !DILocalVariable(name: "module_name", scope: !179, file: !1, line: 179, type: !7)
!185 = !DILocalVariable(name: "names", scope: !179, file: !1, line: 193, type: !7)
!186 = !DILocalVariable(name: "name_count", scope: !179, file: !1, line: 194, type: !7)
!187 = !DILocalVariable(name: "i", scope: !179, file: !1, line: 195, type: !7)
!188 = !DILocalVariable(name: "name", scope: !179, file: !1, line: 197, type: !7)
!189 = !DILocalVariable(name: "global", scope: !179, file: !1, line: 200, type: !7)
!190 = !DILocation(line: 172, column: 5, scope: !179)
!191 = !DILocation(line: 172, scope: !179)
!192 = !DILocation(line: 173, column: 5, scope: !179)
!193 = !DILocation(line: 173, scope: !179)
!194 = !DILocation(line: 174, column: 23, scope: !179)
!195 = !DILocation(line: 175, column: 5, scope: !179)
!196 = !DILocation(line: 175, scope: !179)
!197 = !DILocation(line: 179, column: 9, scope: !179)
!198 = !DILocation(line: 179, scope: !179)
!199 = !DILocation(line: 187, column: 9, scope: !179)
!200 = !DILocation(line: 193, column: 5, scope: !179)
!201 = !DILocation(line: 193, scope: !179)
!202 = !DILocation(line: 194, column: 5, scope: !179)
!203 = !DILocation(line: 194, scope: !179)
!204 = !DILocation(line: 195, column: 5, scope: !179)
!205 = !DILocation(line: 195, scope: !179)
!206 = !DILocation(line: 196, column: 5, scope: !179)
!207 = !DILocation(line: 197, column: 9, scope: !179)
!208 = !DILocation(line: 197, scope: !179)
!209 = !DILocation(line: 208, column: 11, scope: !179)
!210 = !DILocation(line: 200, column: 13, scope: !179)
!211 = !DILocation(line: 200, scope: !179)
!212 = !DILocation(line: 202, column: 24, scope: !179)
!213 = distinct !DISubprogram(name: "codegen_module_const", linkageName: "codegen_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216}
!215 = !DILocalVariable(name: "global", scope: !213, file: !1, line: 741, type: !7)
!216 = !DILocalVariable(name: "init", scope: !213, file: !1, line: 744, type: !7)
!217 = !DILocation(line: 724, column: 5, scope: !218)
!218 = distinct !DISubprogram(name: "block_has_terminator", linkageName: "block_has_terminator", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221}
!220 = !DILocalVariable(name: "bb", scope: !218, file: !1, line: 721, type: !7)
!221 = !DILocalVariable(name: "term", scope: !218, file: !1, line: 723, type: !7)
!222 = !DILocation(line: 741, column: 5, scope: !213)
!223 = !DILocation(line: 741, scope: !213)
!224 = !DILocation(line: 744, column: 5, scope: !213)
!225 = !DILocation(line: 744, scope: !213)
!226 = distinct !DISubprogram(name: "codegen_module_var", linkageName: "codegen_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229}
!228 = !DILocalVariable(name: "global", scope: !226, file: !1, line: 750, type: !7)
!229 = !DILocalVariable(name: "init", scope: !226, file: !1, line: 752, type: !7)
!230 = !DILocation(line: 750, column: 5, scope: !226)
!231 = !DILocation(line: 750, scope: !226)
!232 = !DILocation(line: 752, column: 5, scope: !226)
!233 = !DILocation(line: 752, scope: !226)
!234 = !DILocation(line: 215, column: 5, scope: !55)
!235 = !DILocation(line: 215, scope: !55)
!236 = !DILocation(line: 216, column: 17, scope: !55)
!237 = !DILocation(line: 217, column: 5, scope: !55)
!238 = !DILocation(line: 217, scope: !55)
!239 = !DILocation(line: 219, column: 35, scope: !55)
!240 = !DILocation(line: 220, column: 5, scope: !55)
!241 = !DILocation(line: 220, scope: !55)
!242 = !DILocation(line: 221, column: 5, scope: !55)
!243 = !DILocation(line: 222, column: 9, scope: !55)
!244 = !DILocation(line: 222, scope: !55)
!245 = !DILocation(line: 224, column: 36, scope: !55)
!246 = !DILocation(line: 227, column: 16, scope: !55)
!247 = !DILocation(line: 225, column: 41, scope: !55)
!248 = !DILocation(line: 226, column: 29, scope: !55)
!249 = distinct !DISubprogram(name: "ret_ty_name", linkageName: "ret_ty_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 482, column: 26, scope: !249)
!251 = !DILocation(line: 484, column: 5, scope: !249)
!252 = !DILocation(line: 479, column: 24, scope: !249)
!253 = !DILocation(line: 467, column: 40, scope: !249)
!254 = !DILocation(line: 470, column: 21, scope: !249)
!255 = !DILocation(line: 473, column: 21, scope: !249)
!256 = !DILocation(line: 477, column: 21, scope: !249)
!257 = distinct !DISubprogram(name: "build_and_register_typed_fn_type", linkageName: "build_and_register_typed_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259, !260, !261, !262, !263, !264, !265}
!259 = !DILocalVariable(name: "ret_name", scope: !257, file: !1, line: 553, type: !7)
!260 = !DILocalVariable(name: "typed_ret", scope: !257, file: !1, line: 556, type: !7)
!261 = !DILocalVariable(name: "params", scope: !257, file: !1, line: 561, type: !7)
!262 = !DILocalVariable(name: "pc", scope: !257, file: !1, line: 562, type: !7)
!263 = !DILocalVariable(name: "typed_params", scope: !257, file: !1, line: 563, type: !7)
!264 = !DILocalVariable(name: "pte", scope: !257, file: !1, line: 565, type: !7)
!265 = !DILocalVariable(name: "typed_fn_ty", scope: !257, file: !1, line: 569, type: !7)
!266 = !DILocation(line: 544, column: 5, scope: !267)
!267 = distinct !DISubprogram(name: "make_fn_type_all_i64", linkageName: "make_fn_type_all_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 553, column: 5, scope: !257)
!269 = !DILocation(line: 553, scope: !257)
!270 = !DILocation(line: 556, column: 5, scope: !257)
!271 = !DILocation(line: 556, scope: !257)
!272 = !DILocation(line: 558, column: 19, scope: !257)
!273 = !DILocation(line: 561, column: 5, scope: !257)
!274 = !DILocation(line: 561, scope: !257)
!275 = !DILocation(line: 562, column: 5, scope: !257)
!276 = !DILocation(line: 562, scope: !257)
!277 = !DILocation(line: 563, column: 5, scope: !257)
!278 = !DILocation(line: 563, scope: !257)
!279 = !DILocation(line: 564, column: 5, scope: !257)
!280 = !DILocation(line: 565, column: 9, scope: !257)
!281 = !DILocation(line: 565, scope: !257)
!282 = !DILocation(line: 569, column: 5, scope: !257)
!283 = !DILocation(line: 569, scope: !257)
!284 = !DILocation(line: 571, column: 21, scope: !257)
!285 = !DILocation(line: 533, column: 5, scope: !286)
!286 = distinct !DISubprogram(name: "resolve_param_type_for_abi", linkageName: "resolve_param_type_for_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!287 = distinct !DISubprogram(name: "fn_platform_mismatch", linkageName: "fn_platform_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292}
!289 = !DILocalVariable(name: "anns", scope: !287, file: !1, line: 836, type: !7)
!290 = !DILocalVariable(name: "ann_count", scope: !287, file: !1, line: 837, type: !7)
!291 = !DILocalVariable(name: "ann", scope: !287, file: !1, line: 840, type: !7)
!292 = !DILocalVariable(name: "spec", scope: !287, file: !1, line: 842, type: !7)
!293 = !DILocation(line: 830, column: 5, scope: !294)
!294 = distinct !DISubprogram(name: "__decl_str_after_colon", linkageName: "__decl_str_after_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !295)
!295 = !{!296}
!296 = !DILocalVariable(name: "slen", scope: !294, file: !1, line: 824, type: !7)
!297 = !DILocation(line: 836, column: 5, scope: !287)
!298 = !DILocation(line: 836, scope: !287)
!299 = !DILocation(line: 837, column: 5, scope: !287)
!300 = !DILocation(line: 837, scope: !287)
!301 = !DILocation(line: 838, column: 25, scope: !287)
!302 = !DILocation(line: 839, column: 5, scope: !287)
!303 = !DILocation(line: 840, column: 9, scope: !287)
!304 = !DILocation(line: 840, scope: !287)
!305 = !DILocation(line: 843, column: 13, scope: !287)
!306 = !DILocation(line: 846, column: 5, scope: !287)
!307 = !DILocation(line: 842, column: 13, scope: !287)
!308 = !DILocation(line: 842, scope: !287)
!309 = distinct !DISubprogram(name: "apply_fn_annotations", linkageName: "apply_fn_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313, !314}
!311 = !DILocalVariable(name: "anns", scope: !309, file: !1, line: 766, type: !7)
!312 = !DILocalVariable(name: "ann_count", scope: !309, file: !1, line: 767, type: !7)
!313 = !DILocalVariable(name: "ann", scope: !309, file: !1, line: 770, type: !7)
!314 = !DILocalVariable(name: "section", scope: !309, file: !1, line: 785, type: !7)
!315 = !DILocation(line: 766, column: 5, scope: !309)
!316 = !DILocation(line: 766, scope: !309)
!317 = !DILocation(line: 767, column: 5, scope: !309)
!318 = !DILocation(line: 767, scope: !309)
!319 = !DILocation(line: 768, column: 25, scope: !309)
!320 = !DILocation(line: 769, column: 5, scope: !309)
!321 = !DILocation(line: 770, column: 9, scope: !309)
!322 = !DILocation(line: 770, scope: !309)
!323 = !DILocation(line: 785, column: 13, scope: !309)
!324 = !DILocation(line: 785, scope: !309)
!325 = distinct !DISubprogram(name: "__decl_str_eq", linkageName: "__decl_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!326 = !DILocation(line: 804, column: 33, scope: !325)
!327 = !DILocation(line: 805, column: 5, scope: !325)
!328 = !DILocation(line: 806, column: 45, scope: !325)
!329 = !DILocation(line: 808, column: 5, scope: !325)
!330 = distinct !DISubprogram(name: "resolve_param_type_name", linkageName: "resolve_param_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332}
!332 = !DILocalVariable(name: "inner", scope: !330, file: !1, line: 494, type: !7)
!333 = !DILocation(line: 498, column: 16, scope: !330)
!334 = !DILocation(line: 500, column: 5, scope: !330)
!335 = !DILocation(line: 491, column: 32, scope: !330)
!336 = !DILocation(line: 494, column: 13, scope: !330)
!337 = !DILocation(line: 494, scope: !330)
!338 = !DILocation(line: 495, column: 13, scope: !330)
!339 = !DILocation(line: 497, column: 34, scope: !330)
!340 = !DILocation(line: 520, column: 5, scope: !341)
!341 = distinct !DISubprogram(name: "resolve_type_expr_to_llvm", linkageName: "resolve_type_expr_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!342 = !DILocation(line: 531, column: 16, scope: !286)
!343 = !DILocation(line: 528, column: 30, scope: !286)
!344 = !DILocation(line: 529, column: 32, scope: !286)
!345 = !DILocation(line: 530, column: 34, scope: !286)
!346 = distinct !DISubprogram(name: "codegen_block", linkageName: "codegen_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348, !349, !350, !351}
!348 = !DILocalVariable(name: "last_val", scope: !346, file: !1, line: 709, type: !7)
!349 = !DILocalVariable(name: "stmts", scope: !346, file: !1, line: 710, type: !7)
!350 = !DILocalVariable(name: "stmt_count", scope: !346, file: !1, line: 711, type: !7)
!351 = !DILocalVariable(name: "stmt", scope: !346, file: !1, line: 713, type: !7)
!352 = !DILocation(line: 709, column: 5, scope: !346)
!353 = !DILocation(line: 709, scope: !346)
!354 = !DILocation(line: 710, column: 5, scope: !346)
!355 = !DILocation(line: 710, scope: !346)
!356 = !DILocation(line: 711, column: 5, scope: !346)
!357 = !DILocation(line: 711, scope: !346)
!358 = !DILocation(line: 712, column: 5, scope: !346)
!359 = !DILocation(line: 713, column: 9, scope: !346)
!360 = !DILocation(line: 713, scope: !346)
!361 = !DILocation(line: 714, column: 18, scope: !346)
!362 = !DILocation(line: 716, column: 5, scope: !346)
!363 = !DILocation(line: 721, column: 5, scope: !218)
!364 = !DILocation(line: 721, scope: !218)
!365 = !DILocation(line: 722, column: 18, scope: !218)
!366 = !DILocation(line: 723, column: 5, scope: !218)
!367 = !DILocation(line: 723, scope: !218)
!368 = !DILocation(line: 518, column: 16, scope: !341)
!369 = !DILocation(line: 509, column: 30, scope: !341)
!370 = !DILocation(line: 510, column: 33, scope: !341)
!371 = !DILocation(line: 511, column: 34, scope: !341)
!372 = !DILocation(line: 516, column: 13, scope: !341)
!373 = !DILocation(line: 514, column: 17, scope: !341)
!374 = distinct !DISubprogram(name: "pre_register_fn_types", linkageName: "pre_register_fn_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !375)
!375 = !{!376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!376 = !DILocalVariable(name: "n", scope: !374, file: !1, line: 583, type: !7)
!377 = !DILocalVariable(name: "decl", scope: !374, file: !1, line: 585, type: !7)
!378 = !DILocalVariable(name: "fn_name", scope: !374, file: !1, line: 588, type: !7)
!379 = !DILocalVariable(name: "methods", scope: !374, file: !1, line: 596, type: !7)
!380 = !DILocalVariable(name: "m", scope: !374, file: !1, line: 598, type: !7)
!381 = !DILocalVariable(name: "m_name", scope: !374, file: !1, line: 600, type: !7)
!382 = !DILocalVariable(name: "method_name", scope: !374, file: !1, line: 601, type: !7)
!383 = !DILocalVariable(name: "smethods", scope: !374, file: !1, line: 608, type: !7)
!384 = !DILocalVariable(name: "sm", scope: !374, file: !1, line: 610, type: !7)
!385 = !DILocalVariable(name: "sm_name", scope: !374, file: !1, line: 611, type: !7)
!386 = !DILocalVariable(name: "smethod_name", scope: !374, file: !1, line: 612, type: !7)
!387 = !DILocation(line: 582, column: 30, scope: !374)
!388 = !DILocation(line: 583, column: 5, scope: !374)
!389 = !DILocation(line: 583, scope: !374)
!390 = !DILocation(line: 584, column: 5, scope: !374)
!391 = !DILocation(line: 585, column: 9, scope: !374)
!392 = !DILocation(line: 585, scope: !374)
!393 = !DILocation(line: 612, column: 21, scope: !374)
!394 = !DILocation(line: 588, column: 17, scope: !374)
!395 = !DILocation(line: 588, scope: !374)
!396 = !DILocation(line: 590, column: 29, scope: !374)
!397 = !DILocation(line: 596, column: 17, scope: !374)
!398 = !DILocation(line: 596, scope: !374)
!399 = !DILocation(line: 597, column: 17, scope: !374)
!400 = !DILocation(line: 601, column: 21, scope: !374)
!401 = !DILocation(line: 598, column: 21, scope: !374)
!402 = !DILocation(line: 598, scope: !374)
!403 = !DILocation(line: 600, column: 21, scope: !374)
!404 = !DILocation(line: 600, scope: !374)
!405 = !DILocation(line: 601, scope: !374)
!406 = !DILocation(line: 608, column: 17, scope: !374)
!407 = !DILocation(line: 608, scope: !374)
!408 = !DILocation(line: 609, column: 17, scope: !374)
!409 = !DILocation(line: 610, column: 21, scope: !374)
!410 = !DILocation(line: 610, scope: !374)
!411 = !DILocation(line: 611, column: 21, scope: !374)
!412 = !DILocation(line: 611, scope: !374)
!413 = !DILocation(line: 612, scope: !374)
!414 = distinct !DISubprogram(name: "register_fn_param_types", linkageName: "register_fn_param_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !415)
!415 = !{!416, !417, !418, !419, !420, !421, !422}
!416 = !DILocalVariable(name: "fn_ret", scope: !414, file: !1, line: 625, type: !7)
!417 = !DILocalVariable(name: "ret_elem_t", scope: !414, file: !1, line: 629, type: !7)
!418 = !DILocalVariable(name: "params", scope: !414, file: !1, line: 634, type: !7)
!419 = !DILocalVariable(name: "pc", scope: !414, file: !1, line: 635, type: !7)
!420 = !DILocalVariable(name: "pte", scope: !414, file: !1, line: 637, type: !7)
!421 = !DILocalVariable(name: "pname", scope: !414, file: !1, line: 638, type: !7)
!422 = !DILocalVariable(name: "key", scope: !414, file: !1, line: 640, type: !7)
!423 = !DILocation(line: 625, column: 5, scope: !414)
!424 = !DILocation(line: 625, scope: !414)
!425 = !DILocation(line: 629, column: 9, scope: !414)
!426 = !DILocation(line: 629, scope: !414)
!427 = !DILocation(line: 634, column: 5, scope: !414)
!428 = !DILocation(line: 634, scope: !414)
!429 = !DILocation(line: 635, column: 5, scope: !414)
!430 = !DILocation(line: 635, scope: !414)
!431 = !DILocation(line: 636, column: 5, scope: !414)
!432 = !DILocation(line: 637, column: 9, scope: !414)
!433 = !DILocation(line: 637, scope: !414)
!434 = !DILocation(line: 638, column: 9, scope: !414)
!435 = !DILocation(line: 638, scope: !414)
!436 = !DILocation(line: 640, column: 13, scope: !414)
!437 = !DILocation(line: 640, scope: !414)
!438 = !DILocation(line: 648, column: 17, scope: !161)
!439 = !DILocation(line: 649, column: 17, scope: !161)
!440 = !DILocation(line: 650, column: 17, scope: !161)
!441 = !DILocation(line: 651, column: 17, scope: !161)
!442 = !DILocation(line: 652, column: 17, scope: !161)
!443 = !DILocation(line: 653, column: 17, scope: !161)
!444 = !DILocation(line: 654, column: 17, scope: !161)
!445 = !DILocation(line: 655, column: 17, scope: !161)
!446 = !DILocation(line: 656, column: 17, scope: !161)
!447 = !DILocation(line: 657, column: 17, scope: !161)
!448 = !DILocation(line: 683, column: 5, scope: !171)
!449 = !DILocation(line: 683, scope: !171)
!450 = !DILocation(line: 684, column: 5, scope: !171)
!451 = !DILocation(line: 684, scope: !171)
!452 = !DILocation(line: 685, column: 5, scope: !171)
!453 = !DILocation(line: 686, column: 9, scope: !171)
!454 = !DILocation(line: 686, scope: !171)
!455 = !DILocation(line: 688, column: 9, scope: !171)
!456 = !DILocation(line: 688, scope: !171)
!457 = !DILocation(line: 689, column: 9, scope: !171)
!458 = !DILocation(line: 689, scope: !171)
!459 = !DILocation(line: 690, scope: !171)
!460 = distinct !DISubprogram(name: "__decl_str_starts_with", linkageName: "__decl_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !461)
!461 = !{!462, !463}
!462 = !DILocalVariable(name: "slen", scope: !460, file: !1, line: 813, type: !7)
!463 = !DILocalVariable(name: "plen", scope: !460, file: !1, line: 814, type: !7)
!464 = !DILocation(line: 813, column: 5, scope: !460)
!465 = !DILocation(line: 813, scope: !460)
!466 = !DILocation(line: 814, column: 5, scope: !460)
!467 = !DILocation(line: 814, scope: !460)
!468 = !DILocation(line: 815, column: 22, scope: !460)
!469 = !DILocation(line: 816, column: 5, scope: !460)
!470 = !DILocation(line: 817, column: 50, scope: !460)
!471 = !DILocation(line: 819, column: 5, scope: !460)
!472 = !DILocation(line: 824, column: 5, scope: !294)
!473 = !DILocation(line: 824, scope: !294)
!474 = !DILocation(line: 825, column: 5, scope: !294)
!475 = !DILocation(line: 827, column: 13, scope: !294)
!476 = distinct !DISubprogram(name: "platform_spec_matches", linkageName: "platform_spec_matches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !477)
!477 = !{!478, !479, !480, !481, !482, !483, !484, !485}
!478 = !DILocalVariable(name: "slen", scope: !476, file: !1, line: 851, type: !7)
!479 = !DILocalVariable(name: "plat_os", scope: !476, file: !1, line: 854, type: !7)
!480 = !DILocalVariable(name: "plat_arch", scope: !476, file: !1, line: 855, type: !7)
!481 = !DILocalVariable(name: "i", scope: !476, file: !1, line: 856, type: !7)
!482 = !DILocalVariable(name: "key_start", scope: !476, file: !1, line: 859, type: !7)
!483 = !DILocalVariable(name: "key", scope: !476, file: !1, line: 861, type: !7)
!484 = !DILocalVariable(name: "val_start", scope: !476, file: !1, line: 864, type: !7)
!485 = !DILocalVariable(name: "val", scope: !476, file: !1, line: 866, type: !7)
!486 = !DILocation(line: 851, column: 5, scope: !476)
!487 = !DILocation(line: 851, scope: !476)
!488 = !DILocation(line: 852, column: 20, scope: !476)
!489 = !DILocation(line: 854, column: 5, scope: !476)
!490 = !DILocation(line: 854, scope: !476)
!491 = !DILocation(line: 855, column: 5, scope: !476)
!492 = !DILocation(line: 855, scope: !476)
!493 = !DILocation(line: 856, column: 5, scope: !476)
!494 = !DILocation(line: 856, scope: !476)
!495 = !DILocation(line: 857, column: 5, scope: !476)
!496 = !DILocation(line: 859, column: 9, scope: !476)
!497 = !DILocation(line: 859, scope: !476)
!498 = !DILocation(line: 860, column: 9, scope: !476)
!499 = !DILocation(line: 869, column: 51, scope: !476)
!500 = !DILocation(line: 860, column: 53, scope: !476)
!501 = !DILocation(line: 861, column: 9, scope: !476)
!502 = !DILocation(line: 861, scope: !476)
!503 = !DILocation(line: 862, column: 25, scope: !476)
!504 = !DILocation(line: 864, column: 9, scope: !476)
!505 = !DILocation(line: 864, scope: !476)
!506 = !DILocation(line: 865, column: 9, scope: !476)
!507 = !DILocation(line: 865, column: 53, scope: !476)
!508 = !DILocation(line: 866, column: 9, scope: !476)
!509 = !DILocation(line: 866, scope: !476)
!510 = !DILocation(line: 867, column: 25, scope: !476)
!511 = !DILocation(line: 868, column: 47, scope: !476)
!512 = !DILocation(line: 873, column: 58, scope: !476)
!513 = !DILocation(line: 877, column: 57, scope: !476)
!514 = !DILocation(line: 879, column: 5, scope: !476)
!515 = distinct !DISubprogram(name: "__decl_substr", linkageName: "__decl_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!516 = !DILocation(line: 943, column: 5, scope: !517)
!517 = distinct !DISubprogram(name: "__decl_triple_starts_with", linkageName: "__decl_triple_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!518 = !DILocation(line: 948, column: 5, scope: !515)
!519 = distinct !DISubprogram(name: "__decl_triple_contains", linkageName: "__decl_triple_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !520)
!520 = !{!521, !522, !523, !524}
!521 = !DILocalVariable(name: "tlen", scope: !519, file: !1, line: 884, type: !7)
!522 = !DILocalVariable(name: "slen", scope: !519, file: !1, line: 885, type: !7)
!523 = !DILocalVariable(name: "i", scope: !519, file: !1, line: 887, type: !7)
!524 = !DILocalVariable(name: "matched", scope: !519, file: !1, line: 889, type: !7)
!525 = !DILocation(line: 884, column: 5, scope: !519)
!526 = !DILocation(line: 884, scope: !519)
!527 = !DILocation(line: 885, column: 5, scope: !519)
!528 = !DILocation(line: 885, scope: !519)
!529 = !DILocation(line: 886, column: 22, scope: !519)
!530 = !DILocation(line: 887, column: 5, scope: !519)
!531 = !DILocation(line: 887, scope: !519)
!532 = !DILocation(line: 888, column: 5, scope: !519)
!533 = !DILocation(line: 889, column: 9, scope: !519)
!534 = !DILocation(line: 889, scope: !519)
!535 = !DILocation(line: 890, column: 9, scope: !519)
!536 = !DILocation(line: 896, column: 5, scope: !519)
!537 = !DILocation(line: 891, column: 68, scope: !519)
!538 = !DILocation(line: 893, column: 22, scope: !519)
!539 = !DILocation(line: 894, column: 11, scope: !519)
!540 = distinct !DISubprogram(name: "__decl_arch_matches", linkageName: "__decl_arch_matches", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !541)
!541 = !{!542, !543, !544, !545, !546, !547}
!542 = !DILocalVariable(name: "slen", scope: !540, file: !1, line: 902, type: !7)
!543 = !DILocalVariable(name: "start", scope: !540, file: !1, line: 903, type: !7)
!544 = !DILocalVariable(name: "i", scope: !540, file: !1, line: 904, type: !7)
!545 = !DILocalVariable(name: "s", scope: !540, file: !1, line: 908, type: !7)
!546 = !DILocalVariable(name: "e", scope: !540, file: !1, line: 909, type: !7)
!547 = !DILocalVariable(name: "arch", scope: !540, file: !1, line: 913, type: !7)
!548 = !DILocation(line: 902, column: 5, scope: !540)
!549 = !DILocation(line: 902, scope: !540)
!550 = !DILocation(line: 903, column: 5, scope: !540)
!551 = !DILocation(line: 903, scope: !540)
!552 = !DILocation(line: 904, column: 5, scope: !540)
!553 = !DILocation(line: 904, scope: !540)
!554 = !DILocation(line: 905, column: 5, scope: !540)
!555 = !DILocation(line: 920, column: 5, scope: !540)
!556 = !DILocation(line: 908, column: 13, scope: !540)
!557 = !DILocation(line: 908, scope: !540)
!558 = !DILocation(line: 909, column: 13, scope: !540)
!559 = !DILocation(line: 909, scope: !540)
!560 = !DILocation(line: 910, column: 13, scope: !540)
!561 = !DILocation(line: 916, column: 19, scope: !540)
!562 = !DILocation(line: 918, column: 11, scope: !540)
!563 = !DILocation(line: 910, column: 59, scope: !540)
!564 = !DILocation(line: 911, column: 13, scope: !540)
!565 = !DILocation(line: 911, column: 63, scope: !540)
!566 = !DILocation(line: 913, column: 17, scope: !540)
!567 = !DILocation(line: 913, scope: !540)
!568 = !DILocation(line: 914, column: 62, scope: !540)
!569 = !DILocation(line: 931, column: 5, scope: !570)
!570 = distinct !DISubprogram(name: "__decl_triple_prefix_match", linkageName: "__decl_triple_prefix_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !571)
!571 = !{!572, !573}
!572 = !DILocalVariable(name: "tlen", scope: !570, file: !1, line: 925, type: !7)
!573 = !DILocalVariable(name: "plen", scope: !570, file: !1, line: 926, type: !7)
!574 = !DILocation(line: 936, column: 51, scope: !517)
!575 = !DILocation(line: 938, column: 41, scope: !517)
!576 = !DILocation(line: 939, column: 39, scope: !517)
!577 = !DILocation(line: 941, column: 39, scope: !517)
!578 = !DILocation(line: 942, column: 40, scope: !517)
!579 = !DILocation(line: 925, column: 5, scope: !570)
!580 = !DILocation(line: 925, scope: !570)
!581 = !DILocation(line: 926, column: 5, scope: !570)
!582 = !DILocation(line: 926, scope: !570)
!583 = !DILocation(line: 927, column: 22, scope: !570)
!584 = !DILocation(line: 928, column: 5, scope: !570)
!585 = !DILocation(line: 929, column: 55, scope: !570)

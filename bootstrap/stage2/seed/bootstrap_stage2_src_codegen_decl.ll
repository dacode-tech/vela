; ModuleID = 'bootstrap/stage2/src/codegen/decl.vl'
source_filename = "bootstrap/stage2/src/codegen/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Decl = type { i8, i64 }
%TypeExpr = type { i8, i64 }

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
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.38 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.59 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.60 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.61 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.62 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare void @mmio_register_bitfield(ptr)

declare void @mmio_register_register(ptr)

declare void @mmio_register_periph(ptr)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMGetParam(i64, i64)

declare void @LLVMSetValueName2(i64, ptr, i64)

declare void @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMAddGlobal(i64, i64, ptr)

declare i64 @LLVMGetNamedGlobal(i64, ptr)

declare void @LLVMSetInitializer(i64, i64)

declare void @LLVMSetGlobalConstant(i64, i32)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildMalloc(i64, i64, ptr)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare ptr @extract_list_elem_type_annotation(ptr)

declare ptr @extract_list_elem_type_from_te(ptr)

declare void @set_sym_list_elem_type(ptr, ptr, ptr)

declare void @set_fn_ret_list_elem_type(ptr, ptr, ptr)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, ptr, i64, i64)

declare void @vela_fn_add_naked(i64, i64)

declare void @vela_fn_add_stackless(i64, i64)

declare void @vela_fn_add_entry_attrs(i64, i64)

declare void @vela_fn_add_isr_attrs(i64, i64)

declare void @vela_fn_set_section(i64, ptr)

declare ptr @__vela_substr_after(ptr, i64)

declare i64 @stackless_pre_stack_get()

declare void @stackless_pre_stack_set(i64)

declare i1 @codegen_target_is_bare_metal(ptr)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_target_ptr_bits(ptr)

declare i64 @typed_param_to_i64(i64, i64, ptr, i64, i64, i64)

declare i64 @i64_to_typed_ret(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64, i64)

declare i64 @abi_is_typed()

declare void @abi_set_fn_ret(ptr)

declare ptr @abi_get_fn_ret()

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @vela_di_create_function(i64, i64, ptr, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare void @codegen_test_decl(ptr, ptr, i64)

declare void @codegen_foreign_block(ptr, ptr)

declare void @emit_isolated_module_registration(ptr)

define void @codegen_decl(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %decl = alloca ptr, align 8
  store ptr %1, ptr %decl, align 8
  %decl1 = load ptr, ptr %decl, align 8
  %v.i64 = ptrtoint ptr %decl1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Decl.Fn()
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm172, %match.next168, %match.arm162, %match.arm149, %match.arm136, %match.arm125, %match.arm114, %match.arm103, %match.arm93, %merge85, %match.arm56, %match.arm43, %match.arm30, %match.arm18, %match.arm7, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  ret void, !dbg !8

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %ctx2 = load i64, ptr %ctx, align 8
  %xm.ptr = inttoptr i64 %ctx2 to ptr
  %fget = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr)
  %and.l = trunc i64 %fget to i1
  br i1 %and.l, label %and.rhs, label %and.merge

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Struct(), !dbg !9
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !9
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !9
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !9
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !9
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !9

and.rhs:                                          ; preds = %match.arm
  %xm.ptr3 = inttoptr i64 %payload to ptr
  %fget4 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr3)
  %streq = call i64 @str_eq(i64 %fget4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %and.r = trunc i64 %streq to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %streq, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  ret void, !dbg !9

else:                                             ; preds = %and.merge
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !9
  %a.ptr6 = inttoptr i64 %payload to ptr, !dbg !9
  call void @codegen_fn_decl(ptr %a.ptr, ptr %a.ptr6), !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !9
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !9
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !9
  %call = call i64 @codegen_struct_decl(i64 %ctx17, i64 %payload16), !dbg !9
  store i64 %call, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.next13:                                     ; preds = %match.next
  %ctor.ptr19 = call ptr @Decl.Enum(), !dbg !9
  %ctag.ptr20 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr19, i32 0, i32 0, !dbg !9
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !9
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !9
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !9
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !9

match.arm18:                                      ; preds = %match.next13
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr26 = getelementptr inbounds nuw %Decl, ptr %subj.ptr225, i32 0, i32 1, !dbg !9
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !9
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !9
  %call29 = call i64 @codegen_enum_decl(i64 %ctx28, i64 %payload27), !dbg !9
  store i64 %call29, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.next24:                                     ; preds = %match.next13
  %ctor.ptr31 = call ptr @Decl.Impl(), !dbg !9
  %ctag.ptr32 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr31, i32 0, i32 0, !dbg !9
  %ctag.i833 = load i8, ptr %ctag.ptr32, align 1, !dbg !9
  %ctag34 = zext i8 %ctag.i833 to i64, !dbg !9
  %match.cmp35 = icmp eq i64 %tag, %ctag34, !dbg !9
  br i1 %match.cmp35, label %match.arm30, label %match.next36, !dbg !9

match.arm30:                                      ; preds = %match.next24
  %subj.ptr237 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr38 = getelementptr inbounds nuw %Decl, ptr %subj.ptr237, i32 0, i32 1, !dbg !9
  %payload39 = load i64, ptr %pay.ptr38, align 8, !dbg !9
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !9
  %a.ptr42 = inttoptr i64 %payload39 to ptr, !dbg !9
  call void @codegen_impl_decl(ptr %a.ptr41, ptr %a.ptr42), !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.next36:                                     ; preds = %match.next24
  %ctor.ptr44 = call ptr @Decl.Trait(), !dbg !9
  %ctag.ptr45 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr44, i32 0, i32 0, !dbg !9
  %ctag.i846 = load i8, ptr %ctag.ptr45, align 1, !dbg !9
  %ctag47 = zext i8 %ctag.i846 to i64, !dbg !9
  %match.cmp48 = icmp eq i64 %tag, %ctag47, !dbg !9
  br i1 %match.cmp48, label %match.arm43, label %match.next49, !dbg !9

match.arm43:                                      ; preds = %match.next36
  %subj.ptr250 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr51 = getelementptr inbounds nuw %Decl, ptr %subj.ptr250, i32 0, i32 1, !dbg !9
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !9
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !9
  %a.ptr55 = inttoptr i64 %payload52 to ptr, !dbg !9
  call void @codegen_trait_decl(ptr %a.ptr54, ptr %a.ptr55), !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.next49:                                     ; preds = %match.next36
  %ctor.ptr57 = call ptr @Decl.Use(), !dbg !9
  %ctag.ptr58 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr57, i32 0, i32 0, !dbg !9
  %ctag.i859 = load i8, ptr %ctag.ptr58, align 1, !dbg !9
  %ctag60 = zext i8 %ctag.i859 to i64, !dbg !9
  %match.cmp61 = icmp eq i64 %tag, %ctag60, !dbg !9
  br i1 %match.cmp61, label %match.arm56, label %match.next62, !dbg !9

match.arm56:                                      ; preds = %match.next49
  %subj.ptr263 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr64 = getelementptr inbounds nuw %Decl, ptr %subj.ptr263, i32 0, i32 1, !dbg !9
  %payload65 = load i64, ptr %pay.ptr64, align 8, !dbg !9
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !9
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !9
  %a.ptr68 = inttoptr i64 %payload65 to ptr, !dbg !9
  call void @codegen_use_decl(ptr %a.ptr67, ptr %a.ptr68), !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  br label %match.end, !dbg !9

match.next62:                                     ; preds = %match.next49
  %ctor.ptr70 = call ptr @Decl.Test(), !dbg !9
  %ctag.ptr71 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr70, i32 0, i32 0, !dbg !9
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !9
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !9
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !9
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !9

match.arm69:                                      ; preds = %match.next62
  %subj.ptr276 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr77 = getelementptr inbounds nuw %Decl, ptr %subj.ptr276, i32 0, i32 1, !dbg !9
  %payload78 = load i64, ptr %pay.ptr77, align 8, !dbg !9
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !9
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !9
  %fget81 = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr80), !dbg !9
  %cond82 = trunc i64 %fget81 to i1, !dbg !9
  br i1 %cond82, label %then83, label %else84, !dbg !9

match.next75:                                     ; preds = %match.next62
  %ctor.ptr94 = call ptr @Decl.TypeAlias(), !dbg !8
  %ctag.ptr95 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr94, i32 0, i32 0, !dbg !8
  %ctag.i896 = load i8, ptr %ctag.ptr95, align 1, !dbg !8
  %ctag97 = zext i8 %ctag.i896 to i64, !dbg !8
  %match.cmp98 = icmp eq i64 %tag, %ctag97, !dbg !8
  br i1 %match.cmp98, label %match.arm93, label %match.next99, !dbg !8

then83:                                           ; preds = %match.arm69
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !8
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !8
  %fget88 = call i64 @CodegenCtx.__field_get_test_names(ptr %xm.ptr87), !dbg !8
  %call89 = call i64 @List.len(i64 %fget88), !dbg !8
  %idx = alloca i64, align 8, !dbg !8
  store i64 %call89, ptr %idx, align 8, !dbg !8
    #dbg_declare(ptr %idx, !6, !DIExpression(), !10)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !8
  %a.ptr92 = inttoptr i64 %payload78 to ptr, !dbg !8
  call void @codegen_test_decl(ptr %a.ptr91, ptr %a.ptr92, i64 %call89), !dbg !8
  br label %merge85, !dbg !8

else84:                                           ; preds = %match.arm69
  br label %merge85, !dbg !8

merge85:                                          ; preds = %else84, %then83
  %ifval = phi i64 [ 0, %then83 ], [ 0, %else84 ], !dbg !8
  store i64 %ifval, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.arm93:                                      ; preds = %match.next75
  %subj.ptr2100 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr101 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2100, i32 0, i32 1, !dbg !8
  %payload102 = load i64, ptr %pay.ptr101, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next99:                                     ; preds = %match.next75
  %ctor.ptr104 = call ptr @Decl.Bitfield(), !dbg !8
  %ctag.ptr105 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr104, i32 0, i32 0, !dbg !8
  %ctag.i8106 = load i8, ptr %ctag.ptr105, align 1, !dbg !8
  %ctag107 = zext i8 %ctag.i8106 to i64, !dbg !8
  %match.cmp108 = icmp eq i64 %tag, %ctag107, !dbg !8
  br i1 %match.cmp108, label %match.arm103, label %match.next109, !dbg !8

match.arm103:                                     ; preds = %match.next99
  %subj.ptr2110 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr111 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2110, i32 0, i32 1, !dbg !8
  %payload112 = load i64, ptr %pay.ptr111, align 8, !dbg !8
  %a.ptr113 = inttoptr i64 %payload112 to ptr, !dbg !8
  call void @mmio_register_bitfield(ptr %a.ptr113), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next109:                                    ; preds = %match.next99
  %ctor.ptr115 = call ptr @Decl.Register(), !dbg !8
  %ctag.ptr116 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr115, i32 0, i32 0, !dbg !8
  %ctag.i8117 = load i8, ptr %ctag.ptr116, align 1, !dbg !8
  %ctag118 = zext i8 %ctag.i8117 to i64, !dbg !8
  %match.cmp119 = icmp eq i64 %tag, %ctag118, !dbg !8
  br i1 %match.cmp119, label %match.arm114, label %match.next120, !dbg !8

match.arm114:                                     ; preds = %match.next109
  %subj.ptr2121 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr122 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2121, i32 0, i32 1, !dbg !8
  %payload123 = load i64, ptr %pay.ptr122, align 8, !dbg !8
  %a.ptr124 = inttoptr i64 %payload123 to ptr, !dbg !8
  call void @mmio_register_register(ptr %a.ptr124), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next120:                                    ; preds = %match.next109
  %ctor.ptr126 = call ptr @Decl.Periph(), !dbg !8
  %ctag.ptr127 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr126, i32 0, i32 0, !dbg !8
  %ctag.i8128 = load i8, ptr %ctag.ptr127, align 1, !dbg !8
  %ctag129 = zext i8 %ctag.i8128 to i64, !dbg !8
  %match.cmp130 = icmp eq i64 %tag, %ctag129, !dbg !8
  br i1 %match.cmp130, label %match.arm125, label %match.next131, !dbg !8

match.arm125:                                     ; preds = %match.next120
  %subj.ptr2132 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr133 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2132, i32 0, i32 1, !dbg !8
  %payload134 = load i64, ptr %pay.ptr133, align 8, !dbg !8
  %a.ptr135 = inttoptr i64 %payload134 to ptr, !dbg !8
  call void @mmio_register_periph(ptr %a.ptr135), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next131:                                    ; preds = %match.next120
  %ctor.ptr137 = call ptr @Decl.Const(), !dbg !8
  %ctag.ptr138 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr137, i32 0, i32 0, !dbg !8
  %ctag.i8139 = load i8, ptr %ctag.ptr138, align 1, !dbg !8
  %ctag140 = zext i8 %ctag.i8139 to i64, !dbg !8
  %match.cmp141 = icmp eq i64 %tag, %ctag140, !dbg !8
  br i1 %match.cmp141, label %match.arm136, label %match.next142, !dbg !8

match.arm136:                                     ; preds = %match.next131
  %subj.ptr2143 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr144 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2143, i32 0, i32 1, !dbg !8
  %payload145 = load i64, ptr %pay.ptr144, align 8, !dbg !8
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !8
  %a.ptr148 = inttoptr i64 %payload145 to ptr, !dbg !8
  call void @codegen_module_const(ptr %a.ptr147, ptr %a.ptr148), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next142:                                    ; preds = %match.next131
  %ctor.ptr150 = call ptr @Decl.Var(), !dbg !8
  %ctag.ptr151 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr150, i32 0, i32 0, !dbg !8
  %ctag.i8152 = load i8, ptr %ctag.ptr151, align 1, !dbg !8
  %ctag153 = zext i8 %ctag.i8152 to i64, !dbg !8
  %match.cmp154 = icmp eq i64 %tag, %ctag153, !dbg !8
  br i1 %match.cmp154, label %match.arm149, label %match.next155, !dbg !8

match.arm149:                                     ; preds = %match.next142
  %subj.ptr2156 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr157 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2156, i32 0, i32 1, !dbg !8
  %payload158 = load i64, ptr %pay.ptr157, align 8, !dbg !8
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !8
  %a.ptr161 = inttoptr i64 %payload158 to ptr, !dbg !8
  call void @codegen_module_var(ptr %a.ptr160, ptr %a.ptr161), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next155:                                    ; preds = %match.next142
  %ctor.ptr163 = call ptr @Decl.Feature(), !dbg !8
  %ctag.ptr164 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr163, i32 0, i32 0, !dbg !8
  %ctag.i8165 = load i8, ptr %ctag.ptr164, align 1, !dbg !8
  %ctag166 = zext i8 %ctag.i8165 to i64, !dbg !8
  %match.cmp167 = icmp eq i64 %tag, %ctag166, !dbg !8
  br i1 %match.cmp167, label %match.arm162, label %match.next168, !dbg !8

match.arm162:                                     ; preds = %match.next155
  %subj.ptr2169 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr170 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2169, i32 0, i32 1, !dbg !8
  %payload171 = load i64, ptr %pay.ptr170, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next168:                                    ; preds = %match.next155
  %ctor.ptr173 = call ptr @Decl.ForeignBlock(), !dbg !8
  %ctag.ptr174 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr173, i32 0, i32 0, !dbg !8
  %ctag.i8175 = load i8, ptr %ctag.ptr174, align 1, !dbg !8
  %ctag176 = zext i8 %ctag.i8175 to i64, !dbg !8
  %match.cmp177 = icmp eq i64 %tag, %ctag176, !dbg !8
  br i1 %match.cmp177, label %match.arm172, label %match.end, !dbg !8

match.arm172:                                     ; preds = %match.next168
  %subj.ptr2178 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr179 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2178, i32 0, i32 1, !dbg !8
  %payload180 = load i64, ptr %pay.ptr179, align 8, !dbg !8
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !8
  %a.ptr183 = inttoptr i64 %payload180 to ptr, !dbg !8
  call void @codegen_foreign_block(ptr %a.ptr182, ptr %a.ptr183), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8
}

declare ptr @Decl.Fn(i64)

declare i64 @CodegenCtx.__field_get_test_mode(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

define void @codegen_fn_decl(ptr %0, ptr %1) !dbg !11 {
entry:
  %ctx = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %ctx, align 8, !dbg !49
  %d = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %d, align 8, !dbg !49
  %d1 = load i64, ptr %d, align 8, !dbg !56
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !56
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !56
  %params = alloca i64, align 8, !dbg !56
  store i64 %fget, ptr %params, align 8, !dbg !56
    #dbg_declare(ptr %params, !13, !DIExpression(), !57)
  %call = call i64 @List.len(i64 %fget), !dbg !58
  %param_count = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %param_count, align 8, !dbg !58
    #dbg_declare(ptr %param_count, !14, !DIExpression(), !59)
  %fn_name = alloca i64, align 8, !dbg !60
  %d2 = load i64, ptr %d, align 8, !dbg !60
  %xm.ptr3 = inttoptr i64 %d2 to ptr, !dbg !60
  %fget4 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr3), !dbg !60
  store i64 %fget4, ptr %fn_name, align 8, !dbg !60
    #dbg_declare(ptr %fn_name, !15, !DIExpression(), !61)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !60
  %fget7 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr6), !dbg !60
  %streq = call i64 @str_eq(i64 %fget7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !60
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !60
  %strne = zext i1 %strne.cmp to i64, !dbg !60
  %cond = trunc i64 %strne to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !62
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !62
  %fget10 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr9), !dbg !62
  %d11 = load i64, ptr %d, align 8, !dbg !62
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !62
  %fget13 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr12), !dbg !62
  %a.ptr = inttoptr i64 %fget10 to ptr, !dbg !62
  %a.ptr14 = inttoptr i64 %fget13 to ptr, !dbg !62
  %call15 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr14), !dbg !62
  %r.nat = ptrtoint ptr %call15 to i64, !dbg !62
  store i64 %r.nat, ptr %fn_name, align 8, !dbg !62
  br label %merge, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !62
  %fn_name16 = load i64, ptr %fn_name, align 8, !dbg !62
  %streq17 = call i64 @str_eq(i64 %fn_name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !62
  %and.l = trunc i64 %streq17 to i1, !dbg !62
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !62

and.rhs:                                          ; preds = %merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !62
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !62
  %call20 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr19), !dbg !62
  %p.nat = zext i1 %call20 to i64, !dbg !62
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !62
  %not = zext i1 %not.cmp to i64, !dbg !62
  %and.r = trunc i64 %not to i1, !dbg !62
  br label %and.merge, !dbg !62

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %not, %and.rhs ], !dbg !62
  %cond21 = trunc i64 %and to i1, !dbg !62
  br i1 %cond21, label %then22, label %else23, !dbg !62

then22:                                           ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !63
  br label %merge24, !dbg !63

else23:                                           ; preds = %and.merge
  br label %merge24, !dbg !63

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), %then22 ], [ 0, %else23 ], !dbg !63
  %d26 = load i64, ptr %d, align 8, !dbg !64
  %a.ptr27 = inttoptr i64 %d26 to ptr, !dbg !64
  %call28 = call ptr @ret_ty_name(ptr %a.ptr27), !dbg !64
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !64
  %fn_ret = alloca i64, align 8, !dbg !64
  store i64 %r.nat29, ptr %fn_ret, align 8, !dbg !64
    #dbg_declare(ptr %fn_ret, !16, !DIExpression(), !65)
  %streq30 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !64
  %strne.cmp31 = icmp eq i64 %streq30, 0, !dbg !64
  %strne32 = zext i1 %strne.cmp31 to i64, !dbg !64
  %cond33 = trunc i64 %strne32 to i1, !dbg !64
  br i1 %cond33, label %then34, label %else35, !dbg !64

then34:                                           ; preds = %merge24
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !64
  %fn_name38 = load i64, ptr %fn_name, align 8, !dbg !64
  %call39 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx37, i64 %fn_name38, i64 %r.nat29), !dbg !64
  %d40 = load i64, ptr %d, align 8, !dbg !66
  %xm.ptr41 = inttoptr i64 %d40 to ptr, !dbg !66
  %fget42 = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr41), !dbg !66
  %a.ptr43 = inttoptr i64 %fget42 to ptr, !dbg !66
  %call44 = call ptr @extract_list_elem_type_annotation(ptr %a.ptr43), !dbg !66
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !66
  %ret_elem_t = alloca i64, align 8, !dbg !66
  store i64 %r.nat45, ptr %ret_elem_t, align 8, !dbg !66
    #dbg_declare(ptr %ret_elem_t, !17, !DIExpression(), !67)
  %streq46 = call i64 @str_eq(i64 %r.nat45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !66
  %strne.cmp47 = icmp eq i64 %streq46, 0, !dbg !66
  %strne48 = zext i1 %strne.cmp47 to i64, !dbg !66
  %cond49 = trunc i64 %strne48 to i1, !dbg !66
  br i1 %cond49, label %then50, label %else51, !dbg !66

else35:                                           ; preds = %merge24
  br label %merge36, !dbg !66

merge36:                                          ; preds = %else35, %merge52
  %ifval59 = phi i64 [ %ifval58, %merge52 ], [ 0, %else35 ], !dbg !66
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !66
  %fn_name61 = load i64, ptr %fn_name, align 8, !dbg !66
  %d62 = load i64, ptr %d, align 8, !dbg !66
  %a.ptr63 = inttoptr i64 %ctx60 to ptr, !dbg !66
  %a.ptr64 = inttoptr i64 %fn_name61 to ptr, !dbg !66
  %a.ptr65 = inttoptr i64 %d62 to ptr, !dbg !66
  call void @build_and_register_typed_fn_type(ptr %a.ptr63, ptr %a.ptr64, ptr %a.ptr65), !dbg !66
  %fn_ty = alloca i64, align 8, !dbg !68
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !68
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !68
  %call68 = call i64 @codegen_target_ty_size(ptr %a.ptr67), !dbg !68
  %call69 = call i64 @LLVMFunctionType(i64 %call68, i64 0, i64 0, i64 0), !dbg !68
  store i64 %call69, ptr %fn_ty, align 8, !dbg !68
    #dbg_declare(ptr %fn_ty, !18, !DIExpression(), !69)
  %use_typed = alloca i64, align 8, !dbg !70
  store i64 0, ptr %use_typed, align 8, !dbg !70
    #dbg_declare(ptr %use_typed, !19, !DIExpression(), !71)
  %call70 = call i64 @abi_is_typed(), !dbg !70
  %ne = icmp ne i64 %call70, 0, !dbg !70
  %ne.i64 = zext i1 %ne to i64, !dbg !70
  %cond71 = trunc i64 %ne.i64 to i1, !dbg !70
  br i1 %cond71, label %then72, label %else73, !dbg !70

then50:                                           ; preds = %then34
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !66
  %fn_name54 = load i64, ptr %fn_name, align 8, !dbg !66
  %a.ptr55 = inttoptr i64 %ctx53 to ptr, !dbg !66
  %a.ptr56 = inttoptr i64 %fn_name54 to ptr, !dbg !66
  %a.ptr57 = inttoptr i64 %r.nat45 to ptr, !dbg !66
  call void @set_fn_ret_list_elem_type(ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57), !dbg !66
  br label %merge52, !dbg !66

else51:                                           ; preds = %then34
  br label %merge52, !dbg !66

merge52:                                          ; preds = %else51, %then50
  %ifval58 = phi i64 [ 0, %then50 ], [ 0, %else51 ], !dbg !66
  br label %merge36, !dbg !66

then72:                                           ; preds = %merge36
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !72
  %fn_name76 = load i64, ptr %fn_name, align 8, !dbg !72
  %call77 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx75, i64 %fn_name76), !dbg !72
  %typed_fn_ty = alloca i64, align 8, !dbg !72
  store i64 %call77, ptr %typed_fn_ty, align 8, !dbg !72
    #dbg_declare(ptr %typed_fn_ty, !20, !DIExpression(), !73)
  %ne78 = icmp ne i64 %call77, 0, !dbg !72
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !72
  %cond80 = trunc i64 %ne.i6479 to i1, !dbg !72
  br i1 %cond80, label %then81, label %else82, !dbg !72

else73:                                           ; preds = %merge36
  %gt96 = icmp sgt i64 %call, 0, !dbg !74
  %gt.i6497 = zext i1 %gt96 to i64, !dbg !74
  %cond98 = trunc i64 %gt.i6497 to i1, !dbg !74
  br i1 %cond98, label %then99, label %else100, !dbg !74

merge74:                                          ; preds = %merge101, %merge83
  %ifval109 = phi i64 [ %ifval95, %merge83 ], [ %ifval108, %merge101 ], !dbg !75
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !76
  %xm.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !76
  %fget112 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr111), !dbg !76
  %fn_name113 = load i64, ptr %fn_name, align 8, !dbg !76
  %a.ptr114 = inttoptr i64 %fn_name113 to ptr, !dbg !76
  %call115 = call i64 @LLVMGetNamedFunction(i64 %fget112, ptr %a.ptr114), !dbg !76
  %existing = alloca i64, align 8, !dbg !76
  store i64 %call115, ptr %existing, align 8, !dbg !76
    #dbg_declare(ptr %existing, !21, !DIExpression(), !77)
  %fn_val = alloca i64, align 8, !dbg !78
  store i64 %call115, ptr %fn_val, align 8, !dbg !78
    #dbg_declare(ptr %fn_val, !22, !DIExpression(), !79)
  %eq = icmp eq i64 %call115, 0, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond116 = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond116, label %then117, label %else118, !dbg !78

then81:                                           ; preds = %then72
  store i64 %call77, ptr %fn_ty, align 8, !dbg !80
  store i64 1, ptr %use_typed, align 8, !dbg !81
  br label %merge83, !dbg !81

else82:                                           ; preds = %then72
  %gt = icmp sgt i64 %call, 0, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond84 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond84, label %then85, label %else86, !dbg !81

merge83:                                          ; preds = %merge87, %then81
  %ifval95 = phi i64 [ 1, %then81 ], [ %ifval94, %merge87 ], !dbg !74
  br label %merge74, !dbg !74

then85:                                           ; preds = %else82
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !74
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !74
  %a.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !74
  %call91 = call i64 @codegen_target_ty_size(ptr %a.ptr90), !dbg !74
  %a.ptr92 = inttoptr i64 %ctx88 to ptr, !dbg !74
  %call93 = call i64 @make_fn_type_all_i64(ptr %a.ptr92, i64 %call91, i64 %call), !dbg !74
  store i64 %call93, ptr %fn_ty, align 8, !dbg !74
  br label %merge87, !dbg !74

else86:                                           ; preds = %else82
  br label %merge87, !dbg !74

merge87:                                          ; preds = %else86, %then85
  %ifval94 = phi i64 [ %call93, %then85 ], [ 0, %else86 ], !dbg !74
  br label %merge83, !dbg !74

then99:                                           ; preds = %else73
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !75
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !75
  %a.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !75
  %call105 = call i64 @codegen_target_ty_size(ptr %a.ptr104), !dbg !75
  %a.ptr106 = inttoptr i64 %ctx102 to ptr, !dbg !75
  %call107 = call i64 @make_fn_type_all_i64(ptr %a.ptr106, i64 %call105, i64 %call), !dbg !75
  store i64 %call107, ptr %fn_ty, align 8, !dbg !75
  br label %merge101, !dbg !75

else100:                                          ; preds = %else73
  br label %merge101, !dbg !75

merge101:                                         ; preds = %else100, %then99
  %ifval108 = phi i64 [ %call107, %then99 ], [ 0, %else100 ], !dbg !75
  br label %merge74, !dbg !75

then117:                                          ; preds = %merge74
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !82
  %fget122 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr121), !dbg !82
  %fn_name123 = load i64, ptr %fn_name, align 8, !dbg !82
  %fn_ty124 = load i64, ptr %fn_ty, align 8, !dbg !82
  %a.ptr125 = inttoptr i64 %fn_name123 to ptr, !dbg !82
  %call126 = call i64 @LLVMAddFunction(i64 %fget122, ptr %a.ptr125, i64 %fn_ty124), !dbg !82
  store i64 %call126, ptr %fn_val, align 8, !dbg !82
  br label %merge119, !dbg !82

else118:                                          ; preds = %merge74
  br label %merge119, !dbg !82

merge119:                                         ; preds = %else118, %then117
  %ifval127 = phi i64 [ %call126, %then117 ], [ 0, %else118 ], !dbg !82
  %d128 = load i64, ptr %d, align 8, !dbg !82
  %xm.ptr129 = inttoptr i64 %d128 to ptr, !dbg !82
  %fget130 = call i64 @FnDecl.__field_get_is_pub(ptr %xm.ptr129), !dbg !82
  %or.l = trunc i64 %fget130 to i1, !dbg !82
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !82

or.rhs:                                           ; preds = %merge119
  %d131 = load i64, ptr %d, align 8, !dbg !82
  %xm.ptr132 = inttoptr i64 %d131 to ptr, !dbg !82
  %fget133 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr132), !dbg !82
  %streq134 = call i64 @str_eq(i64 %fget133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !82
  br label %or.merge, !dbg !82

or.merge:                                         ; preds = %or.rhs, %merge119
  %or = phi i64 [ 1, %merge119 ], [ %streq134, %or.rhs ], !dbg !82
  %or.l135 = trunc i64 %or to i1, !dbg !82
  br i1 %or.l135, label %or.merge137, label %or.rhs136, !dbg !82

or.rhs136:                                        ; preds = %or.merge
  %d138 = load i64, ptr %d, align 8, !dbg !82
  %xm.ptr139 = inttoptr i64 %d138 to ptr, !dbg !82
  %fget140 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr139), !dbg !82
  %not.cmp141 = icmp eq i64 %fget140, 0, !dbg !82
  %not142 = zext i1 %not.cmp141 to i64, !dbg !82
  br label %or.merge137, !dbg !82

or.merge137:                                      ; preds = %or.rhs136, %or.merge
  %or143 = phi i64 [ 1, %or.merge ], [ %not142, %or.rhs136 ], !dbg !82
  %cond144 = trunc i64 %or143 to i1, !dbg !82
  br i1 %cond144, label %then145, label %else146, !dbg !82

then145:                                          ; preds = %or.merge137
  %fn_val148 = load i64, ptr %fn_val, align 8, !dbg !82
  call void @LLVMSetLinkage(i64 %fn_val148, i64 0), !dbg !82
  br label %merge147, !dbg !82

else146:                                          ; preds = %or.merge137
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !82
  %fget151 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr150), !dbg !82
  %streq152 = call i64 @str_eq(i64 %fget151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !82
  %strne.cmp153 = icmp eq i64 %streq152, 0, !dbg !82
  %strne154 = zext i1 %strne.cmp153 to i64, !dbg !82
  %cond155 = trunc i64 %strne154 to i1, !dbg !82
  br i1 %cond155, label %then156, label %else157, !dbg !82

merge147:                                         ; preds = %merge158, %then145
  %ifval162 = phi i64 [ 0, %then145 ], [ %ifval161, %merge158 ], !dbg !82
  %d163 = load i64, ptr %d, align 8, !dbg !82
  %xm.ptr164 = inttoptr i64 %d163 to ptr, !dbg !82
  %fget165 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr164), !dbg !82
  %not.cmp166 = icmp eq i64 %fget165, 0, !dbg !82
  %not167 = zext i1 %not.cmp166 to i64, !dbg !82
  %cond168 = trunc i64 %not167 to i1, !dbg !82
  br i1 %cond168, label %then169, label %else170, !dbg !82

then156:                                          ; preds = %else146
  %fn_val159 = load i64, ptr %fn_val, align 8, !dbg !82
  call void @LLVMSetLinkage(i64 %fn_val159, i64 0), !dbg !82
  br label %merge158, !dbg !82

else157:                                          ; preds = %else146
  %fn_val160 = load i64, ptr %fn_val, align 8, !dbg !82
  call void @LLVMSetLinkage(i64 %fn_val160, i64 8), !dbg !82
  br label %merge158, !dbg !82

merge158:                                         ; preds = %else157, %then156
  %ifval161 = phi i64 [ 0, %then156 ], [ 0, %else157 ], !dbg !82
  br label %merge147, !dbg !82

then169:                                          ; preds = %merge147
  ret void, !dbg !83

else170:                                          ; preds = %merge147
  br label %merge171, !dbg !83

merge171:                                         ; preds = %else170
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !83
  %fn_val173 = load i64, ptr %fn_val, align 8, !dbg !83
  %d174 = load i64, ptr %d, align 8, !dbg !83
  %a.ptr175 = inttoptr i64 %ctx172 to ptr, !dbg !83
  %a.ptr176 = inttoptr i64 %d174 to ptr, !dbg !83
  call void @apply_fn_annotations(ptr %a.ptr175, i64 %fn_val173, ptr %a.ptr176), !dbg !83
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !84
  %xm.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !84
  %fget179 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr178), !dbg !84
  %prev_di_scope = alloca i64, align 8, !dbg !84
  store i64 %fget179, ptr %prev_di_scope, align 8, !dbg !84
    #dbg_declare(ptr %prev_di_scope, !23, !DIExpression(), !85)
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !84
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !84
  %fget182 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr181), !dbg !84
  %cond183 = trunc i64 %fget182 to i1, !dbg !84
  br i1 %cond183, label %then184, label %else185, !dbg !84

then184:                                          ; preds = %merge171
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !86
  %fget189 = call i64 @CodegenCtx.__field_get_di_builder(ptr %xm.ptr188), !dbg !86
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr191 = inttoptr i64 %ctx190 to ptr, !dbg !86
  %fget192 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr191), !dbg !86
  %fn_name193 = load i64, ptr %fn_name, align 8, !dbg !86
  %ctx194 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr195 = inttoptr i64 %ctx194 to ptr, !dbg !86
  %fget196 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr195), !dbg !86
  %a.ptr197 = inttoptr i64 %fn_name193 to ptr, !dbg !86
  %call198 = call i64 @vela_di_create_function(i64 %fget189, i64 %fget192, ptr %a.ptr197, i64 %fget196, i64 0), !dbg !86
  %di_sp = alloca i64, align 8, !dbg !86
  store i64 %call198, ptr %di_sp, align 8, !dbg !86
    #dbg_declare(ptr %di_sp, !24, !DIExpression(), !87)
  %fn_val199 = load i64, ptr %fn_val, align 8, !dbg !86
  %call200 = call i64 @vela_di_set_subprogram(i64 %fn_val199, i64 %call198), !dbg !86
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !88
  %fset = call i64 @CodegenCtx.__field_set_di_scope(ptr %xm.ptr202, i64 %call198), !dbg !88
  br label %merge186, !dbg !88

else185:                                          ; preds = %merge171
  br label %merge186, !dbg !88

merge186:                                         ; preds = %else185, %then184
  %ifval203 = phi i64 [ %call198, %then184 ], [ 0, %else185 ], !dbg !88
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !89
  %fget206 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr205), !dbg !89
  %prev_fn = alloca i64, align 8, !dbg !89
  store i64 %fget206, ptr %prev_fn, align 8, !dbg !89
    #dbg_declare(ptr %prev_fn, !25, !DIExpression(), !90)
  %fn_val207 = load i64, ptr %fn_val, align 8, !dbg !91
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !91
  %xm.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !91
  %fset210 = call i64 @CodegenCtx.__field_set_current_fn(ptr %xm.ptr209, i64 %fn_val207), !dbg !91
  %call211 = call i64 @abi_is_typed(), !dbg !91
  %ne212 = icmp ne i64 %call211, 0, !dbg !91
  %ne.i64213 = zext i1 %ne212 to i64, !dbg !91
  %cond214 = trunc i64 %ne.i64213 to i1, !dbg !91
  br i1 %cond214, label %then215, label %else216, !dbg !91

then215:                                          ; preds = %merge186
  %use_typed218 = load i64, ptr %use_typed, align 8, !dbg !91
  %and.l219 = trunc i64 %use_typed218 to i1, !dbg !91
  br i1 %and.l219, label %and.rhs220, label %and.merge221, !dbg !91

else216:                                          ; preds = %merge186
  br label %merge217, !dbg !91

merge217:                                         ; preds = %else216, %merge238
  %ifval249 = phi i64 [ %ifval248, %merge238 ], [ 0, %else216 ], !dbg !91
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !92
  %xm.ptr251 = inttoptr i64 %ctx250 to ptr, !dbg !92
  %fget252 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr251), !dbg !92
  %fn_val253 = load i64, ptr %fn_val, align 8, !dbg !92
  %call254 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget252, i64 %fn_val253, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %entry255 = alloca i64, align 8, !dbg !92
  store i64 %call254, ptr %entry255, align 8, !dbg !92
    #dbg_declare(ptr %entry255, !26, !DIExpression(), !93)
  %ctx256 = load i64, ptr %ctx, align 8, !dbg !92
  %xm.ptr257 = inttoptr i64 %ctx256 to ptr, !dbg !92
  %fget258 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr257), !dbg !92
  call void @LLVMPositionBuilderAtEnd(i64 %fget258, i64 %call254), !dbg !92
  %fn_name259 = load i64, ptr %fn_name, align 8, !dbg !92
  %streq260 = call i64 @str_eq(i64 %fn_name259, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !92
  %cond261 = trunc i64 %streq260 to i1, !dbg !92
  br i1 %cond261, label %then262, label %else263, !dbg !92

and.rhs220:                                       ; preds = %then215
  %streq222 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !91
  %strne.cmp223 = icmp eq i64 %streq222, 0, !dbg !91
  %strne224 = zext i1 %strne.cmp223 to i64, !dbg !91
  %and.r225 = trunc i64 %strne224 to i1, !dbg !91
  br label %and.merge221, !dbg !91

and.merge221:                                     ; preds = %and.rhs220, %then215
  %and226 = phi i64 [ 0, %then215 ], [ %strne224, %and.rhs220 ], !dbg !91
  %and.l227 = trunc i64 %and226 to i1, !dbg !91
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !91

and.rhs228:                                       ; preds = %and.merge221
  %streq230 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !91
  %strne.cmp231 = icmp eq i64 %streq230, 0, !dbg !91
  %strne232 = zext i1 %strne.cmp231 to i64, !dbg !91
  %and.r233 = trunc i64 %strne232 to i1, !dbg !91
  br label %and.merge229, !dbg !91

and.merge229:                                     ; preds = %and.rhs228, %and.merge221
  %and234 = phi i64 [ 0, %and.merge221 ], [ %strne232, %and.rhs228 ], !dbg !91
  %cond235 = trunc i64 %and234 to i1, !dbg !91
  br i1 %cond235, label %then236, label %else237, !dbg !91

then236:                                          ; preds = %and.merge229
  %a.ptr239 = inttoptr i64 %r.nat29 to ptr, !dbg !91
  call void @abi_set_fn_ret(ptr %a.ptr239), !dbg !91
  br label %merge238, !dbg !91

else237:                                          ; preds = %and.merge229
  %use_typed240 = load i64, ptr %use_typed, align 8, !dbg !91
  %not.cmp241 = icmp eq i64 %use_typed240, 0, !dbg !91
  %not242 = zext i1 %not.cmp241 to i64, !dbg !91
  %cond243 = trunc i64 %not242 to i1, !dbg !91
  br i1 %cond243, label %then244, label %else245, !dbg !91

merge238:                                         ; preds = %merge246, %then236
  %ifval248 = phi i64 [ 0, %then236 ], [ %ifval247, %merge246 ], !dbg !91
  br label %merge217, !dbg !91

then244:                                          ; preds = %else237
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !91
  br label %merge246, !dbg !91

else245:                                          ; preds = %else237
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !91
  br label %merge246, !dbg !91

merge246:                                         ; preds = %else245, %then244
  %ifval247 = phi i64 [ 0, %then244 ], [ 0, %else245 ], !dbg !91
  br label %merge238, !dbg !91

then262:                                          ; preds = %merge217
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !92
  %a.ptr266 = inttoptr i64 %ctx265 to ptr, !dbg !92
  call void @emit_isolated_module_registration(ptr %a.ptr266), !dbg !92
  br label %merge264, !dbg !92

else263:                                          ; preds = %merge217
  br label %merge264, !dbg !92

merge264:                                         ; preds = %else263, %then262
  %ifval267 = phi i64 [ 0, %then262 ], [ 0, %else263 ], !dbg !92
  %ctx268 = load i64, ptr %ctx, align 8, !dbg !92
  %call269 = call i64 @CodegenCtx.push_scope(i64 %ctx268), !dbg !92
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !92
  %call271 = call i64 @CodegenCtx.clear_defers(i64 %ctx270), !dbg !92
  %call272 = call i64 @stackless_pre_stack_get(), !dbg !94
  %saved_stackless = alloca i64, align 8, !dbg !94
  store i64 %call272, ptr %saved_stackless, align 8, !dbg !94
    #dbg_declare(ptr %saved_stackless, !27, !DIExpression(), !95)
  call void @stackless_pre_stack_set(i64 0), !dbg !94
  %d273 = load i64, ptr %d, align 8, !dbg !96
  %xm.ptr274 = inttoptr i64 %d273 to ptr, !dbg !96
  %fget275 = call i64 @FnDecl.__field_get_annotations(ptr %xm.ptr274), !dbg !96
  %anns2 = alloca i64, align 8, !dbg !96
  store i64 %fget275, ptr %anns2, align 8, !dbg !96
    #dbg_declare(ptr %anns2, !28, !DIExpression(), !97)
  %call276 = call i64 @List.len(i64 %fget275), !dbg !98
  %ann_count2 = alloca i64, align 8, !dbg !98
  store i64 %call276, ptr %ann_count2, align 8, !dbg !98
    #dbg_declare(ptr %ann_count2, !29, !DIExpression(), !99)
  %aidx = alloca i64, align 8, !dbg !100
  store i64 0, ptr %aidx, align 8, !dbg !100
    #dbg_declare(ptr %aidx, !30, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge286, %merge264
  %aidx277 = load i64, ptr %aidx, align 8, !dbg !102
  %lt = icmp slt i64 %aidx277, %call276, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond278 = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond278, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %aidx279 = load i64, ptr %aidx, align 8, !dbg !102
  %idx = call i64 @List.__index(i64 %fget275, i64 %aidx279), !dbg !102
  %a.ptr280 = inttoptr i64 %idx to ptr, !dbg !102
  %call281 = call i1 @__decl_str_eq(ptr %a.ptr280, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %p.nat282 = zext i1 %call281 to i64, !dbg !102
  %cond283 = trunc i64 %p.nat282 to i1, !dbg !102
  br i1 %cond283, label %then284, label %else285, !dbg !102

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

then284:                                          ; preds = %while.body
  call void @stackless_pre_stack_set(i64 1), !dbg !102
  br label %merge286, !dbg !102

else285:                                          ; preds = %while.body
  br label %merge286, !dbg !102

merge286:                                         ; preds = %else285, %then284
  %ifval287 = phi i64 [ 0, %then284 ], [ 0, %else285 ], !dbg !102
  %aidx288 = load i64, ptr %aidx, align 8, !dbg !104
  %add = add i64 %aidx288, 1, !dbg !104
  store i64 %add, ptr %aidx, align 8, !dbg !104
  br label %while.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %while.end
  %i289 = load i64, ptr %i, align 8, !dbg !103
  %cmp = icmp slt i64 %i289, %call, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %fn_val290 = load i64, ptr %fn_val, align 8, !dbg !105
  %i291 = load i64, ptr %i, align 8, !dbg !105
  %call292 = call i64 @LLVMGetParam(i64 %fn_val290, i64 %i291), !dbg !105
  %param_val = alloca i64, align 8, !dbg !105
  store i64 %call292, ptr %param_val, align 8, !dbg !105
    #dbg_declare(ptr %param_val, !31, !DIExpression(), !106)
  %i293 = load i64, ptr %i, align 8, !dbg !107
  %idx294 = call i64 @List.__index(i64 %fget, i64 %i293), !dbg !107
  %call295 = call i64 @Param.__field_get_name(i64 %idx294), !dbg !107
  %param_name = alloca i64, align 8, !dbg !107
  store i64 %call295, ptr %param_name, align 8, !dbg !107
    #dbg_declare(ptr %param_name, !32, !DIExpression(), !108)
  %i296 = load i64, ptr %i, align 8, !dbg !109
  %idx297 = call i64 @List.__index(i64 %fget, i64 %i296), !dbg !109
  %call298 = call i64 @Param.__field_get_type_expr(i64 %idx297), !dbg !109
  %pte = alloca i64, align 8, !dbg !109
  store i64 %call298, ptr %pte, align 8, !dbg !109
    #dbg_declare(ptr %pte, !33, !DIExpression(), !110)
  %a.ptr299 = inttoptr i64 %call298 to ptr, !dbg !111
  %call300 = call ptr @resolve_param_type_name(ptr %a.ptr299), !dbg !111
  %r.nat301 = ptrtoint ptr %call300 to i64, !dbg !111
  %param_type_name = alloca i64, align 8, !dbg !111
  store i64 %r.nat301, ptr %param_type_name, align 8, !dbg !111
    #dbg_declare(ptr %param_type_name, !34, !DIExpression(), !112)
  %a.ptr302 = inttoptr i64 %call298 to ptr, !dbg !113
  %call303 = call ptr @resolve_param_type_for_abi(ptr %a.ptr302), !dbg !113
  %r.nat304 = ptrtoint ptr %call303 to i64, !dbg !113
  %param_abi_name = alloca i64, align 8, !dbg !113
  store i64 %r.nat304, ptr %param_abi_name, align 8, !dbg !113
    #dbg_declare(ptr %param_abi_name, !35, !DIExpression(), !114)
  %a.ptr305 = inttoptr i64 %call298 to ptr, !dbg !115
  %call306 = call ptr @extract_list_elem_type_from_te(ptr %a.ptr305), !dbg !115
  %r.nat307 = ptrtoint ptr %call306 to i64, !dbg !115
  %param_elem_t = alloca i64, align 8, !dbg !115
  store i64 %r.nat307, ptr %param_elem_t, align 8, !dbg !115
    #dbg_declare(ptr %param_elem_t, !36, !DIExpression(), !116)
  %call308 = call i64 @stackless_pre_stack_get(), !dbg !115
  %ne309 = icmp ne i64 %call308, 0, !dbg !115
  %ne.i64310 = zext i1 %ne309 to i64, !dbg !115
  %cond311 = trunc i64 %ne.i64310 to i1, !dbg !115
  br i1 %cond311, label %then312, label %else313, !dbg !115

for.inc:                                          ; preds = %merge425
  %i.cur = load i64, ptr %i, align 8, !dbg !117
  %i.next = add i64 %i.cur, 1, !dbg !117
  store i64 %i.next, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.end:                                          ; preds = %for.cond
  %d431 = load i64, ptr %d, align 8, !dbg !118
  %xm.ptr432 = inttoptr i64 %d431 to ptr, !dbg !118
  %fget433 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr432), !dbg !118
  %body = alloca i64, align 8, !dbg !118
  store i64 %fget433, ptr %body, align 8, !dbg !118
    #dbg_declare(ptr %body, !42, !DIExpression(), !119)
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !120
  %a.ptr435 = inttoptr i64 %ctx434 to ptr, !dbg !120
  %a.ptr436 = inttoptr i64 %fget433 to ptr, !dbg !120
  %call437 = call i64 @codegen_block(ptr %a.ptr435, ptr %a.ptr436), !dbg !120
  %body_result = alloca i64, align 8, !dbg !120
  store i64 %call437, ptr %body_result, align 8, !dbg !120
    #dbg_declare(ptr %body_result, !43, !DIExpression(), !121)
  %ctx438 = load i64, ptr %ctx, align 8, !dbg !120
  %a.ptr439 = inttoptr i64 %ctx438 to ptr, !dbg !120
  %call440 = call i1 @block_has_terminator(ptr %a.ptr439), !dbg !120
  %p.nat441 = zext i1 %call440 to i64, !dbg !120
  %not.cmp442 = icmp eq i64 %p.nat441, 0, !dbg !120
  %not443 = zext i1 %not.cmp442 to i64, !dbg !120
  %cond444 = trunc i64 %not443 to i1, !dbg !120
  br i1 %cond444, label %then445, label %else446, !dbg !120

then312:                                          ; preds = %for.body
  %use_typed315 = load i64, ptr %use_typed, align 8, !dbg !115
  %cond316 = trunc i64 %use_typed315 to i1, !dbg !115
  br i1 %cond316, label %then317, label %else318, !dbg !115

else313:                                          ; preds = %for.body
  %use_typed339 = load i64, ptr %use_typed, align 8, !dbg !122
  %cond340 = trunc i64 %use_typed339 to i1, !dbg !122
  br i1 %cond340, label %then341, label %else342, !dbg !122

merge314:                                         ; preds = %merge343, %merge319
  %ifval418 = phi i64 [ %ifval338, %merge319 ], [ %ifval417, %merge343 ], !dbg !117
  %streq419 = call i64 @str_eq(i64 %r.nat307, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !117
  %strne.cmp420 = icmp eq i64 %streq419, 0, !dbg !117
  %strne421 = zext i1 %strne.cmp420 to i64, !dbg !117
  %cond422 = trunc i64 %strne421 to i1, !dbg !117
  br i1 %cond422, label %then423, label %else424, !dbg !117

then317:                                          ; preds = %then312
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !122
  %fget322 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr321), !dbg !122
  %ctx323 = load i64, ptr %ctx, align 8, !dbg !122
  %a.ptr324 = inttoptr i64 %ctx323 to ptr, !dbg !122
  %call325 = call i64 @codegen_target_ty_size(ptr %a.ptr324), !dbg !122
  %ctx326 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr327 = inttoptr i64 %ctx326 to ptr, !dbg !122
  %fget328 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr327), !dbg !122
  %ctx329 = load i64, ptr %ctx, align 8, !dbg !122
  %a.ptr330 = inttoptr i64 %ctx329 to ptr, !dbg !122
  %call331 = call i64 @codegen_target_ptr_bits(ptr %a.ptr330), !dbg !122
  %a.ptr332 = inttoptr i64 %r.nat304 to ptr, !dbg !122
  %call333 = call i64 @typed_param_to_i64(i64 %fget322, i64 %call292, ptr %a.ptr332, i64 %call325, i64 %fget328, i64 %call331), !dbg !122
  %as_internal = alloca i64, align 8, !dbg !122
  store i64 %call333, ptr %as_internal, align 8, !dbg !122
    #dbg_declare(ptr %as_internal, !37, !DIExpression(), !123)
  %ctx334 = load i64, ptr %ctx, align 8, !dbg !122
  %call335 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx334, i64 %call295, i64 %call333, i64 0, i64 %r.nat301), !dbg !122
  br label %merge319, !dbg !122

else318:                                          ; preds = %then312
  %ctx336 = load i64, ptr %ctx, align 8, !dbg !122
  %call337 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx336, i64 %call295, i64 %call292, i64 0, i64 %r.nat301), !dbg !122
  br label %merge319, !dbg !122

merge319:                                         ; preds = %else318, %then317
  %ifval338 = phi i64 [ %call335, %then317 ], [ %call337, %else318 ], !dbg !122
  br label %merge314, !dbg !122

then341:                                          ; preds = %else313
  %alloca_ty = alloca i64, align 8, !dbg !124
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !124
  %a.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !124
  %call346 = call i64 @codegen_target_ty_size(ptr %a.ptr345), !dbg !124
  store i64 %call346, ptr %alloca_ty, align 8, !dbg !124
    #dbg_declare(ptr %alloca_ty, !38, !DIExpression(), !125)
  %ctx347 = load i64, ptr %ctx, align 8, !dbg !124
  %call348 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx347, i64 %r.nat301), !dbg !124
  %ne349 = icmp ne i64 %call348, 0, !dbg !124
  %ne.i64350 = zext i1 %ne349 to i64, !dbg !124
  %or.l351 = trunc i64 %ne.i64350 to i1, !dbg !124
  br i1 %or.l351, label %or.merge353, label %or.rhs352, !dbg !124

else342:                                          ; preds = %else313
  %ctx403 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr404 = inttoptr i64 %ctx403 to ptr, !dbg !117
  %fget405 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr404), !dbg !117
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr407 = inttoptr i64 %ctx406 to ptr, !dbg !117
  %call408 = call i64 @codegen_target_ty_size(ptr %a.ptr407), !dbg !117
  %call409 = call i64 @LLVMBuildAlloca(i64 %fget405, i64 %call408, i64 %call295), !dbg !117
  %alloca410 = alloca i64, align 8, !dbg !117
  store i64 %call409, ptr %alloca410, align 8, !dbg !117
    #dbg_declare(ptr %alloca410, !41, !DIExpression(), !126)
  %ctx411 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr412 = inttoptr i64 %ctx411 to ptr, !dbg !117
  %fget413 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr412), !dbg !117
  %call414 = call i64 @LLVMBuildStore(i64 %fget413, i64 %call292, i64 %call409), !dbg !117
  %ctx415 = load i64, ptr %ctx, align 8, !dbg !117
  %call416 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx415, i64 %call295, i64 %call409, i64 1, i64 %r.nat301), !dbg !117
  br label %merge343, !dbg !117

merge343:                                         ; preds = %else342, %merge372
  %ifval417 = phi i64 [ %call402, %merge372 ], [ %call416, %else342 ], !dbg !117
  br label %merge314, !dbg !117

or.rhs352:                                        ; preds = %then341
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !124
  %call355 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx354, i64 %r.nat301), !dbg !124
  %ne356 = icmp ne i64 %call355, 0, !dbg !124
  %ne.i64357 = zext i1 %ne356 to i64, !dbg !124
  br label %or.merge353, !dbg !124

or.merge353:                                      ; preds = %or.rhs352, %then341
  %or358 = phi i64 [ 1, %then341 ], [ %ne.i64357, %or.rhs352 ], !dbg !124
  %or.l359 = trunc i64 %or358 to i1, !dbg !124
  br i1 %or.l359, label %or.merge361, label %or.rhs360, !dbg !124

or.rhs360:                                        ; preds = %or.merge353
  %streq362 = call i64 @str_eq(i64 %r.nat301, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !124
  br label %or.merge361, !dbg !124

or.merge361:                                      ; preds = %or.rhs360, %or.merge353
  %or363 = phi i64 [ 1, %or.merge353 ], [ %streq362, %or.rhs360 ], !dbg !124
  %or.l364 = trunc i64 %or363 to i1, !dbg !124
  br i1 %or.l364, label %or.merge366, label %or.rhs365, !dbg !124

or.rhs365:                                        ; preds = %or.merge361
  %streq367 = call i64 @str_eq(i64 %r.nat304, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !124
  br label %or.merge366, !dbg !124

or.merge366:                                      ; preds = %or.rhs365, %or.merge361
  %or368 = phi i64 [ 1, %or.merge361 ], [ %streq367, %or.rhs365 ], !dbg !124
  %cond369 = trunc i64 %or368 to i1, !dbg !124
  br i1 %cond369, label %then370, label %else371, !dbg !124

then370:                                          ; preds = %or.merge366
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !127
  %xm.ptr374 = inttoptr i64 %ctx373 to ptr, !dbg !127
  %fget375 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr374), !dbg !127
  store i64 %fget375, ptr %alloca_ty, align 8, !dbg !127
  br label %merge372, !dbg !127

else371:                                          ; preds = %or.merge366
  br label %merge372, !dbg !127

merge372:                                         ; preds = %else371, %then370
  %ifval376 = phi i64 [ %fget375, %then370 ], [ 0, %else371 ], !dbg !127
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !128
  %fget379 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr378), !dbg !128
  %alloca_ty380 = load i64, ptr %alloca_ty, align 8, !dbg !128
  %call381 = call i64 @LLVMBuildAlloca(i64 %fget379, i64 %alloca_ty380, i64 %call295), !dbg !128
  %alloca = alloca i64, align 8, !dbg !128
  store i64 %call381, ptr %alloca, align 8, !dbg !128
    #dbg_declare(ptr %alloca, !39, !DIExpression(), !129)
  %ctx382 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr383 = inttoptr i64 %ctx382 to ptr, !dbg !130
  %fget384 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr383), !dbg !130
  %ctx385 = load i64, ptr %ctx, align 8, !dbg !130
  %a.ptr386 = inttoptr i64 %ctx385 to ptr, !dbg !130
  %call387 = call i64 @codegen_target_ty_size(ptr %a.ptr386), !dbg !130
  %ctx388 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr389 = inttoptr i64 %ctx388 to ptr, !dbg !130
  %fget390 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr389), !dbg !130
  %ctx391 = load i64, ptr %ctx, align 8, !dbg !130
  %a.ptr392 = inttoptr i64 %ctx391 to ptr, !dbg !130
  %call393 = call i64 @codegen_target_ptr_bits(ptr %a.ptr392), !dbg !130
  %a.ptr394 = inttoptr i64 %r.nat304 to ptr, !dbg !130
  %call395 = call i64 @typed_param_to_i64(i64 %fget384, i64 %call292, ptr %a.ptr394, i64 %call387, i64 %fget390, i64 %call393), !dbg !130
  %as_internal396 = alloca i64, align 8, !dbg !130
  store i64 %call395, ptr %as_internal396, align 8, !dbg !130
    #dbg_declare(ptr %as_internal396, !40, !DIExpression(), !131)
  %ctx397 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr398 = inttoptr i64 %ctx397 to ptr, !dbg !130
  %fget399 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr398), !dbg !130
  %call400 = call i64 @LLVMBuildStore(i64 %fget399, i64 %call395, i64 %call381), !dbg !130
  %ctx401 = load i64, ptr %ctx, align 8, !dbg !130
  %call402 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx401, i64 %call295, i64 %call381, i64 1, i64 %r.nat301), !dbg !130
  br label %merge343, !dbg !130

then423:                                          ; preds = %merge314
  %ctx426 = load i64, ptr %ctx, align 8, !dbg !117
  %a.ptr427 = inttoptr i64 %ctx426 to ptr, !dbg !117
  %a.ptr428 = inttoptr i64 %call295 to ptr, !dbg !117
  %a.ptr429 = inttoptr i64 %r.nat307 to ptr, !dbg !117
  call void @set_sym_list_elem_type(ptr %a.ptr427, ptr %a.ptr428, ptr %a.ptr429), !dbg !117
  br label %merge425, !dbg !117

else424:                                          ; preds = %merge314
  br label %merge425, !dbg !117

merge425:                                         ; preds = %else424, %then423
  %ifval430 = phi i64 [ 0, %then423 ], [ 0, %else424 ], !dbg !117
  br label %for.inc, !dbg !117

then445:                                          ; preds = %for.end
  %use_typed448 = load i64, ptr %use_typed, align 8, !dbg !120
  %and.l449 = trunc i64 %use_typed448 to i1, !dbg !120
  br i1 %and.l449, label %and.rhs450, label %and.merge451, !dbg !120

else446:                                          ; preds = %for.end
  br label %merge447, !dbg !132

merge447:                                         ; preds = %else446, %merge463
  %ifval579 = phi i64 [ %ifval578, %merge463 ], [ 0, %else446 ], !dbg !132
  %ctx580 = load i64, ptr %ctx, align 8, !dbg !132
  %call581 = call i64 @CodegenCtx.pop_scope(i64 %ctx580), !dbg !132
  call void @stackless_pre_stack_set(i64 %call272), !dbg !132
  %ctx582 = load i64, ptr %ctx, align 8, !dbg !133
  %xm.ptr583 = inttoptr i64 %ctx582 to ptr, !dbg !133
  %fset584 = call i64 @CodegenCtx.__field_set_di_scope(ptr %xm.ptr583, i64 %fget179), !dbg !133
  %ctx585 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr586 = inttoptr i64 %ctx585 to ptr, !dbg !134
  %fset587 = call i64 @CodegenCtx.__field_set_current_fn(ptr %xm.ptr586, i64 %fget206), !dbg !134
  ret void, !dbg !134

and.rhs450:                                       ; preds = %then445
  %streq452 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !120
  %or.l453 = trunc i64 %streq452 to i1, !dbg !120
  br i1 %or.l453, label %or.merge455, label %or.rhs454, !dbg !120

and.merge451:                                     ; preds = %or.merge455, %then445
  %and459 = phi i64 [ 0, %then445 ], [ %or457, %or.merge455 ], !dbg !120
  %cond460 = trunc i64 %and459 to i1, !dbg !120
  br i1 %cond460, label %then461, label %else462, !dbg !120

or.rhs454:                                        ; preds = %and.rhs450
  %streq456 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !120
  br label %or.merge455, !dbg !120

or.merge455:                                      ; preds = %or.rhs454, %and.rhs450
  %or457 = phi i64 [ 1, %and.rhs450 ], [ %streq456, %or.rhs454 ], !dbg !120
  %and.r458 = trunc i64 %or457 to i1, !dbg !120
  br label %and.merge451, !dbg !120

then461:                                          ; preds = %and.merge451
  %ctx464 = load i64, ptr %ctx, align 8, !dbg !120
  %call465 = call i64 @emit_defer_cleanup(i64 %ctx464, i64 0), !dbg !120
  %ctx466 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr467 = inttoptr i64 %ctx466 to ptr, !dbg !120
  %fget468 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr467), !dbg !120
  %call469 = call i64 @LLVMBuildRetVoid(i64 %fget468), !dbg !120
  br label %merge463, !dbg !120

else462:                                          ; preds = %and.merge451
  %ret_val = alloca i64, align 8, !dbg !135
  store i64 %call437, ptr %ret_val, align 8, !dbg !135
    #dbg_declare(ptr %ret_val, !44, !DIExpression(), !136)
  %ret_val470 = load i64, ptr %ret_val, align 8, !dbg !135
  %eq471 = icmp eq i64 %ret_val470, 0, !dbg !135
  %eq.i64472 = zext i1 %eq471 to i64, !dbg !135
  %cond473 = trunc i64 %eq.i64472 to i1, !dbg !135
  br i1 %cond473, label %then474, label %else475, !dbg !135

merge463:                                         ; preds = %merge497, %then461
  %ifval578 = phi i64 [ %call469, %then461 ], [ %ifval577, %merge497 ], !dbg !132
  br label %merge447, !dbg !132

then474:                                          ; preds = %else462
  %ctx477 = load i64, ptr %ctx, align 8, !dbg !137
  %a.ptr478 = inttoptr i64 %ctx477 to ptr, !dbg !137
  %call479 = call i64 @codegen_target_ty_size(ptr %a.ptr478), !dbg !137
  %call480 = call i64 @LLVMConstInt(i64 %call479, i64 0, i64 0), !dbg !137
  store i64 %call480, ptr %ret_val, align 8, !dbg !137
  br label %merge476, !dbg !137

else475:                                          ; preds = %else462
  br label %merge476, !dbg !137

merge476:                                         ; preds = %else475, %then474
  %ifval481 = phi i64 [ %call480, %then474 ], [ 0, %else475 ], !dbg !137
  %ctx482 = load i64, ptr %ctx, align 8, !dbg !137
  %ret_val483 = load i64, ptr %ret_val, align 8, !dbg !137
  %call484 = call i64 @emit_defer_cleanup(i64 %ctx482, i64 %ret_val483), !dbg !137
  %use_typed485 = load i64, ptr %use_typed, align 8, !dbg !137
  %and.l486 = trunc i64 %use_typed485 to i1, !dbg !137
  br i1 %and.l486, label %and.rhs487, label %and.merge488, !dbg !137

and.rhs487:                                       ; preds = %merge476
  %streq489 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !137
  %strne.cmp490 = icmp eq i64 %streq489, 0, !dbg !137
  %strne491 = zext i1 %strne.cmp490 to i64, !dbg !137
  %and.r492 = trunc i64 %strne491 to i1, !dbg !137
  br label %and.merge488, !dbg !137

and.merge488:                                     ; preds = %and.rhs487, %merge476
  %and493 = phi i64 [ 0, %merge476 ], [ %strne491, %and.rhs487 ], !dbg !137
  %cond494 = trunc i64 %and493 to i1, !dbg !137
  br i1 %cond494, label %then495, label %else496, !dbg !137

then495:                                          ; preds = %and.merge488
  %typed_ret = alloca i64, align 8, !dbg !138
  %ctx498 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr499 = inttoptr i64 %ctx498 to ptr, !dbg !138
  %fget500 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr499), !dbg !138
  %ret_val501 = load i64, ptr %ret_val, align 8, !dbg !138
  %ctx502 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr503 = inttoptr i64 %ctx502 to ptr, !dbg !138
  %fget504 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr503), !dbg !138
  %ctx505 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr506 = inttoptr i64 %ctx505 to ptr, !dbg !138
  %fget507 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr506), !dbg !138
  %ctx508 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr509 = inttoptr i64 %ctx508 to ptr, !dbg !138
  %fget510 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr509), !dbg !138
  %ctx511 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr512 = inttoptr i64 %ctx511 to ptr, !dbg !138
  %fget513 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr512), !dbg !138
  %ctx514 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr515 = inttoptr i64 %ctx514 to ptr, !dbg !138
  %fget516 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr515), !dbg !138
  %ctx517 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr518 = inttoptr i64 %ctx517 to ptr, !dbg !138
  %fget519 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr518), !dbg !138
  %ctx520 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr521 = inttoptr i64 %ctx520 to ptr, !dbg !138
  %fget522 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr521), !dbg !138
  %ctx523 = load i64, ptr %ctx, align 8, !dbg !138
  %a.ptr524 = inttoptr i64 %ctx523 to ptr, !dbg !138
  %call525 = call i64 @codegen_target_ptr_bits(ptr %a.ptr524), !dbg !138
  %a.ptr526 = inttoptr i64 %r.nat29 to ptr, !dbg !138
  %call527 = call i64 @i64_to_typed_ret(i64 %fget500, i64 %ret_val501, ptr %a.ptr526, i64 %fget504, i64 %fget507, i64 %fget510, i64 %fget513, i64 %fget516, i64 %fget519, i64 %fget522, i64 %call525), !dbg !138
  store i64 %call527, ptr %typed_ret, align 8, !dbg !138
    #dbg_declare(ptr %typed_ret, !45, !DIExpression(), !139)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !140
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !140
    #dbg_declare(ptr %actual_ret_is_ptr, !46, !DIExpression(), !141)
  %fn_val528 = load i64, ptr %fn_val, align 8, !dbg !140
  %ne529 = icmp ne i64 %fn_val528, 0, !dbg !140
  %ne.i64530 = zext i1 %ne529 to i64, !dbg !140
  %cond531 = trunc i64 %ne.i64530 to i1, !dbg !140
  br i1 %cond531, label %then532, label %else533, !dbg !140

else496:                                          ; preds = %and.merge488
  %ctx572 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr573 = inttoptr i64 %ctx572 to ptr, !dbg !132
  %fget574 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr573), !dbg !132
  %ret_val575 = load i64, ptr %ret_val, align 8, !dbg !132
  %call576 = call i64 @LLVMBuildRet(i64 %fget574, i64 %ret_val575), !dbg !132
  br label %merge497, !dbg !132

merge497:                                         ; preds = %else496, %merge557
  %ifval577 = phi i64 [ %call571, %merge557 ], [ %call576, %else496 ], !dbg !132
  br label %merge463, !dbg !132

then532:                                          ; preds = %then495
  %fn_val535 = load i64, ptr %fn_val, align 8, !dbg !142
  %call536 = call i64 @LLVMGlobalGetValueType(i64 %fn_val535), !dbg !142
  %fn_llvm_ty = alloca i64, align 8, !dbg !142
  store i64 %call536, ptr %fn_llvm_ty, align 8, !dbg !142
    #dbg_declare(ptr %fn_llvm_ty, !47, !DIExpression(), !143)
  %call537 = call i64 @LLVMGetReturnType(i64 %call536), !dbg !144
  %fn_ret_llvm = alloca i64, align 8, !dbg !144
  store i64 %call537, ptr %fn_ret_llvm, align 8, !dbg !144
    #dbg_declare(ptr %fn_ret_llvm, !48, !DIExpression(), !145)
  %ctx538 = load i64, ptr %ctx, align 8, !dbg !146
  %xm.ptr539 = inttoptr i64 %ctx538 to ptr, !dbg !146
  %fget540 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr539), !dbg !146
  %eq541 = icmp eq i64 %call537, %fget540, !dbg !146
  %eq.i64542 = zext i1 %eq541 to i64, !dbg !146
  store i64 %eq.i64542, ptr %actual_ret_is_ptr, align 8, !dbg !146
  br label %merge534, !dbg !146

else533:                                          ; preds = %then495
  br label %merge534, !dbg !146

merge534:                                         ; preds = %else533, %then532
  %ifval543 = phi i64 [ %eq.i64542, %then532 ], [ 0, %else533 ], !dbg !146
  %actual_ret_is_ptr544 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !146
  %and.l545 = trunc i64 %actual_ret_is_ptr544 to i1, !dbg !146
  br i1 %and.l545, label %and.rhs546, label %and.merge547, !dbg !146

and.rhs546:                                       ; preds = %merge534
  %typed_ret548 = load i64, ptr %typed_ret, align 8, !dbg !146
  %ret_val549 = load i64, ptr %ret_val, align 8, !dbg !146
  %eq550 = icmp eq i64 %typed_ret548, %ret_val549, !dbg !146
  %eq.i64551 = zext i1 %eq550 to i64, !dbg !146
  %and.r552 = trunc i64 %eq.i64551 to i1, !dbg !146
  br label %and.merge547, !dbg !146

and.merge547:                                     ; preds = %and.rhs546, %merge534
  %and553 = phi i64 [ 0, %merge534 ], [ %eq.i64551, %and.rhs546 ], !dbg !146
  %cond554 = trunc i64 %and553 to i1, !dbg !146
  br i1 %cond554, label %then555, label %else556, !dbg !146

then555:                                          ; preds = %and.merge547
  %ctx558 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr559 = inttoptr i64 %ctx558 to ptr, !dbg !132
  %fget560 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr559), !dbg !132
  %ret_val561 = load i64, ptr %ret_val, align 8, !dbg !132
  %ctx562 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr563 = inttoptr i64 %ctx562 to ptr, !dbg !132
  %fget564 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr563), !dbg !132
  %call565 = call i64 @LLVMBuildIntToPtr(i64 %fget560, i64 %ret_val561, i64 %fget564, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !132
  store i64 %call565, ptr %typed_ret, align 8, !dbg !132
  br label %merge557, !dbg !132

else556:                                          ; preds = %and.merge547
  br label %merge557, !dbg !132

merge557:                                         ; preds = %else556, %then555
  %ifval566 = phi i64 [ %call565, %then555 ], [ 0, %else556 ], !dbg !132
  %ctx567 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr568 = inttoptr i64 %ctx567 to ptr, !dbg !132
  %fget569 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr568), !dbg !132
  %typed_ret570 = load i64, ptr %typed_ret, align 8, !dbg !132
  %call571 = call i64 @LLVMBuildRet(i64 %fget569, i64 %typed_ret570), !dbg !132
  br label %merge497, !dbg !132
}

declare ptr @Decl.Struct(i64)

declare i64 @codegen_struct_decl(i64, i64)

declare ptr @Decl.Enum(i64)

declare i64 @codegen_enum_decl(i64, i64)

declare ptr @Decl.Impl(i64)

define internal void @codegen_impl_decl(ptr %0, ptr %1) !dbg !147 {
entry:
  %ctx = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %ctx, align 8, !dbg !151
  %d = alloca ptr, align 8, !dbg !151
  store ptr %1, ptr %d, align 8, !dbg !151
  %d1 = load i64, ptr %d, align 8, !dbg !153
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !153
  %fget = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr), !dbg !153
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !153
  %fset = call i64 @CodegenCtx.__field_set_current_impl_type(ptr %xm.ptr3, i64 %fget), !dbg !153
  %d4 = load i64, ptr %d, align 8, !dbg !154
  %xm.ptr5 = inttoptr i64 %d4 to ptr, !dbg !154
  %fget6 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr5), !dbg !154
  %methods = alloca i64, align 8, !dbg !154
  store i64 %fget6, ptr %methods, align 8, !dbg !154
    #dbg_declare(ptr %methods, !149, !DIExpression(), !155)
  %call = call i64 @List.len(i64 %fget6), !dbg !156
  %mi = alloca i64, align 8, !dbg !156
  store i64 0, ptr %mi, align 8, !dbg !156
  br label %for.cond, !dbg !156

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %mi, align 8, !dbg !156
  %cmp = icmp slt i64 %i, %call, !dbg !156
  br i1 %cmp, label %for.body, label %for.end, !dbg !156

for.body:                                         ; preds = %for.cond
  %mi7 = load i64, ptr %mi, align 8, !dbg !157
  %idx = call i64 @List.__index(i64 %fget6, i64 %mi7), !dbg !157
  %method = alloca i64, align 8, !dbg !157
  store i64 %idx, ptr %method, align 8, !dbg !157
    #dbg_declare(ptr %method, !150, !DIExpression(), !158)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !157
  %a.ptr = inttoptr i64 %ctx8 to ptr, !dbg !157
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !157
  call void @codegen_fn_decl(ptr %a.ptr, ptr %a.ptr9), !dbg !157
  br label %for.inc, !dbg !157

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %mi, align 8, !dbg !157
  %i.next = add i64 %i.cur, 1, !dbg !157
  store i64 %i.next, ptr %mi, align 8, !dbg !157
  br label %for.cond, !dbg !157

for.end:                                          ; preds = %for.cond
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !159
  %fset12 = call i64 @CodegenCtx.__field_set_current_impl_type(ptr %xm.ptr11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !159
  ret void, !dbg !159
}

declare ptr @Decl.Trait(i64)

define internal void @codegen_trait_decl(ptr %0, ptr %1) !dbg !160 {
entry:
  %ctx = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %ctx, align 8, !dbg !161
  %d = alloca ptr, align 8, !dbg !161
  store ptr %1, ptr %d, align 8, !dbg !161
  ret void, !dbg !161
}

declare ptr @Decl.Use(i64)

define void @codegen_use_decl(ptr %0, ptr %1) !dbg !170 {
entry:
  %ctx = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %ctx, align 8, !dbg !8
  %u = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %u, align 8, !dbg !8
  %u1 = load i64, ptr %u, align 8, !dbg !181
  %xm.ptr = inttoptr i64 %u1 to ptr, !dbg !181
  %fget = call i64 @UseDecl.__field_get_path(ptr %xm.ptr), !dbg !181
  %path = alloca i64, align 8, !dbg !181
  store i64 %fget, ptr %path, align 8, !dbg !181
    #dbg_declare(ptr %path, !172, !DIExpression(), !182)
  %call = call i64 @List.len(i64 %fget), !dbg !183
  %path_len = alloca i64, align 8, !dbg !183
  store i64 %call, ptr %path_len, align 8, !dbg !183
    #dbg_declare(ptr %path_len, !173, !DIExpression(), !184)
  %lt = icmp slt i64 %call, 1, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

then:                                             ; preds = %entry
  ret void, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !186
  %first = alloca i64, align 8, !dbg !186
  store i64 %idx, ptr %first, align 8, !dbg !186
    #dbg_declare(ptr %first, !174, !DIExpression(), !187)
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !186
  %and.l = trunc i64 %streq to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

and.rhs:                                          ; preds = %merge
  %ge = icmp sge i64 %call, 2, !dbg !186
  %ge.i64 = zext i1 %ge to i64, !dbg !186
  %and.r = trunc i64 %ge.i64 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ge.i64, %and.rhs ], !dbg !186
  %cond2 = trunc i64 %and to i1, !dbg !186
  br i1 %cond2, label %then3, label %else4, !dbg !186

then3:                                            ; preds = %and.merge
  %idx6 = call i64 @List.__index(i64 %fget, i64 1), !dbg !188
  %module_name = alloca i64, align 8, !dbg !188
  store i64 %idx6, ptr %module_name, align 8, !dbg !188
    #dbg_declare(ptr %module_name, !175, !DIExpression(), !189)
  %call7 = call i64 @stdlib_is_known_module(i64 %idx6), !dbg !188
  %not.cmp = icmp eq i64 %call7, 0, !dbg !188
  %not = zext i1 %not.cmp to i64, !dbg !188
  %cond8 = trunc i64 %not to i1, !dbg !188
  br i1 %cond8, label %then9, label %else10, !dbg !188

else4:                                            ; preds = %and.merge
  br label %merge5, !dbg !190

merge5:                                           ; preds = %else4
  %u14 = load i64, ptr %u, align 8, !dbg !191
  %xm.ptr15 = inttoptr i64 %u14 to ptr, !dbg !191
  %fget16 = call i64 @UseDecl.__field_get_names(ptr %xm.ptr15), !dbg !191
  %names = alloca i64, align 8, !dbg !191
  store i64 %fget16, ptr %names, align 8, !dbg !191
    #dbg_declare(ptr %names, !176, !DIExpression(), !192)
  %call17 = call i64 @List.len(i64 %fget16), !dbg !193
  %name_count = alloca i64, align 8, !dbg !193
  store i64 %call17, ptr %name_count, align 8, !dbg !193
    #dbg_declare(ptr %name_count, !177, !DIExpression(), !194)
  %i = alloca i64, align 8, !dbg !195
  store i64 0, ptr %i, align 8, !dbg !195
    #dbg_declare(ptr %i, !178, !DIExpression(), !196)
  br label %while.cond, !dbg !197

then9:                                            ; preds = %then3
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !188
  %a.ptr = inttoptr i64 %idx6 to ptr, !dbg !188
  call void @eprint(ptr %a.ptr), !dbg !188
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !188
  br label %merge11, !dbg !188

else10:                                           ; preds = %then3
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !188
  %call13 = call i64 @stdlib_declare_module(i64 %ctx12, i64 %idx6), !dbg !188
  br label %merge11, !dbg !188

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 0, %then9 ], [ %call13, %else10 ], !dbg !188
  ret void, !dbg !190

while.cond:                                       ; preds = %merge29, %merge5
  %i18 = load i64, ptr %i, align 8, !dbg !197
  %lt19 = icmp slt i64 %i18, %call17, !dbg !197
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !197
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !197
  br i1 %cond21, label %while.body, label %while.end, !dbg !197

while.body:                                       ; preds = %while.cond
  %i22 = load i64, ptr %i, align 8, !dbg !198
  %idx23 = call i64 @List.__index(i64 %fget16, i64 %i22), !dbg !198
  %name = alloca i64, align 8, !dbg !198
  store i64 %idx23, ptr %name, align 8, !dbg !198
    #dbg_declare(ptr %name, !179, !DIExpression(), !199)
  %a.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !198
  %call25 = call i1 @is_screaming_case(ptr %a.ptr24), !dbg !198
  %p.nat = zext i1 %call25 to i64, !dbg !198
  %cond26 = trunc i64 %p.nat to i1, !dbg !198
  br i1 %cond26, label %then27, label %else28, !dbg !198

while.end:                                        ; preds = %while.cond
  ret void, !dbg !200

then27:                                           ; preds = %while.body
  %global = alloca i64, align 8, !dbg !201
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !201
  %fget32 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr31), !dbg !201
  %a.ptr33 = inttoptr i64 %idx23 to ptr, !dbg !201
  %call34 = call i64 @LLVMGetNamedGlobal(i64 %fget32, ptr %a.ptr33), !dbg !201
  store i64 %call34, ptr %global, align 8, !dbg !201
    #dbg_declare(ptr %global, !180, !DIExpression(), !202)
  %global35 = load i64, ptr %global, align 8, !dbg !201
  %eq = icmp eq i64 %global35, 0, !dbg !201
  %eq.i64 = zext i1 %eq to i64, !dbg !201
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !201
  br i1 %cond36, label %then37, label %else38, !dbg !201

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !203

merge29:                                          ; preds = %else28, %merge39
  %ifval53 = phi i64 [ %call52, %merge39 ], [ 0, %else28 ], !dbg !203
  %i54 = load i64, ptr %i, align 8, !dbg !200
  %add = add i64 %i54, 1, !dbg !200
  store i64 %add, ptr %i, align 8, !dbg !200
  br label %while.cond, !dbg !200

then37:                                           ; preds = %then27
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !203
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !203
  %fget42 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr41), !dbg !203
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !203
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !203
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr44), !dbg !203
  %a.ptr46 = inttoptr i64 %idx23 to ptr, !dbg !203
  %call47 = call i64 @LLVMAddGlobal(i64 %fget42, i64 %call45, ptr %a.ptr46), !dbg !203
  store i64 %call47, ptr %global, align 8, !dbg !203
  %global48 = load i64, ptr %global, align 8, !dbg !203
  call void @LLVMSetLinkage(i64 %global48, i64 0), !dbg !203
  br label %merge39, !dbg !203

else38:                                           ; preds = %then27
  br label %merge39, !dbg !203

merge39:                                          ; preds = %else38, %then37
  %ifval49 = phi i64 [ 0, %then37 ], [ 0, %else38 ], !dbg !203
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !203
  %global51 = load i64, ptr %global, align 8, !dbg !203
  %call52 = call i64 @CodegenCtx.define_sym(i64 %ctx50, i64 %idx23, i64 %global51, i64 1), !dbg !203
  br label %merge29, !dbg !203
}

declare ptr @Decl.Test(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_test_names(i64)

declare ptr @Decl.TypeAlias(i64)

declare i64 @Decl.Bitfield()

declare i64 @Decl.Register()

declare i64 @Decl.Periph()

declare ptr @Decl.Const(i64)

define internal void @codegen_module_const(ptr %0, ptr %1) !dbg !204 {
entry:
  %ctx = alloca ptr, align 8, !dbg !208
  store ptr %0, ptr %ctx, align 8, !dbg !208
  %d = alloca ptr, align 8, !dbg !208
  store ptr %1, ptr %d, align 8, !dbg !208
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !213
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !213
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !213
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !213
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !213
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !213
  %d3 = load i64, ptr %d, align 8, !dbg !213
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !213
  %fget5 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr4), !dbg !213
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !213
  %call7 = call i64 @LLVMAddGlobal(i64 %fget, i64 %call, ptr %a.ptr6), !dbg !213
  %global = alloca i64, align 8, !dbg !213
  store i64 %call7, ptr %global, align 8, !dbg !213
    #dbg_declare(ptr %global, !206, !DIExpression(), !214)
  call void @LLVMSetLinkage(i64 %call7, i64 0), !dbg !213
  call void @LLVMSetGlobalConstant(i64 %call7, i32 1), !dbg !213
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !215
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !215
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !215
  %d11 = load i64, ptr %d, align 8, !dbg !215
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !215
  %fget13 = call i64 @ModuleConst.__field_get_int_value(ptr %xm.ptr12), !dbg !215
  %call14 = call i64 @LLVMConstInt(i64 %call10, i64 %fget13, i64 0), !dbg !215
  %init = alloca i64, align 8, !dbg !215
  store i64 %call14, ptr %init, align 8, !dbg !215
    #dbg_declare(ptr %init, !207, !DIExpression(), !216)
  call void @LLVMSetInitializer(i64 %call7, i64 %call14), !dbg !215
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !215
  %d16 = load i64, ptr %d, align 8, !dbg !215
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !215
  %fget18 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr17), !dbg !215
  %call19 = call i64 @CodegenCtx.define_sym(i64 %ctx15, i64 %fget18, i64 %call14, i64 0), !dbg !215
  ret void, !dbg !215
}

declare ptr @Decl.Var(i64)

define internal void @codegen_module_var(ptr %0, ptr %1) !dbg !217 {
entry:
  %ctx = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %ctx, align 8, !dbg !215
  %d = alloca ptr, align 8, !dbg !215
  store ptr %1, ptr %d, align 8, !dbg !215
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !221
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !221
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !221
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !221
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !221
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !221
  %d3 = load i64, ptr %d, align 8, !dbg !221
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !221
  %fget5 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr4), !dbg !221
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !221
  %call7 = call i64 @LLVMAddGlobal(i64 %fget, i64 %call, ptr %a.ptr6), !dbg !221
  %global = alloca i64, align 8, !dbg !221
  store i64 %call7, ptr %global, align 8, !dbg !221
    #dbg_declare(ptr %global, !219, !DIExpression(), !222)
  call void @LLVMSetLinkage(i64 %call7, i64 0), !dbg !221
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !223
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !223
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !223
  %d11 = load i64, ptr %d, align 8, !dbg !223
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !223
  %fget13 = call i64 @ModuleVar.__field_get_int_value(ptr %xm.ptr12), !dbg !223
  %call14 = call i64 @LLVMConstInt(i64 %call10, i64 %fget13, i64 0), !dbg !223
  %init = alloca i64, align 8, !dbg !223
  store i64 %call14, ptr %init, align 8, !dbg !223
    #dbg_declare(ptr %init, !220, !DIExpression(), !224)
  call void @LLVMSetInitializer(i64 %call7, i64 %call14), !dbg !223
  %d15 = load i64, ptr %d, align 8, !dbg !223
  %xm.ptr16 = inttoptr i64 %d15 to ptr, !dbg !223
  %fget17 = call i64 @ModuleVar.__field_get_type_name(ptr %xm.ptr16), !dbg !223
  %streq = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !223
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !223
  %strne = zext i1 %strne.cmp to i64, !dbg !223
  %cond = trunc i64 %strne to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

then:                                             ; preds = %entry
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !223
  %d19 = load i64, ptr %d, align 8, !dbg !223
  %xm.ptr20 = inttoptr i64 %d19 to ptr, !dbg !223
  %fget21 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr20), !dbg !223
  %d22 = load i64, ptr %d, align 8, !dbg !223
  %xm.ptr23 = inttoptr i64 %d22 to ptr, !dbg !223
  %fget24 = call i64 @ModuleVar.__field_get_type_name(ptr %xm.ptr23), !dbg !223
  %call25 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx18, i64 %fget21, i64 %call7, i64 1, i64 %fget24), !dbg !223
  br label %merge, !dbg !223

else:                                             ; preds = %entry
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !223
  %d27 = load i64, ptr %d, align 8, !dbg !223
  %xm.ptr28 = inttoptr i64 %d27 to ptr, !dbg !223
  %fget29 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr28), !dbg !223
  %call30 = call i64 @CodegenCtx.define_sym(i64 %ctx26, i64 %fget29, i64 %call7, i64 1), !dbg !223
  br label %merge, !dbg !223

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call25, %then ], [ %call30, %else ], !dbg !223
  ret void, !dbg !223
}

declare i64 @Decl.Feature()

declare i64 @Decl.ForeignBlock()

declare i64 @UseDecl.__field_get_path(i64)

declare i64 @List.__index(i64, i64)

declare i64 @stdlib_is_known_module(i64)

declare i64 @stdlib_declare_module(i64, i64)

declare i64 @UseDecl.__field_get_names(i64)

define i1 @is_screaming_case(ptr %0) !dbg !50 {
entry:
  %name = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %name, align 8, !dbg !200
  %name1 = load ptr, ptr %name, align 8, !dbg !225
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !225
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !225
  %call = call i64 @strlen(ptr %a.ptr), !dbg !225
  %n = alloca i64, align 8, !dbg !225
  store i64 %call, ptr %n, align 8, !dbg !225
    #dbg_declare(ptr %n, !52, !DIExpression(), !226)
  %eq = icmp eq i64 %call, 0, !dbg !225
  %eq.i64 = zext i1 %eq to i64, !dbg !225
  %cond = trunc i64 %eq.i64 to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

then:                                             ; preds = %entry
  ret i1 false, !dbg !227

else:                                             ; preds = %entry
  br label %merge, !dbg !227

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !228
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !228
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !228
  %first = alloca i64, align 8, !dbg !228
  store i64 %call5, ptr %first, align 8, !dbg !228
    #dbg_declare(ptr %first, !53, !DIExpression(), !229)
  %lt = icmp slt i64 %call5, 65, !dbg !228
  %lt.i64 = zext i1 %lt to i64, !dbg !228
  %or.l = trunc i64 %lt.i64 to i1, !dbg !228
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !228

or.rhs:                                           ; preds = %merge
  %gt = icmp sgt i64 %call5, 90, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  br label %or.merge, !dbg !228

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %gt.i64, %or.rhs ], !dbg !228
  %cond6 = trunc i64 %or to i1, !dbg !228
  br i1 %cond6, label %then7, label %else8, !dbg !228

then7:                                            ; preds = %or.merge
  ret i1 false, !dbg !230

else8:                                            ; preds = %or.merge
  br label %merge9, !dbg !230

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !231
  store i64 1, ptr %i, align 8, !dbg !231
    #dbg_declare(ptr %i, !54, !DIExpression(), !232)
  br label %while.cond, !dbg !233

while.cond:                                       ; preds = %merge22, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !233
  %lt11 = icmp slt i64 %i10, %call, !dbg !233
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !233
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !233
  br i1 %cond13, label %while.body, label %while.end, !dbg !233

while.body:                                       ; preds = %while.cond
  %name14 = load ptr, ptr %name, align 8, !dbg !234
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !234
  %i16 = load i64, ptr %i, align 8, !dbg !234
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !234
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %i16), !dbg !234
  %c = alloca i64, align 8, !dbg !234
  store i64 %call18, ptr %c, align 8, !dbg !234
    #dbg_declare(ptr %c, !55, !DIExpression(), !235)
  %ge = icmp sge i64 %call18, 65, !dbg !234
  %ge.i64 = zext i1 %ge to i64, !dbg !234
  %and.l = trunc i64 %ge.i64 to i1, !dbg !234
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !234

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !49

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call18, 90, !dbg !234
  %le.i64 = zext i1 %le to i64, !dbg !234
  %and.r = trunc i64 %le.i64 to i1, !dbg !234
  br label %and.merge, !dbg !234

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !234
  %cond19 = trunc i64 %and to i1, !dbg !234
  br i1 %cond19, label %then20, label %else21, !dbg !234

then20:                                           ; preds = %and.merge
  %i23 = load i64, ptr %i, align 8, !dbg !236
  %add = add i64 %i23, 1, !dbg !236
  store i64 %add, ptr %i, align 8, !dbg !236
  br label %merge22, !dbg !236

else21:                                           ; preds = %and.merge
  %ge24 = icmp sge i64 %call18, 48, !dbg !236
  %ge.i6425 = zext i1 %ge24 to i64, !dbg !236
  %and.l26 = trunc i64 %ge.i6425 to i1, !dbg !236
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !236

merge22:                                          ; preds = %merge36, %then20
  %ifval47 = phi i64 [ %add, %then20 ], [ %ifval, %merge36 ], !dbg !237
  br label %while.cond, !dbg !237

and.rhs27:                                        ; preds = %else21
  %le29 = icmp sle i64 %call18, 57, !dbg !236
  %le.i6430 = zext i1 %le29 to i64, !dbg !236
  %and.r31 = trunc i64 %le.i6430 to i1, !dbg !236
  br label %and.merge28, !dbg !236

and.merge28:                                      ; preds = %and.rhs27, %else21
  %and32 = phi i64 [ 0, %else21 ], [ %le.i6430, %and.rhs27 ], !dbg !236
  %cond33 = trunc i64 %and32 to i1, !dbg !236
  br i1 %cond33, label %then34, label %else35, !dbg !236

then34:                                           ; preds = %and.merge28
  %i37 = load i64, ptr %i, align 8, !dbg !238
  %add38 = add i64 %i37, 1, !dbg !238
  store i64 %add38, ptr %i, align 8, !dbg !238
  br label %merge36, !dbg !238

else35:                                           ; preds = %and.merge28
  %eq39 = icmp eq i64 %call18, 95, !dbg !238
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !238
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !238
  br i1 %cond41, label %then42, label %else43, !dbg !238

merge36:                                          ; preds = %merge44, %then34
  %ifval = phi i64 [ %add38, %then34 ], [ %add46, %merge44 ], !dbg !237
  br label %merge22, !dbg !237

then42:                                           ; preds = %else35
  %i45 = load i64, ptr %i, align 8, !dbg !239
  %add46 = add i64 %i45, 1, !dbg !239
  store i64 %add46, ptr %i, align 8, !dbg !239
  br label %merge44, !dbg !239

else43:                                           ; preds = %else35
  ret i1 false, !dbg !237

merge44:                                          ; preds = %then42
  br label %merge36, !dbg !237
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @CodegenCtx.__field_get_current_impl_type(i64)

define internal ptr @ret_ty_name(ptr %0) !dbg !240 {
entry:
  %d = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %d, align 8, !dbg !134
  %d1 = load i64, ptr %d, align 8, !dbg !134
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !134
  %fget = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !134
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %fget, 255, !dbg !134
  %tag.val = call i64 @Option.Some(), !dbg !134
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.next, %match.end4
  %match.val38 = load i64, ptr %match.res, align 8, !dbg !241
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !242

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !134
  %match.res2 = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res2, align 8, !dbg !134
  %is.null = icmp eq i64 %payload, 0, !dbg !134
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !134

match.next:                                       ; preds = %entry
  %tag.val36 = call i64 @Option.None(), !dbg !243
  %match.cmp37 = icmp eq i64 %tag, %tag.val36, !dbg !243
  br i1 %match.cmp37, label %match.arm35, label %match.end, !dbg !243

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !134
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !134
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !134
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !134
  br label %tag.done, !dbg !134

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !134
  br label %tag.done, !dbg !134

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !134
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !134
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !134
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !134
  %ctag = zext i8 %ctag.i8 to i64, !dbg !134
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !134
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !134

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !243
  store i64 %match.val, ptr %match.res, align 8, !dbg !243
  br label %match.end, !dbg !243

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !134
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !134
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !134
  %xm.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !244
  %fget10 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr9), !dbg !244
  %ret.ptr = inttoptr i64 %fget10 to ptr, !dbg !244
  ret ptr %ret.ptr, !dbg !244

match.next7:                                      ; preds = %tag.done
  %ctor.ptr12 = call ptr @TypeExpr.Ref(), !dbg !244
  %ctag.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr12, i32 0, i32 0, !dbg !244
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !244
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !244
  %match.cmp16 = icmp eq i64 %tag3, %ctag15, !dbg !244
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !244

match.arm11:                                      ; preds = %match.next7
  %subj.ptr218 = inttoptr i64 %payload to ptr, !dbg !244
  %pay.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr218, i32 0, i32 1, !dbg !244
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !244
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !245

match.next17:                                     ; preds = %match.next7
  %ctor.ptr22 = call ptr @TypeExpr.Generic(), !dbg !245
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !245
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !245
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !245
  %match.cmp26 = icmp eq i64 %tag3, %ctag25, !dbg !245
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !245

match.arm21:                                      ; preds = %match.next17
  %subj.ptr228 = inttoptr i64 %payload to ptr, !dbg !245
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !245
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !245
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !246
  %fget32 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr31), !dbg !246
  %ret.ptr33 = inttoptr i64 %fget32 to ptr, !dbg !246
  ret ptr %ret.ptr33, !dbg !246

match.next27:                                     ; preds = %match.next17
  br label %match.arm34, !dbg !246

match.arm34:                                      ; preds = %match.next27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !243

match.arm35:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !241
}

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

declare i64 @FnDecl.__field_get_ret_type(i64)

define internal void @build_and_register_typed_fn_type(ptr %0, ptr %1, ptr %2) !dbg !247 {
entry:
  %ctx = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %ctx, align 8, !dbg !256
  %fn_name = alloca ptr, align 8, !dbg !256
  store ptr %1, ptr %fn_name, align 8, !dbg !256
  %d = alloca ptr, align 8, !dbg !256
  store ptr %2, ptr %d, align 8, !dbg !256
  %d1 = load i64, ptr %d, align 8, !dbg !258
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !258
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !258
  %r.nat = ptrtoint ptr %call to i64, !dbg !258
  %ret_name = alloca i64, align 8, !dbg !258
  store i64 %r.nat, ptr %ret_name, align 8, !dbg !258
    #dbg_declare(ptr %ret_name, !249, !DIExpression(), !259)
  %typed_ret = alloca i64, align 8, !dbg !260
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !260
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !260
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !260
  store i64 %fget, ptr %typed_ret, align 8, !dbg !260
    #dbg_declare(ptr %typed_ret, !250, !DIExpression(), !261)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !260
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !260
  %strne = zext i1 %strne.cmp to i64, !dbg !260
  %cond = trunc i64 %strne to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !262
  %call4 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx3, i64 %r.nat), !dbg !262
  store i64 %call4, ptr %typed_ret, align 8, !dbg !262
  br label %merge, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !262
  %d5 = load i64, ptr %d, align 8, !dbg !263
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !263
  %fget7 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr6), !dbg !263
  %params = alloca i64, align 8, !dbg !263
  store i64 %fget7, ptr %params, align 8, !dbg !263
    #dbg_declare(ptr %params, !251, !DIExpression(), !264)
  %call8 = call i64 @List.len(i64 %fget7), !dbg !265
  %pc = alloca i64, align 8, !dbg !265
  store i64 %call8, ptr %pc, align 8, !dbg !265
    #dbg_declare(ptr %pc, !252, !DIExpression(), !266)
  %typed_params = alloca i64, align 8, !dbg !267
  %call9 = call i64 @List.new(), !dbg !267
  store i64 %call9, ptr %typed_params, align 8, !dbg !267
    #dbg_declare(ptr %typed_params, !253, !DIExpression(), !268)
  %pi = alloca i64, align 8, !dbg !269
  store i64 0, ptr %pi, align 8, !dbg !269
  br label %for.cond, !dbg !269

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !269
  %cmp = icmp slt i64 %i, %call8, !dbg !269
  br i1 %cmp, label %for.body, label %for.end, !dbg !269

for.body:                                         ; preds = %for.cond
  %pi10 = load i64, ptr %pi, align 8, !dbg !270
  %idx = call i64 @List.__index(i64 %fget7, i64 %pi10), !dbg !270
  %call11 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !270
  %pte = alloca i64, align 8, !dbg !270
  store i64 %call11, ptr %pte, align 8, !dbg !270
    #dbg_declare(ptr %pte, !254, !DIExpression(), !271)
  %typed_params12 = load i64, ptr %typed_params, align 8, !dbg !270
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !270
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !270
  %a.ptr15 = inttoptr i64 %call11 to ptr, !dbg !270
  %call16 = call i64 @resolve_type_expr_to_llvm(ptr %a.ptr14, ptr %a.ptr15), !dbg !270
  %call17 = call i64 @List.push(i64 %typed_params12, i64 %call16), !dbg !270
  br label %for.inc, !dbg !270

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %pi, align 8, !dbg !270
  %i.next = add i64 %i.cur, 1, !dbg !270
  store i64 %i.next, ptr %pi, align 8, !dbg !270
  br label %for.cond, !dbg !270

for.end:                                          ; preds = %for.cond
  %typed_fn_ty = alloca i64, align 8, !dbg !272
  %typed_ret18 = load i64, ptr %typed_ret, align 8, !dbg !272
  %call19 = call i64 @vela_make_fn_type_typed(i64 %typed_ret18, i64 0, i64 0), !dbg !272
  store i64 %call19, ptr %typed_fn_ty, align 8, !dbg !272
    #dbg_declare(ptr %typed_fn_ty, !255, !DIExpression(), !273)
  %gt = icmp sgt i64 %call8, 0, !dbg !272
  %gt.i64 = zext i1 %gt to i64, !dbg !272
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !272
  br i1 %cond20, label %then21, label %else22, !dbg !272

then21:                                           ; preds = %for.end
  %typed_ret24 = load i64, ptr %typed_ret, align 8, !dbg !274
  %typed_params25 = load i64, ptr %typed_params, align 8, !dbg !274
  %call26 = call i64 @vela_make_fn_type_typed(i64 %typed_ret24, i64 %typed_params25, i64 0), !dbg !274
  store i64 %call26, ptr %typed_fn_ty, align 8, !dbg !274
  br label %merge23, !dbg !274

else22:                                           ; preds = %for.end
  br label %merge23, !dbg !274

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !274
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !274
  %fn_name29 = load ptr, ptr %fn_name, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %fn_name29 to i64, !dbg !274
  %typed_fn_ty30 = load i64, ptr %typed_fn_ty, align 8, !dbg !274
  %call31 = call i64 @CodegenCtx.register_fn_type(i64 %ctx28, i64 %v.i64, i64 %typed_fn_ty30), !dbg !274
  ret void, !dbg !274
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

define internal i64 @make_fn_type_all_i64(ptr %0, i64 %1, i64 %2) !dbg !257 {
entry:
  %ctx = alloca ptr, align 8, !dbg !275
  store ptr %0, ptr %ctx, align 8, !dbg !275
  %ret = alloca i64, align 8, !dbg !275
  store i64 %1, ptr %ret, align 8, !dbg !275
  %count = alloca i64, align 8, !dbg !275
  store i64 %2, ptr %count, align 8, !dbg !275
  %ret1 = load i64, ptr %ret, align 8, !dbg !256
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !256
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !256
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !256
  %count3 = load i64, ptr %count, align 8, !dbg !256
  %call4 = call i64 @vela_make_fn_type_i64(i64 %ret1, i64 %call, i64 %count3, i64 0), !dbg !256
  ret i64 %call4, !dbg !256
}

declare i64 @FnDecl.__field_get_is_pub(i64)

declare i64 @FnDecl.__field_get_has_body(i64)

define internal void @apply_fn_annotations(ptr %0, i64 %1, ptr %2) !dbg !277 {
entry:
  %ctx = alloca ptr, align 8, !dbg !223
  store ptr %0, ptr %ctx, align 8, !dbg !223
  %fn_val = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %fn_val, align 8, !dbg !223
  %d = alloca ptr, align 8, !dbg !223
  store ptr %2, ptr %d, align 8, !dbg !223
  %d1 = load i64, ptr %d, align 8, !dbg !283
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !283
  %fget = call i64 @FnDecl.__field_get_annotations(ptr %xm.ptr), !dbg !283
  %anns = alloca i64, align 8, !dbg !283
  store i64 %fget, ptr %anns, align 8, !dbg !283
    #dbg_declare(ptr %anns, !279, !DIExpression(), !284)
  %call = call i64 @List.len(i64 %fget), !dbg !285
  %ann_count = alloca i64, align 8, !dbg !285
  store i64 %call, ptr %ann_count, align 8, !dbg !285
    #dbg_declare(ptr %ann_count, !280, !DIExpression(), !286)
  %eq = icmp eq i64 %call, 0, !dbg !285
  %eq.i64 = zext i1 %eq to i64, !dbg !285
  %cond = trunc i64 %eq.i64 to i1, !dbg !285
  br i1 %cond, label %then, label %else, !dbg !285

then:                                             ; preds = %entry
  ret void, !dbg !287

else:                                             ; preds = %entry
  br label %merge, !dbg !287

merge:                                            ; preds = %else
  %ai = alloca i64, align 8, !dbg !288
  store i64 0, ptr %ai, align 8, !dbg !288
  br label %for.cond, !dbg !288

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !288
  %cmp = icmp slt i64 %i, %call, !dbg !288
  br i1 %cmp, label %for.body, label %for.end, !dbg !288

for.body:                                         ; preds = %for.cond
  %ai2 = load i64, ptr %ai, align 8, !dbg !289
  %idx = call i64 @List.__index(i64 %fget, i64 %ai2), !dbg !289
  %ann = alloca i64, align 8, !dbg !289
  store i64 %idx, ptr %ann, align 8, !dbg !289
    #dbg_declare(ptr %ann, !281, !DIExpression(), !290)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !289
  %call3 = call i1 @__decl_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %p.nat = zext i1 %call3 to i64, !dbg !289
  %cond4 = trunc i64 %p.nat to i1, !dbg !289
  br i1 %cond4, label %then5, label %else6, !dbg !289

for.inc:                                          ; preds = %merge7
  %i.cur = load i64, ptr %ai, align 8, !dbg !291
  %i.next = add i64 %i.cur, 1, !dbg !291
  store i64 %i.next, ptr %ai, align 8, !dbg !291
  br label %for.cond, !dbg !291

for.end:                                          ; preds = %for.cond
  ret void, !dbg !291

then5:                                            ; preds = %for.body
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !289
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !289
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !289
  %fn_val11 = load i64, ptr %fn_val, align 8, !dbg !289
  call void @vela_fn_add_naked(i64 %fget10, i64 %fn_val11), !dbg !289
  br label %merge7, !dbg !289

else6:                                            ; preds = %for.body
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !289
  %call13 = call i1 @__decl_str_eq(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %p.nat14 = zext i1 %call13 to i64, !dbg !289
  %cond15 = trunc i64 %p.nat14 to i1, !dbg !289
  br i1 %cond15, label %then16, label %else17, !dbg !289

merge7:                                           ; preds = %merge18, %then5
  %ifval66 = phi i64 [ 0, %then5 ], [ %ifval65, %merge18 ], !dbg !291
  br label %for.inc, !dbg !291

then16:                                           ; preds = %else6
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !289
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !289
  %fget21 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr20), !dbg !289
  %fn_val22 = load i64, ptr %fn_val, align 8, !dbg !289
  call void @vela_fn_add_entry_attrs(i64 %fget21, i64 %fn_val22), !dbg !289
  br label %merge18, !dbg !289

else17:                                           ; preds = %else6
  %a.ptr23 = inttoptr i64 %idx to ptr, !dbg !289
  %call24 = call i1 @__decl_str_eq(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %p.nat25 = zext i1 %call24 to i64, !dbg !289
  %cond26 = trunc i64 %p.nat25 to i1, !dbg !289
  br i1 %cond26, label %then27, label %else28, !dbg !289

merge18:                                          ; preds = %merge29, %then16
  %ifval65 = phi i64 [ 0, %then16 ], [ %ifval64, %merge29 ], !dbg !291
  br label %merge7, !dbg !291

then27:                                           ; preds = %else17
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !289
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !289
  %fget32 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr31), !dbg !289
  %fn_val33 = load i64, ptr %fn_val, align 8, !dbg !289
  call void @vela_fn_add_isr_attrs(i64 %fget32, i64 %fn_val33), !dbg !289
  br label %merge29, !dbg !289

else28:                                           ; preds = %else17
  %a.ptr34 = inttoptr i64 %idx to ptr, !dbg !289
  %call35 = call i1 @__decl_str_eq(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %p.nat36 = zext i1 %call35 to i64, !dbg !289
  %cond37 = trunc i64 %p.nat36 to i1, !dbg !289
  br i1 %cond37, label %then38, label %else39, !dbg !289

merge29:                                          ; preds = %merge40, %then27
  %ifval64 = phi i64 [ 0, %then27 ], [ %ifval63, %merge40 ], !dbg !291
  br label %merge18, !dbg !291

then38:                                           ; preds = %else28
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !289
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !289
  %fget43 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr42), !dbg !289
  %fn_val44 = load i64, ptr %fn_val, align 8, !dbg !289
  call void @vela_fn_add_stackless(i64 %fget43, i64 %fn_val44), !dbg !289
  br label %merge40, !dbg !289

else39:                                           ; preds = %else28
  %a.ptr45 = inttoptr i64 %idx to ptr, !dbg !289
  %call46 = call i1 @__decl_str_starts_with(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !289
  %p.nat47 = zext i1 %call46 to i64, !dbg !289
  %cond48 = trunc i64 %p.nat47 to i1, !dbg !289
  br i1 %cond48, label %then49, label %else50, !dbg !289

merge40:                                          ; preds = %merge51, %then38
  %ifval63 = phi i64 [ 0, %then38 ], [ %ifval62, %merge51 ], !dbg !291
  br label %merge29, !dbg !291

then49:                                           ; preds = %else39
  %a.ptr52 = inttoptr i64 %idx to ptr, !dbg !291
  %call53 = call ptr @__decl_str_after_colon(ptr %a.ptr52), !dbg !291
  %r.nat = ptrtoint ptr %call53 to i64, !dbg !291
  %section = alloca i64, align 8, !dbg !291
  store i64 %r.nat, ptr %section, align 8, !dbg !291
    #dbg_declare(ptr %section, !282, !DIExpression(), !292)
  %a.ptr54 = inttoptr i64 %r.nat to ptr, !dbg !291
  %call55 = call i64 @strlen(ptr %a.ptr54), !dbg !291
  %gt = icmp sgt i64 %call55, 0, !dbg !291
  %gt.i64 = zext i1 %gt to i64, !dbg !291
  %cond56 = trunc i64 %gt.i64 to i1, !dbg !291
  br i1 %cond56, label %then57, label %else58, !dbg !291

else50:                                           ; preds = %else39
  br label %merge51, !dbg !291

merge51:                                          ; preds = %else50, %merge59
  %ifval62 = phi i64 [ %ifval, %merge59 ], [ 0, %else50 ], !dbg !291
  br label %merge40, !dbg !291

then57:                                           ; preds = %then49
  %fn_val60 = load i64, ptr %fn_val, align 8, !dbg !291
  %a.ptr61 = inttoptr i64 %r.nat to ptr, !dbg !291
  call void @vela_fn_set_section(i64 %fn_val60, ptr %a.ptr61), !dbg !291
  br label %merge59, !dbg !291

else58:                                           ; preds = %then49
  br label %merge59, !dbg !291

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !291
  br label %merge51, !dbg !291
}

declare i64 @CodegenCtx.__field_get_di_scope(i64)

declare i64 @CodegenCtx.__field_get_enable_debug(i64)

declare i64 @CodegenCtx.__field_get_di_builder(i64)

declare i64 @CodegenCtx.__field_get_di_file(i64)

declare i64 @CodegenCtx.__field_set_di_scope(i64, i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_set_current_fn(i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.clear_defers(i64)

declare i64 @FnDecl.__field_get_annotations(i64)

define internal i1 @__decl_str_eq(ptr %0, ptr %1) !dbg !293 {
entry:
  %a = alloca ptr, align 8, !dbg !291
  store ptr %0, ptr %a, align 8, !dbg !291
  %b = alloca ptr, align 8, !dbg !291
  store ptr %1, ptr %b, align 8, !dbg !291
  %a1 = load ptr, ptr %a, align 8, !dbg !291
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !291
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !291
  %call = call i64 @strlen(ptr %a.ptr), !dbg !291
  %b2 = load ptr, ptr %b, align 8, !dbg !291
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !291
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !291
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !291
  %ne = icmp ne i64 %call, %call5, !dbg !291
  %ne.i64 = zext i1 %ne to i64, !dbg !291
  %cond = trunc i64 %ne.i64 to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

then:                                             ; preds = %entry
  ret i1 false, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %a6 = load ptr, ptr %a, align 8, !dbg !295
  %v.i647 = ptrtoint ptr %a6 to i64, !dbg !295
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !295
  %call9 = call i64 @strlen(ptr %a.ptr8), !dbg !295
  %i = alloca i64, align 8, !dbg !295
  store i64 0, ptr %i, align 8, !dbg !295
  br label %for.cond, !dbg !295

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !295
  %cmp = icmp slt i64 %i10, %call9, !dbg !295
  br i1 %cmp, label %for.body, label %for.end, !dbg !295

for.body:                                         ; preds = %for.cond
  %a11 = load ptr, ptr %a, align 8, !dbg !295
  %v.i6412 = ptrtoint ptr %a11 to i64, !dbg !295
  %i13 = load i64, ptr %i, align 8, !dbg !295
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !295
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %i13), !dbg !295
  %b16 = load ptr, ptr %b, align 8, !dbg !295
  %v.i6417 = ptrtoint ptr %b16 to i64, !dbg !295
  %i18 = load i64, ptr %i, align 8, !dbg !295
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !295
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %i18), !dbg !295
  %ne21 = icmp ne i64 %call15, %call20, !dbg !295
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !295
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !295
  br i1 %cond23, label %then24, label %else25, !dbg !295

for.inc:                                          ; preds = %merge26
  %i.cur = load i64, ptr %i, align 8, !dbg !296
  %i.next = add i64 %i.cur, 1, !dbg !296
  store i64 %i.next, ptr %i, align 8, !dbg !296
  br label %for.cond, !dbg !296

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !297

then24:                                           ; preds = %for.body
  ret i1 false, !dbg !296

else25:                                           ; preds = %for.body
  br label %merge26, !dbg !296

merge26:                                          ; preds = %else25
  br label %for.inc, !dbg !296
}

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

define ptr @resolve_param_type_name(ptr %0) !dbg !298 {
entry:
  %te = alloca ptr, align 8, !dbg !242
  store ptr %0, ptr %te, align 8, !dbg !242
  %te1 = load ptr, ptr %te, align 8, !dbg !242
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !242
  %match.res = alloca i64, align 8, !dbg !242
  store i64 0, ptr %match.res, align 8, !dbg !242
  %is.null = icmp eq i64 %v.i64, 0, !dbg !242
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !242

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !242
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !242
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !242
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !242
  br label %tag.done, !dbg !242

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !242
  br label %tag.done, !dbg !242

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !242
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !242
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !242
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !242
  %ctag = zext i8 %ctag.i8 to i64, !dbg !242
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !242
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !242

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !301
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !302

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !242
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !242
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !242
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !303
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !303
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !303
  ret ptr %ret.ptr, !dbg !303

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Ref(), !dbg !303
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !303
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !303
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !303
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !303
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !303

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !303
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !303
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !303
  %call = call i64 @RefTypeExpr.__field_get_elem(i64 %payload11), !dbg !304
  %inner = alloca i64, align 8, !dbg !304
  store i64 %call, ptr %inner, align 8, !dbg !304
    #dbg_declare(ptr %inner, !300, !DIExpression(), !305)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !306
  %call12 = call ptr @resolve_param_type_name(ptr %a.ptr), !dbg !306
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !306
  %ret.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !306
  ret ptr %ret.ptr13, !dbg !306

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @TypeExpr.Generic(), !dbg !306
  %ctag.ptr16 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !306
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !306
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !306
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !306
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !306

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !306
  %pay.ptr22 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr221, i32 0, i32 1, !dbg !306
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !306
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !307
  %fget25 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr24), !dbg !307
  %ret.ptr26 = inttoptr i64 %fget25 to ptr, !dbg !307
  ret ptr %ret.ptr26, !dbg !307

match.next20:                                     ; preds = %match.next8
  br label %match.arm27, !dbg !307

match.arm27:                                      ; preds = %match.next20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !301
}

define internal ptr @resolve_param_type_for_abi(ptr %0) !dbg !276 {
entry:
  %te = alloca ptr, align 8, !dbg !308
  store ptr %0, ptr %te, align 8, !dbg !308
  %te1 = load ptr, ptr %te, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !308
  %match.res = alloca i64, align 8, !dbg !308
  store i64 0, ptr %match.res, align 8, !dbg !308
  %is.null = icmp eq i64 %v.i64, 0, !dbg !308
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !308

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !308
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !308
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !308
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !308
  br label %tag.done, !dbg !308

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !308
  br label %tag.done, !dbg !308

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !308
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !308
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !308
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !308
  %ctag = zext i8 %ctag.i8 to i64, !dbg !308
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !308
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !308

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !310
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !275

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !308
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !308
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !308
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !311

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Named(), !dbg !311
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !311
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !311
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !311
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !311
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !311

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !311
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !311
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !311
  %xm.ptr = inttoptr i64 %payload11 to ptr, !dbg !312
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !312
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !312
  ret ptr %ret.ptr, !dbg !312

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @TypeExpr.Generic(), !dbg !312
  %ctag.ptr14 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !312
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !312
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !312
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !312
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !312

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !312
  %pay.ptr20 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr219, i32 0, i32 1, !dbg !312
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !312
  %xm.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !313
  %fget23 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr22), !dbg !313
  %ret.ptr24 = inttoptr i64 %fget23 to ptr, !dbg !313
  ret ptr %ret.ptr24, !dbg !313

match.next18:                                     ; preds = %match.next8
  br label %match.arm25, !dbg !313

match.arm25:                                      ; preds = %match.next18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !310
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @FnDecl.__field_get_body_block(i64)

define i64 @codegen_block(ptr %0, ptr %1) !dbg !314 {
entry:
  %ctx = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %ctx, align 8, !dbg !161
  %block = alloca ptr, align 8, !dbg !161
  store ptr %1, ptr %block, align 8, !dbg !161
  %last_val = alloca i64, align 8, !dbg !320
  store i64 0, ptr %last_val, align 8, !dbg !320
    #dbg_declare(ptr %last_val, !316, !DIExpression(), !321)
  %block1 = load i64, ptr %block, align 8, !dbg !322
  %xm.ptr = inttoptr i64 %block1 to ptr, !dbg !322
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !322
  %stmts = alloca i64, align 8, !dbg !322
  store i64 %fget, ptr %stmts, align 8, !dbg !322
    #dbg_declare(ptr %stmts, !317, !DIExpression(), !323)
  %call = call i64 @List.len(i64 %fget), !dbg !324
  %stmt_count = alloca i64, align 8, !dbg !324
  store i64 %call, ptr %stmt_count, align 8, !dbg !324
    #dbg_declare(ptr %stmt_count, !318, !DIExpression(), !325)
  %si = alloca i64, align 8, !dbg !326
  store i64 0, ptr %si, align 8, !dbg !326
  br label %for.cond, !dbg !326

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !326
  %cmp = icmp slt i64 %i, %call, !dbg !326
  br i1 %cmp, label %for.body, label %for.end, !dbg !326

for.body:                                         ; preds = %for.cond
  %si2 = load i64, ptr %si, align 8, !dbg !327
  %idx = call i64 @List.__index(i64 %fget, i64 %si2), !dbg !327
  %stmt = alloca i64, align 8, !dbg !327
  store i64 %idx, ptr %stmt, align 8, !dbg !327
    #dbg_declare(ptr %stmt, !319, !DIExpression(), !328)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !329
  %call4 = call i64 @codegen_stmt(i64 %ctx3, i64 %idx), !dbg !329
  store i64 %call4, ptr %last_val, align 8, !dbg !329
  br label %for.inc, !dbg !329

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !329
  %i.next = add i64 %i.cur, 1, !dbg !329
  store i64 %i.next, ptr %si, align 8, !dbg !329
  br label %for.cond, !dbg !329

for.end:                                          ; preds = %for.cond
  %last_val5 = load i64, ptr %last_val, align 8, !dbg !330
  ret i64 %last_val5, !dbg !330
}

define internal i1 @block_has_terminator(ptr %0) !dbg !209 {
entry:
  %ctx = alloca ptr, align 8, !dbg !330
  store ptr %0, ptr %ctx, align 8, !dbg !330
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !331
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !331
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !331
  %call = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !331
  %bb = alloca i64, align 8, !dbg !331
  store i64 %call, ptr %bb, align 8, !dbg !331
    #dbg_declare(ptr %bb, !211, !DIExpression(), !332)
  %eq = icmp eq i64 %call, 0, !dbg !331
  %eq.i64 = zext i1 %eq to i64, !dbg !331
  %cond = trunc i64 %eq.i64 to i1, !dbg !331
  br i1 %cond, label %then, label %else, !dbg !331

then:                                             ; preds = %entry
  ret i1 false, !dbg !333

else:                                             ; preds = %entry
  br label %merge, !dbg !333

merge:                                            ; preds = %else
  %call2 = call i64 @LLVMGetBasicBlockTerminator(i64 %call), !dbg !334
  %term = alloca i64, align 8, !dbg !334
  store i64 %call2, ptr %term, align 8, !dbg !334
    #dbg_declare(ptr %term, !212, !DIExpression(), !335)
  %ne = icmp ne i64 %call2, 0, !dbg !208
  %ne.i64 = zext i1 %ne to i64, !dbg !208
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !208
  ret i1 %r.i1, !dbg !208
}

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @Option.Some()

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare ptr @TypeExpr.Ref(i64)

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @Option.None()

declare i64 @RefTypeExpr.__field_get_elem(i64)

define internal i64 @resolve_type_expr_to_llvm(ptr %0, ptr %1) !dbg !309 {
entry:
  %ctx = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %ctx, align 8, !dbg !302
  %te = alloca ptr, align 8, !dbg !302
  store ptr %1, ptr %te, align 8, !dbg !302
  %te1 = load ptr, ptr %te, align 8, !dbg !302
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !302
  %match.res = alloca i64, align 8, !dbg !302
  store i64 0, ptr %match.res, align 8, !dbg !302
  %is.null = icmp eq i64 %v.i64, 0, !dbg !302
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !302

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !302
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !302
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !302
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !302
  br label %tag.done, !dbg !302

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !302
  br label %tag.done, !dbg !302

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !302
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !302
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !302
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !302
  %ctag = zext i8 %ctag.i8 to i64, !dbg !302
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !302
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !302

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !336
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !308
  %a.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !308
  %call39 = call i64 @codegen_target_ty_size(ptr %a.ptr38), !dbg !308
  ret i64 %call39, !dbg !308

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !302
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !302
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !302
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !337
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !337
  ret i64 %fget, !dbg !337

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @TypeExpr.Generic(), !dbg !337
  %ctag.ptr5 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !337
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !337
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !337
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !337
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !337

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !337
  %pay.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr210, i32 0, i32 1, !dbg !337
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !337
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !338
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !338
  ret i64 %fget15, !dbg !338

match.next9:                                      ; preds = %match.next
  %ctor.ptr17 = call ptr @TypeExpr.Named(), !dbg !338
  %ctag.ptr18 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !338
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !338
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !338
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !338
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !338

match.arm16:                                      ; preds = %match.next9
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !338
  %pay.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !338
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !338
  %xm.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !338
  %fget27 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr26), !dbg !338
  %streq = call i64 @str_eq(i64 %fget27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !338
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !338
  %strne = zext i1 %strne.cmp to i64, !dbg !338
  %cond = trunc i64 %strne to i1, !dbg !338
  br i1 %cond, label %then, label %else, !dbg !338

match.next22:                                     ; preds = %match.next9
  br label %match.arm33, !dbg !339

then:                                             ; preds = %match.arm16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr29 = inttoptr i64 %payload25 to ptr, !dbg !340
  %fget30 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !340
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx28, i64 %fget30), !dbg !340
  ret i64 %call, !dbg !340

else:                                             ; preds = %match.arm16
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !339
  %a.ptr = inttoptr i64 %ctx31 to ptr, !dbg !339
  %call32 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !339
  ret i64 %call32, !dbg !339

match.arm33:                                      ; preds = %match.next22
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !336
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !336
  %call36 = call i64 @codegen_target_ty_size(ptr %a.ptr35), !dbg !336
  ret i64 %call36, !dbg !336
}

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define void @pre_register_fn_types(ptr %0, ptr %1) !dbg !341 {
entry:
  %ctx = alloca ptr, align 8, !dbg !274
  store ptr %0, ptr %ctx, align 8, !dbg !274
  %decls = alloca ptr, align 8, !dbg !274
  store ptr %1, ptr %decls, align 8, !dbg !274
  %call = call i64 @abi_is_typed(), !dbg !274
  %eq = icmp eq i64 %call, 0, !dbg !274
  %eq.i64 = zext i1 %eq to i64, !dbg !274
  %cond = trunc i64 %eq.i64 to i1, !dbg !274
  br i1 %cond, label %then, label %else, !dbg !274

then:                                             ; preds = %entry
  ret void, !dbg !354

else:                                             ; preds = %entry
  br label %merge, !dbg !354

merge:                                            ; preds = %else
  %decls1 = load i64, ptr %decls, align 8, !dbg !355
  %call2 = call i64 @List.len(i64 %decls1), !dbg !355
  %n = alloca i64, align 8, !dbg !355
  store i64 %call2, ptr %n, align 8, !dbg !355
    #dbg_declare(ptr %n, !343, !DIExpression(), !356)
  %i = alloca i64, align 8, !dbg !357
  store i64 0, ptr %i, align 8, !dbg !357
  br label %for.cond, !dbg !357

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !357
  %cmp = icmp slt i64 %i3, %call2, !dbg !357
  br i1 %cmp, label %for.body, label %for.end, !dbg !357

for.body:                                         ; preds = %for.cond
  %decls4 = load i64, ptr %decls, align 8, !dbg !358
  %i5 = load i64, ptr %i, align 8, !dbg !358
  %idx = call i64 @List.__index(i64 %decls4, i64 %i5), !dbg !358
  %decl = alloca i64, align 8, !dbg !358
  store i64 %idx, ptr %decl, align 8, !dbg !358
    #dbg_declare(ptr %decl, !344, !DIExpression(), !359)
  %match.res = alloca i64, align 8, !dbg !358
  store i64 0, ptr %match.res, align 8, !dbg !358
  %is.null = icmp eq i64 %idx, 0, !dbg !358
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !358

for.inc:                                          ; preds = %match.end
  %i.cur97 = load i64, ptr %i, align 8, !dbg !360
  %i.next98 = add i64 %i.cur97, 1, !dbg !360
  store i64 %i.next98, ptr %i, align 8, !dbg !360
  br label %for.cond, !dbg !360

for.end:                                          ; preds = %for.cond
  ret void, !dbg !360

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !358
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !358
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !358
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !358
  br label %tag.done, !dbg !358

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !358
  br label %tag.done, !dbg !358

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !358
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !358
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !358
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !358
  %ctag = zext i8 %ctag.i8 to i64, !dbg !358
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !358
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !358

match.end:                                        ; preds = %match.arm96, %for.end74, %for.end39, %merge12
  %match.val = load i64, ptr %match.res, align 8, !dbg !360
  br label %for.inc, !dbg !360

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !358
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !358
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !358
  %fn_name = alloca i64, align 8, !dbg !361
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !361
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !361
  store i64 %fget, ptr %fn_name, align 8, !dbg !361
    #dbg_declare(ptr %fn_name, !345, !DIExpression(), !362)
  %fn_name6 = load i64, ptr %fn_name, align 8, !dbg !361
  %streq = call i64 @str_eq(i64 %fn_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !361
  %and.l = trunc i64 %streq to i1, !dbg !361
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !361

match.next:                                       ; preds = %tag.done
  %ctor.ptr24 = call ptr @Decl.Impl(), !dbg !363
  %ctag.ptr25 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr24, i32 0, i32 0, !dbg !363
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !363
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !363
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !363
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !363

and.rhs:                                          ; preds = %match.arm
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !361
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !361
  %call8 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr), !dbg !361
  %p.nat = zext i1 %call8 to i64, !dbg !361
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !361
  %not = zext i1 %not.cmp to i64, !dbg !361
  %and.r = trunc i64 %not to i1, !dbg !361
  br label %and.merge, !dbg !361

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %not, %and.rhs ], !dbg !361
  %cond9 = trunc i64 %and to i1, !dbg !361
  br i1 %cond9, label %then10, label %else11, !dbg !361

then10:                                           ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !363
  br label %merge12, !dbg !363

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !363

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), %then10 ], [ 0, %else11 ], !dbg !363
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !363
  %fn_name14 = load i64, ptr %fn_name, align 8, !dbg !363
  %a.ptr15 = inttoptr i64 %ctx13 to ptr, !dbg !363
  %a.ptr16 = inttoptr i64 %fn_name14 to ptr, !dbg !363
  %a.ptr17 = inttoptr i64 %payload to ptr, !dbg !363
  call void @build_and_register_typed_fn_type(ptr %a.ptr15, ptr %a.ptr16, ptr %a.ptr17), !dbg !363
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !363
  %fn_name19 = load i64, ptr %fn_name, align 8, !dbg !363
  %a.ptr20 = inttoptr i64 %ctx18 to ptr, !dbg !363
  %a.ptr21 = inttoptr i64 %fn_name19 to ptr, !dbg !363
  %a.ptr22 = inttoptr i64 %payload to ptr, !dbg !363
  call void @register_fn_param_types(ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !363
  store i64 0, ptr %match.res, align 8, !dbg !363
  br label %match.end, !dbg !363

match.arm23:                                      ; preds = %match.next
  %subj.ptr230 = inttoptr i64 %idx to ptr, !dbg !363
  %pay.ptr31 = getelementptr inbounds nuw %Decl, ptr %subj.ptr230, i32 0, i32 1, !dbg !363
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !363
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !364
  %fget34 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr33), !dbg !364
  %methods = alloca i64, align 8, !dbg !364
  store i64 %fget34, ptr %methods, align 8, !dbg !364
    #dbg_declare(ptr %methods, !346, !DIExpression(), !365)
  %call35 = call i64 @List.len(i64 %fget34), !dbg !366
  %mi = alloca i64, align 8, !dbg !366
  store i64 0, ptr %mi, align 8, !dbg !366
  br label %for.cond36, !dbg !366

match.next29:                                     ; preds = %match.next
  %ctor.ptr59 = call ptr @Decl.Struct(), !dbg !367
  %ctag.ptr60 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr59, i32 0, i32 0, !dbg !367
  %ctag.i861 = load i8, ptr %ctag.ptr60, align 1, !dbg !367
  %ctag62 = zext i8 %ctag.i861 to i64, !dbg !367
  %match.cmp63 = icmp eq i64 %tag, %ctag62, !dbg !367
  br i1 %match.cmp63, label %match.arm58, label %match.next64, !dbg !367

for.cond36:                                       ; preds = %for.inc38, %match.arm23
  %i40 = load i64, ptr %mi, align 8, !dbg !366
  %cmp41 = icmp slt i64 %i40, %call35, !dbg !366
  br i1 %cmp41, label %for.body37, label %for.end39, !dbg !366

for.body37:                                       ; preds = %for.cond36
  %mi42 = load i64, ptr %mi, align 8, !dbg !368
  %idx43 = call i64 @List.__index(i64 %fget34, i64 %mi42), !dbg !368
  %m = alloca i64, align 8, !dbg !368
  store i64 %idx43, ptr %m, align 8, !dbg !368
    #dbg_declare(ptr %m, !347, !DIExpression(), !369)
  %call44 = call i64 @FnDecl.__field_get_name(i64 %idx43), !dbg !370
  %m_name = alloca i64, align 8, !dbg !370
  store i64 %call44, ptr %m_name, align 8, !dbg !370
    #dbg_declare(ptr %m_name, !348, !DIExpression(), !371)
  %xm.ptr45 = inttoptr i64 %payload32 to ptr, !dbg !367
  %fget46 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr45), !dbg !367
  %a.ptr47 = inttoptr i64 %fget46 to ptr, !dbg !367
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !367
  %call49 = call ptr @vela_str_concat3(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr48), !dbg !367
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !367
  %method_name = alloca i64, align 8, !dbg !367
  store i64 %r.nat, ptr %method_name, align 8, !dbg !367
    #dbg_declare(ptr %method_name, !349, !DIExpression(), !372)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !367
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !367
  %a.ptr52 = inttoptr i64 %r.nat to ptr, !dbg !367
  %a.ptr53 = inttoptr i64 %idx43 to ptr, !dbg !367
  call void @build_and_register_typed_fn_type(ptr %a.ptr51, ptr %a.ptr52, ptr %a.ptr53), !dbg !367
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !367
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !367
  %a.ptr56 = inttoptr i64 %r.nat to ptr, !dbg !367
  %a.ptr57 = inttoptr i64 %idx43 to ptr, !dbg !367
  call void @register_fn_param_types(ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57), !dbg !367
  br label %for.inc38, !dbg !367

for.inc38:                                        ; preds = %for.body37
  %i.cur = load i64, ptr %mi, align 8, !dbg !367
  %i.next = add i64 %i.cur, 1, !dbg !367
  store i64 %i.next, ptr %mi, align 8, !dbg !367
  br label %for.cond36, !dbg !367

for.end39:                                        ; preds = %for.cond36
  br label %match.end, !dbg !367

match.arm58:                                      ; preds = %match.next29
  %subj.ptr265 = inttoptr i64 %idx to ptr, !dbg !367
  %pay.ptr66 = getelementptr inbounds nuw %Decl, ptr %subj.ptr265, i32 0, i32 1, !dbg !367
  %payload67 = load i64, ptr %pay.ptr66, align 8, !dbg !367
  %xm.ptr68 = inttoptr i64 %payload67 to ptr, !dbg !373
  %fget69 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr68), !dbg !373
  %smethods = alloca i64, align 8, !dbg !373
  store i64 %fget69, ptr %smethods, align 8, !dbg !373
    #dbg_declare(ptr %smethods, !350, !DIExpression(), !374)
  %call70 = call i64 @List.len(i64 %fget69), !dbg !375
  %smi = alloca i64, align 8, !dbg !375
  store i64 0, ptr %smi, align 8, !dbg !375
  br label %for.cond71, !dbg !375

match.next64:                                     ; preds = %match.next29
  br label %match.arm96, !dbg !360

for.cond71:                                       ; preds = %for.inc73, %match.arm58
  %i75 = load i64, ptr %smi, align 8, !dbg !375
  %cmp76 = icmp slt i64 %i75, %call70, !dbg !375
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !375

for.body72:                                       ; preds = %for.cond71
  %smi77 = load i64, ptr %smi, align 8, !dbg !376
  %idx78 = call i64 @List.__index(i64 %fget69, i64 %smi77), !dbg !376
  %sm = alloca i64, align 8, !dbg !376
  store i64 %idx78, ptr %sm, align 8, !dbg !376
    #dbg_declare(ptr %sm, !351, !DIExpression(), !377)
  %call79 = call i64 @FnDecl.__field_get_name(i64 %idx78), !dbg !378
  %sm_name = alloca i64, align 8, !dbg !378
  store i64 %call79, ptr %sm_name, align 8, !dbg !378
    #dbg_declare(ptr %sm_name, !352, !DIExpression(), !379)
  %xm.ptr80 = inttoptr i64 %payload67 to ptr, !dbg !360
  %fget81 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr80), !dbg !360
  %a.ptr82 = inttoptr i64 %fget81 to ptr, !dbg !360
  %a.ptr83 = inttoptr i64 %call79 to ptr, !dbg !360
  %call84 = call ptr @vela_str_concat3(ptr %a.ptr82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr83), !dbg !360
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !360
  %smethod_name = alloca i64, align 8, !dbg !360
  store i64 %r.nat85, ptr %smethod_name, align 8, !dbg !360
    #dbg_declare(ptr %smethod_name, !353, !DIExpression(), !380)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !360
  %a.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !360
  %a.ptr88 = inttoptr i64 %r.nat85 to ptr, !dbg !360
  %a.ptr89 = inttoptr i64 %idx78 to ptr, !dbg !360
  call void @build_and_register_typed_fn_type(ptr %a.ptr87, ptr %a.ptr88, ptr %a.ptr89), !dbg !360
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !360
  %a.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !360
  %a.ptr92 = inttoptr i64 %r.nat85 to ptr, !dbg !360
  %a.ptr93 = inttoptr i64 %idx78 to ptr, !dbg !360
  call void @register_fn_param_types(ptr %a.ptr91, ptr %a.ptr92, ptr %a.ptr93), !dbg !360
  br label %for.inc73, !dbg !360

for.inc73:                                        ; preds = %for.body72
  %i.cur94 = load i64, ptr %smi, align 8, !dbg !360
  %i.next95 = add i64 %i.cur94, 1, !dbg !360
  store i64 %i.next95, ptr %smi, align 8, !dbg !360
  br label %for.cond71, !dbg !360

for.end74:                                        ; preds = %for.cond71
  br label %match.end, !dbg !360

match.arm96:                                      ; preds = %match.next64
  br label %match.end, !dbg !360
}

define internal void @register_fn_param_types(ptr %0, ptr %1, ptr %2) !dbg !381 {
entry:
  %ctx = alloca ptr, align 8, !dbg !360
  store ptr %0, ptr %ctx, align 8, !dbg !360
  %fn_name = alloca ptr, align 8, !dbg !360
  store ptr %1, ptr %fn_name, align 8, !dbg !360
  %d = alloca ptr, align 8, !dbg !360
  store ptr %2, ptr %d, align 8, !dbg !360
  %d1 = load i64, ptr %d, align 8, !dbg !390
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !390
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !390
  %r.nat = ptrtoint ptr %call to i64, !dbg !390
  %fn_ret = alloca i64, align 8, !dbg !390
  store i64 %r.nat, ptr %fn_ret, align 8, !dbg !390
    #dbg_declare(ptr %fn_ret, !383, !DIExpression(), !391)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !390
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !390
  %strne = zext i1 %strne.cmp to i64, !dbg !390
  %cond = trunc i64 %strne to i1, !dbg !390
  br i1 %cond, label %then, label %else, !dbg !390

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !390
  %fn_name3 = load ptr, ptr %fn_name, align 8, !dbg !390
  %v.i64 = ptrtoint ptr %fn_name3 to i64, !dbg !390
  %call4 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx2, i64 %v.i64, i64 %r.nat), !dbg !390
  %d5 = load i64, ptr %d, align 8, !dbg !392
  %xm.ptr = inttoptr i64 %d5 to ptr, !dbg !392
  %fget = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !392
  %a.ptr6 = inttoptr i64 %fget to ptr, !dbg !392
  %call7 = call ptr @extract_list_elem_type_annotation(ptr %a.ptr6), !dbg !392
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !392
  %ret_elem_t = alloca i64, align 8, !dbg !392
  store i64 %r.nat8, ptr %ret_elem_t, align 8, !dbg !392
    #dbg_declare(ptr %ret_elem_t, !384, !DIExpression(), !393)
  %streq9 = call i64 @str_eq(i64 %r.nat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !392
  %strne.cmp10 = icmp eq i64 %streq9, 0, !dbg !392
  %strne11 = zext i1 %strne.cmp10 to i64, !dbg !392
  %cond12 = trunc i64 %strne11 to i1, !dbg !392
  br i1 %cond12, label %then13, label %else14, !dbg !392

else:                                             ; preds = %entry
  br label %merge, !dbg !392

merge:                                            ; preds = %else, %merge15
  %ifval22 = phi i64 [ %ifval, %merge15 ], [ 0, %else ], !dbg !392
  %d23 = load i64, ptr %d, align 8, !dbg !394
  %xm.ptr24 = inttoptr i64 %d23 to ptr, !dbg !394
  %fget25 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr24), !dbg !394
  %params = alloca i64, align 8, !dbg !394
  store i64 %fget25, ptr %params, align 8, !dbg !394
    #dbg_declare(ptr %params, !385, !DIExpression(), !395)
  %call26 = call i64 @List.len(i64 %fget25), !dbg !396
  %pc = alloca i64, align 8, !dbg !396
  store i64 %call26, ptr %pc, align 8, !dbg !396
    #dbg_declare(ptr %pc, !386, !DIExpression(), !397)
  %pi = alloca i64, align 8, !dbg !398
  store i64 0, ptr %pi, align 8, !dbg !398
  br label %for.cond, !dbg !398

then13:                                           ; preds = %then
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !392
  %fn_name17 = load ptr, ptr %fn_name, align 8, !dbg !392
  %v.i6418 = ptrtoint ptr %fn_name17 to i64, !dbg !392
  %a.ptr19 = inttoptr i64 %ctx16 to ptr, !dbg !392
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !392
  %a.ptr21 = inttoptr i64 %r.nat8 to ptr, !dbg !392
  call void @set_fn_ret_list_elem_type(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21), !dbg !392
  br label %merge15, !dbg !392

else14:                                           ; preds = %then
  br label %merge15, !dbg !392

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 0, %then13 ], [ 0, %else14 ], !dbg !392
  br label %merge, !dbg !392

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !398
  %cmp = icmp slt i64 %i, %call26, !dbg !398
  br i1 %cmp, label %for.body, label %for.end, !dbg !398

for.body:                                         ; preds = %for.cond
  %pi27 = load i64, ptr %pi, align 8, !dbg !399
  %idx = call i64 @List.__index(i64 %fget25, i64 %pi27), !dbg !399
  %call28 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !399
  %pte = alloca i64, align 8, !dbg !399
  store i64 %call28, ptr %pte, align 8, !dbg !399
    #dbg_declare(ptr %pte, !387, !DIExpression(), !400)
  %a.ptr29 = inttoptr i64 %call28 to ptr, !dbg !401
  %call30 = call ptr @resolve_param_type_for_abi(ptr %a.ptr29), !dbg !401
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !401
  %pname = alloca i64, align 8, !dbg !401
  store i64 %r.nat31, ptr %pname, align 8, !dbg !401
    #dbg_declare(ptr %pname, !388, !DIExpression(), !402)
  %streq32 = call i64 @str_eq(i64 %r.nat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !401
  %strne.cmp33 = icmp eq i64 %streq32, 0, !dbg !401
  %strne34 = zext i1 %strne.cmp33 to i64, !dbg !401
  %cond35 = trunc i64 %strne34 to i1, !dbg !401
  br i1 %cond35, label %then36, label %else37, !dbg !401

for.inc:                                          ; preds = %merge38
  %i.cur = load i64, ptr %pi, align 8, !dbg !403
  %i.next = add i64 %i.cur, 1, !dbg !403
  store i64 %i.next, ptr %pi, align 8, !dbg !403
  br label %for.cond, !dbg !403

for.end:                                          ; preds = %for.cond
  ret void, !dbg !403

then36:                                           ; preds = %for.body
  %fn_name39 = load ptr, ptr %fn_name, align 8, !dbg !403
  %v.i6440 = ptrtoint ptr %fn_name39 to i64, !dbg !403
  %pi41 = load i64, ptr %pi, align 8, !dbg !403
  %call42 = call ptr @digit_str(i64 %pi41), !dbg !403
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !403
  %a.ptr44 = inttoptr i64 %v.i6440 to ptr, !dbg !403
  %a.ptr45 = inttoptr i64 %r.nat43 to ptr, !dbg !403
  %call46 = call ptr @vela_str_concat3(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr %a.ptr45), !dbg !403
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !403
  %key = alloca i64, align 8, !dbg !403
  store i64 %r.nat47, ptr %key, align 8, !dbg !403
    #dbg_declare(ptr %key, !389, !DIExpression(), !404)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !403
  %call49 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx48, i64 %r.nat47, i64 %r.nat31), !dbg !403
  br label %merge38, !dbg !403

else37:                                           ; preds = %for.body
  br label %merge38, !dbg !403

merge38:                                          ; preds = %else37, %then36
  %ifval50 = phi i64 [ %call49, %then36 ], [ 0, %else37 ], !dbg !403
  br label %for.inc, !dbg !403
}

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @StructDecl.__field_get_name(i64)

define ptr @digit_str(i64 %0) !dbg !152 {
entry:
  %n = alloca i64, align 8, !dbg !403
  store i64 %0, ptr %n, align 8, !dbg !403
  %n1 = load i64, ptr %n, align 8, !dbg !403
  %eq = icmp eq i64 %n1, 0, !dbg !403
  %eq.i64 = zext i1 %eq to i64, !dbg !403
  %cond = trunc i64 %eq.i64 to i1, !dbg !403
  br i1 %cond, label %then, label %else, !dbg !403

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !405

else:                                             ; preds = %entry
  br label %merge, !dbg !405

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !405
  %eq3 = icmp eq i64 %n2, 1, !dbg !405
  %eq.i644 = zext i1 %eq3 to i64, !dbg !405
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !405
  br i1 %cond5, label %then6, label %else7, !dbg !405

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !406

else7:                                            ; preds = %merge
  br label %merge8, !dbg !406

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !406
  %eq10 = icmp eq i64 %n9, 2, !dbg !406
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !406
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !406
  br i1 %cond12, label %then13, label %else14, !dbg !406

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !407

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !407

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !407
  %eq17 = icmp eq i64 %n16, 3, !dbg !407
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !407
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !407
  br i1 %cond19, label %then20, label %else21, !dbg !407

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !408

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !408

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !408
  %eq24 = icmp eq i64 %n23, 4, !dbg !408
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !408
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !408
  br i1 %cond26, label %then27, label %else28, !dbg !408

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !409

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !409

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !409
  %eq31 = icmp eq i64 %n30, 5, !dbg !409
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !409
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !409
  br i1 %cond33, label %then34, label %else35, !dbg !409

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !410

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !410

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !410
  %eq38 = icmp eq i64 %n37, 6, !dbg !410
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !410
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !410
  br i1 %cond40, label %then41, label %else42, !dbg !410

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !411

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !411

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !411
  %eq45 = icmp eq i64 %n44, 7, !dbg !411
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !411
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !411
  br i1 %cond47, label %then48, label %else49, !dbg !411

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !412

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !412

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !412
  %eq52 = icmp eq i64 %n51, 8, !dbg !412
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !412
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !412
  br i1 %cond54, label %then55, label %else56, !dbg !412

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !413

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !413

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !413
  %eq59 = icmp eq i64 %n58, 9, !dbg !413
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !413
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !413
  br i1 %cond61, label %then62, label %else63, !dbg !413

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !414

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !414

merge64:                                          ; preds = %else63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !151
}

declare i64 @CodegenCtx.__field_set_current_impl_type(i64, i64)

define void @pre_register_trait(ptr %0, ptr %1) !dbg !162 {
entry:
  %ctx = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %ctx, align 8, !dbg !159
  %d = alloca ptr, align 8, !dbg !159
  store ptr %1, ptr %d, align 8, !dbg !159
  %d1 = load i64, ptr %d, align 8, !dbg !415
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !415
  %fget = call i64 @TraitDecl.__field_get_methods(ptr %xm.ptr), !dbg !415
  %methods = alloca i64, align 8, !dbg !415
  store i64 %fget, ptr %methods, align 8, !dbg !415
    #dbg_declare(ptr %methods, !164, !DIExpression(), !416)
  %call = call i64 @List.len(i64 %fget), !dbg !417
  %n = alloca i64, align 8, !dbg !417
  store i64 %call, ptr %n, align 8, !dbg !417
    #dbg_declare(ptr %n, !165, !DIExpression(), !418)
  %i = alloca i64, align 8, !dbg !419
  store i64 0, ptr %i, align 8, !dbg !419
  br label %for.cond, !dbg !419

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !419
  %cmp = icmp slt i64 %i2, %call, !dbg !419
  br i1 %cmp, label %for.body, label %for.end, !dbg !419

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !420
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !420
  %m = alloca i64, align 8, !dbg !420
  store i64 %idx, ptr %m, align 8, !dbg !420
    #dbg_declare(ptr %m, !166, !DIExpression(), !421)
  %call4 = call i64 @FnDecl.__field_get_params(i64 %idx), !dbg !422
  %m_params = alloca i64, align 8, !dbg !422
  store i64 %call4, ptr %m_params, align 8, !dbg !422
    #dbg_declare(ptr %m_params, !167, !DIExpression(), !423)
  %call5 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !424
  %m_name = alloca i64, align 8, !dbg !424
  store i64 %call5, ptr %m_name, align 8, !dbg !424
    #dbg_declare(ptr %m_name, !168, !DIExpression(), !425)
  %call6 = call i64 @List.len(i64 %call4), !dbg !161
  %param_count = alloca i64, align 8, !dbg !161
  store i64 %call6, ptr %param_count, align 8, !dbg !161
    #dbg_declare(ptr %param_count, !169, !DIExpression(), !426)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !161
  %d8 = load i64, ptr %d, align 8, !dbg !161
  %xm.ptr9 = inttoptr i64 %d8 to ptr, !dbg !161
  %fget10 = call i64 @TraitDecl.__field_get_name(ptr %xm.ptr9), !dbg !161
  %call11 = call i64 @CodegenCtx.register_trait_method(i64 %ctx7, i64 %fget10, i64 %call5, i64 %call6), !dbg !161
  br label %for.inc, !dbg !161

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !161
  %i.next = add i64 %i.cur, 1, !dbg !161
  store i64 %i.next, ptr %i, align 8, !dbg !161
  br label %for.cond, !dbg !161

for.end:                                          ; preds = %for.cond
  ret void, !dbg !161
}

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @CodegenCtx.register_trait_method(i64, i64, i64, i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @Block.__field_get_stmts(i64)

declare i64 @codegen_stmt(i64, i64)

declare i64 @ModuleConst.__field_get_name(i64)

declare i64 @ModuleConst.__field_get_int_value(i64)

declare i64 @ModuleVar.__field_get_name(i64)

declare i64 @ModuleVar.__field_get_int_value(i64)

declare i64 @ModuleVar.__field_get_type_name(i64)

define internal i1 @__decl_str_starts_with(ptr %0, ptr %1) !dbg !427 {
entry:
  %s = alloca ptr, align 8, !dbg !297
  store ptr %0, ptr %s, align 8, !dbg !297
  %prefix = alloca ptr, align 8, !dbg !297
  store ptr %1, ptr %prefix, align 8, !dbg !297
  %s1 = load ptr, ptr %s, align 8, !dbg !431
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !431
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !431
  %call = call i64 @strlen(ptr %a.ptr), !dbg !431
  %slen = alloca i64, align 8, !dbg !431
  store i64 %call, ptr %slen, align 8, !dbg !431
    #dbg_declare(ptr %slen, !429, !DIExpression(), !432)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !433
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !433
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !433
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !433
  %plen = alloca i64, align 8, !dbg !433
  store i64 %call5, ptr %plen, align 8, !dbg !433
    #dbg_declare(ptr %plen, !430, !DIExpression(), !434)
  %lt = icmp slt i64 %call, %call5, !dbg !433
  %lt.i64 = zext i1 %lt to i64, !dbg !433
  %cond = trunc i64 %lt.i64 to i1, !dbg !433
  br i1 %cond, label %then, label %else, !dbg !433

then:                                             ; preds = %entry
  ret i1 false, !dbg !435

else:                                             ; preds = %entry
  br label %merge, !dbg !435

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !436
  store i64 0, ptr %i, align 8, !dbg !436
  br label %for.cond, !dbg !436

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !436
  %cmp = icmp slt i64 %i6, %call5, !dbg !436
  br i1 %cmp, label %for.body, label %for.end, !dbg !436

for.body:                                         ; preds = %for.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !436
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !436
  %i9 = load i64, ptr %i, align 8, !dbg !436
  %a.ptr10 = inttoptr i64 %v.i648 to ptr, !dbg !436
  %call11 = call i64 @byte_at(ptr %a.ptr10, i64 %i9), !dbg !436
  %prefix12 = load ptr, ptr %prefix, align 8, !dbg !436
  %v.i6413 = ptrtoint ptr %prefix12 to i64, !dbg !436
  %i14 = load i64, ptr %i, align 8, !dbg !436
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !436
  %call16 = call i64 @byte_at(ptr %a.ptr15, i64 %i14), !dbg !436
  %ne = icmp ne i64 %call11, %call16, !dbg !436
  %ne.i64 = zext i1 %ne to i64, !dbg !436
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !436
  br i1 %cond17, label %then18, label %else19, !dbg !436

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !437
  %i.next = add i64 %i.cur, 1, !dbg !437
  store i64 %i.next, ptr %i, align 8, !dbg !437
  br label %for.cond, !dbg !437

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !438

then18:                                           ; preds = %for.body
  ret i1 false, !dbg !437

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !437

merge20:                                          ; preds = %else19
  br label %for.inc, !dbg !437
}

define internal ptr @__decl_str_after_colon(ptr %0) !dbg !439 {
entry:
  %s = alloca ptr, align 8, !dbg !438
  store ptr %0, ptr %s, align 8, !dbg !438
  %s1 = load ptr, ptr %s, align 8, !dbg !442
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !442
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !442
  %call = call i64 @strlen(ptr %a.ptr), !dbg !442
  %slen = alloca i64, align 8, !dbg !442
  store i64 %call, ptr %slen, align 8, !dbg !442
    #dbg_declare(ptr %slen, !441, !DIExpression(), !443)
  %i = alloca i64, align 8, !dbg !444
  store i64 0, ptr %i, align 8, !dbg !444
  br label %for.cond, !dbg !444

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !444
  %cmp = icmp slt i64 %i2, %call, !dbg !444
  br i1 %cmp, label %for.body, label %for.end, !dbg !444

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !444
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !444
  %i5 = load i64, ptr %i, align 8, !dbg !444
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !444
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %i5), !dbg !444
  %eq = icmp eq i64 %call7, 58, !dbg !444
  %eq.i64 = zext i1 %eq to i64, !dbg !444
  %cond = trunc i64 %eq.i64 to i1, !dbg !444
  br i1 %cond, label %then, label %else, !dbg !444

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !445
  %i.next = add i64 %i.cur, 1, !dbg !445
  store i64 %i.next, ptr %i, align 8, !dbg !445
  br label %for.cond, !dbg !445

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !446

then:                                             ; preds = %for.body
  %s8 = load ptr, ptr %s, align 8, !dbg !445
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !445
  %i10 = load i64, ptr %i, align 8, !dbg !445
  %add = add i64 %i10, 1, !dbg !445
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !445
  %call12 = call ptr @__vela_substr_after(ptr %a.ptr11, i64 %add), !dbg !445
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !445
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !445
  ret ptr %ret.ptr, !dbg !445

else:                                             ; preds = %for.body
  br label %merge, !dbg !445

merge:                                            ; preds = %else
  br label %for.inc, !dbg !445
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_decl", linkageName: "codegen_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "idx", scope: !2, file: !1, line: 134, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 134, column: 17, scope: !2)
!9 = !DILocation(line: 124, column: 53, scope: !2)
!10 = !DILocation(line: 134, scope: !2)
!11 = distinct !DISubprogram(name: "codegen_fn_decl", linkageName: "codegen_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48}
!13 = !DILocalVariable(name: "params", scope: !11, file: !1, line: 220, type: !7)
!14 = !DILocalVariable(name: "param_count", scope: !11, file: !1, line: 221, type: !7)
!15 = !DILocalVariable(name: "fn_name", scope: !11, file: !1, line: 224, type: !7)
!16 = !DILocalVariable(name: "fn_ret", scope: !11, file: !1, line: 236, type: !7)
!17 = !DILocalVariable(name: "ret_elem_t", scope: !11, file: !1, line: 240, type: !7)
!18 = !DILocalVariable(name: "fn_ty", scope: !11, file: !1, line: 250, type: !7)
!19 = !DILocalVariable(name: "use_typed", scope: !11, file: !1, line: 251, type: !7)
!20 = !DILocalVariable(name: "typed_fn_ty", scope: !11, file: !1, line: 253, type: !7)
!21 = !DILocalVariable(name: "existing", scope: !11, file: !1, line: 265, type: !7)
!22 = !DILocalVariable(name: "fn_val", scope: !11, file: !1, line: 266, type: !7)
!23 = !DILocalVariable(name: "prev_di_scope", scope: !11, file: !1, line: 288, type: !7)
!24 = !DILocalVariable(name: "di_sp", scope: !11, file: !1, line: 290, type: !7)
!25 = !DILocalVariable(name: "prev_fn", scope: !11, file: !1, line: 296, type: !7)
!26 = !DILocalVariable(name: "entry", scope: !11, file: !1, line: 315, type: !7)
!27 = !DILocalVariable(name: "saved_stackless", scope: !11, file: !1, line: 330, type: !7)
!28 = !DILocalVariable(name: "anns2", scope: !11, file: !1, line: 332, type: !7)
!29 = !DILocalVariable(name: "ann_count2", scope: !11, file: !1, line: 333, type: !7)
!30 = !DILocalVariable(name: "aidx", scope: !11, file: !1, line: 334, type: !7)
!31 = !DILocalVariable(name: "param_val", scope: !11, file: !1, line: 347, type: !7)
!32 = !DILocalVariable(name: "param_name", scope: !11, file: !1, line: 348, type: !7)
!33 = !DILocalVariable(name: "pte", scope: !11, file: !1, line: 349, type: !7)
!34 = !DILocalVariable(name: "param_type_name", scope: !11, file: !1, line: 350, type: !7)
!35 = !DILocalVariable(name: "param_abi_name", scope: !11, file: !1, line: 351, type: !7)
!36 = !DILocalVariable(name: "param_elem_t", scope: !11, file: !1, line: 352, type: !7)
!37 = !DILocalVariable(name: "as_internal", scope: !11, file: !1, line: 356, type: !7)
!38 = !DILocalVariable(name: "alloca_ty", scope: !11, file: !1, line: 364, type: !7)
!39 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 368, type: !7)
!40 = !DILocalVariable(name: "as_internal", scope: !11, file: !1, line: 370, type: !7)
!41 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 374, type: !7)
!42 = !DILocalVariable(name: "body", scope: !11, file: !1, line: 388, type: !7)
!43 = !DILocalVariable(name: "body_result", scope: !11, file: !1, line: 389, type: !7)
!44 = !DILocalVariable(name: "ret_val", scope: !11, file: !1, line: 399, type: !7)
!45 = !DILocalVariable(name: "typed_ret", scope: !11, file: !1, line: 403, type: !7)
!46 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !11, file: !1, line: 406, type: !7)
!47 = !DILocalVariable(name: "fn_llvm_ty", scope: !11, file: !1, line: 408, type: !7)
!48 = !DILocalVariable(name: "fn_ret_llvm", scope: !11, file: !1, line: 409, type: !7)
!49 = !DILocation(line: 211, column: 5, scope: !50)
!50 = distinct !DISubprogram(name: "is_screaming_case", linkageName: "is_screaming_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "n", scope: !50, file: !1, line: 197, type: !7)
!53 = !DILocalVariable(name: "first", scope: !50, file: !1, line: 199, type: !7)
!54 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 202, type: !7)
!55 = !DILocalVariable(name: "c", scope: !50, file: !1, line: 204, type: !7)
!56 = !DILocation(line: 220, column: 5, scope: !11)
!57 = !DILocation(line: 220, scope: !11)
!58 = !DILocation(line: 221, column: 5, scope: !11)
!59 = !DILocation(line: 221, scope: !11)
!60 = !DILocation(line: 224, column: 5, scope: !11)
!61 = !DILocation(line: 224, scope: !11)
!62 = !DILocation(line: 226, column: 17, scope: !11)
!63 = !DILocation(line: 232, column: 17, scope: !11)
!64 = !DILocation(line: 236, column: 5, scope: !11)
!65 = !DILocation(line: 236, scope: !11)
!66 = !DILocation(line: 240, column: 9, scope: !11)
!67 = !DILocation(line: 240, scope: !11)
!68 = !DILocation(line: 250, column: 5, scope: !11)
!69 = !DILocation(line: 250, scope: !11)
!70 = !DILocation(line: 251, column: 5, scope: !11)
!71 = !DILocation(line: 251, scope: !11)
!72 = !DILocation(line: 253, column: 9, scope: !11)
!73 = !DILocation(line: 253, scope: !11)
!74 = !DILocation(line: 258, column: 19, scope: !11)
!75 = !DILocation(line: 261, column: 15, scope: !11)
!76 = !DILocation(line: 265, column: 5, scope: !11)
!77 = !DILocation(line: 265, scope: !11)
!78 = !DILocation(line: 266, column: 5, scope: !11)
!79 = !DILocation(line: 266, scope: !11)
!80 = !DILocation(line: 255, column: 19, scope: !11)
!81 = !DILocation(line: 256, column: 23, scope: !11)
!82 = !DILocation(line: 268, column: 16, scope: !11)
!83 = !DILocation(line: 282, column: 25, scope: !11)
!84 = !DILocation(line: 288, column: 5, scope: !11)
!85 = !DILocation(line: 288, scope: !11)
!86 = !DILocation(line: 290, column: 9, scope: !11)
!87 = !DILocation(line: 290, scope: !11)
!88 = !DILocation(line: 292, column: 22, scope: !11)
!89 = !DILocation(line: 296, column: 5, scope: !11)
!90 = !DILocation(line: 296, scope: !11)
!91 = !DILocation(line: 297, column: 20, scope: !11)
!92 = !DILocation(line: 315, column: 5, scope: !11)
!93 = !DILocation(line: 315, scope: !11)
!94 = !DILocation(line: 330, column: 5, scope: !11)
!95 = !DILocation(line: 330, scope: !11)
!96 = !DILocation(line: 332, column: 5, scope: !11)
!97 = !DILocation(line: 332, scope: !11)
!98 = !DILocation(line: 333, column: 5, scope: !11)
!99 = !DILocation(line: 333, scope: !11)
!100 = !DILocation(line: 334, column: 5, scope: !11)
!101 = !DILocation(line: 334, scope: !11)
!102 = !DILocation(line: 335, column: 5, scope: !11)
!103 = !DILocation(line: 346, column: 5, scope: !11)
!104 = !DILocation(line: 339, column: 14, scope: !11)
!105 = !DILocation(line: 347, column: 9, scope: !11)
!106 = !DILocation(line: 347, scope: !11)
!107 = !DILocation(line: 348, column: 9, scope: !11)
!108 = !DILocation(line: 348, scope: !11)
!109 = !DILocation(line: 349, column: 9, scope: !11)
!110 = !DILocation(line: 349, scope: !11)
!111 = !DILocation(line: 350, column: 9, scope: !11)
!112 = !DILocation(line: 350, scope: !11)
!113 = !DILocation(line: 351, column: 9, scope: !11)
!114 = !DILocation(line: 351, scope: !11)
!115 = !DILocation(line: 352, column: 9, scope: !11)
!116 = !DILocation(line: 352, scope: !11)
!117 = !DILocation(line: 374, column: 13, scope: !11)
!118 = !DILocation(line: 388, column: 5, scope: !11)
!119 = !DILocation(line: 388, scope: !11)
!120 = !DILocation(line: 389, column: 5, scope: !11)
!121 = !DILocation(line: 389, scope: !11)
!122 = !DILocation(line: 356, column: 17, scope: !11)
!123 = !DILocation(line: 356, scope: !11)
!124 = !DILocation(line: 364, column: 13, scope: !11)
!125 = !DILocation(line: 364, scope: !11)
!126 = !DILocation(line: 374, scope: !11)
!127 = !DILocation(line: 366, column: 27, scope: !11)
!128 = !DILocation(line: 368, column: 13, scope: !11)
!129 = !DILocation(line: 368, scope: !11)
!130 = !DILocation(line: 370, column: 13, scope: !11)
!131 = !DILocation(line: 370, scope: !11)
!132 = !DILocation(line: 413, column: 31, scope: !11)
!133 = !DILocation(line: 425, column: 18, scope: !11)
!134 = !DILocation(line: 426, column: 20, scope: !11)
!135 = !DILocation(line: 399, column: 13, scope: !11)
!136 = !DILocation(line: 399, scope: !11)
!137 = !DILocation(line: 400, column: 39, scope: !11)
!138 = !DILocation(line: 403, column: 17, scope: !11)
!139 = !DILocation(line: 403, scope: !11)
!140 = !DILocation(line: 406, column: 17, scope: !11)
!141 = !DILocation(line: 406, scope: !11)
!142 = !DILocation(line: 408, column: 21, scope: !11)
!143 = !DILocation(line: 408, scope: !11)
!144 = !DILocation(line: 409, column: 21, scope: !11)
!145 = !DILocation(line: 409, scope: !11)
!146 = !DILocation(line: 410, column: 39, scope: !11)
!147 = distinct !DISubprogram(name: "codegen_impl_decl", linkageName: "codegen_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "methods", scope: !147, file: !1, line: 631, type: !7)
!150 = !DILocalVariable(name: "method", scope: !147, file: !1, line: 633, type: !7)
!151 = !DILocation(line: 621, column: 5, scope: !152)
!152 = distinct !DISubprogram(name: "digit_str", linkageName: "digit_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 630, column: 27, scope: !147)
!154 = !DILocation(line: 631, column: 5, scope: !147)
!155 = !DILocation(line: 631, scope: !147)
!156 = !DILocation(line: 632, column: 5, scope: !147)
!157 = !DILocation(line: 633, column: 9, scope: !147)
!158 = !DILocation(line: 633, scope: !147)
!159 = !DILocation(line: 636, column: 27, scope: !147)
!160 = distinct !DISubprogram(name: "codegen_trait_decl", linkageName: "codegen_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 653, column: 9, scope: !162)
!162 = distinct !DISubprogram(name: "pre_register_trait", linkageName: "pre_register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169}
!164 = !DILocalVariable(name: "methods", scope: !162, file: !1, line: 646, type: !7)
!165 = !DILocalVariable(name: "n", scope: !162, file: !1, line: 647, type: !7)
!166 = !DILocalVariable(name: "m", scope: !162, file: !1, line: 649, type: !7)
!167 = !DILocalVariable(name: "m_params", scope: !162, file: !1, line: 651, type: !7)
!168 = !DILocalVariable(name: "m_name", scope: !162, file: !1, line: 652, type: !7)
!169 = !DILocalVariable(name: "param_count", scope: !162, file: !1, line: 653, type: !7)
!170 = distinct !DISubprogram(name: "codegen_use_decl", linkageName: "codegen_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176, !177, !178, !179, !180}
!172 = !DILocalVariable(name: "path", scope: !170, file: !1, line: 154, type: !7)
!173 = !DILocalVariable(name: "path_len", scope: !170, file: !1, line: 155, type: !7)
!174 = !DILocalVariable(name: "first", scope: !170, file: !1, line: 157, type: !7)
!175 = !DILocalVariable(name: "module_name", scope: !170, file: !1, line: 161, type: !7)
!176 = !DILocalVariable(name: "names", scope: !170, file: !1, line: 175, type: !7)
!177 = !DILocalVariable(name: "name_count", scope: !170, file: !1, line: 176, type: !7)
!178 = !DILocalVariable(name: "i", scope: !170, file: !1, line: 177, type: !7)
!179 = !DILocalVariable(name: "name", scope: !170, file: !1, line: 179, type: !7)
!180 = !DILocalVariable(name: "global", scope: !170, file: !1, line: 182, type: !7)
!181 = !DILocation(line: 154, column: 5, scope: !170)
!182 = !DILocation(line: 154, scope: !170)
!183 = !DILocation(line: 155, column: 5, scope: !170)
!184 = !DILocation(line: 155, scope: !170)
!185 = !DILocation(line: 156, column: 23, scope: !170)
!186 = !DILocation(line: 157, column: 5, scope: !170)
!187 = !DILocation(line: 157, scope: !170)
!188 = !DILocation(line: 161, column: 9, scope: !170)
!189 = !DILocation(line: 161, scope: !170)
!190 = !DILocation(line: 169, column: 9, scope: !170)
!191 = !DILocation(line: 175, column: 5, scope: !170)
!192 = !DILocation(line: 175, scope: !170)
!193 = !DILocation(line: 176, column: 5, scope: !170)
!194 = !DILocation(line: 176, scope: !170)
!195 = !DILocation(line: 177, column: 5, scope: !170)
!196 = !DILocation(line: 177, scope: !170)
!197 = !DILocation(line: 178, column: 5, scope: !170)
!198 = !DILocation(line: 179, column: 9, scope: !170)
!199 = !DILocation(line: 179, scope: !170)
!200 = !DILocation(line: 190, column: 11, scope: !170)
!201 = !DILocation(line: 182, column: 13, scope: !170)
!202 = !DILocation(line: 182, scope: !170)
!203 = !DILocation(line: 184, column: 24, scope: !170)
!204 = distinct !DISubprogram(name: "codegen_module_const", linkageName: "codegen_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207}
!206 = !DILocalVariable(name: "global", scope: !204, file: !1, line: 704, type: !7)
!207 = !DILocalVariable(name: "init", scope: !204, file: !1, line: 707, type: !7)
!208 = !DILocation(line: 687, column: 5, scope: !209)
!209 = distinct !DISubprogram(name: "block_has_terminator", linkageName: "block_has_terminator", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212}
!211 = !DILocalVariable(name: "bb", scope: !209, file: !1, line: 684, type: !7)
!212 = !DILocalVariable(name: "term", scope: !209, file: !1, line: 686, type: !7)
!213 = !DILocation(line: 704, column: 5, scope: !204)
!214 = !DILocation(line: 704, scope: !204)
!215 = !DILocation(line: 707, column: 5, scope: !204)
!216 = !DILocation(line: 707, scope: !204)
!217 = distinct !DISubprogram(name: "codegen_module_var", linkageName: "codegen_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220}
!219 = !DILocalVariable(name: "global", scope: !217, file: !1, line: 713, type: !7)
!220 = !DILocalVariable(name: "init", scope: !217, file: !1, line: 715, type: !7)
!221 = !DILocation(line: 713, column: 5, scope: !217)
!222 = !DILocation(line: 713, scope: !217)
!223 = !DILocation(line: 715, column: 5, scope: !217)
!224 = !DILocation(line: 715, scope: !217)
!225 = !DILocation(line: 197, column: 5, scope: !50)
!226 = !DILocation(line: 197, scope: !50)
!227 = !DILocation(line: 198, column: 17, scope: !50)
!228 = !DILocation(line: 199, column: 5, scope: !50)
!229 = !DILocation(line: 199, scope: !50)
!230 = !DILocation(line: 201, column: 35, scope: !50)
!231 = !DILocation(line: 202, column: 5, scope: !50)
!232 = !DILocation(line: 202, scope: !50)
!233 = !DILocation(line: 203, column: 5, scope: !50)
!234 = !DILocation(line: 204, column: 9, scope: !50)
!235 = !DILocation(line: 204, scope: !50)
!236 = !DILocation(line: 206, column: 36, scope: !50)
!237 = !DILocation(line: 209, column: 16, scope: !50)
!238 = !DILocation(line: 207, column: 41, scope: !50)
!239 = !DILocation(line: 208, column: 29, scope: !50)
!240 = distinct !DISubprogram(name: "ret_ty_name", linkageName: "ret_ty_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!241 = !DILocation(line: 446, column: 26, scope: !240)
!242 = !DILocation(line: 448, column: 5, scope: !240)
!243 = !DILocation(line: 443, column: 24, scope: !240)
!244 = !DILocation(line: 434, column: 40, scope: !240)
!245 = !DILocation(line: 437, column: 21, scope: !240)
!246 = !DILocation(line: 441, column: 21, scope: !240)
!247 = distinct !DISubprogram(name: "build_and_register_typed_fn_type", linkageName: "build_and_register_typed_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255}
!249 = !DILocalVariable(name: "ret_name", scope: !247, file: !1, line: 516, type: !7)
!250 = !DILocalVariable(name: "typed_ret", scope: !247, file: !1, line: 519, type: !7)
!251 = !DILocalVariable(name: "params", scope: !247, file: !1, line: 524, type: !7)
!252 = !DILocalVariable(name: "pc", scope: !247, file: !1, line: 525, type: !7)
!253 = !DILocalVariable(name: "typed_params", scope: !247, file: !1, line: 526, type: !7)
!254 = !DILocalVariable(name: "pte", scope: !247, file: !1, line: 528, type: !7)
!255 = !DILocalVariable(name: "typed_fn_ty", scope: !247, file: !1, line: 532, type: !7)
!256 = !DILocation(line: 507, column: 5, scope: !257)
!257 = distinct !DISubprogram(name: "make_fn_type_all_i64", linkageName: "make_fn_type_all_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!258 = !DILocation(line: 516, column: 5, scope: !247)
!259 = !DILocation(line: 516, scope: !247)
!260 = !DILocation(line: 519, column: 5, scope: !247)
!261 = !DILocation(line: 519, scope: !247)
!262 = !DILocation(line: 521, column: 19, scope: !247)
!263 = !DILocation(line: 524, column: 5, scope: !247)
!264 = !DILocation(line: 524, scope: !247)
!265 = !DILocation(line: 525, column: 5, scope: !247)
!266 = !DILocation(line: 525, scope: !247)
!267 = !DILocation(line: 526, column: 5, scope: !247)
!268 = !DILocation(line: 526, scope: !247)
!269 = !DILocation(line: 527, column: 5, scope: !247)
!270 = !DILocation(line: 528, column: 9, scope: !247)
!271 = !DILocation(line: 528, scope: !247)
!272 = !DILocation(line: 532, column: 5, scope: !247)
!273 = !DILocation(line: 532, scope: !247)
!274 = !DILocation(line: 534, column: 21, scope: !247)
!275 = !DILocation(line: 496, column: 5, scope: !276)
!276 = distinct !DISubprogram(name: "resolve_param_type_for_abi", linkageName: "resolve_param_type_for_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!277 = distinct !DISubprogram(name: "apply_fn_annotations", linkageName: "apply_fn_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !278)
!278 = !{!279, !280, !281, !282}
!279 = !DILocalVariable(name: "anns", scope: !277, file: !1, line: 729, type: !7)
!280 = !DILocalVariable(name: "ann_count", scope: !277, file: !1, line: 730, type: !7)
!281 = !DILocalVariable(name: "ann", scope: !277, file: !1, line: 733, type: !7)
!282 = !DILocalVariable(name: "section", scope: !277, file: !1, line: 748, type: !7)
!283 = !DILocation(line: 729, column: 5, scope: !277)
!284 = !DILocation(line: 729, scope: !277)
!285 = !DILocation(line: 730, column: 5, scope: !277)
!286 = !DILocation(line: 730, scope: !277)
!287 = !DILocation(line: 731, column: 25, scope: !277)
!288 = !DILocation(line: 732, column: 5, scope: !277)
!289 = !DILocation(line: 733, column: 9, scope: !277)
!290 = !DILocation(line: 733, scope: !277)
!291 = !DILocation(line: 748, column: 13, scope: !277)
!292 = !DILocation(line: 748, scope: !277)
!293 = distinct !DISubprogram(name: "__decl_str_eq", linkageName: "__decl_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 758, column: 33, scope: !293)
!295 = !DILocation(line: 759, column: 5, scope: !293)
!296 = !DILocation(line: 760, column: 45, scope: !293)
!297 = !DILocation(line: 762, column: 5, scope: !293)
!298 = distinct !DISubprogram(name: "resolve_param_type_name", linkageName: "resolve_param_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300}
!300 = !DILocalVariable(name: "inner", scope: !298, file: !1, line: 458, type: !7)
!301 = !DILocation(line: 462, column: 16, scope: !298)
!302 = !DILocation(line: 464, column: 5, scope: !298)
!303 = !DILocation(line: 455, column: 32, scope: !298)
!304 = !DILocation(line: 458, column: 13, scope: !298)
!305 = !DILocation(line: 458, scope: !298)
!306 = !DILocation(line: 459, column: 13, scope: !298)
!307 = !DILocation(line: 461, column: 34, scope: !298)
!308 = !DILocation(line: 483, column: 5, scope: !309)
!309 = distinct !DISubprogram(name: "resolve_type_expr_to_llvm", linkageName: "resolve_type_expr_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!310 = !DILocation(line: 494, column: 16, scope: !276)
!311 = !DILocation(line: 491, column: 30, scope: !276)
!312 = !DILocation(line: 492, column: 32, scope: !276)
!313 = !DILocation(line: 493, column: 34, scope: !276)
!314 = distinct !DISubprogram(name: "codegen_block", linkageName: "codegen_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !315)
!315 = !{!316, !317, !318, !319}
!316 = !DILocalVariable(name: "last_val", scope: !314, file: !1, line: 672, type: !7)
!317 = !DILocalVariable(name: "stmts", scope: !314, file: !1, line: 673, type: !7)
!318 = !DILocalVariable(name: "stmt_count", scope: !314, file: !1, line: 674, type: !7)
!319 = !DILocalVariable(name: "stmt", scope: !314, file: !1, line: 676, type: !7)
!320 = !DILocation(line: 672, column: 5, scope: !314)
!321 = !DILocation(line: 672, scope: !314)
!322 = !DILocation(line: 673, column: 5, scope: !314)
!323 = !DILocation(line: 673, scope: !314)
!324 = !DILocation(line: 674, column: 5, scope: !314)
!325 = !DILocation(line: 674, scope: !314)
!326 = !DILocation(line: 675, column: 5, scope: !314)
!327 = !DILocation(line: 676, column: 9, scope: !314)
!328 = !DILocation(line: 676, scope: !314)
!329 = !DILocation(line: 677, column: 18, scope: !314)
!330 = !DILocation(line: 679, column: 5, scope: !314)
!331 = !DILocation(line: 684, column: 5, scope: !209)
!332 = !DILocation(line: 684, scope: !209)
!333 = !DILocation(line: 685, column: 18, scope: !209)
!334 = !DILocation(line: 686, column: 5, scope: !209)
!335 = !DILocation(line: 686, scope: !209)
!336 = !DILocation(line: 481, column: 16, scope: !309)
!337 = !DILocation(line: 473, column: 30, scope: !309)
!338 = !DILocation(line: 474, column: 34, scope: !309)
!339 = !DILocation(line: 479, column: 13, scope: !309)
!340 = !DILocation(line: 477, column: 17, scope: !309)
!341 = distinct !DISubprogram(name: "pre_register_fn_types", linkageName: "pre_register_fn_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !342)
!342 = !{!343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353}
!343 = !DILocalVariable(name: "n", scope: !341, file: !1, line: 546, type: !7)
!344 = !DILocalVariable(name: "decl", scope: !341, file: !1, line: 548, type: !7)
!345 = !DILocalVariable(name: "fn_name", scope: !341, file: !1, line: 551, type: !7)
!346 = !DILocalVariable(name: "methods", scope: !341, file: !1, line: 559, type: !7)
!347 = !DILocalVariable(name: "m", scope: !341, file: !1, line: 561, type: !7)
!348 = !DILocalVariable(name: "m_name", scope: !341, file: !1, line: 563, type: !7)
!349 = !DILocalVariable(name: "method_name", scope: !341, file: !1, line: 564, type: !7)
!350 = !DILocalVariable(name: "smethods", scope: !341, file: !1, line: 571, type: !7)
!351 = !DILocalVariable(name: "sm", scope: !341, file: !1, line: 573, type: !7)
!352 = !DILocalVariable(name: "sm_name", scope: !341, file: !1, line: 574, type: !7)
!353 = !DILocalVariable(name: "smethod_name", scope: !341, file: !1, line: 575, type: !7)
!354 = !DILocation(line: 545, column: 30, scope: !341)
!355 = !DILocation(line: 546, column: 5, scope: !341)
!356 = !DILocation(line: 546, scope: !341)
!357 = !DILocation(line: 547, column: 5, scope: !341)
!358 = !DILocation(line: 548, column: 9, scope: !341)
!359 = !DILocation(line: 548, scope: !341)
!360 = !DILocation(line: 575, column: 21, scope: !341)
!361 = !DILocation(line: 551, column: 17, scope: !341)
!362 = !DILocation(line: 551, scope: !341)
!363 = !DILocation(line: 553, column: 29, scope: !341)
!364 = !DILocation(line: 559, column: 17, scope: !341)
!365 = !DILocation(line: 559, scope: !341)
!366 = !DILocation(line: 560, column: 17, scope: !341)
!367 = !DILocation(line: 564, column: 21, scope: !341)
!368 = !DILocation(line: 561, column: 21, scope: !341)
!369 = !DILocation(line: 561, scope: !341)
!370 = !DILocation(line: 563, column: 21, scope: !341)
!371 = !DILocation(line: 563, scope: !341)
!372 = !DILocation(line: 564, scope: !341)
!373 = !DILocation(line: 571, column: 17, scope: !341)
!374 = !DILocation(line: 571, scope: !341)
!375 = !DILocation(line: 572, column: 17, scope: !341)
!376 = !DILocation(line: 573, column: 21, scope: !341)
!377 = !DILocation(line: 573, scope: !341)
!378 = !DILocation(line: 574, column: 21, scope: !341)
!379 = !DILocation(line: 574, scope: !341)
!380 = !DILocation(line: 575, scope: !341)
!381 = distinct !DISubprogram(name: "register_fn_param_types", linkageName: "register_fn_param_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !382)
!382 = !{!383, !384, !385, !386, !387, !388, !389}
!383 = !DILocalVariable(name: "fn_ret", scope: !381, file: !1, line: 588, type: !7)
!384 = !DILocalVariable(name: "ret_elem_t", scope: !381, file: !1, line: 592, type: !7)
!385 = !DILocalVariable(name: "params", scope: !381, file: !1, line: 597, type: !7)
!386 = !DILocalVariable(name: "pc", scope: !381, file: !1, line: 598, type: !7)
!387 = !DILocalVariable(name: "pte", scope: !381, file: !1, line: 600, type: !7)
!388 = !DILocalVariable(name: "pname", scope: !381, file: !1, line: 601, type: !7)
!389 = !DILocalVariable(name: "key", scope: !381, file: !1, line: 603, type: !7)
!390 = !DILocation(line: 588, column: 5, scope: !381)
!391 = !DILocation(line: 588, scope: !381)
!392 = !DILocation(line: 592, column: 9, scope: !381)
!393 = !DILocation(line: 592, scope: !381)
!394 = !DILocation(line: 597, column: 5, scope: !381)
!395 = !DILocation(line: 597, scope: !381)
!396 = !DILocation(line: 598, column: 5, scope: !381)
!397 = !DILocation(line: 598, scope: !381)
!398 = !DILocation(line: 599, column: 5, scope: !381)
!399 = !DILocation(line: 600, column: 9, scope: !381)
!400 = !DILocation(line: 600, scope: !381)
!401 = !DILocation(line: 601, column: 9, scope: !381)
!402 = !DILocation(line: 601, scope: !381)
!403 = !DILocation(line: 603, column: 13, scope: !381)
!404 = !DILocation(line: 603, scope: !381)
!405 = !DILocation(line: 611, column: 17, scope: !152)
!406 = !DILocation(line: 612, column: 17, scope: !152)
!407 = !DILocation(line: 613, column: 17, scope: !152)
!408 = !DILocation(line: 614, column: 17, scope: !152)
!409 = !DILocation(line: 615, column: 17, scope: !152)
!410 = !DILocation(line: 616, column: 17, scope: !152)
!411 = !DILocation(line: 617, column: 17, scope: !152)
!412 = !DILocation(line: 618, column: 17, scope: !152)
!413 = !DILocation(line: 619, column: 17, scope: !152)
!414 = !DILocation(line: 620, column: 17, scope: !152)
!415 = !DILocation(line: 646, column: 5, scope: !162)
!416 = !DILocation(line: 646, scope: !162)
!417 = !DILocation(line: 647, column: 5, scope: !162)
!418 = !DILocation(line: 647, scope: !162)
!419 = !DILocation(line: 648, column: 5, scope: !162)
!420 = !DILocation(line: 649, column: 9, scope: !162)
!421 = !DILocation(line: 649, scope: !162)
!422 = !DILocation(line: 651, column: 9, scope: !162)
!423 = !DILocation(line: 651, scope: !162)
!424 = !DILocation(line: 652, column: 9, scope: !162)
!425 = !DILocation(line: 652, scope: !162)
!426 = !DILocation(line: 653, scope: !162)
!427 = distinct !DISubprogram(name: "__decl_str_starts_with", linkageName: "__decl_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !428)
!428 = !{!429, !430}
!429 = !DILocalVariable(name: "slen", scope: !427, file: !1, line: 767, type: !7)
!430 = !DILocalVariable(name: "plen", scope: !427, file: !1, line: 768, type: !7)
!431 = !DILocation(line: 767, column: 5, scope: !427)
!432 = !DILocation(line: 767, scope: !427)
!433 = !DILocation(line: 768, column: 5, scope: !427)
!434 = !DILocation(line: 768, scope: !427)
!435 = !DILocation(line: 769, column: 22, scope: !427)
!436 = !DILocation(line: 770, column: 5, scope: !427)
!437 = !DILocation(line: 771, column: 50, scope: !427)
!438 = !DILocation(line: 773, column: 5, scope: !427)
!439 = distinct !DISubprogram(name: "__decl_str_after_colon", linkageName: "__decl_str_after_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !440)
!440 = !{!441}
!441 = !DILocalVariable(name: "slen", scope: !439, file: !1, line: 778, type: !7)
!442 = !DILocation(line: 778, column: 5, scope: !439)
!443 = !DILocation(line: 778, scope: !439)
!444 = !DILocation(line: 779, column: 5, scope: !439)
!445 = !DILocation(line: 781, column: 13, scope: !439)
!446 = !DILocation(line: 784, column: 5, scope: !439)

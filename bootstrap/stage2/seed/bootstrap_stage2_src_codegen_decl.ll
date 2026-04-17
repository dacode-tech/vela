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
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.35 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.54 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.56 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.57 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @Decl.Fn()

declare i64 @CodegenCtx.__field_get_test_mode(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

define void @codegen_fn_decl(ptr %0, ptr %1) !dbg !11 {
entry:
  %ctx = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %ctx, align 8, !dbg !47
  %d = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %d, align 8, !dbg !47
  %d1 = load i64, ptr %d, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !54
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !54
  %params = alloca i64, align 8, !dbg !54
  store i64 %fget, ptr %params, align 8, !dbg !54
    #dbg_declare(ptr %params, !13, !DIExpression(), !55)
  %call = call i64 @List.len(i64 %fget), !dbg !56
  %param_count = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %param_count, align 8, !dbg !56
    #dbg_declare(ptr %param_count, !14, !DIExpression(), !57)
  %fn_name = alloca i64, align 8, !dbg !58
  %d2 = load i64, ptr %d, align 8, !dbg !58
  %xm.ptr3 = inttoptr i64 %d2 to ptr, !dbg !58
  %fget4 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr3), !dbg !58
  store i64 %fget4, ptr %fn_name, align 8, !dbg !58
    #dbg_declare(ptr %fn_name, !15, !DIExpression(), !59)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !58
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !58
  %fget7 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr6), !dbg !58
  %streq = call i64 @str_eq(i64 %fget7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !58
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !58
  %strne = zext i1 %strne.cmp to i64, !dbg !58
  %cond = trunc i64 %strne to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !60
  %fget10 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr9), !dbg !60
  %d11 = load i64, ptr %d, align 8, !dbg !60
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !60
  %fget13 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr12), !dbg !60
  %a.ptr = inttoptr i64 %fget10 to ptr, !dbg !60
  %a.ptr14 = inttoptr i64 %fget13 to ptr, !dbg !60
  %call15 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr14), !dbg !60
  %r.nat = ptrtoint ptr %call15 to i64, !dbg !60
  store i64 %r.nat, ptr %fn_name, align 8, !dbg !60
  br label %merge, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !60
  %fn_name16 = load i64, ptr %fn_name, align 8, !dbg !60
  %streq17 = call i64 @str_eq(i64 %fn_name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !60
  %and.l = trunc i64 %streq17 to i1, !dbg !60
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !60

and.rhs:                                          ; preds = %merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !60
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !60
  %call20 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr19), !dbg !60
  %p.nat = zext i1 %call20 to i64, !dbg !60
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !60
  %not = zext i1 %not.cmp to i64, !dbg !60
  %and.r = trunc i64 %not to i1, !dbg !60
  br label %and.merge, !dbg !60

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %not, %and.rhs ], !dbg !60
  %cond21 = trunc i64 %and to i1, !dbg !60
  br i1 %cond21, label %then22, label %else23, !dbg !60

then22:                                           ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !61
  br label %merge24, !dbg !61

else23:                                           ; preds = %and.merge
  br label %merge24, !dbg !61

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), %then22 ], [ 0, %else23 ], !dbg !61
  %d26 = load i64, ptr %d, align 8, !dbg !62
  %a.ptr27 = inttoptr i64 %d26 to ptr, !dbg !62
  %call28 = call ptr @ret_ty_name(ptr %a.ptr27), !dbg !62
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !62
  %fn_ret = alloca i64, align 8, !dbg !62
  store i64 %r.nat29, ptr %fn_ret, align 8, !dbg !62
    #dbg_declare(ptr %fn_ret, !16, !DIExpression(), !63)
  %streq30 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !62
  %strne.cmp31 = icmp eq i64 %streq30, 0, !dbg !62
  %strne32 = zext i1 %strne.cmp31 to i64, !dbg !62
  %cond33 = trunc i64 %strne32 to i1, !dbg !62
  br i1 %cond33, label %then34, label %else35, !dbg !62

then34:                                           ; preds = %merge24
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !62
  %fn_name38 = load i64, ptr %fn_name, align 8, !dbg !62
  %call39 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx37, i64 %fn_name38, i64 %r.nat29), !dbg !62
  br label %merge36, !dbg !62

else35:                                           ; preds = %merge24
  br label %merge36, !dbg !62

merge36:                                          ; preds = %else35, %then34
  %ifval40 = phi i64 [ %call39, %then34 ], [ 0, %else35 ], !dbg !62
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !62
  %fn_name42 = load i64, ptr %fn_name, align 8, !dbg !62
  %d43 = load i64, ptr %d, align 8, !dbg !62
  %a.ptr44 = inttoptr i64 %ctx41 to ptr, !dbg !62
  %a.ptr45 = inttoptr i64 %fn_name42 to ptr, !dbg !62
  %a.ptr46 = inttoptr i64 %d43 to ptr, !dbg !62
  call void @build_and_register_typed_fn_type(ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46), !dbg !62
  %fn_ty = alloca i64, align 8, !dbg !64
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !64
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !64
  %call49 = call i64 @codegen_target_ty_size(ptr %a.ptr48), !dbg !64
  %call50 = call i64 @LLVMFunctionType(i64 %call49, i64 0, i64 0, i64 0), !dbg !64
  store i64 %call50, ptr %fn_ty, align 8, !dbg !64
    #dbg_declare(ptr %fn_ty, !17, !DIExpression(), !65)
  %use_typed = alloca i64, align 8, !dbg !66
  store i64 0, ptr %use_typed, align 8, !dbg !66
    #dbg_declare(ptr %use_typed, !18, !DIExpression(), !67)
  %call51 = call i64 @abi_is_typed(), !dbg !66
  %ne = icmp ne i64 %call51, 0, !dbg !66
  %ne.i64 = zext i1 %ne to i64, !dbg !66
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !66
  br i1 %cond52, label %then53, label %else54, !dbg !66

then53:                                           ; preds = %merge36
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !68
  %fn_name57 = load i64, ptr %fn_name, align 8, !dbg !68
  %call58 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx56, i64 %fn_name57), !dbg !68
  %typed_fn_ty = alloca i64, align 8, !dbg !68
  store i64 %call58, ptr %typed_fn_ty, align 8, !dbg !68
    #dbg_declare(ptr %typed_fn_ty, !19, !DIExpression(), !69)
  %ne59 = icmp ne i64 %call58, 0, !dbg !68
  %ne.i6460 = zext i1 %ne59 to i64, !dbg !68
  %cond61 = trunc i64 %ne.i6460 to i1, !dbg !68
  br i1 %cond61, label %then62, label %else63, !dbg !68

else54:                                           ; preds = %merge36
  %gt77 = icmp sgt i64 %call, 0, !dbg !70
  %gt.i6478 = zext i1 %gt77 to i64, !dbg !70
  %cond79 = trunc i64 %gt.i6478 to i1, !dbg !70
  br i1 %cond79, label %then80, label %else81, !dbg !70

merge55:                                          ; preds = %merge82, %merge64
  %ifval90 = phi i64 [ %ifval76, %merge64 ], [ %ifval89, %merge82 ], !dbg !71
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !72
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !72
  %fget93 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr92), !dbg !72
  %fn_name94 = load i64, ptr %fn_name, align 8, !dbg !72
  %a.ptr95 = inttoptr i64 %fn_name94 to ptr, !dbg !72
  %call96 = call i64 @LLVMGetNamedFunction(i64 %fget93, ptr %a.ptr95), !dbg !72
  %existing = alloca i64, align 8, !dbg !72
  store i64 %call96, ptr %existing, align 8, !dbg !72
    #dbg_declare(ptr %existing, !20, !DIExpression(), !73)
  %fn_val = alloca i64, align 8, !dbg !74
  store i64 %call96, ptr %fn_val, align 8, !dbg !74
    #dbg_declare(ptr %fn_val, !21, !DIExpression(), !75)
  %eq = icmp eq i64 %call96, 0, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond97 = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond97, label %then98, label %else99, !dbg !74

then62:                                           ; preds = %then53
  store i64 %call58, ptr %fn_ty, align 8, !dbg !76
  store i64 1, ptr %use_typed, align 8, !dbg !77
  br label %merge64, !dbg !77

else63:                                           ; preds = %then53
  %gt = icmp sgt i64 %call, 0, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %cond65 = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %cond65, label %then66, label %else67, !dbg !77

merge64:                                          ; preds = %merge68, %then62
  %ifval76 = phi i64 [ 1, %then62 ], [ %ifval75, %merge68 ], !dbg !70
  br label %merge55, !dbg !70

then66:                                           ; preds = %else63
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !70
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !70
  %a.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !70
  %call72 = call i64 @codegen_target_ty_size(ptr %a.ptr71), !dbg !70
  %a.ptr73 = inttoptr i64 %ctx69 to ptr, !dbg !70
  %call74 = call i64 @make_fn_type_all_i64(ptr %a.ptr73, i64 %call72, i64 %call), !dbg !70
  store i64 %call74, ptr %fn_ty, align 8, !dbg !70
  br label %merge68, !dbg !70

else67:                                           ; preds = %else63
  br label %merge68, !dbg !70

merge68:                                          ; preds = %else67, %then66
  %ifval75 = phi i64 [ %call74, %then66 ], [ 0, %else67 ], !dbg !70
  br label %merge64, !dbg !70

then80:                                           ; preds = %else54
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !71
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !71
  %a.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !71
  %call86 = call i64 @codegen_target_ty_size(ptr %a.ptr85), !dbg !71
  %a.ptr87 = inttoptr i64 %ctx83 to ptr, !dbg !71
  %call88 = call i64 @make_fn_type_all_i64(ptr %a.ptr87, i64 %call86, i64 %call), !dbg !71
  store i64 %call88, ptr %fn_ty, align 8, !dbg !71
  br label %merge82, !dbg !71

else81:                                           ; preds = %else54
  br label %merge82, !dbg !71

merge82:                                          ; preds = %else81, %then80
  %ifval89 = phi i64 [ %call88, %then80 ], [ 0, %else81 ], !dbg !71
  br label %merge55, !dbg !71

then98:                                           ; preds = %merge55
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !78
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !78
  %fget103 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr102), !dbg !78
  %fn_name104 = load i64, ptr %fn_name, align 8, !dbg !78
  %fn_ty105 = load i64, ptr %fn_ty, align 8, !dbg !78
  %a.ptr106 = inttoptr i64 %fn_name104 to ptr, !dbg !78
  %call107 = call i64 @LLVMAddFunction(i64 %fget103, ptr %a.ptr106, i64 %fn_ty105), !dbg !78
  store i64 %call107, ptr %fn_val, align 8, !dbg !78
  br label %merge100, !dbg !78

else99:                                           ; preds = %merge55
  br label %merge100, !dbg !78

merge100:                                         ; preds = %else99, %then98
  %ifval108 = phi i64 [ %call107, %then98 ], [ 0, %else99 ], !dbg !78
  %d109 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr110 = inttoptr i64 %d109 to ptr, !dbg !78
  %fget111 = call i64 @FnDecl.__field_get_is_pub(ptr %xm.ptr110), !dbg !78
  %or.l = trunc i64 %fget111 to i1, !dbg !78
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !78

or.rhs:                                           ; preds = %merge100
  %d112 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr113 = inttoptr i64 %d112 to ptr, !dbg !78
  %fget114 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr113), !dbg !78
  %streq115 = call i64 @str_eq(i64 %fget114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !78
  br label %or.merge, !dbg !78

or.merge:                                         ; preds = %or.rhs, %merge100
  %or = phi i64 [ 1, %merge100 ], [ %streq115, %or.rhs ], !dbg !78
  %or.l116 = trunc i64 %or to i1, !dbg !78
  br i1 %or.l116, label %or.merge118, label %or.rhs117, !dbg !78

or.rhs117:                                        ; preds = %or.merge
  %d119 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr120 = inttoptr i64 %d119 to ptr, !dbg !78
  %fget121 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr120), !dbg !78
  %not.cmp122 = icmp eq i64 %fget121, 0, !dbg !78
  %not123 = zext i1 %not.cmp122 to i64, !dbg !78
  br label %or.merge118, !dbg !78

or.merge118:                                      ; preds = %or.rhs117, %or.merge
  %or124 = phi i64 [ 1, %or.merge ], [ %not123, %or.rhs117 ], !dbg !78
  %cond125 = trunc i64 %or124 to i1, !dbg !78
  br i1 %cond125, label %then126, label %else127, !dbg !78

then126:                                          ; preds = %or.merge118
  %fn_val129 = load i64, ptr %fn_val, align 8, !dbg !78
  call void @LLVMSetLinkage(i64 %fn_val129, i64 0), !dbg !78
  br label %merge128, !dbg !78

else127:                                          ; preds = %or.merge118
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !78
  %xm.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !78
  %fget132 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr131), !dbg !78
  %streq133 = call i64 @str_eq(i64 %fget132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !78
  %strne.cmp134 = icmp eq i64 %streq133, 0, !dbg !78
  %strne135 = zext i1 %strne.cmp134 to i64, !dbg !78
  %cond136 = trunc i64 %strne135 to i1, !dbg !78
  br i1 %cond136, label %then137, label %else138, !dbg !78

merge128:                                         ; preds = %merge139, %then126
  %ifval143 = phi i64 [ 0, %then126 ], [ %ifval142, %merge139 ], !dbg !78
  %d144 = load i64, ptr %d, align 8, !dbg !78
  %xm.ptr145 = inttoptr i64 %d144 to ptr, !dbg !78
  %fget146 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr145), !dbg !78
  %not.cmp147 = icmp eq i64 %fget146, 0, !dbg !78
  %not148 = zext i1 %not.cmp147 to i64, !dbg !78
  %cond149 = trunc i64 %not148 to i1, !dbg !78
  br i1 %cond149, label %then150, label %else151, !dbg !78

then137:                                          ; preds = %else127
  %fn_val140 = load i64, ptr %fn_val, align 8, !dbg !78
  call void @LLVMSetLinkage(i64 %fn_val140, i64 0), !dbg !78
  br label %merge139, !dbg !78

else138:                                          ; preds = %else127
  %fn_val141 = load i64, ptr %fn_val, align 8, !dbg !78
  call void @LLVMSetLinkage(i64 %fn_val141, i64 8), !dbg !78
  br label %merge139, !dbg !78

merge139:                                         ; preds = %else138, %then137
  %ifval142 = phi i64 [ 0, %then137 ], [ 0, %else138 ], !dbg !78
  br label %merge128, !dbg !78

then150:                                          ; preds = %merge128
  ret void, !dbg !79

else151:                                          ; preds = %merge128
  br label %merge152, !dbg !79

merge152:                                         ; preds = %else151
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !79
  %fn_val154 = load i64, ptr %fn_val, align 8, !dbg !79
  %d155 = load i64, ptr %d, align 8, !dbg !79
  %a.ptr156 = inttoptr i64 %ctx153 to ptr, !dbg !79
  %a.ptr157 = inttoptr i64 %d155 to ptr, !dbg !79
  call void @apply_fn_annotations(ptr %a.ptr156, i64 %fn_val154, ptr %a.ptr157), !dbg !79
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !80
  %fget160 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr159), !dbg !80
  %prev_di_scope = alloca i64, align 8, !dbg !80
  store i64 %fget160, ptr %prev_di_scope, align 8, !dbg !80
    #dbg_declare(ptr %prev_di_scope, !22, !DIExpression(), !81)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !80
  %fget163 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr162), !dbg !80
  %cond164 = trunc i64 %fget163 to i1, !dbg !80
  br i1 %cond164, label %then165, label %else166, !dbg !80

then165:                                          ; preds = %merge152
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !82
  %fget170 = call i64 @CodegenCtx.__field_get_di_builder(ptr %xm.ptr169), !dbg !82
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !82
  %fget173 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr172), !dbg !82
  %fn_name174 = load i64, ptr %fn_name, align 8, !dbg !82
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !82
  %fget177 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr176), !dbg !82
  %a.ptr178 = inttoptr i64 %fn_name174 to ptr, !dbg !82
  %call179 = call i64 @vela_di_create_function(i64 %fget170, i64 %fget173, ptr %a.ptr178, i64 %fget177, i64 0), !dbg !82
  %di_sp = alloca i64, align 8, !dbg !82
  store i64 %call179, ptr %di_sp, align 8, !dbg !82
    #dbg_declare(ptr %di_sp, !23, !DIExpression(), !83)
  %fn_val180 = load i64, ptr %fn_val, align 8, !dbg !82
  %call181 = call i64 @vela_di_set_subprogram(i64 %fn_val180, i64 %call179), !dbg !82
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !84
  %fset = call i64 @CodegenCtx.__field_set_di_scope(i64 %ctx182, i64 %call179), !dbg !84
  br label %merge167, !dbg !84

else166:                                          ; preds = %merge152
  br label %merge167, !dbg !84

merge167:                                         ; preds = %else166, %then165
  %ifval183 = phi i64 [ %call179, %then165 ], [ 0, %else166 ], !dbg !84
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !85
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !85
  %fget186 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr185), !dbg !85
  %prev_fn = alloca i64, align 8, !dbg !85
  store i64 %fget186, ptr %prev_fn, align 8, !dbg !85
    #dbg_declare(ptr %prev_fn, !24, !DIExpression(), !86)
  %fn_val187 = load i64, ptr %fn_val, align 8, !dbg !87
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !87
  %fset189 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx188, i64 %fn_val187), !dbg !87
  %call190 = call i64 @abi_is_typed(), !dbg !87
  %ne191 = icmp ne i64 %call190, 0, !dbg !87
  %ne.i64192 = zext i1 %ne191 to i64, !dbg !87
  %cond193 = trunc i64 %ne.i64192 to i1, !dbg !87
  br i1 %cond193, label %then194, label %else195, !dbg !87

then194:                                          ; preds = %merge167
  %use_typed197 = load i64, ptr %use_typed, align 8, !dbg !87
  %and.l198 = trunc i64 %use_typed197 to i1, !dbg !87
  br i1 %and.l198, label %and.rhs199, label %and.merge200, !dbg !87

else195:                                          ; preds = %merge167
  br label %merge196, !dbg !87

merge196:                                         ; preds = %else195, %merge217
  %ifval228 = phi i64 [ %ifval227, %merge217 ], [ 0, %else195 ], !dbg !87
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !88
  %fget231 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr230), !dbg !88
  %fn_val232 = load i64, ptr %fn_val, align 8, !dbg !88
  %call233 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget231, i64 %fn_val232, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %entry234 = alloca i64, align 8, !dbg !88
  store i64 %call233, ptr %entry234, align 8, !dbg !88
    #dbg_declare(ptr %entry234, !25, !DIExpression(), !89)
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !88
  %fget237 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr236), !dbg !88
  call void @LLVMPositionBuilderAtEnd(i64 %fget237, i64 %call233), !dbg !88
  %ctx238 = load i64, ptr %ctx, align 8, !dbg !88
  %call239 = call i64 @CodegenCtx.push_scope(i64 %ctx238), !dbg !88
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !88
  %call241 = call i64 @CodegenCtx.clear_defers(i64 %ctx240), !dbg !88
  %call242 = call i64 @stackless_pre_stack_get(), !dbg !90
  %saved_stackless = alloca i64, align 8, !dbg !90
  store i64 %call242, ptr %saved_stackless, align 8, !dbg !90
    #dbg_declare(ptr %saved_stackless, !26, !DIExpression(), !91)
  call void @stackless_pre_stack_set(i64 0), !dbg !90
  %d243 = load i64, ptr %d, align 8, !dbg !92
  %xm.ptr244 = inttoptr i64 %d243 to ptr, !dbg !92
  %fget245 = call i64 @FnDecl.__field_get_annotations(ptr %xm.ptr244), !dbg !92
  %anns2 = alloca i64, align 8, !dbg !92
  store i64 %fget245, ptr %anns2, align 8, !dbg !92
    #dbg_declare(ptr %anns2, !27, !DIExpression(), !93)
  %call246 = call i64 @List.len(i64 %fget245), !dbg !94
  %ann_count2 = alloca i64, align 8, !dbg !94
  store i64 %call246, ptr %ann_count2, align 8, !dbg !94
    #dbg_declare(ptr %ann_count2, !28, !DIExpression(), !95)
  %aidx = alloca i64, align 8, !dbg !96
  store i64 0, ptr %aidx, align 8, !dbg !96
    #dbg_declare(ptr %aidx, !29, !DIExpression(), !97)
  br label %while.cond, !dbg !98

and.rhs199:                                       ; preds = %then194
  %streq201 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !87
  %strne.cmp202 = icmp eq i64 %streq201, 0, !dbg !87
  %strne203 = zext i1 %strne.cmp202 to i64, !dbg !87
  %and.r204 = trunc i64 %strne203 to i1, !dbg !87
  br label %and.merge200, !dbg !87

and.merge200:                                     ; preds = %and.rhs199, %then194
  %and205 = phi i64 [ 0, %then194 ], [ %strne203, %and.rhs199 ], !dbg !87
  %and.l206 = trunc i64 %and205 to i1, !dbg !87
  br i1 %and.l206, label %and.rhs207, label %and.merge208, !dbg !87

and.rhs207:                                       ; preds = %and.merge200
  %streq209 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !87
  %strne.cmp210 = icmp eq i64 %streq209, 0, !dbg !87
  %strne211 = zext i1 %strne.cmp210 to i64, !dbg !87
  %and.r212 = trunc i64 %strne211 to i1, !dbg !87
  br label %and.merge208, !dbg !87

and.merge208:                                     ; preds = %and.rhs207, %and.merge200
  %and213 = phi i64 [ 0, %and.merge200 ], [ %strne211, %and.rhs207 ], !dbg !87
  %cond214 = trunc i64 %and213 to i1, !dbg !87
  br i1 %cond214, label %then215, label %else216, !dbg !87

then215:                                          ; preds = %and.merge208
  %a.ptr218 = inttoptr i64 %r.nat29 to ptr, !dbg !87
  call void @abi_set_fn_ret(ptr %a.ptr218), !dbg !87
  br label %merge217, !dbg !87

else216:                                          ; preds = %and.merge208
  %use_typed219 = load i64, ptr %use_typed, align 8, !dbg !87
  %not.cmp220 = icmp eq i64 %use_typed219, 0, !dbg !87
  %not221 = zext i1 %not.cmp220 to i64, !dbg !87
  %cond222 = trunc i64 %not221 to i1, !dbg !87
  br i1 %cond222, label %then223, label %else224, !dbg !87

merge217:                                         ; preds = %merge225, %then215
  %ifval227 = phi i64 [ 0, %then215 ], [ %ifval226, %merge225 ], !dbg !87
  br label %merge196, !dbg !87

then223:                                          ; preds = %else216
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !87
  br label %merge225, !dbg !87

else224:                                          ; preds = %else216
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !87
  br label %merge225, !dbg !87

merge225:                                         ; preds = %else224, %then223
  %ifval226 = phi i64 [ 0, %then223 ], [ 0, %else224 ], !dbg !87
  br label %merge217, !dbg !87

while.cond:                                       ; preds = %merge256, %merge196
  %aidx247 = load i64, ptr %aidx, align 8, !dbg !98
  %lt = icmp slt i64 %aidx247, %call246, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond248 = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond248, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %aidx249 = load i64, ptr %aidx, align 8, !dbg !98
  %idx = call i64 @List.__index(i64 %fget245, i64 %aidx249), !dbg !98
  %a.ptr250 = inttoptr i64 %idx to ptr, !dbg !98
  %call251 = call i1 @__decl_str_eq(ptr %a.ptr250, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %p.nat252 = zext i1 %call251 to i64, !dbg !98
  %cond253 = trunc i64 %p.nat252 to i1, !dbg !98
  br i1 %cond253, label %then254, label %else255, !dbg !98

while.end:                                        ; preds = %while.cond
  %i = alloca i64, align 8, !dbg !99
  store i64 0, ptr %i, align 8, !dbg !99
  br label %for.cond, !dbg !99

then254:                                          ; preds = %while.body
  call void @stackless_pre_stack_set(i64 1), !dbg !98
  br label %merge256, !dbg !98

else255:                                          ; preds = %while.body
  br label %merge256, !dbg !98

merge256:                                         ; preds = %else255, %then254
  %ifval257 = phi i64 [ 0, %then254 ], [ 0, %else255 ], !dbg !98
  %aidx258 = load i64, ptr %aidx, align 8, !dbg !100
  %add = add i64 %aidx258, 1, !dbg !100
  store i64 %add, ptr %aidx, align 8, !dbg !100
  br label %while.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %while.end
  %i259 = load i64, ptr %i, align 8, !dbg !99
  %cmp = icmp slt i64 %i259, %call, !dbg !99
  br i1 %cmp, label %for.body, label %for.end, !dbg !99

for.body:                                         ; preds = %for.cond
  %fn_val260 = load i64, ptr %fn_val, align 8, !dbg !101
  %i261 = load i64, ptr %i, align 8, !dbg !101
  %call262 = call i64 @LLVMGetParam(i64 %fn_val260, i64 %i261), !dbg !101
  %param_val = alloca i64, align 8, !dbg !101
  store i64 %call262, ptr %param_val, align 8, !dbg !101
    #dbg_declare(ptr %param_val, !30, !DIExpression(), !102)
  %i263 = load i64, ptr %i, align 8, !dbg !103
  %idx264 = call i64 @List.__index(i64 %fget, i64 %i263), !dbg !103
  %call265 = call i64 @Param.__field_get_name(i64 %idx264), !dbg !103
  %param_name = alloca i64, align 8, !dbg !103
  store i64 %call265, ptr %param_name, align 8, !dbg !103
    #dbg_declare(ptr %param_name, !31, !DIExpression(), !104)
  %i266 = load i64, ptr %i, align 8, !dbg !105
  %idx267 = call i64 @List.__index(i64 %fget, i64 %i266), !dbg !105
  %call268 = call i64 @Param.__field_get_type_expr(i64 %idx267), !dbg !105
  %pte = alloca i64, align 8, !dbg !105
  store i64 %call268, ptr %pte, align 8, !dbg !105
    #dbg_declare(ptr %pte, !32, !DIExpression(), !106)
  %a.ptr269 = inttoptr i64 %call268 to ptr, !dbg !107
  %call270 = call ptr @resolve_param_type_name(ptr %a.ptr269), !dbg !107
  %r.nat271 = ptrtoint ptr %call270 to i64, !dbg !107
  %param_type_name = alloca i64, align 8, !dbg !107
  store i64 %r.nat271, ptr %param_type_name, align 8, !dbg !107
    #dbg_declare(ptr %param_type_name, !33, !DIExpression(), !108)
  %a.ptr272 = inttoptr i64 %call268 to ptr, !dbg !109
  %call273 = call ptr @resolve_param_type_for_abi(ptr %a.ptr272), !dbg !109
  %r.nat274 = ptrtoint ptr %call273 to i64, !dbg !109
  %param_abi_name = alloca i64, align 8, !dbg !109
  store i64 %r.nat274, ptr %param_abi_name, align 8, !dbg !109
    #dbg_declare(ptr %param_abi_name, !34, !DIExpression(), !110)
  %call275 = call i64 @stackless_pre_stack_get(), !dbg !109
  %ne276 = icmp ne i64 %call275, 0, !dbg !109
  %ne.i64277 = zext i1 %ne276 to i64, !dbg !109
  %cond278 = trunc i64 %ne.i64277 to i1, !dbg !109
  br i1 %cond278, label %then279, label %else280, !dbg !109

for.inc:                                          ; preds = %merge281
  %i.cur = load i64, ptr %i, align 8, !dbg !111
  %i.next = add i64 %i.cur, 1, !dbg !111
  store i64 %i.next, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.end:                                          ; preds = %for.cond
  %d386 = load i64, ptr %d, align 8, !dbg !112
  %xm.ptr387 = inttoptr i64 %d386 to ptr, !dbg !112
  %fget388 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr387), !dbg !112
  %body = alloca i64, align 8, !dbg !112
  store i64 %fget388, ptr %body, align 8, !dbg !112
    #dbg_declare(ptr %body, !40, !DIExpression(), !113)
  %ctx389 = load i64, ptr %ctx, align 8, !dbg !114
  %a.ptr390 = inttoptr i64 %ctx389 to ptr, !dbg !114
  %a.ptr391 = inttoptr i64 %fget388 to ptr, !dbg !114
  %call392 = call i64 @codegen_block(ptr %a.ptr390, ptr %a.ptr391), !dbg !114
  %body_result = alloca i64, align 8, !dbg !114
  store i64 %call392, ptr %body_result, align 8, !dbg !114
    #dbg_declare(ptr %body_result, !41, !DIExpression(), !115)
  %ctx393 = load i64, ptr %ctx, align 8, !dbg !114
  %a.ptr394 = inttoptr i64 %ctx393 to ptr, !dbg !114
  %call395 = call i1 @block_has_terminator(ptr %a.ptr394), !dbg !114
  %p.nat396 = zext i1 %call395 to i64, !dbg !114
  %not.cmp397 = icmp eq i64 %p.nat396, 0, !dbg !114
  %not398 = zext i1 %not.cmp397 to i64, !dbg !114
  %cond399 = trunc i64 %not398 to i1, !dbg !114
  br i1 %cond399, label %then400, label %else401, !dbg !114

then279:                                          ; preds = %for.body
  %use_typed282 = load i64, ptr %use_typed, align 8, !dbg !109
  %cond283 = trunc i64 %use_typed282 to i1, !dbg !109
  br i1 %cond283, label %then284, label %else285, !dbg !109

else280:                                          ; preds = %for.body
  %use_typed306 = load i64, ptr %use_typed, align 8, !dbg !116
  %cond307 = trunc i64 %use_typed306 to i1, !dbg !116
  br i1 %cond307, label %then308, label %else309, !dbg !116

merge281:                                         ; preds = %merge310, %merge286
  %ifval385 = phi i64 [ %ifval305, %merge286 ], [ %ifval384, %merge310 ], !dbg !111
  br label %for.inc, !dbg !111

then284:                                          ; preds = %then279
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr288 = inttoptr i64 %ctx287 to ptr, !dbg !116
  %fget289 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr288), !dbg !116
  %ctx290 = load i64, ptr %ctx, align 8, !dbg !116
  %a.ptr291 = inttoptr i64 %ctx290 to ptr, !dbg !116
  %call292 = call i64 @codegen_target_ty_size(ptr %a.ptr291), !dbg !116
  %ctx293 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr294 = inttoptr i64 %ctx293 to ptr, !dbg !116
  %fget295 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr294), !dbg !116
  %ctx296 = load i64, ptr %ctx, align 8, !dbg !116
  %a.ptr297 = inttoptr i64 %ctx296 to ptr, !dbg !116
  %call298 = call i64 @codegen_target_ptr_bits(ptr %a.ptr297), !dbg !116
  %a.ptr299 = inttoptr i64 %r.nat274 to ptr, !dbg !116
  %call300 = call i64 @typed_param_to_i64(i64 %fget289, i64 %call262, ptr %a.ptr299, i64 %call292, i64 %fget295, i64 %call298), !dbg !116
  %as_internal = alloca i64, align 8, !dbg !116
  store i64 %call300, ptr %as_internal, align 8, !dbg !116
    #dbg_declare(ptr %as_internal, !35, !DIExpression(), !117)
  %ctx301 = load i64, ptr %ctx, align 8, !dbg !116
  %call302 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx301, i64 %call265, i64 %call300, i64 0, i64 %r.nat271), !dbg !116
  br label %merge286, !dbg !116

else285:                                          ; preds = %then279
  %ctx303 = load i64, ptr %ctx, align 8, !dbg !116
  %call304 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx303, i64 %call265, i64 %call262, i64 0, i64 %r.nat271), !dbg !116
  br label %merge286, !dbg !116

merge286:                                         ; preds = %else285, %then284
  %ifval305 = phi i64 [ %call302, %then284 ], [ %call304, %else285 ], !dbg !116
  br label %merge281, !dbg !116

then308:                                          ; preds = %else280
  %alloca_ty = alloca i64, align 8, !dbg !118
  %ctx311 = load i64, ptr %ctx, align 8, !dbg !118
  %a.ptr312 = inttoptr i64 %ctx311 to ptr, !dbg !118
  %call313 = call i64 @codegen_target_ty_size(ptr %a.ptr312), !dbg !118
  store i64 %call313, ptr %alloca_ty, align 8, !dbg !118
    #dbg_declare(ptr %alloca_ty, !36, !DIExpression(), !119)
  %ctx314 = load i64, ptr %ctx, align 8, !dbg !118
  %call315 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx314, i64 %r.nat271), !dbg !118
  %ne316 = icmp ne i64 %call315, 0, !dbg !118
  %ne.i64317 = zext i1 %ne316 to i64, !dbg !118
  %or.l318 = trunc i64 %ne.i64317 to i1, !dbg !118
  br i1 %or.l318, label %or.merge320, label %or.rhs319, !dbg !118

else309:                                          ; preds = %else280
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !111
  %xm.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !111
  %fget372 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr371), !dbg !111
  %ctx373 = load i64, ptr %ctx, align 8, !dbg !111
  %a.ptr374 = inttoptr i64 %ctx373 to ptr, !dbg !111
  %call375 = call i64 @codegen_target_ty_size(ptr %a.ptr374), !dbg !111
  %call376 = call i64 @LLVMBuildAlloca(i64 %fget372, i64 %call375, i64 %call265), !dbg !111
  %alloca377 = alloca i64, align 8, !dbg !111
  store i64 %call376, ptr %alloca377, align 8, !dbg !111
    #dbg_declare(ptr %alloca377, !39, !DIExpression(), !120)
  %ctx378 = load i64, ptr %ctx, align 8, !dbg !111
  %xm.ptr379 = inttoptr i64 %ctx378 to ptr, !dbg !111
  %fget380 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr379), !dbg !111
  %call381 = call i64 @LLVMBuildStore(i64 %fget380, i64 %call262, i64 %call376), !dbg !111
  %ctx382 = load i64, ptr %ctx, align 8, !dbg !111
  %call383 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx382, i64 %call265, i64 %call376, i64 1, i64 %r.nat271), !dbg !111
  br label %merge310, !dbg !111

merge310:                                         ; preds = %else309, %merge339
  %ifval384 = phi i64 [ %call369, %merge339 ], [ %call383, %else309 ], !dbg !111
  br label %merge281, !dbg !111

or.rhs319:                                        ; preds = %then308
  %ctx321 = load i64, ptr %ctx, align 8, !dbg !118
  %call322 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx321, i64 %r.nat271), !dbg !118
  %ne323 = icmp ne i64 %call322, 0, !dbg !118
  %ne.i64324 = zext i1 %ne323 to i64, !dbg !118
  br label %or.merge320, !dbg !118

or.merge320:                                      ; preds = %or.rhs319, %then308
  %or325 = phi i64 [ 1, %then308 ], [ %ne.i64324, %or.rhs319 ], !dbg !118
  %or.l326 = trunc i64 %or325 to i1, !dbg !118
  br i1 %or.l326, label %or.merge328, label %or.rhs327, !dbg !118

or.rhs327:                                        ; preds = %or.merge320
  %streq329 = call i64 @str_eq(i64 %r.nat271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !118
  br label %or.merge328, !dbg !118

or.merge328:                                      ; preds = %or.rhs327, %or.merge320
  %or330 = phi i64 [ 1, %or.merge320 ], [ %streq329, %or.rhs327 ], !dbg !118
  %or.l331 = trunc i64 %or330 to i1, !dbg !118
  br i1 %or.l331, label %or.merge333, label %or.rhs332, !dbg !118

or.rhs332:                                        ; preds = %or.merge328
  %streq334 = call i64 @str_eq(i64 %r.nat274, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !118
  br label %or.merge333, !dbg !118

or.merge333:                                      ; preds = %or.rhs332, %or.merge328
  %or335 = phi i64 [ 1, %or.merge328 ], [ %streq334, %or.rhs332 ], !dbg !118
  %cond336 = trunc i64 %or335 to i1, !dbg !118
  br i1 %cond336, label %then337, label %else338, !dbg !118

then337:                                          ; preds = %or.merge333
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !121
  %xm.ptr341 = inttoptr i64 %ctx340 to ptr, !dbg !121
  %fget342 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr341), !dbg !121
  store i64 %fget342, ptr %alloca_ty, align 8, !dbg !121
  br label %merge339, !dbg !121

else338:                                          ; preds = %or.merge333
  br label %merge339, !dbg !121

merge339:                                         ; preds = %else338, %then337
  %ifval343 = phi i64 [ %fget342, %then337 ], [ 0, %else338 ], !dbg !121
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !122
  %fget346 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr345), !dbg !122
  %alloca_ty347 = load i64, ptr %alloca_ty, align 8, !dbg !122
  %call348 = call i64 @LLVMBuildAlloca(i64 %fget346, i64 %alloca_ty347, i64 %call265), !dbg !122
  %alloca = alloca i64, align 8, !dbg !122
  store i64 %call348, ptr %alloca, align 8, !dbg !122
    #dbg_declare(ptr %alloca, !37, !DIExpression(), !123)
  %ctx349 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr350 = inttoptr i64 %ctx349 to ptr, !dbg !124
  %fget351 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr350), !dbg !124
  %ctx352 = load i64, ptr %ctx, align 8, !dbg !124
  %a.ptr353 = inttoptr i64 %ctx352 to ptr, !dbg !124
  %call354 = call i64 @codegen_target_ty_size(ptr %a.ptr353), !dbg !124
  %ctx355 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr356 = inttoptr i64 %ctx355 to ptr, !dbg !124
  %fget357 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr356), !dbg !124
  %ctx358 = load i64, ptr %ctx, align 8, !dbg !124
  %a.ptr359 = inttoptr i64 %ctx358 to ptr, !dbg !124
  %call360 = call i64 @codegen_target_ptr_bits(ptr %a.ptr359), !dbg !124
  %a.ptr361 = inttoptr i64 %r.nat274 to ptr, !dbg !124
  %call362 = call i64 @typed_param_to_i64(i64 %fget351, i64 %call262, ptr %a.ptr361, i64 %call354, i64 %fget357, i64 %call360), !dbg !124
  %as_internal363 = alloca i64, align 8, !dbg !124
  store i64 %call362, ptr %as_internal363, align 8, !dbg !124
    #dbg_declare(ptr %as_internal363, !38, !DIExpression(), !125)
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !124
  %fget366 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr365), !dbg !124
  %call367 = call i64 @LLVMBuildStore(i64 %fget366, i64 %call362, i64 %call348), !dbg !124
  %ctx368 = load i64, ptr %ctx, align 8, !dbg !124
  %call369 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx368, i64 %call265, i64 %call348, i64 1, i64 %r.nat271), !dbg !124
  br label %merge310, !dbg !124

then400:                                          ; preds = %for.end
  %use_typed403 = load i64, ptr %use_typed, align 8, !dbg !114
  %and.l404 = trunc i64 %use_typed403 to i1, !dbg !114
  br i1 %and.l404, label %and.rhs405, label %and.merge406, !dbg !114

else401:                                          ; preds = %for.end
  br label %merge402, !dbg !126

merge402:                                         ; preds = %else401, %merge418
  %ifval534 = phi i64 [ %ifval533, %merge418 ], [ 0, %else401 ], !dbg !126
  %ctx535 = load i64, ptr %ctx, align 8, !dbg !126
  %call536 = call i64 @CodegenCtx.pop_scope(i64 %ctx535), !dbg !126
  call void @stackless_pre_stack_set(i64 %call242), !dbg !126
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !127
  %fset538 = call i64 @CodegenCtx.__field_set_di_scope(i64 %ctx537, i64 %fget160), !dbg !127
  %ctx539 = load i64, ptr %ctx, align 8, !dbg !128
  %fset540 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx539, i64 %fget186), !dbg !128
  ret void, !dbg !128

and.rhs405:                                       ; preds = %then400
  %streq407 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !114
  %or.l408 = trunc i64 %streq407 to i1, !dbg !114
  br i1 %or.l408, label %or.merge410, label %or.rhs409, !dbg !114

and.merge406:                                     ; preds = %or.merge410, %then400
  %and414 = phi i64 [ 0, %then400 ], [ %or412, %or.merge410 ], !dbg !114
  %cond415 = trunc i64 %and414 to i1, !dbg !114
  br i1 %cond415, label %then416, label %else417, !dbg !114

or.rhs409:                                        ; preds = %and.rhs405
  %streq411 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !114
  br label %or.merge410, !dbg !114

or.merge410:                                      ; preds = %or.rhs409, %and.rhs405
  %or412 = phi i64 [ 1, %and.rhs405 ], [ %streq411, %or.rhs409 ], !dbg !114
  %and.r413 = trunc i64 %or412 to i1, !dbg !114
  br label %and.merge406, !dbg !114

then416:                                          ; preds = %and.merge406
  %ctx419 = load i64, ptr %ctx, align 8, !dbg !114
  %call420 = call i64 @emit_defer_cleanup(i64 %ctx419, i64 0), !dbg !114
  %ctx421 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr422 = inttoptr i64 %ctx421 to ptr, !dbg !114
  %fget423 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr422), !dbg !114
  %call424 = call i64 @LLVMBuildRetVoid(i64 %fget423), !dbg !114
  br label %merge418, !dbg !114

else417:                                          ; preds = %and.merge406
  %ret_val = alloca i64, align 8, !dbg !129
  store i64 %call392, ptr %ret_val, align 8, !dbg !129
    #dbg_declare(ptr %ret_val, !42, !DIExpression(), !130)
  %ret_val425 = load i64, ptr %ret_val, align 8, !dbg !129
  %eq426 = icmp eq i64 %ret_val425, 0, !dbg !129
  %eq.i64427 = zext i1 %eq426 to i64, !dbg !129
  %cond428 = trunc i64 %eq.i64427 to i1, !dbg !129
  br i1 %cond428, label %then429, label %else430, !dbg !129

merge418:                                         ; preds = %merge452, %then416
  %ifval533 = phi i64 [ %call424, %then416 ], [ %ifval532, %merge452 ], !dbg !126
  br label %merge402, !dbg !126

then429:                                          ; preds = %else417
  %ctx432 = load i64, ptr %ctx, align 8, !dbg !131
  %a.ptr433 = inttoptr i64 %ctx432 to ptr, !dbg !131
  %call434 = call i64 @codegen_target_ty_size(ptr %a.ptr433), !dbg !131
  %call435 = call i64 @LLVMConstInt(i64 %call434, i64 0, i64 0), !dbg !131
  store i64 %call435, ptr %ret_val, align 8, !dbg !131
  br label %merge431, !dbg !131

else430:                                          ; preds = %else417
  br label %merge431, !dbg !131

merge431:                                         ; preds = %else430, %then429
  %ifval436 = phi i64 [ %call435, %then429 ], [ 0, %else430 ], !dbg !131
  %ctx437 = load i64, ptr %ctx, align 8, !dbg !131
  %ret_val438 = load i64, ptr %ret_val, align 8, !dbg !131
  %call439 = call i64 @emit_defer_cleanup(i64 %ctx437, i64 %ret_val438), !dbg !131
  %use_typed440 = load i64, ptr %use_typed, align 8, !dbg !131
  %and.l441 = trunc i64 %use_typed440 to i1, !dbg !131
  br i1 %and.l441, label %and.rhs442, label %and.merge443, !dbg !131

and.rhs442:                                       ; preds = %merge431
  %streq444 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !131
  %strne.cmp445 = icmp eq i64 %streq444, 0, !dbg !131
  %strne446 = zext i1 %strne.cmp445 to i64, !dbg !131
  %and.r447 = trunc i64 %strne446 to i1, !dbg !131
  br label %and.merge443, !dbg !131

and.merge443:                                     ; preds = %and.rhs442, %merge431
  %and448 = phi i64 [ 0, %merge431 ], [ %strne446, %and.rhs442 ], !dbg !131
  %cond449 = trunc i64 %and448 to i1, !dbg !131
  br i1 %cond449, label %then450, label %else451, !dbg !131

then450:                                          ; preds = %and.merge443
  %typed_ret = alloca i64, align 8, !dbg !132
  %ctx453 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr454 = inttoptr i64 %ctx453 to ptr, !dbg !132
  %fget455 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr454), !dbg !132
  %ret_val456 = load i64, ptr %ret_val, align 8, !dbg !132
  %ctx457 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr458 = inttoptr i64 %ctx457 to ptr, !dbg !132
  %fget459 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr458), !dbg !132
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !132
  %fget462 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr461), !dbg !132
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr464 = inttoptr i64 %ctx463 to ptr, !dbg !132
  %fget465 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr464), !dbg !132
  %ctx466 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr467 = inttoptr i64 %ctx466 to ptr, !dbg !132
  %fget468 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr467), !dbg !132
  %ctx469 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr470 = inttoptr i64 %ctx469 to ptr, !dbg !132
  %fget471 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr470), !dbg !132
  %ctx472 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr473 = inttoptr i64 %ctx472 to ptr, !dbg !132
  %fget474 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr473), !dbg !132
  %ctx475 = load i64, ptr %ctx, align 8, !dbg !132
  %xm.ptr476 = inttoptr i64 %ctx475 to ptr, !dbg !132
  %fget477 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr476), !dbg !132
  %ctx478 = load i64, ptr %ctx, align 8, !dbg !132
  %a.ptr479 = inttoptr i64 %ctx478 to ptr, !dbg !132
  %call480 = call i64 @codegen_target_ptr_bits(ptr %a.ptr479), !dbg !132
  %a.ptr481 = inttoptr i64 %r.nat29 to ptr, !dbg !132
  %call482 = call i64 @i64_to_typed_ret(i64 %fget455, i64 %ret_val456, ptr %a.ptr481, i64 %fget459, i64 %fget462, i64 %fget465, i64 %fget468, i64 %fget471, i64 %fget474, i64 %fget477, i64 %call480), !dbg !132
  store i64 %call482, ptr %typed_ret, align 8, !dbg !132
    #dbg_declare(ptr %typed_ret, !43, !DIExpression(), !133)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !134
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !134
    #dbg_declare(ptr %actual_ret_is_ptr, !44, !DIExpression(), !135)
  %fn_val483 = load i64, ptr %fn_val, align 8, !dbg !134
  %ne484 = icmp ne i64 %fn_val483, 0, !dbg !134
  %ne.i64485 = zext i1 %ne484 to i64, !dbg !134
  %cond486 = trunc i64 %ne.i64485 to i1, !dbg !134
  br i1 %cond486, label %then487, label %else488, !dbg !134

else451:                                          ; preds = %and.merge443
  %ctx527 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr528 = inttoptr i64 %ctx527 to ptr, !dbg !126
  %fget529 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr528), !dbg !126
  %ret_val530 = load i64, ptr %ret_val, align 8, !dbg !126
  %call531 = call i64 @LLVMBuildRet(i64 %fget529, i64 %ret_val530), !dbg !126
  br label %merge452, !dbg !126

merge452:                                         ; preds = %else451, %merge512
  %ifval532 = phi i64 [ %call526, %merge512 ], [ %call531, %else451 ], !dbg !126
  br label %merge418, !dbg !126

then487:                                          ; preds = %then450
  %fn_val490 = load i64, ptr %fn_val, align 8, !dbg !136
  %call491 = call i64 @LLVMGlobalGetValueType(i64 %fn_val490), !dbg !136
  %fn_llvm_ty = alloca i64, align 8, !dbg !136
  store i64 %call491, ptr %fn_llvm_ty, align 8, !dbg !136
    #dbg_declare(ptr %fn_llvm_ty, !45, !DIExpression(), !137)
  %call492 = call i64 @LLVMGetReturnType(i64 %call491), !dbg !138
  %fn_ret_llvm = alloca i64, align 8, !dbg !138
  store i64 %call492, ptr %fn_ret_llvm, align 8, !dbg !138
    #dbg_declare(ptr %fn_ret_llvm, !46, !DIExpression(), !139)
  %ctx493 = load i64, ptr %ctx, align 8, !dbg !140
  %xm.ptr494 = inttoptr i64 %ctx493 to ptr, !dbg !140
  %fget495 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr494), !dbg !140
  %eq496 = icmp eq i64 %call492, %fget495, !dbg !140
  %eq.i64497 = zext i1 %eq496 to i64, !dbg !140
  store i64 %eq.i64497, ptr %actual_ret_is_ptr, align 8, !dbg !140
  br label %merge489, !dbg !140

else488:                                          ; preds = %then450
  br label %merge489, !dbg !140

merge489:                                         ; preds = %else488, %then487
  %ifval498 = phi i64 [ %eq.i64497, %then487 ], [ 0, %else488 ], !dbg !140
  %actual_ret_is_ptr499 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !140
  %and.l500 = trunc i64 %actual_ret_is_ptr499 to i1, !dbg !140
  br i1 %and.l500, label %and.rhs501, label %and.merge502, !dbg !140

and.rhs501:                                       ; preds = %merge489
  %typed_ret503 = load i64, ptr %typed_ret, align 8, !dbg !140
  %ret_val504 = load i64, ptr %ret_val, align 8, !dbg !140
  %eq505 = icmp eq i64 %typed_ret503, %ret_val504, !dbg !140
  %eq.i64506 = zext i1 %eq505 to i64, !dbg !140
  %and.r507 = trunc i64 %eq.i64506 to i1, !dbg !140
  br label %and.merge502, !dbg !140

and.merge502:                                     ; preds = %and.rhs501, %merge489
  %and508 = phi i64 [ 0, %merge489 ], [ %eq.i64506, %and.rhs501 ], !dbg !140
  %cond509 = trunc i64 %and508 to i1, !dbg !140
  br i1 %cond509, label %then510, label %else511, !dbg !140

then510:                                          ; preds = %and.merge502
  %ctx513 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr514 = inttoptr i64 %ctx513 to ptr, !dbg !126
  %fget515 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr514), !dbg !126
  %ret_val516 = load i64, ptr %ret_val, align 8, !dbg !126
  %ctx517 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr518 = inttoptr i64 %ctx517 to ptr, !dbg !126
  %fget519 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr518), !dbg !126
  %call520 = call i64 @LLVMBuildIntToPtr(i64 %fget515, i64 %ret_val516, i64 %fget519, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !126
  store i64 %call520, ptr %typed_ret, align 8, !dbg !126
  br label %merge512, !dbg !126

else511:                                          ; preds = %and.merge502
  br label %merge512, !dbg !126

merge512:                                         ; preds = %else511, %then510
  %ifval521 = phi i64 [ %call520, %then510 ], [ 0, %else511 ], !dbg !126
  %ctx522 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr523 = inttoptr i64 %ctx522 to ptr, !dbg !126
  %fget524 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr523), !dbg !126
  %typed_ret525 = load i64, ptr %typed_ret, align 8, !dbg !126
  %call526 = call i64 @LLVMBuildRet(i64 %fget524, i64 %typed_ret525), !dbg !126
  br label %merge452, !dbg !126
}

declare i64 @Decl.Struct()

declare i64 @codegen_struct_decl(i64, i64)

declare i64 @Decl.Enum()

declare i64 @codegen_enum_decl(i64, i64)

declare i64 @Decl.Impl()

define internal void @codegen_impl_decl(ptr %0, ptr %1) !dbg !141 {
entry:
  %ctx = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %ctx, align 8, !dbg !145
  %d = alloca ptr, align 8, !dbg !145
  store ptr %1, ptr %d, align 8, !dbg !145
  %d1 = load i64, ptr %d, align 8, !dbg !147
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !147
  %fget = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr), !dbg !147
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !147
  %fset = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx2, i64 %fget), !dbg !147
  %d3 = load i64, ptr %d, align 8, !dbg !148
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !148
  %fget5 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr4), !dbg !148
  %methods = alloca i64, align 8, !dbg !148
  store i64 %fget5, ptr %methods, align 8, !dbg !148
    #dbg_declare(ptr %methods, !143, !DIExpression(), !149)
  %call = call i64 @List.len(i64 %fget5), !dbg !150
  %mi = alloca i64, align 8, !dbg !150
  store i64 0, ptr %mi, align 8, !dbg !150
  br label %for.cond, !dbg !150

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %mi, align 8, !dbg !150
  %cmp = icmp slt i64 %i, %call, !dbg !150
  br i1 %cmp, label %for.body, label %for.end, !dbg !150

for.body:                                         ; preds = %for.cond
  %mi6 = load i64, ptr %mi, align 8, !dbg !151
  %idx = call i64 @List.__index(i64 %fget5, i64 %mi6), !dbg !151
  %method = alloca i64, align 8, !dbg !151
  store i64 %idx, ptr %method, align 8, !dbg !151
    #dbg_declare(ptr %method, !144, !DIExpression(), !152)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !151
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !151
  %a.ptr8 = inttoptr i64 %idx to ptr, !dbg !151
  call void @codegen_fn_decl(ptr %a.ptr, ptr %a.ptr8), !dbg !151
  br label %for.inc, !dbg !151

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %mi, align 8, !dbg !151
  %i.next = add i64 %i.cur, 1, !dbg !151
  store i64 %i.next, ptr %mi, align 8, !dbg !151
  br label %for.cond, !dbg !151

for.end:                                          ; preds = %for.cond
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !153
  %fset10 = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !153
  ret void, !dbg !153
}

declare i64 @Decl.Trait()

define internal void @codegen_trait_decl(ptr %0, ptr %1) !dbg !154 {
entry:
  %ctx = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %ctx, align 8, !dbg !155
  %d = alloca ptr, align 8, !dbg !155
  store ptr %1, ptr %d, align 8, !dbg !155
  ret void, !dbg !155
}

declare i64 @Decl.Use()

define void @codegen_use_decl(ptr %0, ptr %1) !dbg !162 {
entry:
  %ctx = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %ctx, align 8, !dbg !8
  %u = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %u, align 8, !dbg !8
  %u1 = load i64, ptr %u, align 8, !dbg !173
  %xm.ptr = inttoptr i64 %u1 to ptr, !dbg !173
  %fget = call i64 @UseDecl.__field_get_path(ptr %xm.ptr), !dbg !173
  %path = alloca i64, align 8, !dbg !173
  store i64 %fget, ptr %path, align 8, !dbg !173
    #dbg_declare(ptr %path, !164, !DIExpression(), !174)
  %call = call i64 @List.len(i64 %fget), !dbg !175
  %path_len = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %path_len, align 8, !dbg !175
    #dbg_declare(ptr %path_len, !165, !DIExpression(), !176)
  %lt = icmp slt i64 %call, 1, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  ret void, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !178
  %first = alloca i64, align 8, !dbg !178
  store i64 %idx, ptr %first, align 8, !dbg !178
    #dbg_declare(ptr %first, !166, !DIExpression(), !179)
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !178
  %and.l = trunc i64 %streq to i1, !dbg !178
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !178

and.rhs:                                          ; preds = %merge
  %ge = icmp sge i64 %call, 2, !dbg !178
  %ge.i64 = zext i1 %ge to i64, !dbg !178
  %and.r = trunc i64 %ge.i64 to i1, !dbg !178
  br label %and.merge, !dbg !178

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ge.i64, %and.rhs ], !dbg !178
  %cond2 = trunc i64 %and to i1, !dbg !178
  br i1 %cond2, label %then3, label %else4, !dbg !178

then3:                                            ; preds = %and.merge
  %idx6 = call i64 @List.__index(i64 %fget, i64 1), !dbg !180
  %module_name = alloca i64, align 8, !dbg !180
  store i64 %idx6, ptr %module_name, align 8, !dbg !180
    #dbg_declare(ptr %module_name, !167, !DIExpression(), !181)
  %call7 = call i64 @stdlib_is_known_module(i64 %idx6), !dbg !180
  %not.cmp = icmp eq i64 %call7, 0, !dbg !180
  %not = zext i1 %not.cmp to i64, !dbg !180
  %cond8 = trunc i64 %not to i1, !dbg !180
  br i1 %cond8, label %then9, label %else10, !dbg !180

else4:                                            ; preds = %and.merge
  br label %merge5, !dbg !182

merge5:                                           ; preds = %else4
  %u14 = load i64, ptr %u, align 8, !dbg !183
  %xm.ptr15 = inttoptr i64 %u14 to ptr, !dbg !183
  %fget16 = call i64 @UseDecl.__field_get_names(ptr %xm.ptr15), !dbg !183
  %names = alloca i64, align 8, !dbg !183
  store i64 %fget16, ptr %names, align 8, !dbg !183
    #dbg_declare(ptr %names, !168, !DIExpression(), !184)
  %call17 = call i64 @List.len(i64 %fget16), !dbg !185
  %name_count = alloca i64, align 8, !dbg !185
  store i64 %call17, ptr %name_count, align 8, !dbg !185
    #dbg_declare(ptr %name_count, !169, !DIExpression(), !186)
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187
    #dbg_declare(ptr %i, !170, !DIExpression(), !188)
  br label %while.cond, !dbg !189

then9:                                            ; preds = %then3
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %a.ptr = inttoptr i64 %idx6 to ptr, !dbg !180
  call void @eprint(ptr %a.ptr), !dbg !180
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !180
  br label %merge11, !dbg !180

else10:                                           ; preds = %then3
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !180
  %call13 = call i64 @stdlib_declare_module(i64 %ctx12, i64 %idx6), !dbg !180
  br label %merge11, !dbg !180

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 0, %then9 ], [ %call13, %else10 ], !dbg !180
  ret void, !dbg !182

while.cond:                                       ; preds = %merge29, %merge5
  %i18 = load i64, ptr %i, align 8, !dbg !189
  %lt19 = icmp slt i64 %i18, %call17, !dbg !189
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !189
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !189
  br i1 %cond21, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %i22 = load i64, ptr %i, align 8, !dbg !190
  %idx23 = call i64 @List.__index(i64 %fget16, i64 %i22), !dbg !190
  %name = alloca i64, align 8, !dbg !190
  store i64 %idx23, ptr %name, align 8, !dbg !190
    #dbg_declare(ptr %name, !171, !DIExpression(), !191)
  %a.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !190
  %call25 = call i1 @is_screaming_case(ptr %a.ptr24), !dbg !190
  %p.nat = zext i1 %call25 to i64, !dbg !190
  %cond26 = trunc i64 %p.nat to i1, !dbg !190
  br i1 %cond26, label %then27, label %else28, !dbg !190

while.end:                                        ; preds = %while.cond
  ret void, !dbg !192

then27:                                           ; preds = %while.body
  %global = alloca i64, align 8, !dbg !193
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !193
  %fget32 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr31), !dbg !193
  %a.ptr33 = inttoptr i64 %idx23 to ptr, !dbg !193
  %call34 = call i64 @LLVMGetNamedGlobal(i64 %fget32, ptr %a.ptr33), !dbg !193
  store i64 %call34, ptr %global, align 8, !dbg !193
    #dbg_declare(ptr %global, !172, !DIExpression(), !194)
  %global35 = load i64, ptr %global, align 8, !dbg !193
  %eq = icmp eq i64 %global35, 0, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %cond36, label %then37, label %else38, !dbg !193

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !195

merge29:                                          ; preds = %else28, %merge39
  %ifval53 = phi i64 [ %call52, %merge39 ], [ 0, %else28 ], !dbg !195
  %i54 = load i64, ptr %i, align 8, !dbg !192
  %add = add i64 %i54, 1, !dbg !192
  store i64 %add, ptr %i, align 8, !dbg !192
  br label %while.cond, !dbg !192

then37:                                           ; preds = %then27
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !195
  %fget42 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr41), !dbg !195
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !195
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr44), !dbg !195
  %a.ptr46 = inttoptr i64 %idx23 to ptr, !dbg !195
  %call47 = call i64 @LLVMAddGlobal(i64 %fget42, i64 %call45, ptr %a.ptr46), !dbg !195
  store i64 %call47, ptr %global, align 8, !dbg !195
  %global48 = load i64, ptr %global, align 8, !dbg !195
  call void @LLVMSetLinkage(i64 %global48, i64 0), !dbg !195
  br label %merge39, !dbg !195

else38:                                           ; preds = %then27
  br label %merge39, !dbg !195

merge39:                                          ; preds = %else38, %then37
  %ifval49 = phi i64 [ 0, %then37 ], [ 0, %else38 ], !dbg !195
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !195
  %global51 = load i64, ptr %global, align 8, !dbg !195
  %call52 = call i64 @CodegenCtx.define_sym(i64 %ctx50, i64 %idx23, i64 %global51, i64 1), !dbg !195
  br label %merge29, !dbg !195
}

declare i64 @Decl.Test()

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_test_names(i64)

declare i64 @Decl.TypeAlias()

declare i64 @Decl.Bitfield()

declare i64 @Decl.Register()

declare i64 @Decl.Periph()

declare i64 @Decl.Const()

define internal void @codegen_module_const(ptr %0, ptr %1) !dbg !196 {
entry:
  %ctx = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %ctx, align 8, !dbg !200
  %d = alloca ptr, align 8, !dbg !200
  store ptr %1, ptr %d, align 8, !dbg !200
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !205
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !205
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !205
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !205
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !205
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !205
  %d3 = load i64, ptr %d, align 8, !dbg !205
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !205
  %fget5 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr4), !dbg !205
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !205
  %call7 = call i64 @LLVMAddGlobal(i64 %fget, i64 %call, ptr %a.ptr6), !dbg !205
  %global = alloca i64, align 8, !dbg !205
  store i64 %call7, ptr %global, align 8, !dbg !205
    #dbg_declare(ptr %global, !198, !DIExpression(), !206)
  call void @LLVMSetLinkage(i64 %call7, i64 0), !dbg !205
  call void @LLVMSetGlobalConstant(i64 %call7, i32 1), !dbg !205
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !207
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !207
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !207
  %d11 = load i64, ptr %d, align 8, !dbg !207
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !207
  %fget13 = call i64 @ModuleConst.__field_get_int_value(ptr %xm.ptr12), !dbg !207
  %call14 = call i64 @LLVMConstInt(i64 %call10, i64 %fget13, i64 0), !dbg !207
  %init = alloca i64, align 8, !dbg !207
  store i64 %call14, ptr %init, align 8, !dbg !207
    #dbg_declare(ptr %init, !199, !DIExpression(), !208)
  call void @LLVMSetInitializer(i64 %call7, i64 %call14), !dbg !207
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !207
  %d16 = load i64, ptr %d, align 8, !dbg !207
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !207
  %fget18 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr17), !dbg !207
  %call19 = call i64 @CodegenCtx.define_sym(i64 %ctx15, i64 %fget18, i64 %call14, i64 0), !dbg !207
  ret void, !dbg !207
}

declare i64 @Decl.Var()

define internal void @codegen_module_var(ptr %0, ptr %1) !dbg !209 {
entry:
  %ctx = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %ctx, align 8, !dbg !207
  %d = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %d, align 8, !dbg !207
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !213
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !213
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !213
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !213
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !213
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !213
  %d3 = load i64, ptr %d, align 8, !dbg !213
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !213
  %fget5 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr4), !dbg !213
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !213
  %call7 = call i64 @LLVMAddGlobal(i64 %fget, i64 %call, ptr %a.ptr6), !dbg !213
  %global = alloca i64, align 8, !dbg !213
  store i64 %call7, ptr %global, align 8, !dbg !213
    #dbg_declare(ptr %global, !211, !DIExpression(), !214)
  call void @LLVMSetLinkage(i64 %call7, i64 0), !dbg !213
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !215
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !215
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !215
  %d11 = load i64, ptr %d, align 8, !dbg !215
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !215
  %fget13 = call i64 @ModuleVar.__field_get_int_value(ptr %xm.ptr12), !dbg !215
  %call14 = call i64 @LLVMConstInt(i64 %call10, i64 %fget13, i64 0), !dbg !215
  %init = alloca i64, align 8, !dbg !215
  store i64 %call14, ptr %init, align 8, !dbg !215
    #dbg_declare(ptr %init, !212, !DIExpression(), !216)
  call void @LLVMSetInitializer(i64 %call7, i64 %call14), !dbg !215
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !215
  %d16 = load i64, ptr %d, align 8, !dbg !215
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !215
  %fget18 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr17), !dbg !215
  %call19 = call i64 @CodegenCtx.define_sym(i64 %ctx15, i64 %fget18, i64 %call7, i64 1), !dbg !215
  ret void, !dbg !215
}

declare i64 @Decl.Feature()

declare i64 @Decl.ForeignBlock()

declare i64 @UseDecl.__field_get_path(i64)

declare i64 @List.__index(i64, i64)

declare i64 @stdlib_is_known_module(i64)

declare i64 @stdlib_declare_module(i64, i64)

declare i64 @UseDecl.__field_get_names(i64)

define i1 @is_screaming_case(ptr %0) !dbg !48 {
entry:
  %name = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %name, align 8, !dbg !192
  %name1 = load ptr, ptr %name, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !217
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %call = call i64 @strlen(ptr %a.ptr), !dbg !217
  %n = alloca i64, align 8, !dbg !217
  store i64 %call, ptr %n, align 8, !dbg !217
    #dbg_declare(ptr %n, !50, !DIExpression(), !218)
  %eq = icmp eq i64 %call, 0, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  ret i1 false, !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !220
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !220
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !220
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !220
  %first = alloca i64, align 8, !dbg !220
  store i64 %call5, ptr %first, align 8, !dbg !220
    #dbg_declare(ptr %first, !51, !DIExpression(), !221)
  %lt = icmp slt i64 %call5, 65, !dbg !220
  %lt.i64 = zext i1 %lt to i64, !dbg !220
  %or.l = trunc i64 %lt.i64 to i1, !dbg !220
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !220

or.rhs:                                           ; preds = %merge
  %gt = icmp sgt i64 %call5, 90, !dbg !220
  %gt.i64 = zext i1 %gt to i64, !dbg !220
  br label %or.merge, !dbg !220

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %gt.i64, %or.rhs ], !dbg !220
  %cond6 = trunc i64 %or to i1, !dbg !220
  br i1 %cond6, label %then7, label %else8, !dbg !220

then7:                                            ; preds = %or.merge
  ret i1 false, !dbg !222

else8:                                            ; preds = %or.merge
  br label %merge9, !dbg !222

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !223
  store i64 1, ptr %i, align 8, !dbg !223
    #dbg_declare(ptr %i, !52, !DIExpression(), !224)
  br label %while.cond, !dbg !225

while.cond:                                       ; preds = %merge22, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !225
  %lt11 = icmp slt i64 %i10, %call, !dbg !225
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !225
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !225
  br i1 %cond13, label %while.body, label %while.end, !dbg !225

while.body:                                       ; preds = %while.cond
  %name14 = load ptr, ptr %name, align 8, !dbg !226
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !226
  %i16 = load i64, ptr %i, align 8, !dbg !226
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !226
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %i16), !dbg !226
  %c = alloca i64, align 8, !dbg !226
  store i64 %call18, ptr %c, align 8, !dbg !226
    #dbg_declare(ptr %c, !53, !DIExpression(), !227)
  %ge = icmp sge i64 %call18, 65, !dbg !226
  %ge.i64 = zext i1 %ge to i64, !dbg !226
  %and.l = trunc i64 %ge.i64 to i1, !dbg !226
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !226

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !47

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call18, 90, !dbg !226
  %le.i64 = zext i1 %le to i64, !dbg !226
  %and.r = trunc i64 %le.i64 to i1, !dbg !226
  br label %and.merge, !dbg !226

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !226
  %cond19 = trunc i64 %and to i1, !dbg !226
  br i1 %cond19, label %then20, label %else21, !dbg !226

then20:                                           ; preds = %and.merge
  %i23 = load i64, ptr %i, align 8, !dbg !228
  %add = add i64 %i23, 1, !dbg !228
  store i64 %add, ptr %i, align 8, !dbg !228
  br label %merge22, !dbg !228

else21:                                           ; preds = %and.merge
  %ge24 = icmp sge i64 %call18, 48, !dbg !228
  %ge.i6425 = zext i1 %ge24 to i64, !dbg !228
  %and.l26 = trunc i64 %ge.i6425 to i1, !dbg !228
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !228

merge22:                                          ; preds = %merge36, %then20
  %ifval47 = phi i64 [ %add, %then20 ], [ %ifval, %merge36 ], !dbg !229
  br label %while.cond, !dbg !229

and.rhs27:                                        ; preds = %else21
  %le29 = icmp sle i64 %call18, 57, !dbg !228
  %le.i6430 = zext i1 %le29 to i64, !dbg !228
  %and.r31 = trunc i64 %le.i6430 to i1, !dbg !228
  br label %and.merge28, !dbg !228

and.merge28:                                      ; preds = %and.rhs27, %else21
  %and32 = phi i64 [ 0, %else21 ], [ %le.i6430, %and.rhs27 ], !dbg !228
  %cond33 = trunc i64 %and32 to i1, !dbg !228
  br i1 %cond33, label %then34, label %else35, !dbg !228

then34:                                           ; preds = %and.merge28
  %i37 = load i64, ptr %i, align 8, !dbg !230
  %add38 = add i64 %i37, 1, !dbg !230
  store i64 %add38, ptr %i, align 8, !dbg !230
  br label %merge36, !dbg !230

else35:                                           ; preds = %and.merge28
  %eq39 = icmp eq i64 %call18, 95, !dbg !230
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !230
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !230
  br i1 %cond41, label %then42, label %else43, !dbg !230

merge36:                                          ; preds = %merge44, %then34
  %ifval = phi i64 [ %add38, %then34 ], [ %add46, %merge44 ], !dbg !229
  br label %merge22, !dbg !229

then42:                                           ; preds = %else35
  %i45 = load i64, ptr %i, align 8, !dbg !231
  %add46 = add i64 %i45, 1, !dbg !231
  store i64 %add46, ptr %i, align 8, !dbg !231
  br label %merge44, !dbg !231

else43:                                           ; preds = %else35
  ret i1 false, !dbg !229

merge44:                                          ; preds = %then42
  br label %merge36, !dbg !229
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @CodegenCtx.__field_get_current_impl_type(i64)

define internal ptr @ret_ty_name(ptr %0) !dbg !232 {
entry:
  %d = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %d, align 8, !dbg !128
  %d1 = load i64, ptr %d, align 8, !dbg !128
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !128
  %fget = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !128
  %match.res = alloca i64, align 8, !dbg !128
  store i64 0, ptr %match.res, align 8, !dbg !128
  %tag = and i64 %fget, 255, !dbg !128
  %tag.val = call i64 @Option.Some(), !dbg !128
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !128
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !128

match.end:                                        ; preds = %match.next, %match.end4
  %match.val38 = load i64, ptr %match.res, align 8, !dbg !233
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !234

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !128
  %match.res2 = alloca i64, align 8, !dbg !128
  store i64 0, ptr %match.res2, align 8, !dbg !128
  %is.null = icmp eq i64 %payload, 0, !dbg !128
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !128

match.next:                                       ; preds = %entry
  %tag.val36 = call i64 @Option.None(), !dbg !235
  %match.cmp37 = icmp eq i64 %tag, %tag.val36, !dbg !235
  br i1 %match.cmp37, label %match.arm35, label %match.end, !dbg !235

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !128
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !128
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !128
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !128
  br label %tag.done, !dbg !128

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !128
  br label %tag.done, !dbg !128

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !128
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !128
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !128
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !128
  %ctag = zext i8 %ctag.i8 to i64, !dbg !128
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !128
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !128

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !235
  store i64 %match.val, ptr %match.res, align 8, !dbg !235
  br label %match.end, !dbg !235

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !128
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !128
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !128
  %xm.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !236
  %fget10 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr9), !dbg !236
  %ret.ptr = inttoptr i64 %fget10 to ptr, !dbg !236
  ret ptr %ret.ptr, !dbg !236

match.next7:                                      ; preds = %tag.done
  %ctor.ptr12 = call ptr @TypeExpr.Ref(), !dbg !236
  %ctag.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr12, i32 0, i32 0, !dbg !236
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !236
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !236
  %match.cmp16 = icmp eq i64 %tag3, %ctag15, !dbg !236
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !236

match.arm11:                                      ; preds = %match.next7
  %subj.ptr218 = inttoptr i64 %payload to ptr, !dbg !236
  %pay.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr218, i32 0, i32 1, !dbg !236
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !236
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !237

match.next17:                                     ; preds = %match.next7
  %ctor.ptr22 = call ptr @TypeExpr.Generic(), !dbg !237
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !237
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !237
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !237
  %match.cmp26 = icmp eq i64 %tag3, %ctag25, !dbg !237
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !237

match.arm21:                                      ; preds = %match.next17
  %subj.ptr228 = inttoptr i64 %payload to ptr, !dbg !237
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !237
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !237
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !238
  %fget32 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr31), !dbg !238
  %ret.ptr33 = inttoptr i64 %fget32 to ptr, !dbg !238
  ret ptr %ret.ptr33, !dbg !238

match.next27:                                     ; preds = %match.next17
  br label %match.arm34, !dbg !238

match.arm34:                                      ; preds = %match.next27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !235

match.arm35:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !233
}

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal void @build_and_register_typed_fn_type(ptr %0, ptr %1, ptr %2) !dbg !239 {
entry:
  %ctx = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %ctx, align 8, !dbg !248
  %fn_name = alloca ptr, align 8, !dbg !248
  store ptr %1, ptr %fn_name, align 8, !dbg !248
  %d = alloca ptr, align 8, !dbg !248
  store ptr %2, ptr %d, align 8, !dbg !248
  %d1 = load i64, ptr %d, align 8, !dbg !250
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !250
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !250
  %r.nat = ptrtoint ptr %call to i64, !dbg !250
  %ret_name = alloca i64, align 8, !dbg !250
  store i64 %r.nat, ptr %ret_name, align 8, !dbg !250
    #dbg_declare(ptr %ret_name, !241, !DIExpression(), !251)
  %typed_ret = alloca i64, align 8, !dbg !252
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !252
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !252
  store i64 %fget, ptr %typed_ret, align 8, !dbg !252
    #dbg_declare(ptr %typed_ret, !242, !DIExpression(), !253)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !252
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !252
  %strne = zext i1 %strne.cmp to i64, !dbg !252
  %cond = trunc i64 %strne to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !254
  %call4 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx3, i64 %r.nat), !dbg !254
  store i64 %call4, ptr %typed_ret, align 8, !dbg !254
  br label %merge, !dbg !254

else:                                             ; preds = %entry
  br label %merge, !dbg !254

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !254
  %d5 = load i64, ptr %d, align 8, !dbg !255
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !255
  %fget7 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr6), !dbg !255
  %params = alloca i64, align 8, !dbg !255
  store i64 %fget7, ptr %params, align 8, !dbg !255
    #dbg_declare(ptr %params, !243, !DIExpression(), !256)
  %call8 = call i64 @List.len(i64 %fget7), !dbg !257
  %pc = alloca i64, align 8, !dbg !257
  store i64 %call8, ptr %pc, align 8, !dbg !257
    #dbg_declare(ptr %pc, !244, !DIExpression(), !258)
  %typed_params = alloca i64, align 8, !dbg !259
  %call9 = call i64 @List.new(), !dbg !259
  store i64 %call9, ptr %typed_params, align 8, !dbg !259
    #dbg_declare(ptr %typed_params, !245, !DIExpression(), !260)
  %pi = alloca i64, align 8, !dbg !261
  store i64 0, ptr %pi, align 8, !dbg !261
  br label %for.cond, !dbg !261

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !261
  %cmp = icmp slt i64 %i, %call8, !dbg !261
  br i1 %cmp, label %for.body, label %for.end, !dbg !261

for.body:                                         ; preds = %for.cond
  %pi10 = load i64, ptr %pi, align 8, !dbg !262
  %idx = call i64 @List.__index(i64 %fget7, i64 %pi10), !dbg !262
  %call11 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !262
  %pte = alloca i64, align 8, !dbg !262
  store i64 %call11, ptr %pte, align 8, !dbg !262
    #dbg_declare(ptr %pte, !246, !DIExpression(), !263)
  %typed_params12 = load i64, ptr %typed_params, align 8, !dbg !262
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !262
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !262
  %a.ptr15 = inttoptr i64 %call11 to ptr, !dbg !262
  %call16 = call i64 @resolve_type_expr_to_llvm(ptr %a.ptr14, ptr %a.ptr15), !dbg !262
  %call17 = call i64 @List.push(i64 %typed_params12, i64 %call16), !dbg !262
  br label %for.inc, !dbg !262

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %pi, align 8, !dbg !262
  %i.next = add i64 %i.cur, 1, !dbg !262
  store i64 %i.next, ptr %pi, align 8, !dbg !262
  br label %for.cond, !dbg !262

for.end:                                          ; preds = %for.cond
  %typed_fn_ty = alloca i64, align 8, !dbg !264
  %typed_ret18 = load i64, ptr %typed_ret, align 8, !dbg !264
  %call19 = call i64 @vela_make_fn_type_typed(i64 %typed_ret18, i64 0, i64 0), !dbg !264
  store i64 %call19, ptr %typed_fn_ty, align 8, !dbg !264
    #dbg_declare(ptr %typed_fn_ty, !247, !DIExpression(), !265)
  %gt = icmp sgt i64 %call8, 0, !dbg !264
  %gt.i64 = zext i1 %gt to i64, !dbg !264
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !264
  br i1 %cond20, label %then21, label %else22, !dbg !264

then21:                                           ; preds = %for.end
  %typed_ret24 = load i64, ptr %typed_ret, align 8, !dbg !266
  %typed_params25 = load i64, ptr %typed_params, align 8, !dbg !266
  %call26 = call i64 @vela_make_fn_type_typed(i64 %typed_ret24, i64 %typed_params25, i64 0), !dbg !266
  store i64 %call26, ptr %typed_fn_ty, align 8, !dbg !266
  br label %merge23, !dbg !266

else22:                                           ; preds = %for.end
  br label %merge23, !dbg !266

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !266
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !266
  %fn_name29 = load ptr, ptr %fn_name, align 8, !dbg !266
  %v.i64 = ptrtoint ptr %fn_name29 to i64, !dbg !266
  %typed_fn_ty30 = load i64, ptr %typed_fn_ty, align 8, !dbg !266
  %call31 = call i64 @CodegenCtx.register_fn_type(i64 %ctx28, i64 %v.i64, i64 %typed_fn_ty30), !dbg !266
  ret void, !dbg !266
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

define internal i64 @make_fn_type_all_i64(ptr %0, i64 %1, i64 %2) !dbg !249 {
entry:
  %ctx = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %ctx, align 8, !dbg !267
  %ret = alloca i64, align 8, !dbg !267
  store i64 %1, ptr %ret, align 8, !dbg !267
  %count = alloca i64, align 8, !dbg !267
  store i64 %2, ptr %count, align 8, !dbg !267
  %ret1 = load i64, ptr %ret, align 8, !dbg !248
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !248
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !248
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !248
  %count3 = load i64, ptr %count, align 8, !dbg !248
  %call4 = call i64 @vela_make_fn_type_i64(i64 %ret1, i64 %call, i64 %count3, i64 0), !dbg !248
  ret i64 %call4, !dbg !248
}

declare i64 @FnDecl.__field_get_is_pub(i64)

declare i64 @FnDecl.__field_get_has_body(i64)

define internal void @apply_fn_annotations(ptr %0, i64 %1, ptr %2) !dbg !269 {
entry:
  %ctx = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %ctx, align 8, !dbg !215
  %fn_val = alloca i64, align 8, !dbg !215
  store i64 %1, ptr %fn_val, align 8, !dbg !215
  %d = alloca ptr, align 8, !dbg !215
  store ptr %2, ptr %d, align 8, !dbg !215
  %d1 = load i64, ptr %d, align 8, !dbg !275
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !275
  %fget = call i64 @FnDecl.__field_get_annotations(ptr %xm.ptr), !dbg !275
  %anns = alloca i64, align 8, !dbg !275
  store i64 %fget, ptr %anns, align 8, !dbg !275
    #dbg_declare(ptr %anns, !271, !DIExpression(), !276)
  %call = call i64 @List.len(i64 %fget), !dbg !277
  %ann_count = alloca i64, align 8, !dbg !277
  store i64 %call, ptr %ann_count, align 8, !dbg !277
    #dbg_declare(ptr %ann_count, !272, !DIExpression(), !278)
  %eq = icmp eq i64 %call, 0, !dbg !277
  %eq.i64 = zext i1 %eq to i64, !dbg !277
  %cond = trunc i64 %eq.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  ret void, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %ai = alloca i64, align 8, !dbg !280
  store i64 0, ptr %ai, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !280
  %cmp = icmp slt i64 %i, %call, !dbg !280
  br i1 %cmp, label %for.body, label %for.end, !dbg !280

for.body:                                         ; preds = %for.cond
  %ai2 = load i64, ptr %ai, align 8, !dbg !281
  %idx = call i64 @List.__index(i64 %fget, i64 %ai2), !dbg !281
  %ann = alloca i64, align 8, !dbg !281
  store i64 %idx, ptr %ann, align 8, !dbg !281
    #dbg_declare(ptr %ann, !273, !DIExpression(), !282)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !281
  %call3 = call i1 @__decl_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %p.nat = zext i1 %call3 to i64, !dbg !281
  %cond4 = trunc i64 %p.nat to i1, !dbg !281
  br i1 %cond4, label %then5, label %else6, !dbg !281

for.inc:                                          ; preds = %merge7
  %i.cur = load i64, ptr %ai, align 8, !dbg !283
  %i.next = add i64 %i.cur, 1, !dbg !283
  store i64 %i.next, ptr %ai, align 8, !dbg !283
  br label %for.cond, !dbg !283

for.end:                                          ; preds = %for.cond
  ret void, !dbg !283

then5:                                            ; preds = %for.body
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !281
  %fget10 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr9), !dbg !281
  %fn_val11 = load i64, ptr %fn_val, align 8, !dbg !281
  call void @vela_fn_add_naked(i64 %fget10, i64 %fn_val11), !dbg !281
  br label %merge7, !dbg !281

else6:                                            ; preds = %for.body
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !281
  %call13 = call i1 @__decl_str_eq(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %p.nat14 = zext i1 %call13 to i64, !dbg !281
  %cond15 = trunc i64 %p.nat14 to i1, !dbg !281
  br i1 %cond15, label %then16, label %else17, !dbg !281

merge7:                                           ; preds = %merge18, %then5
  %ifval66 = phi i64 [ 0, %then5 ], [ %ifval65, %merge18 ], !dbg !283
  br label %for.inc, !dbg !283

then16:                                           ; preds = %else6
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !281
  %fget21 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr20), !dbg !281
  %fn_val22 = load i64, ptr %fn_val, align 8, !dbg !281
  call void @vela_fn_add_entry_attrs(i64 %fget21, i64 %fn_val22), !dbg !281
  br label %merge18, !dbg !281

else17:                                           ; preds = %else6
  %a.ptr23 = inttoptr i64 %idx to ptr, !dbg !281
  %call24 = call i1 @__decl_str_eq(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %p.nat25 = zext i1 %call24 to i64, !dbg !281
  %cond26 = trunc i64 %p.nat25 to i1, !dbg !281
  br i1 %cond26, label %then27, label %else28, !dbg !281

merge18:                                          ; preds = %merge29, %then16
  %ifval65 = phi i64 [ 0, %then16 ], [ %ifval64, %merge29 ], !dbg !283
  br label %merge7, !dbg !283

then27:                                           ; preds = %else17
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !281
  %fget32 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr31), !dbg !281
  %fn_val33 = load i64, ptr %fn_val, align 8, !dbg !281
  call void @vela_fn_add_isr_attrs(i64 %fget32, i64 %fn_val33), !dbg !281
  br label %merge29, !dbg !281

else28:                                           ; preds = %else17
  %a.ptr34 = inttoptr i64 %idx to ptr, !dbg !281
  %call35 = call i1 @__decl_str_eq(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %p.nat36 = zext i1 %call35 to i64, !dbg !281
  %cond37 = trunc i64 %p.nat36 to i1, !dbg !281
  br i1 %cond37, label %then38, label %else39, !dbg !281

merge29:                                          ; preds = %merge40, %then27
  %ifval64 = phi i64 [ 0, %then27 ], [ %ifval63, %merge40 ], !dbg !283
  br label %merge18, !dbg !283

then38:                                           ; preds = %else28
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !281
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !281
  %fget43 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr42), !dbg !281
  %fn_val44 = load i64, ptr %fn_val, align 8, !dbg !281
  call void @vela_fn_add_stackless(i64 %fget43, i64 %fn_val44), !dbg !281
  br label %merge40, !dbg !281

else39:                                           ; preds = %else28
  %a.ptr45 = inttoptr i64 %idx to ptr, !dbg !281
  %call46 = call i1 @__decl_str_starts_with(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !281
  %p.nat47 = zext i1 %call46 to i64, !dbg !281
  %cond48 = trunc i64 %p.nat47 to i1, !dbg !281
  br i1 %cond48, label %then49, label %else50, !dbg !281

merge40:                                          ; preds = %merge51, %then38
  %ifval63 = phi i64 [ 0, %then38 ], [ %ifval62, %merge51 ], !dbg !283
  br label %merge29, !dbg !283

then49:                                           ; preds = %else39
  %a.ptr52 = inttoptr i64 %idx to ptr, !dbg !283
  %call53 = call ptr @__decl_str_after_colon(ptr %a.ptr52), !dbg !283
  %r.nat = ptrtoint ptr %call53 to i64, !dbg !283
  %section = alloca i64, align 8, !dbg !283
  store i64 %r.nat, ptr %section, align 8, !dbg !283
    #dbg_declare(ptr %section, !274, !DIExpression(), !284)
  %a.ptr54 = inttoptr i64 %r.nat to ptr, !dbg !283
  %call55 = call i64 @strlen(ptr %a.ptr54), !dbg !283
  %gt = icmp sgt i64 %call55, 0, !dbg !283
  %gt.i64 = zext i1 %gt to i64, !dbg !283
  %cond56 = trunc i64 %gt.i64 to i1, !dbg !283
  br i1 %cond56, label %then57, label %else58, !dbg !283

else50:                                           ; preds = %else39
  br label %merge51, !dbg !283

merge51:                                          ; preds = %else50, %merge59
  %ifval62 = phi i64 [ %ifval, %merge59 ], [ 0, %else50 ], !dbg !283
  br label %merge40, !dbg !283

then57:                                           ; preds = %then49
  %fn_val60 = load i64, ptr %fn_val, align 8, !dbg !283
  %a.ptr61 = inttoptr i64 %r.nat to ptr, !dbg !283
  call void @vela_fn_set_section(i64 %fn_val60, ptr %a.ptr61), !dbg !283
  br label %merge59, !dbg !283

else58:                                           ; preds = %then49
  br label %merge59, !dbg !283

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !283
  br label %merge51, !dbg !283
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

define internal i1 @__decl_str_eq(ptr %0, ptr %1) !dbg !285 {
entry:
  %a = alloca ptr, align 8, !dbg !283
  store ptr %0, ptr %a, align 8, !dbg !283
  %b = alloca ptr, align 8, !dbg !283
  store ptr %1, ptr %b, align 8, !dbg !283
  %a1 = load ptr, ptr %a, align 8, !dbg !283
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !283
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !283
  %call = call i64 @strlen(ptr %a.ptr), !dbg !283
  %b2 = load ptr, ptr %b, align 8, !dbg !283
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !283
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !283
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !283
  %ne = icmp ne i64 %call, %call5, !dbg !283
  %ne.i64 = zext i1 %ne to i64, !dbg !283
  %cond = trunc i64 %ne.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i1 false, !dbg !286

else:                                             ; preds = %entry
  br label %merge, !dbg !286

merge:                                            ; preds = %else
  %a6 = load ptr, ptr %a, align 8, !dbg !287
  %v.i647 = ptrtoint ptr %a6 to i64, !dbg !287
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !287
  %call9 = call i64 @strlen(ptr %a.ptr8), !dbg !287
  %i = alloca i64, align 8, !dbg !287
  store i64 0, ptr %i, align 8, !dbg !287
  br label %for.cond, !dbg !287

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !287
  %cmp = icmp slt i64 %i10, %call9, !dbg !287
  br i1 %cmp, label %for.body, label %for.end, !dbg !287

for.body:                                         ; preds = %for.cond
  %a11 = load ptr, ptr %a, align 8, !dbg !287
  %v.i6412 = ptrtoint ptr %a11 to i64, !dbg !287
  %i13 = load i64, ptr %i, align 8, !dbg !287
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !287
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %i13), !dbg !287
  %b16 = load ptr, ptr %b, align 8, !dbg !287
  %v.i6417 = ptrtoint ptr %b16 to i64, !dbg !287
  %i18 = load i64, ptr %i, align 8, !dbg !287
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !287
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %i18), !dbg !287
  %ne21 = icmp ne i64 %call15, %call20, !dbg !287
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !287
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !287
  br i1 %cond23, label %then24, label %else25, !dbg !287

for.inc:                                          ; preds = %merge26
  %i.cur = load i64, ptr %i, align 8, !dbg !288
  %i.next = add i64 %i.cur, 1, !dbg !288
  store i64 %i.next, ptr %i, align 8, !dbg !288
  br label %for.cond, !dbg !288

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !289

then24:                                           ; preds = %for.body
  ret i1 false, !dbg !288

else25:                                           ; preds = %for.body
  br label %merge26, !dbg !288

merge26:                                          ; preds = %else25
  br label %for.inc, !dbg !288
}

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

define ptr @resolve_param_type_name(ptr %0) !dbg !290 {
entry:
  %te = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %te, align 8, !dbg !234
  %te1 = load ptr, ptr %te, align 8, !dbg !234
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !234
  %match.res = alloca i64, align 8, !dbg !234
  store i64 0, ptr %match.res, align 8, !dbg !234
  %is.null = icmp eq i64 %v.i64, 0, !dbg !234
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !234

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !234
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !234
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !234
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !234
  br label %tag.done, !dbg !234

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !234
  br label %tag.done, !dbg !234

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !234
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !234
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !234
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !234
  %ctag = zext i8 %ctag.i8 to i64, !dbg !234
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !234
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !234

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !293
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !294

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !234
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !234
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !234
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !295
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !295
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !295
  ret ptr %ret.ptr, !dbg !295

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Ref(), !dbg !295
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !295
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !295
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !295
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !295
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !295

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !295
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !295
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !295
  %call = call i64 @RefTypeExpr.__field_get_elem(i64 %payload11), !dbg !296
  %inner = alloca i64, align 8, !dbg !296
  store i64 %call, ptr %inner, align 8, !dbg !296
    #dbg_declare(ptr %inner, !292, !DIExpression(), !297)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !298
  %call12 = call ptr @resolve_param_type_name(ptr %a.ptr), !dbg !298
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !298
  %ret.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !298
  ret ptr %ret.ptr13, !dbg !298

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @TypeExpr.Generic(), !dbg !298
  %ctag.ptr16 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !298
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !298
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !298
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !298
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !298

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !298
  %pay.ptr22 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr221, i32 0, i32 1, !dbg !298
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !298
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !299
  %fget25 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr24), !dbg !299
  %ret.ptr26 = inttoptr i64 %fget25 to ptr, !dbg !299
  ret ptr %ret.ptr26, !dbg !299

match.next20:                                     ; preds = %match.next8
  br label %match.arm27, !dbg !299

match.arm27:                                      ; preds = %match.next20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !293
}

define internal ptr @resolve_param_type_for_abi(ptr %0) !dbg !268 {
entry:
  %te = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %te, align 8, !dbg !300
  %te1 = load ptr, ptr %te, align 8, !dbg !300
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !300
  %match.res = alloca i64, align 8, !dbg !300
  store i64 0, ptr %match.res, align 8, !dbg !300
  %is.null = icmp eq i64 %v.i64, 0, !dbg !300
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !300

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !300
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !300
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !300
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !300
  br label %tag.done, !dbg !300

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !300
  br label %tag.done, !dbg !300

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !300
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !300
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !300
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !300
  %ctag = zext i8 %ctag.i8 to i64, !dbg !300
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !300
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !300

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !302
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !267

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !300
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !300
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !300
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !303

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Named(), !dbg !303
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !303
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !303
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !303
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !303
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !303

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !303
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !303
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !303
  %xm.ptr = inttoptr i64 %payload11 to ptr, !dbg !304
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !304
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !304
  ret ptr %ret.ptr, !dbg !304

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @TypeExpr.Generic(), !dbg !304
  %ctag.ptr14 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !304
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !304
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !304
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !304
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !304

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !304
  %pay.ptr20 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr219, i32 0, i32 1, !dbg !304
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !304
  %xm.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !305
  %fget23 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr22), !dbg !305
  %ret.ptr24 = inttoptr i64 %fget23 to ptr, !dbg !305
  ret ptr %ret.ptr24, !dbg !305

match.next18:                                     ; preds = %match.next8
  br label %match.arm25, !dbg !305

match.arm25:                                      ; preds = %match.next18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !302
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @FnDecl.__field_get_body_block(i64)

define i64 @codegen_block(ptr %0, ptr %1) !dbg !306 {
entry:
  %ctx = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %ctx, align 8, !dbg !155
  %block = alloca ptr, align 8, !dbg !155
  store ptr %1, ptr %block, align 8, !dbg !155
  %last_val = alloca i64, align 8, !dbg !312
  store i64 0, ptr %last_val, align 8, !dbg !312
    #dbg_declare(ptr %last_val, !308, !DIExpression(), !313)
  %block1 = load i64, ptr %block, align 8, !dbg !314
  %xm.ptr = inttoptr i64 %block1 to ptr, !dbg !314
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !314
  %stmts = alloca i64, align 8, !dbg !314
  store i64 %fget, ptr %stmts, align 8, !dbg !314
    #dbg_declare(ptr %stmts, !309, !DIExpression(), !315)
  %call = call i64 @List.len(i64 %fget), !dbg !316
  %stmt_count = alloca i64, align 8, !dbg !316
  store i64 %call, ptr %stmt_count, align 8, !dbg !316
    #dbg_declare(ptr %stmt_count, !310, !DIExpression(), !317)
  %si = alloca i64, align 8, !dbg !318
  store i64 0, ptr %si, align 8, !dbg !318
  br label %for.cond, !dbg !318

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !318
  %cmp = icmp slt i64 %i, %call, !dbg !318
  br i1 %cmp, label %for.body, label %for.end, !dbg !318

for.body:                                         ; preds = %for.cond
  %si2 = load i64, ptr %si, align 8, !dbg !319
  %idx = call i64 @List.__index(i64 %fget, i64 %si2), !dbg !319
  %stmt = alloca i64, align 8, !dbg !319
  store i64 %idx, ptr %stmt, align 8, !dbg !319
    #dbg_declare(ptr %stmt, !311, !DIExpression(), !320)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !321
  %call4 = call i64 @codegen_stmt(i64 %ctx3, i64 %idx), !dbg !321
  store i64 %call4, ptr %last_val, align 8, !dbg !321
  br label %for.inc, !dbg !321

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !321
  %i.next = add i64 %i.cur, 1, !dbg !321
  store i64 %i.next, ptr %si, align 8, !dbg !321
  br label %for.cond, !dbg !321

for.end:                                          ; preds = %for.cond
  %last_val5 = load i64, ptr %last_val, align 8, !dbg !322
  ret i64 %last_val5, !dbg !322
}

define internal i1 @block_has_terminator(ptr %0) !dbg !201 {
entry:
  %ctx = alloca ptr, align 8, !dbg !322
  store ptr %0, ptr %ctx, align 8, !dbg !322
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !323
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !323
  %call = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !323
  %bb = alloca i64, align 8, !dbg !323
  store i64 %call, ptr %bb, align 8, !dbg !323
    #dbg_declare(ptr %bb, !203, !DIExpression(), !324)
  %eq = icmp eq i64 %call, 0, !dbg !323
  %eq.i64 = zext i1 %eq to i64, !dbg !323
  %cond = trunc i64 %eq.i64 to i1, !dbg !323
  br i1 %cond, label %then, label %else, !dbg !323

then:                                             ; preds = %entry
  ret i1 false, !dbg !325

else:                                             ; preds = %entry
  br label %merge, !dbg !325

merge:                                            ; preds = %else
  %call2 = call i64 @LLVMGetBasicBlockTerminator(i64 %call), !dbg !326
  %term = alloca i64, align 8, !dbg !326
  store i64 %call2, ptr %term, align 8, !dbg !326
    #dbg_declare(ptr %term, !204, !DIExpression(), !327)
  %ne = icmp ne i64 %call2, 0, !dbg !200
  %ne.i64 = zext i1 %ne to i64, !dbg !200
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !200
  ret i1 %r.i1, !dbg !200
}

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @FnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.Generic()

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @Option.None()

declare i64 @RefTypeExpr.__field_get_elem(i64)

define internal i64 @resolve_type_expr_to_llvm(ptr %0, ptr %1) !dbg !301 {
entry:
  %ctx = alloca ptr, align 8, !dbg !294
  store ptr %0, ptr %ctx, align 8, !dbg !294
  %te = alloca ptr, align 8, !dbg !294
  store ptr %1, ptr %te, align 8, !dbg !294
  %te1 = load ptr, ptr %te, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !294
  %match.res = alloca i64, align 8, !dbg !294
  store i64 0, ptr %match.res, align 8, !dbg !294
  %is.null = icmp eq i64 %v.i64, 0, !dbg !294
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !294

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !294
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !294
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !294
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !294
  br label %tag.done, !dbg !294

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !294
  br label %tag.done, !dbg !294

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !294
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !294
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !294
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !294
  %ctag = zext i8 %ctag.i8 to i64, !dbg !294
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !294
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !294

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !328
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !300
  %a.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !300
  %call39 = call i64 @codegen_target_ty_size(ptr %a.ptr38), !dbg !300
  ret i64 %call39, !dbg !300

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !294
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !294
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !294
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !329
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !329
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !329
  ret i64 %fget, !dbg !329

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @TypeExpr.Generic(), !dbg !329
  %ctag.ptr5 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !329
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !329
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !329
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !329
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !329

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !329
  %pay.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr210, i32 0, i32 1, !dbg !329
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !329
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !330
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !330
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !330
  ret i64 %fget15, !dbg !330

match.next9:                                      ; preds = %match.next
  %ctor.ptr17 = call ptr @TypeExpr.Named(), !dbg !330
  %ctag.ptr18 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !330
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !330
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !330
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !330
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !330

match.arm16:                                      ; preds = %match.next9
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !330
  %pay.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !330
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !330
  %xm.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !330
  %fget27 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr26), !dbg !330
  %streq = call i64 @str_eq(i64 %fget27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !330
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !330
  %strne = zext i1 %strne.cmp to i64, !dbg !330
  %cond = trunc i64 %strne to i1, !dbg !330
  br i1 %cond, label %then, label %else, !dbg !330

match.next22:                                     ; preds = %match.next9
  br label %match.arm33, !dbg !331

then:                                             ; preds = %match.arm16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !332
  %xm.ptr29 = inttoptr i64 %payload25 to ptr, !dbg !332
  %fget30 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !332
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx28, i64 %fget30), !dbg !332
  ret i64 %call, !dbg !332

else:                                             ; preds = %match.arm16
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !331
  %a.ptr = inttoptr i64 %ctx31 to ptr, !dbg !331
  %call32 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !331
  ret i64 %call32, !dbg !331

match.arm33:                                      ; preds = %match.next22
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !328
  %a.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !328
  %call36 = call i64 @codegen_target_ty_size(ptr %a.ptr35), !dbg !328
  ret i64 %call36, !dbg !328
}

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define void @pre_register_fn_types(ptr %0, ptr %1) !dbg !333 {
entry:
  %ctx = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %ctx, align 8, !dbg !266
  %decls = alloca ptr, align 8, !dbg !266
  store ptr %1, ptr %decls, align 8, !dbg !266
  %call = call i64 @abi_is_typed(), !dbg !266
  %eq = icmp eq i64 %call, 0, !dbg !266
  %eq.i64 = zext i1 %eq to i64, !dbg !266
  %cond = trunc i64 %eq.i64 to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

then:                                             ; preds = %entry
  ret void, !dbg !346

else:                                             ; preds = %entry
  br label %merge, !dbg !346

merge:                                            ; preds = %else
  %decls1 = load i64, ptr %decls, align 8, !dbg !347
  %call2 = call i64 @List.len(i64 %decls1), !dbg !347
  %n = alloca i64, align 8, !dbg !347
  store i64 %call2, ptr %n, align 8, !dbg !347
    #dbg_declare(ptr %n, !335, !DIExpression(), !348)
  %i = alloca i64, align 8, !dbg !349
  store i64 0, ptr %i, align 8, !dbg !349
  br label %for.cond, !dbg !349

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !349
  %cmp = icmp slt i64 %i3, %call2, !dbg !349
  br i1 %cmp, label %for.body, label %for.end, !dbg !349

for.body:                                         ; preds = %for.cond
  %decls4 = load i64, ptr %decls, align 8, !dbg !350
  %i5 = load i64, ptr %i, align 8, !dbg !350
  %idx = call i64 @List.__index(i64 %decls4, i64 %i5), !dbg !350
  %decl = alloca i64, align 8, !dbg !350
  store i64 %idx, ptr %decl, align 8, !dbg !350
    #dbg_declare(ptr %decl, !336, !DIExpression(), !351)
  %match.res = alloca i64, align 8, !dbg !350
  store i64 0, ptr %match.res, align 8, !dbg !350
  %is.null = icmp eq i64 %idx, 0, !dbg !350
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !350

for.inc:                                          ; preds = %match.end
  %i.cur97 = load i64, ptr %i, align 8, !dbg !352
  %i.next98 = add i64 %i.cur97, 1, !dbg !352
  store i64 %i.next98, ptr %i, align 8, !dbg !352
  br label %for.cond, !dbg !352

for.end:                                          ; preds = %for.cond
  ret void, !dbg !352

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !350
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !350
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !350
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !350
  br label %tag.done, !dbg !350

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !350
  br label %tag.done, !dbg !350

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !350
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !350
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !350
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !350
  %ctag = zext i8 %ctag.i8 to i64, !dbg !350
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !350
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !350

match.end:                                        ; preds = %match.arm96, %for.end74, %for.end39, %merge12
  %match.val = load i64, ptr %match.res, align 8, !dbg !352
  br label %for.inc, !dbg !352

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !350
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !350
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !350
  %fn_name = alloca i64, align 8, !dbg !353
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !353
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !353
  store i64 %fget, ptr %fn_name, align 8, !dbg !353
    #dbg_declare(ptr %fn_name, !337, !DIExpression(), !354)
  %fn_name6 = load i64, ptr %fn_name, align 8, !dbg !353
  %streq = call i64 @str_eq(i64 %fn_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !353
  %and.l = trunc i64 %streq to i1, !dbg !353
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !353

match.next:                                       ; preds = %tag.done
  %ctor.ptr24 = call ptr @Decl.Impl(), !dbg !355
  %ctag.ptr25 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr24, i32 0, i32 0, !dbg !355
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !355
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !355
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !355
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !355

and.rhs:                                          ; preds = %match.arm
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !353
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !353
  %call8 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr), !dbg !353
  %p.nat = zext i1 %call8 to i64, !dbg !353
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !353
  %not = zext i1 %not.cmp to i64, !dbg !353
  %and.r = trunc i64 %not to i1, !dbg !353
  br label %and.merge, !dbg !353

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %not, %and.rhs ], !dbg !353
  %cond9 = trunc i64 %and to i1, !dbg !353
  br i1 %cond9, label %then10, label %else11, !dbg !353

then10:                                           ; preds = %and.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !355
  br label %merge12, !dbg !355

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !355

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), %then10 ], [ 0, %else11 ], !dbg !355
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !355
  %fn_name14 = load i64, ptr %fn_name, align 8, !dbg !355
  %a.ptr15 = inttoptr i64 %ctx13 to ptr, !dbg !355
  %a.ptr16 = inttoptr i64 %fn_name14 to ptr, !dbg !355
  %a.ptr17 = inttoptr i64 %payload to ptr, !dbg !355
  call void @build_and_register_typed_fn_type(ptr %a.ptr15, ptr %a.ptr16, ptr %a.ptr17), !dbg !355
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !355
  %fn_name19 = load i64, ptr %fn_name, align 8, !dbg !355
  %a.ptr20 = inttoptr i64 %ctx18 to ptr, !dbg !355
  %a.ptr21 = inttoptr i64 %fn_name19 to ptr, !dbg !355
  %a.ptr22 = inttoptr i64 %payload to ptr, !dbg !355
  call void @register_fn_param_types(ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !355
  store i64 0, ptr %match.res, align 8, !dbg !355
  br label %match.end, !dbg !355

match.arm23:                                      ; preds = %match.next
  %subj.ptr230 = inttoptr i64 %idx to ptr, !dbg !355
  %pay.ptr31 = getelementptr inbounds nuw %Decl, ptr %subj.ptr230, i32 0, i32 1, !dbg !355
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !355
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !356
  %fget34 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr33), !dbg !356
  %methods = alloca i64, align 8, !dbg !356
  store i64 %fget34, ptr %methods, align 8, !dbg !356
    #dbg_declare(ptr %methods, !338, !DIExpression(), !357)
  %call35 = call i64 @List.len(i64 %fget34), !dbg !358
  %mi = alloca i64, align 8, !dbg !358
  store i64 0, ptr %mi, align 8, !dbg !358
  br label %for.cond36, !dbg !358

match.next29:                                     ; preds = %match.next
  %ctor.ptr59 = call ptr @Decl.Struct(), !dbg !359
  %ctag.ptr60 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr59, i32 0, i32 0, !dbg !359
  %ctag.i861 = load i8, ptr %ctag.ptr60, align 1, !dbg !359
  %ctag62 = zext i8 %ctag.i861 to i64, !dbg !359
  %match.cmp63 = icmp eq i64 %tag, %ctag62, !dbg !359
  br i1 %match.cmp63, label %match.arm58, label %match.next64, !dbg !359

for.cond36:                                       ; preds = %for.inc38, %match.arm23
  %i40 = load i64, ptr %mi, align 8, !dbg !358
  %cmp41 = icmp slt i64 %i40, %call35, !dbg !358
  br i1 %cmp41, label %for.body37, label %for.end39, !dbg !358

for.body37:                                       ; preds = %for.cond36
  %mi42 = load i64, ptr %mi, align 8, !dbg !360
  %idx43 = call i64 @List.__index(i64 %fget34, i64 %mi42), !dbg !360
  %m = alloca i64, align 8, !dbg !360
  store i64 %idx43, ptr %m, align 8, !dbg !360
    #dbg_declare(ptr %m, !339, !DIExpression(), !361)
  %call44 = call i64 @FnDecl.__field_get_name(i64 %idx43), !dbg !362
  %m_name = alloca i64, align 8, !dbg !362
  store i64 %call44, ptr %m_name, align 8, !dbg !362
    #dbg_declare(ptr %m_name, !340, !DIExpression(), !363)
  %xm.ptr45 = inttoptr i64 %payload32 to ptr, !dbg !359
  %fget46 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr45), !dbg !359
  %a.ptr47 = inttoptr i64 %fget46 to ptr, !dbg !359
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !359
  %call49 = call ptr @vela_str_concat3(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr48), !dbg !359
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !359
  %method_name = alloca i64, align 8, !dbg !359
  store i64 %r.nat, ptr %method_name, align 8, !dbg !359
    #dbg_declare(ptr %method_name, !341, !DIExpression(), !364)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !359
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !359
  %a.ptr52 = inttoptr i64 %r.nat to ptr, !dbg !359
  %a.ptr53 = inttoptr i64 %idx43 to ptr, !dbg !359
  call void @build_and_register_typed_fn_type(ptr %a.ptr51, ptr %a.ptr52, ptr %a.ptr53), !dbg !359
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !359
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !359
  %a.ptr56 = inttoptr i64 %r.nat to ptr, !dbg !359
  %a.ptr57 = inttoptr i64 %idx43 to ptr, !dbg !359
  call void @register_fn_param_types(ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57), !dbg !359
  br label %for.inc38, !dbg !359

for.inc38:                                        ; preds = %for.body37
  %i.cur = load i64, ptr %mi, align 8, !dbg !359
  %i.next = add i64 %i.cur, 1, !dbg !359
  store i64 %i.next, ptr %mi, align 8, !dbg !359
  br label %for.cond36, !dbg !359

for.end39:                                        ; preds = %for.cond36
  br label %match.end, !dbg !359

match.arm58:                                      ; preds = %match.next29
  %subj.ptr265 = inttoptr i64 %idx to ptr, !dbg !359
  %pay.ptr66 = getelementptr inbounds nuw %Decl, ptr %subj.ptr265, i32 0, i32 1, !dbg !359
  %payload67 = load i64, ptr %pay.ptr66, align 8, !dbg !359
  %xm.ptr68 = inttoptr i64 %payload67 to ptr, !dbg !365
  %fget69 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr68), !dbg !365
  %smethods = alloca i64, align 8, !dbg !365
  store i64 %fget69, ptr %smethods, align 8, !dbg !365
    #dbg_declare(ptr %smethods, !342, !DIExpression(), !366)
  %call70 = call i64 @List.len(i64 %fget69), !dbg !367
  %smi = alloca i64, align 8, !dbg !367
  store i64 0, ptr %smi, align 8, !dbg !367
  br label %for.cond71, !dbg !367

match.next64:                                     ; preds = %match.next29
  br label %match.arm96, !dbg !352

for.cond71:                                       ; preds = %for.inc73, %match.arm58
  %i75 = load i64, ptr %smi, align 8, !dbg !367
  %cmp76 = icmp slt i64 %i75, %call70, !dbg !367
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !367

for.body72:                                       ; preds = %for.cond71
  %smi77 = load i64, ptr %smi, align 8, !dbg !368
  %idx78 = call i64 @List.__index(i64 %fget69, i64 %smi77), !dbg !368
  %sm = alloca i64, align 8, !dbg !368
  store i64 %idx78, ptr %sm, align 8, !dbg !368
    #dbg_declare(ptr %sm, !343, !DIExpression(), !369)
  %call79 = call i64 @FnDecl.__field_get_name(i64 %idx78), !dbg !370
  %sm_name = alloca i64, align 8, !dbg !370
  store i64 %call79, ptr %sm_name, align 8, !dbg !370
    #dbg_declare(ptr %sm_name, !344, !DIExpression(), !371)
  %xm.ptr80 = inttoptr i64 %payload67 to ptr, !dbg !352
  %fget81 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr80), !dbg !352
  %a.ptr82 = inttoptr i64 %fget81 to ptr, !dbg !352
  %a.ptr83 = inttoptr i64 %call79 to ptr, !dbg !352
  %call84 = call ptr @vela_str_concat3(ptr %a.ptr82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr %a.ptr83), !dbg !352
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !352
  %smethod_name = alloca i64, align 8, !dbg !352
  store i64 %r.nat85, ptr %smethod_name, align 8, !dbg !352
    #dbg_declare(ptr %smethod_name, !345, !DIExpression(), !372)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !352
  %a.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !352
  %a.ptr88 = inttoptr i64 %r.nat85 to ptr, !dbg !352
  %a.ptr89 = inttoptr i64 %idx78 to ptr, !dbg !352
  call void @build_and_register_typed_fn_type(ptr %a.ptr87, ptr %a.ptr88, ptr %a.ptr89), !dbg !352
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !352
  %a.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !352
  %a.ptr92 = inttoptr i64 %r.nat85 to ptr, !dbg !352
  %a.ptr93 = inttoptr i64 %idx78 to ptr, !dbg !352
  call void @register_fn_param_types(ptr %a.ptr91, ptr %a.ptr92, ptr %a.ptr93), !dbg !352
  br label %for.inc73, !dbg !352

for.inc73:                                        ; preds = %for.body72
  %i.cur94 = load i64, ptr %smi, align 8, !dbg !352
  %i.next95 = add i64 %i.cur94, 1, !dbg !352
  store i64 %i.next95, ptr %smi, align 8, !dbg !352
  br label %for.cond71, !dbg !352

for.end74:                                        ; preds = %for.cond71
  br label %match.end, !dbg !352

match.arm96:                                      ; preds = %match.next64
  br label %match.end, !dbg !352
}

define internal void @register_fn_param_types(ptr %0, ptr %1, ptr %2) !dbg !373 {
entry:
  %ctx = alloca ptr, align 8, !dbg !352
  store ptr %0, ptr %ctx, align 8, !dbg !352
  %fn_name = alloca ptr, align 8, !dbg !352
  store ptr %1, ptr %fn_name, align 8, !dbg !352
  %d = alloca ptr, align 8, !dbg !352
  store ptr %2, ptr %d, align 8, !dbg !352
  %d1 = load i64, ptr %d, align 8, !dbg !381
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !381
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !381
  %r.nat = ptrtoint ptr %call to i64, !dbg !381
  %fn_ret = alloca i64, align 8, !dbg !381
  store i64 %r.nat, ptr %fn_ret, align 8, !dbg !381
    #dbg_declare(ptr %fn_ret, !375, !DIExpression(), !382)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !381
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !381
  %strne = zext i1 %strne.cmp to i64, !dbg !381
  %cond = trunc i64 %strne to i1, !dbg !381
  br i1 %cond, label %then, label %else, !dbg !381

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !381
  %fn_name3 = load ptr, ptr %fn_name, align 8, !dbg !381
  %v.i64 = ptrtoint ptr %fn_name3 to i64, !dbg !381
  %call4 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx2, i64 %v.i64, i64 %r.nat), !dbg !381
  br label %merge, !dbg !381

else:                                             ; preds = %entry
  br label %merge, !dbg !381

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !381
  %d5 = load i64, ptr %d, align 8, !dbg !383
  %xm.ptr = inttoptr i64 %d5 to ptr, !dbg !383
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !383
  %params = alloca i64, align 8, !dbg !383
  store i64 %fget, ptr %params, align 8, !dbg !383
    #dbg_declare(ptr %params, !376, !DIExpression(), !384)
  %call6 = call i64 @List.len(i64 %fget), !dbg !385
  %pc = alloca i64, align 8, !dbg !385
  store i64 %call6, ptr %pc, align 8, !dbg !385
    #dbg_declare(ptr %pc, !377, !DIExpression(), !386)
  %pi = alloca i64, align 8, !dbg !387
  store i64 0, ptr %pi, align 8, !dbg !387
  br label %for.cond, !dbg !387

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !387
  %cmp = icmp slt i64 %i, %call6, !dbg !387
  br i1 %cmp, label %for.body, label %for.end, !dbg !387

for.body:                                         ; preds = %for.cond
  %pi7 = load i64, ptr %pi, align 8, !dbg !388
  %idx = call i64 @List.__index(i64 %fget, i64 %pi7), !dbg !388
  %call8 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !388
  %pte = alloca i64, align 8, !dbg !388
  store i64 %call8, ptr %pte, align 8, !dbg !388
    #dbg_declare(ptr %pte, !378, !DIExpression(), !389)
  %a.ptr9 = inttoptr i64 %call8 to ptr, !dbg !390
  %call10 = call ptr @resolve_param_type_for_abi(ptr %a.ptr9), !dbg !390
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !390
  %pname = alloca i64, align 8, !dbg !390
  store i64 %r.nat11, ptr %pname, align 8, !dbg !390
    #dbg_declare(ptr %pname, !379, !DIExpression(), !391)
  %streq12 = call i64 @str_eq(i64 %r.nat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !390
  %strne.cmp13 = icmp eq i64 %streq12, 0, !dbg !390
  %strne14 = zext i1 %strne.cmp13 to i64, !dbg !390
  %cond15 = trunc i64 %strne14 to i1, !dbg !390
  br i1 %cond15, label %then16, label %else17, !dbg !390

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %pi, align 8, !dbg !392
  %i.next = add i64 %i.cur, 1, !dbg !392
  store i64 %i.next, ptr %pi, align 8, !dbg !392
  br label %for.cond, !dbg !392

for.end:                                          ; preds = %for.cond
  ret void, !dbg !392

then16:                                           ; preds = %for.body
  %fn_name19 = load ptr, ptr %fn_name, align 8, !dbg !392
  %v.i6420 = ptrtoint ptr %fn_name19 to i64, !dbg !392
  %pi21 = load i64, ptr %pi, align 8, !dbg !392
  %call22 = call ptr @digit_str(i64 %pi21), !dbg !392
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !392
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !392
  %a.ptr25 = inttoptr i64 %r.nat23 to ptr, !dbg !392
  %call26 = call ptr @vela_str_concat3(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25), !dbg !392
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !392
  %key = alloca i64, align 8, !dbg !392
  store i64 %r.nat27, ptr %key, align 8, !dbg !392
    #dbg_declare(ptr %key, !380, !DIExpression(), !393)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !392
  %call29 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx28, i64 %r.nat27, i64 %r.nat11), !dbg !392
  br label %merge18, !dbg !392

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !392

merge18:                                          ; preds = %else17, %then16
  %ifval30 = phi i64 [ %call29, %then16 ], [ 0, %else17 ], !dbg !392
  br label %for.inc, !dbg !392
}

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @StructDecl.__field_get_name(i64)

define ptr @digit_str(i64 %0) !dbg !146 {
entry:
  %n = alloca i64, align 8, !dbg !392
  store i64 %0, ptr %n, align 8, !dbg !392
  %n1 = load i64, ptr %n, align 8, !dbg !392
  %eq = icmp eq i64 %n1, 0, !dbg !392
  %eq.i64 = zext i1 %eq to i64, !dbg !392
  %cond = trunc i64 %eq.i64 to i1, !dbg !392
  br i1 %cond, label %then, label %else, !dbg !392

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !394

else:                                             ; preds = %entry
  br label %merge, !dbg !394

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !394
  %eq3 = icmp eq i64 %n2, 1, !dbg !394
  %eq.i644 = zext i1 %eq3 to i64, !dbg !394
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !394
  br i1 %cond5, label %then6, label %else7, !dbg !394

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !395

else7:                                            ; preds = %merge
  br label %merge8, !dbg !395

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !395
  %eq10 = icmp eq i64 %n9, 2, !dbg !395
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !395
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !395
  br i1 %cond12, label %then13, label %else14, !dbg !395

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !396

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !396

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !396
  %eq17 = icmp eq i64 %n16, 3, !dbg !396
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !396
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !396
  br i1 %cond19, label %then20, label %else21, !dbg !396

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !397

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !397

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !397
  %eq24 = icmp eq i64 %n23, 4, !dbg !397
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !397
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !397
  br i1 %cond26, label %then27, label %else28, !dbg !397

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !398

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !398

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !398
  %eq31 = icmp eq i64 %n30, 5, !dbg !398
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !398
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !398
  br i1 %cond33, label %then34, label %else35, !dbg !398

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !399

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !399

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !399
  %eq38 = icmp eq i64 %n37, 6, !dbg !399
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !399
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !399
  br i1 %cond40, label %then41, label %else42, !dbg !399

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !400

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !400

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !400
  %eq45 = icmp eq i64 %n44, 7, !dbg !400
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !400
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !400
  br i1 %cond47, label %then48, label %else49, !dbg !400

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !401

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !401

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !401
  %eq52 = icmp eq i64 %n51, 8, !dbg !401
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !401
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !401
  br i1 %cond54, label %then55, label %else56, !dbg !401

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !402

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !402

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !402
  %eq59 = icmp eq i64 %n58, 9, !dbg !402
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !402
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !402
  br i1 %cond61, label %then62, label %else63, !dbg !402

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !403

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !403

merge64:                                          ; preds = %else63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !145
}

declare i64 @CodegenCtx.__field_set_current_impl_type(i64, i64)

define void @pre_register_trait(ptr %0, ptr %1) !dbg !156 {
entry:
  %ctx = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %ctx, align 8, !dbg !153
  %d = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %d, align 8, !dbg !153
  %d1 = load i64, ptr %d, align 8, !dbg !404
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !404
  %fget = call i64 @TraitDecl.__field_get_methods(ptr %xm.ptr), !dbg !404
  %methods = alloca i64, align 8, !dbg !404
  store i64 %fget, ptr %methods, align 8, !dbg !404
    #dbg_declare(ptr %methods, !158, !DIExpression(), !405)
  %call = call i64 @List.len(i64 %fget), !dbg !406
  %n = alloca i64, align 8, !dbg !406
  store i64 %call, ptr %n, align 8, !dbg !406
    #dbg_declare(ptr %n, !159, !DIExpression(), !407)
  %i = alloca i64, align 8, !dbg !408
  store i64 0, ptr %i, align 8, !dbg !408
  br label %for.cond, !dbg !408

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !408
  %cmp = icmp slt i64 %i2, %call, !dbg !408
  br i1 %cmp, label %for.body, label %for.end, !dbg !408

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !409
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !409
  %m = alloca i64, align 8, !dbg !409
  store i64 %idx, ptr %m, align 8, !dbg !409
    #dbg_declare(ptr %m, !160, !DIExpression(), !410)
  %call4 = call i64 @List.len(i64 %idx), !dbg !155
  %param_count = alloca i64, align 8, !dbg !155
  store i64 %call4, ptr %param_count, align 8, !dbg !155
    #dbg_declare(ptr %param_count, !161, !DIExpression(), !411)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !155
  %d6 = load i64, ptr %d, align 8, !dbg !155
  %xm.ptr7 = inttoptr i64 %d6 to ptr, !dbg !155
  %fget8 = call i64 @TraitDecl.__field_get_name(ptr %xm.ptr7), !dbg !155
  %call9 = call i64 @CodegenCtx.register_trait_method(i64 %ctx5, i64 %fget8, i64 %idx, i64 %call4), !dbg !155
  br label %for.inc, !dbg !155

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !155
  %i.next = add i64 %i.cur, 1, !dbg !155
  store i64 %i.next, ptr %i, align 8, !dbg !155
  br label %for.cond, !dbg !155

for.end:                                          ; preds = %for.cond
  ret void, !dbg !155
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

define internal i1 @__decl_str_starts_with(ptr %0, ptr %1) !dbg !412 {
entry:
  %s = alloca ptr, align 8, !dbg !289
  store ptr %0, ptr %s, align 8, !dbg !289
  %prefix = alloca ptr, align 8, !dbg !289
  store ptr %1, ptr %prefix, align 8, !dbg !289
  %s1 = load ptr, ptr %s, align 8, !dbg !416
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !416
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !416
  %call = call i64 @strlen(ptr %a.ptr), !dbg !416
  %slen = alloca i64, align 8, !dbg !416
  store i64 %call, ptr %slen, align 8, !dbg !416
    #dbg_declare(ptr %slen, !414, !DIExpression(), !417)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !418
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !418
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !418
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !418
  %plen = alloca i64, align 8, !dbg !418
  store i64 %call5, ptr %plen, align 8, !dbg !418
    #dbg_declare(ptr %plen, !415, !DIExpression(), !419)
  %lt = icmp slt i64 %call, %call5, !dbg !418
  %lt.i64 = zext i1 %lt to i64, !dbg !418
  %cond = trunc i64 %lt.i64 to i1, !dbg !418
  br i1 %cond, label %then, label %else, !dbg !418

then:                                             ; preds = %entry
  ret i1 false, !dbg !420

else:                                             ; preds = %entry
  br label %merge, !dbg !420

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !421
  store i64 0, ptr %i, align 8, !dbg !421
  br label %for.cond, !dbg !421

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !421
  %cmp = icmp slt i64 %i6, %call5, !dbg !421
  br i1 %cmp, label %for.body, label %for.end, !dbg !421

for.body:                                         ; preds = %for.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !421
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !421
  %i9 = load i64, ptr %i, align 8, !dbg !421
  %a.ptr10 = inttoptr i64 %v.i648 to ptr, !dbg !421
  %call11 = call i64 @byte_at(ptr %a.ptr10, i64 %i9), !dbg !421
  %prefix12 = load ptr, ptr %prefix, align 8, !dbg !421
  %v.i6413 = ptrtoint ptr %prefix12 to i64, !dbg !421
  %i14 = load i64, ptr %i, align 8, !dbg !421
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !421
  %call16 = call i64 @byte_at(ptr %a.ptr15, i64 %i14), !dbg !421
  %ne = icmp ne i64 %call11, %call16, !dbg !421
  %ne.i64 = zext i1 %ne to i64, !dbg !421
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !421
  br i1 %cond17, label %then18, label %else19, !dbg !421

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !422
  %i.next = add i64 %i.cur, 1, !dbg !422
  store i64 %i.next, ptr %i, align 8, !dbg !422
  br label %for.cond, !dbg !422

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !423

then18:                                           ; preds = %for.body
  ret i1 false, !dbg !422

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !422

merge20:                                          ; preds = %else19
  br label %for.inc, !dbg !422
}

define internal ptr @__decl_str_after_colon(ptr %0) !dbg !424 {
entry:
  %s = alloca ptr, align 8, !dbg !423
  store ptr %0, ptr %s, align 8, !dbg !423
  %s1 = load ptr, ptr %s, align 8, !dbg !427
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !427
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !427
  %call = call i64 @strlen(ptr %a.ptr), !dbg !427
  %slen = alloca i64, align 8, !dbg !427
  store i64 %call, ptr %slen, align 8, !dbg !427
    #dbg_declare(ptr %slen, !426, !DIExpression(), !428)
  %i = alloca i64, align 8, !dbg !429
  store i64 0, ptr %i, align 8, !dbg !429
  br label %for.cond, !dbg !429

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !429
  %cmp = icmp slt i64 %i2, %call, !dbg !429
  br i1 %cmp, label %for.body, label %for.end, !dbg !429

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !429
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !429
  %i5 = load i64, ptr %i, align 8, !dbg !429
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !429
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %i5), !dbg !429
  %eq = icmp eq i64 %call7, 58, !dbg !429
  %eq.i64 = zext i1 %eq to i64, !dbg !429
  %cond = trunc i64 %eq.i64 to i1, !dbg !429
  br i1 %cond, label %then, label %else, !dbg !429

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !430
  %i.next = add i64 %i.cur, 1, !dbg !430
  store i64 %i.next, ptr %i, align 8, !dbg !430
  br label %for.cond, !dbg !430

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !431

then:                                             ; preds = %for.body
  %s8 = load ptr, ptr %s, align 8, !dbg !430
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !430
  %i10 = load i64, ptr %i, align 8, !dbg !430
  %add = add i64 %i10, 1, !dbg !430
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !430
  %call12 = call ptr @__vela_substr_after(ptr %a.ptr11, i64 %add), !dbg !430
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !430
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !430
  ret ptr %ret.ptr, !dbg !430

else:                                             ; preds = %for.body
  br label %merge, !dbg !430

merge:                                            ; preds = %else
  br label %for.inc, !dbg !430
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_decl", linkageName: "codegen_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "idx", scope: !2, file: !1, line: 123, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 123, column: 17, scope: !2)
!9 = !DILocation(line: 113, column: 53, scope: !2)
!10 = !DILocation(line: 123, scope: !2)
!11 = distinct !DISubprogram(name: "codegen_fn_decl", linkageName: "codegen_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46}
!13 = !DILocalVariable(name: "params", scope: !11, file: !1, line: 209, type: !7)
!14 = !DILocalVariable(name: "param_count", scope: !11, file: !1, line: 210, type: !7)
!15 = !DILocalVariable(name: "fn_name", scope: !11, file: !1, line: 213, type: !7)
!16 = !DILocalVariable(name: "fn_ret", scope: !11, file: !1, line: 225, type: !7)
!17 = !DILocalVariable(name: "fn_ty", scope: !11, file: !1, line: 234, type: !7)
!18 = !DILocalVariable(name: "use_typed", scope: !11, file: !1, line: 235, type: !7)
!19 = !DILocalVariable(name: "typed_fn_ty", scope: !11, file: !1, line: 237, type: !7)
!20 = !DILocalVariable(name: "existing", scope: !11, file: !1, line: 249, type: !7)
!21 = !DILocalVariable(name: "fn_val", scope: !11, file: !1, line: 250, type: !7)
!22 = !DILocalVariable(name: "prev_di_scope", scope: !11, file: !1, line: 272, type: !7)
!23 = !DILocalVariable(name: "di_sp", scope: !11, file: !1, line: 274, type: !7)
!24 = !DILocalVariable(name: "prev_fn", scope: !11, file: !1, line: 280, type: !7)
!25 = !DILocalVariable(name: "entry", scope: !11, file: !1, line: 299, type: !7)
!26 = !DILocalVariable(name: "saved_stackless", scope: !11, file: !1, line: 307, type: !7)
!27 = !DILocalVariable(name: "anns2", scope: !11, file: !1, line: 309, type: !7)
!28 = !DILocalVariable(name: "ann_count2", scope: !11, file: !1, line: 310, type: !7)
!29 = !DILocalVariable(name: "aidx", scope: !11, file: !1, line: 311, type: !7)
!30 = !DILocalVariable(name: "param_val", scope: !11, file: !1, line: 324, type: !7)
!31 = !DILocalVariable(name: "param_name", scope: !11, file: !1, line: 325, type: !7)
!32 = !DILocalVariable(name: "pte", scope: !11, file: !1, line: 326, type: !7)
!33 = !DILocalVariable(name: "param_type_name", scope: !11, file: !1, line: 327, type: !7)
!34 = !DILocalVariable(name: "param_abi_name", scope: !11, file: !1, line: 328, type: !7)
!35 = !DILocalVariable(name: "as_internal", scope: !11, file: !1, line: 332, type: !7)
!36 = !DILocalVariable(name: "alloca_ty", scope: !11, file: !1, line: 340, type: !7)
!37 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 344, type: !7)
!38 = !DILocalVariable(name: "as_internal", scope: !11, file: !1, line: 346, type: !7)
!39 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 350, type: !7)
!40 = !DILocalVariable(name: "body", scope: !11, file: !1, line: 357, type: !7)
!41 = !DILocalVariable(name: "body_result", scope: !11, file: !1, line: 358, type: !7)
!42 = !DILocalVariable(name: "ret_val", scope: !11, file: !1, line: 368, type: !7)
!43 = !DILocalVariable(name: "typed_ret", scope: !11, file: !1, line: 372, type: !7)
!44 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !11, file: !1, line: 375, type: !7)
!45 = !DILocalVariable(name: "fn_llvm_ty", scope: !11, file: !1, line: 377, type: !7)
!46 = !DILocalVariable(name: "fn_ret_llvm", scope: !11, file: !1, line: 378, type: !7)
!47 = !DILocation(line: 200, column: 5, scope: !48)
!48 = distinct !DISubprogram(name: "is_screaming_case", linkageName: "is_screaming_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DILocalVariable(name: "n", scope: !48, file: !1, line: 186, type: !7)
!51 = !DILocalVariable(name: "first", scope: !48, file: !1, line: 188, type: !7)
!52 = !DILocalVariable(name: "i", scope: !48, file: !1, line: 191, type: !7)
!53 = !DILocalVariable(name: "c", scope: !48, file: !1, line: 193, type: !7)
!54 = !DILocation(line: 209, column: 5, scope: !11)
!55 = !DILocation(line: 209, scope: !11)
!56 = !DILocation(line: 210, column: 5, scope: !11)
!57 = !DILocation(line: 210, scope: !11)
!58 = !DILocation(line: 213, column: 5, scope: !11)
!59 = !DILocation(line: 213, scope: !11)
!60 = !DILocation(line: 215, column: 17, scope: !11)
!61 = !DILocation(line: 221, column: 17, scope: !11)
!62 = !DILocation(line: 225, column: 5, scope: !11)
!63 = !DILocation(line: 225, scope: !11)
!64 = !DILocation(line: 234, column: 5, scope: !11)
!65 = !DILocation(line: 234, scope: !11)
!66 = !DILocation(line: 235, column: 5, scope: !11)
!67 = !DILocation(line: 235, scope: !11)
!68 = !DILocation(line: 237, column: 9, scope: !11)
!69 = !DILocation(line: 237, scope: !11)
!70 = !DILocation(line: 242, column: 19, scope: !11)
!71 = !DILocation(line: 245, column: 15, scope: !11)
!72 = !DILocation(line: 249, column: 5, scope: !11)
!73 = !DILocation(line: 249, scope: !11)
!74 = !DILocation(line: 250, column: 5, scope: !11)
!75 = !DILocation(line: 250, scope: !11)
!76 = !DILocation(line: 239, column: 19, scope: !11)
!77 = !DILocation(line: 240, column: 23, scope: !11)
!78 = !DILocation(line: 252, column: 16, scope: !11)
!79 = !DILocation(line: 266, column: 25, scope: !11)
!80 = !DILocation(line: 272, column: 5, scope: !11)
!81 = !DILocation(line: 272, scope: !11)
!82 = !DILocation(line: 274, column: 9, scope: !11)
!83 = !DILocation(line: 274, scope: !11)
!84 = !DILocation(line: 276, column: 22, scope: !11)
!85 = !DILocation(line: 280, column: 5, scope: !11)
!86 = !DILocation(line: 280, scope: !11)
!87 = !DILocation(line: 281, column: 20, scope: !11)
!88 = !DILocation(line: 299, column: 5, scope: !11)
!89 = !DILocation(line: 299, scope: !11)
!90 = !DILocation(line: 307, column: 5, scope: !11)
!91 = !DILocation(line: 307, scope: !11)
!92 = !DILocation(line: 309, column: 5, scope: !11)
!93 = !DILocation(line: 309, scope: !11)
!94 = !DILocation(line: 310, column: 5, scope: !11)
!95 = !DILocation(line: 310, scope: !11)
!96 = !DILocation(line: 311, column: 5, scope: !11)
!97 = !DILocation(line: 311, scope: !11)
!98 = !DILocation(line: 312, column: 5, scope: !11)
!99 = !DILocation(line: 323, column: 5, scope: !11)
!100 = !DILocation(line: 316, column: 14, scope: !11)
!101 = !DILocation(line: 324, column: 9, scope: !11)
!102 = !DILocation(line: 324, scope: !11)
!103 = !DILocation(line: 325, column: 9, scope: !11)
!104 = !DILocation(line: 325, scope: !11)
!105 = !DILocation(line: 326, column: 9, scope: !11)
!106 = !DILocation(line: 326, scope: !11)
!107 = !DILocation(line: 327, column: 9, scope: !11)
!108 = !DILocation(line: 327, scope: !11)
!109 = !DILocation(line: 328, column: 9, scope: !11)
!110 = !DILocation(line: 328, scope: !11)
!111 = !DILocation(line: 350, column: 13, scope: !11)
!112 = !DILocation(line: 357, column: 5, scope: !11)
!113 = !DILocation(line: 357, scope: !11)
!114 = !DILocation(line: 358, column: 5, scope: !11)
!115 = !DILocation(line: 358, scope: !11)
!116 = !DILocation(line: 332, column: 17, scope: !11)
!117 = !DILocation(line: 332, scope: !11)
!118 = !DILocation(line: 340, column: 13, scope: !11)
!119 = !DILocation(line: 340, scope: !11)
!120 = !DILocation(line: 350, scope: !11)
!121 = !DILocation(line: 342, column: 27, scope: !11)
!122 = !DILocation(line: 344, column: 13, scope: !11)
!123 = !DILocation(line: 344, scope: !11)
!124 = !DILocation(line: 346, column: 13, scope: !11)
!125 = !DILocation(line: 346, scope: !11)
!126 = !DILocation(line: 382, column: 31, scope: !11)
!127 = !DILocation(line: 394, column: 18, scope: !11)
!128 = !DILocation(line: 395, column: 20, scope: !11)
!129 = !DILocation(line: 368, column: 13, scope: !11)
!130 = !DILocation(line: 368, scope: !11)
!131 = !DILocation(line: 369, column: 39, scope: !11)
!132 = !DILocation(line: 372, column: 17, scope: !11)
!133 = !DILocation(line: 372, scope: !11)
!134 = !DILocation(line: 375, column: 17, scope: !11)
!135 = !DILocation(line: 375, scope: !11)
!136 = !DILocation(line: 377, column: 21, scope: !11)
!137 = !DILocation(line: 377, scope: !11)
!138 = !DILocation(line: 378, column: 21, scope: !11)
!139 = !DILocation(line: 378, scope: !11)
!140 = !DILocation(line: 379, column: 39, scope: !11)
!141 = distinct !DISubprogram(name: "codegen_impl_decl", linkageName: "codegen_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144}
!143 = !DILocalVariable(name: "methods", scope: !141, file: !1, line: 595, type: !7)
!144 = !DILocalVariable(name: "method", scope: !141, file: !1, line: 597, type: !7)
!145 = !DILocation(line: 585, column: 5, scope: !146)
!146 = distinct !DISubprogram(name: "digit_str", linkageName: "digit_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 594, column: 27, scope: !141)
!148 = !DILocation(line: 595, column: 5, scope: !141)
!149 = !DILocation(line: 595, scope: !141)
!150 = !DILocation(line: 596, column: 5, scope: !141)
!151 = !DILocation(line: 597, column: 9, scope: !141)
!152 = !DILocation(line: 597, scope: !141)
!153 = !DILocation(line: 600, column: 27, scope: !141)
!154 = distinct !DISubprogram(name: "codegen_trait_decl", linkageName: "codegen_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 614, column: 9, scope: !156)
!156 = distinct !DISubprogram(name: "pre_register_trait", linkageName: "pre_register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161}
!158 = !DILocalVariable(name: "methods", scope: !156, file: !1, line: 610, type: !7)
!159 = !DILocalVariable(name: "n", scope: !156, file: !1, line: 611, type: !7)
!160 = !DILocalVariable(name: "m", scope: !156, file: !1, line: 613, type: !7)
!161 = !DILocalVariable(name: "param_count", scope: !156, file: !1, line: 614, type: !7)
!162 = distinct !DISubprogram(name: "codegen_use_decl", linkageName: "codegen_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169, !170, !171, !172}
!164 = !DILocalVariable(name: "path", scope: !162, file: !1, line: 143, type: !7)
!165 = !DILocalVariable(name: "path_len", scope: !162, file: !1, line: 144, type: !7)
!166 = !DILocalVariable(name: "first", scope: !162, file: !1, line: 146, type: !7)
!167 = !DILocalVariable(name: "module_name", scope: !162, file: !1, line: 150, type: !7)
!168 = !DILocalVariable(name: "names", scope: !162, file: !1, line: 164, type: !7)
!169 = !DILocalVariable(name: "name_count", scope: !162, file: !1, line: 165, type: !7)
!170 = !DILocalVariable(name: "i", scope: !162, file: !1, line: 166, type: !7)
!171 = !DILocalVariable(name: "name", scope: !162, file: !1, line: 168, type: !7)
!172 = !DILocalVariable(name: "global", scope: !162, file: !1, line: 171, type: !7)
!173 = !DILocation(line: 143, column: 5, scope: !162)
!174 = !DILocation(line: 143, scope: !162)
!175 = !DILocation(line: 144, column: 5, scope: !162)
!176 = !DILocation(line: 144, scope: !162)
!177 = !DILocation(line: 145, column: 23, scope: !162)
!178 = !DILocation(line: 146, column: 5, scope: !162)
!179 = !DILocation(line: 146, scope: !162)
!180 = !DILocation(line: 150, column: 9, scope: !162)
!181 = !DILocation(line: 150, scope: !162)
!182 = !DILocation(line: 158, column: 9, scope: !162)
!183 = !DILocation(line: 164, column: 5, scope: !162)
!184 = !DILocation(line: 164, scope: !162)
!185 = !DILocation(line: 165, column: 5, scope: !162)
!186 = !DILocation(line: 165, scope: !162)
!187 = !DILocation(line: 166, column: 5, scope: !162)
!188 = !DILocation(line: 166, scope: !162)
!189 = !DILocation(line: 167, column: 5, scope: !162)
!190 = !DILocation(line: 168, column: 9, scope: !162)
!191 = !DILocation(line: 168, scope: !162)
!192 = !DILocation(line: 179, column: 11, scope: !162)
!193 = !DILocation(line: 171, column: 13, scope: !162)
!194 = !DILocation(line: 171, scope: !162)
!195 = !DILocation(line: 173, column: 24, scope: !162)
!196 = distinct !DISubprogram(name: "codegen_module_const", linkageName: "codegen_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199}
!198 = !DILocalVariable(name: "global", scope: !196, file: !1, line: 665, type: !7)
!199 = !DILocalVariable(name: "init", scope: !196, file: !1, line: 668, type: !7)
!200 = !DILocation(line: 648, column: 5, scope: !201)
!201 = distinct !DISubprogram(name: "block_has_terminator", linkageName: "block_has_terminator", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203, !204}
!203 = !DILocalVariable(name: "bb", scope: !201, file: !1, line: 645, type: !7)
!204 = !DILocalVariable(name: "term", scope: !201, file: !1, line: 647, type: !7)
!205 = !DILocation(line: 665, column: 5, scope: !196)
!206 = !DILocation(line: 665, scope: !196)
!207 = !DILocation(line: 668, column: 5, scope: !196)
!208 = !DILocation(line: 668, scope: !196)
!209 = distinct !DISubprogram(name: "codegen_module_var", linkageName: "codegen_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212}
!211 = !DILocalVariable(name: "global", scope: !209, file: !1, line: 674, type: !7)
!212 = !DILocalVariable(name: "init", scope: !209, file: !1, line: 676, type: !7)
!213 = !DILocation(line: 674, column: 5, scope: !209)
!214 = !DILocation(line: 674, scope: !209)
!215 = !DILocation(line: 676, column: 5, scope: !209)
!216 = !DILocation(line: 676, scope: !209)
!217 = !DILocation(line: 186, column: 5, scope: !48)
!218 = !DILocation(line: 186, scope: !48)
!219 = !DILocation(line: 187, column: 17, scope: !48)
!220 = !DILocation(line: 188, column: 5, scope: !48)
!221 = !DILocation(line: 188, scope: !48)
!222 = !DILocation(line: 190, column: 35, scope: !48)
!223 = !DILocation(line: 191, column: 5, scope: !48)
!224 = !DILocation(line: 191, scope: !48)
!225 = !DILocation(line: 192, column: 5, scope: !48)
!226 = !DILocation(line: 193, column: 9, scope: !48)
!227 = !DILocation(line: 193, scope: !48)
!228 = !DILocation(line: 195, column: 36, scope: !48)
!229 = !DILocation(line: 198, column: 16, scope: !48)
!230 = !DILocation(line: 196, column: 41, scope: !48)
!231 = !DILocation(line: 197, column: 29, scope: !48)
!232 = distinct !DISubprogram(name: "ret_ty_name", linkageName: "ret_ty_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!233 = !DILocation(line: 415, column: 26, scope: !232)
!234 = !DILocation(line: 417, column: 5, scope: !232)
!235 = !DILocation(line: 412, column: 24, scope: !232)
!236 = !DILocation(line: 403, column: 40, scope: !232)
!237 = !DILocation(line: 406, column: 21, scope: !232)
!238 = !DILocation(line: 410, column: 21, scope: !232)
!239 = distinct !DISubprogram(name: "build_and_register_typed_fn_type", linkageName: "build_and_register_typed_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243, !244, !245, !246, !247}
!241 = !DILocalVariable(name: "ret_name", scope: !239, file: !1, line: 485, type: !7)
!242 = !DILocalVariable(name: "typed_ret", scope: !239, file: !1, line: 488, type: !7)
!243 = !DILocalVariable(name: "params", scope: !239, file: !1, line: 493, type: !7)
!244 = !DILocalVariable(name: "pc", scope: !239, file: !1, line: 494, type: !7)
!245 = !DILocalVariable(name: "typed_params", scope: !239, file: !1, line: 495, type: !7)
!246 = !DILocalVariable(name: "pte", scope: !239, file: !1, line: 497, type: !7)
!247 = !DILocalVariable(name: "typed_fn_ty", scope: !239, file: !1, line: 501, type: !7)
!248 = !DILocation(line: 476, column: 5, scope: !249)
!249 = distinct !DISubprogram(name: "make_fn_type_all_i64", linkageName: "make_fn_type_all_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 485, column: 5, scope: !239)
!251 = !DILocation(line: 485, scope: !239)
!252 = !DILocation(line: 488, column: 5, scope: !239)
!253 = !DILocation(line: 488, scope: !239)
!254 = !DILocation(line: 490, column: 19, scope: !239)
!255 = !DILocation(line: 493, column: 5, scope: !239)
!256 = !DILocation(line: 493, scope: !239)
!257 = !DILocation(line: 494, column: 5, scope: !239)
!258 = !DILocation(line: 494, scope: !239)
!259 = !DILocation(line: 495, column: 5, scope: !239)
!260 = !DILocation(line: 495, scope: !239)
!261 = !DILocation(line: 496, column: 5, scope: !239)
!262 = !DILocation(line: 497, column: 9, scope: !239)
!263 = !DILocation(line: 497, scope: !239)
!264 = !DILocation(line: 501, column: 5, scope: !239)
!265 = !DILocation(line: 501, scope: !239)
!266 = !DILocation(line: 503, column: 21, scope: !239)
!267 = !DILocation(line: 465, column: 5, scope: !268)
!268 = distinct !DISubprogram(name: "resolve_param_type_for_abi", linkageName: "resolve_param_type_for_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = distinct !DISubprogram(name: "apply_fn_annotations", linkageName: "apply_fn_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273, !274}
!271 = !DILocalVariable(name: "anns", scope: !269, file: !1, line: 683, type: !7)
!272 = !DILocalVariable(name: "ann_count", scope: !269, file: !1, line: 684, type: !7)
!273 = !DILocalVariable(name: "ann", scope: !269, file: !1, line: 687, type: !7)
!274 = !DILocalVariable(name: "section", scope: !269, file: !1, line: 702, type: !7)
!275 = !DILocation(line: 683, column: 5, scope: !269)
!276 = !DILocation(line: 683, scope: !269)
!277 = !DILocation(line: 684, column: 5, scope: !269)
!278 = !DILocation(line: 684, scope: !269)
!279 = !DILocation(line: 685, column: 25, scope: !269)
!280 = !DILocation(line: 686, column: 5, scope: !269)
!281 = !DILocation(line: 687, column: 9, scope: !269)
!282 = !DILocation(line: 687, scope: !269)
!283 = !DILocation(line: 702, column: 13, scope: !269)
!284 = !DILocation(line: 702, scope: !269)
!285 = distinct !DISubprogram(name: "__decl_str_eq", linkageName: "__decl_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!286 = !DILocation(line: 712, column: 33, scope: !285)
!287 = !DILocation(line: 713, column: 5, scope: !285)
!288 = !DILocation(line: 714, column: 45, scope: !285)
!289 = !DILocation(line: 716, column: 5, scope: !285)
!290 = distinct !DISubprogram(name: "resolve_param_type_name", linkageName: "resolve_param_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !291)
!291 = !{!292}
!292 = !DILocalVariable(name: "inner", scope: !290, file: !1, line: 427, type: !7)
!293 = !DILocation(line: 431, column: 16, scope: !290)
!294 = !DILocation(line: 433, column: 5, scope: !290)
!295 = !DILocation(line: 424, column: 32, scope: !290)
!296 = !DILocation(line: 427, column: 13, scope: !290)
!297 = !DILocation(line: 427, scope: !290)
!298 = !DILocation(line: 428, column: 13, scope: !290)
!299 = !DILocation(line: 430, column: 34, scope: !290)
!300 = !DILocation(line: 452, column: 5, scope: !301)
!301 = distinct !DISubprogram(name: "resolve_type_expr_to_llvm", linkageName: "resolve_type_expr_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!302 = !DILocation(line: 463, column: 16, scope: !268)
!303 = !DILocation(line: 460, column: 30, scope: !268)
!304 = !DILocation(line: 461, column: 32, scope: !268)
!305 = !DILocation(line: 462, column: 34, scope: !268)
!306 = distinct !DISubprogram(name: "codegen_block", linkageName: "codegen_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310, !311}
!308 = !DILocalVariable(name: "last_val", scope: !306, file: !1, line: 633, type: !7)
!309 = !DILocalVariable(name: "stmts", scope: !306, file: !1, line: 634, type: !7)
!310 = !DILocalVariable(name: "stmt_count", scope: !306, file: !1, line: 635, type: !7)
!311 = !DILocalVariable(name: "stmt", scope: !306, file: !1, line: 637, type: !7)
!312 = !DILocation(line: 633, column: 5, scope: !306)
!313 = !DILocation(line: 633, scope: !306)
!314 = !DILocation(line: 634, column: 5, scope: !306)
!315 = !DILocation(line: 634, scope: !306)
!316 = !DILocation(line: 635, column: 5, scope: !306)
!317 = !DILocation(line: 635, scope: !306)
!318 = !DILocation(line: 636, column: 5, scope: !306)
!319 = !DILocation(line: 637, column: 9, scope: !306)
!320 = !DILocation(line: 637, scope: !306)
!321 = !DILocation(line: 638, column: 18, scope: !306)
!322 = !DILocation(line: 640, column: 5, scope: !306)
!323 = !DILocation(line: 645, column: 5, scope: !201)
!324 = !DILocation(line: 645, scope: !201)
!325 = !DILocation(line: 646, column: 18, scope: !201)
!326 = !DILocation(line: 647, column: 5, scope: !201)
!327 = !DILocation(line: 647, scope: !201)
!328 = !DILocation(line: 450, column: 16, scope: !301)
!329 = !DILocation(line: 442, column: 30, scope: !301)
!330 = !DILocation(line: 443, column: 34, scope: !301)
!331 = !DILocation(line: 448, column: 13, scope: !301)
!332 = !DILocation(line: 446, column: 17, scope: !301)
!333 = distinct !DISubprogram(name: "pre_register_fn_types", linkageName: "pre_register_fn_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !334)
!334 = !{!335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345}
!335 = !DILocalVariable(name: "n", scope: !333, file: !1, line: 515, type: !7)
!336 = !DILocalVariable(name: "decl", scope: !333, file: !1, line: 517, type: !7)
!337 = !DILocalVariable(name: "fn_name", scope: !333, file: !1, line: 520, type: !7)
!338 = !DILocalVariable(name: "methods", scope: !333, file: !1, line: 528, type: !7)
!339 = !DILocalVariable(name: "m", scope: !333, file: !1, line: 530, type: !7)
!340 = !DILocalVariable(name: "m_name", scope: !333, file: !1, line: 532, type: !7)
!341 = !DILocalVariable(name: "method_name", scope: !333, file: !1, line: 533, type: !7)
!342 = !DILocalVariable(name: "smethods", scope: !333, file: !1, line: 540, type: !7)
!343 = !DILocalVariable(name: "sm", scope: !333, file: !1, line: 542, type: !7)
!344 = !DILocalVariable(name: "sm_name", scope: !333, file: !1, line: 543, type: !7)
!345 = !DILocalVariable(name: "smethod_name", scope: !333, file: !1, line: 544, type: !7)
!346 = !DILocation(line: 514, column: 30, scope: !333)
!347 = !DILocation(line: 515, column: 5, scope: !333)
!348 = !DILocation(line: 515, scope: !333)
!349 = !DILocation(line: 516, column: 5, scope: !333)
!350 = !DILocation(line: 517, column: 9, scope: !333)
!351 = !DILocation(line: 517, scope: !333)
!352 = !DILocation(line: 544, column: 21, scope: !333)
!353 = !DILocation(line: 520, column: 17, scope: !333)
!354 = !DILocation(line: 520, scope: !333)
!355 = !DILocation(line: 522, column: 29, scope: !333)
!356 = !DILocation(line: 528, column: 17, scope: !333)
!357 = !DILocation(line: 528, scope: !333)
!358 = !DILocation(line: 529, column: 17, scope: !333)
!359 = !DILocation(line: 533, column: 21, scope: !333)
!360 = !DILocation(line: 530, column: 21, scope: !333)
!361 = !DILocation(line: 530, scope: !333)
!362 = !DILocation(line: 532, column: 21, scope: !333)
!363 = !DILocation(line: 532, scope: !333)
!364 = !DILocation(line: 533, scope: !333)
!365 = !DILocation(line: 540, column: 17, scope: !333)
!366 = !DILocation(line: 540, scope: !333)
!367 = !DILocation(line: 541, column: 17, scope: !333)
!368 = !DILocation(line: 542, column: 21, scope: !333)
!369 = !DILocation(line: 542, scope: !333)
!370 = !DILocation(line: 543, column: 21, scope: !333)
!371 = !DILocation(line: 543, scope: !333)
!372 = !DILocation(line: 544, scope: !333)
!373 = distinct !DISubprogram(name: "register_fn_param_types", linkageName: "register_fn_param_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !374)
!374 = !{!375, !376, !377, !378, !379, !380}
!375 = !DILocalVariable(name: "fn_ret", scope: !373, file: !1, line: 557, type: !7)
!376 = !DILocalVariable(name: "params", scope: !373, file: !1, line: 561, type: !7)
!377 = !DILocalVariable(name: "pc", scope: !373, file: !1, line: 562, type: !7)
!378 = !DILocalVariable(name: "pte", scope: !373, file: !1, line: 564, type: !7)
!379 = !DILocalVariable(name: "pname", scope: !373, file: !1, line: 565, type: !7)
!380 = !DILocalVariable(name: "key", scope: !373, file: !1, line: 567, type: !7)
!381 = !DILocation(line: 557, column: 5, scope: !373)
!382 = !DILocation(line: 557, scope: !373)
!383 = !DILocation(line: 561, column: 5, scope: !373)
!384 = !DILocation(line: 561, scope: !373)
!385 = !DILocation(line: 562, column: 5, scope: !373)
!386 = !DILocation(line: 562, scope: !373)
!387 = !DILocation(line: 563, column: 5, scope: !373)
!388 = !DILocation(line: 564, column: 9, scope: !373)
!389 = !DILocation(line: 564, scope: !373)
!390 = !DILocation(line: 565, column: 9, scope: !373)
!391 = !DILocation(line: 565, scope: !373)
!392 = !DILocation(line: 567, column: 13, scope: !373)
!393 = !DILocation(line: 567, scope: !373)
!394 = !DILocation(line: 575, column: 17, scope: !146)
!395 = !DILocation(line: 576, column: 17, scope: !146)
!396 = !DILocation(line: 577, column: 17, scope: !146)
!397 = !DILocation(line: 578, column: 17, scope: !146)
!398 = !DILocation(line: 579, column: 17, scope: !146)
!399 = !DILocation(line: 580, column: 17, scope: !146)
!400 = !DILocation(line: 581, column: 17, scope: !146)
!401 = !DILocation(line: 582, column: 17, scope: !146)
!402 = !DILocation(line: 583, column: 17, scope: !146)
!403 = !DILocation(line: 584, column: 17, scope: !146)
!404 = !DILocation(line: 610, column: 5, scope: !156)
!405 = !DILocation(line: 610, scope: !156)
!406 = !DILocation(line: 611, column: 5, scope: !156)
!407 = !DILocation(line: 611, scope: !156)
!408 = !DILocation(line: 612, column: 5, scope: !156)
!409 = !DILocation(line: 613, column: 9, scope: !156)
!410 = !DILocation(line: 613, scope: !156)
!411 = !DILocation(line: 614, scope: !156)
!412 = distinct !DISubprogram(name: "__decl_str_starts_with", linkageName: "__decl_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !413)
!413 = !{!414, !415}
!414 = !DILocalVariable(name: "slen", scope: !412, file: !1, line: 721, type: !7)
!415 = !DILocalVariable(name: "plen", scope: !412, file: !1, line: 722, type: !7)
!416 = !DILocation(line: 721, column: 5, scope: !412)
!417 = !DILocation(line: 721, scope: !412)
!418 = !DILocation(line: 722, column: 5, scope: !412)
!419 = !DILocation(line: 722, scope: !412)
!420 = !DILocation(line: 723, column: 22, scope: !412)
!421 = !DILocation(line: 724, column: 5, scope: !412)
!422 = !DILocation(line: 725, column: 50, scope: !412)
!423 = !DILocation(line: 727, column: 5, scope: !412)
!424 = distinct !DISubprogram(name: "__decl_str_after_colon", linkageName: "__decl_str_after_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !425)
!425 = !{!426}
!426 = !DILocalVariable(name: "slen", scope: !424, file: !1, line: 732, type: !7)
!427 = !DILocation(line: 732, column: 5, scope: !424)
!428 = !DILocation(line: 732, scope: !424)
!429 = !DILocation(line: 733, column: 5, scope: !424)
!430 = !DILocation(line: 735, column: 13, scope: !424)
!431 = !DILocation(line: 738, column: 5, scope: !424)

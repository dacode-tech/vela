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
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ret.ptr\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.34 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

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

declare i64 @typed_param_to_i64(i64, i64, ptr, i64, i64)

declare i64 @i64_to_typed_ret(i64, i64, ptr, i64, i64, i64, i64, i64, i64)

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64)

declare i64 @abi_is_typed()

declare void @abi_set_fn_ret(ptr)

declare ptr @abi_get_fn_ret()

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @vela_di_create_function(i64, i64, ptr, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare void @codegen_test_decl(ptr, ptr, i64)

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

match.end:                                        ; preds = %match.arm129, %match.next122, %match.arm116, %match.arm103, %match.arm93, %merge85, %match.arm56, %match.arm43, %match.arm30, %match.arm18, %match.arm7, %merge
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
  %ctor.ptr104 = call ptr @Decl.Const(), !dbg !8
  %ctag.ptr105 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr104, i32 0, i32 0, !dbg !8
  %ctag.i8106 = load i8, ptr %ctag.ptr105, align 1, !dbg !8
  %ctag107 = zext i8 %ctag.i8106 to i64, !dbg !8
  %match.cmp108 = icmp eq i64 %tag, %ctag107, !dbg !8
  br i1 %match.cmp108, label %match.arm103, label %match.next109, !dbg !8

match.arm103:                                     ; preds = %match.next99
  %subj.ptr2110 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr111 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2110, i32 0, i32 1, !dbg !8
  %payload112 = load i64, ptr %pay.ptr111, align 8, !dbg !8
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !8
  %a.ptr115 = inttoptr i64 %payload112 to ptr, !dbg !8
  call void @codegen_module_const(ptr %a.ptr114, ptr %a.ptr115), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next109:                                    ; preds = %match.next99
  %ctor.ptr117 = call ptr @Decl.Var(), !dbg !8
  %ctag.ptr118 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr117, i32 0, i32 0, !dbg !8
  %ctag.i8119 = load i8, ptr %ctag.ptr118, align 1, !dbg !8
  %ctag120 = zext i8 %ctag.i8119 to i64, !dbg !8
  %match.cmp121 = icmp eq i64 %tag, %ctag120, !dbg !8
  br i1 %match.cmp121, label %match.arm116, label %match.next122, !dbg !8

match.arm116:                                     ; preds = %match.next109
  %subj.ptr2123 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr124 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2123, i32 0, i32 1, !dbg !8
  %payload125 = load i64, ptr %pay.ptr124, align 8, !dbg !8
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !8
  %a.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !8
  %a.ptr128 = inttoptr i64 %payload125 to ptr, !dbg !8
  call void @codegen_module_var(ptr %a.ptr127, ptr %a.ptr128), !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  br label %match.end, !dbg !8

match.next122:                                    ; preds = %match.next109
  %ctor.ptr130 = call ptr @Decl.Feature(), !dbg !8
  %ctag.ptr131 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr130, i32 0, i32 0, !dbg !8
  %ctag.i8132 = load i8, ptr %ctag.ptr131, align 1, !dbg !8
  %ctag133 = zext i8 %ctag.i8132 to i64, !dbg !8
  %match.cmp134 = icmp eq i64 %tag, %ctag133, !dbg !8
  br i1 %match.cmp134, label %match.arm129, label %match.end, !dbg !8

match.arm129:                                     ; preds = %match.next122
  %subj.ptr2135 = inttoptr i64 %v.i64 to ptr, !dbg !8
  %pay.ptr136 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2135, i32 0, i32 1, !dbg !8
  %payload137 = load i64, ptr %pay.ptr136, align 8, !dbg !8
  br label %match.end, !dbg !8
}

declare i64 @Decl.Fn()

declare i64 @CodegenCtx.__field_get_test_mode(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

define void @codegen_fn_decl(ptr %0, ptr %1) !dbg !11 {
entry:
  %ctx = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %ctx, align 8, !dbg !42
  %d = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %d, align 8, !dbg !42
  %d1 = load i64, ptr %d, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !49
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !49
  %params = alloca i64, align 8, !dbg !49
  store i64 %fget, ptr %params, align 8, !dbg !49
    #dbg_declare(ptr %params, !13, !DIExpression(), !50)
  %call = call i64 @List.len(i64 %fget), !dbg !51
  %param_count = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %param_count, align 8, !dbg !51
    #dbg_declare(ptr %param_count, !14, !DIExpression(), !52)
  %fn_name = alloca i64, align 8, !dbg !53
  %d2 = load i64, ptr %d, align 8, !dbg !53
  %xm.ptr3 = inttoptr i64 %d2 to ptr, !dbg !53
  %fget4 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr3), !dbg !53
  store i64 %fget4, ptr %fn_name, align 8, !dbg !53
    #dbg_declare(ptr %fn_name, !15, !DIExpression(), !54)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !53
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !53
  %fget7 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr6), !dbg !53
  %streq = call i64 @str_eq(i64 %fget7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !53
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !53
  %strne = zext i1 %strne.cmp to i64, !dbg !53
  %cond = trunc i64 %strne to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !55
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !55
  %fget10 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr9), !dbg !55
  %d11 = load i64, ptr %d, align 8, !dbg !55
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !55
  %fget13 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr12), !dbg !55
  %a.ptr = inttoptr i64 %fget10 to ptr, !dbg !55
  %a.ptr14 = inttoptr i64 %fget13 to ptr, !dbg !55
  %call15 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr14), !dbg !55
  %r.i64 = ptrtoint ptr %call15 to i64, !dbg !55
  store i64 %r.i64, ptr %fn_name, align 8, !dbg !55
  br label %merge, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i64, %then ], [ 0, %else ], !dbg !55
  %fn_name16 = load i64, ptr %fn_name, align 8, !dbg !55
  %streq17 = call i64 @str_eq(i64 %fn_name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !55
  %cond18 = trunc i64 %streq17 to i1, !dbg !55
  br i1 %cond18, label %then19, label %else20, !dbg !55

then19:                                           ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !56
  br label %merge21, !dbg !56

else20:                                           ; preds = %merge
  br label %merge21, !dbg !56

merge21:                                          ; preds = %else20, %then19
  %ifval22 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), %then19 ], [ 0, %else20 ], !dbg !56
  %d23 = load i64, ptr %d, align 8, !dbg !57
  %a.ptr24 = inttoptr i64 %d23 to ptr, !dbg !57
  %call25 = call ptr @ret_ty_name(ptr %a.ptr24), !dbg !57
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !57
  %fn_ret = alloca i64, align 8, !dbg !57
  store i64 %r.i6426, ptr %fn_ret, align 8, !dbg !57
    #dbg_declare(ptr %fn_ret, !16, !DIExpression(), !58)
  %streq27 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !57
  %strne.cmp28 = icmp eq i64 %streq27, 0, !dbg !57
  %strne29 = zext i1 %strne.cmp28 to i64, !dbg !57
  %cond30 = trunc i64 %strne29 to i1, !dbg !57
  br i1 %cond30, label %then31, label %else32, !dbg !57

then31:                                           ; preds = %merge21
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !57
  %fn_name35 = load i64, ptr %fn_name, align 8, !dbg !57
  %call36 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx34, i64 %fn_name35, i64 %r.i6426), !dbg !57
  br label %merge33, !dbg !57

else32:                                           ; preds = %merge21
  br label %merge33, !dbg !57

merge33:                                          ; preds = %else32, %then31
  %ifval37 = phi i64 [ %call36, %then31 ], [ 0, %else32 ], !dbg !57
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !57
  %fn_name39 = load i64, ptr %fn_name, align 8, !dbg !57
  %d40 = load i64, ptr %d, align 8, !dbg !57
  %a.ptr41 = inttoptr i64 %ctx38 to ptr, !dbg !57
  %a.ptr42 = inttoptr i64 %fn_name39 to ptr, !dbg !57
  %a.ptr43 = inttoptr i64 %d40 to ptr, !dbg !57
  call void @build_and_register_typed_fn_type(ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43), !dbg !57
  %fn_ty = alloca i64, align 8, !dbg !59
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !59
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !59
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr45), !dbg !59
  %call47 = call i64 @LLVMFunctionType(i64 %fget46, i64 0, i64 0, i64 0), !dbg !59
  store i64 %call47, ptr %fn_ty, align 8, !dbg !59
    #dbg_declare(ptr %fn_ty, !17, !DIExpression(), !60)
  %use_typed = alloca i64, align 8, !dbg !61
  store i64 0, ptr %use_typed, align 8, !dbg !61
    #dbg_declare(ptr %use_typed, !18, !DIExpression(), !62)
  %call48 = call i64 @abi_is_typed(), !dbg !61
  %ne = icmp ne i64 %call48, 0, !dbg !61
  %ne.i64 = zext i1 %ne to i64, !dbg !61
  %cond49 = trunc i64 %ne.i64 to i1, !dbg !61
  br i1 %cond49, label %then50, label %else51, !dbg !61

then50:                                           ; preds = %merge33
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !63
  %fn_name54 = load i64, ptr %fn_name, align 8, !dbg !63
  %call55 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx53, i64 %fn_name54), !dbg !63
  %typed_fn_ty = alloca i64, align 8, !dbg !63
  store i64 %call55, ptr %typed_fn_ty, align 8, !dbg !63
    #dbg_declare(ptr %typed_fn_ty, !19, !DIExpression(), !64)
  %ne56 = icmp ne i64 %call55, 0, !dbg !63
  %ne.i6457 = zext i1 %ne56 to i64, !dbg !63
  %cond58 = trunc i64 %ne.i6457 to i1, !dbg !63
  br i1 %cond58, label %then59, label %else60, !dbg !63

else51:                                           ; preds = %merge33
  %gt74 = icmp sgt i64 %call, 0, !dbg !65
  %gt.i6475 = zext i1 %gt74 to i64, !dbg !65
  %cond76 = trunc i64 %gt.i6475 to i1, !dbg !65
  br i1 %cond76, label %then77, label %else78, !dbg !65

merge52:                                          ; preds = %merge79, %merge61
  %ifval87 = phi i64 [ %ifval73, %merge61 ], [ %ifval86, %merge79 ], !dbg !66
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !67
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !67
  %fget90 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr89), !dbg !67
  %fn_name91 = load i64, ptr %fn_name, align 8, !dbg !67
  %a.ptr92 = inttoptr i64 %fn_name91 to ptr, !dbg !67
  %call93 = call i64 @LLVMGetNamedFunction(i64 %fget90, ptr %a.ptr92), !dbg !67
  %existing = alloca i64, align 8, !dbg !67
  store i64 %call93, ptr %existing, align 8, !dbg !67
    #dbg_declare(ptr %existing, !20, !DIExpression(), !68)
  %fn_val = alloca i64, align 8, !dbg !69
  store i64 %call93, ptr %fn_val, align 8, !dbg !69
    #dbg_declare(ptr %fn_val, !21, !DIExpression(), !70)
  %eq = icmp eq i64 %call93, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond94 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond94, label %then95, label %else96, !dbg !69

then59:                                           ; preds = %then50
  store i64 %call55, ptr %fn_ty, align 8, !dbg !71
  store i64 1, ptr %use_typed, align 8, !dbg !72
  br label %merge61, !dbg !72

else60:                                           ; preds = %then50
  %gt = icmp sgt i64 %call, 0, !dbg !72
  %gt.i64 = zext i1 %gt to i64, !dbg !72
  %cond62 = trunc i64 %gt.i64 to i1, !dbg !72
  br i1 %cond62, label %then63, label %else64, !dbg !72

merge61:                                          ; preds = %merge65, %then59
  %ifval73 = phi i64 [ 1, %then59 ], [ %ifval72, %merge65 ], !dbg !65
  br label %merge52, !dbg !65

then63:                                           ; preds = %else60
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !65
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !65
  %xm.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !65
  %fget69 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr68), !dbg !65
  %a.ptr70 = inttoptr i64 %ctx66 to ptr, !dbg !65
  %call71 = call i64 @make_fn_type_all_i64(ptr %a.ptr70, i64 %fget69, i64 %call), !dbg !65
  store i64 %call71, ptr %fn_ty, align 8, !dbg !65
  br label %merge65, !dbg !65

else64:                                           ; preds = %else60
  br label %merge65, !dbg !65

merge65:                                          ; preds = %else64, %then63
  %ifval72 = phi i64 [ %call71, %then63 ], [ 0, %else64 ], !dbg !65
  br label %merge61, !dbg !65

then77:                                           ; preds = %else51
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !66
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !66
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !66
  %fget83 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr82), !dbg !66
  %a.ptr84 = inttoptr i64 %ctx80 to ptr, !dbg !66
  %call85 = call i64 @make_fn_type_all_i64(ptr %a.ptr84, i64 %fget83, i64 %call), !dbg !66
  store i64 %call85, ptr %fn_ty, align 8, !dbg !66
  br label %merge79, !dbg !66

else78:                                           ; preds = %else51
  br label %merge79, !dbg !66

merge79:                                          ; preds = %else78, %then77
  %ifval86 = phi i64 [ %call85, %then77 ], [ 0, %else78 ], !dbg !66
  br label %merge52, !dbg !66

then95:                                           ; preds = %merge52
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !73
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !73
  %fget100 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr99), !dbg !73
  %fn_name101 = load i64, ptr %fn_name, align 8, !dbg !73
  %fn_ty102 = load i64, ptr %fn_ty, align 8, !dbg !73
  %a.ptr103 = inttoptr i64 %fn_name101 to ptr, !dbg !73
  %call104 = call i64 @LLVMAddFunction(i64 %fget100, ptr %a.ptr103, i64 %fn_ty102), !dbg !73
  store i64 %call104, ptr %fn_val, align 8, !dbg !73
  br label %merge97, !dbg !73

else96:                                           ; preds = %merge52
  br label %merge97, !dbg !73

merge97:                                          ; preds = %else96, %then95
  %ifval105 = phi i64 [ %call104, %then95 ], [ 0, %else96 ], !dbg !73
  %d106 = load i64, ptr %d, align 8, !dbg !73
  %xm.ptr107 = inttoptr i64 %d106 to ptr, !dbg !73
  %fget108 = call i64 @FnDecl.__field_get_is_pub(ptr %xm.ptr107), !dbg !73
  %or.l = trunc i64 %fget108 to i1, !dbg !73
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !73

or.rhs:                                           ; preds = %merge97
  %d109 = load i64, ptr %d, align 8, !dbg !73
  %xm.ptr110 = inttoptr i64 %d109 to ptr, !dbg !73
  %fget111 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr110), !dbg !73
  %streq112 = call i64 @str_eq(i64 %fget111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !73
  br label %or.merge, !dbg !73

or.merge:                                         ; preds = %or.rhs, %merge97
  %or = phi i64 [ 1, %merge97 ], [ %streq112, %or.rhs ], !dbg !73
  %or.l113 = trunc i64 %or to i1, !dbg !73
  br i1 %or.l113, label %or.merge115, label %or.rhs114, !dbg !73

or.rhs114:                                        ; preds = %or.merge
  %d116 = load i64, ptr %d, align 8, !dbg !73
  %xm.ptr117 = inttoptr i64 %d116 to ptr, !dbg !73
  %fget118 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr117), !dbg !73
  %not.cmp = icmp eq i64 %fget118, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  br label %or.merge115, !dbg !73

or.merge115:                                      ; preds = %or.rhs114, %or.merge
  %or119 = phi i64 [ 1, %or.merge ], [ %not, %or.rhs114 ], !dbg !73
  %cond120 = trunc i64 %or119 to i1, !dbg !73
  br i1 %cond120, label %then121, label %else122, !dbg !73

then121:                                          ; preds = %or.merge115
  %fn_val124 = load i64, ptr %fn_val, align 8, !dbg !73
  call void @LLVMSetLinkage(i64 %fn_val124, i64 0), !dbg !73
  br label %merge123, !dbg !73

else122:                                          ; preds = %or.merge115
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !73
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !73
  %fget127 = call i64 @CodegenCtx.__field_get_current_impl_type(ptr %xm.ptr126), !dbg !73
  %streq128 = call i64 @str_eq(i64 %fget127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !73
  %strne.cmp129 = icmp eq i64 %streq128, 0, !dbg !73
  %strne130 = zext i1 %strne.cmp129 to i64, !dbg !73
  %cond131 = trunc i64 %strne130 to i1, !dbg !73
  br i1 %cond131, label %then132, label %else133, !dbg !73

merge123:                                         ; preds = %merge134, %then121
  %ifval138 = phi i64 [ 0, %then121 ], [ %ifval137, %merge134 ], !dbg !73
  %d139 = load i64, ptr %d, align 8, !dbg !73
  %xm.ptr140 = inttoptr i64 %d139 to ptr, !dbg !73
  %fget141 = call i64 @FnDecl.__field_get_has_body(ptr %xm.ptr140), !dbg !73
  %not.cmp142 = icmp eq i64 %fget141, 0, !dbg !73
  %not143 = zext i1 %not.cmp142 to i64, !dbg !73
  %cond144 = trunc i64 %not143 to i1, !dbg !73
  br i1 %cond144, label %then145, label %else146, !dbg !73

then132:                                          ; preds = %else122
  %fn_val135 = load i64, ptr %fn_val, align 8, !dbg !73
  call void @LLVMSetLinkage(i64 %fn_val135, i64 0), !dbg !73
  br label %merge134, !dbg !73

else133:                                          ; preds = %else122
  %fn_val136 = load i64, ptr %fn_val, align 8, !dbg !73
  call void @LLVMSetLinkage(i64 %fn_val136, i64 8), !dbg !73
  br label %merge134, !dbg !73

merge134:                                         ; preds = %else133, %then132
  %ifval137 = phi i64 [ 0, %then132 ], [ 0, %else133 ], !dbg !73
  br label %merge123, !dbg !73

then145:                                          ; preds = %merge123
  ret void, !dbg !74

else146:                                          ; preds = %merge123
  br label %merge147, !dbg !74

merge147:                                         ; preds = %else146
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !75
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !75
  %fget150 = call i64 @CodegenCtx.__field_get_di_scope(ptr %xm.ptr149), !dbg !75
  %prev_di_scope = alloca i64, align 8, !dbg !75
  store i64 %fget150, ptr %prev_di_scope, align 8, !dbg !75
    #dbg_declare(ptr %prev_di_scope, !22, !DIExpression(), !76)
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !75
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !75
  %fget153 = call i64 @CodegenCtx.__field_get_enable_debug(ptr %xm.ptr152), !dbg !75
  %cond154 = trunc i64 %fget153 to i1, !dbg !75
  br i1 %cond154, label %then155, label %else156, !dbg !75

then155:                                          ; preds = %merge147
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !77
  %fget160 = call i64 @CodegenCtx.__field_get_di_builder(ptr %xm.ptr159), !dbg !77
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !77
  %fget163 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr162), !dbg !77
  %fn_name164 = load i64, ptr %fn_name, align 8, !dbg !77
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !77
  %fget167 = call i64 @CodegenCtx.__field_get_di_file(ptr %xm.ptr166), !dbg !77
  %a.ptr168 = inttoptr i64 %fn_name164 to ptr, !dbg !77
  %call169 = call i64 @vela_di_create_function(i64 %fget160, i64 %fget163, ptr %a.ptr168, i64 %fget167, i64 0), !dbg !77
  %di_sp = alloca i64, align 8, !dbg !77
  store i64 %call169, ptr %di_sp, align 8, !dbg !77
    #dbg_declare(ptr %di_sp, !23, !DIExpression(), !78)
  %fn_val170 = load i64, ptr %fn_val, align 8, !dbg !77
  %call171 = call i64 @vela_di_set_subprogram(i64 %fn_val170, i64 %call169), !dbg !77
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !79
  %fset = call i64 @CodegenCtx.__field_set_di_scope(i64 %ctx172, i64 %call169), !dbg !79
  br label %merge157, !dbg !79

else156:                                          ; preds = %merge147
  br label %merge157, !dbg !79

merge157:                                         ; preds = %else156, %then155
  %ifval173 = phi i64 [ %call169, %then155 ], [ 0, %else156 ], !dbg !79
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !80
  %fget176 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr175), !dbg !80
  %prev_fn = alloca i64, align 8, !dbg !80
  store i64 %fget176, ptr %prev_fn, align 8, !dbg !80
    #dbg_declare(ptr %prev_fn, !24, !DIExpression(), !81)
  %fn_val177 = load i64, ptr %fn_val, align 8, !dbg !82
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !82
  %fset179 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx178, i64 %fn_val177), !dbg !82
  %call180 = call i64 @abi_is_typed(), !dbg !82
  %ne181 = icmp ne i64 %call180, 0, !dbg !82
  %ne.i64182 = zext i1 %ne181 to i64, !dbg !82
  %cond183 = trunc i64 %ne.i64182 to i1, !dbg !82
  br i1 %cond183, label %then184, label %else185, !dbg !82

then184:                                          ; preds = %merge157
  %use_typed187 = load i64, ptr %use_typed, align 8, !dbg !82
  %and.l = trunc i64 %use_typed187 to i1, !dbg !82
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !82

else185:                                          ; preds = %merge157
  br label %merge186, !dbg !82

merge186:                                         ; preds = %else185, %merge202
  %ifval213 = phi i64 [ %ifval212, %merge202 ], [ 0, %else185 ], !dbg !82
  %ctx214 = load i64, ptr %ctx, align 8, !dbg !83
  %xm.ptr215 = inttoptr i64 %ctx214 to ptr, !dbg !83
  %fget216 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr215), !dbg !83
  %fn_val217 = load i64, ptr %fn_val, align 8, !dbg !83
  %call218 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget216, i64 %fn_val217, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !83
  %entry219 = alloca i64, align 8, !dbg !83
  store i64 %call218, ptr %entry219, align 8, !dbg !83
    #dbg_declare(ptr %entry219, !25, !DIExpression(), !84)
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !83
  %xm.ptr221 = inttoptr i64 %ctx220 to ptr, !dbg !83
  %fget222 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr221), !dbg !83
  call void @LLVMPositionBuilderAtEnd(i64 %fget222, i64 %call218), !dbg !83
  %ctx223 = load i64, ptr %ctx, align 8, !dbg !83
  %call224 = call i64 @CodegenCtx.push_scope(i64 %ctx223), !dbg !83
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !83
  %call226 = call i64 @CodegenCtx.clear_defers(i64 %ctx225), !dbg !83
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

and.rhs:                                          ; preds = %then184
  %streq188 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !82
  %strne.cmp189 = icmp eq i64 %streq188, 0, !dbg !82
  %strne190 = zext i1 %strne.cmp189 to i64, !dbg !82
  %and.r = trunc i64 %strne190 to i1, !dbg !82
  br label %and.merge, !dbg !82

and.merge:                                        ; preds = %and.rhs, %then184
  %and = phi i64 [ 0, %then184 ], [ %strne190, %and.rhs ], !dbg !82
  %and.l191 = trunc i64 %and to i1, !dbg !82
  br i1 %and.l191, label %and.rhs192, label %and.merge193, !dbg !82

and.rhs192:                                       ; preds = %and.merge
  %streq194 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !82
  %strne.cmp195 = icmp eq i64 %streq194, 0, !dbg !82
  %strne196 = zext i1 %strne.cmp195 to i64, !dbg !82
  %and.r197 = trunc i64 %strne196 to i1, !dbg !82
  br label %and.merge193, !dbg !82

and.merge193:                                     ; preds = %and.rhs192, %and.merge
  %and198 = phi i64 [ 0, %and.merge ], [ %strne196, %and.rhs192 ], !dbg !82
  %cond199 = trunc i64 %and198 to i1, !dbg !82
  br i1 %cond199, label %then200, label %else201, !dbg !82

then200:                                          ; preds = %and.merge193
  %a.ptr203 = inttoptr i64 %r.i6426 to ptr, !dbg !82
  call void @abi_set_fn_ret(ptr %a.ptr203), !dbg !82
  br label %merge202, !dbg !82

else201:                                          ; preds = %and.merge193
  %use_typed204 = load i64, ptr %use_typed, align 8, !dbg !82
  %not.cmp205 = icmp eq i64 %use_typed204, 0, !dbg !82
  %not206 = zext i1 %not.cmp205 to i64, !dbg !82
  %cond207 = trunc i64 %not206 to i1, !dbg !82
  br i1 %cond207, label %then208, label %else209, !dbg !82

merge202:                                         ; preds = %merge210, %then200
  %ifval212 = phi i64 [ 0, %then200 ], [ %ifval211, %merge210 ], !dbg !82
  br label %merge186, !dbg !82

then208:                                          ; preds = %else201
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !82
  br label %merge210, !dbg !82

else209:                                          ; preds = %else201
  call void @abi_set_fn_ret(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !82
  br label %merge210, !dbg !82

merge210:                                         ; preds = %else209, %then208
  %ifval211 = phi i64 [ 0, %then208 ], [ 0, %else209 ], !dbg !82
  br label %merge202, !dbg !82

for.cond:                                         ; preds = %for.inc, %merge186
  %i227 = load i64, ptr %i, align 8, !dbg !85
  %cmp = icmp slt i64 %i227, %call, !dbg !85
  br i1 %cmp, label %for.body, label %for.end, !dbg !85

for.body:                                         ; preds = %for.cond
  %fn_val228 = load i64, ptr %fn_val, align 8, !dbg !86
  %i229 = load i64, ptr %i, align 8, !dbg !86
  %call230 = call i64 @LLVMGetParam(i64 %fn_val228, i64 %i229), !dbg !86
  %param_val = alloca i64, align 8, !dbg !86
  store i64 %call230, ptr %param_val, align 8, !dbg !86
    #dbg_declare(ptr %param_val, !26, !DIExpression(), !87)
  %i231 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %fget, i64 %i231), !dbg !88
  %call232 = call i64 @Param.__field_get_name(i64 %idx), !dbg !88
  %param_name = alloca i64, align 8, !dbg !88
  store i64 %call232, ptr %param_name, align 8, !dbg !88
    #dbg_declare(ptr %param_name, !27, !DIExpression(), !89)
  %i233 = load i64, ptr %i, align 8, !dbg !90
  %idx234 = call i64 @List.__index(i64 %fget, i64 %i233), !dbg !90
  %call235 = call i64 @Param.__field_get_type_expr(i64 %idx234), !dbg !90
  %pte = alloca i64, align 8, !dbg !90
  store i64 %call235, ptr %pte, align 8, !dbg !90
    #dbg_declare(ptr %pte, !28, !DIExpression(), !91)
  %a.ptr236 = inttoptr i64 %call235 to ptr, !dbg !92
  %call237 = call ptr @resolve_param_type_name(ptr %a.ptr236), !dbg !92
  %r.i64238 = ptrtoint ptr %call237 to i64, !dbg !92
  %param_type_name = alloca i64, align 8, !dbg !92
  store i64 %r.i64238, ptr %param_type_name, align 8, !dbg !92
    #dbg_declare(ptr %param_type_name, !29, !DIExpression(), !93)
  %a.ptr239 = inttoptr i64 %call235 to ptr, !dbg !94
  %call240 = call ptr @resolve_param_type_for_abi(ptr %a.ptr239), !dbg !94
  %r.i64241 = ptrtoint ptr %call240 to i64, !dbg !94
  %param_abi_name = alloca i64, align 8, !dbg !94
  store i64 %r.i64241, ptr %param_abi_name, align 8, !dbg !94
    #dbg_declare(ptr %param_abi_name, !30, !DIExpression(), !95)
  %use_typed242 = load i64, ptr %use_typed, align 8, !dbg !94
  %cond243 = trunc i64 %use_typed242 to i1, !dbg !94
  br i1 %cond243, label %then244, label %else245, !dbg !94

for.inc:                                          ; preds = %merge246
  %i.cur = load i64, ptr %i, align 8, !dbg !96
  %i.next = add i64 %i.cur, 1, !dbg !96
  store i64 %i.next, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.end:                                          ; preds = %for.cond
  %d317 = load i64, ptr %d, align 8, !dbg !97
  %xm.ptr318 = inttoptr i64 %d317 to ptr, !dbg !97
  %fget319 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr318), !dbg !97
  %body = alloca i64, align 8, !dbg !97
  store i64 %fget319, ptr %body, align 8, !dbg !97
    #dbg_declare(ptr %body, !35, !DIExpression(), !98)
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !99
  %a.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !99
  %a.ptr322 = inttoptr i64 %fget319 to ptr, !dbg !99
  %call323 = call i64 @codegen_block(ptr %a.ptr321, ptr %a.ptr322), !dbg !99
  %body_result = alloca i64, align 8, !dbg !99
  store i64 %call323, ptr %body_result, align 8, !dbg !99
    #dbg_declare(ptr %body_result, !36, !DIExpression(), !100)
  %ctx324 = load i64, ptr %ctx, align 8, !dbg !99
  %a.ptr325 = inttoptr i64 %ctx324 to ptr, !dbg !99
  %call326 = call i1 @block_has_terminator(ptr %a.ptr325), !dbg !99
  %p.i64 = zext i1 %call326 to i64, !dbg !99
  %not.cmp327 = icmp eq i64 %p.i64, 0, !dbg !99
  %not328 = zext i1 %not.cmp327 to i64, !dbg !99
  %cond329 = trunc i64 %not328 to i1, !dbg !99
  br i1 %cond329, label %then330, label %else331, !dbg !99

then244:                                          ; preds = %for.body
  %alloca_ty = alloca i64, align 8, !dbg !101
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !101
  %xm.ptr248 = inttoptr i64 %ctx247 to ptr, !dbg !101
  %fget249 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr248), !dbg !101
  store i64 %fget249, ptr %alloca_ty, align 8, !dbg !101
    #dbg_declare(ptr %alloca_ty, !31, !DIExpression(), !102)
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !101
  %call251 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx250, i64 %r.i64238), !dbg !101
  %ne252 = icmp ne i64 %call251, 0, !dbg !101
  %ne.i64253 = zext i1 %ne252 to i64, !dbg !101
  %or.l254 = trunc i64 %ne.i64253 to i1, !dbg !101
  br i1 %or.l254, label %or.merge256, label %or.rhs255, !dbg !101

else245:                                          ; preds = %for.body
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr303 = inttoptr i64 %ctx302 to ptr, !dbg !96
  %fget304 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr303), !dbg !96
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr306 = inttoptr i64 %ctx305 to ptr, !dbg !96
  %fget307 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr306), !dbg !96
  %call308 = call i64 @LLVMBuildAlloca(i64 %fget304, i64 %fget307, i64 %call232), !dbg !96
  %alloca309 = alloca i64, align 8, !dbg !96
  store i64 %call308, ptr %alloca309, align 8, !dbg !96
    #dbg_declare(ptr %alloca309, !34, !DIExpression(), !103)
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr311 = inttoptr i64 %ctx310 to ptr, !dbg !96
  %fget312 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr311), !dbg !96
  %call313 = call i64 @LLVMBuildStore(i64 %fget312, i64 %call230, i64 %call308), !dbg !96
  %ctx314 = load i64, ptr %ctx, align 8, !dbg !96
  %call315 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx314, i64 %call232, i64 %call308, i64 1, i64 %r.i64238), !dbg !96
  br label %merge246, !dbg !96

merge246:                                         ; preds = %else245, %merge275
  %ifval316 = phi i64 [ %call301, %merge275 ], [ %call315, %else245 ], !dbg !96
  br label %for.inc, !dbg !96

or.rhs255:                                        ; preds = %then244
  %ctx257 = load i64, ptr %ctx, align 8, !dbg !101
  %call258 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx257, i64 %r.i64238), !dbg !101
  %ne259 = icmp ne i64 %call258, 0, !dbg !101
  %ne.i64260 = zext i1 %ne259 to i64, !dbg !101
  br label %or.merge256, !dbg !101

or.merge256:                                      ; preds = %or.rhs255, %then244
  %or261 = phi i64 [ 1, %then244 ], [ %ne.i64260, %or.rhs255 ], !dbg !101
  %or.l262 = trunc i64 %or261 to i1, !dbg !101
  br i1 %or.l262, label %or.merge264, label %or.rhs263, !dbg !101

or.rhs263:                                        ; preds = %or.merge256
  %streq265 = call i64 @str_eq(i64 %r.i64238, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !101
  br label %or.merge264, !dbg !101

or.merge264:                                      ; preds = %or.rhs263, %or.merge256
  %or266 = phi i64 [ 1, %or.merge256 ], [ %streq265, %or.rhs263 ], !dbg !101
  %or.l267 = trunc i64 %or266 to i1, !dbg !101
  br i1 %or.l267, label %or.merge269, label %or.rhs268, !dbg !101

or.rhs268:                                        ; preds = %or.merge264
  %streq270 = call i64 @str_eq(i64 %r.i64241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !101
  br label %or.merge269, !dbg !101

or.merge269:                                      ; preds = %or.rhs268, %or.merge264
  %or271 = phi i64 [ 1, %or.merge264 ], [ %streq270, %or.rhs268 ], !dbg !101
  %cond272 = trunc i64 %or271 to i1, !dbg !101
  br i1 %cond272, label %then273, label %else274, !dbg !101

then273:                                          ; preds = %or.merge269
  %ctx276 = load i64, ptr %ctx, align 8, !dbg !104
  %xm.ptr277 = inttoptr i64 %ctx276 to ptr, !dbg !104
  %fget278 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr277), !dbg !104
  store i64 %fget278, ptr %alloca_ty, align 8, !dbg !104
  br label %merge275, !dbg !104

else274:                                          ; preds = %or.merge269
  br label %merge275, !dbg !104

merge275:                                         ; preds = %else274, %then273
  %ifval279 = phi i64 [ %fget278, %then273 ], [ 0, %else274 ], !dbg !104
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !105
  %xm.ptr281 = inttoptr i64 %ctx280 to ptr, !dbg !105
  %fget282 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr281), !dbg !105
  %alloca_ty283 = load i64, ptr %alloca_ty, align 8, !dbg !105
  %call284 = call i64 @LLVMBuildAlloca(i64 %fget282, i64 %alloca_ty283, i64 %call232), !dbg !105
  %alloca = alloca i64, align 8, !dbg !105
  store i64 %call284, ptr %alloca, align 8, !dbg !105
    #dbg_declare(ptr %alloca, !32, !DIExpression(), !106)
  %ctx285 = load i64, ptr %ctx, align 8, !dbg !107
  %xm.ptr286 = inttoptr i64 %ctx285 to ptr, !dbg !107
  %fget287 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr286), !dbg !107
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !107
  %xm.ptr289 = inttoptr i64 %ctx288 to ptr, !dbg !107
  %fget290 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr289), !dbg !107
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !107
  %xm.ptr292 = inttoptr i64 %ctx291 to ptr, !dbg !107
  %fget293 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr292), !dbg !107
  %a.ptr294 = inttoptr i64 %r.i64241 to ptr, !dbg !107
  %call295 = call i64 @typed_param_to_i64(i64 %fget287, i64 %call230, ptr %a.ptr294, i64 %fget290, i64 %fget293), !dbg !107
  %as_internal = alloca i64, align 8, !dbg !107
  store i64 %call295, ptr %as_internal, align 8, !dbg !107
    #dbg_declare(ptr %as_internal, !33, !DIExpression(), !108)
  %ctx296 = load i64, ptr %ctx, align 8, !dbg !107
  %xm.ptr297 = inttoptr i64 %ctx296 to ptr, !dbg !107
  %fget298 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr297), !dbg !107
  %call299 = call i64 @LLVMBuildStore(i64 %fget298, i64 %call295, i64 %call284), !dbg !107
  %ctx300 = load i64, ptr %ctx, align 8, !dbg !107
  %call301 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx300, i64 %call232, i64 %call284, i64 1, i64 %r.i64238), !dbg !107
  br label %merge246, !dbg !107

then330:                                          ; preds = %for.end
  %use_typed333 = load i64, ptr %use_typed, align 8, !dbg !99
  %and.l334 = trunc i64 %use_typed333 to i1, !dbg !99
  br i1 %and.l334, label %and.rhs335, label %and.merge336, !dbg !99

else331:                                          ; preds = %for.end
  br label %merge332, !dbg !109

merge332:                                         ; preds = %else331, %merge348
  %ifval458 = phi i64 [ %ifval457, %merge348 ], [ 0, %else331 ], !dbg !109
  %ctx459 = load i64, ptr %ctx, align 8, !dbg !109
  %call460 = call i64 @CodegenCtx.pop_scope(i64 %ctx459), !dbg !109
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !110
  %fset462 = call i64 @CodegenCtx.__field_set_di_scope(i64 %ctx461, i64 %fget150), !dbg !110
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !111
  %fset464 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx463, i64 %fget176), !dbg !111
  ret void, !dbg !111

and.rhs335:                                       ; preds = %then330
  %streq337 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !99
  %or.l338 = trunc i64 %streq337 to i1, !dbg !99
  br i1 %or.l338, label %or.merge340, label %or.rhs339, !dbg !99

and.merge336:                                     ; preds = %or.merge340, %then330
  %and344 = phi i64 [ 0, %then330 ], [ %or342, %or.merge340 ], !dbg !99
  %cond345 = trunc i64 %and344 to i1, !dbg !99
  br i1 %cond345, label %then346, label %else347, !dbg !99

or.rhs339:                                        ; preds = %and.rhs335
  %streq341 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !99
  br label %or.merge340, !dbg !99

or.merge340:                                      ; preds = %or.rhs339, %and.rhs335
  %or342 = phi i64 [ 1, %and.rhs335 ], [ %streq341, %or.rhs339 ], !dbg !99
  %and.r343 = trunc i64 %or342 to i1, !dbg !99
  br label %and.merge336, !dbg !99

then346:                                          ; preds = %and.merge336
  %ctx349 = load i64, ptr %ctx, align 8, !dbg !99
  %call350 = call i64 @emit_defer_cleanup(i64 %ctx349, i64 0), !dbg !99
  %ctx351 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr352 = inttoptr i64 %ctx351 to ptr, !dbg !99
  %fget353 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr352), !dbg !99
  %call354 = call i64 @LLVMBuildRetVoid(i64 %fget353), !dbg !99
  br label %merge348, !dbg !99

else347:                                          ; preds = %and.merge336
  %ret_val = alloca i64, align 8, !dbg !112
  store i64 %call323, ptr %ret_val, align 8, !dbg !112
    #dbg_declare(ptr %ret_val, !37, !DIExpression(), !113)
  %ret_val355 = load i64, ptr %ret_val, align 8, !dbg !112
  %eq356 = icmp eq i64 %ret_val355, 0, !dbg !112
  %eq.i64357 = zext i1 %eq356 to i64, !dbg !112
  %cond358 = trunc i64 %eq.i64357 to i1, !dbg !112
  br i1 %cond358, label %then359, label %else360, !dbg !112

merge348:                                         ; preds = %merge382, %then346
  %ifval457 = phi i64 [ %call354, %then346 ], [ %ifval456, %merge382 ], !dbg !109
  br label %merge332, !dbg !109

then359:                                          ; preds = %else347
  %ctx362 = load i64, ptr %ctx, align 8, !dbg !114
  %xm.ptr363 = inttoptr i64 %ctx362 to ptr, !dbg !114
  %fget364 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr363), !dbg !114
  %call365 = call i64 @LLVMConstInt(i64 %fget364, i64 0, i64 0), !dbg !114
  store i64 %call365, ptr %ret_val, align 8, !dbg !114
  br label %merge361, !dbg !114

else360:                                          ; preds = %else347
  br label %merge361, !dbg !114

merge361:                                         ; preds = %else360, %then359
  %ifval366 = phi i64 [ %call365, %then359 ], [ 0, %else360 ], !dbg !114
  %ctx367 = load i64, ptr %ctx, align 8, !dbg !114
  %ret_val368 = load i64, ptr %ret_val, align 8, !dbg !114
  %call369 = call i64 @emit_defer_cleanup(i64 %ctx367, i64 %ret_val368), !dbg !114
  %use_typed370 = load i64, ptr %use_typed, align 8, !dbg !114
  %and.l371 = trunc i64 %use_typed370 to i1, !dbg !114
  br i1 %and.l371, label %and.rhs372, label %and.merge373, !dbg !114

and.rhs372:                                       ; preds = %merge361
  %streq374 = call i64 @str_eq(i64 %r.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !114
  %strne.cmp375 = icmp eq i64 %streq374, 0, !dbg !114
  %strne376 = zext i1 %strne.cmp375 to i64, !dbg !114
  %and.r377 = trunc i64 %strne376 to i1, !dbg !114
  br label %and.merge373, !dbg !114

and.merge373:                                     ; preds = %and.rhs372, %merge361
  %and378 = phi i64 [ 0, %merge361 ], [ %strne376, %and.rhs372 ], !dbg !114
  %cond379 = trunc i64 %and378 to i1, !dbg !114
  br i1 %cond379, label %then380, label %else381, !dbg !114

then380:                                          ; preds = %and.merge373
  %typed_ret = alloca i64, align 8, !dbg !115
  %ctx383 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr384 = inttoptr i64 %ctx383 to ptr, !dbg !115
  %fget385 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr384), !dbg !115
  %ret_val386 = load i64, ptr %ret_val, align 8, !dbg !115
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr388 = inttoptr i64 %ctx387 to ptr, !dbg !115
  %fget389 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr388), !dbg !115
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !115
  %fget392 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr391), !dbg !115
  %ctx393 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr394 = inttoptr i64 %ctx393 to ptr, !dbg !115
  %fget395 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr394), !dbg !115
  %ctx396 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr397 = inttoptr i64 %ctx396 to ptr, !dbg !115
  %fget398 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr397), !dbg !115
  %ctx399 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr400 = inttoptr i64 %ctx399 to ptr, !dbg !115
  %fget401 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr400), !dbg !115
  %ctx402 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr403 = inttoptr i64 %ctx402 to ptr, !dbg !115
  %fget404 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr403), !dbg !115
  %a.ptr405 = inttoptr i64 %r.i6426 to ptr, !dbg !115
  %call406 = call i64 @i64_to_typed_ret(i64 %fget385, i64 %ret_val386, ptr %a.ptr405, i64 %fget389, i64 %fget392, i64 %fget395, i64 %fget398, i64 %fget401, i64 %fget404), !dbg !115
  store i64 %call406, ptr %typed_ret, align 8, !dbg !115
    #dbg_declare(ptr %typed_ret, !38, !DIExpression(), !116)
  %actual_ret_is_ptr = alloca i64, align 8, !dbg !117
  store i64 0, ptr %actual_ret_is_ptr, align 8, !dbg !117
    #dbg_declare(ptr %actual_ret_is_ptr, !39, !DIExpression(), !118)
  %fn_val407 = load i64, ptr %fn_val, align 8, !dbg !117
  %ne408 = icmp ne i64 %fn_val407, 0, !dbg !117
  %ne.i64409 = zext i1 %ne408 to i64, !dbg !117
  %cond410 = trunc i64 %ne.i64409 to i1, !dbg !117
  br i1 %cond410, label %then411, label %else412, !dbg !117

else381:                                          ; preds = %and.merge373
  %ctx451 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr452 = inttoptr i64 %ctx451 to ptr, !dbg !109
  %fget453 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr452), !dbg !109
  %ret_val454 = load i64, ptr %ret_val, align 8, !dbg !109
  %call455 = call i64 @LLVMBuildRet(i64 %fget453, i64 %ret_val454), !dbg !109
  br label %merge382, !dbg !109

merge382:                                         ; preds = %else381, %merge436
  %ifval456 = phi i64 [ %call450, %merge436 ], [ %call455, %else381 ], !dbg !109
  br label %merge348, !dbg !109

then411:                                          ; preds = %then380
  %fn_val414 = load i64, ptr %fn_val, align 8, !dbg !119
  %call415 = call i64 @LLVMGlobalGetValueType(i64 %fn_val414), !dbg !119
  %fn_llvm_ty = alloca i64, align 8, !dbg !119
  store i64 %call415, ptr %fn_llvm_ty, align 8, !dbg !119
    #dbg_declare(ptr %fn_llvm_ty, !40, !DIExpression(), !120)
  %call416 = call i64 @LLVMGetReturnType(i64 %call415), !dbg !121
  %fn_ret_llvm = alloca i64, align 8, !dbg !121
  store i64 %call416, ptr %fn_ret_llvm, align 8, !dbg !121
    #dbg_declare(ptr %fn_ret_llvm, !41, !DIExpression(), !122)
  %ctx417 = load i64, ptr %ctx, align 8, !dbg !123
  %xm.ptr418 = inttoptr i64 %ctx417 to ptr, !dbg !123
  %fget419 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr418), !dbg !123
  %eq420 = icmp eq i64 %call416, %fget419, !dbg !123
  %eq.i64421 = zext i1 %eq420 to i64, !dbg !123
  store i64 %eq.i64421, ptr %actual_ret_is_ptr, align 8, !dbg !123
  br label %merge413, !dbg !123

else412:                                          ; preds = %then380
  br label %merge413, !dbg !123

merge413:                                         ; preds = %else412, %then411
  %ifval422 = phi i64 [ %eq.i64421, %then411 ], [ 0, %else412 ], !dbg !123
  %actual_ret_is_ptr423 = load i64, ptr %actual_ret_is_ptr, align 8, !dbg !123
  %and.l424 = trunc i64 %actual_ret_is_ptr423 to i1, !dbg !123
  br i1 %and.l424, label %and.rhs425, label %and.merge426, !dbg !123

and.rhs425:                                       ; preds = %merge413
  %typed_ret427 = load i64, ptr %typed_ret, align 8, !dbg !123
  %ret_val428 = load i64, ptr %ret_val, align 8, !dbg !123
  %eq429 = icmp eq i64 %typed_ret427, %ret_val428, !dbg !123
  %eq.i64430 = zext i1 %eq429 to i64, !dbg !123
  %and.r431 = trunc i64 %eq.i64430 to i1, !dbg !123
  br label %and.merge426, !dbg !123

and.merge426:                                     ; preds = %and.rhs425, %merge413
  %and432 = phi i64 [ 0, %merge413 ], [ %eq.i64430, %and.rhs425 ], !dbg !123
  %cond433 = trunc i64 %and432 to i1, !dbg !123
  br i1 %cond433, label %then434, label %else435, !dbg !123

then434:                                          ; preds = %and.merge426
  %ctx437 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr438 = inttoptr i64 %ctx437 to ptr, !dbg !109
  %fget439 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr438), !dbg !109
  %ret_val440 = load i64, ptr %ret_val, align 8, !dbg !109
  %ctx441 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr442 = inttoptr i64 %ctx441 to ptr, !dbg !109
  %fget443 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr442), !dbg !109
  %call444 = call i64 @LLVMBuildIntToPtr(i64 %fget439, i64 %ret_val440, i64 %fget443, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !109
  store i64 %call444, ptr %typed_ret, align 8, !dbg !109
  br label %merge436, !dbg !109

else435:                                          ; preds = %and.merge426
  br label %merge436, !dbg !109

merge436:                                         ; preds = %else435, %then434
  %ifval445 = phi i64 [ %call444, %then434 ], [ 0, %else435 ], !dbg !109
  %ctx446 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr447 = inttoptr i64 %ctx446 to ptr, !dbg !109
  %fget448 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr447), !dbg !109
  %typed_ret449 = load i64, ptr %typed_ret, align 8, !dbg !109
  %call450 = call i64 @LLVMBuildRet(i64 %fget448, i64 %typed_ret449), !dbg !109
  br label %merge382, !dbg !109
}

declare i64 @Decl.Struct()

declare i64 @codegen_struct_decl(i64, i64)

declare i64 @Decl.Enum()

declare i64 @codegen_enum_decl(i64, i64)

declare i64 @Decl.Impl()

define internal void @codegen_impl_decl(ptr %0, ptr %1) !dbg !124 {
entry:
  %ctx = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %ctx, align 8, !dbg !128
  %d = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %d, align 8, !dbg !128
  %d1 = load i64, ptr %d, align 8, !dbg !130
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !130
  %fget = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr), !dbg !130
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !130
  %fset = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx2, i64 %fget), !dbg !130
  %d3 = load i64, ptr %d, align 8, !dbg !131
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !131
  %fget5 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr4), !dbg !131
  %methods = alloca i64, align 8, !dbg !131
  store i64 %fget5, ptr %methods, align 8, !dbg !131
    #dbg_declare(ptr %methods, !126, !DIExpression(), !132)
  %call = call i64 @List.len(i64 %fget5), !dbg !133
  %mi = alloca i64, align 8, !dbg !133
  store i64 0, ptr %mi, align 8, !dbg !133
  br label %for.cond, !dbg !133

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %mi, align 8, !dbg !133
  %cmp = icmp slt i64 %i, %call, !dbg !133
  br i1 %cmp, label %for.body, label %for.end, !dbg !133

for.body:                                         ; preds = %for.cond
  %mi6 = load i64, ptr %mi, align 8, !dbg !134
  %idx = call i64 @List.__index(i64 %fget5, i64 %mi6), !dbg !134
  %method = alloca i64, align 8, !dbg !134
  store i64 %idx, ptr %method, align 8, !dbg !134
    #dbg_declare(ptr %method, !127, !DIExpression(), !135)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !134
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !134
  %a.ptr8 = inttoptr i64 %idx to ptr, !dbg !134
  call void @codegen_fn_decl(ptr %a.ptr, ptr %a.ptr8), !dbg !134
  br label %for.inc, !dbg !134

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %mi, align 8, !dbg !134
  %i.next = add i64 %i.cur, 1, !dbg !134
  store i64 %i.next, ptr %mi, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.end:                                          ; preds = %for.cond
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !136
  %fset10 = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !136
  ret void, !dbg !136
}

declare i64 @Decl.Trait()

define internal void @codegen_trait_decl(ptr %0, ptr %1) !dbg !137 {
entry:
  %ctx = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %ctx, align 8, !dbg !138
  %d = alloca ptr, align 8, !dbg !138
  store ptr %1, ptr %d, align 8, !dbg !138
  ret void, !dbg !138
}

declare i64 @Decl.Use()

define void @codegen_use_decl(ptr %0, ptr %1) !dbg !145 {
entry:
  %ctx = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %ctx, align 8, !dbg !8
  %u = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %u, align 8, !dbg !8
  %u1 = load i64, ptr %u, align 8, !dbg !156
  %xm.ptr = inttoptr i64 %u1 to ptr, !dbg !156
  %fget = call i64 @UseDecl.__field_get_path(ptr %xm.ptr), !dbg !156
  %path = alloca i64, align 8, !dbg !156
  store i64 %fget, ptr %path, align 8, !dbg !156
    #dbg_declare(ptr %path, !147, !DIExpression(), !157)
  %call = call i64 @List.len(i64 %fget), !dbg !158
  %path_len = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %path_len, align 8, !dbg !158
    #dbg_declare(ptr %path_len, !148, !DIExpression(), !159)
  %lt = icmp slt i64 %call, 1, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret void, !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %fget, i64 0), !dbg !161
  %first = alloca i64, align 8, !dbg !161
  store i64 %idx, ptr %first, align 8, !dbg !161
    #dbg_declare(ptr %first, !149, !DIExpression(), !162)
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !161
  %and.l = trunc i64 %streq to i1, !dbg !161
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !161

and.rhs:                                          ; preds = %merge
  %ge = icmp sge i64 %call, 2, !dbg !161
  %ge.i64 = zext i1 %ge to i64, !dbg !161
  %and.r = trunc i64 %ge.i64 to i1, !dbg !161
  br label %and.merge, !dbg !161

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ge.i64, %and.rhs ], !dbg !161
  %cond2 = trunc i64 %and to i1, !dbg !161
  br i1 %cond2, label %then3, label %else4, !dbg !161

then3:                                            ; preds = %and.merge
  %idx6 = call i64 @List.__index(i64 %fget, i64 1), !dbg !163
  %module_name = alloca i64, align 8, !dbg !163
  store i64 %idx6, ptr %module_name, align 8, !dbg !163
    #dbg_declare(ptr %module_name, !150, !DIExpression(), !164)
  %call7 = call i64 @stdlib_is_known_module(i64 %idx6), !dbg !163
  %not.cmp = icmp eq i64 %call7, 0, !dbg !163
  %not = zext i1 %not.cmp to i64, !dbg !163
  %cond8 = trunc i64 %not to i1, !dbg !163
  br i1 %cond8, label %then9, label %else10, !dbg !163

else4:                                            ; preds = %and.merge
  br label %merge5, !dbg !165

merge5:                                           ; preds = %else4
  %u14 = load i64, ptr %u, align 8, !dbg !166
  %xm.ptr15 = inttoptr i64 %u14 to ptr, !dbg !166
  %fget16 = call i64 @UseDecl.__field_get_names(ptr %xm.ptr15), !dbg !166
  %names = alloca i64, align 8, !dbg !166
  store i64 %fget16, ptr %names, align 8, !dbg !166
    #dbg_declare(ptr %names, !151, !DIExpression(), !167)
  %call17 = call i64 @List.len(i64 %fget16), !dbg !168
  %name_count = alloca i64, align 8, !dbg !168
  store i64 %call17, ptr %name_count, align 8, !dbg !168
    #dbg_declare(ptr %name_count, !152, !DIExpression(), !169)
  %i = alloca i64, align 8, !dbg !170
  store i64 0, ptr %i, align 8, !dbg !170
    #dbg_declare(ptr %i, !153, !DIExpression(), !171)
  br label %while.cond, !dbg !172

then9:                                            ; preds = %then3
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !163
  %a.ptr = inttoptr i64 %idx6 to ptr, !dbg !163
  call void @eprint(ptr %a.ptr), !dbg !163
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !163
  br label %merge11, !dbg !163

else10:                                           ; preds = %then3
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !163
  %call13 = call i64 @stdlib_declare_module(i64 %ctx12, i64 %idx6), !dbg !163
  br label %merge11, !dbg !163

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 0, %then9 ], [ %call13, %else10 ], !dbg !163
  ret void, !dbg !165

while.cond:                                       ; preds = %merge29, %merge5
  %i18 = load i64, ptr %i, align 8, !dbg !172
  %lt19 = icmp slt i64 %i18, %call17, !dbg !172
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !172
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !172
  br i1 %cond21, label %while.body, label %while.end, !dbg !172

while.body:                                       ; preds = %while.cond
  %i22 = load i64, ptr %i, align 8, !dbg !173
  %idx23 = call i64 @List.__index(i64 %fget16, i64 %i22), !dbg !173
  %name = alloca i64, align 8, !dbg !173
  store i64 %idx23, ptr %name, align 8, !dbg !173
    #dbg_declare(ptr %name, !154, !DIExpression(), !174)
  %a.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !173
  %call25 = call i1 @is_screaming_case(ptr %a.ptr24), !dbg !173
  %p.i64 = zext i1 %call25 to i64, !dbg !173
  %cond26 = trunc i64 %p.i64 to i1, !dbg !173
  br i1 %cond26, label %then27, label %else28, !dbg !173

while.end:                                        ; preds = %while.cond
  ret void, !dbg !175

then27:                                           ; preds = %while.body
  %global = alloca i64, align 8, !dbg !176
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !176
  %fget32 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr31), !dbg !176
  %a.ptr33 = inttoptr i64 %idx23 to ptr, !dbg !176
  %call34 = call i64 @LLVMGetNamedGlobal(i64 %fget32, ptr %a.ptr33), !dbg !176
  store i64 %call34, ptr %global, align 8, !dbg !176
    #dbg_declare(ptr %global, !155, !DIExpression(), !177)
  %global35 = load i64, ptr %global, align 8, !dbg !176
  %eq = icmp eq i64 %global35, 0, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %cond36, label %then37, label %else38, !dbg !176

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !178

merge29:                                          ; preds = %else28, %merge39
  %ifval53 = phi i64 [ %call52, %merge39 ], [ 0, %else28 ], !dbg !178
  %i54 = load i64, ptr %i, align 8, !dbg !175
  %add = add i64 %i54, 1, !dbg !175
  store i64 %add, ptr %i, align 8, !dbg !175
  br label %while.cond, !dbg !175

then37:                                           ; preds = %then27
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !178
  %fget42 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr41), !dbg !178
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !178
  %fget45 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr44), !dbg !178
  %a.ptr46 = inttoptr i64 %idx23 to ptr, !dbg !178
  %call47 = call i64 @LLVMAddGlobal(i64 %fget42, i64 %fget45, ptr %a.ptr46), !dbg !178
  store i64 %call47, ptr %global, align 8, !dbg !178
  %global48 = load i64, ptr %global, align 8, !dbg !178
  call void @LLVMSetLinkage(i64 %global48, i64 0), !dbg !178
  br label %merge39, !dbg !178

else38:                                           ; preds = %then27
  br label %merge39, !dbg !178

merge39:                                          ; preds = %else38, %then37
  %ifval49 = phi i64 [ 0, %then37 ], [ 0, %else38 ], !dbg !178
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !178
  %global51 = load i64, ptr %global, align 8, !dbg !178
  %call52 = call i64 @CodegenCtx.define_sym(i64 %ctx50, i64 %idx23, i64 %global51, i64 1), !dbg !178
  br label %merge29, !dbg !178
}

declare i64 @Decl.Test()

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_test_names(i64)

declare i64 @Decl.TypeAlias()

declare i64 @Decl.Const()

define internal void @codegen_module_const(ptr %0, ptr %1) !dbg !179 {
entry:
  %ctx = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %ctx, align 8, !dbg !183
  %d = alloca ptr, align 8, !dbg !183
  store ptr %1, ptr %d, align 8, !dbg !183
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !188
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !188
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !188
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !188
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !188
  %fget4 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr3), !dbg !188
  %d5 = load i64, ptr %d, align 8, !dbg !188
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !188
  %fget7 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr6), !dbg !188
  %a.ptr = inttoptr i64 %fget7 to ptr, !dbg !188
  %call = call i64 @LLVMAddGlobal(i64 %fget, i64 %fget4, ptr %a.ptr), !dbg !188
  %global = alloca i64, align 8, !dbg !188
  store i64 %call, ptr %global, align 8, !dbg !188
    #dbg_declare(ptr %global, !181, !DIExpression(), !189)
  call void @LLVMSetLinkage(i64 %call, i64 0), !dbg !188
  call void @LLVMSetGlobalConstant(i64 %call, i32 1), !dbg !188
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !190
  %fget10 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr9), !dbg !190
  %d11 = load i64, ptr %d, align 8, !dbg !190
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !190
  %fget13 = call i64 @ModuleConst.__field_get_int_value(ptr %xm.ptr12), !dbg !190
  %call14 = call i64 @LLVMConstInt(i64 %fget10, i64 %fget13, i64 0), !dbg !190
  %init = alloca i64, align 8, !dbg !190
  store i64 %call14, ptr %init, align 8, !dbg !190
    #dbg_declare(ptr %init, !182, !DIExpression(), !191)
  call void @LLVMSetInitializer(i64 %call, i64 %call14), !dbg !190
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !190
  %d16 = load i64, ptr %d, align 8, !dbg !190
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !190
  %fget18 = call i64 @ModuleConst.__field_get_name(ptr %xm.ptr17), !dbg !190
  %call19 = call i64 @CodegenCtx.define_sym(i64 %ctx15, i64 %fget18, i64 %call14, i64 0), !dbg !190
  ret void, !dbg !190
}

declare i64 @Decl.Var()

define internal void @codegen_module_var(ptr %0, ptr %1) !dbg !192 {
entry:
  %ctx = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %ctx, align 8, !dbg !190
  %d = alloca ptr, align 8, !dbg !190
  store ptr %1, ptr %d, align 8, !dbg !190
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !196
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !196
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !196
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !196
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !196
  %fget4 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr3), !dbg !196
  %d5 = load i64, ptr %d, align 8, !dbg !196
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !196
  %fget7 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr6), !dbg !196
  %a.ptr = inttoptr i64 %fget7 to ptr, !dbg !196
  %call = call i64 @LLVMAddGlobal(i64 %fget, i64 %fget4, ptr %a.ptr), !dbg !196
  %global = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %global, align 8, !dbg !196
    #dbg_declare(ptr %global, !194, !DIExpression(), !197)
  call void @LLVMSetLinkage(i64 %call, i64 0), !dbg !196
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !198
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !198
  %fget10 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr9), !dbg !198
  %d11 = load i64, ptr %d, align 8, !dbg !198
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !198
  %fget13 = call i64 @ModuleVar.__field_get_int_value(ptr %xm.ptr12), !dbg !198
  %call14 = call i64 @LLVMConstInt(i64 %fget10, i64 %fget13, i64 0), !dbg !198
  %init = alloca i64, align 8, !dbg !198
  store i64 %call14, ptr %init, align 8, !dbg !198
    #dbg_declare(ptr %init, !195, !DIExpression(), !199)
  call void @LLVMSetInitializer(i64 %call, i64 %call14), !dbg !198
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !198
  %d16 = load i64, ptr %d, align 8, !dbg !198
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !198
  %fget18 = call i64 @ModuleVar.__field_get_name(ptr %xm.ptr17), !dbg !198
  %call19 = call i64 @CodegenCtx.define_sym(i64 %ctx15, i64 %fget18, i64 %call, i64 1), !dbg !198
  ret void, !dbg !198
}

declare i64 @Decl.Feature()

declare i64 @UseDecl.__field_get_path(i64)

declare i64 @List.__index(i64, i64)

declare i64 @stdlib_is_known_module(i64)

declare i64 @stdlib_declare_module(i64, i64)

declare i64 @UseDecl.__field_get_names(i64)

define i1 @is_screaming_case(ptr %0) !dbg !43 {
entry:
  %name = alloca ptr, align 8, !dbg !175
  store ptr %0, ptr %name, align 8, !dbg !175
  %name1 = load ptr, ptr %name, align 8, !dbg !200
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !200
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !200
  %call = call i64 @strlen(ptr %a.ptr), !dbg !200
  %n = alloca i64, align 8, !dbg !200
  store i64 %call, ptr %n, align 8, !dbg !200
    #dbg_declare(ptr %n, !45, !DIExpression(), !201)
  %eq = icmp eq i64 %call, 0, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  ret i1 false, !dbg !202

else:                                             ; preds = %entry
  br label %merge, !dbg !202

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !203
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !203
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !203
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !203
  %first = alloca i64, align 8, !dbg !203
  store i64 %call5, ptr %first, align 8, !dbg !203
    #dbg_declare(ptr %first, !46, !DIExpression(), !204)
  %lt = icmp slt i64 %call5, 65, !dbg !203
  %lt.i64 = zext i1 %lt to i64, !dbg !203
  %or.l = trunc i64 %lt.i64 to i1, !dbg !203
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !203

or.rhs:                                           ; preds = %merge
  %gt = icmp sgt i64 %call5, 90, !dbg !203
  %gt.i64 = zext i1 %gt to i64, !dbg !203
  br label %or.merge, !dbg !203

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %gt.i64, %or.rhs ], !dbg !203
  %cond6 = trunc i64 %or to i1, !dbg !203
  br i1 %cond6, label %then7, label %else8, !dbg !203

then7:                                            ; preds = %or.merge
  ret i1 false, !dbg !205

else8:                                            ; preds = %or.merge
  br label %merge9, !dbg !205

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !206
  store i64 1, ptr %i, align 8, !dbg !206
    #dbg_declare(ptr %i, !47, !DIExpression(), !207)
  br label %while.cond, !dbg !208

while.cond:                                       ; preds = %merge22, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !208
  %lt11 = icmp slt i64 %i10, %call, !dbg !208
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !208
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !208
  br i1 %cond13, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %name14 = load ptr, ptr %name, align 8, !dbg !209
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !209
  %i16 = load i64, ptr %i, align 8, !dbg !209
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !209
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %i16), !dbg !209
  %c = alloca i64, align 8, !dbg !209
  store i64 %call18, ptr %c, align 8, !dbg !209
    #dbg_declare(ptr %c, !48, !DIExpression(), !210)
  %ge = icmp sge i64 %call18, 65, !dbg !209
  %ge.i64 = zext i1 %ge to i64, !dbg !209
  %and.l = trunc i64 %ge.i64 to i1, !dbg !209
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !209

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !42

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %call18, 90, !dbg !209
  %le.i64 = zext i1 %le to i64, !dbg !209
  %and.r = trunc i64 %le.i64 to i1, !dbg !209
  br label %and.merge, !dbg !209

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !209
  %cond19 = trunc i64 %and to i1, !dbg !209
  br i1 %cond19, label %then20, label %else21, !dbg !209

then20:                                           ; preds = %and.merge
  %i23 = load i64, ptr %i, align 8, !dbg !211
  %add = add i64 %i23, 1, !dbg !211
  store i64 %add, ptr %i, align 8, !dbg !211
  br label %merge22, !dbg !211

else21:                                           ; preds = %and.merge
  %ge24 = icmp sge i64 %call18, 48, !dbg !211
  %ge.i6425 = zext i1 %ge24 to i64, !dbg !211
  %and.l26 = trunc i64 %ge.i6425 to i1, !dbg !211
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !211

merge22:                                          ; preds = %merge36, %then20
  %ifval47 = phi i64 [ %add, %then20 ], [ %ifval, %merge36 ], !dbg !212
  br label %while.cond, !dbg !212

and.rhs27:                                        ; preds = %else21
  %le29 = icmp sle i64 %call18, 57, !dbg !211
  %le.i6430 = zext i1 %le29 to i64, !dbg !211
  %and.r31 = trunc i64 %le.i6430 to i1, !dbg !211
  br label %and.merge28, !dbg !211

and.merge28:                                      ; preds = %and.rhs27, %else21
  %and32 = phi i64 [ 0, %else21 ], [ %le.i6430, %and.rhs27 ], !dbg !211
  %cond33 = trunc i64 %and32 to i1, !dbg !211
  br i1 %cond33, label %then34, label %else35, !dbg !211

then34:                                           ; preds = %and.merge28
  %i37 = load i64, ptr %i, align 8, !dbg !213
  %add38 = add i64 %i37, 1, !dbg !213
  store i64 %add38, ptr %i, align 8, !dbg !213
  br label %merge36, !dbg !213

else35:                                           ; preds = %and.merge28
  %eq39 = icmp eq i64 %call18, 95, !dbg !213
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !213
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !213
  br i1 %cond41, label %then42, label %else43, !dbg !213

merge36:                                          ; preds = %merge44, %then34
  %ifval = phi i64 [ %add38, %then34 ], [ %add46, %merge44 ], !dbg !212
  br label %merge22, !dbg !212

then42:                                           ; preds = %else35
  %i45 = load i64, ptr %i, align 8, !dbg !214
  %add46 = add i64 %i45, 1, !dbg !214
  store i64 %add46, ptr %i, align 8, !dbg !214
  br label %merge44, !dbg !214

else43:                                           ; preds = %else35
  ret i1 false, !dbg !212

merge44:                                          ; preds = %then42
  br label %merge36, !dbg !212
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.define_sym(i64, i64, i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @CodegenCtx.__field_get_current_impl_type(i64)

define internal ptr @ret_ty_name(ptr %0) !dbg !215 {
entry:
  %d = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %d, align 8, !dbg !111
  %d1 = load i64, ptr %d, align 8, !dbg !111
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !111
  %fget = call i64 @FnDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !111
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %tag = and i64 %fget, 255, !dbg !111
  %tag.val = call i64 @Option.Some(), !dbg !111
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

match.end:                                        ; preds = %match.next, %match.end4
  %match.val38 = load i64, ptr %match.res, align 8, !dbg !216
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !217

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !111
  %match.res2 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res2, align 8, !dbg !111
  %is.null = icmp eq i64 %payload, 0, !dbg !111
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !111

match.next:                                       ; preds = %entry
  %tag.val36 = call i64 @Option.None(), !dbg !218
  %match.cmp37 = icmp eq i64 %tag, %tag.val36, !dbg !218
  br i1 %match.cmp37, label %match.arm35, label %match.end, !dbg !218

tag.gep:                                          ; preds = %match.arm
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !111
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !111
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !111
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !111
  br label %tag.done, !dbg !111

tag.null:                                         ; preds = %match.arm
  %tag.mask = and i64 %payload, 255, !dbg !111
  br label %tag.done, !dbg !111

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag3 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !111
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !111
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !111
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !111
  %ctag = zext i8 %ctag.i8 to i64, !dbg !111
  %match.cmp6 = icmp eq i64 %tag3, %ctag, !dbg !111
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !111

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !218
  store i64 %match.val, ptr %match.res, align 8, !dbg !218
  br label %match.end, !dbg !218

match.arm5:                                       ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !111
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !111
  %payload8 = load i64, ptr %pay.ptr, align 8, !dbg !111
  %xm.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !219
  %fget10 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr9), !dbg !219
  %ret.ptr = inttoptr i64 %fget10 to ptr, !dbg !219
  ret ptr %ret.ptr, !dbg !219

match.next7:                                      ; preds = %tag.done
  %ctor.ptr12 = call ptr @TypeExpr.Ref(), !dbg !219
  %ctag.ptr13 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr12, i32 0, i32 0, !dbg !219
  %ctag.i814 = load i8, ptr %ctag.ptr13, align 1, !dbg !219
  %ctag15 = zext i8 %ctag.i814 to i64, !dbg !219
  %match.cmp16 = icmp eq i64 %tag3, %ctag15, !dbg !219
  br i1 %match.cmp16, label %match.arm11, label %match.next17, !dbg !219

match.arm11:                                      ; preds = %match.next7
  %subj.ptr218 = inttoptr i64 %payload to ptr, !dbg !219
  %pay.ptr19 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr218, i32 0, i32 1, !dbg !219
  %payload20 = load i64, ptr %pay.ptr19, align 8, !dbg !219
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !220

match.next17:                                     ; preds = %match.next7
  %ctor.ptr22 = call ptr @TypeExpr.Generic(), !dbg !220
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !220
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !220
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !220
  %match.cmp26 = icmp eq i64 %tag3, %ctag25, !dbg !220
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !220

match.arm21:                                      ; preds = %match.next17
  %subj.ptr228 = inttoptr i64 %payload to ptr, !dbg !220
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !220
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !220
  %xm.ptr31 = inttoptr i64 %payload30 to ptr, !dbg !221
  %fget32 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr31), !dbg !221
  %ret.ptr33 = inttoptr i64 %fget32 to ptr, !dbg !221
  ret ptr %ret.ptr33, !dbg !221

match.next27:                                     ; preds = %match.next17
  br label %match.arm34, !dbg !221

match.arm34:                                      ; preds = %match.next27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !218

match.arm35:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !216
}

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

define internal void @build_and_register_typed_fn_type(ptr %0, ptr %1, ptr %2) !dbg !222 {
entry:
  %ctx = alloca ptr, align 8, !dbg !231
  store ptr %0, ptr %ctx, align 8, !dbg !231
  %fn_name = alloca ptr, align 8, !dbg !231
  store ptr %1, ptr %fn_name, align 8, !dbg !231
  %d = alloca ptr, align 8, !dbg !231
  store ptr %2, ptr %d, align 8, !dbg !231
  %d1 = load i64, ptr %d, align 8, !dbg !233
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !233
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !233
  %r.i64 = ptrtoint ptr %call to i64, !dbg !233
  %ret_name = alloca i64, align 8, !dbg !233
  store i64 %r.i64, ptr %ret_name, align 8, !dbg !233
    #dbg_declare(ptr %ret_name, !224, !DIExpression(), !234)
  %typed_ret = alloca i64, align 8, !dbg !235
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !235
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !235
  store i64 %fget, ptr %typed_ret, align 8, !dbg !235
    #dbg_declare(ptr %typed_ret, !225, !DIExpression(), !236)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !235
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !235
  %strne = zext i1 %strne.cmp to i64, !dbg !235
  %cond = trunc i64 %strne to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !237
  %call4 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx3, i64 %r.i64), !dbg !237
  store i64 %call4, ptr %typed_ret, align 8, !dbg !237
  br label %merge, !dbg !237

else:                                             ; preds = %entry
  br label %merge, !dbg !237

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !237
  %d5 = load i64, ptr %d, align 8, !dbg !238
  %xm.ptr6 = inttoptr i64 %d5 to ptr, !dbg !238
  %fget7 = call i64 @FnDecl.__field_get_params(ptr %xm.ptr6), !dbg !238
  %params = alloca i64, align 8, !dbg !238
  store i64 %fget7, ptr %params, align 8, !dbg !238
    #dbg_declare(ptr %params, !226, !DIExpression(), !239)
  %call8 = call i64 @List.len(i64 %fget7), !dbg !240
  %pc = alloca i64, align 8, !dbg !240
  store i64 %call8, ptr %pc, align 8, !dbg !240
    #dbg_declare(ptr %pc, !227, !DIExpression(), !241)
  %typed_params = alloca i64, align 8, !dbg !242
  %call9 = call i64 @List.new(), !dbg !242
  store i64 %call9, ptr %typed_params, align 8, !dbg !242
    #dbg_declare(ptr %typed_params, !228, !DIExpression(), !243)
  %pi = alloca i64, align 8, !dbg !244
  store i64 0, ptr %pi, align 8, !dbg !244
  br label %for.cond, !dbg !244

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !244
  %cmp = icmp slt i64 %i, %call8, !dbg !244
  br i1 %cmp, label %for.body, label %for.end, !dbg !244

for.body:                                         ; preds = %for.cond
  %pi10 = load i64, ptr %pi, align 8, !dbg !245
  %idx = call i64 @List.__index(i64 %fget7, i64 %pi10), !dbg !245
  %call11 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !245
  %pte = alloca i64, align 8, !dbg !245
  store i64 %call11, ptr %pte, align 8, !dbg !245
    #dbg_declare(ptr %pte, !229, !DIExpression(), !246)
  %typed_params12 = load i64, ptr %typed_params, align 8, !dbg !245
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !245
  %a.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !245
  %a.ptr15 = inttoptr i64 %call11 to ptr, !dbg !245
  %call16 = call i64 @resolve_type_expr_to_llvm(ptr %a.ptr14, ptr %a.ptr15), !dbg !245
  %call17 = call i64 @List.push(i64 %typed_params12, i64 %call16), !dbg !245
  br label %for.inc, !dbg !245

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %pi, align 8, !dbg !245
  %i.next = add i64 %i.cur, 1, !dbg !245
  store i64 %i.next, ptr %pi, align 8, !dbg !245
  br label %for.cond, !dbg !245

for.end:                                          ; preds = %for.cond
  %typed_fn_ty = alloca i64, align 8, !dbg !247
  %typed_ret18 = load i64, ptr %typed_ret, align 8, !dbg !247
  %call19 = call i64 @vela_make_fn_type_typed(i64 %typed_ret18, i64 0, i64 0), !dbg !247
  store i64 %call19, ptr %typed_fn_ty, align 8, !dbg !247
    #dbg_declare(ptr %typed_fn_ty, !230, !DIExpression(), !248)
  %gt = icmp sgt i64 %call8, 0, !dbg !247
  %gt.i64 = zext i1 %gt to i64, !dbg !247
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !247
  br i1 %cond20, label %then21, label %else22, !dbg !247

then21:                                           ; preds = %for.end
  %typed_ret24 = load i64, ptr %typed_ret, align 8, !dbg !249
  %typed_params25 = load i64, ptr %typed_params, align 8, !dbg !249
  %call26 = call i64 @vela_make_fn_type_typed(i64 %typed_ret24, i64 %typed_params25, i64 0), !dbg !249
  store i64 %call26, ptr %typed_fn_ty, align 8, !dbg !249
  br label %merge23, !dbg !249

else22:                                           ; preds = %for.end
  br label %merge23, !dbg !249

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %call26, %then21 ], [ 0, %else22 ], !dbg !249
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !249
  %fn_name29 = load ptr, ptr %fn_name, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %fn_name29 to i64, !dbg !249
  %typed_fn_ty30 = load i64, ptr %typed_fn_ty, align 8, !dbg !249
  %call31 = call i64 @CodegenCtx.register_fn_type(i64 %ctx28, i64 %v.i64, i64 %typed_fn_ty30), !dbg !249
  ret void, !dbg !249
}

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

define internal i64 @make_fn_type_all_i64(ptr %0, i64 %1, i64 %2) !dbg !232 {
entry:
  %ctx = alloca ptr, align 8, !dbg !250
  store ptr %0, ptr %ctx, align 8, !dbg !250
  %ret = alloca i64, align 8, !dbg !250
  store i64 %1, ptr %ret, align 8, !dbg !250
  %count = alloca i64, align 8, !dbg !250
  store i64 %2, ptr %count, align 8, !dbg !250
  %ret1 = load i64, ptr %ret, align 8, !dbg !231
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !231
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !231
  %count3 = load i64, ptr %count, align 8, !dbg !231
  %call = call i64 @vela_make_fn_type_i64(i64 %ret1, i64 %fget, i64 %count3, i64 0), !dbg !231
  ret i64 %call, !dbg !231
}

declare i64 @FnDecl.__field_get_is_pub(i64)

declare i64 @FnDecl.__field_get_has_body(i64)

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

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

define ptr @resolve_param_type_name(ptr %0) !dbg !252 {
entry:
  %te = alloca ptr, align 8, !dbg !217
  store ptr %0, ptr %te, align 8, !dbg !217
  %te1 = load ptr, ptr %te, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !217
  %match.res = alloca i64, align 8, !dbg !217
  store i64 0, ptr %match.res, align 8, !dbg !217
  %is.null = icmp eq i64 %v.i64, 0, !dbg !217
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !217

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !217
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !217
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !217
  br label %tag.done, !dbg !217

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !217
  br label %tag.done, !dbg !217

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !217
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !217
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !217
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !217
  %ctag = zext i8 %ctag.i8 to i64, !dbg !217
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !217
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !217

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !255
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !256

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !217
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !217
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !217
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !257
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !257
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !257
  ret ptr %ret.ptr, !dbg !257

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Ref(), !dbg !257
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !257
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !257
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !257
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !257
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !257

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !257
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !257
  %call = call i64 @RefTypeExpr.__field_get_elem(i64 %payload11), !dbg !258
  %inner = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %inner, align 8, !dbg !258
    #dbg_declare(ptr %inner, !254, !DIExpression(), !259)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !260
  %call12 = call ptr @resolve_param_type_name(ptr %a.ptr), !dbg !260
  %r.i64 = ptrtoint ptr %call12 to i64, !dbg !260
  %ret.ptr13 = inttoptr i64 %r.i64 to ptr, !dbg !260
  ret ptr %ret.ptr13, !dbg !260

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @TypeExpr.Generic(), !dbg !260
  %ctag.ptr16 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !260
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !260
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !260
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !260
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !260

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !260
  %pay.ptr22 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr221, i32 0, i32 1, !dbg !260
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !260
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !261
  %fget25 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr24), !dbg !261
  %ret.ptr26 = inttoptr i64 %fget25 to ptr, !dbg !261
  ret ptr %ret.ptr26, !dbg !261

match.next20:                                     ; preds = %match.next8
  br label %match.arm27, !dbg !261

match.arm27:                                      ; preds = %match.next20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !255
}

define internal ptr @resolve_param_type_for_abi(ptr %0) !dbg !251 {
entry:
  %te = alloca ptr, align 8, !dbg !262
  store ptr %0, ptr %te, align 8, !dbg !262
  %te1 = load ptr, ptr %te, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !262
  %match.res = alloca i64, align 8, !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  %is.null = icmp eq i64 %v.i64, 0, !dbg !262
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !262

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !262
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !262
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !262
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !262
  br label %tag.done, !dbg !262

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !262
  br label %tag.done, !dbg !262

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !262
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !262
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !262
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !262
  %ctag = zext i8 %ctag.i8 to i64, !dbg !262
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !262
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !262

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !264
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !250

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !262
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !262
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !265

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Named(), !dbg !265
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !265
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !265
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !265
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !265
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !265

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !265
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !265
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !265
  %xm.ptr = inttoptr i64 %payload11 to ptr, !dbg !266
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !266
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !266
  ret ptr %ret.ptr, !dbg !266

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @TypeExpr.Generic(), !dbg !266
  %ctag.ptr14 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !266
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !266
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !266
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !266
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !266

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !266
  %pay.ptr20 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr219, i32 0, i32 1, !dbg !266
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !266
  %xm.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !267
  %fget23 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr22), !dbg !267
  %ret.ptr24 = inttoptr i64 %fget23 to ptr, !dbg !267
  ret ptr %ret.ptr24, !dbg !267

match.next18:                                     ; preds = %match.next8
  br label %match.arm25, !dbg !267

match.arm25:                                      ; preds = %match.next18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !264
}

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @FnDecl.__field_get_body_block(i64)

define i64 @codegen_block(ptr %0, ptr %1) !dbg !268 {
entry:
  %ctx = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %ctx, align 8, !dbg !138
  %block = alloca ptr, align 8, !dbg !138
  store ptr %1, ptr %block, align 8, !dbg !138
  %last_val = alloca i64, align 8, !dbg !274
  store i64 0, ptr %last_val, align 8, !dbg !274
    #dbg_declare(ptr %last_val, !270, !DIExpression(), !275)
  %block1 = load i64, ptr %block, align 8, !dbg !276
  %xm.ptr = inttoptr i64 %block1 to ptr, !dbg !276
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !276
  %stmts = alloca i64, align 8, !dbg !276
  store i64 %fget, ptr %stmts, align 8, !dbg !276
    #dbg_declare(ptr %stmts, !271, !DIExpression(), !277)
  %call = call i64 @List.len(i64 %fget), !dbg !278
  %stmt_count = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %stmt_count, align 8, !dbg !278
    #dbg_declare(ptr %stmt_count, !272, !DIExpression(), !279)
  %si = alloca i64, align 8, !dbg !280
  store i64 0, ptr %si, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %si, align 8, !dbg !280
  %cmp = icmp slt i64 %i, %call, !dbg !280
  br i1 %cmp, label %for.body, label %for.end, !dbg !280

for.body:                                         ; preds = %for.cond
  %si2 = load i64, ptr %si, align 8, !dbg !281
  %idx = call i64 @List.__index(i64 %fget, i64 %si2), !dbg !281
  %stmt = alloca i64, align 8, !dbg !281
  store i64 %idx, ptr %stmt, align 8, !dbg !281
    #dbg_declare(ptr %stmt, !273, !DIExpression(), !282)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !283
  %call4 = call i64 @codegen_stmt(i64 %ctx3, i64 %idx), !dbg !283
  store i64 %call4, ptr %last_val, align 8, !dbg !283
  br label %for.inc, !dbg !283

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %si, align 8, !dbg !283
  %i.next = add i64 %i.cur, 1, !dbg !283
  store i64 %i.next, ptr %si, align 8, !dbg !283
  br label %for.cond, !dbg !283

for.end:                                          ; preds = %for.cond
  %last_val5 = load i64, ptr %last_val, align 8, !dbg !284
  ret i64 %last_val5, !dbg !284
}

define internal i1 @block_has_terminator(ptr %0) !dbg !184 {
entry:
  %ctx = alloca ptr, align 8, !dbg !284
  store ptr %0, ptr %ctx, align 8, !dbg !284
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !285
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !285
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !285
  %call = call i64 @LLVMGetInsertBlock(i64 %fget), !dbg !285
  %bb = alloca i64, align 8, !dbg !285
  store i64 %call, ptr %bb, align 8, !dbg !285
    #dbg_declare(ptr %bb, !186, !DIExpression(), !286)
  %eq = icmp eq i64 %call, 0, !dbg !285
  %eq.i64 = zext i1 %eq to i64, !dbg !285
  %cond = trunc i64 %eq.i64 to i1, !dbg !285
  br i1 %cond, label %then, label %else, !dbg !285

then:                                             ; preds = %entry
  ret i1 false, !dbg !287

else:                                             ; preds = %entry
  br label %merge, !dbg !287

merge:                                            ; preds = %else
  %call2 = call i64 @LLVMGetBasicBlockTerminator(i64 %call), !dbg !288
  %term = alloca i64, align 8, !dbg !288
  store i64 %call2, ptr %term, align 8, !dbg !288
    #dbg_declare(ptr %term, !187, !DIExpression(), !289)
  %ne = icmp ne i64 %call2, 0, !dbg !183
  %ne.i64 = zext i1 %ne to i64, !dbg !183
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !183
  ret i1 %r.i1, !dbg !183
}

declare i64 @emit_defer_cleanup(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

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

define internal i64 @resolve_type_expr_to_llvm(ptr %0, ptr %1) !dbg !263 {
entry:
  %ctx = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %ctx, align 8, !dbg !256
  %te = alloca ptr, align 8, !dbg !256
  store ptr %1, ptr %te, align 8, !dbg !256
  %te1 = load ptr, ptr %te, align 8, !dbg !256
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !256
  %match.res = alloca i64, align 8, !dbg !256
  store i64 0, ptr %match.res, align 8, !dbg !256
  %is.null = icmp eq i64 %v.i64, 0, !dbg !256
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !256

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !256
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !256
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !256
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !256
  br label %tag.done, !dbg !256

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !256
  br label %tag.done, !dbg !256

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !256
  %ctor.ptr = call ptr @TypeExpr.Ref(), !dbg !256
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !256
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !256
  %ctag = zext i8 %ctag.i8 to i64, !dbg !256
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !256
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !256

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !290
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !262
  %fget40 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr39), !dbg !262
  ret i64 %fget40, !dbg !262

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !256
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !256
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !256
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !291
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !291
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !291
  ret i64 %fget, !dbg !291

match.next:                                       ; preds = %tag.done
  %ctor.ptr4 = call ptr @TypeExpr.Generic(), !dbg !291
  %ctag.ptr5 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr4, i32 0, i32 0, !dbg !291
  %ctag.i86 = load i8, ptr %ctag.ptr5, align 1, !dbg !291
  %ctag7 = zext i8 %ctag.i86 to i64, !dbg !291
  %match.cmp8 = icmp eq i64 %tag, %ctag7, !dbg !291
  br i1 %match.cmp8, label %match.arm3, label %match.next9, !dbg !291

match.arm3:                                       ; preds = %match.next
  %subj.ptr210 = inttoptr i64 %v.i64 to ptr, !dbg !291
  %pay.ptr11 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr210, i32 0, i32 1, !dbg !291
  %payload12 = load i64, ptr %pay.ptr11, align 8, !dbg !291
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !292
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !292
  ret i64 %fget15, !dbg !292

match.next9:                                      ; preds = %match.next
  %ctor.ptr17 = call ptr @TypeExpr.Named(), !dbg !292
  %ctag.ptr18 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr17, i32 0, i32 0, !dbg !292
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !292
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !292
  %match.cmp21 = icmp eq i64 %tag, %ctag20, !dbg !292
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !292

match.arm16:                                      ; preds = %match.next9
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !292
  %pay.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !292
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !292
  %xm.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !292
  %fget27 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr26), !dbg !292
  %streq = call i64 @str_eq(i64 %fget27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !292
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !292
  %strne = zext i1 %strne.cmp to i64, !dbg !292
  %cond = trunc i64 %strne to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

match.next22:                                     ; preds = %match.next9
  br label %match.arm34, !dbg !293

then:                                             ; preds = %match.arm16
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !294
  %xm.ptr29 = inttoptr i64 %payload25 to ptr, !dbg !294
  %fget30 = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr29), !dbg !294
  %call = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx28, i64 %fget30), !dbg !294
  ret i64 %call, !dbg !294

else:                                             ; preds = %match.arm16
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !293
  %fget33 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr32), !dbg !293
  ret i64 %fget33, !dbg !293

match.arm34:                                      ; preds = %match.next22
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !290
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !290
  %fget37 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr36), !dbg !290
  ret i64 %fget37, !dbg !290
}

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define void @pre_register_fn_types(ptr %0, ptr %1) !dbg !295 {
entry:
  %ctx = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %ctx, align 8, !dbg !249
  %decls = alloca ptr, align 8, !dbg !249
  store ptr %1, ptr %decls, align 8, !dbg !249
  %call = call i64 @abi_is_typed(), !dbg !249
  %eq = icmp eq i64 %call, 0, !dbg !249
  %eq.i64 = zext i1 %eq to i64, !dbg !249
  %cond = trunc i64 %eq.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  ret void, !dbg !308

else:                                             ; preds = %entry
  br label %merge, !dbg !308

merge:                                            ; preds = %else
  %decls1 = load i64, ptr %decls, align 8, !dbg !309
  %call2 = call i64 @List.len(i64 %decls1), !dbg !309
  %n = alloca i64, align 8, !dbg !309
  store i64 %call2, ptr %n, align 8, !dbg !309
    #dbg_declare(ptr %n, !297, !DIExpression(), !310)
  %i = alloca i64, align 8, !dbg !311
  store i64 0, ptr %i, align 8, !dbg !311
  br label %for.cond, !dbg !311

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !311
  %cmp = icmp slt i64 %i3, %call2, !dbg !311
  br i1 %cmp, label %for.body, label %for.end, !dbg !311

for.body:                                         ; preds = %for.cond
  %decls4 = load i64, ptr %decls, align 8, !dbg !312
  %i5 = load i64, ptr %i, align 8, !dbg !312
  %idx = call i64 @List.__index(i64 %decls4, i64 %i5), !dbg !312
  %decl = alloca i64, align 8, !dbg !312
  store i64 %idx, ptr %decl, align 8, !dbg !312
    #dbg_declare(ptr %decl, !298, !DIExpression(), !313)
  %match.res = alloca i64, align 8, !dbg !312
  store i64 0, ptr %match.res, align 8, !dbg !312
  %is.null = icmp eq i64 %idx, 0, !dbg !312
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !312

for.inc:                                          ; preds = %match.end
  %i.cur94 = load i64, ptr %i, align 8, !dbg !314
  %i.next95 = add i64 %i.cur94, 1, !dbg !314
  store i64 %i.next95, ptr %i, align 8, !dbg !314
  br label %for.cond, !dbg !314

for.end:                                          ; preds = %for.cond
  ret void, !dbg !314

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !312
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !312
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !312
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !312
  br label %tag.done, !dbg !312

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !312
  br label %tag.done, !dbg !312

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !312
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !312
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !312
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !312
  %ctag = zext i8 %ctag.i8 to i64, !dbg !312
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !312
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !312

match.end:                                        ; preds = %match.arm93, %for.end71, %for.end36, %merge10
  %match.val = load i64, ptr %match.res, align 8, !dbg !314
  br label %for.inc, !dbg !314

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !312
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !312
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !312
  %fn_name = alloca i64, align 8, !dbg !315
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !315
  %fget = call i64 @FnDecl.__field_get_name(ptr %xm.ptr), !dbg !315
  store i64 %fget, ptr %fn_name, align 8, !dbg !315
    #dbg_declare(ptr %fn_name, !299, !DIExpression(), !316)
  %fn_name6 = load i64, ptr %fn_name, align 8, !dbg !315
  %streq = call i64 @str_eq(i64 %fn_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !315
  %cond7 = trunc i64 %streq to i1, !dbg !315
  br i1 %cond7, label %then8, label %else9, !dbg !315

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Decl.Impl(), !dbg !317
  %ctag.ptr22 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr21, i32 0, i32 0, !dbg !317
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !317
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !317
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !317
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !317

then8:                                            ; preds = %match.arm
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !317
  br label %merge10, !dbg !317

else9:                                            ; preds = %match.arm
  br label %merge10, !dbg !317

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), %then8 ], [ 0, %else9 ], !dbg !317
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !317
  %fn_name12 = load i64, ptr %fn_name, align 8, !dbg !317
  %a.ptr = inttoptr i64 %ctx11 to ptr, !dbg !317
  %a.ptr13 = inttoptr i64 %fn_name12 to ptr, !dbg !317
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !317
  call void @build_and_register_typed_fn_type(ptr %a.ptr, ptr %a.ptr13, ptr %a.ptr14), !dbg !317
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !317
  %fn_name16 = load i64, ptr %fn_name, align 8, !dbg !317
  %a.ptr17 = inttoptr i64 %ctx15 to ptr, !dbg !317
  %a.ptr18 = inttoptr i64 %fn_name16 to ptr, !dbg !317
  %a.ptr19 = inttoptr i64 %payload to ptr, !dbg !317
  call void @register_fn_param_types(ptr %a.ptr17, ptr %a.ptr18, ptr %a.ptr19), !dbg !317
  store i64 0, ptr %match.res, align 8, !dbg !317
  br label %match.end, !dbg !317

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %idx to ptr, !dbg !317
  %pay.ptr28 = getelementptr inbounds nuw %Decl, ptr %subj.ptr227, i32 0, i32 1, !dbg !317
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !317
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !318
  %fget31 = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr30), !dbg !318
  %methods = alloca i64, align 8, !dbg !318
  store i64 %fget31, ptr %methods, align 8, !dbg !318
    #dbg_declare(ptr %methods, !300, !DIExpression(), !319)
  %call32 = call i64 @List.len(i64 %fget31), !dbg !320
  %mi = alloca i64, align 8, !dbg !320
  store i64 0, ptr %mi, align 8, !dbg !320
  br label %for.cond33, !dbg !320

match.next26:                                     ; preds = %match.next
  %ctor.ptr56 = call ptr @Decl.Struct(), !dbg !321
  %ctag.ptr57 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr56, i32 0, i32 0, !dbg !321
  %ctag.i858 = load i8, ptr %ctag.ptr57, align 1, !dbg !321
  %ctag59 = zext i8 %ctag.i858 to i64, !dbg !321
  %match.cmp60 = icmp eq i64 %tag, %ctag59, !dbg !321
  br i1 %match.cmp60, label %match.arm55, label %match.next61, !dbg !321

for.cond33:                                       ; preds = %for.inc35, %match.arm20
  %i37 = load i64, ptr %mi, align 8, !dbg !320
  %cmp38 = icmp slt i64 %i37, %call32, !dbg !320
  br i1 %cmp38, label %for.body34, label %for.end36, !dbg !320

for.body34:                                       ; preds = %for.cond33
  %mi39 = load i64, ptr %mi, align 8, !dbg !322
  %idx40 = call i64 @List.__index(i64 %fget31, i64 %mi39), !dbg !322
  %m = alloca i64, align 8, !dbg !322
  store i64 %idx40, ptr %m, align 8, !dbg !322
    #dbg_declare(ptr %m, !301, !DIExpression(), !323)
  %call41 = call i64 @FnDecl.__field_get_name(i64 %idx40), !dbg !324
  %m_name = alloca i64, align 8, !dbg !324
  store i64 %call41, ptr %m_name, align 8, !dbg !324
    #dbg_declare(ptr %m_name, !302, !DIExpression(), !325)
  %xm.ptr42 = inttoptr i64 %payload29 to ptr, !dbg !321
  %fget43 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr42), !dbg !321
  %a.ptr44 = inttoptr i64 %fget43 to ptr, !dbg !321
  %a.ptr45 = inttoptr i64 %call41 to ptr, !dbg !321
  %call46 = call ptr @vela_str_concat3(ptr %a.ptr44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr %a.ptr45), !dbg !321
  %r.i64 = ptrtoint ptr %call46 to i64, !dbg !321
  %method_name = alloca i64, align 8, !dbg !321
  store i64 %r.i64, ptr %method_name, align 8, !dbg !321
    #dbg_declare(ptr %method_name, !303, !DIExpression(), !326)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !321
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !321
  %a.ptr49 = inttoptr i64 %r.i64 to ptr, !dbg !321
  %a.ptr50 = inttoptr i64 %idx40 to ptr, !dbg !321
  call void @build_and_register_typed_fn_type(ptr %a.ptr48, ptr %a.ptr49, ptr %a.ptr50), !dbg !321
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !321
  %a.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !321
  %a.ptr53 = inttoptr i64 %r.i64 to ptr, !dbg !321
  %a.ptr54 = inttoptr i64 %idx40 to ptr, !dbg !321
  call void @register_fn_param_types(ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54), !dbg !321
  br label %for.inc35, !dbg !321

for.inc35:                                        ; preds = %for.body34
  %i.cur = load i64, ptr %mi, align 8, !dbg !321
  %i.next = add i64 %i.cur, 1, !dbg !321
  store i64 %i.next, ptr %mi, align 8, !dbg !321
  br label %for.cond33, !dbg !321

for.end36:                                        ; preds = %for.cond33
  br label %match.end, !dbg !321

match.arm55:                                      ; preds = %match.next26
  %subj.ptr262 = inttoptr i64 %idx to ptr, !dbg !321
  %pay.ptr63 = getelementptr inbounds nuw %Decl, ptr %subj.ptr262, i32 0, i32 1, !dbg !321
  %payload64 = load i64, ptr %pay.ptr63, align 8, !dbg !321
  %xm.ptr65 = inttoptr i64 %payload64 to ptr, !dbg !327
  %fget66 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr65), !dbg !327
  %smethods = alloca i64, align 8, !dbg !327
  store i64 %fget66, ptr %smethods, align 8, !dbg !327
    #dbg_declare(ptr %smethods, !304, !DIExpression(), !328)
  %call67 = call i64 @List.len(i64 %fget66), !dbg !329
  %smi = alloca i64, align 8, !dbg !329
  store i64 0, ptr %smi, align 8, !dbg !329
  br label %for.cond68, !dbg !329

match.next61:                                     ; preds = %match.next26
  br label %match.arm93, !dbg !314

for.cond68:                                       ; preds = %for.inc70, %match.arm55
  %i72 = load i64, ptr %smi, align 8, !dbg !329
  %cmp73 = icmp slt i64 %i72, %call67, !dbg !329
  br i1 %cmp73, label %for.body69, label %for.end71, !dbg !329

for.body69:                                       ; preds = %for.cond68
  %smi74 = load i64, ptr %smi, align 8, !dbg !330
  %idx75 = call i64 @List.__index(i64 %fget66, i64 %smi74), !dbg !330
  %sm = alloca i64, align 8, !dbg !330
  store i64 %idx75, ptr %sm, align 8, !dbg !330
    #dbg_declare(ptr %sm, !305, !DIExpression(), !331)
  %call76 = call i64 @FnDecl.__field_get_name(i64 %idx75), !dbg !332
  %sm_name = alloca i64, align 8, !dbg !332
  store i64 %call76, ptr %sm_name, align 8, !dbg !332
    #dbg_declare(ptr %sm_name, !306, !DIExpression(), !333)
  %xm.ptr77 = inttoptr i64 %payload64 to ptr, !dbg !314
  %fget78 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr77), !dbg !314
  %a.ptr79 = inttoptr i64 %fget78 to ptr, !dbg !314
  %a.ptr80 = inttoptr i64 %call76 to ptr, !dbg !314
  %call81 = call ptr @vela_str_concat3(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr80), !dbg !314
  %r.i6482 = ptrtoint ptr %call81 to i64, !dbg !314
  %smethod_name = alloca i64, align 8, !dbg !314
  store i64 %r.i6482, ptr %smethod_name, align 8, !dbg !314
    #dbg_declare(ptr %smethod_name, !307, !DIExpression(), !334)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !314
  %a.ptr85 = inttoptr i64 %r.i6482 to ptr, !dbg !314
  %a.ptr86 = inttoptr i64 %idx75 to ptr, !dbg !314
  call void @build_and_register_typed_fn_type(ptr %a.ptr84, ptr %a.ptr85, ptr %a.ptr86), !dbg !314
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !314
  %a.ptr89 = inttoptr i64 %r.i6482 to ptr, !dbg !314
  %a.ptr90 = inttoptr i64 %idx75 to ptr, !dbg !314
  call void @register_fn_param_types(ptr %a.ptr88, ptr %a.ptr89, ptr %a.ptr90), !dbg !314
  br label %for.inc70, !dbg !314

for.inc70:                                        ; preds = %for.body69
  %i.cur91 = load i64, ptr %smi, align 8, !dbg !314
  %i.next92 = add i64 %i.cur91, 1, !dbg !314
  store i64 %i.next92, ptr %smi, align 8, !dbg !314
  br label %for.cond68, !dbg !314

for.end71:                                        ; preds = %for.cond68
  br label %match.end, !dbg !314

match.arm93:                                      ; preds = %match.next61
  br label %match.end, !dbg !314
}

define internal void @register_fn_param_types(ptr %0, ptr %1, ptr %2) !dbg !335 {
entry:
  %ctx = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %ctx, align 8, !dbg !314
  %fn_name = alloca ptr, align 8, !dbg !314
  store ptr %1, ptr %fn_name, align 8, !dbg !314
  %d = alloca ptr, align 8, !dbg !314
  store ptr %2, ptr %d, align 8, !dbg !314
  %d1 = load i64, ptr %d, align 8, !dbg !343
  %a.ptr = inttoptr i64 %d1 to ptr, !dbg !343
  %call = call ptr @ret_ty_name(ptr %a.ptr), !dbg !343
  %r.i64 = ptrtoint ptr %call to i64, !dbg !343
  %fn_ret = alloca i64, align 8, !dbg !343
  store i64 %r.i64, ptr %fn_ret, align 8, !dbg !343
    #dbg_declare(ptr %fn_ret, !337, !DIExpression(), !344)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !343
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !343
  %strne = zext i1 %strne.cmp to i64, !dbg !343
  %cond = trunc i64 %strne to i1, !dbg !343
  br i1 %cond, label %then, label %else, !dbg !343

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !343
  %fn_name3 = load ptr, ptr %fn_name, align 8, !dbg !343
  %v.i64 = ptrtoint ptr %fn_name3 to i64, !dbg !343
  %call4 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx2, i64 %v.i64, i64 %r.i64), !dbg !343
  br label %merge, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !343
  %d5 = load i64, ptr %d, align 8, !dbg !345
  %xm.ptr = inttoptr i64 %d5 to ptr, !dbg !345
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !345
  %params = alloca i64, align 8, !dbg !345
  store i64 %fget, ptr %params, align 8, !dbg !345
    #dbg_declare(ptr %params, !338, !DIExpression(), !346)
  %call6 = call i64 @List.len(i64 %fget), !dbg !347
  %pc = alloca i64, align 8, !dbg !347
  store i64 %call6, ptr %pc, align 8, !dbg !347
    #dbg_declare(ptr %pc, !339, !DIExpression(), !348)
  %pi = alloca i64, align 8, !dbg !349
  store i64 0, ptr %pi, align 8, !dbg !349
  br label %for.cond, !dbg !349

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %pi, align 8, !dbg !349
  %cmp = icmp slt i64 %i, %call6, !dbg !349
  br i1 %cmp, label %for.body, label %for.end, !dbg !349

for.body:                                         ; preds = %for.cond
  %pi7 = load i64, ptr %pi, align 8, !dbg !350
  %idx = call i64 @List.__index(i64 %fget, i64 %pi7), !dbg !350
  %call8 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !350
  %pte = alloca i64, align 8, !dbg !350
  store i64 %call8, ptr %pte, align 8, !dbg !350
    #dbg_declare(ptr %pte, !340, !DIExpression(), !351)
  %a.ptr9 = inttoptr i64 %call8 to ptr, !dbg !352
  %call10 = call ptr @resolve_param_type_for_abi(ptr %a.ptr9), !dbg !352
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !352
  %pname = alloca i64, align 8, !dbg !352
  store i64 %r.i6411, ptr %pname, align 8, !dbg !352
    #dbg_declare(ptr %pname, !341, !DIExpression(), !353)
  %streq12 = call i64 @str_eq(i64 %r.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !352
  %strne.cmp13 = icmp eq i64 %streq12, 0, !dbg !352
  %strne14 = zext i1 %strne.cmp13 to i64, !dbg !352
  %cond15 = trunc i64 %strne14 to i1, !dbg !352
  br i1 %cond15, label %then16, label %else17, !dbg !352

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %pi, align 8, !dbg !354
  %i.next = add i64 %i.cur, 1, !dbg !354
  store i64 %i.next, ptr %pi, align 8, !dbg !354
  br label %for.cond, !dbg !354

for.end:                                          ; preds = %for.cond
  ret void, !dbg !354

then16:                                           ; preds = %for.body
  %fn_name19 = load ptr, ptr %fn_name, align 8, !dbg !354
  %v.i6420 = ptrtoint ptr %fn_name19 to i64, !dbg !354
  %pi21 = load i64, ptr %pi, align 8, !dbg !354
  %call22 = call ptr @digit_str(i64 %pi21), !dbg !354
  %r.i6423 = ptrtoint ptr %call22 to i64, !dbg !354
  %a.ptr24 = inttoptr i64 %v.i6420 to ptr, !dbg !354
  %a.ptr25 = inttoptr i64 %r.i6423 to ptr, !dbg !354
  %call26 = call ptr @vela_str_concat3(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25), !dbg !354
  %r.i6427 = ptrtoint ptr %call26 to i64, !dbg !354
  %key = alloca i64, align 8, !dbg !354
  store i64 %r.i6427, ptr %key, align 8, !dbg !354
    #dbg_declare(ptr %key, !342, !DIExpression(), !355)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !354
  %call29 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx28, i64 %r.i6427, i64 %r.i6411), !dbg !354
  br label %merge18, !dbg !354

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !354

merge18:                                          ; preds = %else17, %then16
  %ifval30 = phi i64 [ %call29, %then16 ], [ 0, %else17 ], !dbg !354
  br label %for.inc, !dbg !354
}

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @StructDecl.__field_get_name(i64)

define ptr @digit_str(i64 %0) !dbg !129 {
entry:
  %n = alloca i64, align 8, !dbg !354
  store i64 %0, ptr %n, align 8, !dbg !354
  %n1 = load i64, ptr %n, align 8, !dbg !354
  %eq = icmp eq i64 %n1, 0, !dbg !354
  %eq.i64 = zext i1 %eq to i64, !dbg !354
  %cond = trunc i64 %eq.i64 to i1, !dbg !354
  br i1 %cond, label %then, label %else, !dbg !354

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !356

else:                                             ; preds = %entry
  br label %merge, !dbg !356

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !356
  %eq3 = icmp eq i64 %n2, 1, !dbg !356
  %eq.i644 = zext i1 %eq3 to i64, !dbg !356
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !356
  br i1 %cond5, label %then6, label %else7, !dbg !356

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !357

else7:                                            ; preds = %merge
  br label %merge8, !dbg !357

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !357
  %eq10 = icmp eq i64 %n9, 2, !dbg !357
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !357
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !357
  br i1 %cond12, label %then13, label %else14, !dbg !357

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !358

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !358

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !358
  %eq17 = icmp eq i64 %n16, 3, !dbg !358
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !358
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !358
  br i1 %cond19, label %then20, label %else21, !dbg !358

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !359

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !359

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !359
  %eq24 = icmp eq i64 %n23, 4, !dbg !359
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !359
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !359
  br i1 %cond26, label %then27, label %else28, !dbg !359

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !360

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !360

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !360
  %eq31 = icmp eq i64 %n30, 5, !dbg !360
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !360
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !360
  br i1 %cond33, label %then34, label %else35, !dbg !360

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !361

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !361

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !361
  %eq38 = icmp eq i64 %n37, 6, !dbg !361
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !361
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !361
  br i1 %cond40, label %then41, label %else42, !dbg !361

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !362

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !362

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !362
  %eq45 = icmp eq i64 %n44, 7, !dbg !362
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !362
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !362
  br i1 %cond47, label %then48, label %else49, !dbg !362

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !363

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !363

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !363
  %eq52 = icmp eq i64 %n51, 8, !dbg !363
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !363
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !363
  br i1 %cond54, label %then55, label %else56, !dbg !363

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !364

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !364

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !364
  %eq59 = icmp eq i64 %n58, 9, !dbg !364
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !364
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !364
  br i1 %cond61, label %then62, label %else63, !dbg !364

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !365

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !365

merge64:                                          ; preds = %else63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !128
}

declare i64 @CodegenCtx.__field_set_current_impl_type(i64, i64)

define void @pre_register_trait(ptr %0, ptr %1) !dbg !139 {
entry:
  %ctx = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %ctx, align 8, !dbg !136
  %d = alloca ptr, align 8, !dbg !136
  store ptr %1, ptr %d, align 8, !dbg !136
  %d1 = load i64, ptr %d, align 8, !dbg !366
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !366
  %fget = call i64 @TraitDecl.__field_get_methods(ptr %xm.ptr), !dbg !366
  %methods = alloca i64, align 8, !dbg !366
  store i64 %fget, ptr %methods, align 8, !dbg !366
    #dbg_declare(ptr %methods, !141, !DIExpression(), !367)
  %call = call i64 @List.len(i64 %fget), !dbg !368
  %n = alloca i64, align 8, !dbg !368
  store i64 %call, ptr %n, align 8, !dbg !368
    #dbg_declare(ptr %n, !142, !DIExpression(), !369)
  %i = alloca i64, align 8, !dbg !370
  store i64 0, ptr %i, align 8, !dbg !370
  br label %for.cond, !dbg !370

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !370
  %cmp = icmp slt i64 %i2, %call, !dbg !370
  br i1 %cmp, label %for.body, label %for.end, !dbg !370

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !371
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !371
  %m = alloca i64, align 8, !dbg !371
  store i64 %idx, ptr %m, align 8, !dbg !371
    #dbg_declare(ptr %m, !143, !DIExpression(), !372)
  %call4 = call i64 @List.len(i64 %idx), !dbg !138
  %param_count = alloca i64, align 8, !dbg !138
  store i64 %call4, ptr %param_count, align 8, !dbg !138
    #dbg_declare(ptr %param_count, !144, !DIExpression(), !373)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !138
  %d6 = load i64, ptr %d, align 8, !dbg !138
  %xm.ptr7 = inttoptr i64 %d6 to ptr, !dbg !138
  %fget8 = call i64 @TraitDecl.__field_get_name(ptr %xm.ptr7), !dbg !138
  %call9 = call i64 @CodegenCtx.register_trait_method(i64 %ctx5, i64 %fget8, i64 %idx, i64 %call4), !dbg !138
  br label %for.inc, !dbg !138

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.end:                                          ; preds = %for.cond
  ret void, !dbg !138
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

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_decl", linkageName: "codegen_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "idx", scope: !2, file: !1, line: 98, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 98, column: 17, scope: !2)
!9 = !DILocation(line: 88, column: 53, scope: !2)
!10 = !DILocation(line: 98, scope: !2)
!11 = distinct !DISubprogram(name: "codegen_fn_decl", linkageName: "codegen_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41}
!13 = !DILocalVariable(name: "params", scope: !11, file: !1, line: 180, type: !7)
!14 = !DILocalVariable(name: "param_count", scope: !11, file: !1, line: 181, type: !7)
!15 = !DILocalVariable(name: "fn_name", scope: !11, file: !1, line: 184, type: !7)
!16 = !DILocalVariable(name: "fn_ret", scope: !11, file: !1, line: 195, type: !7)
!17 = !DILocalVariable(name: "fn_ty", scope: !11, file: !1, line: 204, type: !7)
!18 = !DILocalVariable(name: "use_typed", scope: !11, file: !1, line: 205, type: !7)
!19 = !DILocalVariable(name: "typed_fn_ty", scope: !11, file: !1, line: 207, type: !7)
!20 = !DILocalVariable(name: "existing", scope: !11, file: !1, line: 219, type: !7)
!21 = !DILocalVariable(name: "fn_val", scope: !11, file: !1, line: 220, type: !7)
!22 = !DILocalVariable(name: "prev_di_scope", scope: !11, file: !1, line: 239, type: !7)
!23 = !DILocalVariable(name: "di_sp", scope: !11, file: !1, line: 241, type: !7)
!24 = !DILocalVariable(name: "prev_fn", scope: !11, file: !1, line: 247, type: !7)
!25 = !DILocalVariable(name: "entry", scope: !11, file: !1, line: 266, type: !7)
!26 = !DILocalVariable(name: "param_val", scope: !11, file: !1, line: 278, type: !7)
!27 = !DILocalVariable(name: "param_name", scope: !11, file: !1, line: 279, type: !7)
!28 = !DILocalVariable(name: "pte", scope: !11, file: !1, line: 280, type: !7)
!29 = !DILocalVariable(name: "param_type_name", scope: !11, file: !1, line: 281, type: !7)
!30 = !DILocalVariable(name: "param_abi_name", scope: !11, file: !1, line: 282, type: !7)
!31 = !DILocalVariable(name: "alloca_ty", scope: !11, file: !1, line: 286, type: !7)
!32 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 290, type: !7)
!33 = !DILocalVariable(name: "as_internal", scope: !11, file: !1, line: 292, type: !7)
!34 = !DILocalVariable(name: "alloca", scope: !11, file: !1, line: 296, type: !7)
!35 = !DILocalVariable(name: "body", scope: !11, file: !1, line: 303, type: !7)
!36 = !DILocalVariable(name: "body_result", scope: !11, file: !1, line: 304, type: !7)
!37 = !DILocalVariable(name: "ret_val", scope: !11, file: !1, line: 314, type: !7)
!38 = !DILocalVariable(name: "typed_ret", scope: !11, file: !1, line: 318, type: !7)
!39 = !DILocalVariable(name: "actual_ret_is_ptr", scope: !11, file: !1, line: 321, type: !7)
!40 = !DILocalVariable(name: "fn_llvm_ty", scope: !11, file: !1, line: 323, type: !7)
!41 = !DILocalVariable(name: "fn_ret_llvm", scope: !11, file: !1, line: 324, type: !7)
!42 = !DILocation(line: 171, column: 5, scope: !43)
!43 = distinct !DISubprogram(name: "is_screaming_case", linkageName: "is_screaming_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48}
!45 = !DILocalVariable(name: "n", scope: !43, file: !1, line: 157, type: !7)
!46 = !DILocalVariable(name: "first", scope: !43, file: !1, line: 159, type: !7)
!47 = !DILocalVariable(name: "i", scope: !43, file: !1, line: 162, type: !7)
!48 = !DILocalVariable(name: "c", scope: !43, file: !1, line: 164, type: !7)
!49 = !DILocation(line: 180, column: 5, scope: !11)
!50 = !DILocation(line: 180, scope: !11)
!51 = !DILocation(line: 181, column: 5, scope: !11)
!52 = !DILocation(line: 181, scope: !11)
!53 = !DILocation(line: 184, column: 5, scope: !11)
!54 = !DILocation(line: 184, scope: !11)
!55 = !DILocation(line: 186, column: 17, scope: !11)
!56 = !DILocation(line: 191, column: 17, scope: !11)
!57 = !DILocation(line: 195, column: 5, scope: !11)
!58 = !DILocation(line: 195, scope: !11)
!59 = !DILocation(line: 204, column: 5, scope: !11)
!60 = !DILocation(line: 204, scope: !11)
!61 = !DILocation(line: 205, column: 5, scope: !11)
!62 = !DILocation(line: 205, scope: !11)
!63 = !DILocation(line: 207, column: 9, scope: !11)
!64 = !DILocation(line: 207, scope: !11)
!65 = !DILocation(line: 212, column: 19, scope: !11)
!66 = !DILocation(line: 215, column: 15, scope: !11)
!67 = !DILocation(line: 219, column: 5, scope: !11)
!68 = !DILocation(line: 219, scope: !11)
!69 = !DILocation(line: 220, column: 5, scope: !11)
!70 = !DILocation(line: 220, scope: !11)
!71 = !DILocation(line: 209, column: 19, scope: !11)
!72 = !DILocation(line: 210, column: 23, scope: !11)
!73 = !DILocation(line: 222, column: 16, scope: !11)
!74 = !DILocation(line: 236, column: 25, scope: !11)
!75 = !DILocation(line: 239, column: 5, scope: !11)
!76 = !DILocation(line: 239, scope: !11)
!77 = !DILocation(line: 241, column: 9, scope: !11)
!78 = !DILocation(line: 241, scope: !11)
!79 = !DILocation(line: 243, column: 22, scope: !11)
!80 = !DILocation(line: 247, column: 5, scope: !11)
!81 = !DILocation(line: 247, scope: !11)
!82 = !DILocation(line: 248, column: 20, scope: !11)
!83 = !DILocation(line: 266, column: 5, scope: !11)
!84 = !DILocation(line: 266, scope: !11)
!85 = !DILocation(line: 277, column: 5, scope: !11)
!86 = !DILocation(line: 278, column: 9, scope: !11)
!87 = !DILocation(line: 278, scope: !11)
!88 = !DILocation(line: 279, column: 9, scope: !11)
!89 = !DILocation(line: 279, scope: !11)
!90 = !DILocation(line: 280, column: 9, scope: !11)
!91 = !DILocation(line: 280, scope: !11)
!92 = !DILocation(line: 281, column: 9, scope: !11)
!93 = !DILocation(line: 281, scope: !11)
!94 = !DILocation(line: 282, column: 9, scope: !11)
!95 = !DILocation(line: 282, scope: !11)
!96 = !DILocation(line: 296, column: 13, scope: !11)
!97 = !DILocation(line: 303, column: 5, scope: !11)
!98 = !DILocation(line: 303, scope: !11)
!99 = !DILocation(line: 304, column: 5, scope: !11)
!100 = !DILocation(line: 304, scope: !11)
!101 = !DILocation(line: 286, column: 13, scope: !11)
!102 = !DILocation(line: 286, scope: !11)
!103 = !DILocation(line: 296, scope: !11)
!104 = !DILocation(line: 288, column: 27, scope: !11)
!105 = !DILocation(line: 290, column: 13, scope: !11)
!106 = !DILocation(line: 290, scope: !11)
!107 = !DILocation(line: 292, column: 13, scope: !11)
!108 = !DILocation(line: 292, scope: !11)
!109 = !DILocation(line: 328, column: 31, scope: !11)
!110 = !DILocation(line: 339, column: 18, scope: !11)
!111 = !DILocation(line: 340, column: 20, scope: !11)
!112 = !DILocation(line: 314, column: 13, scope: !11)
!113 = !DILocation(line: 314, scope: !11)
!114 = !DILocation(line: 315, column: 39, scope: !11)
!115 = !DILocation(line: 318, column: 17, scope: !11)
!116 = !DILocation(line: 318, scope: !11)
!117 = !DILocation(line: 321, column: 17, scope: !11)
!118 = !DILocation(line: 321, scope: !11)
!119 = !DILocation(line: 323, column: 21, scope: !11)
!120 = !DILocation(line: 323, scope: !11)
!121 = !DILocation(line: 324, column: 21, scope: !11)
!122 = !DILocation(line: 324, scope: !11)
!123 = !DILocation(line: 325, column: 39, scope: !11)
!124 = distinct !DISubprogram(name: "codegen_impl_decl", linkageName: "codegen_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "methods", scope: !124, file: !1, line: 540, type: !7)
!127 = !DILocalVariable(name: "method", scope: !124, file: !1, line: 542, type: !7)
!128 = !DILocation(line: 530, column: 5, scope: !129)
!129 = distinct !DISubprogram(name: "digit_str", linkageName: "digit_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 539, column: 27, scope: !124)
!131 = !DILocation(line: 540, column: 5, scope: !124)
!132 = !DILocation(line: 540, scope: !124)
!133 = !DILocation(line: 541, column: 5, scope: !124)
!134 = !DILocation(line: 542, column: 9, scope: !124)
!135 = !DILocation(line: 542, scope: !124)
!136 = !DILocation(line: 545, column: 27, scope: !124)
!137 = distinct !DISubprogram(name: "codegen_trait_decl", linkageName: "codegen_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 559, column: 9, scope: !139)
!139 = distinct !DISubprogram(name: "pre_register_trait", linkageName: "pre_register_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144}
!141 = !DILocalVariable(name: "methods", scope: !139, file: !1, line: 555, type: !7)
!142 = !DILocalVariable(name: "n", scope: !139, file: !1, line: 556, type: !7)
!143 = !DILocalVariable(name: "m", scope: !139, file: !1, line: 558, type: !7)
!144 = !DILocalVariable(name: "param_count", scope: !139, file: !1, line: 559, type: !7)
!145 = distinct !DISubprogram(name: "codegen_use_decl", linkageName: "codegen_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150, !151, !152, !153, !154, !155}
!147 = !DILocalVariable(name: "path", scope: !145, file: !1, line: 114, type: !7)
!148 = !DILocalVariable(name: "path_len", scope: !145, file: !1, line: 115, type: !7)
!149 = !DILocalVariable(name: "first", scope: !145, file: !1, line: 117, type: !7)
!150 = !DILocalVariable(name: "module_name", scope: !145, file: !1, line: 121, type: !7)
!151 = !DILocalVariable(name: "names", scope: !145, file: !1, line: 135, type: !7)
!152 = !DILocalVariable(name: "name_count", scope: !145, file: !1, line: 136, type: !7)
!153 = !DILocalVariable(name: "i", scope: !145, file: !1, line: 137, type: !7)
!154 = !DILocalVariable(name: "name", scope: !145, file: !1, line: 139, type: !7)
!155 = !DILocalVariable(name: "global", scope: !145, file: !1, line: 142, type: !7)
!156 = !DILocation(line: 114, column: 5, scope: !145)
!157 = !DILocation(line: 114, scope: !145)
!158 = !DILocation(line: 115, column: 5, scope: !145)
!159 = !DILocation(line: 115, scope: !145)
!160 = !DILocation(line: 116, column: 23, scope: !145)
!161 = !DILocation(line: 117, column: 5, scope: !145)
!162 = !DILocation(line: 117, scope: !145)
!163 = !DILocation(line: 121, column: 9, scope: !145)
!164 = !DILocation(line: 121, scope: !145)
!165 = !DILocation(line: 129, column: 9, scope: !145)
!166 = !DILocation(line: 135, column: 5, scope: !145)
!167 = !DILocation(line: 135, scope: !145)
!168 = !DILocation(line: 136, column: 5, scope: !145)
!169 = !DILocation(line: 136, scope: !145)
!170 = !DILocation(line: 137, column: 5, scope: !145)
!171 = !DILocation(line: 137, scope: !145)
!172 = !DILocation(line: 138, column: 5, scope: !145)
!173 = !DILocation(line: 139, column: 9, scope: !145)
!174 = !DILocation(line: 139, scope: !145)
!175 = !DILocation(line: 150, column: 11, scope: !145)
!176 = !DILocation(line: 142, column: 13, scope: !145)
!177 = !DILocation(line: 142, scope: !145)
!178 = !DILocation(line: 144, column: 24, scope: !145)
!179 = distinct !DISubprogram(name: "codegen_module_const", linkageName: "codegen_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182}
!181 = !DILocalVariable(name: "global", scope: !179, file: !1, line: 610, type: !7)
!182 = !DILocalVariable(name: "init", scope: !179, file: !1, line: 613, type: !7)
!183 = !DILocation(line: 593, column: 5, scope: !184)
!184 = distinct !DISubprogram(name: "block_has_terminator", linkageName: "block_has_terminator", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187}
!186 = !DILocalVariable(name: "bb", scope: !184, file: !1, line: 590, type: !7)
!187 = !DILocalVariable(name: "term", scope: !184, file: !1, line: 592, type: !7)
!188 = !DILocation(line: 610, column: 5, scope: !179)
!189 = !DILocation(line: 610, scope: !179)
!190 = !DILocation(line: 613, column: 5, scope: !179)
!191 = !DILocation(line: 613, scope: !179)
!192 = distinct !DISubprogram(name: "codegen_module_var", linkageName: "codegen_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195}
!194 = !DILocalVariable(name: "global", scope: !192, file: !1, line: 619, type: !7)
!195 = !DILocalVariable(name: "init", scope: !192, file: !1, line: 621, type: !7)
!196 = !DILocation(line: 619, column: 5, scope: !192)
!197 = !DILocation(line: 619, scope: !192)
!198 = !DILocation(line: 621, column: 5, scope: !192)
!199 = !DILocation(line: 621, scope: !192)
!200 = !DILocation(line: 157, column: 5, scope: !43)
!201 = !DILocation(line: 157, scope: !43)
!202 = !DILocation(line: 158, column: 17, scope: !43)
!203 = !DILocation(line: 159, column: 5, scope: !43)
!204 = !DILocation(line: 159, scope: !43)
!205 = !DILocation(line: 161, column: 35, scope: !43)
!206 = !DILocation(line: 162, column: 5, scope: !43)
!207 = !DILocation(line: 162, scope: !43)
!208 = !DILocation(line: 163, column: 5, scope: !43)
!209 = !DILocation(line: 164, column: 9, scope: !43)
!210 = !DILocation(line: 164, scope: !43)
!211 = !DILocation(line: 166, column: 36, scope: !43)
!212 = !DILocation(line: 169, column: 16, scope: !43)
!213 = !DILocation(line: 167, column: 41, scope: !43)
!214 = !DILocation(line: 168, column: 29, scope: !43)
!215 = distinct !DISubprogram(name: "ret_ty_name", linkageName: "ret_ty_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 360, column: 26, scope: !215)
!217 = !DILocation(line: 362, column: 5, scope: !215)
!218 = !DILocation(line: 357, column: 24, scope: !215)
!219 = !DILocation(line: 348, column: 40, scope: !215)
!220 = !DILocation(line: 351, column: 21, scope: !215)
!221 = !DILocation(line: 355, column: 21, scope: !215)
!222 = distinct !DISubprogram(name: "build_and_register_typed_fn_type", linkageName: "build_and_register_typed_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225, !226, !227, !228, !229, !230}
!224 = !DILocalVariable(name: "ret_name", scope: !222, file: !1, line: 430, type: !7)
!225 = !DILocalVariable(name: "typed_ret", scope: !222, file: !1, line: 433, type: !7)
!226 = !DILocalVariable(name: "params", scope: !222, file: !1, line: 438, type: !7)
!227 = !DILocalVariable(name: "pc", scope: !222, file: !1, line: 439, type: !7)
!228 = !DILocalVariable(name: "typed_params", scope: !222, file: !1, line: 440, type: !7)
!229 = !DILocalVariable(name: "pte", scope: !222, file: !1, line: 442, type: !7)
!230 = !DILocalVariable(name: "typed_fn_ty", scope: !222, file: !1, line: 446, type: !7)
!231 = !DILocation(line: 421, column: 5, scope: !232)
!232 = distinct !DISubprogram(name: "make_fn_type_all_i64", linkageName: "make_fn_type_all_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!233 = !DILocation(line: 430, column: 5, scope: !222)
!234 = !DILocation(line: 430, scope: !222)
!235 = !DILocation(line: 433, column: 5, scope: !222)
!236 = !DILocation(line: 433, scope: !222)
!237 = !DILocation(line: 435, column: 19, scope: !222)
!238 = !DILocation(line: 438, column: 5, scope: !222)
!239 = !DILocation(line: 438, scope: !222)
!240 = !DILocation(line: 439, column: 5, scope: !222)
!241 = !DILocation(line: 439, scope: !222)
!242 = !DILocation(line: 440, column: 5, scope: !222)
!243 = !DILocation(line: 440, scope: !222)
!244 = !DILocation(line: 441, column: 5, scope: !222)
!245 = !DILocation(line: 442, column: 9, scope: !222)
!246 = !DILocation(line: 442, scope: !222)
!247 = !DILocation(line: 446, column: 5, scope: !222)
!248 = !DILocation(line: 446, scope: !222)
!249 = !DILocation(line: 448, column: 21, scope: !222)
!250 = !DILocation(line: 410, column: 5, scope: !251)
!251 = distinct !DISubprogram(name: "resolve_param_type_for_abi", linkageName: "resolve_param_type_for_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = distinct !DISubprogram(name: "resolve_param_type_name", linkageName: "resolve_param_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254}
!254 = !DILocalVariable(name: "inner", scope: !252, file: !1, line: 372, type: !7)
!255 = !DILocation(line: 376, column: 16, scope: !252)
!256 = !DILocation(line: 378, column: 5, scope: !252)
!257 = !DILocation(line: 369, column: 32, scope: !252)
!258 = !DILocation(line: 372, column: 13, scope: !252)
!259 = !DILocation(line: 372, scope: !252)
!260 = !DILocation(line: 373, column: 13, scope: !252)
!261 = !DILocation(line: 375, column: 34, scope: !252)
!262 = !DILocation(line: 397, column: 5, scope: !263)
!263 = distinct !DISubprogram(name: "resolve_type_expr_to_llvm", linkageName: "resolve_type_expr_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 408, column: 16, scope: !251)
!265 = !DILocation(line: 405, column: 30, scope: !251)
!266 = !DILocation(line: 406, column: 32, scope: !251)
!267 = !DILocation(line: 407, column: 34, scope: !251)
!268 = distinct !DISubprogram(name: "codegen_block", linkageName: "codegen_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271, !272, !273}
!270 = !DILocalVariable(name: "last_val", scope: !268, file: !1, line: 578, type: !7)
!271 = !DILocalVariable(name: "stmts", scope: !268, file: !1, line: 579, type: !7)
!272 = !DILocalVariable(name: "stmt_count", scope: !268, file: !1, line: 580, type: !7)
!273 = !DILocalVariable(name: "stmt", scope: !268, file: !1, line: 582, type: !7)
!274 = !DILocation(line: 578, column: 5, scope: !268)
!275 = !DILocation(line: 578, scope: !268)
!276 = !DILocation(line: 579, column: 5, scope: !268)
!277 = !DILocation(line: 579, scope: !268)
!278 = !DILocation(line: 580, column: 5, scope: !268)
!279 = !DILocation(line: 580, scope: !268)
!280 = !DILocation(line: 581, column: 5, scope: !268)
!281 = !DILocation(line: 582, column: 9, scope: !268)
!282 = !DILocation(line: 582, scope: !268)
!283 = !DILocation(line: 583, column: 18, scope: !268)
!284 = !DILocation(line: 585, column: 5, scope: !268)
!285 = !DILocation(line: 590, column: 5, scope: !184)
!286 = !DILocation(line: 590, scope: !184)
!287 = !DILocation(line: 591, column: 18, scope: !184)
!288 = !DILocation(line: 592, column: 5, scope: !184)
!289 = !DILocation(line: 592, scope: !184)
!290 = !DILocation(line: 395, column: 16, scope: !263)
!291 = !DILocation(line: 387, column: 30, scope: !263)
!292 = !DILocation(line: 388, column: 34, scope: !263)
!293 = !DILocation(line: 393, column: 13, scope: !263)
!294 = !DILocation(line: 391, column: 17, scope: !263)
!295 = distinct !DISubprogram(name: "pre_register_fn_types", linkageName: "pre_register_fn_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !296)
!296 = !{!297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307}
!297 = !DILocalVariable(name: "n", scope: !295, file: !1, line: 460, type: !7)
!298 = !DILocalVariable(name: "decl", scope: !295, file: !1, line: 462, type: !7)
!299 = !DILocalVariable(name: "fn_name", scope: !295, file: !1, line: 465, type: !7)
!300 = !DILocalVariable(name: "methods", scope: !295, file: !1, line: 473, type: !7)
!301 = !DILocalVariable(name: "m", scope: !295, file: !1, line: 475, type: !7)
!302 = !DILocalVariable(name: "m_name", scope: !295, file: !1, line: 477, type: !7)
!303 = !DILocalVariable(name: "method_name", scope: !295, file: !1, line: 478, type: !7)
!304 = !DILocalVariable(name: "smethods", scope: !295, file: !1, line: 485, type: !7)
!305 = !DILocalVariable(name: "sm", scope: !295, file: !1, line: 487, type: !7)
!306 = !DILocalVariable(name: "sm_name", scope: !295, file: !1, line: 488, type: !7)
!307 = !DILocalVariable(name: "smethod_name", scope: !295, file: !1, line: 489, type: !7)
!308 = !DILocation(line: 459, column: 30, scope: !295)
!309 = !DILocation(line: 460, column: 5, scope: !295)
!310 = !DILocation(line: 460, scope: !295)
!311 = !DILocation(line: 461, column: 5, scope: !295)
!312 = !DILocation(line: 462, column: 9, scope: !295)
!313 = !DILocation(line: 462, scope: !295)
!314 = !DILocation(line: 489, column: 21, scope: !295)
!315 = !DILocation(line: 465, column: 17, scope: !295)
!316 = !DILocation(line: 465, scope: !295)
!317 = !DILocation(line: 467, column: 29, scope: !295)
!318 = !DILocation(line: 473, column: 17, scope: !295)
!319 = !DILocation(line: 473, scope: !295)
!320 = !DILocation(line: 474, column: 17, scope: !295)
!321 = !DILocation(line: 478, column: 21, scope: !295)
!322 = !DILocation(line: 475, column: 21, scope: !295)
!323 = !DILocation(line: 475, scope: !295)
!324 = !DILocation(line: 477, column: 21, scope: !295)
!325 = !DILocation(line: 477, scope: !295)
!326 = !DILocation(line: 478, scope: !295)
!327 = !DILocation(line: 485, column: 17, scope: !295)
!328 = !DILocation(line: 485, scope: !295)
!329 = !DILocation(line: 486, column: 17, scope: !295)
!330 = !DILocation(line: 487, column: 21, scope: !295)
!331 = !DILocation(line: 487, scope: !295)
!332 = !DILocation(line: 488, column: 21, scope: !295)
!333 = !DILocation(line: 488, scope: !295)
!334 = !DILocation(line: 489, scope: !295)
!335 = distinct !DISubprogram(name: "register_fn_param_types", linkageName: "register_fn_param_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !336)
!336 = !{!337, !338, !339, !340, !341, !342}
!337 = !DILocalVariable(name: "fn_ret", scope: !335, file: !1, line: 502, type: !7)
!338 = !DILocalVariable(name: "params", scope: !335, file: !1, line: 506, type: !7)
!339 = !DILocalVariable(name: "pc", scope: !335, file: !1, line: 507, type: !7)
!340 = !DILocalVariable(name: "pte", scope: !335, file: !1, line: 509, type: !7)
!341 = !DILocalVariable(name: "pname", scope: !335, file: !1, line: 510, type: !7)
!342 = !DILocalVariable(name: "key", scope: !335, file: !1, line: 512, type: !7)
!343 = !DILocation(line: 502, column: 5, scope: !335)
!344 = !DILocation(line: 502, scope: !335)
!345 = !DILocation(line: 506, column: 5, scope: !335)
!346 = !DILocation(line: 506, scope: !335)
!347 = !DILocation(line: 507, column: 5, scope: !335)
!348 = !DILocation(line: 507, scope: !335)
!349 = !DILocation(line: 508, column: 5, scope: !335)
!350 = !DILocation(line: 509, column: 9, scope: !335)
!351 = !DILocation(line: 509, scope: !335)
!352 = !DILocation(line: 510, column: 9, scope: !335)
!353 = !DILocation(line: 510, scope: !335)
!354 = !DILocation(line: 512, column: 13, scope: !335)
!355 = !DILocation(line: 512, scope: !335)
!356 = !DILocation(line: 520, column: 17, scope: !129)
!357 = !DILocation(line: 521, column: 17, scope: !129)
!358 = !DILocation(line: 522, column: 17, scope: !129)
!359 = !DILocation(line: 523, column: 17, scope: !129)
!360 = !DILocation(line: 524, column: 17, scope: !129)
!361 = !DILocation(line: 525, column: 17, scope: !129)
!362 = !DILocation(line: 526, column: 17, scope: !129)
!363 = !DILocation(line: 527, column: 17, scope: !129)
!364 = !DILocation(line: 528, column: 17, scope: !129)
!365 = !DILocation(line: 529, column: 17, scope: !129)
!366 = !DILocation(line: 555, column: 5, scope: !139)
!367 = !DILocation(line: 555, scope: !139)
!368 = !DILocation(line: 556, column: 5, scope: !139)
!369 = !DILocation(line: 556, scope: !139)
!370 = !DILocation(line: 557, column: 5, scope: !139)
!371 = !DILocation(line: 558, column: 9, scope: !139)
!372 = !DILocation(line: 558, scope: !139)
!373 = !DILocation(line: 559, scope: !139)

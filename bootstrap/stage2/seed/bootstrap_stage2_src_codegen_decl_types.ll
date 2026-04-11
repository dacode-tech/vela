; ModuleID = 'bootstrap/stage2/src/codegen/decl_types.vl'
source_filename = "bootstrap/stage2/src/codegen/decl_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum.\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.27 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>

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

define void @codegen_struct_decl(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %d = alloca ptr, align 8
  store ptr %1, ptr %d, align 8
  %d1 = load i64, ptr %d, align 8, !dbg !16
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !16
  %fget = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr), !dbg !16
  %call = call i64 @List.len(i64 %fget), !dbg !16
  %field_count = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %field_count, align 8, !dbg !16
    #dbg_declare(ptr %field_count, !6, !DIExpression(), !17)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !16
  %d3 = load i64, ptr %d, align 8, !dbg !16
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !16
  %fget5 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr4), !dbg !16
  %call6 = call i64 @CodegenCtx.register_struct_count(i64 %ctx2, i64 %fget5, i64 %call), !dbg !16
  %fi = alloca i64, align 8, !dbg !18
  store i64 0, ptr %fi, align 8, !dbg !18
  br label %for.cond, !dbg !18

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %fi, align 8, !dbg !18
  %cmp = icmp slt i64 %i, %call, !dbg !18
  br i1 %cmp, label %for.body, label %for.end, !dbg !18

for.body:                                         ; preds = %for.cond
  %d7 = load i64, ptr %d, align 8, !dbg !19
  %xm.ptr8 = inttoptr i64 %d7 to ptr, !dbg !19
  %fget9 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr8), !dbg !19
  %fi10 = load i64, ptr %fi, align 8, !dbg !19
  %idx = call i64 @List.__index(i64 %fget9, i64 %fi10), !dbg !19
  %call11 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !19
  %fname = alloca i64, align 8, !dbg !19
  store i64 %call11, ptr %fname, align 8, !dbg !19
    #dbg_declare(ptr %fname, !8, !DIExpression(), !20)
  %d12 = load i64, ptr %d, align 8, !dbg !21
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !21
  %fget14 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr13), !dbg !21
  %fi15 = load i64, ptr %fi, align 8, !dbg !21
  %idx16 = call i64 @List.__index(i64 %fget14, i64 %fi15), !dbg !21
  %call17 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx16), !dbg !21
  %fte = alloca i64, align 8, !dbg !21
  store i64 %call17, ptr %fte, align 8, !dbg !21
    #dbg_declare(ptr %fte, !9, !DIExpression(), !22)
  %call18 = call i64 @resolve_param_type_name(i64 %call17), !dbg !23
  %ftype_name = alloca i64, align 8, !dbg !23
  store i64 %call18, ptr %ftype_name, align 8, !dbg !23
    #dbg_declare(ptr %ftype_name, !10, !DIExpression(), !24)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !23
  %d20 = load i64, ptr %d, align 8, !dbg !23
  %xm.ptr21 = inttoptr i64 %d20 to ptr, !dbg !23
  %fget22 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr21), !dbg !23
  %fi23 = load i64, ptr %fi, align 8, !dbg !23
  %call24 = call i64 @CodegenCtx.register_struct_field(i64 %ctx19, i64 %fget22, i64 %call11, i64 %fi23, i64 %call18), !dbg !23
  br label %for.inc, !dbg !23

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %fi, align 8, !dbg !23
  %i.next = add i64 %i.cur, 1, !dbg !23
  store i64 %i.next, ptr %fi, align 8, !dbg !23
  br label %for.cond, !dbg !23

for.end:                                          ; preds = %for.cond
  %gt = icmp sgt i64 %call, 0, !dbg !23
  %gt.i64 = zext i1 %gt to i64, !dbg !23
  %cond = trunc i64 %gt.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %for.end
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !25
  %fget27 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr26), !dbg !25
  %call28 = call i64 @vela_make_struct_type_i64(i64 %fget27, i64 %call), !dbg !25
  %struct_ty = alloca i64, align 8, !dbg !25
  store i64 %call28, ptr %struct_ty, align 8, !dbg !25
    #dbg_declare(ptr %struct_ty, !11, !DIExpression(), !26)
  %call29 = call i64 @abi_is_typed(), !dbg !25
  %ne = icmp ne i64 %call29, 0, !dbg !25
  %ne.i64 = zext i1 %ne to i64, !dbg !25
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !25
  br i1 %cond30, label %then31, label %else32, !dbg !25

else:                                             ; preds = %for.end
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %merge33
  %ifval102 = phi i64 [ %ifval, %merge33 ], [ 0, %else ], !dbg !27
  %d103 = load i64, ptr %d, align 8, !dbg !28
  %xm.ptr104 = inttoptr i64 %d103 to ptr, !dbg !28
  %fget105 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr104), !dbg !28
  %call106 = call i64 @List.len(i64 %fget105), !dbg !28
  %method_count = alloca i64, align 8, !dbg !28
  store i64 %call106, ptr %method_count, align 8, !dbg !28
    #dbg_declare(ptr %method_count, !14, !DIExpression(), !29)
  %gt107 = icmp sgt i64 %call106, 0, !dbg !28
  %gt.i64108 = zext i1 %gt107 to i64, !dbg !28
  %cond109 = trunc i64 %gt.i64108 to i1, !dbg !28
  br i1 %cond109, label %then110, label %else111, !dbg !28

then31:                                           ; preds = %then
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !25
  %d35 = load i64, ptr %d, align 8, !dbg !25
  %xm.ptr36 = inttoptr i64 %d35 to ptr, !dbg !25
  %fget37 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr36), !dbg !25
  %call38 = call i64 @CodegenCtx.register_struct_llvm_type(i64 %ctx34, i64 %fget37, i64 %call28), !dbg !25
  %fi39 = alloca i64, align 8, !dbg !30
  store i64 0, ptr %fi39, align 8, !dbg !30
  br label %for.cond40, !dbg !30

else32:                                           ; preds = %then
  %fi70 = alloca i64, align 8, !dbg !31
  store i64 0, ptr %fi70, align 8, !dbg !31
  br label %for.cond71, !dbg !31

merge33:                                          ; preds = %for.end74, %for.end43
  %ifval = phi i64 [ 0, %for.end43 ], [ 0, %for.end74 ], !dbg !27
  br label %merge, !dbg !27

for.cond40:                                       ; preds = %for.inc42, %then31
  %i44 = load i64, ptr %fi39, align 8, !dbg !30
  %cmp45 = icmp slt i64 %i44, %call, !dbg !30
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !30

for.body41:                                       ; preds = %for.cond40
  %d46 = load i64, ptr %d, align 8, !dbg !32
  %xm.ptr47 = inttoptr i64 %d46 to ptr, !dbg !32
  %fget48 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr47), !dbg !32
  %fi49 = load i64, ptr %fi39, align 8, !dbg !32
  %idx50 = call i64 @List.__index(i64 %fget48, i64 %fi49), !dbg !32
  %call51 = call i64 @FieldDecl.__field_get_name(i64 %idx50), !dbg !32
  %fname52 = alloca i64, align 8, !dbg !32
  store i64 %call51, ptr %fname52, align 8, !dbg !32
    #dbg_declare(ptr %fname52, !12, !DIExpression(), !33)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !32
  %d54 = load i64, ptr %d, align 8, !dbg !32
  %xm.ptr55 = inttoptr i64 %d54 to ptr, !dbg !32
  %fget56 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr55), !dbg !32
  %fi57 = load i64, ptr %fi39, align 8, !dbg !32
  %a.ptr = inttoptr i64 %ctx53 to ptr, !dbg !32
  %a.ptr58 = inttoptr i64 %fget56 to ptr, !dbg !32
  %a.ptr59 = inttoptr i64 %call51 to ptr, !dbg !32
  call void @emit_field_getter_typed(ptr %a.ptr, ptr %a.ptr58, ptr %a.ptr59, i64 %fi57, i64 %call28), !dbg !32
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !32
  %d61 = load i64, ptr %d, align 8, !dbg !32
  %xm.ptr62 = inttoptr i64 %d61 to ptr, !dbg !32
  %fget63 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr62), !dbg !32
  %fi64 = load i64, ptr %fi39, align 8, !dbg !32
  %a.ptr65 = inttoptr i64 %ctx60 to ptr, !dbg !32
  %a.ptr66 = inttoptr i64 %fget63 to ptr, !dbg !32
  %a.ptr67 = inttoptr i64 %call51 to ptr, !dbg !32
  call void @emit_field_setter_typed(ptr %a.ptr65, ptr %a.ptr66, ptr %a.ptr67, i64 %fi64, i64 %call28), !dbg !32
  br label %for.inc42, !dbg !32

for.inc42:                                        ; preds = %for.body41
  %i.cur68 = load i64, ptr %fi39, align 8, !dbg !32
  %i.next69 = add i64 %i.cur68, 1, !dbg !32
  store i64 %i.next69, ptr %fi39, align 8, !dbg !32
  br label %for.cond40, !dbg !32

for.end43:                                        ; preds = %for.cond40
  br label %merge33, !dbg !32

for.cond71:                                       ; preds = %for.inc73, %else32
  %i75 = load i64, ptr %fi70, align 8, !dbg !31
  %cmp76 = icmp slt i64 %i75, %call, !dbg !31
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !31

for.body72:                                       ; preds = %for.cond71
  %d77 = load i64, ptr %d, align 8, !dbg !27
  %xm.ptr78 = inttoptr i64 %d77 to ptr, !dbg !27
  %fget79 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr78), !dbg !27
  %fi80 = load i64, ptr %fi70, align 8, !dbg !27
  %idx81 = call i64 @List.__index(i64 %fget79, i64 %fi80), !dbg !27
  %call82 = call i64 @FieldDecl.__field_get_name(i64 %idx81), !dbg !27
  %fname83 = alloca i64, align 8, !dbg !27
  store i64 %call82, ptr %fname83, align 8, !dbg !27
    #dbg_declare(ptr %fname83, !13, !DIExpression(), !34)
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !27
  %d85 = load i64, ptr %d, align 8, !dbg !27
  %xm.ptr86 = inttoptr i64 %d85 to ptr, !dbg !27
  %fget87 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr86), !dbg !27
  %fi88 = load i64, ptr %fi70, align 8, !dbg !27
  %a.ptr89 = inttoptr i64 %ctx84 to ptr, !dbg !27
  %a.ptr90 = inttoptr i64 %fget87 to ptr, !dbg !27
  %a.ptr91 = inttoptr i64 %call82 to ptr, !dbg !27
  call void @emit_field_getter(ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91, i64 %fi88, i64 %call28), !dbg !27
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !27
  %d93 = load i64, ptr %d, align 8, !dbg !27
  %xm.ptr94 = inttoptr i64 %d93 to ptr, !dbg !27
  %fget95 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr94), !dbg !27
  %fi96 = load i64, ptr %fi70, align 8, !dbg !27
  %a.ptr97 = inttoptr i64 %ctx92 to ptr, !dbg !27
  %a.ptr98 = inttoptr i64 %fget95 to ptr, !dbg !27
  %a.ptr99 = inttoptr i64 %call82 to ptr, !dbg !27
  call void @emit_field_setter(ptr %a.ptr97, ptr %a.ptr98, ptr %a.ptr99, i64 %fi96, i64 %call28), !dbg !27
  br label %for.inc73, !dbg !27

for.inc73:                                        ; preds = %for.body72
  %i.cur100 = load i64, ptr %fi70, align 8, !dbg !27
  %i.next101 = add i64 %i.cur100, 1, !dbg !27
  store i64 %i.next101, ptr %fi70, align 8, !dbg !27
  br label %for.cond71, !dbg !27

for.end74:                                        ; preds = %for.cond71
  br label %merge33, !dbg !27

then110:                                          ; preds = %merge
  %d113 = load i64, ptr %d, align 8, !dbg !35
  %xm.ptr114 = inttoptr i64 %d113 to ptr, !dbg !35
  %fget115 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr114), !dbg !35
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !35
  %fset = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx116, i64 %fget115), !dbg !35
  %mi = alloca i64, align 8, !dbg !36
  store i64 0, ptr %mi, align 8, !dbg !36
  br label %for.cond117, !dbg !36

else111:                                          ; preds = %merge
  br label %merge112, !dbg !37

merge112:                                         ; preds = %else111, %for.end120
  %ifval134 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), %for.end120 ], [ 0, %else111 ], !dbg !37
  ret void, !dbg !37

for.cond117:                                      ; preds = %for.inc119, %then110
  %i121 = load i64, ptr %mi, align 8, !dbg !36
  %cmp122 = icmp slt i64 %i121, %call106, !dbg !36
  br i1 %cmp122, label %for.body118, label %for.end120, !dbg !36

for.body118:                                      ; preds = %for.cond117
  %d123 = load i64, ptr %d, align 8, !dbg !38
  %xm.ptr124 = inttoptr i64 %d123 to ptr, !dbg !38
  %fget125 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr124), !dbg !38
  %mi126 = load i64, ptr %mi, align 8, !dbg !38
  %idx127 = call i64 @List.__index(i64 %fget125, i64 %mi126), !dbg !38
  %method = alloca i64, align 8, !dbg !38
  store i64 %idx127, ptr %method, align 8, !dbg !38
    #dbg_declare(ptr %method, !15, !DIExpression(), !39)
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !38
  %call129 = call i64 @codegen_fn_decl(i64 %ctx128, i64 %idx127), !dbg !38
  br label %for.inc119, !dbg !38

for.inc119:                                       ; preds = %for.body118
  %i.cur130 = load i64, ptr %mi, align 8, !dbg !38
  %i.next131 = add i64 %i.cur130, 1, !dbg !38
  store i64 %i.next131, ptr %mi, align 8, !dbg !38
  br label %for.cond117, !dbg !38

for.end120:                                       ; preds = %for.cond117
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !37
  %fset133 = call i64 @CodegenCtx.__field_set_current_impl_type(i64 %ctx132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !37
  br label %merge112, !dbg !37
}

declare i64 @List.len(i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @List.__index(i64, i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

declare i64 @resolve_param_type_name(i64)

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.register_struct_llvm_type(i64, i64, i64)

define void @emit_field_getter_typed(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !40 {
entry:
  %ctx = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %ctx, align 8, !dbg !57
  %sname = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %sname, align 8, !dbg !57
  %fname = alloca ptr, align 8, !dbg !57
  store ptr %2, ptr %fname, align 8, !dbg !57
  %idx = alloca i64, align 8, !dbg !57
  store i64 %3, ptr %idx, align 8, !dbg !57
  %sty = alloca i64, align 8, !dbg !57
  store i64 %4, ptr %sty, align 8, !dbg !57
  %sname1 = load ptr, ptr %sname, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !69
  %fname2 = load ptr, ptr %fname, align 8, !dbg !69
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !69
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !69
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !69
  %r.i64 = ptrtoint ptr %call to i64, !dbg !69
  %getter_name = alloca i64, align 8, !dbg !69
  store i64 %r.i64, ptr %getter_name, align 8, !dbg !69
    #dbg_declare(ptr %getter_name, !42, !DIExpression(), !70)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !71
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !71
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !71
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !71
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !71
  %existing = alloca i64, align 8, !dbg !71
  store i64 %call7, ptr %existing, align 8, !dbg !71
    #dbg_declare(ptr %existing, !43, !DIExpression(), !72)
  %ne = icmp ne i64 %call7, 0, !dbg !71
  %ne.i64 = zext i1 %ne to i64, !dbg !71
  %cond = trunc i64 %ne.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  %call8 = call i64 @LLVMCountBasicBlocks(i64 %call7), !dbg !71
  %ne9 = icmp ne i64 %call8, 0, !dbg !71
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !71
  %cond11 = trunc i64 %ne.i6410 to i1, !dbg !71
  br i1 %cond11, label %then12, label %else13, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !74
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !74
  %fget65 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr64), !dbg !74
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !74
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !74
  %fget68 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr67), !dbg !74
  %call69 = call i64 @vela_make_fn_type_i64(i64 %fget65, i64 %fget68, i64 1, i64 0), !dbg !74
  %fn_ty = alloca i64, align 8, !dbg !74
  store i64 %call69, ptr %fn_ty, align 8, !dbg !74
    #dbg_declare(ptr %fn_ty, !50, !DIExpression(), !75)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !76
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !76
  %fget72 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr71), !dbg !76
  %a.ptr73 = inttoptr i64 %r.i64 to ptr, !dbg !76
  %call74 = call i64 @LLVMAddFunction(i64 %fget72, ptr %a.ptr73, i64 %call69), !dbg !76
  %fn_val = alloca i64, align 8, !dbg !76
  store i64 %call74, ptr %fn_val, align 8, !dbg !76
    #dbg_declare(ptr %fn_val, !51, !DIExpression(), !77)
  call void @LLVMSetLinkage(i64 %call74, i64 10), !dbg !76
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !78
  %xm.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !78
  %fget77 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr76), !dbg !78
  %call78 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget77, i64 %call74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !78
  %bb79 = alloca i64, align 8, !dbg !78
  store i64 %call78, ptr %bb79, align 8, !dbg !78
    #dbg_declare(ptr %bb79, !52, !DIExpression(), !79)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !80
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !80
  %call83 = call i64 @LLVMGetInsertBlock(i64 %fget82), !dbg !80
  %prev_bb84 = alloca i64, align 8, !dbg !80
  store i64 %call83, ptr %prev_bb84, align 8, !dbg !80
    #dbg_declare(ptr %prev_bb84, !53, !DIExpression(), !81)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !80
  %fget87 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr86), !dbg !80
  call void @LLVMPositionBuilderAtEnd(i64 %fget87, i64 %call78), !dbg !80
  %call88 = call i64 @LLVMGetParam(i64 %call74, i64 0), !dbg !82
  %self_val = alloca i64, align 8, !dbg !82
  store i64 %call88, ptr %self_val, align 8, !dbg !82
    #dbg_declare(ptr %self_val, !54, !DIExpression(), !83)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !84
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !84
  %fget91 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr90), !dbg !84
  %sty92 = load i64, ptr %sty, align 8, !dbg !84
  %idx93 = load i64, ptr %idx, align 8, !dbg !84
  %call94 = call i64 @vela_build_struct_gep(i64 %fget91, i64 %sty92, i64 %call88, i64 %idx93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !84
  %gep95 = alloca i64, align 8, !dbg !84
  store i64 %call94, ptr %gep95, align 8, !dbg !84
    #dbg_declare(ptr %gep95, !55, !DIExpression(), !85)
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !86
  %fget98 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr97), !dbg !86
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !86
  %fget101 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr100), !dbg !86
  %fname102 = load ptr, ptr %fname, align 8, !dbg !86
  %v.i64103 = ptrtoint ptr %fname102 to i64, !dbg !86
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !86
  %call105 = call i64 @LLVMBuildLoad2(i64 %fget98, i64 %fget101, i64 %call94, ptr %a.ptr104), !dbg !86
  %val106 = alloca i64, align 8, !dbg !86
  store i64 %call105, ptr %val106, align 8, !dbg !86
    #dbg_declare(ptr %val106, !56, !DIExpression(), !87)
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !86
  %fget109 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr108), !dbg !86
  %call110 = call i64 @LLVMBuildRet(i64 %fget109, i64 %call105), !dbg !86
  %ne111 = icmp ne i64 %call83, 0, !dbg !86
  %ne.i64112 = zext i1 %ne111 to i64, !dbg !86
  %cond113 = trunc i64 %ne.i64112 to i1, !dbg !86
  br i1 %cond113, label %then114, label %else115, !dbg !86

then12:                                           ; preds = %then
  ret void, !dbg !88

else13:                                           ; preds = %then
  br label %merge14, !dbg !88

merge14:                                          ; preds = %else13
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !89
  %fget17 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr16), !dbg !89
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget17, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %bb = alloca i64, align 8, !dbg !89
  store i64 %call18, ptr %bb, align 8, !dbg !89
    #dbg_declare(ptr %bb, !44, !DIExpression(), !90)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !91
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !91
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !91
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget21), !dbg !91
  %prev_bb = alloca i64, align 8, !dbg !91
  store i64 %call22, ptr %prev_bb, align 8, !dbg !91
    #dbg_declare(ptr %prev_bb, !45, !DIExpression(), !92)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !91
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !91
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !91
  call void @LLVMPositionBuilderAtEnd(i64 %fget25, i64 %call18), !dbg !91
  %call26 = call i64 @LLVMGetParam(i64 %call7, i64 0), !dbg !93
  %self_raw = alloca i64, align 8, !dbg !93
  store i64 %call26, ptr %self_raw, align 8, !dbg !93
    #dbg_declare(ptr %self_raw, !46, !DIExpression(), !94)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !95
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !95
  %fget29 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr28), !dbg !95
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !95
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !95
  %fget32 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr31), !dbg !95
  %call33 = call i64 @LLVMBuildIntToPtr(i64 %fget29, i64 %call26, i64 %fget32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %self_ptr = alloca i64, align 8, !dbg !95
  store i64 %call33, ptr %self_ptr, align 8, !dbg !95
    #dbg_declare(ptr %self_ptr, !47, !DIExpression(), !96)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !97
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !97
  %fget36 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr35), !dbg !97
  %sty37 = load i64, ptr %sty, align 8, !dbg !97
  %idx38 = load i64, ptr %idx, align 8, !dbg !97
  %call39 = call i64 @vela_build_struct_gep(i64 %fget36, i64 %sty37, i64 %call33, i64 %idx38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !97
  %gep = alloca i64, align 8, !dbg !97
  store i64 %call39, ptr %gep, align 8, !dbg !97
    #dbg_declare(ptr %gep, !48, !DIExpression(), !98)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !99
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !99
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !99
  %fget45 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr44), !dbg !99
  %fname46 = load ptr, ptr %fname, align 8, !dbg !99
  %v.i6447 = ptrtoint ptr %fname46 to i64, !dbg !99
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !99
  %call49 = call i64 @LLVMBuildLoad2(i64 %fget42, i64 %fget45, i64 %call39, ptr %a.ptr48), !dbg !99
  %val = alloca i64, align 8, !dbg !99
  store i64 %call49, ptr %val, align 8, !dbg !99
    #dbg_declare(ptr %val, !49, !DIExpression(), !100)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !99
  %fget52 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr51), !dbg !99
  %call53 = call i64 @LLVMBuildRet(i64 %fget52, i64 %call49), !dbg !99
  %ne54 = icmp ne i64 %call22, 0, !dbg !99
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !99
  %cond56 = trunc i64 %ne.i6455 to i1, !dbg !99
  br i1 %cond56, label %then57, label %else58, !dbg !99

then57:                                           ; preds = %merge14
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !99
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !99
  %fget62 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr61), !dbg !99
  call void @LLVMPositionBuilderAtEnd(i64 %fget62, i64 %call22), !dbg !99
  br label %merge59, !dbg !99

else58:                                           ; preds = %merge14
  br label %merge59, !dbg !99

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !99
  ret void, !dbg !73

then114:                                          ; preds = %merge
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !86
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !86
  %fget119 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr118), !dbg !86
  call void @LLVMPositionBuilderAtEnd(i64 %fget119, i64 %call83), !dbg !86
  br label %merge116, !dbg !86

else115:                                          ; preds = %merge
  br label %merge116, !dbg !86

merge116:                                         ; preds = %else115, %then114
  %ifval120 = phi i64 [ 0, %then114 ], [ 0, %else115 ], !dbg !86
  ret void, !dbg !86
}

define void @emit_field_setter_typed(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !101 {
entry:
  %ctx = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %ctx, align 8, !dbg !121
  %sname = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %sname, align 8, !dbg !121
  %fname = alloca ptr, align 8, !dbg !121
  store ptr %2, ptr %fname, align 8, !dbg !121
  %idx = alloca i64, align 8, !dbg !121
  store i64 %3, ptr %idx, align 8, !dbg !121
  %sty = alloca i64, align 8, !dbg !121
  store i64 %4, ptr %sty, align 8, !dbg !121
  %sname1 = load ptr, ptr %sname, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !134
  %fname2 = load ptr, ptr %fname, align 8, !dbg !134
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !134
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !134
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !134
  %r.i64 = ptrtoint ptr %call to i64, !dbg !134
  %setter_name = alloca i64, align 8, !dbg !134
  store i64 %r.i64, ptr %setter_name, align 8, !dbg !134
    #dbg_declare(ptr %setter_name, !103, !DIExpression(), !135)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !136
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !136
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !136
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !136
  %existing = alloca i64, align 8, !dbg !136
  store i64 %call7, ptr %existing, align 8, !dbg !136
    #dbg_declare(ptr %existing, !104, !DIExpression(), !137)
  %ne = icmp ne i64 %call7, 0, !dbg !136
  %ne.i64 = zext i1 %ne to i64, !dbg !136
  %cond = trunc i64 %ne.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %call8 = call i64 @LLVMCountBasicBlocks(i64 %call7), !dbg !136
  %ne9 = icmp ne i64 %call8, 0, !dbg !136
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !136
  %cond11 = trunc i64 %ne.i6410 to i1, !dbg !136
  br i1 %cond11, label %then12, label %else13, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %param_types = alloca i64, align 8, !dbg !139
  %call62 = call i64 @List.new(), !dbg !139
  store i64 %call62, ptr %param_types, align 8, !dbg !139
    #dbg_declare(ptr %param_types, !112, !DIExpression(), !140)
  %param_types63 = load i64, ptr %param_types, align 8, !dbg !139
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !139
  %fget66 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr65), !dbg !139
  %call67 = call i64 @List.push(i64 %param_types63, i64 %fget66), !dbg !139
  %param_types68 = load i64, ptr %param_types, align 8, !dbg !139
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !139
  %fget71 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr70), !dbg !139
  %call72 = call i64 @List.push(i64 %param_types68, i64 %fget71), !dbg !139
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !141
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !141
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !141
  %param_types76 = load i64, ptr %param_types, align 8, !dbg !141
  %call77 = call i64 @vela_make_fn_type_typed(i64 %fget75, i64 %param_types76, i64 0), !dbg !141
  %fn_ty = alloca i64, align 8, !dbg !141
  store i64 %call77, ptr %fn_ty, align 8, !dbg !141
    #dbg_declare(ptr %fn_ty, !113, !DIExpression(), !142)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !143
  %xm.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !143
  %fget80 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr79), !dbg !143
  %a.ptr81 = inttoptr i64 %r.i64 to ptr, !dbg !143
  %call82 = call i64 @LLVMAddFunction(i64 %fget80, ptr %a.ptr81, i64 %call77), !dbg !143
  %fn_val = alloca i64, align 8, !dbg !143
  store i64 %call82, ptr %fn_val, align 8, !dbg !143
    #dbg_declare(ptr %fn_val, !114, !DIExpression(), !144)
  call void @LLVMSetLinkage(i64 %call82, i64 10), !dbg !143
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !145
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !145
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !145
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %call82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !145
  %bb87 = alloca i64, align 8, !dbg !145
  store i64 %call86, ptr %bb87, align 8, !dbg !145
    #dbg_declare(ptr %bb87, !115, !DIExpression(), !146)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !147
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !147
  %fget90 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr89), !dbg !147
  %call91 = call i64 @LLVMGetInsertBlock(i64 %fget90), !dbg !147
  %prev_bb92 = alloca i64, align 8, !dbg !147
  store i64 %call91, ptr %prev_bb92, align 8, !dbg !147
    #dbg_declare(ptr %prev_bb92, !116, !DIExpression(), !148)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !147
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !147
  %fget95 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr94), !dbg !147
  call void @LLVMPositionBuilderAtEnd(i64 %fget95, i64 %call86), !dbg !147
  %call96 = call i64 @LLVMGetParam(i64 %call82, i64 0), !dbg !149
  %self_val = alloca i64, align 8, !dbg !149
  store i64 %call96, ptr %self_val, align 8, !dbg !149
    #dbg_declare(ptr %self_val, !117, !DIExpression(), !150)
  %call97 = call i64 @LLVMGetParam(i64 %call82, i64 1), !dbg !151
  %new_val98 = alloca i64, align 8, !dbg !151
  store i64 %call97, ptr %new_val98, align 8, !dbg !151
    #dbg_declare(ptr %new_val98, !118, !DIExpression(), !152)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !153
  %fget101 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr100), !dbg !153
  %sty102 = load i64, ptr %sty, align 8, !dbg !153
  %idx103 = load i64, ptr %idx, align 8, !dbg !153
  %call104 = call i64 @vela_build_struct_gep(i64 %fget101, i64 %sty102, i64 %call96, i64 %idx103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !153
  %gep105 = alloca i64, align 8, !dbg !153
  store i64 %call104, ptr %gep105, align 8, !dbg !153
    #dbg_declare(ptr %gep105, !119, !DIExpression(), !154)
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !153
  %fget108 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr107), !dbg !153
  %call109 = call i64 @LLVMBuildStore(i64 %fget108, i64 %call97, i64 %call104), !dbg !153
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !155
  %fget112 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr111), !dbg !155
  %call113 = call i64 @LLVMConstInt(i64 %fget112, i64 0, i64 0), !dbg !155
  %zero114 = alloca i64, align 8, !dbg !155
  store i64 %call113, ptr %zero114, align 8, !dbg !155
    #dbg_declare(ptr %zero114, !120, !DIExpression(), !156)
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !155
  %fget117 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr116), !dbg !155
  %call118 = call i64 @LLVMBuildRet(i64 %fget117, i64 %call113), !dbg !155
  %ne119 = icmp ne i64 %call91, 0, !dbg !155
  %ne.i64120 = zext i1 %ne119 to i64, !dbg !155
  %cond121 = trunc i64 %ne.i64120 to i1, !dbg !155
  br i1 %cond121, label %then122, label %else123, !dbg !155

then12:                                           ; preds = %then
  ret void, !dbg !157

else13:                                           ; preds = %then
  br label %merge14, !dbg !157

merge14:                                          ; preds = %else13
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !158
  %fget17 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr16), !dbg !158
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget17, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !158
  %bb = alloca i64, align 8, !dbg !158
  store i64 %call18, ptr %bb, align 8, !dbg !158
    #dbg_declare(ptr %bb, !105, !DIExpression(), !159)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !160
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !160
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget21), !dbg !160
  %prev_bb = alloca i64, align 8, !dbg !160
  store i64 %call22, ptr %prev_bb, align 8, !dbg !160
    #dbg_declare(ptr %prev_bb, !106, !DIExpression(), !161)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !160
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !160
  call void @LLVMPositionBuilderAtEnd(i64 %fget25, i64 %call18), !dbg !160
  %call26 = call i64 @LLVMGetParam(i64 %call7, i64 0), !dbg !162
  %self_raw = alloca i64, align 8, !dbg !162
  store i64 %call26, ptr %self_raw, align 8, !dbg !162
    #dbg_declare(ptr %self_raw, !107, !DIExpression(), !163)
  %call27 = call i64 @LLVMGetParam(i64 %call7, i64 1), !dbg !164
  %new_val = alloca i64, align 8, !dbg !164
  store i64 %call27, ptr %new_val, align 8, !dbg !164
    #dbg_declare(ptr %new_val, !108, !DIExpression(), !165)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !166
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !166
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !166
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !166
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !166
  %fget33 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr32), !dbg !166
  %call34 = call i64 @LLVMBuildIntToPtr(i64 %fget30, i64 %call26, i64 %fget33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !166
  %self_ptr = alloca i64, align 8, !dbg !166
  store i64 %call34, ptr %self_ptr, align 8, !dbg !166
    #dbg_declare(ptr %self_ptr, !109, !DIExpression(), !167)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !168
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !168
  %sty38 = load i64, ptr %sty, align 8, !dbg !168
  %idx39 = load i64, ptr %idx, align 8, !dbg !168
  %call40 = call i64 @vela_build_struct_gep(i64 %fget37, i64 %sty38, i64 %call34, i64 %idx39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %gep = alloca i64, align 8, !dbg !168
  store i64 %call40, ptr %gep, align 8, !dbg !168
    #dbg_declare(ptr %gep, !110, !DIExpression(), !169)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !168
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !168
  %call44 = call i64 @LLVMBuildStore(i64 %fget43, i64 %call27, i64 %call40), !dbg !168
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !170
  %fget47 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr46), !dbg !170
  %call48 = call i64 @LLVMConstInt(i64 %fget47, i64 0, i64 0), !dbg !170
  %zero = alloca i64, align 8, !dbg !170
  store i64 %call48, ptr %zero, align 8, !dbg !170
    #dbg_declare(ptr %zero, !111, !DIExpression(), !171)
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !170
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !170
  %call52 = call i64 @LLVMBuildRet(i64 %fget51, i64 %call48), !dbg !170
  %ne53 = icmp ne i64 %call22, 0, !dbg !170
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !170
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !170
  br i1 %cond55, label %then56, label %else57, !dbg !170

then56:                                           ; preds = %merge14
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !170
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !170
  call void @LLVMPositionBuilderAtEnd(i64 %fget61, i64 %call22), !dbg !170
  br label %merge58, !dbg !170

else57:                                           ; preds = %merge14
  br label %merge58, !dbg !170

merge58:                                          ; preds = %else57, %then56
  %ifval = phi i64 [ 0, %then56 ], [ 0, %else57 ], !dbg !170
  ret void, !dbg !138

then122:                                          ; preds = %merge
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !155
  %fget127 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr126), !dbg !155
  call void @LLVMPositionBuilderAtEnd(i64 %fget127, i64 %call91), !dbg !155
  br label %merge124, !dbg !155

else123:                                          ; preds = %merge
  br label %merge124, !dbg !155

merge124:                                         ; preds = %else123, %then122
  %ifval128 = phi i64 [ 0, %then122 ], [ 0, %else123 ], !dbg !155
  ret void, !dbg !155
}

define void @emit_field_getter(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !58 {
entry:
  %ctx = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %ctx, align 8, !dbg !37
  %sname = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %sname, align 8, !dbg !37
  %fname = alloca ptr, align 8, !dbg !37
  store ptr %2, ptr %fname, align 8, !dbg !37
  %idx = alloca i64, align 8, !dbg !37
  store i64 %3, ptr %idx, align 8, !dbg !37
  %sty = alloca i64, align 8, !dbg !37
  store i64 %4, ptr %sty, align 8, !dbg !37
  %sname1 = load ptr, ptr %sname, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !172
  %fname2 = load ptr, ptr %fname, align 8, !dbg !172
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !172
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !172
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !172
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !172
  %r.i64 = ptrtoint ptr %call to i64, !dbg !172
  %getter_name = alloca i64, align 8, !dbg !172
  store i64 %r.i64, ptr %getter_name, align 8, !dbg !172
    #dbg_declare(ptr %getter_name, !60, !DIExpression(), !173)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !172
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !172
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !172
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !172
  %ne = icmp ne i64 %call7, 0, !dbg !172
  %ne.i64 = zext i1 %ne to i64, !dbg !172
  %cond = trunc i64 %ne.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  ret void, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !175
  %fget10 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr9), !dbg !175
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !175
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !175
  %call14 = call i64 @vela_make_fn_type_i64(i64 %fget10, i64 %fget13, i64 1, i64 0), !dbg !175
  %fn_ty = alloca i64, align 8, !dbg !175
  store i64 %call14, ptr %fn_ty, align 8, !dbg !175
    #dbg_declare(ptr %fn_ty, !61, !DIExpression(), !176)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !177
  %fget17 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr16), !dbg !177
  %a.ptr18 = inttoptr i64 %r.i64 to ptr, !dbg !177
  %call19 = call i64 @LLVMAddFunction(i64 %fget17, ptr %a.ptr18, i64 %call14), !dbg !177
  %fn_val = alloca i64, align 8, !dbg !177
  store i64 %call19, ptr %fn_val, align 8, !dbg !177
    #dbg_declare(ptr %fn_val, !62, !DIExpression(), !178)
  call void @LLVMSetLinkage(i64 %call19, i64 10), !dbg !177
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !179
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !179
  %fget22 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr21), !dbg !179
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget22, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !179
  %bb = alloca i64, align 8, !dbg !179
  store i64 %call23, ptr %bb, align 8, !dbg !179
    #dbg_declare(ptr %bb, !63, !DIExpression(), !180)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !181
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !181
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !181
  %call27 = call i64 @LLVMGetInsertBlock(i64 %fget26), !dbg !181
  %prev_bb = alloca i64, align 8, !dbg !181
  store i64 %call27, ptr %prev_bb, align 8, !dbg !181
    #dbg_declare(ptr %prev_bb, !64, !DIExpression(), !182)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !181
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !181
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !181
  call void @LLVMPositionBuilderAtEnd(i64 %fget30, i64 %call23), !dbg !181
  %call31 = call i64 @LLVMGetParam(i64 %call19, i64 0), !dbg !183
  %self_val = alloca i64, align 8, !dbg !183
  store i64 %call31, ptr %self_val, align 8, !dbg !183
    #dbg_declare(ptr %self_val, !65, !DIExpression(), !184)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !185
  %fget34 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr33), !dbg !185
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !185
  %fget37 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr36), !dbg !185
  %call38 = call i64 @LLVMBuildIntToPtr(i64 %fget34, i64 %call31, i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %ptr = alloca i64, align 8, !dbg !185
  store i64 %call38, ptr %ptr, align 8, !dbg !185
    #dbg_declare(ptr %ptr, !66, !DIExpression(), !186)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !187
  %fget41 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr40), !dbg !187
  %sty42 = load i64, ptr %sty, align 8, !dbg !187
  %idx43 = load i64, ptr %idx, align 8, !dbg !187
  %call44 = call i64 @vela_build_struct_gep(i64 %fget41, i64 %sty42, i64 %call38, i64 %idx43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !187
  %gep = alloca i64, align 8, !dbg !187
  store i64 %call44, ptr %gep, align 8, !dbg !187
    #dbg_declare(ptr %gep, !67, !DIExpression(), !188)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !57
  %fget47 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr46), !dbg !57
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !57
  %fget50 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr49), !dbg !57
  %fname51 = load ptr, ptr %fname, align 8, !dbg !57
  %v.i6452 = ptrtoint ptr %fname51 to i64, !dbg !57
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !57
  %call54 = call i64 @LLVMBuildLoad2(i64 %fget47, i64 %fget50, i64 %call44, ptr %a.ptr53), !dbg !57
  %val = alloca i64, align 8, !dbg !57
  store i64 %call54, ptr %val, align 8, !dbg !57
    #dbg_declare(ptr %val, !68, !DIExpression(), !189)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !57
  %fget57 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr56), !dbg !57
  %call58 = call i64 @LLVMBuildRet(i64 %fget57, i64 %call54), !dbg !57
  %ne59 = icmp ne i64 %call27, 0, !dbg !57
  %ne.i6460 = zext i1 %ne59 to i64, !dbg !57
  %cond61 = trunc i64 %ne.i6460 to i1, !dbg !57
  br i1 %cond61, label %then62, label %else63, !dbg !57

then62:                                           ; preds = %merge
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !57
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !57
  %fget67 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr66), !dbg !57
  call void @LLVMPositionBuilderAtEnd(i64 %fget67, i64 %call27), !dbg !57
  br label %merge64, !dbg !57

else63:                                           ; preds = %merge
  br label %merge64, !dbg !57

merge64:                                          ; preds = %else63, %then62
  %ifval = phi i64 [ 0, %then62 ], [ 0, %else63 ], !dbg !57
  ret void, !dbg !57
}

define void @emit_field_setter(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !122 {
entry:
  %ctx = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %ctx, align 8, !dbg !86
  %sname = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %sname, align 8, !dbg !86
  %fname = alloca ptr, align 8, !dbg !86
  store ptr %2, ptr %fname, align 8, !dbg !86
  %idx = alloca i64, align 8, !dbg !86
  store i64 %3, ptr %idx, align 8, !dbg !86
  %sty = alloca i64, align 8, !dbg !86
  store i64 %4, ptr %sty, align 8, !dbg !86
  %sname1 = load ptr, ptr %sname, align 8, !dbg !190
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !190
  %fname2 = load ptr, ptr %fname, align 8, !dbg !190
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !190
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !190
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !190
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !190
  %r.i64 = ptrtoint ptr %call to i64, !dbg !190
  %setter_name = alloca i64, align 8, !dbg !190
  store i64 %r.i64, ptr %setter_name, align 8, !dbg !190
    #dbg_declare(ptr %setter_name, !124, !DIExpression(), !191)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !190
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !190
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !190
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !190
  %ne = icmp ne i64 %call7, 0, !dbg !190
  %ne.i64 = zext i1 %ne to i64, !dbg !190
  %cond = trunc i64 %ne.i64 to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  ret void, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !193
  %fget10 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr9), !dbg !193
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !193
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !193
  %call14 = call i64 @vela_make_fn_type_i64(i64 %fget10, i64 %fget13, i64 2, i64 0), !dbg !193
  %fn_ty = alloca i64, align 8, !dbg !193
  store i64 %call14, ptr %fn_ty, align 8, !dbg !193
    #dbg_declare(ptr %fn_ty, !125, !DIExpression(), !194)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !195
  %fget17 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr16), !dbg !195
  %a.ptr18 = inttoptr i64 %r.i64 to ptr, !dbg !195
  %call19 = call i64 @LLVMAddFunction(i64 %fget17, ptr %a.ptr18, i64 %call14), !dbg !195
  %fn_val = alloca i64, align 8, !dbg !195
  store i64 %call19, ptr %fn_val, align 8, !dbg !195
    #dbg_declare(ptr %fn_val, !126, !DIExpression(), !196)
  call void @LLVMSetLinkage(i64 %call19, i64 10), !dbg !195
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !197
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !197
  %fget22 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr21), !dbg !197
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget22, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !197
  %bb = alloca i64, align 8, !dbg !197
  store i64 %call23, ptr %bb, align 8, !dbg !197
    #dbg_declare(ptr %bb, !127, !DIExpression(), !198)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !199
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !199
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !199
  %call27 = call i64 @LLVMGetInsertBlock(i64 %fget26), !dbg !199
  %prev_bb = alloca i64, align 8, !dbg !199
  store i64 %call27, ptr %prev_bb, align 8, !dbg !199
    #dbg_declare(ptr %prev_bb, !128, !DIExpression(), !200)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !199
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !199
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !199
  call void @LLVMPositionBuilderAtEnd(i64 %fget30, i64 %call23), !dbg !199
  %call31 = call i64 @LLVMGetParam(i64 %call19, i64 0), !dbg !201
  %self_val = alloca i64, align 8, !dbg !201
  store i64 %call31, ptr %self_val, align 8, !dbg !201
    #dbg_declare(ptr %self_val, !129, !DIExpression(), !202)
  %call32 = call i64 @LLVMGetParam(i64 %call19, i64 1), !dbg !203
  %new_val = alloca i64, align 8, !dbg !203
  store i64 %call32, ptr %new_val, align 8, !dbg !203
    #dbg_declare(ptr %new_val, !130, !DIExpression(), !204)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !205
  %xm.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !205
  %fget35 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr34), !dbg !205
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !205
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !205
  %fget38 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr37), !dbg !205
  %call39 = call i64 @LLVMBuildIntToPtr(i64 %fget35, i64 %call31, i64 %fget38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !205
  %ptr = alloca i64, align 8, !dbg !205
  store i64 %call39, ptr %ptr, align 8, !dbg !205
    #dbg_declare(ptr %ptr, !131, !DIExpression(), !206)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !207
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !207
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !207
  %sty43 = load i64, ptr %sty, align 8, !dbg !207
  %idx44 = load i64, ptr %idx, align 8, !dbg !207
  %call45 = call i64 @vela_build_struct_gep(i64 %fget42, i64 %sty43, i64 %call39, i64 %idx44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %gep = alloca i64, align 8, !dbg !207
  store i64 %call45, ptr %gep, align 8, !dbg !207
    #dbg_declare(ptr %gep, !132, !DIExpression(), !208)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !207
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !207
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !207
  %call49 = call i64 @LLVMBuildStore(i64 %fget48, i64 %call32, i64 %call45), !dbg !207
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !121
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !121
  %fget52 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr51), !dbg !121
  %call53 = call i64 @LLVMConstInt(i64 %fget52, i64 0, i64 0), !dbg !121
  %zero = alloca i64, align 8, !dbg !121
  store i64 %call53, ptr %zero, align 8, !dbg !121
    #dbg_declare(ptr %zero, !133, !DIExpression(), !209)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !121
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !121
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !121
  %call57 = call i64 @LLVMBuildRet(i64 %fget56, i64 %call53), !dbg !121
  %ne58 = icmp ne i64 %call27, 0, !dbg !121
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !121
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !121
  br i1 %cond60, label %then61, label %else62, !dbg !121

then61:                                           ; preds = %merge
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !121
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !121
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !121
  call void @LLVMPositionBuilderAtEnd(i64 %fget66, i64 %call27), !dbg !121
  br label %merge63, !dbg !121

else62:                                           ; preds = %merge
  br label %merge63, !dbg !121

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ 0, %then61 ], [ 0, %else62 ], !dbg !121
  ret void, !dbg !121
}

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @CodegenCtx.__field_set_current_impl_type(i64, i64)

declare i64 @codegen_fn_decl(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define void @pre_register_enum(ptr %0, ptr %1) !dbg !210 {
entry:
  %ctx = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %ctx, align 8, !dbg !155
  %d = alloca ptr, align 8, !dbg !155
  store ptr %1, ptr %d, align 8, !dbg !155
  %d1 = load i64, ptr %d, align 8, !dbg !217
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !217
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !217
  %variants = alloca i64, align 8, !dbg !217
  store i64 %fget, ptr %variants, align 8, !dbg !217
    #dbg_declare(ptr %variants, !212, !DIExpression(), !218)
  %call = call i64 @List.len(i64 %fget), !dbg !219
  %n = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %n, align 8, !dbg !219
    #dbg_declare(ptr %n, !213, !DIExpression(), !220)
  %i = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !221
  %cmp = icmp slt i64 %i2, %call, !dbg !221
  br i1 %cmp, label %for.body, label %for.end, !dbg !221

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !222
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !222
  %call4 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !222
  %vname = alloca i64, align 8, !dbg !222
  store i64 %call4, ptr %vname, align 8, !dbg !222
    #dbg_declare(ptr %vname, !214, !DIExpression(), !223)
  %i5 = load i64, ptr %i, align 8, !dbg !224
  %idx6 = call i64 @List.__index(i64 %fget, i64 %i5), !dbg !224
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx6), !dbg !224
  %vtypes = alloca i64, align 8, !dbg !224
  store i64 %call7, ptr %vtypes, align 8, !dbg !224
    #dbg_declare(ptr %vtypes, !215, !DIExpression(), !225)
  %payload_type = alloca ptr, align 8, !dbg !226
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !226
    #dbg_declare(ptr %payload_type, !216, !DIExpression(), !227)
  %call8 = call i64 @List.len(i64 %call7), !dbg !226
  %gt = icmp sgt i64 %call8, 0, !dbg !226
  %gt.i64 = zext i1 %gt to i64, !dbg !226
  %cond = trunc i64 %gt.i64 to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !228
  %i.next = add i64 %i.cur, 1, !dbg !228
  store i64 %i.next, ptr %i, align 8, !dbg !228
  br label %for.cond, !dbg !228

for.end:                                          ; preds = %for.cond
  ret void, !dbg !228

then:                                             ; preds = %for.body
  %idx9 = call i64 @List.__index(i64 %call7, i64 0), !dbg !228
  %call10 = call i64 @resolve_param_type_name(i64 %idx9), !dbg !228
  store i64 %call10, ptr %payload_type, align 8, !dbg !228
  br label %merge, !dbg !228

else:                                             ; preds = %for.body
  br label %merge, !dbg !228

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !228
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !228
  %d12 = load i64, ptr %d, align 8, !dbg !228
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !228
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !228
  %i15 = load i64, ptr %i, align 8, !dbg !228
  %payload_type16 = load ptr, ptr %payload_type, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %payload_type16 to i64, !dbg !228
  %call17 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx11, i64 %fget14, i64 %call4, i64 %i15, i64 %v.i64), !dbg !228
  br label %for.inc, !dbg !228
}

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @CodegenCtx.register_enum_tag(i64, i64, i64, i64, i64)

declare i64 @EnumDecl.__field_get_name(i64)

define void @codegen_enum_decl(ptr %0, ptr %1) !dbg !229 {
entry:
  %ctx = alloca ptr, align 8, !dbg !228
  store ptr %0, ptr %ctx, align 8, !dbg !228
  %d = alloca ptr, align 8, !dbg !228
  store ptr %1, ptr %d, align 8, !dbg !228
  %d1 = load i64, ptr %d, align 8, !dbg !273
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !273
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !273
  %variants = alloca i64, align 8, !dbg !273
  store i64 %fget, ptr %variants, align 8, !dbg !273
    #dbg_declare(ptr %variants, !231, !DIExpression(), !274)
  %call = call i64 @List.len(i64 %fget), !dbg !275
  %n = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %n, align 8, !dbg !275
    #dbg_declare(ptr %n, !232, !DIExpression(), !276)
  %i = alloca i64, align 8, !dbg !277
  store i64 0, ptr %i, align 8, !dbg !277
  br label %for.cond, !dbg !277

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !277
  %cmp = icmp slt i64 %i2, %call, !dbg !277
  br i1 %cmp, label %for.body, label %for.end, !dbg !277

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !278
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !278
  %call4 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !278
  %vname = alloca i64, align 8, !dbg !278
  store i64 %call4, ptr %vname, align 8, !dbg !278
    #dbg_declare(ptr %vname, !233, !DIExpression(), !279)
  %i5 = load i64, ptr %i, align 8, !dbg !280
  %idx6 = call i64 @List.__index(i64 %fget, i64 %i5), !dbg !280
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx6), !dbg !280
  %vtypes = alloca i64, align 8, !dbg !280
  store i64 %call7, ptr %vtypes, align 8, !dbg !280
    #dbg_declare(ptr %vtypes, !234, !DIExpression(), !281)
  %payload_type = alloca ptr, align 8, !dbg !282
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !282
    #dbg_declare(ptr %payload_type, !235, !DIExpression(), !283)
  %call8 = call i64 @List.len(i64 %call7), !dbg !282
  %gt = icmp sgt i64 %call8, 0, !dbg !282
  %gt.i64 = zext i1 %gt to i64, !dbg !282
  %cond = trunc i64 %gt.i64 to i1, !dbg !282
  br i1 %cond, label %then, label %else, !dbg !282

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !284
  %i.next = add i64 %i.cur, 1, !dbg !284
  store i64 %i.next, ptr %i, align 8, !dbg !284
  br label %for.cond, !dbg !284

for.end:                                          ; preds = %for.cond
  %has_any_payload = alloca i64, align 8, !dbg !285
  store i64 0, ptr %has_any_payload, align 8, !dbg !285
    #dbg_declare(ptr %has_any_payload, !236, !DIExpression(), !286)
  %i18 = alloca i64, align 8, !dbg !287
  store i64 0, ptr %i18, align 8, !dbg !287
  br label %for.cond19, !dbg !287

then:                                             ; preds = %for.body
  %idx9 = call i64 @List.__index(i64 %call7, i64 0), !dbg !284
  %call10 = call i64 @resolve_param_type_name(i64 %idx9), !dbg !284
  store i64 %call10, ptr %payload_type, align 8, !dbg !284
  br label %merge, !dbg !284

else:                                             ; preds = %for.body
  br label %merge, !dbg !284

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !284
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !284
  %d12 = load i64, ptr %d, align 8, !dbg !284
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !284
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !284
  %i15 = load i64, ptr %i, align 8, !dbg !284
  %payload_type16 = load ptr, ptr %payload_type, align 8, !dbg !284
  %v.i64 = ptrtoint ptr %payload_type16 to i64, !dbg !284
  %call17 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx11, i64 %fget14, i64 %call4, i64 %i15, i64 %v.i64), !dbg !284
  br label %for.inc, !dbg !284

for.cond19:                                       ; preds = %for.inc21, %for.end
  %i23 = load i64, ptr %i18, align 8, !dbg !287
  %cmp24 = icmp slt i64 %i23, %call, !dbg !287
  br i1 %cmp24, label %for.body20, label %for.end22, !dbg !287

for.body20:                                       ; preds = %for.cond19
  %i25 = load i64, ptr %i18, align 8, !dbg !288
  %idx26 = call i64 @List.__index(i64 %fget, i64 %i25), !dbg !288
  %call27 = call i64 @VariantDecl.__field_get_types(i64 %idx26), !dbg !288
  %vtypes28 = alloca i64, align 8, !dbg !288
  store i64 %call27, ptr %vtypes28, align 8, !dbg !288
    #dbg_declare(ptr %vtypes28, !237, !DIExpression(), !289)
  %call29 = call i64 @List.len(i64 %call27), !dbg !288
  %gt30 = icmp sgt i64 %call29, 0, !dbg !288
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !288
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !288
  br i1 %cond32, label %then33, label %else34, !dbg !288

for.inc21:                                        ; preds = %merge35
  %i.cur37 = load i64, ptr %i18, align 8, !dbg !290
  %i.next38 = add i64 %i.cur37, 1, !dbg !290
  store i64 %i.next38, ptr %i18, align 8, !dbg !290
  br label %for.cond19, !dbg !290

for.end22:                                        ; preds = %for.cond19
  %call39 = call i64 @abi_is_typed(), !dbg !290
  %ne = icmp ne i64 %call39, 0, !dbg !290
  %ne.i64 = zext i1 %ne to i64, !dbg !290
  %and.l = trunc i64 %ne.i64 to i1, !dbg !290
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !290

then33:                                           ; preds = %for.body20
  store i64 1, ptr %has_any_payload, align 8, !dbg !290
  br label %merge35, !dbg !290

else34:                                           ; preds = %for.body20
  br label %merge35, !dbg !290

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !290
  br label %for.inc21, !dbg !290

and.rhs:                                          ; preds = %for.end22
  %has_any_payload40 = load i64, ptr %has_any_payload, align 8, !dbg !290
  %and.r = trunc i64 %has_any_payload40 to i1, !dbg !290
  br label %and.merge, !dbg !290

and.merge:                                        ; preds = %and.rhs, %for.end22
  %and = phi i64 [ 0, %for.end22 ], [ %has_any_payload40, %and.rhs ], !dbg !290
  %cond41 = trunc i64 %and to i1, !dbg !290
  br i1 %cond41, label %then42, label %else43, !dbg !290

then42:                                           ; preds = %and.merge
  %d45 = load i64, ptr %d, align 8, !dbg !291
  %xm.ptr46 = inttoptr i64 %d45 to ptr, !dbg !291
  %fget47 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr46), !dbg !291
  %a.ptr = inttoptr i64 %fget47 to ptr, !dbg !291
  %call48 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !291
  %r.i64 = ptrtoint ptr %call48 to i64, !dbg !291
  %enum_name = alloca i64, align 8, !dbg !291
  store i64 %r.i64, ptr %enum_name, align 8, !dbg !291
    #dbg_declare(ptr %enum_name, !238, !DIExpression(), !292)
  %elem_types = alloca i64, align 8, !dbg !293
  %call49 = call i64 @List.new(), !dbg !293
  store i64 %call49, ptr %elem_types, align 8, !dbg !293
    #dbg_declare(ptr %elem_types, !239, !DIExpression(), !294)
  %elem_types50 = load i64, ptr %elem_types, align 8, !dbg !293
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !293
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !293
  %call54 = call i64 @List.push(i64 %elem_types50, i64 %fget53), !dbg !293
  %elem_types55 = load i64, ptr %elem_types, align 8, !dbg !293
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !293
  %fget58 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr57), !dbg !293
  %call59 = call i64 @List.push(i64 %elem_types55, i64 %fget58), !dbg !293
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !295
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !295
  %fget62 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr61), !dbg !295
  %elem_types63 = load i64, ptr %elem_types, align 8, !dbg !295
  %a.ptr64 = inttoptr i64 %r.i64 to ptr, !dbg !295
  %call65 = call i64 @vela_make_named_struct_typed(i64 %fget62, ptr %a.ptr64, i64 %elem_types63, i64 0), !dbg !295
  %enum_ty = alloca i64, align 8, !dbg !295
  store i64 %call65, ptr %enum_ty, align 8, !dbg !295
    #dbg_declare(ptr %enum_ty, !240, !DIExpression(), !296)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !295
  %d67 = load i64, ptr %d, align 8, !dbg !295
  %xm.ptr68 = inttoptr i64 %d67 to ptr, !dbg !295
  %fget69 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr68), !dbg !295
  %call70 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx66, i64 %fget69, i64 %call65), !dbg !295
  %i71 = alloca i64, align 8, !dbg !297
  store i64 0, ptr %i71, align 8, !dbg !297
  br label %for.cond72, !dbg !297

else43:                                           ; preds = %and.merge
  br label %merge44, !dbg !298

merge44:                                          ; preds = %else43
  %i267 = alloca i64, align 8, !dbg !299
  store i64 0, ptr %i267, align 8, !dbg !299
  br label %for.cond268, !dbg !299

for.cond72:                                       ; preds = %for.inc74, %then42
  %i76 = load i64, ptr %i71, align 8, !dbg !297
  %cmp77 = icmp slt i64 %i76, %call, !dbg !297
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !297

for.body73:                                       ; preds = %for.cond72
  %i78 = load i64, ptr %i71, align 8, !dbg !300
  %idx79 = call i64 @List.__index(i64 %fget, i64 %i78), !dbg !300
  %call80 = call i64 @VariantDecl.__field_get_name(i64 %idx79), !dbg !300
  %vname81 = alloca i64, align 8, !dbg !300
  store i64 %call80, ptr %vname81, align 8, !dbg !300
    #dbg_declare(ptr %vname81, !241, !DIExpression(), !301)
  %i82 = load i64, ptr %i71, align 8, !dbg !302
  %idx83 = call i64 @List.__index(i64 %fget, i64 %i82), !dbg !302
  %call84 = call i64 @VariantDecl.__field_get_types(i64 %idx83), !dbg !302
  %vtypes85 = alloca i64, align 8, !dbg !302
  store i64 %call84, ptr %vtypes85, align 8, !dbg !302
    #dbg_declare(ptr %vtypes85, !242, !DIExpression(), !303)
  %d86 = load i64, ptr %d, align 8, !dbg !304
  %xm.ptr87 = inttoptr i64 %d86 to ptr, !dbg !304
  %fget88 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr87), !dbg !304
  %a.ptr89 = inttoptr i64 %fget88 to ptr, !dbg !304
  %a.ptr90 = inttoptr i64 %call80 to ptr, !dbg !304
  %call91 = call ptr @vela_str_concat3(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90), !dbg !304
  %r.i6492 = ptrtoint ptr %call91 to i64, !dbg !304
  %ctor_name = alloca i64, align 8, !dbg !304
  store i64 %r.i6492, ptr %ctor_name, align 8, !dbg !304
    #dbg_declare(ptr %ctor_name, !243, !DIExpression(), !305)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !306
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !306
  %fget95 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr94), !dbg !306
  %a.ptr96 = inttoptr i64 %r.i6492 to ptr, !dbg !306
  %call97 = call i64 @LLVMGetNamedFunction(i64 %fget95, ptr %a.ptr96), !dbg !306
  %existing = alloca i64, align 8, !dbg !306
  store i64 %call97, ptr %existing, align 8, !dbg !306
    #dbg_declare(ptr %existing, !244, !DIExpression(), !307)
  %ne98 = icmp ne i64 %call97, 0, !dbg !306
  %ne.i6499 = zext i1 %ne98 to i64, !dbg !306
  %cond100 = trunc i64 %ne.i6499 to i1, !dbg !306
  br i1 %cond100, label %then101, label %else102, !dbg !306

for.inc74:                                        ; preds = %merge119
  %i.cur265 = load i64, ptr %i71, align 8, !dbg !308
  %i.next266 = add i64 %i.cur265, 1, !dbg !308
  store i64 %i.next266, ptr %i71, align 8, !dbg !308
  br label %for.cond72, !dbg !308

for.end75:                                        ; preds = %for.cond72
  ret void, !dbg !298

then101:                                          ; preds = %for.body73
  %call104 = call i64 @LLVMCountBasicBlocks(i64 %call97), !dbg !309
  %has_body = alloca i64, align 8, !dbg !309
  store i64 %call104, ptr %has_body, align 8, !dbg !309
    #dbg_declare(ptr %has_body, !245, !DIExpression(), !310)
  %gt105 = icmp sgt i64 %call104, 0, !dbg !309
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !309
  %cond107 = trunc i64 %gt.i64106 to i1, !dbg !309
  br i1 %cond107, label %then108, label %else109, !dbg !309

else102:                                          ; preds = %for.body73
  br label %merge103, !dbg !311

merge103:                                         ; preds = %else102, %merge110
  %ifval112 = phi i64 [ %ifval111, %merge110 ], [ 0, %else102 ], !dbg !311
  %call113 = call i64 @List.len(i64 %call84), !dbg !311
  %gt114 = icmp sgt i64 %call113, 0, !dbg !311
  %gt.i64115 = zext i1 %gt114 to i64, !dbg !311
  %cond116 = trunc i64 %gt.i64115 to i1, !dbg !311
  br i1 %cond116, label %then117, label %else118, !dbg !311

then108:                                          ; preds = %then101
  br label %merge110, !dbg !311

else109:                                          ; preds = %then101
  br label %merge110, !dbg !311

merge110:                                         ; preds = %else109, %then108
  %ifval111 = phi i64 [ 0, %then108 ], [ 0, %else109 ], !dbg !311
  br label %merge103, !dbg !311

then117:                                          ; preds = %merge103
  %param_types = alloca i64, align 8, !dbg !312
  %call120 = call i64 @List.new(), !dbg !312
  store i64 %call120, ptr %param_types, align 8, !dbg !312
    #dbg_declare(ptr %param_types, !246, !DIExpression(), !313)
  %param_types121 = load i64, ptr %param_types, align 8, !dbg !312
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !312
  %xm.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !312
  %fget124 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr123), !dbg !312
  %call125 = call i64 @List.push(i64 %param_types121, i64 %fget124), !dbg !312
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !314
  %fget128 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr127), !dbg !314
  %param_types129 = load i64, ptr %param_types, align 8, !dbg !314
  %call130 = call i64 @vela_make_fn_type_typed(i64 %fget128, i64 %param_types129, i64 0), !dbg !314
  %fn_ty = alloca i64, align 8, !dbg !314
  store i64 %call130, ptr %fn_ty, align 8, !dbg !314
    #dbg_declare(ptr %fn_ty, !247, !DIExpression(), !315)
  %fn_val = alloca i64, align 8, !dbg !316
  store i64 %call97, ptr %fn_val, align 8, !dbg !316
    #dbg_declare(ptr %fn_val, !248, !DIExpression(), !317)
  %fn_val131 = load i64, ptr %fn_val, align 8, !dbg !316
  %eq = icmp eq i64 %fn_val131, 0, !dbg !316
  %eq.i64 = zext i1 %eq to i64, !dbg !316
  %cond132 = trunc i64 %eq.i64 to i1, !dbg !316
  br i1 %cond132, label %then133, label %else134, !dbg !316

else118:                                          ; preds = %merge103
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !318
  %fget198 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr197), !dbg !318
  %call199 = call i64 @LLVMFunctionType(i64 %fget198, i64 0, i64 0, i64 0), !dbg !318
  %fn_ty200 = alloca i64, align 8, !dbg !318
  store i64 %call199, ptr %fn_ty200, align 8, !dbg !318
    #dbg_declare(ptr %fn_ty200, !256, !DIExpression(), !319)
  %fn_val201 = alloca i64, align 8, !dbg !320
  store i64 %call97, ptr %fn_val201, align 8, !dbg !320
    #dbg_declare(ptr %fn_val201, !257, !DIExpression(), !321)
  %fn_val202 = load i64, ptr %fn_val201, align 8, !dbg !320
  %eq203 = icmp eq i64 %fn_val202, 0, !dbg !320
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !320
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !320
  br i1 %cond205, label %then206, label %else207, !dbg !320

merge119:                                         ; preds = %merge259, %merge191
  %ifval264 = phi i64 [ %ifval195, %merge191 ], [ %ifval263, %merge259 ], !dbg !308
  br label %for.inc74, !dbg !308

then133:                                          ; preds = %then117
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !322
  %fget138 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr137), !dbg !322
  %a.ptr139 = inttoptr i64 %r.i6492 to ptr, !dbg !322
  %call140 = call i64 @LLVMAddFunction(i64 %fget138, ptr %a.ptr139, i64 %call130), !dbg !322
  store i64 %call140, ptr %fn_val, align 8, !dbg !322
  br label %merge135, !dbg !322

else134:                                          ; preds = %then117
  br label %merge135, !dbg !322

merge135:                                         ; preds = %else134, %then133
  %ifval141 = phi i64 [ %call140, %then133 ], [ 0, %else134 ], !dbg !322
  %fn_val142 = load i64, ptr %fn_val, align 8, !dbg !322
  call void @LLVMSetLinkage(i64 %fn_val142, i64 10), !dbg !322
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !323
  %fget145 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr144), !dbg !323
  %fn_val146 = load i64, ptr %fn_val, align 8, !dbg !323
  %call147 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget145, i64 %fn_val146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !323
  %bb = alloca i64, align 8, !dbg !323
  store i64 %call147, ptr %bb, align 8, !dbg !323
    #dbg_declare(ptr %bb, !249, !DIExpression(), !324)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !325
  %fget150 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr149), !dbg !325
  %call151 = call i64 @LLVMGetInsertBlock(i64 %fget150), !dbg !325
  %prev_bb = alloca i64, align 8, !dbg !325
  store i64 %call151, ptr %prev_bb, align 8, !dbg !325
    #dbg_declare(ptr %prev_bb, !250, !DIExpression(), !326)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !325
  %fget154 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr153), !dbg !325
  call void @LLVMPositionBuilderAtEnd(i64 %fget154, i64 %call147), !dbg !325
  %fn_val155 = load i64, ptr %fn_val, align 8, !dbg !327
  %call156 = call i64 @LLVMGetParam(i64 %fn_val155, i64 0), !dbg !327
  %payload_param = alloca i64, align 8, !dbg !327
  store i64 %call156, ptr %payload_param, align 8, !dbg !327
    #dbg_declare(ptr %payload_param, !251, !DIExpression(), !328)
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !329
  %xm.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !329
  %fget159 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr158), !dbg !329
  %call160 = call i64 @LLVMBuildMalloc(i64 %fget159, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !329
  %mem = alloca i64, align 8, !dbg !329
  store i64 %call160, ptr %mem, align 8, !dbg !329
    #dbg_declare(ptr %mem, !252, !DIExpression(), !330)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !331
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !331
  %fget163 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr162), !dbg !331
  %call164 = call i64 @vela_build_struct_gep(i64 %fget163, i64 %call65, i64 %call160, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !331
  %tag_gep = alloca i64, align 8, !dbg !331
  store i64 %call164, ptr %tag_gep, align 8, !dbg !331
    #dbg_declare(ptr %tag_gep, !253, !DIExpression(), !332)
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !333
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !333
  %fget167 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr166), !dbg !333
  %i168 = load i64, ptr %i71, align 8, !dbg !333
  %call169 = call i64 @LLVMConstInt(i64 %fget167, i64 %i168, i64 0), !dbg !333
  %tag_val = alloca i64, align 8, !dbg !333
  store i64 %call169, ptr %tag_val, align 8, !dbg !333
    #dbg_declare(ptr %tag_val, !254, !DIExpression(), !334)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !333
  %xm.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !333
  %fget172 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr171), !dbg !333
  %call173 = call i64 @LLVMBuildStore(i64 %fget172, i64 %call169, i64 %call164), !dbg !333
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !335
  %fget176 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr175), !dbg !335
  %call177 = call i64 @vela_build_struct_gep(i64 %fget176, i64 %call65, i64 %call160, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %pay_gep = alloca i64, align 8, !dbg !335
  store i64 %call177, ptr %pay_gep, align 8, !dbg !335
    #dbg_declare(ptr %pay_gep, !255, !DIExpression(), !336)
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !335
  %fget180 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr179), !dbg !335
  %call181 = call i64 @LLVMBuildStore(i64 %fget180, i64 %call156, i64 %call177), !dbg !335
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !335
  %fget184 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr183), !dbg !335
  %call185 = call i64 @LLVMBuildRet(i64 %fget184, i64 %call160), !dbg !335
  %ne186 = icmp ne i64 %call151, 0, !dbg !335
  %ne.i64187 = zext i1 %ne186 to i64, !dbg !335
  %cond188 = trunc i64 %ne.i64187 to i1, !dbg !335
  br i1 %cond188, label %then189, label %else190, !dbg !335

then189:                                          ; preds = %merge135
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !335
  %fget194 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr193), !dbg !335
  call void @LLVMPositionBuilderAtEnd(i64 %fget194, i64 %call151), !dbg !335
  br label %merge191, !dbg !335

else190:                                          ; preds = %merge135
  br label %merge191, !dbg !335

merge191:                                         ; preds = %else190, %then189
  %ifval195 = phi i64 [ 0, %then189 ], [ 0, %else190 ], !dbg !335
  br label %merge119, !dbg !335

then206:                                          ; preds = %else118
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !337
  %fget211 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr210), !dbg !337
  %a.ptr212 = inttoptr i64 %r.i6492 to ptr, !dbg !337
  %call213 = call i64 @LLVMAddFunction(i64 %fget211, ptr %a.ptr212, i64 %call199), !dbg !337
  store i64 %call213, ptr %fn_val201, align 8, !dbg !337
  br label %merge208, !dbg !337

else207:                                          ; preds = %else118
  br label %merge208, !dbg !337

merge208:                                         ; preds = %else207, %then206
  %ifval214 = phi i64 [ %call213, %then206 ], [ 0, %else207 ], !dbg !337
  %fn_val215 = load i64, ptr %fn_val201, align 8, !dbg !337
  call void @LLVMSetLinkage(i64 %fn_val215, i64 10), !dbg !337
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !338
  %fget218 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr217), !dbg !338
  %fn_val219 = load i64, ptr %fn_val201, align 8, !dbg !338
  %call220 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget218, i64 %fn_val219, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !338
  %bb221 = alloca i64, align 8, !dbg !338
  store i64 %call220, ptr %bb221, align 8, !dbg !338
    #dbg_declare(ptr %bb221, !258, !DIExpression(), !339)
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr223 = inttoptr i64 %ctx222 to ptr, !dbg !340
  %fget224 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr223), !dbg !340
  %call225 = call i64 @LLVMGetInsertBlock(i64 %fget224), !dbg !340
  %prev_bb226 = alloca i64, align 8, !dbg !340
  store i64 %call225, ptr %prev_bb226, align 8, !dbg !340
    #dbg_declare(ptr %prev_bb226, !259, !DIExpression(), !341)
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !340
  %fget229 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr228), !dbg !340
  call void @LLVMPositionBuilderAtEnd(i64 %fget229, i64 %call220), !dbg !340
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !342
  %fget232 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr231), !dbg !342
  %call233 = call i64 @LLVMBuildMalloc(i64 %fget232, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !342
  %mem234 = alloca i64, align 8, !dbg !342
  store i64 %call233, ptr %mem234, align 8, !dbg !342
    #dbg_declare(ptr %mem234, !260, !DIExpression(), !343)
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !344
  %xm.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !344
  %fget237 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr236), !dbg !344
  %call238 = call i64 @vela_build_struct_gep(i64 %fget237, i64 %call65, i64 %call233, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !344
  %tag_gep239 = alloca i64, align 8, !dbg !344
  store i64 %call238, ptr %tag_gep239, align 8, !dbg !344
    #dbg_declare(ptr %tag_gep239, !261, !DIExpression(), !345)
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !308
  %fget242 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr241), !dbg !308
  %i243 = load i64, ptr %i71, align 8, !dbg !308
  %call244 = call i64 @LLVMConstInt(i64 %fget242, i64 %i243, i64 0), !dbg !308
  %tag_val245 = alloca i64, align 8, !dbg !308
  store i64 %call244, ptr %tag_val245, align 8, !dbg !308
    #dbg_declare(ptr %tag_val245, !262, !DIExpression(), !346)
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !308
  %fget248 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr247), !dbg !308
  %call249 = call i64 @LLVMBuildStore(i64 %fget248, i64 %call244, i64 %call238), !dbg !308
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr251 = inttoptr i64 %ctx250 to ptr, !dbg !308
  %fget252 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr251), !dbg !308
  %call253 = call i64 @LLVMBuildRet(i64 %fget252, i64 %call233), !dbg !308
  %ne254 = icmp ne i64 %call225, 0, !dbg !308
  %ne.i64255 = zext i1 %ne254 to i64, !dbg !308
  %cond256 = trunc i64 %ne.i64255 to i1, !dbg !308
  br i1 %cond256, label %then257, label %else258, !dbg !308

then257:                                          ; preds = %merge208
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !308
  %fget262 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr261), !dbg !308
  call void @LLVMPositionBuilderAtEnd(i64 %fget262, i64 %call225), !dbg !308
  br label %merge259, !dbg !308

else258:                                          ; preds = %merge208
  br label %merge259, !dbg !308

merge259:                                         ; preds = %else258, %then257
  %ifval263 = phi i64 [ 0, %then257 ], [ 0, %else258 ], !dbg !308
  br label %merge119, !dbg !308

for.cond268:                                      ; preds = %for.inc270, %merge44
  %i272 = load i64, ptr %i267, align 8, !dbg !299
  %cmp273 = icmp slt i64 %i272, %call, !dbg !299
  br i1 %cmp273, label %for.body269, label %for.end271, !dbg !299

for.body269:                                      ; preds = %for.cond268
  %i274 = load i64, ptr %i267, align 8, !dbg !347
  %idx275 = call i64 @List.__index(i64 %fget, i64 %i274), !dbg !347
  %call276 = call i64 @VariantDecl.__field_get_name(i64 %idx275), !dbg !347
  %vname277 = alloca i64, align 8, !dbg !347
  store i64 %call276, ptr %vname277, align 8, !dbg !347
    #dbg_declare(ptr %vname277, !263, !DIExpression(), !348)
  %d278 = load i64, ptr %d, align 8, !dbg !349
  %xm.ptr279 = inttoptr i64 %d278 to ptr, !dbg !349
  %fget280 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr279), !dbg !349
  %a.ptr281 = inttoptr i64 %fget280 to ptr, !dbg !349
  %a.ptr282 = inttoptr i64 %call276 to ptr, !dbg !349
  %call283 = call ptr @vela_str_concat3(ptr %a.ptr281, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr282), !dbg !349
  %r.i64284 = ptrtoint ptr %call283 to i64, !dbg !349
  %ctor_name285 = alloca i64, align 8, !dbg !349
  store i64 %r.i64284, ptr %ctor_name285, align 8, !dbg !349
    #dbg_declare(ptr %ctor_name285, !264, !DIExpression(), !350)
  %ctx286 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr287 = inttoptr i64 %ctx286 to ptr, !dbg !351
  %fget288 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr287), !dbg !351
  %a.ptr289 = inttoptr i64 %r.i64284 to ptr, !dbg !351
  %call290 = call i64 @LLVMGetNamedFunction(i64 %fget288, ptr %a.ptr289), !dbg !351
  %existing291 = alloca i64, align 8, !dbg !351
  store i64 %call290, ptr %existing291, align 8, !dbg !351
    #dbg_declare(ptr %existing291, !265, !DIExpression(), !352)
  %ne292 = icmp ne i64 %call290, 0, !dbg !351
  %ne.i64293 = zext i1 %ne292 to i64, !dbg !351
  %cond294 = trunc i64 %ne.i64293 to i1, !dbg !351
  br i1 %cond294, label %then295, label %else296, !dbg !351

for.inc270:                                       ; preds = %merge297
  %i.cur354 = load i64, ptr %i267, align 8, !dbg !353
  %i.next355 = add i64 %i.cur354, 1, !dbg !353
  store i64 %i.next355, ptr %i267, align 8, !dbg !353
  br label %for.cond268, !dbg !353

for.end271:                                       ; preds = %for.cond268
  ret void, !dbg !353

then295:                                          ; preds = %for.body269
  %call298 = call i64 @LLVMCountBasicBlocks(i64 %call290), !dbg !354
  %has_body299 = alloca i64, align 8, !dbg !354
  store i64 %call298, ptr %has_body299, align 8, !dbg !354
    #dbg_declare(ptr %has_body299, !266, !DIExpression(), !355)
  %gt300 = icmp sgt i64 %call298, 0, !dbg !354
  %gt.i64301 = zext i1 %gt300 to i64, !dbg !354
  %cond302 = trunc i64 %gt.i64301 to i1, !dbg !354
  br i1 %cond302, label %then303, label %else304, !dbg !354

else296:                                          ; preds = %for.body269
  br label %merge297, !dbg !356

merge297:                                         ; preds = %else296, %merge305
  %ifval324 = phi i64 [ 0, %merge305 ], [ 0, %else296 ], !dbg !356
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !357
  %xm.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !357
  %fget327 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr326), !dbg !357
  %call328 = call i64 @LLVMFunctionType(i64 %fget327, i64 0, i64 0, i64 0), !dbg !357
  %fn_ty329 = alloca i64, align 8, !dbg !357
  store i64 %call328, ptr %fn_ty329, align 8, !dbg !357
    #dbg_declare(ptr %fn_ty329, !269, !DIExpression(), !358)
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr331 = inttoptr i64 %ctx330 to ptr, !dbg !359
  %fget332 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr331), !dbg !359
  %a.ptr333 = inttoptr i64 %r.i64284 to ptr, !dbg !359
  %call334 = call i64 @LLVMAddFunction(i64 %fget332, ptr %a.ptr333, i64 %call328), !dbg !359
  %fn_val335 = alloca i64, align 8, !dbg !359
  store i64 %call334, ptr %fn_val335, align 8, !dbg !359
    #dbg_declare(ptr %fn_val335, !270, !DIExpression(), !360)
  call void @LLVMSetLinkage(i64 %call334, i64 10), !dbg !359
  %ctx336 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr337 = inttoptr i64 %ctx336 to ptr, !dbg !361
  %fget338 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr337), !dbg !361
  %call339 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget338, i64 %call334, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %bb340 = alloca i64, align 8, !dbg !361
  store i64 %call339, ptr %bb340, align 8, !dbg !361
    #dbg_declare(ptr %bb340, !271, !DIExpression(), !362)
  %ctx341 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr342 = inttoptr i64 %ctx341 to ptr, !dbg !361
  %fget343 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr342), !dbg !361
  call void @LLVMPositionBuilderAtEnd(i64 %fget343, i64 %call339), !dbg !361
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !353
  %fget346 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr345), !dbg !353
  %i347 = load i64, ptr %i267, align 8, !dbg !353
  %call348 = call i64 @LLVMConstInt(i64 %fget346, i64 %i347, i64 0), !dbg !353
  %tag349 = alloca i64, align 8, !dbg !353
  store i64 %call348, ptr %tag349, align 8, !dbg !353
    #dbg_declare(ptr %tag349, !272, !DIExpression(), !363)
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr351 = inttoptr i64 %ctx350 to ptr, !dbg !353
  %fget352 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr351), !dbg !353
  %call353 = call i64 @LLVMBuildRet(i64 %fget352, i64 %call348), !dbg !353
  br label %for.inc270, !dbg !353

then303:                                          ; preds = %then295
  br label %merge305, !dbg !364

else304:                                          ; preds = %then295
  br label %merge305, !dbg !364

merge305:                                         ; preds = %else304, %then303
  %ifval306 = phi i64 [ 0, %then303 ], [ 0, %else304 ], !dbg !364
  call void @LLVMSetLinkage(i64 %call290, i64 10), !dbg !364
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr308 = inttoptr i64 %ctx307 to ptr, !dbg !365
  %fget309 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr308), !dbg !365
  %call310 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget309, i64 %call290, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %bb311 = alloca i64, align 8, !dbg !365
  store i64 %call310, ptr %bb311, align 8, !dbg !365
    #dbg_declare(ptr %bb311, !267, !DIExpression(), !366)
  %ctx312 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr313 = inttoptr i64 %ctx312 to ptr, !dbg !365
  %fget314 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr313), !dbg !365
  call void @LLVMPositionBuilderAtEnd(i64 %fget314, i64 %call310), !dbg !365
  %ctx315 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr316 = inttoptr i64 %ctx315 to ptr, !dbg !367
  %fget317 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr316), !dbg !367
  %i318 = load i64, ptr %i267, align 8, !dbg !367
  %call319 = call i64 @LLVMConstInt(i64 %fget317, i64 %i318, i64 0), !dbg !367
  %tag = alloca i64, align 8, !dbg !367
  store i64 %call319, ptr %tag, align 8, !dbg !367
    #dbg_declare(ptr %tag, !268, !DIExpression(), !368)
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !367
  %fget322 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr321), !dbg !367
  %call323 = call i64 @LLVMBuildRet(i64 %fget322, i64 %call319), !dbg !367
  br label %merge297, !dbg !356
}

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_struct_decl", linkageName: "codegen_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "field_count", scope: !2, file: !1, line: 81, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 84, type: !7)
!9 = !DILocalVariable(name: "fte", scope: !2, file: !1, line: 85, type: !7)
!10 = !DILocalVariable(name: "ftype_name", scope: !2, file: !1, line: 86, type: !7)
!11 = !DILocalVariable(name: "struct_ty", scope: !2, file: !1, line: 92, type: !7)
!12 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 98, type: !7)
!13 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 104, type: !7)
!14 = !DILocalVariable(name: "method_count", scope: !2, file: !1, line: 112, type: !7)
!15 = !DILocalVariable(name: "method", scope: !2, file: !1, line: 116, type: !7)
!16 = !DILocation(line: 81, column: 5, scope: !2)
!17 = !DILocation(line: 81, scope: !2)
!18 = !DILocation(line: 83, column: 5, scope: !2)
!19 = !DILocation(line: 84, column: 9, scope: !2)
!20 = !DILocation(line: 84, scope: !2)
!21 = !DILocation(line: 85, column: 9, scope: !2)
!22 = !DILocation(line: 85, scope: !2)
!23 = !DILocation(line: 86, column: 9, scope: !2)
!24 = !DILocation(line: 86, scope: !2)
!25 = !DILocation(line: 92, column: 9, scope: !2)
!26 = !DILocation(line: 92, scope: !2)
!27 = !DILocation(line: 104, column: 17, scope: !2)
!28 = !DILocation(line: 112, column: 5, scope: !2)
!29 = !DILocation(line: 112, scope: !2)
!30 = !DILocation(line: 97, column: 13, scope: !2)
!31 = !DILocation(line: 103, column: 13, scope: !2)
!32 = !DILocation(line: 98, column: 17, scope: !2)
!33 = !DILocation(line: 98, scope: !2)
!34 = !DILocation(line: 104, scope: !2)
!35 = !DILocation(line: 114, column: 31, scope: !2)
!36 = !DILocation(line: 115, column: 9, scope: !2)
!37 = !DILocation(line: 119, column: 31, scope: !2)
!38 = !DILocation(line: 116, column: 13, scope: !2)
!39 = !DILocation(line: 116, scope: !2)
!40 = distinct !DISubprogram(name: "emit_field_getter_typed", linkageName: "emit_field_getter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56}
!42 = !DILocalVariable(name: "getter_name", scope: !40, file: !1, line: 143, type: !7)
!43 = !DILocalVariable(name: "existing", scope: !40, file: !1, line: 144, type: !7)
!44 = !DILocalVariable(name: "bb", scope: !40, file: !1, line: 151, type: !7)
!45 = !DILocalVariable(name: "prev_bb", scope: !40, file: !1, line: 152, type: !7)
!46 = !DILocalVariable(name: "self_raw", scope: !40, file: !1, line: 154, type: !7)
!47 = !DILocalVariable(name: "self_ptr", scope: !40, file: !1, line: 156, type: !7)
!48 = !DILocalVariable(name: "gep", scope: !40, file: !1, line: 157, type: !7)
!49 = !DILocalVariable(name: "val", scope: !40, file: !1, line: 158, type: !7)
!50 = !DILocalVariable(name: "fn_ty", scope: !40, file: !1, line: 164, type: !7)
!51 = !DILocalVariable(name: "fn_val", scope: !40, file: !1, line: 165, type: !7)
!52 = !DILocalVariable(name: "bb", scope: !40, file: !1, line: 167, type: !7)
!53 = !DILocalVariable(name: "prev_bb", scope: !40, file: !1, line: 168, type: !7)
!54 = !DILocalVariable(name: "self_val", scope: !40, file: !1, line: 170, type: !7)
!55 = !DILocalVariable(name: "gep", scope: !40, file: !1, line: 172, type: !7)
!56 = !DILocalVariable(name: "val", scope: !40, file: !1, line: 173, type: !7)
!57 = !DILocation(line: 136, column: 5, scope: !58)
!58 = distinct !DISubprogram(name: "emit_field_getter", linkageName: "emit_field_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62, !63, !64, !65, !66, !67, !68}
!60 = !DILocalVariable(name: "getter_name", scope: !58, file: !1, line: 125, type: !7)
!61 = !DILocalVariable(name: "fn_ty", scope: !58, file: !1, line: 127, type: !7)
!62 = !DILocalVariable(name: "fn_val", scope: !58, file: !1, line: 128, type: !7)
!63 = !DILocalVariable(name: "bb", scope: !58, file: !1, line: 130, type: !7)
!64 = !DILocalVariable(name: "prev_bb", scope: !58, file: !1, line: 131, type: !7)
!65 = !DILocalVariable(name: "self_val", scope: !58, file: !1, line: 133, type: !7)
!66 = !DILocalVariable(name: "ptr", scope: !58, file: !1, line: 134, type: !7)
!67 = !DILocalVariable(name: "gep", scope: !58, file: !1, line: 135, type: !7)
!68 = !DILocalVariable(name: "val", scope: !58, file: !1, line: 136, type: !7)
!69 = !DILocation(line: 143, column: 5, scope: !40)
!70 = !DILocation(line: 143, scope: !40)
!71 = !DILocation(line: 144, column: 5, scope: !40)
!72 = !DILocation(line: 144, scope: !40)
!73 = !DILocation(line: 161, column: 9, scope: !40)
!74 = !DILocation(line: 164, column: 5, scope: !40)
!75 = !DILocation(line: 164, scope: !40)
!76 = !DILocation(line: 165, column: 5, scope: !40)
!77 = !DILocation(line: 165, scope: !40)
!78 = !DILocation(line: 167, column: 5, scope: !40)
!79 = !DILocation(line: 167, scope: !40)
!80 = !DILocation(line: 168, column: 5, scope: !40)
!81 = !DILocation(line: 168, scope: !40)
!82 = !DILocation(line: 170, column: 5, scope: !40)
!83 = !DILocation(line: 170, scope: !40)
!84 = !DILocation(line: 172, column: 5, scope: !40)
!85 = !DILocation(line: 172, scope: !40)
!86 = !DILocation(line: 173, column: 5, scope: !40)
!87 = !DILocation(line: 173, scope: !40)
!88 = !DILocation(line: 150, column: 50, scope: !40)
!89 = !DILocation(line: 151, column: 9, scope: !40)
!90 = !DILocation(line: 151, scope: !40)
!91 = !DILocation(line: 152, column: 9, scope: !40)
!92 = !DILocation(line: 152, scope: !40)
!93 = !DILocation(line: 154, column: 9, scope: !40)
!94 = !DILocation(line: 154, scope: !40)
!95 = !DILocation(line: 156, column: 9, scope: !40)
!96 = !DILocation(line: 156, scope: !40)
!97 = !DILocation(line: 157, column: 9, scope: !40)
!98 = !DILocation(line: 157, scope: !40)
!99 = !DILocation(line: 158, column: 9, scope: !40)
!100 = !DILocation(line: 158, scope: !40)
!101 = distinct !DISubprogram(name: "emit_field_setter_typed", linkageName: "emit_field_setter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120}
!103 = !DILocalVariable(name: "setter_name", scope: !101, file: !1, line: 201, type: !7)
!104 = !DILocalVariable(name: "existing", scope: !101, file: !1, line: 202, type: !7)
!105 = !DILocalVariable(name: "bb", scope: !101, file: !1, line: 206, type: !7)
!106 = !DILocalVariable(name: "prev_bb", scope: !101, file: !1, line: 207, type: !7)
!107 = !DILocalVariable(name: "self_raw", scope: !101, file: !1, line: 209, type: !7)
!108 = !DILocalVariable(name: "new_val", scope: !101, file: !1, line: 210, type: !7)
!109 = !DILocalVariable(name: "self_ptr", scope: !101, file: !1, line: 211, type: !7)
!110 = !DILocalVariable(name: "gep", scope: !101, file: !1, line: 212, type: !7)
!111 = !DILocalVariable(name: "zero", scope: !101, file: !1, line: 214, type: !7)
!112 = !DILocalVariable(name: "param_types", scope: !101, file: !1, line: 220, type: !7)
!113 = !DILocalVariable(name: "fn_ty", scope: !101, file: !1, line: 223, type: !7)
!114 = !DILocalVariable(name: "fn_val", scope: !101, file: !1, line: 224, type: !7)
!115 = !DILocalVariable(name: "bb", scope: !101, file: !1, line: 226, type: !7)
!116 = !DILocalVariable(name: "prev_bb", scope: !101, file: !1, line: 227, type: !7)
!117 = !DILocalVariable(name: "self_val", scope: !101, file: !1, line: 229, type: !7)
!118 = !DILocalVariable(name: "new_val", scope: !101, file: !1, line: 230, type: !7)
!119 = !DILocalVariable(name: "gep", scope: !101, file: !1, line: 231, type: !7)
!120 = !DILocalVariable(name: "zero", scope: !101, file: !1, line: 233, type: !7)
!121 = !DILocation(line: 194, column: 5, scope: !122)
!122 = distinct !DISubprogram(name: "emit_field_setter", linkageName: "emit_field_setter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128, !129, !130, !131, !132, !133}
!124 = !DILocalVariable(name: "setter_name", scope: !122, file: !1, line: 180, type: !7)
!125 = !DILocalVariable(name: "fn_ty", scope: !122, file: !1, line: 182, type: !7)
!126 = !DILocalVariable(name: "fn_val", scope: !122, file: !1, line: 183, type: !7)
!127 = !DILocalVariable(name: "bb", scope: !122, file: !1, line: 185, type: !7)
!128 = !DILocalVariable(name: "prev_bb", scope: !122, file: !1, line: 186, type: !7)
!129 = !DILocalVariable(name: "self_val", scope: !122, file: !1, line: 188, type: !7)
!130 = !DILocalVariable(name: "new_val", scope: !122, file: !1, line: 189, type: !7)
!131 = !DILocalVariable(name: "ptr", scope: !122, file: !1, line: 190, type: !7)
!132 = !DILocalVariable(name: "gep", scope: !122, file: !1, line: 191, type: !7)
!133 = !DILocalVariable(name: "zero", scope: !122, file: !1, line: 194, type: !7)
!134 = !DILocation(line: 201, column: 5, scope: !101)
!135 = !DILocation(line: 201, scope: !101)
!136 = !DILocation(line: 202, column: 5, scope: !101)
!137 = !DILocation(line: 202, scope: !101)
!138 = !DILocation(line: 217, column: 9, scope: !101)
!139 = !DILocation(line: 220, column: 5, scope: !101)
!140 = !DILocation(line: 220, scope: !101)
!141 = !DILocation(line: 223, column: 5, scope: !101)
!142 = !DILocation(line: 223, scope: !101)
!143 = !DILocation(line: 224, column: 5, scope: !101)
!144 = !DILocation(line: 224, scope: !101)
!145 = !DILocation(line: 226, column: 5, scope: !101)
!146 = !DILocation(line: 226, scope: !101)
!147 = !DILocation(line: 227, column: 5, scope: !101)
!148 = !DILocation(line: 227, scope: !101)
!149 = !DILocation(line: 229, column: 5, scope: !101)
!150 = !DILocation(line: 229, scope: !101)
!151 = !DILocation(line: 230, column: 5, scope: !101)
!152 = !DILocation(line: 230, scope: !101)
!153 = !DILocation(line: 231, column: 5, scope: !101)
!154 = !DILocation(line: 231, scope: !101)
!155 = !DILocation(line: 233, column: 5, scope: !101)
!156 = !DILocation(line: 233, scope: !101)
!157 = !DILocation(line: 204, column: 50, scope: !101)
!158 = !DILocation(line: 206, column: 9, scope: !101)
!159 = !DILocation(line: 206, scope: !101)
!160 = !DILocation(line: 207, column: 9, scope: !101)
!161 = !DILocation(line: 207, scope: !101)
!162 = !DILocation(line: 209, column: 9, scope: !101)
!163 = !DILocation(line: 209, scope: !101)
!164 = !DILocation(line: 210, column: 9, scope: !101)
!165 = !DILocation(line: 210, scope: !101)
!166 = !DILocation(line: 211, column: 9, scope: !101)
!167 = !DILocation(line: 211, scope: !101)
!168 = !DILocation(line: 212, column: 9, scope: !101)
!169 = !DILocation(line: 212, scope: !101)
!170 = !DILocation(line: 214, column: 9, scope: !101)
!171 = !DILocation(line: 214, scope: !101)
!172 = !DILocation(line: 125, column: 5, scope: !58)
!173 = !DILocation(line: 125, scope: !58)
!174 = !DILocation(line: 126, column: 61, scope: !58)
!175 = !DILocation(line: 127, column: 5, scope: !58)
!176 = !DILocation(line: 127, scope: !58)
!177 = !DILocation(line: 128, column: 5, scope: !58)
!178 = !DILocation(line: 128, scope: !58)
!179 = !DILocation(line: 130, column: 5, scope: !58)
!180 = !DILocation(line: 130, scope: !58)
!181 = !DILocation(line: 131, column: 5, scope: !58)
!182 = !DILocation(line: 131, scope: !58)
!183 = !DILocation(line: 133, column: 5, scope: !58)
!184 = !DILocation(line: 133, scope: !58)
!185 = !DILocation(line: 134, column: 5, scope: !58)
!186 = !DILocation(line: 134, scope: !58)
!187 = !DILocation(line: 135, column: 5, scope: !58)
!188 = !DILocation(line: 135, scope: !58)
!189 = !DILocation(line: 136, scope: !58)
!190 = !DILocation(line: 180, column: 5, scope: !122)
!191 = !DILocation(line: 180, scope: !122)
!192 = !DILocation(line: 181, column: 61, scope: !122)
!193 = !DILocation(line: 182, column: 5, scope: !122)
!194 = !DILocation(line: 182, scope: !122)
!195 = !DILocation(line: 183, column: 5, scope: !122)
!196 = !DILocation(line: 183, scope: !122)
!197 = !DILocation(line: 185, column: 5, scope: !122)
!198 = !DILocation(line: 185, scope: !122)
!199 = !DILocation(line: 186, column: 5, scope: !122)
!200 = !DILocation(line: 186, scope: !122)
!201 = !DILocation(line: 188, column: 5, scope: !122)
!202 = !DILocation(line: 188, scope: !122)
!203 = !DILocation(line: 189, column: 5, scope: !122)
!204 = !DILocation(line: 189, scope: !122)
!205 = !DILocation(line: 190, column: 5, scope: !122)
!206 = !DILocation(line: 190, scope: !122)
!207 = !DILocation(line: 191, column: 5, scope: !122)
!208 = !DILocation(line: 191, scope: !122)
!209 = !DILocation(line: 194, scope: !122)
!210 = distinct !DISubprogram(name: "pre_register_enum", linkageName: "pre_register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212, !213, !214, !215, !216}
!212 = !DILocalVariable(name: "variants", scope: !210, file: !1, line: 245, type: !7)
!213 = !DILocalVariable(name: "n", scope: !210, file: !1, line: 246, type: !7)
!214 = !DILocalVariable(name: "vname", scope: !210, file: !1, line: 248, type: !7)
!215 = !DILocalVariable(name: "vtypes", scope: !210, file: !1, line: 249, type: !7)
!216 = !DILocalVariable(name: "payload_type", scope: !210, file: !1, line: 250, type: !7)
!217 = !DILocation(line: 245, column: 5, scope: !210)
!218 = !DILocation(line: 245, scope: !210)
!219 = !DILocation(line: 246, column: 5, scope: !210)
!220 = !DILocation(line: 246, scope: !210)
!221 = !DILocation(line: 247, column: 5, scope: !210)
!222 = !DILocation(line: 248, column: 9, scope: !210)
!223 = !DILocation(line: 248, scope: !210)
!224 = !DILocation(line: 249, column: 9, scope: !210)
!225 = !DILocation(line: 249, scope: !210)
!226 = !DILocation(line: 250, column: 9, scope: !210)
!227 = !DILocation(line: 250, scope: !210)
!228 = !DILocation(line: 252, column: 26, scope: !210)
!229 = distinct !DISubprogram(name: "codegen_enum_decl", linkageName: "codegen_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !230)
!230 = !{!231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272}
!231 = !DILocalVariable(name: "variants", scope: !229, file: !1, line: 260, type: !7)
!232 = !DILocalVariable(name: "n", scope: !229, file: !1, line: 261, type: !7)
!233 = !DILocalVariable(name: "vname", scope: !229, file: !1, line: 263, type: !7)
!234 = !DILocalVariable(name: "vtypes", scope: !229, file: !1, line: 264, type: !7)
!235 = !DILocalVariable(name: "payload_type", scope: !229, file: !1, line: 265, type: !7)
!236 = !DILocalVariable(name: "has_any_payload", scope: !229, file: !1, line: 273, type: !7)
!237 = !DILocalVariable(name: "vtypes", scope: !229, file: !1, line: 275, type: !7)
!238 = !DILocalVariable(name: "enum_name", scope: !229, file: !1, line: 284, type: !7)
!239 = !DILocalVariable(name: "elem_types", scope: !229, file: !1, line: 285, type: !7)
!240 = !DILocalVariable(name: "enum_ty", scope: !229, file: !1, line: 288, type: !7)
!241 = !DILocalVariable(name: "vname", scope: !229, file: !1, line: 293, type: !7)
!242 = !DILocalVariable(name: "vtypes", scope: !229, file: !1, line: 294, type: !7)
!243 = !DILocalVariable(name: "ctor_name", scope: !229, file: !1, line: 295, type: !7)
!244 = !DILocalVariable(name: "existing", scope: !229, file: !1, line: 296, type: !7)
!245 = !DILocalVariable(name: "has_body", scope: !229, file: !1, line: 298, type: !7)
!246 = !DILocalVariable(name: "param_types", scope: !229, file: !1, line: 304, type: !7)
!247 = !DILocalVariable(name: "fn_ty", scope: !229, file: !1, line: 306, type: !7)
!248 = !DILocalVariable(name: "fn_val", scope: !229, file: !1, line: 307, type: !7)
!249 = !DILocalVariable(name: "bb", scope: !229, file: !1, line: 312, type: !7)
!250 = !DILocalVariable(name: "prev_bb", scope: !229, file: !1, line: 313, type: !7)
!251 = !DILocalVariable(name: "payload_param", scope: !229, file: !1, line: 315, type: !7)
!252 = !DILocalVariable(name: "mem", scope: !229, file: !1, line: 316, type: !7)
!253 = !DILocalVariable(name: "tag_gep", scope: !229, file: !1, line: 317, type: !7)
!254 = !DILocalVariable(name: "tag_val", scope: !229, file: !1, line: 318, type: !7)
!255 = !DILocalVariable(name: "pay_gep", scope: !229, file: !1, line: 320, type: !7)
!256 = !DILocalVariable(name: "fn_ty", scope: !229, file: !1, line: 326, type: !7)
!257 = !DILocalVariable(name: "fn_val", scope: !229, file: !1, line: 327, type: !7)
!258 = !DILocalVariable(name: "bb", scope: !229, file: !1, line: 332, type: !7)
!259 = !DILocalVariable(name: "prev_bb", scope: !229, file: !1, line: 333, type: !7)
!260 = !DILocalVariable(name: "mem", scope: !229, file: !1, line: 335, type: !7)
!261 = !DILocalVariable(name: "tag_gep", scope: !229, file: !1, line: 336, type: !7)
!262 = !DILocalVariable(name: "tag_val", scope: !229, file: !1, line: 337, type: !7)
!263 = !DILocalVariable(name: "vname", scope: !229, file: !1, line: 353, type: !7)
!264 = !DILocalVariable(name: "ctor_name", scope: !229, file: !1, line: 354, type: !7)
!265 = !DILocalVariable(name: "existing", scope: !229, file: !1, line: 355, type: !7)
!266 = !DILocalVariable(name: "has_body", scope: !229, file: !1, line: 357, type: !7)
!267 = !DILocalVariable(name: "bb", scope: !229, file: !1, line: 360, type: !7)
!268 = !DILocalVariable(name: "tag", scope: !229, file: !1, line: 362, type: !7)
!269 = !DILocalVariable(name: "fn_ty", scope: !229, file: !1, line: 366, type: !7)
!270 = !DILocalVariable(name: "fn_val", scope: !229, file: !1, line: 367, type: !7)
!271 = !DILocalVariable(name: "bb", scope: !229, file: !1, line: 369, type: !7)
!272 = !DILocalVariable(name: "tag", scope: !229, file: !1, line: 371, type: !7)
!273 = !DILocation(line: 260, column: 5, scope: !229)
!274 = !DILocation(line: 260, scope: !229)
!275 = !DILocation(line: 261, column: 5, scope: !229)
!276 = !DILocation(line: 261, scope: !229)
!277 = !DILocation(line: 262, column: 5, scope: !229)
!278 = !DILocation(line: 263, column: 9, scope: !229)
!279 = !DILocation(line: 263, scope: !229)
!280 = !DILocation(line: 264, column: 9, scope: !229)
!281 = !DILocation(line: 264, scope: !229)
!282 = !DILocation(line: 265, column: 9, scope: !229)
!283 = !DILocation(line: 265, scope: !229)
!284 = !DILocation(line: 267, column: 26, scope: !229)
!285 = !DILocation(line: 273, column: 5, scope: !229)
!286 = !DILocation(line: 273, scope: !229)
!287 = !DILocation(line: 274, column: 5, scope: !229)
!288 = !DILocation(line: 275, column: 9, scope: !229)
!289 = !DILocation(line: 275, scope: !229)
!290 = !DILocation(line: 277, column: 29, scope: !229)
!291 = !DILocation(line: 284, column: 9, scope: !229)
!292 = !DILocation(line: 284, scope: !229)
!293 = !DILocation(line: 285, column: 9, scope: !229)
!294 = !DILocation(line: 285, scope: !229)
!295 = !DILocation(line: 288, column: 9, scope: !229)
!296 = !DILocation(line: 288, scope: !229)
!297 = !DILocation(line: 292, column: 9, scope: !229)
!298 = !DILocation(line: 343, column: 9, scope: !229)
!299 = !DILocation(line: 352, column: 5, scope: !229)
!300 = !DILocation(line: 293, column: 13, scope: !229)
!301 = !DILocation(line: 293, scope: !229)
!302 = !DILocation(line: 294, column: 13, scope: !229)
!303 = !DILocation(line: 294, scope: !229)
!304 = !DILocation(line: 295, column: 13, scope: !229)
!305 = !DILocation(line: 295, scope: !229)
!306 = !DILocation(line: 296, column: 13, scope: !229)
!307 = !DILocation(line: 296, scope: !229)
!308 = !DILocation(line: 337, column: 17, scope: !229)
!309 = !DILocation(line: 298, column: 17, scope: !229)
!310 = !DILocation(line: 298, scope: !229)
!311 = !DILocation(line: 299, column: 35, scope: !229)
!312 = !DILocation(line: 304, column: 17, scope: !229)
!313 = !DILocation(line: 304, scope: !229)
!314 = !DILocation(line: 306, column: 17, scope: !229)
!315 = !DILocation(line: 306, scope: !229)
!316 = !DILocation(line: 307, column: 17, scope: !229)
!317 = !DILocation(line: 307, scope: !229)
!318 = !DILocation(line: 326, column: 17, scope: !229)
!319 = !DILocation(line: 326, scope: !229)
!320 = !DILocation(line: 327, column: 17, scope: !229)
!321 = !DILocation(line: 327, scope: !229)
!322 = !DILocation(line: 309, column: 28, scope: !229)
!323 = !DILocation(line: 312, column: 17, scope: !229)
!324 = !DILocation(line: 312, scope: !229)
!325 = !DILocation(line: 313, column: 17, scope: !229)
!326 = !DILocation(line: 313, scope: !229)
!327 = !DILocation(line: 315, column: 17, scope: !229)
!328 = !DILocation(line: 315, scope: !229)
!329 = !DILocation(line: 316, column: 17, scope: !229)
!330 = !DILocation(line: 316, scope: !229)
!331 = !DILocation(line: 317, column: 17, scope: !229)
!332 = !DILocation(line: 317, scope: !229)
!333 = !DILocation(line: 318, column: 17, scope: !229)
!334 = !DILocation(line: 318, scope: !229)
!335 = !DILocation(line: 320, column: 17, scope: !229)
!336 = !DILocation(line: 320, scope: !229)
!337 = !DILocation(line: 329, column: 28, scope: !229)
!338 = !DILocation(line: 332, column: 17, scope: !229)
!339 = !DILocation(line: 332, scope: !229)
!340 = !DILocation(line: 333, column: 17, scope: !229)
!341 = !DILocation(line: 333, scope: !229)
!342 = !DILocation(line: 335, column: 17, scope: !229)
!343 = !DILocation(line: 335, scope: !229)
!344 = !DILocation(line: 336, column: 17, scope: !229)
!345 = !DILocation(line: 336, scope: !229)
!346 = !DILocation(line: 337, scope: !229)
!347 = !DILocation(line: 353, column: 9, scope: !229)
!348 = !DILocation(line: 353, scope: !229)
!349 = !DILocation(line: 354, column: 9, scope: !229)
!350 = !DILocation(line: 354, scope: !229)
!351 = !DILocation(line: 355, column: 9, scope: !229)
!352 = !DILocation(line: 355, scope: !229)
!353 = !DILocation(line: 371, column: 9, scope: !229)
!354 = !DILocation(line: 357, column: 13, scope: !229)
!355 = !DILocation(line: 357, scope: !229)
!356 = !DILocation(line: 364, column: 13, scope: !229)
!357 = !DILocation(line: 366, column: 9, scope: !229)
!358 = !DILocation(line: 366, scope: !229)
!359 = !DILocation(line: 367, column: 9, scope: !229)
!360 = !DILocation(line: 367, scope: !229)
!361 = !DILocation(line: 369, column: 9, scope: !229)
!362 = !DILocation(line: 369, scope: !229)
!363 = !DILocation(line: 371, scope: !229)
!364 = !DILocation(line: 358, column: 31, scope: !229)
!365 = !DILocation(line: 360, column: 13, scope: !229)
!366 = !DILocation(line: 360, scope: !229)
!367 = !DILocation(line: 362, column: 13, scope: !229)
!368 = !DILocation(line: 362, scope: !229)

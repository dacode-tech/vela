; ModuleID = 'bootstrap/stage2/src/codegen/decl_types.vl'
source_filename = "bootstrap/stage2/src/codegen/decl_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.12 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.16 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum.\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.28 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>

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

declare ptr @extract_list_elem_type_from_te(ptr)

declare void @set_struct_field_list_elem_type(ptr, ptr, ptr, ptr)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, ptr, i64, i64)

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

declare i64 @codegen_target_ty_size(ptr)

define void @codegen_struct_decl(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %d = alloca ptr, align 8
  store ptr %1, ptr %d, align 8
  %d1 = load i64, ptr %d, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !17
  %fget = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr), !dbg !17
  %call = call i64 @List.len(i64 %fget), !dbg !17
  %field_count = alloca i64, align 8, !dbg !17
  store i64 %call, ptr %field_count, align 8, !dbg !17
    #dbg_declare(ptr %field_count, !6, !DIExpression(), !18)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !17
  %d3 = load i64, ptr %d, align 8, !dbg !17
  %xm.ptr4 = inttoptr i64 %d3 to ptr, !dbg !17
  %fget5 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr4), !dbg !17
  %call6 = call i64 @CodegenCtx.register_struct_count(i64 %ctx2, i64 %fget5, i64 %call), !dbg !17
  %fi = alloca i64, align 8, !dbg !19
  store i64 0, ptr %fi, align 8, !dbg !19
  br label %for.cond, !dbg !19

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %fi, align 8, !dbg !19
  %cmp = icmp slt i64 %i, %call, !dbg !19
  br i1 %cmp, label %for.body, label %for.end, !dbg !19

for.body:                                         ; preds = %for.cond
  %d7 = load i64, ptr %d, align 8, !dbg !20
  %xm.ptr8 = inttoptr i64 %d7 to ptr, !dbg !20
  %fget9 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr8), !dbg !20
  %fi10 = load i64, ptr %fi, align 8, !dbg !20
  %idx = call i64 @List.__index(i64 %fget9, i64 %fi10), !dbg !20
  %call11 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !20
  %fname = alloca i64, align 8, !dbg !20
  store i64 %call11, ptr %fname, align 8, !dbg !20
    #dbg_declare(ptr %fname, !8, !DIExpression(), !21)
  %d12 = load i64, ptr %d, align 8, !dbg !22
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !22
  %fget14 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr13), !dbg !22
  %fi15 = load i64, ptr %fi, align 8, !dbg !22
  %idx16 = call i64 @List.__index(i64 %fget14, i64 %fi15), !dbg !22
  %call17 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx16), !dbg !22
  %fte = alloca i64, align 8, !dbg !22
  store i64 %call17, ptr %fte, align 8, !dbg !22
    #dbg_declare(ptr %fte, !9, !DIExpression(), !23)
  %call18 = call i64 @resolve_param_type_name(i64 %call17), !dbg !24
  %ftype_name = alloca i64, align 8, !dbg !24
  store i64 %call18, ptr %ftype_name, align 8, !dbg !24
    #dbg_declare(ptr %ftype_name, !10, !DIExpression(), !25)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !24
  %d20 = load i64, ptr %d, align 8, !dbg !24
  %xm.ptr21 = inttoptr i64 %d20 to ptr, !dbg !24
  %fget22 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr21), !dbg !24
  %fi23 = load i64, ptr %fi, align 8, !dbg !24
  %call24 = call i64 @CodegenCtx.register_struct_field(i64 %ctx19, i64 %fget22, i64 %call11, i64 %fi23, i64 %call18), !dbg !24
  %a.ptr = inttoptr i64 %call17 to ptr, !dbg !26
  %call25 = call ptr @extract_list_elem_type_from_te(ptr %a.ptr), !dbg !26
  %r.nat = ptrtoint ptr %call25 to i64, !dbg !26
  %fld_elem_t = alloca i64, align 8, !dbg !26
  store i64 %r.nat, ptr %fld_elem_t, align 8, !dbg !26
    #dbg_declare(ptr %fld_elem_t, !11, !DIExpression(), !27)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !26
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !26
  %strne = zext i1 %strne.cmp to i64, !dbg !26
  %cond = trunc i64 %strne to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %fi, align 8, !dbg !26
  %i.next = add i64 %i.cur, 1, !dbg !26
  store i64 %i.next, ptr %fi, align 8, !dbg !26
  br label %for.cond, !dbg !26

for.end:                                          ; preds = %for.cond
  %gt = icmp sgt i64 %call, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond34 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

then:                                             ; preds = %for.body
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !26
  %d27 = load i64, ptr %d, align 8, !dbg !26
  %xm.ptr28 = inttoptr i64 %d27 to ptr, !dbg !26
  %fget29 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr28), !dbg !26
  %a.ptr30 = inttoptr i64 %ctx26 to ptr, !dbg !26
  %a.ptr31 = inttoptr i64 %fget29 to ptr, !dbg !26
  %a.ptr32 = inttoptr i64 %call11 to ptr, !dbg !26
  %a.ptr33 = inttoptr i64 %r.nat to ptr, !dbg !26
  call void @set_struct_field_list_elem_type(ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33), !dbg !26
  br label %merge, !dbg !26

else:                                             ; preds = %for.body
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !26
  br label %for.inc, !dbg !26

then35:                                           ; preds = %for.end
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !28
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !28
  %fget40 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr39), !dbg !28
  %call41 = call i64 @vela_make_struct_type_i64(i64 %fget40, i64 %call), !dbg !28
  %struct_ty = alloca i64, align 8, !dbg !28
  store i64 %call41, ptr %struct_ty, align 8, !dbg !28
    #dbg_declare(ptr %struct_ty, !12, !DIExpression(), !29)
  %call42 = call i64 @abi_is_typed(), !dbg !28
  %ne = icmp ne i64 %call42, 0, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond43 = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond43, label %then44, label %else45, !dbg !28

else36:                                           ; preds = %for.end
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36, %merge46
  %ifval117 = phi i64 [ %ifval116, %merge46 ], [ 0, %else36 ], !dbg !30
  %d118 = load i64, ptr %d, align 8, !dbg !31
  %xm.ptr119 = inttoptr i64 %d118 to ptr, !dbg !31
  %fget120 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr119), !dbg !31
  %call121 = call i64 @List.len(i64 %fget120), !dbg !31
  %method_count = alloca i64, align 8, !dbg !31
  store i64 %call121, ptr %method_count, align 8, !dbg !31
    #dbg_declare(ptr %method_count, !15, !DIExpression(), !32)
  %gt122 = icmp sgt i64 %call121, 0, !dbg !31
  %gt.i64123 = zext i1 %gt122 to i64, !dbg !31
  %cond124 = trunc i64 %gt.i64123 to i1, !dbg !31
  br i1 %cond124, label %then125, label %else126, !dbg !31

then44:                                           ; preds = %then35
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !28
  %d48 = load i64, ptr %d, align 8, !dbg !28
  %xm.ptr49 = inttoptr i64 %d48 to ptr, !dbg !28
  %fget50 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr49), !dbg !28
  %call51 = call i64 @CodegenCtx.register_struct_llvm_type(i64 %ctx47, i64 %fget50, i64 %call41), !dbg !28
  %fi52 = alloca i64, align 8, !dbg !33
  store i64 0, ptr %fi52, align 8, !dbg !33
  br label %for.cond53, !dbg !33

else45:                                           ; preds = %then35
  %fi84 = alloca i64, align 8, !dbg !34
  store i64 0, ptr %fi84, align 8, !dbg !34
  br label %for.cond85, !dbg !34

merge46:                                          ; preds = %for.end88, %for.end56
  %ifval116 = phi i64 [ 0, %for.end56 ], [ 0, %for.end88 ], !dbg !30
  br label %merge37, !dbg !30

for.cond53:                                       ; preds = %for.inc55, %then44
  %i57 = load i64, ptr %fi52, align 8, !dbg !33
  %cmp58 = icmp slt i64 %i57, %call, !dbg !33
  br i1 %cmp58, label %for.body54, label %for.end56, !dbg !33

for.body54:                                       ; preds = %for.cond53
  %d59 = load i64, ptr %d, align 8, !dbg !35
  %xm.ptr60 = inttoptr i64 %d59 to ptr, !dbg !35
  %fget61 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr60), !dbg !35
  %fi62 = load i64, ptr %fi52, align 8, !dbg !35
  %idx63 = call i64 @List.__index(i64 %fget61, i64 %fi62), !dbg !35
  %call64 = call i64 @FieldDecl.__field_get_name(i64 %idx63), !dbg !35
  %fname65 = alloca i64, align 8, !dbg !35
  store i64 %call64, ptr %fname65, align 8, !dbg !35
    #dbg_declare(ptr %fname65, !13, !DIExpression(), !36)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !35
  %d67 = load i64, ptr %d, align 8, !dbg !35
  %xm.ptr68 = inttoptr i64 %d67 to ptr, !dbg !35
  %fget69 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr68), !dbg !35
  %fi70 = load i64, ptr %fi52, align 8, !dbg !35
  %a.ptr71 = inttoptr i64 %ctx66 to ptr, !dbg !35
  %a.ptr72 = inttoptr i64 %fget69 to ptr, !dbg !35
  %a.ptr73 = inttoptr i64 %call64 to ptr, !dbg !35
  call void @emit_field_getter_typed(ptr %a.ptr71, ptr %a.ptr72, ptr %a.ptr73, i64 %fi70, i64 %call41), !dbg !35
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !35
  %d75 = load i64, ptr %d, align 8, !dbg !35
  %xm.ptr76 = inttoptr i64 %d75 to ptr, !dbg !35
  %fget77 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr76), !dbg !35
  %fi78 = load i64, ptr %fi52, align 8, !dbg !35
  %a.ptr79 = inttoptr i64 %ctx74 to ptr, !dbg !35
  %a.ptr80 = inttoptr i64 %fget77 to ptr, !dbg !35
  %a.ptr81 = inttoptr i64 %call64 to ptr, !dbg !35
  call void @emit_field_setter_typed(ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81, i64 %fi78, i64 %call41), !dbg !35
  br label %for.inc55, !dbg !35

for.inc55:                                        ; preds = %for.body54
  %i.cur82 = load i64, ptr %fi52, align 8, !dbg !35
  %i.next83 = add i64 %i.cur82, 1, !dbg !35
  store i64 %i.next83, ptr %fi52, align 8, !dbg !35
  br label %for.cond53, !dbg !35

for.end56:                                        ; preds = %for.cond53
  br label %merge46, !dbg !35

for.cond85:                                       ; preds = %for.inc87, %else45
  %i89 = load i64, ptr %fi84, align 8, !dbg !34
  %cmp90 = icmp slt i64 %i89, %call, !dbg !34
  br i1 %cmp90, label %for.body86, label %for.end88, !dbg !34

for.body86:                                       ; preds = %for.cond85
  %d91 = load i64, ptr %d, align 8, !dbg !30
  %xm.ptr92 = inttoptr i64 %d91 to ptr, !dbg !30
  %fget93 = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr92), !dbg !30
  %fi94 = load i64, ptr %fi84, align 8, !dbg !30
  %idx95 = call i64 @List.__index(i64 %fget93, i64 %fi94), !dbg !30
  %call96 = call i64 @FieldDecl.__field_get_name(i64 %idx95), !dbg !30
  %fname97 = alloca i64, align 8, !dbg !30
  store i64 %call96, ptr %fname97, align 8, !dbg !30
    #dbg_declare(ptr %fname97, !14, !DIExpression(), !37)
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !30
  %d99 = load i64, ptr %d, align 8, !dbg !30
  %xm.ptr100 = inttoptr i64 %d99 to ptr, !dbg !30
  %fget101 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr100), !dbg !30
  %fi102 = load i64, ptr %fi84, align 8, !dbg !30
  %a.ptr103 = inttoptr i64 %ctx98 to ptr, !dbg !30
  %a.ptr104 = inttoptr i64 %fget101 to ptr, !dbg !30
  %a.ptr105 = inttoptr i64 %call96 to ptr, !dbg !30
  call void @emit_field_getter(ptr %a.ptr103, ptr %a.ptr104, ptr %a.ptr105, i64 %fi102, i64 %call41), !dbg !30
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !30
  %d107 = load i64, ptr %d, align 8, !dbg !30
  %xm.ptr108 = inttoptr i64 %d107 to ptr, !dbg !30
  %fget109 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr108), !dbg !30
  %fi110 = load i64, ptr %fi84, align 8, !dbg !30
  %a.ptr111 = inttoptr i64 %ctx106 to ptr, !dbg !30
  %a.ptr112 = inttoptr i64 %fget109 to ptr, !dbg !30
  %a.ptr113 = inttoptr i64 %call96 to ptr, !dbg !30
  call void @emit_field_setter(ptr %a.ptr111, ptr %a.ptr112, ptr %a.ptr113, i64 %fi110, i64 %call41), !dbg !30
  br label %for.inc87, !dbg !30

for.inc87:                                        ; preds = %for.body86
  %i.cur114 = load i64, ptr %fi84, align 8, !dbg !30
  %i.next115 = add i64 %i.cur114, 1, !dbg !30
  store i64 %i.next115, ptr %fi84, align 8, !dbg !30
  br label %for.cond85, !dbg !30

for.end88:                                        ; preds = %for.cond85
  br label %merge46, !dbg !30

then125:                                          ; preds = %merge37
  %d128 = load i64, ptr %d, align 8, !dbg !38
  %xm.ptr129 = inttoptr i64 %d128 to ptr, !dbg !38
  %fget130 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr129), !dbg !38
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !38
  %xm.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !38
  %fset = call i64 @CodegenCtx.__field_set_current_impl_type(ptr %xm.ptr132, i64 %fget130), !dbg !38
  %mi = alloca i64, align 8, !dbg !39
  store i64 0, ptr %mi, align 8, !dbg !39
  br label %for.cond133, !dbg !39

else126:                                          ; preds = %merge37
  br label %merge127, !dbg !40

merge127:                                         ; preds = %else126, %for.end136
  %ifval151 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %for.end136 ], [ 0, %else126 ], !dbg !40
  ret void, !dbg !40

for.cond133:                                      ; preds = %for.inc135, %then125
  %i137 = load i64, ptr %mi, align 8, !dbg !39
  %cmp138 = icmp slt i64 %i137, %call121, !dbg !39
  br i1 %cmp138, label %for.body134, label %for.end136, !dbg !39

for.body134:                                      ; preds = %for.cond133
  %d139 = load i64, ptr %d, align 8, !dbg !41
  %xm.ptr140 = inttoptr i64 %d139 to ptr, !dbg !41
  %fget141 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr140), !dbg !41
  %mi142 = load i64, ptr %mi, align 8, !dbg !41
  %idx143 = call i64 @List.__index(i64 %fget141, i64 %mi142), !dbg !41
  %method = alloca i64, align 8, !dbg !41
  store i64 %idx143, ptr %method, align 8, !dbg !41
    #dbg_declare(ptr %method, !16, !DIExpression(), !42)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !41
  %call145 = call i64 @codegen_fn_decl(i64 %ctx144, i64 %idx143), !dbg !41
  br label %for.inc135, !dbg !41

for.inc135:                                       ; preds = %for.body134
  %i.cur146 = load i64, ptr %mi, align 8, !dbg !41
  %i.next147 = add i64 %i.cur146, 1, !dbg !41
  store i64 %i.next147, ptr %mi, align 8, !dbg !41
  br label %for.cond133, !dbg !41

for.end136:                                       ; preds = %for.cond133
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !40
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !40
  %fset150 = call i64 @CodegenCtx.__field_set_current_impl_type(ptr %xm.ptr149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !40
  br label %merge127, !dbg !40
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

declare i64 @str_eq(ptr, ptr)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.register_struct_llvm_type(i64, i64, i64)

define void @emit_field_getter_typed(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !43 {
entry:
  %ctx = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %ctx, align 8, !dbg !60
  %sname = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %sname, align 8, !dbg !60
  %fname = alloca ptr, align 8, !dbg !60
  store ptr %2, ptr %fname, align 8, !dbg !60
  %idx = alloca i64, align 8, !dbg !60
  store i64 %3, ptr %idx, align 8, !dbg !60
  %sty = alloca i64, align 8, !dbg !60
  store i64 %4, ptr %sty, align 8, !dbg !60
  %sname1 = load ptr, ptr %sname, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !72
  %fname2 = load ptr, ptr %fname, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !72
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !72
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !72
  %r.nat = ptrtoint ptr %call to i64, !dbg !72
  %getter_name = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %getter_name, align 8, !dbg !72
    #dbg_declare(ptr %getter_name, !45, !DIExpression(), !73)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !74
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !74
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !74
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !74
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !74
  %existing = alloca i64, align 8, !dbg !74
  store i64 %call7, ptr %existing, align 8, !dbg !74
    #dbg_declare(ptr %existing, !46, !DIExpression(), !75)
  %ne = icmp ne i64 %call7, 0, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %call8 = call i64 @LLVMCountBasicBlocks(i64 %call7), !dbg !74
  %ne9 = icmp ne i64 %call8, 0, !dbg !74
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !74
  %cond11 = trunc i64 %ne.i6410 to i1, !dbg !74
  br i1 %cond11, label %then12, label %else13, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !77
  %a.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !77
  %call65 = call i64 @codegen_target_ty_size(ptr %a.ptr64), !dbg !77
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !77
  %fget68 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr67), !dbg !77
  %call69 = call i64 @vela_make_fn_type_i64(i64 %call65, i64 %fget68, i64 1, i64 0), !dbg !77
  %fn_ty = alloca i64, align 8, !dbg !77
  store i64 %call69, ptr %fn_ty, align 8, !dbg !77
    #dbg_declare(ptr %fn_ty, !53, !DIExpression(), !78)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !79
  %fget72 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr71), !dbg !79
  %a.ptr73 = inttoptr i64 %r.nat to ptr, !dbg !79
  %call74 = call i64 @LLVMAddFunction(i64 %fget72, ptr %a.ptr73, i64 %call69), !dbg !79
  %fn_val = alloca i64, align 8, !dbg !79
  store i64 %call74, ptr %fn_val, align 8, !dbg !79
    #dbg_declare(ptr %fn_val, !54, !DIExpression(), !80)
  call void @LLVMSetLinkage(i64 %call74, i64 10), !dbg !79
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !81
  %xm.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !81
  %fget77 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr76), !dbg !81
  %call78 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget77, i64 %call74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !81
  %bb79 = alloca i64, align 8, !dbg !81
  store i64 %call78, ptr %bb79, align 8, !dbg !81
    #dbg_declare(ptr %bb79, !55, !DIExpression(), !82)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !83
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !83
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !83
  %call83 = call i64 @LLVMGetInsertBlock(i64 %fget82), !dbg !83
  %prev_bb84 = alloca i64, align 8, !dbg !83
  store i64 %call83, ptr %prev_bb84, align 8, !dbg !83
    #dbg_declare(ptr %prev_bb84, !56, !DIExpression(), !84)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !83
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !83
  %fget87 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr86), !dbg !83
  call void @LLVMPositionBuilderAtEnd(i64 %fget87, i64 %call78), !dbg !83
  %call88 = call i64 @LLVMGetParam(i64 %call74, i64 0), !dbg !85
  %self_val = alloca i64, align 8, !dbg !85
  store i64 %call88, ptr %self_val, align 8, !dbg !85
    #dbg_declare(ptr %self_val, !57, !DIExpression(), !86)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !87
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !87
  %fget91 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr90), !dbg !87
  %sty92 = load i64, ptr %sty, align 8, !dbg !87
  %idx93 = load i64, ptr %idx, align 8, !dbg !87
  %call94 = call i64 @vela_build_struct_gep(i64 %fget91, i64 %sty92, i64 %call88, i64 %idx93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !87
  %gep95 = alloca i64, align 8, !dbg !87
  store i64 %call94, ptr %gep95, align 8, !dbg !87
    #dbg_declare(ptr %gep95, !58, !DIExpression(), !88)
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !89
  %fget98 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr97), !dbg !89
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !89
  %a.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !89
  %call101 = call i64 @codegen_target_ty_size(ptr %a.ptr100), !dbg !89
  %fname102 = load ptr, ptr %fname, align 8, !dbg !89
  %v.i64103 = ptrtoint ptr %fname102 to i64, !dbg !89
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !89
  %call105 = call i64 @LLVMBuildLoad2(i64 %fget98, i64 %call101, i64 %call94, ptr %a.ptr104), !dbg !89
  %val106 = alloca i64, align 8, !dbg !89
  store i64 %call105, ptr %val106, align 8, !dbg !89
    #dbg_declare(ptr %val106, !59, !DIExpression(), !90)
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !89
  %fget109 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr108), !dbg !89
  %call110 = call i64 @LLVMBuildRet(i64 %fget109, i64 %call105), !dbg !89
  %ne111 = icmp ne i64 %call83, 0, !dbg !89
  %ne.i64112 = zext i1 %ne111 to i64, !dbg !89
  %cond113 = trunc i64 %ne.i64112 to i1, !dbg !89
  br i1 %cond113, label %then114, label %else115, !dbg !89

then12:                                           ; preds = %then
  ret void, !dbg !91

else13:                                           ; preds = %then
  br label %merge14, !dbg !91

merge14:                                          ; preds = %else13
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !92
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !92
  %fget17 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr16), !dbg !92
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget17, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %bb = alloca i64, align 8, !dbg !92
  store i64 %call18, ptr %bb, align 8, !dbg !92
    #dbg_declare(ptr %bb, !47, !DIExpression(), !93)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !94
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !94
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !94
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget21), !dbg !94
  %prev_bb = alloca i64, align 8, !dbg !94
  store i64 %call22, ptr %prev_bb, align 8, !dbg !94
    #dbg_declare(ptr %prev_bb, !48, !DIExpression(), !95)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !94
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !94
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !94
  call void @LLVMPositionBuilderAtEnd(i64 %fget25, i64 %call18), !dbg !94
  %call26 = call i64 @LLVMGetParam(i64 %call7, i64 0), !dbg !96
  %self_raw = alloca i64, align 8, !dbg !96
  store i64 %call26, ptr %self_raw, align 8, !dbg !96
    #dbg_declare(ptr %self_raw, !49, !DIExpression(), !97)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !98
  %xm.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !98
  %fget29 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr28), !dbg !98
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !98
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !98
  %fget32 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr31), !dbg !98
  %call33 = call i64 @LLVMBuildIntToPtr(i64 %fget29, i64 %call26, i64 %fget32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %self_ptr = alloca i64, align 8, !dbg !98
  store i64 %call33, ptr %self_ptr, align 8, !dbg !98
    #dbg_declare(ptr %self_ptr, !50, !DIExpression(), !99)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !100
  %xm.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !100
  %fget36 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr35), !dbg !100
  %sty37 = load i64, ptr %sty, align 8, !dbg !100
  %idx38 = load i64, ptr %idx, align 8, !dbg !100
  %call39 = call i64 @vela_build_struct_gep(i64 %fget36, i64 %sty37, i64 %call33, i64 %idx38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %gep = alloca i64, align 8, !dbg !100
  store i64 %call39, ptr %gep, align 8, !dbg !100
    #dbg_declare(ptr %gep, !51, !DIExpression(), !101)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !102
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !102
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !102
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !102
  %call45 = call i64 @codegen_target_ty_size(ptr %a.ptr44), !dbg !102
  %fname46 = load ptr, ptr %fname, align 8, !dbg !102
  %v.i6447 = ptrtoint ptr %fname46 to i64, !dbg !102
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !102
  %call49 = call i64 @LLVMBuildLoad2(i64 %fget42, i64 %call45, i64 %call39, ptr %a.ptr48), !dbg !102
  %val = alloca i64, align 8, !dbg !102
  store i64 %call49, ptr %val, align 8, !dbg !102
    #dbg_declare(ptr %val, !52, !DIExpression(), !103)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !102
  %fget52 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr51), !dbg !102
  %call53 = call i64 @LLVMBuildRet(i64 %fget52, i64 %call49), !dbg !102
  %ne54 = icmp ne i64 %call22, 0, !dbg !102
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !102
  %cond56 = trunc i64 %ne.i6455 to i1, !dbg !102
  br i1 %cond56, label %then57, label %else58, !dbg !102

then57:                                           ; preds = %merge14
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !102
  %fget62 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr61), !dbg !102
  call void @LLVMPositionBuilderAtEnd(i64 %fget62, i64 %call22), !dbg !102
  br label %merge59, !dbg !102

else58:                                           ; preds = %merge14
  br label %merge59, !dbg !102

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ 0, %then57 ], [ 0, %else58 ], !dbg !102
  ret void, !dbg !76

then114:                                          ; preds = %merge
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !89
  %fget119 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr118), !dbg !89
  call void @LLVMPositionBuilderAtEnd(i64 %fget119, i64 %call83), !dbg !89
  br label %merge116, !dbg !89

else115:                                          ; preds = %merge
  br label %merge116, !dbg !89

merge116:                                         ; preds = %else115, %then114
  %ifval120 = phi i64 [ 0, %then114 ], [ 0, %else115 ], !dbg !89
  ret void, !dbg !89
}

define void @emit_field_setter_typed(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !104 {
entry:
  %ctx = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %ctx, align 8, !dbg !124
  %sname = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %sname, align 8, !dbg !124
  %fname = alloca ptr, align 8, !dbg !124
  store ptr %2, ptr %fname, align 8, !dbg !124
  %idx = alloca i64, align 8, !dbg !124
  store i64 %3, ptr %idx, align 8, !dbg !124
  %sty = alloca i64, align 8, !dbg !124
  store i64 %4, ptr %sty, align 8, !dbg !124
  %sname1 = load ptr, ptr %sname, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !137
  %fname2 = load ptr, ptr %fname, align 8, !dbg !137
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !137
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !137
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !137
  %r.nat = ptrtoint ptr %call to i64, !dbg !137
  %setter_name = alloca i64, align 8, !dbg !137
  store i64 %r.nat, ptr %setter_name, align 8, !dbg !137
    #dbg_declare(ptr %setter_name, !106, !DIExpression(), !138)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !139
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !139
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !139
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !139
  %existing = alloca i64, align 8, !dbg !139
  store i64 %call7, ptr %existing, align 8, !dbg !139
    #dbg_declare(ptr %existing, !107, !DIExpression(), !140)
  %ne = icmp ne i64 %call7, 0, !dbg !139
  %ne.i64 = zext i1 %ne to i64, !dbg !139
  %cond = trunc i64 %ne.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %call8 = call i64 @LLVMCountBasicBlocks(i64 %call7), !dbg !139
  %ne9 = icmp ne i64 %call8, 0, !dbg !139
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !139
  %cond11 = trunc i64 %ne.i6410 to i1, !dbg !139
  br i1 %cond11, label %then12, label %else13, !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %param_types = alloca i64, align 8, !dbg !142
  %call62 = call i64 @List.new(), !dbg !142
  store i64 %call62, ptr %param_types, align 8, !dbg !142
    #dbg_declare(ptr %param_types, !115, !DIExpression(), !143)
  %param_types63 = load i64, ptr %param_types, align 8, !dbg !142
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !142
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !142
  %fget66 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr65), !dbg !142
  %call67 = call i64 @List.push(i64 %param_types63, i64 %fget66), !dbg !142
  %param_types68 = load i64, ptr %param_types, align 8, !dbg !142
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !142
  %a.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !142
  %call71 = call i64 @codegen_target_ty_size(ptr %a.ptr70), !dbg !142
  %call72 = call i64 @List.push(i64 %param_types68, i64 %call71), !dbg !142
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !144
  %a.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !144
  %call75 = call i64 @codegen_target_ty_size(ptr %a.ptr74), !dbg !144
  %param_types76 = load i64, ptr %param_types, align 8, !dbg !144
  %call77 = call i64 @vela_make_fn_type_typed(i64 %call75, i64 %param_types76, i64 0), !dbg !144
  %fn_ty = alloca i64, align 8, !dbg !144
  store i64 %call77, ptr %fn_ty, align 8, !dbg !144
    #dbg_declare(ptr %fn_ty, !116, !DIExpression(), !145)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !146
  %xm.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !146
  %fget80 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr79), !dbg !146
  %a.ptr81 = inttoptr i64 %r.nat to ptr, !dbg !146
  %call82 = call i64 @LLVMAddFunction(i64 %fget80, ptr %a.ptr81, i64 %call77), !dbg !146
  %fn_val = alloca i64, align 8, !dbg !146
  store i64 %call82, ptr %fn_val, align 8, !dbg !146
    #dbg_declare(ptr %fn_val, !117, !DIExpression(), !147)
  call void @LLVMSetLinkage(i64 %call82, i64 10), !dbg !146
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !148
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !148
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !148
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %call82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !148
  %bb87 = alloca i64, align 8, !dbg !148
  store i64 %call86, ptr %bb87, align 8, !dbg !148
    #dbg_declare(ptr %bb87, !118, !DIExpression(), !149)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !150
  %fget90 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr89), !dbg !150
  %call91 = call i64 @LLVMGetInsertBlock(i64 %fget90), !dbg !150
  %prev_bb92 = alloca i64, align 8, !dbg !150
  store i64 %call91, ptr %prev_bb92, align 8, !dbg !150
    #dbg_declare(ptr %prev_bb92, !119, !DIExpression(), !151)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !150
  %fget95 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr94), !dbg !150
  call void @LLVMPositionBuilderAtEnd(i64 %fget95, i64 %call86), !dbg !150
  %call96 = call i64 @LLVMGetParam(i64 %call82, i64 0), !dbg !152
  %self_val = alloca i64, align 8, !dbg !152
  store i64 %call96, ptr %self_val, align 8, !dbg !152
    #dbg_declare(ptr %self_val, !120, !DIExpression(), !153)
  %call97 = call i64 @LLVMGetParam(i64 %call82, i64 1), !dbg !154
  %new_val98 = alloca i64, align 8, !dbg !154
  store i64 %call97, ptr %new_val98, align 8, !dbg !154
    #dbg_declare(ptr %new_val98, !121, !DIExpression(), !155)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !156
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !156
  %fget101 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr100), !dbg !156
  %sty102 = load i64, ptr %sty, align 8, !dbg !156
  %idx103 = load i64, ptr %idx, align 8, !dbg !156
  %call104 = call i64 @vela_build_struct_gep(i64 %fget101, i64 %sty102, i64 %call96, i64 %idx103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !156
  %gep105 = alloca i64, align 8, !dbg !156
  store i64 %call104, ptr %gep105, align 8, !dbg !156
    #dbg_declare(ptr %gep105, !122, !DIExpression(), !157)
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !156
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !156
  %fget108 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr107), !dbg !156
  %call109 = call i64 @LLVMBuildStore(i64 %fget108, i64 %call97, i64 %call104), !dbg !156
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !158
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !158
  %call112 = call i64 @codegen_target_ty_size(ptr %a.ptr111), !dbg !158
  %call113 = call i64 @LLVMConstInt(i64 %call112, i64 0, i64 0), !dbg !158
  %zero114 = alloca i64, align 8, !dbg !158
  store i64 %call113, ptr %zero114, align 8, !dbg !158
    #dbg_declare(ptr %zero114, !123, !DIExpression(), !159)
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !158
  %fget117 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr116), !dbg !158
  %call118 = call i64 @LLVMBuildRet(i64 %fget117, i64 %call113), !dbg !158
  %ne119 = icmp ne i64 %call91, 0, !dbg !158
  %ne.i64120 = zext i1 %ne119 to i64, !dbg !158
  %cond121 = trunc i64 %ne.i64120 to i1, !dbg !158
  br i1 %cond121, label %then122, label %else123, !dbg !158

then12:                                           ; preds = %then
  ret void, !dbg !160

else13:                                           ; preds = %then
  br label %merge14, !dbg !160

merge14:                                          ; preds = %else13
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !161
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !161
  %fget17 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr16), !dbg !161
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget17, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !161
  %bb = alloca i64, align 8, !dbg !161
  store i64 %call18, ptr %bb, align 8, !dbg !161
    #dbg_declare(ptr %bb, !108, !DIExpression(), !162)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !163
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !163
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !163
  %call22 = call i64 @LLVMGetInsertBlock(i64 %fget21), !dbg !163
  %prev_bb = alloca i64, align 8, !dbg !163
  store i64 %call22, ptr %prev_bb, align 8, !dbg !163
    #dbg_declare(ptr %prev_bb, !109, !DIExpression(), !164)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !163
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !163
  %fget25 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr24), !dbg !163
  call void @LLVMPositionBuilderAtEnd(i64 %fget25, i64 %call18), !dbg !163
  %call26 = call i64 @LLVMGetParam(i64 %call7, i64 0), !dbg !165
  %self_raw = alloca i64, align 8, !dbg !165
  store i64 %call26, ptr %self_raw, align 8, !dbg !165
    #dbg_declare(ptr %self_raw, !110, !DIExpression(), !166)
  %call27 = call i64 @LLVMGetParam(i64 %call7, i64 1), !dbg !167
  %new_val = alloca i64, align 8, !dbg !167
  store i64 %call27, ptr %new_val, align 8, !dbg !167
    #dbg_declare(ptr %new_val, !111, !DIExpression(), !168)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !169
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !169
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !169
  %fget33 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr32), !dbg !169
  %call34 = call i64 @LLVMBuildIntToPtr(i64 %fget30, i64 %call26, i64 %fget33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !169
  %self_ptr = alloca i64, align 8, !dbg !169
  store i64 %call34, ptr %self_ptr, align 8, !dbg !169
    #dbg_declare(ptr %self_ptr, !112, !DIExpression(), !170)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !171
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !171
  %sty38 = load i64, ptr %sty, align 8, !dbg !171
  %idx39 = load i64, ptr %idx, align 8, !dbg !171
  %call40 = call i64 @vela_build_struct_gep(i64 %fget37, i64 %sty38, i64 %call34, i64 %idx39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %gep = alloca i64, align 8, !dbg !171
  store i64 %call40, ptr %gep, align 8, !dbg !171
    #dbg_declare(ptr %gep, !113, !DIExpression(), !172)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !171
  %fget43 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr42), !dbg !171
  %call44 = call i64 @LLVMBuildStore(i64 %fget43, i64 %call27, i64 %call40), !dbg !171
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !173
  %call47 = call i64 @codegen_target_ty_size(ptr %a.ptr46), !dbg !173
  %call48 = call i64 @LLVMConstInt(i64 %call47, i64 0, i64 0), !dbg !173
  %zero = alloca i64, align 8, !dbg !173
  store i64 %call48, ptr %zero, align 8, !dbg !173
    #dbg_declare(ptr %zero, !114, !DIExpression(), !174)
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !173
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !173
  %call52 = call i64 @LLVMBuildRet(i64 %fget51, i64 %call48), !dbg !173
  %ne53 = icmp ne i64 %call22, 0, !dbg !173
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !173
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !173
  br i1 %cond55, label %then56, label %else57, !dbg !173

then56:                                           ; preds = %merge14
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !173
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !173
  call void @LLVMPositionBuilderAtEnd(i64 %fget61, i64 %call22), !dbg !173
  br label %merge58, !dbg !173

else57:                                           ; preds = %merge14
  br label %merge58, !dbg !173

merge58:                                          ; preds = %else57, %then56
  %ifval = phi i64 [ 0, %then56 ], [ 0, %else57 ], !dbg !173
  ret void, !dbg !141

then122:                                          ; preds = %merge
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !158
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !158
  %fget127 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr126), !dbg !158
  call void @LLVMPositionBuilderAtEnd(i64 %fget127, i64 %call91), !dbg !158
  br label %merge124, !dbg !158

else123:                                          ; preds = %merge
  br label %merge124, !dbg !158

merge124:                                         ; preds = %else123, %then122
  %ifval128 = phi i64 [ 0, %then122 ], [ 0, %else123 ], !dbg !158
  ret void, !dbg !158
}

define void @emit_field_getter(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !61 {
entry:
  %ctx = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %ctx, align 8, !dbg !40
  %sname = alloca ptr, align 8, !dbg !40
  store ptr %1, ptr %sname, align 8, !dbg !40
  %fname = alloca ptr, align 8, !dbg !40
  store ptr %2, ptr %fname, align 8, !dbg !40
  %idx = alloca i64, align 8, !dbg !40
  store i64 %3, ptr %idx, align 8, !dbg !40
  %sty = alloca i64, align 8, !dbg !40
  store i64 %4, ptr %sty, align 8, !dbg !40
  %sname1 = load ptr, ptr %sname, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !175
  %fname2 = load ptr, ptr %fname, align 8, !dbg !175
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !175
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !175
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !175
  %r.nat = ptrtoint ptr %call to i64, !dbg !175
  %getter_name = alloca i64, align 8, !dbg !175
  store i64 %r.nat, ptr %getter_name, align 8, !dbg !175
    #dbg_declare(ptr %getter_name, !63, !DIExpression(), !176)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !175
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !175
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !175
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !175
  %ne = icmp ne i64 %call7, 0, !dbg !175
  %ne.i64 = zext i1 %ne to i64, !dbg !175
  %cond = trunc i64 %ne.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  ret void, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !178
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !178
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !178
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !178
  %a.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !178
  %call13 = call i64 @codegen_target_ty_size(ptr %a.ptr12), !dbg !178
  %call14 = call i64 @vela_make_fn_type_i64(i64 %call10, i64 %call13, i64 1, i64 0), !dbg !178
  %fn_ty = alloca i64, align 8, !dbg !178
  store i64 %call14, ptr %fn_ty, align 8, !dbg !178
    #dbg_declare(ptr %fn_ty, !64, !DIExpression(), !179)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !180
  %fget17 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr16), !dbg !180
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !180
  %call19 = call i64 @LLVMAddFunction(i64 %fget17, ptr %a.ptr18, i64 %call14), !dbg !180
  %fn_val = alloca i64, align 8, !dbg !180
  store i64 %call19, ptr %fn_val, align 8, !dbg !180
    #dbg_declare(ptr %fn_val, !65, !DIExpression(), !181)
  call void @LLVMSetLinkage(i64 %call19, i64 10), !dbg !180
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !182
  %fget22 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr21), !dbg !182
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget22, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !182
  %bb = alloca i64, align 8, !dbg !182
  store i64 %call23, ptr %bb, align 8, !dbg !182
    #dbg_declare(ptr %bb, !66, !DIExpression(), !183)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !184
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !184
  %call27 = call i64 @LLVMGetInsertBlock(i64 %fget26), !dbg !184
  %prev_bb = alloca i64, align 8, !dbg !184
  store i64 %call27, ptr %prev_bb, align 8, !dbg !184
    #dbg_declare(ptr %prev_bb, !67, !DIExpression(), !185)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !184
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !184
  call void @LLVMPositionBuilderAtEnd(i64 %fget30, i64 %call23), !dbg !184
  %call31 = call i64 @LLVMGetParam(i64 %call19, i64 0), !dbg !186
  %self_val = alloca i64, align 8, !dbg !186
  store i64 %call31, ptr %self_val, align 8, !dbg !186
    #dbg_declare(ptr %self_val, !68, !DIExpression(), !187)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !188
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !188
  %fget34 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr33), !dbg !188
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !188
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !188
  %fget37 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr36), !dbg !188
  %call38 = call i64 @LLVMBuildIntToPtr(i64 %fget34, i64 %call31, i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !188
  %ptr = alloca i64, align 8, !dbg !188
  store i64 %call38, ptr %ptr, align 8, !dbg !188
    #dbg_declare(ptr %ptr, !69, !DIExpression(), !189)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !190
  %fget41 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr40), !dbg !190
  %sty42 = load i64, ptr %sty, align 8, !dbg !190
  %idx43 = load i64, ptr %idx, align 8, !dbg !190
  %call44 = call i64 @vela_build_struct_gep(i64 %fget41, i64 %sty42, i64 %call38, i64 %idx43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !190
  %gep = alloca i64, align 8, !dbg !190
  store i64 %call44, ptr %gep, align 8, !dbg !190
    #dbg_declare(ptr %gep, !70, !DIExpression(), !191)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !60
  %fget47 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr46), !dbg !60
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !60
  %a.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !60
  %call50 = call i64 @codegen_target_ty_size(ptr %a.ptr49), !dbg !60
  %fname51 = load ptr, ptr %fname, align 8, !dbg !60
  %v.i6452 = ptrtoint ptr %fname51 to i64, !dbg !60
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !60
  %call54 = call i64 @LLVMBuildLoad2(i64 %fget47, i64 %call50, i64 %call44, ptr %a.ptr53), !dbg !60
  %val = alloca i64, align 8, !dbg !60
  store i64 %call54, ptr %val, align 8, !dbg !60
    #dbg_declare(ptr %val, !71, !DIExpression(), !192)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !60
  %fget57 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr56), !dbg !60
  %call58 = call i64 @LLVMBuildRet(i64 %fget57, i64 %call54), !dbg !60
  %ne59 = icmp ne i64 %call27, 0, !dbg !60
  %ne.i6460 = zext i1 %ne59 to i64, !dbg !60
  %cond61 = trunc i64 %ne.i6460 to i1, !dbg !60
  br i1 %cond61, label %then62, label %else63, !dbg !60

then62:                                           ; preds = %merge
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !60
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !60
  %fget67 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr66), !dbg !60
  call void @LLVMPositionBuilderAtEnd(i64 %fget67, i64 %call27), !dbg !60
  br label %merge64, !dbg !60

else63:                                           ; preds = %merge
  br label %merge64, !dbg !60

merge64:                                          ; preds = %else63, %then62
  %ifval = phi i64 [ 0, %then62 ], [ 0, %else63 ], !dbg !60
  ret void, !dbg !60
}

define void @emit_field_setter(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !125 {
entry:
  %ctx = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %ctx, align 8, !dbg !89
  %sname = alloca ptr, align 8, !dbg !89
  store ptr %1, ptr %sname, align 8, !dbg !89
  %fname = alloca ptr, align 8, !dbg !89
  store ptr %2, ptr %fname, align 8, !dbg !89
  %idx = alloca i64, align 8, !dbg !89
  store i64 %3, ptr %idx, align 8, !dbg !89
  %sty = alloca i64, align 8, !dbg !89
  store i64 %4, ptr %sty, align 8, !dbg !89
  %sname1 = load ptr, ptr %sname, align 8, !dbg !193
  %v.i64 = ptrtoint ptr %sname1 to i64, !dbg !193
  %fname2 = load ptr, ptr %fname, align 8, !dbg !193
  %v.i643 = ptrtoint ptr %fname2 to i64, !dbg !193
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !193
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !193
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !193
  %r.nat = ptrtoint ptr %call to i64, !dbg !193
  %setter_name = alloca i64, align 8, !dbg !193
  store i64 %r.nat, ptr %setter_name, align 8, !dbg !193
    #dbg_declare(ptr %setter_name, !127, !DIExpression(), !194)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !193
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !193
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !193
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !193
  %ne = icmp ne i64 %call7, 0, !dbg !193
  %ne.i64 = zext i1 %ne to i64, !dbg !193
  %cond = trunc i64 %ne.i64 to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %entry
  ret void, !dbg !195

else:                                             ; preds = %entry
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !196
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !196
  %call10 = call i64 @codegen_target_ty_size(ptr %a.ptr9), !dbg !196
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !196
  %a.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !196
  %call13 = call i64 @codegen_target_ty_size(ptr %a.ptr12), !dbg !196
  %call14 = call i64 @vela_make_fn_type_i64(i64 %call10, i64 %call13, i64 2, i64 0), !dbg !196
  %fn_ty = alloca i64, align 8, !dbg !196
  store i64 %call14, ptr %fn_ty, align 8, !dbg !196
    #dbg_declare(ptr %fn_ty, !128, !DIExpression(), !197)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !198
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !198
  %fget17 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr16), !dbg !198
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !198
  %call19 = call i64 @LLVMAddFunction(i64 %fget17, ptr %a.ptr18, i64 %call14), !dbg !198
  %fn_val = alloca i64, align 8, !dbg !198
  store i64 %call19, ptr %fn_val, align 8, !dbg !198
    #dbg_declare(ptr %fn_val, !129, !DIExpression(), !199)
  call void @LLVMSetLinkage(i64 %call19, i64 10), !dbg !198
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !200
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !200
  %fget22 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr21), !dbg !200
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget22, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %bb = alloca i64, align 8, !dbg !200
  store i64 %call23, ptr %bb, align 8, !dbg !200
    #dbg_declare(ptr %bb, !130, !DIExpression(), !201)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !202
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !202
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !202
  %call27 = call i64 @LLVMGetInsertBlock(i64 %fget26), !dbg !202
  %prev_bb = alloca i64, align 8, !dbg !202
  store i64 %call27, ptr %prev_bb, align 8, !dbg !202
    #dbg_declare(ptr %prev_bb, !131, !DIExpression(), !203)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !202
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !202
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !202
  call void @LLVMPositionBuilderAtEnd(i64 %fget30, i64 %call23), !dbg !202
  %call31 = call i64 @LLVMGetParam(i64 %call19, i64 0), !dbg !204
  %self_val = alloca i64, align 8, !dbg !204
  store i64 %call31, ptr %self_val, align 8, !dbg !204
    #dbg_declare(ptr %self_val, !132, !DIExpression(), !205)
  %call32 = call i64 @LLVMGetParam(i64 %call19, i64 1), !dbg !206
  %new_val = alloca i64, align 8, !dbg !206
  store i64 %call32, ptr %new_val, align 8, !dbg !206
    #dbg_declare(ptr %new_val, !133, !DIExpression(), !207)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !208
  %xm.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !208
  %fget35 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr34), !dbg !208
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !208
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !208
  %fget38 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr37), !dbg !208
  %call39 = call i64 @LLVMBuildIntToPtr(i64 %fget35, i64 %call31, i64 %fget38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %ptr = alloca i64, align 8, !dbg !208
  store i64 %call39, ptr %ptr, align 8, !dbg !208
    #dbg_declare(ptr %ptr, !134, !DIExpression(), !209)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !210
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !210
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !210
  %sty43 = load i64, ptr %sty, align 8, !dbg !210
  %idx44 = load i64, ptr %idx, align 8, !dbg !210
  %call45 = call i64 @vela_build_struct_gep(i64 %fget42, i64 %sty43, i64 %call39, i64 %idx44, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !210
  %gep = alloca i64, align 8, !dbg !210
  store i64 %call45, ptr %gep, align 8, !dbg !210
    #dbg_declare(ptr %gep, !135, !DIExpression(), !211)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !210
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !210
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !210
  %call49 = call i64 @LLVMBuildStore(i64 %fget48, i64 %call32, i64 %call45), !dbg !210
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !124
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !124
  %call52 = call i64 @codegen_target_ty_size(ptr %a.ptr51), !dbg !124
  %call53 = call i64 @LLVMConstInt(i64 %call52, i64 0, i64 0), !dbg !124
  %zero = alloca i64, align 8, !dbg !124
  store i64 %call53, ptr %zero, align 8, !dbg !124
    #dbg_declare(ptr %zero, !136, !DIExpression(), !212)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !124
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !124
  %call57 = call i64 @LLVMBuildRet(i64 %fget56, i64 %call53), !dbg !124
  %ne58 = icmp ne i64 %call27, 0, !dbg !124
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !124
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !124
  br i1 %cond60, label %then61, label %else62, !dbg !124

then61:                                           ; preds = %merge
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !124
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !124
  call void @LLVMPositionBuilderAtEnd(i64 %fget66, i64 %call27), !dbg !124
  br label %merge63, !dbg !124

else62:                                           ; preds = %merge
  br label %merge63, !dbg !124

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ 0, %then61 ], [ 0, %else62 ], !dbg !124
  ret void, !dbg !124
}

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @CodegenCtx.__field_set_current_impl_type(i64, i64)

declare i64 @codegen_fn_decl(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define void @pre_register_enum(ptr %0, ptr %1) !dbg !213 {
entry:
  %ctx = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %ctx, align 8, !dbg !158
  %d = alloca ptr, align 8, !dbg !158
  store ptr %1, ptr %d, align 8, !dbg !158
  %d1 = load i64, ptr %d, align 8, !dbg !220
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !220
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !220
  %variants = alloca i64, align 8, !dbg !220
  store i64 %fget, ptr %variants, align 8, !dbg !220
    #dbg_declare(ptr %variants, !215, !DIExpression(), !221)
  %call = call i64 @List.len(i64 %fget), !dbg !222
  %n = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %n, align 8, !dbg !222
    #dbg_declare(ptr %n, !216, !DIExpression(), !223)
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224
  br label %for.cond, !dbg !224

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !224
  %cmp = icmp slt i64 %i2, %call, !dbg !224
  br i1 %cmp, label %for.body, label %for.end, !dbg !224

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !225
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !225
  %call4 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !225
  %vname = alloca i64, align 8, !dbg !225
  store i64 %call4, ptr %vname, align 8, !dbg !225
    #dbg_declare(ptr %vname, !217, !DIExpression(), !226)
  %i5 = load i64, ptr %i, align 8, !dbg !227
  %idx6 = call i64 @List.__index(i64 %fget, i64 %i5), !dbg !227
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx6), !dbg !227
  %vtypes = alloca i64, align 8, !dbg !227
  store i64 %call7, ptr %vtypes, align 8, !dbg !227
    #dbg_declare(ptr %vtypes, !218, !DIExpression(), !228)
  %payload_type = alloca ptr, align 8, !dbg !229
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !229
    #dbg_declare(ptr %payload_type, !219, !DIExpression(), !230)
  %call8 = call i64 @List.len(i64 %call7), !dbg !229
  %gt = icmp sgt i64 %call8, 0, !dbg !229
  %gt.i64 = zext i1 %gt to i64, !dbg !229
  %cond = trunc i64 %gt.i64 to i1, !dbg !229
  br i1 %cond, label %then, label %else, !dbg !229

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !231
  %i.next = add i64 %i.cur, 1, !dbg !231
  store i64 %i.next, ptr %i, align 8, !dbg !231
  br label %for.cond, !dbg !231

for.end:                                          ; preds = %for.cond
  ret void, !dbg !231

then:                                             ; preds = %for.body
  %idx9 = call i64 @List.__index(i64 %call7, i64 0), !dbg !231
  %call10 = call i64 @resolve_param_type_name(i64 %idx9), !dbg !231
  store i64 %call10, ptr %payload_type, align 8, !dbg !231
  br label %merge, !dbg !231

else:                                             ; preds = %for.body
  br label %merge, !dbg !231

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !231
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !231
  %d12 = load i64, ptr %d, align 8, !dbg !231
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !231
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !231
  %i15 = load i64, ptr %i, align 8, !dbg !231
  %payload_type16 = load ptr, ptr %payload_type, align 8, !dbg !231
  %v.i64 = ptrtoint ptr %payload_type16 to i64, !dbg !231
  %call17 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx11, i64 %fget14, i64 %call4, i64 %i15, i64 %v.i64), !dbg !231
  br label %for.inc, !dbg !231
}

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @CodegenCtx.register_enum_tag(i64, i64, i64, i64, i64)

declare i64 @EnumDecl.__field_get_name(i64)

define void @codegen_enum_decl(ptr %0, ptr %1) !dbg !232 {
entry:
  %ctx = alloca ptr, align 8, !dbg !231
  store ptr %0, ptr %ctx, align 8, !dbg !231
  %d = alloca ptr, align 8, !dbg !231
  store ptr %1, ptr %d, align 8, !dbg !231
  %d1 = load i64, ptr %d, align 8, !dbg !276
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !276
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !276
  %variants = alloca i64, align 8, !dbg !276
  store i64 %fget, ptr %variants, align 8, !dbg !276
    #dbg_declare(ptr %variants, !234, !DIExpression(), !277)
  %call = call i64 @List.len(i64 %fget), !dbg !278
  %n = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %n, align 8, !dbg !278
    #dbg_declare(ptr %n, !235, !DIExpression(), !279)
  %i = alloca i64, align 8, !dbg !280
  store i64 0, ptr %i, align 8, !dbg !280
  br label %for.cond, !dbg !280

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !280
  %cmp = icmp slt i64 %i2, %call, !dbg !280
  br i1 %cmp, label %for.body, label %for.end, !dbg !280

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !281
  %idx = call i64 @List.__index(i64 %fget, i64 %i3), !dbg !281
  %call4 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !281
  %vname = alloca i64, align 8, !dbg !281
  store i64 %call4, ptr %vname, align 8, !dbg !281
    #dbg_declare(ptr %vname, !236, !DIExpression(), !282)
  %i5 = load i64, ptr %i, align 8, !dbg !283
  %idx6 = call i64 @List.__index(i64 %fget, i64 %i5), !dbg !283
  %call7 = call i64 @VariantDecl.__field_get_types(i64 %idx6), !dbg !283
  %vtypes = alloca i64, align 8, !dbg !283
  store i64 %call7, ptr %vtypes, align 8, !dbg !283
    #dbg_declare(ptr %vtypes, !237, !DIExpression(), !284)
  %payload_type = alloca ptr, align 8, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !285
    #dbg_declare(ptr %payload_type, !238, !DIExpression(), !286)
  %call8 = call i64 @List.len(i64 %call7), !dbg !285
  %gt = icmp sgt i64 %call8, 0, !dbg !285
  %gt.i64 = zext i1 %gt to i64, !dbg !285
  %cond = trunc i64 %gt.i64 to i1, !dbg !285
  br i1 %cond, label %then, label %else, !dbg !285

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !287
  %i.next = add i64 %i.cur, 1, !dbg !287
  store i64 %i.next, ptr %i, align 8, !dbg !287
  br label %for.cond, !dbg !287

for.end:                                          ; preds = %for.cond
  %has_any_payload = alloca i64, align 8, !dbg !288
  store i64 0, ptr %has_any_payload, align 8, !dbg !288
    #dbg_declare(ptr %has_any_payload, !239, !DIExpression(), !289)
  %i18 = alloca i64, align 8, !dbg !290
  store i64 0, ptr %i18, align 8, !dbg !290
  br label %for.cond19, !dbg !290

then:                                             ; preds = %for.body
  %idx9 = call i64 @List.__index(i64 %call7, i64 0), !dbg !287
  %call10 = call i64 @resolve_param_type_name(i64 %idx9), !dbg !287
  store i64 %call10, ptr %payload_type, align 8, !dbg !287
  br label %merge, !dbg !287

else:                                             ; preds = %for.body
  br label %merge, !dbg !287

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !287
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !287
  %d12 = load i64, ptr %d, align 8, !dbg !287
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !287
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !287
  %i15 = load i64, ptr %i, align 8, !dbg !287
  %payload_type16 = load ptr, ptr %payload_type, align 8, !dbg !287
  %v.i64 = ptrtoint ptr %payload_type16 to i64, !dbg !287
  %call17 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx11, i64 %fget14, i64 %call4, i64 %i15, i64 %v.i64), !dbg !287
  br label %for.inc, !dbg !287

for.cond19:                                       ; preds = %for.inc21, %for.end
  %i23 = load i64, ptr %i18, align 8, !dbg !290
  %cmp24 = icmp slt i64 %i23, %call, !dbg !290
  br i1 %cmp24, label %for.body20, label %for.end22, !dbg !290

for.body20:                                       ; preds = %for.cond19
  %i25 = load i64, ptr %i18, align 8, !dbg !291
  %idx26 = call i64 @List.__index(i64 %fget, i64 %i25), !dbg !291
  %call27 = call i64 @VariantDecl.__field_get_types(i64 %idx26), !dbg !291
  %vtypes28 = alloca i64, align 8, !dbg !291
  store i64 %call27, ptr %vtypes28, align 8, !dbg !291
    #dbg_declare(ptr %vtypes28, !240, !DIExpression(), !292)
  %call29 = call i64 @List.len(i64 %call27), !dbg !291
  %gt30 = icmp sgt i64 %call29, 0, !dbg !291
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !291
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !291
  br i1 %cond32, label %then33, label %else34, !dbg !291

for.inc21:                                        ; preds = %merge35
  %i.cur37 = load i64, ptr %i18, align 8, !dbg !293
  %i.next38 = add i64 %i.cur37, 1, !dbg !293
  store i64 %i.next38, ptr %i18, align 8, !dbg !293
  br label %for.cond19, !dbg !293

for.end22:                                        ; preds = %for.cond19
  %call39 = call i64 @abi_is_typed(), !dbg !293
  %ne = icmp ne i64 %call39, 0, !dbg !293
  %ne.i64 = zext i1 %ne to i64, !dbg !293
  %and.l = trunc i64 %ne.i64 to i1, !dbg !293
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !293

then33:                                           ; preds = %for.body20
  store i64 1, ptr %has_any_payload, align 8, !dbg !293
  br label %merge35, !dbg !293

else34:                                           ; preds = %for.body20
  br label %merge35, !dbg !293

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !293
  br label %for.inc21, !dbg !293

and.rhs:                                          ; preds = %for.end22
  %has_any_payload40 = load i64, ptr %has_any_payload, align 8, !dbg !293
  %and.r = trunc i64 %has_any_payload40 to i1, !dbg !293
  br label %and.merge, !dbg !293

and.merge:                                        ; preds = %and.rhs, %for.end22
  %and = phi i64 [ 0, %for.end22 ], [ %has_any_payload40, %and.rhs ], !dbg !293
  %cond41 = trunc i64 %and to i1, !dbg !293
  br i1 %cond41, label %then42, label %else43, !dbg !293

then42:                                           ; preds = %and.merge
  %d45 = load i64, ptr %d, align 8, !dbg !294
  %xm.ptr46 = inttoptr i64 %d45 to ptr, !dbg !294
  %fget47 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr46), !dbg !294
  %a.ptr = inttoptr i64 %fget47 to ptr, !dbg !294
  %call48 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !294
  %r.nat = ptrtoint ptr %call48 to i64, !dbg !294
  %enum_name = alloca i64, align 8, !dbg !294
  store i64 %r.nat, ptr %enum_name, align 8, !dbg !294
    #dbg_declare(ptr %enum_name, !241, !DIExpression(), !295)
  %elem_types = alloca i64, align 8, !dbg !296
  %call49 = call i64 @List.new(), !dbg !296
  store i64 %call49, ptr %elem_types, align 8, !dbg !296
    #dbg_declare(ptr %elem_types, !242, !DIExpression(), !297)
  %elem_types50 = load i64, ptr %elem_types, align 8, !dbg !296
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !296
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !296
  %call54 = call i64 @List.push(i64 %elem_types50, i64 %fget53), !dbg !296
  %elem_types55 = load i64, ptr %elem_types, align 8, !dbg !296
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !296
  %a.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !296
  %call58 = call i64 @codegen_target_ty_size(ptr %a.ptr57), !dbg !296
  %call59 = call i64 @List.push(i64 %elem_types55, i64 %call58), !dbg !296
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !298
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !298
  %fget62 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr61), !dbg !298
  %elem_types63 = load i64, ptr %elem_types, align 8, !dbg !298
  %a.ptr64 = inttoptr i64 %r.nat to ptr, !dbg !298
  %call65 = call i64 @vela_make_named_struct_typed(i64 %fget62, ptr %a.ptr64, i64 %elem_types63, i64 0), !dbg !298
  %enum_ty = alloca i64, align 8, !dbg !298
  store i64 %call65, ptr %enum_ty, align 8, !dbg !298
    #dbg_declare(ptr %enum_ty, !243, !DIExpression(), !299)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !298
  %d67 = load i64, ptr %d, align 8, !dbg !298
  %xm.ptr68 = inttoptr i64 %d67 to ptr, !dbg !298
  %fget69 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr68), !dbg !298
  %call70 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx66, i64 %fget69, i64 %call65), !dbg !298
  %i71 = alloca i64, align 8, !dbg !300
  store i64 0, ptr %i71, align 8, !dbg !300
  br label %for.cond72, !dbg !300

else43:                                           ; preds = %and.merge
  br label %merge44, !dbg !301

merge44:                                          ; preds = %else43
  %i267 = alloca i64, align 8, !dbg !302
  store i64 0, ptr %i267, align 8, !dbg !302
  br label %for.cond268, !dbg !302

for.cond72:                                       ; preds = %for.inc74, %then42
  %i76 = load i64, ptr %i71, align 8, !dbg !300
  %cmp77 = icmp slt i64 %i76, %call, !dbg !300
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !300

for.body73:                                       ; preds = %for.cond72
  %i78 = load i64, ptr %i71, align 8, !dbg !303
  %idx79 = call i64 @List.__index(i64 %fget, i64 %i78), !dbg !303
  %call80 = call i64 @VariantDecl.__field_get_name(i64 %idx79), !dbg !303
  %vname81 = alloca i64, align 8, !dbg !303
  store i64 %call80, ptr %vname81, align 8, !dbg !303
    #dbg_declare(ptr %vname81, !244, !DIExpression(), !304)
  %i82 = load i64, ptr %i71, align 8, !dbg !305
  %idx83 = call i64 @List.__index(i64 %fget, i64 %i82), !dbg !305
  %call84 = call i64 @VariantDecl.__field_get_types(i64 %idx83), !dbg !305
  %vtypes85 = alloca i64, align 8, !dbg !305
  store i64 %call84, ptr %vtypes85, align 8, !dbg !305
    #dbg_declare(ptr %vtypes85, !245, !DIExpression(), !306)
  %d86 = load i64, ptr %d, align 8, !dbg !307
  %xm.ptr87 = inttoptr i64 %d86 to ptr, !dbg !307
  %fget88 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr87), !dbg !307
  %a.ptr89 = inttoptr i64 %fget88 to ptr, !dbg !307
  %a.ptr90 = inttoptr i64 %call80 to ptr, !dbg !307
  %call91 = call ptr @vela_str_concat3(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr %a.ptr90), !dbg !307
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !307
  %ctor_name = alloca i64, align 8, !dbg !307
  store i64 %r.nat92, ptr %ctor_name, align 8, !dbg !307
    #dbg_declare(ptr %ctor_name, !246, !DIExpression(), !308)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !309
  %fget95 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr94), !dbg !309
  %a.ptr96 = inttoptr i64 %r.nat92 to ptr, !dbg !309
  %call97 = call i64 @LLVMGetNamedFunction(i64 %fget95, ptr %a.ptr96), !dbg !309
  %existing = alloca i64, align 8, !dbg !309
  store i64 %call97, ptr %existing, align 8, !dbg !309
    #dbg_declare(ptr %existing, !247, !DIExpression(), !310)
  %ne98 = icmp ne i64 %call97, 0, !dbg !309
  %ne.i6499 = zext i1 %ne98 to i64, !dbg !309
  %cond100 = trunc i64 %ne.i6499 to i1, !dbg !309
  br i1 %cond100, label %then101, label %else102, !dbg !309

for.inc74:                                        ; preds = %merge119
  %i.cur265 = load i64, ptr %i71, align 8, !dbg !311
  %i.next266 = add i64 %i.cur265, 1, !dbg !311
  store i64 %i.next266, ptr %i71, align 8, !dbg !311
  br label %for.cond72, !dbg !311

for.end75:                                        ; preds = %for.cond72
  ret void, !dbg !301

then101:                                          ; preds = %for.body73
  %call104 = call i64 @LLVMCountBasicBlocks(i64 %call97), !dbg !312
  %has_body = alloca i64, align 8, !dbg !312
  store i64 %call104, ptr %has_body, align 8, !dbg !312
    #dbg_declare(ptr %has_body, !248, !DIExpression(), !313)
  %gt105 = icmp sgt i64 %call104, 0, !dbg !312
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !312
  %cond107 = trunc i64 %gt.i64106 to i1, !dbg !312
  br i1 %cond107, label %then108, label %else109, !dbg !312

else102:                                          ; preds = %for.body73
  br label %merge103, !dbg !314

merge103:                                         ; preds = %else102, %merge110
  %ifval112 = phi i64 [ %ifval111, %merge110 ], [ 0, %else102 ], !dbg !314
  %call113 = call i64 @List.len(i64 %call84), !dbg !314
  %gt114 = icmp sgt i64 %call113, 0, !dbg !314
  %gt.i64115 = zext i1 %gt114 to i64, !dbg !314
  %cond116 = trunc i64 %gt.i64115 to i1, !dbg !314
  br i1 %cond116, label %then117, label %else118, !dbg !314

then108:                                          ; preds = %then101
  br label %merge110, !dbg !314

else109:                                          ; preds = %then101
  br label %merge110, !dbg !314

merge110:                                         ; preds = %else109, %then108
  %ifval111 = phi i64 [ 0, %then108 ], [ 0, %else109 ], !dbg !314
  br label %merge103, !dbg !314

then117:                                          ; preds = %merge103
  %param_types = alloca i64, align 8, !dbg !315
  %call120 = call i64 @List.new(), !dbg !315
  store i64 %call120, ptr %param_types, align 8, !dbg !315
    #dbg_declare(ptr %param_types, !249, !DIExpression(), !316)
  %param_types121 = load i64, ptr %param_types, align 8, !dbg !315
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !315
  %a.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !315
  %call124 = call i64 @codegen_target_ty_size(ptr %a.ptr123), !dbg !315
  %call125 = call i64 @List.push(i64 %param_types121, i64 %call124), !dbg !315
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !317
  %fget128 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr127), !dbg !317
  %param_types129 = load i64, ptr %param_types, align 8, !dbg !317
  %call130 = call i64 @vela_make_fn_type_typed(i64 %fget128, i64 %param_types129, i64 0), !dbg !317
  %fn_ty = alloca i64, align 8, !dbg !317
  store i64 %call130, ptr %fn_ty, align 8, !dbg !317
    #dbg_declare(ptr %fn_ty, !250, !DIExpression(), !318)
  %fn_val = alloca i64, align 8, !dbg !319
  store i64 %call97, ptr %fn_val, align 8, !dbg !319
    #dbg_declare(ptr %fn_val, !251, !DIExpression(), !320)
  %fn_val131 = load i64, ptr %fn_val, align 8, !dbg !319
  %eq = icmp eq i64 %fn_val131, 0, !dbg !319
  %eq.i64 = zext i1 %eq to i64, !dbg !319
  %cond132 = trunc i64 %eq.i64 to i1, !dbg !319
  br i1 %cond132, label %then133, label %else134, !dbg !319

else118:                                          ; preds = %merge103
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !321
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !321
  %fget198 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr197), !dbg !321
  %call199 = call i64 @LLVMFunctionType(i64 %fget198, i64 0, i64 0, i64 0), !dbg !321
  %fn_ty200 = alloca i64, align 8, !dbg !321
  store i64 %call199, ptr %fn_ty200, align 8, !dbg !321
    #dbg_declare(ptr %fn_ty200, !259, !DIExpression(), !322)
  %fn_val201 = alloca i64, align 8, !dbg !323
  store i64 %call97, ptr %fn_val201, align 8, !dbg !323
    #dbg_declare(ptr %fn_val201, !260, !DIExpression(), !324)
  %fn_val202 = load i64, ptr %fn_val201, align 8, !dbg !323
  %eq203 = icmp eq i64 %fn_val202, 0, !dbg !323
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !323
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !323
  br i1 %cond205, label %then206, label %else207, !dbg !323

merge119:                                         ; preds = %merge259, %merge191
  %ifval264 = phi i64 [ %ifval195, %merge191 ], [ %ifval263, %merge259 ], !dbg !311
  br label %for.inc74, !dbg !311

then133:                                          ; preds = %then117
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !325
  %fget138 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr137), !dbg !325
  %a.ptr139 = inttoptr i64 %r.nat92 to ptr, !dbg !325
  %call140 = call i64 @LLVMAddFunction(i64 %fget138, ptr %a.ptr139, i64 %call130), !dbg !325
  store i64 %call140, ptr %fn_val, align 8, !dbg !325
  br label %merge135, !dbg !325

else134:                                          ; preds = %then117
  br label %merge135, !dbg !325

merge135:                                         ; preds = %else134, %then133
  %ifval141 = phi i64 [ %call140, %then133 ], [ 0, %else134 ], !dbg !325
  %fn_val142 = load i64, ptr %fn_val, align 8, !dbg !325
  call void @LLVMSetLinkage(i64 %fn_val142, i64 10), !dbg !325
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !326
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !326
  %fget145 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr144), !dbg !326
  %fn_val146 = load i64, ptr %fn_val, align 8, !dbg !326
  %call147 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget145, i64 %fn_val146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !326
  %bb = alloca i64, align 8, !dbg !326
  store i64 %call147, ptr %bb, align 8, !dbg !326
    #dbg_declare(ptr %bb, !252, !DIExpression(), !327)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !328
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !328
  %fget150 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr149), !dbg !328
  %call151 = call i64 @LLVMGetInsertBlock(i64 %fget150), !dbg !328
  %prev_bb = alloca i64, align 8, !dbg !328
  store i64 %call151, ptr %prev_bb, align 8, !dbg !328
    #dbg_declare(ptr %prev_bb, !253, !DIExpression(), !329)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !328
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !328
  %fget154 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr153), !dbg !328
  call void @LLVMPositionBuilderAtEnd(i64 %fget154, i64 %call147), !dbg !328
  %fn_val155 = load i64, ptr %fn_val, align 8, !dbg !330
  %call156 = call i64 @LLVMGetParam(i64 %fn_val155, i64 0), !dbg !330
  %payload_param = alloca i64, align 8, !dbg !330
  store i64 %call156, ptr %payload_param, align 8, !dbg !330
    #dbg_declare(ptr %payload_param, !254, !DIExpression(), !331)
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !332
  %xm.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !332
  %fget159 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr158), !dbg !332
  %call160 = call i64 @LLVMBuildMalloc(i64 %fget159, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !332
  %mem = alloca i64, align 8, !dbg !332
  store i64 %call160, ptr %mem, align 8, !dbg !332
    #dbg_declare(ptr %mem, !255, !DIExpression(), !333)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !334
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !334
  %fget163 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr162), !dbg !334
  %call164 = call i64 @vela_build_struct_gep(i64 %fget163, i64 %call65, i64 %call160, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %tag_gep = alloca i64, align 8, !dbg !334
  store i64 %call164, ptr %tag_gep, align 8, !dbg !334
    #dbg_declare(ptr %tag_gep, !256, !DIExpression(), !335)
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !336
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !336
  %fget167 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr166), !dbg !336
  %i168 = load i64, ptr %i71, align 8, !dbg !336
  %call169 = call i64 @LLVMConstInt(i64 %fget167, i64 %i168, i64 0), !dbg !336
  %tag_val = alloca i64, align 8, !dbg !336
  store i64 %call169, ptr %tag_val, align 8, !dbg !336
    #dbg_declare(ptr %tag_val, !257, !DIExpression(), !337)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !336
  %xm.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !336
  %fget172 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr171), !dbg !336
  %call173 = call i64 @LLVMBuildStore(i64 %fget172, i64 %call169, i64 %call164), !dbg !336
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !338
  %fget176 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr175), !dbg !338
  %call177 = call i64 @vela_build_struct_gep(i64 %fget176, i64 %call65, i64 %call160, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !338
  %pay_gep = alloca i64, align 8, !dbg !338
  store i64 %call177, ptr %pay_gep, align 8, !dbg !338
    #dbg_declare(ptr %pay_gep, !258, !DIExpression(), !339)
  %ctx178 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr179 = inttoptr i64 %ctx178 to ptr, !dbg !338
  %fget180 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr179), !dbg !338
  %call181 = call i64 @LLVMBuildStore(i64 %fget180, i64 %call156, i64 %call177), !dbg !338
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !338
  %fget184 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr183), !dbg !338
  %call185 = call i64 @LLVMBuildRet(i64 %fget184, i64 %call160), !dbg !338
  %ne186 = icmp ne i64 %call151, 0, !dbg !338
  %ne.i64187 = zext i1 %ne186 to i64, !dbg !338
  %cond188 = trunc i64 %ne.i64187 to i1, !dbg !338
  br i1 %cond188, label %then189, label %else190, !dbg !338

then189:                                          ; preds = %merge135
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !338
  %xm.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !338
  %fget194 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr193), !dbg !338
  call void @LLVMPositionBuilderAtEnd(i64 %fget194, i64 %call151), !dbg !338
  br label %merge191, !dbg !338

else190:                                          ; preds = %merge135
  br label %merge191, !dbg !338

merge191:                                         ; preds = %else190, %then189
  %ifval195 = phi i64 [ 0, %then189 ], [ 0, %else190 ], !dbg !338
  br label %merge119, !dbg !338

then206:                                          ; preds = %else118
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !340
  %fget211 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr210), !dbg !340
  %a.ptr212 = inttoptr i64 %r.nat92 to ptr, !dbg !340
  %call213 = call i64 @LLVMAddFunction(i64 %fget211, ptr %a.ptr212, i64 %call199), !dbg !340
  store i64 %call213, ptr %fn_val201, align 8, !dbg !340
  br label %merge208, !dbg !340

else207:                                          ; preds = %else118
  br label %merge208, !dbg !340

merge208:                                         ; preds = %else207, %then206
  %ifval214 = phi i64 [ %call213, %then206 ], [ 0, %else207 ], !dbg !340
  %fn_val215 = load i64, ptr %fn_val201, align 8, !dbg !340
  call void @LLVMSetLinkage(i64 %fn_val215, i64 10), !dbg !340
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !341
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !341
  %fget218 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr217), !dbg !341
  %fn_val219 = load i64, ptr %fn_val201, align 8, !dbg !341
  %call220 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget218, i64 %fn_val219, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !341
  %bb221 = alloca i64, align 8, !dbg !341
  store i64 %call220, ptr %bb221, align 8, !dbg !341
    #dbg_declare(ptr %bb221, !261, !DIExpression(), !342)
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !343
  %xm.ptr223 = inttoptr i64 %ctx222 to ptr, !dbg !343
  %fget224 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr223), !dbg !343
  %call225 = call i64 @LLVMGetInsertBlock(i64 %fget224), !dbg !343
  %prev_bb226 = alloca i64, align 8, !dbg !343
  store i64 %call225, ptr %prev_bb226, align 8, !dbg !343
    #dbg_declare(ptr %prev_bb226, !262, !DIExpression(), !344)
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !343
  %xm.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !343
  %fget229 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr228), !dbg !343
  call void @LLVMPositionBuilderAtEnd(i64 %fget229, i64 %call220), !dbg !343
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !345
  %fget232 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr231), !dbg !345
  %call233 = call i64 @LLVMBuildMalloc(i64 %fget232, i64 %call65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %mem234 = alloca i64, align 8, !dbg !345
  store i64 %call233, ptr %mem234, align 8, !dbg !345
    #dbg_declare(ptr %mem234, !263, !DIExpression(), !346)
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !347
  %fget237 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr236), !dbg !347
  %call238 = call i64 @vela_build_struct_gep(i64 %fget237, i64 %call65, i64 %call233, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %tag_gep239 = alloca i64, align 8, !dbg !347
  store i64 %call238, ptr %tag_gep239, align 8, !dbg !347
    #dbg_declare(ptr %tag_gep239, !264, !DIExpression(), !348)
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !311
  %fget242 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr241), !dbg !311
  %i243 = load i64, ptr %i71, align 8, !dbg !311
  %call244 = call i64 @LLVMConstInt(i64 %fget242, i64 %i243, i64 0), !dbg !311
  %tag_val245 = alloca i64, align 8, !dbg !311
  store i64 %call244, ptr %tag_val245, align 8, !dbg !311
    #dbg_declare(ptr %tag_val245, !265, !DIExpression(), !349)
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !311
  %fget248 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr247), !dbg !311
  %call249 = call i64 @LLVMBuildStore(i64 %fget248, i64 %call244, i64 %call238), !dbg !311
  %ctx250 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr251 = inttoptr i64 %ctx250 to ptr, !dbg !311
  %fget252 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr251), !dbg !311
  %call253 = call i64 @LLVMBuildRet(i64 %fget252, i64 %call233), !dbg !311
  %ne254 = icmp ne i64 %call225, 0, !dbg !311
  %ne.i64255 = zext i1 %ne254 to i64, !dbg !311
  %cond256 = trunc i64 %ne.i64255 to i1, !dbg !311
  br i1 %cond256, label %then257, label %else258, !dbg !311

then257:                                          ; preds = %merge208
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !311
  %fget262 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr261), !dbg !311
  call void @LLVMPositionBuilderAtEnd(i64 %fget262, i64 %call225), !dbg !311
  br label %merge259, !dbg !311

else258:                                          ; preds = %merge208
  br label %merge259, !dbg !311

merge259:                                         ; preds = %else258, %then257
  %ifval263 = phi i64 [ 0, %then257 ], [ 0, %else258 ], !dbg !311
  br label %merge119, !dbg !311

for.cond268:                                      ; preds = %for.inc270, %merge44
  %i272 = load i64, ptr %i267, align 8, !dbg !302
  %cmp273 = icmp slt i64 %i272, %call, !dbg !302
  br i1 %cmp273, label %for.body269, label %for.end271, !dbg !302

for.body269:                                      ; preds = %for.cond268
  %i274 = load i64, ptr %i267, align 8, !dbg !350
  %idx275 = call i64 @List.__index(i64 %fget, i64 %i274), !dbg !350
  %call276 = call i64 @VariantDecl.__field_get_name(i64 %idx275), !dbg !350
  %vname277 = alloca i64, align 8, !dbg !350
  store i64 %call276, ptr %vname277, align 8, !dbg !350
    #dbg_declare(ptr %vname277, !266, !DIExpression(), !351)
  %d278 = load i64, ptr %d, align 8, !dbg !352
  %xm.ptr279 = inttoptr i64 %d278 to ptr, !dbg !352
  %fget280 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr279), !dbg !352
  %a.ptr281 = inttoptr i64 %fget280 to ptr, !dbg !352
  %a.ptr282 = inttoptr i64 %call276 to ptr, !dbg !352
  %call283 = call ptr @vela_str_concat3(ptr %a.ptr281, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr282), !dbg !352
  %r.nat284 = ptrtoint ptr %call283 to i64, !dbg !352
  %ctor_name285 = alloca i64, align 8, !dbg !352
  store i64 %r.nat284, ptr %ctor_name285, align 8, !dbg !352
    #dbg_declare(ptr %ctor_name285, !267, !DIExpression(), !353)
  %ctx286 = load i64, ptr %ctx, align 8, !dbg !354
  %xm.ptr287 = inttoptr i64 %ctx286 to ptr, !dbg !354
  %fget288 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr287), !dbg !354
  %a.ptr289 = inttoptr i64 %r.nat284 to ptr, !dbg !354
  %call290 = call i64 @LLVMGetNamedFunction(i64 %fget288, ptr %a.ptr289), !dbg !354
  %existing291 = alloca i64, align 8, !dbg !354
  store i64 %call290, ptr %existing291, align 8, !dbg !354
    #dbg_declare(ptr %existing291, !268, !DIExpression(), !355)
  %ne292 = icmp ne i64 %call290, 0, !dbg !354
  %ne.i64293 = zext i1 %ne292 to i64, !dbg !354
  %cond294 = trunc i64 %ne.i64293 to i1, !dbg !354
  br i1 %cond294, label %then295, label %else296, !dbg !354

for.inc270:                                       ; preds = %merge297
  %i.cur354 = load i64, ptr %i267, align 8, !dbg !356
  %i.next355 = add i64 %i.cur354, 1, !dbg !356
  store i64 %i.next355, ptr %i267, align 8, !dbg !356
  br label %for.cond268, !dbg !356

for.end271:                                       ; preds = %for.cond268
  ret void, !dbg !356

then295:                                          ; preds = %for.body269
  %call298 = call i64 @LLVMCountBasicBlocks(i64 %call290), !dbg !357
  %has_body299 = alloca i64, align 8, !dbg !357
  store i64 %call298, ptr %has_body299, align 8, !dbg !357
    #dbg_declare(ptr %has_body299, !269, !DIExpression(), !358)
  %gt300 = icmp sgt i64 %call298, 0, !dbg !357
  %gt.i64301 = zext i1 %gt300 to i64, !dbg !357
  %cond302 = trunc i64 %gt.i64301 to i1, !dbg !357
  br i1 %cond302, label %then303, label %else304, !dbg !357

else296:                                          ; preds = %for.body269
  br label %merge297, !dbg !359

merge297:                                         ; preds = %else296, %merge305
  %ifval324 = phi i64 [ 0, %merge305 ], [ 0, %else296 ], !dbg !359
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !360
  %a.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !360
  %call327 = call i64 @codegen_target_ty_size(ptr %a.ptr326), !dbg !360
  %call328 = call i64 @LLVMFunctionType(i64 %call327, i64 0, i64 0, i64 0), !dbg !360
  %fn_ty329 = alloca i64, align 8, !dbg !360
  store i64 %call328, ptr %fn_ty329, align 8, !dbg !360
    #dbg_declare(ptr %fn_ty329, !272, !DIExpression(), !361)
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr331 = inttoptr i64 %ctx330 to ptr, !dbg !362
  %fget332 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr331), !dbg !362
  %a.ptr333 = inttoptr i64 %r.nat284 to ptr, !dbg !362
  %call334 = call i64 @LLVMAddFunction(i64 %fget332, ptr %a.ptr333, i64 %call328), !dbg !362
  %fn_val335 = alloca i64, align 8, !dbg !362
  store i64 %call334, ptr %fn_val335, align 8, !dbg !362
    #dbg_declare(ptr %fn_val335, !273, !DIExpression(), !363)
  call void @LLVMSetLinkage(i64 %call334, i64 10), !dbg !362
  %ctx336 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr337 = inttoptr i64 %ctx336 to ptr, !dbg !364
  %fget338 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr337), !dbg !364
  %call339 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget338, i64 %call334, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %bb340 = alloca i64, align 8, !dbg !364
  store i64 %call339, ptr %bb340, align 8, !dbg !364
    #dbg_declare(ptr %bb340, !274, !DIExpression(), !365)
  %ctx341 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr342 = inttoptr i64 %ctx341 to ptr, !dbg !364
  %fget343 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr342), !dbg !364
  call void @LLVMPositionBuilderAtEnd(i64 %fget343, i64 %call339), !dbg !364
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !356
  %a.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !356
  %call346 = call i64 @codegen_target_ty_size(ptr %a.ptr345), !dbg !356
  %i347 = load i64, ptr %i267, align 8, !dbg !356
  %call348 = call i64 @LLVMConstInt(i64 %call346, i64 %i347, i64 0), !dbg !356
  %tag349 = alloca i64, align 8, !dbg !356
  store i64 %call348, ptr %tag349, align 8, !dbg !356
    #dbg_declare(ptr %tag349, !275, !DIExpression(), !366)
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !356
  %xm.ptr351 = inttoptr i64 %ctx350 to ptr, !dbg !356
  %fget352 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr351), !dbg !356
  %call353 = call i64 @LLVMBuildRet(i64 %fget352, i64 %call348), !dbg !356
  br label %for.inc270, !dbg !356

then303:                                          ; preds = %then295
  br label %merge305, !dbg !367

else304:                                          ; preds = %then295
  br label %merge305, !dbg !367

merge305:                                         ; preds = %else304, %then303
  %ifval306 = phi i64 [ 0, %then303 ], [ 0, %else304 ], !dbg !367
  call void @LLVMSetLinkage(i64 %call290, i64 10), !dbg !367
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !368
  %xm.ptr308 = inttoptr i64 %ctx307 to ptr, !dbg !368
  %fget309 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr308), !dbg !368
  %call310 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget309, i64 %call290, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %bb311 = alloca i64, align 8, !dbg !368
  store i64 %call310, ptr %bb311, align 8, !dbg !368
    #dbg_declare(ptr %bb311, !270, !DIExpression(), !369)
  %ctx312 = load i64, ptr %ctx, align 8, !dbg !368
  %xm.ptr313 = inttoptr i64 %ctx312 to ptr, !dbg !368
  %fget314 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr313), !dbg !368
  call void @LLVMPositionBuilderAtEnd(i64 %fget314, i64 %call310), !dbg !368
  %ctx315 = load i64, ptr %ctx, align 8, !dbg !370
  %a.ptr316 = inttoptr i64 %ctx315 to ptr, !dbg !370
  %call317 = call i64 @codegen_target_ty_size(ptr %a.ptr316), !dbg !370
  %i318 = load i64, ptr %i267, align 8, !dbg !370
  %call319 = call i64 @LLVMConstInt(i64 %call317, i64 %i318, i64 0), !dbg !370
  %tag = alloca i64, align 8, !dbg !370
  store i64 %call319, ptr %tag, align 8, !dbg !370
    #dbg_declare(ptr %tag, !271, !DIExpression(), !371)
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !370
  %xm.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !370
  %fget322 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr321), !dbg !370
  %call323 = call i64 @LLVMBuildRet(i64 %fget322, i64 %call319), !dbg !370
  br label %merge297, !dbg !359
}

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_struct_decl", linkageName: "codegen_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16}
!6 = !DILocalVariable(name: "field_count", scope: !2, file: !1, line: 88, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 91, type: !7)
!9 = !DILocalVariable(name: "fte", scope: !2, file: !1, line: 92, type: !7)
!10 = !DILocalVariable(name: "ftype_name", scope: !2, file: !1, line: 93, type: !7)
!11 = !DILocalVariable(name: "fld_elem_t", scope: !2, file: !1, line: 96, type: !7)
!12 = !DILocalVariable(name: "struct_ty", scope: !2, file: !1, line: 104, type: !7)
!13 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 110, type: !7)
!14 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 116, type: !7)
!15 = !DILocalVariable(name: "method_count", scope: !2, file: !1, line: 124, type: !7)
!16 = !DILocalVariable(name: "method", scope: !2, file: !1, line: 128, type: !7)
!17 = !DILocation(line: 88, column: 5, scope: !2)
!18 = !DILocation(line: 88, scope: !2)
!19 = !DILocation(line: 90, column: 5, scope: !2)
!20 = !DILocation(line: 91, column: 9, scope: !2)
!21 = !DILocation(line: 91, scope: !2)
!22 = !DILocation(line: 92, column: 9, scope: !2)
!23 = !DILocation(line: 92, scope: !2)
!24 = !DILocation(line: 93, column: 9, scope: !2)
!25 = !DILocation(line: 93, scope: !2)
!26 = !DILocation(line: 96, column: 9, scope: !2)
!27 = !DILocation(line: 96, scope: !2)
!28 = !DILocation(line: 104, column: 9, scope: !2)
!29 = !DILocation(line: 104, scope: !2)
!30 = !DILocation(line: 116, column: 17, scope: !2)
!31 = !DILocation(line: 124, column: 5, scope: !2)
!32 = !DILocation(line: 124, scope: !2)
!33 = !DILocation(line: 109, column: 13, scope: !2)
!34 = !DILocation(line: 115, column: 13, scope: !2)
!35 = !DILocation(line: 110, column: 17, scope: !2)
!36 = !DILocation(line: 110, scope: !2)
!37 = !DILocation(line: 116, scope: !2)
!38 = !DILocation(line: 126, column: 31, scope: !2)
!39 = !DILocation(line: 127, column: 9, scope: !2)
!40 = !DILocation(line: 131, column: 31, scope: !2)
!41 = !DILocation(line: 128, column: 13, scope: !2)
!42 = !DILocation(line: 128, scope: !2)
!43 = distinct !DISubprogram(name: "emit_field_getter_typed", linkageName: "emit_field_getter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59}
!45 = !DILocalVariable(name: "getter_name", scope: !43, file: !1, line: 155, type: !7)
!46 = !DILocalVariable(name: "existing", scope: !43, file: !1, line: 156, type: !7)
!47 = !DILocalVariable(name: "bb", scope: !43, file: !1, line: 163, type: !7)
!48 = !DILocalVariable(name: "prev_bb", scope: !43, file: !1, line: 164, type: !7)
!49 = !DILocalVariable(name: "self_raw", scope: !43, file: !1, line: 166, type: !7)
!50 = !DILocalVariable(name: "self_ptr", scope: !43, file: !1, line: 168, type: !7)
!51 = !DILocalVariable(name: "gep", scope: !43, file: !1, line: 169, type: !7)
!52 = !DILocalVariable(name: "val", scope: !43, file: !1, line: 170, type: !7)
!53 = !DILocalVariable(name: "fn_ty", scope: !43, file: !1, line: 176, type: !7)
!54 = !DILocalVariable(name: "fn_val", scope: !43, file: !1, line: 177, type: !7)
!55 = !DILocalVariable(name: "bb", scope: !43, file: !1, line: 179, type: !7)
!56 = !DILocalVariable(name: "prev_bb", scope: !43, file: !1, line: 180, type: !7)
!57 = !DILocalVariable(name: "self_val", scope: !43, file: !1, line: 182, type: !7)
!58 = !DILocalVariable(name: "gep", scope: !43, file: !1, line: 184, type: !7)
!59 = !DILocalVariable(name: "val", scope: !43, file: !1, line: 185, type: !7)
!60 = !DILocation(line: 148, column: 5, scope: !61)
!61 = distinct !DISubprogram(name: "emit_field_getter", linkageName: "emit_field_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65, !66, !67, !68, !69, !70, !71}
!63 = !DILocalVariable(name: "getter_name", scope: !61, file: !1, line: 137, type: !7)
!64 = !DILocalVariable(name: "fn_ty", scope: !61, file: !1, line: 139, type: !7)
!65 = !DILocalVariable(name: "fn_val", scope: !61, file: !1, line: 140, type: !7)
!66 = !DILocalVariable(name: "bb", scope: !61, file: !1, line: 142, type: !7)
!67 = !DILocalVariable(name: "prev_bb", scope: !61, file: !1, line: 143, type: !7)
!68 = !DILocalVariable(name: "self_val", scope: !61, file: !1, line: 145, type: !7)
!69 = !DILocalVariable(name: "ptr", scope: !61, file: !1, line: 146, type: !7)
!70 = !DILocalVariable(name: "gep", scope: !61, file: !1, line: 147, type: !7)
!71 = !DILocalVariable(name: "val", scope: !61, file: !1, line: 148, type: !7)
!72 = !DILocation(line: 155, column: 5, scope: !43)
!73 = !DILocation(line: 155, scope: !43)
!74 = !DILocation(line: 156, column: 5, scope: !43)
!75 = !DILocation(line: 156, scope: !43)
!76 = !DILocation(line: 173, column: 9, scope: !43)
!77 = !DILocation(line: 176, column: 5, scope: !43)
!78 = !DILocation(line: 176, scope: !43)
!79 = !DILocation(line: 177, column: 5, scope: !43)
!80 = !DILocation(line: 177, scope: !43)
!81 = !DILocation(line: 179, column: 5, scope: !43)
!82 = !DILocation(line: 179, scope: !43)
!83 = !DILocation(line: 180, column: 5, scope: !43)
!84 = !DILocation(line: 180, scope: !43)
!85 = !DILocation(line: 182, column: 5, scope: !43)
!86 = !DILocation(line: 182, scope: !43)
!87 = !DILocation(line: 184, column: 5, scope: !43)
!88 = !DILocation(line: 184, scope: !43)
!89 = !DILocation(line: 185, column: 5, scope: !43)
!90 = !DILocation(line: 185, scope: !43)
!91 = !DILocation(line: 162, column: 50, scope: !43)
!92 = !DILocation(line: 163, column: 9, scope: !43)
!93 = !DILocation(line: 163, scope: !43)
!94 = !DILocation(line: 164, column: 9, scope: !43)
!95 = !DILocation(line: 164, scope: !43)
!96 = !DILocation(line: 166, column: 9, scope: !43)
!97 = !DILocation(line: 166, scope: !43)
!98 = !DILocation(line: 168, column: 9, scope: !43)
!99 = !DILocation(line: 168, scope: !43)
!100 = !DILocation(line: 169, column: 9, scope: !43)
!101 = !DILocation(line: 169, scope: !43)
!102 = !DILocation(line: 170, column: 9, scope: !43)
!103 = !DILocation(line: 170, scope: !43)
!104 = distinct !DISubprogram(name: "emit_field_setter_typed", linkageName: "emit_field_setter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123}
!106 = !DILocalVariable(name: "setter_name", scope: !104, file: !1, line: 213, type: !7)
!107 = !DILocalVariable(name: "existing", scope: !104, file: !1, line: 214, type: !7)
!108 = !DILocalVariable(name: "bb", scope: !104, file: !1, line: 218, type: !7)
!109 = !DILocalVariable(name: "prev_bb", scope: !104, file: !1, line: 219, type: !7)
!110 = !DILocalVariable(name: "self_raw", scope: !104, file: !1, line: 221, type: !7)
!111 = !DILocalVariable(name: "new_val", scope: !104, file: !1, line: 222, type: !7)
!112 = !DILocalVariable(name: "self_ptr", scope: !104, file: !1, line: 223, type: !7)
!113 = !DILocalVariable(name: "gep", scope: !104, file: !1, line: 224, type: !7)
!114 = !DILocalVariable(name: "zero", scope: !104, file: !1, line: 226, type: !7)
!115 = !DILocalVariable(name: "param_types", scope: !104, file: !1, line: 232, type: !7)
!116 = !DILocalVariable(name: "fn_ty", scope: !104, file: !1, line: 235, type: !7)
!117 = !DILocalVariable(name: "fn_val", scope: !104, file: !1, line: 236, type: !7)
!118 = !DILocalVariable(name: "bb", scope: !104, file: !1, line: 238, type: !7)
!119 = !DILocalVariable(name: "prev_bb", scope: !104, file: !1, line: 239, type: !7)
!120 = !DILocalVariable(name: "self_val", scope: !104, file: !1, line: 241, type: !7)
!121 = !DILocalVariable(name: "new_val", scope: !104, file: !1, line: 242, type: !7)
!122 = !DILocalVariable(name: "gep", scope: !104, file: !1, line: 243, type: !7)
!123 = !DILocalVariable(name: "zero", scope: !104, file: !1, line: 245, type: !7)
!124 = !DILocation(line: 206, column: 5, scope: !125)
!125 = distinct !DISubprogram(name: "emit_field_setter", linkageName: "emit_field_setter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131, !132, !133, !134, !135, !136}
!127 = !DILocalVariable(name: "setter_name", scope: !125, file: !1, line: 192, type: !7)
!128 = !DILocalVariable(name: "fn_ty", scope: !125, file: !1, line: 194, type: !7)
!129 = !DILocalVariable(name: "fn_val", scope: !125, file: !1, line: 195, type: !7)
!130 = !DILocalVariable(name: "bb", scope: !125, file: !1, line: 197, type: !7)
!131 = !DILocalVariable(name: "prev_bb", scope: !125, file: !1, line: 198, type: !7)
!132 = !DILocalVariable(name: "self_val", scope: !125, file: !1, line: 200, type: !7)
!133 = !DILocalVariable(name: "new_val", scope: !125, file: !1, line: 201, type: !7)
!134 = !DILocalVariable(name: "ptr", scope: !125, file: !1, line: 202, type: !7)
!135 = !DILocalVariable(name: "gep", scope: !125, file: !1, line: 203, type: !7)
!136 = !DILocalVariable(name: "zero", scope: !125, file: !1, line: 206, type: !7)
!137 = !DILocation(line: 213, column: 5, scope: !104)
!138 = !DILocation(line: 213, scope: !104)
!139 = !DILocation(line: 214, column: 5, scope: !104)
!140 = !DILocation(line: 214, scope: !104)
!141 = !DILocation(line: 229, column: 9, scope: !104)
!142 = !DILocation(line: 232, column: 5, scope: !104)
!143 = !DILocation(line: 232, scope: !104)
!144 = !DILocation(line: 235, column: 5, scope: !104)
!145 = !DILocation(line: 235, scope: !104)
!146 = !DILocation(line: 236, column: 5, scope: !104)
!147 = !DILocation(line: 236, scope: !104)
!148 = !DILocation(line: 238, column: 5, scope: !104)
!149 = !DILocation(line: 238, scope: !104)
!150 = !DILocation(line: 239, column: 5, scope: !104)
!151 = !DILocation(line: 239, scope: !104)
!152 = !DILocation(line: 241, column: 5, scope: !104)
!153 = !DILocation(line: 241, scope: !104)
!154 = !DILocation(line: 242, column: 5, scope: !104)
!155 = !DILocation(line: 242, scope: !104)
!156 = !DILocation(line: 243, column: 5, scope: !104)
!157 = !DILocation(line: 243, scope: !104)
!158 = !DILocation(line: 245, column: 5, scope: !104)
!159 = !DILocation(line: 245, scope: !104)
!160 = !DILocation(line: 216, column: 50, scope: !104)
!161 = !DILocation(line: 218, column: 9, scope: !104)
!162 = !DILocation(line: 218, scope: !104)
!163 = !DILocation(line: 219, column: 9, scope: !104)
!164 = !DILocation(line: 219, scope: !104)
!165 = !DILocation(line: 221, column: 9, scope: !104)
!166 = !DILocation(line: 221, scope: !104)
!167 = !DILocation(line: 222, column: 9, scope: !104)
!168 = !DILocation(line: 222, scope: !104)
!169 = !DILocation(line: 223, column: 9, scope: !104)
!170 = !DILocation(line: 223, scope: !104)
!171 = !DILocation(line: 224, column: 9, scope: !104)
!172 = !DILocation(line: 224, scope: !104)
!173 = !DILocation(line: 226, column: 9, scope: !104)
!174 = !DILocation(line: 226, scope: !104)
!175 = !DILocation(line: 137, column: 5, scope: !61)
!176 = !DILocation(line: 137, scope: !61)
!177 = !DILocation(line: 138, column: 61, scope: !61)
!178 = !DILocation(line: 139, column: 5, scope: !61)
!179 = !DILocation(line: 139, scope: !61)
!180 = !DILocation(line: 140, column: 5, scope: !61)
!181 = !DILocation(line: 140, scope: !61)
!182 = !DILocation(line: 142, column: 5, scope: !61)
!183 = !DILocation(line: 142, scope: !61)
!184 = !DILocation(line: 143, column: 5, scope: !61)
!185 = !DILocation(line: 143, scope: !61)
!186 = !DILocation(line: 145, column: 5, scope: !61)
!187 = !DILocation(line: 145, scope: !61)
!188 = !DILocation(line: 146, column: 5, scope: !61)
!189 = !DILocation(line: 146, scope: !61)
!190 = !DILocation(line: 147, column: 5, scope: !61)
!191 = !DILocation(line: 147, scope: !61)
!192 = !DILocation(line: 148, scope: !61)
!193 = !DILocation(line: 192, column: 5, scope: !125)
!194 = !DILocation(line: 192, scope: !125)
!195 = !DILocation(line: 193, column: 61, scope: !125)
!196 = !DILocation(line: 194, column: 5, scope: !125)
!197 = !DILocation(line: 194, scope: !125)
!198 = !DILocation(line: 195, column: 5, scope: !125)
!199 = !DILocation(line: 195, scope: !125)
!200 = !DILocation(line: 197, column: 5, scope: !125)
!201 = !DILocation(line: 197, scope: !125)
!202 = !DILocation(line: 198, column: 5, scope: !125)
!203 = !DILocation(line: 198, scope: !125)
!204 = !DILocation(line: 200, column: 5, scope: !125)
!205 = !DILocation(line: 200, scope: !125)
!206 = !DILocation(line: 201, column: 5, scope: !125)
!207 = !DILocation(line: 201, scope: !125)
!208 = !DILocation(line: 202, column: 5, scope: !125)
!209 = !DILocation(line: 202, scope: !125)
!210 = !DILocation(line: 203, column: 5, scope: !125)
!211 = !DILocation(line: 203, scope: !125)
!212 = !DILocation(line: 206, scope: !125)
!213 = distinct !DISubprogram(name: "pre_register_enum", linkageName: "pre_register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219}
!215 = !DILocalVariable(name: "variants", scope: !213, file: !1, line: 257, type: !7)
!216 = !DILocalVariable(name: "n", scope: !213, file: !1, line: 258, type: !7)
!217 = !DILocalVariable(name: "vname", scope: !213, file: !1, line: 260, type: !7)
!218 = !DILocalVariable(name: "vtypes", scope: !213, file: !1, line: 261, type: !7)
!219 = !DILocalVariable(name: "payload_type", scope: !213, file: !1, line: 262, type: !7)
!220 = !DILocation(line: 257, column: 5, scope: !213)
!221 = !DILocation(line: 257, scope: !213)
!222 = !DILocation(line: 258, column: 5, scope: !213)
!223 = !DILocation(line: 258, scope: !213)
!224 = !DILocation(line: 259, column: 5, scope: !213)
!225 = !DILocation(line: 260, column: 9, scope: !213)
!226 = !DILocation(line: 260, scope: !213)
!227 = !DILocation(line: 261, column: 9, scope: !213)
!228 = !DILocation(line: 261, scope: !213)
!229 = !DILocation(line: 262, column: 9, scope: !213)
!230 = !DILocation(line: 262, scope: !213)
!231 = !DILocation(line: 264, column: 26, scope: !213)
!232 = distinct !DISubprogram(name: "codegen_enum_decl", linkageName: "codegen_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !233)
!233 = !{!234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275}
!234 = !DILocalVariable(name: "variants", scope: !232, file: !1, line: 272, type: !7)
!235 = !DILocalVariable(name: "n", scope: !232, file: !1, line: 273, type: !7)
!236 = !DILocalVariable(name: "vname", scope: !232, file: !1, line: 275, type: !7)
!237 = !DILocalVariable(name: "vtypes", scope: !232, file: !1, line: 276, type: !7)
!238 = !DILocalVariable(name: "payload_type", scope: !232, file: !1, line: 277, type: !7)
!239 = !DILocalVariable(name: "has_any_payload", scope: !232, file: !1, line: 285, type: !7)
!240 = !DILocalVariable(name: "vtypes", scope: !232, file: !1, line: 287, type: !7)
!241 = !DILocalVariable(name: "enum_name", scope: !232, file: !1, line: 296, type: !7)
!242 = !DILocalVariable(name: "elem_types", scope: !232, file: !1, line: 297, type: !7)
!243 = !DILocalVariable(name: "enum_ty", scope: !232, file: !1, line: 300, type: !7)
!244 = !DILocalVariable(name: "vname", scope: !232, file: !1, line: 305, type: !7)
!245 = !DILocalVariable(name: "vtypes", scope: !232, file: !1, line: 306, type: !7)
!246 = !DILocalVariable(name: "ctor_name", scope: !232, file: !1, line: 307, type: !7)
!247 = !DILocalVariable(name: "existing", scope: !232, file: !1, line: 308, type: !7)
!248 = !DILocalVariable(name: "has_body", scope: !232, file: !1, line: 310, type: !7)
!249 = !DILocalVariable(name: "param_types", scope: !232, file: !1, line: 316, type: !7)
!250 = !DILocalVariable(name: "fn_ty", scope: !232, file: !1, line: 318, type: !7)
!251 = !DILocalVariable(name: "fn_val", scope: !232, file: !1, line: 319, type: !7)
!252 = !DILocalVariable(name: "bb", scope: !232, file: !1, line: 324, type: !7)
!253 = !DILocalVariable(name: "prev_bb", scope: !232, file: !1, line: 325, type: !7)
!254 = !DILocalVariable(name: "payload_param", scope: !232, file: !1, line: 327, type: !7)
!255 = !DILocalVariable(name: "mem", scope: !232, file: !1, line: 328, type: !7)
!256 = !DILocalVariable(name: "tag_gep", scope: !232, file: !1, line: 329, type: !7)
!257 = !DILocalVariable(name: "tag_val", scope: !232, file: !1, line: 330, type: !7)
!258 = !DILocalVariable(name: "pay_gep", scope: !232, file: !1, line: 332, type: !7)
!259 = !DILocalVariable(name: "fn_ty", scope: !232, file: !1, line: 338, type: !7)
!260 = !DILocalVariable(name: "fn_val", scope: !232, file: !1, line: 339, type: !7)
!261 = !DILocalVariable(name: "bb", scope: !232, file: !1, line: 344, type: !7)
!262 = !DILocalVariable(name: "prev_bb", scope: !232, file: !1, line: 345, type: !7)
!263 = !DILocalVariable(name: "mem", scope: !232, file: !1, line: 347, type: !7)
!264 = !DILocalVariable(name: "tag_gep", scope: !232, file: !1, line: 348, type: !7)
!265 = !DILocalVariable(name: "tag_val", scope: !232, file: !1, line: 349, type: !7)
!266 = !DILocalVariable(name: "vname", scope: !232, file: !1, line: 365, type: !7)
!267 = !DILocalVariable(name: "ctor_name", scope: !232, file: !1, line: 366, type: !7)
!268 = !DILocalVariable(name: "existing", scope: !232, file: !1, line: 367, type: !7)
!269 = !DILocalVariable(name: "has_body", scope: !232, file: !1, line: 369, type: !7)
!270 = !DILocalVariable(name: "bb", scope: !232, file: !1, line: 372, type: !7)
!271 = !DILocalVariable(name: "tag", scope: !232, file: !1, line: 374, type: !7)
!272 = !DILocalVariable(name: "fn_ty", scope: !232, file: !1, line: 378, type: !7)
!273 = !DILocalVariable(name: "fn_val", scope: !232, file: !1, line: 379, type: !7)
!274 = !DILocalVariable(name: "bb", scope: !232, file: !1, line: 381, type: !7)
!275 = !DILocalVariable(name: "tag", scope: !232, file: !1, line: 383, type: !7)
!276 = !DILocation(line: 272, column: 5, scope: !232)
!277 = !DILocation(line: 272, scope: !232)
!278 = !DILocation(line: 273, column: 5, scope: !232)
!279 = !DILocation(line: 273, scope: !232)
!280 = !DILocation(line: 274, column: 5, scope: !232)
!281 = !DILocation(line: 275, column: 9, scope: !232)
!282 = !DILocation(line: 275, scope: !232)
!283 = !DILocation(line: 276, column: 9, scope: !232)
!284 = !DILocation(line: 276, scope: !232)
!285 = !DILocation(line: 277, column: 9, scope: !232)
!286 = !DILocation(line: 277, scope: !232)
!287 = !DILocation(line: 279, column: 26, scope: !232)
!288 = !DILocation(line: 285, column: 5, scope: !232)
!289 = !DILocation(line: 285, scope: !232)
!290 = !DILocation(line: 286, column: 5, scope: !232)
!291 = !DILocation(line: 287, column: 9, scope: !232)
!292 = !DILocation(line: 287, scope: !232)
!293 = !DILocation(line: 289, column: 29, scope: !232)
!294 = !DILocation(line: 296, column: 9, scope: !232)
!295 = !DILocation(line: 296, scope: !232)
!296 = !DILocation(line: 297, column: 9, scope: !232)
!297 = !DILocation(line: 297, scope: !232)
!298 = !DILocation(line: 300, column: 9, scope: !232)
!299 = !DILocation(line: 300, scope: !232)
!300 = !DILocation(line: 304, column: 9, scope: !232)
!301 = !DILocation(line: 355, column: 9, scope: !232)
!302 = !DILocation(line: 364, column: 5, scope: !232)
!303 = !DILocation(line: 305, column: 13, scope: !232)
!304 = !DILocation(line: 305, scope: !232)
!305 = !DILocation(line: 306, column: 13, scope: !232)
!306 = !DILocation(line: 306, scope: !232)
!307 = !DILocation(line: 307, column: 13, scope: !232)
!308 = !DILocation(line: 307, scope: !232)
!309 = !DILocation(line: 308, column: 13, scope: !232)
!310 = !DILocation(line: 308, scope: !232)
!311 = !DILocation(line: 349, column: 17, scope: !232)
!312 = !DILocation(line: 310, column: 17, scope: !232)
!313 = !DILocation(line: 310, scope: !232)
!314 = !DILocation(line: 311, column: 35, scope: !232)
!315 = !DILocation(line: 316, column: 17, scope: !232)
!316 = !DILocation(line: 316, scope: !232)
!317 = !DILocation(line: 318, column: 17, scope: !232)
!318 = !DILocation(line: 318, scope: !232)
!319 = !DILocation(line: 319, column: 17, scope: !232)
!320 = !DILocation(line: 319, scope: !232)
!321 = !DILocation(line: 338, column: 17, scope: !232)
!322 = !DILocation(line: 338, scope: !232)
!323 = !DILocation(line: 339, column: 17, scope: !232)
!324 = !DILocation(line: 339, scope: !232)
!325 = !DILocation(line: 321, column: 28, scope: !232)
!326 = !DILocation(line: 324, column: 17, scope: !232)
!327 = !DILocation(line: 324, scope: !232)
!328 = !DILocation(line: 325, column: 17, scope: !232)
!329 = !DILocation(line: 325, scope: !232)
!330 = !DILocation(line: 327, column: 17, scope: !232)
!331 = !DILocation(line: 327, scope: !232)
!332 = !DILocation(line: 328, column: 17, scope: !232)
!333 = !DILocation(line: 328, scope: !232)
!334 = !DILocation(line: 329, column: 17, scope: !232)
!335 = !DILocation(line: 329, scope: !232)
!336 = !DILocation(line: 330, column: 17, scope: !232)
!337 = !DILocation(line: 330, scope: !232)
!338 = !DILocation(line: 332, column: 17, scope: !232)
!339 = !DILocation(line: 332, scope: !232)
!340 = !DILocation(line: 341, column: 28, scope: !232)
!341 = !DILocation(line: 344, column: 17, scope: !232)
!342 = !DILocation(line: 344, scope: !232)
!343 = !DILocation(line: 345, column: 17, scope: !232)
!344 = !DILocation(line: 345, scope: !232)
!345 = !DILocation(line: 347, column: 17, scope: !232)
!346 = !DILocation(line: 347, scope: !232)
!347 = !DILocation(line: 348, column: 17, scope: !232)
!348 = !DILocation(line: 348, scope: !232)
!349 = !DILocation(line: 349, scope: !232)
!350 = !DILocation(line: 365, column: 9, scope: !232)
!351 = !DILocation(line: 365, scope: !232)
!352 = !DILocation(line: 366, column: 9, scope: !232)
!353 = !DILocation(line: 366, scope: !232)
!354 = !DILocation(line: 367, column: 9, scope: !232)
!355 = !DILocation(line: 367, scope: !232)
!356 = !DILocation(line: 383, column: 9, scope: !232)
!357 = !DILocation(line: 369, column: 13, scope: !232)
!358 = !DILocation(line: 369, scope: !232)
!359 = !DILocation(line: 376, column: 13, scope: !232)
!360 = !DILocation(line: 378, column: 9, scope: !232)
!361 = !DILocation(line: 378, scope: !232)
!362 = !DILocation(line: 379, column: 9, scope: !232)
!363 = !DILocation(line: 379, scope: !232)
!364 = !DILocation(line: 381, column: 9, scope: !232)
!365 = !DILocation(line: 381, scope: !232)
!366 = !DILocation(line: 383, scope: !232)
!367 = !DILocation(line: 370, column: 31, scope: !232)
!368 = !DILocation(line: 372, column: 13, scope: !232)
!369 = !DILocation(line: 372, scope: !232)
!370 = !DILocation(line: 374, column: 13, scope: !232)
!371 = !DILocation(line: 374, scope: !232)

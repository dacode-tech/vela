; ModuleID = 'bootstrap/stage2/src/codegen/codegen_helpers.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen_helpers.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>

declare i64 @pre_register_enum(i64, i64)

declare i64 @pre_register_trait(i64, i64)

declare i64 @pre_register_fn_types(i64, i64)

declare i64 @register_runtime_typed_fns(i64)

declare i64 @pre_register_isolated_foreign_blocks(i64, i64)

declare i64 @pre_register_capabilities_foreign_blocks(i64, i64)

declare i64 @codegen_decl(i64, i64)

declare i64 @emit_isolated_worker_mains(i64)

declare i64 @codegen_test_harness(i64)

declare i64 @target_starts_with_prefix(i64, i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

declare i64 @define_sym(i64, i64, i64, i64)

declare i64 @lookup_sym(i64, i64)

declare i64 @sym_needs_load(i64, i64)

define i64 @codegen_target_is_avr(i64 %0) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  %target_triple = load i64, ptr %field, align 8, !dbg !5
  %call = call i64 @target_starts_with_prefix(i64 %target_triple, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @codegen_target_is_bare_metal(i64 %0) !dbg !10 {
entry:
  %ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ctx, align 8, !dbg !5
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !11
  %target_flags = load i64, ptr %field, align 8, !dbg !11
  %gt = icmp sgt i64 %target_flags, 255, !dbg !11
  %gt.i64 = zext i1 %gt to i64, !dbg !11
  ret i64 %gt.i64, !dbg !11
}

define i64 @codegen_target_ptr_bits(i64 %0) !dbg !12 {
entry:
  %ctx = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %ctx, align 8, !dbg !11
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !13
  %target_flags = load i64, ptr %field, align 8, !dbg !13
  %rem = srem i64 %target_flags, 256, !dbg !13
  ret i64 %rem, !dbg !13
}

define i64 @codegen_target_ty_size(i64 %0) !dbg !14 {
entry:
  %ctx = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %ctx, align 8, !dbg !13
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 74, !dbg !18
  %target_flags = load i64, ptr %field, align 8, !dbg !18
  %rem = srem i64 %target_flags, 256, !dbg !18
  %bits = alloca i64, align 8, !dbg !18
  store i64 %rem, ptr %bits, align 8, !dbg !18
    #dbg_declare(ptr %bits, !16, !DIExpression(), !19)
  %eq = icmp eq i64 %rem, 16, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !20
  %ty_i16 = load i64, ptr %field4, align 8, !dbg !20
  ret i64 %ty_i16, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %eq5 = icmp eq i64 %rem, 32, !dbg !20
  %eq.i646 = zext i1 %eq5 to i64, !dbg !20
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !20
  br i1 %cond7, label %then8, label %else9, !dbg !20

then8:                                            ; preds = %merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !6
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !21
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !21
  %ty_i32 = load i64, ptr %field13, align 8, !dbg !21
  ret i64 %ty_i32, !dbg !21

else9:                                            ; preds = %merge
  br label %merge10, !dbg !21

merge10:                                          ; preds = %else9
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !6
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !22
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 10, !dbg !22
  %ty_i64 = load i64, ptr %field16, align 8, !dbg !22
  ret i64 %ty_i64, !dbg !22
}

define i64 @codegen_file(i64 %0, i64 %1) !dbg !23 {
entry:
  %file = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %file, align 8, !dbg !22
  %triple = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %triple, align 8, !dbg !22
  %ctx = alloca i64, align 8, !dbg !30
  %file1 = load i64, ptr %file, align 8, !dbg !30, !tbaa !6
  %s.ptr = inttoptr i64 %file1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %filename = load i64, ptr %field, align 8, !dbg !30
  %triple2 = load i64, ptr %triple, align 8, !dbg !30, !tbaa !6
  %call = call i64 @CodegenCtx.new(i64 %filename, i64 %triple2), !dbg !30
  store i64 %call, ptr %ctx, align 8, !dbg !30, !tbaa !6
    #dbg_declare(ptr %ctx, !25, !DIExpression(), !31)
  %file3 = load i64, ptr %file, align 8, !dbg !32, !tbaa !6
  %s.ptr4 = inttoptr i64 %file3 to ptr, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !32
  %decls = load i64, ptr %field5, align 8, !dbg !32
  %decls6 = alloca i64, align 8, !dbg !32
  store i64 %decls, ptr %decls6, align 8, !dbg !32
    #dbg_declare(ptr %decls6, !26, !DIExpression(), !33)
  %call7 = call i64 @List.len(i64 %decls), !dbg !34
  %n = alloca i64, align 8, !dbg !34
  store i64 %call7, ptr %n, align 8, !dbg !34
    #dbg_declare(ptr %n, !27, !DIExpression(), !35)
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !36
  %cmp = icmp slt i64 %i8, %call7, !dbg !36
  br i1 %cmp, label %for.body, label %for.end, !dbg !36

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !37, !tbaa !6
  %idx = call i64 @List.__index(i64 %decls, i64 %i9), !dbg !37
  %decl = alloca i64, align 8, !dbg !37
  store i64 %idx, ptr %decl, align 8, !dbg !37
    #dbg_declare(ptr %decl, !28, !DIExpression(), !38)
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %idx, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 2, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !37
  %i.next = add i64 %i.cur, 1, !dbg !37
  store i64 %i.next, ptr %i, align 8, !dbg !37
  br label %for.cond, !dbg !37

for.end:                                          ; preds = %for.cond
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref21 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call22 = call i64 @pre_register_fn_types(ptr %ref21, i64 %decls), !dbg !37
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref24 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call25 = call i64 @codegen_target_is_bare_metal(ptr %ref24), !dbg !37
  %not.cmp = icmp eq i64 %call25, 0, !dbg !37
  %not = zext i1 %not.cmp to i64, !dbg !37
  %cond = trunc i64 %not to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

match.end:                                        ; preds = %match.arm19, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  br label %for.inc, !dbg !37

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %idx, 8, !dbg !37
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call11 = call i64 @pre_register_enum(ptr %ref, i64 %payload), !dbg !37
  store i64 %call11, ptr %match.res, align 8, !dbg !37
  br label %match.end, !dbg !37

match.next:                                       ; preds = %for.body
  %match.cmp13 = icmp eq i64 %tag, 7, !dbg !37
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !37

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %idx, 8, !dbg !37
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref17 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call18 = call i64 @pre_register_trait(ptr %ref17, i64 %payload15), !dbg !37
  store i64 %call18, ptr %match.res, align 8, !dbg !37
  br label %match.end, !dbg !37

match.next14:                                     ; preds = %match.next
  br label %match.arm19, !dbg !37

match.arm19:                                      ; preds = %match.next14
  br label %match.end, !dbg !37

then:                                             ; preds = %for.end
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref27 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call28 = call i64 @register_runtime_typed_fns(ptr %ref27), !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %for.end
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call28, %then ], [ 0, %else ], !dbg !37
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %call30 = call i64 @CodegenCtx.pre_register_payload_enum_types(i64 %ctx29), !dbg !37
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref32 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call33 = call i64 @pre_register_isolated_foreign_blocks(ptr %ref32, i64 %decls), !dbg !37
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %ref35 = load ptr, ptr %ctx, align 8, !dbg !37, !tbaa !39
  %call36 = call i64 @pre_register_capabilities_foreign_blocks(ptr %ref35, i64 %decls), !dbg !37
  %i37 = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i37, align 8, !dbg !41
  br label %for.cond38, !dbg !41

for.cond38:                                       ; preds = %for.inc40, %merge
  %i42 = load i64, ptr %i37, align 8, !dbg !41
  %cmp43 = icmp slt i64 %i42, %call7, !dbg !41
  br i1 %cmp43, label %for.body39, label %for.end41, !dbg !41

for.body39:                                       ; preds = %for.cond38
  %i44 = load i64, ptr %i37, align 8, !dbg !42, !tbaa !6
  %idx45 = call i64 @List.__index(i64 %decls, i64 %i44), !dbg !42
  %decl46 = alloca i64, align 8, !dbg !42
  store i64 %idx45, ptr %decl46, align 8, !dbg !42
    #dbg_declare(ptr %decl46, !29, !DIExpression(), !43)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !6
  %ref48 = load ptr, ptr %ctx, align 8, !dbg !42, !tbaa !39
  %call49 = call i64 @codegen_decl(ptr %ref48, i64 %idx45), !dbg !42
  br label %for.inc40, !dbg !42

for.inc40:                                        ; preds = %for.body39
  %i.cur50 = load i64, ptr %i37, align 8, !dbg !42
  %i.next51 = add i64 %i.cur50, 1, !dbg !42
  store i64 %i.next51, ptr %i37, align 8, !dbg !42
  br label %for.cond38, !dbg !42

for.end41:                                        ; preds = %for.cond38
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !6
  %ref53 = load ptr, ptr %ctx, align 8, !dbg !42, !tbaa !39
  %call54 = call i64 @emit_isolated_worker_mains(ptr %ref53), !dbg !42
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !44, !tbaa !6
  ret i64 %ctx55, !dbg !44
}

declare i64 @CodegenCtx.new(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.pre_register_payload_enum_types(i64)

define i64 @codegen_decls(i64 %0, i64 %1) !dbg !45 {
entry:
  %ctx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %ctx, align 8, !dbg !44
  %decls = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %decls, align 8, !dbg !44
  %decls1 = load i64, ptr %decls, align 8, !dbg !50, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !50
  %n = alloca i64, align 8, !dbg !50
  store i64 %tlen, ptr %n, align 8, !dbg !50
    #dbg_declare(ptr %n, !47, !DIExpression(), !51)
  %i = alloca i64, align 8, !dbg !52
  store i64 0, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !52
  %cmp = icmp slt i64 %i2, %tlen, !dbg !52
  br i1 %cmp, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !53, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %decls3, i64 %i4), !dbg !53
  %decl = alloca i64, align 8, !dbg !53
  store i64 %tget, ptr %decl, align 8, !dbg !53
    #dbg_declare(ptr %decl, !48, !DIExpression(), !54)
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %tag = and i64 %tget, 255, !dbg !53
  %match.cmp = icmp eq i64 %tag, 2, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !53
  %i.next = add i64 %i.cur, 1, !dbg !53
  store i64 %i.next, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.end:                                          ; preds = %for.cond
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %decls14 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !6
  %call15 = call i64 @pre_register_fn_types(i64 %ctx13, i64 %decls14), !dbg !53
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call17 = call i64 @codegen_target_is_bare_metal(i64 %ctx16), !dbg !53
  %not.cmp = icmp eq i64 %call17, 0, !dbg !53
  %not = zext i1 %not.cmp to i64, !dbg !53
  %cond = trunc i64 %not to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

match.end:                                        ; preds = %match.arm12, %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  br label %for.inc, !dbg !53

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %tget, 8, !dbg !53
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call = call i64 @pre_register_enum(i64 %ctx5, i64 %payload), !dbg !53
  store i64 %call, ptr %match.res, align 8, !dbg !53
  br label %match.end, !dbg !53

match.next:                                       ; preds = %for.body
  %match.cmp7 = icmp eq i64 %tag, 7, !dbg !53
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !53

match.arm6:                                       ; preds = %match.next
  %payload9 = ashr i64 %tget, 8, !dbg !53
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call11 = call i64 @pre_register_trait(i64 %ctx10, i64 %payload9), !dbg !53
  store i64 %call11, ptr %match.res, align 8, !dbg !53
  br label %match.end, !dbg !53

match.next8:                                      ; preds = %match.next
  br label %match.arm12, !dbg !53

match.arm12:                                      ; preds = %match.next8
  br label %match.end, !dbg !53

then:                                             ; preds = %for.end
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call19 = call i64 @register_runtime_typed_fns(i64 %ctx18), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %for.end
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !53
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %call21 = call i64 @CodegenCtx.pre_register_payload_enum_types(i64 %ctx20), !dbg !53
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %decls23 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !6
  %call24 = call i64 @pre_register_isolated_foreign_blocks(i64 %ctx22, i64 %decls23), !dbg !53
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !6
  %decls26 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !6
  %call27 = call i64 @pre_register_capabilities_foreign_blocks(i64 %ctx25, i64 %decls26), !dbg !53
  %i28 = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i28, align 8, !dbg !55
  br label %for.cond29, !dbg !55

for.cond29:                                       ; preds = %for.inc31, %merge
  %i33 = load i64, ptr %i28, align 8, !dbg !55
  %cmp34 = icmp slt i64 %i33, %tlen, !dbg !55
  br i1 %cmp34, label %for.body30, label %for.end32, !dbg !55

for.body30:                                       ; preds = %for.cond29
  %decls35 = load i64, ptr %decls, align 8, !dbg !56, !tbaa !6
  %i36 = load i64, ptr %i28, align 8, !dbg !56, !tbaa !6
  %tget37 = call i64 @__typed_list_get_8(i64 %decls35, i64 %i36), !dbg !56
  %decl38 = alloca i64, align 8, !dbg !56
  store i64 %tget37, ptr %decl38, align 8, !dbg !56
    #dbg_declare(ptr %decl38, !49, !DIExpression(), !57)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !6
  %call40 = call i64 @codegen_decl(i64 %ctx39, i64 %tget37), !dbg !56
  br label %for.inc31, !dbg !56

for.inc31:                                        ; preds = %for.body30
  %i.cur41 = load i64, ptr %i28, align 8, !dbg !56
  %i.next42 = add i64 %i.cur41, 1, !dbg !56
  store i64 %i.next42, ptr %i28, align 8, !dbg !56
  br label %for.cond29, !dbg !56

for.end32:                                        ; preds = %for.cond29
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !6
  %call44 = call i64 @emit_isolated_worker_mains(i64 %ctx43), !dbg !56
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !6
  %s.ptr = inttoptr i64 %ctx45 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 70, !dbg !56
  %test_mode = load i64, ptr %field, align 8, !dbg !56
  %cond46 = trunc i64 %test_mode to i1, !dbg !56
  br i1 %cond46, label %then47, label %else48, !dbg !56

then47:                                           ; preds = %for.end32
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !6
  %call51 = call i64 @codegen_test_harness(i64 %ctx50), !dbg !56
  br label %merge49, !dbg !56

else48:                                           ; preds = %for.end32
  br label %merge49, !dbg !56

merge49:                                          ; preds = %else48, %then47
  %ifval52 = phi i64 [ %call51, %then47 ], [ 0, %else48 ], !dbg !56
  ret i64 %ifval52, !dbg !56
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @list_remove_at_str(i64, i64)

declare i64 @list_remove_at_u64(i64, i64)

declare i64 @list_remove_at_bool(i64, i64)

declare i64 @list_set_at_str(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen_helpers.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_target_is_avr", linkageName: "codegen_target_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "codegen_target_is_bare_metal", linkageName: "codegen_target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 47, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "codegen_target_ptr_bits", linkageName: "codegen_target_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 51, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "codegen_target_ty_size", linkageName: "codegen_target_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "bits", scope: !14, file: !1, line: 56, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 56, column: 5, scope: !14)
!19 = !DILocation(line: 56, scope: !14)
!20 = !DILocation(line: 57, column: 21, scope: !14)
!21 = !DILocation(line: 58, column: 21, scope: !14)
!22 = !DILocation(line: 59, column: 5, scope: !14)
!23 = distinct !DISubprogram(name: "codegen_file", linkageName: "codegen_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28, !29}
!25 = !DILocalVariable(name: "ctx", scope: !23, file: !1, line: 69, type: !17)
!26 = !DILocalVariable(name: "decls", scope: !23, file: !1, line: 70, type: !17)
!27 = !DILocalVariable(name: "n", scope: !23, file: !1, line: 71, type: !17)
!28 = !DILocalVariable(name: "decl", scope: !23, file: !1, line: 74, type: !17)
!29 = !DILocalVariable(name: "decl", scope: !23, file: !1, line: 98, type: !17)
!30 = !DILocation(line: 69, column: 5, scope: !23)
!31 = !DILocation(line: 69, scope: !23)
!32 = !DILocation(line: 70, column: 5, scope: !23)
!33 = !DILocation(line: 70, scope: !23)
!34 = !DILocation(line: 71, column: 5, scope: !23)
!35 = !DILocation(line: 71, scope: !23)
!36 = !DILocation(line: 73, column: 5, scope: !23)
!37 = !DILocation(line: 74, column: 9, scope: !23)
!38 = !DILocation(line: 74, scope: !23)
!39 = !{!40, !40, i64 0}
!40 = !{!"vela_ptr", !8, i64 0}
!41 = !DILocation(line: 97, column: 5, scope: !23)
!42 = !DILocation(line: 98, column: 9, scope: !23)
!43 = !DILocation(line: 98, scope: !23)
!44 = !DILocation(line: 103, column: 5, scope: !23)
!45 = distinct !DISubprogram(name: "codegen_decls", linkageName: "codegen_decls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49}
!47 = !DILocalVariable(name: "n", scope: !45, file: !1, line: 109, type: !17)
!48 = !DILocalVariable(name: "decl", scope: !45, file: !1, line: 112, type: !17)
!49 = !DILocalVariable(name: "decl", scope: !45, file: !1, line: 135, type: !17)
!50 = !DILocation(line: 109, column: 5, scope: !45)
!51 = !DILocation(line: 109, scope: !45)
!52 = !DILocation(line: 111, column: 5, scope: !45)
!53 = !DILocation(line: 112, column: 9, scope: !45)
!54 = !DILocation(line: 112, scope: !45)
!55 = !DILocation(line: 134, column: 5, scope: !45)
!56 = !DILocation(line: 135, column: 9, scope: !45)
!57 = !DILocation(line: 135, scope: !45)

; ModuleID = 'bootstrap/stage2/src/codegen/codegen_symtab.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen_symtab.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @list_remove_at_str(i64, i64)

declare i64 @list_remove_at_u64(i64, i64)

declare i64 @list_remove_at_bool(i64, i64)

define i64 @push_scope(i64 %0) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !5
  %scope_depth = load i64, ptr %field, align 8, !dbg !5
  %add = add i64 %scope_depth, 1, !dbg !5
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !5, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 21, !dbg !5
  store i64 %add, ptr %field4, align 8, !dbg !5
  ret i64 %add, !dbg !5
}

define i64 @pop_scope(i64 %0) !dbg !10 {
entry:
  %ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ctx, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !14
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !14
  %sym_names = load i64, ptr %field, align 8, !dbg !14
  %call = call i64 @List.len(i64 %sym_names), !dbg !14
  store i64 %call, ptr %i, align 8, !dbg !14, !tbaa !6
    #dbg_declare(ptr %i, !12, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !16, !tbaa !6
  %gt = icmp sgt i64 %i2, 0, !dbg !16
  %gt.i64 = zext i1 %gt to i64, !dbg !16
  %cond = trunc i64 %gt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !17, !tbaa !6
  %sub = sub i64 %i3, 1, !dbg !17
  store i64 %sub, ptr %i, align 8, !dbg !17, !tbaa !6
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !17, !tbaa !6
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 17, !dbg !17
  %sym_depth = load i64, ptr %field6, align 8, !dbg !17
  %i7 = load i64, ptr %i, align 8, !dbg !17, !tbaa !6
  %idx = call i64 @List.__index(i64 %sym_depth, i64 %i7), !dbg !17
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !17, !tbaa !6
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !17
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 21, !dbg !17
  %scope_depth = load i64, ptr %field10, align 8, !dbg !17
  %eq = icmp eq i64 %idx, %scope_depth, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond11, label %then, label %else, !dbg !17

while.end:                                        ; preds = %while.cond
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !18
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 21, !dbg !18
  %scope_depth73 = load i64, ptr %field72, align 8, !dbg !18
  %sub74 = sub i64 %scope_depth73, 1, !dbg !18
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !18
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 21, !dbg !18
  store i64 %sub74, ptr %field77, align 8, !dbg !18
  ret i64 %sub74, !dbg !18

then:                                             ; preds = %while.body
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !6
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !19
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 14, !dbg !19
  %sym_names15 = load i64, ptr %field14, align 8, !dbg !19
  %i16 = load i64, ptr %i, align 8, !dbg !19, !tbaa !6
  %call17 = call i64 @list_remove_at_str(i64 %sym_names15, i64 %i16), !dbg !19
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !6
  %s.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !19
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 14, !dbg !19
  store i64 %call17, ptr %field20, align 8, !dbg !19
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !6
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !20
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 15, !dbg !20
  %sym_values = load i64, ptr %field23, align 8, !dbg !20
  %i24 = load i64, ptr %i, align 8, !dbg !20, !tbaa !6
  %call25 = call i64 @list_remove_at_u64(i64 %sym_values, i64 %i24), !dbg !20
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !6
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !20
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 15, !dbg !20
  store i64 %call25, ptr %field28, align 8, !dbg !20
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !6
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !21
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 16, !dbg !21
  %sym_is_alloca = load i64, ptr %field31, align 8, !dbg !21
  %i32 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %call33 = call i64 @list_remove_at_bool(i64 %sym_is_alloca, i64 %i32), !dbg !21
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !6
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !21
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 16, !dbg !21
  store i64 %call33, ptr %field36, align 8, !dbg !21
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !6
  %s.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !22
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 17, !dbg !22
  %sym_depth40 = load i64, ptr %field39, align 8, !dbg !22
  %i41 = load i64, ptr %i, align 8, !dbg !22, !tbaa !6
  %call42 = call i64 @list_remove_at_u64(i64 %sym_depth40, i64 %i41), !dbg !22
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !6
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !22
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 17, !dbg !22
  store i64 %call42, ptr %field45, align 8, !dbg !22
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !23, !tbaa !6
  %s.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !23
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 18, !dbg !23
  %sym_types = load i64, ptr %field48, align 8, !dbg !23
  %i49 = load i64, ptr %i, align 8, !dbg !23, !tbaa !6
  %call50 = call i64 @list_remove_at_str(i64 %sym_types, i64 %i49), !dbg !23
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !23, !tbaa !6
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !23
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 18, !dbg !23
  store i64 %call50, ptr %field53, align 8, !dbg !23
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !6
  %s.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !24
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 19, !dbg !24
  %sym_list_elem_types = load i64, ptr %field56, align 8, !dbg !24
  %i57 = load i64, ptr %i, align 8, !dbg !24, !tbaa !6
  %call58 = call i64 @list_remove_at_str(i64 %sym_list_elem_types, i64 %i57), !dbg !24
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !6
  %s.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !24
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 19, !dbg !24
  store i64 %call58, ptr %field61, align 8, !dbg !24
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !6
  %s.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !25
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 20, !dbg !25
  %sym_map_val_types = load i64, ptr %field64, align 8, !dbg !25
  %i65 = load i64, ptr %i, align 8, !dbg !25, !tbaa !6
  %call66 = call i64 @list_remove_at_str(i64 %sym_map_val_types, i64 %i65), !dbg !25
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !6
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !25
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 20, !dbg !25
  store i64 %call66, ptr %field69, align 8, !dbg !25
  br label %merge, !dbg !25

else:                                             ; preds = %while.body
  br label %merge, !dbg !25

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call66, %then ], [ 0, %else ], !dbg !25
  br label %while.cond, !dbg !25
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @define_sym(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !26 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %name, align 8, !dbg !18
  %val = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %val, align 8, !dbg !18
  %is_alloca = alloca i64, align 8, !dbg !18
  store i64 %3, ptr %is_alloca, align 8, !dbg !18
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !18
  %sym_names = load i64, ptr %field, align 8, !dbg !18
  %name2 = load i64, ptr %name, align 8, !dbg !18, !tbaa !6
  %call = call i64 @List.push(i64 %sym_names, i64 %name2), !dbg !18
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 15, !dbg !18
  %sym_values = load i64, ptr %field5, align 8, !dbg !18
  %val6 = load i64, ptr %val, align 8, !dbg !18, !tbaa !6
  %call7 = call i64 @List.push(i64 %sym_values, i64 %val6), !dbg !18
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !18
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 16, !dbg !18
  %sym_is_alloca = load i64, ptr %field10, align 8, !dbg !18
  %is_alloca11 = load i64, ptr %is_alloca, align 8, !dbg !18, !tbaa !6
  %call12 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca11), !dbg !18
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !18
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 17, !dbg !18
  %sym_depth = load i64, ptr %field15, align 8, !dbg !18
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !18
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 21, !dbg !18
  %scope_depth = load i64, ptr %field18, align 8, !dbg !18
  %call19 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !18
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !18
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 18, !dbg !18
  %sym_types = load i64, ptr %field22, align 8, !dbg !18
  %call23 = call i64 @List.push(i64 %sym_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !18
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !18
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 19, !dbg !18
  %sym_list_elem_types = load i64, ptr %field26, align 8, !dbg !18
  %call27 = call i64 @List.push(i64 %sym_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !18
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !18
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 20, !dbg !18
  %sym_map_val_types = load i64, ptr %field30, align 8, !dbg !18
  %call31 = call i64 @List.push(i64 %sym_map_val_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !18
  ret i64 %call31, !dbg !18
}

declare i64 @List.push(i64, i64)

define i64 @define_sym_typed(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !27 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %name, align 8, !dbg !18
  %val = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %val, align 8, !dbg !18
  %is_alloca = alloca i64, align 8, !dbg !18
  store i64 %3, ptr %is_alloca, align 8, !dbg !18
  %type_name = alloca i64, align 8, !dbg !18
  store i64 %4, ptr %type_name, align 8, !dbg !18
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !18
  %sym_names = load i64, ptr %field, align 8, !dbg !18
  %name2 = load i64, ptr %name, align 8, !dbg !18, !tbaa !6
  %call = call i64 @List.push(i64 %sym_names, i64 %name2), !dbg !18
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 15, !dbg !18
  %sym_values = load i64, ptr %field5, align 8, !dbg !18
  %val6 = load i64, ptr %val, align 8, !dbg !18, !tbaa !6
  %call7 = call i64 @List.push(i64 %sym_values, i64 %val6), !dbg !18
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !18
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 16, !dbg !18
  %sym_is_alloca = load i64, ptr %field10, align 8, !dbg !18
  %is_alloca11 = load i64, ptr %is_alloca, align 8, !dbg !18, !tbaa !6
  %call12 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca11), !dbg !18
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !18
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 17, !dbg !18
  %sym_depth = load i64, ptr %field15, align 8, !dbg !18
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !18
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 21, !dbg !18
  %scope_depth = load i64, ptr %field18, align 8, !dbg !18
  %call19 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !18
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !18
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 18, !dbg !18
  %sym_types = load i64, ptr %field22, align 8, !dbg !18
  %type_name23 = load i64, ptr %type_name, align 8, !dbg !18, !tbaa !6
  %call24 = call i64 @List.push(i64 %sym_types, i64 %type_name23), !dbg !18
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !18
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 19, !dbg !18
  %sym_list_elem_types = load i64, ptr %field27, align 8, !dbg !18
  %call28 = call i64 @List.push(i64 %sym_list_elem_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !18
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !6
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !18
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 20, !dbg !18
  %sym_map_val_types = load i64, ptr %field31, align 8, !dbg !18
  %call32 = call i64 @List.push(i64 %sym_map_val_types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !18
  ret i64 %call32, !dbg !18
}

define i64 @lookup_sym(i64 %0, i64 %1) !dbg !28 {
entry:
  %ctx = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %ctx, align 8, !dbg !18
  %name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %name, align 8, !dbg !18
  %i = alloca i64, align 8, !dbg !31
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !31
  %sym_names = load i64, ptr %field, align 8, !dbg !31
  %call = call i64 @List.len(i64 %sym_names), !dbg !31
  store i64 %call, ptr %i, align 8, !dbg !31, !tbaa !6
    #dbg_declare(ptr %i, !30, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !33, !tbaa !6
  %gt = icmp sgt i64 %i2, 0, !dbg !33
  %gt.i64 = zext i1 %gt to i64, !dbg !33
  %cond = trunc i64 %gt.i64 to i1, !dbg !33
  br i1 %cond, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  %sub = sub i64 %i3, 1, !dbg !34
  store i64 %sub, ptr %i, align 8, !dbg !34, !tbaa !6
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !34, !tbaa !6
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 14, !dbg !34
  %sym_names7 = load i64, ptr %field6, align 8, !dbg !34
  %i8 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  %idx = call i64 @List.__index(i64 %sym_names7, i64 %i8), !dbg !34
  %name9 = load i64, ptr %name, align 8, !dbg !34, !tbaa !6
  %streq = call i64 @str_eq(i64 %idx, i64 %name9), !dbg !34
  %cond10 = trunc i64 %streq to i1, !dbg !34
  br i1 %cond10, label %then, label %else, !dbg !34

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !35

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !6
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !36
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 15, !dbg !36
  %sym_values = load i64, ptr %field13, align 8, !dbg !36
  %i14 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %idx15 = call i64 @List.__index(i64 %sym_values, i64 %i14), !dbg !36
  ret i64 %idx15, !dbg !36

else:                                             ; preds = %while.body
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  br label %while.cond, !dbg !36
}

declare i64 @str_eq(i64, i64)

define i64 @sym_needs_load(i64 %0, i64 %1) !dbg !37 {
entry:
  %ctx = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %ctx, align 8, !dbg !35
  %name = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %name, align 8, !dbg !35
  %i = alloca i64, align 8, !dbg !40
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !40
  %sym_names = load i64, ptr %field, align 8, !dbg !40
  %call = call i64 @List.len(i64 %sym_names), !dbg !40
  store i64 %call, ptr %i, align 8, !dbg !40, !tbaa !6
    #dbg_declare(ptr %i, !39, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %gt = icmp sgt i64 %i2, 0, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !43, !tbaa !6
  %sub = sub i64 %i3, 1, !dbg !43
  store i64 %sub, ptr %i, align 8, !dbg !43, !tbaa !6
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !6
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 14, !dbg !43
  %sym_names7 = load i64, ptr %field6, align 8, !dbg !43
  %i8 = load i64, ptr %i, align 8, !dbg !43, !tbaa !6
  %idx = call i64 @List.__index(i64 %sym_names7, i64 %i8), !dbg !43
  %name9 = load i64, ptr %name, align 8, !dbg !43, !tbaa !6
  %streq = call i64 @str_eq(i64 %idx, i64 %name9), !dbg !43
  %cond10 = trunc i64 %streq to i1, !dbg !43
  br i1 %cond10, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !44

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !6
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !45
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !45
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !45
  %i14 = load i64, ptr %i, align 8, !dbg !45, !tbaa !6
  %idx15 = call i64 @List.__index(i64 %sym_is_alloca, i64 %i14), !dbg !45
  %ne = icmp ne i64 %idx15, 0, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  ret i64 %ne.i64, !dbg !45

else:                                             ; preds = %while.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  br label %while.cond, !dbg !45
}

define i64 @lookup_sym_type(i64 %0, i64 %1) !dbg !46 {
entry:
  %ctx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %ctx, align 8, !dbg !44
  %name = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %name, align 8, !dbg !44
  %i = alloca i64, align 8, !dbg !49
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !49, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !49
  %sym_names = load i64, ptr %field, align 8, !dbg !49
  %call = call i64 @List.len(i64 %sym_names), !dbg !49
  store i64 %call, ptr %i, align 8, !dbg !49, !tbaa !6
    #dbg_declare(ptr %i, !48, !DIExpression(), !50)
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !51, !tbaa !6
  %gt = icmp sgt i64 %i2, 0, !dbg !51
  %gt.i64 = zext i1 %gt to i64, !dbg !51
  %cond = trunc i64 %gt.i64 to i1, !dbg !51
  br i1 %cond, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %sub = sub i64 %i3, 1, !dbg !52
  store i64 %sub, ptr %i, align 8, !dbg !52, !tbaa !6
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !6
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 14, !dbg !52
  %sym_names7 = load i64, ptr %field6, align 8, !dbg !52
  %i8 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %idx = call i64 @List.__index(i64 %sym_names7, i64 %i8), !dbg !52
  %name9 = load i64, ptr %name, align 8, !dbg !52, !tbaa !6
  %streq = call i64 @str_eq(i64 %idx, i64 %name9), !dbg !52
  %cond10 = trunc i64 %streq to i1, !dbg !52
  br i1 %cond10, label %then, label %else, !dbg !52

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !53

then:                                             ; preds = %while.body
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !6
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !54
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 18, !dbg !54
  %sym_types = load i64, ptr %field13, align 8, !dbg !54
  %i14 = load i64, ptr %i, align 8, !dbg !54, !tbaa !6
  %idx15 = call i64 @List.__index(i64 %sym_types, i64 %i14), !dbg !54
  ret i64 %idx15, !dbg !54

else:                                             ; preds = %while.body
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  br label %while.cond, !dbg !54
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen_symtab.vl", directory: ".")
!2 = distinct !DISubprogram(name: "push_scope", linkageName: "push_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 28, column: 21, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "pop_scope", linkageName: "pop_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 33, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 33, column: 5, scope: !10)
!15 = !DILocation(line: 33, scope: !10)
!16 = !DILocation(line: 34, column: 5, scope: !10)
!17 = !DILocation(line: 35, column: 11, scope: !10)
!18 = !DILocation(line: 47, column: 21, scope: !10)
!19 = !DILocation(line: 38, column: 27, scope: !10)
!20 = !DILocation(line: 39, column: 28, scope: !10)
!21 = !DILocation(line: 40, column: 31, scope: !10)
!22 = !DILocation(line: 41, column: 27, scope: !10)
!23 = !DILocation(line: 42, column: 27, scope: !10)
!24 = !DILocation(line: 43, column: 37, scope: !10)
!25 = !DILocation(line: 44, column: 35, scope: !10)
!26 = distinct !DISubprogram(name: "define_sym", linkageName: "define_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = distinct !DISubprogram(name: "define_sym_typed", linkageName: "define_sym_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = distinct !DISubprogram(name: "lookup_sym", linkageName: "lookup_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 75, type: !13)
!31 = !DILocation(line: 75, column: 5, scope: !28)
!32 = !DILocation(line: 75, scope: !28)
!33 = !DILocation(line: 76, column: 5, scope: !28)
!34 = !DILocation(line: 77, column: 11, scope: !28)
!35 = !DILocation(line: 82, column: 5, scope: !28)
!36 = !DILocation(line: 79, column: 13, scope: !28)
!37 = distinct !DISubprogram(name: "sym_needs_load", linkageName: "sym_needs_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "i", scope: !37, file: !1, line: 87, type: !13)
!40 = !DILocation(line: 87, column: 5, scope: !37)
!41 = !DILocation(line: 87, scope: !37)
!42 = !DILocation(line: 88, column: 5, scope: !37)
!43 = !DILocation(line: 89, column: 11, scope: !37)
!44 = !DILocation(line: 94, column: 5, scope: !37)
!45 = !DILocation(line: 91, column: 13, scope: !37)
!46 = distinct !DISubprogram(name: "lookup_sym_type", linkageName: "lookup_sym_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 99, type: !13)
!49 = !DILocation(line: 99, column: 5, scope: !46)
!50 = !DILocation(line: 99, scope: !46)
!51 = !DILocation(line: 100, column: 5, scope: !46)
!52 = !DILocation(line: 101, column: 11, scope: !46)
!53 = !DILocation(line: 106, column: 5, scope: !46)
!54 = !DILocation(line: 103, column: 13, scope: !46)

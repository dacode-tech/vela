; ModuleID = 'bootstrap/stage2/src/hir/lower.vl'
source_filename = "bootstrap/stage2/src/hir/lower.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Decl = type { i8, i64 }
%Stmt = type { i8, i64 }

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"pos.format()}\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>

define i64 @Lowerer.__field_get_next_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %next_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_id
}

define i64 @Lowerer.__field_set_next_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @Lowerer.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_result_decls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %result_decls = load i64, ptr %f.ptr, align 8
  ret i64 %result_decls
}

define i64 @Lowerer.__field_set_result_decls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_decl_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %decl_count = load i64, ptr %f.ptr, align 8
  ret i64 %decl_count
}

define i64 @Lowerer.__field_set_decl_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_scope_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %scope_names = load i64, ptr %f.ptr, align 8
  ret i64 %scope_names
}

define i64 @Lowerer.__field_set_scope_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_scope_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %scope_ids = load i64, ptr %f.ptr, align 8
  ret i64 %scope_ids
}

define i64 @Lowerer.__field_set_scope_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Lowerer.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 1, ptr %field, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call, ptr %field1, align 8, !dbg !5
  %call2 = call i64 @List.new(), !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call2, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %call5 = call i64 @List.new(), !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %call5, ptr %field6, align 8, !dbg !5
  %call7 = call i64 @List.new(), !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %call7, ptr %field8, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @Lowerer.get_errors(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !7
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !7
  %errors = load i64, ptr %field, align 8, !dbg !7
  %ret.ptr = inttoptr i64 %errors to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define i64 @Lowerer.get_decl_count(ptr %0) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %self1 = load ptr, ptr %self, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !9
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !9
  %decl_count = load i64, ptr %field, align 8, !dbg !9
  ret i64 %decl_count, !dbg !9
}

define ptr @Lowerer.get_decl(ptr %0, i64 %1) !dbg !10 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %i = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %i, align 8, !dbg !9
  %self1 = load ptr, ptr %self, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !11
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %result_decls = load i64, ptr %field, align 8, !dbg !11
  %i2 = load i64, ptr %i, align 8, !dbg !11
  %idx = call i64 @List.__index(i64 %result_decls, i64 %i2), !dbg !11
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

declare i64 @List.__index(i64, i64)

define i64 @Lowerer.next_binding_id(ptr %0) !dbg !12 {
entry:
  %self = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %self, align 8, !dbg !11
  %self1 = load ptr, ptr %self, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !16
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %next_id = load i64, ptr %field, align 8, !dbg !16
  %id = alloca i64, align 8, !dbg !16
  store i64 %next_id, ptr %id, align 8, !dbg !16
    #dbg_declare(ptr %id, !14, !DIExpression(), !17)
  %self2 = load ptr, ptr %self, align 8, !dbg !18
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !18
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !18
  %next_id6 = load i64, ptr %field5, align 8, !dbg !18
  %add = add i64 %next_id6, 1, !dbg !18
  %self7 = load ptr, ptr %self, align 8, !dbg !18
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !18
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !18
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !18
  store i64 %add, ptr %field10, align 8, !dbg !18
  ret i64 %next_id, !dbg !19
}

define void @Lowerer.register_binding(ptr %0, ptr %1, i64 %2) !dbg !20 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %name = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %name, align 8, !dbg !19
  %id = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %id, align 8, !dbg !19
  %self1 = load ptr, ptr %self, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !19
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %scope_names = load i64, ptr %field, align 8, !dbg !19
  %name2 = load ptr, ptr %name, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !19
  %call = call i64 @List.push(i64 %scope_names, i64 %v.i643), !dbg !19
  %self4 = load ptr, ptr %self, align 8, !dbg !19
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !19
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !19
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !19
  %scope_ids = load i64, ptr %field7, align 8, !dbg !19
  %id8 = load i64, ptr %id, align 8, !dbg !19
  %call9 = call i64 @List.push(i64 %scope_ids, i64 %id8), !dbg !19
  ret void, !dbg !19
}

declare i64 @List.push(i64, i64)

define i64 @Lowerer.save_scope(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %self, align 8, !dbg !19
  %self1 = load ptr, ptr %self, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !22
  %scope_names = load i64, ptr %field, align 8, !dbg !22
  %call = call i64 @List.len(i64 %scope_names), !dbg !22
  ret i64 %call, !dbg !22
}

declare i64 @List.len(i64)

define void @Lowerer.restore_scope(ptr %0, i64 %1) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %depth = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %depth, align 8, !dbg !22
  %depth1 = load i64, ptr %depth, align 8, !dbg !24
  %self2 = load ptr, ptr %self, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !24
  %scope_names = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @List.len(i64 %scope_names), !dbg !24
  %_ = alloca i64, align 8, !dbg !24
  store i64 %depth1, ptr %_, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_, align 8, !dbg !24
  %cmp = icmp slt i64 %i, %call, !dbg !24
  br i1 %cmp, label %for.body, label %for.end, !dbg !24

for.body:                                         ; preds = %for.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !24
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !24
  %scope_names7 = load i64, ptr %field6, align 8, !dbg !24
  %call8 = call i64 @List.pop(i64 %scope_names7), !dbg !24
  %self9 = load ptr, ptr %self, align 8, !dbg !24
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !24
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !24
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !24
  %scope_ids = load i64, ptr %field12, align 8, !dbg !24
  %call13 = call i64 @List.pop(i64 %scope_ids), !dbg !24
  br label %for.inc, !dbg !24

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_, align 8, !dbg !24
  %i.next = add i64 %i.cur, 1, !dbg !24
  store i64 %i.next, ptr %_, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.end:                                          ; preds = %for.cond
  ret void, !dbg !24
}

declare i64 @List.pop(i64)

define i64 @Lowerer.resolve_name(ptr %0, ptr %1) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %name = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %name, align 8, !dbg !24
  %i = alloca i64, align 8, !dbg !28
  %self1 = load ptr, ptr %self, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !28
  %scope_names = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %scope_names), !dbg !28
  store i64 %call, ptr %i, align 8, !dbg !28
    #dbg_declare(ptr %i, !27, !DIExpression(), !29)
  %self2 = load ptr, ptr %self, align 8, !dbg !30
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !30
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !30
  %scope_names6 = load i64, ptr %field5, align 8, !dbg !30
  %call7 = call i64 @List.len(i64 %scope_names6), !dbg !30
  %_ = alloca i64, align 8, !dbg !30
  store i64 0, ptr %_, align 8, !dbg !30
  br label %for.cond, !dbg !30

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %_, align 8, !dbg !30
  %cmp = icmp slt i64 %i8, %call7, !dbg !30
  br i1 %cmp, label %for.body, label %for.end, !dbg !30

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !31
  %sub = sub i64 %i9, 1, !dbg !31
  store i64 %sub, ptr %i, align 8, !dbg !31
  %self10 = load ptr, ptr %self, align 8, !dbg !31
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !31
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !31
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !31
  %scope_names14 = load i64, ptr %field13, align 8, !dbg !31
  %i15 = load i64, ptr %i, align 8, !dbg !31
  %idx = call i64 @List.__index(i64 %scope_names14, i64 %i15), !dbg !31
  %name16 = load ptr, ptr %name, align 8, !dbg !31
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !31
  %call18 = call i64 @str_eq(i64 %idx, i64 %v.i6417), !dbg !31
  %cond = trunc i64 %call18 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_, align 8, !dbg !32
  %i.next = add i64 %i.cur, 1, !dbg !32
  store i64 %i.next, ptr %_, align 8, !dbg !32
  br label %for.cond, !dbg !32

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !33

then:                                             ; preds = %for.body
  %self19 = load ptr, ptr %self, align 8, !dbg !32
  %v.i6420 = ptrtoint ptr %self19 to i64, !dbg !32
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !32
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 5, !dbg !32
  %scope_ids = load i64, ptr %field22, align 8, !dbg !32
  %i23 = load i64, ptr %i, align 8, !dbg !32
  %idx24 = call i64 @List.__index(i64 %scope_ids, i64 %i23), !dbg !32
  ret i64 %idx24, !dbg !32

else:                                             ; preds = %for.body
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  br label %for.inc, !dbg !32
}

declare i64 @str_eq(ptr, ptr)

define void @Lowerer.error(ptr %0, i64 %1, ptr %2) !dbg !34 {
entry:
  %self = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %self, align 8, !dbg !33
  %pos = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %pos, align 8, !dbg !33
  %msg = alloca ptr, align 8, !dbg !33
  store ptr %2, ptr %msg, align 8, !dbg !33
  %self1 = load ptr, ptr %self, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !33
  %errors = load i64, ptr %field, align 8, !dbg !33
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !33
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !33
  %msg2 = load ptr, ptr %msg, align 8, !dbg !33
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %msg2), !dbg !33
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !33
  %call = call i64 @List.push(i64 %errors, i64 %concat.i644), !dbg !33
  ret void, !dbg !33
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @Lowerer.lower_file(ptr %0, ptr %1) !dbg !35 {
entry:
  %self = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %self, align 8, !dbg !33
  %file = alloca ptr, align 8, !dbg !33
  store ptr %1, ptr %file, align 8, !dbg !33
  %decls = alloca i64, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  store i64 %call, ptr %decls, align 8, !dbg !43
    #dbg_declare(ptr %decls, !37, !DIExpression(), !44)
  %existing_names = alloca i64, align 8, !dbg !45
  %call1 = call i64 @List.new(), !dbg !45
  store i64 %call1, ptr %existing_names, align 8, !dbg !45
    #dbg_declare(ptr %existing_names, !38, !DIExpression(), !46)
  %file2 = load i64, ptr %file, align 8, !dbg !47
  %xm.ptr = inttoptr i64 %file2 to ptr, !dbg !47
  %fget = call i64 @File.__field_get_decls(ptr %xm.ptr), !dbg !47
  %len = call i64 @List.len(i64 %fget), !dbg !47
  %__iter_i = alloca i64, align 8, !dbg !47
  %d0 = alloca i64, align 8, !dbg !47
  store i64 0, ptr %__iter_i, align 8, !dbg !47
  br label %iter.cond, !dbg !47

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !47
  %cmp = icmp slt i64 %i, %len, !dbg !47
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !47

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !47
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !47
  store i64 %elem, ptr %d0, align 8, !dbg !47
  %d03 = load i64, ptr %d0, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %is.null = icmp eq i64 %d03, 0, !dbg !47
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !47

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !47
  %i.next = add i64 %i.inc, 1, !dbg !47
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !47
  br label %iter.cond, !dbg !47

iter.end:                                         ; preds = %iter.cond
  %file176 = load i64, ptr %file, align 8, !dbg !48
  %xm.ptr177 = inttoptr i64 %file176 to ptr, !dbg !48
  %fget178 = call i64 @File.__field_get_decls(ptr %xm.ptr177), !dbg !48
  %len179 = call i64 @List.len(i64 %fget178), !dbg !48
  %__iter_i180 = alloca i64, align 8, !dbg !48
  %d = alloca i64, align 8, !dbg !48
  store i64 0, ptr %__iter_i180, align 8, !dbg !48
  br label %iter.cond181, !dbg !48

tag.gep:                                          ; preds = %iter.body
  %subj.ptr = inttoptr i64 %d03 to ptr, !dbg !47
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !47
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !47
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !47
  br label %tag.done, !dbg !47

tag.null:                                         ; preds = %iter.body
  %tag.mask = and i64 %d03, 255, !dbg !47
  br label %tag.done, !dbg !47

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !47
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !47
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !47
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !47
  %ctag = zext i8 %ctag.i8 to i64, !dbg !47
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.arm167, %match.next163, %match.arm157, %match.arm147, %match.arm137, %match.arm124, %match.arm111, %match.arm98, %match.arm85, %match.arm72, %match.arm59, %match.arm46, %match.arm33, %match.arm20, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  br label %iter.inc, !dbg !47

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !47
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !47
  %existing_names4 = load i64, ptr %existing_names, align 8, !dbg !47
  %call5 = call i64 @FnDecl.__field_get_name(i64 %payload), !dbg !47
  %call6 = call i64 @List.push(i64 %existing_names4, i64 %call5), !dbg !47
  store i64 %call6, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Struct(), !dbg !47
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !47
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !47
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !47
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !47
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !47

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !47
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !47
  %existing_names17 = load i64, ptr %existing_names, align 8, !dbg !47
  %call18 = call i64 @StructDecl.__field_get_name(i64 %payload16), !dbg !47
  %call19 = call i64 @List.push(i64 %existing_names17, i64 %call18), !dbg !47
  store i64 %call19, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next13:                                     ; preds = %match.next
  %ctor.ptr21 = call ptr @Decl.Enum(), !dbg !47
  %ctag.ptr22 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr21, i32 0, i32 0, !dbg !47
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !47
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !47
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !47
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !47

match.arm20:                                      ; preds = %match.next13
  %subj.ptr227 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr28 = getelementptr inbounds nuw %Decl, ptr %subj.ptr227, i32 0, i32 1, !dbg !47
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !47
  %existing_names30 = load i64, ptr %existing_names, align 8, !dbg !47
  %call31 = call i64 @EnumDecl.__field_get_name(i64 %payload29), !dbg !47
  %call32 = call i64 @List.push(i64 %existing_names30, i64 %call31), !dbg !47
  store i64 %call32, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next26:                                     ; preds = %match.next13
  %ctor.ptr34 = call ptr @Decl.Trait(), !dbg !47
  %ctag.ptr35 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr34, i32 0, i32 0, !dbg !47
  %ctag.i836 = load i8, ptr %ctag.ptr35, align 1, !dbg !47
  %ctag37 = zext i8 %ctag.i836 to i64, !dbg !47
  %match.cmp38 = icmp eq i64 %tag, %ctag37, !dbg !47
  br i1 %match.cmp38, label %match.arm33, label %match.next39, !dbg !47

match.arm33:                                      ; preds = %match.next26
  %subj.ptr240 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr41 = getelementptr inbounds nuw %Decl, ptr %subj.ptr240, i32 0, i32 1, !dbg !47
  %payload42 = load i64, ptr %pay.ptr41, align 8, !dbg !47
  %existing_names43 = load i64, ptr %existing_names, align 8, !dbg !47
  %call44 = call i64 @TraitDecl.__field_get_name(i64 %payload42), !dbg !47
  %call45 = call i64 @List.push(i64 %existing_names43, i64 %call44), !dbg !47
  store i64 %call45, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next39:                                     ; preds = %match.next26
  %ctor.ptr47 = call ptr @Decl.Bitfield(), !dbg !47
  %ctag.ptr48 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr47, i32 0, i32 0, !dbg !47
  %ctag.i849 = load i8, ptr %ctag.ptr48, align 1, !dbg !47
  %ctag50 = zext i8 %ctag.i849 to i64, !dbg !47
  %match.cmp51 = icmp eq i64 %tag, %ctag50, !dbg !47
  br i1 %match.cmp51, label %match.arm46, label %match.next52, !dbg !47

match.arm46:                                      ; preds = %match.next39
  %subj.ptr253 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr54 = getelementptr inbounds nuw %Decl, ptr %subj.ptr253, i32 0, i32 1, !dbg !47
  %payload55 = load i64, ptr %pay.ptr54, align 8, !dbg !47
  %existing_names56 = load i64, ptr %existing_names, align 8, !dbg !47
  %call57 = call i64 @BitfieldDecl.__field_get_name(i64 %payload55), !dbg !47
  %call58 = call i64 @List.push(i64 %existing_names56, i64 %call57), !dbg !47
  store i64 %call58, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next52:                                     ; preds = %match.next39
  %ctor.ptr60 = call ptr @Decl.Register(), !dbg !47
  %ctag.ptr61 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr60, i32 0, i32 0, !dbg !47
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !47
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !47
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !47
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !47

match.arm59:                                      ; preds = %match.next52
  %subj.ptr266 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr67 = getelementptr inbounds nuw %Decl, ptr %subj.ptr266, i32 0, i32 1, !dbg !47
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !47
  %existing_names69 = load i64, ptr %existing_names, align 8, !dbg !47
  %call70 = call i64 @RegisterDecl.__field_get_name(i64 %payload68), !dbg !47
  %call71 = call i64 @List.push(i64 %existing_names69, i64 %call70), !dbg !47
  store i64 %call71, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next65:                                     ; preds = %match.next52
  %ctor.ptr73 = call ptr @Decl.Periph(), !dbg !47
  %ctag.ptr74 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr73, i32 0, i32 0, !dbg !47
  %ctag.i875 = load i8, ptr %ctag.ptr74, align 1, !dbg !47
  %ctag76 = zext i8 %ctag.i875 to i64, !dbg !47
  %match.cmp77 = icmp eq i64 %tag, %ctag76, !dbg !47
  br i1 %match.cmp77, label %match.arm72, label %match.next78, !dbg !47

match.arm72:                                      ; preds = %match.next65
  %subj.ptr279 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr80 = getelementptr inbounds nuw %Decl, ptr %subj.ptr279, i32 0, i32 1, !dbg !47
  %payload81 = load i64, ptr %pay.ptr80, align 8, !dbg !47
  %existing_names82 = load i64, ptr %existing_names, align 8, !dbg !47
  %call83 = call i64 @PeriphDecl.__field_get_name(i64 %payload81), !dbg !47
  %call84 = call i64 @List.push(i64 %existing_names82, i64 %call83), !dbg !47
  store i64 %call84, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next78:                                     ; preds = %match.next65
  %ctor.ptr86 = call ptr @Decl.Const(), !dbg !47
  %ctag.ptr87 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr86, i32 0, i32 0, !dbg !47
  %ctag.i888 = load i8, ptr %ctag.ptr87, align 1, !dbg !47
  %ctag89 = zext i8 %ctag.i888 to i64, !dbg !47
  %match.cmp90 = icmp eq i64 %tag, %ctag89, !dbg !47
  br i1 %match.cmp90, label %match.arm85, label %match.next91, !dbg !47

match.arm85:                                      ; preds = %match.next78
  %subj.ptr292 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr93 = getelementptr inbounds nuw %Decl, ptr %subj.ptr292, i32 0, i32 1, !dbg !47
  %payload94 = load i64, ptr %pay.ptr93, align 8, !dbg !47
  %existing_names95 = load i64, ptr %existing_names, align 8, !dbg !47
  %call96 = call i64 @ModuleConst.__field_get_name(i64 %payload94), !dbg !47
  %call97 = call i64 @List.push(i64 %existing_names95, i64 %call96), !dbg !47
  store i64 %call97, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next91:                                     ; preds = %match.next78
  %ctor.ptr99 = call ptr @Decl.Var(), !dbg !47
  %ctag.ptr100 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr99, i32 0, i32 0, !dbg !47
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !47
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !47
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !47
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !47

match.arm98:                                      ; preds = %match.next91
  %subj.ptr2105 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr106 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2105, i32 0, i32 1, !dbg !47
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !47
  %existing_names108 = load i64, ptr %existing_names, align 8, !dbg !47
  %call109 = call i64 @ModuleVar.__field_get_name(i64 %payload107), !dbg !47
  %call110 = call i64 @List.push(i64 %existing_names108, i64 %call109), !dbg !47
  store i64 %call110, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next104:                                    ; preds = %match.next91
  %ctor.ptr112 = call ptr @Decl.Feature(), !dbg !47
  %ctag.ptr113 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr112, i32 0, i32 0, !dbg !47
  %ctag.i8114 = load i8, ptr %ctag.ptr113, align 1, !dbg !47
  %ctag115 = zext i8 %ctag.i8114 to i64, !dbg !47
  %match.cmp116 = icmp eq i64 %tag, %ctag115, !dbg !47
  br i1 %match.cmp116, label %match.arm111, label %match.next117, !dbg !47

match.arm111:                                     ; preds = %match.next104
  %subj.ptr2118 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr119 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2118, i32 0, i32 1, !dbg !47
  %payload120 = load i64, ptr %pay.ptr119, align 8, !dbg !47
  %existing_names121 = load i64, ptr %existing_names, align 8, !dbg !47
  %call122 = call i64 @FeatureDecl.__field_get_name(i64 %payload120), !dbg !47
  %call123 = call i64 @List.push(i64 %existing_names121, i64 %call122), !dbg !47
  store i64 %call123, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next117:                                    ; preds = %match.next104
  %ctor.ptr125 = call ptr @Decl.TypeAlias(), !dbg !47
  %ctag.ptr126 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr125, i32 0, i32 0, !dbg !47
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !47
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !47
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !47
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !47

match.arm124:                                     ; preds = %match.next117
  %subj.ptr2131 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr132 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2131, i32 0, i32 1, !dbg !47
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !47
  %existing_names134 = load i64, ptr %existing_names, align 8, !dbg !47
  %call135 = call i64 @TypeAliasDecl.__field_get_name(i64 %payload133), !dbg !47
  %call136 = call i64 @List.push(i64 %existing_names134, i64 %call135), !dbg !47
  store i64 %call136, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next130:                                    ; preds = %match.next117
  %ctor.ptr138 = call ptr @Decl.Impl(), !dbg !47
  %ctag.ptr139 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr138, i32 0, i32 0, !dbg !47
  %ctag.i8140 = load i8, ptr %ctag.ptr139, align 1, !dbg !47
  %ctag141 = zext i8 %ctag.i8140 to i64, !dbg !47
  %match.cmp142 = icmp eq i64 %tag, %ctag141, !dbg !47
  br i1 %match.cmp142, label %match.arm137, label %match.next143, !dbg !47

match.arm137:                                     ; preds = %match.next130
  %subj.ptr2144 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr145 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2144, i32 0, i32 1, !dbg !47
  %payload146 = load i64, ptr %pay.ptr145, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next143:                                    ; preds = %match.next130
  %ctor.ptr148 = call ptr @Decl.Use(), !dbg !47
  %ctag.ptr149 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr148, i32 0, i32 0, !dbg !47
  %ctag.i8150 = load i8, ptr %ctag.ptr149, align 1, !dbg !47
  %ctag151 = zext i8 %ctag.i8150 to i64, !dbg !47
  %match.cmp152 = icmp eq i64 %tag, %ctag151, !dbg !47
  br i1 %match.cmp152, label %match.arm147, label %match.next153, !dbg !47

match.arm147:                                     ; preds = %match.next143
  %subj.ptr2154 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr155 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2154, i32 0, i32 1, !dbg !47
  %payload156 = load i64, ptr %pay.ptr155, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next153:                                    ; preds = %match.next143
  %ctor.ptr158 = call ptr @Decl.Test(), !dbg !47
  %ctag.ptr159 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr158, i32 0, i32 0, !dbg !47
  %ctag.i8160 = load i8, ptr %ctag.ptr159, align 1, !dbg !47
  %ctag161 = zext i8 %ctag.i8160 to i64, !dbg !47
  %match.cmp162 = icmp eq i64 %tag, %ctag161, !dbg !47
  br i1 %match.cmp162, label %match.arm157, label %match.next163, !dbg !47

match.arm157:                                     ; preds = %match.next153
  %subj.ptr2164 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr165 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2164, i32 0, i32 1, !dbg !47
  %payload166 = load i64, ptr %pay.ptr165, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next163:                                    ; preds = %match.next153
  %ctor.ptr168 = call ptr @Decl.ForeignBlock(), !dbg !47
  %ctag.ptr169 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr168, i32 0, i32 0, !dbg !47
  %ctag.i8170 = load i8, ptr %ctag.ptr169, align 1, !dbg !47
  %ctag171 = zext i8 %ctag.i8170 to i64, !dbg !47
  %match.cmp172 = icmp eq i64 %tag, %ctag171, !dbg !47
  br i1 %match.cmp172, label %match.arm167, label %match.end, !dbg !47

match.arm167:                                     ; preds = %match.next163
  %subj.ptr2173 = inttoptr i64 %d03 to ptr, !dbg !47
  %pay.ptr174 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2173, i32 0, i32 1, !dbg !47
  %payload175 = load i64, ptr %pay.ptr174, align 8, !dbg !47
  br label %match.end, !dbg !47

iter.cond181:                                     ; preds = %iter.inc183, %iter.end
  %i185 = load i64, ptr %__iter_i180, align 8, !dbg !48
  %cmp186 = icmp slt i64 %i185, %len179, !dbg !48
  br i1 %cmp186, label %iter.body182, label %iter.end184, !dbg !48

iter.body182:                                     ; preds = %iter.cond181
  %i.cur187 = load i64, ptr %__iter_i180, align 8, !dbg !48
  %elem188 = call i64 @List.__index(i64 %fget178, i64 %i.cur187), !dbg !48
  store i64 %elem188, ptr %d, align 8, !dbg !48
  %d189 = load i64, ptr %d, align 8, !dbg !48
  %match.res190 = alloca i64, align 8, !dbg !48
  store i64 0, ptr %match.res190, align 8, !dbg !48
  %is.null191 = icmp eq i64 %d189, 0, !dbg !48
  br i1 %is.null191, label %tag.null193, label %tag.gep192, !dbg !48

iter.inc183:                                      ; preds = %match.end201
  %i.inc460 = load i64, ptr %__iter_i180, align 8, !dbg !49
  %i.next461 = add i64 %i.inc460, 1, !dbg !49
  store i64 %i.next461, ptr %__iter_i180, align 8, !dbg !49
  br label %iter.cond181, !dbg !49

iter.end184:                                      ; preds = %iter.cond181
  %decls462 = load i64, ptr %decls, align 8, !dbg !50
  %self463 = load ptr, ptr %self, align 8, !dbg !50
  %v.i64464 = ptrtoint ptr %self463 to i64, !dbg !50
  %s.ptr465 = inttoptr i64 %v.i64464 to ptr, !dbg !50
  %field466 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr465, i32 0, i32 2, !dbg !50
  store i64 %decls462, ptr %field466, align 8, !dbg !50
  %decls467 = load i64, ptr %decls, align 8, !dbg !51
  %call468 = call i64 @List.len(i64 %decls467), !dbg !51
  %self469 = load ptr, ptr %self, align 8, !dbg !51
  %v.i64470 = ptrtoint ptr %self469 to i64, !dbg !51
  %s.ptr471 = inttoptr i64 %v.i64470 to ptr, !dbg !51
  %field472 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr471, i32 0, i32 3, !dbg !51
  store i64 %call468, ptr %field472, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %file473 = load i64, ptr %file, align 8, !dbg !52
  %xm.ptr474 = inttoptr i64 %file473 to ptr, !dbg !52
  %fget475 = call i64 @File.__field_get_filename(ptr %xm.ptr474), !dbg !52
  %field476 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %fget475, ptr %field476, align 8, !dbg !52
  %decls477 = load i64, ptr %decls, align 8, !dbg !52
  %field478 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %decls477, ptr %field478, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52

tag.gep192:                                       ; preds = %iter.body182
  %subj.ptr195 = inttoptr i64 %d189 to ptr, !dbg !48
  %tag.ptr196 = getelementptr inbounds nuw %Decl, ptr %subj.ptr195, i32 0, i32 0, !dbg !48
  %tag.i8197 = load i8, ptr %tag.ptr196, align 1, !dbg !48
  %tag.ext198 = zext i8 %tag.i8197 to i64, !dbg !48
  br label %tag.done194, !dbg !48

tag.null193:                                      ; preds = %iter.body182
  %tag.mask199 = and i64 %d189, 255, !dbg !48
  br label %tag.done194, !dbg !48

tag.done194:                                      ; preds = %tag.null193, %tag.gep192
  %tag200 = phi i64 [ %tag.ext198, %tag.gep192 ], [ %tag.mask199, %tag.null193 ], !dbg !48
  %ctor.ptr203 = call ptr @Decl.Fn(), !dbg !48
  %ctag.ptr204 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr203, i32 0, i32 0, !dbg !48
  %ctag.i8205 = load i8, ptr %ctag.ptr204, align 1, !dbg !48
  %ctag206 = zext i8 %ctag.i8205 to i64, !dbg !48
  %match.cmp207 = icmp eq i64 %tag200, %ctag206, !dbg !48
  br i1 %match.cmp207, label %match.arm202, label %match.next208, !dbg !48

match.end201:                                     ; preds = %match.arm450, %match.next446, %match.arm440, %match.arm430, %match.arm420, %match.arm410, %match.arm400, %match.arm390, %match.arm380, %match.arm370, %match.arm360, %match.arm341, %match.arm322, %match.arm303, %match.arm284, %merge229
  %match.val459 = load i64, ptr %match.res190, align 8, !dbg !49
  br label %iter.inc183, !dbg !49

match.arm202:                                     ; preds = %tag.done194
  %subj.ptr2209 = inttoptr i64 %d189 to ptr, !dbg !48
  %pay.ptr210 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2209, i32 0, i32 1, !dbg !48
  %payload211 = load i64, ptr %pay.ptr210, align 8, !dbg !48
  %call212 = call i64 @FnDecl.__field_get_effect(i64 %payload211), !dbg !53
  %fd_effect = alloca i64, align 8, !dbg !53
  store i64 %call212, ptr %fd_effect, align 8, !dbg !53
    #dbg_declare(ptr %fd_effect, !39, !DIExpression(), !54)
  %is_async = alloca i64, align 8, !dbg !55
  store i64 0, ptr %is_async, align 8, !dbg !55
    #dbg_declare(ptr %is_async, !40, !DIExpression(), !56)
  %match.res213 = alloca i64, align 8, !dbg !55
  store i64 0, ptr %match.res213, align 8, !dbg !55
  %tag214 = and i64 %call212, 255, !dbg !55
  %tag.val = call i64 @Option.Some(), !dbg !55
  %match.cmp217 = icmp eq i64 %tag214, %tag.val, !dbg !55
  br i1 %match.cmp217, label %match.arm216, label %match.next218, !dbg !55

match.next208:                                    ; preds = %tag.done194
  %ctor.ptr285 = call ptr @Decl.Struct(), !dbg !49
  %ctag.ptr286 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr285, i32 0, i32 0, !dbg !49
  %ctag.i8287 = load i8, ptr %ctag.ptr286, align 1, !dbg !49
  %ctag288 = zext i8 %ctag.i8287 to i64, !dbg !49
  %match.cmp289 = icmp eq i64 %tag200, %ctag288, !dbg !49
  br i1 %match.cmp289, label %match.arm284, label %match.next290, !dbg !49

match.end215:                                     ; preds = %match.arm221, %match.next218, %merge
  %match.val224 = load i64, ptr %match.res213, align 8, !dbg !57
  %is_async225 = load i64, ptr %is_async, align 8, !dbg !57
  %cond226 = trunc i64 %is_async225 to i1, !dbg !57
  br i1 %cond226, label %then227, label %else228, !dbg !57

match.arm216:                                     ; preds = %match.arm202
  %payload219 = ashr i64 %call212, 8, !dbg !55
  %call220 = call i64 @str_eq(i64 %payload219, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !55
  %cond = trunc i64 %call220 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

match.next218:                                    ; preds = %match.arm202
  %tag.val222 = call i64 @Option.None(), !dbg !57
  %match.cmp223 = icmp eq i64 %tag214, %tag.val222, !dbg !57
  br i1 %match.cmp223, label %match.arm221, label %match.end215, !dbg !57

then:                                             ; preds = %match.arm216
  store i64 1, ptr %is_async, align 8, !dbg !57
  br label %merge, !dbg !57

else:                                             ; preds = %match.arm216
  br label %merge, !dbg !57

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !57
  store i64 %ifval, ptr %match.res213, align 8, !dbg !57
  br label %match.end215, !dbg !57

match.arm221:                                     ; preds = %match.next218
  br label %match.end215, !dbg !57

then227:                                          ; preds = %match.end215
  %actx = alloca i64, align 8, !dbg !58
  %self230 = load ptr, ptr %self, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %self230 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %next_id = load i64, ptr %field, align 8, !dbg !58
  %call231 = call i64 @AsyncLowerCtx.new(i64 %next_id), !dbg !58
  store i64 %call231, ptr %actx, align 8, !dbg !58
    #dbg_declare(ptr %actx, !41, !DIExpression(), !59)
  %actx232 = load i64, ptr %actx, align 8, !dbg !60
  %existing_names233 = load i64, ptr %existing_names, align 8, !dbg !60
  %call234 = call i64 @lower_async_fn(i64 %actx232, i64 %payload211, i64 %existing_names233), !dbg !60
  %async_decls = alloca i64, align 8, !dbg !60
  store i64 %call234, ptr %async_decls, align 8, !dbg !60
    #dbg_declare(ptr %async_decls, !42, !DIExpression(), !61)
  %actx235 = load i64, ptr %actx, align 8, !dbg !62
  %call236 = call i64 @AsyncLowerCtx.get_next_id(i64 %actx235), !dbg !62
  %self237 = load ptr, ptr %self, align 8, !dbg !62
  %v.i64238 = ptrtoint ptr %self237 to i64, !dbg !62
  %s.ptr239 = inttoptr i64 %v.i64238 to ptr, !dbg !62
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr239, i32 0, i32 0, !dbg !62
  store i64 %call236, ptr %field240, align 8, !dbg !62
  %actx241 = load i64, ptr %actx, align 8, !dbg !63
  %xm.ptr242 = inttoptr i64 %actx241 to ptr, !dbg !63
  %fget243 = call i64 @AsyncLowerCtx.__field_get_errors(ptr %xm.ptr242), !dbg !63
  %len244 = call i64 @List.len(i64 %fget243), !dbg !63
  %__iter_i245 = alloca i64, align 8, !dbg !63
  %e = alloca i64, align 8, !dbg !63
  store i64 0, ptr %__iter_i245, align 8, !dbg !63
  br label %iter.cond246, !dbg !63

else228:                                          ; preds = %match.end215
  %decls277 = load i64, ptr %decls, align 8, !dbg !49
  %self278 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64279 = ptrtoint ptr %self278 to i64, !dbg !49
  %a.ptr = inttoptr i64 %v.i64279 to ptr, !dbg !49
  %a.ptr280 = inttoptr i64 %payload211 to ptr, !dbg !49
  %call281 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr280), !dbg !49
  %enum.ptr = call ptr @HirDecl.Fn(i64 %call281), !dbg !49
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !49
  %call282 = call i64 @List.push(i64 %decls277, i64 %enum.i64), !dbg !49
  br label %merge229, !dbg !49

merge229:                                         ; preds = %else228, %iter.end267
  %ifval283 = phi i64 [ 0, %iter.end267 ], [ %call282, %else228 ], !dbg !49
  store i64 %ifval283, ptr %match.res190, align 8, !dbg !49
  br label %match.end201, !dbg !49

iter.cond246:                                     ; preds = %iter.inc248, %then227
  %i250 = load i64, ptr %__iter_i245, align 8, !dbg !63
  %cmp251 = icmp slt i64 %i250, %len244, !dbg !63
  br i1 %cmp251, label %iter.body247, label %iter.end249, !dbg !63

iter.body247:                                     ; preds = %iter.cond246
  %i.cur252 = load i64, ptr %__iter_i245, align 8, !dbg !63
  %elem253 = call i64 @List.__index(i64 %fget243, i64 %i.cur252), !dbg !63
  store i64 %elem253, ptr %e, align 8, !dbg !63
  %self254 = load ptr, ptr %self, align 8, !dbg !63
  %v.i64255 = ptrtoint ptr %self254 to i64, !dbg !63
  %s.ptr256 = inttoptr i64 %v.i64255 to ptr, !dbg !63
  %field257 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr256, i32 0, i32 1, !dbg !63
  %errors = load i64, ptr %field257, align 8, !dbg !63
  %e258 = load i64, ptr %e, align 8, !dbg !63
  %call259 = call i64 @List.push(i64 %errors, i64 %e258), !dbg !63
  br label %iter.inc248, !dbg !63

iter.inc248:                                      ; preds = %iter.body247
  %i.inc260 = load i64, ptr %__iter_i245, align 8, !dbg !63
  %i.next261 = add i64 %i.inc260, 1, !dbg !63
  store i64 %i.next261, ptr %__iter_i245, align 8, !dbg !63
  br label %iter.cond246, !dbg !63

iter.end249:                                      ; preds = %iter.cond246
  %len262 = call i64 @List.len(i64 %call234), !dbg !49
  %__iter_i263 = alloca i64, align 8, !dbg !49
  %ad = alloca i64, align 8, !dbg !49
  store i64 0, ptr %__iter_i263, align 8, !dbg !49
  br label %iter.cond264, !dbg !49

iter.cond264:                                     ; preds = %iter.inc266, %iter.end249
  %i268 = load i64, ptr %__iter_i263, align 8, !dbg !49
  %cmp269 = icmp slt i64 %i268, %len262, !dbg !49
  br i1 %cmp269, label %iter.body265, label %iter.end267, !dbg !49

iter.body265:                                     ; preds = %iter.cond264
  %i.cur270 = load i64, ptr %__iter_i263, align 8, !dbg !49
  %elem271 = call i64 @List.__index(i64 %call234, i64 %i.cur270), !dbg !49
  store i64 %elem271, ptr %ad, align 8, !dbg !49
  %decls272 = load i64, ptr %decls, align 8, !dbg !49
  %ad273 = load i64, ptr %ad, align 8, !dbg !49
  %call274 = call i64 @List.push(i64 %decls272, i64 %ad273), !dbg !49
  br label %iter.inc266, !dbg !49

iter.inc266:                                      ; preds = %iter.body265
  %i.inc275 = load i64, ptr %__iter_i263, align 8, !dbg !49
  %i.next276 = add i64 %i.inc275, 1, !dbg !49
  store i64 %i.next276, ptr %__iter_i263, align 8, !dbg !49
  br label %iter.cond264, !dbg !49

iter.end267:                                      ; preds = %iter.cond264
  br label %merge229, !dbg !49

match.arm284:                                     ; preds = %match.next208
  %subj.ptr2291 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr292 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2291, i32 0, i32 1, !dbg !49
  %payload293 = load i64, ptr %pay.ptr292, align 8, !dbg !49
  %decls294 = load i64, ptr %decls, align 8, !dbg !49
  %self295 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64296 = ptrtoint ptr %self295 to i64, !dbg !49
  %a.ptr297 = inttoptr i64 %v.i64296 to ptr, !dbg !49
  %a.ptr298 = inttoptr i64 %payload293 to ptr, !dbg !49
  %call299 = call i64 @Lowerer.lower_struct_decl(ptr %a.ptr297, ptr %a.ptr298), !dbg !49
  %enum.ptr300 = call ptr @HirDecl.Struct(i64 %call299), !dbg !49
  %enum.i64301 = ptrtoint ptr %enum.ptr300 to i64, !dbg !49
  %call302 = call i64 @List.push(i64 %decls294, i64 %enum.i64301), !dbg !49
  store i64 %call302, ptr %match.res190, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next290:                                    ; preds = %match.next208
  %ctor.ptr304 = call ptr @Decl.Enum(), !dbg !49
  %ctag.ptr305 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr304, i32 0, i32 0, !dbg !49
  %ctag.i8306 = load i8, ptr %ctag.ptr305, align 1, !dbg !49
  %ctag307 = zext i8 %ctag.i8306 to i64, !dbg !49
  %match.cmp308 = icmp eq i64 %tag200, %ctag307, !dbg !49
  br i1 %match.cmp308, label %match.arm303, label %match.next309, !dbg !49

match.arm303:                                     ; preds = %match.next290
  %subj.ptr2310 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr311 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2310, i32 0, i32 1, !dbg !49
  %payload312 = load i64, ptr %pay.ptr311, align 8, !dbg !49
  %decls313 = load i64, ptr %decls, align 8, !dbg !49
  %self314 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64315 = ptrtoint ptr %self314 to i64, !dbg !49
  %a.ptr316 = inttoptr i64 %v.i64315 to ptr, !dbg !49
  %a.ptr317 = inttoptr i64 %payload312 to ptr, !dbg !49
  %call318 = call i64 @Lowerer.lower_enum_decl(ptr %a.ptr316, ptr %a.ptr317), !dbg !49
  %enum.ptr319 = call ptr @HirDecl.Enum(i64 %call318), !dbg !49
  %enum.i64320 = ptrtoint ptr %enum.ptr319 to i64, !dbg !49
  %call321 = call i64 @List.push(i64 %decls313, i64 %enum.i64320), !dbg !49
  store i64 %call321, ptr %match.res190, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next309:                                    ; preds = %match.next290
  %ctor.ptr323 = call ptr @Decl.Impl(), !dbg !49
  %ctag.ptr324 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr323, i32 0, i32 0, !dbg !49
  %ctag.i8325 = load i8, ptr %ctag.ptr324, align 1, !dbg !49
  %ctag326 = zext i8 %ctag.i8325 to i64, !dbg !49
  %match.cmp327 = icmp eq i64 %tag200, %ctag326, !dbg !49
  br i1 %match.cmp327, label %match.arm322, label %match.next328, !dbg !49

match.arm322:                                     ; preds = %match.next309
  %subj.ptr2329 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr330 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2329, i32 0, i32 1, !dbg !49
  %payload331 = load i64, ptr %pay.ptr330, align 8, !dbg !49
  %decls332 = load i64, ptr %decls, align 8, !dbg !49
  %self333 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64334 = ptrtoint ptr %self333 to i64, !dbg !49
  %a.ptr335 = inttoptr i64 %v.i64334 to ptr, !dbg !49
  %a.ptr336 = inttoptr i64 %payload331 to ptr, !dbg !49
  %call337 = call i64 @Lowerer.lower_impl_decl(ptr %a.ptr335, ptr %a.ptr336), !dbg !49
  %enum.ptr338 = call ptr @HirDecl.Impl(i64 %call337), !dbg !49
  %enum.i64339 = ptrtoint ptr %enum.ptr338 to i64, !dbg !49
  %call340 = call i64 @List.push(i64 %decls332, i64 %enum.i64339), !dbg !49
  store i64 %call340, ptr %match.res190, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next328:                                    ; preds = %match.next309
  %ctor.ptr342 = call ptr @Decl.Trait(), !dbg !49
  %ctag.ptr343 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr342, i32 0, i32 0, !dbg !49
  %ctag.i8344 = load i8, ptr %ctag.ptr343, align 1, !dbg !49
  %ctag345 = zext i8 %ctag.i8344 to i64, !dbg !49
  %match.cmp346 = icmp eq i64 %tag200, %ctag345, !dbg !49
  br i1 %match.cmp346, label %match.arm341, label %match.next347, !dbg !49

match.arm341:                                     ; preds = %match.next328
  %subj.ptr2348 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr349 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2348, i32 0, i32 1, !dbg !49
  %payload350 = load i64, ptr %pay.ptr349, align 8, !dbg !49
  %decls351 = load i64, ptr %decls, align 8, !dbg !49
  %self352 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64353 = ptrtoint ptr %self352 to i64, !dbg !49
  %a.ptr354 = inttoptr i64 %v.i64353 to ptr, !dbg !49
  %a.ptr355 = inttoptr i64 %payload350 to ptr, !dbg !49
  %call356 = call i64 @Lowerer.lower_trait_decl(ptr %a.ptr354, ptr %a.ptr355), !dbg !49
  %enum.ptr357 = call ptr @HirDecl.Trait(i64 %call356), !dbg !49
  %enum.i64358 = ptrtoint ptr %enum.ptr357 to i64, !dbg !49
  %call359 = call i64 @List.push(i64 %decls351, i64 %enum.i64358), !dbg !49
  store i64 %call359, ptr %match.res190, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next347:                                    ; preds = %match.next328
  %ctor.ptr361 = call ptr @Decl.Use(), !dbg !49
  %ctag.ptr362 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr361, i32 0, i32 0, !dbg !49
  %ctag.i8363 = load i8, ptr %ctag.ptr362, align 1, !dbg !49
  %ctag364 = zext i8 %ctag.i8363 to i64, !dbg !49
  %match.cmp365 = icmp eq i64 %tag200, %ctag364, !dbg !49
  br i1 %match.cmp365, label %match.arm360, label %match.next366, !dbg !49

match.arm360:                                     ; preds = %match.next347
  %subj.ptr2367 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr368 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2367, i32 0, i32 1, !dbg !49
  %payload369 = load i64, ptr %pay.ptr368, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next366:                                    ; preds = %match.next347
  %ctor.ptr371 = call ptr @Decl.Test(), !dbg !49
  %ctag.ptr372 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr371, i32 0, i32 0, !dbg !49
  %ctag.i8373 = load i8, ptr %ctag.ptr372, align 1, !dbg !49
  %ctag374 = zext i8 %ctag.i8373 to i64, !dbg !49
  %match.cmp375 = icmp eq i64 %tag200, %ctag374, !dbg !49
  br i1 %match.cmp375, label %match.arm370, label %match.next376, !dbg !49

match.arm370:                                     ; preds = %match.next366
  %subj.ptr2377 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr378 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2377, i32 0, i32 1, !dbg !49
  %payload379 = load i64, ptr %pay.ptr378, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next376:                                    ; preds = %match.next366
  %ctor.ptr381 = call ptr @Decl.TypeAlias(), !dbg !49
  %ctag.ptr382 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr381, i32 0, i32 0, !dbg !49
  %ctag.i8383 = load i8, ptr %ctag.ptr382, align 1, !dbg !49
  %ctag384 = zext i8 %ctag.i8383 to i64, !dbg !49
  %match.cmp385 = icmp eq i64 %tag200, %ctag384, !dbg !49
  br i1 %match.cmp385, label %match.arm380, label %match.next386, !dbg !49

match.arm380:                                     ; preds = %match.next376
  %subj.ptr2387 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr388 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2387, i32 0, i32 1, !dbg !49
  %payload389 = load i64, ptr %pay.ptr388, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next386:                                    ; preds = %match.next376
  %ctor.ptr391 = call ptr @Decl.Bitfield(), !dbg !49
  %ctag.ptr392 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr391, i32 0, i32 0, !dbg !49
  %ctag.i8393 = load i8, ptr %ctag.ptr392, align 1, !dbg !49
  %ctag394 = zext i8 %ctag.i8393 to i64, !dbg !49
  %match.cmp395 = icmp eq i64 %tag200, %ctag394, !dbg !49
  br i1 %match.cmp395, label %match.arm390, label %match.next396, !dbg !49

match.arm390:                                     ; preds = %match.next386
  %subj.ptr2397 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr398 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2397, i32 0, i32 1, !dbg !49
  %payload399 = load i64, ptr %pay.ptr398, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next396:                                    ; preds = %match.next386
  %ctor.ptr401 = call ptr @Decl.Register(), !dbg !49
  %ctag.ptr402 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr401, i32 0, i32 0, !dbg !49
  %ctag.i8403 = load i8, ptr %ctag.ptr402, align 1, !dbg !49
  %ctag404 = zext i8 %ctag.i8403 to i64, !dbg !49
  %match.cmp405 = icmp eq i64 %tag200, %ctag404, !dbg !49
  br i1 %match.cmp405, label %match.arm400, label %match.next406, !dbg !49

match.arm400:                                     ; preds = %match.next396
  %subj.ptr2407 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr408 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2407, i32 0, i32 1, !dbg !49
  %payload409 = load i64, ptr %pay.ptr408, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next406:                                    ; preds = %match.next396
  %ctor.ptr411 = call ptr @Decl.Periph(), !dbg !49
  %ctag.ptr412 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr411, i32 0, i32 0, !dbg !49
  %ctag.i8413 = load i8, ptr %ctag.ptr412, align 1, !dbg !49
  %ctag414 = zext i8 %ctag.i8413 to i64, !dbg !49
  %match.cmp415 = icmp eq i64 %tag200, %ctag414, !dbg !49
  br i1 %match.cmp415, label %match.arm410, label %match.next416, !dbg !49

match.arm410:                                     ; preds = %match.next406
  %subj.ptr2417 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr418 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2417, i32 0, i32 1, !dbg !49
  %payload419 = load i64, ptr %pay.ptr418, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next416:                                    ; preds = %match.next406
  %ctor.ptr421 = call ptr @Decl.Const(), !dbg !49
  %ctag.ptr422 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr421, i32 0, i32 0, !dbg !49
  %ctag.i8423 = load i8, ptr %ctag.ptr422, align 1, !dbg !49
  %ctag424 = zext i8 %ctag.i8423 to i64, !dbg !49
  %match.cmp425 = icmp eq i64 %tag200, %ctag424, !dbg !49
  br i1 %match.cmp425, label %match.arm420, label %match.next426, !dbg !49

match.arm420:                                     ; preds = %match.next416
  %subj.ptr2427 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr428 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2427, i32 0, i32 1, !dbg !49
  %payload429 = load i64, ptr %pay.ptr428, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next426:                                    ; preds = %match.next416
  %ctor.ptr431 = call ptr @Decl.Var(), !dbg !49
  %ctag.ptr432 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr431, i32 0, i32 0, !dbg !49
  %ctag.i8433 = load i8, ptr %ctag.ptr432, align 1, !dbg !49
  %ctag434 = zext i8 %ctag.i8433 to i64, !dbg !49
  %match.cmp435 = icmp eq i64 %tag200, %ctag434, !dbg !49
  br i1 %match.cmp435, label %match.arm430, label %match.next436, !dbg !49

match.arm430:                                     ; preds = %match.next426
  %subj.ptr2437 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr438 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2437, i32 0, i32 1, !dbg !49
  %payload439 = load i64, ptr %pay.ptr438, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next436:                                    ; preds = %match.next426
  %ctor.ptr441 = call ptr @Decl.Feature(), !dbg !49
  %ctag.ptr442 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr441, i32 0, i32 0, !dbg !49
  %ctag.i8443 = load i8, ptr %ctag.ptr442, align 1, !dbg !49
  %ctag444 = zext i8 %ctag.i8443 to i64, !dbg !49
  %match.cmp445 = icmp eq i64 %tag200, %ctag444, !dbg !49
  br i1 %match.cmp445, label %match.arm440, label %match.next446, !dbg !49

match.arm440:                                     ; preds = %match.next436
  %subj.ptr2447 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr448 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2447, i32 0, i32 1, !dbg !49
  %payload449 = load i64, ptr %pay.ptr448, align 8, !dbg !49
  br label %match.end201, !dbg !49

match.next446:                                    ; preds = %match.next436
  %ctor.ptr451 = call ptr @Decl.ForeignBlock(), !dbg !49
  %ctag.ptr452 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr451, i32 0, i32 0, !dbg !49
  %ctag.i8453 = load i8, ptr %ctag.ptr452, align 1, !dbg !49
  %ctag454 = zext i8 %ctag.i8453 to i64, !dbg !49
  %match.cmp455 = icmp eq i64 %tag200, %ctag454, !dbg !49
  br i1 %match.cmp455, label %match.arm450, label %match.end201, !dbg !49

match.arm450:                                     ; preds = %match.next446
  %subj.ptr2456 = inttoptr i64 %d189 to ptr, !dbg !49
  %pay.ptr457 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2456, i32 0, i32 1, !dbg !49
  %payload458 = load i64, ptr %pay.ptr457, align 8, !dbg !49
  br label %match.end201, !dbg !49
}

declare i64 @File.__field_get_decls(i64)

declare ptr @Decl.Fn(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare ptr @Decl.Struct(i64)

declare i64 @StructDecl.__field_get_name(i64)

declare ptr @Decl.Enum(i64)

declare i64 @EnumDecl.__field_get_name(i64)

declare ptr @Decl.Trait(i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @Decl.Bitfield()

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @Decl.Register()

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @Decl.Periph()

declare i64 @PeriphDecl.__field_get_name(i64)

declare ptr @Decl.Const(i64)

declare i64 @ModuleConst.__field_get_name(i64)

declare ptr @Decl.Var(i64)

declare i64 @ModuleVar.__field_get_name(i64)

declare i64 @Decl.Feature()

declare i64 @FeatureDecl.__field_get_name(i64)

declare ptr @Decl.TypeAlias(i64)

declare i64 @TypeAliasDecl.__field_get_name(i64)

declare ptr @Decl.Impl(i64)

declare ptr @Decl.Use(i64)

declare ptr @Decl.Test(i64)

declare i64 @Decl.ForeignBlock()

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @AsyncLowerCtx.new(i64)

declare i64 @lower_async_fn(i64, i64, i64)

declare i64 @AsyncLowerCtx.get_next_id(i64)

declare i64 @AsyncLowerCtx.__field_get_errors(i64)

declare ptr @HirDecl.Fn(i64)

define i64 @Lowerer.lower_fn_decl(ptr %0, ptr %1) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %d = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %d, align 8, !dbg !52
  %self1 = load ptr, ptr %self, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !73
  %scope_depth = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %scope_depth, align 8, !dbg !73
    #dbg_declare(ptr %scope_depth, !66, !DIExpression(), !74)
  %self2 = load ptr, ptr %self, align 8, !dbg !75
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !75
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !75
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !75
  %id = alloca i64, align 8, !dbg !75
  store i64 %call5, ptr %id, align 8, !dbg !75
    #dbg_declare(ptr %id, !67, !DIExpression(), !76)
  %params = alloca i64, align 8, !dbg !77
  %call6 = call i64 @List.new(), !dbg !77
  store i64 %call6, ptr %params, align 8, !dbg !77
    #dbg_declare(ptr %params, !68, !DIExpression(), !78)
  %d7 = load i64, ptr %d, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %d7 to ptr, !dbg !79
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !79
  %len = call i64 @List.len(i64 %fget), !dbg !79
  %__iter_i = alloca i64, align 8, !dbg !79
  %p = alloca i64, align 8, !dbg !79
  store i64 0, ptr %__iter_i, align 8, !dbg !79
  br label %iter.cond, !dbg !79

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !79
  %cmp = icmp slt i64 %i, %len, !dbg !79
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !79

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !79
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !79
  store i64 %elem, ptr %p, align 8, !dbg !79
  %self8 = load ptr, ptr %self, align 8, !dbg !80
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !80
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !80
  %call11 = call i64 @Lowerer.next_binding_id(ptr %a.ptr10), !dbg !80
  %pid = alloca i64, align 8, !dbg !80
  store i64 %call11, ptr %pid, align 8, !dbg !80
    #dbg_declare(ptr %pid, !69, !DIExpression(), !81)
  %p12 = load i64, ptr %p, align 8, !dbg !82
  %call13 = call i64 @Param.__field_get_name(i64 %p12), !dbg !82
  %pname = alloca i64, align 8, !dbg !82
  store i64 %call13, ptr %pname, align 8, !dbg !82
    #dbg_declare(ptr %pname, !70, !DIExpression(), !83)
  %p14 = load i64, ptr %p, align 8, !dbg !84
  %call15 = call i64 @Param.__field_get_pos(i64 %p14), !dbg !84
  %ppos = alloca i64, align 8, !dbg !84
  store i64 %call15, ptr %ppos, align 8, !dbg !84
    #dbg_declare(ptr %ppos, !71, !DIExpression(), !85)
  %self16 = load ptr, ptr %self, align 8, !dbg !84
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !84
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !84
  %a.ptr19 = inttoptr i64 %call13 to ptr, !dbg !84
  call void @Lowerer.register_binding(ptr %a.ptr18, ptr %a.ptr19, i64 %call11), !dbg !84
  %params20 = load i64, ptr %params, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %call13, ptr %field, align 8, !dbg !84
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %call11, ptr %field21, align 8, !dbg !84
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %call15, ptr %field22, align 8, !dbg !84
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !84
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %TYPE_VOID, ptr %field23, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  %call24 = call i64 @List.push(i64 %params20, i64 %struct.i64), !dbg !84
  br label %iter.inc, !dbg !84

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !84
  %i.next = add i64 %i.inc, 1, !dbg !84
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !84
  br label %iter.cond, !dbg !84

iter.end:                                         ; preds = %iter.cond
  %self25 = load ptr, ptr %self, align 8, !dbg !86
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !86
  %d27 = load i64, ptr %d, align 8, !dbg !86
  %xm.ptr28 = inttoptr i64 %d27 to ptr, !dbg !86
  %fget29 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr28), !dbg !86
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !86
  %a.ptr31 = inttoptr i64 %fget29 to ptr, !dbg !86
  %call32 = call i64 @Lowerer.lower_block(ptr %a.ptr30, ptr %a.ptr31), !dbg !86
  %body = alloca i64, align 8, !dbg !86
  store i64 %call32, ptr %body, align 8, !dbg !86
    #dbg_declare(ptr %body, !72, !DIExpression(), !87)
  %self33 = load ptr, ptr %self, align 8, !dbg !86
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !86
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !86
  call void @Lowerer.restore_scope(ptr %a.ptr35, i64 %call), !dbg !86
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %d37 = load i64, ptr %d, align 8, !dbg !88
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !88
  %fget39 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr38), !dbg !88
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !88
  store i64 %fget39, ptr %field40, align 8, !dbg !88
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !88
  store i64 %call5, ptr %field41, align 8, !dbg !88
  %d42 = load i64, ptr %d, align 8, !dbg !88
  %xm.ptr43 = inttoptr i64 %d42 to ptr, !dbg !88
  %fget44 = call i64 @FnDecl.__field_get_pos(ptr %xm.ptr43), !dbg !88
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !88
  store i64 %fget44, ptr %field45, align 8, !dbg !88
  %params46 = load i64, ptr %params, align 8, !dbg !88
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !88
  store i64 %params46, ptr %field47, align 8, !dbg !88
  %TYPE_VOID48 = load i64, ptr @TYPE_VOID, align 8, !dbg !88
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !88
  store i64 %TYPE_VOID48, ptr %field49, align 8, !dbg !88
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 5, !dbg !88
  store i64 %call32, ptr %field50, align 8, !dbg !88
  %d51 = load i64, ptr %d, align 8, !dbg !88
  %xm.ptr52 = inttoptr i64 %d51 to ptr, !dbg !88
  %fget53 = call i64 @FnDecl.__field_get_is_pub(ptr %xm.ptr52), !dbg !88
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 6, !dbg !88
  store i64 %fget53, ptr %field54, align 8, !dbg !88
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 7, !dbg !88
  store i64 0, ptr %field55, align 8, !dbg !88
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 8, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field56, align 8, !dbg !88
  %struct.i6457 = ptrtoint ptr %struct36 to i64, !dbg !88
  ret i64 %struct.i6457, !dbg !88
}

declare ptr @HirDecl.Struct(i64)

define i64 @Lowerer.lower_struct_decl(ptr %0, ptr %1) !dbg !89 {
entry:
  %self = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %self, align 8, !dbg !88
  %d = alloca ptr, align 8, !dbg !88
  store ptr %1, ptr %d, align 8, !dbg !88
  %fields = alloca i64, align 8, !dbg !95
  %call = call i64 @List.new(), !dbg !95
  store i64 %call, ptr %fields, align 8, !dbg !95
    #dbg_declare(ptr %fields, !91, !DIExpression(), !96)
  %d1 = load i64, ptr %d, align 8, !dbg !97
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !97
  %fget = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr), !dbg !97
  %len = call i64 @List.len(i64 %fget), !dbg !97
  %__iter_i = alloca i64, align 8, !dbg !97
  %f = alloca i64, align 8, !dbg !97
  store i64 0, ptr %__iter_i, align 8, !dbg !97
  br label %iter.cond, !dbg !97

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !97
  %cmp = icmp slt i64 %i, %len, !dbg !97
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !97

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !97
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !97
  store i64 %elem, ptr %f, align 8, !dbg !97
  %f2 = load i64, ptr %f, align 8, !dbg !98
  %call3 = call i64 @FieldDecl.__field_get_name(i64 %f2), !dbg !98
  %fname = alloca i64, align 8, !dbg !98
  store i64 %call3, ptr %fname, align 8, !dbg !98
    #dbg_declare(ptr %fname, !92, !DIExpression(), !99)
  %f4 = load i64, ptr %f, align 8, !dbg !100
  %call5 = call i64 @FieldDecl.__field_get_pos(i64 %f4), !dbg !100
  %fpos = alloca i64, align 8, !dbg !100
  store i64 %call5, ptr %fpos, align 8, !dbg !100
    #dbg_declare(ptr %fpos, !93, !DIExpression(), !101)
  %fields6 = load i64, ptr %fields, align 8, !dbg !100
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %call3, ptr %field, align 8, !dbg !100
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 %call5, ptr %field7, align 8, !dbg !100
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !100
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 %TYPE_VOID, ptr %field8, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %call9 = call i64 @List.push(i64 %fields6, i64 %struct.i64), !dbg !100
  br label %iter.inc, !dbg !100

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !100
  %i.next = add i64 %i.inc, 1, !dbg !100
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !100
  br label %iter.cond, !dbg !100

iter.end:                                         ; preds = %iter.cond
  %methods = alloca i64, align 8, !dbg !102
  %call10 = call i64 @List.new(), !dbg !102
  store i64 %call10, ptr %methods, align 8, !dbg !102
    #dbg_declare(ptr %methods, !94, !DIExpression(), !103)
  %d11 = load i64, ptr %d, align 8, !dbg !104
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !104
  %fget13 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr12), !dbg !104
  %len14 = call i64 @List.len(i64 %fget13), !dbg !104
  %__iter_i15 = alloca i64, align 8, !dbg !104
  %m = alloca i64, align 8, !dbg !104
  store i64 0, ptr %__iter_i15, align 8, !dbg !104
  br label %iter.cond16, !dbg !104

iter.cond16:                                      ; preds = %iter.inc18, %iter.end
  %i20 = load i64, ptr %__iter_i15, align 8, !dbg !104
  %cmp21 = icmp slt i64 %i20, %len14, !dbg !104
  br i1 %cmp21, label %iter.body17, label %iter.end19, !dbg !104

iter.body17:                                      ; preds = %iter.cond16
  %i.cur22 = load i64, ptr %__iter_i15, align 8, !dbg !104
  %elem23 = call i64 @List.__index(i64 %fget13, i64 %i.cur22), !dbg !104
  store i64 %elem23, ptr %m, align 8, !dbg !104
  %methods24 = load i64, ptr %methods, align 8, !dbg !104
  %self25 = load ptr, ptr %self, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %self25 to i64, !dbg !104
  %m26 = load i64, ptr %m, align 8, !dbg !104
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %a.ptr27 = inttoptr i64 %m26 to ptr, !dbg !104
  %call28 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr27), !dbg !104
  %call29 = call i64 @List.push(i64 %methods24, i64 %call28), !dbg !104
  br label %iter.inc18, !dbg !104

iter.inc18:                                       ; preds = %iter.body17
  %i.inc30 = load i64, ptr %__iter_i15, align 8, !dbg !104
  %i.next31 = add i64 %i.inc30, 1, !dbg !104
  store i64 %i.next31, ptr %__iter_i15, align 8, !dbg !104
  br label %iter.cond16, !dbg !104

iter.end19:                                       ; preds = %iter.cond16
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %d33 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr34 = inttoptr i64 %d33 to ptr, !dbg !105
  %fget35 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr34), !dbg !105
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !105
  store i64 %fget35, ptr %field36, align 8, !dbg !105
  %d37 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !105
  %fget39 = call i64 @StructDecl.__field_get_pos(ptr %xm.ptr38), !dbg !105
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !105
  store i64 %fget39, ptr %field40, align 8, !dbg !105
  %fields41 = load i64, ptr %fields, align 8, !dbg !105
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !105
  store i64 %fields41, ptr %field42, align 8, !dbg !105
  %methods43 = load i64, ptr %methods, align 8, !dbg !105
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !105
  store i64 %methods43, ptr %field44, align 8, !dbg !105
  %d45 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr46 = inttoptr i64 %d45 to ptr, !dbg !105
  %fget47 = call i64 @StructDecl.__field_get_is_pub(ptr %xm.ptr46), !dbg !105
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !105
  store i64 %fget47, ptr %field48, align 8, !dbg !105
  %struct.i6449 = ptrtoint ptr %struct32 to i64, !dbg !105
  ret i64 %struct.i6449, !dbg !105
}

declare ptr @HirDecl.Enum(i64)

define i64 @Lowerer.lower_enum_decl(ptr %0, ptr %1) !dbg !106 {
entry:
  %self = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %self, align 8, !dbg !105
  %d = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %d, align 8, !dbg !105
  %variants = alloca i64, align 8, !dbg !111
  %call = call i64 @List.new(), !dbg !111
  store i64 %call, ptr %variants, align 8, !dbg !111
    #dbg_declare(ptr %variants, !108, !DIExpression(), !112)
  %d1 = load i64, ptr %d, align 8, !dbg !113
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !113
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !113
  %len = call i64 @List.len(i64 %fget), !dbg !113
  %__iter_i = alloca i64, align 8, !dbg !113
  %v = alloca i64, align 8, !dbg !113
  store i64 0, ptr %__iter_i, align 8, !dbg !113
  br label %iter.cond, !dbg !113

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !113
  %cmp = icmp slt i64 %i, %len, !dbg !113
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !113

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !113
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !113
  store i64 %elem, ptr %v, align 8, !dbg !113
  %v2 = load i64, ptr %v, align 8, !dbg !114
  %call3 = call i64 @VariantDecl.__field_get_name(i64 %v2), !dbg !114
  %vname = alloca i64, align 8, !dbg !114
  store i64 %call3, ptr %vname, align 8, !dbg !114
    #dbg_declare(ptr %vname, !109, !DIExpression(), !115)
  %v4 = load i64, ptr %v, align 8, !dbg !116
  %call5 = call i64 @VariantDecl.__field_get_pos(i64 %v4), !dbg !116
  %vpos = alloca i64, align 8, !dbg !116
  store i64 %call5, ptr %vpos, align 8, !dbg !116
    #dbg_declare(ptr %vpos, !110, !DIExpression(), !117)
  %variants6 = load i64, ptr %variants, align 8, !dbg !116
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !116
  store i64 %call3, ptr %field, align 8, !dbg !116
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !116
  store i64 %call5, ptr %field7, align 8, !dbg !116
  %call8 = call i64 @List.new(), !dbg !116
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !116
  store i64 %call8, ptr %field9, align 8, !dbg !116
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !116
  %call10 = call i64 @List.push(i64 %variants6, i64 %struct.i64), !dbg !116
  br label %iter.inc, !dbg !116

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !116
  %i.next = add i64 %i.inc, 1, !dbg !116
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !116
  br label %iter.cond, !dbg !116

iter.end:                                         ; preds = %iter.cond
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !118
  %d12 = load i64, ptr %d, align 8, !dbg !118
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !118
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !118
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !118
  store i64 %fget14, ptr %field15, align 8, !dbg !118
  %d16 = load i64, ptr %d, align 8, !dbg !118
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !118
  %fget18 = call i64 @EnumDecl.__field_get_pos(ptr %xm.ptr17), !dbg !118
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !118
  store i64 %fget18, ptr %field19, align 8, !dbg !118
  %variants20 = load i64, ptr %variants, align 8, !dbg !118
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 2, !dbg !118
  store i64 %variants20, ptr %field21, align 8, !dbg !118
  %d22 = load i64, ptr %d, align 8, !dbg !118
  %xm.ptr23 = inttoptr i64 %d22 to ptr, !dbg !118
  %fget24 = call i64 @EnumDecl.__field_get_is_pub(ptr %xm.ptr23), !dbg !118
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 3, !dbg !118
  store i64 %fget24, ptr %field25, align 8, !dbg !118
  %struct.i6426 = ptrtoint ptr %struct11 to i64, !dbg !118
  ret i64 %struct.i6426, !dbg !118
}

declare ptr @HirDecl.Impl(i64)

define i64 @Lowerer.lower_impl_decl(ptr %0, ptr %1) !dbg !119 {
entry:
  %self = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %self, align 8, !dbg !118
  %d = alloca ptr, align 8, !dbg !118
  store ptr %1, ptr %d, align 8, !dbg !118
  %methods = alloca i64, align 8, !dbg !122
  %call = call i64 @List.new(), !dbg !122
  store i64 %call, ptr %methods, align 8, !dbg !122
    #dbg_declare(ptr %methods, !121, !DIExpression(), !123)
  %d1 = load i64, ptr %d, align 8, !dbg !124
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !124
  %fget = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr), !dbg !124
  %len = call i64 @List.len(i64 %fget), !dbg !124
  %__iter_i = alloca i64, align 8, !dbg !124
  %m = alloca i64, align 8, !dbg !124
  store i64 0, ptr %__iter_i, align 8, !dbg !124
  br label %iter.cond, !dbg !124

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !124
  %cmp = icmp slt i64 %i, %len, !dbg !124
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !124

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !124
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !124
  store i64 %elem, ptr %m, align 8, !dbg !124
  %methods2 = load i64, ptr %methods, align 8, !dbg !124
  %self3 = load ptr, ptr %self, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !124
  %m4 = load i64, ptr %m, align 8, !dbg !124
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !124
  %call6 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !124
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !124
  br label %iter.inc, !dbg !124

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !124
  %i.next = add i64 %i.inc, 1, !dbg !124
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !124
  br label %iter.cond, !dbg !124

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %d8 = load i64, ptr %d, align 8, !dbg !125
  %xm.ptr9 = inttoptr i64 %d8 to ptr, !dbg !125
  %fget10 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr9), !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %fget10, ptr %field, align 8, !dbg !125
  %d11 = load i64, ptr %d, align 8, !dbg !125
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !125
  %fget13 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr12), !dbg !125
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %fget13, ptr %field14, align 8, !dbg !125
  %d15 = load i64, ptr %d, align 8, !dbg !125
  %xm.ptr16 = inttoptr i64 %d15 to ptr, !dbg !125
  %fget17 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr16), !dbg !125
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 %fget17, ptr %field18, align 8, !dbg !125
  %methods19 = load i64, ptr %methods, align 8, !dbg !125
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !125
  store i64 %methods19, ptr %field20, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  ret i64 %struct.i64, !dbg !125
}

declare ptr @HirDecl.Trait(i64)

define i64 @Lowerer.lower_trait_decl(ptr %0, ptr %1) !dbg !126 {
entry:
  %self = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %self, align 8, !dbg !125
  %d = alloca ptr, align 8, !dbg !125
  store ptr %1, ptr %d, align 8, !dbg !125
  %methods = alloca i64, align 8, !dbg !129
  %call = call i64 @List.new(), !dbg !129
  store i64 %call, ptr %methods, align 8, !dbg !129
    #dbg_declare(ptr %methods, !128, !DIExpression(), !130)
  %d1 = load i64, ptr %d, align 8, !dbg !131
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !131
  %fget = call i64 @TraitDecl.__field_get_methods(ptr %xm.ptr), !dbg !131
  %len = call i64 @List.len(i64 %fget), !dbg !131
  %__iter_i = alloca i64, align 8, !dbg !131
  %m = alloca i64, align 8, !dbg !131
  store i64 0, ptr %__iter_i, align 8, !dbg !131
  br label %iter.cond, !dbg !131

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !131
  %cmp = icmp slt i64 %i, %len, !dbg !131
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !131

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !131
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !131
  store i64 %elem, ptr %m, align 8, !dbg !131
  %methods2 = load i64, ptr %methods, align 8, !dbg !131
  %self3 = load ptr, ptr %self, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !131
  %m4 = load i64, ptr %m, align 8, !dbg !131
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !131
  %call6 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !131
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !131
  br label %iter.inc, !dbg !131

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !131
  %i.next = add i64 %i.inc, 1, !dbg !131
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !131
  br label %iter.cond, !dbg !131

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !132
  %d8 = load i64, ptr %d, align 8, !dbg !132
  %xm.ptr9 = inttoptr i64 %d8 to ptr, !dbg !132
  %fget10 = call i64 @TraitDecl.__field_get_name(ptr %xm.ptr9), !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !132
  store i64 %fget10, ptr %field, align 8, !dbg !132
  %d11 = load i64, ptr %d, align 8, !dbg !132
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !132
  %fget13 = call i64 @TraitDecl.__field_get_pos(ptr %xm.ptr12), !dbg !132
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !132
  store i64 %fget13, ptr %field14, align 8, !dbg !132
  %methods15 = load i64, ptr %methods, align 8, !dbg !132
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !132
  store i64 %methods15, ptr %field16, align 8, !dbg !132
  %d17 = load i64, ptr %d, align 8, !dbg !132
  %xm.ptr18 = inttoptr i64 %d17 to ptr, !dbg !132
  %fget19 = call i64 @TraitDecl.__field_get_is_pub(ptr %xm.ptr18), !dbg !132
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !132
  store i64 %fget19, ptr %field20, align 8, !dbg !132
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !132
  ret i64 %struct.i64, !dbg !132
}

declare i64 @File.__field_get_filename(i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

define i64 @Lowerer.lower_block(ptr %0, ptr %1) !dbg !133 {
entry:
  %self = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %self, align 8, !dbg !132
  %b = alloca ptr, align 8, !dbg !132
  store ptr %1, ptr %b, align 8, !dbg !132
  %self1 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !137
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !137
  %scope_depth = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %scope_depth, align 8, !dbg !137
    #dbg_declare(ptr %scope_depth, !135, !DIExpression(), !138)
  %stmts = alloca i64, align 8, !dbg !139
  %call2 = call i64 @List.new(), !dbg !139
  store i64 %call2, ptr %stmts, align 8, !dbg !139
    #dbg_declare(ptr %stmts, !136, !DIExpression(), !140)
  %b3 = load i64, ptr %b, align 8, !dbg !141
  %xm.ptr = inttoptr i64 %b3 to ptr, !dbg !141
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !141
  %len = call i64 @List.len(i64 %fget), !dbg !141
  %__iter_i = alloca i64, align 8, !dbg !141
  %s = alloca i64, align 8, !dbg !141
  store i64 0, ptr %__iter_i, align 8, !dbg !141
  br label %iter.cond, !dbg !141

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !141
  %cmp = icmp slt i64 %i, %len, !dbg !141
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !141

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !141
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !141
  store i64 %elem, ptr %s, align 8, !dbg !141
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !141
  %self5 = load ptr, ptr %self, align 8, !dbg !141
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !141
  %s7 = load i64, ptr %s, align 8, !dbg !141
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !141
  %a.ptr9 = inttoptr i64 %s7 to ptr, !dbg !141
  %call10 = call i64 @Lowerer.lower_stmt(ptr %a.ptr8, ptr %a.ptr9), !dbg !141
  %call11 = call i64 @List.push(i64 %stmts4, i64 %call10), !dbg !141
  br label %iter.inc, !dbg !141

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !141
  %i.next = add i64 %i.inc, 1, !dbg !141
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !141
  br label %iter.cond, !dbg !141

iter.end:                                         ; preds = %iter.cond
  %self12 = load ptr, ptr %self, align 8, !dbg !141
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !141
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !141
  call void @Lowerer.restore_scope(ptr %a.ptr14, i64 %call), !dbg !141
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !142
  %b15 = load i64, ptr %b, align 8, !dbg !142
  %xm.ptr16 = inttoptr i64 %b15 to ptr, !dbg !142
  %fget17 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr16), !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !142
  store i64 %fget17, ptr %field, align 8, !dbg !142
  %stmts18 = load i64, ptr %stmts, align 8, !dbg !142
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !142
  store i64 %stmts18, ptr %field19, align 8, !dbg !142
  %etag = call i64 @Option.None(), !dbg !142
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !142
  store i64 %etag, ptr %field20, align 8, !dbg !142
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !142
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !142
  store i64 %TYPE_VOID, ptr %field21, align 8, !dbg !142
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !142
  ret i64 %struct.i64, !dbg !142
}

declare i64 @FnDecl.__field_get_body_block(i64)

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @FnDecl.__field_get_is_pub(i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_pos(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @StructDecl.__field_get_pos(i64)

declare i64 @StructDecl.__field_get_is_pub(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_pos(i64)

declare i64 @EnumDecl.__field_get_pos(i64)

declare i64 @EnumDecl.__field_get_is_pub(i64)

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_pos(i64)

declare i64 @ImplDecl.__field_get_trait_name(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @TraitDecl.__field_get_pos(i64)

declare i64 @TraitDecl.__field_get_is_pub(i64)

declare i64 @Block.__field_get_stmts(i64)

define i64 @Lowerer.lower_stmt(ptr %0, ptr %1) !dbg !143 {
entry:
  %self = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %self, align 8, !dbg !142
  %s = alloca ptr, align 8, !dbg !142
  store ptr %1, ptr %s, align 8, !dbg !142
  %s1 = load ptr, ptr %s, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !142
  %match.res = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res, align 8, !dbg !142
  %is.null = icmp eq i64 %v.i64, 0, !dbg !142
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !142

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !142
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !142
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !142
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !142
  br label %tag.done, !dbg !142

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !142
  br label %tag.done, !dbg !142

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !142
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !142
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !142
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !142
  %ctag = zext i8 %ctag.i8 to i64, !dbg !142
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !142
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !142

match.end:                                        ; preds = %match.next114
  %match.val = load i64, ptr %match.res, align 8, !dbg !146
  ret i64 %match.val, !dbg !146

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !142
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !142
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !142
  %self2 = load ptr, ptr %self, align 8, !dbg !147
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !147
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !147
  %fget = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr), !dbg !147
  %call = call i64 @Lowerer.lower_expr(i64 %v.i643, i64 %fget), !dbg !147
  %expr = alloca i64, align 8, !dbg !147
  store i64 %call, ptr %expr, align 8, !dbg !147
    #dbg_declare(ptr %expr, !145, !DIExpression(), !148)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !149
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !149
  store i64 %call, ptr %field, align 8, !dbg !149
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !149
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !149
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !149
  ret i64 %enum.i64, !dbg !149

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Stmt.Return(), !dbg !149
  %ctag.ptr6 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr5, i32 0, i32 0, !dbg !149
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !149
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !149
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !149
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !149

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !149
  %pay.ptr12 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr211, i32 0, i32 1, !dbg !149
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !149
  %self14 = load ptr, ptr %self, align 8, !dbg !150
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !150
  %a.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !150
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !150
  %call17 = call i64 @Lowerer.lower_return(ptr %a.ptr, ptr %a.ptr16), !dbg !150
  ret i64 %call17, !dbg !150

match.next10:                                     ; preds = %match.next
  %ctor.ptr19 = call ptr @Stmt.Assign(), !dbg !150
  %ctag.ptr20 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr19, i32 0, i32 0, !dbg !150
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !150
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !150
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !150
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !150

match.arm18:                                      ; preds = %match.next10
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !150
  %pay.ptr26 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr225, i32 0, i32 1, !dbg !150
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !150
  %self28 = load ptr, ptr %self, align 8, !dbg !151
  %v.i6429 = ptrtoint ptr %self28 to i64, !dbg !151
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !151
  %a.ptr31 = inttoptr i64 %payload27 to ptr, !dbg !151
  %call32 = call i64 @Lowerer.lower_assign(ptr %a.ptr30, ptr %a.ptr31), !dbg !151
  ret i64 %call32, !dbg !151

match.next24:                                     ; preds = %match.next10
  %ctor.ptr34 = call ptr @Stmt.VarDecl(), !dbg !151
  %ctag.ptr35 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr34, i32 0, i32 0, !dbg !151
  %ctag.i836 = load i8, ptr %ctag.ptr35, align 1, !dbg !151
  %ctag37 = zext i8 %ctag.i836 to i64, !dbg !151
  %match.cmp38 = icmp eq i64 %tag, %ctag37, !dbg !151
  br i1 %match.cmp38, label %match.arm33, label %match.next39, !dbg !151

match.arm33:                                      ; preds = %match.next24
  %subj.ptr240 = inttoptr i64 %v.i64 to ptr, !dbg !151
  %pay.ptr41 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr240, i32 0, i32 1, !dbg !151
  %payload42 = load i64, ptr %pay.ptr41, align 8, !dbg !151
  %self43 = load ptr, ptr %self, align 8, !dbg !152
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !152
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !152
  %a.ptr46 = inttoptr i64 %payload42 to ptr, !dbg !152
  %call47 = call i64 @Lowerer.lower_var_decl(ptr %a.ptr45, ptr %a.ptr46), !dbg !152
  ret i64 %call47, !dbg !152

match.next39:                                     ; preds = %match.next24
  %ctor.ptr49 = call ptr @Stmt.ConstDecl(), !dbg !152
  %ctag.ptr50 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr49, i32 0, i32 0, !dbg !152
  %ctag.i851 = load i8, ptr %ctag.ptr50, align 1, !dbg !152
  %ctag52 = zext i8 %ctag.i851 to i64, !dbg !152
  %match.cmp53 = icmp eq i64 %tag, %ctag52, !dbg !152
  br i1 %match.cmp53, label %match.arm48, label %match.next54, !dbg !152

match.arm48:                                      ; preds = %match.next39
  %subj.ptr255 = inttoptr i64 %v.i64 to ptr, !dbg !152
  %pay.ptr56 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr255, i32 0, i32 1, !dbg !152
  %payload57 = load i64, ptr %pay.ptr56, align 8, !dbg !152
  %self58 = load ptr, ptr %self, align 8, !dbg !153
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !153
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !153
  %a.ptr61 = inttoptr i64 %payload57 to ptr, !dbg !153
  %call62 = call i64 @Lowerer.lower_const_decl(ptr %a.ptr60, ptr %a.ptr61), !dbg !153
  ret i64 %call62, !dbg !153

match.next54:                                     ; preds = %match.next39
  %ctor.ptr64 = call ptr @Stmt.For(), !dbg !153
  %ctag.ptr65 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr64, i32 0, i32 0, !dbg !153
  %ctag.i866 = load i8, ptr %ctag.ptr65, align 1, !dbg !153
  %ctag67 = zext i8 %ctag.i866 to i64, !dbg !153
  %match.cmp68 = icmp eq i64 %tag, %ctag67, !dbg !153
  br i1 %match.cmp68, label %match.arm63, label %match.next69, !dbg !153

match.arm63:                                      ; preds = %match.next54
  %subj.ptr270 = inttoptr i64 %v.i64 to ptr, !dbg !153
  %pay.ptr71 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr270, i32 0, i32 1, !dbg !153
  %payload72 = load i64, ptr %pay.ptr71, align 8, !dbg !153
  %self73 = load ptr, ptr %self, align 8, !dbg !154
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !154
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !154
  %a.ptr76 = inttoptr i64 %payload72 to ptr, !dbg !154
  %call77 = call i64 @Lowerer.lower_for(ptr %a.ptr75, ptr %a.ptr76), !dbg !154
  ret i64 %call77, !dbg !154

match.next69:                                     ; preds = %match.next54
  %ctor.ptr79 = call ptr @Stmt.Break(), !dbg !154
  %ctag.ptr80 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr79, i32 0, i32 0, !dbg !154
  %ctag.i881 = load i8, ptr %ctag.ptr80, align 1, !dbg !154
  %ctag82 = zext i8 %ctag.i881 to i64, !dbg !154
  %match.cmp83 = icmp eq i64 %tag, %ctag82, !dbg !154
  br i1 %match.cmp83, label %match.arm78, label %match.next84, !dbg !154

match.arm78:                                      ; preds = %match.next69
  %subj.ptr285 = inttoptr i64 %v.i64 to ptr, !dbg !154
  %pay.ptr86 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr285, i32 0, i32 1, !dbg !154
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !154
  %self88 = load ptr, ptr %self, align 8, !dbg !155
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !155
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !155
  %a.ptr91 = inttoptr i64 %payload87 to ptr, !dbg !155
  %call92 = call i64 @Lowerer.lower_break(ptr %a.ptr90, ptr %a.ptr91), !dbg !155
  ret i64 %call92, !dbg !155

match.next84:                                     ; preds = %match.next69
  %ctor.ptr94 = call ptr @Stmt.Continue(), !dbg !155
  %ctag.ptr95 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr94, i32 0, i32 0, !dbg !155
  %ctag.i896 = load i8, ptr %ctag.ptr95, align 1, !dbg !155
  %ctag97 = zext i8 %ctag.i896 to i64, !dbg !155
  %match.cmp98 = icmp eq i64 %tag, %ctag97, !dbg !155
  br i1 %match.cmp98, label %match.arm93, label %match.next99, !dbg !155

match.arm93:                                      ; preds = %match.next84
  %subj.ptr2100 = inttoptr i64 %v.i64 to ptr, !dbg !155
  %pay.ptr101 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2100, i32 0, i32 1, !dbg !155
  %payload102 = load i64, ptr %pay.ptr101, align 8, !dbg !155
  %self103 = load ptr, ptr %self, align 8, !dbg !156
  %v.i64104 = ptrtoint ptr %self103 to i64, !dbg !156
  %a.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !156
  %a.ptr106 = inttoptr i64 %payload102 to ptr, !dbg !156
  %call107 = call i64 @Lowerer.lower_continue(ptr %a.ptr105, ptr %a.ptr106), !dbg !156
  ret i64 %call107, !dbg !156

match.next99:                                     ; preds = %match.next84
  %ctor.ptr109 = call ptr @Stmt.Defer(), !dbg !156
  %ctag.ptr110 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr109, i32 0, i32 0, !dbg !156
  %ctag.i8111 = load i8, ptr %ctag.ptr110, align 1, !dbg !156
  %ctag112 = zext i8 %ctag.i8111 to i64, !dbg !156
  %match.cmp113 = icmp eq i64 %tag, %ctag112, !dbg !156
  br i1 %match.cmp113, label %match.arm108, label %match.next114, !dbg !156

match.arm108:                                     ; preds = %match.next99
  %subj.ptr2115 = inttoptr i64 %v.i64 to ptr, !dbg !156
  %pay.ptr116 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2115, i32 0, i32 1, !dbg !156
  %payload117 = load i64, ptr %pay.ptr116, align 8, !dbg !156
  %self118 = load ptr, ptr %self, align 8, !dbg !157
  %v.i64119 = ptrtoint ptr %self118 to i64, !dbg !157
  %a.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !157
  %a.ptr121 = inttoptr i64 %payload117 to ptr, !dbg !157
  %call122 = call i64 @Lowerer.lower_defer(ptr %a.ptr120, ptr %a.ptr121), !dbg !157
  ret i64 %call122, !dbg !157

match.next114:                                    ; preds = %match.next99
  %ctor.ptr124 = call ptr @Stmt.Errdefer(), !dbg !157
  %ctag.ptr125 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr124, i32 0, i32 0, !dbg !157
  %ctag.i8126 = load i8, ptr %ctag.ptr125, align 1, !dbg !157
  %ctag127 = zext i8 %ctag.i8126 to i64, !dbg !157
  %match.cmp128 = icmp eq i64 %tag, %ctag127, !dbg !157
  br i1 %match.cmp128, label %match.arm123, label %match.end, !dbg !157

match.arm123:                                     ; preds = %match.next114
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !157
  %pay.ptr130 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2129, i32 0, i32 1, !dbg !157
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !157
  %self132 = load ptr, ptr %self, align 8, !dbg !146
  %v.i64133 = ptrtoint ptr %self132 to i64, !dbg !146
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !146
  %a.ptr135 = inttoptr i64 %payload131 to ptr, !dbg !146
  %call136 = call i64 @Lowerer.lower_errdefer(ptr %a.ptr134, ptr %a.ptr135), !dbg !146
  ret i64 %call136, !dbg !146
}

declare i64 @Block.__field_get_lb_pos(i64)

declare ptr @Stmt.Expr(i64)

declare i64 @Lowerer.lower_expr(i64, i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare ptr @HirStmt.Expr(i64)

declare ptr @Stmt.Return(i64)

define i64 @Lowerer.lower_return(ptr %0, ptr %1) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %self, align 8, !dbg !161
  %s = alloca ptr, align 8, !dbg !161
  store ptr %1, ptr %s, align 8, !dbg !161
  %value = alloca i64, align 8, !dbg !170
  %etag = call i64 @Option.None(), !dbg !170
  store i64 %etag, ptr %value, align 8, !dbg !170
    #dbg_declare(ptr %value, !160, !DIExpression(), !171)
  %s1 = load i64, ptr %s, align 8, !dbg !170
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !170
  %fget = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !170
  %match.res = alloca i64, align 8, !dbg !170
  store i64 0, ptr %match.res, align 8, !dbg !170
  %tag = and i64 %fget, 255, !dbg !170
  %tag.val = call i64 @Option.Some(), !dbg !170
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !170
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !170

match.end:                                        ; preds = %match.arm4, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !172
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !173
  %s7 = load i64, ptr %s, align 8, !dbg !173
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !173
  %fget9 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr8), !dbg !173
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !173
  store i64 %fget9, ptr %field, align 8, !dbg !173
  %value10 = load i64, ptr %value, align 8, !dbg !173
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !173
  store i64 %value10, ptr %field11, align 8, !dbg !173
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !173
  %enum.ptr = call ptr @HirStmt.Return(i64 %struct.i64), !dbg !173
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !173
  ret i64 %enum.i64, !dbg !173

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !170
  %tag2 = call i64 @Option.Some(), !dbg !172
  %self3 = load ptr, ptr %self, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !172
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %payload), !dbg !172
  %shl = shl i64 %call, 8, !dbg !172
  %enum = or i64 %shl, %tag2, !dbg !172
  store i64 %enum, ptr %value, align 8, !dbg !172
  store i64 %enum, ptr %match.res, align 8, !dbg !172
  br label %match.end, !dbg !172

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !172
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !172
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !172

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !172
}

declare ptr @Stmt.Assign(i64)

define i64 @Lowerer.lower_assign(ptr %0, ptr %1) !dbg !162 {
entry:
  %self = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %self, align 8, !dbg !174
  %s = alloca ptr, align 8, !dbg !174
  store ptr %1, ptr %s, align 8, !dbg !174
  %self1 = load ptr, ptr %self, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !179
  %s2 = load i64, ptr %s, align 8, !dbg !179
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !179
  %fget = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr), !dbg !179
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !179
  %target = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %target, align 8, !dbg !179
    #dbg_declare(ptr %target, !164, !DIExpression(), !180)
  %s3 = load i64, ptr %s, align 8, !dbg !179
  %xm.ptr4 = inttoptr i64 %s3 to ptr, !dbg !179
  %fget5 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr4), !dbg !179
  %etag = call i64 @TokenKind.Assign(), !dbg !179
  %eq = icmp eq i64 %fget5, %etag, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  %self6 = load ptr, ptr %self, align 8, !dbg !181
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !181
  %s8 = load i64, ptr %s, align 8, !dbg !181
  %xm.ptr9 = inttoptr i64 %s8 to ptr, !dbg !181
  %fget10 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr9), !dbg !181
  %call11 = call i64 @Lowerer.lower_expr(i64 %v.i647, i64 %fget10), !dbg !181
  %value = alloca i64, align 8, !dbg !181
  store i64 %call11, ptr %value, align 8, !dbg !181
    #dbg_declare(ptr %value, !165, !DIExpression(), !182)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !183
  store i64 %call, ptr %field, align 8, !dbg !183
  %s12 = load i64, ptr %s, align 8, !dbg !183
  %xm.ptr13 = inttoptr i64 %s12 to ptr, !dbg !183
  %fget14 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr13), !dbg !183
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !183
  store i64 %fget14, ptr %field15, align 8, !dbg !183
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !183
  store i64 %call11, ptr %field16, align 8, !dbg !183
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !183
  %enum.ptr = call ptr @HirStmt.Assign(i64 %struct.i64), !dbg !183
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !183
  ret i64 %enum.i64, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %s17 = load i64, ptr %s, align 8, !dbg !184
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !184
  %fget19 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr18), !dbg !184
  %a.ptr = inttoptr i64 %fget19 to ptr, !dbg !184
  %call20 = call i64 @compound_to_binary_op(ptr %a.ptr), !dbg !184
  %bin_op = alloca i64, align 8, !dbg !184
  store i64 %call20, ptr %bin_op, align 8, !dbg !184
    #dbg_declare(ptr %bin_op, !166, !DIExpression(), !185)
  %self21 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !186
  %s23 = load i64, ptr %s, align 8, !dbg !186
  %xm.ptr24 = inttoptr i64 %s23 to ptr, !dbg !186
  %fget25 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr24), !dbg !186
  %call26 = call i64 @Lowerer.lower_expr(i64 %v.i6422, i64 %fget25), !dbg !186
  %rhs = alloca i64, align 8, !dbg !186
  store i64 %call26, ptr %rhs, align 8, !dbg !186
    #dbg_declare(ptr %rhs, !167, !DIExpression(), !187)
  %self27 = load ptr, ptr %self, align 8, !dbg !188
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !188
  %s29 = load i64, ptr %s, align 8, !dbg !188
  %xm.ptr30 = inttoptr i64 %s29 to ptr, !dbg !188
  %fget31 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr30), !dbg !188
  %call32 = call i64 @Lowerer.lower_expr(i64 %v.i6428, i64 %fget31), !dbg !188
  %target2 = alloca i64, align 8, !dbg !188
  store i64 %call32, ptr %target2, align 8, !dbg !188
    #dbg_declare(ptr %target2, !168, !DIExpression(), !189)
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !190
  store i64 %call32, ptr %field34, align 8, !dbg !190
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !190
  store i64 %call20, ptr %field35, align 8, !dbg !190
  %s36 = load i64, ptr %s, align 8, !dbg !190
  %xm.ptr37 = inttoptr i64 %s36 to ptr, !dbg !190
  %fget38 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr37), !dbg !190
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 2, !dbg !190
  store i64 %fget38, ptr %field39, align 8, !dbg !190
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 3, !dbg !190
  store i64 %call26, ptr %field40, align 8, !dbg !190
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !190
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 4, !dbg !190
  store i64 %TYPE_VOID, ptr %field41, align 8, !dbg !190
  %struct.i6442 = ptrtoint ptr %struct33 to i64, !dbg !190
  %enum.ptr43 = call ptr @HirExpr.Binary(i64 %struct.i6442), !dbg !190
  %enum.i6444 = ptrtoint ptr %enum.ptr43 to i64, !dbg !190
  %bin = alloca i64, align 8, !dbg !190
  store i64 %enum.i6444, ptr %bin, align 8, !dbg !190
    #dbg_declare(ptr %bin, !169, !DIExpression(), !191)
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !161
  store i64 %call, ptr %field46, align 8, !dbg !161
  %s47 = load i64, ptr %s, align 8, !dbg !161
  %xm.ptr48 = inttoptr i64 %s47 to ptr, !dbg !161
  %fget49 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr48), !dbg !161
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !161
  store i64 %fget49, ptr %field50, align 8, !dbg !161
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !161
  store i64 %enum.i6444, ptr %field51, align 8, !dbg !161
  %struct.i6452 = ptrtoint ptr %struct45 to i64, !dbg !161
  %enum.ptr53 = call ptr @HirStmt.Assign(i64 %struct.i6452), !dbg !161
  %enum.i6454 = ptrtoint ptr %enum.ptr53 to i64, !dbg !161
  ret i64 %enum.i6454, !dbg !161
}

declare ptr @Stmt.VarDecl(i64)

define i64 @Lowerer.lower_var_decl(ptr %0, ptr %1) !dbg !192 {
entry:
  %self = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %self, align 8, !dbg !146
  %s = alloca ptr, align 8, !dbg !146
  store ptr %1, ptr %s, align 8, !dbg !146
  %self1 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !196
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %call = call i64 @Lowerer.next_binding_id(ptr %a.ptr), !dbg !196
  %id = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %id, align 8, !dbg !196
    #dbg_declare(ptr %id, !194, !DIExpression(), !197)
  %init = alloca i64, align 8, !dbg !198
  %etag = call i64 @Option.None(), !dbg !198
  store i64 %etag, ptr %init, align 8, !dbg !198
    #dbg_declare(ptr %init, !195, !DIExpression(), !199)
  %s2 = load i64, ptr %s, align 8, !dbg !198
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !198
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !198
  %match.res = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res, align 8, !dbg !198
  %tag = and i64 %fget, 255, !dbg !198
  %tag.val = call i64 @Option.Some(), !dbg !198
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !198
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !198

match.end:                                        ; preds = %match.arm7, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !200
  %self10 = load ptr, ptr %self, align 8, !dbg !200
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !200
  %s12 = load i64, ptr %s, align 8, !dbg !200
  %xm.ptr13 = inttoptr i64 %s12 to ptr, !dbg !200
  %fget14 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr13), !dbg !200
  %a.ptr15 = inttoptr i64 %v.i6411 to ptr, !dbg !200
  %a.ptr16 = inttoptr i64 %fget14 to ptr, !dbg !200
  call void @Lowerer.register_binding(ptr %a.ptr15, ptr %a.ptr16, i64 %call), !dbg !200
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %s17 = load i64, ptr %s, align 8, !dbg !201
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !201
  %fget19 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr18), !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !201
  store i64 %fget19, ptr %field, align 8, !dbg !201
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !201
  store i64 %call, ptr %field20, align 8, !dbg !201
  %s21 = load i64, ptr %s, align 8, !dbg !201
  %xm.ptr22 = inttoptr i64 %s21 to ptr, !dbg !201
  %fget23 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr22), !dbg !201
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !201
  store i64 %fget23, ptr %field24, align 8, !dbg !201
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !201
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !201
  store i64 %TYPE_VOID, ptr %field25, align 8, !dbg !201
  %init26 = load i64, ptr %init, align 8, !dbg !201
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !201
  store i64 %init26, ptr %field27, align 8, !dbg !201
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !201
  %enum.ptr = call ptr @HirStmt.VarDecl(i64 %struct.i64), !dbg !201
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !201
  ret i64 %enum.i64, !dbg !201

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !198
  %tag3 = call i64 @Option.Some(), !dbg !200
  %self4 = load ptr, ptr %self, align 8, !dbg !200
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !200
  %call6 = call i64 @Lowerer.lower_expr(i64 %v.i645, i64 %payload), !dbg !200
  %shl = shl i64 %call6, 8, !dbg !200
  %enum = or i64 %shl, %tag3, !dbg !200
  store i64 %enum, ptr %init, align 8, !dbg !200
  store i64 %enum, ptr %match.res, align 8, !dbg !200
  br label %match.end, !dbg !200

match.next:                                       ; preds = %entry
  %tag.val8 = call i64 @Option.None(), !dbg !200
  %match.cmp9 = icmp eq i64 %tag, %tag.val8, !dbg !200
  br i1 %match.cmp9, label %match.arm7, label %match.end, !dbg !200

match.arm7:                                       ; preds = %match.next
  br label %match.end, !dbg !200
}

declare ptr @Stmt.ConstDecl(i64)

define i64 @Lowerer.lower_const_decl(ptr %0, ptr %1) !dbg !175 {
entry:
  %self = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %self, align 8, !dbg !201
  %s = alloca ptr, align 8, !dbg !201
  store ptr %1, ptr %s, align 8, !dbg !201
  %self1 = load ptr, ptr %self, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !202
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %call = call i64 @Lowerer.next_binding_id(ptr %a.ptr), !dbg !202
  %id = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %id, align 8, !dbg !202
    #dbg_declare(ptr %id, !177, !DIExpression(), !203)
  %self2 = load ptr, ptr %self, align 8, !dbg !204
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !204
  %s4 = load i64, ptr %s, align 8, !dbg !204
  %xm.ptr = inttoptr i64 %s4 to ptr, !dbg !204
  %fget = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !204
  %call5 = call i64 @Lowerer.lower_expr(i64 %v.i643, i64 %fget), !dbg !204
  %init = alloca i64, align 8, !dbg !204
  store i64 %call5, ptr %init, align 8, !dbg !204
    #dbg_declare(ptr %init, !178, !DIExpression(), !205)
  %self6 = load ptr, ptr %self, align 8, !dbg !204
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !204
  %s8 = load i64, ptr %s, align 8, !dbg !204
  %xm.ptr9 = inttoptr i64 %s8 to ptr, !dbg !204
  %fget10 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr9), !dbg !204
  %a.ptr11 = inttoptr i64 %v.i647 to ptr, !dbg !204
  %a.ptr12 = inttoptr i64 %fget10 to ptr, !dbg !204
  call void @Lowerer.register_binding(ptr %a.ptr11, ptr %a.ptr12, i64 %call), !dbg !204
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %s13 = load i64, ptr %s, align 8, !dbg !174
  %xm.ptr14 = inttoptr i64 %s13 to ptr, !dbg !174
  %fget15 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr14), !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !174
  store i64 %fget15, ptr %field, align 8, !dbg !174
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !174
  store i64 %call, ptr %field16, align 8, !dbg !174
  %s17 = load i64, ptr %s, align 8, !dbg !174
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !174
  %fget19 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr18), !dbg !174
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !174
  store i64 %fget19, ptr %field20, align 8, !dbg !174
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !174
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !174
  store i64 %TYPE_VOID, ptr %field21, align 8, !dbg !174
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !174
  store i64 %call5, ptr %field22, align 8, !dbg !174
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !174
  %enum.ptr = call ptr @HirStmt.ConstDecl(i64 %struct.i64), !dbg !174
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !174
  ret i64 %enum.i64, !dbg !174
}

declare ptr @Stmt.For(i64)

define i64 @Lowerer.lower_for(ptr %0, ptr %1) !dbg !206 {
entry:
  %self = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %self, align 8, !dbg !173
  %s = alloca ptr, align 8, !dbg !173
  store ptr %1, ptr %s, align 8, !dbg !173
  %s1 = load i64, ptr %s, align 8, !dbg !173
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !173
  %fget = call i64 @ForStmt.__field_get_range(ptr %xm.ptr), !dbg !173
  %match.res = alloca i64, align 8, !dbg !173
  store i64 0, ptr %match.res, align 8, !dbg !173
  %tag = and i64 %fget, 255, !dbg !173
  %tag.val = call i64 @Option.Some(), !dbg !173
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !173
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !173

match.end:                                        ; preds = %match.arm12, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !211
  %s15 = load i64, ptr %s, align 8, !dbg !211
  %xm.ptr16 = inttoptr i64 %s15 to ptr, !dbg !211
  %fget17 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr16), !dbg !211
  %match.res18 = alloca i64, align 8, !dbg !211
  store i64 0, ptr %match.res18, align 8, !dbg !211
  %tag19 = and i64 %fget17, 255, !dbg !211
  %tag.val22 = call i64 @Option.Some(), !dbg !211
  %match.cmp23 = icmp eq i64 %tag19, %tag.val22, !dbg !211
  br i1 %match.cmp23, label %match.arm21, label %match.next24, !dbg !211

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !173
  %self2 = load ptr, ptr %self, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !211
  %s3 = load i64, ptr %s, align 8, !dbg !211
  %xm.ptr4 = inttoptr i64 %s3 to ptr, !dbg !211
  %fget5 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr4), !dbg !211
  %s6 = load i64, ptr %s, align 8, !dbg !211
  %xm.ptr7 = inttoptr i64 %s6 to ptr, !dbg !211
  %fget8 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr7), !dbg !211
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !211
  %a.ptr9 = inttoptr i64 %payload to ptr, !dbg !211
  %a.ptr10 = inttoptr i64 %fget5 to ptr, !dbg !211
  %a.ptr11 = inttoptr i64 %fget8 to ptr, !dbg !211
  %call = call i64 @Lowerer.lower_for_range(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10, ptr %a.ptr11), !dbg !211
  ret i64 %call, !dbg !211

match.next:                                       ; preds = %entry
  %tag.val13 = call i64 @Option.None(), !dbg !211
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !211
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !211

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !211

match.end20:                                      ; preds = %match.arm39, %match.next24
  %match.val42 = load i64, ptr %match.res18, align 8, !dbg !212
  %s43 = load i64, ptr %s, align 8, !dbg !212
  %xm.ptr44 = inttoptr i64 %s43 to ptr, !dbg !212
  %fget45 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr44), !dbg !212
  %match.res46 = alloca i64, align 8, !dbg !212
  store i64 0, ptr %match.res46, align 8, !dbg !212
  %tag47 = and i64 %fget45, 255, !dbg !212
  %tag.val50 = call i64 @Option.Some(), !dbg !212
  %match.cmp51 = icmp eq i64 %tag47, %tag.val50, !dbg !212
  br i1 %match.cmp51, label %match.arm49, label %match.next52, !dbg !212

match.arm21:                                      ; preds = %match.end
  %payload25 = ashr i64 %fget17, 8, !dbg !211
  %self26 = load ptr, ptr %self, align 8, !dbg !212
  %v.i6427 = ptrtoint ptr %self26 to i64, !dbg !212
  %s28 = load i64, ptr %s, align 8, !dbg !212
  %xm.ptr29 = inttoptr i64 %s28 to ptr, !dbg !212
  %fget30 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr29), !dbg !212
  %s31 = load i64, ptr %s, align 8, !dbg !212
  %xm.ptr32 = inttoptr i64 %s31 to ptr, !dbg !212
  %fget33 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr32), !dbg !212
  %a.ptr34 = inttoptr i64 %v.i6427 to ptr, !dbg !212
  %a.ptr35 = inttoptr i64 %payload25 to ptr, !dbg !212
  %a.ptr36 = inttoptr i64 %fget30 to ptr, !dbg !212
  %a.ptr37 = inttoptr i64 %fget33 to ptr, !dbg !212
  %call38 = call i64 @Lowerer.lower_for_iter(ptr %a.ptr34, ptr %a.ptr35, ptr %a.ptr36, ptr %a.ptr37), !dbg !212
  ret i64 %call38, !dbg !212

match.next24:                                     ; preds = %match.end
  %tag.val40 = call i64 @Option.None(), !dbg !212
  %match.cmp41 = icmp eq i64 %tag19, %tag.val40, !dbg !212
  br i1 %match.cmp41, label %match.arm39, label %match.end20, !dbg !212

match.arm39:                                      ; preds = %match.next24
  br label %match.end20, !dbg !212

match.end48:                                      ; preds = %match.arm71, %match.next52
  %match.val74 = load i64, ptr %match.res46, align 8, !dbg !213
  %self75 = load ptr, ptr %self, align 8, !dbg !214
  %v.i6476 = ptrtoint ptr %self75 to i64, !dbg !214
  %s77 = load i64, ptr %s, align 8, !dbg !214
  %xm.ptr78 = inttoptr i64 %s77 to ptr, !dbg !214
  %fget79 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr78), !dbg !214
  %a.ptr80 = inttoptr i64 %v.i6476 to ptr, !dbg !214
  %a.ptr81 = inttoptr i64 %fget79 to ptr, !dbg !214
  %call82 = call i64 @Lowerer.lower_block(ptr %a.ptr80, ptr %a.ptr81), !dbg !214
  %body83 = alloca i64, align 8, !dbg !214
  store i64 %call82, ptr %body83, align 8, !dbg !214
    #dbg_declare(ptr %body83, !210, !DIExpression(), !215)
  %struct84 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %s85 = load i64, ptr %s, align 8, !dbg !216
  %xm.ptr86 = inttoptr i64 %s85 to ptr, !dbg !216
  %fget87 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr86), !dbg !216
  %field88 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 0, !dbg !216
  store i64 %fget87, ptr %field88, align 8, !dbg !216
  %etag = call i64 @Option.None(), !dbg !216
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 1, !dbg !216
  store i64 %etag, ptr %field89, align 8, !dbg !216
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 2, !dbg !216
  store i64 %call82, ptr %field90, align 8, !dbg !216
  %struct.i6491 = ptrtoint ptr %struct84 to i64, !dbg !216
  %enum.ptr92 = call ptr @HirStmt.Loop(i64 %struct.i6491), !dbg !216
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !216
  ret i64 %enum.i6493, !dbg !216

match.arm49:                                      ; preds = %match.end20
  %payload53 = ashr i64 %fget45, 8, !dbg !212
  %self54 = load ptr, ptr %self, align 8, !dbg !217
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !217
  %call56 = call i64 @Lowerer.lower_expr(i64 %v.i6455, i64 %payload53), !dbg !217
  %cond_expr = alloca i64, align 8, !dbg !217
  store i64 %call56, ptr %cond_expr, align 8, !dbg !217
    #dbg_declare(ptr %cond_expr, !208, !DIExpression(), !218)
  %self57 = load ptr, ptr %self, align 8, !dbg !219
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !219
  %s59 = load i64, ptr %s, align 8, !dbg !219
  %xm.ptr60 = inttoptr i64 %s59 to ptr, !dbg !219
  %fget61 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr60), !dbg !219
  %a.ptr62 = inttoptr i64 %v.i6458 to ptr, !dbg !219
  %a.ptr63 = inttoptr i64 %fget61 to ptr, !dbg !219
  %call64 = call i64 @Lowerer.lower_block(ptr %a.ptr62, ptr %a.ptr63), !dbg !219
  %body = alloca i64, align 8, !dbg !219
  store i64 %call64, ptr %body, align 8, !dbg !219
    #dbg_declare(ptr %body, !209, !DIExpression(), !220)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %s65 = load i64, ptr %s, align 8, !dbg !213
  %xm.ptr66 = inttoptr i64 %s65 to ptr, !dbg !213
  %fget67 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr66), !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !213
  store i64 %fget67, ptr %field, align 8, !dbg !213
  %tag68 = call i64 @Option.Some(), !dbg !213
  %shl = shl i64 %call56, 8, !dbg !213
  %enum = or i64 %shl, %tag68, !dbg !213
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !213
  store i64 %enum, ptr %field69, align 8, !dbg !213
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !213
  store i64 %call64, ptr %field70, align 8, !dbg !213
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !213
  %enum.ptr = call ptr @HirStmt.Loop(i64 %struct.i64), !dbg !213
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !213
  ret i64 %enum.i64, !dbg !213

match.next52:                                     ; preds = %match.end20
  %tag.val72 = call i64 @Option.None(), !dbg !213
  %match.cmp73 = icmp eq i64 %tag47, %tag.val72, !dbg !213
  br i1 %match.cmp73, label %match.arm71, label %match.end48, !dbg !213

match.arm71:                                      ; preds = %match.next52
  br label %match.end48, !dbg !213
}

declare ptr @Stmt.Break(i64)

define i64 @Lowerer.lower_break(ptr %0, ptr %1) !dbg !221 {
entry:
  %self = alloca ptr, align 8, !dbg !222
  store ptr %0, ptr %self, align 8, !dbg !222
  %s = alloca ptr, align 8, !dbg !222
  store ptr %1, ptr %s, align 8, !dbg !222
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !247
  %s1 = load i64, ptr %s, align 8, !dbg !247
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !247
  %fget = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr), !dbg !247
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !247
  store i64 %fget, ptr %field, align 8, !dbg !247
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !247
  %enum.ptr = call ptr @HirStmt.Break(i64 %struct.i64), !dbg !247
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !247
  ret i64 %enum.i64, !dbg !247
}

declare ptr @Stmt.Continue(i64)

define i64 @Lowerer.lower_continue(ptr %0, ptr %1) !dbg !248 {
entry:
  %self = alloca ptr, align 8, !dbg !247
  store ptr %0, ptr %self, align 8, !dbg !247
  %s = alloca ptr, align 8, !dbg !247
  store ptr %1, ptr %s, align 8, !dbg !247
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !249
  %s1 = load i64, ptr %s, align 8, !dbg !249
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !249
  %fget = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr), !dbg !249
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !249
  store i64 %fget, ptr %field, align 8, !dbg !249
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !249
  %enum.ptr = call ptr @HirStmt.Continue(i64 %struct.i64), !dbg !249
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !249
  ret i64 %enum.i64, !dbg !249
}

declare ptr @Stmt.Defer(i64)

define i64 @Lowerer.lower_defer(ptr %0, ptr %1) !dbg !250 {
entry:
  %self = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %self, align 8, !dbg !249
  %s = alloca ptr, align 8, !dbg !249
  store ptr %1, ptr %s, align 8, !dbg !249
  %self1 = load ptr, ptr %self, align 8, !dbg !255
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !255
  %s2 = load i64, ptr %s, align 8, !dbg !255
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !255
  %fget = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr), !dbg !255
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !255
  %expr = alloca i64, align 8, !dbg !255
  store i64 %call, ptr %expr, align 8, !dbg !255
    #dbg_declare(ptr %expr, !252, !DIExpression(), !256)
  %stmts = alloca i64, align 8, !dbg !257
  %call3 = call i64 @List.new(), !dbg !257
  store i64 %call3, ptr %stmts, align 8, !dbg !257
    #dbg_declare(ptr %stmts, !253, !DIExpression(), !258)
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !257
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !257
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !257
  store i64 %call, ptr %field, align 8, !dbg !257
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !257
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !257
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !257
  %call5 = call i64 @List.push(i64 %stmts4, i64 %enum.i64), !dbg !257
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !259
  %s7 = load i64, ptr %s, align 8, !dbg !259
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !259
  %fget9 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr8), !dbg !259
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !259
  store i64 %fget9, ptr %field10, align 8, !dbg !259
  %stmts11 = load i64, ptr %stmts, align 8, !dbg !259
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !259
  store i64 %stmts11, ptr %field12, align 8, !dbg !259
  %etag = call i64 @Option.None(), !dbg !259
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !259
  store i64 %etag, ptr %field13, align 8, !dbg !259
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !259
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !259
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !259
  %struct.i6415 = ptrtoint ptr %struct6 to i64, !dbg !259
  %body = alloca i64, align 8, !dbg !259
  store i64 %struct.i6415, ptr %body, align 8, !dbg !259
    #dbg_declare(ptr %body, !254, !DIExpression(), !260)
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %s17 = load i64, ptr %s, align 8, !dbg !261
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !261
  %fget19 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr18), !dbg !261
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !261
  store i64 %fget19, ptr %field20, align 8, !dbg !261
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !261
  store i64 %struct.i6415, ptr %field21, align 8, !dbg !261
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !261
  %enum.ptr23 = call ptr @HirStmt.Defer(i64 %struct.i6422), !dbg !261
  %enum.i6424 = ptrtoint ptr %enum.ptr23 to i64, !dbg !261
  ret i64 %enum.i6424, !dbg !261
}

declare ptr @Stmt.Errdefer(i64)

define i64 @Lowerer.lower_errdefer(ptr %0, ptr %1) !dbg !262 {
entry:
  %self = alloca ptr, align 8, !dbg !261
  store ptr %0, ptr %self, align 8, !dbg !261
  %s = alloca ptr, align 8, !dbg !261
  store ptr %1, ptr %s, align 8, !dbg !261
  %self1 = load ptr, ptr %self, align 8, !dbg !267
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !267
  %s2 = load i64, ptr %s, align 8, !dbg !267
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !267
  %fget = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr), !dbg !267
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !267
  %expr = alloca i64, align 8, !dbg !267
  store i64 %call, ptr %expr, align 8, !dbg !267
    #dbg_declare(ptr %expr, !264, !DIExpression(), !268)
  %stmts = alloca i64, align 8, !dbg !269
  %call3 = call i64 @List.new(), !dbg !269
  store i64 %call3, ptr %stmts, align 8, !dbg !269
    #dbg_declare(ptr %stmts, !265, !DIExpression(), !270)
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !269
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !269
  store i64 %call, ptr %field, align 8, !dbg !269
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !269
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !269
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !269
  %call5 = call i64 @List.push(i64 %stmts4, i64 %enum.i64), !dbg !269
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !271
  %s7 = load i64, ptr %s, align 8, !dbg !271
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !271
  %fget9 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr8), !dbg !271
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !271
  store i64 %fget9, ptr %field10, align 8, !dbg !271
  %stmts11 = load i64, ptr %stmts, align 8, !dbg !271
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !271
  store i64 %stmts11, ptr %field12, align 8, !dbg !271
  %etag = call i64 @Option.None(), !dbg !271
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !271
  store i64 %etag, ptr %field13, align 8, !dbg !271
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !271
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !271
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !271
  %struct.i6415 = ptrtoint ptr %struct6 to i64, !dbg !271
  %body = alloca i64, align 8, !dbg !271
  store i64 %struct.i6415, ptr %body, align 8, !dbg !271
    #dbg_declare(ptr %body, !266, !DIExpression(), !272)
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !273
  %s17 = load i64, ptr %s, align 8, !dbg !273
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !273
  %fget19 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr18), !dbg !273
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !273
  store i64 %fget19, ptr %field20, align 8, !dbg !273
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !273
  store i64 %struct.i6415, ptr %field21, align 8, !dbg !273
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !273
  %enum.ptr23 = call ptr @HirStmt.Errdefer(i64 %struct.i6422), !dbg !273
  %enum.i6424 = ptrtoint ptr %enum.ptr23 to i64, !dbg !273
  ret i64 %enum.i6424, !dbg !273
}

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare ptr @HirStmt.VarDecl(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare ptr @HirStmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @TokenKind.Assign()

declare i64 @AssignStmt.__field_get_value(i64)

declare ptr @HirStmt.Assign(i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

define internal i64 @compound_to_binary_op(i64 %0) !dbg !274 {
entry:
  %op = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %op, align 8, !dbg !273
  %op1 = load i64, ptr %op, align 8, !dbg !273
  %etag = call i64 @TokenKind.PlusEq(), !dbg !273
  %eq = icmp eq i64 %op1, %etag, !dbg !273
  %eq.i64 = zext i1 %eq to i64, !dbg !273
  %cond = trunc i64 %eq.i64 to i1, !dbg !273
  br i1 %cond, label %then, label %else, !dbg !273

then:                                             ; preds = %entry
  %etag2 = call i64 @TokenKind.Plus(), !dbg !275
  ret i64 %etag2, !dbg !275

else:                                             ; preds = %entry
  br label %merge, !dbg !275

merge:                                            ; preds = %else
  %op3 = load i64, ptr %op, align 8, !dbg !275
  %etag4 = call i64 @TokenKind.MinusEq(), !dbg !275
  %eq5 = icmp eq i64 %op3, %etag4, !dbg !275
  %eq.i646 = zext i1 %eq5 to i64, !dbg !275
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !275
  br i1 %cond7, label %then8, label %else9, !dbg !275

then8:                                            ; preds = %merge
  %etag11 = call i64 @TokenKind.Minus(), !dbg !276
  ret i64 %etag11, !dbg !276

else9:                                            ; preds = %merge
  br label %merge10, !dbg !276

merge10:                                          ; preds = %else9
  %op12 = load i64, ptr %op, align 8, !dbg !276
  %etag13 = call i64 @TokenKind.StarEq(), !dbg !276
  %eq14 = icmp eq i64 %op12, %etag13, !dbg !276
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !276
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !276
  br i1 %cond16, label %then17, label %else18, !dbg !276

then17:                                           ; preds = %merge10
  %etag20 = call i64 @TokenKind.Star(), !dbg !277
  ret i64 %etag20, !dbg !277

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !277

merge19:                                          ; preds = %else18
  %op21 = load i64, ptr %op, align 8, !dbg !277
  %etag22 = call i64 @TokenKind.SlashEq(), !dbg !277
  %eq23 = icmp eq i64 %op21, %etag22, !dbg !277
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !277
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !277
  br i1 %cond25, label %then26, label %else27, !dbg !277

then26:                                           ; preds = %merge19
  %etag29 = call i64 @TokenKind.Slash(), !dbg !278
  ret i64 %etag29, !dbg !278

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !278

merge28:                                          ; preds = %else27
  %op30 = load i64, ptr %op, align 8, !dbg !278
  %etag31 = call i64 @TokenKind.PercentEq(), !dbg !278
  %eq32 = icmp eq i64 %op30, %etag31, !dbg !278
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !278
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !278
  br i1 %cond34, label %then35, label %else36, !dbg !278

then35:                                           ; preds = %merge28
  %etag38 = call i64 @TokenKind.Percent(), !dbg !279
  ret i64 %etag38, !dbg !279

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !279

merge37:                                          ; preds = %else36
  %op39 = load i64, ptr %op, align 8, !dbg !279
  %etag40 = call i64 @TokenKind.AmpEq(), !dbg !279
  %eq41 = icmp eq i64 %op39, %etag40, !dbg !279
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !279
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !279
  br i1 %cond43, label %then44, label %else45, !dbg !279

then44:                                           ; preds = %merge37
  %etag47 = call i64 @TokenKind.Amp(), !dbg !280
  ret i64 %etag47, !dbg !280

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !280

merge46:                                          ; preds = %else45
  %op48 = load i64, ptr %op, align 8, !dbg !280
  %etag49 = call i64 @TokenKind.PipeEq(), !dbg !280
  %eq50 = icmp eq i64 %op48, %etag49, !dbg !280
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !280
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !280
  br i1 %cond52, label %then53, label %else54, !dbg !280

then53:                                           ; preds = %merge46
  %etag56 = call i64 @TokenKind.Pipe(), !dbg !281
  ret i64 %etag56, !dbg !281

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !281

merge55:                                          ; preds = %else54
  %op57 = load i64, ptr %op, align 8, !dbg !281
  %etag58 = call i64 @TokenKind.CaretEq(), !dbg !281
  %eq59 = icmp eq i64 %op57, %etag58, !dbg !281
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !281
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !281
  br i1 %cond61, label %then62, label %else63, !dbg !281

then62:                                           ; preds = %merge55
  %etag65 = call i64 @TokenKind.Caret(), !dbg !282
  ret i64 %etag65, !dbg !282

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !282

merge64:                                          ; preds = %else63
  %op66 = load i64, ptr %op, align 8, !dbg !282
  %etag67 = call i64 @TokenKind.ShlEq(), !dbg !282
  %eq68 = icmp eq i64 %op66, %etag67, !dbg !282
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !282
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !282
  br i1 %cond70, label %then71, label %else72, !dbg !282

then71:                                           ; preds = %merge64
  %etag74 = call i64 @TokenKind.Shl(), !dbg !283
  ret i64 %etag74, !dbg !283

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !283

merge73:                                          ; preds = %else72
  %op75 = load i64, ptr %op, align 8, !dbg !283
  %etag76 = call i64 @TokenKind.ShrEq(), !dbg !283
  %eq77 = icmp eq i64 %op75, %etag76, !dbg !283
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !283
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !283
  br i1 %cond79, label %then80, label %else81, !dbg !283

then80:                                           ; preds = %merge73
  %etag83 = call i64 @TokenKind.Shr(), !dbg !284
  ret i64 %etag83, !dbg !284

else81:                                           ; preds = %merge73
  br label %merge82, !dbg !284

merge82:                                          ; preds = %else81
  %etag84 = call i64 @TokenKind.Plus(), !dbg !285
  ret i64 %etag84, !dbg !285
}

declare ptr @HirExpr.Binary(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare ptr @HirStmt.Return(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare i64 @ForStmt.__field_get_range(i64)

define i64 @Lowerer.lower_for_range(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !286 {
entry:
  %self = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %self, align 8, !dbg !216
  %r = alloca ptr, align 8, !dbg !216
  store ptr %1, ptr %r, align 8, !dbg !216
  %body = alloca ptr, align 8, !dbg !216
  store ptr %2, ptr %body, align 8, !dbg !216
  %pos = alloca i64, align 8, !dbg !216
  store i64 %3, ptr %pos, align 8, !dbg !216
  %self1 = load ptr, ptr %self, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !304
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !304
  %scope_depth = alloca i64, align 8, !dbg !304
  store i64 %call, ptr %scope_depth, align 8, !dbg !304
    #dbg_declare(ptr %scope_depth, !288, !DIExpression(), !305)
  %self2 = load ptr, ptr %self, align 8, !dbg !306
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !306
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !306
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !306
  %iter_id = alloca i64, align 8, !dbg !306
  store i64 %call5, ptr %iter_id, align 8, !dbg !306
    #dbg_declare(ptr %iter_id, !289, !DIExpression(), !307)
  %self6 = load ptr, ptr %self, align 8, !dbg !308
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !308
  %r8 = load i64, ptr %r, align 8, !dbg !308
  %xm.ptr = inttoptr i64 %r8 to ptr, !dbg !308
  %fget = call i64 @ForRange.__field_get_start(ptr %xm.ptr), !dbg !308
  %call9 = call i64 @Lowerer.lower_expr(i64 %v.i647, i64 %fget), !dbg !308
  %start_expr = alloca i64, align 8, !dbg !308
  store i64 %call9, ptr %start_expr, align 8, !dbg !308
    #dbg_declare(ptr %start_expr, !290, !DIExpression(), !309)
  %self10 = load ptr, ptr %self, align 8, !dbg !310
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !310
  %r12 = load i64, ptr %r, align 8, !dbg !310
  %xm.ptr13 = inttoptr i64 %r12 to ptr, !dbg !310
  %fget14 = call i64 @ForRange.__field_get_end(ptr %xm.ptr13), !dbg !310
  %call15 = call i64 @Lowerer.lower_expr(i64 %v.i6411, i64 %fget14), !dbg !310
  %end_expr = alloca i64, align 8, !dbg !310
  store i64 %call15, ptr %end_expr, align 8, !dbg !310
    #dbg_declare(ptr %end_expr, !291, !DIExpression(), !311)
  %self16 = load ptr, ptr %self, align 8, !dbg !310
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !310
  %r18 = load i64, ptr %r, align 8, !dbg !310
  %xm.ptr19 = inttoptr i64 %r18 to ptr, !dbg !310
  %fget20 = call i64 @ForRange.__field_get_name(ptr %xm.ptr19), !dbg !310
  %a.ptr21 = inttoptr i64 %v.i6417 to ptr, !dbg !310
  %a.ptr22 = inttoptr i64 %fget20 to ptr, !dbg !310
  call void @Lowerer.register_binding(ptr %a.ptr21, ptr %a.ptr22, i64 %call5), !dbg !310
  %r23 = load i64, ptr %r, align 8, !dbg !312
  %xm.ptr24 = inttoptr i64 %r23 to ptr, !dbg !312
  %fget25 = call i64 @ForRange.__field_get_name(ptr %xm.ptr24), !dbg !312
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !312
  %r26 = load i64, ptr %r, align 8, !dbg !312
  %xm.ptr27 = inttoptr i64 %r26 to ptr, !dbg !312
  %fget28 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr27), !dbg !312
  %call29 = call i64 @hir_ident(i64 %fget25, i64 %call5, i64 %TYPE_I64, i64 %fget28), !dbg !312
  %iter_ref = alloca i64, align 8, !dbg !312
  store i64 %call29, ptr %iter_ref, align 8, !dbg !312
    #dbg_declare(ptr %iter_ref, !292, !DIExpression(), !313)
  %cmp_op = alloca i64, align 8, !dbg !314
  %etag = call i64 @TokenKind.Lt(), !dbg !314
  store i64 %etag, ptr %cmp_op, align 8, !dbg !314
    #dbg_declare(ptr %cmp_op, !293, !DIExpression(), !315)
  %r30 = load i64, ptr %r, align 8, !dbg !314
  %xm.ptr31 = inttoptr i64 %r30 to ptr, !dbg !314
  %fget32 = call i64 @ForRange.__field_get_inclusive(ptr %xm.ptr31), !dbg !314
  %cond = trunc i64 %fget32 to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

then:                                             ; preds = %entry
  %etag33 = call i64 @TokenKind.LtEq(), !dbg !316
  store i64 %etag33, ptr %cmp_op, align 8, !dbg !316
  br label %merge, !dbg !316

else:                                             ; preds = %entry
  br label %merge, !dbg !316

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %etag33, %then ], [ 0, %else ], !dbg !316
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !317
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !317
  store i64 %call29, ptr %field, align 8, !dbg !317
  %cmp_op34 = load i64, ptr %cmp_op, align 8, !dbg !317
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !317
  store i64 %cmp_op34, ptr %field35, align 8, !dbg !317
  %r36 = load i64, ptr %r, align 8, !dbg !317
  %xm.ptr37 = inttoptr i64 %r36 to ptr, !dbg !317
  %fget38 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr37), !dbg !317
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !317
  store i64 %fget38, ptr %field39, align 8, !dbg !317
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !317
  store i64 %call15, ptr %field40, align 8, !dbg !317
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !317
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !317
  store i64 %TYPE_BOOL, ptr %field41, align 8, !dbg !317
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !317
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !317
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !317
  %cond42 = alloca i64, align 8, !dbg !317
  store i64 %enum.i64, ptr %cond42, align 8, !dbg !317
    #dbg_declare(ptr %cond42, !294, !DIExpression(), !318)
  %loop_stmts = alloca i64, align 8, !dbg !319
  %call43 = call i64 @List.new(), !dbg !319
  store i64 %call43, ptr %loop_stmts, align 8, !dbg !319
    #dbg_declare(ptr %loop_stmts, !295, !DIExpression(), !320)
  %body44 = load i64, ptr %body, align 8, !dbg !321
  %xm.ptr45 = inttoptr i64 %body44 to ptr, !dbg !321
  %fget46 = call i64 @Block.__field_get_stmts(ptr %xm.ptr45), !dbg !321
  %len = call i64 @List.len(i64 %fget46), !dbg !321
  %__iter_i = alloca i64, align 8, !dbg !321
  %s = alloca i64, align 8, !dbg !321
  store i64 0, ptr %__iter_i, align 8, !dbg !321
  br label %iter.cond, !dbg !321

iter.cond:                                        ; preds = %iter.inc, %merge
  %i = load i64, ptr %__iter_i, align 8, !dbg !321
  %cmp = icmp slt i64 %i, %len, !dbg !321
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !321

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !321
  %elem = call i64 @List.__index(i64 %fget46, i64 %i.cur), !dbg !321
  store i64 %elem, ptr %s, align 8, !dbg !321
  %loop_stmts47 = load i64, ptr %loop_stmts, align 8, !dbg !321
  %self48 = load ptr, ptr %self, align 8, !dbg !321
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !321
  %s50 = load i64, ptr %s, align 8, !dbg !321
  %a.ptr51 = inttoptr i64 %v.i6449 to ptr, !dbg !321
  %a.ptr52 = inttoptr i64 %s50 to ptr, !dbg !321
  %call53 = call ptr @Lowerer.lower_stmt(ptr %a.ptr51, ptr %a.ptr52), !dbg !321
  %r.nat = ptrtoint ptr %call53 to i64, !dbg !321
  %call54 = call i64 @List.push(i64 %loop_stmts47, i64 %r.nat), !dbg !321
  br label %iter.inc, !dbg !321

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !321
  %i.next = add i64 %i.inc, 1, !dbg !321
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !321
  br label %iter.cond, !dbg !321

iter.end:                                         ; preds = %iter.cond
  %r55 = load i64, ptr %r, align 8, !dbg !322
  %xm.ptr56 = inttoptr i64 %r55 to ptr, !dbg !322
  %fget57 = call i64 @ForRange.__field_get_name(ptr %xm.ptr56), !dbg !322
  %TYPE_I6458 = load i64, ptr @TYPE_I64, align 8, !dbg !322
  %r59 = load i64, ptr %r, align 8, !dbg !322
  %xm.ptr60 = inttoptr i64 %r59 to ptr, !dbg !322
  %fget61 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr60), !dbg !322
  %call62 = call i64 @hir_ident(i64 %fget57, i64 %call5, i64 %TYPE_I6458, i64 %fget61), !dbg !322
  %iter_read = alloca i64, align 8, !dbg !322
  store i64 %call62, ptr %iter_read, align 8, !dbg !322
    #dbg_declare(ptr %iter_read, !296, !DIExpression(), !323)
  %TYPE_I6463 = load i64, ptr @TYPE_I64, align 8, !dbg !324
  %r64 = load i64, ptr %r, align 8, !dbg !324
  %xm.ptr65 = inttoptr i64 %r64 to ptr, !dbg !324
  %fget66 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr65), !dbg !324
  %call67 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I6463, i64 %fget66), !dbg !324
  %one = alloca i64, align 8, !dbg !324
  store i64 %call67, ptr %one, align 8, !dbg !324
    #dbg_declare(ptr %one, !297, !DIExpression(), !325)
  %struct68 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 0, !dbg !326
  store i64 %call62, ptr %field69, align 8, !dbg !326
  %etag70 = call i64 @TokenKind.Plus(), !dbg !326
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 1, !dbg !326
  store i64 %etag70, ptr %field71, align 8, !dbg !326
  %r72 = load i64, ptr %r, align 8, !dbg !326
  %xm.ptr73 = inttoptr i64 %r72 to ptr, !dbg !326
  %fget74 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr73), !dbg !326
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 2, !dbg !326
  store i64 %fget74, ptr %field75, align 8, !dbg !326
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 3, !dbg !326
  store i64 %call67, ptr %field76, align 8, !dbg !326
  %TYPE_I6477 = load i64, ptr @TYPE_I64, align 8, !dbg !326
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 4, !dbg !326
  store i64 %TYPE_I6477, ptr %field78, align 8, !dbg !326
  %struct.i6479 = ptrtoint ptr %struct68 to i64, !dbg !326
  %enum.ptr80 = call ptr @HirExpr.Binary(i64 %struct.i6479), !dbg !326
  %enum.i6481 = ptrtoint ptr %enum.ptr80 to i64, !dbg !326
  %inc = alloca i64, align 8, !dbg !326
  store i64 %enum.i6481, ptr %inc, align 8, !dbg !326
    #dbg_declare(ptr %inc, !298, !DIExpression(), !327)
  %r82 = load i64, ptr %r, align 8, !dbg !328
  %xm.ptr83 = inttoptr i64 %r82 to ptr, !dbg !328
  %fget84 = call i64 @ForRange.__field_get_name(ptr %xm.ptr83), !dbg !328
  %TYPE_I6485 = load i64, ptr @TYPE_I64, align 8, !dbg !328
  %r86 = load i64, ptr %r, align 8, !dbg !328
  %xm.ptr87 = inttoptr i64 %r86 to ptr, !dbg !328
  %fget88 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr87), !dbg !328
  %call89 = call i64 @hir_ident(i64 %fget84, i64 %call5, i64 %TYPE_I6485, i64 %fget88), !dbg !328
  %iter_target = alloca i64, align 8, !dbg !328
  store i64 %call89, ptr %iter_target, align 8, !dbg !328
    #dbg_declare(ptr %iter_target, !299, !DIExpression(), !329)
  %loop_stmts90 = load i64, ptr %loop_stmts, align 8, !dbg !328
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !328
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !328
  store i64 %call89, ptr %field92, align 8, !dbg !328
  %r93 = load i64, ptr %r, align 8, !dbg !328
  %xm.ptr94 = inttoptr i64 %r93 to ptr, !dbg !328
  %fget95 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr94), !dbg !328
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !328
  store i64 %fget95, ptr %field96, align 8, !dbg !328
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !328
  store i64 %enum.i6481, ptr %field97, align 8, !dbg !328
  %struct.i6498 = ptrtoint ptr %struct91 to i64, !dbg !328
  %enum.ptr99 = call ptr @HirStmt.Assign(i64 %struct.i6498), !dbg !328
  %enum.i64100 = ptrtoint ptr %enum.ptr99 to i64, !dbg !328
  %call101 = call i64 @List.push(i64 %loop_stmts90, i64 %enum.i64100), !dbg !328
  %struct102 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !330
  %body103 = load i64, ptr %body, align 8, !dbg !330
  %xm.ptr104 = inttoptr i64 %body103 to ptr, !dbg !330
  %fget105 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr104), !dbg !330
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 0, !dbg !330
  store i64 %fget105, ptr %field106, align 8, !dbg !330
  %loop_stmts107 = load i64, ptr %loop_stmts, align 8, !dbg !330
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 1, !dbg !330
  store i64 %loop_stmts107, ptr %field108, align 8, !dbg !330
  %etag109 = call i64 @Option.None(), !dbg !330
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 2, !dbg !330
  store i64 %etag109, ptr %field110, align 8, !dbg !330
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !330
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 3, !dbg !330
  store i64 %TYPE_VOID, ptr %field111, align 8, !dbg !330
  %struct.i64112 = ptrtoint ptr %struct102 to i64, !dbg !330
  %loop_body = alloca i64, align 8, !dbg !330
  store i64 %struct.i64112, ptr %loop_body, align 8, !dbg !330
    #dbg_declare(ptr %loop_body, !300, !DIExpression(), !331)
  %struct113 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %pos114 = load i64, ptr %pos, align 8, !dbg !332
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 0, !dbg !332
  store i64 %pos114, ptr %field115, align 8, !dbg !332
  %tag = call i64 @Option.Some(), !dbg !332
  %shl = shl i64 %enum.i64, 8, !dbg !332
  %enum = or i64 %shl, %tag, !dbg !332
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 1, !dbg !332
  store i64 %enum, ptr %field116, align 8, !dbg !332
  %field117 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 2, !dbg !332
  store i64 %struct.i64112, ptr %field117, align 8, !dbg !332
  %struct.i64118 = ptrtoint ptr %struct113 to i64, !dbg !332
  %loop_stmt = alloca i64, align 8, !dbg !332
  store i64 %struct.i64118, ptr %loop_stmt, align 8, !dbg !332
    #dbg_declare(ptr %loop_stmt, !301, !DIExpression(), !333)
  %outer_stmts = alloca i64, align 8, !dbg !334
  %call119 = call i64 @List.new(), !dbg !334
  store i64 %call119, ptr %outer_stmts, align 8, !dbg !334
    #dbg_declare(ptr %outer_stmts, !302, !DIExpression(), !335)
  %outer_stmts120 = load i64, ptr %outer_stmts, align 8, !dbg !334
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !334
  %r122 = load i64, ptr %r, align 8, !dbg !334
  %xm.ptr123 = inttoptr i64 %r122 to ptr, !dbg !334
  %fget124 = call i64 @ForRange.__field_get_name(ptr %xm.ptr123), !dbg !334
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !334
  store i64 %fget124, ptr %field125, align 8, !dbg !334
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !334
  store i64 %call5, ptr %field126, align 8, !dbg !334
  %r127 = load i64, ptr %r, align 8, !dbg !334
  %xm.ptr128 = inttoptr i64 %r127 to ptr, !dbg !334
  %fget129 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr128), !dbg !334
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !334
  store i64 %fget129, ptr %field130, align 8, !dbg !334
  %TYPE_I64131 = load i64, ptr @TYPE_I64, align 8, !dbg !334
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !334
  store i64 %TYPE_I64131, ptr %field132, align 8, !dbg !334
  %tag133 = call i64 @Option.Some(), !dbg !334
  %shl134 = shl i64 %call9, 8, !dbg !334
  %enum135 = or i64 %shl134, %tag133, !dbg !334
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 4, !dbg !334
  store i64 %enum135, ptr %field136, align 8, !dbg !334
  %struct.i64137 = ptrtoint ptr %struct121 to i64, !dbg !334
  %enum.ptr138 = call ptr @HirStmt.VarDecl(i64 %struct.i64137), !dbg !334
  %enum.i64139 = ptrtoint ptr %enum.ptr138 to i64, !dbg !334
  %call140 = call i64 @List.push(i64 %outer_stmts120, i64 %enum.i64139), !dbg !334
  %outer_stmts141 = load i64, ptr %outer_stmts, align 8, !dbg !334
  %enum.ptr142 = call ptr @HirStmt.Loop(i64 %struct.i64118), !dbg !334
  %enum.i64143 = ptrtoint ptr %enum.ptr142 to i64, !dbg !334
  %call144 = call i64 @List.push(i64 %outer_stmts141, i64 %enum.i64143), !dbg !334
  %struct145 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !336
  %pos146 = load i64, ptr %pos, align 8, !dbg !336
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 0, !dbg !336
  store i64 %pos146, ptr %field147, align 8, !dbg !336
  %outer_stmts148 = load i64, ptr %outer_stmts, align 8, !dbg !336
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 1, !dbg !336
  store i64 %outer_stmts148, ptr %field149, align 8, !dbg !336
  %etag150 = call i64 @Option.None(), !dbg !336
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 2, !dbg !336
  store i64 %etag150, ptr %field151, align 8, !dbg !336
  %TYPE_VOID152 = load i64, ptr @TYPE_VOID, align 8, !dbg !336
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 3, !dbg !336
  store i64 %TYPE_VOID152, ptr %field153, align 8, !dbg !336
  %struct.i64154 = ptrtoint ptr %struct145 to i64, !dbg !336
  %outer = alloca i64, align 8, !dbg !336
  store i64 %struct.i64154, ptr %outer, align 8, !dbg !336
    #dbg_declare(ptr %outer, !303, !DIExpression(), !337)
  %self155 = load ptr, ptr %self, align 8, !dbg !336
  %v.i64156 = ptrtoint ptr %self155 to i64, !dbg !336
  %a.ptr157 = inttoptr i64 %v.i64156 to ptr, !dbg !336
  call void @Lowerer.restore_scope(ptr %a.ptr157, i64 %call), !dbg !336
  %struct158 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !338
  %enum.ptr159 = call ptr @HirExpr.Block(i64 %struct.i64154), !dbg !338
  %enum.i64160 = ptrtoint ptr %enum.ptr159 to i64, !dbg !338
  %field161 = getelementptr inbounds nuw { i64 }, ptr %struct158, i32 0, i32 0, !dbg !338
  store i64 %enum.i64160, ptr %field161, align 8, !dbg !338
  %struct.i64162 = ptrtoint ptr %struct158 to i64, !dbg !338
  %enum.ptr163 = call ptr @HirStmt.Expr(i64 %struct.i64162), !dbg !338
  %enum.i64164 = ptrtoint ptr %enum.ptr163 to i64, !dbg !338
  ret i64 %enum.i64164, !dbg !338
}

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @ForStmt.__field_get_iter(i64)

define i64 @Lowerer.lower_for_iter(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !223 {
entry:
  %self = alloca ptr, align 8, !dbg !338
  store ptr %0, ptr %self, align 8, !dbg !338
  %it = alloca ptr, align 8, !dbg !338
  store ptr %1, ptr %it, align 8, !dbg !338
  %body = alloca ptr, align 8, !dbg !338
  store ptr %2, ptr %body, align 8, !dbg !338
  %pos = alloca i64, align 8, !dbg !338
  store i64 %3, ptr %pos, align 8, !dbg !338
  %self1 = load ptr, ptr %self, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !339
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !339
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !339
  %scope_depth = alloca i64, align 8, !dbg !339
  store i64 %call, ptr %scope_depth, align 8, !dbg !339
    #dbg_declare(ptr %scope_depth, !225, !DIExpression(), !340)
  %self2 = load ptr, ptr %self, align 8, !dbg !341
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !341
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !341
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !341
  %counter_id = alloca i64, align 8, !dbg !341
  store i64 %call5, ptr %counter_id, align 8, !dbg !341
    #dbg_declare(ptr %counter_id, !226, !DIExpression(), !342)
  %self6 = load ptr, ptr %self, align 8, !dbg !343
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !343
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !343
  %call9 = call i64 @Lowerer.next_binding_id(ptr %a.ptr8), !dbg !343
  %item_id = alloca i64, align 8, !dbg !343
  store i64 %call9, ptr %item_id, align 8, !dbg !343
    #dbg_declare(ptr %item_id, !227, !DIExpression(), !344)
  %self10 = load ptr, ptr %self, align 8, !dbg !345
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !345
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !345
  %call13 = call i64 @Lowerer.next_binding_id(ptr %a.ptr12), !dbg !345
  %coll_id = alloca i64, align 8, !dbg !345
  store i64 %call13, ptr %coll_id, align 8, !dbg !345
    #dbg_declare(ptr %coll_id, !228, !DIExpression(), !346)
  %self14 = load ptr, ptr %self, align 8, !dbg !347
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !347
  %it16 = load i64, ptr %it, align 8, !dbg !347
  %xm.ptr = inttoptr i64 %it16 to ptr, !dbg !347
  %fget = call i64 @ForIter.__field_get_expr(ptr %xm.ptr), !dbg !347
  %call17 = call i64 @Lowerer.lower_expr(i64 %v.i6415, i64 %fget), !dbg !347
  %coll = alloca i64, align 8, !dbg !347
  store i64 %call17, ptr %coll, align 8, !dbg !347
    #dbg_declare(ptr %coll, !229, !DIExpression(), !348)
  %self18 = load ptr, ptr %self, align 8, !dbg !347
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !347
  %it20 = load i64, ptr %it, align 8, !dbg !347
  %xm.ptr21 = inttoptr i64 %it20 to ptr, !dbg !347
  %fget22 = call i64 @ForIter.__field_get_name(ptr %xm.ptr21), !dbg !347
  %a.ptr23 = inttoptr i64 %v.i6419 to ptr, !dbg !347
  %a.ptr24 = inttoptr i64 %fget22 to ptr, !dbg !347
  call void @Lowerer.register_binding(ptr %a.ptr23, ptr %a.ptr24, i64 %call9), !dbg !347
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !349
  %it25 = load i64, ptr %it, align 8, !dbg !349
  %xm.ptr26 = inttoptr i64 %it25 to ptr, !dbg !349
  %fget27 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr26), !dbg !349
  %call28 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64, i64 %fget27), !dbg !349
  %counter_ref = alloca i64, align 8, !dbg !349
  store i64 %call28, ptr %counter_ref, align 8, !dbg !349
    #dbg_declare(ptr %counter_ref, !230, !DIExpression(), !350)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !351
  %it29 = load i64, ptr %it, align 8, !dbg !351
  %xm.ptr30 = inttoptr i64 %it29 to ptr, !dbg !351
  %fget31 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr30), !dbg !351
  %call32 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call13, i64 %TYPE_VOID, i64 %fget31), !dbg !351
  %coll_for_len = alloca i64, align 8, !dbg !351
  store i64 %call32, ptr %coll_for_len, align 8, !dbg !351
    #dbg_declare(ptr %coll_for_len, !231, !DIExpression(), !352)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !353
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !353
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !353
  store i64 %call32, ptr %field, align 8, !dbg !353
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !353
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !353
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 2, !dbg !353
  store i64 0, ptr %field35, align 8, !dbg !353
  %it36 = load i64, ptr %it, align 8, !dbg !353
  %xm.ptr37 = inttoptr i64 %it36 to ptr, !dbg !353
  %fget38 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr37), !dbg !353
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 3, !dbg !353
  store i64 %fget38, ptr %field39, align 8, !dbg !353
  %TYPE_VOID40 = load i64, ptr @TYPE_VOID, align 8, !dbg !353
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 4, !dbg !353
  store i64 %TYPE_VOID40, ptr %field41, align 8, !dbg !353
  %struct.i64 = ptrtoint ptr %struct33 to i64, !dbg !353
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !353
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !353
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !353
  store i64 %enum.i64, ptr %field42, align 8, !dbg !353
  %it43 = load i64, ptr %it, align 8, !dbg !353
  %xm.ptr44 = inttoptr i64 %it43 to ptr, !dbg !353
  %fget45 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr44), !dbg !353
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !353
  store i64 %fget45, ptr %field46, align 8, !dbg !353
  %call47 = call i64 @List.new(), !dbg !353
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !353
  store i64 %call47, ptr %field48, align 8, !dbg !353
  %TYPE_I6449 = load i64, ptr @TYPE_I64, align 8, !dbg !353
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !353
  store i64 %TYPE_I6449, ptr %field50, align 8, !dbg !353
  %struct.i6451 = ptrtoint ptr %struct to i64, !dbg !353
  %enum.ptr52 = call ptr @HirExpr.Call(i64 %struct.i6451), !dbg !353
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !353
  %len_call = alloca i64, align 8, !dbg !353
  store i64 %enum.i6453, ptr %len_call, align 8, !dbg !353
    #dbg_declare(ptr %len_call, !232, !DIExpression(), !354)
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !355
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !355
  store i64 %call28, ptr %field55, align 8, !dbg !355
  %etag = call i64 @TokenKind.Lt(), !dbg !355
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !355
  store i64 %etag, ptr %field56, align 8, !dbg !355
  %it57 = load i64, ptr %it, align 8, !dbg !355
  %xm.ptr58 = inttoptr i64 %it57 to ptr, !dbg !355
  %fget59 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr58), !dbg !355
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 2, !dbg !355
  store i64 %fget59, ptr %field60, align 8, !dbg !355
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 3, !dbg !355
  store i64 %enum.i6453, ptr %field61, align 8, !dbg !355
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !355
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 4, !dbg !355
  store i64 %TYPE_BOOL, ptr %field62, align 8, !dbg !355
  %struct.i6463 = ptrtoint ptr %struct54 to i64, !dbg !355
  %enum.ptr64 = call ptr @HirExpr.Binary(i64 %struct.i6463), !dbg !355
  %enum.i6465 = ptrtoint ptr %enum.ptr64 to i64, !dbg !355
  %cond = alloca i64, align 8, !dbg !355
  store i64 %enum.i6465, ptr %cond, align 8, !dbg !355
    #dbg_declare(ptr %cond, !233, !DIExpression(), !356)
  %loop_stmts = alloca i64, align 8, !dbg !357
  %call66 = call i64 @List.new(), !dbg !357
  store i64 %call66, ptr %loop_stmts, align 8, !dbg !357
    #dbg_declare(ptr %loop_stmts, !234, !DIExpression(), !358)
  %TYPE_VOID67 = load i64, ptr @TYPE_VOID, align 8, !dbg !359
  %it68 = load i64, ptr %it, align 8, !dbg !359
  %xm.ptr69 = inttoptr i64 %it68 to ptr, !dbg !359
  %fget70 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr69), !dbg !359
  %call71 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call13, i64 %TYPE_VOID67, i64 %fget70), !dbg !359
  %coll_for_idx = alloca i64, align 8, !dbg !359
  store i64 %call71, ptr %coll_for_idx, align 8, !dbg !359
    #dbg_declare(ptr %coll_for_idx, !235, !DIExpression(), !360)
  %TYPE_I6472 = load i64, ptr @TYPE_I64, align 8, !dbg !361
  %it73 = load i64, ptr %it, align 8, !dbg !361
  %xm.ptr74 = inttoptr i64 %it73 to ptr, !dbg !361
  %fget75 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr74), !dbg !361
  %call76 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I6472, i64 %fget75), !dbg !361
  %counter_for_idx = alloca i64, align 8, !dbg !361
  store i64 %call76, ptr %counter_for_idx, align 8, !dbg !361
    #dbg_declare(ptr %counter_for_idx, !236, !DIExpression(), !362)
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !363
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !363
  store i64 %call71, ptr %field78, align 8, !dbg !363
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !363
  store i64 %call76, ptr %field79, align 8, !dbg !363
  %it80 = load i64, ptr %it, align 8, !dbg !363
  %xm.ptr81 = inttoptr i64 %it80 to ptr, !dbg !363
  %fget82 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr81), !dbg !363
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !363
  store i64 %fget82, ptr %field83, align 8, !dbg !363
  %TYPE_VOID84 = load i64, ptr @TYPE_VOID, align 8, !dbg !363
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !363
  store i64 %TYPE_VOID84, ptr %field85, align 8, !dbg !363
  %struct.i6486 = ptrtoint ptr %struct77 to i64, !dbg !363
  %enum.ptr87 = call ptr @HirExpr.Index(i64 %struct.i6486), !dbg !363
  %enum.i6488 = ptrtoint ptr %enum.ptr87 to i64, !dbg !363
  %indexed = alloca i64, align 8, !dbg !363
  store i64 %enum.i6488, ptr %indexed, align 8, !dbg !363
    #dbg_declare(ptr %indexed, !237, !DIExpression(), !364)
  %loop_stmts89 = load i64, ptr %loop_stmts, align 8, !dbg !363
  %struct90 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !363
  %it91 = load i64, ptr %it, align 8, !dbg !363
  %xm.ptr92 = inttoptr i64 %it91 to ptr, !dbg !363
  %fget93 = call i64 @ForIter.__field_get_name(ptr %xm.ptr92), !dbg !363
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 0, !dbg !363
  store i64 %fget93, ptr %field94, align 8, !dbg !363
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 1, !dbg !363
  store i64 %call9, ptr %field95, align 8, !dbg !363
  %it96 = load i64, ptr %it, align 8, !dbg !363
  %xm.ptr97 = inttoptr i64 %it96 to ptr, !dbg !363
  %fget98 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr97), !dbg !363
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 2, !dbg !363
  store i64 %fget98, ptr %field99, align 8, !dbg !363
  %TYPE_VOID100 = load i64, ptr @TYPE_VOID, align 8, !dbg !363
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 3, !dbg !363
  store i64 %TYPE_VOID100, ptr %field101, align 8, !dbg !363
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 4, !dbg !363
  store i64 %enum.i6488, ptr %field102, align 8, !dbg !363
  %struct.i64103 = ptrtoint ptr %struct90 to i64, !dbg !363
  %enum.ptr104 = call ptr @HirStmt.ConstDecl(i64 %struct.i64103), !dbg !363
  %enum.i64105 = ptrtoint ptr %enum.ptr104 to i64, !dbg !363
  %call106 = call i64 @List.push(i64 %loop_stmts89, i64 %enum.i64105), !dbg !363
  %body107 = load i64, ptr %body, align 8, !dbg !365
  %xm.ptr108 = inttoptr i64 %body107 to ptr, !dbg !365
  %fget109 = call i64 @Block.__field_get_stmts(ptr %xm.ptr108), !dbg !365
  %len = call i64 @List.len(i64 %fget109), !dbg !365
  %__iter_i = alloca i64, align 8, !dbg !365
  %s = alloca i64, align 8, !dbg !365
  store i64 0, ptr %__iter_i, align 8, !dbg !365
  br label %iter.cond, !dbg !365

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !365
  %cmp = icmp slt i64 %i, %len, !dbg !365
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !365

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !365
  %elem = call i64 @List.__index(i64 %fget109, i64 %i.cur), !dbg !365
  store i64 %elem, ptr %s, align 8, !dbg !365
  %loop_stmts110 = load i64, ptr %loop_stmts, align 8, !dbg !365
  %self111 = load ptr, ptr %self, align 8, !dbg !365
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !365
  %s113 = load i64, ptr %s, align 8, !dbg !365
  %a.ptr114 = inttoptr i64 %v.i64112 to ptr, !dbg !365
  %a.ptr115 = inttoptr i64 %s113 to ptr, !dbg !365
  %call116 = call ptr @Lowerer.lower_stmt(ptr %a.ptr114, ptr %a.ptr115), !dbg !365
  %r.nat = ptrtoint ptr %call116 to i64, !dbg !365
  %call117 = call i64 @List.push(i64 %loop_stmts110, i64 %r.nat), !dbg !365
  br label %iter.inc, !dbg !365

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !365
  %i.next = add i64 %i.inc, 1, !dbg !365
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !365
  br label %iter.cond, !dbg !365

iter.end:                                         ; preds = %iter.cond
  %TYPE_I64118 = load i64, ptr @TYPE_I64, align 8, !dbg !366
  %it119 = load i64, ptr %it, align 8, !dbg !366
  %xm.ptr120 = inttoptr i64 %it119 to ptr, !dbg !366
  %fget121 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr120), !dbg !366
  %call122 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64118, i64 %fget121), !dbg !366
  %ctr_read = alloca i64, align 8, !dbg !366
  store i64 %call122, ptr %ctr_read, align 8, !dbg !366
    #dbg_declare(ptr %ctr_read, !238, !DIExpression(), !367)
  %TYPE_I64123 = load i64, ptr @TYPE_I64, align 8, !dbg !368
  %it124 = load i64, ptr %it, align 8, !dbg !368
  %xm.ptr125 = inttoptr i64 %it124 to ptr, !dbg !368
  %fget126 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr125), !dbg !368
  %call127 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I64123, i64 %fget126), !dbg !368
  %one = alloca i64, align 8, !dbg !368
  store i64 %call127, ptr %one, align 8, !dbg !368
    #dbg_declare(ptr %one, !239, !DIExpression(), !369)
  %struct128 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !370
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 0, !dbg !370
  store i64 %call122, ptr %field129, align 8, !dbg !370
  %etag130 = call i64 @TokenKind.Plus(), !dbg !370
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 1, !dbg !370
  store i64 %etag130, ptr %field131, align 8, !dbg !370
  %it132 = load i64, ptr %it, align 8, !dbg !370
  %xm.ptr133 = inttoptr i64 %it132 to ptr, !dbg !370
  %fget134 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr133), !dbg !370
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 2, !dbg !370
  store i64 %fget134, ptr %field135, align 8, !dbg !370
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 3, !dbg !370
  store i64 %call127, ptr %field136, align 8, !dbg !370
  %TYPE_I64137 = load i64, ptr @TYPE_I64, align 8, !dbg !370
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 4, !dbg !370
  store i64 %TYPE_I64137, ptr %field138, align 8, !dbg !370
  %struct.i64139 = ptrtoint ptr %struct128 to i64, !dbg !370
  %enum.ptr140 = call ptr @HirExpr.Binary(i64 %struct.i64139), !dbg !370
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !370
  %ctr_inc = alloca i64, align 8, !dbg !370
  store i64 %enum.i64141, ptr %ctr_inc, align 8, !dbg !370
    #dbg_declare(ptr %ctr_inc, !240, !DIExpression(), !371)
  %TYPE_I64142 = load i64, ptr @TYPE_I64, align 8, !dbg !372
  %it143 = load i64, ptr %it, align 8, !dbg !372
  %xm.ptr144 = inttoptr i64 %it143 to ptr, !dbg !372
  %fget145 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr144), !dbg !372
  %call146 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64142, i64 %fget145), !dbg !372
  %ctr_target = alloca i64, align 8, !dbg !372
  store i64 %call146, ptr %ctr_target, align 8, !dbg !372
    #dbg_declare(ptr %ctr_target, !241, !DIExpression(), !373)
  %loop_stmts147 = load i64, ptr %loop_stmts, align 8, !dbg !372
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !372
  %field149 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !372
  store i64 %call146, ptr %field149, align 8, !dbg !372
  %it150 = load i64, ptr %it, align 8, !dbg !372
  %xm.ptr151 = inttoptr i64 %it150 to ptr, !dbg !372
  %fget152 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr151), !dbg !372
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !372
  store i64 %fget152, ptr %field153, align 8, !dbg !372
  %field154 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !372
  store i64 %enum.i64141, ptr %field154, align 8, !dbg !372
  %struct.i64155 = ptrtoint ptr %struct148 to i64, !dbg !372
  %enum.ptr156 = call ptr @HirStmt.Assign(i64 %struct.i64155), !dbg !372
  %enum.i64157 = ptrtoint ptr %enum.ptr156 to i64, !dbg !372
  %call158 = call i64 @List.push(i64 %loop_stmts147, i64 %enum.i64157), !dbg !372
  %struct159 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !374
  %body160 = load i64, ptr %body, align 8, !dbg !374
  %xm.ptr161 = inttoptr i64 %body160 to ptr, !dbg !374
  %fget162 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr161), !dbg !374
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 0, !dbg !374
  store i64 %fget162, ptr %field163, align 8, !dbg !374
  %loop_stmts164 = load i64, ptr %loop_stmts, align 8, !dbg !374
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 1, !dbg !374
  store i64 %loop_stmts164, ptr %field165, align 8, !dbg !374
  %etag166 = call i64 @Option.None(), !dbg !374
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 2, !dbg !374
  store i64 %etag166, ptr %field167, align 8, !dbg !374
  %TYPE_VOID168 = load i64, ptr @TYPE_VOID, align 8, !dbg !374
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 3, !dbg !374
  store i64 %TYPE_VOID168, ptr %field169, align 8, !dbg !374
  %struct.i64170 = ptrtoint ptr %struct159 to i64, !dbg !374
  %loop_body = alloca i64, align 8, !dbg !374
  store i64 %struct.i64170, ptr %loop_body, align 8, !dbg !374
    #dbg_declare(ptr %loop_body, !242, !DIExpression(), !375)
  %struct171 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !376
  %pos172 = load i64, ptr %pos, align 8, !dbg !376
  %field173 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 0, !dbg !376
  store i64 %pos172, ptr %field173, align 8, !dbg !376
  %tag = call i64 @Option.Some(), !dbg !376
  %shl = shl i64 %enum.i6465, 8, !dbg !376
  %enum = or i64 %shl, %tag, !dbg !376
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 1, !dbg !376
  store i64 %enum, ptr %field174, align 8, !dbg !376
  %field175 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 2, !dbg !376
  store i64 %struct.i64170, ptr %field175, align 8, !dbg !376
  %struct.i64176 = ptrtoint ptr %struct171 to i64, !dbg !376
  %loop_stmt = alloca i64, align 8, !dbg !376
  store i64 %struct.i64176, ptr %loop_stmt, align 8, !dbg !376
    #dbg_declare(ptr %loop_stmt, !243, !DIExpression(), !377)
  %outer_stmts = alloca i64, align 8, !dbg !378
  %call177 = call i64 @List.new(), !dbg !378
  store i64 %call177, ptr %outer_stmts, align 8, !dbg !378
    #dbg_declare(ptr %outer_stmts, !244, !DIExpression(), !379)
  %outer_stmts178 = load i64, ptr %outer_stmts, align 8, !dbg !378
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !378
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !378
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field180, align 8, !dbg !378
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !378
  store i64 %call13, ptr %field181, align 8, !dbg !378
  %it182 = load i64, ptr %it, align 8, !dbg !378
  %xm.ptr183 = inttoptr i64 %it182 to ptr, !dbg !378
  %fget184 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr183), !dbg !378
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 2, !dbg !378
  store i64 %fget184, ptr %field185, align 8, !dbg !378
  %TYPE_VOID186 = load i64, ptr @TYPE_VOID, align 8, !dbg !378
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 3, !dbg !378
  store i64 %TYPE_VOID186, ptr %field187, align 8, !dbg !378
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 4, !dbg !378
  store i64 %call17, ptr %field188, align 8, !dbg !378
  %struct.i64189 = ptrtoint ptr %struct179 to i64, !dbg !378
  %enum.ptr190 = call ptr @HirStmt.ConstDecl(i64 %struct.i64189), !dbg !378
  %enum.i64191 = ptrtoint ptr %enum.ptr190 to i64, !dbg !378
  %call192 = call i64 @List.push(i64 %outer_stmts178, i64 %enum.i64191), !dbg !378
  %TYPE_I64193 = load i64, ptr @TYPE_I64, align 8, !dbg !380
  %it194 = load i64, ptr %it, align 8, !dbg !380
  %xm.ptr195 = inttoptr i64 %it194 to ptr, !dbg !380
  %fget196 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr195), !dbg !380
  %call197 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64193, i64 %fget196), !dbg !380
  %zero = alloca i64, align 8, !dbg !380
  store i64 %call197, ptr %zero, align 8, !dbg !380
    #dbg_declare(ptr %zero, !245, !DIExpression(), !381)
  %outer_stmts198 = load i64, ptr %outer_stmts, align 8, !dbg !380
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !380
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !380
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field200, align 8, !dbg !380
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !380
  store i64 %call5, ptr %field201, align 8, !dbg !380
  %it202 = load i64, ptr %it, align 8, !dbg !380
  %xm.ptr203 = inttoptr i64 %it202 to ptr, !dbg !380
  %fget204 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr203), !dbg !380
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 2, !dbg !380
  store i64 %fget204, ptr %field205, align 8, !dbg !380
  %TYPE_I64206 = load i64, ptr @TYPE_I64, align 8, !dbg !380
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 3, !dbg !380
  store i64 %TYPE_I64206, ptr %field207, align 8, !dbg !380
  %tag208 = call i64 @Option.Some(), !dbg !380
  %shl209 = shl i64 %call197, 8, !dbg !380
  %enum210 = or i64 %shl209, %tag208, !dbg !380
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 4, !dbg !380
  store i64 %enum210, ptr %field211, align 8, !dbg !380
  %struct.i64212 = ptrtoint ptr %struct199 to i64, !dbg !380
  %enum.ptr213 = call ptr @HirStmt.VarDecl(i64 %struct.i64212), !dbg !380
  %enum.i64214 = ptrtoint ptr %enum.ptr213 to i64, !dbg !380
  %call215 = call i64 @List.push(i64 %outer_stmts198, i64 %enum.i64214), !dbg !380
  %outer_stmts216 = load i64, ptr %outer_stmts, align 8, !dbg !380
  %enum.ptr217 = call ptr @HirStmt.Loop(i64 %struct.i64176), !dbg !380
  %enum.i64218 = ptrtoint ptr %enum.ptr217 to i64, !dbg !380
  %call219 = call i64 @List.push(i64 %outer_stmts216, i64 %enum.i64218), !dbg !380
  %struct220 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !382
  %pos221 = load i64, ptr %pos, align 8, !dbg !382
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 0, !dbg !382
  store i64 %pos221, ptr %field222, align 8, !dbg !382
  %outer_stmts223 = load i64, ptr %outer_stmts, align 8, !dbg !382
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 1, !dbg !382
  store i64 %outer_stmts223, ptr %field224, align 8, !dbg !382
  %etag225 = call i64 @Option.None(), !dbg !382
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 2, !dbg !382
  store i64 %etag225, ptr %field226, align 8, !dbg !382
  %TYPE_VOID227 = load i64, ptr @TYPE_VOID, align 8, !dbg !382
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 3, !dbg !382
  store i64 %TYPE_VOID227, ptr %field228, align 8, !dbg !382
  %struct.i64229 = ptrtoint ptr %struct220 to i64, !dbg !382
  %outer = alloca i64, align 8, !dbg !382
  store i64 %struct.i64229, ptr %outer, align 8, !dbg !382
    #dbg_declare(ptr %outer, !246, !DIExpression(), !383)
  %self230 = load ptr, ptr %self, align 8, !dbg !382
  %v.i64231 = ptrtoint ptr %self230 to i64, !dbg !382
  %a.ptr232 = inttoptr i64 %v.i64231 to ptr, !dbg !382
  call void @Lowerer.restore_scope(ptr %a.ptr232, i64 %call), !dbg !382
  %struct233 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !222
  %enum.ptr234 = call ptr @HirExpr.Block(i64 %struct.i64229), !dbg !222
  %enum.i64235 = ptrtoint ptr %enum.ptr234 to i64, !dbg !222
  %field236 = getelementptr inbounds nuw { i64 }, ptr %struct233, i32 0, i32 0, !dbg !222
  store i64 %enum.i64235, ptr %field236, align 8, !dbg !222
  %struct.i64237 = ptrtoint ptr %struct233 to i64, !dbg !222
  %enum.ptr238 = call ptr @HirStmt.Expr(i64 %struct.i64237), !dbg !222
  %enum.i64239 = ptrtoint ptr %enum.ptr238 to i64, !dbg !222
  ret i64 %enum.i64239, !dbg !222
}

declare i64 @ForStmt.__field_get_cond(i64)

declare ptr @HirStmt.Loop(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @hir_ident(i64, i64, i64, i64)

declare i64 @ForRange.__field_get_pos(i64)

declare i64 @TokenKind.Lt()

declare i64 @ForRange.__field_get_inclusive(i64)

declare i64 @TokenKind.LtEq()

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @TokenKind.Plus()

declare ptr @HirExpr.Block(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @ForIter.__field_get_pos(i64)

declare ptr @HirExpr.Call(i64)

declare ptr @HirExpr.FieldAccess(i64)

declare ptr @HirExpr.Index(i64)

declare ptr @HirStmt.Break(i64)

declare i64 @BreakStmt.__field_get_pos(i64)

declare ptr @HirStmt.Continue(i64)

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @DeferStmt.__field_get_pos(i64)

declare ptr @HirStmt.Defer(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare ptr @HirStmt.Errdefer(i64)

declare i64 @TokenKind.PlusEq()

declare i64 @TokenKind.MinusEq()

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.StarEq()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.SlashEq()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.PercentEq()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.AmpEq()

declare i64 @TokenKind.Amp()

declare i64 @TokenKind.PipeEq()

declare i64 @TokenKind.Pipe()

declare i64 @TokenKind.CaretEq()

declare i64 @TokenKind.Caret()

declare i64 @TokenKind.ShlEq()

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.ShrEq()

declare i64 @TokenKind.Shr()

define i64 @parse_int_literal(ptr %0) !dbg !384 {
entry:
  %s = alloca ptr, align 8, !dbg !285
  store ptr %0, ptr %s, align 8, !dbg !285
  %s1 = load ptr, ptr %s, align 8, !dbg !395
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !395
  %call = call i64 @len(i64 %v.i64), !dbg !395
  %len = alloca i64, align 8, !dbg !395
  store i64 %call, ptr %len, align 8, !dbg !395
    #dbg_declare(ptr %len, !386, !DIExpression(), !396)
  %eq = icmp eq i64 %call, 0, !dbg !395
  %eq.i64 = zext i1 %eq to i64, !dbg !395
  %cond = trunc i64 %eq.i64 to i1, !dbg !395
  br i1 %cond, label %then, label %else, !dbg !395

then:                                             ; preds = %entry
  ret i64 0, !dbg !397

else:                                             ; preds = %entry
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !398
  store i64 0, ptr %start, align 8, !dbg !398
    #dbg_declare(ptr %start, !387, !DIExpression(), !399)
  %negative = alloca i64, align 8, !dbg !400
  store i64 0, ptr %negative, align 8, !dbg !400
    #dbg_declare(ptr %negative, !388, !DIExpression(), !401)
  %s2 = load ptr, ptr %s, align 8, !dbg !400
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !400
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !400
  %eq4 = icmp eq i64 %chr, 45, !dbg !400
  %eq.i645 = zext i1 %eq4 to i64, !dbg !400
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !400
  br i1 %cond6, label %then7, label %else8, !dbg !400

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !402
  store i64 1, ptr %start, align 8, !dbg !403
  br label %merge9, !dbg !403

else8:                                            ; preds = %merge
  br label %merge9, !dbg !403

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !403
  %start10 = load i64, ptr %start, align 8, !dbg !403
  %sub = sub i64 %call, %start10, !dbg !403
  %ge = icmp sge i64 %sub, 2, !dbg !403
  %ge.i64 = zext i1 %ge to i64, !dbg !403
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !403
  br i1 %cond11, label %then12, label %else13, !dbg !403

then12:                                           ; preds = %merge9
  %s15 = load ptr, ptr %s, align 8, !dbg !403
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !403
  %start17 = load i64, ptr %start, align 8, !dbg !403
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %start17), !dbg !403
  %eq19 = icmp eq i64 %chr18, 48, !dbg !403
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !403
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !403
  br i1 %cond21, label %then22, label %else23, !dbg !403

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !404

merge14:                                          ; preds = %else13, %merge24
  %ifval74 = phi i64 [ %ifval73, %merge24 ], [ 0, %else13 ], !dbg !404
  %result = alloca i64, align 8, !dbg !405
  store i64 0, ptr %result, align 8, !dbg !405
    #dbg_declare(ptr %result, !392, !DIExpression(), !406)
  %i = alloca i64, align 8, !dbg !407
  %start75 = load i64, ptr %start, align 8, !dbg !407
  store i64 %start75, ptr %i, align 8, !dbg !407
    #dbg_declare(ptr %i, !393, !DIExpression(), !408)
  br label %while.cond, !dbg !409

then22:                                           ; preds = %then12
  %s25 = load ptr, ptr %s, align 8, !dbg !410
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !410
  %start27 = load i64, ptr %start, align 8, !dbg !410
  %add = add i64 %start27, 1, !dbg !410
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %add), !dbg !410
  %second = alloca i64, align 8, !dbg !410
  store i64 %chr28, ptr %second, align 8, !dbg !410
    #dbg_declare(ptr %second, !389, !DIExpression(), !411)
  %eq29 = icmp eq i64 %chr28, 120, !dbg !410
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !410
  %or.l = trunc i64 %eq.i6430 to i1, !dbg !410
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !410

else23:                                           ; preds = %then12
  br label %merge24, !dbg !404

merge24:                                          ; preds = %else23, %merge59
  %ifval73 = phi i64 [ 0, %merge59 ], [ 0, %else23 ], !dbg !404
  br label %merge14, !dbg !404

or.rhs:                                           ; preds = %then22
  %eq31 = icmp eq i64 %chr28, 88, !dbg !410
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !410
  br label %or.merge, !dbg !410

or.merge:                                         ; preds = %or.rhs, %then22
  %or = phi i64 [ 1, %then22 ], [ %eq.i6432, %or.rhs ], !dbg !410
  %cond33 = trunc i64 %or to i1, !dbg !410
  br i1 %cond33, label %then34, label %else35, !dbg !410

then34:                                           ; preds = %or.merge
  %s37 = load ptr, ptr %s, align 8, !dbg !412
  %v.i6438 = ptrtoint ptr %s37 to i64, !dbg !412
  %start39 = load i64, ptr %start, align 8, !dbg !412
  %add40 = add i64 %start39, 2, !dbg !412
  %a.ptr = inttoptr i64 %v.i6438 to ptr, !dbg !412
  %call41 = call i64 @parse_hex(ptr %a.ptr, i64 %add40), !dbg !412
  %val = alloca i64, align 8, !dbg !412
  store i64 %call41, ptr %val, align 8, !dbg !412
    #dbg_declare(ptr %val, !390, !DIExpression(), !413)
  %negative42 = load i64, ptr %negative, align 8, !dbg !412
  %cond43 = trunc i64 %negative42 to i1, !dbg !412
  br i1 %cond43, label %then44, label %else45, !dbg !412

else35:                                           ; preds = %or.merge
  br label %merge36, !dbg !414

merge36:                                          ; preds = %else35
  %eq48 = icmp eq i64 %chr28, 98, !dbg !414
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !414
  %or.l50 = trunc i64 %eq.i6449 to i1, !dbg !414
  br i1 %or.l50, label %or.merge52, label %or.rhs51, !dbg !414

then44:                                           ; preds = %then34
  %sub47 = sub i64 0, %call41, !dbg !415
  ret i64 %sub47, !dbg !415

else45:                                           ; preds = %then34
  br label %merge46, !dbg !415

merge46:                                          ; preds = %else45
  ret i64 %call41, !dbg !414

or.rhs51:                                         ; preds = %merge36
  %eq53 = icmp eq i64 %chr28, 66, !dbg !414
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !414
  br label %or.merge52, !dbg !414

or.merge52:                                       ; preds = %or.rhs51, %merge36
  %or55 = phi i64 [ 1, %merge36 ], [ %eq.i6454, %or.rhs51 ], !dbg !414
  %cond56 = trunc i64 %or55 to i1, !dbg !414
  br i1 %cond56, label %then57, label %else58, !dbg !414

then57:                                           ; preds = %or.merge52
  %s60 = load ptr, ptr %s, align 8, !dbg !416
  %v.i6461 = ptrtoint ptr %s60 to i64, !dbg !416
  %start62 = load i64, ptr %start, align 8, !dbg !416
  %add63 = add i64 %start62, 2, !dbg !416
  %a.ptr64 = inttoptr i64 %v.i6461 to ptr, !dbg !416
  %call65 = call i64 @parse_bin(ptr %a.ptr64, i64 %add63), !dbg !416
  %val66 = alloca i64, align 8, !dbg !416
  store i64 %call65, ptr %val66, align 8, !dbg !416
    #dbg_declare(ptr %val66, !391, !DIExpression(), !417)
  %negative67 = load i64, ptr %negative, align 8, !dbg !416
  %cond68 = trunc i64 %negative67 to i1, !dbg !416
  br i1 %cond68, label %then69, label %else70, !dbg !416

else58:                                           ; preds = %or.merge52
  br label %merge59, !dbg !404

merge59:                                          ; preds = %else58
  br label %merge24, !dbg !404

then69:                                           ; preds = %then57
  %sub72 = sub i64 0, %call65, !dbg !418
  ret i64 %sub72, !dbg !418

else70:                                           ; preds = %then57
  br label %merge71, !dbg !418

merge71:                                          ; preds = %else70
  ret i64 %call65, !dbg !404

while.cond:                                       ; preds = %merge87, %merge14
  %i76 = load i64, ptr %i, align 8, !dbg !409
  %lt = icmp slt i64 %i76, %call, !dbg !409
  %lt.i64 = zext i1 %lt to i64, !dbg !409
  %cond77 = trunc i64 %lt.i64 to i1, !dbg !409
  br i1 %cond77, label %while.body, label %while.end, !dbg !409

while.body:                                       ; preds = %while.cond
  %s78 = load ptr, ptr %s, align 8, !dbg !419
  %v.i6479 = ptrtoint ptr %s78 to i64, !dbg !419
  %i80 = load i64, ptr %i, align 8, !dbg !419
  %chr81 = call i64 @byte_at(i64 %v.i6479, i64 %i80), !dbg !419
  %ch = alloca i64, align 8, !dbg !419
  store i64 %chr81, ptr %ch, align 8, !dbg !419
    #dbg_declare(ptr %ch, !394, !DIExpression(), !420)
  %eq82 = icmp eq i64 %chr81, 95, !dbg !419
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !419
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !419
  br i1 %cond84, label %then85, label %else86, !dbg !419

while.end:                                        ; preds = %while.cond
  %negative101 = load i64, ptr %negative, align 8, !dbg !421
  %cond102 = trunc i64 %negative101 to i1, !dbg !421
  br i1 %cond102, label %then103, label %else104, !dbg !421

then85:                                           ; preds = %while.body
  br label %merge87, !dbg !419

else86:                                           ; preds = %while.body
  %ge88 = icmp sge i64 %chr81, 48, !dbg !419
  %ge.i6489 = zext i1 %ge88 to i64, !dbg !419
  %and.l = trunc i64 %ge.i6489 to i1, !dbg !419
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !419

merge87:                                          ; preds = %merge93, %then85
  %ifval98 = phi i64 [ 0, %then85 ], [ %ifval97, %merge93 ], !dbg !422
  %i99 = load i64, ptr %i, align 8, !dbg !421
  %add100 = add i64 %i99, 1, !dbg !421
  store i64 %add100, ptr %i, align 8, !dbg !421
  br label %while.cond, !dbg !421

and.rhs:                                          ; preds = %else86
  %le = icmp sle i64 %chr81, 57, !dbg !419
  %le.i64 = zext i1 %le to i64, !dbg !419
  %and.r = trunc i64 %le.i64 to i1, !dbg !419
  br label %and.merge, !dbg !419

and.merge:                                        ; preds = %and.rhs, %else86
  %and = phi i64 [ 0, %else86 ], [ %le.i64, %and.rhs ], !dbg !419
  %cond90 = trunc i64 %and to i1, !dbg !419
  br i1 %cond90, label %then91, label %else92, !dbg !419

then91:                                           ; preds = %and.merge
  %result94 = load i64, ptr %result, align 8, !dbg !422
  %mul = mul i64 %result94, 10, !dbg !422
  %sub95 = sub i64 %chr81, 48, !dbg !422
  %add96 = add i64 %mul, %sub95, !dbg !422
  store i64 %add96, ptr %result, align 8, !dbg !422
  br label %merge93, !dbg !422

else92:                                           ; preds = %and.merge
  br label %merge93, !dbg !422

merge93:                                          ; preds = %else92, %then91
  %ifval97 = phi i64 [ %add96, %then91 ], [ 0, %else92 ], !dbg !422
  br label %merge87, !dbg !422

then103:                                          ; preds = %while.end
  %result106 = load i64, ptr %result, align 8, !dbg !423
  %sub107 = sub i64 0, %result106, !dbg !423
  ret i64 %sub107, !dbg !423

else104:                                          ; preds = %while.end
  br label %merge105, !dbg !423

merge105:                                         ; preds = %else104
  %result108 = load i64, ptr %result, align 8, !dbg !424
  ret i64 %result108, !dbg !424
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @parse_hex(ptr %0, i64 %1) !dbg !425 {
entry:
  %s = alloca ptr, align 8, !dbg !424
  store ptr %0, ptr %s, align 8, !dbg !424
  %start = alloca i64, align 8, !dbg !424
  store i64 %1, ptr %start, align 8, !dbg !424
  %result = alloca i64, align 8, !dbg !430
  store i64 0, ptr %result, align 8, !dbg !430
    #dbg_declare(ptr %result, !427, !DIExpression(), !431)
  %i = alloca i64, align 8, !dbg !432
  %start1 = load i64, ptr %start, align 8, !dbg !432
  store i64 %start1, ptr %i, align 8, !dbg !432
    #dbg_declare(ptr %i, !428, !DIExpression(), !433)
  br label %while.cond, !dbg !434

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !434
  %s3 = load ptr, ptr %s, align 8, !dbg !434
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !434
  %call = call i64 @len(i64 %v.i64), !dbg !434
  %lt = icmp slt i64 %i2, %call, !dbg !434
  %lt.i64 = zext i1 %lt to i64, !dbg !434
  %cond = trunc i64 %lt.i64 to i1, !dbg !434
  br i1 %cond, label %while.body, label %while.end, !dbg !434

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !435
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !435
  %i6 = load i64, ptr %i, align 8, !dbg !435
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !435
  %c = alloca i64, align 8, !dbg !435
  store i64 %chr, ptr %c, align 8, !dbg !435
    #dbg_declare(ptr %c, !429, !DIExpression(), !436)
  %eq = icmp eq i64 %chr, 95, !dbg !435
  %eq.i64 = zext i1 %eq to i64, !dbg !435
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !435
  br i1 %cond7, label %then, label %else, !dbg !435

while.end:                                        ; preds = %while.cond
  %result52 = load i64, ptr %result, align 8, !dbg !437
  ret i64 %result52, !dbg !437

then:                                             ; preds = %while.body
  br label %merge, !dbg !435

else:                                             ; preds = %while.body
  %ge = icmp sge i64 %chr, 48, !dbg !435
  %ge.i64 = zext i1 %ge to i64, !dbg !435
  %and.l = trunc i64 %ge.i64 to i1, !dbg !435
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !435

merge:                                            ; preds = %merge43, %then
  %ifval49 = phi i64 [ 0, %then ], [ %ifval48, %merge43 ], !dbg !438
  %i50 = load i64, ptr %i, align 8, !dbg !439
  %add51 = add i64 %i50, 1, !dbg !439
  store i64 %add51, ptr %i, align 8, !dbg !439
  br label %while.cond, !dbg !439

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !435
  %le.i64 = zext i1 %le to i64, !dbg !435
  %and.r = trunc i64 %le.i64 to i1, !dbg !435
  br label %and.merge, !dbg !435

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !435
  %cond8 = trunc i64 %and to i1, !dbg !435
  br i1 %cond8, label %then9, label %else10, !dbg !435

then9:                                            ; preds = %and.merge
  %result12 = load i64, ptr %result, align 8, !dbg !440
  %mul = mul i64 %result12, 16, !dbg !440
  %sub = sub i64 %chr, 48, !dbg !440
  %add = add i64 %mul, %sub, !dbg !440
  store i64 %add, ptr %result, align 8, !dbg !440
  br label %merge11, !dbg !440

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !440

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !440
  %ge13 = icmp sge i64 %chr, 97, !dbg !440
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !440
  %and.l15 = trunc i64 %ge.i6414 to i1, !dbg !440
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !440

and.rhs16:                                        ; preds = %merge11
  %le18 = icmp sle i64 %chr, 102, !dbg !440
  %le.i6419 = zext i1 %le18 to i64, !dbg !440
  %and.r20 = trunc i64 %le.i6419 to i1, !dbg !440
  br label %and.merge17, !dbg !440

and.merge17:                                      ; preds = %and.rhs16, %merge11
  %and21 = phi i64 [ 0, %merge11 ], [ %le.i6419, %and.rhs16 ], !dbg !440
  %cond22 = trunc i64 %and21 to i1, !dbg !440
  br i1 %cond22, label %then23, label %else24, !dbg !440

then23:                                           ; preds = %and.merge17
  %result26 = load i64, ptr %result, align 8, !dbg !441
  %mul27 = mul i64 %result26, 16, !dbg !441
  %sub28 = sub i64 %chr, 87, !dbg !441
  %add29 = add i64 %mul27, %sub28, !dbg !441
  store i64 %add29, ptr %result, align 8, !dbg !441
  br label %merge25, !dbg !441

else24:                                           ; preds = %and.merge17
  br label %merge25, !dbg !441

merge25:                                          ; preds = %else24, %then23
  %ifval30 = phi i64 [ %add29, %then23 ], [ 0, %else24 ], !dbg !441
  %ge31 = icmp sge i64 %chr, 65, !dbg !441
  %ge.i6432 = zext i1 %ge31 to i64, !dbg !441
  %and.l33 = trunc i64 %ge.i6432 to i1, !dbg !441
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !441

and.rhs34:                                        ; preds = %merge25
  %le36 = icmp sle i64 %chr, 70, !dbg !441
  %le.i6437 = zext i1 %le36 to i64, !dbg !441
  %and.r38 = trunc i64 %le.i6437 to i1, !dbg !441
  br label %and.merge35, !dbg !441

and.merge35:                                      ; preds = %and.rhs34, %merge25
  %and39 = phi i64 [ 0, %merge25 ], [ %le.i6437, %and.rhs34 ], !dbg !441
  %cond40 = trunc i64 %and39 to i1, !dbg !441
  br i1 %cond40, label %then41, label %else42, !dbg !441

then41:                                           ; preds = %and.merge35
  %result44 = load i64, ptr %result, align 8, !dbg !438
  %mul45 = mul i64 %result44, 16, !dbg !438
  %sub46 = sub i64 %chr, 55, !dbg !438
  %add47 = add i64 %mul45, %sub46, !dbg !438
  store i64 %add47, ptr %result, align 8, !dbg !438
  br label %merge43, !dbg !438

else42:                                           ; preds = %and.merge35
  br label %merge43, !dbg !438

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %add47, %then41 ], [ 0, %else42 ], !dbg !438
  br label %merge, !dbg !438
}

define internal i64 @parse_bin(ptr %0, i64 %1) !dbg !442 {
entry:
  %s = alloca ptr, align 8, !dbg !437
  store ptr %0, ptr %s, align 8, !dbg !437
  %start = alloca i64, align 8, !dbg !437
  store i64 %1, ptr %start, align 8, !dbg !437
  %result = alloca i64, align 8, !dbg !447
  store i64 0, ptr %result, align 8, !dbg !447
    #dbg_declare(ptr %result, !444, !DIExpression(), !448)
  %i = alloca i64, align 8, !dbg !449
  %start1 = load i64, ptr %start, align 8, !dbg !449
  store i64 %start1, ptr %i, align 8, !dbg !449
    #dbg_declare(ptr %i, !445, !DIExpression(), !450)
  br label %while.cond, !dbg !451

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !451
  %s3 = load ptr, ptr %s, align 8, !dbg !451
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !451
  %call = call i64 @len(i64 %v.i64), !dbg !451
  %lt = icmp slt i64 %i2, %call, !dbg !451
  %lt.i64 = zext i1 %lt to i64, !dbg !451
  %cond = trunc i64 %lt.i64 to i1, !dbg !451
  br i1 %cond, label %while.body, label %while.end, !dbg !451

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !452
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !452
  %i6 = load i64, ptr %i, align 8, !dbg !452
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !452
  %c = alloca i64, align 8, !dbg !452
  store i64 %chr, ptr %c, align 8, !dbg !452
    #dbg_declare(ptr %c, !446, !DIExpression(), !453)
  %eq = icmp eq i64 %chr, 95, !dbg !452
  %eq.i64 = zext i1 %eq to i64, !dbg !452
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !452
  br i1 %cond7, label %then, label %else, !dbg !452

while.end:                                        ; preds = %while.cond
  %result27 = load i64, ptr %result, align 8, !dbg !454
  ret i64 %result27, !dbg !454

then:                                             ; preds = %while.body
  br label %merge, !dbg !452

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 48, !dbg !452
  %eq.i649 = zext i1 %eq8 to i64, !dbg !452
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !452
  br i1 %cond10, label %then11, label %else12, !dbg !452

merge:                                            ; preds = %merge20, %then
  %ifval24 = phi i64 [ 0, %then ], [ %ifval23, %merge20 ], !dbg !455
  %i25 = load i64, ptr %i, align 8, !dbg !456
  %add26 = add i64 %i25, 1, !dbg !456
  store i64 %add26, ptr %i, align 8, !dbg !456
  br label %while.cond, !dbg !456

then11:                                           ; preds = %else
  %result14 = load i64, ptr %result, align 8, !dbg !457
  %mul = mul i64 %result14, 2, !dbg !457
  store i64 %mul, ptr %result, align 8, !dbg !457
  br label %merge13, !dbg !457

else12:                                           ; preds = %else
  br label %merge13, !dbg !457

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %mul, %then11 ], [ 0, %else12 ], !dbg !457
  %eq15 = icmp eq i64 %chr, 49, !dbg !457
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !457
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !457
  br i1 %cond17, label %then18, label %else19, !dbg !457

then18:                                           ; preds = %merge13
  %result21 = load i64, ptr %result, align 8, !dbg !455
  %mul22 = mul i64 %result21, 2, !dbg !455
  %add = add i64 %mul22, 1, !dbg !455
  store i64 %add, ptr %result, align 8, !dbg !455
  br label %merge20, !dbg !455

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !455

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %add, %then18 ], [ 0, %else19 ], !dbg !455
  br label %merge, !dbg !455
}

define double @parse_float_literal(ptr %0) !dbg !458 {
entry:
  %s = alloca ptr, align 8, !dbg !454
  store ptr %0, ptr %s, align 8, !dbg !454
  %s1 = load ptr, ptr %s, align 8, !dbg !470
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !470
  %call = call i64 @len(i64 %v.i64), !dbg !470
  %len = alloca i64, align 8, !dbg !470
  store i64 %call, ptr %len, align 8, !dbg !470
    #dbg_declare(ptr %len, !460, !DIExpression(), !471)
  %eq = icmp eq i64 %call, 0, !dbg !470
  %eq.i64 = zext i1 %eq to i64, !dbg !470
  %cond = trunc i64 %eq.i64 to i1, !dbg !470
  br i1 %cond, label %then, label %else, !dbg !470

then:                                             ; preds = %entry
  ret double 0.000000e+00, !dbg !472

else:                                             ; preds = %entry
  br label %merge, !dbg !472

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !473
  store i64 0, ptr %start, align 8, !dbg !473
    #dbg_declare(ptr %start, !461, !DIExpression(), !474)
  %negative = alloca i64, align 8, !dbg !475
  store i64 0, ptr %negative, align 8, !dbg !475
    #dbg_declare(ptr %negative, !462, !DIExpression(), !476)
  %s2 = load ptr, ptr %s, align 8, !dbg !475
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !475
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !475
  %eq4 = icmp eq i64 %chr, 45, !dbg !475
  %eq.i645 = zext i1 %eq4 to i64, !dbg !475
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !475
  br i1 %cond6, label %then7, label %else8, !dbg !475

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !477
  store i64 1, ptr %start, align 8, !dbg !478
  br label %merge9, !dbg !478

else8:                                            ; preds = %merge
  br label %merge9, !dbg !478

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !478
  %int_part = alloca i64, align 8, !dbg !479
  store i64 0, ptr %int_part, align 8, !dbg !479
    #dbg_declare(ptr %int_part, !463, !DIExpression(), !480)
  %i = alloca i64, align 8, !dbg !481
  %start10 = load i64, ptr %start, align 8, !dbg !481
  store i64 %start10, ptr %i, align 8, !dbg !481
    #dbg_declare(ptr %i, !464, !DIExpression(), !482)
  br label %while.cond, !dbg !483

while.cond:                                       ; preds = %merge30, %merge9
  %i11 = load i64, ptr %i, align 8, !dbg !483
  %lt = icmp slt i64 %i11, %call, !dbg !483
  %lt.i64 = zext i1 %lt to i64, !dbg !483
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !483
  br i1 %cond12, label %while.body, label %while.end, !dbg !483

while.body:                                       ; preds = %while.cond
  %s13 = load ptr, ptr %s, align 8, !dbg !484
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !484
  %i15 = load i64, ptr %i, align 8, !dbg !484
  %chr16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !484
  %ch = alloca i64, align 8, !dbg !484
  store i64 %chr16, ptr %ch, align 8, !dbg !484
    #dbg_declare(ptr %ch, !465, !DIExpression(), !485)
  %eq17 = icmp eq i64 %chr16, 46, !dbg !484
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !484
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !484
  br i1 %cond19, label %then20, label %else21, !dbg !484

while.end:                                        ; preds = %then20, %while.cond
  %frac_part = alloca i64, align 8, !dbg !486
  store i64 0, ptr %frac_part, align 8, !dbg !486
    #dbg_declare(ptr %frac_part, !466, !DIExpression(), !487)
  %frac_div = alloca i64, align 8, !dbg !488
  store i64 4621819117588971520, ptr %frac_div, align 8, !dbg !488
    #dbg_declare(ptr %frac_div, !467, !DIExpression(), !489)
  br label %while.cond42, !dbg !490

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !491
  %add = add i64 %i23, 1, !dbg !491
  store i64 %add, ptr %i, align 8, !dbg !491
  br label %while.end, !dbg !492

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !492

merge22:                                          ; preds = %else21, %post.break
  %ifval24 = phi i64 [ 0, %post.break ], [ 0, %else21 ], !dbg !492
  %eq25 = icmp eq i64 %chr16, 95, !dbg !492
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !492
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !492
  br i1 %cond27, label %then28, label %else29, !dbg !492

post.break:                                       ; No predecessors!
  br label %merge22, !dbg !492

then28:                                           ; preds = %merge22
  br label %merge30, !dbg !492

else29:                                           ; preds = %merge22
  %ge = icmp sge i64 %chr16, 48, !dbg !492
  %ge.i64 = zext i1 %ge to i64, !dbg !492
  %and.l = trunc i64 %ge.i64 to i1, !dbg !492
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !492

merge30:                                          ; preds = %merge34, %then28
  %ifval39 = phi i64 [ 0, %then28 ], [ %ifval38, %merge34 ], !dbg !493
  %i40 = load i64, ptr %i, align 8, !dbg !494
  %add41 = add i64 %i40, 1, !dbg !494
  store i64 %add41, ptr %i, align 8, !dbg !494
  br label %while.cond, !dbg !494

and.rhs:                                          ; preds = %else29
  %le = icmp sle i64 %chr16, 57, !dbg !492
  %le.i64 = zext i1 %le to i64, !dbg !492
  %and.r = trunc i64 %le.i64 to i1, !dbg !492
  br label %and.merge, !dbg !492

and.merge:                                        ; preds = %and.rhs, %else29
  %and = phi i64 [ 0, %else29 ], [ %le.i64, %and.rhs ], !dbg !492
  %cond31 = trunc i64 %and to i1, !dbg !492
  br i1 %cond31, label %then32, label %else33, !dbg !492

then32:                                           ; preds = %and.merge
  %int_part35 = load i64, ptr %int_part, align 8, !dbg !493
  %fl = bitcast i64 %int_part35 to double, !dbg !493
  %fmul = fmul double %fl, 1.000000e+01, !dbg !493
  %f.i64 = bitcast double %fmul to i64, !dbg !493
  %sub = sub i64 %chr16, 48, !dbg !493
  %fl36 = bitcast i64 %f.i64 to double, !dbg !493
  %fr = bitcast i64 %sub to double, !dbg !493
  %fadd = fadd double %fl36, %fr, !dbg !493
  %f.i6437 = bitcast double %fadd to i64, !dbg !493
  store i64 %f.i6437, ptr %int_part, align 8, !dbg !493
  br label %merge34, !dbg !493

else33:                                           ; preds = %and.merge
  br label %merge34, !dbg !493

merge34:                                          ; preds = %else33, %then32
  %ifval38 = phi i64 [ %f.i6437, %then32 ], [ 0, %else33 ], !dbg !493
  br label %merge30, !dbg !493

while.cond42:                                     ; preds = %merge59, %while.end
  %i45 = load i64, ptr %i, align 8, !dbg !490
  %lt46 = icmp slt i64 %i45, %call, !dbg !490
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !490
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !490
  br i1 %cond48, label %while.body43, label %while.end44, !dbg !490

while.body43:                                     ; preds = %while.cond42
  %s49 = load ptr, ptr %s, align 8, !dbg !495
  %v.i6450 = ptrtoint ptr %s49 to i64, !dbg !495
  %i51 = load i64, ptr %i, align 8, !dbg !495
  %chr52 = call i64 @byte_at(i64 %v.i6450, i64 %i51), !dbg !495
  %ch53 = alloca i64, align 8, !dbg !495
  store i64 %chr52, ptr %ch53, align 8, !dbg !495
    #dbg_declare(ptr %ch53, !468, !DIExpression(), !496)
  %eq54 = icmp eq i64 %chr52, 95, !dbg !495
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !495
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !495
  br i1 %cond56, label %then57, label %else58, !dbg !495

while.end44:                                      ; preds = %while.cond42
  %result = alloca i64, align 8, !dbg !497
  %int_part91 = load i64, ptr %int_part, align 8, !dbg !497
  %frac_part92 = load i64, ptr %frac_part, align 8, !dbg !497
  %fl93 = bitcast i64 %int_part91 to double, !dbg !497
  %fr94 = bitcast i64 %frac_part92 to double, !dbg !497
  %fadd95 = fadd double %fl93, %fr94, !dbg !497
  %f.i6496 = bitcast double %fadd95 to i64, !dbg !497
  store i64 %f.i6496, ptr %result, align 8, !dbg !497
    #dbg_declare(ptr %result, !469, !DIExpression(), !498)
  %negative97 = load i64, ptr %negative, align 8, !dbg !497
  %cond98 = trunc i64 %negative97 to i1, !dbg !497
  br i1 %cond98, label %then99, label %else100, !dbg !497

then57:                                           ; preds = %while.body43
  br label %merge59, !dbg !495

else58:                                           ; preds = %while.body43
  %ge60 = icmp sge i64 %chr52, 48, !dbg !495
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !495
  %and.l62 = trunc i64 %ge.i6461 to i1, !dbg !495
  br i1 %and.l62, label %and.rhs63, label %and.merge64, !dbg !495

merge59:                                          ; preds = %merge72, %then57
  %ifval88 = phi i64 [ 0, %then57 ], [ %ifval87, %merge72 ], !dbg !499
  %i89 = load i64, ptr %i, align 8, !dbg !500
  %add90 = add i64 %i89, 1, !dbg !500
  store i64 %add90, ptr %i, align 8, !dbg !500
  br label %while.cond42, !dbg !500

and.rhs63:                                        ; preds = %else58
  %le65 = icmp sle i64 %chr52, 57, !dbg !495
  %le.i6466 = zext i1 %le65 to i64, !dbg !495
  %and.r67 = trunc i64 %le.i6466 to i1, !dbg !495
  br label %and.merge64, !dbg !495

and.merge64:                                      ; preds = %and.rhs63, %else58
  %and68 = phi i64 [ 0, %else58 ], [ %le.i6466, %and.rhs63 ], !dbg !495
  %cond69 = trunc i64 %and68 to i1, !dbg !495
  br i1 %cond69, label %then70, label %else71, !dbg !495

then70:                                           ; preds = %and.merge64
  %frac_part73 = load i64, ptr %frac_part, align 8, !dbg !501
  %sub74 = sub i64 %chr52, 48, !dbg !501
  %frac_div75 = load i64, ptr %frac_div, align 8, !dbg !501
  %fl76 = bitcast i64 %sub74 to double, !dbg !501
  %fr77 = bitcast i64 %frac_div75 to double, !dbg !501
  %fdiv = fdiv double %fl76, %fr77, !dbg !501
  %f.i6478 = bitcast double %fdiv to i64, !dbg !501
  %fl79 = bitcast i64 %frac_part73 to double, !dbg !501
  %fr80 = bitcast i64 %f.i6478 to double, !dbg !501
  %fadd81 = fadd double %fl79, %fr80, !dbg !501
  %f.i6482 = bitcast double %fadd81 to i64, !dbg !501
  store i64 %f.i6482, ptr %frac_part, align 8, !dbg !501
  %frac_div83 = load i64, ptr %frac_div, align 8, !dbg !499
  %fl84 = bitcast i64 %frac_div83 to double, !dbg !499
  %fmul85 = fmul double %fl84, 1.000000e+01, !dbg !499
  %f.i6486 = bitcast double %fmul85 to i64, !dbg !499
  store i64 %f.i6486, ptr %frac_div, align 8, !dbg !499
  br label %merge72, !dbg !499

else71:                                           ; preds = %and.merge64
  br label %merge72, !dbg !499

merge72:                                          ; preds = %else71, %then70
  %ifval87 = phi i64 [ %f.i6486, %then70 ], [ 0, %else71 ], !dbg !499
  br label %merge59, !dbg !499

then99:                                           ; preds = %while.end44
  %result102 = load i64, ptr %result, align 8, !dbg !502
  %fr103 = bitcast i64 %result102 to double, !dbg !502
  %fsub = fsub double 0.000000e+00, %fr103, !dbg !502
  %f.i64104 = bitcast double %fsub to i64, !dbg !502
  store i64 %f.i64104, ptr %result, align 8, !dbg !502
  br label %merge101, !dbg !502

else100:                                          ; preds = %while.end44
  br label %merge101, !dbg !502

merge101:                                         ; preds = %else100, %then99
  %ifval105 = phi i64 [ %f.i64104, %then99 ], [ 0, %else100 ], !dbg !502
  %result106 = load i64, ptr %result, align 8, !dbg !503
  %r.f64 = bitcast i64 %result106 to double, !dbg !503
  ret double %r.f64, !dbg !503
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.new", linkageName: "Lowerer.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 55, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Lowerer.get_errors", linkageName: "Lowerer.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 66, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Lowerer.get_decl_count", linkageName: "Lowerer.get_decl_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 70, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Lowerer.get_decl", linkageName: "Lowerer.get_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 74, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Lowerer.next_binding_id", linkageName: "Lowerer.next_binding_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "id", scope: !12, file: !1, line: 78, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 78, column: 9, scope: !12)
!17 = !DILocation(line: 78, scope: !12)
!18 = !DILocation(line: 79, column: 22, scope: !12)
!19 = !DILocation(line: 80, column: 9, scope: !12)
!20 = distinct !DISubprogram(name: "Lowerer.register_binding", linkageName: "Lowerer.register_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = distinct !DISubprogram(name: "Lowerer.save_scope", linkageName: "Lowerer.save_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 91, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "Lowerer.restore_scope", linkageName: "Lowerer.restore_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 96, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "Lowerer.resolve_name", linkageName: "Lowerer.resolve_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 105, type: !15)
!28 = !DILocation(line: 105, column: 9, scope: !25)
!29 = !DILocation(line: 105, scope: !25)
!30 = !DILocation(line: 106, column: 9, scope: !25)
!31 = !DILocation(line: 107, column: 15, scope: !25)
!32 = !DILocation(line: 109, column: 17, scope: !25)
!33 = !DILocation(line: 112, column: 9, scope: !25)
!34 = distinct !DISubprogram(name: "Lowerer.error", linkageName: "Lowerer.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = distinct !DISubprogram(name: "Lowerer.lower_file", linkageName: "Lowerer.lower_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39, !40, !41, !42}
!37 = !DILocalVariable(name: "decls", scope: !35, file: !1, line: 124, type: !15)
!38 = !DILocalVariable(name: "existing_names", scope: !35, file: !1, line: 128, type: !15)
!39 = !DILocalVariable(name: "fd_effect", scope: !35, file: !1, line: 155, type: !15)
!40 = !DILocalVariable(name: "is_async", scope: !35, file: !1, line: 156, type: !15)
!41 = !DILocalVariable(name: "actx", scope: !35, file: !1, line: 166, type: !15)
!42 = !DILocalVariable(name: "async_decls", scope: !35, file: !1, line: 167, type: !15)
!43 = !DILocation(line: 124, column: 9, scope: !35)
!44 = !DILocation(line: 124, scope: !35)
!45 = !DILocation(line: 128, column: 9, scope: !35)
!46 = !DILocation(line: 128, scope: !35)
!47 = !DILocation(line: 129, column: 9, scope: !35)
!48 = !DILocation(line: 149, column: 9, scope: !35)
!49 = !DILocation(line: 172, column: 25, scope: !35)
!50 = !DILocation(line: 203, column: 27, scope: !35)
!51 = !DILocation(line: 204, column: 25, scope: !35)
!52 = !DILocation(line: 205, column: 9, scope: !35)
!53 = !DILocation(line: 155, column: 21, scope: !35)
!54 = !DILocation(line: 155, scope: !35)
!55 = !DILocation(line: 156, column: 21, scope: !35)
!56 = !DILocation(line: 156, scope: !35)
!57 = !DILocation(line: 160, column: 42, scope: !35)
!58 = !DILocation(line: 166, column: 25, scope: !35)
!59 = !DILocation(line: 166, scope: !35)
!60 = !DILocation(line: 167, column: 25, scope: !35)
!61 = !DILocation(line: 167, scope: !35)
!62 = !DILocation(line: 168, column: 38, scope: !35)
!63 = !DILocation(line: 169, column: 25, scope: !35)
!64 = distinct !DISubprogram(name: "Lowerer.lower_fn_decl", linkageName: "Lowerer.lower_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72}
!66 = !DILocalVariable(name: "scope_depth", scope: !64, file: !1, line: 213, type: !15)
!67 = !DILocalVariable(name: "id", scope: !64, file: !1, line: 214, type: !15)
!68 = !DILocalVariable(name: "params", scope: !64, file: !1, line: 215, type: !15)
!69 = !DILocalVariable(name: "pid", scope: !64, file: !1, line: 217, type: !15)
!70 = !DILocalVariable(name: "pname", scope: !64, file: !1, line: 218, type: !15)
!71 = !DILocalVariable(name: "ppos", scope: !64, file: !1, line: 219, type: !15)
!72 = !DILocalVariable(name: "body", scope: !64, file: !1, line: 224, type: !15)
!73 = !DILocation(line: 213, column: 9, scope: !64)
!74 = !DILocation(line: 213, scope: !64)
!75 = !DILocation(line: 214, column: 9, scope: !64)
!76 = !DILocation(line: 214, scope: !64)
!77 = !DILocation(line: 215, column: 9, scope: !64)
!78 = !DILocation(line: 215, scope: !64)
!79 = !DILocation(line: 216, column: 9, scope: !64)
!80 = !DILocation(line: 217, column: 13, scope: !64)
!81 = !DILocation(line: 217, scope: !64)
!82 = !DILocation(line: 218, column: 13, scope: !64)
!83 = !DILocation(line: 218, scope: !64)
!84 = !DILocation(line: 219, column: 13, scope: !64)
!85 = !DILocation(line: 219, scope: !64)
!86 = !DILocation(line: 224, column: 9, scope: !64)
!87 = !DILocation(line: 224, scope: !64)
!88 = !DILocation(line: 226, column: 9, scope: !64)
!89 = distinct !DISubprogram(name: "Lowerer.lower_struct_decl", linkageName: "Lowerer.lower_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93, !94}
!91 = !DILocalVariable(name: "fields", scope: !89, file: !1, line: 234, type: !15)
!92 = !DILocalVariable(name: "fname", scope: !89, file: !1, line: 236, type: !15)
!93 = !DILocalVariable(name: "fpos", scope: !89, file: !1, line: 237, type: !15)
!94 = !DILocalVariable(name: "methods", scope: !89, file: !1, line: 240, type: !15)
!95 = !DILocation(line: 234, column: 9, scope: !89)
!96 = !DILocation(line: 234, scope: !89)
!97 = !DILocation(line: 235, column: 9, scope: !89)
!98 = !DILocation(line: 236, column: 13, scope: !89)
!99 = !DILocation(line: 236, scope: !89)
!100 = !DILocation(line: 237, column: 13, scope: !89)
!101 = !DILocation(line: 237, scope: !89)
!102 = !DILocation(line: 240, column: 9, scope: !89)
!103 = !DILocation(line: 240, scope: !89)
!104 = !DILocation(line: 241, column: 9, scope: !89)
!105 = !DILocation(line: 244, column: 9, scope: !89)
!106 = distinct !DISubprogram(name: "Lowerer.lower_enum_decl", linkageName: "Lowerer.lower_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110}
!108 = !DILocalVariable(name: "variants", scope: !106, file: !1, line: 251, type: !15)
!109 = !DILocalVariable(name: "vname", scope: !106, file: !1, line: 253, type: !15)
!110 = !DILocalVariable(name: "vpos", scope: !106, file: !1, line: 254, type: !15)
!111 = !DILocation(line: 251, column: 9, scope: !106)
!112 = !DILocation(line: 251, scope: !106)
!113 = !DILocation(line: 252, column: 9, scope: !106)
!114 = !DILocation(line: 253, column: 13, scope: !106)
!115 = !DILocation(line: 253, scope: !106)
!116 = !DILocation(line: 254, column: 13, scope: !106)
!117 = !DILocation(line: 254, scope: !106)
!118 = !DILocation(line: 257, column: 9, scope: !106)
!119 = distinct !DISubprogram(name: "Lowerer.lower_impl_decl", linkageName: "Lowerer.lower_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "methods", scope: !119, file: !1, line: 263, type: !15)
!122 = !DILocation(line: 263, column: 9, scope: !119)
!123 = !DILocation(line: 263, scope: !119)
!124 = !DILocation(line: 264, column: 9, scope: !119)
!125 = !DILocation(line: 267, column: 9, scope: !119)
!126 = distinct !DISubprogram(name: "Lowerer.lower_trait_decl", linkageName: "Lowerer.lower_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "methods", scope: !126, file: !1, line: 274, type: !15)
!129 = !DILocation(line: 274, column: 9, scope: !126)
!130 = !DILocation(line: 274, scope: !126)
!131 = !DILocation(line: 275, column: 9, scope: !126)
!132 = !DILocation(line: 278, column: 9, scope: !126)
!133 = distinct !DISubprogram(name: "Lowerer.lower_block", linkageName: "Lowerer.lower_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "scope_depth", scope: !133, file: !1, line: 288, type: !15)
!136 = !DILocalVariable(name: "stmts", scope: !133, file: !1, line: 289, type: !15)
!137 = !DILocation(line: 288, column: 9, scope: !133)
!138 = !DILocation(line: 288, scope: !133)
!139 = !DILocation(line: 289, column: 9, scope: !133)
!140 = !DILocation(line: 289, scope: !133)
!141 = !DILocation(line: 290, column: 9, scope: !133)
!142 = !DILocation(line: 294, column: 9, scope: !133)
!143 = distinct !DISubprogram(name: "Lowerer.lower_stmt", linkageName: "Lowerer.lower_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "expr", scope: !143, file: !1, line: 307, type: !15)
!146 = !DILocation(line: 318, column: 37, scope: !143)
!147 = !DILocation(line: 307, column: 17, scope: !143)
!148 = !DILocation(line: 307, scope: !143)
!149 = !DILocation(line: 308, column: 17, scope: !143)
!150 = !DILocation(line: 310, column: 34, scope: !143)
!151 = !DILocation(line: 311, column: 35, scope: !143)
!152 = !DILocation(line: 312, column: 35, scope: !143)
!153 = !DILocation(line: 313, column: 37, scope: !143)
!154 = !DILocation(line: 314, column: 31, scope: !143)
!155 = !DILocation(line: 315, column: 33, scope: !143)
!156 = !DILocation(line: 316, column: 36, scope: !143)
!157 = !DILocation(line: 317, column: 33, scope: !143)
!158 = distinct !DISubprogram(name: "Lowerer.lower_return", linkageName: "Lowerer.lower_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160}
!160 = !DILocalVariable(name: "value", scope: !158, file: !1, line: 366, type: !15)
!161 = !DILocation(line: 362, column: 9, scope: !162)
!162 = distinct !DISubprogram(name: "Lowerer.lower_assign", linkageName: "Lowerer.lower_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169}
!164 = !DILocalVariable(name: "target", scope: !162, file: !1, line: 350, type: !15)
!165 = !DILocalVariable(name: "value", scope: !162, file: !1, line: 352, type: !15)
!166 = !DILocalVariable(name: "bin_op", scope: !162, file: !1, line: 356, type: !15)
!167 = !DILocalVariable(name: "rhs", scope: !162, file: !1, line: 357, type: !15)
!168 = !DILocalVariable(name: "target2", scope: !162, file: !1, line: 358, type: !15)
!169 = !DILocalVariable(name: "bin", scope: !162, file: !1, line: 359, type: !15)
!170 = !DILocation(line: 366, column: 9, scope: !158)
!171 = !DILocation(line: 366, scope: !158)
!172 = !DILocation(line: 369, column: 23, scope: !158)
!173 = !DILocation(line: 373, column: 9, scope: !158)
!174 = !DILocation(line: 344, column: 9, scope: !175)
!175 = distinct !DISubprogram(name: "Lowerer.lower_const_decl", linkageName: "Lowerer.lower_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "id", scope: !175, file: !1, line: 340, type: !15)
!178 = !DILocalVariable(name: "init", scope: !175, file: !1, line: 342, type: !15)
!179 = !DILocation(line: 350, column: 9, scope: !162)
!180 = !DILocation(line: 350, scope: !162)
!181 = !DILocation(line: 352, column: 13, scope: !162)
!182 = !DILocation(line: 352, scope: !162)
!183 = !DILocation(line: 353, column: 13, scope: !162)
!184 = !DILocation(line: 356, column: 9, scope: !162)
!185 = !DILocation(line: 356, scope: !162)
!186 = !DILocation(line: 357, column: 9, scope: !162)
!187 = !DILocation(line: 357, scope: !162)
!188 = !DILocation(line: 358, column: 9, scope: !162)
!189 = !DILocation(line: 358, scope: !162)
!190 = !DILocation(line: 359, column: 9, scope: !162)
!191 = !DILocation(line: 359, scope: !162)
!192 = distinct !DISubprogram(name: "Lowerer.lower_var_decl", linkageName: "Lowerer.lower_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195}
!194 = !DILocalVariable(name: "id", scope: !192, file: !1, line: 323, type: !15)
!195 = !DILocalVariable(name: "init", scope: !192, file: !1, line: 326, type: !15)
!196 = !DILocation(line: 323, column: 9, scope: !192)
!197 = !DILocation(line: 323, scope: !192)
!198 = !DILocation(line: 326, column: 9, scope: !192)
!199 = !DILocation(line: 326, scope: !192)
!200 = !DILocation(line: 329, column: 22, scope: !192)
!201 = !DILocation(line: 334, column: 9, scope: !192)
!202 = !DILocation(line: 340, column: 9, scope: !175)
!203 = !DILocation(line: 340, scope: !175)
!204 = !DILocation(line: 342, column: 9, scope: !175)
!205 = !DILocation(line: 342, scope: !175)
!206 = distinct !DISubprogram(name: "Lowerer.lower_for", linkageName: "Lowerer.lower_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210}
!208 = !DILocalVariable(name: "cond_expr", scope: !206, file: !1, line: 390, type: !15)
!209 = !DILocalVariable(name: "body", scope: !206, file: !1, line: 391, type: !15)
!210 = !DILocalVariable(name: "body", scope: !206, file: !1, line: 399, type: !15)
!211 = !DILocation(line: 379, column: 33, scope: !206)
!212 = !DILocation(line: 384, column: 34, scope: !206)
!213 = !DILocation(line: 392, column: 17, scope: !206)
!214 = !DILocation(line: 399, column: 9, scope: !206)
!215 = !DILocation(line: 399, scope: !206)
!216 = !DILocation(line: 400, column: 9, scope: !206)
!217 = !DILocation(line: 390, column: 17, scope: !206)
!218 = !DILocation(line: 390, scope: !206)
!219 = !DILocation(line: 391, column: 17, scope: !206)
!220 = !DILocation(line: 391, scope: !206)
!221 = distinct !DISubprogram(name: "Lowerer.lower_break", linkageName: "Lowerer.lower_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 536, column: 9, scope: !223)
!223 = distinct !DISubprogram(name: "Lowerer.lower_for_iter", linkageName: "Lowerer.lower_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246}
!225 = !DILocalVariable(name: "scope_depth", scope: !223, file: !1, line: 465, type: !15)
!226 = !DILocalVariable(name: "counter_id", scope: !223, file: !1, line: 466, type: !15)
!227 = !DILocalVariable(name: "item_id", scope: !223, file: !1, line: 467, type: !15)
!228 = !DILocalVariable(name: "coll_id", scope: !223, file: !1, line: 468, type: !15)
!229 = !DILocalVariable(name: "coll", scope: !223, file: !1, line: 470, type: !15)
!230 = !DILocalVariable(name: "counter_ref", scope: !223, file: !1, line: 476, type: !15)
!231 = !DILocalVariable(name: "coll_for_len", scope: !223, file: !1, line: 477, type: !15)
!232 = !DILocalVariable(name: "len_call", scope: !223, file: !1, line: 478, type: !15)
!233 = !DILocalVariable(name: "cond", scope: !223, file: !1, line: 485, type: !15)
!234 = !DILocalVariable(name: "loop_stmts", scope: !223, file: !1, line: 490, type: !15)
!235 = !DILocalVariable(name: "coll_for_idx", scope: !223, file: !1, line: 491, type: !15)
!236 = !DILocalVariable(name: "counter_for_idx", scope: !223, file: !1, line: 492, type: !15)
!237 = !DILocalVariable(name: "indexed", scope: !223, file: !1, line: 493, type: !15)
!238 = !DILocalVariable(name: "ctr_read", scope: !223, file: !1, line: 503, type: !15)
!239 = !DILocalVariable(name: "one", scope: !223, file: !1, line: 504, type: !15)
!240 = !DILocalVariable(name: "ctr_inc", scope: !223, file: !1, line: 505, type: !15)
!241 = !DILocalVariable(name: "ctr_target", scope: !223, file: !1, line: 508, type: !15)
!242 = !DILocalVariable(name: "loop_body", scope: !223, file: !1, line: 511, type: !15)
!243 = !DILocalVariable(name: "loop_stmt", scope: !223, file: !1, line: 515, type: !15)
!244 = !DILocalVariable(name: "outer_stmts", scope: !223, file: !1, line: 519, type: !15)
!245 = !DILocalVariable(name: "zero", scope: !223, file: !1, line: 525, type: !15)
!246 = !DILocalVariable(name: "outer", scope: !223, file: !1, line: 531, type: !15)
!247 = !DILocation(line: 540, column: 9, scope: !221)
!248 = distinct !DISubprogram(name: "Lowerer.lower_continue", linkageName: "Lowerer.lower_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!249 = !DILocation(line: 544, column: 9, scope: !248)
!250 = distinct !DISubprogram(name: "Lowerer.lower_defer", linkageName: "Lowerer.lower_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254}
!252 = !DILocalVariable(name: "expr", scope: !250, file: !1, line: 548, type: !15)
!253 = !DILocalVariable(name: "stmts", scope: !250, file: !1, line: 549, type: !15)
!254 = !DILocalVariable(name: "body", scope: !250, file: !1, line: 551, type: !15)
!255 = !DILocation(line: 548, column: 9, scope: !250)
!256 = !DILocation(line: 548, scope: !250)
!257 = !DILocation(line: 549, column: 9, scope: !250)
!258 = !DILocation(line: 549, scope: !250)
!259 = !DILocation(line: 551, column: 9, scope: !250)
!260 = !DILocation(line: 551, scope: !250)
!261 = !DILocation(line: 555, column: 9, scope: !250)
!262 = distinct !DISubprogram(name: "Lowerer.lower_errdefer", linkageName: "Lowerer.lower_errdefer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !263)
!263 = !{!264, !265, !266}
!264 = !DILocalVariable(name: "expr", scope: !262, file: !1, line: 559, type: !15)
!265 = !DILocalVariable(name: "stmts", scope: !262, file: !1, line: 560, type: !15)
!266 = !DILocalVariable(name: "body", scope: !262, file: !1, line: 562, type: !15)
!267 = !DILocation(line: 559, column: 9, scope: !262)
!268 = !DILocation(line: 559, scope: !262)
!269 = !DILocation(line: 560, column: 9, scope: !262)
!270 = !DILocation(line: 560, scope: !262)
!271 = !DILocation(line: 562, column: 9, scope: !262)
!272 = !DILocation(line: 562, scope: !262)
!273 = !DILocation(line: 566, column: 9, scope: !262)
!274 = distinct !DISubprogram(name: "compound_to_binary_op", linkageName: "compound_to_binary_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 575, column: 33, scope: !274)
!276 = !DILocation(line: 576, column: 34, scope: !274)
!277 = !DILocation(line: 577, column: 33, scope: !274)
!278 = !DILocation(line: 578, column: 34, scope: !274)
!279 = !DILocation(line: 579, column: 36, scope: !274)
!280 = !DILocation(line: 580, column: 32, scope: !274)
!281 = !DILocation(line: 581, column: 33, scope: !274)
!282 = !DILocation(line: 582, column: 34, scope: !274)
!283 = !DILocation(line: 583, column: 32, scope: !274)
!284 = !DILocation(line: 584, column: 32, scope: !274)
!285 = !DILocation(line: 585, column: 5, scope: !274)
!286 = distinct !DISubprogram(name: "Lowerer.lower_for_range", linkageName: "Lowerer.lower_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303}
!288 = !DILocalVariable(name: "scope_depth", scope: !286, file: !1, line: 408, type: !15)
!289 = !DILocalVariable(name: "iter_id", scope: !286, file: !1, line: 409, type: !15)
!290 = !DILocalVariable(name: "start_expr", scope: !286, file: !1, line: 411, type: !15)
!291 = !DILocalVariable(name: "end_expr", scope: !286, file: !1, line: 412, type: !15)
!292 = !DILocalVariable(name: "iter_ref", scope: !286, file: !1, line: 416, type: !15)
!293 = !DILocalVariable(name: "cmp_op", scope: !286, file: !1, line: 417, type: !15)
!294 = !DILocalVariable(name: "cond", scope: !286, file: !1, line: 421, type: !15)
!295 = !DILocalVariable(name: "loop_stmts", scope: !286, file: !1, line: 426, type: !15)
!296 = !DILocalVariable(name: "iter_read", scope: !286, file: !1, line: 431, type: !15)
!297 = !DILocalVariable(name: "one", scope: !286, file: !1, line: 432, type: !15)
!298 = !DILocalVariable(name: "inc", scope: !286, file: !1, line: 433, type: !15)
!299 = !DILocalVariable(name: "iter_target", scope: !286, file: !1, line: 436, type: !15)
!300 = !DILocalVariable(name: "loop_body", scope: !286, file: !1, line: 439, type: !15)
!301 = !DILocalVariable(name: "loop_stmt", scope: !286, file: !1, line: 443, type: !15)
!302 = !DILocalVariable(name: "outer_stmts", scope: !286, file: !1, line: 448, type: !15)
!303 = !DILocalVariable(name: "outer", scope: !286, file: !1, line: 454, type: !15)
!304 = !DILocation(line: 408, column: 9, scope: !286)
!305 = !DILocation(line: 408, scope: !286)
!306 = !DILocation(line: 409, column: 9, scope: !286)
!307 = !DILocation(line: 409, scope: !286)
!308 = !DILocation(line: 411, column: 9, scope: !286)
!309 = !DILocation(line: 411, scope: !286)
!310 = !DILocation(line: 412, column: 9, scope: !286)
!311 = !DILocation(line: 412, scope: !286)
!312 = !DILocation(line: 416, column: 9, scope: !286)
!313 = !DILocation(line: 416, scope: !286)
!314 = !DILocation(line: 417, column: 9, scope: !286)
!315 = !DILocation(line: 417, scope: !286)
!316 = !DILocation(line: 419, column: 20, scope: !286)
!317 = !DILocation(line: 421, column: 9, scope: !286)
!318 = !DILocation(line: 421, scope: !286)
!319 = !DILocation(line: 426, column: 9, scope: !286)
!320 = !DILocation(line: 426, scope: !286)
!321 = !DILocation(line: 427, column: 9, scope: !286)
!322 = !DILocation(line: 431, column: 9, scope: !286)
!323 = !DILocation(line: 431, scope: !286)
!324 = !DILocation(line: 432, column: 9, scope: !286)
!325 = !DILocation(line: 432, scope: !286)
!326 = !DILocation(line: 433, column: 9, scope: !286)
!327 = !DILocation(line: 433, scope: !286)
!328 = !DILocation(line: 436, column: 9, scope: !286)
!329 = !DILocation(line: 436, scope: !286)
!330 = !DILocation(line: 439, column: 9, scope: !286)
!331 = !DILocation(line: 439, scope: !286)
!332 = !DILocation(line: 443, column: 9, scope: !286)
!333 = !DILocation(line: 443, scope: !286)
!334 = !DILocation(line: 448, column: 9, scope: !286)
!335 = !DILocation(line: 448, scope: !286)
!336 = !DILocation(line: 454, column: 9, scope: !286)
!337 = !DILocation(line: 454, scope: !286)
!338 = !DILocation(line: 459, column: 9, scope: !286)
!339 = !DILocation(line: 465, column: 9, scope: !223)
!340 = !DILocation(line: 465, scope: !223)
!341 = !DILocation(line: 466, column: 9, scope: !223)
!342 = !DILocation(line: 466, scope: !223)
!343 = !DILocation(line: 467, column: 9, scope: !223)
!344 = !DILocation(line: 467, scope: !223)
!345 = !DILocation(line: 468, column: 9, scope: !223)
!346 = !DILocation(line: 468, scope: !223)
!347 = !DILocation(line: 470, column: 9, scope: !223)
!348 = !DILocation(line: 470, scope: !223)
!349 = !DILocation(line: 476, column: 9, scope: !223)
!350 = !DILocation(line: 476, scope: !223)
!351 = !DILocation(line: 477, column: 9, scope: !223)
!352 = !DILocation(line: 477, scope: !223)
!353 = !DILocation(line: 478, column: 9, scope: !223)
!354 = !DILocation(line: 478, scope: !223)
!355 = !DILocation(line: 485, column: 9, scope: !223)
!356 = !DILocation(line: 485, scope: !223)
!357 = !DILocation(line: 490, column: 9, scope: !223)
!358 = !DILocation(line: 490, scope: !223)
!359 = !DILocation(line: 491, column: 9, scope: !223)
!360 = !DILocation(line: 491, scope: !223)
!361 = !DILocation(line: 492, column: 9, scope: !223)
!362 = !DILocation(line: 492, scope: !223)
!363 = !DILocation(line: 493, column: 9, scope: !223)
!364 = !DILocation(line: 493, scope: !223)
!365 = !DILocation(line: 499, column: 9, scope: !223)
!366 = !DILocation(line: 503, column: 9, scope: !223)
!367 = !DILocation(line: 503, scope: !223)
!368 = !DILocation(line: 504, column: 9, scope: !223)
!369 = !DILocation(line: 504, scope: !223)
!370 = !DILocation(line: 505, column: 9, scope: !223)
!371 = !DILocation(line: 505, scope: !223)
!372 = !DILocation(line: 508, column: 9, scope: !223)
!373 = !DILocation(line: 508, scope: !223)
!374 = !DILocation(line: 511, column: 9, scope: !223)
!375 = !DILocation(line: 511, scope: !223)
!376 = !DILocation(line: 515, column: 9, scope: !223)
!377 = !DILocation(line: 515, scope: !223)
!378 = !DILocation(line: 519, column: 9, scope: !223)
!379 = !DILocation(line: 519, scope: !223)
!380 = !DILocation(line: 525, column: 9, scope: !223)
!381 = !DILocation(line: 525, scope: !223)
!382 = !DILocation(line: 531, column: 9, scope: !223)
!383 = !DILocation(line: 531, scope: !223)
!384 = distinct !DISubprogram(name: "parse_int_literal", linkageName: "parse_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !385)
!385 = !{!386, !387, !388, !389, !390, !391, !392, !393, !394}
!386 = !DILocalVariable(name: "len", scope: !384, file: !1, line: 593, type: !15)
!387 = !DILocalVariable(name: "start", scope: !384, file: !1, line: 598, type: !15)
!388 = !DILocalVariable(name: "negative", scope: !384, file: !1, line: 599, type: !15)
!389 = !DILocalVariable(name: "second", scope: !384, file: !1, line: 608, type: !15)
!390 = !DILocalVariable(name: "val", scope: !384, file: !1, line: 610, type: !15)
!391 = !DILocalVariable(name: "val", scope: !384, file: !1, line: 615, type: !15)
!392 = !DILocalVariable(name: "result", scope: !384, file: !1, line: 622, type: !15)
!393 = !DILocalVariable(name: "i", scope: !384, file: !1, line: 623, type: !15)
!394 = !DILocalVariable(name: "ch", scope: !384, file: !1, line: 625, type: !15)
!395 = !DILocation(line: 593, column: 5, scope: !384)
!396 = !DILocation(line: 593, scope: !384)
!397 = !DILocation(line: 595, column: 9, scope: !384)
!398 = !DILocation(line: 598, column: 5, scope: !384)
!399 = !DILocation(line: 598, scope: !384)
!400 = !DILocation(line: 599, column: 5, scope: !384)
!401 = !DILocation(line: 599, scope: !384)
!402 = !DILocation(line: 601, column: 18, scope: !384)
!403 = !DILocation(line: 602, column: 15, scope: !384)
!404 = !DILocation(line: 617, column: 17, scope: !384)
!405 = !DILocation(line: 622, column: 5, scope: !384)
!406 = !DILocation(line: 622, scope: !384)
!407 = !DILocation(line: 623, column: 5, scope: !384)
!408 = !DILocation(line: 623, scope: !384)
!409 = !DILocation(line: 624, column: 5, scope: !384)
!410 = !DILocation(line: 608, column: 13, scope: !384)
!411 = !DILocation(line: 608, scope: !384)
!412 = !DILocation(line: 610, column: 17, scope: !384)
!413 = !DILocation(line: 610, scope: !384)
!414 = !DILocation(line: 612, column: 17, scope: !384)
!415 = !DILocation(line: 611, column: 31, scope: !384)
!416 = !DILocation(line: 615, column: 17, scope: !384)
!417 = !DILocation(line: 615, scope: !384)
!418 = !DILocation(line: 616, column: 31, scope: !384)
!419 = !DILocation(line: 625, column: 9, scope: !384)
!420 = !DILocation(line: 625, scope: !384)
!421 = !DILocation(line: 633, column: 11, scope: !384)
!422 = !DILocation(line: 630, column: 24, scope: !384)
!423 = !DILocation(line: 635, column: 19, scope: !384)
!424 = !DILocation(line: 636, column: 5, scope: !384)
!425 = distinct !DISubprogram(name: "parse_hex", linkageName: "parse_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !426)
!426 = !{!427, !428, !429}
!427 = !DILocalVariable(name: "result", scope: !425, file: !1, line: 640, type: !15)
!428 = !DILocalVariable(name: "i", scope: !425, file: !1, line: 641, type: !15)
!429 = !DILocalVariable(name: "c", scope: !425, file: !1, line: 643, type: !15)
!430 = !DILocation(line: 640, column: 5, scope: !425)
!431 = !DILocation(line: 640, scope: !425)
!432 = !DILocation(line: 641, column: 5, scope: !425)
!433 = !DILocation(line: 641, scope: !425)
!434 = !DILocation(line: 642, column: 5, scope: !425)
!435 = !DILocation(line: 643, column: 9, scope: !425)
!436 = !DILocation(line: 643, scope: !425)
!437 = !DILocation(line: 659, column: 5, scope: !425)
!438 = !DILocation(line: 654, column: 24, scope: !425)
!439 = !DILocation(line: 657, column: 11, scope: !425)
!440 = !DILocation(line: 648, column: 24, scope: !425)
!441 = !DILocation(line: 651, column: 24, scope: !425)
!442 = distinct !DISubprogram(name: "parse_bin", linkageName: "parse_bin", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !443)
!443 = !{!444, !445, !446}
!444 = !DILocalVariable(name: "result", scope: !442, file: !1, line: 663, type: !15)
!445 = !DILocalVariable(name: "i", scope: !442, file: !1, line: 664, type: !15)
!446 = !DILocalVariable(name: "c", scope: !442, file: !1, line: 666, type: !15)
!447 = !DILocation(line: 663, column: 5, scope: !442)
!448 = !DILocation(line: 663, scope: !442)
!449 = !DILocation(line: 664, column: 5, scope: !442)
!450 = !DILocation(line: 664, scope: !442)
!451 = !DILocation(line: 665, column: 5, scope: !442)
!452 = !DILocation(line: 666, column: 9, scope: !442)
!453 = !DILocation(line: 666, scope: !442)
!454 = !DILocation(line: 675, column: 5, scope: !442)
!455 = !DILocation(line: 671, column: 33, scope: !442)
!456 = !DILocation(line: 673, column: 11, scope: !442)
!457 = !DILocation(line: 670, column: 33, scope: !442)
!458 = distinct !DISubprogram(name: "parse_float_literal", linkageName: "parse_float_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !459)
!459 = !{!460, !461, !462, !463, !464, !465, !466, !467, !468, !469}
!460 = !DILocalVariable(name: "len", scope: !458, file: !1, line: 680, type: !15)
!461 = !DILocalVariable(name: "start", scope: !458, file: !1, line: 684, type: !15)
!462 = !DILocalVariable(name: "negative", scope: !458, file: !1, line: 685, type: !15)
!463 = !DILocalVariable(name: "int_part", scope: !458, file: !1, line: 691, type: !15)
!464 = !DILocalVariable(name: "i", scope: !458, file: !1, line: 692, type: !15)
!465 = !DILocalVariable(name: "ch", scope: !458, file: !1, line: 694, type: !15)
!466 = !DILocalVariable(name: "frac_part", scope: !458, file: !1, line: 709, type: !15)
!467 = !DILocalVariable(name: "frac_div", scope: !458, file: !1, line: 710, type: !15)
!468 = !DILocalVariable(name: "ch", scope: !458, file: !1, line: 712, type: !15)
!469 = !DILocalVariable(name: "result", scope: !458, file: !1, line: 724, type: !15)
!470 = !DILocation(line: 680, column: 5, scope: !458)
!471 = !DILocation(line: 680, scope: !458)
!472 = !DILocation(line: 682, column: 9, scope: !458)
!473 = !DILocation(line: 684, column: 5, scope: !458)
!474 = !DILocation(line: 684, scope: !458)
!475 = !DILocation(line: 685, column: 5, scope: !458)
!476 = !DILocation(line: 685, scope: !458)
!477 = !DILocation(line: 687, column: 18, scope: !458)
!478 = !DILocation(line: 688, column: 15, scope: !458)
!479 = !DILocation(line: 691, column: 5, scope: !458)
!480 = !DILocation(line: 691, scope: !458)
!481 = !DILocation(line: 692, column: 5, scope: !458)
!482 = !DILocation(line: 692, scope: !458)
!483 = !DILocation(line: 693, column: 5, scope: !458)
!484 = !DILocation(line: 694, column: 9, scope: !458)
!485 = !DILocation(line: 694, scope: !458)
!486 = !DILocation(line: 709, column: 5, scope: !458)
!487 = !DILocation(line: 709, scope: !458)
!488 = !DILocation(line: 710, column: 5, scope: !458)
!489 = !DILocation(line: 710, scope: !458)
!490 = !DILocation(line: 711, column: 5, scope: !458)
!491 = !DILocation(line: 696, column: 15, scope: !458)
!492 = !DILocation(line: 697, column: 13, scope: !458)
!493 = !DILocation(line: 703, column: 26, scope: !458)
!494 = !DILocation(line: 706, column: 11, scope: !458)
!495 = !DILocation(line: 712, column: 9, scope: !458)
!496 = !DILocation(line: 712, scope: !458)
!497 = !DILocation(line: 724, column: 5, scope: !458)
!498 = !DILocation(line: 724, scope: !458)
!499 = !DILocation(line: 718, column: 26, scope: !458)
!500 = !DILocation(line: 721, column: 11, scope: !458)
!501 = !DILocation(line: 717, column: 27, scope: !458)
!502 = !DILocation(line: 725, column: 26, scope: !458)
!503 = !DILocation(line: 726, column: 5, scope: !458)

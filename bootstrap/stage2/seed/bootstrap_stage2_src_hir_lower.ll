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
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>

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
  %decls = alloca i64, align 8, !dbg !38
  %call = call i64 @List.new(), !dbg !38
  store i64 %call, ptr %decls, align 8, !dbg !38
    #dbg_declare(ptr %decls, !37, !DIExpression(), !39)
  %file1 = load i64, ptr %file, align 8, !dbg !40
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !40
  %fget = call i64 @File.__field_get_decls(ptr %xm.ptr), !dbg !40
  %len = call i64 @List.len(i64 %fget), !dbg !40
  %__iter_i = alloca i64, align 8, !dbg !40
  %d = alloca i64, align 8, !dbg !40
  store i64 0, ptr %__iter_i, align 8, !dbg !40
  br label %iter.cond, !dbg !40

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !40
  %cmp = icmp slt i64 %i, %len, !dbg !40
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !40

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !40
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !40
  store i64 %elem, ptr %d, align 8, !dbg !40
  %d2 = load i64, ptr %d, align 8, !dbg !40
  %match.res = alloca i64, align 8, !dbg !40
  store i64 0, ptr %match.res, align 8, !dbg !40
  %is.null = icmp eq i64 %d2, 0, !dbg !40
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !40

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !40
  %i.next = add i64 %i.inc, 1, !dbg !40
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !40
  br label %iter.cond, !dbg !40

iter.end:                                         ; preds = %iter.cond
  %decls183 = load i64, ptr %decls, align 8, !dbg !41
  %self184 = load ptr, ptr %self, align 8, !dbg !41
  %v.i64185 = ptrtoint ptr %self184 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64185 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !41
  store i64 %decls183, ptr %field, align 8, !dbg !41
  %decls186 = load i64, ptr %decls, align 8, !dbg !42
  %call187 = call i64 @List.len(i64 %decls186), !dbg !42
  %self188 = load ptr, ptr %self, align 8, !dbg !42
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !42
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !42
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 3, !dbg !42
  store i64 %call187, ptr %field191, align 8, !dbg !42
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %file192 = load i64, ptr %file, align 8, !dbg !43
  %xm.ptr193 = inttoptr i64 %file192 to ptr, !dbg !43
  %fget194 = call i64 @File.__field_get_filename(ptr %xm.ptr193), !dbg !43
  %field195 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %fget194, ptr %field195, align 8, !dbg !43
  %decls196 = load i64, ptr %decls, align 8, !dbg !43
  %field197 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %decls196, ptr %field197, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43

tag.gep:                                          ; preds = %iter.body
  %subj.ptr = inttoptr i64 %d2 to ptr, !dbg !40
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !40
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !40
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !40
  br label %tag.done, !dbg !40

tag.null:                                         ; preds = %iter.body
  %tag.mask = and i64 %d2, 255, !dbg !40
  br label %tag.done, !dbg !40

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !40
  %ctor.ptr = call ptr @Decl.Fn(), !dbg !40
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !40
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !40
  %ctag = zext i8 %ctag.i8 to i64, !dbg !40
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !40
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !40

match.end:                                        ; preds = %match.arm174, %match.next170, %match.arm164, %match.arm154, %match.arm144, %match.arm134, %match.arm124, %match.arm114, %match.arm104, %match.arm94, %match.arm84, %match.arm65, %match.arm46, %match.arm27, %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  br label %iter.inc, !dbg !40

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !40
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !40
  %decls3 = load i64, ptr %decls, align 8, !dbg !40
  %self4 = load ptr, ptr %self, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %self4 to i64, !dbg !40
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %a.ptr5 = inttoptr i64 %payload to ptr, !dbg !40
  %call6 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !40
  %enum.ptr = call ptr @HirDecl.Fn(i64 %call6), !dbg !40
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !40
  %call7 = call i64 @List.push(i64 %decls3, i64 %enum.i64), !dbg !40
  store i64 %call7, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @Decl.Struct(), !dbg !40
  %ctag.ptr10 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr9, i32 0, i32 0, !dbg !40
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !40
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !40
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !40
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !40

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr16 = getelementptr inbounds nuw %Decl, ptr %subj.ptr215, i32 0, i32 1, !dbg !40
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !40
  %decls18 = load i64, ptr %decls, align 8, !dbg !40
  %self19 = load ptr, ptr %self, align 8, !dbg !40
  %v.i6420 = ptrtoint ptr %self19 to i64, !dbg !40
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !40
  %a.ptr22 = inttoptr i64 %payload17 to ptr, !dbg !40
  %call23 = call i64 @Lowerer.lower_struct_decl(ptr %a.ptr21, ptr %a.ptr22), !dbg !40
  %enum.ptr24 = call ptr @HirDecl.Struct(i64 %call23), !dbg !40
  %enum.i6425 = ptrtoint ptr %enum.ptr24 to i64, !dbg !40
  %call26 = call i64 @List.push(i64 %decls18, i64 %enum.i6425), !dbg !40
  store i64 %call26, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next14:                                     ; preds = %match.next
  %ctor.ptr28 = call ptr @Decl.Enum(), !dbg !40
  %ctag.ptr29 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr28, i32 0, i32 0, !dbg !40
  %ctag.i830 = load i8, ptr %ctag.ptr29, align 1, !dbg !40
  %ctag31 = zext i8 %ctag.i830 to i64, !dbg !40
  %match.cmp32 = icmp eq i64 %tag, %ctag31, !dbg !40
  br i1 %match.cmp32, label %match.arm27, label %match.next33, !dbg !40

match.arm27:                                      ; preds = %match.next14
  %subj.ptr234 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr35 = getelementptr inbounds nuw %Decl, ptr %subj.ptr234, i32 0, i32 1, !dbg !40
  %payload36 = load i64, ptr %pay.ptr35, align 8, !dbg !40
  %decls37 = load i64, ptr %decls, align 8, !dbg !40
  %self38 = load ptr, ptr %self, align 8, !dbg !40
  %v.i6439 = ptrtoint ptr %self38 to i64, !dbg !40
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !40
  %a.ptr41 = inttoptr i64 %payload36 to ptr, !dbg !40
  %call42 = call i64 @Lowerer.lower_enum_decl(ptr %a.ptr40, ptr %a.ptr41), !dbg !40
  %enum.ptr43 = call ptr @HirDecl.Enum(i64 %call42), !dbg !40
  %enum.i6444 = ptrtoint ptr %enum.ptr43 to i64, !dbg !40
  %call45 = call i64 @List.push(i64 %decls37, i64 %enum.i6444), !dbg !40
  store i64 %call45, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next33:                                     ; preds = %match.next14
  %ctor.ptr47 = call ptr @Decl.Impl(), !dbg !40
  %ctag.ptr48 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr47, i32 0, i32 0, !dbg !40
  %ctag.i849 = load i8, ptr %ctag.ptr48, align 1, !dbg !40
  %ctag50 = zext i8 %ctag.i849 to i64, !dbg !40
  %match.cmp51 = icmp eq i64 %tag, %ctag50, !dbg !40
  br i1 %match.cmp51, label %match.arm46, label %match.next52, !dbg !40

match.arm46:                                      ; preds = %match.next33
  %subj.ptr253 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr54 = getelementptr inbounds nuw %Decl, ptr %subj.ptr253, i32 0, i32 1, !dbg !40
  %payload55 = load i64, ptr %pay.ptr54, align 8, !dbg !40
  %decls56 = load i64, ptr %decls, align 8, !dbg !40
  %self57 = load ptr, ptr %self, align 8, !dbg !40
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !40
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !40
  %a.ptr60 = inttoptr i64 %payload55 to ptr, !dbg !40
  %call61 = call i64 @Lowerer.lower_impl_decl(ptr %a.ptr59, ptr %a.ptr60), !dbg !40
  %enum.ptr62 = call ptr @HirDecl.Impl(i64 %call61), !dbg !40
  %enum.i6463 = ptrtoint ptr %enum.ptr62 to i64, !dbg !40
  %call64 = call i64 @List.push(i64 %decls56, i64 %enum.i6463), !dbg !40
  store i64 %call64, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next52:                                     ; preds = %match.next33
  %ctor.ptr66 = call ptr @Decl.Trait(), !dbg !40
  %ctag.ptr67 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr66, i32 0, i32 0, !dbg !40
  %ctag.i868 = load i8, ptr %ctag.ptr67, align 1, !dbg !40
  %ctag69 = zext i8 %ctag.i868 to i64, !dbg !40
  %match.cmp70 = icmp eq i64 %tag, %ctag69, !dbg !40
  br i1 %match.cmp70, label %match.arm65, label %match.next71, !dbg !40

match.arm65:                                      ; preds = %match.next52
  %subj.ptr272 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr73 = getelementptr inbounds nuw %Decl, ptr %subj.ptr272, i32 0, i32 1, !dbg !40
  %payload74 = load i64, ptr %pay.ptr73, align 8, !dbg !40
  %decls75 = load i64, ptr %decls, align 8, !dbg !40
  %self76 = load ptr, ptr %self, align 8, !dbg !40
  %v.i6477 = ptrtoint ptr %self76 to i64, !dbg !40
  %a.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !40
  %a.ptr79 = inttoptr i64 %payload74 to ptr, !dbg !40
  %call80 = call i64 @Lowerer.lower_trait_decl(ptr %a.ptr78, ptr %a.ptr79), !dbg !40
  %enum.ptr81 = call ptr @HirDecl.Trait(i64 %call80), !dbg !40
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !40
  %call83 = call i64 @List.push(i64 %decls75, i64 %enum.i6482), !dbg !40
  store i64 %call83, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next71:                                     ; preds = %match.next52
  %ctor.ptr85 = call ptr @Decl.Use(), !dbg !40
  %ctag.ptr86 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr85, i32 0, i32 0, !dbg !40
  %ctag.i887 = load i8, ptr %ctag.ptr86, align 1, !dbg !40
  %ctag88 = zext i8 %ctag.i887 to i64, !dbg !40
  %match.cmp89 = icmp eq i64 %tag, %ctag88, !dbg !40
  br i1 %match.cmp89, label %match.arm84, label %match.next90, !dbg !40

match.arm84:                                      ; preds = %match.next71
  %subj.ptr291 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr92 = getelementptr inbounds nuw %Decl, ptr %subj.ptr291, i32 0, i32 1, !dbg !40
  %payload93 = load i64, ptr %pay.ptr92, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next90:                                     ; preds = %match.next71
  %ctor.ptr95 = call ptr @Decl.Test(), !dbg !40
  %ctag.ptr96 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr95, i32 0, i32 0, !dbg !40
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !40
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !40
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !40
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !40

match.arm94:                                      ; preds = %match.next90
  %subj.ptr2101 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr102 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2101, i32 0, i32 1, !dbg !40
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next100:                                    ; preds = %match.next90
  %ctor.ptr105 = call ptr @Decl.TypeAlias(), !dbg !40
  %ctag.ptr106 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr105, i32 0, i32 0, !dbg !40
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !40
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !40
  %match.cmp109 = icmp eq i64 %tag, %ctag108, !dbg !40
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !40

match.arm104:                                     ; preds = %match.next100
  %subj.ptr2111 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr112 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2111, i32 0, i32 1, !dbg !40
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next110:                                    ; preds = %match.next100
  %ctor.ptr115 = call ptr @Decl.Bitfield(), !dbg !40
  %ctag.ptr116 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr115, i32 0, i32 0, !dbg !40
  %ctag.i8117 = load i8, ptr %ctag.ptr116, align 1, !dbg !40
  %ctag118 = zext i8 %ctag.i8117 to i64, !dbg !40
  %match.cmp119 = icmp eq i64 %tag, %ctag118, !dbg !40
  br i1 %match.cmp119, label %match.arm114, label %match.next120, !dbg !40

match.arm114:                                     ; preds = %match.next110
  %subj.ptr2121 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr122 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2121, i32 0, i32 1, !dbg !40
  %payload123 = load i64, ptr %pay.ptr122, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next120:                                    ; preds = %match.next110
  %ctor.ptr125 = call ptr @Decl.Register(), !dbg !40
  %ctag.ptr126 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr125, i32 0, i32 0, !dbg !40
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !40
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !40
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !40
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !40

match.arm124:                                     ; preds = %match.next120
  %subj.ptr2131 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr132 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2131, i32 0, i32 1, !dbg !40
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next130:                                    ; preds = %match.next120
  %ctor.ptr135 = call ptr @Decl.Periph(), !dbg !40
  %ctag.ptr136 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr135, i32 0, i32 0, !dbg !40
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !40
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !40
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !40
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !40

match.arm134:                                     ; preds = %match.next130
  %subj.ptr2141 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr142 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2141, i32 0, i32 1, !dbg !40
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next140:                                    ; preds = %match.next130
  %ctor.ptr145 = call ptr @Decl.Const(), !dbg !40
  %ctag.ptr146 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr145, i32 0, i32 0, !dbg !40
  %ctag.i8147 = load i8, ptr %ctag.ptr146, align 1, !dbg !40
  %ctag148 = zext i8 %ctag.i8147 to i64, !dbg !40
  %match.cmp149 = icmp eq i64 %tag, %ctag148, !dbg !40
  br i1 %match.cmp149, label %match.arm144, label %match.next150, !dbg !40

match.arm144:                                     ; preds = %match.next140
  %subj.ptr2151 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr152 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2151, i32 0, i32 1, !dbg !40
  %payload153 = load i64, ptr %pay.ptr152, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next150:                                    ; preds = %match.next140
  %ctor.ptr155 = call ptr @Decl.Var(), !dbg !40
  %ctag.ptr156 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr155, i32 0, i32 0, !dbg !40
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !40
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !40
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !40
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !40

match.arm154:                                     ; preds = %match.next150
  %subj.ptr2161 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr162 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2161, i32 0, i32 1, !dbg !40
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next160:                                    ; preds = %match.next150
  %ctor.ptr165 = call ptr @Decl.Feature(), !dbg !40
  %ctag.ptr166 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr165, i32 0, i32 0, !dbg !40
  %ctag.i8167 = load i8, ptr %ctag.ptr166, align 1, !dbg !40
  %ctag168 = zext i8 %ctag.i8167 to i64, !dbg !40
  %match.cmp169 = icmp eq i64 %tag, %ctag168, !dbg !40
  br i1 %match.cmp169, label %match.arm164, label %match.next170, !dbg !40

match.arm164:                                     ; preds = %match.next160
  %subj.ptr2171 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr172 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2171, i32 0, i32 1, !dbg !40
  %payload173 = load i64, ptr %pay.ptr172, align 8, !dbg !40
  br label %match.end, !dbg !40

match.next170:                                    ; preds = %match.next160
  %ctor.ptr175 = call ptr @Decl.ForeignBlock(), !dbg !40
  %ctag.ptr176 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr175, i32 0, i32 0, !dbg !40
  %ctag.i8177 = load i8, ptr %ctag.ptr176, align 1, !dbg !40
  %ctag178 = zext i8 %ctag.i8177 to i64, !dbg !40
  %match.cmp179 = icmp eq i64 %tag, %ctag178, !dbg !40
  br i1 %match.cmp179, label %match.arm174, label %match.end, !dbg !40

match.arm174:                                     ; preds = %match.next170
  %subj.ptr2180 = inttoptr i64 %d2 to ptr, !dbg !40
  %pay.ptr181 = getelementptr inbounds nuw %Decl, ptr %subj.ptr2180, i32 0, i32 1, !dbg !40
  %payload182 = load i64, ptr %pay.ptr181, align 8, !dbg !40
  br label %match.end, !dbg !40
}

declare i64 @File.__field_get_decls(i64)

declare i64 @Decl.Fn()

declare i64 @HirDecl.Fn(i64)

define i64 @Lowerer.lower_fn_decl(ptr %0, ptr %1) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %d = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %d, align 8, !dbg !43
  %self1 = load ptr, ptr %self, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !53
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !53
  %scope_depth = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %scope_depth, align 8, !dbg !53
    #dbg_declare(ptr %scope_depth, !46, !DIExpression(), !54)
  %self2 = load ptr, ptr %self, align 8, !dbg !55
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !55
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !55
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !55
  %id = alloca i64, align 8, !dbg !55
  store i64 %call5, ptr %id, align 8, !dbg !55
    #dbg_declare(ptr %id, !47, !DIExpression(), !56)
  %params = alloca i64, align 8, !dbg !57
  %call6 = call i64 @List.new(), !dbg !57
  store i64 %call6, ptr %params, align 8, !dbg !57
    #dbg_declare(ptr %params, !48, !DIExpression(), !58)
  %d7 = load i64, ptr %d, align 8, !dbg !59
  %xm.ptr = inttoptr i64 %d7 to ptr, !dbg !59
  %fget = call i64 @FnDecl.__field_get_params(ptr %xm.ptr), !dbg !59
  %len = call i64 @List.len(i64 %fget), !dbg !59
  %__iter_i = alloca i64, align 8, !dbg !59
  %p = alloca i64, align 8, !dbg !59
  store i64 0, ptr %__iter_i, align 8, !dbg !59
  br label %iter.cond, !dbg !59

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !59
  %cmp = icmp slt i64 %i, %len, !dbg !59
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !59

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !59
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !59
  store i64 %elem, ptr %p, align 8, !dbg !59
  %self8 = load ptr, ptr %self, align 8, !dbg !60
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !60
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !60
  %call11 = call i64 @Lowerer.next_binding_id(ptr %a.ptr10), !dbg !60
  %pid = alloca i64, align 8, !dbg !60
  store i64 %call11, ptr %pid, align 8, !dbg !60
    #dbg_declare(ptr %pid, !49, !DIExpression(), !61)
  %p12 = load i64, ptr %p, align 8, !dbg !62
  %call13 = call i64 @Param.__field_get_name(i64 %p12), !dbg !62
  %pname = alloca i64, align 8, !dbg !62
  store i64 %call13, ptr %pname, align 8, !dbg !62
    #dbg_declare(ptr %pname, !50, !DIExpression(), !63)
  %p14 = load i64, ptr %p, align 8, !dbg !64
  %call15 = call i64 @Param.__field_get_pos(i64 %p14), !dbg !64
  %ppos = alloca i64, align 8, !dbg !64
  store i64 %call15, ptr %ppos, align 8, !dbg !64
    #dbg_declare(ptr %ppos, !51, !DIExpression(), !65)
  %self16 = load ptr, ptr %self, align 8, !dbg !64
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !64
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !64
  %a.ptr19 = inttoptr i64 %call13 to ptr, !dbg !64
  call void @Lowerer.register_binding(ptr %a.ptr18, ptr %a.ptr19, i64 %call11), !dbg !64
  %params20 = load i64, ptr %params, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %call13, ptr %field, align 8, !dbg !64
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %call11, ptr %field21, align 8, !dbg !64
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %call15, ptr %field22, align 8, !dbg !64
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !64
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %TYPE_VOID, ptr %field23, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  %call24 = call i64 @List.push(i64 %params20, i64 %struct.i64), !dbg !64
  br label %iter.inc, !dbg !64

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !64
  %i.next = add i64 %i.inc, 1, !dbg !64
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !64
  br label %iter.cond, !dbg !64

iter.end:                                         ; preds = %iter.cond
  %self25 = load ptr, ptr %self, align 8, !dbg !66
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !66
  %d27 = load i64, ptr %d, align 8, !dbg !66
  %xm.ptr28 = inttoptr i64 %d27 to ptr, !dbg !66
  %fget29 = call i64 @FnDecl.__field_get_body_block(ptr %xm.ptr28), !dbg !66
  %a.ptr30 = inttoptr i64 %v.i6426 to ptr, !dbg !66
  %a.ptr31 = inttoptr i64 %fget29 to ptr, !dbg !66
  %call32 = call i64 @Lowerer.lower_block(ptr %a.ptr30, ptr %a.ptr31), !dbg !66
  %body = alloca i64, align 8, !dbg !66
  store i64 %call32, ptr %body, align 8, !dbg !66
    #dbg_declare(ptr %body, !52, !DIExpression(), !67)
  %self33 = load ptr, ptr %self, align 8, !dbg !66
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !66
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !66
  call void @Lowerer.restore_scope(ptr %a.ptr35, i64 %call), !dbg !66
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %d37 = load i64, ptr %d, align 8, !dbg !68
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !68
  %fget39 = call i64 @FnDecl.__field_get_name(ptr %xm.ptr38), !dbg !68
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !68
  store i64 %fget39, ptr %field40, align 8, !dbg !68
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !68
  store i64 %call5, ptr %field41, align 8, !dbg !68
  %d42 = load i64, ptr %d, align 8, !dbg !68
  %xm.ptr43 = inttoptr i64 %d42 to ptr, !dbg !68
  %fget44 = call i64 @FnDecl.__field_get_pos(ptr %xm.ptr43), !dbg !68
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !68
  store i64 %fget44, ptr %field45, align 8, !dbg !68
  %params46 = load i64, ptr %params, align 8, !dbg !68
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !68
  store i64 %params46, ptr %field47, align 8, !dbg !68
  %TYPE_VOID48 = load i64, ptr @TYPE_VOID, align 8, !dbg !68
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !68
  store i64 %TYPE_VOID48, ptr %field49, align 8, !dbg !68
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 5, !dbg !68
  store i64 %call32, ptr %field50, align 8, !dbg !68
  %d51 = load i64, ptr %d, align 8, !dbg !68
  %xm.ptr52 = inttoptr i64 %d51 to ptr, !dbg !68
  %fget53 = call i64 @FnDecl.__field_get_is_pub(ptr %xm.ptr52), !dbg !68
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 6, !dbg !68
  store i64 %fget53, ptr %field54, align 8, !dbg !68
  %struct.i6455 = ptrtoint ptr %struct36 to i64, !dbg !68
  ret i64 %struct.i6455, !dbg !68
}

declare i64 @Decl.Struct()

declare i64 @HirDecl.Struct(i64)

define i64 @Lowerer.lower_struct_decl(ptr %0, ptr %1) !dbg !69 {
entry:
  %self = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %self, align 8, !dbg !68
  %d = alloca ptr, align 8, !dbg !68
  store ptr %1, ptr %d, align 8, !dbg !68
  %fields = alloca i64, align 8, !dbg !75
  %call = call i64 @List.new(), !dbg !75
  store i64 %call, ptr %fields, align 8, !dbg !75
    #dbg_declare(ptr %fields, !71, !DIExpression(), !76)
  %d1 = load i64, ptr %d, align 8, !dbg !77
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !77
  %fget = call i64 @StructDecl.__field_get_fields(ptr %xm.ptr), !dbg !77
  %len = call i64 @List.len(i64 %fget), !dbg !77
  %__iter_i = alloca i64, align 8, !dbg !77
  %f = alloca i64, align 8, !dbg !77
  store i64 0, ptr %__iter_i, align 8, !dbg !77
  br label %iter.cond, !dbg !77

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !77
  %cmp = icmp slt i64 %i, %len, !dbg !77
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !77

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !77
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !77
  store i64 %elem, ptr %f, align 8, !dbg !77
  %f2 = load i64, ptr %f, align 8, !dbg !78
  %call3 = call i64 @FieldDecl.__field_get_name(i64 %f2), !dbg !78
  %fname = alloca i64, align 8, !dbg !78
  store i64 %call3, ptr %fname, align 8, !dbg !78
    #dbg_declare(ptr %fname, !72, !DIExpression(), !79)
  %f4 = load i64, ptr %f, align 8, !dbg !80
  %call5 = call i64 @FieldDecl.__field_get_pos(i64 %f4), !dbg !80
  %fpos = alloca i64, align 8, !dbg !80
  store i64 %call5, ptr %fpos, align 8, !dbg !80
    #dbg_declare(ptr %fpos, !73, !DIExpression(), !81)
  %fields6 = load i64, ptr %fields, align 8, !dbg !80
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 %call3, ptr %field, align 8, !dbg !80
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 %call5, ptr %field7, align 8, !dbg !80
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !80
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 %TYPE_VOID, ptr %field8, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %call9 = call i64 @List.push(i64 %fields6, i64 %struct.i64), !dbg !80
  br label %iter.inc, !dbg !80

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !80
  %i.next = add i64 %i.inc, 1, !dbg !80
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !80
  br label %iter.cond, !dbg !80

iter.end:                                         ; preds = %iter.cond
  %methods = alloca i64, align 8, !dbg !82
  %call10 = call i64 @List.new(), !dbg !82
  store i64 %call10, ptr %methods, align 8, !dbg !82
    #dbg_declare(ptr %methods, !74, !DIExpression(), !83)
  %d11 = load i64, ptr %d, align 8, !dbg !84
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !84
  %fget13 = call i64 @StructDecl.__field_get_methods(ptr %xm.ptr12), !dbg !84
  %len14 = call i64 @List.len(i64 %fget13), !dbg !84
  %__iter_i15 = alloca i64, align 8, !dbg !84
  %m = alloca i64, align 8, !dbg !84
  store i64 0, ptr %__iter_i15, align 8, !dbg !84
  br label %iter.cond16, !dbg !84

iter.cond16:                                      ; preds = %iter.inc18, %iter.end
  %i20 = load i64, ptr %__iter_i15, align 8, !dbg !84
  %cmp21 = icmp slt i64 %i20, %len14, !dbg !84
  br i1 %cmp21, label %iter.body17, label %iter.end19, !dbg !84

iter.body17:                                      ; preds = %iter.cond16
  %i.cur22 = load i64, ptr %__iter_i15, align 8, !dbg !84
  %elem23 = call i64 @List.__index(i64 %fget13, i64 %i.cur22), !dbg !84
  store i64 %elem23, ptr %m, align 8, !dbg !84
  %methods24 = load i64, ptr %methods, align 8, !dbg !84
  %self25 = load ptr, ptr %self, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %self25 to i64, !dbg !84
  %m26 = load i64, ptr %m, align 8, !dbg !84
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %a.ptr27 = inttoptr i64 %m26 to ptr, !dbg !84
  %call28 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr27), !dbg !84
  %call29 = call i64 @List.push(i64 %methods24, i64 %call28), !dbg !84
  br label %iter.inc18, !dbg !84

iter.inc18:                                       ; preds = %iter.body17
  %i.inc30 = load i64, ptr %__iter_i15, align 8, !dbg !84
  %i.next31 = add i64 %i.inc30, 1, !dbg !84
  store i64 %i.next31, ptr %__iter_i15, align 8, !dbg !84
  br label %iter.cond16, !dbg !84

iter.end19:                                       ; preds = %iter.cond16
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %d33 = load i64, ptr %d, align 8, !dbg !85
  %xm.ptr34 = inttoptr i64 %d33 to ptr, !dbg !85
  %fget35 = call i64 @StructDecl.__field_get_name(ptr %xm.ptr34), !dbg !85
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !85
  store i64 %fget35, ptr %field36, align 8, !dbg !85
  %d37 = load i64, ptr %d, align 8, !dbg !85
  %xm.ptr38 = inttoptr i64 %d37 to ptr, !dbg !85
  %fget39 = call i64 @StructDecl.__field_get_pos(ptr %xm.ptr38), !dbg !85
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !85
  store i64 %fget39, ptr %field40, align 8, !dbg !85
  %fields41 = load i64, ptr %fields, align 8, !dbg !85
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !85
  store i64 %fields41, ptr %field42, align 8, !dbg !85
  %methods43 = load i64, ptr %methods, align 8, !dbg !85
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !85
  store i64 %methods43, ptr %field44, align 8, !dbg !85
  %d45 = load i64, ptr %d, align 8, !dbg !85
  %xm.ptr46 = inttoptr i64 %d45 to ptr, !dbg !85
  %fget47 = call i64 @StructDecl.__field_get_is_pub(ptr %xm.ptr46), !dbg !85
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !85
  store i64 %fget47, ptr %field48, align 8, !dbg !85
  %struct.i6449 = ptrtoint ptr %struct32 to i64, !dbg !85
  ret i64 %struct.i6449, !dbg !85
}

declare i64 @Decl.Enum()

declare i64 @HirDecl.Enum(i64)

define i64 @Lowerer.lower_enum_decl(ptr %0, ptr %1) !dbg !86 {
entry:
  %self = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %self, align 8, !dbg !85
  %d = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %d, align 8, !dbg !85
  %variants = alloca i64, align 8, !dbg !91
  %call = call i64 @List.new(), !dbg !91
  store i64 %call, ptr %variants, align 8, !dbg !91
    #dbg_declare(ptr %variants, !88, !DIExpression(), !92)
  %d1 = load i64, ptr %d, align 8, !dbg !93
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !93
  %fget = call i64 @EnumDecl.__field_get_variants(ptr %xm.ptr), !dbg !93
  %len = call i64 @List.len(i64 %fget), !dbg !93
  %__iter_i = alloca i64, align 8, !dbg !93
  %v = alloca i64, align 8, !dbg !93
  store i64 0, ptr %__iter_i, align 8, !dbg !93
  br label %iter.cond, !dbg !93

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !93
  %cmp = icmp slt i64 %i, %len, !dbg !93
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !93

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !93
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !93
  store i64 %elem, ptr %v, align 8, !dbg !93
  %v2 = load i64, ptr %v, align 8, !dbg !94
  %call3 = call i64 @VariantDecl.__field_get_name(i64 %v2), !dbg !94
  %vname = alloca i64, align 8, !dbg !94
  store i64 %call3, ptr %vname, align 8, !dbg !94
    #dbg_declare(ptr %vname, !89, !DIExpression(), !95)
  %v4 = load i64, ptr %v, align 8, !dbg !96
  %call5 = call i64 @VariantDecl.__field_get_pos(i64 %v4), !dbg !96
  %vpos = alloca i64, align 8, !dbg !96
  store i64 %call5, ptr %vpos, align 8, !dbg !96
    #dbg_declare(ptr %vpos, !90, !DIExpression(), !97)
  %variants6 = load i64, ptr %variants, align 8, !dbg !96
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !96
  store i64 %call3, ptr %field, align 8, !dbg !96
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !96
  store i64 %call5, ptr %field7, align 8, !dbg !96
  %call8 = call i64 @List.new(), !dbg !96
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !96
  store i64 %call8, ptr %field9, align 8, !dbg !96
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !96
  %call10 = call i64 @List.push(i64 %variants6, i64 %struct.i64), !dbg !96
  br label %iter.inc, !dbg !96

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !96
  %i.next = add i64 %i.inc, 1, !dbg !96
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !96
  br label %iter.cond, !dbg !96

iter.end:                                         ; preds = %iter.cond
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %d12 = load i64, ptr %d, align 8, !dbg !98
  %xm.ptr13 = inttoptr i64 %d12 to ptr, !dbg !98
  %fget14 = call i64 @EnumDecl.__field_get_name(ptr %xm.ptr13), !dbg !98
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !98
  store i64 %fget14, ptr %field15, align 8, !dbg !98
  %d16 = load i64, ptr %d, align 8, !dbg !98
  %xm.ptr17 = inttoptr i64 %d16 to ptr, !dbg !98
  %fget18 = call i64 @EnumDecl.__field_get_pos(ptr %xm.ptr17), !dbg !98
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !98
  store i64 %fget18, ptr %field19, align 8, !dbg !98
  %variants20 = load i64, ptr %variants, align 8, !dbg !98
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 2, !dbg !98
  store i64 %variants20, ptr %field21, align 8, !dbg !98
  %d22 = load i64, ptr %d, align 8, !dbg !98
  %xm.ptr23 = inttoptr i64 %d22 to ptr, !dbg !98
  %fget24 = call i64 @EnumDecl.__field_get_is_pub(ptr %xm.ptr23), !dbg !98
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct11, i32 0, i32 3, !dbg !98
  store i64 %fget24, ptr %field25, align 8, !dbg !98
  %struct.i6426 = ptrtoint ptr %struct11 to i64, !dbg !98
  ret i64 %struct.i6426, !dbg !98
}

declare i64 @Decl.Impl()

declare i64 @HirDecl.Impl(i64)

define i64 @Lowerer.lower_impl_decl(ptr %0, ptr %1) !dbg !99 {
entry:
  %self = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %self, align 8, !dbg !98
  %d = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %d, align 8, !dbg !98
  %methods = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %methods, align 8, !dbg !102
    #dbg_declare(ptr %methods, !101, !DIExpression(), !103)
  %d1 = load i64, ptr %d, align 8, !dbg !104
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !104
  %fget = call i64 @ImplDecl.__field_get_methods(ptr %xm.ptr), !dbg !104
  %len = call i64 @List.len(i64 %fget), !dbg !104
  %__iter_i = alloca i64, align 8, !dbg !104
  %m = alloca i64, align 8, !dbg !104
  store i64 0, ptr %__iter_i, align 8, !dbg !104
  br label %iter.cond, !dbg !104

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !104
  %cmp = icmp slt i64 %i, %len, !dbg !104
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !104

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !104
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !104
  store i64 %elem, ptr %m, align 8, !dbg !104
  %methods2 = load i64, ptr %methods, align 8, !dbg !104
  %self3 = load ptr, ptr %self, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !104
  %m4 = load i64, ptr %m, align 8, !dbg !104
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !104
  %call6 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !104
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !104
  br label %iter.inc, !dbg !104

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !104
  %i.next = add i64 %i.inc, 1, !dbg !104
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !104
  br label %iter.cond, !dbg !104

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %d8 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr9 = inttoptr i64 %d8 to ptr, !dbg !105
  %fget10 = call i64 @ImplDecl.__field_get_pos(ptr %xm.ptr9), !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %fget10, ptr %field, align 8, !dbg !105
  %d11 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !105
  %fget13 = call i64 @ImplDecl.__field_get_trait_name(ptr %xm.ptr12), !dbg !105
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %fget13, ptr %field14, align 8, !dbg !105
  %d15 = load i64, ptr %d, align 8, !dbg !105
  %xm.ptr16 = inttoptr i64 %d15 to ptr, !dbg !105
  %fget17 = call i64 @ImplDecl.__field_get_type_name(ptr %xm.ptr16), !dbg !105
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 %fget17, ptr %field18, align 8, !dbg !105
  %methods19 = load i64, ptr %methods, align 8, !dbg !105
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !105
  store i64 %methods19, ptr %field20, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  ret i64 %struct.i64, !dbg !105
}

declare i64 @Decl.Trait()

declare i64 @HirDecl.Trait(i64)

define i64 @Lowerer.lower_trait_decl(ptr %0, ptr %1) !dbg !106 {
entry:
  %self = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %self, align 8, !dbg !105
  %d = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %d, align 8, !dbg !105
  %methods = alloca i64, align 8, !dbg !109
  %call = call i64 @List.new(), !dbg !109
  store i64 %call, ptr %methods, align 8, !dbg !109
    #dbg_declare(ptr %methods, !108, !DIExpression(), !110)
  %d1 = load i64, ptr %d, align 8, !dbg !111
  %xm.ptr = inttoptr i64 %d1 to ptr, !dbg !111
  %fget = call i64 @TraitDecl.__field_get_methods(ptr %xm.ptr), !dbg !111
  %len = call i64 @List.len(i64 %fget), !dbg !111
  %__iter_i = alloca i64, align 8, !dbg !111
  %m = alloca i64, align 8, !dbg !111
  store i64 0, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !111
  %cmp = icmp slt i64 %i, %len, !dbg !111
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !111

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !111
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !111
  store i64 %elem, ptr %m, align 8, !dbg !111
  %methods2 = load i64, ptr %methods, align 8, !dbg !111
  %self3 = load ptr, ptr %self, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !111
  %m4 = load i64, ptr %m, align 8, !dbg !111
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %a.ptr5 = inttoptr i64 %m4 to ptr, !dbg !111
  %call6 = call i64 @Lowerer.lower_fn_decl(ptr %a.ptr, ptr %a.ptr5), !dbg !111
  %call7 = call i64 @List.push(i64 %methods2, i64 %call6), !dbg !111
  br label %iter.inc, !dbg !111

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !111
  %i.next = add i64 %i.inc, 1, !dbg !111
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !112
  %d8 = load i64, ptr %d, align 8, !dbg !112
  %xm.ptr9 = inttoptr i64 %d8 to ptr, !dbg !112
  %fget10 = call i64 @TraitDecl.__field_get_name(ptr %xm.ptr9), !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !112
  store i64 %fget10, ptr %field, align 8, !dbg !112
  %d11 = load i64, ptr %d, align 8, !dbg !112
  %xm.ptr12 = inttoptr i64 %d11 to ptr, !dbg !112
  %fget13 = call i64 @TraitDecl.__field_get_pos(ptr %xm.ptr12), !dbg !112
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !112
  store i64 %fget13, ptr %field14, align 8, !dbg !112
  %methods15 = load i64, ptr %methods, align 8, !dbg !112
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !112
  store i64 %methods15, ptr %field16, align 8, !dbg !112
  %d17 = load i64, ptr %d, align 8, !dbg !112
  %xm.ptr18 = inttoptr i64 %d17 to ptr, !dbg !112
  %fget19 = call i64 @TraitDecl.__field_get_is_pub(ptr %xm.ptr18), !dbg !112
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !112
  store i64 %fget19, ptr %field20, align 8, !dbg !112
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !112
  ret i64 %struct.i64, !dbg !112
}

declare i64 @Decl.Use()

declare i64 @Decl.Test()

declare i64 @Decl.TypeAlias()

declare i64 @Decl.Bitfield()

declare i64 @Decl.Register()

declare i64 @Decl.Periph()

declare i64 @Decl.Const()

declare i64 @Decl.Var()

declare i64 @Decl.Feature()

declare i64 @Decl.ForeignBlock()

declare i64 @File.__field_get_filename(i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

define i64 @Lowerer.lower_block(ptr %0, ptr %1) !dbg !113 {
entry:
  %self = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %self, align 8, !dbg !112
  %b = alloca ptr, align 8, !dbg !112
  store ptr %1, ptr %b, align 8, !dbg !112
  %self1 = load ptr, ptr %self, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !117
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !117
  %scope_depth = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %scope_depth, align 8, !dbg !117
    #dbg_declare(ptr %scope_depth, !115, !DIExpression(), !118)
  %stmts = alloca i64, align 8, !dbg !119
  %call2 = call i64 @List.new(), !dbg !119
  store i64 %call2, ptr %stmts, align 8, !dbg !119
    #dbg_declare(ptr %stmts, !116, !DIExpression(), !120)
  %b3 = load i64, ptr %b, align 8, !dbg !121
  %xm.ptr = inttoptr i64 %b3 to ptr, !dbg !121
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !121
  %len = call i64 @List.len(i64 %fget), !dbg !121
  %__iter_i = alloca i64, align 8, !dbg !121
  %s = alloca i64, align 8, !dbg !121
  store i64 0, ptr %__iter_i, align 8, !dbg !121
  br label %iter.cond, !dbg !121

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !121
  %cmp = icmp slt i64 %i, %len, !dbg !121
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !121

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !121
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !121
  store i64 %elem, ptr %s, align 8, !dbg !121
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !121
  %self5 = load ptr, ptr %self, align 8, !dbg !121
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !121
  %s7 = load i64, ptr %s, align 8, !dbg !121
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !121
  %a.ptr9 = inttoptr i64 %s7 to ptr, !dbg !121
  %call10 = call i64 @Lowerer.lower_stmt(ptr %a.ptr8, ptr %a.ptr9), !dbg !121
  %call11 = call i64 @List.push(i64 %stmts4, i64 %call10), !dbg !121
  br label %iter.inc, !dbg !121

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !121
  %i.next = add i64 %i.inc, 1, !dbg !121
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !121
  br label %iter.cond, !dbg !121

iter.end:                                         ; preds = %iter.cond
  %self12 = load ptr, ptr %self, align 8, !dbg !121
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !121
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !121
  call void @Lowerer.restore_scope(ptr %a.ptr14, i64 %call), !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !122
  %b15 = load i64, ptr %b, align 8, !dbg !122
  %xm.ptr16 = inttoptr i64 %b15 to ptr, !dbg !122
  %fget17 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr16), !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !122
  store i64 %fget17, ptr %field, align 8, !dbg !122
  %stmts18 = load i64, ptr %stmts, align 8, !dbg !122
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !122
  store i64 %stmts18, ptr %field19, align 8, !dbg !122
  %etag = call i64 @Option.None(), !dbg !122
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !122
  store i64 %etag, ptr %field20, align 8, !dbg !122
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !122
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !122
  store i64 %TYPE_VOID, ptr %field21, align 8, !dbg !122
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !122
  ret i64 %struct.i64, !dbg !122
}

declare i64 @FnDecl.__field_get_body_block(i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @FnDecl.__field_get_is_pub(i64)

declare i64 @StructDecl.__field_get_fields(i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_pos(i64)

declare i64 @StructDecl.__field_get_methods(i64)

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @StructDecl.__field_get_pos(i64)

declare i64 @StructDecl.__field_get_is_pub(i64)

declare i64 @EnumDecl.__field_get_variants(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_pos(i64)

declare i64 @EnumDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_pos(i64)

declare i64 @EnumDecl.__field_get_is_pub(i64)

declare i64 @ImplDecl.__field_get_methods(i64)

declare i64 @ImplDecl.__field_get_pos(i64)

declare i64 @ImplDecl.__field_get_trait_name(i64)

declare i64 @ImplDecl.__field_get_type_name(i64)

declare i64 @TraitDecl.__field_get_methods(i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_pos(i64)

declare i64 @TraitDecl.__field_get_is_pub(i64)

declare i64 @Block.__field_get_stmts(i64)

define i64 @Lowerer.lower_stmt(ptr %0, ptr %1) !dbg !123 {
entry:
  %self = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %self, align 8, !dbg !122
  %s = alloca ptr, align 8, !dbg !122
  store ptr %1, ptr %s, align 8, !dbg !122
  %s1 = load ptr, ptr %s, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !122
  %match.res = alloca i64, align 8, !dbg !122
  store i64 0, ptr %match.res, align 8, !dbg !122
  %is.null = icmp eq i64 %v.i64, 0, !dbg !122
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !122

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !122
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !122
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !122
  br label %tag.done, !dbg !122

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !122
  br label %tag.done, !dbg !122

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !122
  %ctor.ptr = call ptr @Stmt.Expr(), !dbg !122
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !122
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !122
  %ctag = zext i8 %ctag.i8 to i64, !dbg !122
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !122
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !122

match.end:                                        ; preds = %match.next114
  %match.val = load i64, ptr %match.res, align 8, !dbg !126
  ret i64 %match.val, !dbg !126

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !122
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !122
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !122
  %self2 = load ptr, ptr %self, align 8, !dbg !127
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !127
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !127
  %fget = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr), !dbg !127
  %call = call i64 @Lowerer.lower_expr(i64 %v.i643, i64 %fget), !dbg !127
  %expr = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %expr, align 8, !dbg !127
    #dbg_declare(ptr %expr, !125, !DIExpression(), !128)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !129
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 %call, ptr %field, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !129
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !129
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !129
  ret i64 %enum.i64, !dbg !129

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Stmt.Return(), !dbg !129
  %ctag.ptr6 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr5, i32 0, i32 0, !dbg !129
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !129
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !129
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !129
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !129

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !129
  %pay.ptr12 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr211, i32 0, i32 1, !dbg !129
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !129
  %self14 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !130
  %a.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !130
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !130
  %call17 = call i64 @Lowerer.lower_return(ptr %a.ptr, ptr %a.ptr16), !dbg !130
  ret i64 %call17, !dbg !130

match.next10:                                     ; preds = %match.next
  %ctor.ptr19 = call ptr @Stmt.Assign(), !dbg !130
  %ctag.ptr20 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr19, i32 0, i32 0, !dbg !130
  %ctag.i821 = load i8, ptr %ctag.ptr20, align 1, !dbg !130
  %ctag22 = zext i8 %ctag.i821 to i64, !dbg !130
  %match.cmp23 = icmp eq i64 %tag, %ctag22, !dbg !130
  br i1 %match.cmp23, label %match.arm18, label %match.next24, !dbg !130

match.arm18:                                      ; preds = %match.next10
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !130
  %pay.ptr26 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr225, i32 0, i32 1, !dbg !130
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !130
  %self28 = load ptr, ptr %self, align 8, !dbg !131
  %v.i6429 = ptrtoint ptr %self28 to i64, !dbg !131
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !131
  %a.ptr31 = inttoptr i64 %payload27 to ptr, !dbg !131
  %call32 = call i64 @Lowerer.lower_assign(ptr %a.ptr30, ptr %a.ptr31), !dbg !131
  ret i64 %call32, !dbg !131

match.next24:                                     ; preds = %match.next10
  %ctor.ptr34 = call ptr @Stmt.VarDecl(), !dbg !131
  %ctag.ptr35 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr34, i32 0, i32 0, !dbg !131
  %ctag.i836 = load i8, ptr %ctag.ptr35, align 1, !dbg !131
  %ctag37 = zext i8 %ctag.i836 to i64, !dbg !131
  %match.cmp38 = icmp eq i64 %tag, %ctag37, !dbg !131
  br i1 %match.cmp38, label %match.arm33, label %match.next39, !dbg !131

match.arm33:                                      ; preds = %match.next24
  %subj.ptr240 = inttoptr i64 %v.i64 to ptr, !dbg !131
  %pay.ptr41 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr240, i32 0, i32 1, !dbg !131
  %payload42 = load i64, ptr %pay.ptr41, align 8, !dbg !131
  %self43 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !132
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !132
  %a.ptr46 = inttoptr i64 %payload42 to ptr, !dbg !132
  %call47 = call i64 @Lowerer.lower_var_decl(ptr %a.ptr45, ptr %a.ptr46), !dbg !132
  ret i64 %call47, !dbg !132

match.next39:                                     ; preds = %match.next24
  %ctor.ptr49 = call ptr @Stmt.ConstDecl(), !dbg !132
  %ctag.ptr50 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr49, i32 0, i32 0, !dbg !132
  %ctag.i851 = load i8, ptr %ctag.ptr50, align 1, !dbg !132
  %ctag52 = zext i8 %ctag.i851 to i64, !dbg !132
  %match.cmp53 = icmp eq i64 %tag, %ctag52, !dbg !132
  br i1 %match.cmp53, label %match.arm48, label %match.next54, !dbg !132

match.arm48:                                      ; preds = %match.next39
  %subj.ptr255 = inttoptr i64 %v.i64 to ptr, !dbg !132
  %pay.ptr56 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr255, i32 0, i32 1, !dbg !132
  %payload57 = load i64, ptr %pay.ptr56, align 8, !dbg !132
  %self58 = load ptr, ptr %self, align 8, !dbg !133
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !133
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !133
  %a.ptr61 = inttoptr i64 %payload57 to ptr, !dbg !133
  %call62 = call i64 @Lowerer.lower_const_decl(ptr %a.ptr60, ptr %a.ptr61), !dbg !133
  ret i64 %call62, !dbg !133

match.next54:                                     ; preds = %match.next39
  %ctor.ptr64 = call ptr @Stmt.For(), !dbg !133
  %ctag.ptr65 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr64, i32 0, i32 0, !dbg !133
  %ctag.i866 = load i8, ptr %ctag.ptr65, align 1, !dbg !133
  %ctag67 = zext i8 %ctag.i866 to i64, !dbg !133
  %match.cmp68 = icmp eq i64 %tag, %ctag67, !dbg !133
  br i1 %match.cmp68, label %match.arm63, label %match.next69, !dbg !133

match.arm63:                                      ; preds = %match.next54
  %subj.ptr270 = inttoptr i64 %v.i64 to ptr, !dbg !133
  %pay.ptr71 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr270, i32 0, i32 1, !dbg !133
  %payload72 = load i64, ptr %pay.ptr71, align 8, !dbg !133
  %self73 = load ptr, ptr %self, align 8, !dbg !134
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !134
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !134
  %a.ptr76 = inttoptr i64 %payload72 to ptr, !dbg !134
  %call77 = call i64 @Lowerer.lower_for(ptr %a.ptr75, ptr %a.ptr76), !dbg !134
  ret i64 %call77, !dbg !134

match.next69:                                     ; preds = %match.next54
  %ctor.ptr79 = call ptr @Stmt.Break(), !dbg !134
  %ctag.ptr80 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr79, i32 0, i32 0, !dbg !134
  %ctag.i881 = load i8, ptr %ctag.ptr80, align 1, !dbg !134
  %ctag82 = zext i8 %ctag.i881 to i64, !dbg !134
  %match.cmp83 = icmp eq i64 %tag, %ctag82, !dbg !134
  br i1 %match.cmp83, label %match.arm78, label %match.next84, !dbg !134

match.arm78:                                      ; preds = %match.next69
  %subj.ptr285 = inttoptr i64 %v.i64 to ptr, !dbg !134
  %pay.ptr86 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr285, i32 0, i32 1, !dbg !134
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !134
  %self88 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !135
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !135
  %a.ptr91 = inttoptr i64 %payload87 to ptr, !dbg !135
  %call92 = call i64 @Lowerer.lower_break(ptr %a.ptr90, ptr %a.ptr91), !dbg !135
  ret i64 %call92, !dbg !135

match.next84:                                     ; preds = %match.next69
  %ctor.ptr94 = call ptr @Stmt.Continue(), !dbg !135
  %ctag.ptr95 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr94, i32 0, i32 0, !dbg !135
  %ctag.i896 = load i8, ptr %ctag.ptr95, align 1, !dbg !135
  %ctag97 = zext i8 %ctag.i896 to i64, !dbg !135
  %match.cmp98 = icmp eq i64 %tag, %ctag97, !dbg !135
  br i1 %match.cmp98, label %match.arm93, label %match.next99, !dbg !135

match.arm93:                                      ; preds = %match.next84
  %subj.ptr2100 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr101 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2100, i32 0, i32 1, !dbg !135
  %payload102 = load i64, ptr %pay.ptr101, align 8, !dbg !135
  %self103 = load ptr, ptr %self, align 8, !dbg !136
  %v.i64104 = ptrtoint ptr %self103 to i64, !dbg !136
  %a.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !136
  %a.ptr106 = inttoptr i64 %payload102 to ptr, !dbg !136
  %call107 = call i64 @Lowerer.lower_continue(ptr %a.ptr105, ptr %a.ptr106), !dbg !136
  ret i64 %call107, !dbg !136

match.next99:                                     ; preds = %match.next84
  %ctor.ptr109 = call ptr @Stmt.Defer(), !dbg !136
  %ctag.ptr110 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr109, i32 0, i32 0, !dbg !136
  %ctag.i8111 = load i8, ptr %ctag.ptr110, align 1, !dbg !136
  %ctag112 = zext i8 %ctag.i8111 to i64, !dbg !136
  %match.cmp113 = icmp eq i64 %tag, %ctag112, !dbg !136
  br i1 %match.cmp113, label %match.arm108, label %match.next114, !dbg !136

match.arm108:                                     ; preds = %match.next99
  %subj.ptr2115 = inttoptr i64 %v.i64 to ptr, !dbg !136
  %pay.ptr116 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2115, i32 0, i32 1, !dbg !136
  %payload117 = load i64, ptr %pay.ptr116, align 8, !dbg !136
  %self118 = load ptr, ptr %self, align 8, !dbg !137
  %v.i64119 = ptrtoint ptr %self118 to i64, !dbg !137
  %a.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !137
  %a.ptr121 = inttoptr i64 %payload117 to ptr, !dbg !137
  %call122 = call i64 @Lowerer.lower_defer(ptr %a.ptr120, ptr %a.ptr121), !dbg !137
  ret i64 %call122, !dbg !137

match.next114:                                    ; preds = %match.next99
  %ctor.ptr124 = call ptr @Stmt.Errdefer(), !dbg !137
  %ctag.ptr125 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr124, i32 0, i32 0, !dbg !137
  %ctag.i8126 = load i8, ptr %ctag.ptr125, align 1, !dbg !137
  %ctag127 = zext i8 %ctag.i8126 to i64, !dbg !137
  %match.cmp128 = icmp eq i64 %tag, %ctag127, !dbg !137
  br i1 %match.cmp128, label %match.arm123, label %match.end, !dbg !137

match.arm123:                                     ; preds = %match.next114
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !137
  %pay.ptr130 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2129, i32 0, i32 1, !dbg !137
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !137
  %self132 = load ptr, ptr %self, align 8, !dbg !126
  %v.i64133 = ptrtoint ptr %self132 to i64, !dbg !126
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !126
  %a.ptr135 = inttoptr i64 %payload131 to ptr, !dbg !126
  %call136 = call i64 @Lowerer.lower_errdefer(ptr %a.ptr134, ptr %a.ptr135), !dbg !126
  ret i64 %call136, !dbg !126
}

declare i64 @Block.__field_get_lb_pos(i64)

declare i64 @Option.None()

declare i64 @Stmt.Expr()

declare i64 @Lowerer.lower_expr(i64, i64)

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @HirStmt.Expr(i64)

declare i64 @Stmt.Return()

define i64 @Lowerer.lower_return(ptr %0, ptr %1) !dbg !138 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %s = alloca ptr, align 8, !dbg !141
  store ptr %1, ptr %s, align 8, !dbg !141
  %value = alloca i64, align 8, !dbg !150
  %etag = call i64 @Option.None(), !dbg !150
  store i64 %etag, ptr %value, align 8, !dbg !150
    #dbg_declare(ptr %value, !140, !DIExpression(), !151)
  %s1 = load i64, ptr %s, align 8, !dbg !150
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !150
  %fget = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr), !dbg !150
  %match.res = alloca i64, align 8, !dbg !150
  store i64 0, ptr %match.res, align 8, !dbg !150
  %tag = and i64 %fget, 255, !dbg !150
  %tag.val = call i64 @Option.Some(), !dbg !150
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !150
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !150

match.end:                                        ; preds = %match.arm4, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !152
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %s7 = load i64, ptr %s, align 8, !dbg !153
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !153
  %fget9 = call i64 @ReturnStmt.__field_get_pos(ptr %xm.ptr8), !dbg !153
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !153
  store i64 %fget9, ptr %field, align 8, !dbg !153
  %value10 = load i64, ptr %value, align 8, !dbg !153
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !153
  store i64 %value10, ptr %field11, align 8, !dbg !153
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !153
  %enum.ptr = call ptr @HirStmt.Return(i64 %struct.i64), !dbg !153
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !153
  ret i64 %enum.i64, !dbg !153

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !150
  %tag2 = call i64 @Option.Some(), !dbg !152
  %self3 = load ptr, ptr %self, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !152
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %payload), !dbg !152
  %shl = shl i64 %call, 8, !dbg !152
  %enum = or i64 %shl, %tag2, !dbg !152
  store i64 %enum, ptr %value, align 8, !dbg !152
  store i64 %enum, ptr %match.res, align 8, !dbg !152
  br label %match.end, !dbg !152

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !152
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !152
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !152

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !152
}

declare i64 @Stmt.Assign()

define i64 @Lowerer.lower_assign(ptr %0, ptr %1) !dbg !142 {
entry:
  %self = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %self, align 8, !dbg !154
  %s = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %s, align 8, !dbg !154
  %self1 = load ptr, ptr %self, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !159
  %s2 = load i64, ptr %s, align 8, !dbg !159
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !159
  %fget = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr), !dbg !159
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !159
  %target = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %target, align 8, !dbg !159
    #dbg_declare(ptr %target, !144, !DIExpression(), !160)
  %s3 = load i64, ptr %s, align 8, !dbg !159
  %xm.ptr4 = inttoptr i64 %s3 to ptr, !dbg !159
  %fget5 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr4), !dbg !159
  %etag = call i64 @TokenKind.Assign(), !dbg !159
  %eq = icmp eq i64 %fget5, %etag, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %entry
  %self6 = load ptr, ptr %self, align 8, !dbg !161
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !161
  %s8 = load i64, ptr %s, align 8, !dbg !161
  %xm.ptr9 = inttoptr i64 %s8 to ptr, !dbg !161
  %fget10 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr9), !dbg !161
  %call11 = call i64 @Lowerer.lower_expr(i64 %v.i647, i64 %fget10), !dbg !161
  %value = alloca i64, align 8, !dbg !161
  store i64 %call11, ptr %value, align 8, !dbg !161
    #dbg_declare(ptr %value, !145, !DIExpression(), !162)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !163
  store i64 %call, ptr %field, align 8, !dbg !163
  %s12 = load i64, ptr %s, align 8, !dbg !163
  %xm.ptr13 = inttoptr i64 %s12 to ptr, !dbg !163
  %fget14 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr13), !dbg !163
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !163
  store i64 %fget14, ptr %field15, align 8, !dbg !163
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !163
  store i64 %call11, ptr %field16, align 8, !dbg !163
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !163
  %enum.ptr = call ptr @HirStmt.Assign(i64 %struct.i64), !dbg !163
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !163
  ret i64 %enum.i64, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %s17 = load i64, ptr %s, align 8, !dbg !164
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !164
  %fget19 = call i64 @AssignStmt.__field_get_op(ptr %xm.ptr18), !dbg !164
  %a.ptr = inttoptr i64 %fget19 to ptr, !dbg !164
  %call20 = call i64 @compound_to_binary_op(ptr %a.ptr), !dbg !164
  %bin_op = alloca i64, align 8, !dbg !164
  store i64 %call20, ptr %bin_op, align 8, !dbg !164
    #dbg_declare(ptr %bin_op, !146, !DIExpression(), !165)
  %self21 = load ptr, ptr %self, align 8, !dbg !166
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !166
  %s23 = load i64, ptr %s, align 8, !dbg !166
  %xm.ptr24 = inttoptr i64 %s23 to ptr, !dbg !166
  %fget25 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr24), !dbg !166
  %call26 = call i64 @Lowerer.lower_expr(i64 %v.i6422, i64 %fget25), !dbg !166
  %rhs = alloca i64, align 8, !dbg !166
  store i64 %call26, ptr %rhs, align 8, !dbg !166
    #dbg_declare(ptr %rhs, !147, !DIExpression(), !167)
  %self27 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !168
  %s29 = load i64, ptr %s, align 8, !dbg !168
  %xm.ptr30 = inttoptr i64 %s29 to ptr, !dbg !168
  %fget31 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr30), !dbg !168
  %call32 = call i64 @Lowerer.lower_expr(i64 %v.i6428, i64 %fget31), !dbg !168
  %target2 = alloca i64, align 8, !dbg !168
  store i64 %call32, ptr %target2, align 8, !dbg !168
    #dbg_declare(ptr %target2, !148, !DIExpression(), !169)
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !170
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !170
  store i64 %call32, ptr %field34, align 8, !dbg !170
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !170
  store i64 %call20, ptr %field35, align 8, !dbg !170
  %s36 = load i64, ptr %s, align 8, !dbg !170
  %xm.ptr37 = inttoptr i64 %s36 to ptr, !dbg !170
  %fget38 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr37), !dbg !170
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 2, !dbg !170
  store i64 %fget38, ptr %field39, align 8, !dbg !170
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 3, !dbg !170
  store i64 %call26, ptr %field40, align 8, !dbg !170
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !170
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 4, !dbg !170
  store i64 %TYPE_VOID, ptr %field41, align 8, !dbg !170
  %struct.i6442 = ptrtoint ptr %struct33 to i64, !dbg !170
  %enum.ptr43 = call ptr @HirExpr.Binary(i64 %struct.i6442), !dbg !170
  %enum.i6444 = ptrtoint ptr %enum.ptr43 to i64, !dbg !170
  %bin = alloca i64, align 8, !dbg !170
  store i64 %enum.i6444, ptr %bin, align 8, !dbg !170
    #dbg_declare(ptr %bin, !149, !DIExpression(), !171)
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !141
  store i64 %call, ptr %field46, align 8, !dbg !141
  %s47 = load i64, ptr %s, align 8, !dbg !141
  %xm.ptr48 = inttoptr i64 %s47 to ptr, !dbg !141
  %fget49 = call i64 @AssignStmt.__field_get_op_pos(ptr %xm.ptr48), !dbg !141
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !141
  store i64 %fget49, ptr %field50, align 8, !dbg !141
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !141
  store i64 %enum.i6444, ptr %field51, align 8, !dbg !141
  %struct.i6452 = ptrtoint ptr %struct45 to i64, !dbg !141
  %enum.ptr53 = call ptr @HirStmt.Assign(i64 %struct.i6452), !dbg !141
  %enum.i6454 = ptrtoint ptr %enum.ptr53 to i64, !dbg !141
  ret i64 %enum.i6454, !dbg !141
}

declare i64 @Stmt.VarDecl()

define i64 @Lowerer.lower_var_decl(ptr %0, ptr %1) !dbg !172 {
entry:
  %self = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %self, align 8, !dbg !126
  %s = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %s, align 8, !dbg !126
  %self1 = load ptr, ptr %self, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !176
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %call = call i64 @Lowerer.next_binding_id(ptr %a.ptr), !dbg !176
  %id = alloca i64, align 8, !dbg !176
  store i64 %call, ptr %id, align 8, !dbg !176
    #dbg_declare(ptr %id, !174, !DIExpression(), !177)
  %init = alloca i64, align 8, !dbg !178
  %etag = call i64 @Option.None(), !dbg !178
  store i64 %etag, ptr %init, align 8, !dbg !178
    #dbg_declare(ptr %init, !175, !DIExpression(), !179)
  %s2 = load i64, ptr %s, align 8, !dbg !178
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !178
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !178
  %match.res = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res, align 8, !dbg !178
  %tag = and i64 %fget, 255, !dbg !178
  %tag.val = call i64 @Option.Some(), !dbg !178
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !178
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !178

match.end:                                        ; preds = %match.arm7, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !180
  %self10 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !180
  %s12 = load i64, ptr %s, align 8, !dbg !180
  %xm.ptr13 = inttoptr i64 %s12 to ptr, !dbg !180
  %fget14 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr13), !dbg !180
  %a.ptr15 = inttoptr i64 %v.i6411 to ptr, !dbg !180
  %a.ptr16 = inttoptr i64 %fget14 to ptr, !dbg !180
  call void @Lowerer.register_binding(ptr %a.ptr15, ptr %a.ptr16, i64 %call), !dbg !180
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %s17 = load i64, ptr %s, align 8, !dbg !181
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !181
  %fget19 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr18), !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !181
  store i64 %fget19, ptr %field, align 8, !dbg !181
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !181
  store i64 %call, ptr %field20, align 8, !dbg !181
  %s21 = load i64, ptr %s, align 8, !dbg !181
  %xm.ptr22 = inttoptr i64 %s21 to ptr, !dbg !181
  %fget23 = call i64 @VarDeclStmt.__field_get_pos(ptr %xm.ptr22), !dbg !181
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !181
  store i64 %fget23, ptr %field24, align 8, !dbg !181
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !181
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !181
  store i64 %TYPE_VOID, ptr %field25, align 8, !dbg !181
  %init26 = load i64, ptr %init, align 8, !dbg !181
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !181
  store i64 %init26, ptr %field27, align 8, !dbg !181
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !181
  %enum.ptr = call ptr @HirStmt.VarDecl(i64 %struct.i64), !dbg !181
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !181
  ret i64 %enum.i64, !dbg !181

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !178
  %tag3 = call i64 @Option.Some(), !dbg !180
  %self4 = load ptr, ptr %self, align 8, !dbg !180
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !180
  %call6 = call i64 @Lowerer.lower_expr(i64 %v.i645, i64 %payload), !dbg !180
  %shl = shl i64 %call6, 8, !dbg !180
  %enum = or i64 %shl, %tag3, !dbg !180
  store i64 %enum, ptr %init, align 8, !dbg !180
  store i64 %enum, ptr %match.res, align 8, !dbg !180
  br label %match.end, !dbg !180

match.next:                                       ; preds = %entry
  %tag.val8 = call i64 @Option.None(), !dbg !180
  %match.cmp9 = icmp eq i64 %tag, %tag.val8, !dbg !180
  br i1 %match.cmp9, label %match.arm7, label %match.end, !dbg !180

match.arm7:                                       ; preds = %match.next
  br label %match.end, !dbg !180
}

declare i64 @Stmt.ConstDecl()

define i64 @Lowerer.lower_const_decl(ptr %0, ptr %1) !dbg !155 {
entry:
  %self = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %self, align 8, !dbg !181
  %s = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %s, align 8, !dbg !181
  %self1 = load ptr, ptr %self, align 8, !dbg !182
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !182
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !182
  %call = call i64 @Lowerer.next_binding_id(ptr %a.ptr), !dbg !182
  %id = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %id, align 8, !dbg !182
    #dbg_declare(ptr %id, !157, !DIExpression(), !183)
  %self2 = load ptr, ptr %self, align 8, !dbg !184
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !184
  %s4 = load i64, ptr %s, align 8, !dbg !184
  %xm.ptr = inttoptr i64 %s4 to ptr, !dbg !184
  %fget = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !184
  %call5 = call i64 @Lowerer.lower_expr(i64 %v.i643, i64 %fget), !dbg !184
  %init = alloca i64, align 8, !dbg !184
  store i64 %call5, ptr %init, align 8, !dbg !184
    #dbg_declare(ptr %init, !158, !DIExpression(), !185)
  %self6 = load ptr, ptr %self, align 8, !dbg !184
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !184
  %s8 = load i64, ptr %s, align 8, !dbg !184
  %xm.ptr9 = inttoptr i64 %s8 to ptr, !dbg !184
  %fget10 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr9), !dbg !184
  %a.ptr11 = inttoptr i64 %v.i647 to ptr, !dbg !184
  %a.ptr12 = inttoptr i64 %fget10 to ptr, !dbg !184
  call void @Lowerer.register_binding(ptr %a.ptr11, ptr %a.ptr12, i64 %call), !dbg !184
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %s13 = load i64, ptr %s, align 8, !dbg !154
  %xm.ptr14 = inttoptr i64 %s13 to ptr, !dbg !154
  %fget15 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr14), !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !154
  store i64 %fget15, ptr %field, align 8, !dbg !154
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !154
  store i64 %call, ptr %field16, align 8, !dbg !154
  %s17 = load i64, ptr %s, align 8, !dbg !154
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !154
  %fget19 = call i64 @ConstDeclStmt.__field_get_pos(ptr %xm.ptr18), !dbg !154
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !154
  store i64 %fget19, ptr %field20, align 8, !dbg !154
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !154
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !154
  store i64 %TYPE_VOID, ptr %field21, align 8, !dbg !154
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !154
  store i64 %call5, ptr %field22, align 8, !dbg !154
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !154
  %enum.ptr = call ptr @HirStmt.ConstDecl(i64 %struct.i64), !dbg !154
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !154
  ret i64 %enum.i64, !dbg !154
}

declare i64 @Stmt.For()

define i64 @Lowerer.lower_for(ptr %0, ptr %1) !dbg !186 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %s = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %s, align 8, !dbg !153
  %s1 = load i64, ptr %s, align 8, !dbg !153
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !153
  %fget = call i64 @ForStmt.__field_get_range(ptr %xm.ptr), !dbg !153
  %match.res = alloca i64, align 8, !dbg !153
  store i64 0, ptr %match.res, align 8, !dbg !153
  %tag = and i64 %fget, 255, !dbg !153
  %tag.val = call i64 @Option.Some(), !dbg !153
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !153
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !153

match.end:                                        ; preds = %match.arm12, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !191
  %s15 = load i64, ptr %s, align 8, !dbg !191
  %xm.ptr16 = inttoptr i64 %s15 to ptr, !dbg !191
  %fget17 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr16), !dbg !191
  %match.res18 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res18, align 8, !dbg !191
  %tag19 = and i64 %fget17, 255, !dbg !191
  %tag.val22 = call i64 @Option.Some(), !dbg !191
  %match.cmp23 = icmp eq i64 %tag19, %tag.val22, !dbg !191
  br i1 %match.cmp23, label %match.arm21, label %match.next24, !dbg !191

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !153
  %self2 = load ptr, ptr %self, align 8, !dbg !191
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !191
  %s3 = load i64, ptr %s, align 8, !dbg !191
  %xm.ptr4 = inttoptr i64 %s3 to ptr, !dbg !191
  %fget5 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr4), !dbg !191
  %s6 = load i64, ptr %s, align 8, !dbg !191
  %xm.ptr7 = inttoptr i64 %s6 to ptr, !dbg !191
  %fget8 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr7), !dbg !191
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !191
  %a.ptr9 = inttoptr i64 %payload to ptr, !dbg !191
  %a.ptr10 = inttoptr i64 %fget5 to ptr, !dbg !191
  %a.ptr11 = inttoptr i64 %fget8 to ptr, !dbg !191
  %call = call i64 @Lowerer.lower_for_range(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10, ptr %a.ptr11), !dbg !191
  ret i64 %call, !dbg !191

match.next:                                       ; preds = %entry
  %tag.val13 = call i64 @Option.None(), !dbg !191
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !191
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !191

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !191

match.end20:                                      ; preds = %match.arm39, %match.next24
  %match.val42 = load i64, ptr %match.res18, align 8, !dbg !192
  %s43 = load i64, ptr %s, align 8, !dbg !192
  %xm.ptr44 = inttoptr i64 %s43 to ptr, !dbg !192
  %fget45 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr44), !dbg !192
  %match.res46 = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res46, align 8, !dbg !192
  %tag47 = and i64 %fget45, 255, !dbg !192
  %tag.val50 = call i64 @Option.Some(), !dbg !192
  %match.cmp51 = icmp eq i64 %tag47, %tag.val50, !dbg !192
  br i1 %match.cmp51, label %match.arm49, label %match.next52, !dbg !192

match.arm21:                                      ; preds = %match.end
  %payload25 = ashr i64 %fget17, 8, !dbg !191
  %self26 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6427 = ptrtoint ptr %self26 to i64, !dbg !192
  %s28 = load i64, ptr %s, align 8, !dbg !192
  %xm.ptr29 = inttoptr i64 %s28 to ptr, !dbg !192
  %fget30 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr29), !dbg !192
  %s31 = load i64, ptr %s, align 8, !dbg !192
  %xm.ptr32 = inttoptr i64 %s31 to ptr, !dbg !192
  %fget33 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr32), !dbg !192
  %a.ptr34 = inttoptr i64 %v.i6427 to ptr, !dbg !192
  %a.ptr35 = inttoptr i64 %payload25 to ptr, !dbg !192
  %a.ptr36 = inttoptr i64 %fget30 to ptr, !dbg !192
  %a.ptr37 = inttoptr i64 %fget33 to ptr, !dbg !192
  %call38 = call i64 @Lowerer.lower_for_iter(ptr %a.ptr34, ptr %a.ptr35, ptr %a.ptr36, ptr %a.ptr37), !dbg !192
  ret i64 %call38, !dbg !192

match.next24:                                     ; preds = %match.end
  %tag.val40 = call i64 @Option.None(), !dbg !192
  %match.cmp41 = icmp eq i64 %tag19, %tag.val40, !dbg !192
  br i1 %match.cmp41, label %match.arm39, label %match.end20, !dbg !192

match.arm39:                                      ; preds = %match.next24
  br label %match.end20, !dbg !192

match.end48:                                      ; preds = %match.arm71, %match.next52
  %match.val74 = load i64, ptr %match.res46, align 8, !dbg !193
  %self75 = load ptr, ptr %self, align 8, !dbg !194
  %v.i6476 = ptrtoint ptr %self75 to i64, !dbg !194
  %s77 = load i64, ptr %s, align 8, !dbg !194
  %xm.ptr78 = inttoptr i64 %s77 to ptr, !dbg !194
  %fget79 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr78), !dbg !194
  %a.ptr80 = inttoptr i64 %v.i6476 to ptr, !dbg !194
  %a.ptr81 = inttoptr i64 %fget79 to ptr, !dbg !194
  %call82 = call i64 @Lowerer.lower_block(ptr %a.ptr80, ptr %a.ptr81), !dbg !194
  %body83 = alloca i64, align 8, !dbg !194
  store i64 %call82, ptr %body83, align 8, !dbg !194
    #dbg_declare(ptr %body83, !190, !DIExpression(), !195)
  %struct84 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !196
  %s85 = load i64, ptr %s, align 8, !dbg !196
  %xm.ptr86 = inttoptr i64 %s85 to ptr, !dbg !196
  %fget87 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr86), !dbg !196
  %field88 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 0, !dbg !196
  store i64 %fget87, ptr %field88, align 8, !dbg !196
  %etag = call i64 @Option.None(), !dbg !196
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 1, !dbg !196
  store i64 %etag, ptr %field89, align 8, !dbg !196
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct84, i32 0, i32 2, !dbg !196
  store i64 %call82, ptr %field90, align 8, !dbg !196
  %struct.i6491 = ptrtoint ptr %struct84 to i64, !dbg !196
  %enum.ptr92 = call ptr @HirStmt.Loop(i64 %struct.i6491), !dbg !196
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !196
  ret i64 %enum.i6493, !dbg !196

match.arm49:                                      ; preds = %match.end20
  %payload53 = ashr i64 %fget45, 8, !dbg !192
  %self54 = load ptr, ptr %self, align 8, !dbg !197
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !197
  %call56 = call i64 @Lowerer.lower_expr(i64 %v.i6455, i64 %payload53), !dbg !197
  %cond_expr = alloca i64, align 8, !dbg !197
  store i64 %call56, ptr %cond_expr, align 8, !dbg !197
    #dbg_declare(ptr %cond_expr, !188, !DIExpression(), !198)
  %self57 = load ptr, ptr %self, align 8, !dbg !199
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !199
  %s59 = load i64, ptr %s, align 8, !dbg !199
  %xm.ptr60 = inttoptr i64 %s59 to ptr, !dbg !199
  %fget61 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr60), !dbg !199
  %a.ptr62 = inttoptr i64 %v.i6458 to ptr, !dbg !199
  %a.ptr63 = inttoptr i64 %fget61 to ptr, !dbg !199
  %call64 = call i64 @Lowerer.lower_block(ptr %a.ptr62, ptr %a.ptr63), !dbg !199
  %body = alloca i64, align 8, !dbg !199
  store i64 %call64, ptr %body, align 8, !dbg !199
    #dbg_declare(ptr %body, !189, !DIExpression(), !200)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !193
  %s65 = load i64, ptr %s, align 8, !dbg !193
  %xm.ptr66 = inttoptr i64 %s65 to ptr, !dbg !193
  %fget67 = call i64 @ForStmt.__field_get_pos(ptr %xm.ptr66), !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !193
  store i64 %fget67, ptr %field, align 8, !dbg !193
  %tag68 = call i64 @Option.Some(), !dbg !193
  %shl = shl i64 %call56, 8, !dbg !193
  %enum = or i64 %shl, %tag68, !dbg !193
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !193
  store i64 %enum, ptr %field69, align 8, !dbg !193
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !193
  store i64 %call64, ptr %field70, align 8, !dbg !193
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !193
  %enum.ptr = call ptr @HirStmt.Loop(i64 %struct.i64), !dbg !193
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !193
  ret i64 %enum.i64, !dbg !193

match.next52:                                     ; preds = %match.end20
  %tag.val72 = call i64 @Option.None(), !dbg !193
  %match.cmp73 = icmp eq i64 %tag47, %tag.val72, !dbg !193
  br i1 %match.cmp73, label %match.arm71, label %match.end48, !dbg !193

match.arm71:                                      ; preds = %match.next52
  br label %match.end48, !dbg !193
}

declare i64 @Stmt.Break()

define i64 @Lowerer.lower_break(ptr %0, ptr %1) !dbg !201 {
entry:
  %self = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %self, align 8, !dbg !202
  %s = alloca ptr, align 8, !dbg !202
  store ptr %1, ptr %s, align 8, !dbg !202
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !227
  %s1 = load i64, ptr %s, align 8, !dbg !227
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !227
  %fget = call i64 @BreakStmt.__field_get_pos(ptr %xm.ptr), !dbg !227
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !227
  store i64 %fget, ptr %field, align 8, !dbg !227
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !227
  %enum.ptr = call ptr @HirStmt.Break(i64 %struct.i64), !dbg !227
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !227
  ret i64 %enum.i64, !dbg !227
}

declare i64 @Stmt.Continue()

define i64 @Lowerer.lower_continue(ptr %0, ptr %1) !dbg !228 {
entry:
  %self = alloca ptr, align 8, !dbg !227
  store ptr %0, ptr %self, align 8, !dbg !227
  %s = alloca ptr, align 8, !dbg !227
  store ptr %1, ptr %s, align 8, !dbg !227
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !229
  %s1 = load i64, ptr %s, align 8, !dbg !229
  %xm.ptr = inttoptr i64 %s1 to ptr, !dbg !229
  %fget = call i64 @ContinueStmt.__field_get_pos(ptr %xm.ptr), !dbg !229
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !229
  store i64 %fget, ptr %field, align 8, !dbg !229
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !229
  %enum.ptr = call ptr @HirStmt.Continue(i64 %struct.i64), !dbg !229
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !229
  ret i64 %enum.i64, !dbg !229
}

declare i64 @Stmt.Defer()

define i64 @Lowerer.lower_defer(ptr %0, ptr %1) !dbg !230 {
entry:
  %self = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %self, align 8, !dbg !229
  %s = alloca ptr, align 8, !dbg !229
  store ptr %1, ptr %s, align 8, !dbg !229
  %self1 = load ptr, ptr %self, align 8, !dbg !235
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !235
  %s2 = load i64, ptr %s, align 8, !dbg !235
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !235
  %fget = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr), !dbg !235
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !235
  %expr = alloca i64, align 8, !dbg !235
  store i64 %call, ptr %expr, align 8, !dbg !235
    #dbg_declare(ptr %expr, !232, !DIExpression(), !236)
  %stmts = alloca i64, align 8, !dbg !237
  %call3 = call i64 @List.new(), !dbg !237
  store i64 %call3, ptr %stmts, align 8, !dbg !237
    #dbg_declare(ptr %stmts, !233, !DIExpression(), !238)
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !237
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !237
  store i64 %call, ptr %field, align 8, !dbg !237
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !237
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !237
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !237
  %call5 = call i64 @List.push(i64 %stmts4, i64 %enum.i64), !dbg !237
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %s7 = load i64, ptr %s, align 8, !dbg !239
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !239
  %fget9 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr8), !dbg !239
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !239
  store i64 %fget9, ptr %field10, align 8, !dbg !239
  %stmts11 = load i64, ptr %stmts, align 8, !dbg !239
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !239
  store i64 %stmts11, ptr %field12, align 8, !dbg !239
  %etag = call i64 @Option.None(), !dbg !239
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !239
  store i64 %etag, ptr %field13, align 8, !dbg !239
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !239
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !239
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !239
  %struct.i6415 = ptrtoint ptr %struct6 to i64, !dbg !239
  %body = alloca i64, align 8, !dbg !239
  store i64 %struct.i6415, ptr %body, align 8, !dbg !239
    #dbg_declare(ptr %body, !234, !DIExpression(), !240)
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !241
  %s17 = load i64, ptr %s, align 8, !dbg !241
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !241
  %fget19 = call i64 @DeferStmt.__field_get_pos(ptr %xm.ptr18), !dbg !241
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !241
  store i64 %fget19, ptr %field20, align 8, !dbg !241
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !241
  store i64 %struct.i6415, ptr %field21, align 8, !dbg !241
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !241
  %enum.ptr23 = call ptr @HirStmt.Defer(i64 %struct.i6422), !dbg !241
  %enum.i6424 = ptrtoint ptr %enum.ptr23 to i64, !dbg !241
  ret i64 %enum.i6424, !dbg !241
}

declare i64 @Stmt.Errdefer()

define i64 @Lowerer.lower_errdefer(ptr %0, ptr %1) !dbg !242 {
entry:
  %self = alloca ptr, align 8, !dbg !241
  store ptr %0, ptr %self, align 8, !dbg !241
  %s = alloca ptr, align 8, !dbg !241
  store ptr %1, ptr %s, align 8, !dbg !241
  %self1 = load ptr, ptr %self, align 8, !dbg !247
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !247
  %s2 = load i64, ptr %s, align 8, !dbg !247
  %xm.ptr = inttoptr i64 %s2 to ptr, !dbg !247
  %fget = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr), !dbg !247
  %call = call i64 @Lowerer.lower_expr(i64 %v.i64, i64 %fget), !dbg !247
  %expr = alloca i64, align 8, !dbg !247
  store i64 %call, ptr %expr, align 8, !dbg !247
    #dbg_declare(ptr %expr, !244, !DIExpression(), !248)
  %stmts = alloca i64, align 8, !dbg !249
  %call3 = call i64 @List.new(), !dbg !249
  store i64 %call3, ptr %stmts, align 8, !dbg !249
    #dbg_declare(ptr %stmts, !245, !DIExpression(), !250)
  %stmts4 = load i64, ptr %stmts, align 8, !dbg !249
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !249
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !249
  store i64 %call, ptr %field, align 8, !dbg !249
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !249
  %enum.ptr = call ptr @HirStmt.Expr(i64 %struct.i64), !dbg !249
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !249
  %call5 = call i64 @List.push(i64 %stmts4, i64 %enum.i64), !dbg !249
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !251
  %s7 = load i64, ptr %s, align 8, !dbg !251
  %xm.ptr8 = inttoptr i64 %s7 to ptr, !dbg !251
  %fget9 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr8), !dbg !251
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !251
  store i64 %fget9, ptr %field10, align 8, !dbg !251
  %stmts11 = load i64, ptr %stmts, align 8, !dbg !251
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !251
  store i64 %stmts11, ptr %field12, align 8, !dbg !251
  %etag = call i64 @Option.None(), !dbg !251
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !251
  store i64 %etag, ptr %field13, align 8, !dbg !251
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !251
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !251
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !251
  %struct.i6415 = ptrtoint ptr %struct6 to i64, !dbg !251
  %body = alloca i64, align 8, !dbg !251
  store i64 %struct.i6415, ptr %body, align 8, !dbg !251
    #dbg_declare(ptr %body, !246, !DIExpression(), !252)
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %s17 = load i64, ptr %s, align 8, !dbg !253
  %xm.ptr18 = inttoptr i64 %s17 to ptr, !dbg !253
  %fget19 = call i64 @ErrdeferStmt.__field_get_pos(ptr %xm.ptr18), !dbg !253
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !253
  store i64 %fget19, ptr %field20, align 8, !dbg !253
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !253
  store i64 %struct.i6415, ptr %field21, align 8, !dbg !253
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !253
  %enum.ptr23 = call ptr @HirStmt.Errdefer(i64 %struct.i6422), !dbg !253
  %enum.i6424 = ptrtoint ptr %enum.ptr23 to i64, !dbg !253
  ret i64 %enum.i6424, !dbg !253
}

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @HirStmt.VarDecl(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @HirStmt.ConstDecl(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @TokenKind.Assign()

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @HirStmt.Assign(i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

define internal i64 @compound_to_binary_op(i64 %0) !dbg !254 {
entry:
  %op = alloca i64, align 8, !dbg !253
  store i64 %0, ptr %op, align 8, !dbg !253
  %op1 = load i64, ptr %op, align 8, !dbg !253
  %etag = call i64 @TokenKind.PlusEq(), !dbg !253
  %eq = icmp eq i64 %op1, %etag, !dbg !253
  %eq.i64 = zext i1 %eq to i64, !dbg !253
  %cond = trunc i64 %eq.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  %etag2 = call i64 @TokenKind.Plus(), !dbg !255
  ret i64 %etag2, !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %op3 = load i64, ptr %op, align 8, !dbg !255
  %etag4 = call i64 @TokenKind.MinusEq(), !dbg !255
  %eq5 = icmp eq i64 %op3, %etag4, !dbg !255
  %eq.i646 = zext i1 %eq5 to i64, !dbg !255
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !255
  br i1 %cond7, label %then8, label %else9, !dbg !255

then8:                                            ; preds = %merge
  %etag11 = call i64 @TokenKind.Minus(), !dbg !256
  ret i64 %etag11, !dbg !256

else9:                                            ; preds = %merge
  br label %merge10, !dbg !256

merge10:                                          ; preds = %else9
  %op12 = load i64, ptr %op, align 8, !dbg !256
  %etag13 = call i64 @TokenKind.StarEq(), !dbg !256
  %eq14 = icmp eq i64 %op12, %etag13, !dbg !256
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !256
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !256
  br i1 %cond16, label %then17, label %else18, !dbg !256

then17:                                           ; preds = %merge10
  %etag20 = call i64 @TokenKind.Star(), !dbg !257
  ret i64 %etag20, !dbg !257

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !257

merge19:                                          ; preds = %else18
  %op21 = load i64, ptr %op, align 8, !dbg !257
  %etag22 = call i64 @TokenKind.SlashEq(), !dbg !257
  %eq23 = icmp eq i64 %op21, %etag22, !dbg !257
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !257
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !257
  br i1 %cond25, label %then26, label %else27, !dbg !257

then26:                                           ; preds = %merge19
  %etag29 = call i64 @TokenKind.Slash(), !dbg !258
  ret i64 %etag29, !dbg !258

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !258

merge28:                                          ; preds = %else27
  %op30 = load i64, ptr %op, align 8, !dbg !258
  %etag31 = call i64 @TokenKind.PercentEq(), !dbg !258
  %eq32 = icmp eq i64 %op30, %etag31, !dbg !258
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !258
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !258
  br i1 %cond34, label %then35, label %else36, !dbg !258

then35:                                           ; preds = %merge28
  %etag38 = call i64 @TokenKind.Percent(), !dbg !259
  ret i64 %etag38, !dbg !259

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !259

merge37:                                          ; preds = %else36
  %op39 = load i64, ptr %op, align 8, !dbg !259
  %etag40 = call i64 @TokenKind.AmpEq(), !dbg !259
  %eq41 = icmp eq i64 %op39, %etag40, !dbg !259
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !259
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !259
  br i1 %cond43, label %then44, label %else45, !dbg !259

then44:                                           ; preds = %merge37
  %etag47 = call i64 @TokenKind.Amp(), !dbg !260
  ret i64 %etag47, !dbg !260

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !260

merge46:                                          ; preds = %else45
  %op48 = load i64, ptr %op, align 8, !dbg !260
  %etag49 = call i64 @TokenKind.PipeEq(), !dbg !260
  %eq50 = icmp eq i64 %op48, %etag49, !dbg !260
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !260
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !260
  br i1 %cond52, label %then53, label %else54, !dbg !260

then53:                                           ; preds = %merge46
  %etag56 = call i64 @TokenKind.Pipe(), !dbg !261
  ret i64 %etag56, !dbg !261

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !261

merge55:                                          ; preds = %else54
  %op57 = load i64, ptr %op, align 8, !dbg !261
  %etag58 = call i64 @TokenKind.CaretEq(), !dbg !261
  %eq59 = icmp eq i64 %op57, %etag58, !dbg !261
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !261
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !261
  br i1 %cond61, label %then62, label %else63, !dbg !261

then62:                                           ; preds = %merge55
  %etag65 = call i64 @TokenKind.Caret(), !dbg !262
  ret i64 %etag65, !dbg !262

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !262

merge64:                                          ; preds = %else63
  %op66 = load i64, ptr %op, align 8, !dbg !262
  %etag67 = call i64 @TokenKind.ShlEq(), !dbg !262
  %eq68 = icmp eq i64 %op66, %etag67, !dbg !262
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !262
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !262
  br i1 %cond70, label %then71, label %else72, !dbg !262

then71:                                           ; preds = %merge64
  %etag74 = call i64 @TokenKind.Shl(), !dbg !263
  ret i64 %etag74, !dbg !263

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !263

merge73:                                          ; preds = %else72
  %op75 = load i64, ptr %op, align 8, !dbg !263
  %etag76 = call i64 @TokenKind.ShrEq(), !dbg !263
  %eq77 = icmp eq i64 %op75, %etag76, !dbg !263
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !263
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !263
  br i1 %cond79, label %then80, label %else81, !dbg !263

then80:                                           ; preds = %merge73
  %etag83 = call i64 @TokenKind.Shr(), !dbg !264
  ret i64 %etag83, !dbg !264

else81:                                           ; preds = %merge73
  br label %merge82, !dbg !264

merge82:                                          ; preds = %else81
  %etag84 = call i64 @TokenKind.Plus(), !dbg !265
  ret i64 %etag84, !dbg !265
}

declare i64 @HirExpr.Binary(i64)

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @HirStmt.Return(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare i64 @ForStmt.__field_get_range(i64)

define i64 @Lowerer.lower_for_range(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !266 {
entry:
  %self = alloca ptr, align 8, !dbg !196
  store ptr %0, ptr %self, align 8, !dbg !196
  %r = alloca ptr, align 8, !dbg !196
  store ptr %1, ptr %r, align 8, !dbg !196
  %body = alloca ptr, align 8, !dbg !196
  store ptr %2, ptr %body, align 8, !dbg !196
  %pos = alloca i64, align 8, !dbg !196
  store i64 %3, ptr %pos, align 8, !dbg !196
  %self1 = load ptr, ptr %self, align 8, !dbg !284
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !284
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !284
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !284
  %scope_depth = alloca i64, align 8, !dbg !284
  store i64 %call, ptr %scope_depth, align 8, !dbg !284
    #dbg_declare(ptr %scope_depth, !268, !DIExpression(), !285)
  %self2 = load ptr, ptr %self, align 8, !dbg !286
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !286
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !286
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !286
  %iter_id = alloca i64, align 8, !dbg !286
  store i64 %call5, ptr %iter_id, align 8, !dbg !286
    #dbg_declare(ptr %iter_id, !269, !DIExpression(), !287)
  %self6 = load ptr, ptr %self, align 8, !dbg !288
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !288
  %r8 = load i64, ptr %r, align 8, !dbg !288
  %xm.ptr = inttoptr i64 %r8 to ptr, !dbg !288
  %fget = call i64 @ForRange.__field_get_start(ptr %xm.ptr), !dbg !288
  %call9 = call i64 @Lowerer.lower_expr(i64 %v.i647, i64 %fget), !dbg !288
  %start_expr = alloca i64, align 8, !dbg !288
  store i64 %call9, ptr %start_expr, align 8, !dbg !288
    #dbg_declare(ptr %start_expr, !270, !DIExpression(), !289)
  %self10 = load ptr, ptr %self, align 8, !dbg !290
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !290
  %r12 = load i64, ptr %r, align 8, !dbg !290
  %xm.ptr13 = inttoptr i64 %r12 to ptr, !dbg !290
  %fget14 = call i64 @ForRange.__field_get_end(ptr %xm.ptr13), !dbg !290
  %call15 = call i64 @Lowerer.lower_expr(i64 %v.i6411, i64 %fget14), !dbg !290
  %end_expr = alloca i64, align 8, !dbg !290
  store i64 %call15, ptr %end_expr, align 8, !dbg !290
    #dbg_declare(ptr %end_expr, !271, !DIExpression(), !291)
  %self16 = load ptr, ptr %self, align 8, !dbg !290
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !290
  %r18 = load i64, ptr %r, align 8, !dbg !290
  %xm.ptr19 = inttoptr i64 %r18 to ptr, !dbg !290
  %fget20 = call i64 @ForRange.__field_get_name(ptr %xm.ptr19), !dbg !290
  %a.ptr21 = inttoptr i64 %v.i6417 to ptr, !dbg !290
  %a.ptr22 = inttoptr i64 %fget20 to ptr, !dbg !290
  call void @Lowerer.register_binding(ptr %a.ptr21, ptr %a.ptr22, i64 %call5), !dbg !290
  %r23 = load i64, ptr %r, align 8, !dbg !292
  %xm.ptr24 = inttoptr i64 %r23 to ptr, !dbg !292
  %fget25 = call i64 @ForRange.__field_get_name(ptr %xm.ptr24), !dbg !292
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !292
  %r26 = load i64, ptr %r, align 8, !dbg !292
  %xm.ptr27 = inttoptr i64 %r26 to ptr, !dbg !292
  %fget28 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr27), !dbg !292
  %call29 = call i64 @hir_ident(i64 %fget25, i64 %call5, i64 %TYPE_I64, i64 %fget28), !dbg !292
  %iter_ref = alloca i64, align 8, !dbg !292
  store i64 %call29, ptr %iter_ref, align 8, !dbg !292
    #dbg_declare(ptr %iter_ref, !272, !DIExpression(), !293)
  %cmp_op = alloca i64, align 8, !dbg !294
  %etag = call i64 @TokenKind.Lt(), !dbg !294
  store i64 %etag, ptr %cmp_op, align 8, !dbg !294
    #dbg_declare(ptr %cmp_op, !273, !DIExpression(), !295)
  %r30 = load i64, ptr %r, align 8, !dbg !294
  %xm.ptr31 = inttoptr i64 %r30 to ptr, !dbg !294
  %fget32 = call i64 @ForRange.__field_get_inclusive(ptr %xm.ptr31), !dbg !294
  %cond = trunc i64 %fget32 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  %etag33 = call i64 @TokenKind.LtEq(), !dbg !296
  store i64 %etag33, ptr %cmp_op, align 8, !dbg !296
  br label %merge, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %etag33, %then ], [ 0, %else ], !dbg !296
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !297
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !297
  store i64 %call29, ptr %field, align 8, !dbg !297
  %cmp_op34 = load i64, ptr %cmp_op, align 8, !dbg !297
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !297
  store i64 %cmp_op34, ptr %field35, align 8, !dbg !297
  %r36 = load i64, ptr %r, align 8, !dbg !297
  %xm.ptr37 = inttoptr i64 %r36 to ptr, !dbg !297
  %fget38 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr37), !dbg !297
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !297
  store i64 %fget38, ptr %field39, align 8, !dbg !297
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !297
  store i64 %call15, ptr %field40, align 8, !dbg !297
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !297
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !297
  store i64 %TYPE_BOOL, ptr %field41, align 8, !dbg !297
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !297
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !297
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !297
  %cond42 = alloca i64, align 8, !dbg !297
  store i64 %enum.i64, ptr %cond42, align 8, !dbg !297
    #dbg_declare(ptr %cond42, !274, !DIExpression(), !298)
  %loop_stmts = alloca i64, align 8, !dbg !299
  %call43 = call i64 @List.new(), !dbg !299
  store i64 %call43, ptr %loop_stmts, align 8, !dbg !299
    #dbg_declare(ptr %loop_stmts, !275, !DIExpression(), !300)
  %body44 = load i64, ptr %body, align 8, !dbg !301
  %xm.ptr45 = inttoptr i64 %body44 to ptr, !dbg !301
  %fget46 = call i64 @Block.__field_get_stmts(ptr %xm.ptr45), !dbg !301
  %len = call i64 @List.len(i64 %fget46), !dbg !301
  %__iter_i = alloca i64, align 8, !dbg !301
  %s = alloca i64, align 8, !dbg !301
  store i64 0, ptr %__iter_i, align 8, !dbg !301
  br label %iter.cond, !dbg !301

iter.cond:                                        ; preds = %iter.inc, %merge
  %i = load i64, ptr %__iter_i, align 8, !dbg !301
  %cmp = icmp slt i64 %i, %len, !dbg !301
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !301

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !301
  %elem = call i64 @List.__index(i64 %fget46, i64 %i.cur), !dbg !301
  store i64 %elem, ptr %s, align 8, !dbg !301
  %loop_stmts47 = load i64, ptr %loop_stmts, align 8, !dbg !301
  %self48 = load ptr, ptr %self, align 8, !dbg !301
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !301
  %s50 = load i64, ptr %s, align 8, !dbg !301
  %a.ptr51 = inttoptr i64 %v.i6449 to ptr, !dbg !301
  %a.ptr52 = inttoptr i64 %s50 to ptr, !dbg !301
  %call53 = call ptr @Lowerer.lower_stmt(ptr %a.ptr51, ptr %a.ptr52), !dbg !301
  %r.nat = ptrtoint ptr %call53 to i64, !dbg !301
  %call54 = call i64 @List.push(i64 %loop_stmts47, i64 %r.nat), !dbg !301
  br label %iter.inc, !dbg !301

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !301
  %i.next = add i64 %i.inc, 1, !dbg !301
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !301
  br label %iter.cond, !dbg !301

iter.end:                                         ; preds = %iter.cond
  %r55 = load i64, ptr %r, align 8, !dbg !302
  %xm.ptr56 = inttoptr i64 %r55 to ptr, !dbg !302
  %fget57 = call i64 @ForRange.__field_get_name(ptr %xm.ptr56), !dbg !302
  %TYPE_I6458 = load i64, ptr @TYPE_I64, align 8, !dbg !302
  %r59 = load i64, ptr %r, align 8, !dbg !302
  %xm.ptr60 = inttoptr i64 %r59 to ptr, !dbg !302
  %fget61 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr60), !dbg !302
  %call62 = call i64 @hir_ident(i64 %fget57, i64 %call5, i64 %TYPE_I6458, i64 %fget61), !dbg !302
  %iter_read = alloca i64, align 8, !dbg !302
  store i64 %call62, ptr %iter_read, align 8, !dbg !302
    #dbg_declare(ptr %iter_read, !276, !DIExpression(), !303)
  %TYPE_I6463 = load i64, ptr @TYPE_I64, align 8, !dbg !304
  %r64 = load i64, ptr %r, align 8, !dbg !304
  %xm.ptr65 = inttoptr i64 %r64 to ptr, !dbg !304
  %fget66 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr65), !dbg !304
  %call67 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I6463, i64 %fget66), !dbg !304
  %one = alloca i64, align 8, !dbg !304
  store i64 %call67, ptr %one, align 8, !dbg !304
    #dbg_declare(ptr %one, !277, !DIExpression(), !305)
  %struct68 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !306
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 0, !dbg !306
  store i64 %call62, ptr %field69, align 8, !dbg !306
  %etag70 = call i64 @TokenKind.Plus(), !dbg !306
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 1, !dbg !306
  store i64 %etag70, ptr %field71, align 8, !dbg !306
  %r72 = load i64, ptr %r, align 8, !dbg !306
  %xm.ptr73 = inttoptr i64 %r72 to ptr, !dbg !306
  %fget74 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr73), !dbg !306
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 2, !dbg !306
  store i64 %fget74, ptr %field75, align 8, !dbg !306
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 3, !dbg !306
  store i64 %call67, ptr %field76, align 8, !dbg !306
  %TYPE_I6477 = load i64, ptr @TYPE_I64, align 8, !dbg !306
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct68, i32 0, i32 4, !dbg !306
  store i64 %TYPE_I6477, ptr %field78, align 8, !dbg !306
  %struct.i6479 = ptrtoint ptr %struct68 to i64, !dbg !306
  %enum.ptr80 = call ptr @HirExpr.Binary(i64 %struct.i6479), !dbg !306
  %enum.i6481 = ptrtoint ptr %enum.ptr80 to i64, !dbg !306
  %inc = alloca i64, align 8, !dbg !306
  store i64 %enum.i6481, ptr %inc, align 8, !dbg !306
    #dbg_declare(ptr %inc, !278, !DIExpression(), !307)
  %r82 = load i64, ptr %r, align 8, !dbg !308
  %xm.ptr83 = inttoptr i64 %r82 to ptr, !dbg !308
  %fget84 = call i64 @ForRange.__field_get_name(ptr %xm.ptr83), !dbg !308
  %TYPE_I6485 = load i64, ptr @TYPE_I64, align 8, !dbg !308
  %r86 = load i64, ptr %r, align 8, !dbg !308
  %xm.ptr87 = inttoptr i64 %r86 to ptr, !dbg !308
  %fget88 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr87), !dbg !308
  %call89 = call i64 @hir_ident(i64 %fget84, i64 %call5, i64 %TYPE_I6485, i64 %fget88), !dbg !308
  %iter_target = alloca i64, align 8, !dbg !308
  store i64 %call89, ptr %iter_target, align 8, !dbg !308
    #dbg_declare(ptr %iter_target, !279, !DIExpression(), !309)
  %loop_stmts90 = load i64, ptr %loop_stmts, align 8, !dbg !308
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !308
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !308
  store i64 %call89, ptr %field92, align 8, !dbg !308
  %r93 = load i64, ptr %r, align 8, !dbg !308
  %xm.ptr94 = inttoptr i64 %r93 to ptr, !dbg !308
  %fget95 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr94), !dbg !308
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !308
  store i64 %fget95, ptr %field96, align 8, !dbg !308
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !308
  store i64 %enum.i6481, ptr %field97, align 8, !dbg !308
  %struct.i6498 = ptrtoint ptr %struct91 to i64, !dbg !308
  %enum.ptr99 = call ptr @HirStmt.Assign(i64 %struct.i6498), !dbg !308
  %enum.i64100 = ptrtoint ptr %enum.ptr99 to i64, !dbg !308
  %call101 = call i64 @List.push(i64 %loop_stmts90, i64 %enum.i64100), !dbg !308
  %struct102 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !310
  %body103 = load i64, ptr %body, align 8, !dbg !310
  %xm.ptr104 = inttoptr i64 %body103 to ptr, !dbg !310
  %fget105 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr104), !dbg !310
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 0, !dbg !310
  store i64 %fget105, ptr %field106, align 8, !dbg !310
  %loop_stmts107 = load i64, ptr %loop_stmts, align 8, !dbg !310
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 1, !dbg !310
  store i64 %loop_stmts107, ptr %field108, align 8, !dbg !310
  %etag109 = call i64 @Option.None(), !dbg !310
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 2, !dbg !310
  store i64 %etag109, ptr %field110, align 8, !dbg !310
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !310
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct102, i32 0, i32 3, !dbg !310
  store i64 %TYPE_VOID, ptr %field111, align 8, !dbg !310
  %struct.i64112 = ptrtoint ptr %struct102 to i64, !dbg !310
  %loop_body = alloca i64, align 8, !dbg !310
  store i64 %struct.i64112, ptr %loop_body, align 8, !dbg !310
    #dbg_declare(ptr %loop_body, !280, !DIExpression(), !311)
  %struct113 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !312
  %pos114 = load i64, ptr %pos, align 8, !dbg !312
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 0, !dbg !312
  store i64 %pos114, ptr %field115, align 8, !dbg !312
  %tag = call i64 @Option.Some(), !dbg !312
  %shl = shl i64 %enum.i64, 8, !dbg !312
  %enum = or i64 %shl, %tag, !dbg !312
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 1, !dbg !312
  store i64 %enum, ptr %field116, align 8, !dbg !312
  %field117 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct113, i32 0, i32 2, !dbg !312
  store i64 %struct.i64112, ptr %field117, align 8, !dbg !312
  %struct.i64118 = ptrtoint ptr %struct113 to i64, !dbg !312
  %loop_stmt = alloca i64, align 8, !dbg !312
  store i64 %struct.i64118, ptr %loop_stmt, align 8, !dbg !312
    #dbg_declare(ptr %loop_stmt, !281, !DIExpression(), !313)
  %outer_stmts = alloca i64, align 8, !dbg !314
  %call119 = call i64 @List.new(), !dbg !314
  store i64 %call119, ptr %outer_stmts, align 8, !dbg !314
    #dbg_declare(ptr %outer_stmts, !282, !DIExpression(), !315)
  %outer_stmts120 = load i64, ptr %outer_stmts, align 8, !dbg !314
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !314
  %r122 = load i64, ptr %r, align 8, !dbg !314
  %xm.ptr123 = inttoptr i64 %r122 to ptr, !dbg !314
  %fget124 = call i64 @ForRange.__field_get_name(ptr %xm.ptr123), !dbg !314
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !314
  store i64 %fget124, ptr %field125, align 8, !dbg !314
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !314
  store i64 %call5, ptr %field126, align 8, !dbg !314
  %r127 = load i64, ptr %r, align 8, !dbg !314
  %xm.ptr128 = inttoptr i64 %r127 to ptr, !dbg !314
  %fget129 = call i64 @ForRange.__field_get_pos(ptr %xm.ptr128), !dbg !314
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !314
  store i64 %fget129, ptr %field130, align 8, !dbg !314
  %TYPE_I64131 = load i64, ptr @TYPE_I64, align 8, !dbg !314
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !314
  store i64 %TYPE_I64131, ptr %field132, align 8, !dbg !314
  %tag133 = call i64 @Option.Some(), !dbg !314
  %shl134 = shl i64 %call9, 8, !dbg !314
  %enum135 = or i64 %shl134, %tag133, !dbg !314
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 4, !dbg !314
  store i64 %enum135, ptr %field136, align 8, !dbg !314
  %struct.i64137 = ptrtoint ptr %struct121 to i64, !dbg !314
  %enum.ptr138 = call ptr @HirStmt.VarDecl(i64 %struct.i64137), !dbg !314
  %enum.i64139 = ptrtoint ptr %enum.ptr138 to i64, !dbg !314
  %call140 = call i64 @List.push(i64 %outer_stmts120, i64 %enum.i64139), !dbg !314
  %outer_stmts141 = load i64, ptr %outer_stmts, align 8, !dbg !314
  %enum.ptr142 = call ptr @HirStmt.Loop(i64 %struct.i64118), !dbg !314
  %enum.i64143 = ptrtoint ptr %enum.ptr142 to i64, !dbg !314
  %call144 = call i64 @List.push(i64 %outer_stmts141, i64 %enum.i64143), !dbg !314
  %struct145 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !316
  %pos146 = load i64, ptr %pos, align 8, !dbg !316
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 0, !dbg !316
  store i64 %pos146, ptr %field147, align 8, !dbg !316
  %outer_stmts148 = load i64, ptr %outer_stmts, align 8, !dbg !316
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 1, !dbg !316
  store i64 %outer_stmts148, ptr %field149, align 8, !dbg !316
  %etag150 = call i64 @Option.None(), !dbg !316
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 2, !dbg !316
  store i64 %etag150, ptr %field151, align 8, !dbg !316
  %TYPE_VOID152 = load i64, ptr @TYPE_VOID, align 8, !dbg !316
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 3, !dbg !316
  store i64 %TYPE_VOID152, ptr %field153, align 8, !dbg !316
  %struct.i64154 = ptrtoint ptr %struct145 to i64, !dbg !316
  %outer = alloca i64, align 8, !dbg !316
  store i64 %struct.i64154, ptr %outer, align 8, !dbg !316
    #dbg_declare(ptr %outer, !283, !DIExpression(), !317)
  %self155 = load ptr, ptr %self, align 8, !dbg !316
  %v.i64156 = ptrtoint ptr %self155 to i64, !dbg !316
  %a.ptr157 = inttoptr i64 %v.i64156 to ptr, !dbg !316
  call void @Lowerer.restore_scope(ptr %a.ptr157, i64 %call), !dbg !316
  %struct158 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !318
  %enum.ptr159 = call ptr @HirExpr.Block(i64 %struct.i64154), !dbg !318
  %enum.i64160 = ptrtoint ptr %enum.ptr159 to i64, !dbg !318
  %field161 = getelementptr inbounds nuw { i64 }, ptr %struct158, i32 0, i32 0, !dbg !318
  store i64 %enum.i64160, ptr %field161, align 8, !dbg !318
  %struct.i64162 = ptrtoint ptr %struct158 to i64, !dbg !318
  %enum.ptr163 = call ptr @HirStmt.Expr(i64 %struct.i64162), !dbg !318
  %enum.i64164 = ptrtoint ptr %enum.ptr163 to i64, !dbg !318
  ret i64 %enum.i64164, !dbg !318
}

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @ForStmt.__field_get_pos(i64)

declare i64 @ForStmt.__field_get_iter(i64)

define i64 @Lowerer.lower_for_iter(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !203 {
entry:
  %self = alloca ptr, align 8, !dbg !318
  store ptr %0, ptr %self, align 8, !dbg !318
  %it = alloca ptr, align 8, !dbg !318
  store ptr %1, ptr %it, align 8, !dbg !318
  %body = alloca ptr, align 8, !dbg !318
  store ptr %2, ptr %body, align 8, !dbg !318
  %pos = alloca i64, align 8, !dbg !318
  store i64 %3, ptr %pos, align 8, !dbg !318
  %self1 = load ptr, ptr %self, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !319
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !319
  %call = call i64 @Lowerer.save_scope(ptr %a.ptr), !dbg !319
  %scope_depth = alloca i64, align 8, !dbg !319
  store i64 %call, ptr %scope_depth, align 8, !dbg !319
    #dbg_declare(ptr %scope_depth, !205, !DIExpression(), !320)
  %self2 = load ptr, ptr %self, align 8, !dbg !321
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !321
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !321
  %call5 = call i64 @Lowerer.next_binding_id(ptr %a.ptr4), !dbg !321
  %counter_id = alloca i64, align 8, !dbg !321
  store i64 %call5, ptr %counter_id, align 8, !dbg !321
    #dbg_declare(ptr %counter_id, !206, !DIExpression(), !322)
  %self6 = load ptr, ptr %self, align 8, !dbg !323
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !323
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !323
  %call9 = call i64 @Lowerer.next_binding_id(ptr %a.ptr8), !dbg !323
  %item_id = alloca i64, align 8, !dbg !323
  store i64 %call9, ptr %item_id, align 8, !dbg !323
    #dbg_declare(ptr %item_id, !207, !DIExpression(), !324)
  %self10 = load ptr, ptr %self, align 8, !dbg !325
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !325
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !325
  %call13 = call i64 @Lowerer.next_binding_id(ptr %a.ptr12), !dbg !325
  %coll_id = alloca i64, align 8, !dbg !325
  store i64 %call13, ptr %coll_id, align 8, !dbg !325
    #dbg_declare(ptr %coll_id, !208, !DIExpression(), !326)
  %self14 = load ptr, ptr %self, align 8, !dbg !327
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !327
  %it16 = load i64, ptr %it, align 8, !dbg !327
  %xm.ptr = inttoptr i64 %it16 to ptr, !dbg !327
  %fget = call i64 @ForIter.__field_get_expr(ptr %xm.ptr), !dbg !327
  %call17 = call i64 @Lowerer.lower_expr(i64 %v.i6415, i64 %fget), !dbg !327
  %coll = alloca i64, align 8, !dbg !327
  store i64 %call17, ptr %coll, align 8, !dbg !327
    #dbg_declare(ptr %coll, !209, !DIExpression(), !328)
  %self18 = load ptr, ptr %self, align 8, !dbg !327
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !327
  %it20 = load i64, ptr %it, align 8, !dbg !327
  %xm.ptr21 = inttoptr i64 %it20 to ptr, !dbg !327
  %fget22 = call i64 @ForIter.__field_get_name(ptr %xm.ptr21), !dbg !327
  %a.ptr23 = inttoptr i64 %v.i6419 to ptr, !dbg !327
  %a.ptr24 = inttoptr i64 %fget22 to ptr, !dbg !327
  call void @Lowerer.register_binding(ptr %a.ptr23, ptr %a.ptr24, i64 %call9), !dbg !327
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !329
  %it25 = load i64, ptr %it, align 8, !dbg !329
  %xm.ptr26 = inttoptr i64 %it25 to ptr, !dbg !329
  %fget27 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr26), !dbg !329
  %call28 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64, i64 %fget27), !dbg !329
  %counter_ref = alloca i64, align 8, !dbg !329
  store i64 %call28, ptr %counter_ref, align 8, !dbg !329
    #dbg_declare(ptr %counter_ref, !210, !DIExpression(), !330)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !331
  %it29 = load i64, ptr %it, align 8, !dbg !331
  %xm.ptr30 = inttoptr i64 %it29 to ptr, !dbg !331
  %fget31 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr30), !dbg !331
  %call32 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call13, i64 %TYPE_VOID, i64 %fget31), !dbg !331
  %coll_for_len = alloca i64, align 8, !dbg !331
  store i64 %call32, ptr %coll_for_len, align 8, !dbg !331
    #dbg_declare(ptr %coll_for_len, !211, !DIExpression(), !332)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !333
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !333
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !333
  store i64 %call32, ptr %field, align 8, !dbg !333
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !333
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !333
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 2, !dbg !333
  store i64 0, ptr %field35, align 8, !dbg !333
  %it36 = load i64, ptr %it, align 8, !dbg !333
  %xm.ptr37 = inttoptr i64 %it36 to ptr, !dbg !333
  %fget38 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr37), !dbg !333
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 3, !dbg !333
  store i64 %fget38, ptr %field39, align 8, !dbg !333
  %TYPE_VOID40 = load i64, ptr @TYPE_VOID, align 8, !dbg !333
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct33, i32 0, i32 4, !dbg !333
  store i64 %TYPE_VOID40, ptr %field41, align 8, !dbg !333
  %struct.i64 = ptrtoint ptr %struct33 to i64, !dbg !333
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !333
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !333
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !333
  store i64 %enum.i64, ptr %field42, align 8, !dbg !333
  %it43 = load i64, ptr %it, align 8, !dbg !333
  %xm.ptr44 = inttoptr i64 %it43 to ptr, !dbg !333
  %fget45 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr44), !dbg !333
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !333
  store i64 %fget45, ptr %field46, align 8, !dbg !333
  %call47 = call i64 @List.new(), !dbg !333
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !333
  store i64 %call47, ptr %field48, align 8, !dbg !333
  %TYPE_I6449 = load i64, ptr @TYPE_I64, align 8, !dbg !333
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !333
  store i64 %TYPE_I6449, ptr %field50, align 8, !dbg !333
  %struct.i6451 = ptrtoint ptr %struct to i64, !dbg !333
  %enum.ptr52 = call ptr @HirExpr.Call(i64 %struct.i6451), !dbg !333
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !333
  %len_call = alloca i64, align 8, !dbg !333
  store i64 %enum.i6453, ptr %len_call, align 8, !dbg !333
    #dbg_declare(ptr %len_call, !212, !DIExpression(), !334)
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !335
  store i64 %call28, ptr %field55, align 8, !dbg !335
  %etag = call i64 @TokenKind.Lt(), !dbg !335
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !335
  store i64 %etag, ptr %field56, align 8, !dbg !335
  %it57 = load i64, ptr %it, align 8, !dbg !335
  %xm.ptr58 = inttoptr i64 %it57 to ptr, !dbg !335
  %fget59 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr58), !dbg !335
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 2, !dbg !335
  store i64 %fget59, ptr %field60, align 8, !dbg !335
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 3, !dbg !335
  store i64 %enum.i6453, ptr %field61, align 8, !dbg !335
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !335
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 4, !dbg !335
  store i64 %TYPE_BOOL, ptr %field62, align 8, !dbg !335
  %struct.i6463 = ptrtoint ptr %struct54 to i64, !dbg !335
  %enum.ptr64 = call ptr @HirExpr.Binary(i64 %struct.i6463), !dbg !335
  %enum.i6465 = ptrtoint ptr %enum.ptr64 to i64, !dbg !335
  %cond = alloca i64, align 8, !dbg !335
  store i64 %enum.i6465, ptr %cond, align 8, !dbg !335
    #dbg_declare(ptr %cond, !213, !DIExpression(), !336)
  %loop_stmts = alloca i64, align 8, !dbg !337
  %call66 = call i64 @List.new(), !dbg !337
  store i64 %call66, ptr %loop_stmts, align 8, !dbg !337
    #dbg_declare(ptr %loop_stmts, !214, !DIExpression(), !338)
  %TYPE_VOID67 = load i64, ptr @TYPE_VOID, align 8, !dbg !339
  %it68 = load i64, ptr %it, align 8, !dbg !339
  %xm.ptr69 = inttoptr i64 %it68 to ptr, !dbg !339
  %fget70 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr69), !dbg !339
  %call71 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call13, i64 %TYPE_VOID67, i64 %fget70), !dbg !339
  %coll_for_idx = alloca i64, align 8, !dbg !339
  store i64 %call71, ptr %coll_for_idx, align 8, !dbg !339
    #dbg_declare(ptr %coll_for_idx, !215, !DIExpression(), !340)
  %TYPE_I6472 = load i64, ptr @TYPE_I64, align 8, !dbg !341
  %it73 = load i64, ptr %it, align 8, !dbg !341
  %xm.ptr74 = inttoptr i64 %it73 to ptr, !dbg !341
  %fget75 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr74), !dbg !341
  %call76 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I6472, i64 %fget75), !dbg !341
  %counter_for_idx = alloca i64, align 8, !dbg !341
  store i64 %call76, ptr %counter_for_idx, align 8, !dbg !341
    #dbg_declare(ptr %counter_for_idx, !216, !DIExpression(), !342)
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !343
  store i64 %call71, ptr %field78, align 8, !dbg !343
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !343
  store i64 %call76, ptr %field79, align 8, !dbg !343
  %it80 = load i64, ptr %it, align 8, !dbg !343
  %xm.ptr81 = inttoptr i64 %it80 to ptr, !dbg !343
  %fget82 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr81), !dbg !343
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !343
  store i64 %fget82, ptr %field83, align 8, !dbg !343
  %TYPE_VOID84 = load i64, ptr @TYPE_VOID, align 8, !dbg !343
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !343
  store i64 %TYPE_VOID84, ptr %field85, align 8, !dbg !343
  %struct.i6486 = ptrtoint ptr %struct77 to i64, !dbg !343
  %enum.ptr87 = call ptr @HirExpr.Index(i64 %struct.i6486), !dbg !343
  %enum.i6488 = ptrtoint ptr %enum.ptr87 to i64, !dbg !343
  %indexed = alloca i64, align 8, !dbg !343
  store i64 %enum.i6488, ptr %indexed, align 8, !dbg !343
    #dbg_declare(ptr %indexed, !217, !DIExpression(), !344)
  %loop_stmts89 = load i64, ptr %loop_stmts, align 8, !dbg !343
  %struct90 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %it91 = load i64, ptr %it, align 8, !dbg !343
  %xm.ptr92 = inttoptr i64 %it91 to ptr, !dbg !343
  %fget93 = call i64 @ForIter.__field_get_name(ptr %xm.ptr92), !dbg !343
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 0, !dbg !343
  store i64 %fget93, ptr %field94, align 8, !dbg !343
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 1, !dbg !343
  store i64 %call9, ptr %field95, align 8, !dbg !343
  %it96 = load i64, ptr %it, align 8, !dbg !343
  %xm.ptr97 = inttoptr i64 %it96 to ptr, !dbg !343
  %fget98 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr97), !dbg !343
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 2, !dbg !343
  store i64 %fget98, ptr %field99, align 8, !dbg !343
  %TYPE_VOID100 = load i64, ptr @TYPE_VOID, align 8, !dbg !343
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 3, !dbg !343
  store i64 %TYPE_VOID100, ptr %field101, align 8, !dbg !343
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 4, !dbg !343
  store i64 %enum.i6488, ptr %field102, align 8, !dbg !343
  %struct.i64103 = ptrtoint ptr %struct90 to i64, !dbg !343
  %enum.ptr104 = call ptr @HirStmt.ConstDecl(i64 %struct.i64103), !dbg !343
  %enum.i64105 = ptrtoint ptr %enum.ptr104 to i64, !dbg !343
  %call106 = call i64 @List.push(i64 %loop_stmts89, i64 %enum.i64105), !dbg !343
  %body107 = load i64, ptr %body, align 8, !dbg !345
  %xm.ptr108 = inttoptr i64 %body107 to ptr, !dbg !345
  %fget109 = call i64 @Block.__field_get_stmts(ptr %xm.ptr108), !dbg !345
  %len = call i64 @List.len(i64 %fget109), !dbg !345
  %__iter_i = alloca i64, align 8, !dbg !345
  %s = alloca i64, align 8, !dbg !345
  store i64 0, ptr %__iter_i, align 8, !dbg !345
  br label %iter.cond, !dbg !345

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !345
  %cmp = icmp slt i64 %i, %len, !dbg !345
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !345

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !345
  %elem = call i64 @List.__index(i64 %fget109, i64 %i.cur), !dbg !345
  store i64 %elem, ptr %s, align 8, !dbg !345
  %loop_stmts110 = load i64, ptr %loop_stmts, align 8, !dbg !345
  %self111 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !345
  %s113 = load i64, ptr %s, align 8, !dbg !345
  %a.ptr114 = inttoptr i64 %v.i64112 to ptr, !dbg !345
  %a.ptr115 = inttoptr i64 %s113 to ptr, !dbg !345
  %call116 = call ptr @Lowerer.lower_stmt(ptr %a.ptr114, ptr %a.ptr115), !dbg !345
  %r.nat = ptrtoint ptr %call116 to i64, !dbg !345
  %call117 = call i64 @List.push(i64 %loop_stmts110, i64 %r.nat), !dbg !345
  br label %iter.inc, !dbg !345

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !345
  %i.next = add i64 %i.inc, 1, !dbg !345
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !345
  br label %iter.cond, !dbg !345

iter.end:                                         ; preds = %iter.cond
  %TYPE_I64118 = load i64, ptr @TYPE_I64, align 8, !dbg !346
  %it119 = load i64, ptr %it, align 8, !dbg !346
  %xm.ptr120 = inttoptr i64 %it119 to ptr, !dbg !346
  %fget121 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr120), !dbg !346
  %call122 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64118, i64 %fget121), !dbg !346
  %ctr_read = alloca i64, align 8, !dbg !346
  store i64 %call122, ptr %ctr_read, align 8, !dbg !346
    #dbg_declare(ptr %ctr_read, !218, !DIExpression(), !347)
  %TYPE_I64123 = load i64, ptr @TYPE_I64, align 8, !dbg !348
  %it124 = load i64, ptr %it, align 8, !dbg !348
  %xm.ptr125 = inttoptr i64 %it124 to ptr, !dbg !348
  %fget126 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr125), !dbg !348
  %call127 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I64123, i64 %fget126), !dbg !348
  %one = alloca i64, align 8, !dbg !348
  store i64 %call127, ptr %one, align 8, !dbg !348
    #dbg_declare(ptr %one, !219, !DIExpression(), !349)
  %struct128 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 0, !dbg !350
  store i64 %call122, ptr %field129, align 8, !dbg !350
  %etag130 = call i64 @TokenKind.Plus(), !dbg !350
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 1, !dbg !350
  store i64 %etag130, ptr %field131, align 8, !dbg !350
  %it132 = load i64, ptr %it, align 8, !dbg !350
  %xm.ptr133 = inttoptr i64 %it132 to ptr, !dbg !350
  %fget134 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr133), !dbg !350
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 2, !dbg !350
  store i64 %fget134, ptr %field135, align 8, !dbg !350
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 3, !dbg !350
  store i64 %call127, ptr %field136, align 8, !dbg !350
  %TYPE_I64137 = load i64, ptr @TYPE_I64, align 8, !dbg !350
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 4, !dbg !350
  store i64 %TYPE_I64137, ptr %field138, align 8, !dbg !350
  %struct.i64139 = ptrtoint ptr %struct128 to i64, !dbg !350
  %enum.ptr140 = call ptr @HirExpr.Binary(i64 %struct.i64139), !dbg !350
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !350
  %ctr_inc = alloca i64, align 8, !dbg !350
  store i64 %enum.i64141, ptr %ctr_inc, align 8, !dbg !350
    #dbg_declare(ptr %ctr_inc, !220, !DIExpression(), !351)
  %TYPE_I64142 = load i64, ptr @TYPE_I64, align 8, !dbg !352
  %it143 = load i64, ptr %it, align 8, !dbg !352
  %xm.ptr144 = inttoptr i64 %it143 to ptr, !dbg !352
  %fget145 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr144), !dbg !352
  %call146 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_I64142, i64 %fget145), !dbg !352
  %ctr_target = alloca i64, align 8, !dbg !352
  store i64 %call146, ptr %ctr_target, align 8, !dbg !352
    #dbg_declare(ptr %ctr_target, !221, !DIExpression(), !353)
  %loop_stmts147 = load i64, ptr %loop_stmts, align 8, !dbg !352
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %field149 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !352
  store i64 %call146, ptr %field149, align 8, !dbg !352
  %it150 = load i64, ptr %it, align 8, !dbg !352
  %xm.ptr151 = inttoptr i64 %it150 to ptr, !dbg !352
  %fget152 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr151), !dbg !352
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !352
  store i64 %fget152, ptr %field153, align 8, !dbg !352
  %field154 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !352
  store i64 %enum.i64141, ptr %field154, align 8, !dbg !352
  %struct.i64155 = ptrtoint ptr %struct148 to i64, !dbg !352
  %enum.ptr156 = call ptr @HirStmt.Assign(i64 %struct.i64155), !dbg !352
  %enum.i64157 = ptrtoint ptr %enum.ptr156 to i64, !dbg !352
  %call158 = call i64 @List.push(i64 %loop_stmts147, i64 %enum.i64157), !dbg !352
  %struct159 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !354
  %body160 = load i64, ptr %body, align 8, !dbg !354
  %xm.ptr161 = inttoptr i64 %body160 to ptr, !dbg !354
  %fget162 = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr161), !dbg !354
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 0, !dbg !354
  store i64 %fget162, ptr %field163, align 8, !dbg !354
  %loop_stmts164 = load i64, ptr %loop_stmts, align 8, !dbg !354
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 1, !dbg !354
  store i64 %loop_stmts164, ptr %field165, align 8, !dbg !354
  %etag166 = call i64 @Option.None(), !dbg !354
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 2, !dbg !354
  store i64 %etag166, ptr %field167, align 8, !dbg !354
  %TYPE_VOID168 = load i64, ptr @TYPE_VOID, align 8, !dbg !354
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct159, i32 0, i32 3, !dbg !354
  store i64 %TYPE_VOID168, ptr %field169, align 8, !dbg !354
  %struct.i64170 = ptrtoint ptr %struct159 to i64, !dbg !354
  %loop_body = alloca i64, align 8, !dbg !354
  store i64 %struct.i64170, ptr %loop_body, align 8, !dbg !354
    #dbg_declare(ptr %loop_body, !222, !DIExpression(), !355)
  %struct171 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %pos172 = load i64, ptr %pos, align 8, !dbg !356
  %field173 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 0, !dbg !356
  store i64 %pos172, ptr %field173, align 8, !dbg !356
  %tag = call i64 @Option.Some(), !dbg !356
  %shl = shl i64 %enum.i6465, 8, !dbg !356
  %enum = or i64 %shl, %tag, !dbg !356
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 1, !dbg !356
  store i64 %enum, ptr %field174, align 8, !dbg !356
  %field175 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 2, !dbg !356
  store i64 %struct.i64170, ptr %field175, align 8, !dbg !356
  %struct.i64176 = ptrtoint ptr %struct171 to i64, !dbg !356
  %loop_stmt = alloca i64, align 8, !dbg !356
  store i64 %struct.i64176, ptr %loop_stmt, align 8, !dbg !356
    #dbg_declare(ptr %loop_stmt, !223, !DIExpression(), !357)
  %outer_stmts = alloca i64, align 8, !dbg !358
  %call177 = call i64 @List.new(), !dbg !358
  store i64 %call177, ptr %outer_stmts, align 8, !dbg !358
    #dbg_declare(ptr %outer_stmts, !224, !DIExpression(), !359)
  %outer_stmts178 = load i64, ptr %outer_stmts, align 8, !dbg !358
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !358
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !358
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field180, align 8, !dbg !358
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !358
  store i64 %call13, ptr %field181, align 8, !dbg !358
  %it182 = load i64, ptr %it, align 8, !dbg !358
  %xm.ptr183 = inttoptr i64 %it182 to ptr, !dbg !358
  %fget184 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr183), !dbg !358
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 2, !dbg !358
  store i64 %fget184, ptr %field185, align 8, !dbg !358
  %TYPE_VOID186 = load i64, ptr @TYPE_VOID, align 8, !dbg !358
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 3, !dbg !358
  store i64 %TYPE_VOID186, ptr %field187, align 8, !dbg !358
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct179, i32 0, i32 4, !dbg !358
  store i64 %call17, ptr %field188, align 8, !dbg !358
  %struct.i64189 = ptrtoint ptr %struct179 to i64, !dbg !358
  %enum.ptr190 = call ptr @HirStmt.ConstDecl(i64 %struct.i64189), !dbg !358
  %enum.i64191 = ptrtoint ptr %enum.ptr190 to i64, !dbg !358
  %call192 = call i64 @List.push(i64 %outer_stmts178, i64 %enum.i64191), !dbg !358
  %TYPE_I64193 = load i64, ptr @TYPE_I64, align 8, !dbg !360
  %it194 = load i64, ptr %it, align 8, !dbg !360
  %xm.ptr195 = inttoptr i64 %it194 to ptr, !dbg !360
  %fget196 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr195), !dbg !360
  %call197 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64193, i64 %fget196), !dbg !360
  %zero = alloca i64, align 8, !dbg !360
  store i64 %call197, ptr %zero, align 8, !dbg !360
    #dbg_declare(ptr %zero, !225, !DIExpression(), !361)
  %outer_stmts198 = load i64, ptr %outer_stmts, align 8, !dbg !360
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !360
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !360
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field200, align 8, !dbg !360
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !360
  store i64 %call5, ptr %field201, align 8, !dbg !360
  %it202 = load i64, ptr %it, align 8, !dbg !360
  %xm.ptr203 = inttoptr i64 %it202 to ptr, !dbg !360
  %fget204 = call i64 @ForIter.__field_get_pos(ptr %xm.ptr203), !dbg !360
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 2, !dbg !360
  store i64 %fget204, ptr %field205, align 8, !dbg !360
  %TYPE_I64206 = load i64, ptr @TYPE_I64, align 8, !dbg !360
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 3, !dbg !360
  store i64 %TYPE_I64206, ptr %field207, align 8, !dbg !360
  %tag208 = call i64 @Option.Some(), !dbg !360
  %shl209 = shl i64 %call197, 8, !dbg !360
  %enum210 = or i64 %shl209, %tag208, !dbg !360
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct199, i32 0, i32 4, !dbg !360
  store i64 %enum210, ptr %field211, align 8, !dbg !360
  %struct.i64212 = ptrtoint ptr %struct199 to i64, !dbg !360
  %enum.ptr213 = call ptr @HirStmt.VarDecl(i64 %struct.i64212), !dbg !360
  %enum.i64214 = ptrtoint ptr %enum.ptr213 to i64, !dbg !360
  %call215 = call i64 @List.push(i64 %outer_stmts198, i64 %enum.i64214), !dbg !360
  %outer_stmts216 = load i64, ptr %outer_stmts, align 8, !dbg !360
  %enum.ptr217 = call ptr @HirStmt.Loop(i64 %struct.i64176), !dbg !360
  %enum.i64218 = ptrtoint ptr %enum.ptr217 to i64, !dbg !360
  %call219 = call i64 @List.push(i64 %outer_stmts216, i64 %enum.i64218), !dbg !360
  %struct220 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !362
  %pos221 = load i64, ptr %pos, align 8, !dbg !362
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 0, !dbg !362
  store i64 %pos221, ptr %field222, align 8, !dbg !362
  %outer_stmts223 = load i64, ptr %outer_stmts, align 8, !dbg !362
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 1, !dbg !362
  store i64 %outer_stmts223, ptr %field224, align 8, !dbg !362
  %etag225 = call i64 @Option.None(), !dbg !362
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 2, !dbg !362
  store i64 %etag225, ptr %field226, align 8, !dbg !362
  %TYPE_VOID227 = load i64, ptr @TYPE_VOID, align 8, !dbg !362
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct220, i32 0, i32 3, !dbg !362
  store i64 %TYPE_VOID227, ptr %field228, align 8, !dbg !362
  %struct.i64229 = ptrtoint ptr %struct220 to i64, !dbg !362
  %outer = alloca i64, align 8, !dbg !362
  store i64 %struct.i64229, ptr %outer, align 8, !dbg !362
    #dbg_declare(ptr %outer, !226, !DIExpression(), !363)
  %self230 = load ptr, ptr %self, align 8, !dbg !362
  %v.i64231 = ptrtoint ptr %self230 to i64, !dbg !362
  %a.ptr232 = inttoptr i64 %v.i64231 to ptr, !dbg !362
  call void @Lowerer.restore_scope(ptr %a.ptr232, i64 %call), !dbg !362
  %struct233 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !202
  %enum.ptr234 = call ptr @HirExpr.Block(i64 %struct.i64229), !dbg !202
  %enum.i64235 = ptrtoint ptr %enum.ptr234 to i64, !dbg !202
  %field236 = getelementptr inbounds nuw { i64 }, ptr %struct233, i32 0, i32 0, !dbg !202
  store i64 %enum.i64235, ptr %field236, align 8, !dbg !202
  %struct.i64237 = ptrtoint ptr %struct233 to i64, !dbg !202
  %enum.ptr238 = call ptr @HirStmt.Expr(i64 %struct.i64237), !dbg !202
  %enum.i64239 = ptrtoint ptr %enum.ptr238 to i64, !dbg !202
  ret i64 %enum.i64239, !dbg !202
}

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @HirStmt.Loop(i64)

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

declare i64 @HirExpr.Block(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @ForIter.__field_get_pos(i64)

declare i64 @HirExpr.Call(i64)

declare i64 @HirExpr.FieldAccess(i64)

declare i64 @HirExpr.Index(i64)

declare i64 @HirStmt.Break(i64)

declare i64 @BreakStmt.__field_get_pos(i64)

declare i64 @HirStmt.Continue(i64)

declare i64 @ContinueStmt.__field_get_pos(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @DeferStmt.__field_get_pos(i64)

declare i64 @HirStmt.Defer(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @ErrdeferStmt.__field_get_pos(i64)

declare i64 @HirStmt.Errdefer(i64)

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

define i64 @parse_int_literal(ptr %0) !dbg !364 {
entry:
  %s = alloca ptr, align 8, !dbg !265
  store ptr %0, ptr %s, align 8, !dbg !265
  %s1 = load ptr, ptr %s, align 8, !dbg !375
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !375
  %call = call i64 @len(i64 %v.i64), !dbg !375
  %len = alloca i64, align 8, !dbg !375
  store i64 %call, ptr %len, align 8, !dbg !375
    #dbg_declare(ptr %len, !366, !DIExpression(), !376)
  %eq = icmp eq i64 %call, 0, !dbg !375
  %eq.i64 = zext i1 %eq to i64, !dbg !375
  %cond = trunc i64 %eq.i64 to i1, !dbg !375
  br i1 %cond, label %then, label %else, !dbg !375

then:                                             ; preds = %entry
  ret i64 0, !dbg !377

else:                                             ; preds = %entry
  br label %merge, !dbg !377

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !378
  store i64 0, ptr %start, align 8, !dbg !378
    #dbg_declare(ptr %start, !367, !DIExpression(), !379)
  %negative = alloca i64, align 8, !dbg !380
  store i64 0, ptr %negative, align 8, !dbg !380
    #dbg_declare(ptr %negative, !368, !DIExpression(), !381)
  %s2 = load ptr, ptr %s, align 8, !dbg !380
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !380
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !380
  %eq4 = icmp eq i64 %chr, 45, !dbg !380
  %eq.i645 = zext i1 %eq4 to i64, !dbg !380
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !380
  br i1 %cond6, label %then7, label %else8, !dbg !380

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !382
  store i64 1, ptr %start, align 8, !dbg !383
  br label %merge9, !dbg !383

else8:                                            ; preds = %merge
  br label %merge9, !dbg !383

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !383
  %start10 = load i64, ptr %start, align 8, !dbg !383
  %sub = sub i64 %call, %start10, !dbg !383
  %ge = icmp sge i64 %sub, 2, !dbg !383
  %ge.i64 = zext i1 %ge to i64, !dbg !383
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !383
  br i1 %cond11, label %then12, label %else13, !dbg !383

then12:                                           ; preds = %merge9
  %s15 = load ptr, ptr %s, align 8, !dbg !383
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !383
  %start17 = load i64, ptr %start, align 8, !dbg !383
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %start17), !dbg !383
  %eq19 = icmp eq i64 %chr18, 48, !dbg !383
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !383
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !383
  br i1 %cond21, label %then22, label %else23, !dbg !383

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !384

merge14:                                          ; preds = %else13, %merge24
  %ifval74 = phi i64 [ %ifval73, %merge24 ], [ 0, %else13 ], !dbg !384
  %result = alloca i64, align 8, !dbg !385
  store i64 0, ptr %result, align 8, !dbg !385
    #dbg_declare(ptr %result, !372, !DIExpression(), !386)
  %i = alloca i64, align 8, !dbg !387
  %start75 = load i64, ptr %start, align 8, !dbg !387
  store i64 %start75, ptr %i, align 8, !dbg !387
    #dbg_declare(ptr %i, !373, !DIExpression(), !388)
  br label %while.cond, !dbg !389

then22:                                           ; preds = %then12
  %s25 = load ptr, ptr %s, align 8, !dbg !390
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !390
  %start27 = load i64, ptr %start, align 8, !dbg !390
  %add = add i64 %start27, 1, !dbg !390
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %add), !dbg !390
  %second = alloca i64, align 8, !dbg !390
  store i64 %chr28, ptr %second, align 8, !dbg !390
    #dbg_declare(ptr %second, !369, !DIExpression(), !391)
  %eq29 = icmp eq i64 %chr28, 120, !dbg !390
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !390
  %or.l = trunc i64 %eq.i6430 to i1, !dbg !390
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !390

else23:                                           ; preds = %then12
  br label %merge24, !dbg !384

merge24:                                          ; preds = %else23, %merge59
  %ifval73 = phi i64 [ 0, %merge59 ], [ 0, %else23 ], !dbg !384
  br label %merge14, !dbg !384

or.rhs:                                           ; preds = %then22
  %eq31 = icmp eq i64 %chr28, 88, !dbg !390
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !390
  br label %or.merge, !dbg !390

or.merge:                                         ; preds = %or.rhs, %then22
  %or = phi i64 [ 1, %then22 ], [ %eq.i6432, %or.rhs ], !dbg !390
  %cond33 = trunc i64 %or to i1, !dbg !390
  br i1 %cond33, label %then34, label %else35, !dbg !390

then34:                                           ; preds = %or.merge
  %s37 = load ptr, ptr %s, align 8, !dbg !392
  %v.i6438 = ptrtoint ptr %s37 to i64, !dbg !392
  %start39 = load i64, ptr %start, align 8, !dbg !392
  %add40 = add i64 %start39, 2, !dbg !392
  %a.ptr = inttoptr i64 %v.i6438 to ptr, !dbg !392
  %call41 = call i64 @parse_hex(ptr %a.ptr, i64 %add40), !dbg !392
  %val = alloca i64, align 8, !dbg !392
  store i64 %call41, ptr %val, align 8, !dbg !392
    #dbg_declare(ptr %val, !370, !DIExpression(), !393)
  %negative42 = load i64, ptr %negative, align 8, !dbg !392
  %cond43 = trunc i64 %negative42 to i1, !dbg !392
  br i1 %cond43, label %then44, label %else45, !dbg !392

else35:                                           ; preds = %or.merge
  br label %merge36, !dbg !394

merge36:                                          ; preds = %else35
  %eq48 = icmp eq i64 %chr28, 98, !dbg !394
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !394
  %or.l50 = trunc i64 %eq.i6449 to i1, !dbg !394
  br i1 %or.l50, label %or.merge52, label %or.rhs51, !dbg !394

then44:                                           ; preds = %then34
  %sub47 = sub i64 0, %call41, !dbg !395
  ret i64 %sub47, !dbg !395

else45:                                           ; preds = %then34
  br label %merge46, !dbg !395

merge46:                                          ; preds = %else45
  ret i64 %call41, !dbg !394

or.rhs51:                                         ; preds = %merge36
  %eq53 = icmp eq i64 %chr28, 66, !dbg !394
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !394
  br label %or.merge52, !dbg !394

or.merge52:                                       ; preds = %or.rhs51, %merge36
  %or55 = phi i64 [ 1, %merge36 ], [ %eq.i6454, %or.rhs51 ], !dbg !394
  %cond56 = trunc i64 %or55 to i1, !dbg !394
  br i1 %cond56, label %then57, label %else58, !dbg !394

then57:                                           ; preds = %or.merge52
  %s60 = load ptr, ptr %s, align 8, !dbg !396
  %v.i6461 = ptrtoint ptr %s60 to i64, !dbg !396
  %start62 = load i64, ptr %start, align 8, !dbg !396
  %add63 = add i64 %start62, 2, !dbg !396
  %a.ptr64 = inttoptr i64 %v.i6461 to ptr, !dbg !396
  %call65 = call i64 @parse_bin(ptr %a.ptr64, i64 %add63), !dbg !396
  %val66 = alloca i64, align 8, !dbg !396
  store i64 %call65, ptr %val66, align 8, !dbg !396
    #dbg_declare(ptr %val66, !371, !DIExpression(), !397)
  %negative67 = load i64, ptr %negative, align 8, !dbg !396
  %cond68 = trunc i64 %negative67 to i1, !dbg !396
  br i1 %cond68, label %then69, label %else70, !dbg !396

else58:                                           ; preds = %or.merge52
  br label %merge59, !dbg !384

merge59:                                          ; preds = %else58
  br label %merge24, !dbg !384

then69:                                           ; preds = %then57
  %sub72 = sub i64 0, %call65, !dbg !398
  ret i64 %sub72, !dbg !398

else70:                                           ; preds = %then57
  br label %merge71, !dbg !398

merge71:                                          ; preds = %else70
  ret i64 %call65, !dbg !384

while.cond:                                       ; preds = %merge87, %merge14
  %i76 = load i64, ptr %i, align 8, !dbg !389
  %lt = icmp slt i64 %i76, %call, !dbg !389
  %lt.i64 = zext i1 %lt to i64, !dbg !389
  %cond77 = trunc i64 %lt.i64 to i1, !dbg !389
  br i1 %cond77, label %while.body, label %while.end, !dbg !389

while.body:                                       ; preds = %while.cond
  %s78 = load ptr, ptr %s, align 8, !dbg !399
  %v.i6479 = ptrtoint ptr %s78 to i64, !dbg !399
  %i80 = load i64, ptr %i, align 8, !dbg !399
  %chr81 = call i64 @byte_at(i64 %v.i6479, i64 %i80), !dbg !399
  %ch = alloca i64, align 8, !dbg !399
  store i64 %chr81, ptr %ch, align 8, !dbg !399
    #dbg_declare(ptr %ch, !374, !DIExpression(), !400)
  %eq82 = icmp eq i64 %chr81, 95, !dbg !399
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !399
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !399
  br i1 %cond84, label %then85, label %else86, !dbg !399

while.end:                                        ; preds = %while.cond
  %negative101 = load i64, ptr %negative, align 8, !dbg !401
  %cond102 = trunc i64 %negative101 to i1, !dbg !401
  br i1 %cond102, label %then103, label %else104, !dbg !401

then85:                                           ; preds = %while.body
  br label %merge87, !dbg !399

else86:                                           ; preds = %while.body
  %ge88 = icmp sge i64 %chr81, 48, !dbg !399
  %ge.i6489 = zext i1 %ge88 to i64, !dbg !399
  %and.l = trunc i64 %ge.i6489 to i1, !dbg !399
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !399

merge87:                                          ; preds = %merge93, %then85
  %ifval98 = phi i64 [ 0, %then85 ], [ %ifval97, %merge93 ], !dbg !402
  %i99 = load i64, ptr %i, align 8, !dbg !401
  %add100 = add i64 %i99, 1, !dbg !401
  store i64 %add100, ptr %i, align 8, !dbg !401
  br label %while.cond, !dbg !401

and.rhs:                                          ; preds = %else86
  %le = icmp sle i64 %chr81, 57, !dbg !399
  %le.i64 = zext i1 %le to i64, !dbg !399
  %and.r = trunc i64 %le.i64 to i1, !dbg !399
  br label %and.merge, !dbg !399

and.merge:                                        ; preds = %and.rhs, %else86
  %and = phi i64 [ 0, %else86 ], [ %le.i64, %and.rhs ], !dbg !399
  %cond90 = trunc i64 %and to i1, !dbg !399
  br i1 %cond90, label %then91, label %else92, !dbg !399

then91:                                           ; preds = %and.merge
  %result94 = load i64, ptr %result, align 8, !dbg !402
  %mul = mul i64 %result94, 10, !dbg !402
  %sub95 = sub i64 %chr81, 48, !dbg !402
  %add96 = add i64 %mul, %sub95, !dbg !402
  store i64 %add96, ptr %result, align 8, !dbg !402
  br label %merge93, !dbg !402

else92:                                           ; preds = %and.merge
  br label %merge93, !dbg !402

merge93:                                          ; preds = %else92, %then91
  %ifval97 = phi i64 [ %add96, %then91 ], [ 0, %else92 ], !dbg !402
  br label %merge87, !dbg !402

then103:                                          ; preds = %while.end
  %result106 = load i64, ptr %result, align 8, !dbg !403
  %sub107 = sub i64 0, %result106, !dbg !403
  ret i64 %sub107, !dbg !403

else104:                                          ; preds = %while.end
  br label %merge105, !dbg !403

merge105:                                         ; preds = %else104
  %result108 = load i64, ptr %result, align 8, !dbg !404
  ret i64 %result108, !dbg !404
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @parse_hex(ptr %0, i64 %1) !dbg !405 {
entry:
  %s = alloca ptr, align 8, !dbg !404
  store ptr %0, ptr %s, align 8, !dbg !404
  %start = alloca i64, align 8, !dbg !404
  store i64 %1, ptr %start, align 8, !dbg !404
  %result = alloca i64, align 8, !dbg !410
  store i64 0, ptr %result, align 8, !dbg !410
    #dbg_declare(ptr %result, !407, !DIExpression(), !411)
  %i = alloca i64, align 8, !dbg !412
  %start1 = load i64, ptr %start, align 8, !dbg !412
  store i64 %start1, ptr %i, align 8, !dbg !412
    #dbg_declare(ptr %i, !408, !DIExpression(), !413)
  br label %while.cond, !dbg !414

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !414
  %s3 = load ptr, ptr %s, align 8, !dbg !414
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !414
  %call = call i64 @len(i64 %v.i64), !dbg !414
  %lt = icmp slt i64 %i2, %call, !dbg !414
  %lt.i64 = zext i1 %lt to i64, !dbg !414
  %cond = trunc i64 %lt.i64 to i1, !dbg !414
  br i1 %cond, label %while.body, label %while.end, !dbg !414

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !415
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !415
  %i6 = load i64, ptr %i, align 8, !dbg !415
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !415
  %c = alloca i64, align 8, !dbg !415
  store i64 %chr, ptr %c, align 8, !dbg !415
    #dbg_declare(ptr %c, !409, !DIExpression(), !416)
  %eq = icmp eq i64 %chr, 95, !dbg !415
  %eq.i64 = zext i1 %eq to i64, !dbg !415
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !415
  br i1 %cond7, label %then, label %else, !dbg !415

while.end:                                        ; preds = %while.cond
  %result52 = load i64, ptr %result, align 8, !dbg !417
  ret i64 %result52, !dbg !417

then:                                             ; preds = %while.body
  br label %merge, !dbg !415

else:                                             ; preds = %while.body
  %ge = icmp sge i64 %chr, 48, !dbg !415
  %ge.i64 = zext i1 %ge to i64, !dbg !415
  %and.l = trunc i64 %ge.i64 to i1, !dbg !415
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !415

merge:                                            ; preds = %merge43, %then
  %ifval49 = phi i64 [ 0, %then ], [ %ifval48, %merge43 ], !dbg !418
  %i50 = load i64, ptr %i, align 8, !dbg !419
  %add51 = add i64 %i50, 1, !dbg !419
  store i64 %add51, ptr %i, align 8, !dbg !419
  br label %while.cond, !dbg !419

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !415
  %le.i64 = zext i1 %le to i64, !dbg !415
  %and.r = trunc i64 %le.i64 to i1, !dbg !415
  br label %and.merge, !dbg !415

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !415
  %cond8 = trunc i64 %and to i1, !dbg !415
  br i1 %cond8, label %then9, label %else10, !dbg !415

then9:                                            ; preds = %and.merge
  %result12 = load i64, ptr %result, align 8, !dbg !420
  %mul = mul i64 %result12, 16, !dbg !420
  %sub = sub i64 %chr, 48, !dbg !420
  %add = add i64 %mul, %sub, !dbg !420
  store i64 %add, ptr %result, align 8, !dbg !420
  br label %merge11, !dbg !420

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !420

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !420
  %ge13 = icmp sge i64 %chr, 97, !dbg !420
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !420
  %and.l15 = trunc i64 %ge.i6414 to i1, !dbg !420
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !420

and.rhs16:                                        ; preds = %merge11
  %le18 = icmp sle i64 %chr, 102, !dbg !420
  %le.i6419 = zext i1 %le18 to i64, !dbg !420
  %and.r20 = trunc i64 %le.i6419 to i1, !dbg !420
  br label %and.merge17, !dbg !420

and.merge17:                                      ; preds = %and.rhs16, %merge11
  %and21 = phi i64 [ 0, %merge11 ], [ %le.i6419, %and.rhs16 ], !dbg !420
  %cond22 = trunc i64 %and21 to i1, !dbg !420
  br i1 %cond22, label %then23, label %else24, !dbg !420

then23:                                           ; preds = %and.merge17
  %result26 = load i64, ptr %result, align 8, !dbg !421
  %mul27 = mul i64 %result26, 16, !dbg !421
  %sub28 = sub i64 %chr, 87, !dbg !421
  %add29 = add i64 %mul27, %sub28, !dbg !421
  store i64 %add29, ptr %result, align 8, !dbg !421
  br label %merge25, !dbg !421

else24:                                           ; preds = %and.merge17
  br label %merge25, !dbg !421

merge25:                                          ; preds = %else24, %then23
  %ifval30 = phi i64 [ %add29, %then23 ], [ 0, %else24 ], !dbg !421
  %ge31 = icmp sge i64 %chr, 65, !dbg !421
  %ge.i6432 = zext i1 %ge31 to i64, !dbg !421
  %and.l33 = trunc i64 %ge.i6432 to i1, !dbg !421
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !421

and.rhs34:                                        ; preds = %merge25
  %le36 = icmp sle i64 %chr, 70, !dbg !421
  %le.i6437 = zext i1 %le36 to i64, !dbg !421
  %and.r38 = trunc i64 %le.i6437 to i1, !dbg !421
  br label %and.merge35, !dbg !421

and.merge35:                                      ; preds = %and.rhs34, %merge25
  %and39 = phi i64 [ 0, %merge25 ], [ %le.i6437, %and.rhs34 ], !dbg !421
  %cond40 = trunc i64 %and39 to i1, !dbg !421
  br i1 %cond40, label %then41, label %else42, !dbg !421

then41:                                           ; preds = %and.merge35
  %result44 = load i64, ptr %result, align 8, !dbg !418
  %mul45 = mul i64 %result44, 16, !dbg !418
  %sub46 = sub i64 %chr, 55, !dbg !418
  %add47 = add i64 %mul45, %sub46, !dbg !418
  store i64 %add47, ptr %result, align 8, !dbg !418
  br label %merge43, !dbg !418

else42:                                           ; preds = %and.merge35
  br label %merge43, !dbg !418

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %add47, %then41 ], [ 0, %else42 ], !dbg !418
  br label %merge, !dbg !418
}

define internal i64 @parse_bin(ptr %0, i64 %1) !dbg !422 {
entry:
  %s = alloca ptr, align 8, !dbg !417
  store ptr %0, ptr %s, align 8, !dbg !417
  %start = alloca i64, align 8, !dbg !417
  store i64 %1, ptr %start, align 8, !dbg !417
  %result = alloca i64, align 8, !dbg !427
  store i64 0, ptr %result, align 8, !dbg !427
    #dbg_declare(ptr %result, !424, !DIExpression(), !428)
  %i = alloca i64, align 8, !dbg !429
  %start1 = load i64, ptr %start, align 8, !dbg !429
  store i64 %start1, ptr %i, align 8, !dbg !429
    #dbg_declare(ptr %i, !425, !DIExpression(), !430)
  br label %while.cond, !dbg !431

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !431
  %s3 = load ptr, ptr %s, align 8, !dbg !431
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !431
  %call = call i64 @len(i64 %v.i64), !dbg !431
  %lt = icmp slt i64 %i2, %call, !dbg !431
  %lt.i64 = zext i1 %lt to i64, !dbg !431
  %cond = trunc i64 %lt.i64 to i1, !dbg !431
  br i1 %cond, label %while.body, label %while.end, !dbg !431

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !432
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !432
  %i6 = load i64, ptr %i, align 8, !dbg !432
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !432
  %c = alloca i64, align 8, !dbg !432
  store i64 %chr, ptr %c, align 8, !dbg !432
    #dbg_declare(ptr %c, !426, !DIExpression(), !433)
  %eq = icmp eq i64 %chr, 95, !dbg !432
  %eq.i64 = zext i1 %eq to i64, !dbg !432
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !432
  br i1 %cond7, label %then, label %else, !dbg !432

while.end:                                        ; preds = %while.cond
  %result27 = load i64, ptr %result, align 8, !dbg !434
  ret i64 %result27, !dbg !434

then:                                             ; preds = %while.body
  br label %merge, !dbg !432

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 48, !dbg !432
  %eq.i649 = zext i1 %eq8 to i64, !dbg !432
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !432
  br i1 %cond10, label %then11, label %else12, !dbg !432

merge:                                            ; preds = %merge20, %then
  %ifval24 = phi i64 [ 0, %then ], [ %ifval23, %merge20 ], !dbg !435
  %i25 = load i64, ptr %i, align 8, !dbg !436
  %add26 = add i64 %i25, 1, !dbg !436
  store i64 %add26, ptr %i, align 8, !dbg !436
  br label %while.cond, !dbg !436

then11:                                           ; preds = %else
  %result14 = load i64, ptr %result, align 8, !dbg !437
  %mul = mul i64 %result14, 2, !dbg !437
  store i64 %mul, ptr %result, align 8, !dbg !437
  br label %merge13, !dbg !437

else12:                                           ; preds = %else
  br label %merge13, !dbg !437

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %mul, %then11 ], [ 0, %else12 ], !dbg !437
  %eq15 = icmp eq i64 %chr, 49, !dbg !437
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !437
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !437
  br i1 %cond17, label %then18, label %else19, !dbg !437

then18:                                           ; preds = %merge13
  %result21 = load i64, ptr %result, align 8, !dbg !435
  %mul22 = mul i64 %result21, 2, !dbg !435
  %add = add i64 %mul22, 1, !dbg !435
  store i64 %add, ptr %result, align 8, !dbg !435
  br label %merge20, !dbg !435

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !435

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %add, %then18 ], [ 0, %else19 ], !dbg !435
  br label %merge, !dbg !435
}

define double @parse_float_literal(ptr %0) !dbg !438 {
entry:
  %s = alloca ptr, align 8, !dbg !434
  store ptr %0, ptr %s, align 8, !dbg !434
  %s1 = load ptr, ptr %s, align 8, !dbg !450
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !450
  %call = call i64 @len(i64 %v.i64), !dbg !450
  %len = alloca i64, align 8, !dbg !450
  store i64 %call, ptr %len, align 8, !dbg !450
    #dbg_declare(ptr %len, !440, !DIExpression(), !451)
  %eq = icmp eq i64 %call, 0, !dbg !450
  %eq.i64 = zext i1 %eq to i64, !dbg !450
  %cond = trunc i64 %eq.i64 to i1, !dbg !450
  br i1 %cond, label %then, label %else, !dbg !450

then:                                             ; preds = %entry
  ret double 0.000000e+00, !dbg !452

else:                                             ; preds = %entry
  br label %merge, !dbg !452

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !453
  store i64 0, ptr %start, align 8, !dbg !453
    #dbg_declare(ptr %start, !441, !DIExpression(), !454)
  %negative = alloca i64, align 8, !dbg !455
  store i64 0, ptr %negative, align 8, !dbg !455
    #dbg_declare(ptr %negative, !442, !DIExpression(), !456)
  %s2 = load ptr, ptr %s, align 8, !dbg !455
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !455
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !455
  %eq4 = icmp eq i64 %chr, 45, !dbg !455
  %eq.i645 = zext i1 %eq4 to i64, !dbg !455
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !455
  br i1 %cond6, label %then7, label %else8, !dbg !455

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !457
  store i64 1, ptr %start, align 8, !dbg !458
  br label %merge9, !dbg !458

else8:                                            ; preds = %merge
  br label %merge9, !dbg !458

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !458
  %int_part = alloca i64, align 8, !dbg !459
  store i64 0, ptr %int_part, align 8, !dbg !459
    #dbg_declare(ptr %int_part, !443, !DIExpression(), !460)
  %i = alloca i64, align 8, !dbg !461
  %start10 = load i64, ptr %start, align 8, !dbg !461
  store i64 %start10, ptr %i, align 8, !dbg !461
    #dbg_declare(ptr %i, !444, !DIExpression(), !462)
  br label %while.cond, !dbg !463

while.cond:                                       ; preds = %merge30, %merge9
  %i11 = load i64, ptr %i, align 8, !dbg !463
  %lt = icmp slt i64 %i11, %call, !dbg !463
  %lt.i64 = zext i1 %lt to i64, !dbg !463
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !463
  br i1 %cond12, label %while.body, label %while.end, !dbg !463

while.body:                                       ; preds = %while.cond
  %s13 = load ptr, ptr %s, align 8, !dbg !464
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !464
  %i15 = load i64, ptr %i, align 8, !dbg !464
  %chr16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !464
  %ch = alloca i64, align 8, !dbg !464
  store i64 %chr16, ptr %ch, align 8, !dbg !464
    #dbg_declare(ptr %ch, !445, !DIExpression(), !465)
  %eq17 = icmp eq i64 %chr16, 46, !dbg !464
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !464
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !464
  br i1 %cond19, label %then20, label %else21, !dbg !464

while.end:                                        ; preds = %then20, %while.cond
  %frac_part = alloca i64, align 8, !dbg !466
  store i64 0, ptr %frac_part, align 8, !dbg !466
    #dbg_declare(ptr %frac_part, !446, !DIExpression(), !467)
  %frac_div = alloca i64, align 8, !dbg !468
  store i64 4621819117588971520, ptr %frac_div, align 8, !dbg !468
    #dbg_declare(ptr %frac_div, !447, !DIExpression(), !469)
  br label %while.cond42, !dbg !470

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !471
  %add = add i64 %i23, 1, !dbg !471
  store i64 %add, ptr %i, align 8, !dbg !471
  br label %while.end, !dbg !472

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !472

merge22:                                          ; preds = %else21, %post.break
  %ifval24 = phi i64 [ 0, %post.break ], [ 0, %else21 ], !dbg !472
  %eq25 = icmp eq i64 %chr16, 95, !dbg !472
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !472
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !472
  br i1 %cond27, label %then28, label %else29, !dbg !472

post.break:                                       ; No predecessors!
  br label %merge22, !dbg !472

then28:                                           ; preds = %merge22
  br label %merge30, !dbg !472

else29:                                           ; preds = %merge22
  %ge = icmp sge i64 %chr16, 48, !dbg !472
  %ge.i64 = zext i1 %ge to i64, !dbg !472
  %and.l = trunc i64 %ge.i64 to i1, !dbg !472
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !472

merge30:                                          ; preds = %merge34, %then28
  %ifval39 = phi i64 [ 0, %then28 ], [ %ifval38, %merge34 ], !dbg !473
  %i40 = load i64, ptr %i, align 8, !dbg !474
  %add41 = add i64 %i40, 1, !dbg !474
  store i64 %add41, ptr %i, align 8, !dbg !474
  br label %while.cond, !dbg !474

and.rhs:                                          ; preds = %else29
  %le = icmp sle i64 %chr16, 57, !dbg !472
  %le.i64 = zext i1 %le to i64, !dbg !472
  %and.r = trunc i64 %le.i64 to i1, !dbg !472
  br label %and.merge, !dbg !472

and.merge:                                        ; preds = %and.rhs, %else29
  %and = phi i64 [ 0, %else29 ], [ %le.i64, %and.rhs ], !dbg !472
  %cond31 = trunc i64 %and to i1, !dbg !472
  br i1 %cond31, label %then32, label %else33, !dbg !472

then32:                                           ; preds = %and.merge
  %int_part35 = load i64, ptr %int_part, align 8, !dbg !473
  %fl = bitcast i64 %int_part35 to double, !dbg !473
  %fmul = fmul double %fl, 1.000000e+01, !dbg !473
  %f.i64 = bitcast double %fmul to i64, !dbg !473
  %sub = sub i64 %chr16, 48, !dbg !473
  %fl36 = bitcast i64 %f.i64 to double, !dbg !473
  %fr = bitcast i64 %sub to double, !dbg !473
  %fadd = fadd double %fl36, %fr, !dbg !473
  %f.i6437 = bitcast double %fadd to i64, !dbg !473
  store i64 %f.i6437, ptr %int_part, align 8, !dbg !473
  br label %merge34, !dbg !473

else33:                                           ; preds = %and.merge
  br label %merge34, !dbg !473

merge34:                                          ; preds = %else33, %then32
  %ifval38 = phi i64 [ %f.i6437, %then32 ], [ 0, %else33 ], !dbg !473
  br label %merge30, !dbg !473

while.cond42:                                     ; preds = %merge59, %while.end
  %i45 = load i64, ptr %i, align 8, !dbg !470
  %lt46 = icmp slt i64 %i45, %call, !dbg !470
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !470
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !470
  br i1 %cond48, label %while.body43, label %while.end44, !dbg !470

while.body43:                                     ; preds = %while.cond42
  %s49 = load ptr, ptr %s, align 8, !dbg !475
  %v.i6450 = ptrtoint ptr %s49 to i64, !dbg !475
  %i51 = load i64, ptr %i, align 8, !dbg !475
  %chr52 = call i64 @byte_at(i64 %v.i6450, i64 %i51), !dbg !475
  %ch53 = alloca i64, align 8, !dbg !475
  store i64 %chr52, ptr %ch53, align 8, !dbg !475
    #dbg_declare(ptr %ch53, !448, !DIExpression(), !476)
  %eq54 = icmp eq i64 %chr52, 95, !dbg !475
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !475
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !475
  br i1 %cond56, label %then57, label %else58, !dbg !475

while.end44:                                      ; preds = %while.cond42
  %result = alloca i64, align 8, !dbg !477
  %int_part91 = load i64, ptr %int_part, align 8, !dbg !477
  %frac_part92 = load i64, ptr %frac_part, align 8, !dbg !477
  %fl93 = bitcast i64 %int_part91 to double, !dbg !477
  %fr94 = bitcast i64 %frac_part92 to double, !dbg !477
  %fadd95 = fadd double %fl93, %fr94, !dbg !477
  %f.i6496 = bitcast double %fadd95 to i64, !dbg !477
  store i64 %f.i6496, ptr %result, align 8, !dbg !477
    #dbg_declare(ptr %result, !449, !DIExpression(), !478)
  %negative97 = load i64, ptr %negative, align 8, !dbg !477
  %cond98 = trunc i64 %negative97 to i1, !dbg !477
  br i1 %cond98, label %then99, label %else100, !dbg !477

then57:                                           ; preds = %while.body43
  br label %merge59, !dbg !475

else58:                                           ; preds = %while.body43
  %ge60 = icmp sge i64 %chr52, 48, !dbg !475
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !475
  %and.l62 = trunc i64 %ge.i6461 to i1, !dbg !475
  br i1 %and.l62, label %and.rhs63, label %and.merge64, !dbg !475

merge59:                                          ; preds = %merge72, %then57
  %ifval88 = phi i64 [ 0, %then57 ], [ %ifval87, %merge72 ], !dbg !479
  %i89 = load i64, ptr %i, align 8, !dbg !480
  %add90 = add i64 %i89, 1, !dbg !480
  store i64 %add90, ptr %i, align 8, !dbg !480
  br label %while.cond42, !dbg !480

and.rhs63:                                        ; preds = %else58
  %le65 = icmp sle i64 %chr52, 57, !dbg !475
  %le.i6466 = zext i1 %le65 to i64, !dbg !475
  %and.r67 = trunc i64 %le.i6466 to i1, !dbg !475
  br label %and.merge64, !dbg !475

and.merge64:                                      ; preds = %and.rhs63, %else58
  %and68 = phi i64 [ 0, %else58 ], [ %le.i6466, %and.rhs63 ], !dbg !475
  %cond69 = trunc i64 %and68 to i1, !dbg !475
  br i1 %cond69, label %then70, label %else71, !dbg !475

then70:                                           ; preds = %and.merge64
  %frac_part73 = load i64, ptr %frac_part, align 8, !dbg !481
  %sub74 = sub i64 %chr52, 48, !dbg !481
  %frac_div75 = load i64, ptr %frac_div, align 8, !dbg !481
  %fl76 = bitcast i64 %sub74 to double, !dbg !481
  %fr77 = bitcast i64 %frac_div75 to double, !dbg !481
  %fdiv = fdiv double %fl76, %fr77, !dbg !481
  %f.i6478 = bitcast double %fdiv to i64, !dbg !481
  %fl79 = bitcast i64 %frac_part73 to double, !dbg !481
  %fr80 = bitcast i64 %f.i6478 to double, !dbg !481
  %fadd81 = fadd double %fl79, %fr80, !dbg !481
  %f.i6482 = bitcast double %fadd81 to i64, !dbg !481
  store i64 %f.i6482, ptr %frac_part, align 8, !dbg !481
  %frac_div83 = load i64, ptr %frac_div, align 8, !dbg !479
  %fl84 = bitcast i64 %frac_div83 to double, !dbg !479
  %fmul85 = fmul double %fl84, 1.000000e+01, !dbg !479
  %f.i6486 = bitcast double %fmul85 to i64, !dbg !479
  store i64 %f.i6486, ptr %frac_div, align 8, !dbg !479
  br label %merge72, !dbg !479

else71:                                           ; preds = %and.merge64
  br label %merge72, !dbg !479

merge72:                                          ; preds = %else71, %then70
  %ifval87 = phi i64 [ %f.i6486, %then70 ], [ 0, %else71 ], !dbg !479
  br label %merge59, !dbg !479

then99:                                           ; preds = %while.end44
  %result102 = load i64, ptr %result, align 8, !dbg !482
  %fr103 = bitcast i64 %result102 to double, !dbg !482
  %fsub = fsub double 0.000000e+00, %fr103, !dbg !482
  %f.i64104 = bitcast double %fsub to i64, !dbg !482
  store i64 %f.i64104, ptr %result, align 8, !dbg !482
  br label %merge101, !dbg !482

else100:                                          ; preds = %while.end44
  br label %merge101, !dbg !482

merge101:                                         ; preds = %else100, %then99
  %ifval105 = phi i64 [ %f.i64104, %then99 ], [ 0, %else100 ], !dbg !482
  %result106 = load i64, ptr %result, align 8, !dbg !483
  %r.f64 = bitcast i64 %result106 to double, !dbg !483
  ret double %r.f64, !dbg !483
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.new", linkageName: "Lowerer.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 52, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Lowerer.get_errors", linkageName: "Lowerer.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 63, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Lowerer.get_decl_count", linkageName: "Lowerer.get_decl_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 67, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Lowerer.get_decl", linkageName: "Lowerer.get_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 71, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Lowerer.next_binding_id", linkageName: "Lowerer.next_binding_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "id", scope: !12, file: !1, line: 75, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 75, column: 9, scope: !12)
!17 = !DILocation(line: 75, scope: !12)
!18 = !DILocation(line: 76, column: 22, scope: !12)
!19 = !DILocation(line: 77, column: 9, scope: !12)
!20 = distinct !DISubprogram(name: "Lowerer.register_binding", linkageName: "Lowerer.register_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = distinct !DISubprogram(name: "Lowerer.save_scope", linkageName: "Lowerer.save_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 88, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "Lowerer.restore_scope", linkageName: "Lowerer.restore_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 93, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "Lowerer.resolve_name", linkageName: "Lowerer.resolve_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 102, type: !15)
!28 = !DILocation(line: 102, column: 9, scope: !25)
!29 = !DILocation(line: 102, scope: !25)
!30 = !DILocation(line: 103, column: 9, scope: !25)
!31 = !DILocation(line: 104, column: 15, scope: !25)
!32 = !DILocation(line: 106, column: 17, scope: !25)
!33 = !DILocation(line: 109, column: 9, scope: !25)
!34 = distinct !DISubprogram(name: "Lowerer.error", linkageName: "Lowerer.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = distinct !DISubprogram(name: "Lowerer.lower_file", linkageName: "Lowerer.lower_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "decls", scope: !35, file: !1, line: 121, type: !15)
!38 = !DILocation(line: 121, column: 9, scope: !35)
!39 = !DILocation(line: 121, scope: !35)
!40 = !DILocation(line: 122, column: 9, scope: !35)
!41 = !DILocation(line: 151, column: 27, scope: !35)
!42 = !DILocation(line: 152, column: 25, scope: !35)
!43 = !DILocation(line: 153, column: 9, scope: !35)
!44 = distinct !DISubprogram(name: "Lowerer.lower_fn_decl", linkageName: "Lowerer.lower_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48, !49, !50, !51, !52}
!46 = !DILocalVariable(name: "scope_depth", scope: !44, file: !1, line: 161, type: !15)
!47 = !DILocalVariable(name: "id", scope: !44, file: !1, line: 162, type: !15)
!48 = !DILocalVariable(name: "params", scope: !44, file: !1, line: 163, type: !15)
!49 = !DILocalVariable(name: "pid", scope: !44, file: !1, line: 165, type: !15)
!50 = !DILocalVariable(name: "pname", scope: !44, file: !1, line: 166, type: !15)
!51 = !DILocalVariable(name: "ppos", scope: !44, file: !1, line: 167, type: !15)
!52 = !DILocalVariable(name: "body", scope: !44, file: !1, line: 172, type: !15)
!53 = !DILocation(line: 161, column: 9, scope: !44)
!54 = !DILocation(line: 161, scope: !44)
!55 = !DILocation(line: 162, column: 9, scope: !44)
!56 = !DILocation(line: 162, scope: !44)
!57 = !DILocation(line: 163, column: 9, scope: !44)
!58 = !DILocation(line: 163, scope: !44)
!59 = !DILocation(line: 164, column: 9, scope: !44)
!60 = !DILocation(line: 165, column: 13, scope: !44)
!61 = !DILocation(line: 165, scope: !44)
!62 = !DILocation(line: 166, column: 13, scope: !44)
!63 = !DILocation(line: 166, scope: !44)
!64 = !DILocation(line: 167, column: 13, scope: !44)
!65 = !DILocation(line: 167, scope: !44)
!66 = !DILocation(line: 172, column: 9, scope: !44)
!67 = !DILocation(line: 172, scope: !44)
!68 = !DILocation(line: 174, column: 9, scope: !44)
!69 = distinct !DISubprogram(name: "Lowerer.lower_struct_decl", linkageName: "Lowerer.lower_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74}
!71 = !DILocalVariable(name: "fields", scope: !69, file: !1, line: 181, type: !15)
!72 = !DILocalVariable(name: "fname", scope: !69, file: !1, line: 183, type: !15)
!73 = !DILocalVariable(name: "fpos", scope: !69, file: !1, line: 184, type: !15)
!74 = !DILocalVariable(name: "methods", scope: !69, file: !1, line: 187, type: !15)
!75 = !DILocation(line: 181, column: 9, scope: !69)
!76 = !DILocation(line: 181, scope: !69)
!77 = !DILocation(line: 182, column: 9, scope: !69)
!78 = !DILocation(line: 183, column: 13, scope: !69)
!79 = !DILocation(line: 183, scope: !69)
!80 = !DILocation(line: 184, column: 13, scope: !69)
!81 = !DILocation(line: 184, scope: !69)
!82 = !DILocation(line: 187, column: 9, scope: !69)
!83 = !DILocation(line: 187, scope: !69)
!84 = !DILocation(line: 188, column: 9, scope: !69)
!85 = !DILocation(line: 191, column: 9, scope: !69)
!86 = distinct !DISubprogram(name: "Lowerer.lower_enum_decl", linkageName: "Lowerer.lower_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90}
!88 = !DILocalVariable(name: "variants", scope: !86, file: !1, line: 198, type: !15)
!89 = !DILocalVariable(name: "vname", scope: !86, file: !1, line: 200, type: !15)
!90 = !DILocalVariable(name: "vpos", scope: !86, file: !1, line: 201, type: !15)
!91 = !DILocation(line: 198, column: 9, scope: !86)
!92 = !DILocation(line: 198, scope: !86)
!93 = !DILocation(line: 199, column: 9, scope: !86)
!94 = !DILocation(line: 200, column: 13, scope: !86)
!95 = !DILocation(line: 200, scope: !86)
!96 = !DILocation(line: 201, column: 13, scope: !86)
!97 = !DILocation(line: 201, scope: !86)
!98 = !DILocation(line: 204, column: 9, scope: !86)
!99 = distinct !DISubprogram(name: "Lowerer.lower_impl_decl", linkageName: "Lowerer.lower_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "methods", scope: !99, file: !1, line: 210, type: !15)
!102 = !DILocation(line: 210, column: 9, scope: !99)
!103 = !DILocation(line: 210, scope: !99)
!104 = !DILocation(line: 211, column: 9, scope: !99)
!105 = !DILocation(line: 214, column: 9, scope: !99)
!106 = distinct !DISubprogram(name: "Lowerer.lower_trait_decl", linkageName: "Lowerer.lower_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "methods", scope: !106, file: !1, line: 221, type: !15)
!109 = !DILocation(line: 221, column: 9, scope: !106)
!110 = !DILocation(line: 221, scope: !106)
!111 = !DILocation(line: 222, column: 9, scope: !106)
!112 = !DILocation(line: 225, column: 9, scope: !106)
!113 = distinct !DISubprogram(name: "Lowerer.lower_block", linkageName: "Lowerer.lower_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "scope_depth", scope: !113, file: !1, line: 235, type: !15)
!116 = !DILocalVariable(name: "stmts", scope: !113, file: !1, line: 236, type: !15)
!117 = !DILocation(line: 235, column: 9, scope: !113)
!118 = !DILocation(line: 235, scope: !113)
!119 = !DILocation(line: 236, column: 9, scope: !113)
!120 = !DILocation(line: 236, scope: !113)
!121 = !DILocation(line: 237, column: 9, scope: !113)
!122 = !DILocation(line: 241, column: 9, scope: !113)
!123 = distinct !DISubprogram(name: "Lowerer.lower_stmt", linkageName: "Lowerer.lower_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "expr", scope: !123, file: !1, line: 254, type: !15)
!126 = !DILocation(line: 265, column: 37, scope: !123)
!127 = !DILocation(line: 254, column: 17, scope: !123)
!128 = !DILocation(line: 254, scope: !123)
!129 = !DILocation(line: 255, column: 17, scope: !123)
!130 = !DILocation(line: 257, column: 34, scope: !123)
!131 = !DILocation(line: 258, column: 35, scope: !123)
!132 = !DILocation(line: 259, column: 35, scope: !123)
!133 = !DILocation(line: 260, column: 37, scope: !123)
!134 = !DILocation(line: 261, column: 31, scope: !123)
!135 = !DILocation(line: 262, column: 33, scope: !123)
!136 = !DILocation(line: 263, column: 36, scope: !123)
!137 = !DILocation(line: 264, column: 33, scope: !123)
!138 = distinct !DISubprogram(name: "Lowerer.lower_return", linkageName: "Lowerer.lower_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "value", scope: !138, file: !1, line: 313, type: !15)
!141 = !DILocation(line: 309, column: 9, scope: !142)
!142 = distinct !DISubprogram(name: "Lowerer.lower_assign", linkageName: "Lowerer.lower_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147, !148, !149}
!144 = !DILocalVariable(name: "target", scope: !142, file: !1, line: 297, type: !15)
!145 = !DILocalVariable(name: "value", scope: !142, file: !1, line: 299, type: !15)
!146 = !DILocalVariable(name: "bin_op", scope: !142, file: !1, line: 303, type: !15)
!147 = !DILocalVariable(name: "rhs", scope: !142, file: !1, line: 304, type: !15)
!148 = !DILocalVariable(name: "target2", scope: !142, file: !1, line: 305, type: !15)
!149 = !DILocalVariable(name: "bin", scope: !142, file: !1, line: 306, type: !15)
!150 = !DILocation(line: 313, column: 9, scope: !138)
!151 = !DILocation(line: 313, scope: !138)
!152 = !DILocation(line: 316, column: 23, scope: !138)
!153 = !DILocation(line: 320, column: 9, scope: !138)
!154 = !DILocation(line: 291, column: 9, scope: !155)
!155 = distinct !DISubprogram(name: "Lowerer.lower_const_decl", linkageName: "Lowerer.lower_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "id", scope: !155, file: !1, line: 287, type: !15)
!158 = !DILocalVariable(name: "init", scope: !155, file: !1, line: 289, type: !15)
!159 = !DILocation(line: 297, column: 9, scope: !142)
!160 = !DILocation(line: 297, scope: !142)
!161 = !DILocation(line: 299, column: 13, scope: !142)
!162 = !DILocation(line: 299, scope: !142)
!163 = !DILocation(line: 300, column: 13, scope: !142)
!164 = !DILocation(line: 303, column: 9, scope: !142)
!165 = !DILocation(line: 303, scope: !142)
!166 = !DILocation(line: 304, column: 9, scope: !142)
!167 = !DILocation(line: 304, scope: !142)
!168 = !DILocation(line: 305, column: 9, scope: !142)
!169 = !DILocation(line: 305, scope: !142)
!170 = !DILocation(line: 306, column: 9, scope: !142)
!171 = !DILocation(line: 306, scope: !142)
!172 = distinct !DISubprogram(name: "Lowerer.lower_var_decl", linkageName: "Lowerer.lower_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175}
!174 = !DILocalVariable(name: "id", scope: !172, file: !1, line: 270, type: !15)
!175 = !DILocalVariable(name: "init", scope: !172, file: !1, line: 273, type: !15)
!176 = !DILocation(line: 270, column: 9, scope: !172)
!177 = !DILocation(line: 270, scope: !172)
!178 = !DILocation(line: 273, column: 9, scope: !172)
!179 = !DILocation(line: 273, scope: !172)
!180 = !DILocation(line: 276, column: 22, scope: !172)
!181 = !DILocation(line: 281, column: 9, scope: !172)
!182 = !DILocation(line: 287, column: 9, scope: !155)
!183 = !DILocation(line: 287, scope: !155)
!184 = !DILocation(line: 289, column: 9, scope: !155)
!185 = !DILocation(line: 289, scope: !155)
!186 = distinct !DISubprogram(name: "Lowerer.lower_for", linkageName: "Lowerer.lower_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190}
!188 = !DILocalVariable(name: "cond_expr", scope: !186, file: !1, line: 337, type: !15)
!189 = !DILocalVariable(name: "body", scope: !186, file: !1, line: 338, type: !15)
!190 = !DILocalVariable(name: "body", scope: !186, file: !1, line: 346, type: !15)
!191 = !DILocation(line: 326, column: 33, scope: !186)
!192 = !DILocation(line: 331, column: 34, scope: !186)
!193 = !DILocation(line: 339, column: 17, scope: !186)
!194 = !DILocation(line: 346, column: 9, scope: !186)
!195 = !DILocation(line: 346, scope: !186)
!196 = !DILocation(line: 347, column: 9, scope: !186)
!197 = !DILocation(line: 337, column: 17, scope: !186)
!198 = !DILocation(line: 337, scope: !186)
!199 = !DILocation(line: 338, column: 17, scope: !186)
!200 = !DILocation(line: 338, scope: !186)
!201 = distinct !DISubprogram(name: "Lowerer.lower_break", linkageName: "Lowerer.lower_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!202 = !DILocation(line: 483, column: 9, scope: !203)
!203 = distinct !DISubprogram(name: "Lowerer.lower_for_iter", linkageName: "Lowerer.lower_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226}
!205 = !DILocalVariable(name: "scope_depth", scope: !203, file: !1, line: 412, type: !15)
!206 = !DILocalVariable(name: "counter_id", scope: !203, file: !1, line: 413, type: !15)
!207 = !DILocalVariable(name: "item_id", scope: !203, file: !1, line: 414, type: !15)
!208 = !DILocalVariable(name: "coll_id", scope: !203, file: !1, line: 415, type: !15)
!209 = !DILocalVariable(name: "coll", scope: !203, file: !1, line: 417, type: !15)
!210 = !DILocalVariable(name: "counter_ref", scope: !203, file: !1, line: 423, type: !15)
!211 = !DILocalVariable(name: "coll_for_len", scope: !203, file: !1, line: 424, type: !15)
!212 = !DILocalVariable(name: "len_call", scope: !203, file: !1, line: 425, type: !15)
!213 = !DILocalVariable(name: "cond", scope: !203, file: !1, line: 432, type: !15)
!214 = !DILocalVariable(name: "loop_stmts", scope: !203, file: !1, line: 437, type: !15)
!215 = !DILocalVariable(name: "coll_for_idx", scope: !203, file: !1, line: 438, type: !15)
!216 = !DILocalVariable(name: "counter_for_idx", scope: !203, file: !1, line: 439, type: !15)
!217 = !DILocalVariable(name: "indexed", scope: !203, file: !1, line: 440, type: !15)
!218 = !DILocalVariable(name: "ctr_read", scope: !203, file: !1, line: 450, type: !15)
!219 = !DILocalVariable(name: "one", scope: !203, file: !1, line: 451, type: !15)
!220 = !DILocalVariable(name: "ctr_inc", scope: !203, file: !1, line: 452, type: !15)
!221 = !DILocalVariable(name: "ctr_target", scope: !203, file: !1, line: 455, type: !15)
!222 = !DILocalVariable(name: "loop_body", scope: !203, file: !1, line: 458, type: !15)
!223 = !DILocalVariable(name: "loop_stmt", scope: !203, file: !1, line: 462, type: !15)
!224 = !DILocalVariable(name: "outer_stmts", scope: !203, file: !1, line: 466, type: !15)
!225 = !DILocalVariable(name: "zero", scope: !203, file: !1, line: 472, type: !15)
!226 = !DILocalVariable(name: "outer", scope: !203, file: !1, line: 478, type: !15)
!227 = !DILocation(line: 487, column: 9, scope: !201)
!228 = distinct !DISubprogram(name: "Lowerer.lower_continue", linkageName: "Lowerer.lower_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!229 = !DILocation(line: 491, column: 9, scope: !228)
!230 = distinct !DISubprogram(name: "Lowerer.lower_defer", linkageName: "Lowerer.lower_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232, !233, !234}
!232 = !DILocalVariable(name: "expr", scope: !230, file: !1, line: 495, type: !15)
!233 = !DILocalVariable(name: "stmts", scope: !230, file: !1, line: 496, type: !15)
!234 = !DILocalVariable(name: "body", scope: !230, file: !1, line: 498, type: !15)
!235 = !DILocation(line: 495, column: 9, scope: !230)
!236 = !DILocation(line: 495, scope: !230)
!237 = !DILocation(line: 496, column: 9, scope: !230)
!238 = !DILocation(line: 496, scope: !230)
!239 = !DILocation(line: 498, column: 9, scope: !230)
!240 = !DILocation(line: 498, scope: !230)
!241 = !DILocation(line: 502, column: 9, scope: !230)
!242 = distinct !DISubprogram(name: "Lowerer.lower_errdefer", linkageName: "Lowerer.lower_errdefer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244, !245, !246}
!244 = !DILocalVariable(name: "expr", scope: !242, file: !1, line: 506, type: !15)
!245 = !DILocalVariable(name: "stmts", scope: !242, file: !1, line: 507, type: !15)
!246 = !DILocalVariable(name: "body", scope: !242, file: !1, line: 509, type: !15)
!247 = !DILocation(line: 506, column: 9, scope: !242)
!248 = !DILocation(line: 506, scope: !242)
!249 = !DILocation(line: 507, column: 9, scope: !242)
!250 = !DILocation(line: 507, scope: !242)
!251 = !DILocation(line: 509, column: 9, scope: !242)
!252 = !DILocation(line: 509, scope: !242)
!253 = !DILocation(line: 513, column: 9, scope: !242)
!254 = distinct !DISubprogram(name: "compound_to_binary_op", linkageName: "compound_to_binary_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 522, column: 33, scope: !254)
!256 = !DILocation(line: 523, column: 34, scope: !254)
!257 = !DILocation(line: 524, column: 33, scope: !254)
!258 = !DILocation(line: 525, column: 34, scope: !254)
!259 = !DILocation(line: 526, column: 36, scope: !254)
!260 = !DILocation(line: 527, column: 32, scope: !254)
!261 = !DILocation(line: 528, column: 33, scope: !254)
!262 = !DILocation(line: 529, column: 34, scope: !254)
!263 = !DILocation(line: 530, column: 32, scope: !254)
!264 = !DILocation(line: 531, column: 32, scope: !254)
!265 = !DILocation(line: 532, column: 5, scope: !254)
!266 = distinct !DISubprogram(name: "Lowerer.lower_for_range", linkageName: "Lowerer.lower_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283}
!268 = !DILocalVariable(name: "scope_depth", scope: !266, file: !1, line: 355, type: !15)
!269 = !DILocalVariable(name: "iter_id", scope: !266, file: !1, line: 356, type: !15)
!270 = !DILocalVariable(name: "start_expr", scope: !266, file: !1, line: 358, type: !15)
!271 = !DILocalVariable(name: "end_expr", scope: !266, file: !1, line: 359, type: !15)
!272 = !DILocalVariable(name: "iter_ref", scope: !266, file: !1, line: 363, type: !15)
!273 = !DILocalVariable(name: "cmp_op", scope: !266, file: !1, line: 364, type: !15)
!274 = !DILocalVariable(name: "cond", scope: !266, file: !1, line: 368, type: !15)
!275 = !DILocalVariable(name: "loop_stmts", scope: !266, file: !1, line: 373, type: !15)
!276 = !DILocalVariable(name: "iter_read", scope: !266, file: !1, line: 378, type: !15)
!277 = !DILocalVariable(name: "one", scope: !266, file: !1, line: 379, type: !15)
!278 = !DILocalVariable(name: "inc", scope: !266, file: !1, line: 380, type: !15)
!279 = !DILocalVariable(name: "iter_target", scope: !266, file: !1, line: 383, type: !15)
!280 = !DILocalVariable(name: "loop_body", scope: !266, file: !1, line: 386, type: !15)
!281 = !DILocalVariable(name: "loop_stmt", scope: !266, file: !1, line: 390, type: !15)
!282 = !DILocalVariable(name: "outer_stmts", scope: !266, file: !1, line: 395, type: !15)
!283 = !DILocalVariable(name: "outer", scope: !266, file: !1, line: 401, type: !15)
!284 = !DILocation(line: 355, column: 9, scope: !266)
!285 = !DILocation(line: 355, scope: !266)
!286 = !DILocation(line: 356, column: 9, scope: !266)
!287 = !DILocation(line: 356, scope: !266)
!288 = !DILocation(line: 358, column: 9, scope: !266)
!289 = !DILocation(line: 358, scope: !266)
!290 = !DILocation(line: 359, column: 9, scope: !266)
!291 = !DILocation(line: 359, scope: !266)
!292 = !DILocation(line: 363, column: 9, scope: !266)
!293 = !DILocation(line: 363, scope: !266)
!294 = !DILocation(line: 364, column: 9, scope: !266)
!295 = !DILocation(line: 364, scope: !266)
!296 = !DILocation(line: 366, column: 20, scope: !266)
!297 = !DILocation(line: 368, column: 9, scope: !266)
!298 = !DILocation(line: 368, scope: !266)
!299 = !DILocation(line: 373, column: 9, scope: !266)
!300 = !DILocation(line: 373, scope: !266)
!301 = !DILocation(line: 374, column: 9, scope: !266)
!302 = !DILocation(line: 378, column: 9, scope: !266)
!303 = !DILocation(line: 378, scope: !266)
!304 = !DILocation(line: 379, column: 9, scope: !266)
!305 = !DILocation(line: 379, scope: !266)
!306 = !DILocation(line: 380, column: 9, scope: !266)
!307 = !DILocation(line: 380, scope: !266)
!308 = !DILocation(line: 383, column: 9, scope: !266)
!309 = !DILocation(line: 383, scope: !266)
!310 = !DILocation(line: 386, column: 9, scope: !266)
!311 = !DILocation(line: 386, scope: !266)
!312 = !DILocation(line: 390, column: 9, scope: !266)
!313 = !DILocation(line: 390, scope: !266)
!314 = !DILocation(line: 395, column: 9, scope: !266)
!315 = !DILocation(line: 395, scope: !266)
!316 = !DILocation(line: 401, column: 9, scope: !266)
!317 = !DILocation(line: 401, scope: !266)
!318 = !DILocation(line: 406, column: 9, scope: !266)
!319 = !DILocation(line: 412, column: 9, scope: !203)
!320 = !DILocation(line: 412, scope: !203)
!321 = !DILocation(line: 413, column: 9, scope: !203)
!322 = !DILocation(line: 413, scope: !203)
!323 = !DILocation(line: 414, column: 9, scope: !203)
!324 = !DILocation(line: 414, scope: !203)
!325 = !DILocation(line: 415, column: 9, scope: !203)
!326 = !DILocation(line: 415, scope: !203)
!327 = !DILocation(line: 417, column: 9, scope: !203)
!328 = !DILocation(line: 417, scope: !203)
!329 = !DILocation(line: 423, column: 9, scope: !203)
!330 = !DILocation(line: 423, scope: !203)
!331 = !DILocation(line: 424, column: 9, scope: !203)
!332 = !DILocation(line: 424, scope: !203)
!333 = !DILocation(line: 425, column: 9, scope: !203)
!334 = !DILocation(line: 425, scope: !203)
!335 = !DILocation(line: 432, column: 9, scope: !203)
!336 = !DILocation(line: 432, scope: !203)
!337 = !DILocation(line: 437, column: 9, scope: !203)
!338 = !DILocation(line: 437, scope: !203)
!339 = !DILocation(line: 438, column: 9, scope: !203)
!340 = !DILocation(line: 438, scope: !203)
!341 = !DILocation(line: 439, column: 9, scope: !203)
!342 = !DILocation(line: 439, scope: !203)
!343 = !DILocation(line: 440, column: 9, scope: !203)
!344 = !DILocation(line: 440, scope: !203)
!345 = !DILocation(line: 446, column: 9, scope: !203)
!346 = !DILocation(line: 450, column: 9, scope: !203)
!347 = !DILocation(line: 450, scope: !203)
!348 = !DILocation(line: 451, column: 9, scope: !203)
!349 = !DILocation(line: 451, scope: !203)
!350 = !DILocation(line: 452, column: 9, scope: !203)
!351 = !DILocation(line: 452, scope: !203)
!352 = !DILocation(line: 455, column: 9, scope: !203)
!353 = !DILocation(line: 455, scope: !203)
!354 = !DILocation(line: 458, column: 9, scope: !203)
!355 = !DILocation(line: 458, scope: !203)
!356 = !DILocation(line: 462, column: 9, scope: !203)
!357 = !DILocation(line: 462, scope: !203)
!358 = !DILocation(line: 466, column: 9, scope: !203)
!359 = !DILocation(line: 466, scope: !203)
!360 = !DILocation(line: 472, column: 9, scope: !203)
!361 = !DILocation(line: 472, scope: !203)
!362 = !DILocation(line: 478, column: 9, scope: !203)
!363 = !DILocation(line: 478, scope: !203)
!364 = distinct !DISubprogram(name: "parse_int_literal", linkageName: "parse_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !365)
!365 = !{!366, !367, !368, !369, !370, !371, !372, !373, !374}
!366 = !DILocalVariable(name: "len", scope: !364, file: !1, line: 540, type: !15)
!367 = !DILocalVariable(name: "start", scope: !364, file: !1, line: 545, type: !15)
!368 = !DILocalVariable(name: "negative", scope: !364, file: !1, line: 546, type: !15)
!369 = !DILocalVariable(name: "second", scope: !364, file: !1, line: 555, type: !15)
!370 = !DILocalVariable(name: "val", scope: !364, file: !1, line: 557, type: !15)
!371 = !DILocalVariable(name: "val", scope: !364, file: !1, line: 562, type: !15)
!372 = !DILocalVariable(name: "result", scope: !364, file: !1, line: 569, type: !15)
!373 = !DILocalVariable(name: "i", scope: !364, file: !1, line: 570, type: !15)
!374 = !DILocalVariable(name: "ch", scope: !364, file: !1, line: 572, type: !15)
!375 = !DILocation(line: 540, column: 5, scope: !364)
!376 = !DILocation(line: 540, scope: !364)
!377 = !DILocation(line: 542, column: 9, scope: !364)
!378 = !DILocation(line: 545, column: 5, scope: !364)
!379 = !DILocation(line: 545, scope: !364)
!380 = !DILocation(line: 546, column: 5, scope: !364)
!381 = !DILocation(line: 546, scope: !364)
!382 = !DILocation(line: 548, column: 18, scope: !364)
!383 = !DILocation(line: 549, column: 15, scope: !364)
!384 = !DILocation(line: 564, column: 17, scope: !364)
!385 = !DILocation(line: 569, column: 5, scope: !364)
!386 = !DILocation(line: 569, scope: !364)
!387 = !DILocation(line: 570, column: 5, scope: !364)
!388 = !DILocation(line: 570, scope: !364)
!389 = !DILocation(line: 571, column: 5, scope: !364)
!390 = !DILocation(line: 555, column: 13, scope: !364)
!391 = !DILocation(line: 555, scope: !364)
!392 = !DILocation(line: 557, column: 17, scope: !364)
!393 = !DILocation(line: 557, scope: !364)
!394 = !DILocation(line: 559, column: 17, scope: !364)
!395 = !DILocation(line: 558, column: 31, scope: !364)
!396 = !DILocation(line: 562, column: 17, scope: !364)
!397 = !DILocation(line: 562, scope: !364)
!398 = !DILocation(line: 563, column: 31, scope: !364)
!399 = !DILocation(line: 572, column: 9, scope: !364)
!400 = !DILocation(line: 572, scope: !364)
!401 = !DILocation(line: 580, column: 11, scope: !364)
!402 = !DILocation(line: 577, column: 24, scope: !364)
!403 = !DILocation(line: 582, column: 19, scope: !364)
!404 = !DILocation(line: 583, column: 5, scope: !364)
!405 = distinct !DISubprogram(name: "parse_hex", linkageName: "parse_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !406)
!406 = !{!407, !408, !409}
!407 = !DILocalVariable(name: "result", scope: !405, file: !1, line: 587, type: !15)
!408 = !DILocalVariable(name: "i", scope: !405, file: !1, line: 588, type: !15)
!409 = !DILocalVariable(name: "c", scope: !405, file: !1, line: 590, type: !15)
!410 = !DILocation(line: 587, column: 5, scope: !405)
!411 = !DILocation(line: 587, scope: !405)
!412 = !DILocation(line: 588, column: 5, scope: !405)
!413 = !DILocation(line: 588, scope: !405)
!414 = !DILocation(line: 589, column: 5, scope: !405)
!415 = !DILocation(line: 590, column: 9, scope: !405)
!416 = !DILocation(line: 590, scope: !405)
!417 = !DILocation(line: 606, column: 5, scope: !405)
!418 = !DILocation(line: 601, column: 24, scope: !405)
!419 = !DILocation(line: 604, column: 11, scope: !405)
!420 = !DILocation(line: 595, column: 24, scope: !405)
!421 = !DILocation(line: 598, column: 24, scope: !405)
!422 = distinct !DISubprogram(name: "parse_bin", linkageName: "parse_bin", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !423)
!423 = !{!424, !425, !426}
!424 = !DILocalVariable(name: "result", scope: !422, file: !1, line: 610, type: !15)
!425 = !DILocalVariable(name: "i", scope: !422, file: !1, line: 611, type: !15)
!426 = !DILocalVariable(name: "c", scope: !422, file: !1, line: 613, type: !15)
!427 = !DILocation(line: 610, column: 5, scope: !422)
!428 = !DILocation(line: 610, scope: !422)
!429 = !DILocation(line: 611, column: 5, scope: !422)
!430 = !DILocation(line: 611, scope: !422)
!431 = !DILocation(line: 612, column: 5, scope: !422)
!432 = !DILocation(line: 613, column: 9, scope: !422)
!433 = !DILocation(line: 613, scope: !422)
!434 = !DILocation(line: 622, column: 5, scope: !422)
!435 = !DILocation(line: 618, column: 33, scope: !422)
!436 = !DILocation(line: 620, column: 11, scope: !422)
!437 = !DILocation(line: 617, column: 33, scope: !422)
!438 = distinct !DISubprogram(name: "parse_float_literal", linkageName: "parse_float_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !439)
!439 = !{!440, !441, !442, !443, !444, !445, !446, !447, !448, !449}
!440 = !DILocalVariable(name: "len", scope: !438, file: !1, line: 627, type: !15)
!441 = !DILocalVariable(name: "start", scope: !438, file: !1, line: 631, type: !15)
!442 = !DILocalVariable(name: "negative", scope: !438, file: !1, line: 632, type: !15)
!443 = !DILocalVariable(name: "int_part", scope: !438, file: !1, line: 638, type: !15)
!444 = !DILocalVariable(name: "i", scope: !438, file: !1, line: 639, type: !15)
!445 = !DILocalVariable(name: "ch", scope: !438, file: !1, line: 641, type: !15)
!446 = !DILocalVariable(name: "frac_part", scope: !438, file: !1, line: 656, type: !15)
!447 = !DILocalVariable(name: "frac_div", scope: !438, file: !1, line: 657, type: !15)
!448 = !DILocalVariable(name: "ch", scope: !438, file: !1, line: 659, type: !15)
!449 = !DILocalVariable(name: "result", scope: !438, file: !1, line: 671, type: !15)
!450 = !DILocation(line: 627, column: 5, scope: !438)
!451 = !DILocation(line: 627, scope: !438)
!452 = !DILocation(line: 629, column: 9, scope: !438)
!453 = !DILocation(line: 631, column: 5, scope: !438)
!454 = !DILocation(line: 631, scope: !438)
!455 = !DILocation(line: 632, column: 5, scope: !438)
!456 = !DILocation(line: 632, scope: !438)
!457 = !DILocation(line: 634, column: 18, scope: !438)
!458 = !DILocation(line: 635, column: 15, scope: !438)
!459 = !DILocation(line: 638, column: 5, scope: !438)
!460 = !DILocation(line: 638, scope: !438)
!461 = !DILocation(line: 639, column: 5, scope: !438)
!462 = !DILocation(line: 639, scope: !438)
!463 = !DILocation(line: 640, column: 5, scope: !438)
!464 = !DILocation(line: 641, column: 9, scope: !438)
!465 = !DILocation(line: 641, scope: !438)
!466 = !DILocation(line: 656, column: 5, scope: !438)
!467 = !DILocation(line: 656, scope: !438)
!468 = !DILocation(line: 657, column: 5, scope: !438)
!469 = !DILocation(line: 657, scope: !438)
!470 = !DILocation(line: 658, column: 5, scope: !438)
!471 = !DILocation(line: 643, column: 15, scope: !438)
!472 = !DILocation(line: 644, column: 13, scope: !438)
!473 = !DILocation(line: 650, column: 26, scope: !438)
!474 = !DILocation(line: 653, column: 11, scope: !438)
!475 = !DILocation(line: 659, column: 9, scope: !438)
!476 = !DILocation(line: 659, scope: !438)
!477 = !DILocation(line: 671, column: 5, scope: !438)
!478 = !DILocation(line: 671, scope: !438)
!479 = !DILocation(line: 665, column: 26, scope: !438)
!480 = !DILocation(line: 668, column: 11, scope: !438)
!481 = !DILocation(line: 664, column: 27, scope: !438)
!482 = !DILocation(line: 672, column: 26, scope: !438)
!483 = !DILocation(line: 673, column: 5, scope: !438)

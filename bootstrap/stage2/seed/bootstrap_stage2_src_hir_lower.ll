; ModuleID = 'bootstrap/stage2/src/hir/lower.vl'
source_filename = "bootstrap/stage2/src/hir/lower.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_coll\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_i\00" }>

define i64 @Lowerer.__field_get_next_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %next_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_id
}

define i64 @Lowerer.__field_set_next_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @Lowerer.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_result_decls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %result_decls = load i64, ptr %f.ptr, align 8
  ret i64 %result_decls
}

define i64 @Lowerer.__field_set_result_decls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_decl_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %decl_count = load i64, ptr %f.ptr, align 8
  ret i64 %decl_count
}

define i64 @Lowerer.__field_set_decl_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_scope_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %scope_names = load i64, ptr %f.ptr, align 8
  ret i64 %scope_names
}

define i64 @Lowerer.__field_set_scope_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.__field_get_scope_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %scope_ids = load i64, ptr %f.ptr, align 8
  ret i64 %scope_ids
}

define i64 @Lowerer.__field_set_scope_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lowerer.new() !dbg !2 {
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
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Lowerer.get_errors(i64 %0) !dbg !6 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !7, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !7
  %errors = load i64, ptr %field, align 8, !dbg !7
  ret i64 %errors, !dbg !7
}

define i64 @Lowerer.get_decl_count(i64 %0) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %self, align 8, !dbg !7
  %self1 = load i64, ptr %self, align 8, !dbg !13, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !13
  %decl_count = load i64, ptr %field, align 8, !dbg !13
  ret i64 %decl_count, !dbg !13
}

define i64 @Lowerer.get_decl(i64 %0, i64 %1) !dbg !14 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %i = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %i, align 8, !dbg !13
  %self1 = load i64, ptr %self, align 8, !dbg !15, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %result_decls = load i64, ptr %field, align 8, !dbg !15
  %i2 = load i64, ptr %i, align 8, !dbg !15, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %result_decls, i64 %i2), !dbg !15
  ret i64 %tget, !dbg !15
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @Lowerer.next_binding_id(i64 %0) !dbg !16 {
entry:
  %self = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %self, align 8, !dbg !15
  %self1 = load i64, ptr %self, align 8, !dbg !20, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !20
  %next_id = load i64, ptr %field, align 8, !dbg !20
  %id = alloca i64, align 8, !dbg !20
  store i64 %next_id, ptr %id, align 8, !dbg !20
    #dbg_declare(ptr %id, !18, !DIExpression(), !21)
  %self2 = load i64, ptr %self, align 8, !dbg !22, !tbaa !8
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !22
  %next_id5 = load i64, ptr %field4, align 8, !dbg !22
  %add = add i64 %next_id5, 1, !dbg !22
  %self6 = load i64, ptr %self, align 8, !dbg !22, !tbaa !8
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !22
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !22
  store i64 %add, ptr %field8, align 8, !dbg !22
  ret i64 %next_id, !dbg !23
}

define i64 @Lowerer.register_binding(i64 %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %name = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %name, align 8, !dbg !23
  %id = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %id, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !23, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !23
  %scope_names = load i64, ptr %field, align 8, !dbg !23
  %name2 = load i64, ptr %name, align 8, !dbg !23, !tbaa !8
  %call = call i64 @List.push(i64 %scope_names, i64 %name2), !dbg !23
  %self3 = load i64, ptr %self, align 8, !dbg !23, !tbaa !8
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !23
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !23
  %scope_ids = load i64, ptr %field5, align 8, !dbg !23
  %id6 = load i64, ptr %id, align 8, !dbg !23, !tbaa !8
  %call7 = call i64 @List.push(i64 %scope_ids, i64 %id6), !dbg !23
  ret i64 %call7, !dbg !23
}

declare i64 @List.push(i64, i64)

define i64 @Lowerer.save_scope(i64 %0) !dbg !25 {
entry:
  %self = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %self, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !26, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !26
  %scope_names = load i64, ptr %field, align 8, !dbg !26
  %call = call i64 @List.len(i64 %scope_names), !dbg !26
  ret i64 %call, !dbg !26
}

declare i64 @List.len(i64)

define i64 @Lowerer.restore_scope(i64 %0, i64 %1) !dbg !27 {
entry:
  %self = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %self, align 8, !dbg !26
  %depth = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %depth, align 8, !dbg !26
  %depth1 = load i64, ptr %depth, align 8, !dbg !28, !tbaa !8
  %self2 = load i64, ptr %self, align 8, !dbg !28, !tbaa !8
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !28
  %scope_names = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %scope_names), !dbg !28
  %_ = alloca i64, align 8, !dbg !28
  store i64 %depth1, ptr %_, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_, align 8, !dbg !28
  %cmp = icmp slt i64 %i, %call, !dbg !28
  br i1 %cmp, label %for.body, label %for.end, !dbg !28

for.body:                                         ; preds = %for.cond
  %self3 = load i64, ptr %self, align 8, !dbg !28, !tbaa !8
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !28
  %scope_names6 = load i64, ptr %field5, align 8, !dbg !28
  %call7 = call i64 @List.pop(i64 %scope_names6), !dbg !28
  %self8 = load i64, ptr %self, align 8, !dbg !28, !tbaa !8
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !28
  %scope_ids = load i64, ptr %field10, align 8, !dbg !28
  %call11 = call i64 @List.pop(i64 %scope_ids), !dbg !28
  br label %for.inc, !dbg !28

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_, align 8, !dbg !28
  %i.next = add i64 %i.cur, 1, !dbg !28
  store i64 %i.next, ptr %_, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !28
}

declare i64 @List.pop(i64)

define i64 @Lowerer.resolve_name(i64 %0, i64 %1) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %name = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %name, align 8, !dbg !28
  %i = alloca i64, align 8, !dbg !32
  %self1 = load i64, ptr %self, align 8, !dbg !32, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !32
  %scope_names = load i64, ptr %field, align 8, !dbg !32
  %call = call i64 @List.len(i64 %scope_names), !dbg !32
  store i64 %call, ptr %i, align 8, !dbg !32, !tbaa !8
    #dbg_declare(ptr %i, !31, !DIExpression(), !33)
  %self2 = load i64, ptr %self, align 8, !dbg !34, !tbaa !8
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !34
  %scope_names5 = load i64, ptr %field4, align 8, !dbg !34
  %call6 = call i64 @List.len(i64 %scope_names5), !dbg !34
  %_ = alloca i64, align 8, !dbg !34
  store i64 0, ptr %_, align 8, !dbg !34
  br label %for.cond, !dbg !34

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %_, align 8, !dbg !34
  %cmp = icmp slt i64 %i7, %call6, !dbg !34
  br i1 %cmp, label %for.body, label %for.end, !dbg !34

for.body:                                         ; preds = %for.cond
  %i8 = load i64, ptr %i, align 8, !dbg !35, !tbaa !8
  %sub = sub i64 %i8, 1, !dbg !35
  store i64 %sub, ptr %i, align 8, !dbg !35, !tbaa !8
  %self9 = load i64, ptr %self, align 8, !dbg !35, !tbaa !8
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !35
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !35
  %scope_names12 = load i64, ptr %field11, align 8, !dbg !35
  %i13 = load i64, ptr %i, align 8, !dbg !35, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %scope_names12, i64 %i13), !dbg !35
  %name14 = load i64, ptr %name, align 8, !dbg !35, !tbaa !8
  %call15 = call i64 @str_eq(i64 %tget, i64 %name14), !dbg !35
  %cond = trunc i64 %call15 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_, align 8, !dbg !36
  %i.next = add i64 %i.cur, 1, !dbg !36
  store i64 %i.next, ptr %_, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !37

then:                                             ; preds = %for.body
  %self16 = load i64, ptr %self, align 8, !dbg !36, !tbaa !8
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !36
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !36
  %scope_ids = load i64, ptr %field18, align 8, !dbg !36
  %i19 = load i64, ptr %i, align 8, !dbg !36, !tbaa !8
  %tget20 = call i64 @__typed_list_get_8(i64 %scope_ids, i64 %i19), !dbg !36
  ret i64 %tget20, !dbg !36

else:                                             ; preds = %for.body
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  br label %for.inc, !dbg !36
}

declare i64 @str_eq(i64, i64)

define i64 @Lowerer.error(i64 %0, i64 %1, i64 %2) !dbg !38 {
entry:
  %self = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %self, align 8, !dbg !37
  %pos = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %pos, align 8, !dbg !37
  %msg = alloca i64, align 8, !dbg !37
  store i64 %2, ptr %msg, align 8, !dbg !37
  %self1 = load i64, ptr %self, align 8, !dbg !37, !tbaa !8
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %errors = load i64, ptr %field, align 8, !dbg !37
  %pos2 = load i64, ptr %pos, align 8, !dbg !37, !tbaa !8
  %call = call i64 @Pos.format(i64 %pos2), !dbg !37
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !37
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !37
  %msg3 = load i64, ptr %msg, align 8, !dbg !37, !tbaa !8
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 %msg3), !dbg !37
  %call5 = call i64 @List.push(i64 %errors, i64 %concat4), !dbg !37
  ret i64 %call5, !dbg !37
}

declare i64 @Pos.format(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Lowerer.lower_file(i64 %0, i64 %1) !dbg !39 {
entry:
  %self = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %self, align 8, !dbg !37
  %file = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %file, align 8, !dbg !37
  %decls = alloca i64, align 8, !dbg !47
  %call = call i64 @List.new(), !dbg !47
  store i64 %call, ptr %decls, align 8, !dbg !47, !tbaa !8
    #dbg_declare(ptr %decls, !41, !DIExpression(), !48)
  %existing_names = alloca i64, align 8, !dbg !49
  %call1 = call i64 @List.new(), !dbg !49
  store i64 %call1, ptr %existing_names, align 8, !dbg !49, !tbaa !8
    #dbg_declare(ptr %existing_names, !42, !DIExpression(), !50)
  %file2 = load i64, ptr %file, align 8, !dbg !51, !tbaa !8
  %s.ptr = inttoptr i64 %file2 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  %decls3 = load i64, ptr %field, align 8, !dbg !51
  %len = call i64 @List.len(i64 %decls3), !dbg !51
  %__iter_i = alloca i64, align 8, !dbg !51
  %d0 = alloca i64, align 8, !dbg !51
  store i64 0, ptr %__iter_i, align 8, !dbg !51
  br label %iter.cond, !dbg !51

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !51
  %cmp = icmp slt i64 %i, %len, !dbg !51
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !51

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !51
  %elem = call i64 @List.__index(i64 %decls3, i64 %i.cur), !dbg !51
  store i64 %elem, ptr %d0, align 8, !dbg !51
  %d04 = load i64, ptr %d0, align 8, !dbg !51, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %d04, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !51
  %i.next = add i64 %i.inc, 1, !dbg !51
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !51
  br label %iter.cond, !dbg !51

iter.end:                                         ; preds = %iter.cond
  %file93 = load i64, ptr %file, align 8, !dbg !52, !tbaa !8
  %s.ptr94 = inttoptr i64 %file93 to ptr, !dbg !52
  %field95 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !52
  %decls96 = load i64, ptr %field95, align 8, !dbg !52
  %len97 = call i64 @List.len(i64 %decls96), !dbg !52
  %__iter_i98 = alloca i64, align 8, !dbg !52
  %d = alloca i64, align 8, !dbg !52
  store i64 0, ptr %__iter_i98, align 8, !dbg !52
  br label %iter.cond99, !dbg !52

match.end:                                        ; preds = %match.arm90, %match.next88, %match.arm86, %match.arm82, %match.arm78, %match.arm71, %match.arm64, %match.arm57, %match.arm50, %match.arm43, %match.arm36, %match.arm29, %match.arm22, %match.arm15, %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  br label %iter.inc, !dbg !51

match.arm:                                        ; preds = %iter.body
  %payload = ashr i64 %d04, 8, !dbg !51
  %existing_names5 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call6 = call i64 @FnDecl.__field_get_name(i64 %payload), !dbg !51
  %call7 = call i64 @List.push(i64 %existing_names5, i64 %call6), !dbg !51
  store i64 %call7, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next:                                       ; preds = %iter.body
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !51

match.arm8:                                       ; preds = %match.next
  %payload11 = ashr i64 %d04, 8, !dbg !51
  %existing_names12 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call13 = call i64 @StructDecl.__field_get_name(i64 %payload11), !dbg !51
  %call14 = call i64 @List.push(i64 %existing_names12, i64 %call13), !dbg !51
  store i64 %call14, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next10:                                     ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !51

match.arm15:                                      ; preds = %match.next10
  %payload18 = ashr i64 %d04, 8, !dbg !51
  %existing_names19 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call20 = call i64 @EnumDecl.__field_get_name(i64 %payload18), !dbg !51
  %call21 = call i64 @List.push(i64 %existing_names19, i64 %call20), !dbg !51
  store i64 %call21, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next17:                                     ; preds = %match.next10
  %match.cmp23 = icmp eq i64 %tag, 7, !dbg !51
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !51

match.arm22:                                      ; preds = %match.next17
  %payload25 = ashr i64 %d04, 8, !dbg !51
  %existing_names26 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call27 = call i64 @TraitDecl.__field_get_name(i64 %payload25), !dbg !51
  %call28 = call i64 @List.push(i64 %existing_names26, i64 %call27), !dbg !51
  store i64 %call28, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next24:                                     ; preds = %match.next17
  %match.cmp30 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !51

match.arm29:                                      ; preds = %match.next24
  %payload32 = ashr i64 %d04, 8, !dbg !51
  %existing_names33 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call34 = call i64 @BitfieldDecl.__field_get_name(i64 %payload32), !dbg !51
  %call35 = call i64 @List.push(i64 %existing_names33, i64 %call34), !dbg !51
  store i64 %call35, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next31:                                     ; preds = %match.next24
  %match.cmp37 = icmp eq i64 %tag, 4, !dbg !51
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !51

match.arm36:                                      ; preds = %match.next31
  %payload39 = ashr i64 %d04, 8, !dbg !51
  %existing_names40 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call41 = call i64 @RegisterDecl.__field_get_name(i64 %payload39), !dbg !51
  %call42 = call i64 @List.push(i64 %existing_names40, i64 %call41), !dbg !51
  store i64 %call42, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next38:                                     ; preds = %match.next31
  %match.cmp44 = icmp eq i64 %tag, 5, !dbg !51
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !51

match.arm43:                                      ; preds = %match.next38
  %payload46 = ashr i64 %d04, 8, !dbg !51
  %existing_names47 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call48 = call i64 @PeriphDecl.__field_get_name(i64 %payload46), !dbg !51
  %call49 = call i64 @List.push(i64 %existing_names47, i64 %call48), !dbg !51
  store i64 %call49, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next45:                                     ; preds = %match.next38
  %match.cmp51 = icmp eq i64 %tag, 11, !dbg !51
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !51

match.arm50:                                      ; preds = %match.next45
  %payload53 = ashr i64 %d04, 8, !dbg !51
  %existing_names54 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call55 = call i64 @ModuleConst.__field_get_name(i64 %payload53), !dbg !51
  %call56 = call i64 @List.push(i64 %existing_names54, i64 %call55), !dbg !51
  store i64 %call56, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next52:                                     ; preds = %match.next45
  %match.cmp58 = icmp eq i64 %tag, 12, !dbg !51
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !51

match.arm57:                                      ; preds = %match.next52
  %payload60 = ashr i64 %d04, 8, !dbg !51
  %existing_names61 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call62 = call i64 @ModuleVar.__field_get_name(i64 %payload60), !dbg !51
  %call63 = call i64 @List.push(i64 %existing_names61, i64 %call62), !dbg !51
  store i64 %call63, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next59:                                     ; preds = %match.next52
  %match.cmp65 = icmp eq i64 %tag, 13, !dbg !51
  br i1 %match.cmp65, label %match.arm64, label %match.next66, !dbg !51

match.arm64:                                      ; preds = %match.next59
  %payload67 = ashr i64 %d04, 8, !dbg !51
  %existing_names68 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call69 = call i64 @FeatureDecl.__field_get_name(i64 %payload67), !dbg !51
  %call70 = call i64 @List.push(i64 %existing_names68, i64 %call69), !dbg !51
  store i64 %call70, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next66:                                     ; preds = %match.next59
  %match.cmp72 = icmp eq i64 %tag, 10, !dbg !51
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !51

match.arm71:                                      ; preds = %match.next66
  %payload74 = ashr i64 %d04, 8, !dbg !51
  %existing_names75 = load i64, ptr %existing_names, align 8, !dbg !51, !tbaa !8
  %call76 = call i64 @TypeAliasDecl.__field_get_name(i64 %payload74), !dbg !51
  %call77 = call i64 @List.push(i64 %existing_names75, i64 %call76), !dbg !51
  store i64 %call77, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next73:                                     ; preds = %match.next66
  %match.cmp79 = icmp eq i64 %tag, 6, !dbg !51
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !51

match.arm78:                                      ; preds = %match.next73
  %payload81 = ashr i64 %d04, 8, !dbg !51
  br label %match.end, !dbg !51

match.next80:                                     ; preds = %match.next73
  %match.cmp83 = icmp eq i64 %tag, 8, !dbg !51
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !51

match.arm82:                                      ; preds = %match.next80
  %payload85 = ashr i64 %d04, 8, !dbg !51
  br label %match.end, !dbg !51

match.next84:                                     ; preds = %match.next80
  %match.cmp87 = icmp eq i64 %tag, 9, !dbg !51
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !51

match.arm86:                                      ; preds = %match.next84
  %payload89 = ashr i64 %d04, 8, !dbg !51
  br label %match.end, !dbg !51

match.next88:                                     ; preds = %match.next84
  %match.cmp91 = icmp eq i64 %tag, 14, !dbg !51
  br i1 %match.cmp91, label %match.arm90, label %match.end, !dbg !51

match.arm90:                                      ; preds = %match.next88
  %payload92 = ashr i64 %d04, 8, !dbg !51
  br label %match.end, !dbg !51

iter.cond99:                                      ; preds = %iter.inc101, %iter.end
  %i103 = load i64, ptr %__iter_i98, align 8, !dbg !52
  %cmp104 = icmp slt i64 %i103, %len97, !dbg !52
  br i1 %cmp104, label %iter.body100, label %iter.end102, !dbg !52

iter.body100:                                     ; preds = %iter.cond99
  %i.cur105 = load i64, ptr %__iter_i98, align 8, !dbg !52
  %elem106 = call i64 @List.__index(i64 %decls96, i64 %i.cur105), !dbg !52
  store i64 %elem106, ptr %d, align 8, !dbg !52
  %d107 = load i64, ptr %d, align 8, !dbg !52, !tbaa !8
  %match.res108 = alloca i64, align 8, !dbg !52
  store i64 0, ptr %match.res108, align 8, !dbg !52
  %tag109 = and i64 %d107, 255, !dbg !52
  %match.cmp112 = icmp eq i64 %tag109, 0, !dbg !52
  br i1 %match.cmp112, label %match.arm111, label %match.next113, !dbg !52

iter.inc101:                                      ; preds = %match.end110
  %i.inc267 = load i64, ptr %__iter_i98, align 8, !dbg !53
  %i.next268 = add i64 %i.inc267, 1, !dbg !53
  store i64 %i.next268, ptr %__iter_i98, align 8, !dbg !53
  br label %iter.cond99, !dbg !53

iter.end102:                                      ; preds = %iter.cond99
  %decls269 = load i64, ptr %decls, align 8, !dbg !54, !tbaa !8
  %self270 = load i64, ptr %self, align 8, !dbg !54, !tbaa !8
  %s.ptr271 = inttoptr i64 %self270 to ptr, !dbg !54
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 2, !dbg !54
  store i64 %decls269, ptr %field272, align 8, !dbg !54
  %decls273 = load i64, ptr %decls, align 8, !dbg !55, !tbaa !8
  %call274 = call i64 @List.len(i64 %decls273), !dbg !55
  %self275 = load i64, ptr %self, align 8, !dbg !55, !tbaa !8
  %s.ptr276 = inttoptr i64 %self275 to ptr, !dbg !55
  %field277 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr276, i32 0, i32 3, !dbg !55
  store i64 %call274, ptr %field277, align 8, !dbg !55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %file278 = load i64, ptr %file, align 8, !dbg !56, !tbaa !8
  %s.ptr279 = inttoptr i64 %file278 to ptr, !dbg !56
  %field280 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr279, i32 0, i32 0, !dbg !56
  %filename = load i64, ptr %field280, align 8, !dbg !56
  %field281 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %filename, ptr %field281, align 8, !dbg !56
  %decls282 = load i64, ptr %decls, align 8, !dbg !56, !tbaa !8
  %field283 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %decls282, ptr %field283, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56

match.end110:                                     ; preds = %match.arm263, %match.next261, %match.arm259, %match.arm255, %match.arm251, %match.arm247, %match.arm243, %match.arm239, %match.arm235, %match.arm231, %match.arm227, %match.arm217, %match.arm207, %match.arm197, %match.arm187, %merge132
  %match.val266 = load i64, ptr %match.res108, align 8, !dbg !53
  br label %iter.inc101, !dbg !53

match.arm111:                                     ; preds = %iter.body100
  %payload114 = ashr i64 %d107, 8, !dbg !52
  %call115 = call i64 @FnDecl.__field_get_effect(i64 %payload114), !dbg !57
  %fd_effect = alloca i64, align 8, !dbg !57
  store i64 %call115, ptr %fd_effect, align 8, !dbg !57
    #dbg_declare(ptr %fd_effect, !43, !DIExpression(), !58)
  %is_async = alloca i64, align 8, !dbg !59
  store i64 0, ptr %is_async, align 8, !dbg !59, !tbaa !8
    #dbg_declare(ptr %is_async, !44, !DIExpression(), !60)
  %match.res116 = alloca i64, align 8, !dbg !59
  store i64 0, ptr %match.res116, align 8, !dbg !59
  %tag117 = and i64 %call115, 255, !dbg !59
  %tag.val = call i64 @Option.Some(), !dbg !59
  %match.cmp120 = icmp eq i64 %tag117, %tag.val, !dbg !59
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !59

match.next113:                                    ; preds = %iter.body100
  %match.cmp188 = icmp eq i64 %tag109, 1, !dbg !53
  br i1 %match.cmp188, label %match.arm187, label %match.next189, !dbg !53

match.end118:                                     ; preds = %match.arm124, %match.next121, %merge
  %match.val127 = load i64, ptr %match.res116, align 8, !dbg !61
  %is_async128 = load i64, ptr %is_async, align 8, !dbg !61, !tbaa !8
  %cond129 = trunc i64 %is_async128 to i1, !dbg !61
  br i1 %cond129, label %then130, label %else131, !dbg !61

match.arm119:                                     ; preds = %match.arm111
  %payload122 = ashr i64 %call115, 8, !dbg !59
  %call123 = call i64 @str_eq(i64 %payload122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !59
  %cond = trunc i64 %call123 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

match.next121:                                    ; preds = %match.arm111
  %tag.val125 = call i64 @Option.None(), !dbg !61
  %match.cmp126 = icmp eq i64 %tag117, %tag.val125, !dbg !61
  br i1 %match.cmp126, label %match.arm124, label %match.end118, !dbg !61

then:                                             ; preds = %match.arm119
  store i64 1, ptr %is_async, align 8, !dbg !61, !tbaa !8
  br label %merge, !dbg !61

else:                                             ; preds = %match.arm119
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !61
  store i64 %ifval, ptr %match.res116, align 8, !dbg !61
  br label %match.end118, !dbg !61

match.arm124:                                     ; preds = %match.next121
  br label %match.end118, !dbg !61

then130:                                          ; preds = %match.end118
  %actx = alloca i64, align 8, !dbg !62
  %self133 = load i64, ptr %self, align 8, !dbg !62, !tbaa !8
  %s.ptr134 = inttoptr i64 %self133 to ptr, !dbg !62
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 0, !dbg !62
  %next_id = load i64, ptr %field135, align 8, !dbg !62
  %call136 = call i64 @AsyncLowerCtx.new(i64 %next_id), !dbg !62
  store i64 %call136, ptr %actx, align 8, !dbg !62, !tbaa !8
    #dbg_declare(ptr %actx, !45, !DIExpression(), !63)
  %actx137 = load i64, ptr %actx, align 8, !dbg !64, !tbaa !8
  %ref = load ptr, ptr %actx, align 8, !dbg !64, !tbaa !65
  %existing_names138 = load i64, ptr %existing_names, align 8, !dbg !64, !tbaa !8
  %ref139 = load ptr, ptr %existing_names, align 8, !dbg !64, !tbaa !65
  %call140 = call i64 @lower_async_fn(ptr %ref, i64 %payload114, ptr %ref139), !dbg !64
  %async_decls = alloca i64, align 8, !dbg !64
  store i64 %call140, ptr %async_decls, align 8, !dbg !64
    #dbg_declare(ptr %async_decls, !46, !DIExpression(), !67)
  %actx141 = load i64, ptr %actx, align 8, !dbg !68, !tbaa !8
  %call142 = call i64 @AsyncLowerCtx.get_next_id(i64 %actx141), !dbg !68
  %self143 = load i64, ptr %self, align 8, !dbg !68, !tbaa !8
  %s.ptr144 = inttoptr i64 %self143 to ptr, !dbg !68
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 0, !dbg !68
  store i64 %call142, ptr %field145, align 8, !dbg !68
  %actx146 = load i64, ptr %actx, align 8, !dbg !69, !tbaa !8
  %s.ptr147 = inttoptr i64 %actx146 to ptr, !dbg !69
  %field148 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr147, i32 0, i32 1, !dbg !69
  %errors = load i64, ptr %field148, align 8, !dbg !69
  %len149 = call i64 @List.len(i64 %errors), !dbg !69
  %__iter_i150 = alloca i64, align 8, !dbg !69
  %e = alloca i64, align 8, !dbg !69
  store i64 0, ptr %__iter_i150, align 8, !dbg !69
  br label %iter.cond151, !dbg !69

else131:                                          ; preds = %match.end118
  %decls182 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %self183 = load i64, ptr %self, align 8, !dbg !53, !tbaa !8
  %call184 = call i64 @Lowerer.lower_fn_decl(i64 %self183, i64 %payload114), !dbg !53
  %shl = shl i64 %call184, 8, !dbg !53
  %enum = or i64 %shl, 0, !dbg !53
  %call185 = call i64 @List.push(i64 %decls182, i64 %enum), !dbg !53
  br label %merge132, !dbg !53

merge132:                                         ; preds = %else131, %iter.end172
  %ifval186 = phi i64 [ 0, %iter.end172 ], [ %call185, %else131 ], !dbg !53
  store i64 %ifval186, ptr %match.res108, align 8, !dbg !53
  br label %match.end110, !dbg !53

iter.cond151:                                     ; preds = %iter.inc153, %then130
  %i155 = load i64, ptr %__iter_i150, align 8, !dbg !69
  %cmp156 = icmp slt i64 %i155, %len149, !dbg !69
  br i1 %cmp156, label %iter.body152, label %iter.end154, !dbg !69

iter.body152:                                     ; preds = %iter.cond151
  %i.cur157 = load i64, ptr %__iter_i150, align 8, !dbg !69
  %elem158 = call i64 @List.__index(i64 %errors, i64 %i.cur157), !dbg !69
  store i64 %elem158, ptr %e, align 8, !dbg !69
  %self159 = load i64, ptr %self, align 8, !dbg !69, !tbaa !8
  %s.ptr160 = inttoptr i64 %self159 to ptr, !dbg !69
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 1, !dbg !69
  %errors162 = load i64, ptr %field161, align 8, !dbg !69
  %e163 = load i64, ptr %e, align 8, !dbg !69, !tbaa !8
  %call164 = call i64 @List.push(i64 %errors162, i64 %e163), !dbg !69
  br label %iter.inc153, !dbg !69

iter.inc153:                                      ; preds = %iter.body152
  %i.inc165 = load i64, ptr %__iter_i150, align 8, !dbg !69
  %i.next166 = add i64 %i.inc165, 1, !dbg !69
  store i64 %i.next166, ptr %__iter_i150, align 8, !dbg !69
  br label %iter.cond151, !dbg !69

iter.end154:                                      ; preds = %iter.cond151
  %len167 = call i64 @List.len(i64 %call140), !dbg !53
  %__iter_i168 = alloca i64, align 8, !dbg !53
  %ad = alloca i64, align 8, !dbg !53
  store i64 0, ptr %__iter_i168, align 8, !dbg !53
  br label %iter.cond169, !dbg !53

iter.cond169:                                     ; preds = %iter.inc171, %iter.end154
  %i173 = load i64, ptr %__iter_i168, align 8, !dbg !53
  %cmp174 = icmp slt i64 %i173, %len167, !dbg !53
  br i1 %cmp174, label %iter.body170, label %iter.end172, !dbg !53

iter.body170:                                     ; preds = %iter.cond169
  %i.cur175 = load i64, ptr %__iter_i168, align 8, !dbg !53
  %elem176 = call i64 @List.__index(i64 %call140, i64 %i.cur175), !dbg !53
  store i64 %elem176, ptr %ad, align 8, !dbg !53
  %decls177 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %ad178 = load i64, ptr %ad, align 8, !dbg !53, !tbaa !8
  %call179 = call i64 @List.push(i64 %decls177, i64 %ad178), !dbg !53
  br label %iter.inc171, !dbg !53

iter.inc171:                                      ; preds = %iter.body170
  %i.inc180 = load i64, ptr %__iter_i168, align 8, !dbg !53
  %i.next181 = add i64 %i.inc180, 1, !dbg !53
  store i64 %i.next181, ptr %__iter_i168, align 8, !dbg !53
  br label %iter.cond169, !dbg !53

iter.end172:                                      ; preds = %iter.cond169
  br label %merge132, !dbg !53

match.arm187:                                     ; preds = %match.next113
  %payload190 = ashr i64 %d107, 8, !dbg !53
  %decls191 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %self192 = load i64, ptr %self, align 8, !dbg !53, !tbaa !8
  %call193 = call i64 @Lowerer.lower_struct_decl(i64 %self192, i64 %payload190), !dbg !53
  %shl194 = shl i64 %call193, 8, !dbg !53
  %enum195 = or i64 %shl194, 1, !dbg !53
  %call196 = call i64 @List.push(i64 %decls191, i64 %enum195), !dbg !53
  store i64 %call196, ptr %match.res108, align 8, !dbg !53
  br label %match.end110, !dbg !53

match.next189:                                    ; preds = %match.next113
  %match.cmp198 = icmp eq i64 %tag109, 2, !dbg !53
  br i1 %match.cmp198, label %match.arm197, label %match.next199, !dbg !53

match.arm197:                                     ; preds = %match.next189
  %payload200 = ashr i64 %d107, 8, !dbg !53
  %decls201 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %self202 = load i64, ptr %self, align 8, !dbg !53, !tbaa !8
  %call203 = call i64 @Lowerer.lower_enum_decl(i64 %self202, i64 %payload200), !dbg !53
  %shl204 = shl i64 %call203, 8, !dbg !53
  %enum205 = or i64 %shl204, 2, !dbg !53
  %call206 = call i64 @List.push(i64 %decls201, i64 %enum205), !dbg !53
  store i64 %call206, ptr %match.res108, align 8, !dbg !53
  br label %match.end110, !dbg !53

match.next199:                                    ; preds = %match.next189
  %match.cmp208 = icmp eq i64 %tag109, 6, !dbg !53
  br i1 %match.cmp208, label %match.arm207, label %match.next209, !dbg !53

match.arm207:                                     ; preds = %match.next199
  %payload210 = ashr i64 %d107, 8, !dbg !53
  %decls211 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %self212 = load i64, ptr %self, align 8, !dbg !53, !tbaa !8
  %call213 = call i64 @Lowerer.lower_impl_decl(i64 %self212, i64 %payload210), !dbg !53
  %shl214 = shl i64 %call213, 8, !dbg !53
  %enum215 = or i64 %shl214, 3, !dbg !53
  %call216 = call i64 @List.push(i64 %decls211, i64 %enum215), !dbg !53
  store i64 %call216, ptr %match.res108, align 8, !dbg !53
  br label %match.end110, !dbg !53

match.next209:                                    ; preds = %match.next199
  %match.cmp218 = icmp eq i64 %tag109, 7, !dbg !53
  br i1 %match.cmp218, label %match.arm217, label %match.next219, !dbg !53

match.arm217:                                     ; preds = %match.next209
  %payload220 = ashr i64 %d107, 8, !dbg !53
  %decls221 = load i64, ptr %decls, align 8, !dbg !53, !tbaa !8
  %self222 = load i64, ptr %self, align 8, !dbg !53, !tbaa !8
  %call223 = call i64 @Lowerer.lower_trait_decl(i64 %self222, i64 %payload220), !dbg !53
  %shl224 = shl i64 %call223, 8, !dbg !53
  %enum225 = or i64 %shl224, 4, !dbg !53
  %call226 = call i64 @List.push(i64 %decls221, i64 %enum225), !dbg !53
  store i64 %call226, ptr %match.res108, align 8, !dbg !53
  br label %match.end110, !dbg !53

match.next219:                                    ; preds = %match.next209
  %match.cmp228 = icmp eq i64 %tag109, 8, !dbg !53
  br i1 %match.cmp228, label %match.arm227, label %match.next229, !dbg !53

match.arm227:                                     ; preds = %match.next219
  %payload230 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next229:                                    ; preds = %match.next219
  %match.cmp232 = icmp eq i64 %tag109, 9, !dbg !53
  br i1 %match.cmp232, label %match.arm231, label %match.next233, !dbg !53

match.arm231:                                     ; preds = %match.next229
  %payload234 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next233:                                    ; preds = %match.next229
  %match.cmp236 = icmp eq i64 %tag109, 10, !dbg !53
  br i1 %match.cmp236, label %match.arm235, label %match.next237, !dbg !53

match.arm235:                                     ; preds = %match.next233
  %payload238 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next237:                                    ; preds = %match.next233
  %match.cmp240 = icmp eq i64 %tag109, 3, !dbg !53
  br i1 %match.cmp240, label %match.arm239, label %match.next241, !dbg !53

match.arm239:                                     ; preds = %match.next237
  %payload242 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next241:                                    ; preds = %match.next237
  %match.cmp244 = icmp eq i64 %tag109, 4, !dbg !53
  br i1 %match.cmp244, label %match.arm243, label %match.next245, !dbg !53

match.arm243:                                     ; preds = %match.next241
  %payload246 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next245:                                    ; preds = %match.next241
  %match.cmp248 = icmp eq i64 %tag109, 5, !dbg !53
  br i1 %match.cmp248, label %match.arm247, label %match.next249, !dbg !53

match.arm247:                                     ; preds = %match.next245
  %payload250 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next249:                                    ; preds = %match.next245
  %match.cmp252 = icmp eq i64 %tag109, 11, !dbg !53
  br i1 %match.cmp252, label %match.arm251, label %match.next253, !dbg !53

match.arm251:                                     ; preds = %match.next249
  %payload254 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next253:                                    ; preds = %match.next249
  %match.cmp256 = icmp eq i64 %tag109, 12, !dbg !53
  br i1 %match.cmp256, label %match.arm255, label %match.next257, !dbg !53

match.arm255:                                     ; preds = %match.next253
  %payload258 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next257:                                    ; preds = %match.next253
  %match.cmp260 = icmp eq i64 %tag109, 13, !dbg !53
  br i1 %match.cmp260, label %match.arm259, label %match.next261, !dbg !53

match.arm259:                                     ; preds = %match.next257
  %payload262 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53

match.next261:                                    ; preds = %match.next257
  %match.cmp264 = icmp eq i64 %tag109, 14, !dbg !53
  br i1 %match.cmp264, label %match.arm263, label %match.end110, !dbg !53

match.arm263:                                     ; preds = %match.next261
  %payload265 = ashr i64 %d107, 8, !dbg !53
  br label %match.end110, !dbg !53
}

declare i64 @List.__index(i64, i64)

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @StructDecl.__field_get_name(i64)

declare i64 @EnumDecl.__field_get_name(i64)

declare i64 @TraitDecl.__field_get_name(i64)

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @PeriphDecl.__field_get_name(i64)

declare i64 @ModuleConst.__field_get_name(i64)

declare i64 @ModuleVar.__field_get_name(i64)

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @TypeAliasDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_effect(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @AsyncLowerCtx.new(i64)

declare i64 @lower_async_fn(i64, i64, i64)

declare i64 @AsyncLowerCtx.get_next_id(i64)

define i64 @Lowerer.lower_fn_decl(i64 %0, i64 %1) !dbg !70 {
entry:
  %self = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %self, align 8, !dbg !56
  %d = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %d, align 8, !dbg !56
  %self1 = load i64, ptr %self, align 8, !dbg !79, !tbaa !8
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !79
  %scope_depth = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %scope_depth, align 8, !dbg !79
    #dbg_declare(ptr %scope_depth, !72, !DIExpression(), !80)
  %self2 = load i64, ptr %self, align 8, !dbg !81, !tbaa !8
  %call3 = call i64 @Lowerer.next_binding_id(i64 %self2), !dbg !81
  %id = alloca i64, align 8, !dbg !81
  store i64 %call3, ptr %id, align 8, !dbg !81
    #dbg_declare(ptr %id, !73, !DIExpression(), !82)
  %params = alloca i64, align 8, !dbg !83
  %call4 = call i64 @List.new(), !dbg !83
  store i64 %call4, ptr %params, align 8, !dbg !83, !tbaa !8
    #dbg_declare(ptr %params, !74, !DIExpression(), !84)
  %d5 = load i64, ptr %d, align 8, !dbg !85, !tbaa !8
  %s.ptr = inttoptr i64 %d5 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !85
  %params6 = load i64, ptr %field, align 8, !dbg !85
  %len = call i64 @List.len(i64 %params6), !dbg !85
  %__iter_i = alloca i64, align 8, !dbg !85
  %p = alloca i64, align 8, !dbg !85
  store i64 0, ptr %__iter_i, align 8, !dbg !85
  br label %iter.cond, !dbg !85

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !85
  %cmp = icmp slt i64 %i, %len, !dbg !85
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !85

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !85
  %elem = call i64 @List.__index(i64 %params6, i64 %i.cur), !dbg !85
  store i64 %elem, ptr %p, align 8, !dbg !85
  %self7 = load i64, ptr %self, align 8, !dbg !86, !tbaa !8
  %call8 = call i64 @Lowerer.next_binding_id(i64 %self7), !dbg !86
  %pid = alloca i64, align 8, !dbg !86
  store i64 %call8, ptr %pid, align 8, !dbg !86
    #dbg_declare(ptr %pid, !75, !DIExpression(), !87)
  %p9 = load i64, ptr %p, align 8, !dbg !88, !tbaa !8
  %call10 = call i64 @Param.__field_get_name(i64 %p9), !dbg !88
  %pname = alloca i64, align 8, !dbg !88
  store i64 %call10, ptr %pname, align 8, !dbg !88
    #dbg_declare(ptr %pname, !76, !DIExpression(), !89)
  %p11 = load i64, ptr %p, align 8, !dbg !90, !tbaa !8
  %call12 = call i64 @Param.__field_get_pos(i64 %p11), !dbg !90
  %ppos = alloca i64, align 8, !dbg !90
  store i64 %call12, ptr %ppos, align 8, !dbg !90
    #dbg_declare(ptr %ppos, !77, !DIExpression(), !91)
  %self13 = load i64, ptr %self, align 8, !dbg !90, !tbaa !8
  %call14 = call i64 @Lowerer.register_binding(i64 %self13, i64 %call10, i64 %call8), !dbg !90
  %params15 = load i64, ptr %params, align 8, !dbg !90, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 %call10, ptr %field16, align 8, !dbg !90
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !90
  store i64 %call8, ptr %field17, align 8, !dbg !90
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !90
  store i64 %call12, ptr %field18, align 8, !dbg !90
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !90, !tbaa !8
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !90
  store i64 %TYPE_VOID, ptr %field19, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  %call20 = call i64 @List.push(i64 %params15, i64 %struct.i64), !dbg !90
  br label %iter.inc, !dbg !90

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !90
  %i.next = add i64 %i.inc, 1, !dbg !90
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !90
  br label %iter.cond, !dbg !90

iter.end:                                         ; preds = %iter.cond
  %self21 = load i64, ptr %self, align 8, !dbg !92, !tbaa !8
  %d22 = load i64, ptr %d, align 8, !dbg !92, !tbaa !8
  %s.ptr23 = inttoptr i64 %d22 to ptr, !dbg !92
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 8, !dbg !92
  %body_block = load i64, ptr %field24, align 8, !dbg !92
  %call25 = call i64 @Lowerer.lower_block(i64 %self21, i64 %body_block), !dbg !92
  %body = alloca i64, align 8, !dbg !92
  store i64 %call25, ptr %body, align 8, !dbg !92
    #dbg_declare(ptr %body, !78, !DIExpression(), !93)
  %self26 = load i64, ptr %self, align 8, !dbg !92, !tbaa !8
  %call27 = call i64 @Lowerer.restore_scope(i64 %self26, i64 %call), !dbg !92
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %d29 = load i64, ptr %d, align 8, !dbg !94, !tbaa !8
  %s.ptr30 = inttoptr i64 %d29 to ptr, !dbg !94
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !94
  %name = load i64, ptr %field31, align 8, !dbg !94
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !94
  store i64 %name, ptr %field32, align 8, !dbg !94
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !94
  store i64 %call3, ptr %field33, align 8, !dbg !94
  %d34 = load i64, ptr %d, align 8, !dbg !94, !tbaa !8
  %s.ptr35 = inttoptr i64 %d34 to ptr, !dbg !94
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !94
  %pos = load i64, ptr %field36, align 8, !dbg !94
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !94
  store i64 %pos, ptr %field37, align 8, !dbg !94
  %params38 = load i64, ptr %params, align 8, !dbg !94, !tbaa !8
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 3, !dbg !94
  store i64 %params38, ptr %field39, align 8, !dbg !94
  %TYPE_VOID40 = load i64, ptr @TYPE_VOID, align 8, !dbg !94, !tbaa !8
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 4, !dbg !94
  store i64 %TYPE_VOID40, ptr %field41, align 8, !dbg !94
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 5, !dbg !94
  store i64 %call25, ptr %field42, align 8, !dbg !94
  %d43 = load i64, ptr %d, align 8, !dbg !94, !tbaa !8
  %s.ptr44 = inttoptr i64 %d43 to ptr, !dbg !94
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !94
  %is_pub = load i64, ptr %field45, align 8, !dbg !94
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 6, !dbg !94
  store i64 %is_pub, ptr %field46, align 8, !dbg !94
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 7, !dbg !94
  store i64 0, ptr %field47, align 8, !dbg !94
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 8, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !94
  %struct.i6449 = ptrtoint ptr %struct28 to i64, !dbg !94
  ret i64 %struct.i6449, !dbg !94
}

define i64 @Lowerer.lower_struct_decl(i64 %0, i64 %1) !dbg !95 {
entry:
  %self = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %self, align 8, !dbg !94
  %d = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %d, align 8, !dbg !94
  %fields = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %fields, align 8, !dbg !102, !tbaa !8
    #dbg_declare(ptr %fields, !97, !DIExpression(), !103)
  %d1 = load i64, ptr %d, align 8, !dbg !104, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !104
  %fields2 = load i64, ptr %field, align 8, !dbg !104
  %len = call i64 @List.len(i64 %fields2), !dbg !104
  %__iter_i = alloca i64, align 8, !dbg !104
  %f = alloca i64, align 8, !dbg !104
  store i64 0, ptr %__iter_i, align 8, !dbg !104
  br label %iter.cond, !dbg !104

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !104
  %cmp = icmp slt i64 %i, %len, !dbg !104
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !104

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !104
  %elem = call i64 @List.__index(i64 %fields2, i64 %i.cur), !dbg !104
  store i64 %elem, ptr %f, align 8, !dbg !104
  %f3 = load i64, ptr %f, align 8, !dbg !105, !tbaa !8
  %call4 = call i64 @FieldDecl.__field_get_name(i64 %f3), !dbg !105
  %fname = alloca i64, align 8, !dbg !105
  store i64 %call4, ptr %fname, align 8, !dbg !105
    #dbg_declare(ptr %fname, !98, !DIExpression(), !106)
  %f5 = load i64, ptr %f, align 8, !dbg !107, !tbaa !8
  %call6 = call i64 @FieldDecl.__field_get_pos(i64 %f5), !dbg !107
  %fpos = alloca i64, align 8, !dbg !107
  store i64 %call6, ptr %fpos, align 8, !dbg !107
    #dbg_declare(ptr %fpos, !99, !DIExpression(), !108)
  %fields7 = load i64, ptr %fields, align 8, !dbg !107, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %call4, ptr %field8, align 8, !dbg !107
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 %call6, ptr %field9, align 8, !dbg !107
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !107, !tbaa !8
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 %TYPE_VOID, ptr %field10, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  %call11 = call i64 @List.push(i64 %fields7, i64 %struct.i64), !dbg !107
  br label %iter.inc, !dbg !107

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !107
  %i.next = add i64 %i.inc, 1, !dbg !107
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !107
  br label %iter.cond, !dbg !107

iter.end:                                         ; preds = %iter.cond
  %methods = alloca i64, align 8, !dbg !109
  %call12 = call i64 @List.new(), !dbg !109
  store i64 %call12, ptr %methods, align 8, !dbg !109, !tbaa !8
    #dbg_declare(ptr %methods, !100, !DIExpression(), !110)
  %d13 = load i64, ptr %d, align 8, !dbg !111, !tbaa !8
  %s.ptr14 = inttoptr i64 %d13 to ptr, !dbg !111
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 5, !dbg !111
  %methods16 = load i64, ptr %field15, align 8, !dbg !111
  %call17 = call i64 @List.len(i64 %methods16), !dbg !111
  %i18 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i18, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.cond:                                         ; preds = %for.inc, %iter.end
  %i19 = load i64, ptr %i18, align 8, !dbg !111
  %cmp20 = icmp slt i64 %i19, %call17, !dbg !111
  br i1 %cmp20, label %for.body, label %for.end, !dbg !111

for.body:                                         ; preds = %for.cond
  %d21 = load i64, ptr %d, align 8, !dbg !112, !tbaa !8
  %s.ptr22 = inttoptr i64 %d21 to ptr, !dbg !112
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !112
  %methods24 = load i64, ptr %field23, align 8, !dbg !112
  %i25 = load i64, ptr %i18, align 8, !dbg !112, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods24, i64 %i25), !dbg !112
  %m = alloca i64, align 8, !dbg !112
  store i64 %idx, ptr %m, align 8, !dbg !112
    #dbg_declare(ptr %m, !101, !DIExpression(), !113)
  %methods26 = load i64, ptr %methods, align 8, !dbg !112, !tbaa !8
  %self27 = load i64, ptr %self, align 8, !dbg !112, !tbaa !8
  %call28 = call i64 @Lowerer.lower_fn_decl(i64 %self27, i64 %idx), !dbg !112
  %call29 = call i64 @List.push(i64 %methods26, i64 %call28), !dbg !112
  br label %for.inc, !dbg !112

for.inc:                                          ; preds = %for.body
  %i.cur30 = load i64, ptr %i18, align 8, !dbg !112
  %i.next31 = add i64 %i.cur30, 1, !dbg !112
  store i64 %i.next31, ptr %i18, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %d33 = load i64, ptr %d, align 8, !dbg !114, !tbaa !8
  %s.ptr34 = inttoptr i64 %d33 to ptr, !dbg !114
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !114
  %name = load i64, ptr %field35, align 8, !dbg !114
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !114
  store i64 %name, ptr %field36, align 8, !dbg !114
  %d37 = load i64, ptr %d, align 8, !dbg !114, !tbaa !8
  %s.ptr38 = inttoptr i64 %d37 to ptr, !dbg !114
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !114
  %pos = load i64, ptr %field39, align 8, !dbg !114
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !114
  store i64 %pos, ptr %field40, align 8, !dbg !114
  %fields41 = load i64, ptr %fields, align 8, !dbg !114, !tbaa !8
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !114
  store i64 %fields41, ptr %field42, align 8, !dbg !114
  %methods43 = load i64, ptr %methods, align 8, !dbg !114, !tbaa !8
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !114
  store i64 %methods43, ptr %field44, align 8, !dbg !114
  %d45 = load i64, ptr %d, align 8, !dbg !114, !tbaa !8
  %s.ptr46 = inttoptr i64 %d45 to ptr, !dbg !114
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !114
  %is_pub = load i64, ptr %field47, align 8, !dbg !114
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !114
  store i64 %is_pub, ptr %field48, align 8, !dbg !114
  %struct.i6449 = ptrtoint ptr %struct32 to i64, !dbg !114
  ret i64 %struct.i6449, !dbg !114
}

define i64 @Lowerer.lower_enum_decl(i64 %0, i64 %1) !dbg !115 {
entry:
  %self = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %self, align 8, !dbg !114
  %d = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %d, align 8, !dbg !114
  %variants = alloca i64, align 8, !dbg !120
  %call = call i64 @List.new(), !dbg !120
  store i64 %call, ptr %variants, align 8, !dbg !120, !tbaa !8
    #dbg_declare(ptr %variants, !117, !DIExpression(), !121)
  %d1 = load i64, ptr %d, align 8, !dbg !122, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !122
  %variants2 = load i64, ptr %field, align 8, !dbg !122
  %len = call i64 @List.len(i64 %variants2), !dbg !122
  %__iter_i = alloca i64, align 8, !dbg !122
  %v = alloca i64, align 8, !dbg !122
  store i64 0, ptr %__iter_i, align 8, !dbg !122
  br label %iter.cond, !dbg !122

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !122
  %cmp = icmp slt i64 %i, %len, !dbg !122
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !122

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !122
  %elem = call i64 @List.__index(i64 %variants2, i64 %i.cur), !dbg !122
  store i64 %elem, ptr %v, align 8, !dbg !122
  %v3 = load i64, ptr %v, align 8, !dbg !123, !tbaa !8
  %call4 = call i64 @VariantDecl.__field_get_name(i64 %v3), !dbg !123
  %vname = alloca i64, align 8, !dbg !123
  store i64 %call4, ptr %vname, align 8, !dbg !123
    #dbg_declare(ptr %vname, !118, !DIExpression(), !124)
  %v5 = load i64, ptr %v, align 8, !dbg !125, !tbaa !8
  %call6 = call i64 @VariantDecl.__field_get_pos(i64 %v5), !dbg !125
  %vpos = alloca i64, align 8, !dbg !125
  store i64 %call6, ptr %vpos, align 8, !dbg !125
    #dbg_declare(ptr %vpos, !119, !DIExpression(), !126)
  %variants7 = load i64, ptr %variants, align 8, !dbg !125, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %call4, ptr %field8, align 8, !dbg !125
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %call6, ptr %field9, align 8, !dbg !125
  %call10 = call i64 @List.new(), !dbg !125
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 %call10, ptr %field11, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %call12 = call i64 @List.push(i64 %variants7, i64 %struct.i64), !dbg !125
  br label %iter.inc, !dbg !125

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !125
  %i.next = add i64 %i.inc, 1, !dbg !125
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !125
  br label %iter.cond, !dbg !125

iter.end:                                         ; preds = %iter.cond
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %d14 = load i64, ptr %d, align 8, !dbg !127, !tbaa !8
  %s.ptr15 = inttoptr i64 %d14 to ptr, !dbg !127
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !127
  %name = load i64, ptr %field16, align 8, !dbg !127
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !127
  store i64 %name, ptr %field17, align 8, !dbg !127
  %d18 = load i64, ptr %d, align 8, !dbg !127, !tbaa !8
  %s.ptr19 = inttoptr i64 %d18 to ptr, !dbg !127
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !127
  %pos = load i64, ptr %field20, align 8, !dbg !127
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !127
  store i64 %pos, ptr %field21, align 8, !dbg !127
  %variants22 = load i64, ptr %variants, align 8, !dbg !127, !tbaa !8
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !127
  store i64 %variants22, ptr %field23, align 8, !dbg !127
  %d24 = load i64, ptr %d, align 8, !dbg !127, !tbaa !8
  %s.ptr25 = inttoptr i64 %d24 to ptr, !dbg !127
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !127
  %is_pub = load i64, ptr %field26, align 8, !dbg !127
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct13, i32 0, i32 3, !dbg !127
  store i64 %is_pub, ptr %field27, align 8, !dbg !127
  %struct.i6428 = ptrtoint ptr %struct13 to i64, !dbg !127
  ret i64 %struct.i6428, !dbg !127
}

define i64 @Lowerer.lower_impl_decl(i64 %0, i64 %1) !dbg !128 {
entry:
  %self = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %self, align 8, !dbg !127
  %d = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %d, align 8, !dbg !127
  %methods = alloca i64, align 8, !dbg !132
  %call = call i64 @List.new(), !dbg !132
  store i64 %call, ptr %methods, align 8, !dbg !132, !tbaa !8
    #dbg_declare(ptr %methods, !130, !DIExpression(), !133)
  %d1 = load i64, ptr %d, align 8, !dbg !134, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !134
  %methods2 = load i64, ptr %field, align 8, !dbg !134
  %call3 = call i64 @List.len(i64 %methods2), !dbg !134
  %i = alloca i64, align 8, !dbg !134
  store i64 0, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !134
  %cmp = icmp slt i64 %i4, %call3, !dbg !134
  br i1 %cmp, label %for.body, label %for.end, !dbg !134

for.body:                                         ; preds = %for.cond
  %d5 = load i64, ptr %d, align 8, !dbg !135, !tbaa !8
  %s.ptr6 = inttoptr i64 %d5 to ptr, !dbg !135
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !135
  %methods8 = load i64, ptr %field7, align 8, !dbg !135
  %i9 = load i64, ptr %i, align 8, !dbg !135, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods8, i64 %i9), !dbg !135
  %m = alloca i64, align 8, !dbg !135
  store i64 %idx, ptr %m, align 8, !dbg !135
    #dbg_declare(ptr %m, !131, !DIExpression(), !136)
  %methods10 = load i64, ptr %methods, align 8, !dbg !135, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !135, !tbaa !8
  %call12 = call i64 @Lowerer.lower_fn_decl(i64 %self11, i64 %idx), !dbg !135
  %call13 = call i64 @List.push(i64 %methods10, i64 %call12), !dbg !135
  br label %for.inc, !dbg !135

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !135
  %i.next = add i64 %i.cur, 1, !dbg !135
  store i64 %i.next, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %d14 = load i64, ptr %d, align 8, !dbg !137, !tbaa !8
  %s.ptr15 = inttoptr i64 %d14 to ptr, !dbg !137
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !137
  %pos = load i64, ptr %field16, align 8, !dbg !137
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !137
  store i64 %pos, ptr %field17, align 8, !dbg !137
  %d18 = load i64, ptr %d, align 8, !dbg !137, !tbaa !8
  %s.ptr19 = inttoptr i64 %d18 to ptr, !dbg !137
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !137
  %trait_name = load i64, ptr %field20, align 8, !dbg !137
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !137
  store i64 %trait_name, ptr %field21, align 8, !dbg !137
  %d22 = load i64, ptr %d, align 8, !dbg !137, !tbaa !8
  %s.ptr23 = inttoptr i64 %d22 to ptr, !dbg !137
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !137
  %type_name = load i64, ptr %field24, align 8, !dbg !137
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !137
  store i64 %type_name, ptr %field25, align 8, !dbg !137
  %methods26 = load i64, ptr %methods, align 8, !dbg !137, !tbaa !8
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !137
  store i64 %methods26, ptr %field27, align 8, !dbg !137
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !137
  ret i64 %struct.i64, !dbg !137
}

define i64 @Lowerer.lower_trait_decl(i64 %0, i64 %1) !dbg !138 {
entry:
  %self = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %self, align 8, !dbg !137
  %d = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %d, align 8, !dbg !137
  %methods = alloca i64, align 8, !dbg !142
  %call = call i64 @List.new(), !dbg !142
  store i64 %call, ptr %methods, align 8, !dbg !142, !tbaa !8
    #dbg_declare(ptr %methods, !140, !DIExpression(), !143)
  %d1 = load i64, ptr %d, align 8, !dbg !144, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !144
  %methods2 = load i64, ptr %field, align 8, !dbg !144
  %call3 = call i64 @List.len(i64 %methods2), !dbg !144
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144
  br label %for.cond, !dbg !144

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !144
  %cmp = icmp slt i64 %i4, %call3, !dbg !144
  br i1 %cmp, label %for.body, label %for.end, !dbg !144

for.body:                                         ; preds = %for.cond
  %d5 = load i64, ptr %d, align 8, !dbg !145, !tbaa !8
  %s.ptr6 = inttoptr i64 %d5 to ptr, !dbg !145
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !145
  %methods8 = load i64, ptr %field7, align 8, !dbg !145
  %i9 = load i64, ptr %i, align 8, !dbg !145, !tbaa !8
  %idx = call i64 @List.__index(i64 %methods8, i64 %i9), !dbg !145
  %m = alloca i64, align 8, !dbg !145
  store i64 %idx, ptr %m, align 8, !dbg !145
    #dbg_declare(ptr %m, !141, !DIExpression(), !146)
  %methods10 = load i64, ptr %methods, align 8, !dbg !145, !tbaa !8
  %self11 = load i64, ptr %self, align 8, !dbg !145, !tbaa !8
  %call12 = call i64 @Lowerer.lower_fn_decl(i64 %self11, i64 %idx), !dbg !145
  %call13 = call i64 @List.push(i64 %methods10, i64 %call12), !dbg !145
  br label %for.inc, !dbg !145

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !145
  %i.next = add i64 %i.cur, 1, !dbg !145
  store i64 %i.next, ptr %i, align 8, !dbg !145
  br label %for.cond, !dbg !145

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %d14 = load i64, ptr %d, align 8, !dbg !147, !tbaa !8
  %s.ptr15 = inttoptr i64 %d14 to ptr, !dbg !147
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !147
  %name = load i64, ptr %field16, align 8, !dbg !147
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !147
  store i64 %name, ptr %field17, align 8, !dbg !147
  %d18 = load i64, ptr %d, align 8, !dbg !147, !tbaa !8
  %s.ptr19 = inttoptr i64 %d18 to ptr, !dbg !147
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !147
  %pos = load i64, ptr %field20, align 8, !dbg !147
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !147
  store i64 %pos, ptr %field21, align 8, !dbg !147
  %methods22 = load i64, ptr %methods, align 8, !dbg !147, !tbaa !8
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !147
  store i64 %methods22, ptr %field23, align 8, !dbg !147
  %d24 = load i64, ptr %d, align 8, !dbg !147, !tbaa !8
  %s.ptr25 = inttoptr i64 %d24 to ptr, !dbg !147
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !147
  %is_pub = load i64, ptr %field26, align 8, !dbg !147
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !147
  store i64 %is_pub, ptr %field27, align 8, !dbg !147
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !147
  ret i64 %struct.i64, !dbg !147
}

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

define i64 @Lowerer.lower_block(i64 %0, i64 %1) !dbg !148 {
entry:
  %self = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %self, align 8, !dbg !147
  %b = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %b, align 8, !dbg !147
  %self1 = load i64, ptr %self, align 8, !dbg !153, !tbaa !8
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !153
  %scope_depth = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %scope_depth, align 8, !dbg !153
    #dbg_declare(ptr %scope_depth, !150, !DIExpression(), !154)
  %stmts = alloca i64, align 8, !dbg !155
  %call2 = call i64 @List.new(), !dbg !155
  store i64 %call2, ptr %stmts, align 8, !dbg !155, !tbaa !8
    #dbg_declare(ptr %stmts, !151, !DIExpression(), !156)
  %b3 = load i64, ptr %b, align 8, !dbg !157, !tbaa !8
  %s.ptr = inttoptr i64 %b3 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !157
  %stmts4 = load i64, ptr %field, align 8, !dbg !157
  %call5 = call i64 @List.len(i64 %stmts4), !dbg !157
  %i = alloca i64, align 8, !dbg !157
  store i64 0, ptr %i, align 8, !dbg !157
  br label %for.cond, !dbg !157

for.cond:                                         ; preds = %for.inc, %entry
  %i6 = load i64, ptr %i, align 8, !dbg !157
  %cmp = icmp slt i64 %i6, %call5, !dbg !157
  br i1 %cmp, label %for.body, label %for.end, !dbg !157

for.body:                                         ; preds = %for.cond
  %b7 = load i64, ptr %b, align 8, !dbg !158, !tbaa !8
  %s.ptr8 = inttoptr i64 %b7 to ptr, !dbg !158
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !158
  %stmts10 = load i64, ptr %field9, align 8, !dbg !158
  %i11 = load i64, ptr %i, align 8, !dbg !158, !tbaa !8
  %idx = call i64 @List.__index(i64 %stmts10, i64 %i11), !dbg !158
  %s = alloca i64, align 8, !dbg !158
  store i64 %idx, ptr %s, align 8, !dbg !158
    #dbg_declare(ptr %s, !152, !DIExpression(), !159)
  %stmts12 = load i64, ptr %stmts, align 8, !dbg !158, !tbaa !8
  %self13 = load i64, ptr %self, align 8, !dbg !158, !tbaa !8
  %call14 = call i64 @Lowerer.lower_stmt(i64 %self13, i64 %idx), !dbg !158
  %call15 = call i64 @List.push(i64 %stmts12, i64 %call14), !dbg !158
  br label %for.inc, !dbg !158

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !158
  %i.next = add i64 %i.cur, 1, !dbg !158
  store i64 %i.next, ptr %i, align 8, !dbg !158
  br label %for.cond, !dbg !158

for.end:                                          ; preds = %for.cond
  %self16 = load i64, ptr %self, align 8, !dbg !158, !tbaa !8
  %call17 = call i64 @Lowerer.restore_scope(i64 %self16, i64 %call), !dbg !158
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %b18 = load i64, ptr %b, align 8, !dbg !160, !tbaa !8
  %s.ptr19 = inttoptr i64 %b18 to ptr, !dbg !160
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !160
  %lb_pos = load i64, ptr %field20, align 8, !dbg !160
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !160
  store i64 %lb_pos, ptr %field21, align 8, !dbg !160
  %stmts22 = load i64, ptr %stmts, align 8, !dbg !160, !tbaa !8
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !160
  store i64 %stmts22, ptr %field23, align 8, !dbg !160
  %etag = call i64 @Option.None(), !dbg !160
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !160
  store i64 %etag, ptr %field24, align 8, !dbg !160
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !160, !tbaa !8
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !160
  store i64 %TYPE_VOID, ptr %field25, align 8, !dbg !160
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !160
  ret i64 %struct.i64, !dbg !160
}

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_pos(i64)

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_pos(i64)

define i64 @Lowerer.lower_stmt(i64 %0, i64 %1) !dbg !161 {
entry:
  %self = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %self, align 8, !dbg !160
  %s = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %s, align 8, !dbg !160
  %s1 = load i64, ptr %s, align 8, !dbg !160, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res, align 8, !dbg !160
  %tag = and i64 %s1, 255, !dbg !160
  %match.cmp = icmp eq i64 %tag, 0, !dbg !160
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !160

match.end:                                        ; preds = %match.next49
  %match.val = load i64, ptr %match.res, align 8, !dbg !164
  ret i64 %match.val, !dbg !164

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !160
  %self2 = load i64, ptr %self, align 8, !dbg !165, !tbaa !8
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !165
  %expr = load i64, ptr %field, align 8, !dbg !165
  %call = call i64 @Lowerer.lower_expr(i64 %self2, i64 %expr), !dbg !165
  %expr3 = alloca i64, align 8, !dbg !165
  store i64 %call, ptr %expr3, align 8, !dbg !165
    #dbg_declare(ptr %expr3, !163, !DIExpression(), !166)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !167
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !167
  store i64 %call, ptr %field4, align 8, !dbg !167
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !167
  %shl = shl i64 %struct.i64, 8, !dbg !167
  %enum = or i64 %shl, 0, !dbg !167
  ret i64 %enum, !dbg !167

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !167
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !167

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %s1, 8, !dbg !167
  %self9 = load i64, ptr %self, align 8, !dbg !168, !tbaa !8
  %call10 = call i64 @Lowerer.lower_return(i64 %self9, i64 %payload8), !dbg !168
  ret i64 %call10, !dbg !168

match.next7:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !168
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !168

match.arm11:                                      ; preds = %match.next7
  %payload14 = ashr i64 %s1, 8, !dbg !168
  %self15 = load i64, ptr %self, align 8, !dbg !169, !tbaa !8
  %call16 = call i64 @Lowerer.lower_assign(i64 %self15, i64 %payload14), !dbg !169
  ret i64 %call16, !dbg !169

match.next13:                                     ; preds = %match.next7
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !169
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !169

match.arm17:                                      ; preds = %match.next13
  %payload20 = ashr i64 %s1, 8, !dbg !169
  %self21 = load i64, ptr %self, align 8, !dbg !170, !tbaa !8
  %call22 = call i64 @Lowerer.lower_var_decl(i64 %self21, i64 %payload20), !dbg !170
  ret i64 %call22, !dbg !170

match.next19:                                     ; preds = %match.next13
  %match.cmp24 = icmp eq i64 %tag, 4, !dbg !170
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !170

match.arm23:                                      ; preds = %match.next19
  %payload26 = ashr i64 %s1, 8, !dbg !170
  %self27 = load i64, ptr %self, align 8, !dbg !171, !tbaa !8
  %call28 = call i64 @Lowerer.lower_const_decl(i64 %self27, i64 %payload26), !dbg !171
  ret i64 %call28, !dbg !171

match.next25:                                     ; preds = %match.next19
  %match.cmp30 = icmp eq i64 %tag, 5, !dbg !171
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !171

match.arm29:                                      ; preds = %match.next25
  %payload32 = ashr i64 %s1, 8, !dbg !171
  %self33 = load i64, ptr %self, align 8, !dbg !172, !tbaa !8
  %call34 = call i64 @Lowerer.lower_for(i64 %self33, i64 %payload32), !dbg !172
  ret i64 %call34, !dbg !172

match.next31:                                     ; preds = %match.next25
  %match.cmp36 = icmp eq i64 %tag, 6, !dbg !172
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !172

match.arm35:                                      ; preds = %match.next31
  %payload38 = ashr i64 %s1, 8, !dbg !172
  %self39 = load i64, ptr %self, align 8, !dbg !173, !tbaa !8
  %call40 = call i64 @Lowerer.lower_break(i64 %self39, i64 %payload38), !dbg !173
  ret i64 %call40, !dbg !173

match.next37:                                     ; preds = %match.next31
  %match.cmp42 = icmp eq i64 %tag, 7, !dbg !173
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !173

match.arm41:                                      ; preds = %match.next37
  %payload44 = ashr i64 %s1, 8, !dbg !173
  %self45 = load i64, ptr %self, align 8, !dbg !174, !tbaa !8
  %call46 = call i64 @Lowerer.lower_continue(i64 %self45, i64 %payload44), !dbg !174
  ret i64 %call46, !dbg !174

match.next43:                                     ; preds = %match.next37
  %match.cmp48 = icmp eq i64 %tag, 8, !dbg !174
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !174

match.arm47:                                      ; preds = %match.next43
  %payload50 = ashr i64 %s1, 8, !dbg !174
  %self51 = load i64, ptr %self, align 8, !dbg !175, !tbaa !8
  %call52 = call i64 @Lowerer.lower_defer(i64 %self51, i64 %payload50), !dbg !175
  ret i64 %call52, !dbg !175

match.next49:                                     ; preds = %match.next43
  %match.cmp54 = icmp eq i64 %tag, 9, !dbg !175
  br i1 %match.cmp54, label %match.arm53, label %match.end, !dbg !175

match.arm53:                                      ; preds = %match.next49
  %payload55 = ashr i64 %s1, 8, !dbg !175
  %self56 = load i64, ptr %self, align 8, !dbg !164, !tbaa !8
  %call57 = call i64 @Lowerer.lower_errdefer(i64 %self56, i64 %payload55), !dbg !164
  ret i64 %call57, !dbg !164
}

declare i64 @Lowerer.lower_expr(i64, i64)

define i64 @Lowerer.lower_return(i64 %0, i64 %1) !dbg !176 {
entry:
  %self = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %self, align 8, !dbg !179
  %s = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %s, align 8, !dbg !179
  %value = alloca i64, align 8, !dbg !188
  %etag = call i64 @Option.None(), !dbg !188
  store i64 %etag, ptr %value, align 8, !dbg !188, !tbaa !8
    #dbg_declare(ptr %value, !178, !DIExpression(), !189)
  %s1 = load i64, ptr %s, align 8, !dbg !188, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !188
  %value2 = load i64, ptr %field, align 8, !dbg !188
  %match.res = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res, align 8, !dbg !188
  %tag = and i64 %value2, 255, !dbg !188
  %tag.val = call i64 @Option.Some(), !dbg !188
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !188
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !188

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !190
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !191
  %s8 = load i64, ptr %s, align 8, !dbg !191, !tbaa !8
  %s.ptr9 = inttoptr i64 %s8 to ptr, !dbg !191
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !191
  %pos = load i64, ptr %field10, align 8, !dbg !191
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !191
  store i64 %pos, ptr %field11, align 8, !dbg !191
  %value12 = load i64, ptr %value, align 8, !dbg !191, !tbaa !8
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !191
  store i64 %value12, ptr %field13, align 8, !dbg !191
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !191
  %shl14 = shl i64 %struct.i64, 8, !dbg !191
  %enum15 = or i64 %shl14, 4, !dbg !191
  ret i64 %enum15, !dbg !191

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %value2, 8, !dbg !188
  %tag3 = call i64 @Option.Some(), !dbg !190
  %self4 = load i64, ptr %self, align 8, !dbg !190, !tbaa !8
  %call = call i64 @Lowerer.lower_expr(i64 %self4, i64 %payload), !dbg !190
  %shl = shl i64 %call, 8, !dbg !190
  %enum = or i64 %shl, %tag3, !dbg !190
  store i64 %enum, ptr %value, align 8, !dbg !190, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !190
  br label %match.end, !dbg !190

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !190
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !190
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !190

match.arm5:                                       ; preds = %match.next
  br label %match.end, !dbg !190
}

define i64 @Lowerer.lower_assign(i64 %0, i64 %1) !dbg !180 {
entry:
  %self = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %self, align 8, !dbg !192
  %s = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %s, align 8, !dbg !192
  %self1 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %s2 = load i64, ptr %s, align 8, !dbg !197, !tbaa !8
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !197
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !197
  %target = load i64, ptr %field, align 8, !dbg !197
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %target), !dbg !197
  %target3 = alloca i64, align 8, !dbg !197
  store i64 %call, ptr %target3, align 8, !dbg !197
    #dbg_declare(ptr %target3, !182, !DIExpression(), !198)
  %s4 = load i64, ptr %s, align 8, !dbg !197, !tbaa !8
  %s.ptr5 = inttoptr i64 %s4 to ptr, !dbg !197
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !197
  %op = load i64, ptr %field6, align 8, !dbg !197
  %eq = icmp eq i64 %op, 66, !dbg !197
  %eq.i64 = zext i1 %eq to i64, !dbg !197
  %cond = trunc i64 %eq.i64 to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

then:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !199, !tbaa !8
  %s8 = load i64, ptr %s, align 8, !dbg !199, !tbaa !8
  %s.ptr9 = inttoptr i64 %s8 to ptr, !dbg !199
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !199
  %value = load i64, ptr %field10, align 8, !dbg !199
  %call11 = call i64 @Lowerer.lower_expr(i64 %self7, i64 %value), !dbg !199
  %value12 = alloca i64, align 8, !dbg !199
  store i64 %call11, ptr %value12, align 8, !dbg !199
    #dbg_declare(ptr %value12, !183, !DIExpression(), !200)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !201
  store i64 %call, ptr %field13, align 8, !dbg !201
  %s14 = load i64, ptr %s, align 8, !dbg !201, !tbaa !8
  %s.ptr15 = inttoptr i64 %s14 to ptr, !dbg !201
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !201
  %op_pos = load i64, ptr %field16, align 8, !dbg !201
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !201
  store i64 %op_pos, ptr %field17, align 8, !dbg !201
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !201
  store i64 %call11, ptr %field18, align 8, !dbg !201
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !201
  %shl = shl i64 %struct.i64, 8, !dbg !201
  %enum = or i64 %shl, 3, !dbg !201
  ret i64 %enum, !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  %s19 = load i64, ptr %s, align 8, !dbg !202, !tbaa !8
  %s.ptr20 = inttoptr i64 %s19 to ptr, !dbg !202
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !202
  %op22 = load i64, ptr %field21, align 8, !dbg !202
  %call23 = call i64 @compound_to_binary_op(i64 %op22), !dbg !202
  %bin_op = alloca i64, align 8, !dbg !202
  store i64 %call23, ptr %bin_op, align 8, !dbg !202
    #dbg_declare(ptr %bin_op, !184, !DIExpression(), !203)
  %self24 = load i64, ptr %self, align 8, !dbg !204, !tbaa !8
  %s25 = load i64, ptr %s, align 8, !dbg !204, !tbaa !8
  %s.ptr26 = inttoptr i64 %s25 to ptr, !dbg !204
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !204
  %value28 = load i64, ptr %field27, align 8, !dbg !204
  %call29 = call i64 @Lowerer.lower_expr(i64 %self24, i64 %value28), !dbg !204
  %rhs = alloca i64, align 8, !dbg !204
  store i64 %call29, ptr %rhs, align 8, !dbg !204
    #dbg_declare(ptr %rhs, !185, !DIExpression(), !205)
  %self30 = load i64, ptr %self, align 8, !dbg !206, !tbaa !8
  %s31 = load i64, ptr %s, align 8, !dbg !206, !tbaa !8
  %s.ptr32 = inttoptr i64 %s31 to ptr, !dbg !206
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !206
  %target34 = load i64, ptr %field33, align 8, !dbg !206
  %call35 = call i64 @Lowerer.lower_expr(i64 %self30, i64 %target34), !dbg !206
  %target2 = alloca i64, align 8, !dbg !206
  store i64 %call35, ptr %target2, align 8, !dbg !206
    #dbg_declare(ptr %target2, !186, !DIExpression(), !207)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !208
  store i64 %call35, ptr %field37, align 8, !dbg !208
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !208
  store i64 %call23, ptr %field38, align 8, !dbg !208
  %s39 = load i64, ptr %s, align 8, !dbg !208, !tbaa !8
  %s.ptr40 = inttoptr i64 %s39 to ptr, !dbg !208
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !208
  %op_pos42 = load i64, ptr %field41, align 8, !dbg !208
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !208
  store i64 %op_pos42, ptr %field43, align 8, !dbg !208
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !208
  store i64 %call29, ptr %field44, align 8, !dbg !208
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !208, !tbaa !8
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !208
  store i64 %TYPE_VOID, ptr %field45, align 8, !dbg !208
  %struct.i6446 = ptrtoint ptr %struct36 to i64, !dbg !208
  %shl47 = shl i64 %struct.i6446, 8, !dbg !208
  %enum48 = or i64 %shl47, 5, !dbg !208
  %bin = alloca i64, align 8, !dbg !208
  store i64 %enum48, ptr %bin, align 8, !dbg !208
    #dbg_declare(ptr %bin, !187, !DIExpression(), !209)
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !179
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !179
  store i64 %call, ptr %field50, align 8, !dbg !179
  %s51 = load i64, ptr %s, align 8, !dbg !179, !tbaa !8
  %s.ptr52 = inttoptr i64 %s51 to ptr, !dbg !179
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !179
  %op_pos54 = load i64, ptr %field53, align 8, !dbg !179
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !179
  store i64 %op_pos54, ptr %field55, align 8, !dbg !179
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !179
  store i64 %enum48, ptr %field56, align 8, !dbg !179
  %struct.i6457 = ptrtoint ptr %struct49 to i64, !dbg !179
  %shl58 = shl i64 %struct.i6457, 8, !dbg !179
  %enum59 = or i64 %shl58, 3, !dbg !179
  ret i64 %enum59, !dbg !179
}

define i64 @Lowerer.lower_var_decl(i64 %0, i64 %1) !dbg !210 {
entry:
  %self = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %self, align 8, !dbg !164
  %s = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %s, align 8, !dbg !164
  %self1 = load i64, ptr %self, align 8, !dbg !214, !tbaa !8
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !214
  %id = alloca i64, align 8, !dbg !214
  store i64 %call, ptr %id, align 8, !dbg !214
    #dbg_declare(ptr %id, !212, !DIExpression(), !215)
  %init = alloca i64, align 8, !dbg !216
  %etag = call i64 @Option.None(), !dbg !216
  store i64 %etag, ptr %init, align 8, !dbg !216, !tbaa !8
    #dbg_declare(ptr %init, !213, !DIExpression(), !217)
  %s2 = load i64, ptr %s, align 8, !dbg !216, !tbaa !8
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !216
  %value = load i64, ptr %field, align 8, !dbg !216
  %match.res = alloca i64, align 8, !dbg !216
  store i64 0, ptr %match.res, align 8, !dbg !216
  %tag = and i64 %value, 255, !dbg !216
  %tag.val = call i64 @Option.Some(), !dbg !216
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !216
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !216

match.end:                                        ; preds = %match.arm6, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !218
  %self9 = load i64, ptr %self, align 8, !dbg !218, !tbaa !8
  %s10 = load i64, ptr %s, align 8, !dbg !218, !tbaa !8
  %s.ptr11 = inttoptr i64 %s10 to ptr, !dbg !218
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !218
  %name = load i64, ptr %field12, align 8, !dbg !218
  %call13 = call i64 @Lowerer.register_binding(i64 %self9, i64 %name, i64 %call), !dbg !218
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !219
  %s14 = load i64, ptr %s, align 8, !dbg !219, !tbaa !8
  %s.ptr15 = inttoptr i64 %s14 to ptr, !dbg !219
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !219
  %name17 = load i64, ptr %field16, align 8, !dbg !219
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !219
  store i64 %name17, ptr %field18, align 8, !dbg !219
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !219
  store i64 %call, ptr %field19, align 8, !dbg !219
  %s20 = load i64, ptr %s, align 8, !dbg !219, !tbaa !8
  %s.ptr21 = inttoptr i64 %s20 to ptr, !dbg !219
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !219
  %pos = load i64, ptr %field22, align 8, !dbg !219
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !219
  store i64 %pos, ptr %field23, align 8, !dbg !219
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !219, !tbaa !8
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !219
  store i64 %TYPE_VOID, ptr %field24, align 8, !dbg !219
  %init25 = load i64, ptr %init, align 8, !dbg !219, !tbaa !8
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !219
  store i64 %init25, ptr %field26, align 8, !dbg !219
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !219
  %shl27 = shl i64 %struct.i64, 8, !dbg !219
  %enum28 = or i64 %shl27, 1, !dbg !219
  ret i64 %enum28, !dbg !219

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %value, 8, !dbg !216
  %tag3 = call i64 @Option.Some(), !dbg !218
  %self4 = load i64, ptr %self, align 8, !dbg !218, !tbaa !8
  %call5 = call i64 @Lowerer.lower_expr(i64 %self4, i64 %payload), !dbg !218
  %shl = shl i64 %call5, 8, !dbg !218
  %enum = or i64 %shl, %tag3, !dbg !218
  store i64 %enum, ptr %init, align 8, !dbg !218, !tbaa !8
  store i64 %enum, ptr %match.res, align 8, !dbg !218
  br label %match.end, !dbg !218

match.next:                                       ; preds = %entry
  %tag.val7 = call i64 @Option.None(), !dbg !218
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !218
  br i1 %match.cmp8, label %match.arm6, label %match.end, !dbg !218

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !218
}

define i64 @Lowerer.lower_const_decl(i64 %0, i64 %1) !dbg !193 {
entry:
  %self = alloca i64, align 8, !dbg !219
  store i64 %0, ptr %self, align 8, !dbg !219
  %s = alloca i64, align 8, !dbg !219
  store i64 %1, ptr %s, align 8, !dbg !219
  %self1 = load i64, ptr %self, align 8, !dbg !220, !tbaa !8
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !220
  %id = alloca i64, align 8, !dbg !220
  store i64 %call, ptr %id, align 8, !dbg !220
    #dbg_declare(ptr %id, !195, !DIExpression(), !221)
  %self2 = load i64, ptr %self, align 8, !dbg !222, !tbaa !8
  %s3 = load i64, ptr %s, align 8, !dbg !222, !tbaa !8
  %s.ptr = inttoptr i64 %s3 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !222
  %value = load i64, ptr %field, align 8, !dbg !222
  %call4 = call i64 @Lowerer.lower_expr(i64 %self2, i64 %value), !dbg !222
  %init = alloca i64, align 8, !dbg !222
  store i64 %call4, ptr %init, align 8, !dbg !222
    #dbg_declare(ptr %init, !196, !DIExpression(), !223)
  %self5 = load i64, ptr %self, align 8, !dbg !222, !tbaa !8
  %s6 = load i64, ptr %s, align 8, !dbg !222, !tbaa !8
  %s.ptr7 = inttoptr i64 %s6 to ptr, !dbg !222
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !222
  %name = load i64, ptr %field8, align 8, !dbg !222
  %call9 = call i64 @Lowerer.register_binding(i64 %self5, i64 %name, i64 %call), !dbg !222
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !192
  %s10 = load i64, ptr %s, align 8, !dbg !192, !tbaa !8
  %s.ptr11 = inttoptr i64 %s10 to ptr, !dbg !192
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !192
  %name13 = load i64, ptr %field12, align 8, !dbg !192
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !192
  store i64 %name13, ptr %field14, align 8, !dbg !192
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !192
  store i64 %call, ptr %field15, align 8, !dbg !192
  %s16 = load i64, ptr %s, align 8, !dbg !192, !tbaa !8
  %s.ptr17 = inttoptr i64 %s16 to ptr, !dbg !192
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !192
  %pos = load i64, ptr %field18, align 8, !dbg !192
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !192
  store i64 %pos, ptr %field19, align 8, !dbg !192
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !192, !tbaa !8
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !192
  store i64 %TYPE_VOID, ptr %field20, align 8, !dbg !192
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !192
  store i64 %call4, ptr %field21, align 8, !dbg !192
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !192
  %shl = shl i64 %struct.i64, 8, !dbg !192
  %enum = or i64 %shl, 2, !dbg !192
  ret i64 %enum, !dbg !192
}

define i64 @Lowerer.lower_for(i64 %0, i64 %1) !dbg !224 {
entry:
  %self = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %self, align 8, !dbg !191
  %s = alloca i64, align 8, !dbg !191
  store i64 %1, ptr %s, align 8, !dbg !191
  %s1 = load i64, ptr %s, align 8, !dbg !191, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !191
  %range = load i64, ptr %field, align 8, !dbg !191
  %match.res = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res, align 8, !dbg !191
  %tag = and i64 %range, 255, !dbg !191
  %tag.val = call i64 @Option.Some(), !dbg !191
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !191
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !191

match.end:                                        ; preds = %match.arm9, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !229
  %s12 = load i64, ptr %s, align 8, !dbg !229, !tbaa !8
  %s.ptr13 = inttoptr i64 %s12 to ptr, !dbg !229
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !229
  %iter = load i64, ptr %field14, align 8, !dbg !229
  %match.res15 = alloca i64, align 8, !dbg !229
  store i64 0, ptr %match.res15, align 8, !dbg !229
  %tag16 = and i64 %iter, 255, !dbg !229
  %tag.val19 = call i64 @Option.Some(), !dbg !229
  %match.cmp20 = icmp eq i64 %tag16, %tag.val19, !dbg !229
  br i1 %match.cmp20, label %match.arm18, label %match.next21, !dbg !229

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %range, 8, !dbg !191
  %self2 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %s3 = load i64, ptr %s, align 8, !dbg !229, !tbaa !8
  %s.ptr4 = inttoptr i64 %s3 to ptr, !dbg !229
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !229
  %body = load i64, ptr %field5, align 8, !dbg !229
  %s6 = load i64, ptr %s, align 8, !dbg !229, !tbaa !8
  %s.ptr7 = inttoptr i64 %s6 to ptr, !dbg !229
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !229
  %pos = load i64, ptr %field8, align 8, !dbg !229
  %call = call i64 @Lowerer.lower_for_range(i64 %self2, i64 %payload, i64 %body, i64 %pos), !dbg !229
  ret i64 %call, !dbg !229

match.next:                                       ; preds = %entry
  %tag.val10 = call i64 @Option.None(), !dbg !229
  %match.cmp11 = icmp eq i64 %tag, %tag.val10, !dbg !229
  br i1 %match.cmp11, label %match.arm9, label %match.end, !dbg !229

match.arm9:                                       ; preds = %match.next
  br label %match.end, !dbg !229

match.end17:                                      ; preds = %match.arm33, %match.next21
  %match.val36 = load i64, ptr %match.res15, align 8, !dbg !230
  %s37 = load i64, ptr %s, align 8, !dbg !230, !tbaa !8
  %s.ptr38 = inttoptr i64 %s37 to ptr, !dbg !230
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !230
  %cond = load i64, ptr %field39, align 8, !dbg !230
  %match.res40 = alloca i64, align 8, !dbg !230
  store i64 0, ptr %match.res40, align 8, !dbg !230
  %tag41 = and i64 %cond, 255, !dbg !230
  %tag.val44 = call i64 @Option.Some(), !dbg !230
  %match.cmp45 = icmp eq i64 %tag41, %tag.val44, !dbg !230
  br i1 %match.cmp45, label %match.arm43, label %match.next46, !dbg !230

match.arm18:                                      ; preds = %match.end
  %payload22 = ashr i64 %iter, 8, !dbg !229
  %self23 = load i64, ptr %self, align 8, !dbg !230, !tbaa !8
  %s24 = load i64, ptr %s, align 8, !dbg !230, !tbaa !8
  %s.ptr25 = inttoptr i64 %s24 to ptr, !dbg !230
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !230
  %body27 = load i64, ptr %field26, align 8, !dbg !230
  %s28 = load i64, ptr %s, align 8, !dbg !230, !tbaa !8
  %s.ptr29 = inttoptr i64 %s28 to ptr, !dbg !230
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !230
  %pos31 = load i64, ptr %field30, align 8, !dbg !230
  %call32 = call i64 @Lowerer.lower_for_iter(i64 %self23, i64 %payload22, i64 %body27, i64 %pos31), !dbg !230
  ret i64 %call32, !dbg !230

match.next21:                                     ; preds = %match.end
  %tag.val34 = call i64 @Option.None(), !dbg !230
  %match.cmp35 = icmp eq i64 %tag16, %tag.val34, !dbg !230
  br i1 %match.cmp35, label %match.arm33, label %match.end17, !dbg !230

match.arm33:                                      ; preds = %match.next21
  br label %match.end17, !dbg !230

match.end42:                                      ; preds = %match.arm67, %match.next46
  %match.val70 = load i64, ptr %match.res40, align 8, !dbg !231
  %self71 = load i64, ptr %self, align 8, !dbg !232, !tbaa !8
  %s72 = load i64, ptr %s, align 8, !dbg !232, !tbaa !8
  %s.ptr73 = inttoptr i64 %s72 to ptr, !dbg !232
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !232
  %body75 = load i64, ptr %field74, align 8, !dbg !232
  %call76 = call i64 @Lowerer.lower_block(i64 %self71, i64 %body75), !dbg !232
  %body77 = alloca i64, align 8, !dbg !232
  store i64 %call76, ptr %body77, align 8, !dbg !232
    #dbg_declare(ptr %body77, !228, !DIExpression(), !233)
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %s79 = load i64, ptr %s, align 8, !dbg !234, !tbaa !8
  %s.ptr80 = inttoptr i64 %s79 to ptr, !dbg !234
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !234
  %pos82 = load i64, ptr %field81, align 8, !dbg !234
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !234
  store i64 %pos82, ptr %field83, align 8, !dbg !234
  %etag = call i64 @Option.None(), !dbg !234
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !234
  store i64 %etag, ptr %field84, align 8, !dbg !234
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 2, !dbg !234
  store i64 %call76, ptr %field85, align 8, !dbg !234
  %struct.i6486 = ptrtoint ptr %struct78 to i64, !dbg !234
  %shl87 = shl i64 %struct.i6486, 8, !dbg !234
  %enum88 = or i64 %shl87, 5, !dbg !234
  ret i64 %enum88, !dbg !234

match.arm43:                                      ; preds = %match.end17
  %payload47 = ashr i64 %cond, 8, !dbg !230
  %self48 = load i64, ptr %self, align 8, !dbg !235, !tbaa !8
  %call49 = call i64 @Lowerer.lower_expr(i64 %self48, i64 %payload47), !dbg !235
  %cond_expr = alloca i64, align 8, !dbg !235
  store i64 %call49, ptr %cond_expr, align 8, !dbg !235
    #dbg_declare(ptr %cond_expr, !226, !DIExpression(), !236)
  %self50 = load i64, ptr %self, align 8, !dbg !237, !tbaa !8
  %s51 = load i64, ptr %s, align 8, !dbg !237, !tbaa !8
  %s.ptr52 = inttoptr i64 %s51 to ptr, !dbg !237
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !237
  %body54 = load i64, ptr %field53, align 8, !dbg !237
  %call55 = call i64 @Lowerer.lower_block(i64 %self50, i64 %body54), !dbg !237
  %body56 = alloca i64, align 8, !dbg !237
  store i64 %call55, ptr %body56, align 8, !dbg !237
    #dbg_declare(ptr %body56, !227, !DIExpression(), !238)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !231
  %s57 = load i64, ptr %s, align 8, !dbg !231, !tbaa !8
  %s.ptr58 = inttoptr i64 %s57 to ptr, !dbg !231
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !231
  %pos60 = load i64, ptr %field59, align 8, !dbg !231
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !231
  store i64 %pos60, ptr %field61, align 8, !dbg !231
  %tag62 = call i64 @Option.Some(), !dbg !231
  %shl = shl i64 %call49, 8, !dbg !231
  %enum = or i64 %shl, %tag62, !dbg !231
  %field63 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !231
  store i64 %enum, ptr %field63, align 8, !dbg !231
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !231
  store i64 %call55, ptr %field64, align 8, !dbg !231
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !231
  %shl65 = shl i64 %struct.i64, 8, !dbg !231
  %enum66 = or i64 %shl65, 5, !dbg !231
  ret i64 %enum66, !dbg !231

match.next46:                                     ; preds = %match.end17
  %tag.val68 = call i64 @Option.None(), !dbg !231
  %match.cmp69 = icmp eq i64 %tag41, %tag.val68, !dbg !231
  br i1 %match.cmp69, label %match.arm67, label %match.end42, !dbg !231

match.arm67:                                      ; preds = %match.next46
  br label %match.end42, !dbg !231
}

define i64 @Lowerer.lower_break(i64 %0, i64 %1) !dbg !239 {
entry:
  %self = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %self, align 8, !dbg !240
  %s = alloca i64, align 8, !dbg !240
  store i64 %1, ptr %s, align 8, !dbg !240
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !266
  %s1 = load i64, ptr %s, align 8, !dbg !266, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !266
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !266
  %pos = load i64, ptr %field, align 8, !dbg !266
  %field2 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !266
  store i64 %pos, ptr %field2, align 8, !dbg !266
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !266
  %shl = shl i64 %struct.i64, 8, !dbg !266
  %enum = or i64 %shl, 6, !dbg !266
  ret i64 %enum, !dbg !266
}

define i64 @Lowerer.lower_continue(i64 %0, i64 %1) !dbg !267 {
entry:
  %self = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %self, align 8, !dbg !266
  %s = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %s, align 8, !dbg !266
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !268
  %s1 = load i64, ptr %s, align 8, !dbg !268, !tbaa !8
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !268
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !268
  %pos = load i64, ptr %field, align 8, !dbg !268
  %field2 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !268
  store i64 %pos, ptr %field2, align 8, !dbg !268
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !268
  %shl = shl i64 %struct.i64, 8, !dbg !268
  %enum = or i64 %shl, 7, !dbg !268
  ret i64 %enum, !dbg !268
}

define i64 @Lowerer.lower_defer(i64 %0, i64 %1) !dbg !269 {
entry:
  %self = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %self, align 8, !dbg !268
  %s = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %s, align 8, !dbg !268
  %self1 = load i64, ptr %self, align 8, !dbg !274, !tbaa !8
  %s2 = load i64, ptr %s, align 8, !dbg !274, !tbaa !8
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !274
  %call = load i64, ptr %field, align 8, !dbg !274
  %call3 = call i64 @Lowerer.lower_expr(i64 %self1, i64 %call), !dbg !274
  %expr = alloca i64, align 8, !dbg !274
  store i64 %call3, ptr %expr, align 8, !dbg !274
    #dbg_declare(ptr %expr, !271, !DIExpression(), !275)
  %stmts = alloca i64, align 8, !dbg !276
  %call4 = call i64 @List.new(), !dbg !276
  store i64 %call4, ptr %stmts, align 8, !dbg !276, !tbaa !8
    #dbg_declare(ptr %stmts, !272, !DIExpression(), !277)
  %stmts5 = load i64, ptr %stmts, align 8, !dbg !276, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !276
  %field6 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !276
  store i64 %call3, ptr %field6, align 8, !dbg !276
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !276
  %shl = shl i64 %struct.i64, 8, !dbg !276
  %enum = or i64 %shl, 0, !dbg !276
  %call7 = call i64 @List.push(i64 %stmts5, i64 %enum), !dbg !276
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !278
  %s9 = load i64, ptr %s, align 8, !dbg !278, !tbaa !8
  %s.ptr10 = inttoptr i64 %s9 to ptr, !dbg !278
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !278
  %pos = load i64, ptr %field11, align 8, !dbg !278
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !278
  store i64 %pos, ptr %field12, align 8, !dbg !278
  %stmts13 = load i64, ptr %stmts, align 8, !dbg !278, !tbaa !8
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !278
  store i64 %stmts13, ptr %field14, align 8, !dbg !278
  %etag = call i64 @Option.None(), !dbg !278
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !278
  store i64 %etag, ptr %field15, align 8, !dbg !278
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !278, !tbaa !8
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !278
  store i64 %TYPE_VOID, ptr %field16, align 8, !dbg !278
  %struct.i6417 = ptrtoint ptr %struct8 to i64, !dbg !278
  %body = alloca i64, align 8, !dbg !278
  store i64 %struct.i6417, ptr %body, align 8, !dbg !278
    #dbg_declare(ptr %body, !273, !DIExpression(), !279)
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %s19 = load i64, ptr %s, align 8, !dbg !280, !tbaa !8
  %s.ptr20 = inttoptr i64 %s19 to ptr, !dbg !280
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !280
  %pos22 = load i64, ptr %field21, align 8, !dbg !280
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !280
  store i64 %pos22, ptr %field23, align 8, !dbg !280
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !280
  store i64 %struct.i6417, ptr %field24, align 8, !dbg !280
  %struct.i6425 = ptrtoint ptr %struct18 to i64, !dbg !280
  %shl26 = shl i64 %struct.i6425, 8, !dbg !280
  %enum27 = or i64 %shl26, 8, !dbg !280
  ret i64 %enum27, !dbg !280
}

define i64 @Lowerer.lower_errdefer(i64 %0, i64 %1) !dbg !281 {
entry:
  %self = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %self, align 8, !dbg !280
  %s = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %s, align 8, !dbg !280
  %self1 = load i64, ptr %self, align 8, !dbg !286, !tbaa !8
  %s2 = load i64, ptr %s, align 8, !dbg !286, !tbaa !8
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !286
  %call = load i64, ptr %field, align 8, !dbg !286
  %call3 = call i64 @Lowerer.lower_expr(i64 %self1, i64 %call), !dbg !286
  %expr = alloca i64, align 8, !dbg !286
  store i64 %call3, ptr %expr, align 8, !dbg !286
    #dbg_declare(ptr %expr, !283, !DIExpression(), !287)
  %stmts = alloca i64, align 8, !dbg !288
  %call4 = call i64 @List.new(), !dbg !288
  store i64 %call4, ptr %stmts, align 8, !dbg !288, !tbaa !8
    #dbg_declare(ptr %stmts, !284, !DIExpression(), !289)
  %stmts5 = load i64, ptr %stmts, align 8, !dbg !288, !tbaa !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !288
  %field6 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !288
  store i64 %call3, ptr %field6, align 8, !dbg !288
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !288
  %shl = shl i64 %struct.i64, 8, !dbg !288
  %enum = or i64 %shl, 0, !dbg !288
  %call7 = call i64 @List.push(i64 %stmts5, i64 %enum), !dbg !288
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !290
  %s9 = load i64, ptr %s, align 8, !dbg !290, !tbaa !8
  %s.ptr10 = inttoptr i64 %s9 to ptr, !dbg !290
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !290
  %pos = load i64, ptr %field11, align 8, !dbg !290
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !290
  store i64 %pos, ptr %field12, align 8, !dbg !290
  %stmts13 = load i64, ptr %stmts, align 8, !dbg !290, !tbaa !8
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !290
  store i64 %stmts13, ptr %field14, align 8, !dbg !290
  %etag = call i64 @Option.None(), !dbg !290
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !290
  store i64 %etag, ptr %field15, align 8, !dbg !290
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !290, !tbaa !8
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !290
  store i64 %TYPE_VOID, ptr %field16, align 8, !dbg !290
  %struct.i6417 = ptrtoint ptr %struct8 to i64, !dbg !290
  %body = alloca i64, align 8, !dbg !290
  store i64 %struct.i6417, ptr %body, align 8, !dbg !290
    #dbg_declare(ptr %body, !285, !DIExpression(), !291)
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !292
  %s19 = load i64, ptr %s, align 8, !dbg !292, !tbaa !8
  %s.ptr20 = inttoptr i64 %s19 to ptr, !dbg !292
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !292
  %pos22 = load i64, ptr %field21, align 8, !dbg !292
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !292
  store i64 %pos22, ptr %field23, align 8, !dbg !292
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !292
  store i64 %struct.i6417, ptr %field24, align 8, !dbg !292
  %struct.i6425 = ptrtoint ptr %struct18 to i64, !dbg !292
  %shl26 = shl i64 %struct.i6425, 8, !dbg !292
  %enum27 = or i64 %shl26, 9, !dbg !292
  ret i64 %enum27, !dbg !292
}

define internal i64 @compound_to_binary_op(i64 %0) !dbg !293 {
entry:
  %op = alloca i64, align 8, !dbg !292
  store i64 %0, ptr %op, align 8, !dbg !292
  %op1 = load i64, ptr %op, align 8, !dbg !292, !tbaa !8
  %eq = icmp eq i64 %op1, 84, !dbg !292
  %eq.i64 = zext i1 %eq to i64, !dbg !292
  %cond = trunc i64 %eq.i64 to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

then:                                             ; preds = %entry
  ret i64 73, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !294, !tbaa !8
  %eq3 = icmp eq i64 %op2, 85, !dbg !294
  %eq.i644 = zext i1 %eq3 to i64, !dbg !294
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !294
  br i1 %cond5, label %then6, label %else7, !dbg !294

then6:                                            ; preds = %merge
  ret i64 74, !dbg !295

else7:                                            ; preds = %merge
  br label %merge8, !dbg !295

merge8:                                           ; preds = %else7
  %op9 = load i64, ptr %op, align 8, !dbg !295, !tbaa !8
  %eq10 = icmp eq i64 %op9, 86, !dbg !295
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !295
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !295
  br i1 %cond12, label %then13, label %else14, !dbg !295

then13:                                           ; preds = %merge8
  ret i64 75, !dbg !296

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !296

merge15:                                          ; preds = %else14
  %op16 = load i64, ptr %op, align 8, !dbg !296, !tbaa !8
  %eq17 = icmp eq i64 %op16, 87, !dbg !296
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !296
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !296
  br i1 %cond19, label %then20, label %else21, !dbg !296

then20:                                           ; preds = %merge15
  ret i64 76, !dbg !297

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !297

merge22:                                          ; preds = %else21
  %op23 = load i64, ptr %op, align 8, !dbg !297, !tbaa !8
  %eq24 = icmp eq i64 %op23, 88, !dbg !297
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !297
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !297
  br i1 %cond26, label %then27, label %else28, !dbg !297

then27:                                           ; preds = %merge22
  ret i64 77, !dbg !298

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !298

merge29:                                          ; preds = %else28
  %op30 = load i64, ptr %op, align 8, !dbg !298, !tbaa !8
  %eq31 = icmp eq i64 %op30, 89, !dbg !298
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !298
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !298
  br i1 %cond33, label %then34, label %else35, !dbg !298

then34:                                           ; preds = %merge29
  ret i64 78, !dbg !299

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !299

merge36:                                          ; preds = %else35
  %op37 = load i64, ptr %op, align 8, !dbg !299, !tbaa !8
  %eq38 = icmp eq i64 %op37, 90, !dbg !299
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !299
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !299
  br i1 %cond40, label %then41, label %else42, !dbg !299

then41:                                           ; preds = %merge36
  ret i64 79, !dbg !300

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !300

merge43:                                          ; preds = %else42
  %op44 = load i64, ptr %op, align 8, !dbg !300, !tbaa !8
  %eq45 = icmp eq i64 %op44, 91, !dbg !300
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !300
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !300
  br i1 %cond47, label %then48, label %else49, !dbg !300

then48:                                           ; preds = %merge43
  ret i64 80, !dbg !301

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !301

merge50:                                          ; preds = %else49
  %op51 = load i64, ptr %op, align 8, !dbg !301, !tbaa !8
  %eq52 = icmp eq i64 %op51, 92, !dbg !301
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !301
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !301
  br i1 %cond54, label %then55, label %else56, !dbg !301

then55:                                           ; preds = %merge50
  ret i64 82, !dbg !302

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !302

merge57:                                          ; preds = %else56
  %op58 = load i64, ptr %op, align 8, !dbg !302, !tbaa !8
  %eq59 = icmp eq i64 %op58, 93, !dbg !302
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !302
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !302
  br i1 %cond61, label %then62, label %else63, !dbg !302

then62:                                           ; preds = %merge57
  ret i64 83, !dbg !303

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !303

merge64:                                          ; preds = %else63
  ret i64 73, !dbg !304
}

define i64 @Lowerer.lower_for_range(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !305 {
entry:
  %self = alloca i64, align 8, !dbg !234
  store i64 %0, ptr %self, align 8, !dbg !234
  %r = alloca i64, align 8, !dbg !234
  store i64 %1, ptr %r, align 8, !dbg !234
  %body = alloca i64, align 8, !dbg !234
  store i64 %2, ptr %body, align 8, !dbg !234
  %pos = alloca i64, align 8, !dbg !234
  store i64 %3, ptr %pos, align 8, !dbg !234
  %self1 = load i64, ptr %self, align 8, !dbg !324, !tbaa !8
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !324
  %scope_depth = alloca i64, align 8, !dbg !324
  store i64 %call, ptr %scope_depth, align 8, !dbg !324
    #dbg_declare(ptr %scope_depth, !307, !DIExpression(), !325)
  %self2 = load i64, ptr %self, align 8, !dbg !326, !tbaa !8
  %call3 = call i64 @Lowerer.next_binding_id(i64 %self2), !dbg !326
  %iter_id = alloca i64, align 8, !dbg !326
  store i64 %call3, ptr %iter_id, align 8, !dbg !326
    #dbg_declare(ptr %iter_id, !308, !DIExpression(), !327)
  %self4 = load i64, ptr %self, align 8, !dbg !328, !tbaa !8
  %r5 = load i64, ptr %r, align 8, !dbg !328, !tbaa !8
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !328
  %start = load i64, ptr %field, align 8, !dbg !328
  %call6 = call i64 @Lowerer.lower_expr(i64 %self4, i64 %start), !dbg !328
  %start_expr = alloca i64, align 8, !dbg !328
  store i64 %call6, ptr %start_expr, align 8, !dbg !328
    #dbg_declare(ptr %start_expr, !309, !DIExpression(), !329)
  %self7 = load i64, ptr %self, align 8, !dbg !330, !tbaa !8
  %r8 = load i64, ptr %r, align 8, !dbg !330, !tbaa !8
  %s.ptr9 = inttoptr i64 %r8 to ptr, !dbg !330
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !330
  %end = load i64, ptr %field10, align 8, !dbg !330
  %call11 = call i64 @Lowerer.lower_expr(i64 %self7, i64 %end), !dbg !330
  %end_expr = alloca i64, align 8, !dbg !330
  store i64 %call11, ptr %end_expr, align 8, !dbg !330
    #dbg_declare(ptr %end_expr, !310, !DIExpression(), !331)
  %self12 = load i64, ptr %self, align 8, !dbg !330, !tbaa !8
  %r13 = load i64, ptr %r, align 8, !dbg !330, !tbaa !8
  %s.ptr14 = inttoptr i64 %r13 to ptr, !dbg !330
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !330
  %name = load i64, ptr %field15, align 8, !dbg !330
  %call16 = call i64 @Lowerer.register_binding(i64 %self12, i64 %name, i64 %call3), !dbg !330
  %r17 = load i64, ptr %r, align 8, !dbg !332, !tbaa !8
  %s.ptr18 = inttoptr i64 %r17 to ptr, !dbg !332
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !332
  %name20 = load i64, ptr %field19, align 8, !dbg !332
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !332, !tbaa !8
  %r21 = load i64, ptr %r, align 8, !dbg !332, !tbaa !8
  %s.ptr22 = inttoptr i64 %r21 to ptr, !dbg !332
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !332
  %pos24 = load i64, ptr %field23, align 8, !dbg !332
  %call25 = call i64 @hir_ident(i64 %name20, i64 %call3, i64 %TYPE_I64, i64 %pos24), !dbg !332
  %iter_ref = alloca i64, align 8, !dbg !332
  store i64 %call25, ptr %iter_ref, align 8, !dbg !332
    #dbg_declare(ptr %iter_ref, !311, !DIExpression(), !333)
  %cmp_op = alloca i64, align 8, !dbg !334
  store i64 69, ptr %cmp_op, align 8, !dbg !334, !tbaa !8
    #dbg_declare(ptr %cmp_op, !312, !DIExpression(), !335)
  %r26 = load i64, ptr %r, align 8, !dbg !334, !tbaa !8
  %s.ptr27 = inttoptr i64 %r26 to ptr, !dbg !334
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !334
  %inclusive = load i64, ptr %field28, align 8, !dbg !334
  %cond = trunc i64 %inclusive to i1, !dbg !334
  br i1 %cond, label %then, label %else, !dbg !334

then:                                             ; preds = %entry
  store i64 71, ptr %cmp_op, align 8, !dbg !336, !tbaa !8
  br label %merge, !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 71, %then ], [ 0, %else ], !dbg !336
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !337
  store i64 %call25, ptr %field29, align 8, !dbg !337
  %cmp_op30 = load i64, ptr %cmp_op, align 8, !dbg !337, !tbaa !8
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !337
  store i64 %cmp_op30, ptr %field31, align 8, !dbg !337
  %r32 = load i64, ptr %r, align 8, !dbg !337, !tbaa !8
  %s.ptr33 = inttoptr i64 %r32 to ptr, !dbg !337
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !337
  %pos35 = load i64, ptr %field34, align 8, !dbg !337
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !337
  store i64 %pos35, ptr %field36, align 8, !dbg !337
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !337
  store i64 %call11, ptr %field37, align 8, !dbg !337
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !337, !tbaa !8
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !337
  store i64 %TYPE_BOOL, ptr %field38, align 8, !dbg !337
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !337
  %shl = shl i64 %struct.i64, 8, !dbg !337
  %enum = or i64 %shl, 5, !dbg !337
  %cond39 = alloca i64, align 8, !dbg !337
  store i64 %enum, ptr %cond39, align 8, !dbg !337
    #dbg_declare(ptr %cond39, !313, !DIExpression(), !338)
  %loop_stmts = alloca i64, align 8, !dbg !339
  %call40 = call i64 @List.new(), !dbg !339
  store i64 %call40, ptr %loop_stmts, align 8, !dbg !339, !tbaa !8
    #dbg_declare(ptr %loop_stmts, !314, !DIExpression(), !340)
  %body41 = load i64, ptr %body, align 8, !dbg !341, !tbaa !8
  %s.ptr42 = inttoptr i64 %body41 to ptr, !dbg !341
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !341
  %stmts = load i64, ptr %field43, align 8, !dbg !341
  %call44 = call i64 @List.len(i64 %stmts), !dbg !341
  %i = alloca i64, align 8, !dbg !341
  store i64 0, ptr %i, align 8, !dbg !341
  br label %for.cond, !dbg !341

for.cond:                                         ; preds = %for.inc, %merge
  %i45 = load i64, ptr %i, align 8, !dbg !341
  %cmp = icmp slt i64 %i45, %call44, !dbg !341
  br i1 %cmp, label %for.body, label %for.end, !dbg !341

for.body:                                         ; preds = %for.cond
  %body46 = load i64, ptr %body, align 8, !dbg !342, !tbaa !8
  %s.ptr47 = inttoptr i64 %body46 to ptr, !dbg !342
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !342
  %stmts49 = load i64, ptr %field48, align 8, !dbg !342
  %i50 = load i64, ptr %i, align 8, !dbg !342, !tbaa !8
  %idx = call i64 @List.__index(i64 %stmts49, i64 %i50), !dbg !342
  %s = alloca i64, align 8, !dbg !342
  store i64 %idx, ptr %s, align 8, !dbg !342
    #dbg_declare(ptr %s, !315, !DIExpression(), !343)
  %loop_stmts51 = load i64, ptr %loop_stmts, align 8, !dbg !342, !tbaa !8
  %self52 = load i64, ptr %self, align 8, !dbg !342, !tbaa !8
  %call53 = call i64 @Lowerer.lower_stmt(i64 %self52, i64 %idx), !dbg !342
  %call54 = call i64 @List.push(i64 %loop_stmts51, i64 %call53), !dbg !342
  br label %for.inc, !dbg !342

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !342
  %i.next = add i64 %i.cur, 1, !dbg !342
  store i64 %i.next, ptr %i, align 8, !dbg !342
  br label %for.cond, !dbg !342

for.end:                                          ; preds = %for.cond
  %r55 = load i64, ptr %r, align 8, !dbg !344, !tbaa !8
  %s.ptr56 = inttoptr i64 %r55 to ptr, !dbg !344
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !344
  %name58 = load i64, ptr %field57, align 8, !dbg !344
  %TYPE_I6459 = load i64, ptr @TYPE_I64, align 8, !dbg !344, !tbaa !8
  %r60 = load i64, ptr %r, align 8, !dbg !344, !tbaa !8
  %s.ptr61 = inttoptr i64 %r60 to ptr, !dbg !344
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 1, !dbg !344
  %pos63 = load i64, ptr %field62, align 8, !dbg !344
  %call64 = call i64 @hir_ident(i64 %name58, i64 %call3, i64 %TYPE_I6459, i64 %pos63), !dbg !344
  %iter_read = alloca i64, align 8, !dbg !344
  store i64 %call64, ptr %iter_read, align 8, !dbg !344
    #dbg_declare(ptr %iter_read, !316, !DIExpression(), !345)
  %TYPE_I6465 = load i64, ptr @TYPE_I64, align 8, !dbg !346, !tbaa !8
  %r66 = load i64, ptr %r, align 8, !dbg !346, !tbaa !8
  %s.ptr67 = inttoptr i64 %r66 to ptr, !dbg !346
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !346
  %pos69 = load i64, ptr %field68, align 8, !dbg !346
  %call70 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I6465, i64 %pos69), !dbg !346
  %one = alloca i64, align 8, !dbg !346
  store i64 %call70, ptr %one, align 8, !dbg !346
    #dbg_declare(ptr %one, !317, !DIExpression(), !347)
  %struct71 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 0, !dbg !348
  store i64 %call64, ptr %field72, align 8, !dbg !348
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 1, !dbg !348
  store i64 73, ptr %field73, align 8, !dbg !348
  %r74 = load i64, ptr %r, align 8, !dbg !348, !tbaa !8
  %s.ptr75 = inttoptr i64 %r74 to ptr, !dbg !348
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !348
  %pos77 = load i64, ptr %field76, align 8, !dbg !348
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 2, !dbg !348
  store i64 %pos77, ptr %field78, align 8, !dbg !348
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 3, !dbg !348
  store i64 %call70, ptr %field79, align 8, !dbg !348
  %TYPE_I6480 = load i64, ptr @TYPE_I64, align 8, !dbg !348, !tbaa !8
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 4, !dbg !348
  store i64 %TYPE_I6480, ptr %field81, align 8, !dbg !348
  %struct.i6482 = ptrtoint ptr %struct71 to i64, !dbg !348
  %shl83 = shl i64 %struct.i6482, 8, !dbg !348
  %enum84 = or i64 %shl83, 5, !dbg !348
  %inc = alloca i64, align 8, !dbg !348
  store i64 %enum84, ptr %inc, align 8, !dbg !348
    #dbg_declare(ptr %inc, !318, !DIExpression(), !349)
  %r85 = load i64, ptr %r, align 8, !dbg !350, !tbaa !8
  %s.ptr86 = inttoptr i64 %r85 to ptr, !dbg !350
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !350
  %name88 = load i64, ptr %field87, align 8, !dbg !350
  %TYPE_I6489 = load i64, ptr @TYPE_I64, align 8, !dbg !350, !tbaa !8
  %r90 = load i64, ptr %r, align 8, !dbg !350, !tbaa !8
  %s.ptr91 = inttoptr i64 %r90 to ptr, !dbg !350
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 1, !dbg !350
  %pos93 = load i64, ptr %field92, align 8, !dbg !350
  %call94 = call i64 @hir_ident(i64 %name88, i64 %call3, i64 %TYPE_I6489, i64 %pos93), !dbg !350
  %iter_target = alloca i64, align 8, !dbg !350
  store i64 %call94, ptr %iter_target, align 8, !dbg !350
    #dbg_declare(ptr %iter_target, !319, !DIExpression(), !351)
  %loop_stmts95 = load i64, ptr %loop_stmts, align 8, !dbg !350, !tbaa !8
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !350
  store i64 %call94, ptr %field97, align 8, !dbg !350
  %r98 = load i64, ptr %r, align 8, !dbg !350, !tbaa !8
  %s.ptr99 = inttoptr i64 %r98 to ptr, !dbg !350
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !350
  %pos101 = load i64, ptr %field100, align 8, !dbg !350
  %field102 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !350
  store i64 %pos101, ptr %field102, align 8, !dbg !350
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !350
  store i64 %enum84, ptr %field103, align 8, !dbg !350
  %struct.i64104 = ptrtoint ptr %struct96 to i64, !dbg !350
  %shl105 = shl i64 %struct.i64104, 8, !dbg !350
  %enum106 = or i64 %shl105, 3, !dbg !350
  %call107 = call i64 @List.push(i64 %loop_stmts95, i64 %enum106), !dbg !350
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %body109 = load i64, ptr %body, align 8, !dbg !352, !tbaa !8
  %s.ptr110 = inttoptr i64 %body109 to ptr, !dbg !352
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !352
  %lb_pos = load i64, ptr %field111, align 8, !dbg !352
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 0, !dbg !352
  store i64 %lb_pos, ptr %field112, align 8, !dbg !352
  %loop_stmts113 = load i64, ptr %loop_stmts, align 8, !dbg !352, !tbaa !8
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 1, !dbg !352
  store i64 %loop_stmts113, ptr %field114, align 8, !dbg !352
  %etag = call i64 @Option.None(), !dbg !352
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 2, !dbg !352
  store i64 %etag, ptr %field115, align 8, !dbg !352
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !352, !tbaa !8
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 3, !dbg !352
  store i64 %TYPE_VOID, ptr %field116, align 8, !dbg !352
  %struct.i64117 = ptrtoint ptr %struct108 to i64, !dbg !352
  %loop_body = alloca i64, align 8, !dbg !352
  store i64 %struct.i64117, ptr %loop_body, align 8, !dbg !352
    #dbg_declare(ptr %loop_body, !320, !DIExpression(), !353)
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !354
  %pos119 = load i64, ptr %pos, align 8, !dbg !354, !tbaa !8
  %field120 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !354
  store i64 %pos119, ptr %field120, align 8, !dbg !354
  %tag = call i64 @Option.Some(), !dbg !354
  %shl121 = shl i64 %enum, 8, !dbg !354
  %enum122 = or i64 %shl121, %tag, !dbg !354
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !354
  store i64 %enum122, ptr %field123, align 8, !dbg !354
  %field124 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !354
  store i64 %struct.i64117, ptr %field124, align 8, !dbg !354
  %struct.i64125 = ptrtoint ptr %struct118 to i64, !dbg !354
  %loop_stmt = alloca i64, align 8, !dbg !354
  store i64 %struct.i64125, ptr %loop_stmt, align 8, !dbg !354
    #dbg_declare(ptr %loop_stmt, !321, !DIExpression(), !355)
  %outer_stmts = alloca i64, align 8, !dbg !356
  %call126 = call i64 @List.new(), !dbg !356
  store i64 %call126, ptr %outer_stmts, align 8, !dbg !356, !tbaa !8
    #dbg_declare(ptr %outer_stmts, !322, !DIExpression(), !357)
  %outer_stmts127 = load i64, ptr %outer_stmts, align 8, !dbg !356, !tbaa !8
  %struct128 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %r129 = load i64, ptr %r, align 8, !dbg !356, !tbaa !8
  %s.ptr130 = inttoptr i64 %r129 to ptr, !dbg !356
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 0, !dbg !356
  %name132 = load i64, ptr %field131, align 8, !dbg !356
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 0, !dbg !356
  store i64 %name132, ptr %field133, align 8, !dbg !356
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 1, !dbg !356
  store i64 %call3, ptr %field134, align 8, !dbg !356
  %r135 = load i64, ptr %r, align 8, !dbg !356, !tbaa !8
  %s.ptr136 = inttoptr i64 %r135 to ptr, !dbg !356
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 1, !dbg !356
  %pos138 = load i64, ptr %field137, align 8, !dbg !356
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 2, !dbg !356
  store i64 %pos138, ptr %field139, align 8, !dbg !356
  %TYPE_I64140 = load i64, ptr @TYPE_I64, align 8, !dbg !356, !tbaa !8
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 3, !dbg !356
  store i64 %TYPE_I64140, ptr %field141, align 8, !dbg !356
  %tag142 = call i64 @Option.Some(), !dbg !356
  %shl143 = shl i64 %call6, 8, !dbg !356
  %enum144 = or i64 %shl143, %tag142, !dbg !356
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct128, i32 0, i32 4, !dbg !356
  store i64 %enum144, ptr %field145, align 8, !dbg !356
  %struct.i64146 = ptrtoint ptr %struct128 to i64, !dbg !356
  %shl147 = shl i64 %struct.i64146, 8, !dbg !356
  %enum148 = or i64 %shl147, 1, !dbg !356
  %call149 = call i64 @List.push(i64 %outer_stmts127, i64 %enum148), !dbg !356
  %outer_stmts150 = load i64, ptr %outer_stmts, align 8, !dbg !356, !tbaa !8
  %shl151 = shl i64 %struct.i64125, 8, !dbg !356
  %enum152 = or i64 %shl151, 5, !dbg !356
  %call153 = call i64 @List.push(i64 %outer_stmts150, i64 %enum152), !dbg !356
  %struct154 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !358
  %pos155 = load i64, ptr %pos, align 8, !dbg !358, !tbaa !8
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 0, !dbg !358
  store i64 %pos155, ptr %field156, align 8, !dbg !358
  %outer_stmts157 = load i64, ptr %outer_stmts, align 8, !dbg !358, !tbaa !8
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 1, !dbg !358
  store i64 %outer_stmts157, ptr %field158, align 8, !dbg !358
  %etag159 = call i64 @Option.None(), !dbg !358
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 2, !dbg !358
  store i64 %etag159, ptr %field160, align 8, !dbg !358
  %TYPE_VOID161 = load i64, ptr @TYPE_VOID, align 8, !dbg !358, !tbaa !8
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 3, !dbg !358
  store i64 %TYPE_VOID161, ptr %field162, align 8, !dbg !358
  %struct.i64163 = ptrtoint ptr %struct154 to i64, !dbg !358
  %outer = alloca i64, align 8, !dbg !358
  store i64 %struct.i64163, ptr %outer, align 8, !dbg !358
    #dbg_declare(ptr %outer, !323, !DIExpression(), !359)
  %self164 = load i64, ptr %self, align 8, !dbg !358, !tbaa !8
  %call165 = call i64 @Lowerer.restore_scope(i64 %self164, i64 %call), !dbg !358
  %struct166 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !360
  %shl167 = shl i64 %struct.i64163, 8, !dbg !360
  %enum168 = or i64 %shl167, 14, !dbg !360
  %field169 = getelementptr inbounds nuw { i64 }, ptr %struct166, i32 0, i32 0, !dbg !360
  store i64 %enum168, ptr %field169, align 8, !dbg !360
  %struct.i64170 = ptrtoint ptr %struct166 to i64, !dbg !360
  %shl171 = shl i64 %struct.i64170, 8, !dbg !360
  %enum172 = or i64 %shl171, 0, !dbg !360
  ret i64 %enum172, !dbg !360
}

define i64 @Lowerer.lower_for_iter(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !241 {
entry:
  %self = alloca i64, align 8, !dbg !360
  store i64 %0, ptr %self, align 8, !dbg !360
  %it = alloca i64, align 8, !dbg !360
  store i64 %1, ptr %it, align 8, !dbg !360
  %body = alloca i64, align 8, !dbg !360
  store i64 %2, ptr %body, align 8, !dbg !360
  %pos = alloca i64, align 8, !dbg !360
  store i64 %3, ptr %pos, align 8, !dbg !360
  %self1 = load i64, ptr %self, align 8, !dbg !361, !tbaa !8
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !361
  %scope_depth = alloca i64, align 8, !dbg !361
  store i64 %call, ptr %scope_depth, align 8, !dbg !361
    #dbg_declare(ptr %scope_depth, !243, !DIExpression(), !362)
  %self2 = load i64, ptr %self, align 8, !dbg !363, !tbaa !8
  %call3 = call i64 @Lowerer.next_binding_id(i64 %self2), !dbg !363
  %counter_id = alloca i64, align 8, !dbg !363
  store i64 %call3, ptr %counter_id, align 8, !dbg !363
    #dbg_declare(ptr %counter_id, !244, !DIExpression(), !364)
  %self4 = load i64, ptr %self, align 8, !dbg !365, !tbaa !8
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !365
  %item_id = alloca i64, align 8, !dbg !365
  store i64 %call5, ptr %item_id, align 8, !dbg !365
    #dbg_declare(ptr %item_id, !245, !DIExpression(), !366)
  %self6 = load i64, ptr %self, align 8, !dbg !367, !tbaa !8
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !367
  %coll_id = alloca i64, align 8, !dbg !367
  store i64 %call7, ptr %coll_id, align 8, !dbg !367
    #dbg_declare(ptr %coll_id, !246, !DIExpression(), !368)
  %self8 = load i64, ptr %self, align 8, !dbg !369, !tbaa !8
  %it9 = load i64, ptr %it, align 8, !dbg !369, !tbaa !8
  %s.ptr = inttoptr i64 %it9 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !369
  %expr = load i64, ptr %field, align 8, !dbg !369
  %call10 = call i64 @Lowerer.lower_expr(i64 %self8, i64 %expr), !dbg !369
  %coll = alloca i64, align 8, !dbg !369
  store i64 %call10, ptr %coll, align 8, !dbg !369
    #dbg_declare(ptr %coll, !247, !DIExpression(), !370)
  %self11 = load i64, ptr %self, align 8, !dbg !369, !tbaa !8
  %it12 = load i64, ptr %it, align 8, !dbg !369, !tbaa !8
  %s.ptr13 = inttoptr i64 %it12 to ptr, !dbg !369
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !369
  %name = load i64, ptr %field14, align 8, !dbg !369
  %call15 = call i64 @Lowerer.register_binding(i64 %self11, i64 %name, i64 %call5), !dbg !369
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !371, !tbaa !8
  %it16 = load i64, ptr %it, align 8, !dbg !371, !tbaa !8
  %s.ptr17 = inttoptr i64 %it16 to ptr, !dbg !371
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !371
  %pos19 = load i64, ptr %field18, align 8, !dbg !371
  %call20 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call3, i64 %TYPE_I64, i64 %pos19), !dbg !371
  %counter_ref = alloca i64, align 8, !dbg !371
  store i64 %call20, ptr %counter_ref, align 8, !dbg !371
    #dbg_declare(ptr %counter_ref, !248, !DIExpression(), !372)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !373, !tbaa !8
  %it21 = load i64, ptr %it, align 8, !dbg !373, !tbaa !8
  %s.ptr22 = inttoptr i64 %it21 to ptr, !dbg !373
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !373
  %pos24 = load i64, ptr %field23, align 8, !dbg !373
  %call25 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID, i64 %pos24), !dbg !373
  %coll_for_len = alloca i64, align 8, !dbg !373
  store i64 %call25, ptr %coll_for_len, align 8, !dbg !373
    #dbg_declare(ptr %coll_for_len, !249, !DIExpression(), !374)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !375
  store i64 %call25, ptr %field27, align 8, !dbg !375
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !375
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field28, align 8, !dbg !375
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !375
  store i64 0, ptr %field29, align 8, !dbg !375
  %it30 = load i64, ptr %it, align 8, !dbg !375, !tbaa !8
  %s.ptr31 = inttoptr i64 %it30 to ptr, !dbg !375
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !375
  %pos33 = load i64, ptr %field32, align 8, !dbg !375
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !375
  store i64 %pos33, ptr %field34, align 8, !dbg !375
  %TYPE_VOID35 = load i64, ptr @TYPE_VOID, align 8, !dbg !375, !tbaa !8
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !375
  store i64 %TYPE_VOID35, ptr %field36, align 8, !dbg !375
  %struct.i64 = ptrtoint ptr %struct26 to i64, !dbg !375
  %shl = shl i64 %struct.i64, 8, !dbg !375
  %enum = or i64 %shl, 8, !dbg !375
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !375
  store i64 %enum, ptr %field37, align 8, !dbg !375
  %it38 = load i64, ptr %it, align 8, !dbg !375, !tbaa !8
  %s.ptr39 = inttoptr i64 %it38 to ptr, !dbg !375
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !375
  %pos41 = load i64, ptr %field40, align 8, !dbg !375
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !375
  store i64 %pos41, ptr %field42, align 8, !dbg !375
  %call43 = call i64 @List.new(), !dbg !375
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !375
  store i64 %call43, ptr %field44, align 8, !dbg !375
  %TYPE_I6445 = load i64, ptr @TYPE_I64, align 8, !dbg !375, !tbaa !8
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !375
  store i64 %TYPE_I6445, ptr %field46, align 8, !dbg !375
  %struct.i6447 = ptrtoint ptr %struct to i64, !dbg !375
  %shl48 = shl i64 %struct.i6447, 8, !dbg !375
  %enum49 = or i64 %shl48, 7, !dbg !375
  %len_call = alloca i64, align 8, !dbg !375
  store i64 %enum49, ptr %len_call, align 8, !dbg !375
    #dbg_declare(ptr %len_call, !250, !DIExpression(), !376)
  %struct50 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 0, !dbg !377
  store i64 %call20, ptr %field51, align 8, !dbg !377
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 1, !dbg !377
  store i64 69, ptr %field52, align 8, !dbg !377
  %it53 = load i64, ptr %it, align 8, !dbg !377, !tbaa !8
  %s.ptr54 = inttoptr i64 %it53 to ptr, !dbg !377
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 1, !dbg !377
  %pos56 = load i64, ptr %field55, align 8, !dbg !377
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 2, !dbg !377
  store i64 %pos56, ptr %field57, align 8, !dbg !377
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 3, !dbg !377
  store i64 %enum49, ptr %field58, align 8, !dbg !377
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !377, !tbaa !8
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 4, !dbg !377
  store i64 %TYPE_BOOL, ptr %field59, align 8, !dbg !377
  %struct.i6460 = ptrtoint ptr %struct50 to i64, !dbg !377
  %shl61 = shl i64 %struct.i6460, 8, !dbg !377
  %enum62 = or i64 %shl61, 5, !dbg !377
  %cond = alloca i64, align 8, !dbg !377
  store i64 %enum62, ptr %cond, align 8, !dbg !377
    #dbg_declare(ptr %cond, !251, !DIExpression(), !378)
  %loop_stmts = alloca i64, align 8, !dbg !379
  %call63 = call i64 @List.new(), !dbg !379
  store i64 %call63, ptr %loop_stmts, align 8, !dbg !379, !tbaa !8
    #dbg_declare(ptr %loop_stmts, !252, !DIExpression(), !380)
  %TYPE_VOID64 = load i64, ptr @TYPE_VOID, align 8, !dbg !381, !tbaa !8
  %it65 = load i64, ptr %it, align 8, !dbg !381, !tbaa !8
  %s.ptr66 = inttoptr i64 %it65 to ptr, !dbg !381
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !381
  %pos68 = load i64, ptr %field67, align 8, !dbg !381
  %call69 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID64, i64 %pos68), !dbg !381
  %coll_for_idx = alloca i64, align 8, !dbg !381
  store i64 %call69, ptr %coll_for_idx, align 8, !dbg !381
    #dbg_declare(ptr %coll_for_idx, !253, !DIExpression(), !382)
  %TYPE_I6470 = load i64, ptr @TYPE_I64, align 8, !dbg !383, !tbaa !8
  %it71 = load i64, ptr %it, align 8, !dbg !383, !tbaa !8
  %s.ptr72 = inttoptr i64 %it71 to ptr, !dbg !383
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !383
  %pos74 = load i64, ptr %field73, align 8, !dbg !383
  %call75 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call3, i64 %TYPE_I6470, i64 %pos74), !dbg !383
  %counter_for_idx = alloca i64, align 8, !dbg !383
  store i64 %call75, ptr %counter_for_idx, align 8, !dbg !383
    #dbg_declare(ptr %counter_for_idx, !254, !DIExpression(), !384)
  %struct76 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !385
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct76, i32 0, i32 0, !dbg !385
  store i64 %call69, ptr %field77, align 8, !dbg !385
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct76, i32 0, i32 1, !dbg !385
  store i64 %call75, ptr %field78, align 8, !dbg !385
  %it79 = load i64, ptr %it, align 8, !dbg !385, !tbaa !8
  %s.ptr80 = inttoptr i64 %it79 to ptr, !dbg !385
  %field81 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !385
  %pos82 = load i64, ptr %field81, align 8, !dbg !385
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct76, i32 0, i32 2, !dbg !385
  store i64 %pos82, ptr %field83, align 8, !dbg !385
  %TYPE_VOID84 = load i64, ptr @TYPE_VOID, align 8, !dbg !385, !tbaa !8
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct76, i32 0, i32 3, !dbg !385
  store i64 %TYPE_VOID84, ptr %field85, align 8, !dbg !385
  %struct.i6486 = ptrtoint ptr %struct76 to i64, !dbg !385
  %shl87 = shl i64 %struct.i6486, 8, !dbg !385
  %enum88 = or i64 %shl87, 9, !dbg !385
  %indexed = alloca i64, align 8, !dbg !385
  store i64 %enum88, ptr %indexed, align 8, !dbg !385
    #dbg_declare(ptr %indexed, !255, !DIExpression(), !386)
  %loop_stmts89 = load i64, ptr %loop_stmts, align 8, !dbg !385, !tbaa !8
  %struct90 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !385
  %it91 = load i64, ptr %it, align 8, !dbg !385, !tbaa !8
  %s.ptr92 = inttoptr i64 %it91 to ptr, !dbg !385
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !385
  %name94 = load i64, ptr %field93, align 8, !dbg !385
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 0, !dbg !385
  store i64 %name94, ptr %field95, align 8, !dbg !385
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 1, !dbg !385
  store i64 %call5, ptr %field96, align 8, !dbg !385
  %it97 = load i64, ptr %it, align 8, !dbg !385, !tbaa !8
  %s.ptr98 = inttoptr i64 %it97 to ptr, !dbg !385
  %field99 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 1, !dbg !385
  %pos100 = load i64, ptr %field99, align 8, !dbg !385
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 2, !dbg !385
  store i64 %pos100, ptr %field101, align 8, !dbg !385
  %TYPE_VOID102 = load i64, ptr @TYPE_VOID, align 8, !dbg !385, !tbaa !8
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 3, !dbg !385
  store i64 %TYPE_VOID102, ptr %field103, align 8, !dbg !385
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct90, i32 0, i32 4, !dbg !385
  store i64 %enum88, ptr %field104, align 8, !dbg !385
  %struct.i64105 = ptrtoint ptr %struct90 to i64, !dbg !385
  %shl106 = shl i64 %struct.i64105, 8, !dbg !385
  %enum107 = or i64 %shl106, 2, !dbg !385
  %call108 = call i64 @List.push(i64 %loop_stmts89, i64 %enum107), !dbg !385
  %body109 = load i64, ptr %body, align 8, !dbg !387, !tbaa !8
  %s.ptr110 = inttoptr i64 %body109 to ptr, !dbg !387
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !387
  %stmts = load i64, ptr %field111, align 8, !dbg !387
  %call112 = call i64 @List.len(i64 %stmts), !dbg !387
  %i = alloca i64, align 8, !dbg !387
  store i64 0, ptr %i, align 8, !dbg !387
  br label %for.cond, !dbg !387

for.cond:                                         ; preds = %for.inc, %entry
  %i113 = load i64, ptr %i, align 8, !dbg !387
  %cmp = icmp slt i64 %i113, %call112, !dbg !387
  br i1 %cmp, label %for.body, label %for.end, !dbg !387

for.body:                                         ; preds = %for.cond
  %body114 = load i64, ptr %body, align 8, !dbg !388, !tbaa !8
  %s.ptr115 = inttoptr i64 %body114 to ptr, !dbg !388
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 0, !dbg !388
  %stmts117 = load i64, ptr %field116, align 8, !dbg !388
  %i118 = load i64, ptr %i, align 8, !dbg !388, !tbaa !8
  %idx = call i64 @List.__index(i64 %stmts117, i64 %i118), !dbg !388
  %s = alloca i64, align 8, !dbg !388
  store i64 %idx, ptr %s, align 8, !dbg !388
    #dbg_declare(ptr %s, !256, !DIExpression(), !389)
  %loop_stmts119 = load i64, ptr %loop_stmts, align 8, !dbg !388, !tbaa !8
  %self120 = load i64, ptr %self, align 8, !dbg !388, !tbaa !8
  %call121 = call i64 @Lowerer.lower_stmt(i64 %self120, i64 %idx), !dbg !388
  %call122 = call i64 @List.push(i64 %loop_stmts119, i64 %call121), !dbg !388
  br label %for.inc, !dbg !388

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !388
  %i.next = add i64 %i.cur, 1, !dbg !388
  store i64 %i.next, ptr %i, align 8, !dbg !388
  br label %for.cond, !dbg !388

for.end:                                          ; preds = %for.cond
  %TYPE_I64123 = load i64, ptr @TYPE_I64, align 8, !dbg !390, !tbaa !8
  %it124 = load i64, ptr %it, align 8, !dbg !390, !tbaa !8
  %s.ptr125 = inttoptr i64 %it124 to ptr, !dbg !390
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 1, !dbg !390
  %pos127 = load i64, ptr %field126, align 8, !dbg !390
  %call128 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call3, i64 %TYPE_I64123, i64 %pos127), !dbg !390
  %ctr_read = alloca i64, align 8, !dbg !390
  store i64 %call128, ptr %ctr_read, align 8, !dbg !390
    #dbg_declare(ptr %ctr_read, !257, !DIExpression(), !391)
  %TYPE_I64129 = load i64, ptr @TYPE_I64, align 8, !dbg !392, !tbaa !8
  %it130 = load i64, ptr %it, align 8, !dbg !392, !tbaa !8
  %s.ptr131 = inttoptr i64 %it130 to ptr, !dbg !392
  %field132 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 1, !dbg !392
  %pos133 = load i64, ptr %field132, align 8, !dbg !392
  %call134 = call i64 @hir_int_lit(i64 1, i64 %TYPE_I64129, i64 %pos133), !dbg !392
  %one = alloca i64, align 8, !dbg !392
  store i64 %call134, ptr %one, align 8, !dbg !392
    #dbg_declare(ptr %one, !258, !DIExpression(), !393)
  %struct135 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !394
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 0, !dbg !394
  store i64 %call128, ptr %field136, align 8, !dbg !394
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 1, !dbg !394
  store i64 73, ptr %field137, align 8, !dbg !394
  %it138 = load i64, ptr %it, align 8, !dbg !394, !tbaa !8
  %s.ptr139 = inttoptr i64 %it138 to ptr, !dbg !394
  %field140 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 1, !dbg !394
  %pos141 = load i64, ptr %field140, align 8, !dbg !394
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 2, !dbg !394
  store i64 %pos141, ptr %field142, align 8, !dbg !394
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 3, !dbg !394
  store i64 %call134, ptr %field143, align 8, !dbg !394
  %TYPE_I64144 = load i64, ptr @TYPE_I64, align 8, !dbg !394, !tbaa !8
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 4, !dbg !394
  store i64 %TYPE_I64144, ptr %field145, align 8, !dbg !394
  %struct.i64146 = ptrtoint ptr %struct135 to i64, !dbg !394
  %shl147 = shl i64 %struct.i64146, 8, !dbg !394
  %enum148 = or i64 %shl147, 5, !dbg !394
  %ctr_inc = alloca i64, align 8, !dbg !394
  store i64 %enum148, ptr %ctr_inc, align 8, !dbg !394
    #dbg_declare(ptr %ctr_inc, !259, !DIExpression(), !395)
  %TYPE_I64149 = load i64, ptr @TYPE_I64, align 8, !dbg !396, !tbaa !8
  %it150 = load i64, ptr %it, align 8, !dbg !396, !tbaa !8
  %s.ptr151 = inttoptr i64 %it150 to ptr, !dbg !396
  %field152 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 1, !dbg !396
  %pos153 = load i64, ptr %field152, align 8, !dbg !396
  %call154 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call3, i64 %TYPE_I64149, i64 %pos153), !dbg !396
  %ctr_target = alloca i64, align 8, !dbg !396
  store i64 %call154, ptr %ctr_target, align 8, !dbg !396
    #dbg_declare(ptr %ctr_target, !260, !DIExpression(), !397)
  %loop_stmts155 = load i64, ptr %loop_stmts, align 8, !dbg !396, !tbaa !8
  %struct156 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !396
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 0, !dbg !396
  store i64 %call154, ptr %field157, align 8, !dbg !396
  %it158 = load i64, ptr %it, align 8, !dbg !396, !tbaa !8
  %s.ptr159 = inttoptr i64 %it158 to ptr, !dbg !396
  %field160 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 1, !dbg !396
  %pos161 = load i64, ptr %field160, align 8, !dbg !396
  %field162 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 1, !dbg !396
  store i64 %pos161, ptr %field162, align 8, !dbg !396
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 2, !dbg !396
  store i64 %enum148, ptr %field163, align 8, !dbg !396
  %struct.i64164 = ptrtoint ptr %struct156 to i64, !dbg !396
  %shl165 = shl i64 %struct.i64164, 8, !dbg !396
  %enum166 = or i64 %shl165, 3, !dbg !396
  %call167 = call i64 @List.push(i64 %loop_stmts155, i64 %enum166), !dbg !396
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %body169 = load i64, ptr %body, align 8, !dbg !398, !tbaa !8
  %s.ptr170 = inttoptr i64 %body169 to ptr, !dbg !398
  %field171 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 1, !dbg !398
  %lb_pos = load i64, ptr %field171, align 8, !dbg !398
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !398
  store i64 %lb_pos, ptr %field172, align 8, !dbg !398
  %loop_stmts173 = load i64, ptr %loop_stmts, align 8, !dbg !398, !tbaa !8
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !398
  store i64 %loop_stmts173, ptr %field174, align 8, !dbg !398
  %etag = call i64 @Option.None(), !dbg !398
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !398
  store i64 %etag, ptr %field175, align 8, !dbg !398
  %TYPE_VOID176 = load i64, ptr @TYPE_VOID, align 8, !dbg !398, !tbaa !8
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !398
  store i64 %TYPE_VOID176, ptr %field177, align 8, !dbg !398
  %struct.i64178 = ptrtoint ptr %struct168 to i64, !dbg !398
  %loop_body = alloca i64, align 8, !dbg !398
  store i64 %struct.i64178, ptr %loop_body, align 8, !dbg !398
    #dbg_declare(ptr %loop_body, !261, !DIExpression(), !399)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !400
  %pos180 = load i64, ptr %pos, align 8, !dbg !400, !tbaa !8
  %field181 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !400
  store i64 %pos180, ptr %field181, align 8, !dbg !400
  %tag = call i64 @Option.Some(), !dbg !400
  %shl182 = shl i64 %enum62, 8, !dbg !400
  %enum183 = or i64 %shl182, %tag, !dbg !400
  %field184 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !400
  store i64 %enum183, ptr %field184, align 8, !dbg !400
  %field185 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct179, i32 0, i32 2, !dbg !400
  store i64 %struct.i64178, ptr %field185, align 8, !dbg !400
  %struct.i64186 = ptrtoint ptr %struct179 to i64, !dbg !400
  %loop_stmt = alloca i64, align 8, !dbg !400
  store i64 %struct.i64186, ptr %loop_stmt, align 8, !dbg !400
    #dbg_declare(ptr %loop_stmt, !262, !DIExpression(), !401)
  %outer_stmts = alloca i64, align 8, !dbg !402
  %call187 = call i64 @List.new(), !dbg !402
  store i64 %call187, ptr %outer_stmts, align 8, !dbg !402, !tbaa !8
    #dbg_declare(ptr %outer_stmts, !263, !DIExpression(), !403)
  %outer_stmts188 = load i64, ptr %outer_stmts, align 8, !dbg !402, !tbaa !8
  %struct189 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !402
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 0, !dbg !402
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field190, align 8, !dbg !402
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 1, !dbg !402
  store i64 %call7, ptr %field191, align 8, !dbg !402
  %it192 = load i64, ptr %it, align 8, !dbg !402, !tbaa !8
  %s.ptr193 = inttoptr i64 %it192 to ptr, !dbg !402
  %field194 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 1, !dbg !402
  %pos195 = load i64, ptr %field194, align 8, !dbg !402
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 2, !dbg !402
  store i64 %pos195, ptr %field196, align 8, !dbg !402
  %TYPE_VOID197 = load i64, ptr @TYPE_VOID, align 8, !dbg !402, !tbaa !8
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 3, !dbg !402
  store i64 %TYPE_VOID197, ptr %field198, align 8, !dbg !402
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct189, i32 0, i32 4, !dbg !402
  store i64 %call10, ptr %field199, align 8, !dbg !402
  %struct.i64200 = ptrtoint ptr %struct189 to i64, !dbg !402
  %shl201 = shl i64 %struct.i64200, 8, !dbg !402
  %enum202 = or i64 %shl201, 2, !dbg !402
  %call203 = call i64 @List.push(i64 %outer_stmts188, i64 %enum202), !dbg !402
  %TYPE_I64204 = load i64, ptr @TYPE_I64, align 8, !dbg !404, !tbaa !8
  %it205 = load i64, ptr %it, align 8, !dbg !404, !tbaa !8
  %s.ptr206 = inttoptr i64 %it205 to ptr, !dbg !404
  %field207 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 1, !dbg !404
  %pos208 = load i64, ptr %field207, align 8, !dbg !404
  %call209 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64204, i64 %pos208), !dbg !404
  %zero = alloca i64, align 8, !dbg !404
  store i64 %call209, ptr %zero, align 8, !dbg !404
    #dbg_declare(ptr %zero, !264, !DIExpression(), !405)
  %outer_stmts210 = load i64, ptr %outer_stmts, align 8, !dbg !404, !tbaa !8
  %struct211 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !404
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 0, !dbg !404
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field212, align 8, !dbg !404
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 1, !dbg !404
  store i64 %call3, ptr %field213, align 8, !dbg !404
  %it214 = load i64, ptr %it, align 8, !dbg !404, !tbaa !8
  %s.ptr215 = inttoptr i64 %it214 to ptr, !dbg !404
  %field216 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 1, !dbg !404
  %pos217 = load i64, ptr %field216, align 8, !dbg !404
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 2, !dbg !404
  store i64 %pos217, ptr %field218, align 8, !dbg !404
  %TYPE_I64219 = load i64, ptr @TYPE_I64, align 8, !dbg !404, !tbaa !8
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 3, !dbg !404
  store i64 %TYPE_I64219, ptr %field220, align 8, !dbg !404
  %tag221 = call i64 @Option.Some(), !dbg !404
  %shl222 = shl i64 %call209, 8, !dbg !404
  %enum223 = or i64 %shl222, %tag221, !dbg !404
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 4, !dbg !404
  store i64 %enum223, ptr %field224, align 8, !dbg !404
  %struct.i64225 = ptrtoint ptr %struct211 to i64, !dbg !404
  %shl226 = shl i64 %struct.i64225, 8, !dbg !404
  %enum227 = or i64 %shl226, 1, !dbg !404
  %call228 = call i64 @List.push(i64 %outer_stmts210, i64 %enum227), !dbg !404
  %outer_stmts229 = load i64, ptr %outer_stmts, align 8, !dbg !404, !tbaa !8
  %shl230 = shl i64 %struct.i64186, 8, !dbg !404
  %enum231 = or i64 %shl230, 5, !dbg !404
  %call232 = call i64 @List.push(i64 %outer_stmts229, i64 %enum231), !dbg !404
  %struct233 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !406
  %pos234 = load i64, ptr %pos, align 8, !dbg !406, !tbaa !8
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct233, i32 0, i32 0, !dbg !406
  store i64 %pos234, ptr %field235, align 8, !dbg !406
  %outer_stmts236 = load i64, ptr %outer_stmts, align 8, !dbg !406, !tbaa !8
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct233, i32 0, i32 1, !dbg !406
  store i64 %outer_stmts236, ptr %field237, align 8, !dbg !406
  %etag238 = call i64 @Option.None(), !dbg !406
  %field239 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct233, i32 0, i32 2, !dbg !406
  store i64 %etag238, ptr %field239, align 8, !dbg !406
  %TYPE_VOID240 = load i64, ptr @TYPE_VOID, align 8, !dbg !406, !tbaa !8
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct233, i32 0, i32 3, !dbg !406
  store i64 %TYPE_VOID240, ptr %field241, align 8, !dbg !406
  %struct.i64242 = ptrtoint ptr %struct233 to i64, !dbg !406
  %outer = alloca i64, align 8, !dbg !406
  store i64 %struct.i64242, ptr %outer, align 8, !dbg !406
    #dbg_declare(ptr %outer, !265, !DIExpression(), !407)
  %self243 = load i64, ptr %self, align 8, !dbg !406, !tbaa !8
  %call244 = call i64 @Lowerer.restore_scope(i64 %self243, i64 %call), !dbg !406
  %struct245 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !240
  %shl246 = shl i64 %struct.i64242, 8, !dbg !240
  %enum247 = or i64 %shl246, 14, !dbg !240
  %field248 = getelementptr inbounds nuw { i64 }, ptr %struct245, i32 0, i32 0, !dbg !240
  store i64 %enum247, ptr %field248, align 8, !dbg !240
  %struct.i64249 = ptrtoint ptr %struct245 to i64, !dbg !240
  %shl250 = shl i64 %struct.i64249, 8, !dbg !240
  %enum251 = or i64 %shl250, 0, !dbg !240
  ret i64 %enum251, !dbg !240
}

declare i64 @hir_ident(i64, i64, i64, i64)

declare i64 @hir_int_lit(i64, i64, i64)

define i64 @parse_int_literal(i64 %0) !dbg !408 {
entry:
  %s = alloca i64, align 8, !dbg !304
  store i64 %0, ptr %s, align 8, !dbg !304
  %s1 = load i64, ptr %s, align 8, !dbg !419, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !419
  %len = alloca i64, align 8, !dbg !419
  store i64 %call, ptr %len, align 8, !dbg !419
    #dbg_declare(ptr %len, !410, !DIExpression(), !420)
  %eq = icmp eq i64 %call, 0, !dbg !419
  %eq.i64 = zext i1 %eq to i64, !dbg !419
  %cond = trunc i64 %eq.i64 to i1, !dbg !419
  br i1 %cond, label %then, label %else, !dbg !419

then:                                             ; preds = %entry
  ret i64 0, !dbg !421

else:                                             ; preds = %entry
  br label %merge, !dbg !421

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !422
  store i64 0, ptr %start, align 8, !dbg !422, !tbaa !8
    #dbg_declare(ptr %start, !411, !DIExpression(), !423)
  %negative = alloca i64, align 8, !dbg !424
  store i64 0, ptr %negative, align 8, !dbg !424, !tbaa !8
    #dbg_declare(ptr %negative, !412, !DIExpression(), !425)
  %s2 = load i64, ptr %s, align 8, !dbg !424, !tbaa !8
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !424
  %eq3 = icmp eq i64 %chr, 45, !dbg !424
  %eq.i644 = zext i1 %eq3 to i64, !dbg !424
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !424
  br i1 %cond5, label %then6, label %else7, !dbg !424

then6:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !426, !tbaa !8
  store i64 1, ptr %start, align 8, !dbg !427, !tbaa !8
  br label %merge8, !dbg !427

else7:                                            ; preds = %merge
  br label %merge8, !dbg !427

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !427
  %start9 = load i64, ptr %start, align 8, !dbg !427, !tbaa !8
  %sub = sub i64 %call, %start9, !dbg !427
  %ge = icmp sge i64 %sub, 2, !dbg !427
  %ge.i64 = zext i1 %ge to i64, !dbg !427
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !427
  br i1 %cond10, label %then11, label %else12, !dbg !427

then11:                                           ; preds = %merge8
  %s14 = load i64, ptr %s, align 8, !dbg !427, !tbaa !8
  %start15 = load i64, ptr %start, align 8, !dbg !427, !tbaa !8
  %chr16 = call i64 @byte_at(i64 %s14, i64 %start15), !dbg !427
  %eq17 = icmp eq i64 %chr16, 48, !dbg !427
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !427
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !427
  br i1 %cond19, label %then20, label %else21, !dbg !427

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !428

merge13:                                          ; preds = %else12, %merge22
  %ifval68 = phi i64 [ %ifval67, %merge22 ], [ 0, %else12 ], !dbg !428
  %result = alloca i64, align 8, !dbg !429
  store i64 0, ptr %result, align 8, !dbg !429, !tbaa !8
    #dbg_declare(ptr %result, !416, !DIExpression(), !430)
  %i = alloca i64, align 8, !dbg !431
  %start69 = load i64, ptr %start, align 8, !dbg !431, !tbaa !8
  store i64 %start69, ptr %i, align 8, !dbg !431, !tbaa !8
    #dbg_declare(ptr %i, !417, !DIExpression(), !432)
  br label %while.cond, !dbg !433

then20:                                           ; preds = %then11
  %s23 = load i64, ptr %s, align 8, !dbg !434, !tbaa !8
  %start24 = load i64, ptr %start, align 8, !dbg !434, !tbaa !8
  %add = add i64 %start24, 1, !dbg !434
  %chr25 = call i64 @byte_at(i64 %s23, i64 %add), !dbg !434
  %second = alloca i64, align 8, !dbg !434
  store i64 %chr25, ptr %second, align 8, !dbg !434
    #dbg_declare(ptr %second, !413, !DIExpression(), !435)
  %eq26 = icmp eq i64 %chr25, 120, !dbg !434
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !434
  %or.l = trunc i64 %eq.i6427 to i1, !dbg !434
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !434

else21:                                           ; preds = %then11
  br label %merge22, !dbg !428

merge22:                                          ; preds = %else21, %merge55
  %ifval67 = phi i64 [ 0, %merge55 ], [ 0, %else21 ], !dbg !428
  br label %merge13, !dbg !428

or.rhs:                                           ; preds = %then20
  %eq28 = icmp eq i64 %chr25, 88, !dbg !434
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !434
  br label %or.merge, !dbg !434

or.merge:                                         ; preds = %or.rhs, %then20
  %or = phi i64 [ 1, %then20 ], [ %eq.i6429, %or.rhs ], !dbg !434
  %cond30 = trunc i64 %or to i1, !dbg !434
  br i1 %cond30, label %then31, label %else32, !dbg !434

then31:                                           ; preds = %or.merge
  %s34 = load i64, ptr %s, align 8, !dbg !436, !tbaa !8
  %start35 = load i64, ptr %start, align 8, !dbg !436, !tbaa !8
  %add36 = add i64 %start35, 2, !dbg !436
  %call37 = call i64 @parse_hex(i64 %s34, i64 %add36), !dbg !436
  %val = alloca i64, align 8, !dbg !436
  store i64 %call37, ptr %val, align 8, !dbg !436
    #dbg_declare(ptr %val, !414, !DIExpression(), !437)
  %negative38 = load i64, ptr %negative, align 8, !dbg !436, !tbaa !8
  %cond39 = trunc i64 %negative38 to i1, !dbg !436
  br i1 %cond39, label %then40, label %else41, !dbg !436

else32:                                           ; preds = %or.merge
  br label %merge33, !dbg !438

merge33:                                          ; preds = %else32
  %eq44 = icmp eq i64 %chr25, 98, !dbg !438
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !438
  %or.l46 = trunc i64 %eq.i6445 to i1, !dbg !438
  br i1 %or.l46, label %or.merge48, label %or.rhs47, !dbg !438

then40:                                           ; preds = %then31
  %sub43 = sub i64 0, %call37, !dbg !439
  ret i64 %sub43, !dbg !439

else41:                                           ; preds = %then31
  br label %merge42, !dbg !439

merge42:                                          ; preds = %else41
  ret i64 %call37, !dbg !438

or.rhs47:                                         ; preds = %merge33
  %eq49 = icmp eq i64 %chr25, 66, !dbg !438
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !438
  br label %or.merge48, !dbg !438

or.merge48:                                       ; preds = %or.rhs47, %merge33
  %or51 = phi i64 [ 1, %merge33 ], [ %eq.i6450, %or.rhs47 ], !dbg !438
  %cond52 = trunc i64 %or51 to i1, !dbg !438
  br i1 %cond52, label %then53, label %else54, !dbg !438

then53:                                           ; preds = %or.merge48
  %s56 = load i64, ptr %s, align 8, !dbg !440, !tbaa !8
  %start57 = load i64, ptr %start, align 8, !dbg !440, !tbaa !8
  %add58 = add i64 %start57, 2, !dbg !440
  %call59 = call i64 @parse_bin(i64 %s56, i64 %add58), !dbg !440
  %val60 = alloca i64, align 8, !dbg !440
  store i64 %call59, ptr %val60, align 8, !dbg !440
    #dbg_declare(ptr %val60, !415, !DIExpression(), !441)
  %negative61 = load i64, ptr %negative, align 8, !dbg !440, !tbaa !8
  %cond62 = trunc i64 %negative61 to i1, !dbg !440
  br i1 %cond62, label %then63, label %else64, !dbg !440

else54:                                           ; preds = %or.merge48
  br label %merge55, !dbg !428

merge55:                                          ; preds = %else54
  br label %merge22, !dbg !428

then63:                                           ; preds = %then53
  %sub66 = sub i64 0, %call59, !dbg !442
  ret i64 %sub66, !dbg !442

else64:                                           ; preds = %then53
  br label %merge65, !dbg !442

merge65:                                          ; preds = %else64
  ret i64 %call59, !dbg !428

while.cond:                                       ; preds = %merge80, %merge13
  %i70 = load i64, ptr %i, align 8, !dbg !433, !tbaa !8
  %lt = icmp slt i64 %i70, %call, !dbg !433
  %lt.i64 = zext i1 %lt to i64, !dbg !433
  %cond71 = trunc i64 %lt.i64 to i1, !dbg !433
  br i1 %cond71, label %while.body, label %while.end, !dbg !433

while.body:                                       ; preds = %while.cond
  %s72 = load i64, ptr %s, align 8, !dbg !443, !tbaa !8
  %i73 = load i64, ptr %i, align 8, !dbg !443, !tbaa !8
  %chr74 = call i64 @byte_at(i64 %s72, i64 %i73), !dbg !443
  %ch = alloca i64, align 8, !dbg !443
  store i64 %chr74, ptr %ch, align 8, !dbg !443
    #dbg_declare(ptr %ch, !418, !DIExpression(), !444)
  %eq75 = icmp eq i64 %chr74, 95, !dbg !443
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !443
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !443
  br i1 %cond77, label %then78, label %else79, !dbg !443

while.end:                                        ; preds = %while.cond
  %negative94 = load i64, ptr %negative, align 8, !dbg !445, !tbaa !8
  %cond95 = trunc i64 %negative94 to i1, !dbg !445
  br i1 %cond95, label %then96, label %else97, !dbg !445

then78:                                           ; preds = %while.body
  br label %merge80, !dbg !443

else79:                                           ; preds = %while.body
  %ge81 = icmp sge i64 %chr74, 48, !dbg !443
  %ge.i6482 = zext i1 %ge81 to i64, !dbg !443
  %and.l = trunc i64 %ge.i6482 to i1, !dbg !443
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !443

merge80:                                          ; preds = %merge86, %then78
  %ifval91 = phi i64 [ 0, %then78 ], [ %ifval90, %merge86 ], !dbg !446
  %i92 = load i64, ptr %i, align 8, !dbg !445, !tbaa !8
  %add93 = add i64 %i92, 1, !dbg !445
  store i64 %add93, ptr %i, align 8, !dbg !445, !tbaa !8
  br label %while.cond, !dbg !445

and.rhs:                                          ; preds = %else79
  %le = icmp sle i64 %chr74, 57, !dbg !443
  %le.i64 = zext i1 %le to i64, !dbg !443
  %and.r = trunc i64 %le.i64 to i1, !dbg !443
  br label %and.merge, !dbg !443

and.merge:                                        ; preds = %and.rhs, %else79
  %and = phi i64 [ 0, %else79 ], [ %le.i64, %and.rhs ], !dbg !443
  %cond83 = trunc i64 %and to i1, !dbg !443
  br i1 %cond83, label %then84, label %else85, !dbg !443

then84:                                           ; preds = %and.merge
  %result87 = load i64, ptr %result, align 8, !dbg !446, !tbaa !8
  %mul = mul i64 %result87, 10, !dbg !446
  %sub88 = sub i64 %chr74, 48, !dbg !446
  %add89 = add i64 %mul, %sub88, !dbg !446
  store i64 %add89, ptr %result, align 8, !dbg !446, !tbaa !8
  br label %merge86, !dbg !446

else85:                                           ; preds = %and.merge
  br label %merge86, !dbg !446

merge86:                                          ; preds = %else85, %then84
  %ifval90 = phi i64 [ %add89, %then84 ], [ 0, %else85 ], !dbg !446
  br label %merge80, !dbg !446

then96:                                           ; preds = %while.end
  %result99 = load i64, ptr %result, align 8, !dbg !447, !tbaa !8
  %sub100 = sub i64 0, %result99, !dbg !447
  ret i64 %sub100, !dbg !447

else97:                                           ; preds = %while.end
  br label %merge98, !dbg !447

merge98:                                          ; preds = %else97
  %result101 = load i64, ptr %result, align 8, !dbg !448, !tbaa !8
  ret i64 %result101, !dbg !448
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @parse_hex(i64 %0, i64 %1) !dbg !449 {
entry:
  %s = alloca i64, align 8, !dbg !448
  store i64 %0, ptr %s, align 8, !dbg !448
  %start = alloca i64, align 8, !dbg !448
  store i64 %1, ptr %start, align 8, !dbg !448
  %result = alloca i64, align 8, !dbg !454
  store i64 0, ptr %result, align 8, !dbg !454, !tbaa !8
    #dbg_declare(ptr %result, !451, !DIExpression(), !455)
  %i = alloca i64, align 8, !dbg !456
  %start1 = load i64, ptr %start, align 8, !dbg !456, !tbaa !8
  store i64 %start1, ptr %i, align 8, !dbg !456, !tbaa !8
    #dbg_declare(ptr %i, !452, !DIExpression(), !457)
  br label %while.cond, !dbg !458

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !458, !tbaa !8
  %s3 = load i64, ptr %s, align 8, !dbg !458, !tbaa !8
  %call = call i64 @len(i64 %s3), !dbg !458
  %lt = icmp slt i64 %i2, %call, !dbg !458
  %lt.i64 = zext i1 %lt to i64, !dbg !458
  %cond = trunc i64 %lt.i64 to i1, !dbg !458
  br i1 %cond, label %while.body, label %while.end, !dbg !458

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !459, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !459, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !459
  %c = alloca i64, align 8, !dbg !459
  store i64 %chr, ptr %c, align 8, !dbg !459
    #dbg_declare(ptr %c, !453, !DIExpression(), !460)
  %eq = icmp eq i64 %chr, 95, !dbg !459
  %eq.i64 = zext i1 %eq to i64, !dbg !459
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !459
  br i1 %cond6, label %then, label %else, !dbg !459

while.end:                                        ; preds = %while.cond
  %result51 = load i64, ptr %result, align 8, !dbg !461, !tbaa !8
  ret i64 %result51, !dbg !461

then:                                             ; preds = %while.body
  br label %merge, !dbg !459

else:                                             ; preds = %while.body
  %ge = icmp sge i64 %chr, 48, !dbg !459
  %ge.i64 = zext i1 %ge to i64, !dbg !459
  %and.l = trunc i64 %ge.i64 to i1, !dbg !459
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !459

merge:                                            ; preds = %merge42, %then
  %ifval48 = phi i64 [ 0, %then ], [ %ifval47, %merge42 ], !dbg !462
  %i49 = load i64, ptr %i, align 8, !dbg !463, !tbaa !8
  %add50 = add i64 %i49, 1, !dbg !463
  store i64 %add50, ptr %i, align 8, !dbg !463, !tbaa !8
  br label %while.cond, !dbg !463

and.rhs:                                          ; preds = %else
  %le = icmp sle i64 %chr, 57, !dbg !459
  %le.i64 = zext i1 %le to i64, !dbg !459
  %and.r = trunc i64 %le.i64 to i1, !dbg !459
  br label %and.merge, !dbg !459

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %le.i64, %and.rhs ], !dbg !459
  %cond7 = trunc i64 %and to i1, !dbg !459
  br i1 %cond7, label %then8, label %else9, !dbg !459

then8:                                            ; preds = %and.merge
  %result11 = load i64, ptr %result, align 8, !dbg !464, !tbaa !8
  %mul = mul i64 %result11, 16, !dbg !464
  %sub = sub i64 %chr, 48, !dbg !464
  %add = add i64 %mul, %sub, !dbg !464
  store i64 %add, ptr %result, align 8, !dbg !464, !tbaa !8
  br label %merge10, !dbg !464

else9:                                            ; preds = %and.merge
  br label %merge10, !dbg !464

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ], !dbg !464
  %ge12 = icmp sge i64 %chr, 97, !dbg !464
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !464
  %and.l14 = trunc i64 %ge.i6413 to i1, !dbg !464
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !464

and.rhs15:                                        ; preds = %merge10
  %le17 = icmp sle i64 %chr, 102, !dbg !464
  %le.i6418 = zext i1 %le17 to i64, !dbg !464
  %and.r19 = trunc i64 %le.i6418 to i1, !dbg !464
  br label %and.merge16, !dbg !464

and.merge16:                                      ; preds = %and.rhs15, %merge10
  %and20 = phi i64 [ 0, %merge10 ], [ %le.i6418, %and.rhs15 ], !dbg !464
  %cond21 = trunc i64 %and20 to i1, !dbg !464
  br i1 %cond21, label %then22, label %else23, !dbg !464

then22:                                           ; preds = %and.merge16
  %result25 = load i64, ptr %result, align 8, !dbg !465, !tbaa !8
  %mul26 = mul i64 %result25, 16, !dbg !465
  %sub27 = sub i64 %chr, 87, !dbg !465
  %add28 = add i64 %mul26, %sub27, !dbg !465
  store i64 %add28, ptr %result, align 8, !dbg !465, !tbaa !8
  br label %merge24, !dbg !465

else23:                                           ; preds = %and.merge16
  br label %merge24, !dbg !465

merge24:                                          ; preds = %else23, %then22
  %ifval29 = phi i64 [ %add28, %then22 ], [ 0, %else23 ], !dbg !465
  %ge30 = icmp sge i64 %chr, 65, !dbg !465
  %ge.i6431 = zext i1 %ge30 to i64, !dbg !465
  %and.l32 = trunc i64 %ge.i6431 to i1, !dbg !465
  br i1 %and.l32, label %and.rhs33, label %and.merge34, !dbg !465

and.rhs33:                                        ; preds = %merge24
  %le35 = icmp sle i64 %chr, 70, !dbg !465
  %le.i6436 = zext i1 %le35 to i64, !dbg !465
  %and.r37 = trunc i64 %le.i6436 to i1, !dbg !465
  br label %and.merge34, !dbg !465

and.merge34:                                      ; preds = %and.rhs33, %merge24
  %and38 = phi i64 [ 0, %merge24 ], [ %le.i6436, %and.rhs33 ], !dbg !465
  %cond39 = trunc i64 %and38 to i1, !dbg !465
  br i1 %cond39, label %then40, label %else41, !dbg !465

then40:                                           ; preds = %and.merge34
  %result43 = load i64, ptr %result, align 8, !dbg !462, !tbaa !8
  %mul44 = mul i64 %result43, 16, !dbg !462
  %sub45 = sub i64 %chr, 55, !dbg !462
  %add46 = add i64 %mul44, %sub45, !dbg !462
  store i64 %add46, ptr %result, align 8, !dbg !462, !tbaa !8
  br label %merge42, !dbg !462

else41:                                           ; preds = %and.merge34
  br label %merge42, !dbg !462

merge42:                                          ; preds = %else41, %then40
  %ifval47 = phi i64 [ %add46, %then40 ], [ 0, %else41 ], !dbg !462
  br label %merge, !dbg !462
}

define internal i64 @parse_bin(i64 %0, i64 %1) !dbg !466 {
entry:
  %s = alloca i64, align 8, !dbg !461
  store i64 %0, ptr %s, align 8, !dbg !461
  %start = alloca i64, align 8, !dbg !461
  store i64 %1, ptr %start, align 8, !dbg !461
  %result = alloca i64, align 8, !dbg !471
  store i64 0, ptr %result, align 8, !dbg !471, !tbaa !8
    #dbg_declare(ptr %result, !468, !DIExpression(), !472)
  %i = alloca i64, align 8, !dbg !473
  %start1 = load i64, ptr %start, align 8, !dbg !473, !tbaa !8
  store i64 %start1, ptr %i, align 8, !dbg !473, !tbaa !8
    #dbg_declare(ptr %i, !469, !DIExpression(), !474)
  br label %while.cond, !dbg !475

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !475, !tbaa !8
  %s3 = load i64, ptr %s, align 8, !dbg !475, !tbaa !8
  %call = call i64 @len(i64 %s3), !dbg !475
  %lt = icmp slt i64 %i2, %call, !dbg !475
  %lt.i64 = zext i1 %lt to i64, !dbg !475
  %cond = trunc i64 %lt.i64 to i1, !dbg !475
  br i1 %cond, label %while.body, label %while.end, !dbg !475

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !476, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !476, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !476
  %c = alloca i64, align 8, !dbg !476
  store i64 %chr, ptr %c, align 8, !dbg !476
    #dbg_declare(ptr %c, !470, !DIExpression(), !477)
  %eq = icmp eq i64 %chr, 95, !dbg !476
  %eq.i64 = zext i1 %eq to i64, !dbg !476
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !476
  br i1 %cond6, label %then, label %else, !dbg !476

while.end:                                        ; preds = %while.cond
  %result26 = load i64, ptr %result, align 8, !dbg !478, !tbaa !8
  ret i64 %result26, !dbg !478

then:                                             ; preds = %while.body
  br label %merge, !dbg !476

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 48, !dbg !476
  %eq.i648 = zext i1 %eq7 to i64, !dbg !476
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !476
  br i1 %cond9, label %then10, label %else11, !dbg !476

merge:                                            ; preds = %merge19, %then
  %ifval23 = phi i64 [ 0, %then ], [ %ifval22, %merge19 ], !dbg !479
  %i24 = load i64, ptr %i, align 8, !dbg !480, !tbaa !8
  %add25 = add i64 %i24, 1, !dbg !480
  store i64 %add25, ptr %i, align 8, !dbg !480, !tbaa !8
  br label %while.cond, !dbg !480

then10:                                           ; preds = %else
  %result13 = load i64, ptr %result, align 8, !dbg !481, !tbaa !8
  %mul = mul i64 %result13, 2, !dbg !481
  store i64 %mul, ptr %result, align 8, !dbg !481, !tbaa !8
  br label %merge12, !dbg !481

else11:                                           ; preds = %else
  br label %merge12, !dbg !481

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %mul, %then10 ], [ 0, %else11 ], !dbg !481
  %eq14 = icmp eq i64 %chr, 49, !dbg !481
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !481
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !481
  br i1 %cond16, label %then17, label %else18, !dbg !481

then17:                                           ; preds = %merge12
  %result20 = load i64, ptr %result, align 8, !dbg !479, !tbaa !8
  %mul21 = mul i64 %result20, 2, !dbg !479
  %add = add i64 %mul21, 1, !dbg !479
  store i64 %add, ptr %result, align 8, !dbg !479, !tbaa !8
  br label %merge19, !dbg !479

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !479

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %add, %then17 ], [ 0, %else18 ], !dbg !479
  br label %merge, !dbg !479
}

define i64 @parse_float_literal(i64 %0) !dbg !482 {
entry:
  %s = alloca i64, align 8, !dbg !478
  store i64 %0, ptr %s, align 8, !dbg !478
  %s1 = load i64, ptr %s, align 8, !dbg !494, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !494
  %len = alloca i64, align 8, !dbg !494
  store i64 %call, ptr %len, align 8, !dbg !494
    #dbg_declare(ptr %len, !484, !DIExpression(), !495)
  %eq = icmp eq i64 %call, 0, !dbg !494
  %eq.i64 = zext i1 %eq to i64, !dbg !494
  %cond = trunc i64 %eq.i64 to i1, !dbg !494
  br i1 %cond, label %then, label %else, !dbg !494

then:                                             ; preds = %entry
  ret i64 0, !dbg !496

else:                                             ; preds = %entry
  br label %merge, !dbg !496

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !497
  store i64 0, ptr %start, align 8, !dbg !497, !tbaa !8
    #dbg_declare(ptr %start, !485, !DIExpression(), !498)
  %negative = alloca i64, align 8, !dbg !499
  store i64 0, ptr %negative, align 8, !dbg !499, !tbaa !8
    #dbg_declare(ptr %negative, !486, !DIExpression(), !500)
  %s2 = load i64, ptr %s, align 8, !dbg !499, !tbaa !8
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !499
  %eq3 = icmp eq i64 %chr, 45, !dbg !499
  %eq.i644 = zext i1 %eq3 to i64, !dbg !499
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !499
  br i1 %cond5, label %then6, label %else7, !dbg !499

then6:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !501, !tbaa !8
  store i64 1, ptr %start, align 8, !dbg !502, !tbaa !8
  br label %merge8, !dbg !502

else7:                                            ; preds = %merge
  br label %merge8, !dbg !502

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !502
  %int_part = alloca i64, align 8, !dbg !503
  store i64 0, ptr %int_part, align 8, !dbg !503, !tbaa !8
    #dbg_declare(ptr %int_part, !487, !DIExpression(), !504)
  %i = alloca i64, align 8, !dbg !505
  %start9 = load i64, ptr %start, align 8, !dbg !505, !tbaa !8
  store i64 %start9, ptr %i, align 8, !dbg !505, !tbaa !8
    #dbg_declare(ptr %i, !488, !DIExpression(), !506)
  br label %while.cond, !dbg !507

while.cond:                                       ; preds = %merge28, %merge8
  %i10 = load i64, ptr %i, align 8, !dbg !507, !tbaa !8
  %lt = icmp slt i64 %i10, %call, !dbg !507
  %lt.i64 = zext i1 %lt to i64, !dbg !507
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !507
  br i1 %cond11, label %while.body, label %while.end, !dbg !507

while.body:                                       ; preds = %while.cond
  %s12 = load i64, ptr %s, align 8, !dbg !508, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !508, !tbaa !8
  %chr14 = call i64 @byte_at(i64 %s12, i64 %i13), !dbg !508
  %ch = alloca i64, align 8, !dbg !508
  store i64 %chr14, ptr %ch, align 8, !dbg !508
    #dbg_declare(ptr %ch, !489, !DIExpression(), !509)
  %eq15 = icmp eq i64 %chr14, 46, !dbg !508
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !508
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !508
  br i1 %cond17, label %then18, label %else19, !dbg !508

while.end:                                        ; preds = %then18, %while.cond
  %frac_part = alloca i64, align 8, !dbg !510
  store i64 0, ptr %frac_part, align 8, !dbg !510, !tbaa !8
    #dbg_declare(ptr %frac_part, !490, !DIExpression(), !511)
  %frac_div = alloca i64, align 8, !dbg !512
  store i64 4621819117588971520, ptr %frac_div, align 8, !dbg !512, !tbaa !8
    #dbg_declare(ptr %frac_div, !491, !DIExpression(), !513)
  br label %while.cond40, !dbg !514

then18:                                           ; preds = %while.body
  %i21 = load i64, ptr %i, align 8, !dbg !515, !tbaa !8
  %add = add i64 %i21, 1, !dbg !515
  store i64 %add, ptr %i, align 8, !dbg !515, !tbaa !8
  br label %while.end, !dbg !516

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !516

merge20:                                          ; preds = %else19, %post.break
  %ifval22 = phi i64 [ 0, %post.break ], [ 0, %else19 ], !dbg !516
  %eq23 = icmp eq i64 %chr14, 95, !dbg !516
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !516
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !516
  br i1 %cond25, label %then26, label %else27, !dbg !516

post.break:                                       ; No predecessors!
  br label %merge20, !dbg !516

then26:                                           ; preds = %merge20
  br label %merge28, !dbg !516

else27:                                           ; preds = %merge20
  %ge = icmp sge i64 %chr14, 48, !dbg !516
  %ge.i64 = zext i1 %ge to i64, !dbg !516
  %and.l = trunc i64 %ge.i64 to i1, !dbg !516
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !516

merge28:                                          ; preds = %merge32, %then26
  %ifval37 = phi i64 [ 0, %then26 ], [ %ifval36, %merge32 ], !dbg !517
  %i38 = load i64, ptr %i, align 8, !dbg !518, !tbaa !8
  %add39 = add i64 %i38, 1, !dbg !518
  store i64 %add39, ptr %i, align 8, !dbg !518, !tbaa !8
  br label %while.cond, !dbg !518

and.rhs:                                          ; preds = %else27
  %le = icmp sle i64 %chr14, 57, !dbg !516
  %le.i64 = zext i1 %le to i64, !dbg !516
  %and.r = trunc i64 %le.i64 to i1, !dbg !516
  br label %and.merge, !dbg !516

and.merge:                                        ; preds = %and.rhs, %else27
  %and = phi i64 [ 0, %else27 ], [ %le.i64, %and.rhs ], !dbg !516
  %cond29 = trunc i64 %and to i1, !dbg !516
  br i1 %cond29, label %then30, label %else31, !dbg !516

then30:                                           ; preds = %and.merge
  %int_part33 = load i64, ptr %int_part, align 8, !dbg !517, !tbaa !8
  %fl = bitcast i64 %int_part33 to double, !dbg !517
  %fmul = fmul double %fl, 1.000000e+01, !dbg !517
  %f.i64 = bitcast double %fmul to i64, !dbg !517
  %sub = sub i64 %chr14, 48, !dbg !517
  %fl34 = bitcast i64 %f.i64 to double, !dbg !517
  %fr = bitcast i64 %sub to double, !dbg !517
  %fadd = fadd double %fl34, %fr, !dbg !517
  %f.i6435 = bitcast double %fadd to i64, !dbg !517
  store i64 %f.i6435, ptr %int_part, align 8, !dbg !517, !tbaa !8
  br label %merge32, !dbg !517

else31:                                           ; preds = %and.merge
  br label %merge32, !dbg !517

merge32:                                          ; preds = %else31, %then30
  %ifval36 = phi i64 [ %f.i6435, %then30 ], [ 0, %else31 ], !dbg !517
  br label %merge28, !dbg !517

while.cond40:                                     ; preds = %merge56, %while.end
  %i43 = load i64, ptr %i, align 8, !dbg !514, !tbaa !8
  %lt44 = icmp slt i64 %i43, %call, !dbg !514
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !514
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !514
  br i1 %cond46, label %while.body41, label %while.end42, !dbg !514

while.body41:                                     ; preds = %while.cond40
  %s47 = load i64, ptr %s, align 8, !dbg !519, !tbaa !8
  %i48 = load i64, ptr %i, align 8, !dbg !519, !tbaa !8
  %chr49 = call i64 @byte_at(i64 %s47, i64 %i48), !dbg !519
  %ch50 = alloca i64, align 8, !dbg !519
  store i64 %chr49, ptr %ch50, align 8, !dbg !519
    #dbg_declare(ptr %ch50, !492, !DIExpression(), !520)
  %eq51 = icmp eq i64 %chr49, 95, !dbg !519
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !519
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !519
  br i1 %cond53, label %then54, label %else55, !dbg !519

while.end42:                                      ; preds = %while.cond40
  %result = alloca i64, align 8, !dbg !521
  %int_part88 = load i64, ptr %int_part, align 8, !dbg !521, !tbaa !8
  %frac_part89 = load i64, ptr %frac_part, align 8, !dbg !521, !tbaa !8
  %fl90 = bitcast i64 %int_part88 to double, !dbg !521
  %fr91 = bitcast i64 %frac_part89 to double, !dbg !521
  %fadd92 = fadd double %fl90, %fr91, !dbg !521
  %f.i6493 = bitcast double %fadd92 to i64, !dbg !521
  store i64 %f.i6493, ptr %result, align 8, !dbg !521, !tbaa !8
    #dbg_declare(ptr %result, !493, !DIExpression(), !522)
  %negative94 = load i64, ptr %negative, align 8, !dbg !521, !tbaa !8
  %cond95 = trunc i64 %negative94 to i1, !dbg !521
  br i1 %cond95, label %then96, label %else97, !dbg !521

then54:                                           ; preds = %while.body41
  br label %merge56, !dbg !519

else55:                                           ; preds = %while.body41
  %ge57 = icmp sge i64 %chr49, 48, !dbg !519
  %ge.i6458 = zext i1 %ge57 to i64, !dbg !519
  %and.l59 = trunc i64 %ge.i6458 to i1, !dbg !519
  br i1 %and.l59, label %and.rhs60, label %and.merge61, !dbg !519

merge56:                                          ; preds = %merge69, %then54
  %ifval85 = phi i64 [ 0, %then54 ], [ %ifval84, %merge69 ], !dbg !523
  %i86 = load i64, ptr %i, align 8, !dbg !524, !tbaa !8
  %add87 = add i64 %i86, 1, !dbg !524
  store i64 %add87, ptr %i, align 8, !dbg !524, !tbaa !8
  br label %while.cond40, !dbg !524

and.rhs60:                                        ; preds = %else55
  %le62 = icmp sle i64 %chr49, 57, !dbg !519
  %le.i6463 = zext i1 %le62 to i64, !dbg !519
  %and.r64 = trunc i64 %le.i6463 to i1, !dbg !519
  br label %and.merge61, !dbg !519

and.merge61:                                      ; preds = %and.rhs60, %else55
  %and65 = phi i64 [ 0, %else55 ], [ %le.i6463, %and.rhs60 ], !dbg !519
  %cond66 = trunc i64 %and65 to i1, !dbg !519
  br i1 %cond66, label %then67, label %else68, !dbg !519

then67:                                           ; preds = %and.merge61
  %frac_part70 = load i64, ptr %frac_part, align 8, !dbg !525, !tbaa !8
  %sub71 = sub i64 %chr49, 48, !dbg !525
  %frac_div72 = load i64, ptr %frac_div, align 8, !dbg !525, !tbaa !8
  %fl73 = bitcast i64 %sub71 to double, !dbg !525
  %fr74 = bitcast i64 %frac_div72 to double, !dbg !525
  %fdiv = fdiv double %fl73, %fr74, !dbg !525
  %f.i6475 = bitcast double %fdiv to i64, !dbg !525
  %fl76 = bitcast i64 %frac_part70 to double, !dbg !525
  %fr77 = bitcast i64 %f.i6475 to double, !dbg !525
  %fadd78 = fadd double %fl76, %fr77, !dbg !525
  %f.i6479 = bitcast double %fadd78 to i64, !dbg !525
  store i64 %f.i6479, ptr %frac_part, align 8, !dbg !525, !tbaa !8
  %frac_div80 = load i64, ptr %frac_div, align 8, !dbg !523, !tbaa !8
  %fl81 = bitcast i64 %frac_div80 to double, !dbg !523
  %fmul82 = fmul double %fl81, 1.000000e+01, !dbg !523
  %f.i6483 = bitcast double %fmul82 to i64, !dbg !523
  store i64 %f.i6483, ptr %frac_div, align 8, !dbg !523, !tbaa !8
  br label %merge69, !dbg !523

else68:                                           ; preds = %and.merge61
  br label %merge69, !dbg !523

merge69:                                          ; preds = %else68, %then67
  %ifval84 = phi i64 [ %f.i6483, %then67 ], [ 0, %else68 ], !dbg !523
  br label %merge56, !dbg !523

then96:                                           ; preds = %while.end42
  %result99 = load i64, ptr %result, align 8, !dbg !526, !tbaa !8
  %fr100 = bitcast i64 %result99 to double, !dbg !526
  %fsub = fsub double 0.000000e+00, %fr100, !dbg !526
  %f.i64101 = bitcast double %fsub to i64, !dbg !526
  store i64 %f.i64101, ptr %result, align 8, !dbg !526, !tbaa !8
  br label %merge98, !dbg !526

else97:                                           ; preds = %while.end42
  br label %merge98, !dbg !526

merge98:                                          ; preds = %else97, %then96
  %ifval102 = phi i64 [ %f.i64101, %then96 ], [ 0, %else97 ], !dbg !526
  %result103 = load i64, ptr %result, align 8, !dbg !527, !tbaa !8
  ret i64 %result103, !dbg !527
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
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "Lowerer.get_decl_count", linkageName: "Lowerer.get_decl_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 70, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "Lowerer.get_decl", linkageName: "Lowerer.get_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 74, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "Lowerer.next_binding_id", linkageName: "Lowerer.next_binding_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "id", scope: !16, file: !1, line: 78, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 78, column: 9, scope: !16)
!21 = !DILocation(line: 78, scope: !16)
!22 = !DILocation(line: 79, column: 22, scope: !16)
!23 = !DILocation(line: 80, column: 9, scope: !16)
!24 = distinct !DISubprogram(name: "Lowerer.register_binding", linkageName: "Lowerer.register_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = distinct !DISubprogram(name: "Lowerer.save_scope", linkageName: "Lowerer.save_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 91, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "Lowerer.restore_scope", linkageName: "Lowerer.restore_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 96, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "Lowerer.resolve_name", linkageName: "Lowerer.resolve_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 105, type: !19)
!32 = !DILocation(line: 105, column: 9, scope: !29)
!33 = !DILocation(line: 105, scope: !29)
!34 = !DILocation(line: 106, column: 9, scope: !29)
!35 = !DILocation(line: 107, column: 15, scope: !29)
!36 = !DILocation(line: 109, column: 17, scope: !29)
!37 = !DILocation(line: 112, column: 9, scope: !29)
!38 = distinct !DISubprogram(name: "Lowerer.error", linkageName: "Lowerer.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = distinct !DISubprogram(name: "Lowerer.lower_file", linkageName: "Lowerer.lower_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43, !44, !45, !46}
!41 = !DILocalVariable(name: "decls", scope: !39, file: !1, line: 124, type: !19)
!42 = !DILocalVariable(name: "existing_names", scope: !39, file: !1, line: 128, type: !19)
!43 = !DILocalVariable(name: "fd_effect", scope: !39, file: !1, line: 155, type: !19)
!44 = !DILocalVariable(name: "is_async", scope: !39, file: !1, line: 156, type: !19)
!45 = !DILocalVariable(name: "actx", scope: !39, file: !1, line: 166, type: !19)
!46 = !DILocalVariable(name: "async_decls", scope: !39, file: !1, line: 167, type: !19)
!47 = !DILocation(line: 124, column: 9, scope: !39)
!48 = !DILocation(line: 124, scope: !39)
!49 = !DILocation(line: 128, column: 9, scope: !39)
!50 = !DILocation(line: 128, scope: !39)
!51 = !DILocation(line: 129, column: 9, scope: !39)
!52 = !DILocation(line: 149, column: 9, scope: !39)
!53 = !DILocation(line: 172, column: 25, scope: !39)
!54 = !DILocation(line: 203, column: 27, scope: !39)
!55 = !DILocation(line: 204, column: 25, scope: !39)
!56 = !DILocation(line: 205, column: 9, scope: !39)
!57 = !DILocation(line: 155, column: 21, scope: !39)
!58 = !DILocation(line: 155, scope: !39)
!59 = !DILocation(line: 156, column: 21, scope: !39)
!60 = !DILocation(line: 156, scope: !39)
!61 = !DILocation(line: 160, column: 42, scope: !39)
!62 = !DILocation(line: 166, column: 25, scope: !39)
!63 = !DILocation(line: 166, scope: !39)
!64 = !DILocation(line: 167, column: 25, scope: !39)
!65 = !{!66, !66, i64 0}
!66 = !{!"vela_ptr", !10, i64 0}
!67 = !DILocation(line: 167, scope: !39)
!68 = !DILocation(line: 168, column: 38, scope: !39)
!69 = !DILocation(line: 169, column: 25, scope: !39)
!70 = distinct !DISubprogram(name: "Lowerer.lower_fn_decl", linkageName: "Lowerer.lower_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75, !76, !77, !78}
!72 = !DILocalVariable(name: "scope_depth", scope: !70, file: !1, line: 213, type: !19)
!73 = !DILocalVariable(name: "id", scope: !70, file: !1, line: 214, type: !19)
!74 = !DILocalVariable(name: "params", scope: !70, file: !1, line: 215, type: !19)
!75 = !DILocalVariable(name: "pid", scope: !70, file: !1, line: 217, type: !19)
!76 = !DILocalVariable(name: "pname", scope: !70, file: !1, line: 218, type: !19)
!77 = !DILocalVariable(name: "ppos", scope: !70, file: !1, line: 219, type: !19)
!78 = !DILocalVariable(name: "body", scope: !70, file: !1, line: 224, type: !19)
!79 = !DILocation(line: 213, column: 9, scope: !70)
!80 = !DILocation(line: 213, scope: !70)
!81 = !DILocation(line: 214, column: 9, scope: !70)
!82 = !DILocation(line: 214, scope: !70)
!83 = !DILocation(line: 215, column: 9, scope: !70)
!84 = !DILocation(line: 215, scope: !70)
!85 = !DILocation(line: 216, column: 9, scope: !70)
!86 = !DILocation(line: 217, column: 13, scope: !70)
!87 = !DILocation(line: 217, scope: !70)
!88 = !DILocation(line: 218, column: 13, scope: !70)
!89 = !DILocation(line: 218, scope: !70)
!90 = !DILocation(line: 219, column: 13, scope: !70)
!91 = !DILocation(line: 219, scope: !70)
!92 = !DILocation(line: 224, column: 9, scope: !70)
!93 = !DILocation(line: 224, scope: !70)
!94 = !DILocation(line: 226, column: 9, scope: !70)
!95 = distinct !DISubprogram(name: "Lowerer.lower_struct_decl", linkageName: "Lowerer.lower_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100, !101}
!97 = !DILocalVariable(name: "fields", scope: !95, file: !1, line: 234, type: !19)
!98 = !DILocalVariable(name: "fname", scope: !95, file: !1, line: 236, type: !19)
!99 = !DILocalVariable(name: "fpos", scope: !95, file: !1, line: 237, type: !19)
!100 = !DILocalVariable(name: "methods", scope: !95, file: !1, line: 240, type: !19)
!101 = !DILocalVariable(name: "m", scope: !95, file: !1, line: 242, type: !19)
!102 = !DILocation(line: 234, column: 9, scope: !95)
!103 = !DILocation(line: 234, scope: !95)
!104 = !DILocation(line: 235, column: 9, scope: !95)
!105 = !DILocation(line: 236, column: 13, scope: !95)
!106 = !DILocation(line: 236, scope: !95)
!107 = !DILocation(line: 237, column: 13, scope: !95)
!108 = !DILocation(line: 237, scope: !95)
!109 = !DILocation(line: 240, column: 9, scope: !95)
!110 = !DILocation(line: 240, scope: !95)
!111 = !DILocation(line: 241, column: 9, scope: !95)
!112 = !DILocation(line: 242, column: 13, scope: !95)
!113 = !DILocation(line: 242, scope: !95)
!114 = !DILocation(line: 245, column: 9, scope: !95)
!115 = distinct !DISubprogram(name: "Lowerer.lower_enum_decl", linkageName: "Lowerer.lower_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119}
!117 = !DILocalVariable(name: "variants", scope: !115, file: !1, line: 252, type: !19)
!118 = !DILocalVariable(name: "vname", scope: !115, file: !1, line: 254, type: !19)
!119 = !DILocalVariable(name: "vpos", scope: !115, file: !1, line: 255, type: !19)
!120 = !DILocation(line: 252, column: 9, scope: !115)
!121 = !DILocation(line: 252, scope: !115)
!122 = !DILocation(line: 253, column: 9, scope: !115)
!123 = !DILocation(line: 254, column: 13, scope: !115)
!124 = !DILocation(line: 254, scope: !115)
!125 = !DILocation(line: 255, column: 13, scope: !115)
!126 = !DILocation(line: 255, scope: !115)
!127 = !DILocation(line: 258, column: 9, scope: !115)
!128 = distinct !DISubprogram(name: "Lowerer.lower_impl_decl", linkageName: "Lowerer.lower_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "methods", scope: !128, file: !1, line: 264, type: !19)
!131 = !DILocalVariable(name: "m", scope: !128, file: !1, line: 266, type: !19)
!132 = !DILocation(line: 264, column: 9, scope: !128)
!133 = !DILocation(line: 264, scope: !128)
!134 = !DILocation(line: 265, column: 9, scope: !128)
!135 = !DILocation(line: 266, column: 13, scope: !128)
!136 = !DILocation(line: 266, scope: !128)
!137 = !DILocation(line: 269, column: 9, scope: !128)
!138 = distinct !DISubprogram(name: "Lowerer.lower_trait_decl", linkageName: "Lowerer.lower_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "methods", scope: !138, file: !1, line: 276, type: !19)
!141 = !DILocalVariable(name: "m", scope: !138, file: !1, line: 278, type: !19)
!142 = !DILocation(line: 276, column: 9, scope: !138)
!143 = !DILocation(line: 276, scope: !138)
!144 = !DILocation(line: 277, column: 9, scope: !138)
!145 = !DILocation(line: 278, column: 13, scope: !138)
!146 = !DILocation(line: 278, scope: !138)
!147 = !DILocation(line: 281, column: 9, scope: !138)
!148 = distinct !DISubprogram(name: "Lowerer.lower_block", linkageName: "Lowerer.lower_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152}
!150 = !DILocalVariable(name: "scope_depth", scope: !148, file: !1, line: 291, type: !19)
!151 = !DILocalVariable(name: "stmts", scope: !148, file: !1, line: 292, type: !19)
!152 = !DILocalVariable(name: "s", scope: !148, file: !1, line: 294, type: !19)
!153 = !DILocation(line: 291, column: 9, scope: !148)
!154 = !DILocation(line: 291, scope: !148)
!155 = !DILocation(line: 292, column: 9, scope: !148)
!156 = !DILocation(line: 292, scope: !148)
!157 = !DILocation(line: 293, column: 9, scope: !148)
!158 = !DILocation(line: 294, column: 13, scope: !148)
!159 = !DILocation(line: 294, scope: !148)
!160 = !DILocation(line: 298, column: 9, scope: !148)
!161 = distinct !DISubprogram(name: "Lowerer.lower_stmt", linkageName: "Lowerer.lower_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163}
!163 = !DILocalVariable(name: "expr", scope: !161, file: !1, line: 311, type: !19)
!164 = !DILocation(line: 322, column: 37, scope: !161)
!165 = !DILocation(line: 311, column: 17, scope: !161)
!166 = !DILocation(line: 311, scope: !161)
!167 = !DILocation(line: 312, column: 17, scope: !161)
!168 = !DILocation(line: 314, column: 34, scope: !161)
!169 = !DILocation(line: 315, column: 35, scope: !161)
!170 = !DILocation(line: 316, column: 35, scope: !161)
!171 = !DILocation(line: 317, column: 37, scope: !161)
!172 = !DILocation(line: 318, column: 31, scope: !161)
!173 = !DILocation(line: 319, column: 33, scope: !161)
!174 = !DILocation(line: 320, column: 36, scope: !161)
!175 = !DILocation(line: 321, column: 33, scope: !161)
!176 = distinct !DISubprogram(name: "Lowerer.lower_return", linkageName: "Lowerer.lower_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "value", scope: !176, file: !1, line: 370, type: !19)
!179 = !DILocation(line: 366, column: 9, scope: !180)
!180 = distinct !DISubprogram(name: "Lowerer.lower_assign", linkageName: "Lowerer.lower_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183, !184, !185, !186, !187}
!182 = !DILocalVariable(name: "target", scope: !180, file: !1, line: 354, type: !19)
!183 = !DILocalVariable(name: "value", scope: !180, file: !1, line: 356, type: !19)
!184 = !DILocalVariable(name: "bin_op", scope: !180, file: !1, line: 360, type: !19)
!185 = !DILocalVariable(name: "rhs", scope: !180, file: !1, line: 361, type: !19)
!186 = !DILocalVariable(name: "target2", scope: !180, file: !1, line: 362, type: !19)
!187 = !DILocalVariable(name: "bin", scope: !180, file: !1, line: 363, type: !19)
!188 = !DILocation(line: 370, column: 9, scope: !176)
!189 = !DILocation(line: 370, scope: !176)
!190 = !DILocation(line: 373, column: 23, scope: !176)
!191 = !DILocation(line: 377, column: 9, scope: !176)
!192 = !DILocation(line: 348, column: 9, scope: !193)
!193 = distinct !DISubprogram(name: "Lowerer.lower_const_decl", linkageName: "Lowerer.lower_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196}
!195 = !DILocalVariable(name: "id", scope: !193, file: !1, line: 344, type: !19)
!196 = !DILocalVariable(name: "init", scope: !193, file: !1, line: 346, type: !19)
!197 = !DILocation(line: 354, column: 9, scope: !180)
!198 = !DILocation(line: 354, scope: !180)
!199 = !DILocation(line: 356, column: 13, scope: !180)
!200 = !DILocation(line: 356, scope: !180)
!201 = !DILocation(line: 357, column: 13, scope: !180)
!202 = !DILocation(line: 360, column: 9, scope: !180)
!203 = !DILocation(line: 360, scope: !180)
!204 = !DILocation(line: 361, column: 9, scope: !180)
!205 = !DILocation(line: 361, scope: !180)
!206 = !DILocation(line: 362, column: 9, scope: !180)
!207 = !DILocation(line: 362, scope: !180)
!208 = !DILocation(line: 363, column: 9, scope: !180)
!209 = !DILocation(line: 363, scope: !180)
!210 = distinct !DISubprogram(name: "Lowerer.lower_var_decl", linkageName: "Lowerer.lower_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212, !213}
!212 = !DILocalVariable(name: "id", scope: !210, file: !1, line: 327, type: !19)
!213 = !DILocalVariable(name: "init", scope: !210, file: !1, line: 330, type: !19)
!214 = !DILocation(line: 327, column: 9, scope: !210)
!215 = !DILocation(line: 327, scope: !210)
!216 = !DILocation(line: 330, column: 9, scope: !210)
!217 = !DILocation(line: 330, scope: !210)
!218 = !DILocation(line: 333, column: 22, scope: !210)
!219 = !DILocation(line: 338, column: 9, scope: !210)
!220 = !DILocation(line: 344, column: 9, scope: !193)
!221 = !DILocation(line: 344, scope: !193)
!222 = !DILocation(line: 346, column: 9, scope: !193)
!223 = !DILocation(line: 346, scope: !193)
!224 = distinct !DISubprogram(name: "Lowerer.lower_for", linkageName: "Lowerer.lower_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227, !228}
!226 = !DILocalVariable(name: "cond_expr", scope: !224, file: !1, line: 394, type: !19)
!227 = !DILocalVariable(name: "body", scope: !224, file: !1, line: 395, type: !19)
!228 = !DILocalVariable(name: "body", scope: !224, file: !1, line: 403, type: !19)
!229 = !DILocation(line: 383, column: 33, scope: !224)
!230 = !DILocation(line: 388, column: 34, scope: !224)
!231 = !DILocation(line: 396, column: 17, scope: !224)
!232 = !DILocation(line: 403, column: 9, scope: !224)
!233 = !DILocation(line: 403, scope: !224)
!234 = !DILocation(line: 404, column: 9, scope: !224)
!235 = !DILocation(line: 394, column: 17, scope: !224)
!236 = !DILocation(line: 394, scope: !224)
!237 = !DILocation(line: 395, column: 17, scope: !224)
!238 = !DILocation(line: 395, scope: !224)
!239 = distinct !DISubprogram(name: "Lowerer.lower_break", linkageName: "Lowerer.lower_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 542, column: 9, scope: !241)
!241 = distinct !DISubprogram(name: "Lowerer.lower_for_iter", linkageName: "Lowerer.lower_for_iter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265}
!243 = !DILocalVariable(name: "scope_depth", scope: !241, file: !1, line: 470, type: !19)
!244 = !DILocalVariable(name: "counter_id", scope: !241, file: !1, line: 471, type: !19)
!245 = !DILocalVariable(name: "item_id", scope: !241, file: !1, line: 472, type: !19)
!246 = !DILocalVariable(name: "coll_id", scope: !241, file: !1, line: 473, type: !19)
!247 = !DILocalVariable(name: "coll", scope: !241, file: !1, line: 475, type: !19)
!248 = !DILocalVariable(name: "counter_ref", scope: !241, file: !1, line: 481, type: !19)
!249 = !DILocalVariable(name: "coll_for_len", scope: !241, file: !1, line: 482, type: !19)
!250 = !DILocalVariable(name: "len_call", scope: !241, file: !1, line: 483, type: !19)
!251 = !DILocalVariable(name: "cond", scope: !241, file: !1, line: 490, type: !19)
!252 = !DILocalVariable(name: "loop_stmts", scope: !241, file: !1, line: 495, type: !19)
!253 = !DILocalVariable(name: "coll_for_idx", scope: !241, file: !1, line: 496, type: !19)
!254 = !DILocalVariable(name: "counter_for_idx", scope: !241, file: !1, line: 497, type: !19)
!255 = !DILocalVariable(name: "indexed", scope: !241, file: !1, line: 498, type: !19)
!256 = !DILocalVariable(name: "s", scope: !241, file: !1, line: 505, type: !19)
!257 = !DILocalVariable(name: "ctr_read", scope: !241, file: !1, line: 509, type: !19)
!258 = !DILocalVariable(name: "one", scope: !241, file: !1, line: 510, type: !19)
!259 = !DILocalVariable(name: "ctr_inc", scope: !241, file: !1, line: 511, type: !19)
!260 = !DILocalVariable(name: "ctr_target", scope: !241, file: !1, line: 514, type: !19)
!261 = !DILocalVariable(name: "loop_body", scope: !241, file: !1, line: 517, type: !19)
!262 = !DILocalVariable(name: "loop_stmt", scope: !241, file: !1, line: 521, type: !19)
!263 = !DILocalVariable(name: "outer_stmts", scope: !241, file: !1, line: 525, type: !19)
!264 = !DILocalVariable(name: "zero", scope: !241, file: !1, line: 531, type: !19)
!265 = !DILocalVariable(name: "outer", scope: !241, file: !1, line: 537, type: !19)
!266 = !DILocation(line: 546, column: 9, scope: !239)
!267 = distinct !DISubprogram(name: "Lowerer.lower_continue", linkageName: "Lowerer.lower_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 550, column: 9, scope: !267)
!269 = distinct !DISubprogram(name: "Lowerer.lower_defer", linkageName: "Lowerer.lower_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273}
!271 = !DILocalVariable(name: "expr", scope: !269, file: !1, line: 554, type: !19)
!272 = !DILocalVariable(name: "stmts", scope: !269, file: !1, line: 555, type: !19)
!273 = !DILocalVariable(name: "body", scope: !269, file: !1, line: 557, type: !19)
!274 = !DILocation(line: 554, column: 9, scope: !269)
!275 = !DILocation(line: 554, scope: !269)
!276 = !DILocation(line: 555, column: 9, scope: !269)
!277 = !DILocation(line: 555, scope: !269)
!278 = !DILocation(line: 557, column: 9, scope: !269)
!279 = !DILocation(line: 557, scope: !269)
!280 = !DILocation(line: 561, column: 9, scope: !269)
!281 = distinct !DISubprogram(name: "Lowerer.lower_errdefer", linkageName: "Lowerer.lower_errdefer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285}
!283 = !DILocalVariable(name: "expr", scope: !281, file: !1, line: 565, type: !19)
!284 = !DILocalVariable(name: "stmts", scope: !281, file: !1, line: 566, type: !19)
!285 = !DILocalVariable(name: "body", scope: !281, file: !1, line: 568, type: !19)
!286 = !DILocation(line: 565, column: 9, scope: !281)
!287 = !DILocation(line: 565, scope: !281)
!288 = !DILocation(line: 566, column: 9, scope: !281)
!289 = !DILocation(line: 566, scope: !281)
!290 = !DILocation(line: 568, column: 9, scope: !281)
!291 = !DILocation(line: 568, scope: !281)
!292 = !DILocation(line: 572, column: 9, scope: !281)
!293 = distinct !DISubprogram(name: "compound_to_binary_op", linkageName: "compound_to_binary_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 581, column: 33, scope: !293)
!295 = !DILocation(line: 582, column: 34, scope: !293)
!296 = !DILocation(line: 583, column: 33, scope: !293)
!297 = !DILocation(line: 584, column: 34, scope: !293)
!298 = !DILocation(line: 585, column: 36, scope: !293)
!299 = !DILocation(line: 586, column: 32, scope: !293)
!300 = !DILocation(line: 587, column: 33, scope: !293)
!301 = !DILocation(line: 588, column: 34, scope: !293)
!302 = !DILocation(line: 589, column: 32, scope: !293)
!303 = !DILocation(line: 590, column: 32, scope: !293)
!304 = !DILocation(line: 591, column: 5, scope: !293)
!305 = distinct !DISubprogram(name: "Lowerer.lower_for_range", linkageName: "Lowerer.lower_for_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !306)
!306 = !{!307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323}
!307 = !DILocalVariable(name: "scope_depth", scope: !305, file: !1, line: 412, type: !19)
!308 = !DILocalVariable(name: "iter_id", scope: !305, file: !1, line: 413, type: !19)
!309 = !DILocalVariable(name: "start_expr", scope: !305, file: !1, line: 415, type: !19)
!310 = !DILocalVariable(name: "end_expr", scope: !305, file: !1, line: 416, type: !19)
!311 = !DILocalVariable(name: "iter_ref", scope: !305, file: !1, line: 420, type: !19)
!312 = !DILocalVariable(name: "cmp_op", scope: !305, file: !1, line: 421, type: !19)
!313 = !DILocalVariable(name: "cond", scope: !305, file: !1, line: 425, type: !19)
!314 = !DILocalVariable(name: "loop_stmts", scope: !305, file: !1, line: 430, type: !19)
!315 = !DILocalVariable(name: "s", scope: !305, file: !1, line: 432, type: !19)
!316 = !DILocalVariable(name: "iter_read", scope: !305, file: !1, line: 436, type: !19)
!317 = !DILocalVariable(name: "one", scope: !305, file: !1, line: 437, type: !19)
!318 = !DILocalVariable(name: "inc", scope: !305, file: !1, line: 438, type: !19)
!319 = !DILocalVariable(name: "iter_target", scope: !305, file: !1, line: 441, type: !19)
!320 = !DILocalVariable(name: "loop_body", scope: !305, file: !1, line: 444, type: !19)
!321 = !DILocalVariable(name: "loop_stmt", scope: !305, file: !1, line: 448, type: !19)
!322 = !DILocalVariable(name: "outer_stmts", scope: !305, file: !1, line: 453, type: !19)
!323 = !DILocalVariable(name: "outer", scope: !305, file: !1, line: 459, type: !19)
!324 = !DILocation(line: 412, column: 9, scope: !305)
!325 = !DILocation(line: 412, scope: !305)
!326 = !DILocation(line: 413, column: 9, scope: !305)
!327 = !DILocation(line: 413, scope: !305)
!328 = !DILocation(line: 415, column: 9, scope: !305)
!329 = !DILocation(line: 415, scope: !305)
!330 = !DILocation(line: 416, column: 9, scope: !305)
!331 = !DILocation(line: 416, scope: !305)
!332 = !DILocation(line: 420, column: 9, scope: !305)
!333 = !DILocation(line: 420, scope: !305)
!334 = !DILocation(line: 421, column: 9, scope: !305)
!335 = !DILocation(line: 421, scope: !305)
!336 = !DILocation(line: 423, column: 20, scope: !305)
!337 = !DILocation(line: 425, column: 9, scope: !305)
!338 = !DILocation(line: 425, scope: !305)
!339 = !DILocation(line: 430, column: 9, scope: !305)
!340 = !DILocation(line: 430, scope: !305)
!341 = !DILocation(line: 431, column: 9, scope: !305)
!342 = !DILocation(line: 432, column: 13, scope: !305)
!343 = !DILocation(line: 432, scope: !305)
!344 = !DILocation(line: 436, column: 9, scope: !305)
!345 = !DILocation(line: 436, scope: !305)
!346 = !DILocation(line: 437, column: 9, scope: !305)
!347 = !DILocation(line: 437, scope: !305)
!348 = !DILocation(line: 438, column: 9, scope: !305)
!349 = !DILocation(line: 438, scope: !305)
!350 = !DILocation(line: 441, column: 9, scope: !305)
!351 = !DILocation(line: 441, scope: !305)
!352 = !DILocation(line: 444, column: 9, scope: !305)
!353 = !DILocation(line: 444, scope: !305)
!354 = !DILocation(line: 448, column: 9, scope: !305)
!355 = !DILocation(line: 448, scope: !305)
!356 = !DILocation(line: 453, column: 9, scope: !305)
!357 = !DILocation(line: 453, scope: !305)
!358 = !DILocation(line: 459, column: 9, scope: !305)
!359 = !DILocation(line: 459, scope: !305)
!360 = !DILocation(line: 464, column: 9, scope: !305)
!361 = !DILocation(line: 470, column: 9, scope: !241)
!362 = !DILocation(line: 470, scope: !241)
!363 = !DILocation(line: 471, column: 9, scope: !241)
!364 = !DILocation(line: 471, scope: !241)
!365 = !DILocation(line: 472, column: 9, scope: !241)
!366 = !DILocation(line: 472, scope: !241)
!367 = !DILocation(line: 473, column: 9, scope: !241)
!368 = !DILocation(line: 473, scope: !241)
!369 = !DILocation(line: 475, column: 9, scope: !241)
!370 = !DILocation(line: 475, scope: !241)
!371 = !DILocation(line: 481, column: 9, scope: !241)
!372 = !DILocation(line: 481, scope: !241)
!373 = !DILocation(line: 482, column: 9, scope: !241)
!374 = !DILocation(line: 482, scope: !241)
!375 = !DILocation(line: 483, column: 9, scope: !241)
!376 = !DILocation(line: 483, scope: !241)
!377 = !DILocation(line: 490, column: 9, scope: !241)
!378 = !DILocation(line: 490, scope: !241)
!379 = !DILocation(line: 495, column: 9, scope: !241)
!380 = !DILocation(line: 495, scope: !241)
!381 = !DILocation(line: 496, column: 9, scope: !241)
!382 = !DILocation(line: 496, scope: !241)
!383 = !DILocation(line: 497, column: 9, scope: !241)
!384 = !DILocation(line: 497, scope: !241)
!385 = !DILocation(line: 498, column: 9, scope: !241)
!386 = !DILocation(line: 498, scope: !241)
!387 = !DILocation(line: 504, column: 9, scope: !241)
!388 = !DILocation(line: 505, column: 13, scope: !241)
!389 = !DILocation(line: 505, scope: !241)
!390 = !DILocation(line: 509, column: 9, scope: !241)
!391 = !DILocation(line: 509, scope: !241)
!392 = !DILocation(line: 510, column: 9, scope: !241)
!393 = !DILocation(line: 510, scope: !241)
!394 = !DILocation(line: 511, column: 9, scope: !241)
!395 = !DILocation(line: 511, scope: !241)
!396 = !DILocation(line: 514, column: 9, scope: !241)
!397 = !DILocation(line: 514, scope: !241)
!398 = !DILocation(line: 517, column: 9, scope: !241)
!399 = !DILocation(line: 517, scope: !241)
!400 = !DILocation(line: 521, column: 9, scope: !241)
!401 = !DILocation(line: 521, scope: !241)
!402 = !DILocation(line: 525, column: 9, scope: !241)
!403 = !DILocation(line: 525, scope: !241)
!404 = !DILocation(line: 531, column: 9, scope: !241)
!405 = !DILocation(line: 531, scope: !241)
!406 = !DILocation(line: 537, column: 9, scope: !241)
!407 = !DILocation(line: 537, scope: !241)
!408 = distinct !DISubprogram(name: "parse_int_literal", linkageName: "parse_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !409)
!409 = !{!410, !411, !412, !413, !414, !415, !416, !417, !418}
!410 = !DILocalVariable(name: "len", scope: !408, file: !1, line: 599, type: !19)
!411 = !DILocalVariable(name: "start", scope: !408, file: !1, line: 604, type: !19)
!412 = !DILocalVariable(name: "negative", scope: !408, file: !1, line: 605, type: !19)
!413 = !DILocalVariable(name: "second", scope: !408, file: !1, line: 614, type: !19)
!414 = !DILocalVariable(name: "val", scope: !408, file: !1, line: 616, type: !19)
!415 = !DILocalVariable(name: "val", scope: !408, file: !1, line: 621, type: !19)
!416 = !DILocalVariable(name: "result", scope: !408, file: !1, line: 628, type: !19)
!417 = !DILocalVariable(name: "i", scope: !408, file: !1, line: 629, type: !19)
!418 = !DILocalVariable(name: "ch", scope: !408, file: !1, line: 631, type: !19)
!419 = !DILocation(line: 599, column: 5, scope: !408)
!420 = !DILocation(line: 599, scope: !408)
!421 = !DILocation(line: 601, column: 9, scope: !408)
!422 = !DILocation(line: 604, column: 5, scope: !408)
!423 = !DILocation(line: 604, scope: !408)
!424 = !DILocation(line: 605, column: 5, scope: !408)
!425 = !DILocation(line: 605, scope: !408)
!426 = !DILocation(line: 607, column: 18, scope: !408)
!427 = !DILocation(line: 608, column: 15, scope: !408)
!428 = !DILocation(line: 623, column: 17, scope: !408)
!429 = !DILocation(line: 628, column: 5, scope: !408)
!430 = !DILocation(line: 628, scope: !408)
!431 = !DILocation(line: 629, column: 5, scope: !408)
!432 = !DILocation(line: 629, scope: !408)
!433 = !DILocation(line: 630, column: 5, scope: !408)
!434 = !DILocation(line: 614, column: 13, scope: !408)
!435 = !DILocation(line: 614, scope: !408)
!436 = !DILocation(line: 616, column: 17, scope: !408)
!437 = !DILocation(line: 616, scope: !408)
!438 = !DILocation(line: 618, column: 17, scope: !408)
!439 = !DILocation(line: 617, column: 31, scope: !408)
!440 = !DILocation(line: 621, column: 17, scope: !408)
!441 = !DILocation(line: 621, scope: !408)
!442 = !DILocation(line: 622, column: 31, scope: !408)
!443 = !DILocation(line: 631, column: 9, scope: !408)
!444 = !DILocation(line: 631, scope: !408)
!445 = !DILocation(line: 639, column: 11, scope: !408)
!446 = !DILocation(line: 636, column: 24, scope: !408)
!447 = !DILocation(line: 641, column: 19, scope: !408)
!448 = !DILocation(line: 642, column: 5, scope: !408)
!449 = distinct !DISubprogram(name: "parse_hex", linkageName: "parse_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !450)
!450 = !{!451, !452, !453}
!451 = !DILocalVariable(name: "result", scope: !449, file: !1, line: 646, type: !19)
!452 = !DILocalVariable(name: "i", scope: !449, file: !1, line: 647, type: !19)
!453 = !DILocalVariable(name: "c", scope: !449, file: !1, line: 649, type: !19)
!454 = !DILocation(line: 646, column: 5, scope: !449)
!455 = !DILocation(line: 646, scope: !449)
!456 = !DILocation(line: 647, column: 5, scope: !449)
!457 = !DILocation(line: 647, scope: !449)
!458 = !DILocation(line: 648, column: 5, scope: !449)
!459 = !DILocation(line: 649, column: 9, scope: !449)
!460 = !DILocation(line: 649, scope: !449)
!461 = !DILocation(line: 665, column: 5, scope: !449)
!462 = !DILocation(line: 660, column: 24, scope: !449)
!463 = !DILocation(line: 663, column: 11, scope: !449)
!464 = !DILocation(line: 654, column: 24, scope: !449)
!465 = !DILocation(line: 657, column: 24, scope: !449)
!466 = distinct !DISubprogram(name: "parse_bin", linkageName: "parse_bin", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !467)
!467 = !{!468, !469, !470}
!468 = !DILocalVariable(name: "result", scope: !466, file: !1, line: 669, type: !19)
!469 = !DILocalVariable(name: "i", scope: !466, file: !1, line: 670, type: !19)
!470 = !DILocalVariable(name: "c", scope: !466, file: !1, line: 672, type: !19)
!471 = !DILocation(line: 669, column: 5, scope: !466)
!472 = !DILocation(line: 669, scope: !466)
!473 = !DILocation(line: 670, column: 5, scope: !466)
!474 = !DILocation(line: 670, scope: !466)
!475 = !DILocation(line: 671, column: 5, scope: !466)
!476 = !DILocation(line: 672, column: 9, scope: !466)
!477 = !DILocation(line: 672, scope: !466)
!478 = !DILocation(line: 681, column: 5, scope: !466)
!479 = !DILocation(line: 677, column: 33, scope: !466)
!480 = !DILocation(line: 679, column: 11, scope: !466)
!481 = !DILocation(line: 676, column: 33, scope: !466)
!482 = distinct !DISubprogram(name: "parse_float_literal", linkageName: "parse_float_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !483)
!483 = !{!484, !485, !486, !487, !488, !489, !490, !491, !492, !493}
!484 = !DILocalVariable(name: "len", scope: !482, file: !1, line: 686, type: !19)
!485 = !DILocalVariable(name: "start", scope: !482, file: !1, line: 690, type: !19)
!486 = !DILocalVariable(name: "negative", scope: !482, file: !1, line: 691, type: !19)
!487 = !DILocalVariable(name: "int_part", scope: !482, file: !1, line: 697, type: !19)
!488 = !DILocalVariable(name: "i", scope: !482, file: !1, line: 698, type: !19)
!489 = !DILocalVariable(name: "ch", scope: !482, file: !1, line: 700, type: !19)
!490 = !DILocalVariable(name: "frac_part", scope: !482, file: !1, line: 715, type: !19)
!491 = !DILocalVariable(name: "frac_div", scope: !482, file: !1, line: 716, type: !19)
!492 = !DILocalVariable(name: "ch", scope: !482, file: !1, line: 718, type: !19)
!493 = !DILocalVariable(name: "result", scope: !482, file: !1, line: 730, type: !19)
!494 = !DILocation(line: 686, column: 5, scope: !482)
!495 = !DILocation(line: 686, scope: !482)
!496 = !DILocation(line: 688, column: 9, scope: !482)
!497 = !DILocation(line: 690, column: 5, scope: !482)
!498 = !DILocation(line: 690, scope: !482)
!499 = !DILocation(line: 691, column: 5, scope: !482)
!500 = !DILocation(line: 691, scope: !482)
!501 = !DILocation(line: 693, column: 18, scope: !482)
!502 = !DILocation(line: 694, column: 15, scope: !482)
!503 = !DILocation(line: 697, column: 5, scope: !482)
!504 = !DILocation(line: 697, scope: !482)
!505 = !DILocation(line: 698, column: 5, scope: !482)
!506 = !DILocation(line: 698, scope: !482)
!507 = !DILocation(line: 699, column: 5, scope: !482)
!508 = !DILocation(line: 700, column: 9, scope: !482)
!509 = !DILocation(line: 700, scope: !482)
!510 = !DILocation(line: 715, column: 5, scope: !482)
!511 = !DILocation(line: 715, scope: !482)
!512 = !DILocation(line: 716, column: 5, scope: !482)
!513 = !DILocation(line: 716, scope: !482)
!514 = !DILocation(line: 717, column: 5, scope: !482)
!515 = !DILocation(line: 702, column: 15, scope: !482)
!516 = !DILocation(line: 703, column: 13, scope: !482)
!517 = !DILocation(line: 709, column: 26, scope: !482)
!518 = !DILocation(line: 712, column: 11, scope: !482)
!519 = !DILocation(line: 718, column: 9, scope: !482)
!520 = !DILocation(line: 718, scope: !482)
!521 = !DILocation(line: 730, column: 5, scope: !482)
!522 = !DILocation(line: 730, scope: !482)
!523 = !DILocation(line: 724, column: 26, scope: !482)
!524 = !DILocation(line: 727, column: 11, scope: !482)
!525 = !DILocation(line: 723, column: 27, scope: !482)
!526 = !DILocation(line: 731, column: 26, scope: !482)
!527 = !DILocation(line: 732, column: 5, scope: !482)

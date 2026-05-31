; ModuleID = 'bootstrap/stage2/src/runtime/alloc/arena_ops.vl'
source_filename = "bootstrap/stage2/src/runtime/alloc/arena_ops.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"cache range size must be > 0\00" }>
@.vstr.1 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"cache range base must be aligned to cache line size\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ok\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"out_of_memory\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"locked\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"alignment_error\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"clean\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"invalidate\00" }>
@.vstr.9 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"clean+invalidate\00" }>

declare i64 @strlen(i64)

define i64 @ArenaHeader.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %base = load i64, ptr %f.ptr, align 8
  ret i64 %base
}

define i64 @ArenaHeader.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaHeader.__field_get_cursor(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cursor = load i64, ptr %f.ptr, align 8
  ret i64 %cursor
}

define i64 @ArenaHeader.__field_set_cursor(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaHeader.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @ArenaHeader.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaHeader.__field_get_core_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %core_id = load i64, ptr %f.ptr, align 8
  ret i64 %core_id
}

define i64 @ArenaHeader.__field_set_core_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaHeader.__field_get_alloc_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %alloc_count = load i64, ptr %f.ptr, align 8
  ret i64 %alloc_count
}

define i64 @ArenaHeader.__field_set_alloc_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArenaHeader.__field_get_is_locked(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %is_locked = load i64, ptr %f.ptr, align 8
  ret i64 %is_locked
}

define i64 @ArenaHeader.__field_set_is_locked(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_arena_header(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %base = alloca i64, align 8
  store i64 %0, ptr %base, align 8
  %capacity = alloca i64, align 8
  store i64 %1, ptr %capacity, align 8
  %core_id = alloca i64, align 8
  store i64 %2, ptr %core_id, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %base1 = load i64, ptr %base, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %base1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %capacity3 = load i64, ptr %capacity, align 8, !dbg !5, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %capacity3, ptr %field4, align 8, !dbg !5
  %core_id5 = load i64, ptr %core_id, align 8, !dbg !5, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %core_id5, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field8, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @AllocResult.AllocOk() {
entry:
  ret i64 0, !dbg !5
}

define i64 @AllocResult.AllocOutOfMemory() {
entry:
  ret i64 1, !dbg !5
}

define i64 @AllocResult.AllocLocked() {
entry:
  ret i64 2, !dbg !5
}

define i64 @AllocResult.AllocAlignmentError() {
entry:
  ret i64 3, !dbg !5
}

define i64 @AllocOutcome.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %result = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %result, !dbg !5
}

define i64 @AllocOutcome.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @AllocOutcome.__field_get_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %address = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %address, !dbg !5
}

define i64 @AllocOutcome.__field_set_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @AllocOutcome.__field_get_bytes_remaining(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %bytes_remaining = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %bytes_remaining, !dbg !5
}

define i64 @AllocOutcome.__field_set_bytes_remaining(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @new_alloc_outcome() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 1, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @arena_bump_alloc(i64 %0, i64 %1, i64 %2) !dbg !12 {
entry:
  %header = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %header, align 8, !dbg !11
  %size = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %size, align 8, !dbg !11
  %align = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %align, align 8, !dbg !11
  %size1 = load i64, ptr %size, align 8, !dbg !11, !tbaa !6
  %le = icmp sle i64 %size1, 0, !dbg !11
  %le.i64 = zext i1 %le to i64, !dbg !11
  %cond = trunc i64 %le.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 3, ptr %field, align 8, !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 0, ptr %field2, align 8, !dbg !19
  %header3 = load i64, ptr %header, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %header3 to ptr, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %capacity = load i64, ptr %field4, align 8, !dbg !19
  %header5 = load i64, ptr %header, align 8, !dbg !19, !tbaa !6
  %s.ptr6 = inttoptr i64 %header5 to ptr, !dbg !19
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !19
  %cursor = load i64, ptr %field7, align 8, !dbg !19
  %sub = sub i64 %capacity, %cursor, !dbg !19
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %sub, ptr %field8, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %align9 = load i64, ptr %align, align 8, !dbg !19, !tbaa !6
  %le10 = icmp sle i64 %align9, 0, !dbg !19
  %le.i6411 = zext i1 %le10 to i64, !dbg !19
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !19
  br i1 %cond12, label %then13, label %else14, !dbg !19

then13:                                           ; preds = %merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !20
  store i64 3, ptr %field17, align 8, !dbg !20
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !20
  store i64 0, ptr %field18, align 8, !dbg !20
  %header19 = load i64, ptr %header, align 8, !dbg !20, !tbaa !6
  %s.ptr20 = inttoptr i64 %header19 to ptr, !dbg !20
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !20
  %capacity22 = load i64, ptr %field21, align 8, !dbg !20
  %header23 = load i64, ptr %header, align 8, !dbg !20, !tbaa !6
  %s.ptr24 = inttoptr i64 %header23 to ptr, !dbg !20
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !20
  %cursor26 = load i64, ptr %field25, align 8, !dbg !20
  %sub27 = sub i64 %capacity22, %cursor26, !dbg !20
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !20
  store i64 %sub27, ptr %field28, align 8, !dbg !20
  %struct.i6429 = ptrtoint ptr %struct16 to i64, !dbg !20
  ret i64 %struct.i6429, !dbg !20

else14:                                           ; preds = %merge
  br label %merge15, !dbg !20

merge15:                                          ; preds = %else14
  %align30 = load i64, ptr %align, align 8, !dbg !20, !tbaa !6
  %align31 = load i64, ptr %align, align 8, !dbg !20, !tbaa !6
  %sub32 = sub i64 %align31, 1, !dbg !20
  %and = and i64 %align30, %sub32, !dbg !20
  %ne = icmp ne i64 %and, 0, !dbg !20
  %ne.i64 = zext i1 %ne to i64, !dbg !20
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !20
  br i1 %cond33, label %then34, label %else35, !dbg !20

then34:                                           ; preds = %merge15
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !21
  store i64 3, ptr %field38, align 8, !dbg !21
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !21
  store i64 0, ptr %field39, align 8, !dbg !21
  %header40 = load i64, ptr %header, align 8, !dbg !21, !tbaa !6
  %s.ptr41 = inttoptr i64 %header40 to ptr, !dbg !21
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !21
  %capacity43 = load i64, ptr %field42, align 8, !dbg !21
  %header44 = load i64, ptr %header, align 8, !dbg !21, !tbaa !6
  %s.ptr45 = inttoptr i64 %header44 to ptr, !dbg !21
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !21
  %cursor47 = load i64, ptr %field46, align 8, !dbg !21
  %sub48 = sub i64 %capacity43, %cursor47, !dbg !21
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !21
  store i64 %sub48, ptr %field49, align 8, !dbg !21
  %struct.i6450 = ptrtoint ptr %struct37 to i64, !dbg !21
  ret i64 %struct.i6450, !dbg !21

else35:                                           ; preds = %merge15
  br label %merge36, !dbg !21

merge36:                                          ; preds = %else35
  %header51 = load i64, ptr %header, align 8, !dbg !21, !tbaa !6
  %s.ptr52 = inttoptr i64 %header51 to ptr, !dbg !21
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !21
  %is_locked = load i64, ptr %field53, align 8, !dbg !21
  %cond54 = trunc i64 %is_locked to i1, !dbg !21
  br i1 %cond54, label %then55, label %else56, !dbg !21

then55:                                           ; preds = %merge36
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !22
  store i64 2, ptr %field59, align 8, !dbg !22
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !22
  store i64 0, ptr %field60, align 8, !dbg !22
  %header61 = load i64, ptr %header, align 8, !dbg !22, !tbaa !6
  %s.ptr62 = inttoptr i64 %header61 to ptr, !dbg !22
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !22
  %capacity64 = load i64, ptr %field63, align 8, !dbg !22
  %header65 = load i64, ptr %header, align 8, !dbg !22, !tbaa !6
  %s.ptr66 = inttoptr i64 %header65 to ptr, !dbg !22
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !22
  %cursor68 = load i64, ptr %field67, align 8, !dbg !22
  %sub69 = sub i64 %capacity64, %cursor68, !dbg !22
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !22
  store i64 %sub69, ptr %field70, align 8, !dbg !22
  %struct.i6471 = ptrtoint ptr %struct58 to i64, !dbg !22
  ret i64 %struct.i6471, !dbg !22

else56:                                           ; preds = %merge36
  br label %merge57, !dbg !22

merge57:                                          ; preds = %else56
  %header72 = load i64, ptr %header, align 8, !dbg !23, !tbaa !6
  %s.ptr73 = inttoptr i64 %header72 to ptr, !dbg !23
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !23
  %base = load i64, ptr %field74, align 8, !dbg !23
  %header75 = load i64, ptr %header, align 8, !dbg !23, !tbaa !6
  %s.ptr76 = inttoptr i64 %header75 to ptr, !dbg !23
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !23
  %cursor78 = load i64, ptr %field77, align 8, !dbg !23
  %add = add i64 %base, %cursor78, !dbg !23
  %current = alloca i64, align 8, !dbg !23
  store i64 %add, ptr %current, align 8, !dbg !23
    #dbg_declare(ptr %current, !14, !DIExpression(), !24)
  %align79 = load i64, ptr %align, align 8, !dbg !25, !tbaa !6
  %call = call i64 @align_up(i64 %add, i64 %align79), !dbg !25
  %aligned = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %aligned, align 8, !dbg !25
    #dbg_declare(ptr %aligned, !16, !DIExpression(), !26)
  %sub80 = sub i64 %call, %add, !dbg !27
  %padding = alloca i64, align 8, !dbg !27
  store i64 %sub80, ptr %padding, align 8, !dbg !27
    #dbg_declare(ptr %padding, !17, !DIExpression(), !28)
  %size81 = load i64, ptr %size, align 8, !dbg !29, !tbaa !6
  %add82 = add i64 %sub80, %size81, !dbg !29
  %total_needed = alloca i64, align 8, !dbg !29
  store i64 %add82, ptr %total_needed, align 8, !dbg !29
    #dbg_declare(ptr %total_needed, !18, !DIExpression(), !30)
  %header83 = load i64, ptr %header, align 8, !dbg !29, !tbaa !6
  %s.ptr84 = inttoptr i64 %header83 to ptr, !dbg !29
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 1, !dbg !29
  %cursor86 = load i64, ptr %field85, align 8, !dbg !29
  %add87 = add i64 %cursor86, %add82, !dbg !29
  %header88 = load i64, ptr %header, align 8, !dbg !29, !tbaa !6
  %s.ptr89 = inttoptr i64 %header88 to ptr, !dbg !29
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 2, !dbg !29
  %capacity91 = load i64, ptr %field90, align 8, !dbg !29
  %gt = icmp sgt i64 %add87, %capacity91, !dbg !29
  %gt.i64 = zext i1 %gt to i64, !dbg !29
  %cond92 = trunc i64 %gt.i64 to i1, !dbg !29
  br i1 %cond92, label %then93, label %else94, !dbg !29

then93:                                           ; preds = %merge57
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !31
  store i64 1, ptr %field97, align 8, !dbg !31
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !31
  store i64 0, ptr %field98, align 8, !dbg !31
  %header99 = load i64, ptr %header, align 8, !dbg !31, !tbaa !6
  %s.ptr100 = inttoptr i64 %header99 to ptr, !dbg !31
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !31
  %capacity102 = load i64, ptr %field101, align 8, !dbg !31
  %header103 = load i64, ptr %header, align 8, !dbg !31, !tbaa !6
  %s.ptr104 = inttoptr i64 %header103 to ptr, !dbg !31
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 1, !dbg !31
  %cursor106 = load i64, ptr %field105, align 8, !dbg !31
  %sub107 = sub i64 %capacity102, %cursor106, !dbg !31
  %field108 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !31
  store i64 %sub107, ptr %field108, align 8, !dbg !31
  %struct.i64109 = ptrtoint ptr %struct96 to i64, !dbg !31
  ret i64 %struct.i64109, !dbg !31

else94:                                           ; preds = %merge57
  br label %merge95, !dbg !31

merge95:                                          ; preds = %else94
  %header110 = load i64, ptr %header, align 8, !dbg !32, !tbaa !6
  %s.ptr111 = inttoptr i64 %header110 to ptr, !dbg !32
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !32
  %cursor113 = load i64, ptr %field112, align 8, !dbg !32
  %add114 = add i64 %cursor113, %add82, !dbg !32
  %header115 = load i64, ptr %header, align 8, !dbg !32, !tbaa !6
  %s.ptr116 = inttoptr i64 %header115 to ptr, !dbg !32
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 1, !dbg !32
  store i64 %add114, ptr %field117, align 8, !dbg !32
  %header118 = load i64, ptr %header, align 8, !dbg !33, !tbaa !6
  %s.ptr119 = inttoptr i64 %header118 to ptr, !dbg !33
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 4, !dbg !33
  %alloc_count = load i64, ptr %field120, align 8, !dbg !33
  %add121 = add i64 %alloc_count, 1, !dbg !33
  %header122 = load i64, ptr %header, align 8, !dbg !33, !tbaa !6
  %s.ptr123 = inttoptr i64 %header122 to ptr, !dbg !33
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 4, !dbg !33
  store i64 %add121, ptr %field124, align 8, !dbg !33
  %struct125 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct125, i32 0, i32 0, !dbg !34
  store i64 0, ptr %field126, align 8, !dbg !34
  %field127 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct125, i32 0, i32 1, !dbg !34
  store i64 %call, ptr %field127, align 8, !dbg !34
  %header128 = load i64, ptr %header, align 8, !dbg !34, !tbaa !6
  %s.ptr129 = inttoptr i64 %header128 to ptr, !dbg !34
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 2, !dbg !34
  %capacity131 = load i64, ptr %field130, align 8, !dbg !34
  %header132 = load i64, ptr %header, align 8, !dbg !34, !tbaa !6
  %s.ptr133 = inttoptr i64 %header132 to ptr, !dbg !34
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 1, !dbg !34
  %cursor135 = load i64, ptr %field134, align 8, !dbg !34
  %sub136 = sub i64 %capacity131, %cursor135, !dbg !34
  %field137 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct125, i32 0, i32 2, !dbg !34
  store i64 %sub136, ptr %field137, align 8, !dbg !34
  %struct.i64138 = ptrtoint ptr %struct125 to i64, !dbg !34
  ret i64 %struct.i64138, !dbg !34
}

define i64 @align_up(i64 %0, i64 %1) !dbg !35 {
entry:
  %addr = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %addr, align 8, !dbg !38
  %align = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %align, align 8, !dbg !38
  %align1 = load i64, ptr %align, align 8, !dbg !40, !tbaa !6
  %sub = sub i64 %align1, 1, !dbg !40
  %mask = alloca i64, align 8, !dbg !40
  store i64 %sub, ptr %mask, align 8, !dbg !40
    #dbg_declare(ptr %mask, !37, !DIExpression(), !41)
  %addr2 = load i64, ptr %addr, align 8, !dbg !42, !tbaa !6
  %add = add i64 %addr2, %sub, !dbg !42
  %align3 = load i64, ptr %align, align 8, !dbg !42, !tbaa !6
  %sub4 = sub i64 0, %align3, !dbg !42
  %and = and i64 %add, %sub4, !dbg !42
  ret i64 %and, !dbg !42
}

define i64 @arena_reset(i64 %0) !dbg !39 {
entry:
  %header = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %header, align 8, !dbg !34
  %header1 = load i64, ptr %header, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %header1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field, align 8, !dbg !43
  %header2 = load i64, ptr %header, align 8, !dbg !44, !tbaa !6
  %s.ptr3 = inttoptr i64 %header2 to ptr, !dbg !44
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !44
  store i64 0, ptr %field4, align 8, !dbg !44
  %header5 = load i64, ptr %header, align 8, !dbg !38, !tbaa !6
  %s.ptr6 = inttoptr i64 %header5 to ptr, !dbg !38
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !38
  store i64 0, ptr %field7, align 8, !dbg !38
  ret i64 0, !dbg !38
}

define i64 @is_aligned(i64 %0, i64 %1) !dbg !45 {
entry:
  %addr = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %addr, align 8, !dbg !42
  %align = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %align, align 8, !dbg !42
  %addr1 = load i64, ptr %addr, align 8, !dbg !46, !tbaa !6
  %align2 = load i64, ptr %align, align 8, !dbg !46, !tbaa !6
  %sub = sub i64 %align2, 1, !dbg !46
  %and = and i64 %addr1, %sub, !dbg !46
  %eq = icmp eq i64 %and, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  ret i64 %eq.i64, !dbg !46
}

define i64 @Spinlock.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %state = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %state, !dbg !46
}

define i64 @Spinlock.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @Spinlock.__field_get_owner_core(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !46
  %owner_core = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %owner_core, !dbg !46
}

define i64 @Spinlock.__field_set_owner_core(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @Spinlock.__field_get_spin_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !46
  %spin_count = load i64, ptr %f.ptr, align 8, !dbg !46
  ret i64 %spin_count, !dbg !46
}

define i64 @Spinlock.__field_set_spin_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !46
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !46
  store i64 %1, ptr %f.ptr, align 8, !dbg !46
  ret i64 0, !dbg !46
}

define i64 @new_spinlock() !dbg !47 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 0, ptr %field, align 8, !dbg !48
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 -1, ptr %field1, align 8, !dbg !48
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 100, ptr %field2, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  ret i64 %struct.i64, !dbg !48
}

define i64 @spinlock_is_locked(i64 %0) !dbg !49 {
entry:
  %lock = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %lock, align 8, !dbg !48
  %lock1 = load i64, ptr %lock, align 8, !dbg !50, !tbaa !6
  %s.ptr = inttoptr i64 %lock1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %state = load i64, ptr %field, align 8, !dbg !50
  %ne = icmp ne i64 %state, 0, !dbg !50
  %ne.i64 = zext i1 %ne to i64, !dbg !50
  ret i64 %ne.i64, !dbg !50
}

define i64 @spinlock_try_acquire(i64 %0, i64 %1) !dbg !51 {
entry:
  %lock = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %lock, align 8, !dbg !50
  %core_id = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %core_id, align 8, !dbg !50
  %lock1 = load i64, ptr %lock, align 8, !dbg !50, !tbaa !6
  %s.ptr = inttoptr i64 %lock1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %state = load i64, ptr %field, align 8, !dbg !50
  %eq = icmp eq i64 %state, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  %lock2 = load i64, ptr %lock, align 8, !dbg !52, !tbaa !6
  %s.ptr3 = inttoptr i64 %lock2 to ptr, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !52
  store i64 1, ptr %field4, align 8, !dbg !52
  %core_id5 = load i64, ptr %core_id, align 8, !dbg !53, !tbaa !6
  %lock6 = load i64, ptr %lock, align 8, !dbg !53, !tbaa !6
  %s.ptr7 = inttoptr i64 %lock6 to ptr, !dbg !53
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !53
  store i64 %core_id5, ptr %field8, align 8, !dbg !53
  ret i64 1, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  ret i64 0, !dbg !55
}

define i64 @spinlock_release(i64 %0) !dbg !56 {
entry:
  %lock = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %lock, align 8, !dbg !55
  %lock1 = load i64, ptr %lock, align 8, !dbg !57, !tbaa !6
  %s.ptr = inttoptr i64 %lock1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  store i64 0, ptr %field, align 8, !dbg !57
  %lock2 = load i64, ptr %lock, align 8, !dbg !58, !tbaa !6
  %s.ptr3 = inttoptr i64 %lock2 to ptr, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !58
  store i64 -1, ptr %field4, align 8, !dbg !58
  ret i64 -1, !dbg !58
}

define i64 @HwSemaphore.__field_get_sem_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %sem_id = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %sem_id, !dbg !58
}

define i64 @HwSemaphore.__field_set_sem_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @HwSemaphore.__field_get_base_addr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  %base_addr = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %base_addr, !dbg !58
}

define i64 @HwSemaphore.__field_set_base_addr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @HwSemaphore.__field_get_core_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !58
  %core_id = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %core_id, !dbg !58
}

define i64 @HwSemaphore.__field_set_core_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @new_hw_semaphore(i64 %0, i64 %1, i64 %2) !dbg !59 {
entry:
  %sem_id = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %sem_id, align 8, !dbg !58
  %base_addr = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %base_addr, align 8, !dbg !58
  %core_id = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %core_id, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %sem_id1 = load i64, ptr %sem_id, align 8, !dbg !60, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %sem_id1, ptr %field, align 8, !dbg !60
  %base_addr2 = load i64, ptr %base_addr, align 8, !dbg !60, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %base_addr2, ptr %field3, align 8, !dbg !60
  %core_id4 = load i64, ptr %core_id, align 8, !dbg !60, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %core_id4, ptr %field5, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

define i64 @hwsem_register_addr(i64 %0) !dbg !61 {
entry:
  %sem = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %sem, align 8, !dbg !60
  %sem1 = load i64, ptr %sem, align 8, !dbg !62, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !62
  %base_addr = load i64, ptr %field, align 8, !dbg !62
  %sem2 = load i64, ptr %sem, align 8, !dbg !62, !tbaa !6
  %s.ptr3 = inttoptr i64 %sem2 to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !62
  %sem_id = load i64, ptr %field4, align 8, !dbg !62
  %mul = mul i64 %sem_id, 4, !dbg !62
  %add = add i64 %base_addr, %mul, !dbg !62
  ret i64 %add, !dbg !62
}

define i64 @hwsem_lock_value(i64 %0) !dbg !63 {
entry:
  %sem = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %sem, align 8, !dbg !62
  %sem1 = load i64, ptr %sem, align 8, !dbg !64, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !64
  %core_id = load i64, ptr %field, align 8, !dbg !64
  %mul = mul i64 %core_id, 16, !dbg !64
  %add = add i64 2147483648, %mul, !dbg !64
  ret i64 %add, !dbg !64
}

define i64 @CacheOp.CacheClean() {
entry:
  ret i64 0, !dbg !64
}

define i64 @CacheOp.CacheInvalidate() {
entry:
  ret i64 1, !dbg !64
}

define i64 @CacheOp.CacheCleanInval() {
entry:
  ret i64 2, !dbg !64
}

define i64 @CacheRange.__field_get_base(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %base = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %base, !dbg !64
}

define i64 @CacheRange.__field_set_base(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CacheRange.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  %size = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %size, !dbg !64
}

define i64 @CacheRange.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CacheRange.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !64
  %op = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %op, !dbg !64
}

define i64 @CacheRange.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @new_cache_range(i64 %0, i64 %1, i64 %2) !dbg !65 {
entry:
  %base = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %base, align 8, !dbg !64
  %size = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %size, align 8, !dbg !64
  %op = alloca i64, align 8, !dbg !64
  store i64 %2, ptr %op, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %base1 = load i64, ptr %base, align 8, !dbg !66, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %base1, ptr %field, align 8, !dbg !66
  %size2 = load i64, ptr %size, align 8, !dbg !66, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %size2, ptr %field3, align 8, !dbg !66
  %op4 = load i64, ptr %op, align 8, !dbg !66, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 %op4, ptr %field5, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  ret i64 %struct.i64, !dbg !66
}

define i64 @cache_lines_affected(i64 %0, i64 %1) !dbg !67 {
entry:
  %range = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %range, align 8, !dbg !66
  %line_size = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %line_size, align 8, !dbg !66
  %line_size1 = load i64, ptr %line_size, align 8, !dbg !66, !tbaa !6
  %le = icmp sle i64 %line_size1, 0, !dbg !66
  %le.i64 = zext i1 %le to i64, !dbg !66
  %cond = trunc i64 %le.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 0, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %range2 = load i64, ptr %range, align 8, !dbg !73, !tbaa !6
  %s.ptr = inttoptr i64 %range2 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !73
  %base = load i64, ptr %field, align 8, !dbg !73
  %line_size3 = load i64, ptr %line_size, align 8, !dbg !73, !tbaa !6
  %div = sdiv i64 %base, %line_size3, !dbg !73
  %start_line = alloca i64, align 8, !dbg !73
  store i64 %div, ptr %start_line, align 8, !dbg !73
    #dbg_declare(ptr %start_line, !69, !DIExpression(), !74)
  %range4 = load i64, ptr %range, align 8, !dbg !75, !tbaa !6
  %s.ptr5 = inttoptr i64 %range4 to ptr, !dbg !75
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !75
  %base7 = load i64, ptr %field6, align 8, !dbg !75
  %range8 = load i64, ptr %range, align 8, !dbg !75, !tbaa !6
  %s.ptr9 = inttoptr i64 %range8 to ptr, !dbg !75
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !75
  %size = load i64, ptr %field10, align 8, !dbg !75
  %add = add i64 %base7, %size, !dbg !75
  %sub = sub i64 %add, 1, !dbg !75
  %end_addr = alloca i64, align 8, !dbg !75
  store i64 %sub, ptr %end_addr, align 8, !dbg !75
    #dbg_declare(ptr %end_addr, !70, !DIExpression(), !76)
  %line_size11 = load i64, ptr %line_size, align 8, !dbg !77, !tbaa !6
  %div12 = sdiv i64 %sub, %line_size11, !dbg !77
  %end_line = alloca i64, align 8, !dbg !77
  store i64 %div12, ptr %end_line, align 8, !dbg !77
    #dbg_declare(ptr %end_line, !71, !DIExpression(), !78)
  %sub13 = sub i64 %div12, %div, !dbg !79
  %add14 = add i64 %sub13, 1, !dbg !79
  ret i64 %add14, !dbg !79
}

define i64 @validate_cache_range(i64 %0, i64 %1) !dbg !80 {
entry:
  %range = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %range, align 8, !dbg !79
  %line_size = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %line_size, align 8, !dbg !79
  %range1 = load i64, ptr %range, align 8, !dbg !79, !tbaa !6
  %s.ptr = inttoptr i64 %range1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %size = load i64, ptr %field, align 8, !dbg !79
  %le = icmp sle i64 %size, 0, !dbg !79
  %le.i64 = zext i1 %le to i64, !dbg !79
  %cond = trunc i64 %le.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %line_size2 = load i64, ptr %line_size, align 8, !dbg !81, !tbaa !6
  %gt = icmp sgt i64 %line_size2, 0, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond3, label %then4, label %else5, !dbg !81

then4:                                            ; preds = %merge
  %range7 = load i64, ptr %range, align 8, !dbg !81, !tbaa !6
  %s.ptr8 = inttoptr i64 %range7 to ptr, !dbg !81
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !81
  %base = load i64, ptr %field9, align 8, !dbg !81
  %line_size10 = load i64, ptr %line_size, align 8, !dbg !81, !tbaa !6
  %call = call i64 @is_aligned(i64 %base, i64 %line_size10), !dbg !81
  %not.cmp = icmp eq i64 %call, 0, !dbg !81
  %not = zext i1 %not.cmp to i64, !dbg !81
  %cond11 = trunc i64 %not to i1, !dbg !81
  br i1 %cond11, label %then12, label %else13, !dbg !81

else5:                                            ; preds = %merge
  br label %merge6, !dbg !82

merge6:                                           ; preds = %else5, %merge14
  %ifval = phi i64 [ 0, %merge14 ], [ 0, %else5 ], !dbg !82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !83

then12:                                           ; preds = %then4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !82

else13:                                           ; preds = %then4
  br label %merge14, !dbg !82

merge14:                                          ; preds = %else13
  br label %merge6, !dbg !82
}

define i64 @alloc_result_name(i64 %0) !dbg !84 {
entry:
  %r = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %r, align 8, !dbg !83
  %r1 = load i64, ptr %r, align 8, !dbg !83, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %r1, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  ret i64 %match.val, !dbg !85

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !86

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !86
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !86

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !87

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !87
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !87

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !88

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !88
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !88

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !85
}

define i64 @cache_op_name(i64 %0) !dbg !89 {
entry:
  %op = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %op, align 8, !dbg !85
  %op1 = load i64, ptr %op, align 8, !dbg !85, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %op1, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 0, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !90
  ret i64 %match.val, !dbg !90

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !91

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !91
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !91

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !92

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !92
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !92

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !90
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/alloc/arena_ops.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_arena_header", linkageName: "new_arena_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 25, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_alloc_outcome", linkageName: "new_alloc_outcome", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 51, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "arena_bump_alloc", linkageName: "arena_bump_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16, !17, !18}
!14 = !DILocalVariable(name: "current", scope: !12, file: !1, line: 93, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "aligned", scope: !12, file: !1, line: 94, type: !15)
!17 = !DILocalVariable(name: "padding", scope: !12, file: !1, line: 95, type: !15)
!18 = !DILocalVariable(name: "total_needed", scope: !12, file: !1, line: 96, type: !15)
!19 = !DILocation(line: 63, column: 9, scope: !12)
!20 = !DILocation(line: 70, column: 9, scope: !12)
!21 = !DILocation(line: 78, column: 9, scope: !12)
!22 = !DILocation(line: 86, column: 9, scope: !12)
!23 = !DILocation(line: 93, column: 5, scope: !12)
!24 = !DILocation(line: 93, scope: !12)
!25 = !DILocation(line: 94, column: 5, scope: !12)
!26 = !DILocation(line: 94, scope: !12)
!27 = !DILocation(line: 95, column: 5, scope: !12)
!28 = !DILocation(line: 95, scope: !12)
!29 = !DILocation(line: 96, column: 5, scope: !12)
!30 = !DILocation(line: 96, scope: !12)
!31 = !DILocation(line: 99, column: 9, scope: !12)
!32 = !DILocation(line: 106, column: 19, scope: !12)
!33 = !DILocation(line: 107, column: 24, scope: !12)
!34 = !DILocation(line: 108, column: 5, scope: !12)
!35 = distinct !DISubprogram(name: "align_up", linkageName: "align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "mask", scope: !35, file: !1, line: 125, type: !15)
!38 = !DILocation(line: 119, column: 22, scope: !39)
!39 = distinct !DISubprogram(name: "arena_reset", linkageName: "arena_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 125, column: 5, scope: !35)
!41 = !DILocation(line: 125, scope: !35)
!42 = !DILocation(line: 126, column: 5, scope: !35)
!43 = !DILocation(line: 117, column: 19, scope: !39)
!44 = !DILocation(line: 118, column: 24, scope: !39)
!45 = distinct !DISubprogram(name: "is_aligned", linkageName: "is_aligned", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 130, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "new_spinlock", linkageName: "new_spinlock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 147, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "spinlock_is_locked", linkageName: "spinlock_is_locked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 155, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "spinlock_try_acquire", linkageName: "spinlock_try_acquire", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 160, column: 20, scope: !51)
!53 = !DILocation(line: 161, column: 25, scope: !51)
!54 = !DILocation(line: 162, column: 9, scope: !51)
!55 = !DILocation(line: 164, column: 5, scope: !51)
!56 = distinct !DISubprogram(name: "spinlock_release", linkageName: "spinlock_release", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 168, column: 16, scope: !56)
!58 = !DILocation(line: 169, column: 21, scope: !56)
!59 = distinct !DISubprogram(name: "new_hw_semaphore", linkageName: "new_hw_semaphore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 182, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "hwsem_register_addr", linkageName: "hwsem_register_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 192, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "hwsem_lock_value", linkageName: "hwsem_lock_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 197, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "new_cache_range", linkageName: "new_cache_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 216, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "cache_lines_affected", linkageName: "cache_lines_affected", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71}
!69 = !DILocalVariable(name: "start_line", scope: !67, file: !1, line: 222, type: !15)
!70 = !DILocalVariable(name: "end_addr", scope: !67, file: !1, line: 223, type: !15)
!71 = !DILocalVariable(name: "end_line", scope: !67, file: !1, line: 224, type: !15)
!72 = !DILocation(line: 221, column: 25, scope: !67)
!73 = !DILocation(line: 222, column: 5, scope: !67)
!74 = !DILocation(line: 222, scope: !67)
!75 = !DILocation(line: 223, column: 5, scope: !67)
!76 = !DILocation(line: 223, scope: !67)
!77 = !DILocation(line: 224, column: 5, scope: !67)
!78 = !DILocation(line: 224, scope: !67)
!79 = !DILocation(line: 225, column: 5, scope: !67)
!80 = distinct !DISubprogram(name: "validate_cache_range", linkageName: "validate_cache_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 231, column: 9, scope: !80)
!82 = !DILocation(line: 235, column: 13, scope: !80)
!83 = !DILocation(line: 238, column: 5, scope: !80)
!84 = distinct !DISubprogram(name: "alloc_result_name", linkageName: "alloc_result_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 248, column: 46, scope: !84)
!86 = !DILocation(line: 245, column: 34, scope: !84)
!87 = !DILocation(line: 246, column: 43, scope: !84)
!88 = !DILocation(line: 247, column: 38, scope: !84)
!89 = distinct !DISubprogram(name: "cache_op_name", linkageName: "cache_op_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 256, column: 38, scope: !89)
!91 = !DILocation(line: 254, column: 33, scope: !89)
!92 = !DILocation(line: 255, column: 38, scope: !89)

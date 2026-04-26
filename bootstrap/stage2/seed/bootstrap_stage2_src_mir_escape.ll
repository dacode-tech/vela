; ModuleID = 'bootstrap/stage2/src/mir/escape.vl'
source_filename = "bootstrap/stage2/src/mir/escape.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%MirInstr = type { i8, i64 }
%MirTermKind = type { i8, i64 }
%MirOp = type { i8, i64 }
%MirRVal = type { i8, i64 }

@ESCAPE_NONE = constant i64 0
@ESCAPE_ARG = constant i64 1
@ESCAPE_RETURN = constant i64 2
@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"no-escape\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arg-escape\00" }>
@.vstr.2 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"return-escape\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.4 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"arena-allocated value escapes via return\00" }>
@.vstr.5 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"cross-arena reference: references value from different arena scope\00" }>

define internal i64 @escape_join(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8
  %b2 = load i64, ptr %b, align 8
  %gt = icmp sgt i64 %a1, %b2
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !5
  ret i64 %a3, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !6
  ret i64 %b4, !dbg !6
}

define internal ptr @escape_name(i64 %0) !dbg !7 {
entry:
  %level = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %level, align 8, !dbg !6
  %level1 = load i64, ptr %level, align 8, !dbg !6
  %eq = icmp eq i64 %level1, 0, !dbg !6
  %eq.i64 = zext i1 %eq to i64, !dbg !6
  %cond = trunc i64 %eq.i64 to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !8
  %eq3 = icmp eq i64 %level2, 1, !dbg !8
  %eq.i644 = zext i1 %eq3 to i64, !dbg !8
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !8
  br i1 %cond5, label %then6, label %else7, !dbg !8

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !9

else7:                                            ; preds = %merge
  br label %merge8, !dbg !9

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !9
  %eq10 = icmp eq i64 %level9, 2, !dbg !9
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !9
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !9
  br i1 %cond12, label %then13, label %else14, !dbg !9

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !10

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !10

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define i64 @EscapeError.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  %pos = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %pos, !dbg !11
}

define i64 @EscapeError.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeError.__field_get_local_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  %local_name = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %local_name, !dbg !11
}

define i64 @EscapeError.__field_set_local_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  %message = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %message, !dbg !11
}

define i64 @EscapeError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  %errors = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %errors, !dbg !11
}

define i64 @EscapeResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeResult.__field_get_escape_of(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  %escape_of = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %escape_of, !dbg !11
}

define i64 @EscapeResult.__field_set_escape_of(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeResult.__field_get_points_to(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  %points_to = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %points_to, !dbg !11
}

define i64 @EscapeResult.__field_set_points_to(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeResult.__field_get_stack_promotable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  %stack_promotable = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %stack_promotable, !dbg !11
}

define i64 @EscapeResult.__field_set_stack_promotable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @EscapeResult.__field_get_num_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %num_locals, !dbg !11
}

define i64 @EscapeResult.__field_set_num_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i1 @has_escape_errors(ptr %0) !dbg !12 {
entry:
  %result = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %result, align 8, !dbg !11
  %result1 = load ptr, ptr %result, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %errors = load i64, ptr %field, align 8, !dbg !13
  %call = call i64 @List.len(i64 %errors), !dbg !13
  %gt = icmp sgt i64 %call, 0, !dbg !13
  %gt.i64 = zext i1 %gt to i64, !dbg !13
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !13
  ret i1 %r.i1, !dbg !13
}

declare i64 @List.len(i64)

define i64 @escape_error_count(ptr %0) !dbg !14 {
entry:
  %result = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %result, align 8, !dbg !13
  %result1 = load ptr, ptr %result, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %errors = load i64, ptr %field, align 8, !dbg !15
  %call = call i64 @List.len(i64 %errors), !dbg !15
  ret i64 %call, !dbg !15
}

define ptr @get_escape_error(ptr %0, i64 %1) !dbg !16 {
entry:
  %result = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %result, align 8, !dbg !15
  %idx = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %idx, align 8, !dbg !15
  %result1 = load ptr, ptr %result, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !17
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %errors = load i64, ptr %field, align 8, !dbg !17
  %idx2 = load i64, ptr %idx, align 8, !dbg !17
  %idx3 = call i64 @List.__index(i64 %errors, i64 %idx2), !dbg !17
  %ret.ptr = inttoptr i64 %idx3 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

declare i64 @List.__index(i64, i64)

define i1 @is_stack_promotable(ptr %0, i64 %1) !dbg !18 {
entry:
  %result = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %result, align 8, !dbg !17
  %lid = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %lid, align 8, !dbg !17
  %lid1 = load i64, ptr %lid, align 8, !dbg !17
  %result2 = load ptr, ptr %result, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %result2 to i64, !dbg !17
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  %num_locals = load i64, ptr %field, align 8, !dbg !17
  %ge = icmp sge i64 %lid1, %num_locals, !dbg !17
  %ge.i64 = zext i1 %ge to i64, !dbg !17
  %cond = trunc i64 %ge.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i1 false, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %result3 = load ptr, ptr %result, align 8, !dbg !20
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !20
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !20
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !20
  %escape_of = load i64, ptr %field6, align 8, !dbg !20
  %lid7 = load i64, ptr %lid, align 8, !dbg !20
  %idx = call i64 @List.__index(i64 %escape_of, i64 %lid7), !dbg !20
  %eq = icmp eq i64 %idx, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !20
  ret i1 %r.i1, !dbg !20
}

define i64 @get_escape_class(ptr %0, i64 %1) !dbg !21 {
entry:
  %result = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %result, align 8, !dbg !20
  %lid = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %lid, align 8, !dbg !20
  %lid1 = load i64, ptr %lid, align 8, !dbg !20
  %result2 = load ptr, ptr %result, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %result2 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !20
  %num_locals = load i64, ptr %field, align 8, !dbg !20
  %ge = icmp sge i64 %lid1, %num_locals, !dbg !20
  %ge.i64 = zext i1 %ge to i64, !dbg !20
  %cond = trunc i64 %ge.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 2, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %result3 = load ptr, ptr %result, align 8, !dbg !23
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !23
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !23
  %escape_of = load i64, ptr %field6, align 8, !dbg !23
  %lid7 = load i64, ptr %lid, align 8, !dbg !23
  %idx = call i64 @List.__index(i64 %escape_of, i64 %lid7), !dbg !23
  ret i64 %idx, !dbg !23
}

define i1 @does_escape(ptr %0, i64 %1) !dbg !24 {
entry:
  %result = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %result, align 8, !dbg !23
  %lid = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %lid, align 8, !dbg !23
  %result1 = load ptr, ptr %result, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !25
  %lid2 = load i64, ptr %lid, align 8, !dbg !25
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %call = call i64 @get_escape_class(ptr %a.ptr, i64 %lid2), !dbg !25
  %ne = icmp ne i64 %call, 0, !dbg !25
  %ne.i64 = zext i1 %ne to i64, !dbg !25
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !25
  ret i1 %r.i1, !dbg !25
}

define internal i64 @bit(i64 %0) !dbg !26 {
entry:
  %pos = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %pos, align 8, !dbg !25
  %one = alloca i64, align 8, !dbg !30
  store i64 1, ptr %one, align 8, !dbg !30
    #dbg_declare(ptr %one, !28, !DIExpression(), !31)
  %pos1 = load i64, ptr %pos, align 8, !dbg !32
  %shl = shl i64 1, %pos1, !dbg !32
  ret i64 %shl, !dbg !32
}

define internal i1 @has_bit(i64 %0, i64 %1) !dbg !33 {
entry:
  %set = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %set, align 8, !dbg !32
  %pos = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %pos, align 8, !dbg !32
  %pos1 = load i64, ptr %pos, align 8, !dbg !32
  %ge = icmp sge i64 %pos1, 64, !dbg !32
  %ge.i64 = zext i1 %ge to i64, !dbg !32
  %cond = trunc i64 %ge.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i1 false, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !35
  %pos3 = load i64, ptr %pos, align 8, !dbg !35
  %call = call i64 @bit(i64 %pos3), !dbg !35
  %and = and i64 %set2, %call, !dbg !35
  %ne = icmp ne i64 %and, 0, !dbg !35
  %ne.i64 = zext i1 %ne to i64, !dbg !35
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !35
  ret i1 %r.i1, !dbg !35
}

define internal i64 @add_bit(i64 %0, i64 %1) !dbg !36 {
entry:
  %set = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %set, align 8, !dbg !35
  %pos = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %pos, align 8, !dbg !35
  %pos1 = load i64, ptr %pos, align 8, !dbg !35
  %ge = icmp sge i64 %pos1, 64, !dbg !35
  %ge.i64 = zext i1 %ge to i64, !dbg !35
  %cond = trunc i64 %ge.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !37
  ret i64 %set2, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !38
  %pos4 = load i64, ptr %pos, align 8, !dbg !38
  %call = call i64 @bit(i64 %pos4), !dbg !38
  %or = or i64 %set3, %call, !dbg !38
  ret i64 %or, !dbg !38
}

define ptr @analyze_escapes(ptr %0, ptr %1, ptr %2) !dbg !39 {
entry:
  %body = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %body, align 8, !dbg !38
  %cfg = alloca ptr, align 8, !dbg !38
  store ptr %1, ptr %cfg, align 8, !dbg !38
  %lifetimes = alloca ptr, align 8, !dbg !38
  store ptr %2, ptr %lifetimes, align 8, !dbg !38
  %body1 = load i64, ptr %body, align 8, !dbg !57
  %xm.ptr = inttoptr i64 %body1 to ptr, !dbg !57
  %fget = call i64 @MirBody.__field_get_locals(ptr %xm.ptr), !dbg !57
  %call = call i64 @List.len(i64 %fget), !dbg !57
  %num_locals = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %num_locals, align 8, !dbg !57
    #dbg_declare(ptr %num_locals, !41, !DIExpression(), !58)
  %errors = alloca i64, align 8, !dbg !59
  %call2 = call i64 @List.new(), !dbg !59
  store i64 %call2, ptr %errors, align 8, !dbg !59
    #dbg_declare(ptr %errors, !42, !DIExpression(), !60)
  %escape_of = alloca i64, align 8, !dbg !61
  %call3 = call i64 @List.new(), !dbg !61
  store i64 %call3, ptr %escape_of, align 8, !dbg !61
    #dbg_declare(ptr %escape_of, !43, !DIExpression(), !62)
  %points_to = alloca i64, align 8, !dbg !63
  %call4 = call i64 @List.new(), !dbg !63
  store i64 %call4, ptr %points_to, align 8, !dbg !63
    #dbg_declare(ptr %points_to, !44, !DIExpression(), !64)
  %_ = alloca i64, align 8, !dbg !65
  store i64 0, ptr %_, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_, align 8, !dbg !65
  %cmp = icmp slt i64 %i, %call, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %escape_of5 = load i64, ptr %escape_of, align 8, !dbg !65
  %call6 = call i64 @List.push(i64 %escape_of5, i64 0), !dbg !65
  %points_to7 = load i64, ptr %points_to, align 8, !dbg !65
  %call8 = call i64 @List.push(i64 %points_to7, i64 0), !dbg !65
  br label %for.inc, !dbg !65

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_, align 8, !dbg !65
  %i.next = add i64 %i.cur, 1, !dbg !65
  store i64 %i.next, ptr %_, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.end:                                          ; preds = %for.cond
  %i9 = alloca i64, align 8, !dbg !66
  store i64 0, ptr %i9, align 8, !dbg !66
  br label %for.cond10, !dbg !66

for.cond10:                                       ; preds = %for.inc12, %for.end
  %i14 = load i64, ptr %i9, align 8, !dbg !66
  %cmp15 = icmp slt i64 %i14, %call, !dbg !66
  br i1 %cmp15, label %for.body11, label %for.end13, !dbg !66

for.body11:                                       ; preds = %for.cond10
  %body16 = load i64, ptr %body, align 8, !dbg !67
  %xm.ptr17 = inttoptr i64 %body16 to ptr, !dbg !67
  %fget18 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr17), !dbg !67
  %i19 = load i64, ptr %i9, align 8, !dbg !67
  %idx = call i64 @List.__index(i64 %fget18, i64 %i19), !dbg !67
  %local = alloca i64, align 8, !dbg !67
  store i64 %idx, ptr %local, align 8, !dbg !67
    #dbg_declare(ptr %local, !45, !DIExpression(), !68)
  %call20 = call i64 @MirLocal.__field_get_kind(i64 %idx), !dbg !69
  %local_kind = alloca i64, align 8, !dbg !69
  store i64 %call20, ptr %local_kind, align 8, !dbg !69
    #dbg_declare(ptr %local_kind, !46, !DIExpression(), !70)
  %etag = call i64 @MirLocalKind.Parameter(), !dbg !69
  %eq = icmp eq i64 %call20, %etag, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

for.inc12:                                        ; preds = %merge
  %i.cur24 = load i64, ptr %i9, align 8, !dbg !71
  %i.next25 = add i64 %i.cur24, 1, !dbg !71
  store i64 %i.next25, ptr %i9, align 8, !dbg !71
  br label %for.cond10, !dbg !71

for.end13:                                        ; preds = %for.cond10
  %max_iters = alloca i64, align 8, !dbg !72
  store i64 20, ptr %max_iters, align 8, !dbg !72
    #dbg_declare(ptr %max_iters, !47, !DIExpression(), !73)
  %iter = alloca i64, align 8, !dbg !74
  store i64 0, ptr %iter, align 8, !dbg !74
    #dbg_declare(ptr %iter, !48, !DIExpression(), !75)
  %changed = alloca i64, align 8, !dbg !76
  store i64 1, ptr %changed, align 8, !dbg !76
    #dbg_declare(ptr %changed, !49, !DIExpression(), !77)
  %_26 = alloca i64, align 8, !dbg !78
  store i64 0, ptr %_26, align 8, !dbg !78
  br label %for.cond27, !dbg !78

then:                                             ; preds = %for.body11
  %escape_of21 = load i64, ptr %escape_of, align 8, !dbg !71
  %i22 = load i64, ptr %i9, align 8, !dbg !71
  %call23 = call i64 @set_u64(i64 %escape_of21, i64 %i22, i64 1, i64 %call), !dbg !71
  store i64 %call23, ptr %escape_of, align 8, !dbg !71
  br label %merge, !dbg !71

else:                                             ; preds = %for.body11
  br label %merge, !dbg !71

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ 0, %else ], !dbg !71
  br label %for.inc12, !dbg !71

for.cond27:                                       ; preds = %for.inc29, %for.end13
  %i31 = load i64, ptr %_26, align 8, !dbg !78
  %cmp32 = icmp slt i64 %i31, 20, !dbg !78
  br i1 %cmp32, label %for.body28, label %for.end30, !dbg !78

for.body28:                                       ; preds = %for.cond27
  %changed33 = load i64, ptr %changed, align 8, !dbg !78
  %not.cmp = icmp eq i64 %changed33, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond34 = trunc i64 %not to i1, !dbg !78
  br i1 %cond34, label %then35, label %else36, !dbg !78

for.inc29:                                        ; preds = %for.end57
  %i.cur156 = load i64, ptr %_26, align 8, !dbg !79
  %i.next157 = add i64 %i.cur156, 1, !dbg !79
  store i64 %i.next157, ptr %_26, align 8, !dbg !79
  br label %for.cond27, !dbg !79

for.end30:                                        ; preds = %for.cond27
  %body158 = load i64, ptr %body, align 8, !dbg !80
  %cfg159 = load i64, ptr %cfg, align 8, !dbg !80
  %lifetimes160 = load i64, ptr %lifetimes, align 8, !dbg !80
  %escape_of161 = load i64, ptr %escape_of, align 8, !dbg !80
  %points_to162 = load i64, ptr %points_to, align 8, !dbg !80
  %errors163 = load i64, ptr %errors, align 8, !dbg !80
  %a.ptr164 = inttoptr i64 %body158 to ptr, !dbg !80
  %a.ptr165 = inttoptr i64 %cfg159 to ptr, !dbg !80
  %a.ptr166 = inttoptr i64 %lifetimes160 to ptr, !dbg !80
  %a.ptr167 = inttoptr i64 %escape_of161 to ptr, !dbg !80
  %a.ptr168 = inttoptr i64 %points_to162 to ptr, !dbg !80
  %a.ptr169 = inttoptr i64 %errors163 to ptr, !dbg !80
  %call170 = call i64 @build_result(ptr %a.ptr164, ptr %a.ptr165, ptr %a.ptr166, ptr %a.ptr167, ptr %a.ptr168, ptr %a.ptr169, i64 %call), !dbg !80
  %ret.ptr171 = inttoptr i64 %call170 to ptr, !dbg !80
  ret ptr %ret.ptr171, !dbg !80

then35:                                           ; preds = %for.body28
  %body38 = load i64, ptr %body, align 8, !dbg !81
  %cfg39 = load i64, ptr %cfg, align 8, !dbg !81
  %lifetimes40 = load i64, ptr %lifetimes, align 8, !dbg !81
  %escape_of41 = load i64, ptr %escape_of, align 8, !dbg !81
  %points_to42 = load i64, ptr %points_to, align 8, !dbg !81
  %errors43 = load i64, ptr %errors, align 8, !dbg !81
  %a.ptr = inttoptr i64 %body38 to ptr, !dbg !81
  %a.ptr44 = inttoptr i64 %cfg39 to ptr, !dbg !81
  %a.ptr45 = inttoptr i64 %lifetimes40 to ptr, !dbg !81
  %a.ptr46 = inttoptr i64 %escape_of41 to ptr, !dbg !81
  %a.ptr47 = inttoptr i64 %points_to42 to ptr, !dbg !81
  %a.ptr48 = inttoptr i64 %errors43 to ptr, !dbg !81
  %call49 = call i64 @build_result(ptr %a.ptr, ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47, ptr %a.ptr48, i64 %call), !dbg !81
  %ret.ptr = inttoptr i64 %call49 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81

else36:                                           ; preds = %for.body28
  br label %merge37, !dbg !81

merge37:                                          ; preds = %else36
  store i64 0, ptr %changed, align 8, !dbg !82
  %cfg50 = load i64, ptr %cfg, align 8, !dbg !83
  %xm.ptr51 = inttoptr i64 %cfg50 to ptr, !dbg !83
  %fget52 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr51), !dbg !83
  %call53 = call i64 @List.len(i64 %fget52), !dbg !83
  %ri = alloca i64, align 8, !dbg !83
  store i64 0, ptr %ri, align 8, !dbg !83
  br label %for.cond54, !dbg !83

for.cond54:                                       ; preds = %for.inc56, %merge37
  %i58 = load i64, ptr %ri, align 8, !dbg !83
  %cmp59 = icmp slt i64 %i58, %call53, !dbg !83
  br i1 %cmp59, label %for.body55, label %for.end57, !dbg !83

for.body55:                                       ; preds = %for.cond54
  %cfg60 = load i64, ptr %cfg, align 8, !dbg !84
  %xm.ptr61 = inttoptr i64 %cfg60 to ptr, !dbg !84
  %fget62 = call i64 @CfgInfo.__field_get_rpo_order(ptr %xm.ptr61), !dbg !84
  %ri63 = load i64, ptr %ri, align 8, !dbg !84
  %idx64 = call i64 @List.__index(i64 %fget62, i64 %ri63), !dbg !84
  %bid = alloca i64, align 8, !dbg !84
  store i64 %idx64, ptr %bid, align 8, !dbg !84
    #dbg_declare(ptr %bid, !50, !DIExpression(), !85)
  %cfg65 = load i64, ptr %cfg, align 8, !dbg !84
  %call66 = call i64 @is_reachable(i64 %cfg65, i64 %idx64), !dbg !84
  %not.cmp67 = icmp eq i64 %call66, 0, !dbg !84
  %not68 = zext i1 %not.cmp67 to i64, !dbg !84
  %cond69 = trunc i64 %not68 to i1, !dbg !84
  br i1 %cond69, label %then70, label %else71, !dbg !84

for.inc56:                                        ; preds = %merge149
  %i.cur153 = load i64, ptr %ri, align 8, !dbg !86
  %i.next154 = add i64 %i.cur153, 1, !dbg !86
  store i64 %i.next154, ptr %ri, align 8, !dbg !86
  br label %for.cond54, !dbg !86

for.end57:                                        ; preds = %for.cond54
  %iter155 = load i64, ptr %iter, align 8, !dbg !79
  %add = add i64 %iter155, 1, !dbg !79
  store i64 %add, ptr %iter, align 8, !dbg !79
  br label %for.inc29, !dbg !79

then70:                                           ; preds = %for.body55
  br label %merge72, !dbg !87

else71:                                           ; preds = %for.body55
  br label %merge72, !dbg !87

merge72:                                          ; preds = %else71, %then70
  %ifval73 = phi i64 [ 0, %then70 ], [ 0, %else71 ], !dbg !87
  %body74 = load i64, ptr %body, align 8, !dbg !87
  %xm.ptr75 = inttoptr i64 %body74 to ptr, !dbg !87
  %fget76 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr75), !dbg !87
  %call77 = call i64 @List.len(i64 %fget76), !dbg !87
  %ge = icmp sge i64 %idx64, %call77, !dbg !87
  %ge.i64 = zext i1 %ge to i64, !dbg !87
  %cond78 = trunc i64 %ge.i64 to i1, !dbg !87
  br i1 %cond78, label %then79, label %else80, !dbg !87

then79:                                           ; preds = %merge72
  br label %merge81, !dbg !88

else80:                                           ; preds = %merge72
  br label %merge81, !dbg !88

merge81:                                          ; preds = %else80, %then79
  %ifval82 = phi i64 [ 0, %then79 ], [ 0, %else80 ], !dbg !88
  %body83 = load i64, ptr %body, align 8, !dbg !89
  %xm.ptr84 = inttoptr i64 %body83 to ptr, !dbg !89
  %fget85 = call i64 @MirBody.__field_get_blocks(ptr %xm.ptr84), !dbg !89
  %idx86 = call i64 @List.__index(i64 %fget85, i64 %idx64), !dbg !89
  %block = alloca i64, align 8, !dbg !89
  store i64 %idx86, ptr %block, align 8, !dbg !89
    #dbg_declare(ptr %block, !51, !DIExpression(), !90)
  %call87 = call i64 @MirBlock.__field_get_stmts(i64 %idx86), !dbg !91
  %block_stmts = alloca i64, align 8, !dbg !91
  store i64 %call87, ptr %block_stmts, align 8, !dbg !91
    #dbg_declare(ptr %block_stmts, !52, !DIExpression(), !92)
  %call88 = call i64 @List.len(i64 %call87), !dbg !93
  %si = alloca i64, align 8, !dbg !93
  store i64 0, ptr %si, align 8, !dbg !93
  br label %for.cond89, !dbg !93

for.cond89:                                       ; preds = %for.inc91, %merge81
  %i93 = load i64, ptr %si, align 8, !dbg !93
  %cmp94 = icmp slt i64 %i93, %call88, !dbg !93
  br i1 %cmp94, label %for.body90, label %for.end92, !dbg !93

for.body90:                                       ; preds = %for.cond89
  %si95 = load i64, ptr %si, align 8, !dbg !94
  %call96 = call i64 @List.__index(i64 %call87, i64 %si95), !dbg !94
  %stmt = alloca i64, align 8, !dbg !94
  store i64 %call96, ptr %stmt, align 8, !dbg !94
    #dbg_declare(ptr %stmt, !53, !DIExpression(), !95)
  %body97 = load i64, ptr %body, align 8, !dbg !96
  %escape_of98 = load i64, ptr %escape_of, align 8, !dbg !96
  %points_to99 = load i64, ptr %points_to, align 8, !dbg !96
  %a.ptr100 = inttoptr i64 %call96 to ptr, !dbg !96
  %a.ptr101 = inttoptr i64 %body97 to ptr, !dbg !96
  %a.ptr102 = inttoptr i64 %escape_of98 to ptr, !dbg !96
  %a.ptr103 = inttoptr i64 %points_to99 to ptr, !dbg !96
  %call104 = call i64 @process_stmt(ptr %a.ptr100, ptr %a.ptr101, ptr %a.ptr102, ptr %a.ptr103, i64 %call), !dbg !96
  %r = alloca i64, align 8, !dbg !96
  store i64 %call104, ptr %r, align 8, !dbg !96
    #dbg_declare(ptr %r, !54, !DIExpression(), !97)
  %xm.ptr105 = inttoptr i64 %call104 to ptr, !dbg !96
  %fget106 = call i64 @StmtResult.__field_get_esc_changed(ptr %xm.ptr105), !dbg !96
  %cond107 = trunc i64 %fget106 to i1, !dbg !96
  br i1 %cond107, label %then108, label %else109, !dbg !96

for.inc91:                                        ; preds = %merge119
  %i.cur123 = load i64, ptr %si, align 8, !dbg !98
  %i.next124 = add i64 %i.cur123, 1, !dbg !98
  store i64 %i.next124, ptr %si, align 8, !dbg !98
  br label %for.cond89, !dbg !98

for.end92:                                        ; preds = %for.cond89
  %call125 = call i64 @MirBlock.__field_get_terminator(i64 %idx86), !dbg !99
  %block_term = alloca i64, align 8, !dbg !99
  store i64 %call125, ptr %block_term, align 8, !dbg !99
    #dbg_declare(ptr %block_term, !55, !DIExpression(), !100)
  %body126 = load i64, ptr %body, align 8, !dbg !101
  %escape_of127 = load i64, ptr %escape_of, align 8, !dbg !101
  %points_to128 = load i64, ptr %points_to, align 8, !dbg !101
  %a.ptr129 = inttoptr i64 %call125 to ptr, !dbg !101
  %a.ptr130 = inttoptr i64 %body126 to ptr, !dbg !101
  %a.ptr131 = inttoptr i64 %escape_of127 to ptr, !dbg !101
  %a.ptr132 = inttoptr i64 %points_to128 to ptr, !dbg !101
  %call133 = call i64 @process_term(ptr %a.ptr129, ptr %a.ptr130, ptr %a.ptr131, ptr %a.ptr132, i64 %call), !dbg !101
  %r134 = alloca i64, align 8, !dbg !101
  store i64 %call133, ptr %r134, align 8, !dbg !101
    #dbg_declare(ptr %r134, !56, !DIExpression(), !102)
  %xm.ptr135 = inttoptr i64 %call133 to ptr, !dbg !101
  %fget136 = call i64 @StmtResult.__field_get_esc_changed(ptr %xm.ptr135), !dbg !101
  %cond137 = trunc i64 %fget136 to i1, !dbg !101
  br i1 %cond137, label %then138, label %else139, !dbg !101

then108:                                          ; preds = %for.body90
  %xm.ptr111 = inttoptr i64 %call104 to ptr, !dbg !103
  %fget112 = call i64 @StmtResult.__field_get_new_escape(ptr %xm.ptr111), !dbg !103
  store i64 %fget112, ptr %escape_of, align 8, !dbg !103
  store i64 1, ptr %changed, align 8, !dbg !104
  br label %merge110, !dbg !104

else109:                                          ; preds = %for.body90
  br label %merge110, !dbg !104

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ 1, %then108 ], [ 0, %else109 ], !dbg !104
  %xm.ptr114 = inttoptr i64 %call104 to ptr, !dbg !104
  %fget115 = call i64 @StmtResult.__field_get_pts_changed(ptr %xm.ptr114), !dbg !104
  %cond116 = trunc i64 %fget115 to i1, !dbg !104
  br i1 %cond116, label %then117, label %else118, !dbg !104

then117:                                          ; preds = %merge110
  %xm.ptr120 = inttoptr i64 %call104 to ptr, !dbg !105
  %fget121 = call i64 @StmtResult.__field_get_new_points_to(ptr %xm.ptr120), !dbg !105
  store i64 %fget121, ptr %points_to, align 8, !dbg !105
  store i64 1, ptr %changed, align 8, !dbg !98
  br label %merge119, !dbg !98

else118:                                          ; preds = %merge110
  br label %merge119, !dbg !98

merge119:                                         ; preds = %else118, %then117
  %ifval122 = phi i64 [ 1, %then117 ], [ 0, %else118 ], !dbg !98
  br label %for.inc91, !dbg !98

then138:                                          ; preds = %for.end92
  %xm.ptr141 = inttoptr i64 %call133 to ptr, !dbg !106
  %fget142 = call i64 @StmtResult.__field_get_new_escape(ptr %xm.ptr141), !dbg !106
  store i64 %fget142, ptr %escape_of, align 8, !dbg !106
  store i64 1, ptr %changed, align 8, !dbg !107
  br label %merge140, !dbg !107

else139:                                          ; preds = %for.end92
  br label %merge140, !dbg !107

merge140:                                         ; preds = %else139, %then138
  %ifval143 = phi i64 [ 1, %then138 ], [ 0, %else139 ], !dbg !107
  %xm.ptr144 = inttoptr i64 %call133 to ptr, !dbg !107
  %fget145 = call i64 @StmtResult.__field_get_pts_changed(ptr %xm.ptr144), !dbg !107
  %cond146 = trunc i64 %fget145 to i1, !dbg !107
  br i1 %cond146, label %then147, label %else148, !dbg !107

then147:                                          ; preds = %merge140
  %xm.ptr150 = inttoptr i64 %call133 to ptr, !dbg !108
  %fget151 = call i64 @StmtResult.__field_get_new_points_to(ptr %xm.ptr150), !dbg !108
  store i64 %fget151, ptr %points_to, align 8, !dbg !108
  store i64 1, ptr %changed, align 8, !dbg !86
  br label %merge149, !dbg !86

else148:                                          ; preds = %merge140
  br label %merge149, !dbg !86

merge149:                                         ; preds = %else148, %then147
  %ifval152 = phi i64 [ 1, %then147 ], [ 0, %else148 ], !dbg !86
  br label %for.inc56, !dbg !86
}

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @MirLocal.__field_get_kind(i64)

declare i64 @MirLocalKind.Parameter()

declare i64 @set_u64(i64, i64, i64, i64)

define internal i64 @build_result(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, i64 %6) !dbg !109 {
entry:
  %body = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %body, align 8, !dbg !121
  %cfg = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %cfg, align 8, !dbg !121
  %lifetimes = alloca ptr, align 8, !dbg !121
  store ptr %2, ptr %lifetimes, align 8, !dbg !121
  %escape_of = alloca i64, align 8, !dbg !121
  store ptr %3, ptr %escape_of, align 8, !dbg !121
  %points_to = alloca i64, align 8, !dbg !121
  store ptr %4, ptr %points_to, align 8, !dbg !121
  %errors = alloca i64, align 8, !dbg !121
  store ptr %5, ptr %errors, align 8, !dbg !121
  %num_locals = alloca i64, align 8, !dbg !121
  store i64 %6, ptr %num_locals, align 8, !dbg !121
  %errs = alloca i64, align 8, !dbg !129
  %errors1 = load i64, ptr %errors, align 8, !dbg !129
  store i64 %errors1, ptr %errs, align 8, !dbg !129
    #dbg_declare(ptr %errs, !111, !DIExpression(), !130)
  %promotable = alloca i64, align 8, !dbg !131
  store i64 0, ptr %promotable, align 8, !dbg !131
    #dbg_declare(ptr %promotable, !112, !DIExpression(), !132)
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !133
  %lid = alloca i64, align 8, !dbg !133
  store i64 0, ptr %lid, align 8, !dbg !133
  br label %for.cond, !dbg !133

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %lid, align 8, !dbg !133
  %cmp = icmp slt i64 %i, %num_locals2, !dbg !133
  br i1 %cmp, label %for.body, label %for.end, !dbg !133

for.body:                                         ; preds = %for.cond
  %body3 = load i64, ptr %body, align 8, !dbg !134
  %xm.ptr = inttoptr i64 %body3 to ptr, !dbg !134
  %fget = call i64 @MirBody.__field_get_locals(ptr %xm.ptr), !dbg !134
  %lid4 = load i64, ptr %lid, align 8, !dbg !134
  %idx = call i64 @List.__index(i64 %fget, i64 %lid4), !dbg !134
  %local = alloca i64, align 8, !dbg !134
  store i64 %idx, ptr %local, align 8, !dbg !134
    #dbg_declare(ptr %local, !113, !DIExpression(), !135)
  %call = call i64 @MirLocal.__field_get_name(i64 %idx), !dbg !136
  %local_name = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %local_name, align 8, !dbg !136
    #dbg_declare(ptr %local_name, !114, !DIExpression(), !137)
  %escape_of5 = load i64, ptr %escape_of, align 8, !dbg !138
  %lid6 = load i64, ptr %lid, align 8, !dbg !138
  %idx7 = call i64 @List.__index(i64 %escape_of5, i64 %lid6), !dbg !138
  %esc = alloca i64, align 8, !dbg !138
  store i64 %idx7, ptr %esc, align 8, !dbg !138
    #dbg_declare(ptr %esc, !115, !DIExpression(), !139)
  %lifetimes8 = load i64, ptr %lifetimes, align 8, !dbg !140
  %xm.ptr9 = inttoptr i64 %lifetimes8 to ptr, !dbg !140
  %fget10 = call i64 @LifetimeResult.__field_get_scope_of(ptr %xm.ptr9), !dbg !140
  %lid11 = load i64, ptr %lid, align 8, !dbg !140
  %idx12 = call i64 @List.__index(i64 %fget10, i64 %lid11), !dbg !140
  %scope = alloca i64, align 8, !dbg !140
  store i64 %idx12, ptr %scope, align 8, !dbg !140
    #dbg_declare(ptr %scope, !116, !DIExpression(), !141)
  %gt = icmp sgt i64 %idx12, 0, !dbg !140
  %gt.i64 = zext i1 %gt to i64, !dbg !140
  %cond = trunc i64 %gt.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

for.inc:                                          ; preds = %merge96
  %i.cur106 = load i64, ptr %lid, align 8, !dbg !142
  %i.next107 = add i64 %i.cur106, 1, !dbg !142
  store i64 %i.next107, ptr %lid, align 8, !dbg !142
  br label %for.cond, !dbg !142

for.end:                                          ; preds = %for.cond
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %errs109 = load i64, ptr %errs, align 8, !dbg !143
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 0, !dbg !143
  store i64 %errs109, ptr %field110, align 8, !dbg !143
  %escape_of111 = load i64, ptr %escape_of, align 8, !dbg !143
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 1, !dbg !143
  store i64 %escape_of111, ptr %field112, align 8, !dbg !143
  %points_to113 = load i64, ptr %points_to, align 8, !dbg !143
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 2, !dbg !143
  store i64 %points_to113, ptr %field114, align 8, !dbg !143
  %promotable115 = load i64, ptr %promotable, align 8, !dbg !143
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 3, !dbg !143
  store i64 %promotable115, ptr %field116, align 8, !dbg !143
  %num_locals117 = load i64, ptr %num_locals, align 8, !dbg !143
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct108, i32 0, i32 4, !dbg !143
  store i64 %num_locals117, ptr %field118, align 8, !dbg !143
  %struct.i64119 = ptrtoint ptr %struct108 to i64, !dbg !143
  ret i64 %struct.i64119, !dbg !143

then:                                             ; preds = %for.body
  %eq = icmp eq i64 %idx7, 2, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond13, label %then14, label %else15, !dbg !140

else:                                             ; preds = %for.body
  br label %merge, !dbg !140

merge:                                            ; preds = %else, %merge16
  %ifval26 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !140
  %gt27 = icmp sgt i64 %idx12, 0, !dbg !140
  %gt.i6428 = zext i1 %gt27 to i64, !dbg !140
  %cond29 = trunc i64 %gt.i6428 to i1, !dbg !140
  br i1 %cond29, label %then30, label %else31, !dbg !140

then14:                                           ; preds = %then
  %errs17 = load i64, ptr %errs, align 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !140
  store i64 0, ptr %field, align 8, !dbg !140
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !140
  store i64 0, ptr %field19, align 8, !dbg !140
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !140
  store i64 0, ptr %field20, align 8, !dbg !140
  %struct.i64 = ptrtoint ptr %struct18 to i64, !dbg !140
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !140
  store i64 %struct.i64, ptr %field21, align 8, !dbg !140
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !140
  store i64 %call, ptr %field22, align 8, !dbg !140
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !140
  %struct.i6424 = ptrtoint ptr %struct to i64, !dbg !140
  %call25 = call i64 @List.push(i64 %errs17, i64 %struct.i6424), !dbg !140
  br label %merge16, !dbg !140

else15:                                           ; preds = %then
  br label %merge16, !dbg !140

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call25, %then14 ], [ 0, %else15 ], !dbg !140
  br label %merge, !dbg !140

then30:                                           ; preds = %merge
  %points_to33 = load i64, ptr %points_to, align 8, !dbg !144
  %lid34 = load i64, ptr %lid, align 8, !dbg !144
  %idx35 = call i64 @List.__index(i64 %points_to33, i64 %lid34), !dbg !144
  %pts = alloca i64, align 8, !dbg !144
  store i64 %idx35, ptr %pts, align 8, !dbg !144
    #dbg_declare(ptr %pts, !117, !DIExpression(), !145)
  %num_locals36 = load i64, ptr %num_locals, align 8, !dbg !146
  %target_lid = alloca i64, align 8, !dbg !146
  store i64 0, ptr %target_lid, align 8, !dbg !146
  br label %for.cond37, !dbg !146

else31:                                           ; preds = %merge
  br label %merge32, !dbg !147

merge32:                                          ; preds = %else31, %for.end40
  %ifval90 = phi i64 [ 0, %for.end40 ], [ 0, %else31 ], !dbg !147
  %gt91 = icmp sgt i64 %idx12, 0, !dbg !147
  %gt.i6492 = zext i1 %gt91 to i64, !dbg !147
  %cond93 = trunc i64 %gt.i6492 to i1, !dbg !147
  br i1 %cond93, label %then94, label %else95, !dbg !147

for.cond37:                                       ; preds = %for.inc39, %then30
  %i41 = load i64, ptr %target_lid, align 8, !dbg !146
  %cmp42 = icmp slt i64 %i41, %num_locals36, !dbg !146
  br i1 %cmp42, label %for.body38, label %for.end40, !dbg !146

for.body38:                                       ; preds = %for.cond37
  %target_lid43 = load i64, ptr %target_lid, align 8, !dbg !146
  %call44 = call i1 @has_bit(i64 %idx35, i64 %target_lid43), !dbg !146
  %p.nat = zext i1 %call44 to i64, !dbg !146
  %cond45 = trunc i64 %p.nat to i1, !dbg !146
  br i1 %cond45, label %then46, label %else47, !dbg !146

for.inc39:                                        ; preds = %merge48
  %i.cur = load i64, ptr %target_lid, align 8, !dbg !147
  %i.next = add i64 %i.cur, 1, !dbg !147
  store i64 %i.next, ptr %target_lid, align 8, !dbg !147
  br label %for.cond37, !dbg !147

for.end40:                                        ; preds = %for.cond37
  br label %merge32, !dbg !147

then46:                                           ; preds = %for.body38
  %lifetimes49 = load i64, ptr %lifetimes, align 8, !dbg !148
  %xm.ptr50 = inttoptr i64 %lifetimes49 to ptr, !dbg !148
  %fget51 = call i64 @LifetimeResult.__field_get_scope_of(ptr %xm.ptr50), !dbg !148
  %target_lid52 = load i64, ptr %target_lid, align 8, !dbg !148
  %idx53 = call i64 @List.__index(i64 %fget51, i64 %target_lid52), !dbg !148
  %target_scope = alloca i64, align 8, !dbg !148
  store i64 %idx53, ptr %target_scope, align 8, !dbg !148
    #dbg_declare(ptr %target_scope, !118, !DIExpression(), !149)
  %gt54 = icmp sgt i64 %idx53, 0, !dbg !148
  %gt.i6455 = zext i1 %gt54 to i64, !dbg !148
  %cond56 = trunc i64 %gt.i6455 to i1, !dbg !148
  br i1 %cond56, label %then57, label %else58, !dbg !148

else47:                                           ; preds = %for.body38
  br label %merge48, !dbg !147

merge48:                                          ; preds = %else47, %merge59
  %ifval89 = phi i64 [ %ifval88, %merge59 ], [ 0, %else47 ], !dbg !147
  br label %for.inc39, !dbg !147

then57:                                           ; preds = %then46
  %ne = icmp ne i64 %idx53, %idx12, !dbg !148
  %ne.i64 = zext i1 %ne to i64, !dbg !148
  %cond60 = trunc i64 %ne.i64 to i1, !dbg !148
  br i1 %cond60, label %then61, label %else62, !dbg !148

else58:                                           ; preds = %then46
  br label %merge59, !dbg !147

merge59:                                          ; preds = %else58, %merge63
  %ifval88 = phi i64 [ %ifval87, %merge63 ], [ 0, %else58 ], !dbg !147
  br label %merge48, !dbg !147

then61:                                           ; preds = %then57
  %ge = icmp sge i64 %idx7, 1, !dbg !148
  %ge.i64 = zext i1 %ge to i64, !dbg !148
  %cond64 = trunc i64 %ge.i64 to i1, !dbg !148
  br i1 %cond64, label %then65, label %else66, !dbg !148

else62:                                           ; preds = %then57
  br label %merge63, !dbg !147

merge63:                                          ; preds = %else62, %merge67
  %ifval87 = phi i64 [ %ifval86, %merge67 ], [ 0, %else62 ], !dbg !147
  br label %merge59, !dbg !147

then65:                                           ; preds = %then61
  %body68 = load i64, ptr %body, align 8, !dbg !150
  %xm.ptr69 = inttoptr i64 %body68 to ptr, !dbg !150
  %fget70 = call i64 @MirBody.__field_get_locals(ptr %xm.ptr69), !dbg !150
  %target_lid71 = load i64, ptr %target_lid, align 8, !dbg !150
  %idx72 = call i64 @List.__index(i64 %fget70, i64 %target_lid71), !dbg !150
  %target_local = alloca i64, align 8, !dbg !150
  store i64 %idx72, ptr %target_local, align 8, !dbg !150
    #dbg_declare(ptr %target_local, !119, !DIExpression(), !151)
  %call73 = call i64 @MirLocal.__field_get_name(i64 %idx72), !dbg !147
  %target_name = alloca i64, align 8, !dbg !147
  store i64 %call73, ptr %target_name, align 8, !dbg !147
    #dbg_declare(ptr %target_name, !120, !DIExpression(), !152)
  %errs74 = load i64, ptr %errs, align 8, !dbg !147
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %struct76 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 0, !dbg !147
  store i64 0, ptr %field77, align 8, !dbg !147
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 1, !dbg !147
  store i64 0, ptr %field78, align 8, !dbg !147
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 2, !dbg !147
  store i64 0, ptr %field79, align 8, !dbg !147
  %struct.i6480 = ptrtoint ptr %struct76 to i64, !dbg !147
  %field81 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !147
  store i64 %struct.i6480, ptr %field81, align 8, !dbg !147
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !147
  store i64 %call, ptr %field82, align 8, !dbg !147
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !147
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field83, align 8, !dbg !147
  %struct.i6484 = ptrtoint ptr %struct75 to i64, !dbg !147
  %call85 = call i64 @List.push(i64 %errs74, i64 %struct.i6484), !dbg !147
  br label %merge67, !dbg !147

else66:                                           ; preds = %then61
  br label %merge67, !dbg !147

merge67:                                          ; preds = %else66, %then65
  %ifval86 = phi i64 [ %call85, %then65 ], [ 0, %else66 ], !dbg !147
  br label %merge63, !dbg !147

then94:                                           ; preds = %merge32
  %eq97 = icmp eq i64 %idx7, 0, !dbg !147
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !147
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !147
  br i1 %cond99, label %then100, label %else101, !dbg !147

else95:                                           ; preds = %merge32
  br label %merge96, !dbg !142

merge96:                                          ; preds = %else95, %merge102
  %ifval105 = phi i64 [ %ifval104, %merge102 ], [ 0, %else95 ], !dbg !142
  br label %for.inc, !dbg !142

then100:                                          ; preds = %then94
  %promotable103 = load i64, ptr %promotable, align 8, !dbg !142
  %add = add i64 %promotable103, 1, !dbg !142
  store i64 %add, ptr %promotable, align 8, !dbg !142
  br label %merge102, !dbg !142

else101:                                          ; preds = %then94
  br label %merge102, !dbg !142

merge102:                                         ; preds = %else101, %then100
  %ifval104 = phi i64 [ %add, %then100 ], [ 0, %else101 ], !dbg !142
  br label %merge96, !dbg !142
}

declare i64 @CfgInfo.__field_get_rpo_order(i64)

declare i64 @is_reachable(i64, i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @process_stmt(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !153 {
entry:
  %stmt = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %stmt, align 8, !dbg !154
  %body = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %body, align 8, !dbg !154
  %escape_of = alloca ptr, align 8, !dbg !154
  store ptr %2, ptr %escape_of, align 8, !dbg !154
  %points_to = alloca ptr, align 8, !dbg !154
  store ptr %3, ptr %points_to, align 8, !dbg !154
  %num_locals = alloca i64, align 8, !dbg !154
  store i64 %4, ptr %num_locals, align 8, !dbg !154
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !154
  %xm.ptr = inttoptr i64 %stmt1 to ptr, !dbg !154
  %fget = call i64 @MirStmt.__field_get_kind(ptr %xm.ptr), !dbg !154
  %match.res = alloca i64, align 8, !dbg !154
  store i64 0, ptr %match.res, align 8, !dbg !154
  %is.null = icmp eq i64 %fget, 0, !dbg !154
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !154

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !154
  %tag.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr, i32 0, i32 0, !dbg !154
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !154
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !154
  br label %tag.done, !dbg !154

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !154
  br label %tag.done, !dbg !154

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !154
  %ctor.ptr = call ptr @MirInstr.Assign(), !dbg !154
  %ctag.ptr = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr, i32 0, i32 0, !dbg !154
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !154
  %ctag = zext i8 %ctag.i8 to i64, !dbg !154
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !154
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !154

match.end:                                        ; preds = %match.next34
  %match.val = load i64, ptr %match.res, align 8, !dbg !156
  %escape_of62 = load i64, ptr %escape_of, align 8, !dbg !157
  %points_to63 = load i64, ptr %points_to, align 8, !dbg !157
  %num_locals64 = load i64, ptr %num_locals, align 8, !dbg !157
  %a.ptr65 = inttoptr i64 %escape_of62 to ptr, !dbg !157
  %a.ptr66 = inttoptr i64 %points_to63 to ptr, !dbg !157
  %call67 = call ptr @no_change(ptr %a.ptr65, ptr %a.ptr66, i64 %num_locals64), !dbg !157
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !157
  ret i64 %r.nat68, !dbg !157

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !154
  %pay.ptr = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr2, i32 0, i32 1, !dbg !154
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !154
  %body2 = load i64, ptr %body, align 8, !dbg !158
  %escape_of3 = load i64, ptr %escape_of, align 8, !dbg !158
  %points_to4 = load i64, ptr %points_to, align 8, !dbg !158
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !158
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !158
  %a.ptr6 = inttoptr i64 %body2 to ptr, !dbg !158
  %a.ptr7 = inttoptr i64 %escape_of3 to ptr, !dbg !158
  %a.ptr8 = inttoptr i64 %points_to4 to ptr, !dbg !158
  %call = call i64 @process_assign(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7, ptr %a.ptr8, i64 %num_locals5), !dbg !158
  ret i64 %call, !dbg !158

match.next:                                       ; preds = %tag.done
  %ctor.ptr10 = call ptr @MirInstr.Call(), !dbg !158
  %ctag.ptr11 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr10, i32 0, i32 0, !dbg !158
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !158
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !158
  %match.cmp14 = icmp eq i64 %tag, %ctag13, !dbg !158
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !158

match.arm9:                                       ; preds = %match.next
  %subj.ptr216 = inttoptr i64 %fget to ptr, !dbg !158
  %pay.ptr17 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr216, i32 0, i32 1, !dbg !158
  %payload18 = load i64, ptr %pay.ptr17, align 8, !dbg !158
  %body19 = load i64, ptr %body, align 8, !dbg !159
  %escape_of20 = load i64, ptr %escape_of, align 8, !dbg !159
  %points_to21 = load i64, ptr %points_to, align 8, !dbg !159
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !159
  %a.ptr23 = inttoptr i64 %payload18 to ptr, !dbg !159
  %a.ptr24 = inttoptr i64 %body19 to ptr, !dbg !159
  %a.ptr25 = inttoptr i64 %escape_of20 to ptr, !dbg !159
  %a.ptr26 = inttoptr i64 %points_to21 to ptr, !dbg !159
  %call27 = call i64 @process_call(ptr %a.ptr23, ptr %a.ptr24, ptr %a.ptr25, ptr %a.ptr26, i64 %num_locals22), !dbg !159
  ret i64 %call27, !dbg !159

match.next15:                                     ; preds = %match.next
  %ctor.ptr29 = call ptr @MirInstr.Phi(), !dbg !159
  %ctag.ptr30 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr29, i32 0, i32 0, !dbg !159
  %ctag.i831 = load i8, ptr %ctag.ptr30, align 1, !dbg !159
  %ctag32 = zext i8 %ctag.i831 to i64, !dbg !159
  %match.cmp33 = icmp eq i64 %tag, %ctag32, !dbg !159
  br i1 %match.cmp33, label %match.arm28, label %match.next34, !dbg !159

match.arm28:                                      ; preds = %match.next15
  %subj.ptr235 = inttoptr i64 %fget to ptr, !dbg !159
  %pay.ptr36 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr235, i32 0, i32 1, !dbg !159
  %payload37 = load i64, ptr %pay.ptr36, align 8, !dbg !159
  %body38 = load i64, ptr %body, align 8, !dbg !160
  %escape_of39 = load i64, ptr %escape_of, align 8, !dbg !160
  %points_to40 = load i64, ptr %points_to, align 8, !dbg !160
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !160
  %a.ptr42 = inttoptr i64 %payload37 to ptr, !dbg !160
  %a.ptr43 = inttoptr i64 %body38 to ptr, !dbg !160
  %a.ptr44 = inttoptr i64 %escape_of39 to ptr, !dbg !160
  %a.ptr45 = inttoptr i64 %points_to40 to ptr, !dbg !160
  %call46 = call i64 @process_phi(ptr %a.ptr42, ptr %a.ptr43, ptr %a.ptr44, ptr %a.ptr45, i64 %num_locals41), !dbg !160
  ret i64 %call46, !dbg !160

match.next34:                                     ; preds = %match.next15
  %ctor.ptr48 = call ptr @MirInstr.Drop(), !dbg !160
  %ctag.ptr49 = getelementptr inbounds nuw %MirInstr, ptr %ctor.ptr48, i32 0, i32 0, !dbg !160
  %ctag.i850 = load i8, ptr %ctag.ptr49, align 1, !dbg !160
  %ctag51 = zext i8 %ctag.i850 to i64, !dbg !160
  %match.cmp52 = icmp eq i64 %tag, %ctag51, !dbg !160
  br i1 %match.cmp52, label %match.arm47, label %match.end, !dbg !160

match.arm47:                                      ; preds = %match.next34
  %subj.ptr253 = inttoptr i64 %fget to ptr, !dbg !160
  %pay.ptr54 = getelementptr inbounds nuw %MirInstr, ptr %subj.ptr253, i32 0, i32 1, !dbg !160
  %payload55 = load i64, ptr %pay.ptr54, align 8, !dbg !160
  %escape_of56 = load i64, ptr %escape_of, align 8, !dbg !156
  %points_to57 = load i64, ptr %points_to, align 8, !dbg !156
  %num_locals58 = load i64, ptr %num_locals, align 8, !dbg !156
  %a.ptr59 = inttoptr i64 %escape_of56 to ptr, !dbg !156
  %a.ptr60 = inttoptr i64 %points_to57 to ptr, !dbg !156
  %call61 = call ptr @no_change(ptr %a.ptr59, ptr %a.ptr60, i64 %num_locals58), !dbg !156
  %r.nat = ptrtoint ptr %call61 to i64, !dbg !156
  ret i64 %r.nat, !dbg !156
}

define i64 @StmtResult.__field_get_esc_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !80
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !80
  %esc_changed = load i64, ptr %f.ptr, align 8, !dbg !80
  ret i64 %esc_changed, !dbg !80
}

define i64 @StmtResult.__field_get_new_escape(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !80
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !80
  %new_escape = load i64, ptr %f.ptr, align 8, !dbg !80
  ret i64 %new_escape, !dbg !80
}

define i64 @StmtResult.__field_get_pts_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !80
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !80
  %pts_changed = load i64, ptr %f.ptr, align 8, !dbg !80
  ret i64 %pts_changed, !dbg !80
}

define i64 @StmtResult.__field_get_new_points_to(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !80
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !80
  %new_points_to = load i64, ptr %f.ptr, align 8, !dbg !80
  ret i64 %new_points_to, !dbg !80
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @process_term(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !161 {
entry:
  %term = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %term, align 8, !dbg !169
  %body = alloca ptr, align 8, !dbg !169
  store ptr %1, ptr %body, align 8, !dbg !169
  %escape_of = alloca ptr, align 8, !dbg !169
  store ptr %2, ptr %escape_of, align 8, !dbg !169
  %points_to = alloca ptr, align 8, !dbg !169
  store ptr %3, ptr %points_to, align 8, !dbg !169
  %num_locals = alloca i64, align 8, !dbg !169
  store i64 %4, ptr %num_locals, align 8, !dbg !169
  %term1 = load i64, ptr %term, align 8, !dbg !169
  %xm.ptr = inttoptr i64 %term1 to ptr, !dbg !169
  %fget = call i64 @MirTerminator.__field_get_kind(ptr %xm.ptr), !dbg !169
  %match.res = alloca i64, align 8, !dbg !169
  store i64 0, ptr %match.res, align 8, !dbg !169
  %is.null = icmp eq i64 %fget, 0, !dbg !169
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !169

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !169
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !169
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !169
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !169
  br label %tag.done, !dbg !169

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !169
  br label %tag.done, !dbg !169

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !169
  %ctor.ptr = call ptr @MirTermKind.Return(), !dbg !169
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !169
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !169
  %ctag = zext i8 %ctag.i8 to i64, !dbg !169
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !169
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !169

match.end:                                        ; preds = %match.next141, %match.end21
  %match.val165 = load i64, ptr %match.res, align 8, !dbg !185
  %escape_of166 = load i64, ptr %escape_of, align 8, !dbg !186
  %points_to167 = load i64, ptr %points_to, align 8, !dbg !186
  %num_locals168 = load i64, ptr %num_locals, align 8, !dbg !186
  %a.ptr169 = inttoptr i64 %escape_of166 to ptr, !dbg !186
  %a.ptr170 = inttoptr i64 %points_to167 to ptr, !dbg !186
  %call171 = call ptr @no_change(ptr %a.ptr169, ptr %a.ptr170, i64 %num_locals168), !dbg !186
  %r.nat172 = ptrtoint ptr %call171 to i64, !dbg !186
  ret i64 %r.nat172, !dbg !186

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !169
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !169
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !169
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !169
  %fget3 = call i64 @ReturnMirTermKind.__field_get_has_value(ptr %xm.ptr2), !dbg !169
  %not.cmp = icmp eq i64 %fget3, 0, !dbg !169
  %not = zext i1 %not.cmp to i64, !dbg !169
  %cond = trunc i64 %not to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

match.next:                                       ; preds = %tag.done
  %ctor.ptr102 = call ptr @MirTermKind.Goto(), !dbg !187
  %ctag.ptr103 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr102, i32 0, i32 0, !dbg !187
  %ctag.i8104 = load i8, ptr %ctag.ptr103, align 1, !dbg !187
  %ctag105 = zext i8 %ctag.i8104 to i64, !dbg !187
  %match.cmp106 = icmp eq i64 %tag, %ctag105, !dbg !187
  br i1 %match.cmp106, label %match.arm101, label %match.next107, !dbg !187

then:                                             ; preds = %match.arm
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !188
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !188
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !188
  %a.ptr = inttoptr i64 %escape_of4 to ptr, !dbg !188
  %a.ptr7 = inttoptr i64 %points_to5 to ptr, !dbg !188
  %call = call ptr @no_change(ptr %a.ptr, ptr %a.ptr7, i64 %num_locals6), !dbg !188
  %r.nat = ptrtoint ptr %call to i64, !dbg !188
  ret i64 %r.nat, !dbg !188

else:                                             ; preds = %match.arm
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !188
  %fget9 = call i64 @ReturnMirTermKind.__field_get_value(ptr %xm.ptr8), !dbg !188
  %match.res10 = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res10, align 8, !dbg !188
  %is.null11 = icmp eq i64 %fget9, 0, !dbg !188
  br i1 %is.null11, label %tag.null13, label %tag.gep12, !dbg !188

tag.gep12:                                        ; preds = %merge
  %subj.ptr15 = inttoptr i64 %fget9 to ptr, !dbg !188
  %tag.ptr16 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr15, i32 0, i32 0, !dbg !188
  %tag.i817 = load i8, ptr %tag.ptr16, align 1, !dbg !188
  %tag.ext18 = zext i8 %tag.i817 to i64, !dbg !188
  br label %tag.done14, !dbg !188

tag.null13:                                       ; preds = %merge
  %tag.mask19 = and i64 %fget9, 255, !dbg !188
  br label %tag.done14, !dbg !188

tag.done14:                                       ; preds = %tag.null13, %tag.gep12
  %tag20 = phi i64 [ %tag.ext18, %tag.gep12 ], [ %tag.mask19, %tag.null13 ], !dbg !188
  %ctor.ptr23 = call ptr @MirOp.Place(), !dbg !188
  %ctag.ptr24 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr23, i32 0, i32 0, !dbg !188
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !188
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !188
  %match.cmp27 = icmp eq i64 %tag20, %ctag26, !dbg !188
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !188

match.end21:                                      ; preds = %match.next28
  %match.val = load i64, ptr %match.res10, align 8, !dbg !187
  store i64 %match.val, ptr %match.res, align 8, !dbg !187
  br label %match.end, !dbg !187

match.arm22:                                      ; preds = %tag.done14
  %subj.ptr229 = inttoptr i64 %fget9 to ptr, !dbg !188
  %pay.ptr30 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr229, i32 0, i32 1, !dbg !188
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !188
  %xm.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !189
  %fget33 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr32), !dbg !189
  %lid = alloca i64, align 8, !dbg !189
  store i64 %fget33, ptr %lid, align 8, !dbg !189
    #dbg_declare(ptr %lid, !163, !DIExpression(), !190)
  %num_locals34 = load i64, ptr %num_locals, align 8, !dbg !189
  %ge = icmp sge i64 %fget33, %num_locals34, !dbg !189
  %ge.i64 = zext i1 %ge to i64, !dbg !189
  %cond35 = trunc i64 %ge.i64 to i1, !dbg !189
  br i1 %cond35, label %then36, label %else37, !dbg !189

match.next28:                                     ; preds = %tag.done14
  %ctor.ptr86 = call ptr @MirOp.Constant(), !dbg !191
  %ctag.ptr87 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr86, i32 0, i32 0, !dbg !191
  %ctag.i888 = load i8, ptr %ctag.ptr87, align 1, !dbg !191
  %ctag89 = zext i8 %ctag.i888 to i64, !dbg !191
  %match.cmp90 = icmp eq i64 %tag20, %ctag89, !dbg !191
  br i1 %match.cmp90, label %match.arm85, label %match.end21, !dbg !191

then36:                                           ; preds = %match.arm22
  %escape_of39 = load i64, ptr %escape_of, align 8, !dbg !192
  %points_to40 = load i64, ptr %points_to, align 8, !dbg !192
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !192
  %a.ptr42 = inttoptr i64 %escape_of39 to ptr, !dbg !192
  %a.ptr43 = inttoptr i64 %points_to40 to ptr, !dbg !192
  %call44 = call ptr @no_change(ptr %a.ptr42, ptr %a.ptr43, i64 %num_locals41), !dbg !192
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !192
  ret i64 %r.nat45, !dbg !192

else37:                                           ; preds = %match.arm22
  br label %merge38, !dbg !192

merge38:                                          ; preds = %else37
  %new_esc = alloca i64, align 8, !dbg !193
  %escape_of46 = load i64, ptr %escape_of, align 8, !dbg !193
  %num_locals47 = load i64, ptr %num_locals, align 8, !dbg !193
  %a.ptr48 = inttoptr i64 %escape_of46 to ptr, !dbg !193
  %call49 = call ptr @copy_u64_list(ptr %a.ptr48, i64 %num_locals47), !dbg !193
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !193
  store i64 %r.nat50, ptr %new_esc, align 8, !dbg !193
    #dbg_declare(ptr %new_esc, !164, !DIExpression(), !194)
  %esc_changed = alloca i64, align 8, !dbg !195
  store i64 0, ptr %esc_changed, align 8, !dbg !195
    #dbg_declare(ptr %esc_changed, !165, !DIExpression(), !196)
  %new_esc51 = load i64, ptr %new_esc, align 8, !dbg !197
  %idx = call i64 @List.__index(i64 %new_esc51, i64 %fget33), !dbg !197
  %old = alloca i64, align 8, !dbg !197
  store i64 %idx, ptr %old, align 8, !dbg !197
    #dbg_declare(ptr %old, !166, !DIExpression(), !198)
  %call52 = call i64 @escape_join(i64 %idx, i64 2), !dbg !199
  %joined = alloca i64, align 8, !dbg !199
  store i64 %call52, ptr %joined, align 8, !dbg !199
    #dbg_declare(ptr %joined, !167, !DIExpression(), !200)
  %ne = icmp ne i64 %call52, %idx, !dbg !199
  %ne.i64 = zext i1 %ne to i64, !dbg !199
  %cond53 = trunc i64 %ne.i64 to i1, !dbg !199
  br i1 %cond53, label %then54, label %else55, !dbg !199

then54:                                           ; preds = %merge38
  %new_esc57 = load i64, ptr %new_esc, align 8, !dbg !201
  %num_locals58 = load i64, ptr %num_locals, align 8, !dbg !201
  %call59 = call i64 @set_u64(i64 %new_esc57, i64 %fget33, i64 %call52, i64 %num_locals58), !dbg !201
  store i64 %call59, ptr %new_esc, align 8, !dbg !201
  store i64 1, ptr %esc_changed, align 8, !dbg !202
  br label %merge56, !dbg !202

else55:                                           ; preds = %merge38
  br label %merge56, !dbg !202

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ 1, %then54 ], [ 0, %else55 ], !dbg !202
  %new_esc60 = load i64, ptr %new_esc, align 8, !dbg !203
  %points_to61 = load i64, ptr %points_to, align 8, !dbg !203
  %num_locals62 = load i64, ptr %num_locals, align 8, !dbg !203
  %a.ptr63 = inttoptr i64 %new_esc60 to ptr, !dbg !203
  %a.ptr64 = inttoptr i64 %points_to61 to ptr, !dbg !203
  %call65 = call i64 @propagate_escape_to_pointees(i64 %fget33, i64 2, ptr %a.ptr63, ptr %a.ptr64, i64 %num_locals62), !dbg !203
  %r = alloca i64, align 8, !dbg !203
  store i64 %call65, ptr %r, align 8, !dbg !203
    #dbg_declare(ptr %r, !168, !DIExpression(), !204)
  %xm.ptr66 = inttoptr i64 %call65 to ptr, !dbg !203
  %fget67 = call i64 @PropResult.__field_get_changed(ptr %xm.ptr66), !dbg !203
  %cond68 = trunc i64 %fget67 to i1, !dbg !203
  br i1 %cond68, label %then69, label %else70, !dbg !203

then69:                                           ; preds = %merge56
  %xm.ptr72 = inttoptr i64 %call65 to ptr, !dbg !205
  %fget73 = call i64 @PropResult.__field_get_result(ptr %xm.ptr72), !dbg !205
  store i64 %fget73, ptr %new_esc, align 8, !dbg !205
  store i64 1, ptr %esc_changed, align 8, !dbg !206
  br label %merge71, !dbg !206

else70:                                           ; preds = %merge56
  br label %merge71, !dbg !206

merge71:                                          ; preds = %else70, %then69
  %ifval74 = phi i64 [ 1, %then69 ], [ 0, %else70 ], !dbg !206
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !191
  %new_esc75 = load i64, ptr %new_esc, align 8, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !191
  store i64 %new_esc75, ptr %field, align 8, !dbg !191
  %points_to76 = load i64, ptr %points_to, align 8, !dbg !191
  %num_locals77 = load i64, ptr %num_locals, align 8, !dbg !191
  %a.ptr78 = inttoptr i64 %points_to76 to ptr, !dbg !191
  %call79 = call ptr @copy_u64_list(ptr %a.ptr78, i64 %num_locals77), !dbg !191
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !191
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !191
  store i64 %r.nat80, ptr %field81, align 8, !dbg !191
  %esc_changed82 = load i64, ptr %esc_changed, align 8, !dbg !191
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !191
  store i64 %esc_changed82, ptr %field83, align 8, !dbg !191
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !191
  store i64 0, ptr %field84, align 8, !dbg !191
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !191
  ret i64 %struct.i64, !dbg !191

match.arm85:                                      ; preds = %match.next28
  %subj.ptr291 = inttoptr i64 %fget9 to ptr, !dbg !191
  %pay.ptr92 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr291, i32 0, i32 1, !dbg !191
  %payload93 = load i64, ptr %pay.ptr92, align 8, !dbg !191
  %escape_of94 = load i64, ptr %escape_of, align 8, !dbg !187
  %points_to95 = load i64, ptr %points_to, align 8, !dbg !187
  %num_locals96 = load i64, ptr %num_locals, align 8, !dbg !187
  %a.ptr97 = inttoptr i64 %escape_of94 to ptr, !dbg !187
  %a.ptr98 = inttoptr i64 %points_to95 to ptr, !dbg !187
  %call99 = call ptr @no_change(ptr %a.ptr97, ptr %a.ptr98, i64 %num_locals96), !dbg !187
  %r.nat100 = ptrtoint ptr %call99 to i64, !dbg !187
  ret i64 %r.nat100, !dbg !187

match.arm101:                                     ; preds = %match.next
  %subj.ptr2108 = inttoptr i64 %fget to ptr, !dbg !187
  %pay.ptr109 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2108, i32 0, i32 1, !dbg !187
  %payload110 = load i64, ptr %pay.ptr109, align 8, !dbg !187
  %escape_of111 = load i64, ptr %escape_of, align 8, !dbg !207
  %points_to112 = load i64, ptr %points_to, align 8, !dbg !207
  %num_locals113 = load i64, ptr %num_locals, align 8, !dbg !207
  %a.ptr114 = inttoptr i64 %escape_of111 to ptr, !dbg !207
  %a.ptr115 = inttoptr i64 %points_to112 to ptr, !dbg !207
  %call116 = call ptr @no_change(ptr %a.ptr114, ptr %a.ptr115, i64 %num_locals113), !dbg !207
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !207
  ret i64 %r.nat117, !dbg !207

match.next107:                                    ; preds = %match.next
  %ctor.ptr119 = call ptr @MirTermKind.Branch(), !dbg !207
  %ctag.ptr120 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr119, i32 0, i32 0, !dbg !207
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !207
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !207
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !207
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !207

match.arm118:                                     ; preds = %match.next107
  %subj.ptr2125 = inttoptr i64 %fget to ptr, !dbg !207
  %pay.ptr126 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2125, i32 0, i32 1, !dbg !207
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !207
  %escape_of128 = load i64, ptr %escape_of, align 8, !dbg !208
  %points_to129 = load i64, ptr %points_to, align 8, !dbg !208
  %num_locals130 = load i64, ptr %num_locals, align 8, !dbg !208
  %a.ptr131 = inttoptr i64 %escape_of128 to ptr, !dbg !208
  %a.ptr132 = inttoptr i64 %points_to129 to ptr, !dbg !208
  %call133 = call ptr @no_change(ptr %a.ptr131, ptr %a.ptr132, i64 %num_locals130), !dbg !208
  %r.nat134 = ptrtoint ptr %call133 to i64, !dbg !208
  ret i64 %r.nat134, !dbg !208

match.next124:                                    ; preds = %match.next107
  %ctor.ptr136 = call ptr @MirTermKind.Switch(), !dbg !208
  %ctag.ptr137 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr136, i32 0, i32 0, !dbg !208
  %ctag.i8138 = load i8, ptr %ctag.ptr137, align 1, !dbg !208
  %ctag139 = zext i8 %ctag.i8138 to i64, !dbg !208
  %match.cmp140 = icmp eq i64 %tag, %ctag139, !dbg !208
  br i1 %match.cmp140, label %match.arm135, label %match.next141, !dbg !208

match.arm135:                                     ; preds = %match.next124
  %subj.ptr2142 = inttoptr i64 %fget to ptr, !dbg !208
  %pay.ptr143 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2142, i32 0, i32 1, !dbg !208
  %payload144 = load i64, ptr %pay.ptr143, align 8, !dbg !208
  %escape_of145 = load i64, ptr %escape_of, align 8, !dbg !209
  %points_to146 = load i64, ptr %points_to, align 8, !dbg !209
  %num_locals147 = load i64, ptr %num_locals, align 8, !dbg !209
  %a.ptr148 = inttoptr i64 %escape_of145 to ptr, !dbg !209
  %a.ptr149 = inttoptr i64 %points_to146 to ptr, !dbg !209
  %call150 = call ptr @no_change(ptr %a.ptr148, ptr %a.ptr149, i64 %num_locals147), !dbg !209
  %r.nat151 = ptrtoint ptr %call150 to i64, !dbg !209
  ret i64 %r.nat151, !dbg !209

match.next141:                                    ; preds = %match.next124
  %ctor.ptr153 = call ptr @MirTermKind.Unreachable(), !dbg !209
  %ctag.ptr154 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr153, i32 0, i32 0, !dbg !209
  %ctag.i8155 = load i8, ptr %ctag.ptr154, align 1, !dbg !209
  %ctag156 = zext i8 %ctag.i8155 to i64, !dbg !209
  %match.cmp157 = icmp eq i64 %tag, %ctag156, !dbg !209
  br i1 %match.cmp157, label %match.arm152, label %match.end, !dbg !209

match.arm152:                                     ; preds = %match.next141
  %escape_of158 = load i64, ptr %escape_of, align 8, !dbg !185
  %points_to159 = load i64, ptr %points_to, align 8, !dbg !185
  %num_locals160 = load i64, ptr %num_locals, align 8, !dbg !185
  %a.ptr161 = inttoptr i64 %escape_of158 to ptr, !dbg !185
  %a.ptr162 = inttoptr i64 %points_to159 to ptr, !dbg !185
  %call163 = call ptr @no_change(ptr %a.ptr161, ptr %a.ptr162, i64 %num_locals160), !dbg !185
  %r.nat164 = ptrtoint ptr %call163 to i64, !dbg !185
  ret i64 %r.nat164, !dbg !185
}

define i64 @StmtResult.__field_set_new_escape(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !80
  store i64 %1, ptr %f.ptr, align 8, !dbg !80
  ret i64 0, !dbg !80
}

define i64 @StmtResult.__field_set_new_points_to(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !80
  store i64 %1, ptr %f.ptr, align 8, !dbg !80
  ret i64 0, !dbg !80
}

define i64 @StmtResult.__field_set_esc_changed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !80
  store i64 %1, ptr %f.ptr, align 8, !dbg !80
  ret i64 0, !dbg !80
}

define i64 @StmtResult.__field_set_pts_changed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !80
  store i64 %1, ptr %f.ptr, align 8, !dbg !80
  ret i64 0, !dbg !80
}

define internal ptr @no_change(ptr %0, ptr %1, i64 %2) !dbg !155 {
entry:
  %esc = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %esc, align 8, !dbg !80
  %pts = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %pts, align 8, !dbg !80
  %n = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %n, align 8, !dbg !80
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %esc1 = load i64, ptr %esc, align 8, !dbg !154
  %n2 = load i64, ptr %n, align 8, !dbg !154
  %a.ptr = inttoptr i64 %esc1 to ptr, !dbg !154
  %call = call ptr @copy_u64_list(ptr %a.ptr, i64 %n2), !dbg !154
  %r.nat = ptrtoint ptr %call to i64, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !154
  store i64 %r.nat, ptr %field, align 8, !dbg !154
  %pts3 = load i64, ptr %pts, align 8, !dbg !154
  %n4 = load i64, ptr %n, align 8, !dbg !154
  %a.ptr5 = inttoptr i64 %pts3 to ptr, !dbg !154
  %call6 = call ptr @copy_u64_list(ptr %a.ptr5, i64 %n4), !dbg !154
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !154
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !154
  store i64 %r.nat7, ptr %field8, align 8, !dbg !154
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !154
  store i64 0, ptr %field9, align 8, !dbg !154
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !154
  store i64 0, ptr %field10, align 8, !dbg !154
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !154
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !154
  ret ptr %ret.ptr, !dbg !154
}

declare noalias ptr @malloc(i32)

define internal ptr @copy_u64_list(ptr %0, i64 %1) !dbg !210 {
entry:
  %src = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %src, align 8, !dbg !143
  %len = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %len, align 8, !dbg !143
  %result = alloca i64, align 8, !dbg !213
  %call = call i64 @List.new(), !dbg !213
  store i64 %call, ptr %result, align 8, !dbg !213
    #dbg_declare(ptr %result, !212, !DIExpression(), !214)
  %len1 = load i64, ptr %len, align 8, !dbg !215
  %i = alloca i64, align 8, !dbg !215
  store i64 0, ptr %i, align 8, !dbg !215
  br label %for.cond, !dbg !215

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !215
  %cmp = icmp slt i64 %i2, %len1, !dbg !215
  br i1 %cmp, label %for.body, label %for.end, !dbg !215

for.body:                                         ; preds = %for.cond
  %result3 = load i64, ptr %result, align 8, !dbg !215
  %src4 = load i64, ptr %src, align 8, !dbg !215
  %i5 = load i64, ptr %i, align 8, !dbg !215
  %idx = call i64 @List.__index(i64 %src4, i64 %i5), !dbg !215
  %call6 = call i64 @List.push(i64 %result3, i64 %idx), !dbg !215
  br label %for.inc, !dbg !215

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !215
  %i.next = add i64 %i.cur, 1, !dbg !215
  store i64 %i.next, ptr %i, align 8, !dbg !215
  br label %for.cond, !dbg !215

for.end:                                          ; preds = %for.cond
  %result7 = load i64, ptr %result, align 8, !dbg !216
  %ret.ptr = inttoptr i64 %result7 to ptr, !dbg !216
  ret ptr %ret.ptr, !dbg !216
}

declare i64 @MirStmt.__field_get_kind(i64)

declare ptr @MirInstr.Assign(i64)

define internal i64 @process_assign(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !217 {
entry:
  %assign = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %assign, align 8, !dbg !157
  %body = alloca ptr, align 8, !dbg !157
  store ptr %1, ptr %body, align 8, !dbg !157
  %escape_of = alloca ptr, align 8, !dbg !157
  store ptr %2, ptr %escape_of, align 8, !dbg !157
  %points_to = alloca ptr, align 8, !dbg !157
  store ptr %3, ptr %points_to, align 8, !dbg !157
  %num_locals = alloca i64, align 8, !dbg !157
  store i64 %4, ptr %num_locals, align 8, !dbg !157
  %assign1 = load i64, ptr %assign, align 8, !dbg !233
  %call = call i64 @AssignMirInstr.__field_get_dest(i64 %assign1), !dbg !233
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !233
  %dest_lid = alloca i64, align 8, !dbg !233
  store i64 %call2, ptr %dest_lid, align 8, !dbg !233
    #dbg_declare(ptr %dest_lid, !219, !DIExpression(), !234)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !233
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !233
  %ge.i64 = zext i1 %ge to i64, !dbg !233
  %cond = trunc i64 %ge.i64 to i1, !dbg !233
  br i1 %cond, label %then, label %else, !dbg !233

then:                                             ; preds = %entry
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !235
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !235
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !235
  %a.ptr = inttoptr i64 %escape_of4 to ptr, !dbg !235
  %a.ptr7 = inttoptr i64 %points_to5 to ptr, !dbg !235
  %call8 = call ptr @no_change(ptr %a.ptr, ptr %a.ptr7, i64 %num_locals6), !dbg !235
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !235
  ret i64 %r.nat, !dbg !235

else:                                             ; preds = %entry
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !236
  %escape_of9 = load i64, ptr %escape_of, align 8, !dbg !236
  %num_locals10 = load i64, ptr %num_locals, align 8, !dbg !236
  %a.ptr11 = inttoptr i64 %escape_of9 to ptr, !dbg !236
  %call12 = call ptr @copy_u64_list(ptr %a.ptr11, i64 %num_locals10), !dbg !236
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !236
  store i64 %r.nat13, ptr %new_esc, align 8, !dbg !236
    #dbg_declare(ptr %new_esc, !220, !DIExpression(), !237)
  %new_pts = alloca i64, align 8, !dbg !238
  %points_to14 = load i64, ptr %points_to, align 8, !dbg !238
  %num_locals15 = load i64, ptr %num_locals, align 8, !dbg !238
  %a.ptr16 = inttoptr i64 %points_to14 to ptr, !dbg !238
  %call17 = call ptr @copy_u64_list(ptr %a.ptr16, i64 %num_locals15), !dbg !238
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !238
  store i64 %r.nat18, ptr %new_pts, align 8, !dbg !238
    #dbg_declare(ptr %new_pts, !221, !DIExpression(), !239)
  %esc_changed = alloca i64, align 8, !dbg !240
  store i64 0, ptr %esc_changed, align 8, !dbg !240
    #dbg_declare(ptr %esc_changed, !222, !DIExpression(), !241)
  %pts_changed = alloca i64, align 8, !dbg !242
  store i64 0, ptr %pts_changed, align 8, !dbg !242
    #dbg_declare(ptr %pts_changed, !223, !DIExpression(), !243)
  %assign19 = load i64, ptr %assign, align 8, !dbg !242
  %xm.ptr = inttoptr i64 %assign19 to ptr, !dbg !242
  %fget = call i64 @AssignMirInstr.__field_get_value(ptr %xm.ptr), !dbg !242
  %match.res = alloca i64, align 8, !dbg !242
  store i64 0, ptr %match.res, align 8, !dbg !242
  %is.null = icmp eq i64 %fget, 0, !dbg !242
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !242

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !242
  %tag.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr, i32 0, i32 0, !dbg !242
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !242
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !242
  br label %tag.done, !dbg !242

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %fget, 255, !dbg !242
  br label %tag.done, !dbg !242

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !242
  %ctor.ptr = call ptr @MirRVal.Ref(), !dbg !242
  %ctag.ptr = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr, i32 0, i32 0, !dbg !242
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !242
  %ctag = zext i8 %ctag.i8 to i64, !dbg !242
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !242
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !242

match.end:                                        ; preds = %match.arm160, %match.next156, %match.arm150, %for.end, %match.arm65, %match.arm37, %merge26
  %match.val = load i64, ptr %match.res, align 8, !dbg !244
  %new_esc169 = load i64, ptr %new_esc, align 8, !dbg !245
  %idx170 = call i64 @List.__index(i64 %new_esc169, i64 %call2), !dbg !245
  %dest_esc = alloca i64, align 8, !dbg !245
  store i64 %idx170, ptr %dest_esc, align 8, !dbg !245
    #dbg_declare(ptr %dest_esc, !231, !DIExpression(), !246)
  %gt = icmp sgt i64 %idx170, 0, !dbg !245
  %gt.i64 = zext i1 %gt to i64, !dbg !245
  %cond171 = trunc i64 %gt.i64 to i1, !dbg !245
  br i1 %cond171, label %then172, label %else173, !dbg !245

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !242
  %pay.ptr = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2, i32 0, i32 1, !dbg !242
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !242
  %call20 = call i64 @RefMirRVal.__field_get_place(i64 %payload), !dbg !247
  %call21 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call20), !dbg !247
  %src_lid = alloca i64, align 8, !dbg !247
  store i64 %call21, ptr %src_lid, align 8, !dbg !247
    #dbg_declare(ptr %src_lid, !224, !DIExpression(), !248)
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !247
  %lt = icmp slt i64 %call21, %num_locals22, !dbg !247
  %lt.i64 = zext i1 %lt to i64, !dbg !247
  %cond23 = trunc i64 %lt.i64 to i1, !dbg !247
  br i1 %cond23, label %then24, label %else25, !dbg !247

match.next:                                       ; preds = %tag.done
  %ctor.ptr38 = call ptr @MirRVal.Use(), !dbg !249
  %ctag.ptr39 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr38, i32 0, i32 0, !dbg !249
  %ctag.i840 = load i8, ptr %ctag.ptr39, align 1, !dbg !249
  %ctag41 = zext i8 %ctag.i840 to i64, !dbg !249
  %match.cmp42 = icmp eq i64 %tag, %ctag41, !dbg !249
  br i1 %match.cmp42, label %match.arm37, label %match.next43, !dbg !249

then24:                                           ; preds = %match.arm
  %new_pts27 = load i64, ptr %new_pts, align 8, !dbg !250
  %idx = call i64 @List.__index(i64 %new_pts27, i64 %call2), !dbg !250
  %old_pts = alloca i64, align 8, !dbg !250
  store i64 %idx, ptr %old_pts, align 8, !dbg !250
    #dbg_declare(ptr %old_pts, !225, !DIExpression(), !251)
  %call28 = call i64 @add_bit(i64 %idx, i64 %call21), !dbg !252
  %new_val = alloca i64, align 8, !dbg !252
  store i64 %call28, ptr %new_val, align 8, !dbg !252
    #dbg_declare(ptr %new_val, !226, !DIExpression(), !253)
  %ne = icmp ne i64 %call28, %idx, !dbg !252
  %ne.i64 = zext i1 %ne to i64, !dbg !252
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !252
  br i1 %cond29, label %then30, label %else31, !dbg !252

else25:                                           ; preds = %match.arm
  br label %merge26, !dbg !249

merge26:                                          ; preds = %else25, %merge32
  %ifval36 = phi i64 [ %ifval, %merge32 ], [ 0, %else25 ], !dbg !249
  store i64 %ifval36, ptr %match.res, align 8, !dbg !249
  br label %match.end, !dbg !249

then30:                                           ; preds = %then24
  %new_pts33 = load i64, ptr %new_pts, align 8, !dbg !254
  %num_locals34 = load i64, ptr %num_locals, align 8, !dbg !254
  %call35 = call i64 @set_u64(i64 %new_pts33, i64 %call2, i64 %call28, i64 %num_locals34), !dbg !254
  store i64 %call35, ptr %new_pts, align 8, !dbg !254
  store i64 1, ptr %pts_changed, align 8, !dbg !249
  br label %merge32, !dbg !249

else31:                                           ; preds = %then24
  br label %merge32, !dbg !249

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ 1, %then30 ], [ 0, %else31 ], !dbg !249
  br label %merge26, !dbg !249

match.arm37:                                      ; preds = %match.next
  %subj.ptr244 = inttoptr i64 %fget to ptr, !dbg !249
  %pay.ptr45 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr244, i32 0, i32 1, !dbg !249
  %payload46 = load i64, ptr %pay.ptr45, align 8, !dbg !249
  %body47 = load i64, ptr %body, align 8, !dbg !255
  %new_esc48 = load i64, ptr %new_esc, align 8, !dbg !255
  %new_pts49 = load i64, ptr %new_pts, align 8, !dbg !255
  %num_locals50 = load i64, ptr %num_locals, align 8, !dbg !255
  %a.ptr51 = inttoptr i64 %payload46 to ptr, !dbg !255
  %a.ptr52 = inttoptr i64 %body47 to ptr, !dbg !255
  %a.ptr53 = inttoptr i64 %new_esc48 to ptr, !dbg !255
  %a.ptr54 = inttoptr i64 %new_pts49 to ptr, !dbg !255
  %call55 = call i64 @propagate_from_op(ptr %a.ptr51, i64 %call2, ptr %a.ptr52, ptr %a.ptr53, ptr %a.ptr54, i64 %num_locals50), !dbg !255
  %r = alloca i64, align 8, !dbg !255
  store i64 %call55, ptr %r, align 8, !dbg !255
    #dbg_declare(ptr %r, !227, !DIExpression(), !256)
  %s.ptr = inttoptr i64 %call55 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !257
  %new_escape = load i64, ptr %field, align 8, !dbg !257
  store i64 %new_escape, ptr %new_esc, align 8, !dbg !257
  %s.ptr56 = inttoptr i64 %call55 to ptr, !dbg !258
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !258
  %new_points_to = load i64, ptr %field57, align 8, !dbg !258
  store i64 %new_points_to, ptr %new_pts, align 8, !dbg !258
  %s.ptr58 = inttoptr i64 %call55 to ptr, !dbg !259
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !259
  %esc_changed60 = load i64, ptr %field59, align 8, !dbg !259
  store i64 %esc_changed60, ptr %esc_changed, align 8, !dbg !259
  %pts_changed61 = load i64, ptr %pts_changed, align 8, !dbg !260
  %s.ptr62 = inttoptr i64 %call55 to ptr, !dbg !260
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !260
  %pts_changed64 = load i64, ptr %field63, align 8, !dbg !260
  %or = or i64 %pts_changed61, %pts_changed64, !dbg !260
  store i64 %or, ptr %pts_changed, align 8, !dbg !260
  store i64 %or, ptr %match.res, align 8, !dbg !260
  br label %match.end, !dbg !260

match.next43:                                     ; preds = %match.next
  %ctor.ptr66 = call ptr @MirRVal.Cast(), !dbg !260
  %ctag.ptr67 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr66, i32 0, i32 0, !dbg !260
  %ctag.i868 = load i8, ptr %ctag.ptr67, align 1, !dbg !260
  %ctag69 = zext i8 %ctag.i868 to i64, !dbg !260
  %match.cmp70 = icmp eq i64 %tag, %ctag69, !dbg !260
  br i1 %match.cmp70, label %match.arm65, label %match.next71, !dbg !260

match.arm65:                                      ; preds = %match.next43
  %subj.ptr272 = inttoptr i64 %fget to ptr, !dbg !260
  %pay.ptr73 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr272, i32 0, i32 1, !dbg !260
  %payload74 = load i64, ptr %pay.ptr73, align 8, !dbg !260
  %xm.ptr75 = inttoptr i64 %payload74 to ptr, !dbg !261
  %fget76 = call i64 @CastMirRVal.__field_get_operand(ptr %xm.ptr75), !dbg !261
  %body77 = load i64, ptr %body, align 8, !dbg !261
  %new_esc78 = load i64, ptr %new_esc, align 8, !dbg !261
  %new_pts79 = load i64, ptr %new_pts, align 8, !dbg !261
  %num_locals80 = load i64, ptr %num_locals, align 8, !dbg !261
  %a.ptr81 = inttoptr i64 %fget76 to ptr, !dbg !261
  %a.ptr82 = inttoptr i64 %body77 to ptr, !dbg !261
  %a.ptr83 = inttoptr i64 %new_esc78 to ptr, !dbg !261
  %a.ptr84 = inttoptr i64 %new_pts79 to ptr, !dbg !261
  %call85 = call i64 @propagate_from_op(ptr %a.ptr81, i64 %call2, ptr %a.ptr82, ptr %a.ptr83, ptr %a.ptr84, i64 %num_locals80), !dbg !261
  %r86 = alloca i64, align 8, !dbg !261
  store i64 %call85, ptr %r86, align 8, !dbg !261
    #dbg_declare(ptr %r86, !228, !DIExpression(), !262)
  %s.ptr87 = inttoptr i64 %call85 to ptr, !dbg !263
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !263
  %new_escape89 = load i64, ptr %field88, align 8, !dbg !263
  store i64 %new_escape89, ptr %new_esc, align 8, !dbg !263
  %s.ptr90 = inttoptr i64 %call85 to ptr, !dbg !264
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !264
  %new_points_to92 = load i64, ptr %field91, align 8, !dbg !264
  store i64 %new_points_to92, ptr %new_pts, align 8, !dbg !264
  %s.ptr93 = inttoptr i64 %call85 to ptr, !dbg !265
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !265
  %esc_changed95 = load i64, ptr %field94, align 8, !dbg !265
  store i64 %esc_changed95, ptr %esc_changed, align 8, !dbg !265
  %pts_changed96 = load i64, ptr %pts_changed, align 8, !dbg !266
  %s.ptr97 = inttoptr i64 %call85 to ptr, !dbg !266
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 3, !dbg !266
  %pts_changed99 = load i64, ptr %field98, align 8, !dbg !266
  %or100 = or i64 %pts_changed96, %pts_changed99, !dbg !266
  store i64 %or100, ptr %pts_changed, align 8, !dbg !266
  store i64 %or100, ptr %match.res, align 8, !dbg !266
  br label %match.end, !dbg !266

match.next71:                                     ; preds = %match.next43
  %ctor.ptr102 = call ptr @MirRVal.Aggregate(), !dbg !266
  %ctag.ptr103 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr102, i32 0, i32 0, !dbg !266
  %ctag.i8104 = load i8, ptr %ctag.ptr103, align 1, !dbg !266
  %ctag105 = zext i8 %ctag.i8104 to i64, !dbg !266
  %match.cmp106 = icmp eq i64 %tag, %ctag105, !dbg !266
  br i1 %match.cmp106, label %match.arm101, label %match.next107, !dbg !266

match.arm101:                                     ; preds = %match.next71
  %subj.ptr2108 = inttoptr i64 %fget to ptr, !dbg !266
  %pay.ptr109 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2108, i32 0, i32 1, !dbg !266
  %payload110 = load i64, ptr %pay.ptr109, align 8, !dbg !266
  %xm.ptr111 = inttoptr i64 %payload110 to ptr, !dbg !267
  %fget112 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr111), !dbg !267
  %call113 = call i64 @List.len(i64 %fget112), !dbg !267
  %oi = alloca i64, align 8, !dbg !267
  store i64 0, ptr %oi, align 8, !dbg !267
  br label %for.cond, !dbg !267

match.next107:                                    ; preds = %match.next71
  %ctor.ptr151 = call ptr @MirRVal.BinaryOp(), !dbg !244
  %ctag.ptr152 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr151, i32 0, i32 0, !dbg !244
  %ctag.i8153 = load i8, ptr %ctag.ptr152, align 1, !dbg !244
  %ctag154 = zext i8 %ctag.i8153 to i64, !dbg !244
  %match.cmp155 = icmp eq i64 %tag, %ctag154, !dbg !244
  br i1 %match.cmp155, label %match.arm150, label %match.next156, !dbg !244

for.cond:                                         ; preds = %for.inc, %match.arm101
  %i = load i64, ptr %oi, align 8, !dbg !267
  %cmp = icmp slt i64 %i, %call113, !dbg !267
  br i1 %cmp, label %for.body, label %for.end, !dbg !267

for.body:                                         ; preds = %for.cond
  %xm.ptr114 = inttoptr i64 %payload110 to ptr, !dbg !268
  %fget115 = call i64 @AggregateMirRVal.__field_get_operands(ptr %xm.ptr114), !dbg !268
  %oi116 = load i64, ptr %oi, align 8, !dbg !268
  %idx117 = call i64 @List.__index(i64 %fget115, i64 %oi116), !dbg !268
  %op = alloca i64, align 8, !dbg !268
  store i64 %idx117, ptr %op, align 8, !dbg !268
    #dbg_declare(ptr %op, !229, !DIExpression(), !269)
  %body118 = load i64, ptr %body, align 8, !dbg !270
  %new_esc119 = load i64, ptr %new_esc, align 8, !dbg !270
  %new_pts120 = load i64, ptr %new_pts, align 8, !dbg !270
  %num_locals121 = load i64, ptr %num_locals, align 8, !dbg !270
  %a.ptr122 = inttoptr i64 %idx117 to ptr, !dbg !270
  %a.ptr123 = inttoptr i64 %body118 to ptr, !dbg !270
  %a.ptr124 = inttoptr i64 %new_esc119 to ptr, !dbg !270
  %a.ptr125 = inttoptr i64 %new_pts120 to ptr, !dbg !270
  %call126 = call i64 @propagate_from_op(ptr %a.ptr122, i64 %call2, ptr %a.ptr123, ptr %a.ptr124, ptr %a.ptr125, i64 %num_locals121), !dbg !270
  %r127 = alloca i64, align 8, !dbg !270
  store i64 %call126, ptr %r127, align 8, !dbg !270
    #dbg_declare(ptr %r127, !230, !DIExpression(), !271)
  %s.ptr128 = inttoptr i64 %call126 to ptr, !dbg !272
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 0, !dbg !272
  %new_escape130 = load i64, ptr %field129, align 8, !dbg !272
  store i64 %new_escape130, ptr %new_esc, align 8, !dbg !272
  %s.ptr131 = inttoptr i64 %call126 to ptr, !dbg !273
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 1, !dbg !273
  %new_points_to133 = load i64, ptr %field132, align 8, !dbg !273
  store i64 %new_points_to133, ptr %new_pts, align 8, !dbg !273
  %s.ptr134 = inttoptr i64 %call126 to ptr, !dbg !273
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !273
  %esc_changed136 = load i64, ptr %field135, align 8, !dbg !273
  %cond137 = trunc i64 %esc_changed136 to i1, !dbg !273
  br i1 %cond137, label %then138, label %else139, !dbg !273

for.inc:                                          ; preds = %merge148
  %i.cur = load i64, ptr %oi, align 8, !dbg !244
  %i.next = add i64 %i.cur, 1, !dbg !244
  store i64 %i.next, ptr %oi, align 8, !dbg !244
  br label %for.cond, !dbg !244

for.end:                                          ; preds = %for.cond
  br label %match.end, !dbg !244

then138:                                          ; preds = %for.body
  store i64 1, ptr %esc_changed, align 8, !dbg !274
  br label %merge140, !dbg !274

else139:                                          ; preds = %for.body
  br label %merge140, !dbg !274

merge140:                                         ; preds = %else139, %then138
  %ifval141 = phi i64 [ 1, %then138 ], [ 0, %else139 ], !dbg !274
  %s.ptr142 = inttoptr i64 %call126 to ptr, !dbg !274
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 3, !dbg !274
  %pts_changed144 = load i64, ptr %field143, align 8, !dbg !274
  %cond145 = trunc i64 %pts_changed144 to i1, !dbg !274
  br i1 %cond145, label %then146, label %else147, !dbg !274

then146:                                          ; preds = %merge140
  store i64 1, ptr %pts_changed, align 8, !dbg !244
  br label %merge148, !dbg !244

else147:                                          ; preds = %merge140
  br label %merge148, !dbg !244

merge148:                                         ; preds = %else147, %then146
  %ifval149 = phi i64 [ 1, %then146 ], [ 0, %else147 ], !dbg !244
  br label %for.inc, !dbg !244

match.arm150:                                     ; preds = %match.next107
  %subj.ptr2157 = inttoptr i64 %fget to ptr, !dbg !244
  %pay.ptr158 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2157, i32 0, i32 1, !dbg !244
  %payload159 = load i64, ptr %pay.ptr158, align 8, !dbg !244
  br label %match.end, !dbg !244

match.next156:                                    ; preds = %match.next107
  %ctor.ptr161 = call ptr @MirRVal.UnaryOp(), !dbg !244
  %ctag.ptr162 = getelementptr inbounds nuw %MirRVal, ptr %ctor.ptr161, i32 0, i32 0, !dbg !244
  %ctag.i8163 = load i8, ptr %ctag.ptr162, align 1, !dbg !244
  %ctag164 = zext i8 %ctag.i8163 to i64, !dbg !244
  %match.cmp165 = icmp eq i64 %tag, %ctag164, !dbg !244
  br i1 %match.cmp165, label %match.arm160, label %match.end, !dbg !244

match.arm160:                                     ; preds = %match.next156
  %subj.ptr2166 = inttoptr i64 %fget to ptr, !dbg !244
  %pay.ptr167 = getelementptr inbounds nuw %MirRVal, ptr %subj.ptr2166, i32 0, i32 1, !dbg !244
  %payload168 = load i64, ptr %pay.ptr167, align 8, !dbg !244
  br label %match.end, !dbg !244

then172:                                          ; preds = %match.end
  %new_esc175 = load i64, ptr %new_esc, align 8, !dbg !275
  %new_pts176 = load i64, ptr %new_pts, align 8, !dbg !275
  %num_locals177 = load i64, ptr %num_locals, align 8, !dbg !275
  %a.ptr178 = inttoptr i64 %new_esc175 to ptr, !dbg !275
  %a.ptr179 = inttoptr i64 %new_pts176 to ptr, !dbg !275
  %call180 = call i64 @propagate_escape_to_pointees(i64 %call2, i64 %idx170, ptr %a.ptr178, ptr %a.ptr179, i64 %num_locals177), !dbg !275
  %r181 = alloca i64, align 8, !dbg !275
  store i64 %call180, ptr %r181, align 8, !dbg !275
    #dbg_declare(ptr %r181, !232, !DIExpression(), !276)
  %xm.ptr182 = inttoptr i64 %call180 to ptr, !dbg !275
  %fget183 = call i64 @PropResult.__field_get_changed(ptr %xm.ptr182), !dbg !275
  %cond184 = trunc i64 %fget183 to i1, !dbg !275
  br i1 %cond184, label %then185, label %else186, !dbg !275

else173:                                          ; preds = %match.end
  br label %merge174, !dbg !277

merge174:                                         ; preds = %else173, %merge187
  %ifval191 = phi i64 [ %ifval190, %merge187 ], [ 0, %else173 ], !dbg !277
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !278
  %new_esc192 = load i64, ptr %new_esc, align 8, !dbg !278
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !278
  store i64 %new_esc192, ptr %field193, align 8, !dbg !278
  %new_pts194 = load i64, ptr %new_pts, align 8, !dbg !278
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !278
  store i64 %new_pts194, ptr %field195, align 8, !dbg !278
  %esc_changed196 = load i64, ptr %esc_changed, align 8, !dbg !278
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !278
  store i64 %esc_changed196, ptr %field197, align 8, !dbg !278
  %pts_changed198 = load i64, ptr %pts_changed, align 8, !dbg !278
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !278
  store i64 %pts_changed198, ptr %field199, align 8, !dbg !278
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !278
  ret i64 %struct.i64, !dbg !278

then185:                                          ; preds = %then172
  %xm.ptr188 = inttoptr i64 %call180 to ptr, !dbg !279
  %fget189 = call i64 @PropResult.__field_get_result(ptr %xm.ptr188), !dbg !279
  store i64 %fget189, ptr %new_esc, align 8, !dbg !279
  store i64 1, ptr %esc_changed, align 8, !dbg !277
  br label %merge187, !dbg !277

else186:                                          ; preds = %then172
  br label %merge187, !dbg !277

merge187:                                         ; preds = %else186, %then185
  %ifval190 = phi i64 [ 1, %then185 ], [ 0, %else186 ], !dbg !277
  br label %merge174, !dbg !277
}

declare ptr @MirInstr.Call(i64)

define internal i64 @process_call(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !280 {
entry:
  %call = alloca ptr, align 8, !dbg !278
  store ptr %0, ptr %call, align 8, !dbg !278
  %body = alloca ptr, align 8, !dbg !278
  store ptr %1, ptr %body, align 8, !dbg !278
  %escape_of = alloca ptr, align 8, !dbg !278
  store ptr %2, ptr %escape_of, align 8, !dbg !278
  %points_to = alloca ptr, align 8, !dbg !278
  store ptr %3, ptr %points_to, align 8, !dbg !278
  %num_locals = alloca i64, align 8, !dbg !278
  store i64 %4, ptr %num_locals, align 8, !dbg !278
  %new_esc = alloca i64, align 8, !dbg !289
  %escape_of1 = load i64, ptr %escape_of, align 8, !dbg !289
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !289
  %a.ptr = inttoptr i64 %escape_of1 to ptr, !dbg !289
  %call3 = call ptr @copy_u64_list(ptr %a.ptr, i64 %num_locals2), !dbg !289
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !289
  store i64 %r.nat, ptr %new_esc, align 8, !dbg !289
    #dbg_declare(ptr %new_esc, !282, !DIExpression(), !290)
  %esc_changed = alloca i64, align 8, !dbg !291
  store i64 0, ptr %esc_changed, align 8, !dbg !291
    #dbg_declare(ptr %esc_changed, !283, !DIExpression(), !292)
  %call4 = load i64, ptr %call, align 8, !dbg !293
  %xm.ptr = inttoptr i64 %call4 to ptr, !dbg !293
  %fget = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr), !dbg !293
  %call5 = call i64 @List.len(i64 %fget), !dbg !293
  %ai = alloca i64, align 8, !dbg !293
  store i64 0, ptr %ai, align 8, !dbg !293
  br label %for.cond, !dbg !293

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !293
  %cmp = icmp slt i64 %i, %call5, !dbg !293
  br i1 %cmp, label %for.body, label %for.end, !dbg !293

for.body:                                         ; preds = %for.cond
  %call6 = load i64, ptr %call, align 8, !dbg !294
  %xm.ptr7 = inttoptr i64 %call6 to ptr, !dbg !294
  %fget8 = call i64 @CallMirInstr.__field_get_args(ptr %xm.ptr7), !dbg !294
  %ai9 = load i64, ptr %ai, align 8, !dbg !294
  %idx = call i64 @List.__index(i64 %fget8, i64 %ai9), !dbg !294
  %arg = alloca i64, align 8, !dbg !294
  store i64 %idx, ptr %arg, align 8, !dbg !294
    #dbg_declare(ptr %arg, !284, !DIExpression(), !295)
  %match.res = alloca i64, align 8, !dbg !294
  store i64 0, ptr %match.res, align 8, !dbg !294
  %is.null = icmp eq i64 %idx, 0, !dbg !294
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !294

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %ai, align 8, !dbg !296
  %i.next = add i64 %i.cur, 1, !dbg !296
  store i64 %i.next, ptr %ai, align 8, !dbg !296
  br label %for.cond, !dbg !296

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !297
  %new_esc48 = load i64, ptr %new_esc, align 8, !dbg !297
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !297
  store i64 %new_esc48, ptr %field, align 8, !dbg !297
  %points_to49 = load i64, ptr %points_to, align 8, !dbg !297
  %num_locals50 = load i64, ptr %num_locals, align 8, !dbg !297
  %a.ptr51 = inttoptr i64 %points_to49 to ptr, !dbg !297
  %call52 = call ptr @copy_u64_list(ptr %a.ptr51, i64 %num_locals50), !dbg !297
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !297
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !297
  store i64 %r.nat53, ptr %field54, align 8, !dbg !297
  %esc_changed55 = load i64, ptr %esc_changed, align 8, !dbg !297
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !297
  store i64 %esc_changed55, ptr %field56, align 8, !dbg !297
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !297
  store i64 0, ptr %field57, align 8, !dbg !297
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !297
  ret i64 %struct.i64, !dbg !297

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !294
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !294
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !294
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !294
  br label %tag.done, !dbg !294

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !294
  br label %tag.done, !dbg !294

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !294
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !294
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !294
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !294
  %ctag = zext i8 %ctag.i8 to i64, !dbg !294
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !294
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !294

match.end:                                        ; preds = %match.arm39, %match.next, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !296
  br label %for.inc, !dbg !296

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !294
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !294
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !294
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !298
  %fget11 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr10), !dbg !298
  %lid = alloca i64, align 8, !dbg !298
  store i64 %fget11, ptr %lid, align 8, !dbg !298
    #dbg_declare(ptr %lid, !285, !DIExpression(), !299)
  %num_locals12 = load i64, ptr %num_locals, align 8, !dbg !298
  %lt = icmp slt i64 %fget11, %num_locals12, !dbg !298
  %lt.i64 = zext i1 %lt to i64, !dbg !298
  %cond = trunc i64 %lt.i64 to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

match.next:                                       ; preds = %tag.done
  %ctor.ptr40 = call ptr @MirOp.Constant(), !dbg !296
  %ctag.ptr41 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr40, i32 0, i32 0, !dbg !296
  %ctag.i842 = load i8, ptr %ctag.ptr41, align 1, !dbg !296
  %ctag43 = zext i8 %ctag.i842 to i64, !dbg !296
  %match.cmp44 = icmp eq i64 %tag, %ctag43, !dbg !296
  br i1 %match.cmp44, label %match.arm39, label %match.end, !dbg !296

then:                                             ; preds = %match.arm
  %new_esc13 = load i64, ptr %new_esc, align 8, !dbg !300
  %idx14 = call i64 @List.__index(i64 %new_esc13, i64 %fget11), !dbg !300
  %old = alloca i64, align 8, !dbg !300
  store i64 %idx14, ptr %old, align 8, !dbg !300
    #dbg_declare(ptr %old, !286, !DIExpression(), !301)
  %call15 = call i64 @escape_join(i64 %idx14, i64 1), !dbg !302
  %joined = alloca i64, align 8, !dbg !302
  store i64 %call15, ptr %joined, align 8, !dbg !302
    #dbg_declare(ptr %joined, !287, !DIExpression(), !303)
  %ne = icmp ne i64 %call15, %idx14, !dbg !302
  %ne.i64 = zext i1 %ne to i64, !dbg !302
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !302
  br i1 %cond16, label %then17, label %else18, !dbg !302

else:                                             ; preds = %match.arm
  br label %merge, !dbg !296

merge:                                            ; preds = %else, %merge34
  %ifval38 = phi i64 [ %ifval37, %merge34 ], [ 0, %else ], !dbg !296
  store i64 %ifval38, ptr %match.res, align 8, !dbg !296
  br label %match.end, !dbg !296

then17:                                           ; preds = %then
  %new_esc20 = load i64, ptr %new_esc, align 8, !dbg !304
  %num_locals21 = load i64, ptr %num_locals, align 8, !dbg !304
  %call22 = call i64 @set_u64(i64 %new_esc20, i64 %fget11, i64 %call15, i64 %num_locals21), !dbg !304
  store i64 %call22, ptr %new_esc, align 8, !dbg !304
  store i64 1, ptr %esc_changed, align 8, !dbg !305
  br label %merge19, !dbg !305

else18:                                           ; preds = %then
  br label %merge19, !dbg !305

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !305
  %new_esc23 = load i64, ptr %new_esc, align 8, !dbg !306
  %points_to24 = load i64, ptr %points_to, align 8, !dbg !306
  %num_locals25 = load i64, ptr %num_locals, align 8, !dbg !306
  %a.ptr26 = inttoptr i64 %new_esc23 to ptr, !dbg !306
  %a.ptr27 = inttoptr i64 %points_to24 to ptr, !dbg !306
  %call28 = call i64 @propagate_escape_to_pointees(i64 %fget11, i64 1, ptr %a.ptr26, ptr %a.ptr27, i64 %num_locals25), !dbg !306
  %r = alloca i64, align 8, !dbg !306
  store i64 %call28, ptr %r, align 8, !dbg !306
    #dbg_declare(ptr %r, !288, !DIExpression(), !307)
  %xm.ptr29 = inttoptr i64 %call28 to ptr, !dbg !306
  %fget30 = call i64 @PropResult.__field_get_changed(ptr %xm.ptr29), !dbg !306
  %cond31 = trunc i64 %fget30 to i1, !dbg !306
  br i1 %cond31, label %then32, label %else33, !dbg !306

then32:                                           ; preds = %merge19
  %xm.ptr35 = inttoptr i64 %call28 to ptr, !dbg !308
  %fget36 = call i64 @PropResult.__field_get_result(ptr %xm.ptr35), !dbg !308
  store i64 %fget36, ptr %new_esc, align 8, !dbg !308
  store i64 1, ptr %esc_changed, align 8, !dbg !296
  br label %merge34, !dbg !296

else33:                                           ; preds = %merge19
  br label %merge34, !dbg !296

merge34:                                          ; preds = %else33, %then32
  %ifval37 = phi i64 [ 1, %then32 ], [ 0, %else33 ], !dbg !296
  br label %merge, !dbg !296

match.arm39:                                      ; preds = %match.next
  %subj.ptr245 = inttoptr i64 %idx to ptr, !dbg !296
  %pay.ptr46 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr245, i32 0, i32 1, !dbg !296
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !296
  br label %match.end, !dbg !296
}

declare ptr @MirInstr.Phi(i64)

define internal i64 @process_phi(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !170 {
entry:
  %phi = alloca ptr, align 8, !dbg !297
  store ptr %0, ptr %phi, align 8, !dbg !297
  %body = alloca ptr, align 8, !dbg !297
  store ptr %1, ptr %body, align 8, !dbg !297
  %escape_of = alloca ptr, align 8, !dbg !297
  store ptr %2, ptr %escape_of, align 8, !dbg !297
  %points_to = alloca ptr, align 8, !dbg !297
  store ptr %3, ptr %points_to, align 8, !dbg !297
  %num_locals = alloca i64, align 8, !dbg !297
  store i64 %4, ptr %num_locals, align 8, !dbg !297
  %phi1 = load i64, ptr %phi, align 8, !dbg !309
  %call = call i64 @PhiMirInstr.__field_get_dest(i64 %phi1), !dbg !309
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !309
  %dest_lid = alloca i64, align 8, !dbg !309
  store i64 %call2, ptr %dest_lid, align 8, !dbg !309
    #dbg_declare(ptr %dest_lid, !172, !DIExpression(), !310)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !309
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !309
  %ge.i64 = zext i1 %ge to i64, !dbg !309
  %cond = trunc i64 %ge.i64 to i1, !dbg !309
  br i1 %cond, label %then, label %else, !dbg !309

then:                                             ; preds = %entry
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !311
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !311
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !311
  %a.ptr = inttoptr i64 %escape_of4 to ptr, !dbg !311
  %a.ptr7 = inttoptr i64 %points_to5 to ptr, !dbg !311
  %call8 = call ptr @no_change(ptr %a.ptr, ptr %a.ptr7, i64 %num_locals6), !dbg !311
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !311
  ret i64 %r.nat, !dbg !311

else:                                             ; preds = %entry
  br label %merge, !dbg !311

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !312
  %escape_of9 = load i64, ptr %escape_of, align 8, !dbg !312
  %num_locals10 = load i64, ptr %num_locals, align 8, !dbg !312
  %a.ptr11 = inttoptr i64 %escape_of9 to ptr, !dbg !312
  %call12 = call ptr @copy_u64_list(ptr %a.ptr11, i64 %num_locals10), !dbg !312
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !312
  store i64 %r.nat13, ptr %new_esc, align 8, !dbg !312
    #dbg_declare(ptr %new_esc, !173, !DIExpression(), !313)
  %new_pts = alloca i64, align 8, !dbg !314
  %points_to14 = load i64, ptr %points_to, align 8, !dbg !314
  %num_locals15 = load i64, ptr %num_locals, align 8, !dbg !314
  %a.ptr16 = inttoptr i64 %points_to14 to ptr, !dbg !314
  %call17 = call ptr @copy_u64_list(ptr %a.ptr16, i64 %num_locals15), !dbg !314
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !314
  store i64 %r.nat18, ptr %new_pts, align 8, !dbg !314
    #dbg_declare(ptr %new_pts, !174, !DIExpression(), !315)
  %esc_changed = alloca i64, align 8, !dbg !316
  store i64 0, ptr %esc_changed, align 8, !dbg !316
    #dbg_declare(ptr %esc_changed, !175, !DIExpression(), !317)
  %pts_changed = alloca i64, align 8, !dbg !318
  store i64 0, ptr %pts_changed, align 8, !dbg !318
    #dbg_declare(ptr %pts_changed, !176, !DIExpression(), !319)
  %phi19 = load i64, ptr %phi, align 8, !dbg !320
  %xm.ptr = inttoptr i64 %phi19 to ptr, !dbg !320
  %fget = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr), !dbg !320
  %call20 = call i64 @List.len(i64 %fget), !dbg !320
  %si = alloca i64, align 8, !dbg !320
  store i64 0, ptr %si, align 8, !dbg !320
  br label %for.cond, !dbg !320

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %si, align 8, !dbg !320
  %cmp = icmp slt i64 %i, %call20, !dbg !320
  br i1 %cmp, label %for.body, label %for.end, !dbg !320

for.body:                                         ; preds = %for.cond
  %phi21 = load i64, ptr %phi, align 8, !dbg !321
  %xm.ptr22 = inttoptr i64 %phi21 to ptr, !dbg !321
  %fget23 = call i64 @PhiMirInstr.__field_get_sources(ptr %xm.ptr22), !dbg !321
  %si24 = load i64, ptr %si, align 8, !dbg !321
  %idx = call i64 @List.__index(i64 %fget23, i64 %si24), !dbg !321
  %src = alloca i64, align 8, !dbg !321
  store i64 %idx, ptr %src, align 8, !dbg !321
    #dbg_declare(ptr %src, !177, !DIExpression(), !322)
  %call25 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx), !dbg !321
  %match.res = alloca i64, align 8, !dbg !321
  store i64 0, ptr %match.res, align 8, !dbg !321
  %is.null = icmp eq i64 %call25, 0, !dbg !321
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !321

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %si, align 8, !dbg !323
  %i.next = add i64 %i.cur, 1, !dbg !323
  store i64 %i.next, ptr %si, align 8, !dbg !323
  br label %for.cond, !dbg !323

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %new_esc69 = load i64, ptr %new_esc, align 8, !dbg !169
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !169
  store i64 %new_esc69, ptr %field, align 8, !dbg !169
  %new_pts70 = load i64, ptr %new_pts, align 8, !dbg !169
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !169
  store i64 %new_pts70, ptr %field71, align 8, !dbg !169
  %esc_changed72 = load i64, ptr %esc_changed, align 8, !dbg !169
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !169
  store i64 %esc_changed72, ptr %field73, align 8, !dbg !169
  %pts_changed74 = load i64, ptr %pts_changed, align 8, !dbg !169
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !169
  store i64 %pts_changed74, ptr %field75, align 8, !dbg !169
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !169
  ret i64 %struct.i64, !dbg !169

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %call25 to ptr, !dbg !321
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !321
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !321
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !321
  br label %tag.done, !dbg !321

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %call25, 255, !dbg !321
  br label %tag.done, !dbg !321

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !321
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !321
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !321
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !321
  %ctag = zext i8 %ctag.i8 to i64, !dbg !321
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !321
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !321

match.end:                                        ; preds = %match.arm60, %match.next, %merge32
  %match.val = load i64, ptr %match.res, align 8, !dbg !323
  br label %for.inc, !dbg !323

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call25 to ptr, !dbg !321
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !321
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !321
  %xm.ptr26 = inttoptr i64 %payload to ptr, !dbg !324
  %fget27 = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr26), !dbg !324
  %src_lid = alloca i64, align 8, !dbg !324
  store i64 %fget27, ptr %src_lid, align 8, !dbg !324
    #dbg_declare(ptr %src_lid, !178, !DIExpression(), !325)
  %num_locals28 = load i64, ptr %num_locals, align 8, !dbg !324
  %lt = icmp slt i64 %fget27, %num_locals28, !dbg !324
  %lt.i64 = zext i1 %lt to i64, !dbg !324
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !324
  br i1 %cond29, label %then30, label %else31, !dbg !324

match.next:                                       ; preds = %tag.done
  %ctor.ptr61 = call ptr @MirOp.Constant(), !dbg !323
  %ctag.ptr62 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr61, i32 0, i32 0, !dbg !323
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !323
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !323
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !323
  br i1 %match.cmp65, label %match.arm60, label %match.end, !dbg !323

then30:                                           ; preds = %match.arm
  %new_pts33 = load i64, ptr %new_pts, align 8, !dbg !326
  %idx34 = call i64 @List.__index(i64 %new_pts33, i64 %call2), !dbg !326
  %old_pts = alloca i64, align 8, !dbg !326
  store i64 %idx34, ptr %old_pts, align 8, !dbg !326
    #dbg_declare(ptr %old_pts, !179, !DIExpression(), !327)
  %new_pts35 = load i64, ptr %new_pts, align 8, !dbg !328
  %idx36 = call i64 @List.__index(i64 %new_pts35, i64 %fget27), !dbg !328
  %src_pts = alloca i64, align 8, !dbg !328
  store i64 %idx36, ptr %src_pts, align 8, !dbg !328
    #dbg_declare(ptr %src_pts, !180, !DIExpression(), !329)
  %or = or i64 %idx34, %idx36, !dbg !330
  %merged = alloca i64, align 8, !dbg !330
  store i64 %or, ptr %merged, align 8, !dbg !330
    #dbg_declare(ptr %merged, !181, !DIExpression(), !331)
  %ne = icmp ne i64 %or, %idx34, !dbg !330
  %ne.i64 = zext i1 %ne to i64, !dbg !330
  %cond37 = trunc i64 %ne.i64 to i1, !dbg !330
  br i1 %cond37, label %then38, label %else39, !dbg !330

else31:                                           ; preds = %match.arm
  br label %merge32, !dbg !323

merge32:                                          ; preds = %else31, %merge54
  %ifval59 = phi i64 [ %ifval58, %merge54 ], [ 0, %else31 ], !dbg !323
  store i64 %ifval59, ptr %match.res, align 8, !dbg !323
  br label %match.end, !dbg !323

then38:                                           ; preds = %then30
  %new_pts41 = load i64, ptr %new_pts, align 8, !dbg !332
  %num_locals42 = load i64, ptr %num_locals, align 8, !dbg !332
  %call43 = call i64 @set_u64(i64 %new_pts41, i64 %call2, i64 %or, i64 %num_locals42), !dbg !332
  store i64 %call43, ptr %new_pts, align 8, !dbg !332
  store i64 1, ptr %pts_changed, align 8, !dbg !333
  br label %merge40, !dbg !333

else39:                                           ; preds = %then30
  br label %merge40, !dbg !333

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ 1, %then38 ], [ 0, %else39 ], !dbg !333
  %new_esc44 = load i64, ptr %new_esc, align 8, !dbg !334
  %idx45 = call i64 @List.__index(i64 %new_esc44, i64 %call2), !dbg !334
  %old_esc = alloca i64, align 8, !dbg !334
  store i64 %idx45, ptr %old_esc, align 8, !dbg !334
    #dbg_declare(ptr %old_esc, !182, !DIExpression(), !335)
  %new_esc46 = load i64, ptr %new_esc, align 8, !dbg !336
  %idx47 = call i64 @List.__index(i64 %new_esc46, i64 %fget27), !dbg !336
  %src_esc = alloca i64, align 8, !dbg !336
  store i64 %idx47, ptr %src_esc, align 8, !dbg !336
    #dbg_declare(ptr %src_esc, !183, !DIExpression(), !337)
  %call48 = call i64 @escape_join(i64 %idx45, i64 %idx47), !dbg !338
  %joined = alloca i64, align 8, !dbg !338
  store i64 %call48, ptr %joined, align 8, !dbg !338
    #dbg_declare(ptr %joined, !184, !DIExpression(), !339)
  %ne49 = icmp ne i64 %call48, %idx45, !dbg !338
  %ne.i6450 = zext i1 %ne49 to i64, !dbg !338
  %cond51 = trunc i64 %ne.i6450 to i1, !dbg !338
  br i1 %cond51, label %then52, label %else53, !dbg !338

then52:                                           ; preds = %merge40
  %new_esc55 = load i64, ptr %new_esc, align 8, !dbg !340
  %num_locals56 = load i64, ptr %num_locals, align 8, !dbg !340
  %call57 = call i64 @set_u64(i64 %new_esc55, i64 %call2, i64 %call48, i64 %num_locals56), !dbg !340
  store i64 %call57, ptr %new_esc, align 8, !dbg !340
  store i64 1, ptr %esc_changed, align 8, !dbg !323
  br label %merge54, !dbg !323

else53:                                           ; preds = %merge40
  br label %merge54, !dbg !323

merge54:                                          ; preds = %else53, %then52
  %ifval58 = phi i64 [ 1, %then52 ], [ 0, %else53 ], !dbg !323
  br label %merge32, !dbg !323

match.arm60:                                      ; preds = %match.next
  %subj.ptr266 = inttoptr i64 %call25 to ptr, !dbg !323
  %pay.ptr67 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr266, i32 0, i32 1, !dbg !323
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !323
  br label %match.end, !dbg !323
}

declare ptr @MirInstr.Drop(i64)

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare i64 @AssignMirInstr.__field_get_value(i64)

declare ptr @MirRVal.Ref(i64)

declare i64 @RefMirRVal.__field_get_place(i64)

declare ptr @MirRVal.Use(i64)

define internal i64 @propagate_from_op(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4, i64 %5) !dbg !341 {
entry:
  %op = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %op, align 8, !dbg !186
  %dest_lid = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %dest_lid, align 8, !dbg !186
  %body = alloca ptr, align 8, !dbg !186
  store ptr %2, ptr %body, align 8, !dbg !186
  %escape_of = alloca ptr, align 8, !dbg !186
  store ptr %3, ptr %escape_of, align 8, !dbg !186
  %points_to = alloca ptr, align 8, !dbg !186
  store ptr %4, ptr %points_to, align 8, !dbg !186
  %num_locals = alloca i64, align 8, !dbg !186
  store i64 %5, ptr %num_locals, align 8, !dbg !186
  %op1 = load ptr, ptr %op, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !186
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %is.null = icmp eq i64 %v.i64, 0, !dbg !186
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !186

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %tag.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !186
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !186
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !186
  br label %tag.done, !dbg !186

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !186
  br label %tag.done, !dbg !186

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !186
  %ctor.ptr = call ptr @MirOp.Place(), !dbg !186
  %ctag.ptr = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr, i32 0, i32 0, !dbg !186
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !186
  %ctag = zext i8 %ctag.i8 to i64, !dbg !186
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !354
  %escape_of69 = load i64, ptr %escape_of, align 8, !dbg !355
  %points_to70 = load i64, ptr %points_to, align 8, !dbg !355
  %num_locals71 = load i64, ptr %num_locals, align 8, !dbg !355
  %a.ptr72 = inttoptr i64 %escape_of69 to ptr, !dbg !355
  %a.ptr73 = inttoptr i64 %points_to70 to ptr, !dbg !355
  %call74 = call ptr @no_change(ptr %a.ptr72, ptr %a.ptr73, i64 %num_locals71), !dbg !355
  %r.nat75 = ptrtoint ptr %call74 to i64, !dbg !355
  ret i64 %r.nat75, !dbg !355

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !186
  %pay.ptr = getelementptr inbounds nuw %MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !186
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !186
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !356
  %fget = call i64 @PlaceMirOp.__field_get_local_id(ptr %xm.ptr), !dbg !356
  %src_lid = alloca i64, align 8, !dbg !356
  store i64 %fget, ptr %src_lid, align 8, !dbg !356
    #dbg_declare(ptr %src_lid, !343, !DIExpression(), !357)
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !356
  %ge = icmp sge i64 %fget, %num_locals2, !dbg !356
  %ge.i64 = zext i1 %ge to i64, !dbg !356
  %cond = trunc i64 %ge.i64 to i1, !dbg !356
  br i1 %cond, label %then, label %else, !dbg !356

match.next:                                       ; preds = %tag.done
  %ctor.ptr54 = call ptr @MirOp.Constant(), !dbg !358
  %ctag.ptr55 = getelementptr inbounds nuw %MirOp, ptr %ctor.ptr54, i32 0, i32 0, !dbg !358
  %ctag.i856 = load i8, ptr %ctag.ptr55, align 1, !dbg !358
  %ctag57 = zext i8 %ctag.i856 to i64, !dbg !358
  %match.cmp58 = icmp eq i64 %tag, %ctag57, !dbg !358
  br i1 %match.cmp58, label %match.arm53, label %match.end, !dbg !358

then:                                             ; preds = %match.arm
  %escape_of3 = load i64, ptr %escape_of, align 8, !dbg !359
  %points_to4 = load i64, ptr %points_to, align 8, !dbg !359
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !359
  %a.ptr = inttoptr i64 %escape_of3 to ptr, !dbg !359
  %a.ptr6 = inttoptr i64 %points_to4 to ptr, !dbg !359
  %call = call ptr @no_change(ptr %a.ptr, ptr %a.ptr6, i64 %num_locals5), !dbg !359
  %r.nat = ptrtoint ptr %call to i64, !dbg !359
  ret i64 %r.nat, !dbg !359

else:                                             ; preds = %match.arm
  br label %merge, !dbg !359

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !360
  %escape_of7 = load i64, ptr %escape_of, align 8, !dbg !360
  %num_locals8 = load i64, ptr %num_locals, align 8, !dbg !360
  %a.ptr9 = inttoptr i64 %escape_of7 to ptr, !dbg !360
  %call10 = call ptr @copy_u64_list(ptr %a.ptr9, i64 %num_locals8), !dbg !360
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !360
  store i64 %r.nat11, ptr %new_esc, align 8, !dbg !360
    #dbg_declare(ptr %new_esc, !344, !DIExpression(), !361)
  %new_pts = alloca i64, align 8, !dbg !362
  %points_to12 = load i64, ptr %points_to, align 8, !dbg !362
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !362
  %a.ptr14 = inttoptr i64 %points_to12 to ptr, !dbg !362
  %call15 = call ptr @copy_u64_list(ptr %a.ptr14, i64 %num_locals13), !dbg !362
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !362
  store i64 %r.nat16, ptr %new_pts, align 8, !dbg !362
    #dbg_declare(ptr %new_pts, !345, !DIExpression(), !363)
  %esc_changed = alloca i64, align 8, !dbg !364
  store i64 0, ptr %esc_changed, align 8, !dbg !364
    #dbg_declare(ptr %esc_changed, !346, !DIExpression(), !365)
  %pts_changed = alloca i64, align 8, !dbg !366
  store i64 0, ptr %pts_changed, align 8, !dbg !366
    #dbg_declare(ptr %pts_changed, !347, !DIExpression(), !367)
  %new_pts17 = load i64, ptr %new_pts, align 8, !dbg !368
  %dest_lid18 = load i64, ptr %dest_lid, align 8, !dbg !368
  %idx = call i64 @List.__index(i64 %new_pts17, i64 %dest_lid18), !dbg !368
  %old_pts = alloca i64, align 8, !dbg !368
  store i64 %idx, ptr %old_pts, align 8, !dbg !368
    #dbg_declare(ptr %old_pts, !348, !DIExpression(), !369)
  %new_pts19 = load i64, ptr %new_pts, align 8, !dbg !370
  %idx20 = call i64 @List.__index(i64 %new_pts19, i64 %fget), !dbg !370
  %src_pts = alloca i64, align 8, !dbg !370
  store i64 %idx20, ptr %src_pts, align 8, !dbg !370
    #dbg_declare(ptr %src_pts, !349, !DIExpression(), !371)
  %or = or i64 %idx, %idx20, !dbg !372
  %merged = alloca i64, align 8, !dbg !372
  store i64 %or, ptr %merged, align 8, !dbg !372
    #dbg_declare(ptr %merged, !350, !DIExpression(), !373)
  %ne = icmp ne i64 %or, %idx, !dbg !372
  %ne.i64 = zext i1 %ne to i64, !dbg !372
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !372
  br i1 %cond21, label %then22, label %else23, !dbg !372

then22:                                           ; preds = %merge
  %new_pts25 = load i64, ptr %new_pts, align 8, !dbg !374
  %dest_lid26 = load i64, ptr %dest_lid, align 8, !dbg !374
  %num_locals27 = load i64, ptr %num_locals, align 8, !dbg !374
  %call28 = call i64 @set_u64(i64 %new_pts25, i64 %dest_lid26, i64 %or, i64 %num_locals27), !dbg !374
  store i64 %call28, ptr %new_pts, align 8, !dbg !374
  store i64 1, ptr %pts_changed, align 8, !dbg !375
  br label %merge24, !dbg !375

else23:                                           ; preds = %merge
  br label %merge24, !dbg !375

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ 1, %then22 ], [ 0, %else23 ], !dbg !375
  %new_esc29 = load i64, ptr %new_esc, align 8, !dbg !376
  %dest_lid30 = load i64, ptr %dest_lid, align 8, !dbg !376
  %idx31 = call i64 @List.__index(i64 %new_esc29, i64 %dest_lid30), !dbg !376
  %old_esc = alloca i64, align 8, !dbg !376
  store i64 %idx31, ptr %old_esc, align 8, !dbg !376
    #dbg_declare(ptr %old_esc, !351, !DIExpression(), !377)
  %new_esc32 = load i64, ptr %new_esc, align 8, !dbg !378
  %idx33 = call i64 @List.__index(i64 %new_esc32, i64 %fget), !dbg !378
  %src_esc = alloca i64, align 8, !dbg !378
  store i64 %idx33, ptr %src_esc, align 8, !dbg !378
    #dbg_declare(ptr %src_esc, !352, !DIExpression(), !379)
  %call34 = call i64 @escape_join(i64 %idx31, i64 %idx33), !dbg !380
  %joined = alloca i64, align 8, !dbg !380
  store i64 %call34, ptr %joined, align 8, !dbg !380
    #dbg_declare(ptr %joined, !353, !DIExpression(), !381)
  %ne35 = icmp ne i64 %call34, %idx31, !dbg !380
  %ne.i6436 = zext i1 %ne35 to i64, !dbg !380
  %cond37 = trunc i64 %ne.i6436 to i1, !dbg !380
  br i1 %cond37, label %then38, label %else39, !dbg !380

then38:                                           ; preds = %merge24
  %new_esc41 = load i64, ptr %new_esc, align 8, !dbg !382
  %dest_lid42 = load i64, ptr %dest_lid, align 8, !dbg !382
  %num_locals43 = load i64, ptr %num_locals, align 8, !dbg !382
  %call44 = call i64 @set_u64(i64 %new_esc41, i64 %dest_lid42, i64 %call34, i64 %num_locals43), !dbg !382
  store i64 %call44, ptr %new_esc, align 8, !dbg !382
  store i64 1, ptr %esc_changed, align 8, !dbg !383
  br label %merge40, !dbg !383

else39:                                           ; preds = %merge24
  br label %merge40, !dbg !383

merge40:                                          ; preds = %else39, %then38
  %ifval45 = phi i64 [ 1, %then38 ], [ 0, %else39 ], !dbg !383
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !358
  %new_esc46 = load i64, ptr %new_esc, align 8, !dbg !358
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !358
  store i64 %new_esc46, ptr %field, align 8, !dbg !358
  %new_pts47 = load i64, ptr %new_pts, align 8, !dbg !358
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !358
  store i64 %new_pts47, ptr %field48, align 8, !dbg !358
  %esc_changed49 = load i64, ptr %esc_changed, align 8, !dbg !358
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !358
  store i64 %esc_changed49, ptr %field50, align 8, !dbg !358
  %pts_changed51 = load i64, ptr %pts_changed, align 8, !dbg !358
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !358
  store i64 %pts_changed51, ptr %field52, align 8, !dbg !358
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !358
  ret i64 %struct.i64, !dbg !358

match.arm53:                                      ; preds = %match.next
  %subj.ptr259 = inttoptr i64 %v.i64 to ptr, !dbg !358
  %pay.ptr60 = getelementptr inbounds nuw %MirOp, ptr %subj.ptr259, i32 0, i32 1, !dbg !358
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !358
  %escape_of62 = load i64, ptr %escape_of, align 8, !dbg !354
  %points_to63 = load i64, ptr %points_to, align 8, !dbg !354
  %num_locals64 = load i64, ptr %num_locals, align 8, !dbg !354
  %a.ptr65 = inttoptr i64 %escape_of62 to ptr, !dbg !354
  %a.ptr66 = inttoptr i64 %points_to63 to ptr, !dbg !354
  %call67 = call ptr @no_change(ptr %a.ptr65, ptr %a.ptr66, i64 %num_locals64), !dbg !354
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !354
  ret i64 %r.nat68, !dbg !354
}

declare ptr @MirRVal.Cast(i64)

declare i64 @CastMirRVal.__field_get_operand(i64)

declare ptr @MirRVal.Aggregate(i64)

declare i64 @AggregateMirRVal.__field_get_operands(i64)

declare ptr @MirRVal.BinaryOp(i64)

declare ptr @MirRVal.UnaryOp(i64)

define internal i64 @propagate_escape_to_pointees(i64 %0, i64 %1, ptr %2, ptr %3, i64 %4) !dbg !122 {
entry:
  %lid = alloca i64, align 8, !dbg !355
  store i64 %0, ptr %lid, align 8, !dbg !355
  %level = alloca i64, align 8, !dbg !355
  store i64 %1, ptr %level, align 8, !dbg !355
  %escape_of = alloca ptr, align 8, !dbg !355
  store ptr %2, ptr %escape_of, align 8, !dbg !355
  %points_to = alloca ptr, align 8, !dbg !355
  store ptr %3, ptr %points_to, align 8, !dbg !355
  %num_locals = alloca i64, align 8, !dbg !355
  store i64 %4, ptr %num_locals, align 8, !dbg !355
  %result = alloca i64, align 8, !dbg !384
  %escape_of1 = load i64, ptr %escape_of, align 8, !dbg !384
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !384
  %a.ptr = inttoptr i64 %escape_of1 to ptr, !dbg !384
  %call = call ptr @copy_u64_list(ptr %a.ptr, i64 %num_locals2), !dbg !384
  %r.nat = ptrtoint ptr %call to i64, !dbg !384
  store i64 %r.nat, ptr %result, align 8, !dbg !384
    #dbg_declare(ptr %result, !124, !DIExpression(), !385)
  %changed = alloca i64, align 8, !dbg !386
  store i64 0, ptr %changed, align 8, !dbg !386
    #dbg_declare(ptr %changed, !125, !DIExpression(), !387)
  %points_to3 = load i64, ptr %points_to, align 8, !dbg !388
  %lid4 = load i64, ptr %lid, align 8, !dbg !388
  %idx = call i64 @List.__index(i64 %points_to3, i64 %lid4), !dbg !388
  %pts = alloca i64, align 8, !dbg !388
  store i64 %idx, ptr %pts, align 8, !dbg !388
    #dbg_declare(ptr %pts, !126, !DIExpression(), !389)
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !390
  %i = alloca i64, align 8, !dbg !390
  store i64 0, ptr %i, align 8, !dbg !390
  br label %for.cond, !dbg !390

for.cond:                                         ; preds = %for.inc, %entry
  %i6 = load i64, ptr %i, align 8, !dbg !390
  %cmp = icmp slt i64 %i6, %num_locals5, !dbg !390
  br i1 %cmp, label %for.body, label %for.end, !dbg !390

for.body:                                         ; preds = %for.cond
  %i7 = load i64, ptr %i, align 8, !dbg !390
  %call8 = call i1 @has_bit(i64 %idx, i64 %i7), !dbg !390
  %p.nat = zext i1 %call8 to i64, !dbg !390
  %cond = trunc i64 %p.nat to i1, !dbg !390
  br i1 %cond, label %then, label %else, !dbg !390

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !391
  %i.next = add i64 %i.cur, 1, !dbg !391
  store i64 %i.next, ptr %i, align 8, !dbg !391
  br label %for.cond, !dbg !391

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %result23 = load i64, ptr %result, align 8, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !121
  store i64 %result23, ptr %field, align 8, !dbg !121
  %changed24 = load i64, ptr %changed, align 8, !dbg !121
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !121
  store i64 %changed24, ptr %field25, align 8, !dbg !121
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !121
  ret i64 %struct.i64, !dbg !121

then:                                             ; preds = %for.body
  %result9 = load i64, ptr %result, align 8, !dbg !392
  %i10 = load i64, ptr %i, align 8, !dbg !392
  %idx11 = call i64 @List.__index(i64 %result9, i64 %i10), !dbg !392
  %old = alloca i64, align 8, !dbg !392
  store i64 %idx11, ptr %old, align 8, !dbg !392
    #dbg_declare(ptr %old, !127, !DIExpression(), !393)
  %level12 = load i64, ptr %level, align 8, !dbg !394
  %call13 = call i64 @escape_join(i64 %idx11, i64 %level12), !dbg !394
  %joined = alloca i64, align 8, !dbg !394
  store i64 %call13, ptr %joined, align 8, !dbg !394
    #dbg_declare(ptr %joined, !128, !DIExpression(), !395)
  %ne = icmp ne i64 %call13, %idx11, !dbg !394
  %ne.i64 = zext i1 %ne to i64, !dbg !394
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !394
  br i1 %cond14, label %then15, label %else16, !dbg !394

else:                                             ; preds = %for.body
  br label %merge, !dbg !391

merge:                                            ; preds = %else, %merge17
  %ifval22 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !391
  br label %for.inc, !dbg !391

then15:                                           ; preds = %then
  %result18 = load i64, ptr %result, align 8, !dbg !396
  %i19 = load i64, ptr %i, align 8, !dbg !396
  %num_locals20 = load i64, ptr %num_locals, align 8, !dbg !396
  %call21 = call i64 @set_u64(i64 %result18, i64 %i19, i64 %call13, i64 %num_locals20), !dbg !396
  store i64 %call21, ptr %result, align 8, !dbg !396
  store i64 1, ptr %changed, align 8, !dbg !391
  br label %merge17, !dbg !391

else16:                                           ; preds = %then
  br label %merge17, !dbg !391

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !391
  br label %merge, !dbg !391
}

define i64 @PropResult.__field_get_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !355
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !355
  %changed = load i64, ptr %f.ptr, align 8, !dbg !355
  ret i64 %changed, !dbg !355
}

define i64 @PropResult.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !355
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !355
  %result = load i64, ptr %f.ptr, align 8, !dbg !355
  ret i64 %result, !dbg !355
}

declare i64 @CallMirInstr.__field_get_args(i64)

declare ptr @MirOp.Place(i64)

declare ptr @MirOp.Constant(i64)

declare i64 @PhiMirInstr.__field_get_dest(i64)

declare i64 @PhiMirInstr.__field_get_sources(i64)

declare i64 @PhiSourceMirInstr.__field_get_operand(i64)

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Return(i64)

declare i64 @ReturnMirTermKind.__field_get_has_value(i64)

declare i64 @ReturnMirTermKind.__field_get_value(i64)

declare ptr @MirTermKind.Goto(i64)

declare ptr @MirTermKind.Branch(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @MirTermKind.Unreachable()

define i64 @PropResult.__field_set_result(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !355
  store i64 %1, ptr %f.ptr, align 8, !dbg !355
  ret i64 0, !dbg !355
}

define i64 @PropResult.__field_set_changed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !355
  store i64 %1, ptr %f.ptr, align 8, !dbg !355
  ret i64 0, !dbg !355
}

declare i64 @MirLocal.__field_get_name(i64)

declare i64 @LifetimeResult.__field_get_scope_of(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/escape.vl", directory: ".")
!2 = distinct !DISubprogram(name: "escape_join", linkageName: "escape_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 42, column: 9, scope: !2)
!6 = !DILocation(line: 44, column: 5, scope: !2)
!7 = distinct !DISubprogram(name: "escape_name", linkageName: "escape_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 49, column: 9, scope: !7)
!9 = !DILocation(line: 52, column: 9, scope: !7)
!10 = !DILocation(line: 55, column: 9, scope: !7)
!11 = !DILocation(line: 57, column: 5, scope: !7)
!12 = distinct !DISubprogram(name: "has_escape_errors", linkageName: "has_escape_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 91, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "escape_error_count", linkageName: "escape_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 95, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "get_escape_error", linkageName: "get_escape_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 99, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "is_stack_promotable", linkageName: "is_stack_promotable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 104, column: 9, scope: !18)
!20 = !DILocation(line: 106, column: 5, scope: !18)
!21 = distinct !DISubprogram(name: "get_escape_class", linkageName: "get_escape_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 111, column: 9, scope: !21)
!23 = !DILocation(line: 113, column: 5, scope: !21)
!24 = distinct !DISubprogram(name: "does_escape", linkageName: "does_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 117, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "bit", linkageName: "bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "one", scope: !26, file: !1, line: 125, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 125, column: 5, scope: !26)
!31 = !DILocation(line: 125, scope: !26)
!32 = !DILocation(line: 126, column: 5, scope: !26)
!33 = distinct !DISubprogram(name: "has_bit", linkageName: "has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 131, column: 9, scope: !33)
!35 = !DILocation(line: 133, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "add_bit", linkageName: "add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 138, column: 9, scope: !36)
!38 = !DILocation(line: 140, column: 5, scope: !36)
!39 = distinct !DISubprogram(name: "analyze_escapes", linkageName: "analyze_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56}
!41 = !DILocalVariable(name: "num_locals", scope: !39, file: !1, line: 149, type: !29)
!42 = !DILocalVariable(name: "errors", scope: !39, file: !1, line: 150, type: !29)
!43 = !DILocalVariable(name: "escape_of", scope: !39, file: !1, line: 153, type: !29)
!44 = !DILocalVariable(name: "points_to", scope: !39, file: !1, line: 154, type: !29)
!45 = !DILocalVariable(name: "local", scope: !39, file: !1, line: 162, type: !29)
!46 = !DILocalVariable(name: "local_kind", scope: !39, file: !1, line: 163, type: !29)
!47 = !DILocalVariable(name: "max_iters", scope: !39, file: !1, line: 170, type: !29)
!48 = !DILocalVariable(name: "iter", scope: !39, file: !1, line: 171, type: !29)
!49 = !DILocalVariable(name: "changed", scope: !39, file: !1, line: 172, type: !29)
!50 = !DILocalVariable(name: "bid", scope: !39, file: !1, line: 182, type: !29)
!51 = !DILocalVariable(name: "block", scope: !39, file: !1, line: 189, type: !29)
!52 = !DILocalVariable(name: "block_stmts", scope: !39, file: !1, line: 190, type: !29)
!53 = !DILocalVariable(name: "stmt", scope: !39, file: !1, line: 194, type: !29)
!54 = !DILocalVariable(name: "r", scope: !39, file: !1, line: 195, type: !29)
!55 = !DILocalVariable(name: "block_term", scope: !39, file: !1, line: 208, type: !29)
!56 = !DILocalVariable(name: "r", scope: !39, file: !1, line: 209, type: !29)
!57 = !DILocation(line: 149, column: 5, scope: !39)
!58 = !DILocation(line: 149, scope: !39)
!59 = !DILocation(line: 150, column: 5, scope: !39)
!60 = !DILocation(line: 150, scope: !39)
!61 = !DILocation(line: 153, column: 5, scope: !39)
!62 = !DILocation(line: 153, scope: !39)
!63 = !DILocation(line: 154, column: 5, scope: !39)
!64 = !DILocation(line: 154, scope: !39)
!65 = !DILocation(line: 155, column: 5, scope: !39)
!66 = !DILocation(line: 161, column: 5, scope: !39)
!67 = !DILocation(line: 162, column: 9, scope: !39)
!68 = !DILocation(line: 162, scope: !39)
!69 = !DILocation(line: 163, column: 9, scope: !39)
!70 = !DILocation(line: 163, scope: !39)
!71 = !DILocation(line: 165, column: 23, scope: !39)
!72 = !DILocation(line: 170, column: 5, scope: !39)
!73 = !DILocation(line: 170, scope: !39)
!74 = !DILocation(line: 171, column: 5, scope: !39)
!75 = !DILocation(line: 171, scope: !39)
!76 = !DILocation(line: 172, column: 5, scope: !39)
!77 = !DILocation(line: 172, scope: !39)
!78 = !DILocation(line: 174, column: 5, scope: !39)
!79 = !DILocation(line: 220, column: 14, scope: !39)
!80 = !DILocation(line: 223, column: 5, scope: !39)
!81 = !DILocation(line: 176, column: 13, scope: !39)
!82 = !DILocation(line: 179, column: 17, scope: !39)
!83 = !DILocation(line: 181, column: 9, scope: !39)
!84 = !DILocation(line: 182, column: 13, scope: !39)
!85 = !DILocation(line: 182, scope: !39)
!86 = !DILocation(line: 217, column: 25, scope: !39)
!87 = !DILocation(line: 184, column: 17, scope: !39)
!88 = !DILocation(line: 187, column: 17, scope: !39)
!89 = !DILocation(line: 189, column: 13, scope: !39)
!90 = !DILocation(line: 189, scope: !39)
!91 = !DILocation(line: 190, column: 13, scope: !39)
!92 = !DILocation(line: 190, scope: !39)
!93 = !DILocation(line: 193, column: 13, scope: !39)
!94 = !DILocation(line: 194, column: 17, scope: !39)
!95 = !DILocation(line: 194, scope: !39)
!96 = !DILocation(line: 195, column: 17, scope: !39)
!97 = !DILocation(line: 195, scope: !39)
!98 = !DILocation(line: 203, column: 29, scope: !39)
!99 = !DILocation(line: 208, column: 13, scope: !39)
!100 = !DILocation(line: 208, scope: !39)
!101 = !DILocation(line: 209, column: 13, scope: !39)
!102 = !DILocation(line: 209, scope: !39)
!103 = !DILocation(line: 198, column: 31, scope: !39)
!104 = !DILocation(line: 199, column: 29, scope: !39)
!105 = !DILocation(line: 202, column: 31, scope: !39)
!106 = !DILocation(line: 212, column: 27, scope: !39)
!107 = !DILocation(line: 213, column: 25, scope: !39)
!108 = !DILocation(line: 216, column: 27, scope: !39)
!109 = distinct !DISubprogram(name: "build_result", linkageName: "build_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114, !115, !116, !117, !118, !119, !120}
!111 = !DILocalVariable(name: "errs", scope: !109, file: !1, line: 615, type: !29)
!112 = !DILocalVariable(name: "promotable", scope: !109, file: !1, line: 616, type: !29)
!113 = !DILocalVariable(name: "local", scope: !109, file: !1, line: 619, type: !29)
!114 = !DILocalVariable(name: "local_name", scope: !109, file: !1, line: 620, type: !29)
!115 = !DILocalVariable(name: "esc", scope: !109, file: !1, line: 621, type: !29)
!116 = !DILocalVariable(name: "scope", scope: !109, file: !1, line: 622, type: !29)
!117 = !DILocalVariable(name: "pts", scope: !109, file: !1, line: 640, type: !29)
!118 = !DILocalVariable(name: "target_scope", scope: !109, file: !1, line: 643, type: !29)
!119 = !DILocalVariable(name: "target_local", scope: !109, file: !1, line: 648, type: !29)
!120 = !DILocalVariable(name: "target_name", scope: !109, file: !1, line: 649, type: !29)
!121 = !DILocation(line: 603, column: 5, scope: !122)
!122 = distinct !DISubprogram(name: "propagate_escape_to_pointees", linkageName: "propagate_escape_to_pointees", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128}
!124 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 588, type: !29)
!125 = !DILocalVariable(name: "changed", scope: !122, file: !1, line: 589, type: !29)
!126 = !DILocalVariable(name: "pts", scope: !122, file: !1, line: 590, type: !29)
!127 = !DILocalVariable(name: "old", scope: !122, file: !1, line: 594, type: !29)
!128 = !DILocalVariable(name: "joined", scope: !122, file: !1, line: 595, type: !29)
!129 = !DILocation(line: 615, column: 5, scope: !109)
!130 = !DILocation(line: 615, scope: !109)
!131 = !DILocation(line: 616, column: 5, scope: !109)
!132 = !DILocation(line: 616, scope: !109)
!133 = !DILocation(line: 618, column: 5, scope: !109)
!134 = !DILocation(line: 619, column: 9, scope: !109)
!135 = !DILocation(line: 619, scope: !109)
!136 = !DILocation(line: 620, column: 9, scope: !109)
!137 = !DILocation(line: 620, scope: !109)
!138 = !DILocation(line: 621, column: 9, scope: !109)
!139 = !DILocation(line: 621, scope: !109)
!140 = !DILocation(line: 622, column: 9, scope: !109)
!141 = !DILocation(line: 622, scope: !109)
!142 = !DILocation(line: 665, column: 28, scope: !109)
!143 = !DILocation(line: 670, column: 5, scope: !109)
!144 = !DILocation(line: 640, column: 13, scope: !109)
!145 = !DILocation(line: 640, scope: !109)
!146 = !DILocation(line: 641, column: 13, scope: !109)
!147 = !DILocation(line: 649, column: 33, scope: !109)
!148 = !DILocation(line: 643, column: 21, scope: !109)
!149 = !DILocation(line: 643, scope: !109)
!150 = !DILocation(line: 648, column: 33, scope: !109)
!151 = !DILocation(line: 648, scope: !109)
!152 = !DILocation(line: 649, scope: !109)
!153 = distinct !DISubprogram(name: "process_stmt", linkageName: "process_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 239, column: 5, scope: !155)
!155 = distinct !DISubprogram(name: "no_change", linkageName: "no_change", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 263, column: 13, scope: !153)
!157 = !DILocation(line: 266, column: 5, scope: !153)
!158 = !DILocation(line: 252, column: 13, scope: !153)
!159 = !DILocation(line: 256, column: 13, scope: !153)
!160 = !DILocation(line: 260, column: 13, scope: !153)
!161 = distinct !DISubprogram(name: "process_term", linkageName: "process_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166, !167, !168}
!163 = !DILocalVariable(name: "lid", scope: !161, file: !1, line: 476, type: !29)
!164 = !DILocalVariable(name: "new_esc", scope: !161, file: !1, line: 480, type: !29)
!165 = !DILocalVariable(name: "esc_changed", scope: !161, file: !1, line: 481, type: !29)
!166 = !DILocalVariable(name: "old", scope: !161, file: !1, line: 484, type: !29)
!167 = !DILocalVariable(name: "joined", scope: !161, file: !1, line: 485, type: !29)
!168 = !DILocalVariable(name: "r", scope: !161, file: !1, line: 492, type: !29)
!169 = !DILocation(line: 454, column: 5, scope: !170)
!170 = distinct !DISubprogram(name: "process_phi", linkageName: "process_phi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184}
!172 = !DILocalVariable(name: "dest_lid", scope: !170, file: !1, line: 410, type: !29)
!173 = !DILocalVariable(name: "new_esc", scope: !170, file: !1, line: 415, type: !29)
!174 = !DILocalVariable(name: "new_pts", scope: !170, file: !1, line: 416, type: !29)
!175 = !DILocalVariable(name: "esc_changed", scope: !170, file: !1, line: 417, type: !29)
!176 = !DILocalVariable(name: "pts_changed", scope: !170, file: !1, line: 418, type: !29)
!177 = !DILocalVariable(name: "src", scope: !170, file: !1, line: 422, type: !29)
!178 = !DILocalVariable(name: "src_lid", scope: !170, file: !1, line: 426, type: !29)
!179 = !DILocalVariable(name: "old_pts", scope: !170, file: !1, line: 429, type: !29)
!180 = !DILocalVariable(name: "src_pts", scope: !170, file: !1, line: 430, type: !29)
!181 = !DILocalVariable(name: "merged", scope: !170, file: !1, line: 431, type: !29)
!182 = !DILocalVariable(name: "old_esc", scope: !170, file: !1, line: 438, type: !29)
!183 = !DILocalVariable(name: "src_esc", scope: !170, file: !1, line: 439, type: !29)
!184 = !DILocalVariable(name: "joined", scope: !170, file: !1, line: 440, type: !29)
!185 = !DILocation(line: 521, column: 13, scope: !161)
!186 = !DILocation(line: 524, column: 5, scope: !161)
!187 = !DILocation(line: 507, column: 21, scope: !161)
!188 = !DILocation(line: 472, column: 17, scope: !161)
!189 = !DILocation(line: 476, column: 21, scope: !161)
!190 = !DILocation(line: 476, scope: !161)
!191 = !DILocation(line: 499, column: 21, scope: !161)
!192 = !DILocation(line: 478, column: 25, scope: !161)
!193 = !DILocation(line: 480, column: 21, scope: !161)
!194 = !DILocation(line: 480, scope: !161)
!195 = !DILocation(line: 481, column: 21, scope: !161)
!196 = !DILocation(line: 481, scope: !161)
!197 = !DILocation(line: 484, column: 21, scope: !161)
!198 = !DILocation(line: 484, scope: !161)
!199 = !DILocation(line: 485, column: 21, scope: !161)
!200 = !DILocation(line: 485, scope: !161)
!201 = !DILocation(line: 487, column: 33, scope: !161)
!202 = !DILocation(line: 488, column: 37, scope: !161)
!203 = !DILocation(line: 492, column: 21, scope: !161)
!204 = !DILocation(line: 492, scope: !161)
!205 = !DILocation(line: 495, column: 33, scope: !161)
!206 = !DILocation(line: 496, column: 37, scope: !161)
!207 = !DILocation(line: 512, column: 13, scope: !161)
!208 = !DILocation(line: 515, column: 13, scope: !161)
!209 = !DILocation(line: 518, column: 13, scope: !161)
!210 = distinct !DISubprogram(name: "copy_u64_list", linkageName: "copy_u64_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212}
!212 = !DILocalVariable(name: "result", scope: !210, file: !1, line: 684, type: !29)
!213 = !DILocation(line: 684, column: 5, scope: !210)
!214 = !DILocation(line: 684, scope: !210)
!215 = !DILocation(line: 685, column: 5, scope: !210)
!216 = !DILocation(line: 688, column: 5, scope: !210)
!217 = distinct !DISubprogram(name: "process_assign", linkageName: "process_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232}
!219 = !DILocalVariable(name: "dest_lid", scope: !217, file: !1, line: 277, type: !29)
!220 = !DILocalVariable(name: "new_esc", scope: !217, file: !1, line: 282, type: !29)
!221 = !DILocalVariable(name: "new_pts", scope: !217, file: !1, line: 283, type: !29)
!222 = !DILocalVariable(name: "esc_changed", scope: !217, file: !1, line: 284, type: !29)
!223 = !DILocalVariable(name: "pts_changed", scope: !217, file: !1, line: 285, type: !29)
!224 = !DILocalVariable(name: "src_lid", scope: !217, file: !1, line: 290, type: !29)
!225 = !DILocalVariable(name: "old_pts", scope: !217, file: !1, line: 292, type: !29)
!226 = !DILocalVariable(name: "new_val", scope: !217, file: !1, line: 293, type: !29)
!227 = !DILocalVariable(name: "r", scope: !217, file: !1, line: 302, type: !29)
!228 = !DILocalVariable(name: "r", scope: !217, file: !1, line: 310, type: !29)
!229 = !DILocalVariable(name: "op", scope: !217, file: !1, line: 320, type: !29)
!230 = !DILocalVariable(name: "r", scope: !217, file: !1, line: 321, type: !29)
!231 = !DILocalVariable(name: "dest_esc", scope: !217, file: !1, line: 339, type: !29)
!232 = !DILocalVariable(name: "r", scope: !217, file: !1, line: 341, type: !29)
!233 = !DILocation(line: 277, column: 5, scope: !217)
!234 = !DILocation(line: 277, scope: !217)
!235 = !DILocation(line: 279, column: 9, scope: !217)
!236 = !DILocation(line: 282, column: 5, scope: !217)
!237 = !DILocation(line: 282, scope: !217)
!238 = !DILocation(line: 283, column: 5, scope: !217)
!239 = !DILocation(line: 283, scope: !217)
!240 = !DILocation(line: 284, column: 5, scope: !217)
!241 = !DILocation(line: 284, scope: !217)
!242 = !DILocation(line: 285, column: 5, scope: !217)
!243 = !DILocation(line: 285, scope: !217)
!244 = !DILocation(line: 326, column: 48, scope: !217)
!245 = !DILocation(line: 339, column: 5, scope: !217)
!246 = !DILocation(line: 339, scope: !217)
!247 = !DILocation(line: 290, column: 13, scope: !217)
!248 = !DILocation(line: 290, scope: !217)
!249 = !DILocation(line: 296, column: 33, scope: !217)
!250 = !DILocation(line: 292, column: 17, scope: !217)
!251 = !DILocation(line: 292, scope: !217)
!252 = !DILocation(line: 293, column: 17, scope: !217)
!253 = !DILocation(line: 293, scope: !217)
!254 = !DILocation(line: 295, column: 29, scope: !217)
!255 = !DILocation(line: 302, column: 13, scope: !217)
!256 = !DILocation(line: 302, scope: !217)
!257 = !DILocation(line: 304, column: 21, scope: !217)
!258 = !DILocation(line: 305, column: 21, scope: !217)
!259 = !DILocation(line: 306, column: 25, scope: !217)
!260 = !DILocation(line: 307, column: 25, scope: !217)
!261 = !DILocation(line: 310, column: 13, scope: !217)
!262 = !DILocation(line: 310, scope: !217)
!263 = !DILocation(line: 312, column: 21, scope: !217)
!264 = !DILocation(line: 313, column: 21, scope: !217)
!265 = !DILocation(line: 314, column: 25, scope: !217)
!266 = !DILocation(line: 315, column: 25, scope: !217)
!267 = !DILocation(line: 319, column: 13, scope: !217)
!268 = !DILocation(line: 320, column: 17, scope: !217)
!269 = !DILocation(line: 320, scope: !217)
!270 = !DILocation(line: 321, column: 17, scope: !217)
!271 = !DILocation(line: 321, scope: !217)
!272 = !DILocation(line: 323, column: 25, scope: !217)
!273 = !DILocation(line: 324, column: 25, scope: !217)
!274 = !DILocation(line: 325, column: 48, scope: !217)
!275 = !DILocation(line: 341, column: 9, scope: !217)
!276 = !DILocation(line: 341, scope: !217)
!277 = !DILocation(line: 345, column: 25, scope: !217)
!278 = !DILocation(line: 349, column: 5, scope: !217)
!279 = !DILocation(line: 344, column: 21, scope: !217)
!280 = distinct !DISubprogram(name: "process_call", linkageName: "process_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283, !284, !285, !286, !287, !288}
!282 = !DILocalVariable(name: "new_esc", scope: !280, file: !1, line: 364, type: !29)
!283 = !DILocalVariable(name: "esc_changed", scope: !280, file: !1, line: 365, type: !29)
!284 = !DILocalVariable(name: "arg", scope: !280, file: !1, line: 369, type: !29)
!285 = !DILocalVariable(name: "lid", scope: !280, file: !1, line: 372, type: !29)
!286 = !DILocalVariable(name: "old", scope: !280, file: !1, line: 374, type: !29)
!287 = !DILocalVariable(name: "joined", scope: !280, file: !1, line: 375, type: !29)
!288 = !DILocalVariable(name: "r", scope: !280, file: !1, line: 381, type: !29)
!289 = !DILocation(line: 364, column: 5, scope: !280)
!290 = !DILocation(line: 364, scope: !280)
!291 = !DILocation(line: 365, column: 5, scope: !280)
!292 = !DILocation(line: 365, scope: !280)
!293 = !DILocation(line: 368, column: 5, scope: !280)
!294 = !DILocation(line: 369, column: 9, scope: !280)
!295 = !DILocation(line: 369, scope: !280)
!296 = !DILocation(line: 385, column: 37, scope: !280)
!297 = !DILocation(line: 395, column: 5, scope: !280)
!298 = !DILocation(line: 372, column: 17, scope: !280)
!299 = !DILocation(line: 372, scope: !280)
!300 = !DILocation(line: 374, column: 21, scope: !280)
!301 = !DILocation(line: 374, scope: !280)
!302 = !DILocation(line: 375, column: 21, scope: !280)
!303 = !DILocation(line: 375, scope: !280)
!304 = !DILocation(line: 377, column: 33, scope: !280)
!305 = !DILocation(line: 378, column: 37, scope: !280)
!306 = !DILocation(line: 381, column: 21, scope: !280)
!307 = !DILocation(line: 381, scope: !280)
!308 = !DILocation(line: 384, column: 33, scope: !280)
!309 = !DILocation(line: 410, column: 5, scope: !170)
!310 = !DILocation(line: 410, scope: !170)
!311 = !DILocation(line: 412, column: 9, scope: !170)
!312 = !DILocation(line: 415, column: 5, scope: !170)
!313 = !DILocation(line: 415, scope: !170)
!314 = !DILocation(line: 416, column: 5, scope: !170)
!315 = !DILocation(line: 416, scope: !170)
!316 = !DILocation(line: 417, column: 5, scope: !170)
!317 = !DILocation(line: 417, scope: !170)
!318 = !DILocation(line: 418, column: 5, scope: !170)
!319 = !DILocation(line: 418, scope: !170)
!320 = !DILocation(line: 421, column: 5, scope: !170)
!321 = !DILocation(line: 422, column: 9, scope: !170)
!322 = !DILocation(line: 422, scope: !170)
!323 = !DILocation(line: 444, column: 37, scope: !170)
!324 = !DILocation(line: 426, column: 17, scope: !170)
!325 = !DILocation(line: 426, scope: !170)
!326 = !DILocation(line: 429, column: 21, scope: !170)
!327 = !DILocation(line: 429, scope: !170)
!328 = !DILocation(line: 430, column: 21, scope: !170)
!329 = !DILocation(line: 430, scope: !170)
!330 = !DILocation(line: 431, column: 21, scope: !170)
!331 = !DILocation(line: 431, scope: !170)
!332 = !DILocation(line: 433, column: 33, scope: !170)
!333 = !DILocation(line: 435, column: 37, scope: !170)
!334 = !DILocation(line: 438, column: 21, scope: !170)
!335 = !DILocation(line: 438, scope: !170)
!336 = !DILocation(line: 439, column: 21, scope: !170)
!337 = !DILocation(line: 439, scope: !170)
!338 = !DILocation(line: 440, column: 21, scope: !170)
!339 = !DILocation(line: 440, scope: !170)
!340 = !DILocation(line: 442, column: 33, scope: !170)
!341 = distinct !DISubprogram(name: "propagate_from_op", linkageName: "propagate_from_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !342)
!342 = !{!343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353}
!343 = !DILocalVariable(name: "src_lid", scope: !341, file: !1, line: 537, type: !29)
!344 = !DILocalVariable(name: "new_esc", scope: !341, file: !1, line: 541, type: !29)
!345 = !DILocalVariable(name: "new_pts", scope: !341, file: !1, line: 542, type: !29)
!346 = !DILocalVariable(name: "esc_changed", scope: !341, file: !1, line: 543, type: !29)
!347 = !DILocalVariable(name: "pts_changed", scope: !341, file: !1, line: 544, type: !29)
!348 = !DILocalVariable(name: "old_pts", scope: !341, file: !1, line: 547, type: !29)
!349 = !DILocalVariable(name: "src_pts", scope: !341, file: !1, line: 548, type: !29)
!350 = !DILocalVariable(name: "merged", scope: !341, file: !1, line: 549, type: !29)
!351 = !DILocalVariable(name: "old_esc", scope: !341, file: !1, line: 556, type: !29)
!352 = !DILocalVariable(name: "src_esc", scope: !341, file: !1, line: 557, type: !29)
!353 = !DILocalVariable(name: "joined", scope: !341, file: !1, line: 558, type: !29)
!354 = !DILocation(line: 572, column: 13, scope: !341)
!355 = !DILocation(line: 575, column: 5, scope: !341)
!356 = !DILocation(line: 537, column: 13, scope: !341)
!357 = !DILocation(line: 537, scope: !341)
!358 = !DILocation(line: 564, column: 13, scope: !341)
!359 = !DILocation(line: 539, column: 17, scope: !341)
!360 = !DILocation(line: 541, column: 13, scope: !341)
!361 = !DILocation(line: 541, scope: !341)
!362 = !DILocation(line: 542, column: 13, scope: !341)
!363 = !DILocation(line: 542, scope: !341)
!364 = !DILocation(line: 543, column: 13, scope: !341)
!365 = !DILocation(line: 543, scope: !341)
!366 = !DILocation(line: 544, column: 13, scope: !341)
!367 = !DILocation(line: 544, scope: !341)
!368 = !DILocation(line: 547, column: 13, scope: !341)
!369 = !DILocation(line: 547, scope: !341)
!370 = !DILocation(line: 548, column: 13, scope: !341)
!371 = !DILocation(line: 548, scope: !341)
!372 = !DILocation(line: 549, column: 13, scope: !341)
!373 = !DILocation(line: 549, scope: !341)
!374 = !DILocation(line: 551, column: 25, scope: !341)
!375 = !DILocation(line: 552, column: 29, scope: !341)
!376 = !DILocation(line: 556, column: 13, scope: !341)
!377 = !DILocation(line: 556, scope: !341)
!378 = !DILocation(line: 557, column: 13, scope: !341)
!379 = !DILocation(line: 557, scope: !341)
!380 = !DILocation(line: 558, column: 13, scope: !341)
!381 = !DILocation(line: 558, scope: !341)
!382 = !DILocation(line: 560, column: 25, scope: !341)
!383 = !DILocation(line: 561, column: 29, scope: !341)
!384 = !DILocation(line: 588, column: 5, scope: !122)
!385 = !DILocation(line: 588, scope: !122)
!386 = !DILocation(line: 589, column: 5, scope: !122)
!387 = !DILocation(line: 589, scope: !122)
!388 = !DILocation(line: 590, column: 5, scope: !122)
!389 = !DILocation(line: 590, scope: !122)
!390 = !DILocation(line: 592, column: 5, scope: !122)
!391 = !DILocation(line: 598, column: 25, scope: !122)
!392 = !DILocation(line: 594, column: 13, scope: !122)
!393 = !DILocation(line: 594, scope: !122)
!394 = !DILocation(line: 595, column: 13, scope: !122)
!395 = !DILocation(line: 595, scope: !122)
!396 = !DILocation(line: 597, column: 24, scope: !122)

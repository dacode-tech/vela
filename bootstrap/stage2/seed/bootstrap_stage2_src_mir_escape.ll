; ModuleID = 'bootstrap/stage2/src/mir/escape.vl'
source_filename = "bootstrap/stage2/src/mir/escape.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
  %a1 = load i64, ptr %a, align 8, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %gt = icmp sgt i64 %a1, %b2
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !9, !tbaa !5
  ret i64 %a3, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  ret i64 %b4, !dbg !10
}

define internal i64 @escape_name(i64 %0) !dbg !11 {
entry:
  %level = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %level, align 8, !dbg !10
  %level1 = load i64, ptr %level, align 8, !dbg !10, !tbaa !5
  %eq = icmp eq i64 %level1, 0, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !12, !tbaa !5
  %eq3 = icmp eq i64 %level2, 1, !dbg !12
  %eq.i644 = zext i1 %eq3 to i64, !dbg !12
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !12
  br i1 %cond5, label %then6, label %else7, !dbg !12

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !13

else7:                                            ; preds = %merge
  br label %merge8, !dbg !13

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !13, !tbaa !5
  %eq10 = icmp eq i64 %level9, 2, !dbg !13
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !13
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !13
  br i1 %cond12, label %then13, label %else14, !dbg !13

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !14

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !14

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !15
}

define i64 @EscapeError.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %pos = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %pos, !dbg !15
}

define i64 @EscapeError.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeError.__field_get_local_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %local_name = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %local_name, !dbg !15
}

define i64 @EscapeError.__field_set_local_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %message = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %message, !dbg !15
}

define i64 @EscapeError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %errors = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %errors, !dbg !15
}

define i64 @EscapeResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeResult.__field_get_escape_of(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %escape_of = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %escape_of, !dbg !15
}

define i64 @EscapeResult.__field_set_escape_of(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeResult.__field_get_points_to(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %points_to = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %points_to, !dbg !15
}

define i64 @EscapeResult.__field_set_points_to(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeResult.__field_get_stack_promotable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %stack_promotable = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %stack_promotable, !dbg !15
}

define i64 @EscapeResult.__field_set_stack_promotable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @EscapeResult.__field_get_num_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  %num_locals = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %num_locals, !dbg !15
}

define i64 @EscapeResult.__field_set_num_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @has_escape_errors(i64 %0) !dbg !16 {
entry:
  %result = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %result, align 8, !dbg !15
  %result1 = load i64, ptr %result, align 8, !dbg !17, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %errors = load i64, ptr %field, align 8, !dbg !17
  %call = call i64 @List.len(i64 %errors), !dbg !17
  %gt = icmp sgt i64 %call, 0, !dbg !17
  %gt.i64 = zext i1 %gt to i64, !dbg !17
  ret i64 %gt.i64, !dbg !17
}

declare i64 @List.len(i64)

define i64 @escape_error_count(i64 %0) !dbg !18 {
entry:
  %result = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %result, align 8, !dbg !17
  %result1 = load i64, ptr %result, align 8, !dbg !19, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %errors = load i64, ptr %field, align 8, !dbg !19
  %call = call i64 @List.len(i64 %errors), !dbg !19
  ret i64 %call, !dbg !19
}

define i64 @get_escape_error(i64 %0, i64 %1) !dbg !20 {
entry:
  %result = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %result, align 8, !dbg !19
  %idx = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %idx, align 8, !dbg !19
  %result1 = load i64, ptr %result, align 8, !dbg !21, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %errors = load i64, ptr %field, align 8, !dbg !21
  %idx2 = load i64, ptr %idx, align 8, !dbg !21, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %errors, i64 %idx2), !dbg !21
  ret i64 %tget, !dbg !21
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @is_stack_promotable(i64 %0, i64 %1) !dbg !22 {
entry:
  %result = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %result, align 8, !dbg !21
  %lid = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %lid, align 8, !dbg !21
  %lid1 = load i64, ptr %lid, align 8, !dbg !21, !tbaa !5
  %result2 = load i64, ptr %result, align 8, !dbg !21, !tbaa !5
  %s.ptr = inttoptr i64 %result2 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !21
  %num_locals = load i64, ptr %field, align 8, !dbg !21
  %ge = icmp sge i64 %lid1, %num_locals, !dbg !21
  %ge.i64 = zext i1 %ge to i64, !dbg !21
  %cond = trunc i64 %ge.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %result3 = load i64, ptr %result, align 8, !dbg !24, !tbaa !5
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !24
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !24
  %escape_of = load i64, ptr %field5, align 8, !dbg !24
  %lid6 = load i64, ptr %lid, align 8, !dbg !24, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %escape_of, i64 %lid6), !dbg !24
  %eq = icmp eq i64 %tget, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  ret i64 %eq.i64, !dbg !24
}

define i64 @get_escape_class(i64 %0, i64 %1) !dbg !25 {
entry:
  %result = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %result, align 8, !dbg !24
  %lid = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %lid, align 8, !dbg !24
  %lid1 = load i64, ptr %lid, align 8, !dbg !24, !tbaa !5
  %result2 = load i64, ptr %result, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %result2 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !24
  %num_locals = load i64, ptr %field, align 8, !dbg !24
  %ge = icmp sge i64 %lid1, %num_locals, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 2, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %result3 = load i64, ptr %result, align 8, !dbg !27, !tbaa !5
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !27
  %escape_of = load i64, ptr %field5, align 8, !dbg !27
  %lid6 = load i64, ptr %lid, align 8, !dbg !27, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %escape_of, i64 %lid6), !dbg !27
  ret i64 %tget, !dbg !27
}

define i64 @does_escape(i64 %0, i64 %1) !dbg !28 {
entry:
  %result = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %result, align 8, !dbg !27
  %lid = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %lid, align 8, !dbg !27
  %result1 = load i64, ptr %result, align 8, !dbg !29, !tbaa !5
  %lid2 = load i64, ptr %lid, align 8, !dbg !29, !tbaa !5
  %call = call i64 @get_escape_class(i64 %result1, i64 %lid2), !dbg !29
  %ne = icmp ne i64 %call, 0, !dbg !29
  %ne.i64 = zext i1 %ne to i64, !dbg !29
  ret i64 %ne.i64, !dbg !29
}

define internal i64 @bit(i64 %0) !dbg !30 {
entry:
  %pos = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %pos, align 8, !dbg !29
  %one = alloca i64, align 8, !dbg !34
  store i64 1, ptr %one, align 8, !dbg !34
    #dbg_declare(ptr %one, !32, !DIExpression(), !35)
  %pos1 = load i64, ptr %pos, align 8, !dbg !36, !tbaa !5
  %shl = shl i64 1, %pos1, !dbg !36
  ret i64 %shl, !dbg !36
}

define internal i64 @has_bit(i64 %0, i64 %1) !dbg !37 {
entry:
  %set = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %set, align 8, !dbg !36
  %pos = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %pos, align 8, !dbg !36
  %pos1 = load i64, ptr %pos, align 8, !dbg !36, !tbaa !5
  %ge = icmp sge i64 %pos1, 64, !dbg !36
  %ge.i64 = zext i1 %ge to i64, !dbg !36
  %cond = trunc i64 %ge.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 0, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !39, !tbaa !5
  %pos3 = load i64, ptr %pos, align 8, !dbg !39, !tbaa !5
  %call = call i64 @bit(i64 %pos3), !dbg !39
  %and = and i64 %set2, %call, !dbg !39
  %ne = icmp ne i64 %and, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  ret i64 %ne.i64, !dbg !39
}

define internal i64 @add_bit(i64 %0, i64 %1) !dbg !40 {
entry:
  %set = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %set, align 8, !dbg !39
  %pos = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %pos, align 8, !dbg !39
  %pos1 = load i64, ptr %pos, align 8, !dbg !39, !tbaa !5
  %ge = icmp sge i64 %pos1, 64, !dbg !39
  %ge.i64 = zext i1 %ge to i64, !dbg !39
  %cond = trunc i64 %ge.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !41, !tbaa !5
  ret i64 %set2, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !42, !tbaa !5
  %pos4 = load i64, ptr %pos, align 8, !dbg !42, !tbaa !5
  %call = call i64 @bit(i64 %pos4), !dbg !42
  %or = or i64 %set3, %call, !dbg !42
  ret i64 %or, !dbg !42
}

define i64 @analyze_escapes(i64 %0, i64 %1, i64 %2) !dbg !43 {
entry:
  %body = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %body, align 8, !dbg !42
  %cfg = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %cfg, align 8, !dbg !42
  %lifetimes = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %lifetimes, align 8, !dbg !42
  %body1 = load i64, ptr %body, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !61
  %locals = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @List.len(i64 %locals), !dbg !61
  %num_locals = alloca i64, align 8, !dbg !61
  store i64 %call, ptr %num_locals, align 8, !dbg !61
    #dbg_declare(ptr %num_locals, !45, !DIExpression(), !62)
  %errors = alloca i64, align 8, !dbg !63
  %call2 = call i64 @List.new(), !dbg !63
  store i64 %call2, ptr %errors, align 8, !dbg !63, !tbaa !5
    #dbg_declare(ptr %errors, !46, !DIExpression(), !64)
  %escape_of = alloca i64, align 8, !dbg !65
  %call3 = call i64 @List.new(), !dbg !65
  store i64 %call3, ptr %escape_of, align 8, !dbg !65, !tbaa !5
    #dbg_declare(ptr %escape_of, !47, !DIExpression(), !66)
  %points_to = alloca i64, align 8, !dbg !67
  %call4 = call i64 @List.new(), !dbg !67
  store i64 %call4, ptr %points_to, align 8, !dbg !67, !tbaa !5
    #dbg_declare(ptr %points_to, !48, !DIExpression(), !68)
  %_ = alloca i64, align 8, !dbg !69
  store i64 0, ptr %_, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_, align 8, !dbg !69
  %cmp = icmp slt i64 %i, %call, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %escape_of5 = load i64, ptr %escape_of, align 8, !dbg !69, !tbaa !5
  %call6 = call i64 @List.push(i64 %escape_of5, i64 0), !dbg !69
  %points_to7 = load i64, ptr %points_to, align 8, !dbg !69, !tbaa !5
  %call8 = call i64 @List.push(i64 %points_to7, i64 0), !dbg !69
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_, align 8, !dbg !69
  %i.next = add i64 %i.cur, 1, !dbg !69
  store i64 %i.next, ptr %_, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.end:                                          ; preds = %for.cond
  %i9 = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i9, align 8, !dbg !70
  br label %for.cond10, !dbg !70

for.cond10:                                       ; preds = %for.inc12, %for.end
  %i14 = load i64, ptr %i9, align 8, !dbg !70
  %cmp15 = icmp slt i64 %i14, %call, !dbg !70
  br i1 %cmp15, label %for.body11, label %for.end13, !dbg !70

for.body11:                                       ; preds = %for.cond10
  %body16 = load i64, ptr %body, align 8, !dbg !71, !tbaa !5
  %s.ptr17 = inttoptr i64 %body16 to ptr, !dbg !71
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !71
  %locals19 = load i64, ptr %field18, align 8, !dbg !71
  %i20 = load i64, ptr %i9, align 8, !dbg !71, !tbaa !5
  %idx = call i64 @List.__index(i64 %locals19, i64 %i20), !dbg !71
  %local = alloca i64, align 8, !dbg !71
  store i64 %idx, ptr %local, align 8, !dbg !71
    #dbg_declare(ptr %local, !49, !DIExpression(), !72)
  %call21 = call i64 @MirLocal.__field_get_kind(i64 %idx), !dbg !73
  %local_kind = alloca i64, align 8, !dbg !73
  store i64 %call21, ptr %local_kind, align 8, !dbg !73
    #dbg_declare(ptr %local_kind, !50, !DIExpression(), !74)
  %eq = icmp eq i64 %call21, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

for.inc12:                                        ; preds = %merge
  %i.cur25 = load i64, ptr %i9, align 8, !dbg !75
  %i.next26 = add i64 %i.cur25, 1, !dbg !75
  store i64 %i.next26, ptr %i9, align 8, !dbg !75
  br label %for.cond10, !dbg !75

for.end13:                                        ; preds = %for.cond10
  %max_iters = alloca i64, align 8, !dbg !76
  store i64 20, ptr %max_iters, align 8, !dbg !76
    #dbg_declare(ptr %max_iters, !51, !DIExpression(), !77)
  %iter = alloca i64, align 8, !dbg !78
  store i64 0, ptr %iter, align 8, !dbg !78, !tbaa !5
    #dbg_declare(ptr %iter, !52, !DIExpression(), !79)
  %changed = alloca i64, align 8, !dbg !80
  store i64 1, ptr %changed, align 8, !dbg !80, !tbaa !5
    #dbg_declare(ptr %changed, !53, !DIExpression(), !81)
  %_27 = alloca i64, align 8, !dbg !82
  store i64 0, ptr %_27, align 8, !dbg !82
  br label %for.cond28, !dbg !82

then:                                             ; preds = %for.body11
  %escape_of22 = load i64, ptr %escape_of, align 8, !dbg !75, !tbaa !5
  %i23 = load i64, ptr %i9, align 8, !dbg !75, !tbaa !5
  %call24 = call i64 @set_u64(i64 %escape_of22, i64 %i23, i64 1, i64 %call), !dbg !75
  store i64 %call24, ptr %escape_of, align 8, !dbg !75, !tbaa !5
  br label %merge, !dbg !75

else:                                             ; preds = %for.body11
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !75
  br label %for.inc12, !dbg !75

for.cond28:                                       ; preds = %for.inc30, %for.end13
  %i32 = load i64, ptr %_27, align 8, !dbg !82
  %cmp33 = icmp slt i64 %i32, 20, !dbg !82
  br i1 %cmp33, label %for.body29, label %for.end31, !dbg !82

for.body29:                                       ; preds = %for.cond28
  %changed34 = load i64, ptr %changed, align 8, !dbg !82, !tbaa !5
  %not.cmp = icmp eq i64 %changed34, 0, !dbg !82
  %not = zext i1 %not.cmp to i64, !dbg !82
  %cond35 = trunc i64 %not to i1, !dbg !82
  br i1 %cond35, label %then36, label %else37, !dbg !82

for.inc30:                                        ; preds = %for.end53
  %i.cur153 = load i64, ptr %_27, align 8, !dbg !83
  %i.next154 = add i64 %i.cur153, 1, !dbg !83
  store i64 %i.next154, ptr %_27, align 8, !dbg !83
  br label %for.cond28, !dbg !83

for.end31:                                        ; preds = %for.cond28
  %body155 = load i64, ptr %body, align 8, !dbg !84, !tbaa !5
  %cfg156 = load i64, ptr %cfg, align 8, !dbg !84, !tbaa !5
  %lifetimes157 = load i64, ptr %lifetimes, align 8, !dbg !84, !tbaa !5
  %escape_of158 = load i64, ptr %escape_of, align 8, !dbg !84, !tbaa !5
  %points_to159 = load i64, ptr %points_to, align 8, !dbg !84, !tbaa !5
  %errors160 = load i64, ptr %errors, align 8, !dbg !84, !tbaa !5
  %call161 = call i64 @build_result(i64 %body155, i64 %cfg156, i64 %lifetimes157, i64 %escape_of158, i64 %points_to159, i64 %errors160, i64 %call), !dbg !84
  ret i64 %call161, !dbg !84

then36:                                           ; preds = %for.body29
  %body39 = load i64, ptr %body, align 8, !dbg !85, !tbaa !5
  %cfg40 = load i64, ptr %cfg, align 8, !dbg !85, !tbaa !5
  %lifetimes41 = load i64, ptr %lifetimes, align 8, !dbg !85, !tbaa !5
  %escape_of42 = load i64, ptr %escape_of, align 8, !dbg !85, !tbaa !5
  %points_to43 = load i64, ptr %points_to, align 8, !dbg !85, !tbaa !5
  %errors44 = load i64, ptr %errors, align 8, !dbg !85, !tbaa !5
  %call45 = call i64 @build_result(i64 %body39, i64 %cfg40, i64 %lifetimes41, i64 %escape_of42, i64 %points_to43, i64 %errors44, i64 %call), !dbg !85
  ret i64 %call45, !dbg !85

else37:                                           ; preds = %for.body29
  br label %merge38, !dbg !85

merge38:                                          ; preds = %else37
  store i64 0, ptr %changed, align 8, !dbg !86, !tbaa !5
  %cfg46 = load i64, ptr %cfg, align 8, !dbg !87, !tbaa !5
  %s.ptr47 = inttoptr i64 %cfg46 to ptr, !dbg !87
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !87
  %rpo_order = load i64, ptr %field48, align 8, !dbg !87
  %call49 = call i64 @List.len(i64 %rpo_order), !dbg !87
  %ri = alloca i64, align 8, !dbg !87
  store i64 0, ptr %ri, align 8, !dbg !87
  br label %for.cond50, !dbg !87

for.cond50:                                       ; preds = %for.inc52, %merge38
  %i54 = load i64, ptr %ri, align 8, !dbg !87
  %cmp55 = icmp slt i64 %i54, %call49, !dbg !87
  br i1 %cmp55, label %for.body51, label %for.end53, !dbg !87

for.body51:                                       ; preds = %for.cond50
  %cfg56 = load i64, ptr %cfg, align 8, !dbg !88, !tbaa !5
  %s.ptr57 = inttoptr i64 %cfg56 to ptr, !dbg !88
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 8, !dbg !88
  %rpo_order59 = load i64, ptr %field58, align 8, !dbg !88
  %ri60 = load i64, ptr %ri, align 8, !dbg !88, !tbaa !5
  %idx61 = call i64 @List.__index(i64 %rpo_order59, i64 %ri60), !dbg !88
  %bid = alloca i64, align 8, !dbg !88
  store i64 %idx61, ptr %bid, align 8, !dbg !88
    #dbg_declare(ptr %bid, !54, !DIExpression(), !89)
  %cfg62 = load i64, ptr %cfg, align 8, !dbg !88, !tbaa !5
  %call63 = call i64 @is_reachable(i64 %cfg62, i64 %idx61), !dbg !88
  %not.cmp64 = icmp eq i64 %call63, 0, !dbg !88
  %not65 = zext i1 %not.cmp64 to i64, !dbg !88
  %cond66 = trunc i64 %not65 to i1, !dbg !88
  br i1 %cond66, label %then67, label %else68, !dbg !88

for.inc52:                                        ; preds = %merge145
  %i.cur150 = load i64, ptr %ri, align 8, !dbg !90
  %i.next151 = add i64 %i.cur150, 1, !dbg !90
  store i64 %i.next151, ptr %ri, align 8, !dbg !90
  br label %for.cond50, !dbg !90

for.end53:                                        ; preds = %for.cond50
  %iter152 = load i64, ptr %iter, align 8, !dbg !83, !tbaa !5
  %add = add i64 %iter152, 1, !dbg !83
  store i64 %add, ptr %iter, align 8, !dbg !83, !tbaa !5
  br label %for.inc30, !dbg !83

then67:                                           ; preds = %for.body51
  br label %merge69, !dbg !91

else68:                                           ; preds = %for.body51
  br label %merge69, !dbg !91

merge69:                                          ; preds = %else68, %then67
  %ifval70 = phi i64 [ 0, %then67 ], [ 0, %else68 ], !dbg !91
  %body71 = load i64, ptr %body, align 8, !dbg !91, !tbaa !5
  %s.ptr72 = inttoptr i64 %body71 to ptr, !dbg !91
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 4, !dbg !91
  %blocks = load i64, ptr %field73, align 8, !dbg !91
  %call74 = call i64 @List.len(i64 %blocks), !dbg !91
  %ge = icmp sge i64 %idx61, %call74, !dbg !91
  %ge.i64 = zext i1 %ge to i64, !dbg !91
  %cond75 = trunc i64 %ge.i64 to i1, !dbg !91
  br i1 %cond75, label %then76, label %else77, !dbg !91

then76:                                           ; preds = %merge69
  br label %merge78, !dbg !92

else77:                                           ; preds = %merge69
  br label %merge78, !dbg !92

merge78:                                          ; preds = %else77, %then76
  %ifval79 = phi i64 [ 0, %then76 ], [ 0, %else77 ], !dbg !92
  %body80 = load i64, ptr %body, align 8, !dbg !93, !tbaa !5
  %s.ptr81 = inttoptr i64 %body80 to ptr, !dbg !93
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !93
  %blocks83 = load i64, ptr %field82, align 8, !dbg !93
  %idx84 = call i64 @List.__index(i64 %blocks83, i64 %idx61), !dbg !93
  %block = alloca i64, align 8, !dbg !93
  store i64 %idx84, ptr %block, align 8, !dbg !93
    #dbg_declare(ptr %block, !55, !DIExpression(), !94)
  %call85 = call i64 @MirBlock.__field_get_stmts(i64 %idx84), !dbg !95
  %block_stmts = alloca i64, align 8, !dbg !95
  store i64 %call85, ptr %block_stmts, align 8, !dbg !95
    #dbg_declare(ptr %block_stmts, !56, !DIExpression(), !96)
  %call86 = call i64 @List.len(i64 %call85), !dbg !97
  %si = alloca i64, align 8, !dbg !97
  store i64 0, ptr %si, align 8, !dbg !97
  br label %for.cond87, !dbg !97

for.cond87:                                       ; preds = %for.inc89, %merge78
  %i91 = load i64, ptr %si, align 8, !dbg !97
  %cmp92 = icmp slt i64 %i91, %call86, !dbg !97
  br i1 %cmp92, label %for.body88, label %for.end90, !dbg !97

for.body88:                                       ; preds = %for.cond87
  %si93 = load i64, ptr %si, align 8, !dbg !98, !tbaa !5
  %call94 = call i64 @List.__index(i64 %call85, i64 %si93), !dbg !98
  %stmt = alloca i64, align 8, !dbg !98
  store i64 %call94, ptr %stmt, align 8, !dbg !98
    #dbg_declare(ptr %stmt, !57, !DIExpression(), !99)
  %body95 = load i64, ptr %body, align 8, !dbg !100, !tbaa !5
  %escape_of96 = load i64, ptr %escape_of, align 8, !dbg !100, !tbaa !5
  %ref = load ptr, ptr %escape_of, align 8, !dbg !100, !tbaa !101
  %points_to97 = load i64, ptr %points_to, align 8, !dbg !100, !tbaa !5
  %ref98 = load ptr, ptr %points_to, align 8, !dbg !100, !tbaa !101
  %call99 = call i64 @process_stmt(i64 %call94, i64 %body95, ptr %ref, ptr %ref98, i64 %call), !dbg !100
  %r = alloca i64, align 8, !dbg !100
  store i64 %call99, ptr %r, align 8, !dbg !100
    #dbg_declare(ptr %r, !58, !DIExpression(), !103)
  %s.ptr100 = inttoptr i64 %call99 to ptr, !dbg !100
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !100
  %esc_changed = load i64, ptr %field101, align 8, !dbg !100
  %cond102 = trunc i64 %esc_changed to i1, !dbg !100
  br i1 %cond102, label %then103, label %else104, !dbg !100

for.inc89:                                        ; preds = %merge114
  %i.cur118 = load i64, ptr %si, align 8, !dbg !104
  %i.next119 = add i64 %i.cur118, 1, !dbg !104
  store i64 %i.next119, ptr %si, align 8, !dbg !104
  br label %for.cond87, !dbg !104

for.end90:                                        ; preds = %for.cond87
  %call120 = call i64 @MirBlock.__field_get_terminator(i64 %idx84), !dbg !105
  %block_term = alloca i64, align 8, !dbg !105
  store i64 %call120, ptr %block_term, align 8, !dbg !105
    #dbg_declare(ptr %block_term, !59, !DIExpression(), !106)
  %body121 = load i64, ptr %body, align 8, !dbg !107, !tbaa !5
  %escape_of122 = load i64, ptr %escape_of, align 8, !dbg !107, !tbaa !5
  %ref123 = load ptr, ptr %escape_of, align 8, !dbg !107, !tbaa !101
  %points_to124 = load i64, ptr %points_to, align 8, !dbg !107, !tbaa !5
  %ref125 = load ptr, ptr %points_to, align 8, !dbg !107, !tbaa !101
  %call126 = call i64 @process_term(i64 %call120, i64 %body121, ptr %ref123, ptr %ref125, i64 %call), !dbg !107
  %r127 = alloca i64, align 8, !dbg !107
  store i64 %call126, ptr %r127, align 8, !dbg !107
    #dbg_declare(ptr %r127, !60, !DIExpression(), !108)
  %s.ptr128 = inttoptr i64 %call126 to ptr, !dbg !107
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 2, !dbg !107
  %esc_changed130 = load i64, ptr %field129, align 8, !dbg !107
  %cond131 = trunc i64 %esc_changed130 to i1, !dbg !107
  br i1 %cond131, label %then132, label %else133, !dbg !107

then103:                                          ; preds = %for.body88
  %s.ptr106 = inttoptr i64 %call99 to ptr, !dbg !109
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 0, !dbg !109
  %new_escape = load i64, ptr %field107, align 8, !dbg !109
  store i64 %new_escape, ptr %escape_of, align 8, !dbg !109, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !110, !tbaa !5
  br label %merge105, !dbg !110

else104:                                          ; preds = %for.body88
  br label %merge105, !dbg !110

merge105:                                         ; preds = %else104, %then103
  %ifval108 = phi i64 [ 1, %then103 ], [ 0, %else104 ], !dbg !110
  %s.ptr109 = inttoptr i64 %call99 to ptr, !dbg !110
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 3, !dbg !110
  %pts_changed = load i64, ptr %field110, align 8, !dbg !110
  %cond111 = trunc i64 %pts_changed to i1, !dbg !110
  br i1 %cond111, label %then112, label %else113, !dbg !110

then112:                                          ; preds = %merge105
  %s.ptr115 = inttoptr i64 %call99 to ptr, !dbg !111
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 1, !dbg !111
  %new_points_to = load i64, ptr %field116, align 8, !dbg !111
  store i64 %new_points_to, ptr %points_to, align 8, !dbg !111, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !104, !tbaa !5
  br label %merge114, !dbg !104

else113:                                          ; preds = %merge105
  br label %merge114, !dbg !104

merge114:                                         ; preds = %else113, %then112
  %ifval117 = phi i64 [ 1, %then112 ], [ 0, %else113 ], !dbg !104
  br label %for.inc89, !dbg !104

then132:                                          ; preds = %for.end90
  %s.ptr135 = inttoptr i64 %call126 to ptr, !dbg !112
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 0, !dbg !112
  %new_escape137 = load i64, ptr %field136, align 8, !dbg !112
  store i64 %new_escape137, ptr %escape_of, align 8, !dbg !112, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !113, !tbaa !5
  br label %merge134, !dbg !113

else133:                                          ; preds = %for.end90
  br label %merge134, !dbg !113

merge134:                                         ; preds = %else133, %then132
  %ifval138 = phi i64 [ 1, %then132 ], [ 0, %else133 ], !dbg !113
  %s.ptr139 = inttoptr i64 %call126 to ptr, !dbg !113
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 3, !dbg !113
  %pts_changed141 = load i64, ptr %field140, align 8, !dbg !113
  %cond142 = trunc i64 %pts_changed141 to i1, !dbg !113
  br i1 %cond142, label %then143, label %else144, !dbg !113

then143:                                          ; preds = %merge134
  %s.ptr146 = inttoptr i64 %call126 to ptr, !dbg !114
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 1, !dbg !114
  %new_points_to148 = load i64, ptr %field147, align 8, !dbg !114
  store i64 %new_points_to148, ptr %points_to, align 8, !dbg !114, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !90, !tbaa !5
  br label %merge145, !dbg !90

else144:                                          ; preds = %merge134
  br label %merge145, !dbg !90

merge145:                                         ; preds = %else144, %then143
  %ifval149 = phi i64 [ 1, %then143 ], [ 0, %else144 ], !dbg !90
  br label %for.inc52, !dbg !90
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @MirLocal.__field_get_kind(i64)

declare i64 @set_u64(i64, i64, i64, i64)

define internal i64 @build_result(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !115 {
entry:
  %body = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %body, align 8, !dbg !127
  %cfg = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %cfg, align 8, !dbg !127
  %lifetimes = alloca i64, align 8, !dbg !127
  store i64 %2, ptr %lifetimes, align 8, !dbg !127
  %escape_of = alloca i64, align 8, !dbg !127
  store i64 %3, ptr %escape_of, align 8, !dbg !127
  %points_to = alloca i64, align 8, !dbg !127
  store i64 %4, ptr %points_to, align 8, !dbg !127
  %errors = alloca i64, align 8, !dbg !127
  store i64 %5, ptr %errors, align 8, !dbg !127
  %num_locals = alloca i64, align 8, !dbg !127
  store i64 %6, ptr %num_locals, align 8, !dbg !127
  %errs = alloca i64, align 8, !dbg !135
  %errors1 = load i64, ptr %errors, align 8, !dbg !135, !tbaa !5
  store i64 %errors1, ptr %errs, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %errs, !117, !DIExpression(), !136)
  %promotable = alloca i64, align 8, !dbg !137
  store i64 0, ptr %promotable, align 8, !dbg !137, !tbaa !5
    #dbg_declare(ptr %promotable, !118, !DIExpression(), !138)
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !139, !tbaa !5
  %lid = alloca i64, align 8, !dbg !139
  store i64 0, ptr %lid, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %lid, align 8, !dbg !139
  %cmp = icmp slt i64 %i, %num_locals2, !dbg !139
  br i1 %cmp, label %for.body, label %for.end, !dbg !139

for.body:                                         ; preds = %for.cond
  %body3 = load i64, ptr %body, align 8, !dbg !140, !tbaa !5
  %s.ptr = inttoptr i64 %body3 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !140
  %locals = load i64, ptr %field, align 8, !dbg !140
  %lid4 = load i64, ptr %lid, align 8, !dbg !140, !tbaa !5
  %idx = call i64 @List.__index(i64 %locals, i64 %lid4), !dbg !140
  %local = alloca i64, align 8, !dbg !140
  store i64 %idx, ptr %local, align 8, !dbg !140
    #dbg_declare(ptr %local, !119, !DIExpression(), !141)
  %call = call i64 @MirLocal.__field_get_name(i64 %idx), !dbg !142
  %local_name = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %local_name, align 8, !dbg !142
    #dbg_declare(ptr %local_name, !120, !DIExpression(), !143)
  %escape_of5 = load i64, ptr %escape_of, align 8, !dbg !144, !tbaa !5
  %lid6 = load i64, ptr %lid, align 8, !dbg !144, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %escape_of5, i64 %lid6), !dbg !144
  %esc = alloca i64, align 8, !dbg !144
  store i64 %tget, ptr %esc, align 8, !dbg !144
    #dbg_declare(ptr %esc, !121, !DIExpression(), !145)
  %lifetimes7 = load i64, ptr %lifetimes, align 8, !dbg !146, !tbaa !5
  %s.ptr8 = inttoptr i64 %lifetimes7 to ptr, !dbg !146
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !146
  %scope_of = load i64, ptr %field9, align 8, !dbg !146
  %lid10 = load i64, ptr %lid, align 8, !dbg !146, !tbaa !5
  %idx11 = call i64 @List.__index(i64 %scope_of, i64 %lid10), !dbg !146
  %scope = alloca i64, align 8, !dbg !146
  store i64 %idx11, ptr %scope, align 8, !dbg !146
    #dbg_declare(ptr %scope, !122, !DIExpression(), !147)
  %gt = icmp sgt i64 %idx11, 0, !dbg !146
  %gt.i64 = zext i1 %gt to i64, !dbg !146
  %cond = trunc i64 %gt.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

for.inc:                                          ; preds = %merge98
  %i.cur108 = load i64, ptr %lid, align 8, !dbg !148
  %i.next109 = add i64 %i.cur108, 1, !dbg !148
  store i64 %i.next109, ptr %lid, align 8, !dbg !148
  br label %for.cond, !dbg !148

for.end:                                          ; preds = %for.cond
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !149
  %errs111 = load i64, ptr %errs, align 8, !dbg !149, !tbaa !5
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !149
  store i64 %errs111, ptr %field112, align 8, !dbg !149
  %escape_of113 = load i64, ptr %escape_of, align 8, !dbg !149, !tbaa !5
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !149
  store i64 %escape_of113, ptr %field114, align 8, !dbg !149
  %points_to115 = load i64, ptr %points_to, align 8, !dbg !149, !tbaa !5
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !149
  store i64 %points_to115, ptr %field116, align 8, !dbg !149
  %promotable117 = load i64, ptr %promotable, align 8, !dbg !149, !tbaa !5
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 3, !dbg !149
  store i64 %promotable117, ptr %field118, align 8, !dbg !149
  %num_locals119 = load i64, ptr %num_locals, align 8, !dbg !149, !tbaa !5
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 4, !dbg !149
  store i64 %num_locals119, ptr %field120, align 8, !dbg !149
  %struct.i64121 = ptrtoint ptr %struct110 to i64, !dbg !149
  ret i64 %struct.i64121, !dbg !149

then:                                             ; preds = %for.body
  %eq = icmp eq i64 %tget, 2, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond12, label %then13, label %else14, !dbg !146

else:                                             ; preds = %for.body
  br label %merge, !dbg !146

merge:                                            ; preds = %else, %merge15
  %ifval26 = phi i64 [ %ifval, %merge15 ], [ 0, %else ], !dbg !146
  %gt27 = icmp sgt i64 %idx11, 0, !dbg !146
  %gt.i6428 = zext i1 %gt27 to i64, !dbg !146
  %cond29 = trunc i64 %gt.i6428 to i1, !dbg !146
  br i1 %cond29, label %then30, label %else31, !dbg !146

then13:                                           ; preds = %then
  %errs16 = load i64, ptr %errs, align 8, !dbg !146, !tbaa !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %struct17 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 1, !dbg !146
  store i64 0, ptr %field18, align 8, !dbg !146
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 2, !dbg !146
  store i64 0, ptr %field19, align 8, !dbg !146
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 3, !dbg !146
  store i64 0, ptr %field20, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct17 to i64, !dbg !146
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 %struct.i64, ptr %field21, align 8, !dbg !146
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 %call, ptr %field22, align 8, !dbg !146
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !146
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !146
  %struct.i6424 = ptrtoint ptr %struct to i64, !dbg !146
  %call25 = call i64 @List.push(i64 %errs16, i64 %struct.i6424), !dbg !146
  br label %merge15, !dbg !146

else14:                                           ; preds = %then
  br label %merge15, !dbg !146

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call25, %then13 ], [ 0, %else14 ], !dbg !146
  br label %merge, !dbg !146

then30:                                           ; preds = %merge
  %points_to33 = load i64, ptr %points_to, align 8, !dbg !150, !tbaa !5
  %lid34 = load i64, ptr %lid, align 8, !dbg !150, !tbaa !5
  %tget35 = call i64 @__typed_list_get_8(i64 %points_to33, i64 %lid34), !dbg !150
  %pts = alloca i64, align 8, !dbg !150
  store i64 %tget35, ptr %pts, align 8, !dbg !150
    #dbg_declare(ptr %pts, !123, !DIExpression(), !151)
  %num_locals36 = load i64, ptr %num_locals, align 8, !dbg !152, !tbaa !5
  %target_lid = alloca i64, align 8, !dbg !152
  store i64 0, ptr %target_lid, align 8, !dbg !152
  br label %for.cond37, !dbg !152

else31:                                           ; preds = %merge
  br label %merge32, !dbg !153

merge32:                                          ; preds = %else31, %for.end40
  %ifval92 = phi i64 [ 0, %for.end40 ], [ 0, %else31 ], !dbg !153
  %gt93 = icmp sgt i64 %idx11, 0, !dbg !153
  %gt.i6494 = zext i1 %gt93 to i64, !dbg !153
  %cond95 = trunc i64 %gt.i6494 to i1, !dbg !153
  br i1 %cond95, label %then96, label %else97, !dbg !153

for.cond37:                                       ; preds = %for.inc39, %then30
  %i41 = load i64, ptr %target_lid, align 8, !dbg !152
  %cmp42 = icmp slt i64 %i41, %num_locals36, !dbg !152
  br i1 %cmp42, label %for.body38, label %for.end40, !dbg !152

for.body38:                                       ; preds = %for.cond37
  %target_lid43 = load i64, ptr %target_lid, align 8, !dbg !152, !tbaa !5
  %call44 = call i64 @has_bit(i64 %tget35, i64 %target_lid43), !dbg !152
  %cond45 = trunc i64 %call44 to i1, !dbg !152
  br i1 %cond45, label %then46, label %else47, !dbg !152

for.inc39:                                        ; preds = %merge48
  %i.cur = load i64, ptr %target_lid, align 8, !dbg !153
  %i.next = add i64 %i.cur, 1, !dbg !153
  store i64 %i.next, ptr %target_lid, align 8, !dbg !153
  br label %for.cond37, !dbg !153

for.end40:                                        ; preds = %for.cond37
  br label %merge32, !dbg !153

then46:                                           ; preds = %for.body38
  %lifetimes49 = load i64, ptr %lifetimes, align 8, !dbg !154, !tbaa !5
  %s.ptr50 = inttoptr i64 %lifetimes49 to ptr, !dbg !154
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !154
  %scope_of52 = load i64, ptr %field51, align 8, !dbg !154
  %target_lid53 = load i64, ptr %target_lid, align 8, !dbg !154, !tbaa !5
  %idx54 = call i64 @List.__index(i64 %scope_of52, i64 %target_lid53), !dbg !154
  %target_scope = alloca i64, align 8, !dbg !154
  store i64 %idx54, ptr %target_scope, align 8, !dbg !154
    #dbg_declare(ptr %target_scope, !124, !DIExpression(), !155)
  %gt55 = icmp sgt i64 %idx54, 0, !dbg !154
  %gt.i6456 = zext i1 %gt55 to i64, !dbg !154
  %cond57 = trunc i64 %gt.i6456 to i1, !dbg !154
  br i1 %cond57, label %then58, label %else59, !dbg !154

else47:                                           ; preds = %for.body38
  br label %merge48, !dbg !153

merge48:                                          ; preds = %else47, %merge60
  %ifval91 = phi i64 [ %ifval90, %merge60 ], [ 0, %else47 ], !dbg !153
  br label %for.inc39, !dbg !153

then58:                                           ; preds = %then46
  %ne = icmp ne i64 %idx54, %idx11, !dbg !154
  %ne.i64 = zext i1 %ne to i64, !dbg !154
  %cond61 = trunc i64 %ne.i64 to i1, !dbg !154
  br i1 %cond61, label %then62, label %else63, !dbg !154

else59:                                           ; preds = %then46
  br label %merge60, !dbg !153

merge60:                                          ; preds = %else59, %merge64
  %ifval90 = phi i64 [ %ifval89, %merge64 ], [ 0, %else59 ], !dbg !153
  br label %merge48, !dbg !153

then62:                                           ; preds = %then58
  %ge = icmp sge i64 %tget, 1, !dbg !154
  %ge.i64 = zext i1 %ge to i64, !dbg !154
  %cond65 = trunc i64 %ge.i64 to i1, !dbg !154
  br i1 %cond65, label %then66, label %else67, !dbg !154

else63:                                           ; preds = %then58
  br label %merge64, !dbg !153

merge64:                                          ; preds = %else63, %merge68
  %ifval89 = phi i64 [ %ifval88, %merge68 ], [ 0, %else63 ], !dbg !153
  br label %merge60, !dbg !153

then66:                                           ; preds = %then62
  %body69 = load i64, ptr %body, align 8, !dbg !156, !tbaa !5
  %s.ptr70 = inttoptr i64 %body69 to ptr, !dbg !156
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !156
  %locals72 = load i64, ptr %field71, align 8, !dbg !156
  %target_lid73 = load i64, ptr %target_lid, align 8, !dbg !156, !tbaa !5
  %idx74 = call i64 @List.__index(i64 %locals72, i64 %target_lid73), !dbg !156
  %target_local = alloca i64, align 8, !dbg !156
  store i64 %idx74, ptr %target_local, align 8, !dbg !156
    #dbg_declare(ptr %target_local, !125, !DIExpression(), !157)
  %call75 = call i64 @MirLocal.__field_get_name(i64 %idx74), !dbg !153
  %target_name = alloca i64, align 8, !dbg !153
  store i64 %call75, ptr %target_name, align 8, !dbg !153
    #dbg_declare(ptr %target_name, !126, !DIExpression(), !158)
  %errs76 = load i64, ptr %errs, align 8, !dbg !153, !tbaa !5
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !153
  store i64 0, ptr %field79, align 8, !dbg !153
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct78, i32 0, i32 2, !dbg !153
  store i64 0, ptr %field80, align 8, !dbg !153
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct78, i32 0, i32 3, !dbg !153
  store i64 0, ptr %field81, align 8, !dbg !153
  %struct.i6482 = ptrtoint ptr %struct78 to i64, !dbg !153
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !153
  store i64 %struct.i6482, ptr %field83, align 8, !dbg !153
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !153
  store i64 %call, ptr %field84, align 8, !dbg !153
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !153
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field85, align 8, !dbg !153
  %struct.i6486 = ptrtoint ptr %struct77 to i64, !dbg !153
  %call87 = call i64 @List.push(i64 %errs76, i64 %struct.i6486), !dbg !153
  br label %merge68, !dbg !153

else67:                                           ; preds = %then62
  br label %merge68, !dbg !153

merge68:                                          ; preds = %else67, %then66
  %ifval88 = phi i64 [ %call87, %then66 ], [ 0, %else67 ], !dbg !153
  br label %merge64, !dbg !153

then96:                                           ; preds = %merge32
  %eq99 = icmp eq i64 %tget, 0, !dbg !153
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !153
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !153
  br i1 %cond101, label %then102, label %else103, !dbg !153

else97:                                           ; preds = %merge32
  br label %merge98, !dbg !148

merge98:                                          ; preds = %else97, %merge104
  %ifval107 = phi i64 [ %ifval106, %merge104 ], [ 0, %else97 ], !dbg !148
  br label %for.inc, !dbg !148

then102:                                          ; preds = %then96
  %promotable105 = load i64, ptr %promotable, align 8, !dbg !148, !tbaa !5
  %add = add i64 %promotable105, 1, !dbg !148
  store i64 %add, ptr %promotable, align 8, !dbg !148, !tbaa !5
  br label %merge104, !dbg !148

else103:                                          ; preds = %then96
  br label %merge104, !dbg !148

merge104:                                         ; preds = %else103, %then102
  %ifval106 = phi i64 [ %add, %then102 ], [ 0, %else103 ], !dbg !148
  br label %merge98, !dbg !148
}

declare i64 @is_reachable(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

define internal i64 @process_stmt(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !159 {
entry:
  %stmt = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %stmt, align 8, !dbg !160
  %body = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %body, align 8, !dbg !160
  %escape_of = alloca i64, align 8, !dbg !160
  store i64 %2, ptr %escape_of, align 8, !dbg !160
  %points_to = alloca i64, align 8, !dbg !160
  store i64 %3, ptr %points_to, align 8, !dbg !160
  %num_locals = alloca i64, align 8, !dbg !160
  store i64 %4, ptr %num_locals, align 8, !dbg !160
  %stmt1 = load i64, ptr %stmt, align 8, !dbg !160, !tbaa !5
  %s.ptr = inttoptr i64 %stmt1 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !160
  %kind = load i64, ptr %field, align 8, !dbg !160
  %match.res = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res, align 8, !dbg !160
  %tag = and i64 %kind, 255, !dbg !160
  %match.cmp = icmp eq i64 %tag, 0, !dbg !160
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !160

match.end:                                        ; preds = %match.next17
  %match.val = load i64, ptr %match.res, align 8, !dbg !162
  %escape_of31 = load i64, ptr %escape_of, align 8, !dbg !163, !tbaa !5
  %points_to32 = load i64, ptr %points_to, align 8, !dbg !163, !tbaa !5
  %num_locals33 = load i64, ptr %num_locals, align 8, !dbg !163, !tbaa !5
  %call34 = call i64 @no_change(i64 %escape_of31, i64 %points_to32, i64 %num_locals33), !dbg !163
  ret i64 %call34, !dbg !163

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !160
  %body2 = load i64, ptr %body, align 8, !dbg !164, !tbaa !5
  %escape_of3 = load i64, ptr %escape_of, align 8, !dbg !164, !tbaa !5
  %points_to4 = load i64, ptr %points_to, align 8, !dbg !164, !tbaa !5
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !164, !tbaa !5
  %call = call i64 @process_assign(i64 %payload, i64 %body2, i64 %escape_of3, i64 %points_to4, i64 %num_locals5), !dbg !164
  ret i64 %call, !dbg !164

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !164
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !164

match.arm6:                                       ; preds = %match.next
  %payload9 = ashr i64 %kind, 8, !dbg !164
  %body10 = load i64, ptr %body, align 8, !dbg !165, !tbaa !5
  %escape_of11 = load i64, ptr %escape_of, align 8, !dbg !165, !tbaa !5
  %points_to12 = load i64, ptr %points_to, align 8, !dbg !165, !tbaa !5
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !165, !tbaa !5
  %call14 = call i64 @process_call(i64 %payload9, i64 %body10, i64 %escape_of11, i64 %points_to12, i64 %num_locals13), !dbg !165
  ret i64 %call14, !dbg !165

match.next8:                                      ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 3, !dbg !165
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !165

match.arm15:                                      ; preds = %match.next8
  %payload18 = ashr i64 %kind, 8, !dbg !165
  %body19 = load i64, ptr %body, align 8, !dbg !166, !tbaa !5
  %escape_of20 = load i64, ptr %escape_of, align 8, !dbg !166, !tbaa !5
  %points_to21 = load i64, ptr %points_to, align 8, !dbg !166, !tbaa !5
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !166, !tbaa !5
  %call23 = call i64 @process_phi(i64 %payload18, i64 %body19, i64 %escape_of20, i64 %points_to21, i64 %num_locals22), !dbg !166
  ret i64 %call23, !dbg !166

match.next17:                                     ; preds = %match.next8
  %match.cmp25 = icmp eq i64 %tag, 2, !dbg !166
  br i1 %match.cmp25, label %match.arm24, label %match.end, !dbg !166

match.arm24:                                      ; preds = %match.next17
  %payload26 = ashr i64 %kind, 8, !dbg !166
  %escape_of27 = load i64, ptr %escape_of, align 8, !dbg !162, !tbaa !5
  %points_to28 = load i64, ptr %points_to, align 8, !dbg !162, !tbaa !5
  %num_locals29 = load i64, ptr %num_locals, align 8, !dbg !162, !tbaa !5
  %call30 = call i64 @no_change(i64 %escape_of27, i64 %points_to28, i64 %num_locals29), !dbg !162
  ret i64 %call30, !dbg !162
}

declare i64 @MirBlock.__field_get_terminator(i64)

define internal i64 @process_term(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !167 {
entry:
  %term = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %term, align 8, !dbg !175
  %body = alloca i64, align 8, !dbg !175
  store i64 %1, ptr %body, align 8, !dbg !175
  %escape_of = alloca i64, align 8, !dbg !175
  store i64 %2, ptr %escape_of, align 8, !dbg !175
  %points_to = alloca i64, align 8, !dbg !175
  store i64 %3, ptr %points_to, align 8, !dbg !175
  %num_locals = alloca i64, align 8, !dbg !175
  store i64 %4, ptr %num_locals, align 8, !dbg !175
  %term1 = load i64, ptr %term, align 8, !dbg !175, !tbaa !5
  %s.ptr = inttoptr i64 %term1 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %kind = load i64, ptr %field, align 8, !dbg !175
  %match.res = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res, align 8, !dbg !175
  %tag = and i64 %kind, 255, !dbg !175
  %match.cmp = icmp eq i64 %tag, 3, !dbg !175
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !175

match.end:                                        ; preds = %match.next86, %match.end11
  %match.val98 = load i64, ptr %match.res, align 8, !dbg !191
  %escape_of99 = load i64, ptr %escape_of, align 8, !dbg !192, !tbaa !5
  %points_to100 = load i64, ptr %points_to, align 8, !dbg !192, !tbaa !5
  %num_locals101 = load i64, ptr %num_locals, align 8, !dbg !192, !tbaa !5
  %call102 = call i64 @no_change(i64 %escape_of99, i64 %points_to100, i64 %num_locals101), !dbg !192
  ret i64 %call102, !dbg !192

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %kind, 8, !dbg !175
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !175
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !175
  %has_value = load i64, ptr %field3, align 8, !dbg !175
  %not.cmp = icmp eq i64 %has_value, 0, !dbg !175
  %not = zext i1 %not.cmp to i64, !dbg !175
  %cond = trunc i64 %not to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

match.next:                                       ; preds = %entry
  %match.cmp69 = icmp eq i64 %tag, 1, !dbg !193
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !193

then:                                             ; preds = %match.arm
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !194, !tbaa !5
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !194, !tbaa !5
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !194, !tbaa !5
  %call = call i64 @no_change(i64 %escape_of4, i64 %points_to5, i64 %num_locals6), !dbg !194
  ret i64 %call, !dbg !194

else:                                             ; preds = %match.arm
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !194
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !194
  %value = load i64, ptr %field8, align 8, !dbg !194
  %match.res9 = alloca i64, align 8, !dbg !194
  store i64 0, ptr %match.res9, align 8, !dbg !194
  %tag10 = and i64 %value, 255, !dbg !194
  %match.cmp13 = icmp eq i64 %tag10, 1, !dbg !194
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !194

match.end11:                                      ; preds = %match.next14
  %match.val = load i64, ptr %match.res9, align 8, !dbg !193
  store i64 %match.val, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.arm12:                                      ; preds = %merge
  %payload15 = ashr i64 %value, 8, !dbg !194
  %s.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !195
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !195
  %local_id = load i64, ptr %field17, align 8, !dbg !195
  %lid = alloca i64, align 8, !dbg !195
  store i64 %local_id, ptr %lid, align 8, !dbg !195
    #dbg_declare(ptr %lid, !169, !DIExpression(), !196)
  %num_locals18 = load i64, ptr %num_locals, align 8, !dbg !195, !tbaa !5
  %ge = icmp sge i64 %local_id, %num_locals18, !dbg !195
  %ge.i64 = zext i1 %ge to i64, !dbg !195
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !195
  br i1 %cond19, label %then20, label %else21, !dbg !195

match.next14:                                     ; preds = %merge
  %match.cmp62 = icmp eq i64 %tag10, 0, !dbg !197
  br i1 %match.cmp62, label %match.arm61, label %match.end11, !dbg !197

then20:                                           ; preds = %match.arm12
  %escape_of23 = load i64, ptr %escape_of, align 8, !dbg !198, !tbaa !5
  %points_to24 = load i64, ptr %points_to, align 8, !dbg !198, !tbaa !5
  %num_locals25 = load i64, ptr %num_locals, align 8, !dbg !198, !tbaa !5
  %call26 = call i64 @no_change(i64 %escape_of23, i64 %points_to24, i64 %num_locals25), !dbg !198
  ret i64 %call26, !dbg !198

else21:                                           ; preds = %match.arm12
  br label %merge22, !dbg !198

merge22:                                          ; preds = %else21
  %new_esc = alloca i64, align 8, !dbg !199
  %escape_of27 = load i64, ptr %escape_of, align 8, !dbg !199, !tbaa !5
  %num_locals28 = load i64, ptr %num_locals, align 8, !dbg !199, !tbaa !5
  %call29 = call i64 @copy_u64_list(i64 %escape_of27, i64 %num_locals28), !dbg !199
  store i64 %call29, ptr %new_esc, align 8, !dbg !199, !tbaa !5
    #dbg_declare(ptr %new_esc, !170, !DIExpression(), !200)
  %esc_changed = alloca i64, align 8, !dbg !201
  store i64 0, ptr %esc_changed, align 8, !dbg !201, !tbaa !5
    #dbg_declare(ptr %esc_changed, !171, !DIExpression(), !202)
  %new_esc30 = load i64, ptr %new_esc, align 8, !dbg !203, !tbaa !5
  %idx = call i64 @List.__index(i64 %new_esc30, i64 %local_id), !dbg !203
  %old = alloca i64, align 8, !dbg !203
  store i64 %idx, ptr %old, align 8, !dbg !203
    #dbg_declare(ptr %old, !172, !DIExpression(), !204)
  %call31 = call i64 @escape_join(i64 %idx, i64 2), !dbg !205
  %joined = alloca i64, align 8, !dbg !205
  store i64 %call31, ptr %joined, align 8, !dbg !205
    #dbg_declare(ptr %joined, !173, !DIExpression(), !206)
  %ne = icmp ne i64 %call31, %idx, !dbg !205
  %ne.i64 = zext i1 %ne to i64, !dbg !205
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !205
  br i1 %cond32, label %then33, label %else34, !dbg !205

then33:                                           ; preds = %merge22
  %new_esc36 = load i64, ptr %new_esc, align 8, !dbg !207, !tbaa !5
  %num_locals37 = load i64, ptr %num_locals, align 8, !dbg !207, !tbaa !5
  %call38 = call i64 @set_u64(i64 %new_esc36, i64 %local_id, i64 %call31, i64 %num_locals37), !dbg !207
  store i64 %call38, ptr %new_esc, align 8, !dbg !207, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !208, !tbaa !5
  br label %merge35, !dbg !208

else34:                                           ; preds = %merge22
  br label %merge35, !dbg !208

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !208
  %new_esc39 = load i64, ptr %new_esc, align 8, !dbg !209, !tbaa !5
  %ref = load ptr, ptr %new_esc, align 8, !dbg !209, !tbaa !101
  %points_to40 = load i64, ptr %points_to, align 8, !dbg !209, !tbaa !5
  %num_locals41 = load i64, ptr %num_locals, align 8, !dbg !209, !tbaa !5
  %call42 = call i64 @propagate_escape_to_pointees(i64 %local_id, i64 2, ptr %ref, i64 %points_to40, i64 %num_locals41), !dbg !209
  %r = alloca i64, align 8, !dbg !209
  store i64 %call42, ptr %r, align 8, !dbg !209
    #dbg_declare(ptr %r, !174, !DIExpression(), !210)
  %s.ptr43 = inttoptr i64 %call42 to ptr, !dbg !209
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !209
  %changed = load i64, ptr %field44, align 8, !dbg !209
  %cond45 = trunc i64 %changed to i1, !dbg !209
  br i1 %cond45, label %then46, label %else47, !dbg !209

then46:                                           ; preds = %merge35
  %s.ptr49 = inttoptr i64 %call42 to ptr, !dbg !211
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !211
  %result = load i64, ptr %field50, align 8, !dbg !211
  store i64 %result, ptr %new_esc, align 8, !dbg !211, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !212, !tbaa !5
  br label %merge48, !dbg !212

else47:                                           ; preds = %merge35
  br label %merge48, !dbg !212

merge48:                                          ; preds = %else47, %then46
  %ifval51 = phi i64 [ 1, %then46 ], [ 0, %else47 ], !dbg !212
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !197
  %new_esc52 = load i64, ptr %new_esc, align 8, !dbg !197, !tbaa !5
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !197
  store i64 %new_esc52, ptr %field53, align 8, !dbg !197
  %points_to54 = load i64, ptr %points_to, align 8, !dbg !197, !tbaa !5
  %num_locals55 = load i64, ptr %num_locals, align 8, !dbg !197, !tbaa !5
  %call56 = call i64 @copy_u64_list(i64 %points_to54, i64 %num_locals55), !dbg !197
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !197
  store i64 %call56, ptr %field57, align 8, !dbg !197
  %esc_changed58 = load i64, ptr %esc_changed, align 8, !dbg !197, !tbaa !5
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !197
  store i64 %esc_changed58, ptr %field59, align 8, !dbg !197
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !197
  store i64 0, ptr %field60, align 8, !dbg !197
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !197
  ret i64 %struct.i64, !dbg !197

match.arm61:                                      ; preds = %match.next14
  %payload63 = ashr i64 %value, 8, !dbg !197
  %escape_of64 = load i64, ptr %escape_of, align 8, !dbg !193, !tbaa !5
  %points_to65 = load i64, ptr %points_to, align 8, !dbg !193, !tbaa !5
  %num_locals66 = load i64, ptr %num_locals, align 8, !dbg !193, !tbaa !5
  %call67 = call i64 @no_change(i64 %escape_of64, i64 %points_to65, i64 %num_locals66), !dbg !193
  ret i64 %call67, !dbg !193

match.arm68:                                      ; preds = %match.next
  %payload71 = ashr i64 %kind, 8, !dbg !193
  %escape_of72 = load i64, ptr %escape_of, align 8, !dbg !213, !tbaa !5
  %points_to73 = load i64, ptr %points_to, align 8, !dbg !213, !tbaa !5
  %num_locals74 = load i64, ptr %num_locals, align 8, !dbg !213, !tbaa !5
  %call75 = call i64 @no_change(i64 %escape_of72, i64 %points_to73, i64 %num_locals74), !dbg !213
  ret i64 %call75, !dbg !213

match.next70:                                     ; preds = %match.next
  %match.cmp77 = icmp eq i64 %tag, 2, !dbg !213
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !213

match.arm76:                                      ; preds = %match.next70
  %payload79 = ashr i64 %kind, 8, !dbg !213
  %escape_of80 = load i64, ptr %escape_of, align 8, !dbg !214, !tbaa !5
  %points_to81 = load i64, ptr %points_to, align 8, !dbg !214, !tbaa !5
  %num_locals82 = load i64, ptr %num_locals, align 8, !dbg !214, !tbaa !5
  %call83 = call i64 @no_change(i64 %escape_of80, i64 %points_to81, i64 %num_locals82), !dbg !214
  ret i64 %call83, !dbg !214

match.next78:                                     ; preds = %match.next70
  %match.cmp85 = icmp eq i64 %tag, 4, !dbg !214
  br i1 %match.cmp85, label %match.arm84, label %match.next86, !dbg !214

match.arm84:                                      ; preds = %match.next78
  %payload87 = ashr i64 %kind, 8, !dbg !214
  %escape_of88 = load i64, ptr %escape_of, align 8, !dbg !215, !tbaa !5
  %points_to89 = load i64, ptr %points_to, align 8, !dbg !215, !tbaa !5
  %num_locals90 = load i64, ptr %num_locals, align 8, !dbg !215, !tbaa !5
  %call91 = call i64 @no_change(i64 %escape_of88, i64 %points_to89, i64 %num_locals90), !dbg !215
  ret i64 %call91, !dbg !215

match.next86:                                     ; preds = %match.next78
  %match.cmp93 = icmp eq i64 %tag, 0, !dbg !215
  br i1 %match.cmp93, label %match.arm92, label %match.end, !dbg !215

match.arm92:                                      ; preds = %match.next86
  %escape_of94 = load i64, ptr %escape_of, align 8, !dbg !191, !tbaa !5
  %points_to95 = load i64, ptr %points_to, align 8, !dbg !191, !tbaa !5
  %num_locals96 = load i64, ptr %num_locals, align 8, !dbg !191, !tbaa !5
  %call97 = call i64 @no_change(i64 %escape_of94, i64 %points_to95, i64 %num_locals96), !dbg !191
  ret i64 %call97, !dbg !191
}

define i64 @StmtResult.__field_get_new_escape(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !84
  %new_escape = load i64, ptr %f.ptr, align 8, !dbg !84
  ret i64 %new_escape, !dbg !84
}

define i64 @StmtResult.__field_set_new_escape(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !84
  store i64 %1, ptr %f.ptr, align 8, !dbg !84
  ret i64 0, !dbg !84
}

define i64 @StmtResult.__field_get_new_points_to(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !84
  %new_points_to = load i64, ptr %f.ptr, align 8, !dbg !84
  ret i64 %new_points_to, !dbg !84
}

define i64 @StmtResult.__field_set_new_points_to(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !84
  store i64 %1, ptr %f.ptr, align 8, !dbg !84
  ret i64 0, !dbg !84
}

define i64 @StmtResult.__field_get_esc_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !84
  %esc_changed = load i64, ptr %f.ptr, align 8, !dbg !84
  ret i64 %esc_changed, !dbg !84
}

define i64 @StmtResult.__field_set_esc_changed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !84
  store i64 %1, ptr %f.ptr, align 8, !dbg !84
  ret i64 0, !dbg !84
}

define i64 @StmtResult.__field_get_pts_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !84
  %pts_changed = load i64, ptr %f.ptr, align 8, !dbg !84
  ret i64 %pts_changed, !dbg !84
}

define i64 @StmtResult.__field_set_pts_changed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !84
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !84
  store i64 %1, ptr %f.ptr, align 8, !dbg !84
  ret i64 0, !dbg !84
}

define internal i64 @no_change(i64 %0, i64 %1, i64 %2) !dbg !161 {
entry:
  %esc = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %esc, align 8, !dbg !84
  %pts = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %pts, align 8, !dbg !84
  %n = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %n, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %esc1 = load i64, ptr %esc, align 8, !dbg !160, !tbaa !5
  %n2 = load i64, ptr %n, align 8, !dbg !160, !tbaa !5
  %call = call i64 @copy_u64_list(i64 %esc1, i64 %n2), !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !160
  store i64 %call, ptr %field, align 8, !dbg !160
  %pts3 = load i64, ptr %pts, align 8, !dbg !160, !tbaa !5
  %n4 = load i64, ptr %n, align 8, !dbg !160, !tbaa !5
  %call5 = call i64 @copy_u64_list(i64 %pts3, i64 %n4), !dbg !160
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !160
  store i64 %call5, ptr %field6, align 8, !dbg !160
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !160
  store i64 0, ptr %field7, align 8, !dbg !160
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !160
  store i64 0, ptr %field8, align 8, !dbg !160
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !160
  ret i64 %struct.i64, !dbg !160
}

declare noalias ptr @malloc(i32)

define internal i64 @copy_u64_list(i64 %0, i64 %1) !dbg !216 {
entry:
  %src = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %src, align 8, !dbg !149
  %len = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %len, align 8, !dbg !149
  %result = alloca i64, align 8, !dbg !219
  %call = call i64 @List.new(), !dbg !219
  store i64 %call, ptr %result, align 8, !dbg !219, !tbaa !5
    #dbg_declare(ptr %result, !218, !DIExpression(), !220)
  %len1 = load i64, ptr %len, align 8, !dbg !221, !tbaa !5
  %i = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !221
  %cmp = icmp slt i64 %i2, %len1, !dbg !221
  br i1 %cmp, label %for.body, label %for.end, !dbg !221

for.body:                                         ; preds = %for.cond
  %result3 = load i64, ptr %result, align 8, !dbg !221, !tbaa !5
  %src4 = load i64, ptr %src, align 8, !dbg !221, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !221, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %src4, i64 %i5), !dbg !221
  %call6 = call i64 @List.push(i64 %result3, i64 %tget), !dbg !221
  br label %for.inc, !dbg !221

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !221
  %i.next = add i64 %i.cur, 1, !dbg !221
  store i64 %i.next, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.end:                                          ; preds = %for.cond
  %result7 = load i64, ptr %result, align 8, !dbg !222, !tbaa !5
  ret i64 %result7, !dbg !222
}

define internal i64 @process_assign(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !223 {
entry:
  %assign = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %assign, align 8, !dbg !163
  %body = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %body, align 8, !dbg !163
  %escape_of = alloca i64, align 8, !dbg !163
  store i64 %2, ptr %escape_of, align 8, !dbg !163
  %points_to = alloca i64, align 8, !dbg !163
  store i64 %3, ptr %points_to, align 8, !dbg !163
  %num_locals = alloca i64, align 8, !dbg !163
  store i64 %4, ptr %num_locals, align 8, !dbg !163
  %assign1 = load i64, ptr %assign, align 8, !dbg !239, !tbaa !5
  %call = call i64 @AssignMirInstr.__field_get_dest(i64 %assign1), !dbg !239
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !239
  %dest_lid = alloca i64, align 8, !dbg !239
  store i64 %call2, ptr %dest_lid, align 8, !dbg !239
    #dbg_declare(ptr %dest_lid, !225, !DIExpression(), !240)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !239, !tbaa !5
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !239
  %ge.i64 = zext i1 %ge to i64, !dbg !239
  %cond = trunc i64 %ge.i64 to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !241, !tbaa !5
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !241, !tbaa !5
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !241, !tbaa !5
  %call7 = call i64 @no_change(i64 %escape_of4, i64 %points_to5, i64 %num_locals6), !dbg !241
  ret i64 %call7, !dbg !241

else:                                             ; preds = %entry
  br label %merge, !dbg !241

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !242
  %escape_of8 = load i64, ptr %escape_of, align 8, !dbg !242, !tbaa !5
  %num_locals9 = load i64, ptr %num_locals, align 8, !dbg !242, !tbaa !5
  %call10 = call i64 @copy_u64_list(i64 %escape_of8, i64 %num_locals9), !dbg !242
  store i64 %call10, ptr %new_esc, align 8, !dbg !242, !tbaa !5
    #dbg_declare(ptr %new_esc, !226, !DIExpression(), !243)
  %new_pts = alloca i64, align 8, !dbg !244
  %points_to11 = load i64, ptr %points_to, align 8, !dbg !244, !tbaa !5
  %num_locals12 = load i64, ptr %num_locals, align 8, !dbg !244, !tbaa !5
  %call13 = call i64 @copy_u64_list(i64 %points_to11, i64 %num_locals12), !dbg !244
  store i64 %call13, ptr %new_pts, align 8, !dbg !244, !tbaa !5
    #dbg_declare(ptr %new_pts, !227, !DIExpression(), !245)
  %esc_changed = alloca i64, align 8, !dbg !246
  store i64 0, ptr %esc_changed, align 8, !dbg !246, !tbaa !5
    #dbg_declare(ptr %esc_changed, !228, !DIExpression(), !247)
  %pts_changed = alloca i64, align 8, !dbg !248
  store i64 0, ptr %pts_changed, align 8, !dbg !248, !tbaa !5
    #dbg_declare(ptr %pts_changed, !229, !DIExpression(), !249)
  %assign14 = load i64, ptr %assign, align 8, !dbg !248, !tbaa !5
  %s.ptr = inttoptr i64 %assign14 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !248
  %value = load i64, ptr %field, align 8, !dbg !248
  %match.res = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res, align 8, !dbg !248
  %tag = and i64 %value, 255, !dbg !248
  %match.cmp = icmp eq i64 %tag, 3, !dbg !248
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !248

match.end:                                        ; preds = %match.arm127, %match.next125, %match.arm123, %for.end, %match.arm53, %match.arm32, %merge21
  %match.val = load i64, ptr %match.res, align 8, !dbg !250
  %new_esc130 = load i64, ptr %new_esc, align 8, !dbg !251, !tbaa !5
  %idx131 = call i64 @List.__index(i64 %new_esc130, i64 %call2), !dbg !251
  %dest_esc = alloca i64, align 8, !dbg !251
  store i64 %idx131, ptr %dest_esc, align 8, !dbg !251
    #dbg_declare(ptr %dest_esc, !237, !DIExpression(), !252)
  %gt = icmp sgt i64 %idx131, 0, !dbg !251
  %gt.i64 = zext i1 %gt to i64, !dbg !251
  %cond132 = trunc i64 %gt.i64 to i1, !dbg !251
  br i1 %cond132, label %then133, label %else134, !dbg !251

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %value, 8, !dbg !248
  %call15 = call i64 @RefMirRVal.__field_get_place(i64 %payload), !dbg !253
  %call16 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call15), !dbg !253
  %src_lid = alloca i64, align 8, !dbg !253
  store i64 %call16, ptr %src_lid, align 8, !dbg !253
    #dbg_declare(ptr %src_lid, !230, !DIExpression(), !254)
  %num_locals17 = load i64, ptr %num_locals, align 8, !dbg !253, !tbaa !5
  %lt = icmp slt i64 %call16, %num_locals17, !dbg !253
  %lt.i64 = zext i1 %lt to i64, !dbg !253
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !253
  br i1 %cond18, label %then19, label %else20, !dbg !253

match.next:                                       ; preds = %merge
  %match.cmp33 = icmp eq i64 %tag, 0, !dbg !255
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !255

then19:                                           ; preds = %match.arm
  %new_pts22 = load i64, ptr %new_pts, align 8, !dbg !256, !tbaa !5
  %idx = call i64 @List.__index(i64 %new_pts22, i64 %call2), !dbg !256
  %old_pts = alloca i64, align 8, !dbg !256
  store i64 %idx, ptr %old_pts, align 8, !dbg !256
    #dbg_declare(ptr %old_pts, !231, !DIExpression(), !257)
  %call23 = call i64 @add_bit(i64 %idx, i64 %call16), !dbg !258
  %new_val = alloca i64, align 8, !dbg !258
  store i64 %call23, ptr %new_val, align 8, !dbg !258
    #dbg_declare(ptr %new_val, !232, !DIExpression(), !259)
  %ne = icmp ne i64 %call23, %idx, !dbg !258
  %ne.i64 = zext i1 %ne to i64, !dbg !258
  %cond24 = trunc i64 %ne.i64 to i1, !dbg !258
  br i1 %cond24, label %then25, label %else26, !dbg !258

else20:                                           ; preds = %match.arm
  br label %merge21, !dbg !255

merge21:                                          ; preds = %else20, %merge27
  %ifval31 = phi i64 [ %ifval, %merge27 ], [ 0, %else20 ], !dbg !255
  store i64 %ifval31, ptr %match.res, align 8, !dbg !255
  br label %match.end, !dbg !255

then25:                                           ; preds = %then19
  %new_pts28 = load i64, ptr %new_pts, align 8, !dbg !260, !tbaa !5
  %num_locals29 = load i64, ptr %num_locals, align 8, !dbg !260, !tbaa !5
  %call30 = call i64 @set_u64(i64 %new_pts28, i64 %call2, i64 %call23, i64 %num_locals29), !dbg !260
  store i64 %call30, ptr %new_pts, align 8, !dbg !260, !tbaa !5
  store i64 1, ptr %pts_changed, align 8, !dbg !255, !tbaa !5
  br label %merge27, !dbg !255

else26:                                           ; preds = %then19
  br label %merge27, !dbg !255

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ 1, %then25 ], [ 0, %else26 ], !dbg !255
  br label %merge21, !dbg !255

match.arm32:                                      ; preds = %match.next
  %payload35 = ashr i64 %value, 8, !dbg !255
  %body36 = load i64, ptr %body, align 8, !dbg !261, !tbaa !5
  %new_esc37 = load i64, ptr %new_esc, align 8, !dbg !261, !tbaa !5
  %ref = load ptr, ptr %new_esc, align 8, !dbg !261, !tbaa !101
  %new_pts38 = load i64, ptr %new_pts, align 8, !dbg !261, !tbaa !5
  %ref39 = load ptr, ptr %new_pts, align 8, !dbg !261, !tbaa !101
  %num_locals40 = load i64, ptr %num_locals, align 8, !dbg !261, !tbaa !5
  %call41 = call i64 @propagate_from_op(i64 %payload35, i64 %call2, i64 %body36, ptr %ref, ptr %ref39, i64 %num_locals40), !dbg !261
  %r = alloca i64, align 8, !dbg !261
  store i64 %call41, ptr %r, align 8, !dbg !261
    #dbg_declare(ptr %r, !233, !DIExpression(), !262)
  %s.ptr42 = inttoptr i64 %call41 to ptr, !dbg !263
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !263
  %new_escape = load i64, ptr %field43, align 8, !dbg !263
  store i64 %new_escape, ptr %new_esc, align 8, !dbg !263, !tbaa !5
  %s.ptr44 = inttoptr i64 %call41 to ptr, !dbg !264
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !264
  %new_points_to = load i64, ptr %field45, align 8, !dbg !264
  store i64 %new_points_to, ptr %new_pts, align 8, !dbg !264, !tbaa !5
  %s.ptr46 = inttoptr i64 %call41 to ptr, !dbg !265
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !265
  %esc_changed48 = load i64, ptr %field47, align 8, !dbg !265
  store i64 %esc_changed48, ptr %esc_changed, align 8, !dbg !265, !tbaa !5
  %pts_changed49 = load i64, ptr %pts_changed, align 8, !dbg !266, !tbaa !5
  %s.ptr50 = inttoptr i64 %call41 to ptr, !dbg !266
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !266
  %pts_changed52 = load i64, ptr %field51, align 8, !dbg !266
  %or = or i64 %pts_changed49, %pts_changed52, !dbg !266
  store i64 %or, ptr %pts_changed, align 8, !dbg !266, !tbaa !5
  store i64 %or, ptr %match.res, align 8, !dbg !266
  br label %match.end, !dbg !266

match.next34:                                     ; preds = %match.next
  %match.cmp54 = icmp eq i64 %tag, 5, !dbg !266
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !266

match.arm53:                                      ; preds = %match.next34
  %payload56 = ashr i64 %value, 8, !dbg !266
  %s.ptr57 = inttoptr i64 %payload56 to ptr, !dbg !267
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !267
  %operand = load i64, ptr %field58, align 8, !dbg !267
  %body59 = load i64, ptr %body, align 8, !dbg !267, !tbaa !5
  %new_esc60 = load i64, ptr %new_esc, align 8, !dbg !267, !tbaa !5
  %ref61 = load ptr, ptr %new_esc, align 8, !dbg !267, !tbaa !101
  %new_pts62 = load i64, ptr %new_pts, align 8, !dbg !267, !tbaa !5
  %ref63 = load ptr, ptr %new_pts, align 8, !dbg !267, !tbaa !101
  %num_locals64 = load i64, ptr %num_locals, align 8, !dbg !267, !tbaa !5
  %call65 = call i64 @propagate_from_op(i64 %operand, i64 %call2, i64 %body59, ptr %ref61, ptr %ref63, i64 %num_locals64), !dbg !267
  %r66 = alloca i64, align 8, !dbg !267
  store i64 %call65, ptr %r66, align 8, !dbg !267
    #dbg_declare(ptr %r66, !234, !DIExpression(), !268)
  %s.ptr67 = inttoptr i64 %call65 to ptr, !dbg !269
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !269
  %new_escape69 = load i64, ptr %field68, align 8, !dbg !269
  store i64 %new_escape69, ptr %new_esc, align 8, !dbg !269, !tbaa !5
  %s.ptr70 = inttoptr i64 %call65 to ptr, !dbg !270
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !270
  %new_points_to72 = load i64, ptr %field71, align 8, !dbg !270
  store i64 %new_points_to72, ptr %new_pts, align 8, !dbg !270, !tbaa !5
  %s.ptr73 = inttoptr i64 %call65 to ptr, !dbg !271
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !271
  %esc_changed75 = load i64, ptr %field74, align 8, !dbg !271
  store i64 %esc_changed75, ptr %esc_changed, align 8, !dbg !271, !tbaa !5
  %pts_changed76 = load i64, ptr %pts_changed, align 8, !dbg !272, !tbaa !5
  %s.ptr77 = inttoptr i64 %call65 to ptr, !dbg !272
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 3, !dbg !272
  %pts_changed79 = load i64, ptr %field78, align 8, !dbg !272
  %or80 = or i64 %pts_changed76, %pts_changed79, !dbg !272
  store i64 %or80, ptr %pts_changed, align 8, !dbg !272, !tbaa !5
  store i64 %or80, ptr %match.res, align 8, !dbg !272
  br label %match.end, !dbg !272

match.next55:                                     ; preds = %match.next34
  %match.cmp82 = icmp eq i64 %tag, 4, !dbg !272
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !272

match.arm81:                                      ; preds = %match.next55
  %payload84 = ashr i64 %value, 8, !dbg !272
  %s.ptr85 = inttoptr i64 %payload84 to ptr, !dbg !273
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 1, !dbg !273
  %operands = load i64, ptr %field86, align 8, !dbg !273
  %call87 = call i64 @List.len(i64 %operands), !dbg !273
  %oi = alloca i64, align 8, !dbg !273
  store i64 0, ptr %oi, align 8, !dbg !273
  br label %for.cond, !dbg !273

match.next83:                                     ; preds = %match.next55
  %match.cmp124 = icmp eq i64 %tag, 1, !dbg !250
  br i1 %match.cmp124, label %match.arm123, label %match.next125, !dbg !250

for.cond:                                         ; preds = %for.inc, %match.arm81
  %i = load i64, ptr %oi, align 8, !dbg !273
  %cmp = icmp slt i64 %i, %call87, !dbg !273
  br i1 %cmp, label %for.body, label %for.end, !dbg !273

for.body:                                         ; preds = %for.cond
  %s.ptr88 = inttoptr i64 %payload84 to ptr, !dbg !274
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !274
  %operands90 = load i64, ptr %field89, align 8, !dbg !274
  %oi91 = load i64, ptr %oi, align 8, !dbg !274, !tbaa !5
  %idx92 = call i64 @List.__index(i64 %operands90, i64 %oi91), !dbg !274
  %op = alloca i64, align 8, !dbg !274
  store i64 %idx92, ptr %op, align 8, !dbg !274
    #dbg_declare(ptr %op, !235, !DIExpression(), !275)
  %body93 = load i64, ptr %body, align 8, !dbg !276, !tbaa !5
  %new_esc94 = load i64, ptr %new_esc, align 8, !dbg !276, !tbaa !5
  %ref95 = load ptr, ptr %new_esc, align 8, !dbg !276, !tbaa !101
  %new_pts96 = load i64, ptr %new_pts, align 8, !dbg !276, !tbaa !5
  %ref97 = load ptr, ptr %new_pts, align 8, !dbg !276, !tbaa !101
  %num_locals98 = load i64, ptr %num_locals, align 8, !dbg !276, !tbaa !5
  %call99 = call i64 @propagate_from_op(i64 %idx92, i64 %call2, i64 %body93, ptr %ref95, ptr %ref97, i64 %num_locals98), !dbg !276
  %r100 = alloca i64, align 8, !dbg !276
  store i64 %call99, ptr %r100, align 8, !dbg !276
    #dbg_declare(ptr %r100, !236, !DIExpression(), !277)
  %s.ptr101 = inttoptr i64 %call99 to ptr, !dbg !278
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 0, !dbg !278
  %new_escape103 = load i64, ptr %field102, align 8, !dbg !278
  store i64 %new_escape103, ptr %new_esc, align 8, !dbg !278, !tbaa !5
  %s.ptr104 = inttoptr i64 %call99 to ptr, !dbg !279
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 1, !dbg !279
  %new_points_to106 = load i64, ptr %field105, align 8, !dbg !279
  store i64 %new_points_to106, ptr %new_pts, align 8, !dbg !279, !tbaa !5
  %s.ptr107 = inttoptr i64 %call99 to ptr, !dbg !279
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 2, !dbg !279
  %esc_changed109 = load i64, ptr %field108, align 8, !dbg !279
  %cond110 = trunc i64 %esc_changed109 to i1, !dbg !279
  br i1 %cond110, label %then111, label %else112, !dbg !279

for.inc:                                          ; preds = %merge121
  %i.cur = load i64, ptr %oi, align 8, !dbg !250
  %i.next = add i64 %i.cur, 1, !dbg !250
  store i64 %i.next, ptr %oi, align 8, !dbg !250
  br label %for.cond, !dbg !250

for.end:                                          ; preds = %for.cond
  br label %match.end, !dbg !250

then111:                                          ; preds = %for.body
  store i64 1, ptr %esc_changed, align 8, !dbg !280, !tbaa !5
  br label %merge113, !dbg !280

else112:                                          ; preds = %for.body
  br label %merge113, !dbg !280

merge113:                                         ; preds = %else112, %then111
  %ifval114 = phi i64 [ 1, %then111 ], [ 0, %else112 ], !dbg !280
  %s.ptr115 = inttoptr i64 %call99 to ptr, !dbg !280
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 3, !dbg !280
  %pts_changed117 = load i64, ptr %field116, align 8, !dbg !280
  %cond118 = trunc i64 %pts_changed117 to i1, !dbg !280
  br i1 %cond118, label %then119, label %else120, !dbg !280

then119:                                          ; preds = %merge113
  store i64 1, ptr %pts_changed, align 8, !dbg !250, !tbaa !5
  br label %merge121, !dbg !250

else120:                                          ; preds = %merge113
  br label %merge121, !dbg !250

merge121:                                         ; preds = %else120, %then119
  %ifval122 = phi i64 [ 1, %then119 ], [ 0, %else120 ], !dbg !250
  br label %for.inc, !dbg !250

match.arm123:                                     ; preds = %match.next83
  %payload126 = ashr i64 %value, 8, !dbg !250
  br label %match.end, !dbg !250

match.next125:                                    ; preds = %match.next83
  %match.cmp128 = icmp eq i64 %tag, 2, !dbg !250
  br i1 %match.cmp128, label %match.arm127, label %match.end, !dbg !250

match.arm127:                                     ; preds = %match.next125
  %payload129 = ashr i64 %value, 8, !dbg !250
  br label %match.end, !dbg !250

then133:                                          ; preds = %match.end
  %new_esc136 = load i64, ptr %new_esc, align 8, !dbg !281, !tbaa !5
  %ref137 = load ptr, ptr %new_esc, align 8, !dbg !281, !tbaa !101
  %new_pts138 = load i64, ptr %new_pts, align 8, !dbg !281, !tbaa !5
  %ref139 = load ptr, ptr %new_pts, align 8, !dbg !281, !tbaa !101
  %num_locals140 = load i64, ptr %num_locals, align 8, !dbg !281, !tbaa !5
  %call141 = call i64 @propagate_escape_to_pointees(i64 %call2, i64 %idx131, ptr %ref137, ptr %ref139, i64 %num_locals140), !dbg !281
  %r142 = alloca i64, align 8, !dbg !281
  store i64 %call141, ptr %r142, align 8, !dbg !281
    #dbg_declare(ptr %r142, !238, !DIExpression(), !282)
  %s.ptr143 = inttoptr i64 %call141 to ptr, !dbg !281
  %field144 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr143, i32 0, i32 1, !dbg !281
  %changed = load i64, ptr %field144, align 8, !dbg !281
  %cond145 = trunc i64 %changed to i1, !dbg !281
  br i1 %cond145, label %then146, label %else147, !dbg !281

else134:                                          ; preds = %match.end
  br label %merge135, !dbg !283

merge135:                                         ; preds = %else134, %merge148
  %ifval152 = phi i64 [ %ifval151, %merge148 ], [ 0, %else134 ], !dbg !283
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !284
  %new_esc153 = load i64, ptr %new_esc, align 8, !dbg !284, !tbaa !5
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !284
  store i64 %new_esc153, ptr %field154, align 8, !dbg !284
  %new_pts155 = load i64, ptr %new_pts, align 8, !dbg !284, !tbaa !5
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !284
  store i64 %new_pts155, ptr %field156, align 8, !dbg !284
  %esc_changed157 = load i64, ptr %esc_changed, align 8, !dbg !284, !tbaa !5
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !284
  store i64 %esc_changed157, ptr %field158, align 8, !dbg !284
  %pts_changed159 = load i64, ptr %pts_changed, align 8, !dbg !284, !tbaa !5
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !284
  store i64 %pts_changed159, ptr %field160, align 8, !dbg !284
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !284
  ret i64 %struct.i64, !dbg !284

then146:                                          ; preds = %then133
  %s.ptr149 = inttoptr i64 %call141 to ptr, !dbg !285
  %field150 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr149, i32 0, i32 0, !dbg !285
  %result = load i64, ptr %field150, align 8, !dbg !285
  store i64 %result, ptr %new_esc, align 8, !dbg !285, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !283, !tbaa !5
  br label %merge148, !dbg !283

else147:                                          ; preds = %then133
  br label %merge148, !dbg !283

merge148:                                         ; preds = %else147, %then146
  %ifval151 = phi i64 [ 1, %then146 ], [ 0, %else147 ], !dbg !283
  br label %merge135, !dbg !283
}

define internal i64 @process_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !286 {
entry:
  %call = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %call, align 8, !dbg !284
  %body = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %body, align 8, !dbg !284
  %escape_of = alloca i64, align 8, !dbg !284
  store i64 %2, ptr %escape_of, align 8, !dbg !284
  %points_to = alloca i64, align 8, !dbg !284
  store i64 %3, ptr %points_to, align 8, !dbg !284
  %num_locals = alloca i64, align 8, !dbg !284
  store i64 %4, ptr %num_locals, align 8, !dbg !284
  %new_esc = alloca i64, align 8, !dbg !295
  %escape_of1 = load i64, ptr %escape_of, align 8, !dbg !295, !tbaa !5
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !295, !tbaa !5
  %call3 = call i64 @copy_u64_list(i64 %escape_of1, i64 %num_locals2), !dbg !295
  store i64 %call3, ptr %new_esc, align 8, !dbg !295, !tbaa !5
    #dbg_declare(ptr %new_esc, !288, !DIExpression(), !296)
  %esc_changed = alloca i64, align 8, !dbg !297
  store i64 0, ptr %esc_changed, align 8, !dbg !297, !tbaa !5
    #dbg_declare(ptr %esc_changed, !289, !DIExpression(), !298)
  %call4 = load i64, ptr %call, align 8, !dbg !299, !tbaa !5
  %s.ptr = inttoptr i64 %call4 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !299
  %args = load i64, ptr %field, align 8, !dbg !299
  %call5 = call i64 @List.len(i64 %args), !dbg !299
  %ai = alloca i64, align 8, !dbg !299
  store i64 0, ptr %ai, align 8, !dbg !299
  br label %for.cond, !dbg !299

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !299
  %cmp = icmp slt i64 %i, %call5, !dbg !299
  br i1 %cmp, label %for.body, label %for.end, !dbg !299

for.body:                                         ; preds = %for.cond
  %call6 = load i64, ptr %call, align 8, !dbg !300, !tbaa !5
  %s.ptr7 = inttoptr i64 %call6 to ptr, !dbg !300
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !300
  %args9 = load i64, ptr %field8, align 8, !dbg !300
  %ai10 = load i64, ptr %ai, align 8, !dbg !300, !tbaa !5
  %idx = call i64 @List.__index(i64 %args9, i64 %ai10), !dbg !300
  %arg = alloca i64, align 8, !dbg !300
  store i64 %idx, ptr %arg, align 8, !dbg !300
    #dbg_declare(ptr %arg, !290, !DIExpression(), !301)
  %match.res = alloca i64, align 8, !dbg !300
  store i64 0, ptr %match.res, align 8, !dbg !300
  %tag = and i64 %idx, 255, !dbg !300
  %match.cmp = icmp eq i64 %tag, 1, !dbg !300
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !300

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %ai, align 8, !dbg !302
  %i.next = add i64 %i.cur, 1, !dbg !302
  store i64 %i.next, ptr %ai, align 8, !dbg !302
  br label %for.cond, !dbg !302

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !303
  %new_esc41 = load i64, ptr %new_esc, align 8, !dbg !303, !tbaa !5
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !303
  store i64 %new_esc41, ptr %field42, align 8, !dbg !303
  %points_to43 = load i64, ptr %points_to, align 8, !dbg !303, !tbaa !5
  %num_locals44 = load i64, ptr %num_locals, align 8, !dbg !303, !tbaa !5
  %call45 = call i64 @copy_u64_list(i64 %points_to43, i64 %num_locals44), !dbg !303
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !303
  store i64 %call45, ptr %field46, align 8, !dbg !303
  %esc_changed47 = load i64, ptr %esc_changed, align 8, !dbg !303, !tbaa !5
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !303
  store i64 %esc_changed47, ptr %field48, align 8, !dbg !303
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !303
  store i64 0, ptr %field49, align 8, !dbg !303
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !303
  ret i64 %struct.i64, !dbg !303

match.end:                                        ; preds = %match.arm38, %match.next, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !302
  br label %for.inc, !dbg !302

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %idx, 8, !dbg !300
  %s.ptr11 = inttoptr i64 %payload to ptr, !dbg !304
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !304
  %local_id = load i64, ptr %field12, align 8, !dbg !304
  %lid = alloca i64, align 8, !dbg !304
  store i64 %local_id, ptr %lid, align 8, !dbg !304
    #dbg_declare(ptr %lid, !291, !DIExpression(), !305)
  %num_locals13 = load i64, ptr %num_locals, align 8, !dbg !304, !tbaa !5
  %lt = icmp slt i64 %local_id, %num_locals13, !dbg !304
  %lt.i64 = zext i1 %lt to i64, !dbg !304
  %cond = trunc i64 %lt.i64 to i1, !dbg !304
  br i1 %cond, label %then, label %else, !dbg !304

match.next:                                       ; preds = %for.body
  %match.cmp39 = icmp eq i64 %tag, 0, !dbg !302
  br i1 %match.cmp39, label %match.arm38, label %match.end, !dbg !302

then:                                             ; preds = %match.arm
  %new_esc14 = load i64, ptr %new_esc, align 8, !dbg !306, !tbaa !5
  %idx15 = call i64 @List.__index(i64 %new_esc14, i64 %local_id), !dbg !306
  %old = alloca i64, align 8, !dbg !306
  store i64 %idx15, ptr %old, align 8, !dbg !306
    #dbg_declare(ptr %old, !292, !DIExpression(), !307)
  %call16 = call i64 @escape_join(i64 %idx15, i64 1), !dbg !308
  %joined = alloca i64, align 8, !dbg !308
  store i64 %call16, ptr %joined, align 8, !dbg !308
    #dbg_declare(ptr %joined, !293, !DIExpression(), !309)
  %ne = icmp ne i64 %call16, %idx15, !dbg !308
  %ne.i64 = zext i1 %ne to i64, !dbg !308
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !308
  br i1 %cond17, label %then18, label %else19, !dbg !308

else:                                             ; preds = %match.arm
  br label %merge, !dbg !302

merge:                                            ; preds = %else, %merge33
  %ifval37 = phi i64 [ %ifval36, %merge33 ], [ 0, %else ], !dbg !302
  store i64 %ifval37, ptr %match.res, align 8, !dbg !302
  br label %match.end, !dbg !302

then18:                                           ; preds = %then
  %new_esc21 = load i64, ptr %new_esc, align 8, !dbg !310, !tbaa !5
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !310, !tbaa !5
  %call23 = call i64 @set_u64(i64 %new_esc21, i64 %local_id, i64 %call16, i64 %num_locals22), !dbg !310
  store i64 %call23, ptr %new_esc, align 8, !dbg !310, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !311, !tbaa !5
  br label %merge20, !dbg !311

else19:                                           ; preds = %then
  br label %merge20, !dbg !311

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !311
  %new_esc24 = load i64, ptr %new_esc, align 8, !dbg !312, !tbaa !5
  %ref = load ptr, ptr %new_esc, align 8, !dbg !312, !tbaa !101
  %points_to25 = load i64, ptr %points_to, align 8, !dbg !312, !tbaa !5
  %num_locals26 = load i64, ptr %num_locals, align 8, !dbg !312, !tbaa !5
  %call27 = call i64 @propagate_escape_to_pointees(i64 %local_id, i64 1, ptr %ref, i64 %points_to25, i64 %num_locals26), !dbg !312
  %r = alloca i64, align 8, !dbg !312
  store i64 %call27, ptr %r, align 8, !dbg !312
    #dbg_declare(ptr %r, !294, !DIExpression(), !313)
  %s.ptr28 = inttoptr i64 %call27 to ptr, !dbg !312
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !312
  %changed = load i64, ptr %field29, align 8, !dbg !312
  %cond30 = trunc i64 %changed to i1, !dbg !312
  br i1 %cond30, label %then31, label %else32, !dbg !312

then31:                                           ; preds = %merge20
  %s.ptr34 = inttoptr i64 %call27 to ptr, !dbg !314
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !314
  %result = load i64, ptr %field35, align 8, !dbg !314
  store i64 %result, ptr %new_esc, align 8, !dbg !314, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !302, !tbaa !5
  br label %merge33, !dbg !302

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !302

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ 1, %then31 ], [ 0, %else32 ], !dbg !302
  br label %merge, !dbg !302

match.arm38:                                      ; preds = %match.next
  %payload40 = ashr i64 %idx, 8, !dbg !302
  br label %match.end, !dbg !302
}

define internal i64 @process_phi(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !176 {
entry:
  %phi = alloca i64, align 8, !dbg !303
  store i64 %0, ptr %phi, align 8, !dbg !303
  %body = alloca i64, align 8, !dbg !303
  store i64 %1, ptr %body, align 8, !dbg !303
  %escape_of = alloca i64, align 8, !dbg !303
  store i64 %2, ptr %escape_of, align 8, !dbg !303
  %points_to = alloca i64, align 8, !dbg !303
  store i64 %3, ptr %points_to, align 8, !dbg !303
  %num_locals = alloca i64, align 8, !dbg !303
  store i64 %4, ptr %num_locals, align 8, !dbg !303
  %phi1 = load i64, ptr %phi, align 8, !dbg !315, !tbaa !5
  %call = call i64 @PhiMirInstr.__field_get_dest(i64 %phi1), !dbg !315
  %call2 = call i64 @PlaceMirOp.__field_get_local_id(i64 %call), !dbg !315
  %dest_lid = alloca i64, align 8, !dbg !315
  store i64 %call2, ptr %dest_lid, align 8, !dbg !315
    #dbg_declare(ptr %dest_lid, !178, !DIExpression(), !316)
  %num_locals3 = load i64, ptr %num_locals, align 8, !dbg !315, !tbaa !5
  %ge = icmp sge i64 %call2, %num_locals3, !dbg !315
  %ge.i64 = zext i1 %ge to i64, !dbg !315
  %cond = trunc i64 %ge.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  %escape_of4 = load i64, ptr %escape_of, align 8, !dbg !317, !tbaa !5
  %points_to5 = load i64, ptr %points_to, align 8, !dbg !317, !tbaa !5
  %num_locals6 = load i64, ptr %num_locals, align 8, !dbg !317, !tbaa !5
  %call7 = call i64 @no_change(i64 %escape_of4, i64 %points_to5, i64 %num_locals6), !dbg !317
  ret i64 %call7, !dbg !317

else:                                             ; preds = %entry
  br label %merge, !dbg !317

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !318
  %escape_of8 = load i64, ptr %escape_of, align 8, !dbg !318, !tbaa !5
  %num_locals9 = load i64, ptr %num_locals, align 8, !dbg !318, !tbaa !5
  %call10 = call i64 @copy_u64_list(i64 %escape_of8, i64 %num_locals9), !dbg !318
  store i64 %call10, ptr %new_esc, align 8, !dbg !318, !tbaa !5
    #dbg_declare(ptr %new_esc, !179, !DIExpression(), !319)
  %new_pts = alloca i64, align 8, !dbg !320
  %points_to11 = load i64, ptr %points_to, align 8, !dbg !320, !tbaa !5
  %num_locals12 = load i64, ptr %num_locals, align 8, !dbg !320, !tbaa !5
  %call13 = call i64 @copy_u64_list(i64 %points_to11, i64 %num_locals12), !dbg !320
  store i64 %call13, ptr %new_pts, align 8, !dbg !320, !tbaa !5
    #dbg_declare(ptr %new_pts, !180, !DIExpression(), !321)
  %esc_changed = alloca i64, align 8, !dbg !322
  store i64 0, ptr %esc_changed, align 8, !dbg !322, !tbaa !5
    #dbg_declare(ptr %esc_changed, !181, !DIExpression(), !323)
  %pts_changed = alloca i64, align 8, !dbg !324
  store i64 0, ptr %pts_changed, align 8, !dbg !324, !tbaa !5
    #dbg_declare(ptr %pts_changed, !182, !DIExpression(), !325)
  %phi14 = load i64, ptr %phi, align 8, !dbg !326, !tbaa !5
  %s.ptr = inttoptr i64 %phi14 to ptr, !dbg !326
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !326
  %sources = load i64, ptr %field, align 8, !dbg !326
  %call15 = call i64 @List.len(i64 %sources), !dbg !326
  %si = alloca i64, align 8, !dbg !326
  store i64 0, ptr %si, align 8, !dbg !326
  br label %for.cond, !dbg !326

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %si, align 8, !dbg !326
  %cmp = icmp slt i64 %i, %call15, !dbg !326
  br i1 %cmp, label %for.body, label %for.end, !dbg !326

for.body:                                         ; preds = %for.cond
  %phi16 = load i64, ptr %phi, align 8, !dbg !327, !tbaa !5
  %s.ptr17 = inttoptr i64 %phi16 to ptr, !dbg !327
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !327
  %sources19 = load i64, ptr %field18, align 8, !dbg !327
  %si20 = load i64, ptr %si, align 8, !dbg !327, !tbaa !5
  %idx = call i64 @List.__index(i64 %sources19, i64 %si20), !dbg !327
  %src = alloca i64, align 8, !dbg !327
  store i64 %idx, ptr %src, align 8, !dbg !327
    #dbg_declare(ptr %src, !183, !DIExpression(), !328)
  %call21 = call i64 @PhiSourceMirInstr.__field_get_operand(i64 %idx), !dbg !327
  %match.res = alloca i64, align 8, !dbg !327
  store i64 0, ptr %match.res, align 8, !dbg !327
  %tag = and i64 %call21, 255, !dbg !327
  %match.cmp = icmp eq i64 %tag, 1, !dbg !327
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !327

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %si, align 8, !dbg !329
  %i.next = add i64 %i.cur, 1, !dbg !329
  store i64 %i.next, ptr %si, align 8, !dbg !329
  br label %for.cond, !dbg !329

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !175
  %new_esc59 = load i64, ptr %new_esc, align 8, !dbg !175, !tbaa !5
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !175
  store i64 %new_esc59, ptr %field60, align 8, !dbg !175
  %new_pts61 = load i64, ptr %new_pts, align 8, !dbg !175, !tbaa !5
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !175
  store i64 %new_pts61, ptr %field62, align 8, !dbg !175
  %esc_changed63 = load i64, ptr %esc_changed, align 8, !dbg !175, !tbaa !5
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !175
  store i64 %esc_changed63, ptr %field64, align 8, !dbg !175
  %pts_changed65 = load i64, ptr %pts_changed, align 8, !dbg !175, !tbaa !5
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !175
  store i64 %pts_changed65, ptr %field66, align 8, !dbg !175
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !175
  ret i64 %struct.i64, !dbg !175

match.end:                                        ; preds = %match.arm56, %match.next, %merge28
  %match.val = load i64, ptr %match.res, align 8, !dbg !329
  br label %for.inc, !dbg !329

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %call21, 8, !dbg !327
  %s.ptr22 = inttoptr i64 %payload to ptr, !dbg !330
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !330
  %local_id = load i64, ptr %field23, align 8, !dbg !330
  %src_lid = alloca i64, align 8, !dbg !330
  store i64 %local_id, ptr %src_lid, align 8, !dbg !330
    #dbg_declare(ptr %src_lid, !184, !DIExpression(), !331)
  %num_locals24 = load i64, ptr %num_locals, align 8, !dbg !330, !tbaa !5
  %lt = icmp slt i64 %local_id, %num_locals24, !dbg !330
  %lt.i64 = zext i1 %lt to i64, !dbg !330
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !330
  br i1 %cond25, label %then26, label %else27, !dbg !330

match.next:                                       ; preds = %for.body
  %match.cmp57 = icmp eq i64 %tag, 0, !dbg !329
  br i1 %match.cmp57, label %match.arm56, label %match.end, !dbg !329

then26:                                           ; preds = %match.arm
  %new_pts29 = load i64, ptr %new_pts, align 8, !dbg !332, !tbaa !5
  %idx30 = call i64 @List.__index(i64 %new_pts29, i64 %call2), !dbg !332
  %old_pts = alloca i64, align 8, !dbg !332
  store i64 %idx30, ptr %old_pts, align 8, !dbg !332
    #dbg_declare(ptr %old_pts, !185, !DIExpression(), !333)
  %new_pts31 = load i64, ptr %new_pts, align 8, !dbg !334, !tbaa !5
  %idx32 = call i64 @List.__index(i64 %new_pts31, i64 %local_id), !dbg !334
  %src_pts = alloca i64, align 8, !dbg !334
  store i64 %idx32, ptr %src_pts, align 8, !dbg !334
    #dbg_declare(ptr %src_pts, !186, !DIExpression(), !335)
  %or = or i64 %idx30, %idx32, !dbg !336
  %merged = alloca i64, align 8, !dbg !336
  store i64 %or, ptr %merged, align 8, !dbg !336
    #dbg_declare(ptr %merged, !187, !DIExpression(), !337)
  %ne = icmp ne i64 %or, %idx30, !dbg !336
  %ne.i64 = zext i1 %ne to i64, !dbg !336
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !336
  br i1 %cond33, label %then34, label %else35, !dbg !336

else27:                                           ; preds = %match.arm
  br label %merge28, !dbg !329

merge28:                                          ; preds = %else27, %merge50
  %ifval55 = phi i64 [ %ifval54, %merge50 ], [ 0, %else27 ], !dbg !329
  store i64 %ifval55, ptr %match.res, align 8, !dbg !329
  br label %match.end, !dbg !329

then34:                                           ; preds = %then26
  %new_pts37 = load i64, ptr %new_pts, align 8, !dbg !338, !tbaa !5
  %num_locals38 = load i64, ptr %num_locals, align 8, !dbg !338, !tbaa !5
  %call39 = call i64 @set_u64(i64 %new_pts37, i64 %call2, i64 %or, i64 %num_locals38), !dbg !338
  store i64 %call39, ptr %new_pts, align 8, !dbg !338, !tbaa !5
  store i64 1, ptr %pts_changed, align 8, !dbg !339, !tbaa !5
  br label %merge36, !dbg !339

else35:                                           ; preds = %then26
  br label %merge36, !dbg !339

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ 1, %then34 ], [ 0, %else35 ], !dbg !339
  %new_esc40 = load i64, ptr %new_esc, align 8, !dbg !340, !tbaa !5
  %idx41 = call i64 @List.__index(i64 %new_esc40, i64 %call2), !dbg !340
  %old_esc = alloca i64, align 8, !dbg !340
  store i64 %idx41, ptr %old_esc, align 8, !dbg !340
    #dbg_declare(ptr %old_esc, !188, !DIExpression(), !341)
  %new_esc42 = load i64, ptr %new_esc, align 8, !dbg !342, !tbaa !5
  %idx43 = call i64 @List.__index(i64 %new_esc42, i64 %local_id), !dbg !342
  %src_esc = alloca i64, align 8, !dbg !342
  store i64 %idx43, ptr %src_esc, align 8, !dbg !342
    #dbg_declare(ptr %src_esc, !189, !DIExpression(), !343)
  %call44 = call i64 @escape_join(i64 %idx41, i64 %idx43), !dbg !344
  %joined = alloca i64, align 8, !dbg !344
  store i64 %call44, ptr %joined, align 8, !dbg !344
    #dbg_declare(ptr %joined, !190, !DIExpression(), !345)
  %ne45 = icmp ne i64 %call44, %idx41, !dbg !344
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !344
  %cond47 = trunc i64 %ne.i6446 to i1, !dbg !344
  br i1 %cond47, label %then48, label %else49, !dbg !344

then48:                                           ; preds = %merge36
  %new_esc51 = load i64, ptr %new_esc, align 8, !dbg !346, !tbaa !5
  %num_locals52 = load i64, ptr %num_locals, align 8, !dbg !346, !tbaa !5
  %call53 = call i64 @set_u64(i64 %new_esc51, i64 %call2, i64 %call44, i64 %num_locals52), !dbg !346
  store i64 %call53, ptr %new_esc, align 8, !dbg !346, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !329, !tbaa !5
  br label %merge50, !dbg !329

else49:                                           ; preds = %merge36
  br label %merge50, !dbg !329

merge50:                                          ; preds = %else49, %then48
  %ifval54 = phi i64 [ 1, %then48 ], [ 0, %else49 ], !dbg !329
  br label %merge28, !dbg !329

match.arm56:                                      ; preds = %match.next
  %payload58 = ashr i64 %call21, 8, !dbg !329
  br label %match.end, !dbg !329
}

declare i64 @PlaceMirOp.__field_get_local_id(i64)

declare i64 @AssignMirInstr.__field_get_dest(i64)

declare i64 @RefMirRVal.__field_get_place(i64)

define internal i64 @propagate_from_op(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !347 {
entry:
  %op = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %op, align 8, !dbg !192
  %dest_lid = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %dest_lid, align 8, !dbg !192
  %body = alloca i64, align 8, !dbg !192
  store i64 %2, ptr %body, align 8, !dbg !192
  %escape_of = alloca i64, align 8, !dbg !192
  store i64 %3, ptr %escape_of, align 8, !dbg !192
  %points_to = alloca i64, align 8, !dbg !192
  store i64 %4, ptr %points_to, align 8, !dbg !192
  %num_locals = alloca i64, align 8, !dbg !192
  store i64 %5, ptr %num_locals, align 8, !dbg !192
  %op1 = load i64, ptr %op, align 8, !dbg !192, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res, align 8, !dbg !192
  %tag = and i64 %op1, 255, !dbg !192
  %match.cmp = icmp eq i64 %tag, 1, !dbg !192
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !192

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !360
  %escape_of56 = load i64, ptr %escape_of, align 8, !dbg !361, !tbaa !5
  %points_to57 = load i64, ptr %points_to, align 8, !dbg !361, !tbaa !5
  %num_locals58 = load i64, ptr %num_locals, align 8, !dbg !361, !tbaa !5
  %call59 = call i64 @no_change(i64 %escape_of56, i64 %points_to57, i64 %num_locals58), !dbg !361
  ret i64 %call59, !dbg !361

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !192
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !362
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !362
  %local_id = load i64, ptr %field, align 8, !dbg !362
  %src_lid = alloca i64, align 8, !dbg !362
  store i64 %local_id, ptr %src_lid, align 8, !dbg !362
    #dbg_declare(ptr %src_lid, !349, !DIExpression(), !363)
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !362, !tbaa !5
  %ge = icmp sge i64 %local_id, %num_locals2, !dbg !362
  %ge.i64 = zext i1 %ge to i64, !dbg !362
  %cond = trunc i64 %ge.i64 to i1, !dbg !362
  br i1 %cond, label %then, label %else, !dbg !362

match.next:                                       ; preds = %entry
  %match.cmp50 = icmp eq i64 %tag, 0, !dbg !364
  br i1 %match.cmp50, label %match.arm49, label %match.end, !dbg !364

then:                                             ; preds = %match.arm
  %escape_of3 = load i64, ptr %escape_of, align 8, !dbg !365, !tbaa !5
  %points_to4 = load i64, ptr %points_to, align 8, !dbg !365, !tbaa !5
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !365, !tbaa !5
  %call = call i64 @no_change(i64 %escape_of3, i64 %points_to4, i64 %num_locals5), !dbg !365
  ret i64 %call, !dbg !365

else:                                             ; preds = %match.arm
  br label %merge, !dbg !365

merge:                                            ; preds = %else
  %new_esc = alloca i64, align 8, !dbg !366
  %escape_of6 = load i64, ptr %escape_of, align 8, !dbg !366, !tbaa !5
  %num_locals7 = load i64, ptr %num_locals, align 8, !dbg !366, !tbaa !5
  %call8 = call i64 @copy_u64_list(i64 %escape_of6, i64 %num_locals7), !dbg !366
  store i64 %call8, ptr %new_esc, align 8, !dbg !366, !tbaa !5
    #dbg_declare(ptr %new_esc, !350, !DIExpression(), !367)
  %new_pts = alloca i64, align 8, !dbg !368
  %points_to9 = load i64, ptr %points_to, align 8, !dbg !368, !tbaa !5
  %num_locals10 = load i64, ptr %num_locals, align 8, !dbg !368, !tbaa !5
  %call11 = call i64 @copy_u64_list(i64 %points_to9, i64 %num_locals10), !dbg !368
  store i64 %call11, ptr %new_pts, align 8, !dbg !368, !tbaa !5
    #dbg_declare(ptr %new_pts, !351, !DIExpression(), !369)
  %esc_changed = alloca i64, align 8, !dbg !370
  store i64 0, ptr %esc_changed, align 8, !dbg !370, !tbaa !5
    #dbg_declare(ptr %esc_changed, !352, !DIExpression(), !371)
  %pts_changed = alloca i64, align 8, !dbg !372
  store i64 0, ptr %pts_changed, align 8, !dbg !372, !tbaa !5
    #dbg_declare(ptr %pts_changed, !353, !DIExpression(), !373)
  %new_pts12 = load i64, ptr %new_pts, align 8, !dbg !374, !tbaa !5
  %dest_lid13 = load i64, ptr %dest_lid, align 8, !dbg !374, !tbaa !5
  %idx = call i64 @List.__index(i64 %new_pts12, i64 %dest_lid13), !dbg !374
  %old_pts = alloca i64, align 8, !dbg !374
  store i64 %idx, ptr %old_pts, align 8, !dbg !374
    #dbg_declare(ptr %old_pts, !354, !DIExpression(), !375)
  %new_pts14 = load i64, ptr %new_pts, align 8, !dbg !376, !tbaa !5
  %idx15 = call i64 @List.__index(i64 %new_pts14, i64 %local_id), !dbg !376
  %src_pts = alloca i64, align 8, !dbg !376
  store i64 %idx15, ptr %src_pts, align 8, !dbg !376
    #dbg_declare(ptr %src_pts, !355, !DIExpression(), !377)
  %or = or i64 %idx, %idx15, !dbg !378
  %merged = alloca i64, align 8, !dbg !378
  store i64 %or, ptr %merged, align 8, !dbg !378
    #dbg_declare(ptr %merged, !356, !DIExpression(), !379)
  %ne = icmp ne i64 %or, %idx, !dbg !378
  %ne.i64 = zext i1 %ne to i64, !dbg !378
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !378
  br i1 %cond16, label %then17, label %else18, !dbg !378

then17:                                           ; preds = %merge
  %new_pts20 = load i64, ptr %new_pts, align 8, !dbg !380, !tbaa !5
  %dest_lid21 = load i64, ptr %dest_lid, align 8, !dbg !380, !tbaa !5
  %num_locals22 = load i64, ptr %num_locals, align 8, !dbg !380, !tbaa !5
  %call23 = call i64 @set_u64(i64 %new_pts20, i64 %dest_lid21, i64 %or, i64 %num_locals22), !dbg !380
  store i64 %call23, ptr %new_pts, align 8, !dbg !380, !tbaa !5
  store i64 1, ptr %pts_changed, align 8, !dbg !381, !tbaa !5
  br label %merge19, !dbg !381

else18:                                           ; preds = %merge
  br label %merge19, !dbg !381

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !381
  %new_esc24 = load i64, ptr %new_esc, align 8, !dbg !382, !tbaa !5
  %dest_lid25 = load i64, ptr %dest_lid, align 8, !dbg !382, !tbaa !5
  %idx26 = call i64 @List.__index(i64 %new_esc24, i64 %dest_lid25), !dbg !382
  %old_esc = alloca i64, align 8, !dbg !382
  store i64 %idx26, ptr %old_esc, align 8, !dbg !382
    #dbg_declare(ptr %old_esc, !357, !DIExpression(), !383)
  %new_esc27 = load i64, ptr %new_esc, align 8, !dbg !384, !tbaa !5
  %idx28 = call i64 @List.__index(i64 %new_esc27, i64 %local_id), !dbg !384
  %src_esc = alloca i64, align 8, !dbg !384
  store i64 %idx28, ptr %src_esc, align 8, !dbg !384
    #dbg_declare(ptr %src_esc, !358, !DIExpression(), !385)
  %call29 = call i64 @escape_join(i64 %idx26, i64 %idx28), !dbg !386
  %joined = alloca i64, align 8, !dbg !386
  store i64 %call29, ptr %joined, align 8, !dbg !386
    #dbg_declare(ptr %joined, !359, !DIExpression(), !387)
  %ne30 = icmp ne i64 %call29, %idx26, !dbg !386
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !386
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !386
  br i1 %cond32, label %then33, label %else34, !dbg !386

then33:                                           ; preds = %merge19
  %new_esc36 = load i64, ptr %new_esc, align 8, !dbg !388, !tbaa !5
  %dest_lid37 = load i64, ptr %dest_lid, align 8, !dbg !388, !tbaa !5
  %num_locals38 = load i64, ptr %num_locals, align 8, !dbg !388, !tbaa !5
  %call39 = call i64 @set_u64(i64 %new_esc36, i64 %dest_lid37, i64 %call29, i64 %num_locals38), !dbg !388
  store i64 %call39, ptr %new_esc, align 8, !dbg !388, !tbaa !5
  store i64 1, ptr %esc_changed, align 8, !dbg !389, !tbaa !5
  br label %merge35, !dbg !389

else34:                                           ; preds = %merge19
  br label %merge35, !dbg !389

merge35:                                          ; preds = %else34, %then33
  %ifval40 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !389
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !364
  %new_esc41 = load i64, ptr %new_esc, align 8, !dbg !364, !tbaa !5
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !364
  store i64 %new_esc41, ptr %field42, align 8, !dbg !364
  %new_pts43 = load i64, ptr %new_pts, align 8, !dbg !364, !tbaa !5
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !364
  store i64 %new_pts43, ptr %field44, align 8, !dbg !364
  %esc_changed45 = load i64, ptr %esc_changed, align 8, !dbg !364, !tbaa !5
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !364
  store i64 %esc_changed45, ptr %field46, align 8, !dbg !364
  %pts_changed47 = load i64, ptr %pts_changed, align 8, !dbg !364, !tbaa !5
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !364
  store i64 %pts_changed47, ptr %field48, align 8, !dbg !364
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !364
  ret i64 %struct.i64, !dbg !364

match.arm49:                                      ; preds = %match.next
  %payload51 = ashr i64 %op1, 8, !dbg !364
  %escape_of52 = load i64, ptr %escape_of, align 8, !dbg !360, !tbaa !5
  %points_to53 = load i64, ptr %points_to, align 8, !dbg !360, !tbaa !5
  %num_locals54 = load i64, ptr %num_locals, align 8, !dbg !360, !tbaa !5
  %call55 = call i64 @no_change(i64 %escape_of52, i64 %points_to53, i64 %num_locals54), !dbg !360
  ret i64 %call55, !dbg !360
}

define internal i64 @propagate_escape_to_pointees(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !128 {
entry:
  %lid = alloca i64, align 8, !dbg !361
  store i64 %0, ptr %lid, align 8, !dbg !361
  %level = alloca i64, align 8, !dbg !361
  store i64 %1, ptr %level, align 8, !dbg !361
  %escape_of = alloca i64, align 8, !dbg !361
  store i64 %2, ptr %escape_of, align 8, !dbg !361
  %points_to = alloca i64, align 8, !dbg !361
  store i64 %3, ptr %points_to, align 8, !dbg !361
  %num_locals = alloca i64, align 8, !dbg !361
  store i64 %4, ptr %num_locals, align 8, !dbg !361
  %result = alloca i64, align 8, !dbg !390
  %escape_of1 = load i64, ptr %escape_of, align 8, !dbg !390, !tbaa !5
  %num_locals2 = load i64, ptr %num_locals, align 8, !dbg !390, !tbaa !5
  %call = call i64 @copy_u64_list(i64 %escape_of1, i64 %num_locals2), !dbg !390
  store i64 %call, ptr %result, align 8, !dbg !390, !tbaa !5
    #dbg_declare(ptr %result, !130, !DIExpression(), !391)
  %changed = alloca i64, align 8, !dbg !392
  store i64 0, ptr %changed, align 8, !dbg !392, !tbaa !5
    #dbg_declare(ptr %changed, !131, !DIExpression(), !393)
  %points_to3 = load i64, ptr %points_to, align 8, !dbg !394, !tbaa !5
  %lid4 = load i64, ptr %lid, align 8, !dbg !394, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %points_to3, i64 %lid4), !dbg !394
  %pts = alloca i64, align 8, !dbg !394
  store i64 %tget, ptr %pts, align 8, !dbg !394
    #dbg_declare(ptr %pts, !132, !DIExpression(), !395)
  %num_locals5 = load i64, ptr %num_locals, align 8, !dbg !396, !tbaa !5
  %i = alloca i64, align 8, !dbg !396
  store i64 0, ptr %i, align 8, !dbg !396
  br label %for.cond, !dbg !396

for.cond:                                         ; preds = %for.inc, %entry
  %i6 = load i64, ptr %i, align 8, !dbg !396
  %cmp = icmp slt i64 %i6, %num_locals5, !dbg !396
  br i1 %cmp, label %for.body, label %for.end, !dbg !396

for.body:                                         ; preds = %for.cond
  %i7 = load i64, ptr %i, align 8, !dbg !396, !tbaa !5
  %call8 = call i64 @has_bit(i64 %tget, i64 %i7), !dbg !396
  %cond = trunc i64 %call8 to i1, !dbg !396
  br i1 %cond, label %then, label %else, !dbg !396

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !397
  %i.next = add i64 %i.cur, 1, !dbg !397
  store i64 %i.next, ptr %i, align 8, !dbg !397
  br label %for.cond, !dbg !397

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %result22 = load i64, ptr %result, align 8, !dbg !127, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !127
  store i64 %result22, ptr %field, align 8, !dbg !127
  %changed23 = load i64, ptr %changed, align 8, !dbg !127, !tbaa !5
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !127
  store i64 %changed23, ptr %field24, align 8, !dbg !127
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !127
  ret i64 %struct.i64, !dbg !127

then:                                             ; preds = %for.body
  %result9 = load i64, ptr %result, align 8, !dbg !398, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !398, !tbaa !5
  %idx = call i64 @List.__index(i64 %result9, i64 %i10), !dbg !398
  %old = alloca i64, align 8, !dbg !398
  store i64 %idx, ptr %old, align 8, !dbg !398
    #dbg_declare(ptr %old, !133, !DIExpression(), !399)
  %level11 = load i64, ptr %level, align 8, !dbg !400, !tbaa !5
  %call12 = call i64 @escape_join(i64 %idx, i64 %level11), !dbg !400
  %joined = alloca i64, align 8, !dbg !400
  store i64 %call12, ptr %joined, align 8, !dbg !400
    #dbg_declare(ptr %joined, !134, !DIExpression(), !401)
  %ne = icmp ne i64 %call12, %idx, !dbg !400
  %ne.i64 = zext i1 %ne to i64, !dbg !400
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !400
  br i1 %cond13, label %then14, label %else15, !dbg !400

else:                                             ; preds = %for.body
  br label %merge, !dbg !397

merge:                                            ; preds = %else, %merge16
  %ifval21 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !397
  br label %for.inc, !dbg !397

then14:                                           ; preds = %then
  %result17 = load i64, ptr %result, align 8, !dbg !402, !tbaa !5
  %i18 = load i64, ptr %i, align 8, !dbg !402, !tbaa !5
  %num_locals19 = load i64, ptr %num_locals, align 8, !dbg !402, !tbaa !5
  %call20 = call i64 @set_u64(i64 %result17, i64 %i18, i64 %call12, i64 %num_locals19), !dbg !402
  store i64 %call20, ptr %result, align 8, !dbg !402, !tbaa !5
  store i64 1, ptr %changed, align 8, !dbg !397, !tbaa !5
  br label %merge16, !dbg !397

else15:                                           ; preds = %then
  br label %merge16, !dbg !397

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 1, %then14 ], [ 0, %else15 ], !dbg !397
  br label %merge, !dbg !397
}

declare i64 @PhiMirInstr.__field_get_dest(i64)

declare i64 @PhiSourceMirInstr.__field_get_operand(i64)

define i64 @PropResult.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !361
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !361
  %result = load i64, ptr %f.ptr, align 8, !dbg !361
  ret i64 %result, !dbg !361
}

define i64 @PropResult.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !361
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !361
  store i64 %1, ptr %f.ptr, align 8, !dbg !361
  ret i64 0, !dbg !361
}

define i64 @PropResult.__field_get_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !361
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !361
  %changed = load i64, ptr %f.ptr, align 8, !dbg !361
  ret i64 %changed, !dbg !361
}

define i64 @PropResult.__field_set_changed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !361
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !361
  store i64 %1, ptr %f.ptr, align 8, !dbg !361
  ret i64 0, !dbg !361
}

declare i64 @MirLocal.__field_get_name(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/escape.vl", directory: ".")
!2 = distinct !DISubprogram(name: "escape_join", linkageName: "escape_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 42, column: 9, scope: !2)
!10 = !DILocation(line: 44, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "escape_name", linkageName: "escape_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 49, column: 9, scope: !11)
!13 = !DILocation(line: 52, column: 9, scope: !11)
!14 = !DILocation(line: 55, column: 9, scope: !11)
!15 = !DILocation(line: 57, column: 5, scope: !11)
!16 = distinct !DISubprogram(name: "has_escape_errors", linkageName: "has_escape_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 91, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "escape_error_count", linkageName: "escape_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 95, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "get_escape_error", linkageName: "get_escape_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 99, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "is_stack_promotable", linkageName: "is_stack_promotable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 104, column: 9, scope: !22)
!24 = !DILocation(line: 106, column: 5, scope: !22)
!25 = distinct !DISubprogram(name: "get_escape_class", linkageName: "get_escape_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 111, column: 9, scope: !25)
!27 = !DILocation(line: 113, column: 5, scope: !25)
!28 = distinct !DISubprogram(name: "does_escape", linkageName: "does_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 117, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "bit", linkageName: "bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "one", scope: !30, file: !1, line: 125, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocation(line: 125, column: 5, scope: !30)
!35 = !DILocation(line: 125, scope: !30)
!36 = !DILocation(line: 126, column: 5, scope: !30)
!37 = distinct !DISubprogram(name: "has_bit", linkageName: "has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 131, column: 9, scope: !37)
!39 = !DILocation(line: 133, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "add_bit", linkageName: "add_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 138, column: 9, scope: !40)
!42 = !DILocation(line: 140, column: 5, scope: !40)
!43 = distinct !DISubprogram(name: "analyze_escapes", linkageName: "analyze_escapes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60}
!45 = !DILocalVariable(name: "num_locals", scope: !43, file: !1, line: 149, type: !33)
!46 = !DILocalVariable(name: "errors", scope: !43, file: !1, line: 150, type: !33)
!47 = !DILocalVariable(name: "escape_of", scope: !43, file: !1, line: 153, type: !33)
!48 = !DILocalVariable(name: "points_to", scope: !43, file: !1, line: 154, type: !33)
!49 = !DILocalVariable(name: "local", scope: !43, file: !1, line: 162, type: !33)
!50 = !DILocalVariable(name: "local_kind", scope: !43, file: !1, line: 163, type: !33)
!51 = !DILocalVariable(name: "max_iters", scope: !43, file: !1, line: 170, type: !33)
!52 = !DILocalVariable(name: "iter", scope: !43, file: !1, line: 171, type: !33)
!53 = !DILocalVariable(name: "changed", scope: !43, file: !1, line: 172, type: !33)
!54 = !DILocalVariable(name: "bid", scope: !43, file: !1, line: 182, type: !33)
!55 = !DILocalVariable(name: "block", scope: !43, file: !1, line: 189, type: !33)
!56 = !DILocalVariable(name: "block_stmts", scope: !43, file: !1, line: 190, type: !33)
!57 = !DILocalVariable(name: "stmt", scope: !43, file: !1, line: 194, type: !33)
!58 = !DILocalVariable(name: "r", scope: !43, file: !1, line: 195, type: !33)
!59 = !DILocalVariable(name: "block_term", scope: !43, file: !1, line: 208, type: !33)
!60 = !DILocalVariable(name: "r", scope: !43, file: !1, line: 209, type: !33)
!61 = !DILocation(line: 149, column: 5, scope: !43)
!62 = !DILocation(line: 149, scope: !43)
!63 = !DILocation(line: 150, column: 5, scope: !43)
!64 = !DILocation(line: 150, scope: !43)
!65 = !DILocation(line: 153, column: 5, scope: !43)
!66 = !DILocation(line: 153, scope: !43)
!67 = !DILocation(line: 154, column: 5, scope: !43)
!68 = !DILocation(line: 154, scope: !43)
!69 = !DILocation(line: 155, column: 5, scope: !43)
!70 = !DILocation(line: 161, column: 5, scope: !43)
!71 = !DILocation(line: 162, column: 9, scope: !43)
!72 = !DILocation(line: 162, scope: !43)
!73 = !DILocation(line: 163, column: 9, scope: !43)
!74 = !DILocation(line: 163, scope: !43)
!75 = !DILocation(line: 165, column: 23, scope: !43)
!76 = !DILocation(line: 170, column: 5, scope: !43)
!77 = !DILocation(line: 170, scope: !43)
!78 = !DILocation(line: 171, column: 5, scope: !43)
!79 = !DILocation(line: 171, scope: !43)
!80 = !DILocation(line: 172, column: 5, scope: !43)
!81 = !DILocation(line: 172, scope: !43)
!82 = !DILocation(line: 174, column: 5, scope: !43)
!83 = !DILocation(line: 220, column: 14, scope: !43)
!84 = !DILocation(line: 223, column: 5, scope: !43)
!85 = !DILocation(line: 176, column: 13, scope: !43)
!86 = !DILocation(line: 179, column: 17, scope: !43)
!87 = !DILocation(line: 181, column: 9, scope: !43)
!88 = !DILocation(line: 182, column: 13, scope: !43)
!89 = !DILocation(line: 182, scope: !43)
!90 = !DILocation(line: 217, column: 25, scope: !43)
!91 = !DILocation(line: 184, column: 17, scope: !43)
!92 = !DILocation(line: 187, column: 17, scope: !43)
!93 = !DILocation(line: 189, column: 13, scope: !43)
!94 = !DILocation(line: 189, scope: !43)
!95 = !DILocation(line: 190, column: 13, scope: !43)
!96 = !DILocation(line: 190, scope: !43)
!97 = !DILocation(line: 193, column: 13, scope: !43)
!98 = !DILocation(line: 194, column: 17, scope: !43)
!99 = !DILocation(line: 194, scope: !43)
!100 = !DILocation(line: 195, column: 17, scope: !43)
!101 = !{!102, !102, i64 0}
!102 = !{!"vela_ptr", !7, i64 0}
!103 = !DILocation(line: 195, scope: !43)
!104 = !DILocation(line: 203, column: 29, scope: !43)
!105 = !DILocation(line: 208, column: 13, scope: !43)
!106 = !DILocation(line: 208, scope: !43)
!107 = !DILocation(line: 209, column: 13, scope: !43)
!108 = !DILocation(line: 209, scope: !43)
!109 = !DILocation(line: 198, column: 31, scope: !43)
!110 = !DILocation(line: 199, column: 29, scope: !43)
!111 = !DILocation(line: 202, column: 31, scope: !43)
!112 = !DILocation(line: 212, column: 27, scope: !43)
!113 = !DILocation(line: 213, column: 25, scope: !43)
!114 = !DILocation(line: 216, column: 27, scope: !43)
!115 = distinct !DISubprogram(name: "build_result", linkageName: "build_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124, !125, !126}
!117 = !DILocalVariable(name: "errs", scope: !115, file: !1, line: 615, type: !33)
!118 = !DILocalVariable(name: "promotable", scope: !115, file: !1, line: 616, type: !33)
!119 = !DILocalVariable(name: "local", scope: !115, file: !1, line: 619, type: !33)
!120 = !DILocalVariable(name: "local_name", scope: !115, file: !1, line: 620, type: !33)
!121 = !DILocalVariable(name: "esc", scope: !115, file: !1, line: 621, type: !33)
!122 = !DILocalVariable(name: "scope", scope: !115, file: !1, line: 622, type: !33)
!123 = !DILocalVariable(name: "pts", scope: !115, file: !1, line: 640, type: !33)
!124 = !DILocalVariable(name: "target_scope", scope: !115, file: !1, line: 643, type: !33)
!125 = !DILocalVariable(name: "target_local", scope: !115, file: !1, line: 648, type: !33)
!126 = !DILocalVariable(name: "target_name", scope: !115, file: !1, line: 649, type: !33)
!127 = !DILocation(line: 603, column: 5, scope: !128)
!128 = distinct !DISubprogram(name: "propagate_escape_to_pointees", linkageName: "propagate_escape_to_pointees", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133, !134}
!130 = !DILocalVariable(name: "result", scope: !128, file: !1, line: 588, type: !33)
!131 = !DILocalVariable(name: "changed", scope: !128, file: !1, line: 589, type: !33)
!132 = !DILocalVariable(name: "pts", scope: !128, file: !1, line: 590, type: !33)
!133 = !DILocalVariable(name: "old", scope: !128, file: !1, line: 594, type: !33)
!134 = !DILocalVariable(name: "joined", scope: !128, file: !1, line: 595, type: !33)
!135 = !DILocation(line: 615, column: 5, scope: !115)
!136 = !DILocation(line: 615, scope: !115)
!137 = !DILocation(line: 616, column: 5, scope: !115)
!138 = !DILocation(line: 616, scope: !115)
!139 = !DILocation(line: 618, column: 5, scope: !115)
!140 = !DILocation(line: 619, column: 9, scope: !115)
!141 = !DILocation(line: 619, scope: !115)
!142 = !DILocation(line: 620, column: 9, scope: !115)
!143 = !DILocation(line: 620, scope: !115)
!144 = !DILocation(line: 621, column: 9, scope: !115)
!145 = !DILocation(line: 621, scope: !115)
!146 = !DILocation(line: 622, column: 9, scope: !115)
!147 = !DILocation(line: 622, scope: !115)
!148 = !DILocation(line: 665, column: 28, scope: !115)
!149 = !DILocation(line: 670, column: 5, scope: !115)
!150 = !DILocation(line: 640, column: 13, scope: !115)
!151 = !DILocation(line: 640, scope: !115)
!152 = !DILocation(line: 641, column: 13, scope: !115)
!153 = !DILocation(line: 649, column: 33, scope: !115)
!154 = !DILocation(line: 643, column: 21, scope: !115)
!155 = !DILocation(line: 643, scope: !115)
!156 = !DILocation(line: 648, column: 33, scope: !115)
!157 = !DILocation(line: 648, scope: !115)
!158 = !DILocation(line: 649, scope: !115)
!159 = distinct !DISubprogram(name: "process_stmt", linkageName: "process_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 239, column: 5, scope: !161)
!161 = distinct !DISubprogram(name: "no_change", linkageName: "no_change", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 263, column: 13, scope: !159)
!163 = !DILocation(line: 266, column: 5, scope: !159)
!164 = !DILocation(line: 252, column: 13, scope: !159)
!165 = !DILocation(line: 256, column: 13, scope: !159)
!166 = !DILocation(line: 260, column: 13, scope: !159)
!167 = distinct !DISubprogram(name: "process_term", linkageName: "process_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171, !172, !173, !174}
!169 = !DILocalVariable(name: "lid", scope: !167, file: !1, line: 476, type: !33)
!170 = !DILocalVariable(name: "new_esc", scope: !167, file: !1, line: 480, type: !33)
!171 = !DILocalVariable(name: "esc_changed", scope: !167, file: !1, line: 481, type: !33)
!172 = !DILocalVariable(name: "old", scope: !167, file: !1, line: 484, type: !33)
!173 = !DILocalVariable(name: "joined", scope: !167, file: !1, line: 485, type: !33)
!174 = !DILocalVariable(name: "r", scope: !167, file: !1, line: 492, type: !33)
!175 = !DILocation(line: 454, column: 5, scope: !176)
!176 = distinct !DISubprogram(name: "process_phi", linkageName: "process_phi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190}
!178 = !DILocalVariable(name: "dest_lid", scope: !176, file: !1, line: 410, type: !33)
!179 = !DILocalVariable(name: "new_esc", scope: !176, file: !1, line: 415, type: !33)
!180 = !DILocalVariable(name: "new_pts", scope: !176, file: !1, line: 416, type: !33)
!181 = !DILocalVariable(name: "esc_changed", scope: !176, file: !1, line: 417, type: !33)
!182 = !DILocalVariable(name: "pts_changed", scope: !176, file: !1, line: 418, type: !33)
!183 = !DILocalVariable(name: "src", scope: !176, file: !1, line: 422, type: !33)
!184 = !DILocalVariable(name: "src_lid", scope: !176, file: !1, line: 426, type: !33)
!185 = !DILocalVariable(name: "old_pts", scope: !176, file: !1, line: 429, type: !33)
!186 = !DILocalVariable(name: "src_pts", scope: !176, file: !1, line: 430, type: !33)
!187 = !DILocalVariable(name: "merged", scope: !176, file: !1, line: 431, type: !33)
!188 = !DILocalVariable(name: "old_esc", scope: !176, file: !1, line: 438, type: !33)
!189 = !DILocalVariable(name: "src_esc", scope: !176, file: !1, line: 439, type: !33)
!190 = !DILocalVariable(name: "joined", scope: !176, file: !1, line: 440, type: !33)
!191 = !DILocation(line: 521, column: 13, scope: !167)
!192 = !DILocation(line: 524, column: 5, scope: !167)
!193 = !DILocation(line: 507, column: 21, scope: !167)
!194 = !DILocation(line: 472, column: 17, scope: !167)
!195 = !DILocation(line: 476, column: 21, scope: !167)
!196 = !DILocation(line: 476, scope: !167)
!197 = !DILocation(line: 499, column: 21, scope: !167)
!198 = !DILocation(line: 478, column: 25, scope: !167)
!199 = !DILocation(line: 480, column: 21, scope: !167)
!200 = !DILocation(line: 480, scope: !167)
!201 = !DILocation(line: 481, column: 21, scope: !167)
!202 = !DILocation(line: 481, scope: !167)
!203 = !DILocation(line: 484, column: 21, scope: !167)
!204 = !DILocation(line: 484, scope: !167)
!205 = !DILocation(line: 485, column: 21, scope: !167)
!206 = !DILocation(line: 485, scope: !167)
!207 = !DILocation(line: 487, column: 33, scope: !167)
!208 = !DILocation(line: 488, column: 37, scope: !167)
!209 = !DILocation(line: 492, column: 21, scope: !167)
!210 = !DILocation(line: 492, scope: !167)
!211 = !DILocation(line: 495, column: 33, scope: !167)
!212 = !DILocation(line: 496, column: 37, scope: !167)
!213 = !DILocation(line: 512, column: 13, scope: !167)
!214 = !DILocation(line: 515, column: 13, scope: !167)
!215 = !DILocation(line: 518, column: 13, scope: !167)
!216 = distinct !DISubprogram(name: "copy_u64_list", linkageName: "copy_u64_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "result", scope: !216, file: !1, line: 684, type: !33)
!219 = !DILocation(line: 684, column: 5, scope: !216)
!220 = !DILocation(line: 684, scope: !216)
!221 = !DILocation(line: 685, column: 5, scope: !216)
!222 = !DILocation(line: 688, column: 5, scope: !216)
!223 = distinct !DISubprogram(name: "process_assign", linkageName: "process_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238}
!225 = !DILocalVariable(name: "dest_lid", scope: !223, file: !1, line: 277, type: !33)
!226 = !DILocalVariable(name: "new_esc", scope: !223, file: !1, line: 282, type: !33)
!227 = !DILocalVariable(name: "new_pts", scope: !223, file: !1, line: 283, type: !33)
!228 = !DILocalVariable(name: "esc_changed", scope: !223, file: !1, line: 284, type: !33)
!229 = !DILocalVariable(name: "pts_changed", scope: !223, file: !1, line: 285, type: !33)
!230 = !DILocalVariable(name: "src_lid", scope: !223, file: !1, line: 290, type: !33)
!231 = !DILocalVariable(name: "old_pts", scope: !223, file: !1, line: 292, type: !33)
!232 = !DILocalVariable(name: "new_val", scope: !223, file: !1, line: 293, type: !33)
!233 = !DILocalVariable(name: "r", scope: !223, file: !1, line: 302, type: !33)
!234 = !DILocalVariable(name: "r", scope: !223, file: !1, line: 310, type: !33)
!235 = !DILocalVariable(name: "op", scope: !223, file: !1, line: 320, type: !33)
!236 = !DILocalVariable(name: "r", scope: !223, file: !1, line: 321, type: !33)
!237 = !DILocalVariable(name: "dest_esc", scope: !223, file: !1, line: 339, type: !33)
!238 = !DILocalVariable(name: "r", scope: !223, file: !1, line: 341, type: !33)
!239 = !DILocation(line: 277, column: 5, scope: !223)
!240 = !DILocation(line: 277, scope: !223)
!241 = !DILocation(line: 279, column: 9, scope: !223)
!242 = !DILocation(line: 282, column: 5, scope: !223)
!243 = !DILocation(line: 282, scope: !223)
!244 = !DILocation(line: 283, column: 5, scope: !223)
!245 = !DILocation(line: 283, scope: !223)
!246 = !DILocation(line: 284, column: 5, scope: !223)
!247 = !DILocation(line: 284, scope: !223)
!248 = !DILocation(line: 285, column: 5, scope: !223)
!249 = !DILocation(line: 285, scope: !223)
!250 = !DILocation(line: 326, column: 48, scope: !223)
!251 = !DILocation(line: 339, column: 5, scope: !223)
!252 = !DILocation(line: 339, scope: !223)
!253 = !DILocation(line: 290, column: 13, scope: !223)
!254 = !DILocation(line: 290, scope: !223)
!255 = !DILocation(line: 296, column: 33, scope: !223)
!256 = !DILocation(line: 292, column: 17, scope: !223)
!257 = !DILocation(line: 292, scope: !223)
!258 = !DILocation(line: 293, column: 17, scope: !223)
!259 = !DILocation(line: 293, scope: !223)
!260 = !DILocation(line: 295, column: 29, scope: !223)
!261 = !DILocation(line: 302, column: 13, scope: !223)
!262 = !DILocation(line: 302, scope: !223)
!263 = !DILocation(line: 304, column: 21, scope: !223)
!264 = !DILocation(line: 305, column: 21, scope: !223)
!265 = !DILocation(line: 306, column: 25, scope: !223)
!266 = !DILocation(line: 307, column: 25, scope: !223)
!267 = !DILocation(line: 310, column: 13, scope: !223)
!268 = !DILocation(line: 310, scope: !223)
!269 = !DILocation(line: 312, column: 21, scope: !223)
!270 = !DILocation(line: 313, column: 21, scope: !223)
!271 = !DILocation(line: 314, column: 25, scope: !223)
!272 = !DILocation(line: 315, column: 25, scope: !223)
!273 = !DILocation(line: 319, column: 13, scope: !223)
!274 = !DILocation(line: 320, column: 17, scope: !223)
!275 = !DILocation(line: 320, scope: !223)
!276 = !DILocation(line: 321, column: 17, scope: !223)
!277 = !DILocation(line: 321, scope: !223)
!278 = !DILocation(line: 323, column: 25, scope: !223)
!279 = !DILocation(line: 324, column: 25, scope: !223)
!280 = !DILocation(line: 325, column: 48, scope: !223)
!281 = !DILocation(line: 341, column: 9, scope: !223)
!282 = !DILocation(line: 341, scope: !223)
!283 = !DILocation(line: 345, column: 25, scope: !223)
!284 = !DILocation(line: 349, column: 5, scope: !223)
!285 = !DILocation(line: 344, column: 21, scope: !223)
!286 = distinct !DISubprogram(name: "process_call", linkageName: "process_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291, !292, !293, !294}
!288 = !DILocalVariable(name: "new_esc", scope: !286, file: !1, line: 364, type: !33)
!289 = !DILocalVariable(name: "esc_changed", scope: !286, file: !1, line: 365, type: !33)
!290 = !DILocalVariable(name: "arg", scope: !286, file: !1, line: 369, type: !33)
!291 = !DILocalVariable(name: "lid", scope: !286, file: !1, line: 372, type: !33)
!292 = !DILocalVariable(name: "old", scope: !286, file: !1, line: 374, type: !33)
!293 = !DILocalVariable(name: "joined", scope: !286, file: !1, line: 375, type: !33)
!294 = !DILocalVariable(name: "r", scope: !286, file: !1, line: 381, type: !33)
!295 = !DILocation(line: 364, column: 5, scope: !286)
!296 = !DILocation(line: 364, scope: !286)
!297 = !DILocation(line: 365, column: 5, scope: !286)
!298 = !DILocation(line: 365, scope: !286)
!299 = !DILocation(line: 368, column: 5, scope: !286)
!300 = !DILocation(line: 369, column: 9, scope: !286)
!301 = !DILocation(line: 369, scope: !286)
!302 = !DILocation(line: 385, column: 37, scope: !286)
!303 = !DILocation(line: 395, column: 5, scope: !286)
!304 = !DILocation(line: 372, column: 17, scope: !286)
!305 = !DILocation(line: 372, scope: !286)
!306 = !DILocation(line: 374, column: 21, scope: !286)
!307 = !DILocation(line: 374, scope: !286)
!308 = !DILocation(line: 375, column: 21, scope: !286)
!309 = !DILocation(line: 375, scope: !286)
!310 = !DILocation(line: 377, column: 33, scope: !286)
!311 = !DILocation(line: 378, column: 37, scope: !286)
!312 = !DILocation(line: 381, column: 21, scope: !286)
!313 = !DILocation(line: 381, scope: !286)
!314 = !DILocation(line: 384, column: 33, scope: !286)
!315 = !DILocation(line: 410, column: 5, scope: !176)
!316 = !DILocation(line: 410, scope: !176)
!317 = !DILocation(line: 412, column: 9, scope: !176)
!318 = !DILocation(line: 415, column: 5, scope: !176)
!319 = !DILocation(line: 415, scope: !176)
!320 = !DILocation(line: 416, column: 5, scope: !176)
!321 = !DILocation(line: 416, scope: !176)
!322 = !DILocation(line: 417, column: 5, scope: !176)
!323 = !DILocation(line: 417, scope: !176)
!324 = !DILocation(line: 418, column: 5, scope: !176)
!325 = !DILocation(line: 418, scope: !176)
!326 = !DILocation(line: 421, column: 5, scope: !176)
!327 = !DILocation(line: 422, column: 9, scope: !176)
!328 = !DILocation(line: 422, scope: !176)
!329 = !DILocation(line: 444, column: 37, scope: !176)
!330 = !DILocation(line: 426, column: 17, scope: !176)
!331 = !DILocation(line: 426, scope: !176)
!332 = !DILocation(line: 429, column: 21, scope: !176)
!333 = !DILocation(line: 429, scope: !176)
!334 = !DILocation(line: 430, column: 21, scope: !176)
!335 = !DILocation(line: 430, scope: !176)
!336 = !DILocation(line: 431, column: 21, scope: !176)
!337 = !DILocation(line: 431, scope: !176)
!338 = !DILocation(line: 433, column: 33, scope: !176)
!339 = !DILocation(line: 435, column: 37, scope: !176)
!340 = !DILocation(line: 438, column: 21, scope: !176)
!341 = !DILocation(line: 438, scope: !176)
!342 = !DILocation(line: 439, column: 21, scope: !176)
!343 = !DILocation(line: 439, scope: !176)
!344 = !DILocation(line: 440, column: 21, scope: !176)
!345 = !DILocation(line: 440, scope: !176)
!346 = !DILocation(line: 442, column: 33, scope: !176)
!347 = distinct !DISubprogram(name: "propagate_from_op", linkageName: "propagate_from_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !348)
!348 = !{!349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359}
!349 = !DILocalVariable(name: "src_lid", scope: !347, file: !1, line: 537, type: !33)
!350 = !DILocalVariable(name: "new_esc", scope: !347, file: !1, line: 541, type: !33)
!351 = !DILocalVariable(name: "new_pts", scope: !347, file: !1, line: 542, type: !33)
!352 = !DILocalVariable(name: "esc_changed", scope: !347, file: !1, line: 543, type: !33)
!353 = !DILocalVariable(name: "pts_changed", scope: !347, file: !1, line: 544, type: !33)
!354 = !DILocalVariable(name: "old_pts", scope: !347, file: !1, line: 547, type: !33)
!355 = !DILocalVariable(name: "src_pts", scope: !347, file: !1, line: 548, type: !33)
!356 = !DILocalVariable(name: "merged", scope: !347, file: !1, line: 549, type: !33)
!357 = !DILocalVariable(name: "old_esc", scope: !347, file: !1, line: 556, type: !33)
!358 = !DILocalVariable(name: "src_esc", scope: !347, file: !1, line: 557, type: !33)
!359 = !DILocalVariable(name: "joined", scope: !347, file: !1, line: 558, type: !33)
!360 = !DILocation(line: 572, column: 13, scope: !347)
!361 = !DILocation(line: 575, column: 5, scope: !347)
!362 = !DILocation(line: 537, column: 13, scope: !347)
!363 = !DILocation(line: 537, scope: !347)
!364 = !DILocation(line: 564, column: 13, scope: !347)
!365 = !DILocation(line: 539, column: 17, scope: !347)
!366 = !DILocation(line: 541, column: 13, scope: !347)
!367 = !DILocation(line: 541, scope: !347)
!368 = !DILocation(line: 542, column: 13, scope: !347)
!369 = !DILocation(line: 542, scope: !347)
!370 = !DILocation(line: 543, column: 13, scope: !347)
!371 = !DILocation(line: 543, scope: !347)
!372 = !DILocation(line: 544, column: 13, scope: !347)
!373 = !DILocation(line: 544, scope: !347)
!374 = !DILocation(line: 547, column: 13, scope: !347)
!375 = !DILocation(line: 547, scope: !347)
!376 = !DILocation(line: 548, column: 13, scope: !347)
!377 = !DILocation(line: 548, scope: !347)
!378 = !DILocation(line: 549, column: 13, scope: !347)
!379 = !DILocation(line: 549, scope: !347)
!380 = !DILocation(line: 551, column: 25, scope: !347)
!381 = !DILocation(line: 552, column: 29, scope: !347)
!382 = !DILocation(line: 556, column: 13, scope: !347)
!383 = !DILocation(line: 556, scope: !347)
!384 = !DILocation(line: 557, column: 13, scope: !347)
!385 = !DILocation(line: 557, scope: !347)
!386 = !DILocation(line: 558, column: 13, scope: !347)
!387 = !DILocation(line: 558, scope: !347)
!388 = !DILocation(line: 560, column: 25, scope: !347)
!389 = !DILocation(line: 561, column: 29, scope: !347)
!390 = !DILocation(line: 588, column: 5, scope: !128)
!391 = !DILocation(line: 588, scope: !128)
!392 = !DILocation(line: 589, column: 5, scope: !128)
!393 = !DILocation(line: 589, scope: !128)
!394 = !DILocation(line: 590, column: 5, scope: !128)
!395 = !DILocation(line: 590, scope: !128)
!396 = !DILocation(line: 592, column: 5, scope: !128)
!397 = !DILocation(line: 598, column: 25, scope: !128)
!398 = !DILocation(line: 594, column: 13, scope: !128)
!399 = !DILocation(line: 594, scope: !128)
!400 = !DILocation(line: 595, column: 13, scope: !128)
!401 = !DILocation(line: 595, scope: !128)
!402 = !DILocation(line: 597, column: 24, scope: !128)

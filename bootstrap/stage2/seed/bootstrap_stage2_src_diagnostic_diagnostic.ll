; ModuleID = 'bootstrap/stage2/src/diagnostic/diagnostic.vl'
source_filename = "bootstrap/stage2/src/diagnostic/diagnostic.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"note\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"help\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

define i64 @DiagnosticLevel.Error() {
entry:
  ret i64 0
}

define i64 @DiagnosticLevel.Warning() {
entry:
  ret i64 1
}

define i64 @DiagnosticLevel.Note() {
entry:
  ret i64 2
}

define i64 @DiagnosticLevel.Help() {
entry:
  ret i64 3
}

define i64 @Diagnostic.__field_get_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %level = load i64, ptr %f.ptr, align 8
  ret i64 %level
}

define i64 @Diagnostic.__field_set_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_span(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %span = load i64, ptr %f.ptr, align 8
  ret i64 %span
}

define i64 @Diagnostic.__field_set_span(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @Diagnostic.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_suggestions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %suggestions = load i64, ptr %f.ptr, align 8
  ret i64 %suggestions
}

define i64 @Diagnostic.__field_set_suggestions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.error(i64 %0, i64 %1) !dbg !2 {
entry:
  %span = alloca i64, align 8
  store i64 %0, ptr %span, align 8
  %message = alloca i64, align 8
  store i64 %1, ptr %message, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %span1 = load i64, ptr %span, align 8, !dbg !5, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %span1, ptr %field2, align 8, !dbg !5
  %message3 = load i64, ptr %message, align 8, !dbg !5, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %message3, ptr %field4, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Diagnostic.warning(i64 %0, i64 %1) !dbg !10 {
entry:
  %span = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %span, align 8, !dbg !5
  %message = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %message, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 1, ptr %field, align 8, !dbg !11
  %span1 = load i64, ptr %span, align 8, !dbg !11, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %span1, ptr %field2, align 8, !dbg !11
  %message3 = load i64, ptr %message, align 8, !dbg !11, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %message3, ptr %field4, align 8, !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %call, ptr %field5, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @Diagnostic.note(i64 %0, i64 %1) !dbg !12 {
entry:
  %span = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %span, align 8, !dbg !11
  %message = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %message, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 2, ptr %field, align 8, !dbg !13
  %span1 = load i64, ptr %span, align 8, !dbg !13, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %span1, ptr %field2, align 8, !dbg !13
  %message3 = load i64, ptr %message, align 8, !dbg !13, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %message3, ptr %field4, align 8, !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 %call, ptr %field5, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @Diagnostic.with_suggestion(i64 %0, i64 %1) !dbg !14 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %suggestion = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %suggestion, align 8, !dbg !13
  %self1 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !13
  %suggestions = load i64, ptr %field, align 8, !dbg !13
  %suggestion2 = load i64, ptr %suggestion, align 8, !dbg !13, !tbaa !6
  %call = call i64 @List.push(i64 %suggestions, i64 %suggestion2), !dbg !13
  ret i64 %call, !dbg !13
}

declare i64 @List.push(i64, i64)

define i64 @Diagnostic.format(i64 %0) !dbg !15 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %level_str = alloca i64, align 8, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %level_str, !17, !DIExpression(), !20)
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %level = load i64, ptr %field, align 8, !dbg !19
  %eq = icmp eq i64 %level, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !21, !tbaa !6
  br label %merge, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !21
  %self2 = load i64, ptr %self, align 8, !dbg !21, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !21
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !21
  %level5 = load i64, ptr %field4, align 8, !dbg !21
  %eq6 = icmp eq i64 %level5, 2, !dbg !21
  %eq.i647 = zext i1 %eq6 to i64, !dbg !21
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !21
  br i1 %cond8, label %then9, label %else10, !dbg !21

then9:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !22, !tbaa !6
  br label %merge11, !dbg !22

else10:                                           ; preds = %merge
  br label %merge11, !dbg !22

merge11:                                          ; preds = %else10, %then9
  %ifval12 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), %then9 ], [ 0, %else10 ], !dbg !22
  %self13 = load i64, ptr %self, align 8, !dbg !22, !tbaa !6
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !22
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !22
  %level16 = load i64, ptr %field15, align 8, !dbg !22
  %eq17 = icmp eq i64 %level16, 3, !dbg !22
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !22
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !22
  br i1 %cond19, label %then20, label %else21, !dbg !22

then20:                                           ; preds = %merge11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !23, !tbaa !6
  br label %merge22, !dbg !23

else21:                                           ; preds = %merge11
  br label %merge22, !dbg !23

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), %then20 ], [ 0, %else21 ], !dbg !23
  %self24 = load i64, ptr %self, align 8, !dbg !24, !tbaa !6
  %s.ptr25 = inttoptr i64 %self24 to ptr, !dbg !24
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !24
  %span = load i64, ptr %field26, align 8, !dbg !24
  %call = call i64 @Span.format(i64 %span), !dbg !24
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !24
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !24
  %level_str27 = load i64, ptr %level_str, align 8, !dbg !24, !tbaa !6
  %concat28 = call i64 @__vela_string_concat(i64 %concat, i64 %level_str27), !dbg !24
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !24
  %self30 = load i64, ptr %self, align 8, !dbg !24, !tbaa !6
  %s.ptr31 = inttoptr i64 %self30 to ptr, !dbg !24
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !24
  %message = load i64, ptr %field32, align 8, !dbg !24
  %concat33 = call i64 @__vela_string_concat(i64 %concat29, i64 %message), !dbg !24
  ret i64 %concat33, !dbg !24
}

declare i64 @Span.format(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @DiagnosticList.__field_get_items(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %items = load i64, ptr %f.ptr, align 8, !dbg !24
  ret i64 %items, !dbg !24
}

define i64 @DiagnosticList.__field_set_items(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  store i64 %1, ptr %f.ptr, align 8, !dbg !24
  ret i64 0, !dbg !24
}

define i64 @DiagnosticList.__field_get_error_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !24
  ret i64 %error_count, !dbg !24
}

define i64 @DiagnosticList.__field_set_error_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  store i64 %1, ptr %f.ptr, align 8, !dbg !24
  ret i64 0, !dbg !24
}

define i64 @DiagnosticList.new() !dbg !25 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %call = call i64 @List.new(), !dbg !26
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %call, ptr %field, align 8, !dbg !26
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 0, ptr %field1, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

define i64 @DiagnosticList.add(i64 %0, i64 %1) !dbg !27 {
entry:
  %self = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %self, align 8, !dbg !26
  %diag = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %diag, align 8, !dbg !26
  %diag1 = load i64, ptr %diag, align 8, !dbg !26, !tbaa !6
  %s.ptr = inttoptr i64 %diag1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %level = load i64, ptr %field, align 8, !dbg !26
  %eq = icmp eq i64 %level, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !28, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !28
  %error_count = load i64, ptr %field4, align 8, !dbg !28
  %add = add i64 %error_count, 1, !dbg !28
  %self5 = load i64, ptr %self, align 8, !dbg !28, !tbaa !6
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !28
  store i64 %add, ptr %field7, align 8, !dbg !28
  br label %merge, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !28
  %self8 = load i64, ptr %self, align 8, !dbg !28, !tbaa !6
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !28
  %items = load i64, ptr %field10, align 8, !dbg !28
  %diag11 = load i64, ptr %diag, align 8, !dbg !28, !tbaa !6
  %call = call i64 @List.push(i64 %items, i64 %diag11), !dbg !28
  ret i64 %call, !dbg !28
}

define i64 @DiagnosticList.add_error(i64 %0, i64 %1, i64 %2) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %span = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %span, align 8, !dbg !28
  %message = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %message, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !28, !tbaa !6
  %span2 = load i64, ptr %span, align 8, !dbg !28, !tbaa !6
  %message3 = load i64, ptr %message, align 8, !dbg !28, !tbaa !6
  %call = call i64 @Diagnostic.error(i64 %span2, i64 %message3), !dbg !28
  %call4 = call i64 @DiagnosticList.add(i64 %self1, i64 %call), !dbg !28
  ret i64 %call4, !dbg !28
}

define i64 @DiagnosticList.add_warning(i64 %0, i64 %1, i64 %2) !dbg !30 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %span = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %span, align 8, !dbg !28
  %message = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %message, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !28, !tbaa !6
  %span2 = load i64, ptr %span, align 8, !dbg !28, !tbaa !6
  %message3 = load i64, ptr %message, align 8, !dbg !28, !tbaa !6
  %call = call i64 @Diagnostic.warning(i64 %span2, i64 %message3), !dbg !28
  %call4 = call i64 @DiagnosticList.add(i64 %self1, i64 %call), !dbg !28
  ret i64 %call4, !dbg !28
}

define i64 @DiagnosticList.has_errors(i64 %0) !dbg !31 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !32, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  %error_count = load i64, ptr %field, align 8, !dbg !32
  %gt = icmp sgt i64 %error_count, 0, !dbg !32
  %gt.i64 = zext i1 %gt to i64, !dbg !32
  ret i64 %gt.i64, !dbg !32
}

define i64 @DiagnosticList.len(i64 %0) !dbg !33 {
entry:
  %self = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %self, align 8, !dbg !32
  %self1 = load i64, ptr %self, align 8, !dbg !34, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  %items = load i64, ptr %field, align 8, !dbg !34
  %call = call i64 @List.len(i64 %items), !dbg !34
  ret i64 %call, !dbg !34
}

declare i64 @List.len(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/diagnostic/diagnostic.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Diagnostic.error", linkageName: "Diagnostic.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 23, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "Diagnostic.warning", linkageName: "Diagnostic.warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 32, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Diagnostic.note", linkageName: "Diagnostic.note", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 41, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "Diagnostic.with_suggestion", linkageName: "Diagnostic.with_suggestion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = distinct !DISubprogram(name: "Diagnostic.format", linkageName: "Diagnostic.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "level_str", scope: !15, file: !1, line: 54, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocation(line: 54, column: 9, scope: !15)
!20 = !DILocation(line: 54, scope: !15)
!21 = !DILocation(line: 56, column: 23, scope: !15)
!22 = !DILocation(line: 59, column: 23, scope: !15)
!23 = !DILocation(line: 62, column: 23, scope: !15)
!24 = !DILocation(line: 64, column: 9, scope: !15)
!25 = distinct !DISubprogram(name: "DiagnosticList.new", linkageName: "DiagnosticList.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 74, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "DiagnosticList.add", linkageName: "DiagnosticList.add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 82, column: 30, scope: !27)
!29 = distinct !DISubprogram(name: "DiagnosticList.add_error", linkageName: "DiagnosticList.add_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = distinct !DISubprogram(name: "DiagnosticList.add_warning", linkageName: "DiagnosticList.add_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = distinct !DISubprogram(name: "DiagnosticList.has_errors", linkageName: "DiagnosticList.has_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 96, column: 9, scope: !31)
!33 = distinct !DISubprogram(name: "DiagnosticList.len", linkageName: "DiagnosticList.len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 100, column: 9, scope: !33)

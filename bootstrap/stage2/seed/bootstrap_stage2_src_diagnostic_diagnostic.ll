; ModuleID = 'bootstrap/stage2/src/diagnostic/diagnostic.vl'
source_filename = "bootstrap/stage2/src/diagnostic/diagnostic.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"note\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"help\00" }>
@.vstr.4 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"self.span.format()}\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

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

define i64 @Diagnostic.__field_get_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %level = load i64, ptr %f.ptr, align 8
  ret i64 %level
}

define i64 @Diagnostic.__field_set_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_span(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %span = load i64, ptr %f.ptr, align 8
  ret i64 %span
}

define i64 @Diagnostic.__field_set_span(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @Diagnostic.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Diagnostic.__field_get_suggestions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %suggestions = load i64, ptr %f.ptr, align 8
  ret i64 %suggestions
}

define i64 @Diagnostic.__field_set_suggestions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Diagnostic.error(i64 %0, ptr %1) !dbg !2 {
entry:
  %span = alloca i64, align 8
  store i64 %0, ptr %span, align 8
  %message = alloca ptr, align 8
  store ptr %1, ptr %message, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %span1 = load i64, ptr %span, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %span1, ptr %field2, align 8, !dbg !5
  %message3 = load ptr, ptr %message, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %message3 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %v.i64, ptr %field4, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @Diagnostic.warning(i64 %0, ptr %1) !dbg !6 {
entry:
  %span = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %span, align 8, !dbg !5
  %message = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %message, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 1, ptr %field, align 8, !dbg !7
  %span1 = load i64, ptr %span, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %span1, ptr %field2, align 8, !dbg !7
  %message3 = load ptr, ptr %message, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %message3 to i64, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %v.i64, ptr %field4, align 8, !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %call, ptr %field5, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @Diagnostic.note(i64 %0, ptr %1) !dbg !8 {
entry:
  %span = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %span, align 8, !dbg !7
  %message = alloca ptr, align 8, !dbg !7
  store ptr %1, ptr %message, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 2, ptr %field, align 8, !dbg !9
  %span1 = load i64, ptr %span, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %span1, ptr %field2, align 8, !dbg !9
  %message3 = load ptr, ptr %message, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %message3 to i64, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 %v.i64, ptr %field4, align 8, !dbg !9
  %call = call i64 @List.new(), !dbg !9
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 %call, ptr %field5, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define void @Diagnostic.with_suggestion(ptr %0, ptr %1) !dbg !10 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %suggestion = alloca ptr, align 8, !dbg !9
  store ptr %1, ptr %suggestion, align 8, !dbg !9
  %self1 = load ptr, ptr %self, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !9
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !9
  %suggestions = load i64, ptr %field, align 8, !dbg !9
  %suggestion2 = load ptr, ptr %suggestion, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %suggestion2 to i64, !dbg !9
  %call = call i64 @List.push(i64 %suggestions, i64 %v.i643), !dbg !9
  ret void, !dbg !9
}

declare i64 @List.push(i64, i64)

define ptr @Diagnostic.format(ptr %0) !dbg !11 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %level_str = alloca ptr, align 8, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !15
    #dbg_declare(ptr %level_str, !13, !DIExpression(), !16)
  %self1 = load ptr, ptr %self, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %level = load i64, ptr %field, align 8, !dbg !15
  %eq = icmp eq i64 %level, 1, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !17
  br label %merge, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !17
  %self2 = load ptr, ptr %self, align 8, !dbg !17
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !17
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !17
  %level6 = load i64, ptr %field5, align 8, !dbg !17
  %eq7 = icmp eq i64 %level6, 2, !dbg !17
  %eq.i648 = zext i1 %eq7 to i64, !dbg !17
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !17
  br i1 %cond9, label %then10, label %else11, !dbg !17

then10:                                           ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !18
  br label %merge12, !dbg !18

else11:                                           ; preds = %merge
  br label %merge12, !dbg !18

merge12:                                          ; preds = %else11, %then10
  %ifval13 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), %then10 ], [ 0, %else11 ], !dbg !18
  %self14 = load ptr, ptr %self, align 8, !dbg !18
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !18
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !18
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !18
  %level18 = load i64, ptr %field17, align 8, !dbg !18
  %eq19 = icmp eq i64 %level18, 3, !dbg !18
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !18
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !18
  br i1 %cond21, label %then22, label %else23, !dbg !18

then22:                                           ; preds = %merge12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !19
  br label %merge24, !dbg !19

else23:                                           ; preds = %merge12
  br label %merge24, !dbg !19

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), %then22 ], [ 0, %else23 ], !dbg !19
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !20
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !20
  %level_str26 = load ptr, ptr %level_str, align 8, !dbg !20
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %level_str26), !dbg !20
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !20
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !20
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !20
  %self31 = load ptr, ptr %self, align 8, !dbg !20
  %field32 = call i64 @Diagnostic.__field_get_message(ptr %self31), !dbg !20
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %field32), !dbg !20
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !20
  %ret.ptr = inttoptr i64 %concat.i6434 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @DiagnosticList.__field_get_items(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %items = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %items, !dbg !20
}

define i64 @DiagnosticList.__field_set_items(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DiagnosticList.__field_get_error_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %error_count, !dbg !20
}

define i64 @DiagnosticList.__field_set_error_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define ptr @DiagnosticList.new() !dbg !21 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %call = call i64 @List.new(), !dbg !22
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %call, ptr %field, align 8, !dbg !22
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 0, ptr %field1, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

define void @DiagnosticList.add(ptr %0, ptr %1) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %diag = alloca ptr, align 8, !dbg !22
  store ptr %1, ptr %diag, align 8, !dbg !22
  %diag1 = load ptr, ptr %diag, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %diag1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %level = load i64, ptr %field, align 8, !dbg !22
  %eq = icmp eq i64 %level, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !24
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !24
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !24
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !24
  %error_count = load i64, ptr %field5, align 8, !dbg !24
  %add = add i64 %error_count, 1, !dbg !24
  %self6 = load ptr, ptr %self, align 8, !dbg !24
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !24
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !24
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !24
  store i64 %add, ptr %field9, align 8, !dbg !24
  br label %merge, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !24
  %self10 = load ptr, ptr %self, align 8, !dbg !24
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !24
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !24
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !24
  %items = load i64, ptr %field13, align 8, !dbg !24
  %diag14 = load ptr, ptr %diag, align 8, !dbg !24
  %v.i6415 = ptrtoint ptr %diag14 to i64, !dbg !24
  %call = call i64 @List.push(i64 %items, i64 %v.i6415), !dbg !24
  ret void, !dbg !24
}

define void @DiagnosticList.add_error(ptr %0, i64 %1, ptr %2) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %span = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %span, align 8, !dbg !24
  %message = alloca ptr, align 8, !dbg !24
  store ptr %2, ptr %message, align 8, !dbg !24
  %self1 = load ptr, ptr %self, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !24
  %span2 = load i64, ptr %span, align 8, !dbg !24
  %message3 = load ptr, ptr %message, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %message3 to i64, !dbg !24
  %a.ptr = inttoptr i64 %span2 to ptr, !dbg !24
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %call = call ptr @Diagnostic.error(ptr %a.ptr, ptr %a.ptr5), !dbg !24
  %r.i64 = ptrtoint ptr %call to i64, !dbg !24
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %a.ptr7 = inttoptr i64 %r.i64 to ptr, !dbg !24
  call void @DiagnosticList.add(ptr %a.ptr6, ptr %a.ptr7), !dbg !24
  ret void, !dbg !24
}

define void @DiagnosticList.add_warning(ptr %0, i64 %1, ptr %2) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %span = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %span, align 8, !dbg !24
  %message = alloca ptr, align 8, !dbg !24
  store ptr %2, ptr %message, align 8, !dbg !24
  %self1 = load ptr, ptr %self, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !24
  %span2 = load i64, ptr %span, align 8, !dbg !24
  %message3 = load ptr, ptr %message, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %message3 to i64, !dbg !24
  %a.ptr = inttoptr i64 %span2 to ptr, !dbg !24
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %call = call ptr @Diagnostic.warning(ptr %a.ptr, ptr %a.ptr5), !dbg !24
  %r.i64 = ptrtoint ptr %call to i64, !dbg !24
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %a.ptr7 = inttoptr i64 %r.i64 to ptr, !dbg !24
  call void @DiagnosticList.add(ptr %a.ptr6, ptr %a.ptr7), !dbg !24
  ret void, !dbg !24
}

define i1 @DiagnosticList.has_errors(ptr %0) !dbg !27 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %self1 = load ptr, ptr %self, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !28
  %error_count = load i64, ptr %field, align 8, !dbg !28
  %gt = icmp sgt i64 %error_count, 0, !dbg !28
  %gt.i64 = zext i1 %gt to i64, !dbg !28
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !28
  ret i1 %r.i1, !dbg !28
}

define i64 @DiagnosticList.len(ptr %0) !dbg !29 {
entry:
  %self = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %self, align 8, !dbg !28
  %self1 = load ptr, ptr %self, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !30
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %items = load i64, ptr %field, align 8, !dbg !30
  %call = call i64 @List.len(i64 %items), !dbg !30
  ret i64 %call, !dbg !30
}

declare i64 @List.len(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/diagnostic/diagnostic.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Diagnostic.error", linkageName: "Diagnostic.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 23, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Diagnostic.warning", linkageName: "Diagnostic.warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 32, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Diagnostic.note", linkageName: "Diagnostic.note", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 41, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Diagnostic.with_suggestion", linkageName: "Diagnostic.with_suggestion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "Diagnostic.format", linkageName: "Diagnostic.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "level_str", scope: !11, file: !1, line: 54, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocation(line: 54, column: 9, scope: !11)
!16 = !DILocation(line: 54, scope: !11)
!17 = !DILocation(line: 56, column: 23, scope: !11)
!18 = !DILocation(line: 59, column: 23, scope: !11)
!19 = !DILocation(line: 62, column: 23, scope: !11)
!20 = !DILocation(line: 64, column: 9, scope: !11)
!21 = distinct !DISubprogram(name: "DiagnosticList.new", linkageName: "DiagnosticList.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 74, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "DiagnosticList.add", linkageName: "DiagnosticList.add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 82, column: 30, scope: !23)
!25 = distinct !DISubprogram(name: "DiagnosticList.add_error", linkageName: "DiagnosticList.add_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = distinct !DISubprogram(name: "DiagnosticList.add_warning", linkageName: "DiagnosticList.add_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = distinct !DISubprogram(name: "DiagnosticList.has_errors", linkageName: "DiagnosticList.has_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 96, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "DiagnosticList.len", linkageName: "DiagnosticList.len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 100, column: 9, scope: !29)

; ModuleID = 'bootstrap/stage2/src/stdlib/json/json_error.vl'
source_filename = "bootstrap/stage2/src/stdlib/json/json_error.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"UnexpectedToken\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"UnexpectedEOF\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"InvalidNumber\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"InvalidEscape\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"InvalidUtf8\00" }>
@.vstr.9 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"DuplicateKey\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"DepthExceeded\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"TypeMismatch\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"MissingField\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Unknown\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @json_error_scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @json_error_i64_to_str(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !19
  %val2 = load i64, ptr %val, align 8, !dbg !19, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %n, !12, !DIExpression(), !20)
  %n3 = load i64, ptr %n, align 8, !dbg !19, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond4, label %then5, label %else6, !dbg !19

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !21, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !21
  store i64 %sub, ptr %n, align 8, !dbg !21, !tbaa !6
  br label %merge7, !dbg !21

else6:                                            ; preds = %merge
  br label %merge7, !dbg !21

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !21
  %digits = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !22
    #dbg_declare(ptr %digits, !14, !DIExpression(), !23)
  %buf = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %buf, !15, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !26, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond10, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !27, !tbaa !6
  %rem = srem i64 %n11, 10, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %rem, ptr %d, align 8, !dbg !27
    #dbg_declare(ptr %d, !16, !DIExpression(), !28)
  %add = add i64 %rem, 1, !dbg !29
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !29
  %ch = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %ch, align 8, !dbg !29
    #dbg_declare(ptr %ch, !17, !DIExpression(), !30)
  %buf12 = load i64, ptr %buf, align 8, !dbg !31, !tbaa !6
  %call13 = call i64 @json_error_scat(i64 %call, i64 %buf12), !dbg !31
  store i64 %call13, ptr %buf, align 8, !dbg !31, !tbaa !6
  %n14 = load i64, ptr %n, align 8, !dbg !32, !tbaa !6
  %div = sdiv i64 %n14, 10, !dbg !32
  store i64 %div, ptr %n, align 8, !dbg !32, !tbaa !6
  br label %while.cond, !dbg !32

while.end:                                        ; preds = %while.cond
  %val15 = load i64, ptr %val, align 8, !dbg !32, !tbaa !6
  %lt16 = icmp slt i64 %val15, 0, !dbg !32
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !32
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !32
  br i1 %cond18, label %then19, label %else20, !dbg !32

then19:                                           ; preds = %while.end
  %buf22 = load i64, ptr %buf, align 8, !dbg !33, !tbaa !6
  %call23 = call i64 @json_error_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %buf22), !dbg !33
  ret i64 %call23, !dbg !33

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !33

merge21:                                          ; preds = %else20
  %buf24 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !6
  ret i64 %buf24, !dbg !34
}

declare i64 @slice(i64, i64, i64)

define i64 @JsonErrorKind.UnexpectedToken() {
entry:
  ret i64 0, !dbg !34
}

define i64 @JsonErrorKind.UnexpectedEOF() {
entry:
  ret i64 1, !dbg !34
}

define i64 @JsonErrorKind.InvalidNumber() {
entry:
  ret i64 2, !dbg !34
}

define i64 @JsonErrorKind.InvalidEscape() {
entry:
  ret i64 3, !dbg !34
}

define i64 @JsonErrorKind.InvalidUtf8() {
entry:
  ret i64 4, !dbg !34
}

define i64 @JsonErrorKind.DuplicateKey() {
entry:
  ret i64 5, !dbg !34
}

define i64 @JsonErrorKind.DepthExceeded() {
entry:
  ret i64 6, !dbg !34
}

define i64 @JsonErrorKind.TypeMismatch() {
entry:
  ret i64 7, !dbg !34
}

define i64 @JsonErrorKind.MissingField() {
entry:
  ret i64 8, !dbg !34
}

define i64 @JsonError.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  %kind = load i64, ptr %f.ptr, align 8, !dbg !34
  ret i64 %kind, !dbg !34
}

define i64 @JsonError.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  store i64 %1, ptr %f.ptr, align 8, !dbg !34
  ret i64 0, !dbg !34
}

define i64 @JsonError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !34
  %message = load i64, ptr %f.ptr, align 8, !dbg !34
  ret i64 %message, !dbg !34
}

define i64 @JsonError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !34
  store i64 %1, ptr %f.ptr, align 8, !dbg !34
  ret i64 0, !dbg !34
}

define i64 @JsonError.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  %line = load i64, ptr %f.ptr, align 8, !dbg !34
  ret i64 %line, !dbg !34
}

define i64 @JsonError.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !34
  store i64 %1, ptr %f.ptr, align 8, !dbg !34
  ret i64 0, !dbg !34
}

define i64 @JsonError.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !34
  %column = load i64, ptr %f.ptr, align 8, !dbg !34
  ret i64 %column, !dbg !34
}

define i64 @JsonError.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !34
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !34
  store i64 %1, ptr %f.ptr, align 8, !dbg !34
  ret i64 0, !dbg !34
}

define i64 @json_error_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !35 {
entry:
  %kind = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %kind, align 8, !dbg !34
  %msg = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %msg, align 8, !dbg !34
  %line = alloca i64, align 8, !dbg !34
  store i64 %2, ptr %line, align 8, !dbg !34
  %col = alloca i64, align 8, !dbg !34
  store i64 %3, ptr %col, align 8, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %kind1 = load i64, ptr %kind, align 8, !dbg !36, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %kind1, ptr %field, align 8, !dbg !36
  %msg2 = load i64, ptr %msg, align 8, !dbg !36, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %msg2, ptr %field3, align 8, !dbg !36
  %line4 = load i64, ptr %line, align 8, !dbg !36, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 %line4, ptr %field5, align 8, !dbg !36
  %col6 = load i64, ptr %col, align 8, !dbg !36, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 %col6, ptr %field7, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

declare noalias ptr @malloc(i32)

define i64 @json_error_kind_name(i64 %0) !dbg !37 {
entry:
  %kind = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %kind, align 8, !dbg !36
  %kind1 = load i64, ptr %kind, align 8, !dbg !36, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %kind1, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 0, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !39

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !40

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !40
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !40

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !41

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !41
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !41

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !42

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !42
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !42

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !43

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !43
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !43

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !44

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !44
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !44

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !45

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !45
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !45

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !46

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !46
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !46

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !47

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !47
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !47

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !38
}

define i64 @json_error_format(i64 %0) !dbg !48 {
entry:
  %err = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %err, align 8, !dbg !39
  %result = alloca i64, align 8, !dbg !51
  %err1 = load i64, ptr %err, align 8, !dbg !51, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %kind = load i64, ptr %field, align 8, !dbg !51
  %call = call i64 @json_error_kind_name(i64 %kind), !dbg !51
  %call2 = call i64 @json_error_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call), !dbg !51
  store i64 %call2, ptr %result, align 8, !dbg !51, !tbaa !6
    #dbg_declare(ptr %result, !50, !DIExpression(), !52)
  %result3 = load i64, ptr %result, align 8, !dbg !53, !tbaa !6
  %call4 = call i64 @json_error_scat(i64 %result3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !53
  store i64 %call4, ptr %result, align 8, !dbg !53, !tbaa !6
  %result5 = load i64, ptr %result, align 8, !dbg !54, !tbaa !6
  %err6 = load i64, ptr %err, align 8, !dbg !54, !tbaa !6
  %s.ptr7 = inttoptr i64 %err6 to ptr, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !54
  %message = load i64, ptr %field8, align 8, !dbg !54
  %call9 = call i64 @json_error_scat(i64 %result5, i64 %message), !dbg !54
  store i64 %call9, ptr %result, align 8, !dbg !54, !tbaa !6
  %result10 = load i64, ptr %result, align 8, !dbg !55, !tbaa !6
  %call11 = call i64 @json_error_scat(i64 %result10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !55
  store i64 %call11, ptr %result, align 8, !dbg !55, !tbaa !6
  %result12 = load i64, ptr %result, align 8, !dbg !56, !tbaa !6
  %err13 = load i64, ptr %err, align 8, !dbg !56, !tbaa !6
  %s.ptr14 = inttoptr i64 %err13 to ptr, !dbg !56
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !56
  %line = load i64, ptr %field15, align 8, !dbg !56
  %call16 = call i64 @json_error_i64_to_str(i64 %line), !dbg !56
  %call17 = call i64 @json_error_scat(i64 %result12, i64 %call16), !dbg !56
  store i64 %call17, ptr %result, align 8, !dbg !56, !tbaa !6
  %result18 = load i64, ptr %result, align 8, !dbg !57, !tbaa !6
  %call19 = call i64 @json_error_scat(i64 %result18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !57
  store i64 %call19, ptr %result, align 8, !dbg !57, !tbaa !6
  %result20 = load i64, ptr %result, align 8, !dbg !58, !tbaa !6
  %err21 = load i64, ptr %err, align 8, !dbg !58, !tbaa !6
  %s.ptr22 = inttoptr i64 %err21 to ptr, !dbg !58
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !58
  %column = load i64, ptr %field23, align 8, !dbg !58
  %call24 = call i64 @json_error_i64_to_str(i64 %column), !dbg !58
  %call25 = call i64 @json_error_scat(i64 %result20, i64 %call24), !dbg !58
  store i64 %call25, ptr %result, align 8, !dbg !58, !tbaa !6
  %result26 = load i64, ptr %result, align 8, !dbg !59, !tbaa !6
  ret i64 %result26, !dbg !59
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json_error.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_error_scat", linkageName: "json_error_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 4, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "json_error_i64_to_str", linkageName: "json_error_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17}
!12 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 9, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 11, type: !13)
!15 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 12, type: !13)
!16 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 14, type: !13)
!17 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 15, type: !13)
!18 = !DILocation(line: 8, column: 19, scope: !10)
!19 = !DILocation(line: 9, column: 5, scope: !10)
!20 = !DILocation(line: 9, scope: !10)
!21 = !DILocation(line: 10, column: 18, scope: !10)
!22 = !DILocation(line: 11, column: 5, scope: !10)
!23 = !DILocation(line: 11, scope: !10)
!24 = !DILocation(line: 12, column: 5, scope: !10)
!25 = !DILocation(line: 12, scope: !10)
!26 = !DILocation(line: 13, column: 5, scope: !10)
!27 = !DILocation(line: 14, column: 9, scope: !10)
!28 = !DILocation(line: 14, scope: !10)
!29 = !DILocation(line: 15, column: 9, scope: !10)
!30 = !DILocation(line: 15, scope: !10)
!31 = !DILocation(line: 16, column: 13, scope: !10)
!32 = !DILocation(line: 17, column: 11, scope: !10)
!33 = !DILocation(line: 20, column: 9, scope: !10)
!34 = !DILocation(line: 22, column: 5, scope: !10)
!35 = distinct !DISubprogram(name: "json_error_new", linkageName: "json_error_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 45, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "json_error_kind_name", linkageName: "json_error_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 63, column: 41, scope: !37)
!39 = !DILocation(line: 65, column: 5, scope: !37)
!40 = !DILocation(line: 55, column: 44, scope: !37)
!41 = !DILocation(line: 56, column: 42, scope: !37)
!42 = !DILocation(line: 57, column: 42, scope: !37)
!43 = !DILocation(line: 58, column: 42, scope: !37)
!44 = !DILocation(line: 59, column: 40, scope: !37)
!45 = !DILocation(line: 60, column: 41, scope: !37)
!46 = !DILocation(line: 61, column: 42, scope: !37)
!47 = !DILocation(line: 62, column: 41, scope: !37)
!48 = distinct !DISubprogram(name: "json_error_format", linkageName: "json_error_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "result", scope: !48, file: !1, line: 69, type: !13)
!51 = !DILocation(line: 69, column: 5, scope: !48)
!52 = !DILocation(line: 69, scope: !48)
!53 = !DILocation(line: 70, column: 12, scope: !48)
!54 = !DILocation(line: 71, column: 12, scope: !48)
!55 = !DILocation(line: 72, column: 12, scope: !48)
!56 = !DILocation(line: 73, column: 12, scope: !48)
!57 = !DILocation(line: 74, column: 12, scope: !48)
!58 = !DILocation(line: 75, column: 12, scope: !48)
!59 = !DILocation(line: 76, column: 5, scope: !48)

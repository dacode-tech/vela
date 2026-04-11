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

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @json_error_scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @json_error_i64_to_str(i64 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !15
  %val2 = load i64, ptr %val, align 8, !dbg !15
  store i64 %val2, ptr %n, align 8, !dbg !15
    #dbg_declare(ptr %n, !8, !DIExpression(), !16)
  %n3 = load i64, ptr %n, align 8, !dbg !15
  %lt = icmp slt i64 %n3, 0, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond4, label %then5, label %else6, !dbg !15

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !17
  %sub = sub i64 0, %n8, !dbg !17
  store i64 %sub, ptr %n, align 8, !dbg !17
  br label %merge7, !dbg !17

else6:                                            ; preds = %merge
  br label %merge7, !dbg !17

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !17
  %digits = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !18
    #dbg_declare(ptr %digits, !10, !DIExpression(), !19)
  %buf = alloca ptr, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !20
    #dbg_declare(ptr %buf, !11, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !22
  %gt = icmp sgt i64 %n9, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond10, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !23
  %rem = srem i64 %n11, 10, !dbg !23
  %d = alloca i64, align 8, !dbg !23
  store i64 %rem, ptr %d, align 8, !dbg !23
    #dbg_declare(ptr %d, !12, !DIExpression(), !24)
  %add = add i64 %rem, 1, !dbg !25
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !25
  %r.i64 = ptrtoint ptr %call to i64, !dbg !25
  %ch = alloca i64, align 8, !dbg !25
  store i64 %r.i64, ptr %ch, align 8, !dbg !25
    #dbg_declare(ptr %ch, !13, !DIExpression(), !26)
  %buf12 = load ptr, ptr %buf, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %buf12 to i64, !dbg !27
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !27
  %a.ptr13 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %call14 = call ptr @json_error_scat(ptr %a.ptr, ptr %a.ptr13), !dbg !27
  %r.i6415 = ptrtoint ptr %call14 to i64, !dbg !27
  store i64 %r.i6415, ptr %buf, align 8, !dbg !27
  %n16 = load i64, ptr %n, align 8, !dbg !28
  %div = sdiv i64 %n16, 10, !dbg !28
  store i64 %div, ptr %n, align 8, !dbg !28
  br label %while.cond, !dbg !28

while.end:                                        ; preds = %while.cond
  %val17 = load i64, ptr %val, align 8, !dbg !28
  %lt18 = icmp slt i64 %val17, 0, !dbg !28
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !28
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !28
  br i1 %cond20, label %then21, label %else22, !dbg !28

then21:                                           ; preds = %while.end
  %buf24 = load ptr, ptr %buf, align 8, !dbg !29
  %v.i6425 = ptrtoint ptr %buf24 to i64, !dbg !29
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !29
  %call27 = call ptr @json_error_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !29
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !29
  %ret.ptr = inttoptr i64 %r.i6428 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

else22:                                           ; preds = %while.end
  br label %merge23, !dbg !29

merge23:                                          ; preds = %else22
  %buf29 = load ptr, ptr %buf, align 8, !dbg !30
  %v.i6430 = ptrtoint ptr %buf29 to i64, !dbg !30
  %ret.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !30
  ret ptr %ret.ptr31, !dbg !30
}

declare ptr @slice(ptr, i64, i64)

define i64 @JsonErrorKind.UnexpectedToken() {
entry:
  ret i64 0, !dbg !30
}

define i64 @JsonErrorKind.UnexpectedEOF() {
entry:
  ret i64 1, !dbg !30
}

define i64 @JsonErrorKind.InvalidNumber() {
entry:
  ret i64 2, !dbg !30
}

define i64 @JsonErrorKind.InvalidEscape() {
entry:
  ret i64 3, !dbg !30
}

define i64 @JsonErrorKind.InvalidUtf8() {
entry:
  ret i64 4, !dbg !30
}

define i64 @JsonErrorKind.DuplicateKey() {
entry:
  ret i64 5, !dbg !30
}

define i64 @JsonErrorKind.DepthExceeded() {
entry:
  ret i64 6, !dbg !30
}

define i64 @JsonErrorKind.TypeMismatch() {
entry:
  ret i64 7, !dbg !30
}

define i64 @JsonErrorKind.MissingField() {
entry:
  ret i64 8, !dbg !30
}

define i64 @JsonError.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !30
  %kind = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %kind, !dbg !30
}

define i64 @JsonError.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @JsonError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !30
  %message = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %message, !dbg !30
}

define i64 @JsonError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @JsonError.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !30
  %line = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %line, !dbg !30
}

define i64 @JsonError.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @JsonError.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !30
  %column = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %column, !dbg !30
}

define i64 @JsonError.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define ptr @json_error_new(i64 %0, ptr %1, i64 %2, i64 %3) !dbg !31 {
entry:
  %kind = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %kind, align 8, !dbg !30
  %msg = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %msg, align 8, !dbg !30
  %line = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %line, align 8, !dbg !30
  %col = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %col, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %kind1 = load i64, ptr %kind, align 8, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %kind1, ptr %field, align 8, !dbg !32
  %msg2 = load ptr, ptr %msg, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %msg2 to i64, !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %v.i64, ptr %field3, align 8, !dbg !32
  %line4 = load i64, ptr %line, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 %line4, ptr %field5, align 8, !dbg !32
  %col6 = load i64, ptr %col, align 8, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 %col6, ptr %field7, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare noalias ptr @malloc(i32)

define ptr @json_error_kind_name(i64 %0) !dbg !33 {
entry:
  %kind = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %kind, align 8, !dbg !32
  %kind1 = load i64, ptr %kind, align 8, !dbg !32
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %kind1, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 0, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !35

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !36
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !36

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !37
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !37

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !38
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !38

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !39
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !39

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !40
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !40

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !41
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !41

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !42
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !42

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !43

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !43
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !43

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !34
}

define ptr @json_error_format(ptr %0) !dbg !44 {
entry:
  %err = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %err, align 8, !dbg !35
  %result = alloca ptr, align 8, !dbg !47
  %err1 = load ptr, ptr %err, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %kind = load i64, ptr %field, align 8, !dbg !47
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !47
  %call = call ptr @json_error_kind_name(ptr %a.ptr), !dbg !47
  %r.i64 = ptrtoint ptr %call to i64, !dbg !47
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !47
  %call3 = call ptr @json_error_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), ptr %a.ptr2), !dbg !47
  %r.i644 = ptrtoint ptr %call3 to i64, !dbg !47
  store i64 %r.i644, ptr %result, align 8, !dbg !47
    #dbg_declare(ptr %result, !46, !DIExpression(), !48)
  %result5 = load ptr, ptr %result, align 8, !dbg !49
  %v.i646 = ptrtoint ptr %result5 to i64, !dbg !49
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !49
  %call8 = call ptr @json_error_scat(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.i649 = ptrtoint ptr %call8 to i64, !dbg !49
  store i64 %r.i649, ptr %result, align 8, !dbg !49
  %result10 = load ptr, ptr %result, align 8, !dbg !50
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !50
  %err12 = load ptr, ptr %err, align 8, !dbg !50
  %v.i6413 = ptrtoint ptr %err12 to i64, !dbg !50
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !50
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !50
  %message = load i64, ptr %field15, align 8, !dbg !50
  %a.ptr16 = inttoptr i64 %v.i6411 to ptr, !dbg !50
  %a.ptr17 = inttoptr i64 %message to ptr, !dbg !50
  %call18 = call ptr @json_error_scat(ptr %a.ptr16, ptr %a.ptr17), !dbg !50
  %r.i6419 = ptrtoint ptr %call18 to i64, !dbg !50
  store i64 %r.i6419, ptr %result, align 8, !dbg !50
  %result20 = load ptr, ptr %result, align 8, !dbg !51
  %v.i6421 = ptrtoint ptr %result20 to i64, !dbg !51
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !51
  %call23 = call ptr @json_error_scat(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %r.i6424 = ptrtoint ptr %call23 to i64, !dbg !51
  store i64 %r.i6424, ptr %result, align 8, !dbg !51
  %result25 = load ptr, ptr %result, align 8, !dbg !52
  %v.i6426 = ptrtoint ptr %result25 to i64, !dbg !52
  %err27 = load ptr, ptr %err, align 8, !dbg !52
  %v.i6428 = ptrtoint ptr %err27 to i64, !dbg !52
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !52
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !52
  %line = load i64, ptr %field30, align 8, !dbg !52
  %call31 = call ptr @json_error_i64_to_str(i64 %line), !dbg !52
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !52
  %a.ptr33 = inttoptr i64 %v.i6426 to ptr, !dbg !52
  %a.ptr34 = inttoptr i64 %r.i6432 to ptr, !dbg !52
  %call35 = call ptr @json_error_scat(ptr %a.ptr33, ptr %a.ptr34), !dbg !52
  %r.i6436 = ptrtoint ptr %call35 to i64, !dbg !52
  store i64 %r.i6436, ptr %result, align 8, !dbg !52
  %result37 = load ptr, ptr %result, align 8, !dbg !53
  %v.i6438 = ptrtoint ptr %result37 to i64, !dbg !53
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !53
  %call40 = call ptr @json_error_scat(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !53
  %r.i6441 = ptrtoint ptr %call40 to i64, !dbg !53
  store i64 %r.i6441, ptr %result, align 8, !dbg !53
  %result42 = load ptr, ptr %result, align 8, !dbg !54
  %v.i6443 = ptrtoint ptr %result42 to i64, !dbg !54
  %err44 = load ptr, ptr %err, align 8, !dbg !54
  %v.i6445 = ptrtoint ptr %err44 to i64, !dbg !54
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !54
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !54
  %column = load i64, ptr %field47, align 8, !dbg !54
  %call48 = call ptr @json_error_i64_to_str(i64 %column), !dbg !54
  %r.i6449 = ptrtoint ptr %call48 to i64, !dbg !54
  %a.ptr50 = inttoptr i64 %v.i6443 to ptr, !dbg !54
  %a.ptr51 = inttoptr i64 %r.i6449 to ptr, !dbg !54
  %call52 = call ptr @json_error_scat(ptr %a.ptr50, ptr %a.ptr51), !dbg !54
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !54
  store i64 %r.i6453, ptr %result, align 8, !dbg !54
  %result54 = load ptr, ptr %result, align 8, !dbg !55
  %v.i6455 = ptrtoint ptr %result54 to i64, !dbg !55
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json_error.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_error_scat", linkageName: "json_error_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 4, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "json_error_i64_to_str", linkageName: "json_error_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13}
!8 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 9, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 11, type: !9)
!11 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 12, type: !9)
!12 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 14, type: !9)
!13 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 15, type: !9)
!14 = !DILocation(line: 8, column: 19, scope: !6)
!15 = !DILocation(line: 9, column: 5, scope: !6)
!16 = !DILocation(line: 9, scope: !6)
!17 = !DILocation(line: 10, column: 18, scope: !6)
!18 = !DILocation(line: 11, column: 5, scope: !6)
!19 = !DILocation(line: 11, scope: !6)
!20 = !DILocation(line: 12, column: 5, scope: !6)
!21 = !DILocation(line: 12, scope: !6)
!22 = !DILocation(line: 13, column: 5, scope: !6)
!23 = !DILocation(line: 14, column: 9, scope: !6)
!24 = !DILocation(line: 14, scope: !6)
!25 = !DILocation(line: 15, column: 9, scope: !6)
!26 = !DILocation(line: 15, scope: !6)
!27 = !DILocation(line: 16, column: 13, scope: !6)
!28 = !DILocation(line: 17, column: 11, scope: !6)
!29 = !DILocation(line: 20, column: 9, scope: !6)
!30 = !DILocation(line: 22, column: 5, scope: !6)
!31 = distinct !DISubprogram(name: "json_error_new", linkageName: "json_error_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 45, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "json_error_kind_name", linkageName: "json_error_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 63, column: 41, scope: !33)
!35 = !DILocation(line: 65, column: 5, scope: !33)
!36 = !DILocation(line: 55, column: 44, scope: !33)
!37 = !DILocation(line: 56, column: 42, scope: !33)
!38 = !DILocation(line: 57, column: 42, scope: !33)
!39 = !DILocation(line: 58, column: 42, scope: !33)
!40 = !DILocation(line: 59, column: 40, scope: !33)
!41 = !DILocation(line: 60, column: 41, scope: !33)
!42 = !DILocation(line: 61, column: 42, scope: !33)
!43 = !DILocation(line: 62, column: 41, scope: !33)
!44 = distinct !DISubprogram(name: "json_error_format", linkageName: "json_error_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "result", scope: !44, file: !1, line: 69, type: !9)
!47 = !DILocation(line: 69, column: 5, scope: !44)
!48 = !DILocation(line: 69, scope: !44)
!49 = !DILocation(line: 70, column: 12, scope: !44)
!50 = !DILocation(line: 71, column: 12, scope: !44)
!51 = !DILocation(line: 72, column: 12, scope: !44)
!52 = !DILocation(line: 73, column: 12, scope: !44)
!53 = !DILocation(line: 74, column: 12, scope: !44)
!54 = !DILocation(line: 75, column: 12, scope: !44)
!55 = !DILocation(line: 76, column: 5, scope: !44)

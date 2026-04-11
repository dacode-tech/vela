; ModuleID = 'bootstrap/stage2/src/stdlib/errors.vl'
source_filename = "bootstrap/stage2/src/stdlib/errors.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"IO\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Parse\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Type\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Codegen\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Runtime\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Custom\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Unknown\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @err_scat(ptr %0, ptr %1) !dbg !2 {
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

define internal ptr @err_i64_to_str(i64 %0) !dbg !6 {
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
  %call14 = call ptr @err_scat(ptr %a.ptr, ptr %a.ptr13), !dbg !27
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
  %call27 = call ptr @err_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !29
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !29
  store i64 %r.i6428, ptr %buf, align 8, !dbg !29
  br label %merge23, !dbg !29

else22:                                           ; preds = %while.end
  br label %merge23, !dbg !29

merge23:                                          ; preds = %else22, %then21
  %ifval29 = phi i64 [ %r.i6428, %then21 ], [ 0, %else22 ], !dbg !29
  %buf30 = load ptr, ptr %buf, align 8, !dbg !30
  %v.i6431 = ptrtoint ptr %buf30 to i64, !dbg !30
  %ret.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

declare ptr @slice(ptr, i64, i64)

define i64 @ErrorKind.IO() {
entry:
  ret i64 0, !dbg !30
}

define i64 @ErrorKind.Parse() {
entry:
  ret i64 1, !dbg !30
}

define i64 @ErrorKind.Type() {
entry:
  ret i64 2, !dbg !30
}

define i64 @ErrorKind.Codegen() {
entry:
  ret i64 3, !dbg !30
}

define i64 @ErrorKind.Runtime() {
entry:
  ret i64 4, !dbg !30
}

define i64 @ErrorKind.Custom() {
entry:
  ret i64 5, !dbg !30
}

define ptr @error_kind_name(i64 %0) !dbg !31 {
entry:
  %kind = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %kind, align 8, !dbg !30
  %kind1 = load i64, ptr %kind, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %kind1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !33

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !36

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !37
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !37

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !38
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !38

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !32
}

define internal i64 @error_kind_to_i64(i64 %0) !dbg !39 {
entry:
  %kind = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %kind, align 8, !dbg !33
  %kind1 = load i64, ptr %kind, align 8, !dbg !33
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %kind1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  ret i64 5, !dbg !41

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !42

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !42
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !42

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !43

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !43
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !43

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !44

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !44
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !44

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !45

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !45
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !45

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !46

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !46
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !46

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !40
}

define internal i1 @error_kind_eq(i64 %0, i64 %1) !dbg !47 {
entry:
  %a = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %a, align 8, !dbg !41
  %b = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %b, align 8, !dbg !41
  %a1 = load i64, ptr %a, align 8, !dbg !48
  %a.ptr = inttoptr i64 %a1 to ptr, !dbg !48
  %call = call i64 @error_kind_to_i64(ptr %a.ptr), !dbg !48
  %b2 = load i64, ptr %b, align 8, !dbg !48
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !48
  %call4 = call i64 @error_kind_to_i64(ptr %a.ptr3), !dbg !48
  %eq = icmp eq i64 %call, %call4, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !48
  ret i1 %r.i1, !dbg !48
}

define i64 @VelaError.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !48
  %kind = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %kind, !dbg !48
}

define i64 @VelaError.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !48
  %message = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %message, !dbg !48
}

define i64 @VelaError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_source_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !48
  %source_file = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %source_file, !dbg !48
}

define i64 @VelaError.__field_set_source_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !48
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %source_line, !dbg !48
}

define i64 @VelaError.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_cause_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !48
  %cause_message = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %cause_message, !dbg !48
}

define i64 @VelaError.__field_set_cause_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_cause_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !48
  %cause_kind = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %cause_kind, !dbg !48
}

define i64 @VelaError.__field_set_cause_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @VelaError.__field_get_has_cause_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !48
  %has_cause_val = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %has_cause_val, !dbg !48
}

define i64 @VelaError.__field_set_has_cause_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define ptr @error_new(i64 %0, ptr %1) !dbg !49 {
entry:
  %kind = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %kind, align 8, !dbg !48
  %message = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %message, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %kind1 = load i64, ptr %kind, align 8, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %kind1, ptr %field, align 8, !dbg !50
  %message2 = load ptr, ptr %message, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %message2 to i64, !dbg !50
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %v.i64, ptr %field3, align 8, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 0, ptr %field5, align 8, !dbg !50
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !50
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !50
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !50
  store i64 5, ptr %field7, align 8, !dbg !50
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !50
  store i64 0, ptr %field8, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50
}

declare noalias ptr @malloc(i32)

define ptr @error_with_location(i64 %0, ptr %1, ptr %2, i64 %3) !dbg !51 {
entry:
  %kind = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %kind, align 8, !dbg !50
  %message = alloca ptr, align 8, !dbg !50
  store ptr %1, ptr %message, align 8, !dbg !50
  %file = alloca ptr, align 8, !dbg !50
  store ptr %2, ptr %file, align 8, !dbg !50
  %line = alloca i64, align 8, !dbg !50
  store i64 %3, ptr %line, align 8, !dbg !50
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %kind1 = load i64, ptr %kind, align 8, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %kind1, ptr %field, align 8, !dbg !52
  %message2 = load ptr, ptr %message, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %message2 to i64, !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %v.i64, ptr %field3, align 8, !dbg !52
  %file4 = load ptr, ptr %file, align 8, !dbg !52
  %v.i645 = ptrtoint ptr %file4 to i64, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 %v.i645, ptr %field6, align 8, !dbg !52
  %line7 = load i64, ptr %line, align 8, !dbg !52
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %line7, ptr %field8, align 8, !dbg !52
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !52
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !52
  store i64 5, ptr %field10, align 8, !dbg !52
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !52
  store i64 0, ptr %field11, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

define ptr @error_wrap(ptr %0, ptr %1) !dbg !53 {
entry:
  %inner = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %inner, align 8, !dbg !52
  %context = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %context, align 8, !dbg !52
  %inner1 = load ptr, ptr %inner, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %inner1 to i64, !dbg !56
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %call = call ptr @error_chain_string(ptr %a.ptr), !dbg !56
  %r.i64 = ptrtoint ptr %call to i64, !dbg !56
  %cause = alloca i64, align 8, !dbg !56
  store i64 %r.i64, ptr %cause, align 8, !dbg !56
    #dbg_declare(ptr %cause, !55, !DIExpression(), !57)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %inner2 = load ptr, ptr %inner, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %inner2 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %kind = load i64, ptr %field, align 8, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 %kind, ptr %field4, align 8, !dbg !58
  %context5 = load ptr, ptr %context, align 8, !dbg !58
  %v.i646 = ptrtoint ptr %context5 to i64, !dbg !58
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 %v.i646, ptr %field7, align 8, !dbg !58
  %inner8 = load ptr, ptr %inner, align 8, !dbg !58
  %v.i649 = ptrtoint ptr %inner8 to i64, !dbg !58
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !58
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !58
  %source_file = load i64, ptr %field11, align 8, !dbg !58
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 %source_file, ptr %field12, align 8, !dbg !58
  %inner13 = load ptr, ptr %inner, align 8, !dbg !58
  %v.i6414 = ptrtoint ptr %inner13 to i64, !dbg !58
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !58
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !58
  %source_line = load i64, ptr %field16, align 8, !dbg !58
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 %source_line, ptr %field17, align 8, !dbg !58
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 %r.i64, ptr %field18, align 8, !dbg !58
  %inner19 = load ptr, ptr %inner, align 8, !dbg !58
  %v.i6420 = ptrtoint ptr %inner19 to i64, !dbg !58
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !58
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !58
  %kind23 = load i64, ptr %field22, align 8, !dbg !58
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 %kind23, ptr %field24, align 8, !dbg !58
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !58
  store i64 1, ptr %field25, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58
}

define ptr @error_chain_string(i64 %0) !dbg !59 {
entry:
  %err = alloca ptr, align 8, !dbg !60
  store i64 %0, ptr %err, align 8, !dbg !60
  %err1 = load ptr, ptr %err, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !60
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !60
  %has_cause_val = load i64, ptr %field, align 8, !dbg !60
  %eq = icmp eq i64 %has_cause_val, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %err2 = load ptr, ptr %err, align 8, !dbg !62
  %v.i643 = ptrtoint ptr %err2 to i64, !dbg !62
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !62
  %message = load i64, ptr %field5, align 8, !dbg !62
  %ret.ptr = inttoptr i64 %message to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %err6 = load ptr, ptr %err, align 8, !dbg !63
  %v.i647 = ptrtoint ptr %err6 to i64, !dbg !63
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !63
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !63
  %message10 = load i64, ptr %field9, align 8, !dbg !63
  %a.ptr = inttoptr i64 %message10 to ptr, !dbg !63
  %call = call ptr @err_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !63
  %r.i64 = ptrtoint ptr %call to i64, !dbg !63
  %err11 = load ptr, ptr %err, align 8, !dbg !63
  %v.i6412 = ptrtoint ptr %err11 to i64, !dbg !63
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !63
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !63
  %cause_message = load i64, ptr %field14, align 8, !dbg !63
  %a.ptr15 = inttoptr i64 %r.i64 to ptr, !dbg !63
  %a.ptr16 = inttoptr i64 %cause_message to ptr, !dbg !63
  %call17 = call ptr @err_scat(ptr %a.ptr15, ptr %a.ptr16), !dbg !63
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !63
  %ret.ptr19 = inttoptr i64 %r.i6418 to ptr, !dbg !63
  ret ptr %ret.ptr19, !dbg !63
}

define ptr @error_wrap_with_kind(ptr %0, i64 %1, ptr %2) !dbg !64 {
entry:
  %inner = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %inner, align 8, !dbg !58
  %kind = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %kind, align 8, !dbg !58
  %context = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %context, align 8, !dbg !58
  %inner1 = load ptr, ptr %inner, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %inner1 to i64, !dbg !67
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %call = call ptr @error_chain_string(ptr %a.ptr), !dbg !67
  %r.i64 = ptrtoint ptr %call to i64, !dbg !67
  %cause = alloca i64, align 8, !dbg !67
  store i64 %r.i64, ptr %cause, align 8, !dbg !67
    #dbg_declare(ptr %cause, !66, !DIExpression(), !68)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %kind2 = load i64, ptr %kind, align 8, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %kind2, ptr %field, align 8, !dbg !69
  %context3 = load ptr, ptr %context, align 8, !dbg !69
  %v.i644 = ptrtoint ptr %context3 to i64, !dbg !69
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 %v.i644, ptr %field5, align 8, !dbg !69
  %inner6 = load ptr, ptr %inner, align 8, !dbg !69
  %v.i647 = ptrtoint ptr %inner6 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !69
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  %source_file = load i64, ptr %field8, align 8, !dbg !69
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 %source_file, ptr %field9, align 8, !dbg !69
  %inner10 = load ptr, ptr %inner, align 8, !dbg !69
  %v.i6411 = ptrtoint ptr %inner10 to i64, !dbg !69
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !69
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !69
  %source_line = load i64, ptr %field13, align 8, !dbg !69
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !69
  store i64 %source_line, ptr %field14, align 8, !dbg !69
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !69
  store i64 %r.i64, ptr %field15, align 8, !dbg !69
  %inner16 = load ptr, ptr %inner, align 8, !dbg !69
  %v.i6417 = ptrtoint ptr %inner16 to i64, !dbg !69
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !69
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !69
  %kind20 = load i64, ptr %field19, align 8, !dbg !69
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !69
  store i64 %kind20, ptr %field21, align 8, !dbg !69
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !69
  store i64 1, ptr %field22, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

define ptr @io_error(ptr %0) !dbg !70 {
entry:
  %message = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %message, align 8, !dbg !69
  %message1 = load ptr, ptr %message, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !71
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %call = call ptr @error_new(ptr null, ptr %a.ptr), !dbg !71
  %r.i64 = ptrtoint ptr %call to i64, !dbg !71
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !71
  ret ptr %ret.ptr, !dbg !71
}

define ptr @parse_error(ptr %0) !dbg !72 {
entry:
  %message = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %message, align 8, !dbg !71
  %message1 = load ptr, ptr %message, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %call = call ptr @error_new(ptr inttoptr (i64 1 to ptr), ptr %a.ptr), !dbg !73
  %r.i64 = ptrtoint ptr %call to i64, !dbg !73
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define ptr @type_error(ptr %0) !dbg !74 {
entry:
  %message = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %message, align 8, !dbg !73
  %message1 = load ptr, ptr %message, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !75
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %call = call ptr @error_new(ptr inttoptr (i64 2 to ptr), ptr %a.ptr), !dbg !75
  %r.i64 = ptrtoint ptr %call to i64, !dbg !75
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !75
  ret ptr %ret.ptr, !dbg !75
}

define ptr @codegen_error(ptr %0) !dbg !76 {
entry:
  %message = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %message, align 8, !dbg !75
  %message1 = load ptr, ptr %message, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %call = call ptr @error_new(ptr inttoptr (i64 3 to ptr), ptr %a.ptr), !dbg !77
  %r.i64 = ptrtoint ptr %call to i64, !dbg !77
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !77
  ret ptr %ret.ptr, !dbg !77
}

define ptr @runtime_error(ptr %0) !dbg !78 {
entry:
  %message = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %message, align 8, !dbg !77
  %message1 = load ptr, ptr %message, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !79
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %call = call ptr @error_new(ptr inttoptr (i64 4 to ptr), ptr %a.ptr), !dbg !79
  %r.i64 = ptrtoint ptr %call to i64, !dbg !79
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79
}

define ptr @custom_error(ptr %0) !dbg !80 {
entry:
  %message = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %message, align 8, !dbg !79
  %message1 = load ptr, ptr %message, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call = call ptr @error_new(ptr inttoptr (i64 5 to ptr), ptr %a.ptr), !dbg !81
  %r.i64 = ptrtoint ptr %call to i64, !dbg !81
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

define ptr @error_from_string(ptr %0) !dbg !82 {
entry:
  %msg = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %msg, align 8, !dbg !81
  %msg1 = load ptr, ptr %msg, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !83
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %call = call ptr @error_new(ptr inttoptr (i64 5 to ptr), ptr %a.ptr), !dbg !83
  %r.i64 = ptrtoint ptr %call to i64, !dbg !83
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !83
  ret ptr %ret.ptr, !dbg !83
}

define ptr @error_message(ptr %0) !dbg !84 {
entry:
  %err = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %err, align 8, !dbg !83
  %err1 = load ptr, ptr %err, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  %message = load i64, ptr %field, align 8, !dbg !85
  %ret.ptr = inttoptr i64 %message to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85
}

define i64 @error_kind(ptr %0) !dbg !86 {
entry:
  %err = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %err, align 8, !dbg !85
  %err1 = load ptr, ptr %err, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %kind = load i64, ptr %field, align 8, !dbg !87
  ret i64 %kind, !dbg !87
}

define ptr @error_source_file(ptr %0) !dbg !88 {
entry:
  %err = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %err, align 8, !dbg !87
  %err1 = load ptr, ptr %err, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !89
  %source_file = load i64, ptr %field, align 8, !dbg !89
  %ret.ptr = inttoptr i64 %source_file to ptr, !dbg !89
  ret ptr %ret.ptr, !dbg !89
}

define i64 @error_source_line(ptr %0) !dbg !90 {
entry:
  %err = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %err, align 8, !dbg !89
  %err1 = load ptr, ptr %err, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !91
  %source_line = load i64, ptr %field, align 8, !dbg !91
  ret i64 %source_line, !dbg !91
}

define i1 @error_has_cause(ptr %0) !dbg !92 {
entry:
  %err = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %err, align 8, !dbg !91
  %err1 = load ptr, ptr %err, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !91
  %has_cause_val = load i64, ptr %field, align 8, !dbg !91
  %eq = icmp eq i64 %has_cause_val, 1, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i1 true, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  ret i1 false, !dbg !94
}

define ptr @error_cause_message(ptr %0) !dbg !95 {
entry:
  %err = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %err, align 8, !dbg !94
  %err1 = load ptr, ptr %err, align 8, !dbg !96
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !96
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !96
  %cause_message = load i64, ptr %field, align 8, !dbg !96
  %ret.ptr = inttoptr i64 %cause_message to ptr, !dbg !96
  ret ptr %ret.ptr, !dbg !96
}

define i64 @error_cause_kind(ptr %0) !dbg !61 {
entry:
  %err = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %err, align 8, !dbg !96
  %err1 = load ptr, ptr %err, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !60
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !60
  %cause_kind = load i64, ptr %field, align 8, !dbg !60
  ret i64 %cause_kind, !dbg !60
}

define i1 @error_is_kind(ptr %0, i64 %1) !dbg !97 {
entry:
  %err = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %err, align 8, !dbg !63
  %kind = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %kind, align 8, !dbg !63
  %err1 = load ptr, ptr %err, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %kind2 = load i64, ptr %field, align 8, !dbg !63
  %kind3 = load i64, ptr %kind, align 8, !dbg !63
  %a.ptr = inttoptr i64 %kind2 to ptr, !dbg !63
  %a.ptr4 = inttoptr i64 %kind3 to ptr, !dbg !63
  %call = call i1 @error_kind_eq(ptr %a.ptr, ptr %a.ptr4), !dbg !63
  %p.i64 = zext i1 %call to i64, !dbg !63
  %cond = trunc i64 %p.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i1 true, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %err5 = load ptr, ptr %err, align 8, !dbg !98
  %v.i646 = ptrtoint ptr %err5 to i64, !dbg !98
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !98
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !98
  %has_cause_val = load i64, ptr %field8, align 8, !dbg !98
  %eq = icmp eq i64 %has_cause_val, 1, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond9, label %then10, label %else11, !dbg !98

then10:                                           ; preds = %merge
  %err13 = load ptr, ptr %err, align 8, !dbg !98
  %v.i6414 = ptrtoint ptr %err13 to i64, !dbg !98
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !98
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !98
  %cause_kind = load i64, ptr %field16, align 8, !dbg !98
  %kind17 = load i64, ptr %kind, align 8, !dbg !98
  %a.ptr18 = inttoptr i64 %cause_kind to ptr, !dbg !98
  %a.ptr19 = inttoptr i64 %kind17 to ptr, !dbg !98
  %call20 = call i1 @error_kind_eq(ptr %a.ptr18, ptr %a.ptr19), !dbg !98
  %p.i6421 = zext i1 %call20 to i64, !dbg !98
  %cond22 = trunc i64 %p.i6421 to i1, !dbg !98
  br i1 %cond22, label %then23, label %else24, !dbg !98

else11:                                           ; preds = %merge
  br label %merge12, !dbg !99

merge12:                                          ; preds = %else11, %merge25
  %ifval = phi i64 [ 0, %merge25 ], [ 0, %else11 ], !dbg !99
  ret i1 false, !dbg !100

then23:                                           ; preds = %then10
  ret i1 true, !dbg !99

else24:                                           ; preds = %then10
  br label %merge25, !dbg !99

merge25:                                          ; preds = %else24
  br label %merge12, !dbg !99
}

define ptr @error_format(ptr %0) !dbg !101 {
entry:
  %err = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %err, align 8, !dbg !100
  %result = alloca ptr, align 8, !dbg !104
  %err1 = load ptr, ptr %err, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %kind = load i64, ptr %field, align 8, !dbg !104
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !104
  %call = call ptr @error_kind_name(ptr %a.ptr), !dbg !104
  %r.i64 = ptrtoint ptr %call to i64, !dbg !104
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !104
  %call3 = call ptr @err_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), ptr %a.ptr2), !dbg !104
  %r.i644 = ptrtoint ptr %call3 to i64, !dbg !104
  store i64 %r.i644, ptr %result, align 8, !dbg !104
    #dbg_declare(ptr %result, !103, !DIExpression(), !105)
  %result5 = load ptr, ptr %result, align 8, !dbg !106
  %v.i646 = ptrtoint ptr %result5 to i64, !dbg !106
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !106
  %call8 = call ptr @err_scat(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !106
  %r.i649 = ptrtoint ptr %call8 to i64, !dbg !106
  store i64 %r.i649, ptr %result, align 8, !dbg !106
  %result10 = load ptr, ptr %result, align 8, !dbg !107
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !107
  %err12 = load ptr, ptr %err, align 8, !dbg !107
  %v.i6413 = ptrtoint ptr %err12 to i64, !dbg !107
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !107
  %call15 = call ptr @error_chain_string(ptr %a.ptr14), !dbg !107
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !107
  %a.ptr17 = inttoptr i64 %v.i6411 to ptr, !dbg !107
  %a.ptr18 = inttoptr i64 %r.i6416 to ptr, !dbg !107
  %call19 = call ptr @err_scat(ptr %a.ptr17, ptr %a.ptr18), !dbg !107
  %r.i6420 = ptrtoint ptr %call19 to i64, !dbg !107
  store i64 %r.i6420, ptr %result, align 8, !dbg !107
  %err21 = load ptr, ptr %err, align 8, !dbg !107
  %v.i6422 = ptrtoint ptr %err21 to i64, !dbg !107
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !107
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !107
  %source_line = load i64, ptr %field24, align 8, !dbg !107
  %gt = icmp sgt i64 %source_line, 0, !dbg !107
  %gt.i64 = zext i1 %gt to i64, !dbg !107
  %cond = trunc i64 %gt.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  %result25 = load ptr, ptr %result, align 8, !dbg !108
  %v.i6426 = ptrtoint ptr %result25 to i64, !dbg !108
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !108
  %call28 = call ptr @err_scat(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !108
  store i64 %r.i6429, ptr %result, align 8, !dbg !108
  %result30 = load ptr, ptr %result, align 8, !dbg !109
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !109
  %err32 = load ptr, ptr %err, align 8, !dbg !109
  %v.i6433 = ptrtoint ptr %err32 to i64, !dbg !109
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !109
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !109
  %source_file = load i64, ptr %field35, align 8, !dbg !109
  %a.ptr36 = inttoptr i64 %v.i6431 to ptr, !dbg !109
  %a.ptr37 = inttoptr i64 %source_file to ptr, !dbg !109
  %call38 = call ptr @err_scat(ptr %a.ptr36, ptr %a.ptr37), !dbg !109
  %r.i6439 = ptrtoint ptr %call38 to i64, !dbg !109
  store i64 %r.i6439, ptr %result, align 8, !dbg !109
  %result40 = load ptr, ptr %result, align 8, !dbg !110
  %v.i6441 = ptrtoint ptr %result40 to i64, !dbg !110
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !110
  %call43 = call ptr @err_scat(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !110
  %r.i6444 = ptrtoint ptr %call43 to i64, !dbg !110
  store i64 %r.i6444, ptr %result, align 8, !dbg !110
  %result45 = load ptr, ptr %result, align 8, !dbg !111
  %v.i6446 = ptrtoint ptr %result45 to i64, !dbg !111
  %err47 = load ptr, ptr %err, align 8, !dbg !111
  %v.i6448 = ptrtoint ptr %err47 to i64, !dbg !111
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !111
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !111
  %source_line51 = load i64, ptr %field50, align 8, !dbg !111
  %call52 = call ptr @err_i64_to_str(i64 %source_line51), !dbg !111
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !111
  %a.ptr54 = inttoptr i64 %v.i6446 to ptr, !dbg !111
  %a.ptr55 = inttoptr i64 %r.i6453 to ptr, !dbg !111
  %call56 = call ptr @err_scat(ptr %a.ptr54, ptr %a.ptr55), !dbg !111
  %r.i6457 = ptrtoint ptr %call56 to i64, !dbg !111
  store i64 %r.i6457, ptr %result, align 8, !dbg !111
  br label %merge, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6457, %then ], [ 0, %else ], !dbg !111
  %result58 = load ptr, ptr %result, align 8, !dbg !112
  %v.i6459 = ptrtoint ptr %result58 to i64, !dbg !112
  %ret.ptr = inttoptr i64 %v.i6459 to ptr, !dbg !112
  ret ptr %ret.ptr, !dbg !112
}

define ptr @error_location_string(ptr %0) !dbg !113 {
entry:
  %err = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %err, align 8, !dbg !112
  %err1 = load ptr, ptr %err, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !112
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !112
  %source_line = load i64, ptr %field, align 8, !dbg !112
  %le = icmp sle i64 %source_line, 0, !dbg !112
  %le.i64 = zext i1 %le to i64, !dbg !112
  %cond = trunc i64 %le.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %err2 = load ptr, ptr %err, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %err2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !115
  %source_file = load i64, ptr %field5, align 8, !dbg !115
  %a.ptr = inttoptr i64 %source_file to ptr, !dbg !115
  %call = call ptr @err_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !115
  %r.i64 = ptrtoint ptr %call to i64, !dbg !115
  %err6 = load ptr, ptr %err, align 8, !dbg !115
  %v.i647 = ptrtoint ptr %err6 to i64, !dbg !115
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !115
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !115
  %source_line10 = load i64, ptr %field9, align 8, !dbg !115
  %call11 = call ptr @err_i64_to_str(i64 %source_line10), !dbg !115
  %r.i6412 = ptrtoint ptr %call11 to i64, !dbg !115
  %a.ptr13 = inttoptr i64 %r.i64 to ptr, !dbg !115
  %a.ptr14 = inttoptr i64 %r.i6412 to ptr, !dbg !115
  %call15 = call ptr @err_scat(ptr %a.ptr13, ptr %a.ptr14), !dbg !115
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !115
  %ret.ptr = inttoptr i64 %r.i6416 to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115
}

define i1 @error_is_io(ptr %0) !dbg !116 {
entry:
  %err = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %err, align 8, !dbg !115
  %err1 = load ptr, ptr %err, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !117
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %call = call i1 @error_is_kind(ptr %a.ptr, ptr null), !dbg !117
  %p.i64 = zext i1 %call to i64, !dbg !117
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !117
  ret i1 %r.i1, !dbg !117
}

define i1 @error_is_parse(ptr %0) !dbg !118 {
entry:
  %err = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %err, align 8, !dbg !117
  %err1 = load ptr, ptr %err, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !119
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %call = call i1 @error_is_kind(ptr %a.ptr, ptr inttoptr (i64 1 to ptr)), !dbg !119
  %p.i64 = zext i1 %call to i64, !dbg !119
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !119
  ret i1 %r.i1, !dbg !119
}

define i1 @error_is_type(ptr %0) !dbg !120 {
entry:
  %err = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %err, align 8, !dbg !119
  %err1 = load ptr, ptr %err, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !121
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %call = call i1 @error_is_kind(ptr %a.ptr, ptr inttoptr (i64 2 to ptr)), !dbg !121
  %p.i64 = zext i1 %call to i64, !dbg !121
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !121
  ret i1 %r.i1, !dbg !121
}

define i1 @error_is_codegen(ptr %0) !dbg !122 {
entry:
  %err = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %err, align 8, !dbg !121
  %err1 = load ptr, ptr %err, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call i1 @error_is_kind(ptr %a.ptr, ptr inttoptr (i64 3 to ptr)), !dbg !123
  %p.i64 = zext i1 %call to i64, !dbg !123
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !123
  ret i1 %r.i1, !dbg !123
}

define i1 @error_is_runtime(ptr %0) !dbg !124 {
entry:
  %err = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %err, align 8, !dbg !123
  %err1 = load ptr, ptr %err, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %err1 to i64, !dbg !125
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !125
  %call = call i1 @error_is_kind(ptr %a.ptr, ptr inttoptr (i64 4 to ptr)), !dbg !125
  %p.i64 = zext i1 %call to i64, !dbg !125
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !125
  ret i1 %r.i1, !dbg !125
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/errors.vl", directory: ".")
!2 = distinct !DISubprogram(name: "err_scat", linkageName: "err_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 18, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "err_i64_to_str", linkageName: "err_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13}
!8 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 23, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 25, type: !9)
!11 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 26, type: !9)
!12 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 28, type: !9)
!13 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 29, type: !9)
!14 = !DILocation(line: 22, column: 19, scope: !6)
!15 = !DILocation(line: 23, column: 5, scope: !6)
!16 = !DILocation(line: 23, scope: !6)
!17 = !DILocation(line: 24, column: 18, scope: !6)
!18 = !DILocation(line: 25, column: 5, scope: !6)
!19 = !DILocation(line: 25, scope: !6)
!20 = !DILocation(line: 26, column: 5, scope: !6)
!21 = !DILocation(line: 26, scope: !6)
!22 = !DILocation(line: 27, column: 5, scope: !6)
!23 = !DILocation(line: 28, column: 9, scope: !6)
!24 = !DILocation(line: 28, scope: !6)
!25 = !DILocation(line: 29, column: 9, scope: !6)
!26 = !DILocation(line: 29, scope: !6)
!27 = !DILocation(line: 30, column: 13, scope: !6)
!28 = !DILocation(line: 31, column: 11, scope: !6)
!29 = !DILocation(line: 33, column: 22, scope: !6)
!30 = !DILocation(line: 34, column: 5, scope: !6)
!31 = distinct !DISubprogram(name: "error_kind_name", linkageName: "error_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 58, column: 31, scope: !31)
!33 = !DILocation(line: 60, column: 5, scope: !31)
!34 = !DILocation(line: 53, column: 27, scope: !31)
!35 = !DILocation(line: 54, column: 30, scope: !31)
!36 = !DILocation(line: 55, column: 29, scope: !31)
!37 = !DILocation(line: 56, column: 32, scope: !31)
!38 = !DILocation(line: 57, column: 32, scope: !31)
!39 = distinct !DISubprogram(name: "error_kind_to_i64", linkageName: "error_kind_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 71, column: 31, scope: !39)
!41 = !DILocation(line: 73, column: 5, scope: !39)
!42 = !DILocation(line: 66, column: 27, scope: !39)
!43 = !DILocation(line: 67, column: 30, scope: !39)
!44 = !DILocation(line: 68, column: 29, scope: !39)
!45 = !DILocation(line: 69, column: 32, scope: !39)
!46 = !DILocation(line: 70, column: 32, scope: !39)
!47 = distinct !DISubprogram(name: "error_kind_eq", linkageName: "error_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 78, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "error_new", linkageName: "error_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 110, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "error_with_location", linkageName: "error_with_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 123, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "error_wrap", linkageName: "error_wrap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "cause", scope: !53, file: !1, line: 138, type: !9)
!56 = !DILocation(line: 138, column: 5, scope: !53)
!57 = !DILocation(line: 138, scope: !53)
!58 = !DILocation(line: 139, column: 5, scope: !53)
!59 = distinct !DISubprogram(name: "error_chain_string", linkageName: "error_chain_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 228, column: 5, scope: !61)
!61 = distinct !DISubprogram(name: "error_cause_kind", linkageName: "error_cause_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 239, column: 9, scope: !59)
!63 = !DILocation(line: 241, column: 5, scope: !59)
!64 = distinct !DISubprogram(name: "error_wrap_with_kind", linkageName: "error_wrap_with_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "cause", scope: !64, file: !1, line: 153, type: !9)
!67 = !DILocation(line: 153, column: 5, scope: !64)
!68 = !DILocation(line: 153, scope: !64)
!69 = !DILocation(line: 154, column: 5, scope: !64)
!70 = distinct !DISubprogram(name: "io_error", linkageName: "io_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 170, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "parse_error", linkageName: "parse_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 174, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "type_error", linkageName: "type_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 178, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "codegen_error", linkageName: "codegen_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 182, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "runtime_error", linkageName: "runtime_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 186, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "custom_error", linkageName: "custom_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 190, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "error_from_string", linkageName: "error_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 195, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "error_message", linkageName: "error_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 203, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "error_kind", linkageName: "error_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 207, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "error_source_file", linkageName: "error_source_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 211, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "error_source_line", linkageName: "error_source_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 215, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "error_has_cause", linkageName: "error_has_cause", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 219, column: 33, scope: !92)
!94 = !DILocation(line: 220, column: 5, scope: !92)
!95 = distinct !DISubprogram(name: "error_cause_message", linkageName: "error_cause_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 224, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "error_is_kind", linkageName: "error_is_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 249, column: 40, scope: !97)
!99 = !DILocation(line: 251, column: 50, scope: !97)
!100 = !DILocation(line: 253, column: 5, scope: !97)
!101 = distinct !DISubprogram(name: "error_format", linkageName: "error_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "result", scope: !101, file: !1, line: 259, type: !9)
!104 = !DILocation(line: 259, column: 5, scope: !101)
!105 = !DILocation(line: 259, scope: !101)
!106 = !DILocation(line: 260, column: 12, scope: !101)
!107 = !DILocation(line: 261, column: 12, scope: !101)
!108 = !DILocation(line: 263, column: 16, scope: !101)
!109 = !DILocation(line: 264, column: 16, scope: !101)
!110 = !DILocation(line: 265, column: 16, scope: !101)
!111 = !DILocation(line: 266, column: 16, scope: !101)
!112 = !DILocation(line: 268, column: 5, scope: !101)
!113 = distinct !DISubprogram(name: "error_location_string", linkageName: "error_location_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 274, column: 9, scope: !113)
!115 = !DILocation(line: 276, column: 5, scope: !113)
!116 = distinct !DISubprogram(name: "error_is_io", linkageName: "error_is_io", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 284, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "error_is_parse", linkageName: "error_is_parse", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 288, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "error_is_type", linkageName: "error_is_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 292, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "error_is_codegen", linkageName: "error_is_codegen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 296, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "error_is_runtime", linkageName: "error_is_runtime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 300, column: 5, scope: !124)

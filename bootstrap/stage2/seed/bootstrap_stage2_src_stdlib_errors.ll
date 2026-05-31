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

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @err_scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @err_i64_to_str(i64 %0) !dbg !10 {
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
  %call13 = call i64 @err_scat(i64 %call, i64 %buf12), !dbg !31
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
  %call23 = call i64 @err_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %buf22), !dbg !33
  store i64 %call23, ptr %buf, align 8, !dbg !33, !tbaa !6
  br label %merge21, !dbg !33

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !33

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !33
  %buf25 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !6
  ret i64 %buf25, !dbg !34
}

declare i64 @slice(i64, i64, i64)

define i64 @ErrorKind.IO() {
entry:
  ret i64 0, !dbg !34
}

define i64 @ErrorKind.Parse() {
entry:
  ret i64 1, !dbg !34
}

define i64 @ErrorKind.Type() {
entry:
  ret i64 2, !dbg !34
}

define i64 @ErrorKind.Codegen() {
entry:
  ret i64 3, !dbg !34
}

define i64 @ErrorKind.Runtime() {
entry:
  ret i64 4, !dbg !34
}

define i64 @ErrorKind.Custom() {
entry:
  ret i64 5, !dbg !34
}

define i64 @error_kind_name(i64 %0) !dbg !35 {
entry:
  %kind = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %kind, align 8, !dbg !34
  %kind1 = load i64, ptr %kind, align 8, !dbg !34, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %kind1, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !37

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !38

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !39

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !39

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !40

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !40

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !41

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !41
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !41

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !42

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !42
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !42

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !36
}

define internal i64 @error_kind_to_i64(i64 %0) !dbg !43 {
entry:
  %kind = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %kind, align 8, !dbg !37
  %kind1 = load i64, ptr %kind, align 8, !dbg !37, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %kind1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !44
  ret i64 5, !dbg !45

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !46

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !46
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !46

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !47

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !47
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !47

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !48

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !48
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !48

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !49

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !49
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !49

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !50

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !50
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !50

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !44
}

define internal i64 @error_kind_eq(i64 %0, i64 %1) !dbg !51 {
entry:
  %a = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %a, align 8, !dbg !45
  %b = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %b, align 8, !dbg !45
  %a1 = load i64, ptr %a, align 8, !dbg !52, !tbaa !6
  %call = call i64 @error_kind_to_i64(i64 %a1), !dbg !52
  %b2 = load i64, ptr %b, align 8, !dbg !52, !tbaa !6
  %call3 = call i64 @error_kind_to_i64(i64 %b2), !dbg !52
  %eq = icmp eq i64 %call, %call3, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  ret i64 %eq.i64, !dbg !52
}

define i64 @VelaError.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  %kind = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %kind, !dbg !52
}

define i64 @VelaError.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !52
  %message = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %message, !dbg !52
}

define i64 @VelaError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_source_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !52
  %source_file = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %source_file, !dbg !52
}

define i64 @VelaError.__field_set_source_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !52
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %source_line, !dbg !52
}

define i64 @VelaError.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_cause_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !52
  %cause_message = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %cause_message, !dbg !52
}

define i64 @VelaError.__field_set_cause_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_cause_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !52
  %cause_kind = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %cause_kind, !dbg !52
}

define i64 @VelaError.__field_set_cause_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @VelaError.__field_get_has_cause_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !52
  %has_cause_val = load i64, ptr %f.ptr, align 8, !dbg !52
  ret i64 %has_cause_val, !dbg !52
}

define i64 @VelaError.__field_set_has_cause_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !52
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !52
  store i64 %1, ptr %f.ptr, align 8, !dbg !52
  ret i64 0, !dbg !52
}

define i64 @error_new(i64 %0, i64 %1) !dbg !53 {
entry:
  %kind = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %kind, align 8, !dbg !52
  %message = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %message, align 8, !dbg !52
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %kind1 = load i64, ptr %kind, align 8, !dbg !54, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 %kind1, ptr %field, align 8, !dbg !54
  %message2 = load i64, ptr %message, align 8, !dbg !54, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 %message2, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 0, ptr %field5, align 8, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !54
  store i64 5, ptr %field7, align 8, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !54
  store i64 0, ptr %field8, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  ret i64 %struct.i64, !dbg !54
}

declare noalias ptr @malloc(i32)

define i64 @error_with_location(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !55 {
entry:
  %kind = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %kind, align 8, !dbg !54
  %message = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %message, align 8, !dbg !54
  %file = alloca i64, align 8, !dbg !54
  store i64 %2, ptr %file, align 8, !dbg !54
  %line = alloca i64, align 8, !dbg !54
  store i64 %3, ptr %line, align 8, !dbg !54
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %kind1 = load i64, ptr %kind, align 8, !dbg !56, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %kind1, ptr %field, align 8, !dbg !56
  %message2 = load i64, ptr %message, align 8, !dbg !56, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %message2, ptr %field3, align 8, !dbg !56
  %file4 = load i64, ptr %file, align 8, !dbg !56, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 %file4, ptr %field5, align 8, !dbg !56
  %line6 = load i64, ptr %line, align 8, !dbg !56, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %line6, ptr %field7, align 8, !dbg !56
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !56
  store i64 5, ptr %field9, align 8, !dbg !56
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !56
  store i64 0, ptr %field10, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

define i64 @error_wrap(i64 %0, i64 %1) !dbg !57 {
entry:
  %inner = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %inner, align 8, !dbg !56
  %context = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %context, align 8, !dbg !56
  %inner1 = load i64, ptr %inner, align 8, !dbg !60, !tbaa !6
  %call = call i64 @error_chain_string(i64 %inner1), !dbg !60
  %cause = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %cause, align 8, !dbg !60
    #dbg_declare(ptr %cause, !59, !DIExpression(), !61)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %inner2 = load i64, ptr %inner, align 8, !dbg !62, !tbaa !6
  %s.ptr = inttoptr i64 %inner2 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %kind = load i64, ptr %field, align 8, !dbg !62
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 %kind, ptr %field3, align 8, !dbg !62
  %context4 = load i64, ptr %context, align 8, !dbg !62, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 %context4, ptr %field5, align 8, !dbg !62
  %inner6 = load i64, ptr %inner, align 8, !dbg !62, !tbaa !6
  %s.ptr7 = inttoptr i64 %inner6 to ptr, !dbg !62
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !62
  %source_file = load i64, ptr %field8, align 8, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !62
  store i64 %source_file, ptr %field9, align 8, !dbg !62
  %inner10 = load i64, ptr %inner, align 8, !dbg !62, !tbaa !6
  %s.ptr11 = inttoptr i64 %inner10 to ptr, !dbg !62
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !62
  %source_line = load i64, ptr %field12, align 8, !dbg !62
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !62
  store i64 %source_line, ptr %field13, align 8, !dbg !62
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !62
  store i64 %call, ptr %field14, align 8, !dbg !62
  %inner15 = load i64, ptr %inner, align 8, !dbg !62, !tbaa !6
  %s.ptr16 = inttoptr i64 %inner15 to ptr, !dbg !62
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !62
  %kind18 = load i64, ptr %field17, align 8, !dbg !62
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !62
  store i64 %kind18, ptr %field19, align 8, !dbg !62
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !62
  store i64 1, ptr %field20, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  ret i64 %struct.i64, !dbg !62
}

define i64 @error_chain_string(i64 %0) !dbg !63 {
entry:
  %err = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %err, align 8, !dbg !64
  %err1 = load i64, ptr %err, align 8, !dbg !64, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !64
  %has_cause_val = load i64, ptr %field, align 8, !dbg !64
  %eq = icmp eq i64 %has_cause_val, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %err2 = load i64, ptr %err, align 8, !dbg !66, !tbaa !6
  %s.ptr3 = inttoptr i64 %err2 to ptr, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !66
  %message = load i64, ptr %field4, align 8, !dbg !66
  ret i64 %message, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %err5 = load i64, ptr %err, align 8, !dbg !67, !tbaa !6
  %s.ptr6 = inttoptr i64 %err5 to ptr, !dbg !67
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !67
  %message8 = load i64, ptr %field7, align 8, !dbg !67
  %call = call i64 @err_scat(i64 %message8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !67
  %err9 = load i64, ptr %err, align 8, !dbg !67, !tbaa !6
  %s.ptr10 = inttoptr i64 %err9 to ptr, !dbg !67
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !67
  %cause_message = load i64, ptr %field11, align 8, !dbg !67
  %call12 = call i64 @err_scat(i64 %call, i64 %cause_message), !dbg !67
  ret i64 %call12, !dbg !67
}

define i64 @error_wrap_with_kind(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %inner = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %inner, align 8, !dbg !62
  %kind = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %kind, align 8, !dbg !62
  %context = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %context, align 8, !dbg !62
  %inner1 = load i64, ptr %inner, align 8, !dbg !71, !tbaa !6
  %call = call i64 @error_chain_string(i64 %inner1), !dbg !71
  %cause = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %cause, align 8, !dbg !71
    #dbg_declare(ptr %cause, !70, !DIExpression(), !72)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %kind2 = load i64, ptr %kind, align 8, !dbg !73, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %kind2, ptr %field, align 8, !dbg !73
  %context3 = load i64, ptr %context, align 8, !dbg !73, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %context3, ptr %field4, align 8, !dbg !73
  %inner5 = load i64, ptr %inner, align 8, !dbg !73, !tbaa !6
  %s.ptr = inttoptr i64 %inner5 to ptr, !dbg !73
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !73
  %source_file = load i64, ptr %field6, align 8, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %source_file, ptr %field7, align 8, !dbg !73
  %inner8 = load i64, ptr %inner, align 8, !dbg !73, !tbaa !6
  %s.ptr9 = inttoptr i64 %inner8 to ptr, !dbg !73
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !73
  %source_line = load i64, ptr %field10, align 8, !dbg !73
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 %source_line, ptr %field11, align 8, !dbg !73
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 %call, ptr %field12, align 8, !dbg !73
  %inner13 = load i64, ptr %inner, align 8, !dbg !73, !tbaa !6
  %s.ptr14 = inttoptr i64 %inner13 to ptr, !dbg !73
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !73
  %kind16 = load i64, ptr %field15, align 8, !dbg !73
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !73
  store i64 %kind16, ptr %field17, align 8, !dbg !73
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !73
  store i64 1, ptr %field18, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  ret i64 %struct.i64, !dbg !73
}

define i64 @io_error(i64 %0) !dbg !74 {
entry:
  %message = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %message, align 8, !dbg !73
  %message1 = load i64, ptr %message, align 8, !dbg !75, !tbaa !6
  %call = call i64 @error_new(i64 0, i64 %message1), !dbg !75
  ret i64 %call, !dbg !75
}

define i64 @parse_error(i64 %0) !dbg !76 {
entry:
  %message = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %message, align 8, !dbg !75
  %message1 = load i64, ptr %message, align 8, !dbg !77, !tbaa !6
  %call = call i64 @error_new(i64 1, i64 %message1), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @type_error(i64 %0) !dbg !78 {
entry:
  %message = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %message, align 8, !dbg !77
  %message1 = load i64, ptr %message, align 8, !dbg !79, !tbaa !6
  %call = call i64 @error_new(i64 2, i64 %message1), !dbg !79
  ret i64 %call, !dbg !79
}

define i64 @codegen_error(i64 %0) !dbg !80 {
entry:
  %message = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %message, align 8, !dbg !79
  %message1 = load i64, ptr %message, align 8, !dbg !81, !tbaa !6
  %call = call i64 @error_new(i64 3, i64 %message1), !dbg !81
  ret i64 %call, !dbg !81
}

define i64 @runtime_error(i64 %0) !dbg !82 {
entry:
  %message = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %message, align 8, !dbg !81
  %message1 = load i64, ptr %message, align 8, !dbg !83, !tbaa !6
  %call = call i64 @error_new(i64 4, i64 %message1), !dbg !83
  ret i64 %call, !dbg !83
}

define i64 @custom_error(i64 %0) !dbg !84 {
entry:
  %message = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %message, align 8, !dbg !83
  %message1 = load i64, ptr %message, align 8, !dbg !85, !tbaa !6
  %call = call i64 @error_new(i64 5, i64 %message1), !dbg !85
  ret i64 %call, !dbg !85
}

define i64 @error_from_string(i64 %0) !dbg !86 {
entry:
  %msg = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %msg, align 8, !dbg !85
  %msg1 = load i64, ptr %msg, align 8, !dbg !87, !tbaa !6
  %call = call i64 @error_new(i64 5, i64 %msg1), !dbg !87
  ret i64 %call, !dbg !87
}

define i64 @error_message(i64 %0) !dbg !88 {
entry:
  %err = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %err, align 8, !dbg !87
  %err1 = load i64, ptr %err, align 8, !dbg !89, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !89
  %message = load i64, ptr %field, align 8, !dbg !89
  ret i64 %message, !dbg !89
}

define i64 @error_kind(i64 %0) !dbg !90 {
entry:
  %err = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %err, align 8, !dbg !89
  %err1 = load i64, ptr %err, align 8, !dbg !91, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %kind = load i64, ptr %field, align 8, !dbg !91
  ret i64 %kind, !dbg !91
}

define i64 @error_source_file(i64 %0) !dbg !92 {
entry:
  %err = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %err, align 8, !dbg !91
  %err1 = load i64, ptr %err, align 8, !dbg !93, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !93
  %source_file = load i64, ptr %field, align 8, !dbg !93
  ret i64 %source_file, !dbg !93
}

define i64 @error_source_line(i64 %0) !dbg !94 {
entry:
  %err = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %err, align 8, !dbg !93
  %err1 = load i64, ptr %err, align 8, !dbg !95, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !95
  %source_line = load i64, ptr %field, align 8, !dbg !95
  ret i64 %source_line, !dbg !95
}

define i64 @error_has_cause(i64 %0) !dbg !96 {
entry:
  %err = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %err, align 8, !dbg !95
  %err1 = load i64, ptr %err, align 8, !dbg !95, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !95
  %has_cause_val = load i64, ptr %field, align 8, !dbg !95
  %eq = icmp eq i64 %has_cause_val, 1, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 1, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  ret i64 0, !dbg !98
}

define i64 @error_cause_message(i64 %0) !dbg !99 {
entry:
  %err = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %err, align 8, !dbg !98
  %err1 = load i64, ptr %err, align 8, !dbg !100, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !100
  %cause_message = load i64, ptr %field, align 8, !dbg !100
  ret i64 %cause_message, !dbg !100
}

define i64 @error_cause_kind(i64 %0) !dbg !65 {
entry:
  %err = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %err, align 8, !dbg !100
  %err1 = load i64, ptr %err, align 8, !dbg !64, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !64
  %cause_kind = load i64, ptr %field, align 8, !dbg !64
  ret i64 %cause_kind, !dbg !64
}

define i64 @error_is_kind(i64 %0, i64 %1) !dbg !101 {
entry:
  %err = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %err, align 8, !dbg !67
  %kind = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %kind, align 8, !dbg !67
  %err1 = load i64, ptr %err, align 8, !dbg !67, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %kind2 = load i64, ptr %field, align 8, !dbg !67
  %kind3 = load i64, ptr %kind, align 8, !dbg !67, !tbaa !6
  %call = call i64 @error_kind_eq(i64 %kind2, i64 %kind3), !dbg !67
  %cond = trunc i64 %call to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 1, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %err4 = load i64, ptr %err, align 8, !dbg !102, !tbaa !6
  %s.ptr5 = inttoptr i64 %err4 to ptr, !dbg !102
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !102
  %has_cause_val = load i64, ptr %field6, align 8, !dbg !102
  %eq = icmp eq i64 %has_cause_val, 1, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond7, label %then8, label %else9, !dbg !102

then8:                                            ; preds = %merge
  %err11 = load i64, ptr %err, align 8, !dbg !102, !tbaa !6
  %s.ptr12 = inttoptr i64 %err11 to ptr, !dbg !102
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !102
  %cause_kind = load i64, ptr %field13, align 8, !dbg !102
  %kind14 = load i64, ptr %kind, align 8, !dbg !102, !tbaa !6
  %call15 = call i64 @error_kind_eq(i64 %cause_kind, i64 %kind14), !dbg !102
  %cond16 = trunc i64 %call15 to i1, !dbg !102
  br i1 %cond16, label %then17, label %else18, !dbg !102

else9:                                            ; preds = %merge
  br label %merge10, !dbg !103

merge10:                                          ; preds = %else9, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else9 ], !dbg !103
  ret i64 0, !dbg !104

then17:                                           ; preds = %then8
  ret i64 1, !dbg !103

else18:                                           ; preds = %then8
  br label %merge19, !dbg !103

merge19:                                          ; preds = %else18
  br label %merge10, !dbg !103
}

define i64 @error_format(i64 %0) !dbg !105 {
entry:
  %err = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %err, align 8, !dbg !104
  %result = alloca i64, align 8, !dbg !108
  %err1 = load i64, ptr %err, align 8, !dbg !108, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !108
  %kind = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @error_kind_name(i64 %kind), !dbg !108
  %call2 = call i64 @err_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call), !dbg !108
  store i64 %call2, ptr %result, align 8, !dbg !108, !tbaa !6
    #dbg_declare(ptr %result, !107, !DIExpression(), !109)
  %result3 = load i64, ptr %result, align 8, !dbg !110, !tbaa !6
  %call4 = call i64 @err_scat(i64 %result3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !110
  store i64 %call4, ptr %result, align 8, !dbg !110, !tbaa !6
  %result5 = load i64, ptr %result, align 8, !dbg !111, !tbaa !6
  %err6 = load i64, ptr %err, align 8, !dbg !111, !tbaa !6
  %call7 = call i64 @error_chain_string(i64 %err6), !dbg !111
  %call8 = call i64 @err_scat(i64 %result5, i64 %call7), !dbg !111
  store i64 %call8, ptr %result, align 8, !dbg !111, !tbaa !6
  %err9 = load i64, ptr %err, align 8, !dbg !111, !tbaa !6
  %s.ptr10 = inttoptr i64 %err9 to ptr, !dbg !111
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !111
  %source_line = load i64, ptr %field11, align 8, !dbg !111
  %gt = icmp sgt i64 %source_line, 0, !dbg !111
  %gt.i64 = zext i1 %gt to i64, !dbg !111
  %cond = trunc i64 %gt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  %result12 = load i64, ptr %result, align 8, !dbg !112, !tbaa !6
  %call13 = call i64 @err_scat(i64 %result12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !112
  store i64 %call13, ptr %result, align 8, !dbg !112, !tbaa !6
  %result14 = load i64, ptr %result, align 8, !dbg !113, !tbaa !6
  %err15 = load i64, ptr %err, align 8, !dbg !113, !tbaa !6
  %s.ptr16 = inttoptr i64 %err15 to ptr, !dbg !113
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !113
  %source_file = load i64, ptr %field17, align 8, !dbg !113
  %call18 = call i64 @err_scat(i64 %result14, i64 %source_file), !dbg !113
  store i64 %call18, ptr %result, align 8, !dbg !113, !tbaa !6
  %result19 = load i64, ptr %result, align 8, !dbg !114, !tbaa !6
  %call20 = call i64 @err_scat(i64 %result19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !114
  store i64 %call20, ptr %result, align 8, !dbg !114, !tbaa !6
  %result21 = load i64, ptr %result, align 8, !dbg !115, !tbaa !6
  %err22 = load i64, ptr %err, align 8, !dbg !115, !tbaa !6
  %s.ptr23 = inttoptr i64 %err22 to ptr, !dbg !115
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !115
  %source_line25 = load i64, ptr %field24, align 8, !dbg !115
  %call26 = call i64 @err_i64_to_str(i64 %source_line25), !dbg !115
  %call27 = call i64 @err_scat(i64 %result21, i64 %call26), !dbg !115
  store i64 %call27, ptr %result, align 8, !dbg !115, !tbaa !6
  br label %merge, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ 0, %else ], !dbg !115
  %result28 = load i64, ptr %result, align 8, !dbg !116, !tbaa !6
  ret i64 %result28, !dbg !116
}

define i64 @error_location_string(i64 %0) !dbg !117 {
entry:
  %err = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %err, align 8, !dbg !116
  %err1 = load i64, ptr %err, align 8, !dbg !116, !tbaa !6
  %s.ptr = inttoptr i64 %err1 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !116
  %source_line = load i64, ptr %field, align 8, !dbg !116
  %le = icmp sle i64 %source_line, 0, !dbg !116
  %le.i64 = zext i1 %le to i64, !dbg !116
  %cond = trunc i64 %le.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %err2 = load i64, ptr %err, align 8, !dbg !119, !tbaa !6
  %s.ptr3 = inttoptr i64 %err2 to ptr, !dbg !119
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !119
  %source_file = load i64, ptr %field4, align 8, !dbg !119
  %call = call i64 @err_scat(i64 %source_file, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !119
  %err5 = load i64, ptr %err, align 8, !dbg !119, !tbaa !6
  %s.ptr6 = inttoptr i64 %err5 to ptr, !dbg !119
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !119
  %source_line8 = load i64, ptr %field7, align 8, !dbg !119
  %call9 = call i64 @err_i64_to_str(i64 %source_line8), !dbg !119
  %call10 = call i64 @err_scat(i64 %call, i64 %call9), !dbg !119
  ret i64 %call10, !dbg !119
}

define i64 @error_is_io(i64 %0) !dbg !120 {
entry:
  %err = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %err, align 8, !dbg !119
  %err1 = load i64, ptr %err, align 8, !dbg !121, !tbaa !6
  %call = call i64 @error_is_kind(i64 %err1, i64 0), !dbg !121
  ret i64 %call, !dbg !121
}

define i64 @error_is_parse(i64 %0) !dbg !122 {
entry:
  %err = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %err, align 8, !dbg !121
  %err1 = load i64, ptr %err, align 8, !dbg !123, !tbaa !6
  %call = call i64 @error_is_kind(i64 %err1, i64 1), !dbg !123
  ret i64 %call, !dbg !123
}

define i64 @error_is_type(i64 %0) !dbg !124 {
entry:
  %err = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %err, align 8, !dbg !123
  %err1 = load i64, ptr %err, align 8, !dbg !125, !tbaa !6
  %call = call i64 @error_is_kind(i64 %err1, i64 2), !dbg !125
  ret i64 %call, !dbg !125
}

define i64 @error_is_codegen(i64 %0) !dbg !126 {
entry:
  %err = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %err, align 8, !dbg !125
  %err1 = load i64, ptr %err, align 8, !dbg !127, !tbaa !6
  %call = call i64 @error_is_kind(i64 %err1, i64 3), !dbg !127
  ret i64 %call, !dbg !127
}

define i64 @error_is_runtime(i64 %0) !dbg !128 {
entry:
  %err = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %err, align 8, !dbg !127
  %err1 = load i64, ptr %err, align 8, !dbg !129, !tbaa !6
  %call = call i64 @error_is_kind(i64 %err1, i64 4), !dbg !129
  ret i64 %call, !dbg !129
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/errors.vl", directory: ".")
!2 = distinct !DISubprogram(name: "err_scat", linkageName: "err_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 18, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "err_i64_to_str", linkageName: "err_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17}
!12 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 23, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 25, type: !13)
!15 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 26, type: !13)
!16 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 28, type: !13)
!17 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 29, type: !13)
!18 = !DILocation(line: 22, column: 19, scope: !10)
!19 = !DILocation(line: 23, column: 5, scope: !10)
!20 = !DILocation(line: 23, scope: !10)
!21 = !DILocation(line: 24, column: 18, scope: !10)
!22 = !DILocation(line: 25, column: 5, scope: !10)
!23 = !DILocation(line: 25, scope: !10)
!24 = !DILocation(line: 26, column: 5, scope: !10)
!25 = !DILocation(line: 26, scope: !10)
!26 = !DILocation(line: 27, column: 5, scope: !10)
!27 = !DILocation(line: 28, column: 9, scope: !10)
!28 = !DILocation(line: 28, scope: !10)
!29 = !DILocation(line: 29, column: 9, scope: !10)
!30 = !DILocation(line: 29, scope: !10)
!31 = !DILocation(line: 30, column: 13, scope: !10)
!32 = !DILocation(line: 31, column: 11, scope: !10)
!33 = !DILocation(line: 33, column: 22, scope: !10)
!34 = !DILocation(line: 34, column: 5, scope: !10)
!35 = distinct !DISubprogram(name: "error_kind_name", linkageName: "error_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 58, column: 31, scope: !35)
!37 = !DILocation(line: 60, column: 5, scope: !35)
!38 = !DILocation(line: 53, column: 27, scope: !35)
!39 = !DILocation(line: 54, column: 30, scope: !35)
!40 = !DILocation(line: 55, column: 29, scope: !35)
!41 = !DILocation(line: 56, column: 32, scope: !35)
!42 = !DILocation(line: 57, column: 32, scope: !35)
!43 = distinct !DISubprogram(name: "error_kind_to_i64", linkageName: "error_kind_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 71, column: 31, scope: !43)
!45 = !DILocation(line: 73, column: 5, scope: !43)
!46 = !DILocation(line: 66, column: 27, scope: !43)
!47 = !DILocation(line: 67, column: 30, scope: !43)
!48 = !DILocation(line: 68, column: 29, scope: !43)
!49 = !DILocation(line: 69, column: 32, scope: !43)
!50 = !DILocation(line: 70, column: 32, scope: !43)
!51 = distinct !DISubprogram(name: "error_kind_eq", linkageName: "error_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 78, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "error_new", linkageName: "error_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 110, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "error_with_location", linkageName: "error_with_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 123, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "error_wrap", linkageName: "error_wrap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "cause", scope: !57, file: !1, line: 138, type: !13)
!60 = !DILocation(line: 138, column: 5, scope: !57)
!61 = !DILocation(line: 138, scope: !57)
!62 = !DILocation(line: 139, column: 5, scope: !57)
!63 = distinct !DISubprogram(name: "error_chain_string", linkageName: "error_chain_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 228, column: 5, scope: !65)
!65 = distinct !DISubprogram(name: "error_cause_kind", linkageName: "error_cause_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 239, column: 9, scope: !63)
!67 = !DILocation(line: 241, column: 5, scope: !63)
!68 = distinct !DISubprogram(name: "error_wrap_with_kind", linkageName: "error_wrap_with_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "cause", scope: !68, file: !1, line: 153, type: !13)
!71 = !DILocation(line: 153, column: 5, scope: !68)
!72 = !DILocation(line: 153, scope: !68)
!73 = !DILocation(line: 154, column: 5, scope: !68)
!74 = distinct !DISubprogram(name: "io_error", linkageName: "io_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 170, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "parse_error", linkageName: "parse_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 174, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "type_error", linkageName: "type_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 178, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "codegen_error", linkageName: "codegen_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 182, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "runtime_error", linkageName: "runtime_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 186, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "custom_error", linkageName: "custom_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 190, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "error_from_string", linkageName: "error_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 195, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "error_message", linkageName: "error_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 203, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "error_kind", linkageName: "error_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 207, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "error_source_file", linkageName: "error_source_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 211, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "error_source_line", linkageName: "error_source_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 215, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "error_has_cause", linkageName: "error_has_cause", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 219, column: 33, scope: !96)
!98 = !DILocation(line: 220, column: 5, scope: !96)
!99 = distinct !DISubprogram(name: "error_cause_message", linkageName: "error_cause_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 224, column: 5, scope: !99)
!101 = distinct !DISubprogram(name: "error_is_kind", linkageName: "error_is_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 249, column: 40, scope: !101)
!103 = !DILocation(line: 251, column: 50, scope: !101)
!104 = !DILocation(line: 253, column: 5, scope: !101)
!105 = distinct !DISubprogram(name: "error_format", linkageName: "error_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "result", scope: !105, file: !1, line: 259, type: !13)
!108 = !DILocation(line: 259, column: 5, scope: !105)
!109 = !DILocation(line: 259, scope: !105)
!110 = !DILocation(line: 260, column: 12, scope: !105)
!111 = !DILocation(line: 261, column: 12, scope: !105)
!112 = !DILocation(line: 263, column: 16, scope: !105)
!113 = !DILocation(line: 264, column: 16, scope: !105)
!114 = !DILocation(line: 265, column: 16, scope: !105)
!115 = !DILocation(line: 266, column: 16, scope: !105)
!116 = !DILocation(line: 268, column: 5, scope: !105)
!117 = distinct !DISubprogram(name: "error_location_string", linkageName: "error_location_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 274, column: 9, scope: !117)
!119 = !DILocation(line: 276, column: 5, scope: !117)
!120 = distinct !DISubprogram(name: "error_is_io", linkageName: "error_is_io", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 284, column: 5, scope: !120)
!122 = distinct !DISubprogram(name: "error_is_parse", linkageName: "error_is_parse", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 288, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "error_is_type", linkageName: "error_is_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 292, column: 5, scope: !124)
!126 = distinct !DISubprogram(name: "error_is_codegen", linkageName: "error_is_codegen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 296, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "error_is_runtime", linkageName: "error_is_runtime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 300, column: 5, scope: !128)

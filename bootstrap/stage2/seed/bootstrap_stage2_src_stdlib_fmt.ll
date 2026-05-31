; ModuleID = 'bootstrap/stage2/src/stdlib/fmt.vl'
source_filename = "bootstrap/stage2/src/stdlib/fmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"-9223372036854775808\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Display\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Debug\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Compact\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Unknown\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @fmt_scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @fmt_i64_to_str(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !19, !tbaa !6
  %lt = icmp slt i64 %val2, 0, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond3, label %then4, label %else5, !dbg !19

then4:                                            ; preds = %merge
  %val7 = load i64, ptr %val, align 8, !dbg !20, !tbaa !6
  %sub = sub i64 0, %val7, !dbg !20
  %negated = alloca i64, align 8, !dbg !20
  store i64 %sub, ptr %negated, align 8, !dbg !20
    #dbg_declare(ptr %negated, !12, !DIExpression(), !21)
  %lt8 = icmp slt i64 %sub, 0, !dbg !20
  %lt.i649 = zext i1 %lt8 to i64, !dbg !20
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !20
  br i1 %cond10, label %then11, label %else12, !dbg !20

else5:                                            ; preds = %merge
  br label %merge6, !dbg !22

merge6:                                           ; preds = %else5, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else5 ], !dbg !22
  %n = alloca i64, align 8, !dbg !23
  %val14 = load i64, ptr %val, align 8, !dbg !23, !tbaa !6
  store i64 %val14, ptr %n, align 8, !dbg !23, !tbaa !6
    #dbg_declare(ptr %n, !14, !DIExpression(), !24)
  %n15 = load i64, ptr %n, align 8, !dbg !23, !tbaa !6
  %lt16 = icmp slt i64 %n15, 0, !dbg !23
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !23
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !23
  br i1 %cond18, label %then19, label %else20, !dbg !23

then11:                                           ; preds = %then4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !22

else12:                                           ; preds = %then4
  br label %merge13, !dbg !22

merge13:                                          ; preds = %else12
  br label %merge6, !dbg !22

then19:                                           ; preds = %merge6
  %n22 = load i64, ptr %n, align 8, !dbg !25, !tbaa !6
  %sub23 = sub i64 0, %n22, !dbg !25
  store i64 %sub23, ptr %n, align 8, !dbg !25, !tbaa !6
  br label %merge21, !dbg !25

else20:                                           ; preds = %merge6
  br label %merge21, !dbg !25

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %sub23, %then19 ], [ 0, %else20 ], !dbg !25
  %digits = alloca i64, align 8, !dbg !26
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !26
    #dbg_declare(ptr %digits, !15, !DIExpression(), !27)
  %buf = alloca i64, align 8, !dbg !28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !28, !tbaa !6
    #dbg_declare(ptr %buf, !16, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %while.body, %merge21
  %n25 = load i64, ptr %n, align 8, !dbg !30, !tbaa !6
  %gt = icmp sgt i64 %n25, 0, !dbg !30
  %gt.i64 = zext i1 %gt to i64, !dbg !30
  %cond26 = trunc i64 %gt.i64 to i1, !dbg !30
  br i1 %cond26, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %n27 = load i64, ptr %n, align 8, !dbg !31, !tbaa !6
  %rem = srem i64 %n27, 10, !dbg !31
  %d = alloca i64, align 8, !dbg !31
  store i64 %rem, ptr %d, align 8, !dbg !31
    #dbg_declare(ptr %d, !17, !DIExpression(), !32)
  %add = add i64 %rem, 1, !dbg !33
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !33
  %ch = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %ch, align 8, !dbg !33
    #dbg_declare(ptr %ch, !18, !DIExpression(), !34)
  %buf28 = load i64, ptr %buf, align 8, !dbg !35, !tbaa !6
  %call29 = call i64 @fmt_scat(i64 %call, i64 %buf28), !dbg !35
  store i64 %call29, ptr %buf, align 8, !dbg !35, !tbaa !6
  %n30 = load i64, ptr %n, align 8, !dbg !36, !tbaa !6
  %div = sdiv i64 %n30, 10, !dbg !36
  store i64 %div, ptr %n, align 8, !dbg !36, !tbaa !6
  br label %while.cond, !dbg !36

while.end:                                        ; preds = %while.cond
  %val31 = load i64, ptr %val, align 8, !dbg !36, !tbaa !6
  %lt32 = icmp slt i64 %val31, 0, !dbg !36
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !36
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !36
  br i1 %cond34, label %then35, label %else36, !dbg !36

then35:                                           ; preds = %while.end
  %buf38 = load i64, ptr %buf, align 8, !dbg !37, !tbaa !6
  %call39 = call i64 @fmt_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %buf38), !dbg !37
  store i64 %call39, ptr %buf, align 8, !dbg !37, !tbaa !6
  br label %merge37, !dbg !37

else36:                                           ; preds = %while.end
  br label %merge37, !dbg !37

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !37
  %buf41 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !6
  ret i64 %buf41, !dbg !38
}

declare i64 @slice(i64, i64, i64)

define internal i64 @fmt_bool_to_str(i64 %0) !dbg !39 {
entry:
  %val = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %val, align 8, !dbg !38
  %val1 = load i64, ptr %val, align 8, !dbg !38, !tbaa !6
  %cond = trunc i64 %val1 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !41
}

define i64 @FormatMode.Display() {
entry:
  ret i64 0, !dbg !41
}

define i64 @FormatMode.Debug() {
entry:
  ret i64 1, !dbg !41
}

define i64 @FormatMode.Compact() {
entry:
  ret i64 2, !dbg !41
}

define i64 @format_mode_name(i64 %0) !dbg !42 {
entry:
  %mode = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %mode, align 8, !dbg !41
  %mode1 = load i64, ptr %mode, align 8, !dbg !41, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %mode1, 255, !dbg !41
  %match.cmp = icmp eq i64 %tag, 0, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !44

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !45

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !45
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !45

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !46

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !46
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !46

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !43
}

define internal i64 @format_mode_to_i64(i64 %0) !dbg !47 {
entry:
  %mode = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %mode, align 8, !dbg !44
  %mode1 = load i64, ptr %mode, align 8, !dbg !44, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !44
  store i64 0, ptr %match.res, align 8, !dbg !44
  %tag = and i64 %mode1, 255, !dbg !44
  %match.cmp = icmp eq i64 %tag, 0, !dbg !44
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !44

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !48
  ret i64 0, !dbg !49

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !50

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !50
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !50

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !51

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !51

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !48
}

define i64 @format_mode_eq(i64 %0, i64 %1) !dbg !52 {
entry:
  %a = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %a, align 8, !dbg !49
  %b = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %b, align 8, !dbg !49
  %a1 = load i64, ptr %a, align 8, !dbg !53, !tbaa !6
  %call = call i64 @format_mode_to_i64(i64 %a1), !dbg !53
  %b2 = load i64, ptr %b, align 8, !dbg !53, !tbaa !6
  %call3 = call i64 @format_mode_to_i64(i64 %b2), !dbg !53
  %eq = icmp eq i64 %call, %call3, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  ret i64 %eq.i64, !dbg !53
}

define i64 @StringBuilder.__field_get_buffer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %buffer = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %buffer, !dbg !53
}

define i64 @StringBuilder.__field_set_buffer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @StringBuilder.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  %count = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %count, !dbg !53
}

define i64 @StringBuilder.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @sb_new() !dbg !54 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !55
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 0, ptr %field1, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55
}

declare noalias ptr @malloc(i32)

define i64 @sb_write(i64 %0, i64 %1) !dbg !56 {
entry:
  %sb = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %sb, align 8, !dbg !55
  %s = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %s, align 8, !dbg !55
  %sb1 = load i64, ptr %sb, align 8, !dbg !57, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %buffer = load i64, ptr %field, align 8, !dbg !57
  %s2 = load i64, ptr %s, align 8, !dbg !57, !tbaa !6
  %call = call i64 @fmt_scat(i64 %buffer, i64 %s2), !dbg !57
  %sb3 = load i64, ptr %sb, align 8, !dbg !57, !tbaa !6
  %s.ptr4 = inttoptr i64 %sb3 to ptr, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !57
  store i64 %call, ptr %field5, align 8, !dbg !57
  %sb6 = load i64, ptr %sb, align 8, !dbg !58, !tbaa !6
  %s.ptr7 = inttoptr i64 %sb6 to ptr, !dbg !58
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !58
  %count = load i64, ptr %field8, align 8, !dbg !58
  %add = add i64 %count, 1, !dbg !58
  %sb9 = load i64, ptr %sb, align 8, !dbg !58, !tbaa !6
  %s.ptr10 = inttoptr i64 %sb9 to ptr, !dbg !58
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !58
  store i64 %add, ptr %field11, align 8, !dbg !58
  ret i64 %add, !dbg !58
}

define i64 @sb_write_i64(i64 %0, i64 %1) !dbg !59 {
entry:
  %sb = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %sb, align 8, !dbg !58
  %val = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %val, align 8, !dbg !58
  %sb1 = load i64, ptr %sb, align 8, !dbg !60, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %buffer = load i64, ptr %field, align 8, !dbg !60
  %val2 = load i64, ptr %val, align 8, !dbg !60, !tbaa !6
  %call = call i64 @fmt_i64_to_str(i64 %val2), !dbg !60
  %call3 = call i64 @fmt_scat(i64 %buffer, i64 %call), !dbg !60
  %sb4 = load i64, ptr %sb, align 8, !dbg !60, !tbaa !6
  %s.ptr5 = inttoptr i64 %sb4 to ptr, !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !60
  store i64 %call3, ptr %field6, align 8, !dbg !60
  %sb7 = load i64, ptr %sb, align 8, !dbg !61, !tbaa !6
  %s.ptr8 = inttoptr i64 %sb7 to ptr, !dbg !61
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !61
  %count = load i64, ptr %field9, align 8, !dbg !61
  %add = add i64 %count, 1, !dbg !61
  %sb10 = load i64, ptr %sb, align 8, !dbg !61, !tbaa !6
  %s.ptr11 = inttoptr i64 %sb10 to ptr, !dbg !61
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !61
  store i64 %add, ptr %field12, align 8, !dbg !61
  ret i64 %add, !dbg !61
}

define i64 @sb_write_bool(i64 %0, i64 %1) !dbg !62 {
entry:
  %sb = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %sb, align 8, !dbg !61
  %val = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %val, align 8, !dbg !61
  %sb1 = load i64, ptr %sb, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %buffer = load i64, ptr %field, align 8, !dbg !63
  %val2 = load i64, ptr %val, align 8, !dbg !63, !tbaa !6
  %call = call i64 @fmt_bool_to_str(i64 %val2), !dbg !63
  %call3 = call i64 @fmt_scat(i64 %buffer, i64 %call), !dbg !63
  %sb4 = load i64, ptr %sb, align 8, !dbg !63, !tbaa !6
  %s.ptr5 = inttoptr i64 %sb4 to ptr, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !63
  store i64 %call3, ptr %field6, align 8, !dbg !63
  %sb7 = load i64, ptr %sb, align 8, !dbg !64, !tbaa !6
  %s.ptr8 = inttoptr i64 %sb7 to ptr, !dbg !64
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !64
  %count = load i64, ptr %field9, align 8, !dbg !64
  %add = add i64 %count, 1, !dbg !64
  %sb10 = load i64, ptr %sb, align 8, !dbg !64, !tbaa !6
  %s.ptr11 = inttoptr i64 %sb10 to ptr, !dbg !64
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !64
  store i64 %add, ptr %field12, align 8, !dbg !64
  ret i64 %add, !dbg !64
}

define i64 @sb_len(i64 %0) !dbg !65 {
entry:
  %sb = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %sb, align 8, !dbg !64
  %sb1 = load i64, ptr %sb, align 8, !dbg !66, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %buffer = load i64, ptr %field, align 8, !dbg !66
  %call = call i64 @len(i64 %buffer), !dbg !66
  ret i64 %call, !dbg !66
}

declare i64 @len(i64)

define i64 @sb_write_count(i64 %0) !dbg !67 {
entry:
  %sb = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %sb, align 8, !dbg !66
  %sb1 = load i64, ptr %sb, align 8, !dbg !68, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %count = load i64, ptr %field, align 8, !dbg !68
  ret i64 %count, !dbg !68
}

define i64 @sb_to_string(i64 %0) !dbg !69 {
entry:
  %sb = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %sb, align 8, !dbg !68
  %sb1 = load i64, ptr %sb, align 8, !dbg !70, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %buffer = load i64, ptr %field, align 8, !dbg !70
  ret i64 %buffer, !dbg !70
}

define i64 @sb_reset(i64 %0) !dbg !71 {
entry:
  %sb = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %sb, align 8, !dbg !70
  %sb1 = load i64, ptr %sb, align 8, !dbg !72, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !72
  %sb2 = load i64, ptr %sb, align 8, !dbg !73, !tbaa !6
  %s.ptr3 = inttoptr i64 %sb2 to ptr, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !73
  store i64 0, ptr %field4, align 8, !dbg !73
  ret i64 0, !dbg !73
}

define i64 @sb_is_empty(i64 %0) !dbg !74 {
entry:
  %sb = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %sb, align 8, !dbg !73
  %sb1 = load i64, ptr %sb, align 8, !dbg !73, !tbaa !6
  %s.ptr = inttoptr i64 %sb1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !73
  %buffer = load i64, ptr %field, align 8, !dbg !73
  %streq = call i64 @str_eq(i64 %buffer, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !73
  %cond = trunc i64 %streq to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 1, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  ret i64 0, !dbg !76
}

declare i64 @str_eq(i64, i64)

define i64 @fmt_join2(i64 %0, i64 %1, i64 %2) !dbg !77 {
entry:
  %a = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %a, align 8, !dbg !76
  %sep = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %sep, align 8, !dbg !76
  %b = alloca i64, align 8, !dbg !76
  store i64 %2, ptr %b, align 8, !dbg !76
  %a1 = load i64, ptr %a, align 8, !dbg !78, !tbaa !6
  %sep2 = load i64, ptr %sep, align 8, !dbg !78, !tbaa !6
  %call = call i64 @fmt_scat(i64 %a1, i64 %sep2), !dbg !78
  %b3 = load i64, ptr %b, align 8, !dbg !78, !tbaa !6
  %call4 = call i64 @fmt_scat(i64 %call, i64 %b3), !dbg !78
  ret i64 %call4, !dbg !78
}

define i64 @fmt_wrap(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %prefix = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %prefix, align 8, !dbg !78
  %content = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %content, align 8, !dbg !78
  %suffix = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %suffix, align 8, !dbg !78
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !80, !tbaa !6
  %content2 = load i64, ptr %content, align 8, !dbg !80, !tbaa !6
  %call = call i64 @fmt_scat(i64 %prefix1, i64 %content2), !dbg !80
  %suffix3 = load i64, ptr %suffix, align 8, !dbg !80, !tbaa !6
  %call4 = call i64 @fmt_scat(i64 %call, i64 %suffix3), !dbg !80
  ret i64 %call4, !dbg !80
}

define i64 @fmt_int(i64 %0) !dbg !81 {
entry:
  %val = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %val, align 8, !dbg !80
  %val1 = load i64, ptr %val, align 8, !dbg !82, !tbaa !6
  %call = call i64 @fmt_i64_to_str(i64 %val1), !dbg !82
  ret i64 %call, !dbg !82
}

define i64 @fmt_bool(i64 %0) !dbg !83 {
entry:
  %val = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %val, align 8, !dbg !82
  %val1 = load i64, ptr %val, align 8, !dbg !84, !tbaa !6
  %call = call i64 @fmt_bool_to_str(i64 %val1), !dbg !84
  ret i64 %call, !dbg !84
}

define i64 @fmt_kv(i64 %0, i64 %1) !dbg !85 {
entry:
  %key = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %key, align 8, !dbg !84
  %value = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %value, align 8, !dbg !84
  %key1 = load i64, ptr %key, align 8, !dbg !86, !tbaa !6
  %call = call i64 @fmt_scat(i64 %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !86
  %value2 = load i64, ptr %value, align 8, !dbg !86, !tbaa !6
  %call3 = call i64 @fmt_scat(i64 %call, i64 %value2), !dbg !86
  ret i64 %call3, !dbg !86
}

define i64 @fmt_kv_int(i64 %0, i64 %1) !dbg !87 {
entry:
  %key = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %key, align 8, !dbg !86
  %value = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %value, align 8, !dbg !86
  %key1 = load i64, ptr %key, align 8, !dbg !88, !tbaa !6
  %call = call i64 @fmt_scat(i64 %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !88
  %value2 = load i64, ptr %value, align 8, !dbg !88, !tbaa !6
  %call3 = call i64 @fmt_i64_to_str(i64 %value2), !dbg !88
  %call4 = call i64 @fmt_scat(i64 %call, i64 %call3), !dbg !88
  ret i64 %call4, !dbg !88
}

define i64 @fmt_kv_bool(i64 %0, i64 %1) !dbg !89 {
entry:
  %key = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %key, align 8, !dbg !88
  %value = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %value, align 8, !dbg !88
  %key1 = load i64, ptr %key, align 8, !dbg !90, !tbaa !6
  %call = call i64 @fmt_scat(i64 %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !90
  %value2 = load i64, ptr %value, align 8, !dbg !90, !tbaa !6
  %call3 = call i64 @fmt_bool_to_str(i64 %value2), !dbg !90
  %call4 = call i64 @fmt_scat(i64 %call, i64 %call3), !dbg !90
  ret i64 %call4, !dbg !90
}

define i64 @fmt_sprint(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !91 {
entry:
  %a = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %a, align 8, !dbg !90
  %b = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %b, align 8, !dbg !90
  %c = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %c, align 8, !dbg !90
  %d = alloca i64, align 8, !dbg !90
  store i64 %3, ptr %d, align 8, !dbg !90
  %result = alloca i64, align 8, !dbg !94
  %a1 = load i64, ptr %a, align 8, !dbg !94, !tbaa !6
  store i64 %a1, ptr %result, align 8, !dbg !94, !tbaa !6
    #dbg_declare(ptr %result, !93, !DIExpression(), !95)
  %b2 = load i64, ptr %b, align 8, !dbg !94, !tbaa !6
  %streq = call i64 @str_eq(i64 %b2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !94
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !94
  %strne = zext i1 %strne.cmp to i64, !dbg !94
  %cond = trunc i64 %strne to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !96, !tbaa !6
  %call = call i64 @fmt_scat(i64 %result3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !96
  store i64 %call, ptr %result, align 8, !dbg !96, !tbaa !6
  %result4 = load i64, ptr %result, align 8, !dbg !97, !tbaa !6
  %b5 = load i64, ptr %b, align 8, !dbg !97, !tbaa !6
  %call6 = call i64 @fmt_scat(i64 %result4, i64 %b5), !dbg !97
  store i64 %call6, ptr %result, align 8, !dbg !97, !tbaa !6
  br label %merge, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !97
  %c7 = load i64, ptr %c, align 8, !dbg !97, !tbaa !6
  %streq8 = call i64 @str_eq(i64 %c7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !97
  %strne.cmp9 = icmp eq i64 %streq8, 0, !dbg !97
  %strne10 = zext i1 %strne.cmp9 to i64, !dbg !97
  %cond11 = trunc i64 %strne10 to i1, !dbg !97
  br i1 %cond11, label %then12, label %else13, !dbg !97

then12:                                           ; preds = %merge
  %result15 = load i64, ptr %result, align 8, !dbg !98, !tbaa !6
  %call16 = call i64 @fmt_scat(i64 %result15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !98
  store i64 %call16, ptr %result, align 8, !dbg !98, !tbaa !6
  %result17 = load i64, ptr %result, align 8, !dbg !99, !tbaa !6
  %c18 = load i64, ptr %c, align 8, !dbg !99, !tbaa !6
  %call19 = call i64 @fmt_scat(i64 %result17, i64 %c18), !dbg !99
  store i64 %call19, ptr %result, align 8, !dbg !99, !tbaa !6
  br label %merge14, !dbg !99

else13:                                           ; preds = %merge
  br label %merge14, !dbg !99

merge14:                                          ; preds = %else13, %then12
  %ifval20 = phi i64 [ %call19, %then12 ], [ 0, %else13 ], !dbg !99
  %d21 = load i64, ptr %d, align 8, !dbg !99, !tbaa !6
  %streq22 = call i64 @str_eq(i64 %d21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !99
  %strne.cmp23 = icmp eq i64 %streq22, 0, !dbg !99
  %strne24 = zext i1 %strne.cmp23 to i64, !dbg !99
  %cond25 = trunc i64 %strne24 to i1, !dbg !99
  br i1 %cond25, label %then26, label %else27, !dbg !99

then26:                                           ; preds = %merge14
  %result29 = load i64, ptr %result, align 8, !dbg !100, !tbaa !6
  %call30 = call i64 @fmt_scat(i64 %result29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !100
  store i64 %call30, ptr %result, align 8, !dbg !100, !tbaa !6
  %result31 = load i64, ptr %result, align 8, !dbg !101, !tbaa !6
  %d32 = load i64, ptr %d, align 8, !dbg !101, !tbaa !6
  %call33 = call i64 @fmt_scat(i64 %result31, i64 %d32), !dbg !101
  store i64 %call33, ptr %result, align 8, !dbg !101, !tbaa !6
  br label %merge28, !dbg !101

else27:                                           ; preds = %merge14
  br label %merge28, !dbg !101

merge28:                                          ; preds = %else27, %then26
  %ifval34 = phi i64 [ %call33, %then26 ], [ 0, %else27 ], !dbg !101
  %result35 = load i64, ptr %result, align 8, !dbg !102, !tbaa !6
  ret i64 %result35, !dbg !102
}

define i64 @fmt_sprint2(i64 %0, i64 %1) !dbg !103 {
entry:
  %a = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %a, align 8, !dbg !102
  %b = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %b, align 8, !dbg !102
  %a1 = load i64, ptr %a, align 8, !dbg !104, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !104, !tbaa !6
  %call = call i64 @fmt_sprint(i64 %a1, i64 %b2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !104
  ret i64 %call, !dbg !104
}

define i64 @fmt_sprint3(i64 %0, i64 %1, i64 %2) !dbg !105 {
entry:
  %a = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %a, align 8, !dbg !104
  %b = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %b, align 8, !dbg !104
  %c = alloca i64, align 8, !dbg !104
  store i64 %2, ptr %c, align 8, !dbg !104
  %a1 = load i64, ptr %a, align 8, !dbg !106, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !106, !tbaa !6
  %c3 = load i64, ptr %c, align 8, !dbg !106, !tbaa !6
  %call = call i64 @fmt_sprint(i64 %a1, i64 %b2, i64 %c3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !106
  ret i64 %call, !dbg !106
}

define i64 @fmt_repeat(i64 %0, i64 %1) !dbg !107 {
entry:
  %s = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %s, align 8, !dbg !106
  %n = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %n, align 8, !dbg !106
  %n1 = load i64, ptr %n, align 8, !dbg !106, !tbaa !6
  %le = icmp sle i64 %n1, 0, !dbg !106
  %le.i64 = zext i1 %le to i64, !dbg !106
  %cond = trunc i64 %le.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !112, !tbaa !6
    #dbg_declare(ptr %result, !109, !DIExpression(), !113)
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114, !tbaa !6
    #dbg_declare(ptr %i, !110, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %while.body, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !116, !tbaa !6
  %n3 = load i64, ptr %n, align 8, !dbg !116, !tbaa !6
  %lt = icmp slt i64 %i2, %n3, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond4, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %result5 = load i64, ptr %result, align 8, !dbg !117, !tbaa !6
  %s6 = load i64, ptr %s, align 8, !dbg !117, !tbaa !6
  %call = call i64 @fmt_scat(i64 %result5, i64 %s6), !dbg !117
  store i64 %call, ptr %result, align 8, !dbg !117, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !118, !tbaa !6
  %add = add i64 %i7, 1, !dbg !118
  store i64 %add, ptr %i, align 8, !dbg !118, !tbaa !6
  br label %while.cond, !dbg !118

while.end:                                        ; preds = %while.cond
  %result8 = load i64, ptr %result, align 8, !dbg !119, !tbaa !6
  ret i64 %result8, !dbg !119
}

define i64 @fmt_pad_right(i64 %0, i64 %1) !dbg !120 {
entry:
  %s = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %s, align 8, !dbg !119
  %min_width = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %min_width, align 8, !dbg !119
  %s1 = load i64, ptr %s, align 8, !dbg !124, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !124
  %slen = alloca i64, align 8, !dbg !124
  store i64 %call, ptr %slen, align 8, !dbg !124
    #dbg_declare(ptr %slen, !122, !DIExpression(), !125)
  %min_width2 = load i64, ptr %min_width, align 8, !dbg !124, !tbaa !6
  %ge = icmp sge i64 %call, %min_width2, !dbg !124
  %ge.i64 = zext i1 %ge to i64, !dbg !124
  %cond = trunc i64 %ge.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  %s3 = load i64, ptr %s, align 8, !dbg !126, !tbaa !6
  ret i64 %s3, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %min_width4 = load i64, ptr %min_width, align 8, !dbg !127, !tbaa !6
  %sub = sub i64 %min_width4, %call, !dbg !127
  %padding = alloca i64, align 8, !dbg !127
  store i64 %sub, ptr %padding, align 8, !dbg !127
    #dbg_declare(ptr %padding, !123, !DIExpression(), !128)
  %s5 = load i64, ptr %s, align 8, !dbg !129, !tbaa !6
  %call6 = call i64 @fmt_repeat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %sub), !dbg !129
  %call7 = call i64 @fmt_scat(i64 %s5, i64 %call6), !dbg !129
  ret i64 %call7, !dbg !129
}

define i64 @fmt_pad_left(i64 %0, i64 %1) !dbg !130 {
entry:
  %s = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %s, align 8, !dbg !129
  %min_width = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %min_width, align 8, !dbg !129
  %s1 = load i64, ptr %s, align 8, !dbg !134, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !134
  %slen = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %slen, align 8, !dbg !134
    #dbg_declare(ptr %slen, !132, !DIExpression(), !135)
  %min_width2 = load i64, ptr %min_width, align 8, !dbg !134, !tbaa !6
  %ge = icmp sge i64 %call, %min_width2, !dbg !134
  %ge.i64 = zext i1 %ge to i64, !dbg !134
  %cond = trunc i64 %ge.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %s3 = load i64, ptr %s, align 8, !dbg !136, !tbaa !6
  ret i64 %s3, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %min_width4 = load i64, ptr %min_width, align 8, !dbg !137, !tbaa !6
  %sub = sub i64 %min_width4, %call, !dbg !137
  %padding = alloca i64, align 8, !dbg !137
  store i64 %sub, ptr %padding, align 8, !dbg !137
    #dbg_declare(ptr %padding, !133, !DIExpression(), !138)
  %call5 = call i64 @fmt_repeat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %sub), !dbg !139
  %s6 = load i64, ptr %s, align 8, !dbg !139, !tbaa !6
  %call7 = call i64 @fmt_scat(i64 %call5, i64 %s6), !dbg !139
  ret i64 %call7, !dbg !139
}

define i64 @fmt_debug_string(i64 %0) !dbg !140 {
entry:
  %s = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %s, align 8, !dbg !139
  %s1 = load i64, ptr %s, align 8, !dbg !141, !tbaa !6
  %call = call i64 @fmt_wrap(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %s1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !141
  ret i64 %call, !dbg !141
}

define i64 @fmt_debug_int(i64 %0) !dbg !142 {
entry:
  %val = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %val, align 8, !dbg !141
  %val1 = load i64, ptr %val, align 8, !dbg !143, !tbaa !6
  %call = call i64 @fmt_i64_to_str(i64 %val1), !dbg !143
  ret i64 %call, !dbg !143
}

define i64 @fmt_debug_bool(i64 %0) !dbg !144 {
entry:
  %val = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %val, align 8, !dbg !143
  %val1 = load i64, ptr %val, align 8, !dbg !145, !tbaa !6
  %call = call i64 @fmt_bool_to_str(i64 %val1), !dbg !145
  ret i64 %call, !dbg !145
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/fmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fmt_scat", linkageName: "fmt_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 14, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "fmt_i64_to_str", linkageName: "fmt_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18}
!12 = !DILocalVariable(name: "negated", scope: !10, file: !1, line: 22, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 27, type: !13)
!15 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 29, type: !13)
!16 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 30, type: !13)
!17 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 32, type: !13)
!18 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 33, type: !13)
!19 = !DILocation(line: 18, column: 19, scope: !10)
!20 = !DILocation(line: 22, column: 9, scope: !10)
!21 = !DILocation(line: 22, scope: !10)
!22 = !DILocation(line: 24, column: 13, scope: !10)
!23 = !DILocation(line: 27, column: 5, scope: !10)
!24 = !DILocation(line: 27, scope: !10)
!25 = !DILocation(line: 28, column: 18, scope: !10)
!26 = !DILocation(line: 29, column: 5, scope: !10)
!27 = !DILocation(line: 29, scope: !10)
!28 = !DILocation(line: 30, column: 5, scope: !10)
!29 = !DILocation(line: 30, scope: !10)
!30 = !DILocation(line: 31, column: 5, scope: !10)
!31 = !DILocation(line: 32, column: 9, scope: !10)
!32 = !DILocation(line: 32, scope: !10)
!33 = !DILocation(line: 33, column: 9, scope: !10)
!34 = !DILocation(line: 33, scope: !10)
!35 = !DILocation(line: 34, column: 13, scope: !10)
!36 = !DILocation(line: 35, column: 11, scope: !10)
!37 = !DILocation(line: 37, column: 22, scope: !10)
!38 = !DILocation(line: 38, column: 5, scope: !10)
!39 = distinct !DISubprogram(name: "fmt_bool_to_str", linkageName: "fmt_bool_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 42, column: 14, scope: !39)
!41 = !DILocation(line: 43, column: 5, scope: !39)
!42 = distinct !DISubprogram(name: "format_mode_name", linkageName: "format_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 61, column: 33, scope: !42)
!44 = !DILocation(line: 63, column: 5, scope: !42)
!45 = !DILocation(line: 59, column: 33, scope: !42)
!46 = !DILocation(line: 60, column: 31, scope: !42)
!47 = distinct !DISubprogram(name: "format_mode_to_i64", linkageName: "format_mode_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 71, column: 33, scope: !47)
!49 = !DILocation(line: 73, column: 5, scope: !47)
!50 = !DILocation(line: 69, column: 33, scope: !47)
!51 = !DILocation(line: 70, column: 31, scope: !47)
!52 = distinct !DISubprogram(name: "format_mode_eq", linkageName: "format_mode_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 78, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "sb_new", linkageName: "sb_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 96, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "sb_write", linkageName: "sb_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 104, column: 15, scope: !56)
!58 = !DILocation(line: 105, column: 14, scope: !56)
!59 = distinct !DISubprogram(name: "sb_write_i64", linkageName: "sb_write_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 110, column: 15, scope: !59)
!61 = !DILocation(line: 111, column: 14, scope: !59)
!62 = distinct !DISubprogram(name: "sb_write_bool", linkageName: "sb_write_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 116, column: 15, scope: !62)
!64 = !DILocation(line: 117, column: 14, scope: !62)
!65 = distinct !DISubprogram(name: "sb_len", linkageName: "sb_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 122, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "sb_write_count", linkageName: "sb_write_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 127, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "sb_to_string", linkageName: "sb_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 132, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "sb_reset", linkageName: "sb_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 137, column: 15, scope: !71)
!73 = !DILocation(line: 138, column: 14, scope: !71)
!74 = distinct !DISubprogram(name: "sb_is_empty", linkageName: "sb_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 143, column: 26, scope: !74)
!76 = !DILocation(line: 144, column: 5, scope: !74)
!77 = distinct !DISubprogram(name: "fmt_join2", linkageName: "fmt_join2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 153, column: 5, scope: !77)
!79 = distinct !DISubprogram(name: "fmt_wrap", linkageName: "fmt_wrap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 158, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "fmt_int", linkageName: "fmt_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 163, column: 5, scope: !81)
!83 = distinct !DISubprogram(name: "fmt_bool", linkageName: "fmt_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 168, column: 5, scope: !83)
!85 = distinct !DISubprogram(name: "fmt_kv", linkageName: "fmt_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 173, column: 5, scope: !85)
!87 = distinct !DISubprogram(name: "fmt_kv_int", linkageName: "fmt_kv_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 178, column: 5, scope: !87)
!89 = distinct !DISubprogram(name: "fmt_kv_bool", linkageName: "fmt_kv_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 183, column: 5, scope: !89)
!91 = distinct !DISubprogram(name: "fmt_sprint", linkageName: "fmt_sprint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93}
!93 = !DILocalVariable(name: "result", scope: !91, file: !1, line: 189, type: !13)
!94 = !DILocation(line: 189, column: 5, scope: !91)
!95 = !DILocation(line: 189, scope: !91)
!96 = !DILocation(line: 191, column: 16, scope: !91)
!97 = !DILocation(line: 192, column: 16, scope: !91)
!98 = !DILocation(line: 195, column: 16, scope: !91)
!99 = !DILocation(line: 196, column: 16, scope: !91)
!100 = !DILocation(line: 199, column: 16, scope: !91)
!101 = !DILocation(line: 200, column: 16, scope: !91)
!102 = !DILocation(line: 202, column: 5, scope: !91)
!103 = distinct !DISubprogram(name: "fmt_sprint2", linkageName: "fmt_sprint2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 207, column: 5, scope: !103)
!105 = distinct !DISubprogram(name: "fmt_sprint3", linkageName: "fmt_sprint3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 212, column: 5, scope: !105)
!107 = distinct !DISubprogram(name: "fmt_repeat", linkageName: "fmt_repeat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "result", scope: !107, file: !1, line: 218, type: !13)
!110 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 219, type: !13)
!111 = !DILocation(line: 217, column: 17, scope: !107)
!112 = !DILocation(line: 218, column: 5, scope: !107)
!113 = !DILocation(line: 218, scope: !107)
!114 = !DILocation(line: 219, column: 5, scope: !107)
!115 = !DILocation(line: 219, scope: !107)
!116 = !DILocation(line: 220, column: 5, scope: !107)
!117 = !DILocation(line: 221, column: 16, scope: !107)
!118 = !DILocation(line: 222, column: 11, scope: !107)
!119 = !DILocation(line: 224, column: 5, scope: !107)
!120 = distinct !DISubprogram(name: "fmt_pad_right", linkageName: "fmt_pad_right", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "slen", scope: !120, file: !1, line: 229, type: !13)
!123 = !DILocalVariable(name: "padding", scope: !120, file: !1, line: 231, type: !13)
!124 = !DILocation(line: 229, column: 5, scope: !120)
!125 = !DILocation(line: 229, scope: !120)
!126 = !DILocation(line: 230, column: 28, scope: !120)
!127 = !DILocation(line: 231, column: 5, scope: !120)
!128 = !DILocation(line: 231, scope: !120)
!129 = !DILocation(line: 232, column: 5, scope: !120)
!130 = distinct !DISubprogram(name: "fmt_pad_left", linkageName: "fmt_pad_left", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "slen", scope: !130, file: !1, line: 237, type: !13)
!133 = !DILocalVariable(name: "padding", scope: !130, file: !1, line: 239, type: !13)
!134 = !DILocation(line: 237, column: 5, scope: !130)
!135 = !DILocation(line: 237, scope: !130)
!136 = !DILocation(line: 238, column: 28, scope: !130)
!137 = !DILocation(line: 239, column: 5, scope: !130)
!138 = !DILocation(line: 239, scope: !130)
!139 = !DILocation(line: 240, column: 5, scope: !130)
!140 = distinct !DISubprogram(name: "fmt_debug_string", linkageName: "fmt_debug_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 249, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "fmt_debug_int", linkageName: "fmt_debug_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 254, column: 5, scope: !142)
!144 = distinct !DISubprogram(name: "fmt_debug_bool", linkageName: "fmt_debug_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 259, column: 5, scope: !144)

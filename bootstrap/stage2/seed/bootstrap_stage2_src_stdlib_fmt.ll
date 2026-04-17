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

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @fmt_scat(ptr %0, ptr %1) !dbg !2 {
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
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @fmt_i64_to_str(i64 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !15
  %lt = icmp slt i64 %val2, 0, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond3, label %then4, label %else5, !dbg !15

then4:                                            ; preds = %merge
  %val7 = load i64, ptr %val, align 8, !dbg !16
  %sub = sub i64 0, %val7, !dbg !16
  %negated = alloca i64, align 8, !dbg !16
  store i64 %sub, ptr %negated, align 8, !dbg !16
    #dbg_declare(ptr %negated, !8, !DIExpression(), !17)
  %lt8 = icmp slt i64 %sub, 0, !dbg !16
  %lt.i649 = zext i1 %lt8 to i64, !dbg !16
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !16
  br i1 %cond10, label %then11, label %else12, !dbg !16

else5:                                            ; preds = %merge
  br label %merge6, !dbg !18

merge6:                                           ; preds = %else5, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else5 ], !dbg !18
  %n = alloca i64, align 8, !dbg !19
  %val14 = load i64, ptr %val, align 8, !dbg !19
  store i64 %val14, ptr %n, align 8, !dbg !19
    #dbg_declare(ptr %n, !10, !DIExpression(), !20)
  %n15 = load i64, ptr %n, align 8, !dbg !19
  %lt16 = icmp slt i64 %n15, 0, !dbg !19
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !19
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !19
  br i1 %cond18, label %then19, label %else20, !dbg !19

then11:                                           ; preds = %then4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !18

else12:                                           ; preds = %then4
  br label %merge13, !dbg !18

merge13:                                          ; preds = %else12
  br label %merge6, !dbg !18

then19:                                           ; preds = %merge6
  %n22 = load i64, ptr %n, align 8, !dbg !21
  %sub23 = sub i64 0, %n22, !dbg !21
  store i64 %sub23, ptr %n, align 8, !dbg !21
  br label %merge21, !dbg !21

else20:                                           ; preds = %merge6
  br label %merge21, !dbg !21

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %sub23, %then19 ], [ 0, %else20 ], !dbg !21
  %digits = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !22
    #dbg_declare(ptr %digits, !11, !DIExpression(), !23)
  %buf = alloca ptr, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !24
    #dbg_declare(ptr %buf, !12, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %merge21
  %n25 = load i64, ptr %n, align 8, !dbg !26
  %gt = icmp sgt i64 %n25, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond26 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond26, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %n27 = load i64, ptr %n, align 8, !dbg !27
  %rem = srem i64 %n27, 10, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %rem, ptr %d, align 8, !dbg !27
    #dbg_declare(ptr %d, !13, !DIExpression(), !28)
  %add = add i64 %rem, 1, !dbg !29
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !29
  %r.nat = ptrtoint ptr %call to i64, !dbg !29
  %ch = alloca i64, align 8, !dbg !29
  store i64 %r.nat, ptr %ch, align 8, !dbg !29
    #dbg_declare(ptr %ch, !14, !DIExpression(), !30)
  %buf28 = load ptr, ptr %buf, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %buf28 to i64, !dbg !31
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !31
  %a.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %call30 = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr29), !dbg !31
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !31
  store i64 %r.nat31, ptr %buf, align 8, !dbg !31
  %n32 = load i64, ptr %n, align 8, !dbg !32
  %div = sdiv i64 %n32, 10, !dbg !32
  store i64 %div, ptr %n, align 8, !dbg !32
  br label %while.cond, !dbg !32

while.end:                                        ; preds = %while.cond
  %val33 = load i64, ptr %val, align 8, !dbg !32
  %lt34 = icmp slt i64 %val33, 0, !dbg !32
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !32
  %cond36 = trunc i64 %lt.i6435 to i1, !dbg !32
  br i1 %cond36, label %then37, label %else38, !dbg !32

then37:                                           ; preds = %while.end
  %buf40 = load ptr, ptr %buf, align 8, !dbg !33
  %v.i6441 = ptrtoint ptr %buf40 to i64, !dbg !33
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !33
  %call43 = call ptr @fmt_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr42), !dbg !33
  %r.nat44 = ptrtoint ptr %call43 to i64, !dbg !33
  store i64 %r.nat44, ptr %buf, align 8, !dbg !33
  br label %merge39, !dbg !33

else38:                                           ; preds = %while.end
  br label %merge39, !dbg !33

merge39:                                          ; preds = %else38, %then37
  %ifval45 = phi i64 [ %r.nat44, %then37 ], [ 0, %else38 ], !dbg !33
  %buf46 = load ptr, ptr %buf, align 8, !dbg !34
  %v.i6447 = ptrtoint ptr %buf46 to i64, !dbg !34
  %ret.ptr = inttoptr i64 %v.i6447 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare ptr @slice(ptr, i64, i64)

define internal ptr @fmt_bool_to_str(i1 %0) !dbg !35 {
entry:
  %val = alloca i64, align 8, !dbg !34
  %p.nat = zext i1 %0 to i64, !dbg !34
  store i64 %p.nat, ptr %val, align 8, !dbg !34
  %val1 = load i64, ptr %val, align 8, !dbg !34
  %cond = trunc i64 %val1 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !37
}

define i64 @FormatMode.Display() {
entry:
  ret i64 0, !dbg !37
}

define i64 @FormatMode.Debug() {
entry:
  ret i64 1, !dbg !37
}

define i64 @FormatMode.Compact() {
entry:
  ret i64 2, !dbg !37
}

define ptr @format_mode_name(i64 %0) !dbg !38 {
entry:
  %mode = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %mode, align 8, !dbg !37
  %mode1 = load i64, ptr %mode, align 8, !dbg !37
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %mode1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !40

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !41
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !41

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !42
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !42

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !39
}

define internal i64 @format_mode_to_i64(i64 %0) !dbg !43 {
entry:
  %mode = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %mode, align 8, !dbg !40
  %mode1 = load i64, ptr %mode, align 8, !dbg !40
  %match.res = alloca i64, align 8, !dbg !40
  store i64 0, ptr %match.res, align 8, !dbg !40
  %tag = and i64 %mode1, 255, !dbg !40
  %match.cmp = icmp eq i64 %tag, 0, !dbg !40
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !40

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !44
  ret i64 0, !dbg !45

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !46

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !46
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !46

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !47

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !47
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !47

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !44
}

define i1 @format_mode_eq(i64 %0, i64 %1) !dbg !48 {
entry:
  %a = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %a, align 8, !dbg !45
  %b = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %b, align 8, !dbg !45
  %a1 = load i64, ptr %a, align 8, !dbg !49
  %a.ptr = inttoptr i64 %a1 to ptr, !dbg !49
  %call = call i64 @format_mode_to_i64(ptr %a.ptr), !dbg !49
  %b2 = load i64, ptr %b, align 8, !dbg !49
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !49
  %call4 = call i64 @format_mode_to_i64(ptr %a.ptr3), !dbg !49
  %eq = icmp eq i64 %call, %call4, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !49
  ret i1 %r.i1, !dbg !49
}

define i64 @StringBuilder.__field_get_buffer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !49
  %buffer = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %buffer, !dbg !49
}

define i64 @StringBuilder.__field_set_buffer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @StringBuilder.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !49
  %count = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %count, !dbg !49
}

define i64 @StringBuilder.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define ptr @sb_new() !dbg !50 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 0, ptr %field1, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

declare noalias ptr @malloc(i32)

define void @sb_write(ptr %0, ptr %1) !dbg !52 {
entry:
  %sb = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %sb, align 8, !dbg !51
  %s = alloca ptr, align 8, !dbg !51
  store ptr %1, ptr %s, align 8, !dbg !51
  %sb1 = load ptr, ptr %sb, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %buffer = load i64, ptr %field, align 8, !dbg !53
  %s2 = load ptr, ptr %s, align 8, !dbg !53
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !53
  %a.ptr = inttoptr i64 %buffer to ptr, !dbg !53
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !53
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr4), !dbg !53
  %r.nat = ptrtoint ptr %call to i64, !dbg !53
  %sb5 = load ptr, ptr %sb, align 8, !dbg !53
  %v.i646 = ptrtoint ptr %sb5 to i64, !dbg !53
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !53
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !53
  store i64 %r.nat, ptr %field8, align 8, !dbg !53
  %sb9 = load ptr, ptr %sb, align 8, !dbg !54
  %v.i6410 = ptrtoint ptr %sb9 to i64, !dbg !54
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !54
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !54
  %count = load i64, ptr %field12, align 8, !dbg !54
  %add = add i64 %count, 1, !dbg !54
  %sb13 = load ptr, ptr %sb, align 8, !dbg !54
  %v.i6414 = ptrtoint ptr %sb13 to i64, !dbg !54
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !54
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !54
  store i64 %add, ptr %field16, align 8, !dbg !54
  ret void, !dbg !54
}

define void @sb_write_i64(ptr %0, i64 %1) !dbg !55 {
entry:
  %sb = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %sb, align 8, !dbg !54
  %val = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %val, align 8, !dbg !54
  %sb1 = load ptr, ptr %sb, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %buffer = load i64, ptr %field, align 8, !dbg !56
  %val2 = load i64, ptr %val, align 8, !dbg !56
  %call = call ptr @fmt_i64_to_str(i64 %val2), !dbg !56
  %r.nat = ptrtoint ptr %call to i64, !dbg !56
  %a.ptr = inttoptr i64 %buffer to ptr, !dbg !56
  %a.ptr3 = inttoptr i64 %r.nat to ptr, !dbg !56
  %call4 = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr3), !dbg !56
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !56
  %sb6 = load ptr, ptr %sb, align 8, !dbg !56
  %v.i647 = ptrtoint ptr %sb6 to i64, !dbg !56
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !56
  store i64 %r.nat5, ptr %field9, align 8, !dbg !56
  %sb10 = load ptr, ptr %sb, align 8, !dbg !57
  %v.i6411 = ptrtoint ptr %sb10 to i64, !dbg !57
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !57
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !57
  %count = load i64, ptr %field13, align 8, !dbg !57
  %add = add i64 %count, 1, !dbg !57
  %sb14 = load ptr, ptr %sb, align 8, !dbg !57
  %v.i6415 = ptrtoint ptr %sb14 to i64, !dbg !57
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !57
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !57
  store i64 %add, ptr %field17, align 8, !dbg !57
  ret void, !dbg !57
}

define void @sb_write_bool(ptr %0, i1 %1) !dbg !58 {
entry:
  %sb = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %sb, align 8, !dbg !57
  %val = alloca i64, align 8, !dbg !57
  %p.nat = zext i1 %1 to i64, !dbg !57
  store i64 %p.nat, ptr %val, align 8, !dbg !57
  %sb1 = load ptr, ptr %sb, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %buffer = load i64, ptr %field, align 8, !dbg !59
  %val2 = load i64, ptr %val, align 8, !dbg !59
  %a.i1 = trunc i64 %val2 to i1, !dbg !59
  %call = call ptr @fmt_bool_to_str(i1 %a.i1), !dbg !59
  %r.nat = ptrtoint ptr %call to i64, !dbg !59
  %a.ptr = inttoptr i64 %buffer to ptr, !dbg !59
  %a.ptr3 = inttoptr i64 %r.nat to ptr, !dbg !59
  %call4 = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr3), !dbg !59
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !59
  %sb6 = load ptr, ptr %sb, align 8, !dbg !59
  %v.i647 = ptrtoint ptr %sb6 to i64, !dbg !59
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !59
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !59
  store i64 %r.nat5, ptr %field9, align 8, !dbg !59
  %sb10 = load ptr, ptr %sb, align 8, !dbg !60
  %v.i6411 = ptrtoint ptr %sb10 to i64, !dbg !60
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !60
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !60
  %count = load i64, ptr %field13, align 8, !dbg !60
  %add = add i64 %count, 1, !dbg !60
  %sb14 = load ptr, ptr %sb, align 8, !dbg !60
  %v.i6415 = ptrtoint ptr %sb14 to i64, !dbg !60
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !60
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !60
  store i64 %add, ptr %field17, align 8, !dbg !60
  ret void, !dbg !60
}

define i64 @sb_len(ptr %0) !dbg !61 {
entry:
  %sb = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %sb, align 8, !dbg !60
  %sb1 = load ptr, ptr %sb, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !62
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %buffer = load i64, ptr %field, align 8, !dbg !62
  %call = call i64 @len(i64 %buffer), !dbg !62
  ret i64 %call, !dbg !62
}

declare i64 @len(ptr)

define i64 @sb_write_count(ptr %0) !dbg !63 {
entry:
  %sb = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %sb, align 8, !dbg !62
  %sb1 = load ptr, ptr %sb, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  %count = load i64, ptr %field, align 8, !dbg !64
  ret i64 %count, !dbg !64
}

define ptr @sb_to_string(ptr %0) !dbg !65 {
entry:
  %sb = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %sb, align 8, !dbg !64
  %sb1 = load ptr, ptr %sb, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !66
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %buffer = load i64, ptr %field, align 8, !dbg !66
  %ret.ptr = inttoptr i64 %buffer to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define void @sb_reset(ptr %0) !dbg !67 {
entry:
  %sb = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %sb, align 8, !dbg !66
  %sb1 = load ptr, ptr %sb, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !68
  %sb2 = load ptr, ptr %sb, align 8, !dbg !69
  %v.i643 = ptrtoint ptr %sb2 to i64, !dbg !69
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !69
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !69
  store i64 0, ptr %field5, align 8, !dbg !69
  ret void, !dbg !69
}

define i1 @sb_is_empty(ptr %0) !dbg !70 {
entry:
  %sb = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %sb, align 8, !dbg !69
  %sb1 = load ptr, ptr %sb, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %sb1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %buffer = load i64, ptr %field, align 8, !dbg !69
  %streq = call i64 @str_eq(i64 %buffer, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !69
  %cond = trunc i64 %streq to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i1 true, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  ret i1 false, !dbg !72
}

declare i64 @str_eq(ptr, ptr)

define ptr @fmt_join2(ptr %0, ptr %1, ptr %2) !dbg !73 {
entry:
  %a = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %a, align 8, !dbg !72
  %sep = alloca ptr, align 8, !dbg !72
  store ptr %1, ptr %sep, align 8, !dbg !72
  %b = alloca ptr, align 8, !dbg !72
  store ptr %2, ptr %b, align 8, !dbg !72
  %a1 = load ptr, ptr %a, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !74
  %sep2 = load ptr, ptr %sep, align 8, !dbg !74
  %v.i643 = ptrtoint ptr %sep2 to i64, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !74
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr4), !dbg !74
  %r.nat = ptrtoint ptr %call to i64, !dbg !74
  %b5 = load ptr, ptr %b, align 8, !dbg !74
  %v.i646 = ptrtoint ptr %b5 to i64, !dbg !74
  %a.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !74
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !74
  %call9 = call ptr @fmt_scat(ptr %a.ptr7, ptr %a.ptr8), !dbg !74
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !74
  %ret.ptr = inttoptr i64 %r.nat10 to ptr, !dbg !74
  ret ptr %ret.ptr, !dbg !74
}

define ptr @fmt_wrap(ptr %0, ptr %1, ptr %2) !dbg !75 {
entry:
  %prefix = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %prefix, align 8, !dbg !74
  %content = alloca ptr, align 8, !dbg !74
  store ptr %1, ptr %content, align 8, !dbg !74
  %suffix = alloca ptr, align 8, !dbg !74
  store ptr %2, ptr %suffix, align 8, !dbg !74
  %prefix1 = load ptr, ptr %prefix, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %prefix1 to i64, !dbg !76
  %content2 = load ptr, ptr %content, align 8, !dbg !76
  %v.i643 = ptrtoint ptr %content2 to i64, !dbg !76
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !76
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !76
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr4), !dbg !76
  %r.nat = ptrtoint ptr %call to i64, !dbg !76
  %suffix5 = load ptr, ptr %suffix, align 8, !dbg !76
  %v.i646 = ptrtoint ptr %suffix5 to i64, !dbg !76
  %a.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !76
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !76
  %call9 = call ptr @fmt_scat(ptr %a.ptr7, ptr %a.ptr8), !dbg !76
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !76
  %ret.ptr = inttoptr i64 %r.nat10 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76
}

define ptr @fmt_int(i64 %0) !dbg !77 {
entry:
  %val = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %val, align 8, !dbg !76
  %val1 = load i64, ptr %val, align 8, !dbg !78
  %call = call ptr @fmt_i64_to_str(i64 %val1), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78
}

define ptr @fmt_bool(i1 %0) !dbg !79 {
entry:
  %val = alloca i64, align 8, !dbg !78
  %p.nat = zext i1 %0 to i64, !dbg !78
  store i64 %p.nat, ptr %val, align 8, !dbg !78
  %val1 = load i64, ptr %val, align 8, !dbg !80
  %a.i1 = trunc i64 %val1 to i1, !dbg !80
  %call = call ptr @fmt_bool_to_str(i1 %a.i1), !dbg !80
  %r.nat = ptrtoint ptr %call to i64, !dbg !80
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define ptr @fmt_kv(ptr %0, ptr %1) !dbg !81 {
entry:
  %key = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %key, align 8, !dbg !80
  %value = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %value, align 8, !dbg !80
  %key1 = load ptr, ptr %key, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !82
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !82
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !82
  %r.nat = ptrtoint ptr %call to i64, !dbg !82
  %value2 = load ptr, ptr %value, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %value2 to i64, !dbg !82
  %a.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !82
  %a.ptr5 = inttoptr i64 %v.i643 to ptr, !dbg !82
  %call6 = call ptr @fmt_scat(ptr %a.ptr4, ptr %a.ptr5), !dbg !82
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !82
  %ret.ptr = inttoptr i64 %r.nat7 to ptr, !dbg !82
  ret ptr %ret.ptr, !dbg !82
}

define ptr @fmt_kv_int(ptr %0, i64 %1) !dbg !83 {
entry:
  %key = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %key, align 8, !dbg !82
  %value = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %value, align 8, !dbg !82
  %key1 = load ptr, ptr %key, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !84
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !84
  %r.nat = ptrtoint ptr %call to i64, !dbg !84
  %value2 = load i64, ptr %value, align 8, !dbg !84
  %call3 = call ptr @fmt_i64_to_str(i64 %value2), !dbg !84
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !84
  %a.ptr5 = inttoptr i64 %r.nat to ptr, !dbg !84
  %a.ptr6 = inttoptr i64 %r.nat4 to ptr, !dbg !84
  %call7 = call ptr @fmt_scat(ptr %a.ptr5, ptr %a.ptr6), !dbg !84
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !84
  %ret.ptr = inttoptr i64 %r.nat8 to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84
}

define ptr @fmt_kv_bool(ptr %0, i1 %1) !dbg !85 {
entry:
  %key = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %key, align 8, !dbg !84
  %value = alloca i64, align 8, !dbg !84
  %p.nat = zext i1 %1 to i64, !dbg !84
  store i64 %p.nat, ptr %value, align 8, !dbg !84
  %key1 = load ptr, ptr %key, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !86
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %r.nat = ptrtoint ptr %call to i64, !dbg !86
  %value2 = load i64, ptr %value, align 8, !dbg !86
  %a.i1 = trunc i64 %value2 to i1, !dbg !86
  %call3 = call ptr @fmt_bool_to_str(i1 %a.i1), !dbg !86
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !86
  %a.ptr5 = inttoptr i64 %r.nat to ptr, !dbg !86
  %a.ptr6 = inttoptr i64 %r.nat4 to ptr, !dbg !86
  %call7 = call ptr @fmt_scat(ptr %a.ptr5, ptr %a.ptr6), !dbg !86
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !86
  %ret.ptr = inttoptr i64 %r.nat8 to ptr, !dbg !86
  ret ptr %ret.ptr, !dbg !86
}

define ptr @fmt_sprint(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !87 {
entry:
  %a = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %a, align 8, !dbg !86
  %b = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %b, align 8, !dbg !86
  %c = alloca ptr, align 8, !dbg !86
  store ptr %2, ptr %c, align 8, !dbg !86
  %d = alloca ptr, align 8, !dbg !86
  store ptr %3, ptr %d, align 8, !dbg !86
  %result = alloca ptr, align 8, !dbg !90
  %a1 = load ptr, ptr %a, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !90
  store i64 %v.i64, ptr %result, align 8, !dbg !90
    #dbg_declare(ptr %result, !89, !DIExpression(), !91)
  %b2 = load ptr, ptr %b, align 8, !dbg !90
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !90
  %streq = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !90
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !90
  %strne = zext i1 %strne.cmp to i64, !dbg !90
  %cond = trunc i64 %strne to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %result4 = load ptr, ptr %result, align 8, !dbg !92
  %v.i645 = ptrtoint ptr %result4 to i64, !dbg !92
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !92
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %r.nat = ptrtoint ptr %call to i64, !dbg !92
  store i64 %r.nat, ptr %result, align 8, !dbg !92
  %result6 = load ptr, ptr %result, align 8, !dbg !93
  %v.i647 = ptrtoint ptr %result6 to i64, !dbg !93
  %b8 = load ptr, ptr %b, align 8, !dbg !93
  %v.i649 = ptrtoint ptr %b8 to i64, !dbg !93
  %a.ptr10 = inttoptr i64 %v.i647 to ptr, !dbg !93
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !93
  %call12 = call ptr @fmt_scat(ptr %a.ptr10, ptr %a.ptr11), !dbg !93
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !93
  store i64 %r.nat13, ptr %result, align 8, !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat13, %then ], [ 0, %else ], !dbg !93
  %c14 = load ptr, ptr %c, align 8, !dbg !93
  %v.i6415 = ptrtoint ptr %c14 to i64, !dbg !93
  %streq16 = call i64 @str_eq(i64 %v.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !93
  %strne.cmp17 = icmp eq i64 %streq16, 0, !dbg !93
  %strne18 = zext i1 %strne.cmp17 to i64, !dbg !93
  %cond19 = trunc i64 %strne18 to i1, !dbg !93
  br i1 %cond19, label %then20, label %else21, !dbg !93

then20:                                           ; preds = %merge
  %result23 = load ptr, ptr %result, align 8, !dbg !94
  %v.i6424 = ptrtoint ptr %result23 to i64, !dbg !94
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !94
  %call26 = call ptr @fmt_scat(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !94
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !94
  store i64 %r.nat27, ptr %result, align 8, !dbg !94
  %result28 = load ptr, ptr %result, align 8, !dbg !95
  %v.i6429 = ptrtoint ptr %result28 to i64, !dbg !95
  %c30 = load ptr, ptr %c, align 8, !dbg !95
  %v.i6431 = ptrtoint ptr %c30 to i64, !dbg !95
  %a.ptr32 = inttoptr i64 %v.i6429 to ptr, !dbg !95
  %a.ptr33 = inttoptr i64 %v.i6431 to ptr, !dbg !95
  %call34 = call ptr @fmt_scat(ptr %a.ptr32, ptr %a.ptr33), !dbg !95
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !95
  store i64 %r.nat35, ptr %result, align 8, !dbg !95
  br label %merge22, !dbg !95

else21:                                           ; preds = %merge
  br label %merge22, !dbg !95

merge22:                                          ; preds = %else21, %then20
  %ifval36 = phi i64 [ %r.nat35, %then20 ], [ 0, %else21 ], !dbg !95
  %d37 = load ptr, ptr %d, align 8, !dbg !95
  %v.i6438 = ptrtoint ptr %d37 to i64, !dbg !95
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !95
  %strne.cmp40 = icmp eq i64 %streq39, 0, !dbg !95
  %strne41 = zext i1 %strne.cmp40 to i64, !dbg !95
  %cond42 = trunc i64 %strne41 to i1, !dbg !95
  br i1 %cond42, label %then43, label %else44, !dbg !95

then43:                                           ; preds = %merge22
  %result46 = load ptr, ptr %result, align 8, !dbg !96
  %v.i6447 = ptrtoint ptr %result46 to i64, !dbg !96
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !96
  %call49 = call ptr @fmt_scat(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !96
  store i64 %r.nat50, ptr %result, align 8, !dbg !96
  %result51 = load ptr, ptr %result, align 8, !dbg !97
  %v.i6452 = ptrtoint ptr %result51 to i64, !dbg !97
  %d53 = load ptr, ptr %d, align 8, !dbg !97
  %v.i6454 = ptrtoint ptr %d53 to i64, !dbg !97
  %a.ptr55 = inttoptr i64 %v.i6452 to ptr, !dbg !97
  %a.ptr56 = inttoptr i64 %v.i6454 to ptr, !dbg !97
  %call57 = call ptr @fmt_scat(ptr %a.ptr55, ptr %a.ptr56), !dbg !97
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !97
  store i64 %r.nat58, ptr %result, align 8, !dbg !97
  br label %merge45, !dbg !97

else44:                                           ; preds = %merge22
  br label %merge45, !dbg !97

merge45:                                          ; preds = %else44, %then43
  %ifval59 = phi i64 [ %r.nat58, %then43 ], [ 0, %else44 ], !dbg !97
  %result60 = load ptr, ptr %result, align 8, !dbg !98
  %v.i6461 = ptrtoint ptr %result60 to i64, !dbg !98
  %ret.ptr = inttoptr i64 %v.i6461 to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98
}

define ptr @fmt_sprint2(ptr %0, ptr %1) !dbg !99 {
entry:
  %a = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %a, align 8, !dbg !98
  %b = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %b, align 8, !dbg !98
  %a1 = load ptr, ptr %a, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !100
  %b2 = load ptr, ptr %b, align 8, !dbg !100
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !100
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !100
  %call = call ptr @fmt_sprint(ptr %a.ptr, ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat = ptrtoint ptr %call to i64, !dbg !100
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !100
  ret ptr %ret.ptr, !dbg !100
}

define ptr @fmt_sprint3(ptr %0, ptr %1, ptr %2) !dbg !101 {
entry:
  %a = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %a, align 8, !dbg !100
  %b = alloca ptr, align 8, !dbg !100
  store ptr %1, ptr %b, align 8, !dbg !100
  %c = alloca ptr, align 8, !dbg !100
  store ptr %2, ptr %c, align 8, !dbg !100
  %a1 = load ptr, ptr %a, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !102
  %b2 = load ptr, ptr %b, align 8, !dbg !102
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !102
  %c4 = load ptr, ptr %c, align 8, !dbg !102
  %v.i645 = ptrtoint ptr %c4 to i64, !dbg !102
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !102
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !102
  %call = call ptr @fmt_sprint(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %r.nat = ptrtoint ptr %call to i64, !dbg !102
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102
}

define ptr @fmt_repeat(ptr %0, i64 %1) !dbg !103 {
entry:
  %s = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %s, align 8, !dbg !102
  %n = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %n, align 8, !dbg !102
  %n1 = load i64, ptr %n, align 8, !dbg !102
  %le = icmp sle i64 %n1, 0, !dbg !102
  %le.i64 = zext i1 %le to i64, !dbg !102
  %cond = trunc i64 %le.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !108
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !108
    #dbg_declare(ptr %result, !105, !DIExpression(), !109)
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110
    #dbg_declare(ptr %i, !106, !DIExpression(), !111)
  br label %while.cond, !dbg !112

while.cond:                                       ; preds = %while.body, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !112
  %n3 = load i64, ptr %n, align 8, !dbg !112
  %lt = icmp slt i64 %i2, %n3, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond4, label %while.body, label %while.end, !dbg !112

while.body:                                       ; preds = %while.cond
  %result5 = load ptr, ptr %result, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %result5 to i64, !dbg !113
  %s6 = load ptr, ptr %s, align 8, !dbg !113
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !113
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !113
  %call = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr8), !dbg !113
  %r.nat = ptrtoint ptr %call to i64, !dbg !113
  store i64 %r.nat, ptr %result, align 8, !dbg !113
  %i9 = load i64, ptr %i, align 8, !dbg !114
  %add = add i64 %i9, 1, !dbg !114
  store i64 %add, ptr %i, align 8, !dbg !114
  br label %while.cond, !dbg !114

while.end:                                        ; preds = %while.cond
  %result10 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !115
  %ret.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115
}

define ptr @fmt_pad_right(ptr %0, i64 %1) !dbg !116 {
entry:
  %s = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %s, align 8, !dbg !115
  %min_width = alloca i64, align 8, !dbg !115
  store i64 %1, ptr %min_width, align 8, !dbg !115
  %s1 = load ptr, ptr %s, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !120
  %call = call i64 @len(i64 %v.i64), !dbg !120
  %slen = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %slen, align 8, !dbg !120
    #dbg_declare(ptr %slen, !118, !DIExpression(), !121)
  %min_width2 = load i64, ptr %min_width, align 8, !dbg !120
  %ge = icmp sge i64 %call, %min_width2, !dbg !120
  %ge.i64 = zext i1 %ge to i64, !dbg !120
  %cond = trunc i64 %ge.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %s3 = load ptr, ptr %s, align 8, !dbg !122
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !122
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %min_width5 = load i64, ptr %min_width, align 8, !dbg !123
  %sub = sub i64 %min_width5, %call, !dbg !123
  %padding = alloca i64, align 8, !dbg !123
  store i64 %sub, ptr %padding, align 8, !dbg !123
    #dbg_declare(ptr %padding, !119, !DIExpression(), !124)
  %s6 = load ptr, ptr %s, align 8, !dbg !125
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !125
  %call8 = call ptr @fmt_repeat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i64 %sub), !dbg !125
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !125
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !125
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !125
  %call10 = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr9), !dbg !125
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !125
  %ret.ptr12 = inttoptr i64 %r.nat11 to ptr, !dbg !125
  ret ptr %ret.ptr12, !dbg !125
}

define ptr @fmt_pad_left(ptr %0, i64 %1) !dbg !126 {
entry:
  %s = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %s, align 8, !dbg !125
  %min_width = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %min_width, align 8, !dbg !125
  %s1 = load ptr, ptr %s, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !130
  %call = call i64 @len(i64 %v.i64), !dbg !130
  %slen = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %slen, align 8, !dbg !130
    #dbg_declare(ptr %slen, !128, !DIExpression(), !131)
  %min_width2 = load i64, ptr %min_width, align 8, !dbg !130
  %ge = icmp sge i64 %call, %min_width2, !dbg !130
  %ge.i64 = zext i1 %ge to i64, !dbg !130
  %cond = trunc i64 %ge.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  %s3 = load ptr, ptr %s, align 8, !dbg !132
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !132
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !132
  ret ptr %ret.ptr, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %min_width5 = load i64, ptr %min_width, align 8, !dbg !133
  %sub = sub i64 %min_width5, %call, !dbg !133
  %padding = alloca i64, align 8, !dbg !133
  store i64 %sub, ptr %padding, align 8, !dbg !133
    #dbg_declare(ptr %padding, !129, !DIExpression(), !134)
  %call6 = call ptr @fmt_repeat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i64 %sub), !dbg !135
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !135
  %s7 = load ptr, ptr %s, align 8, !dbg !135
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !135
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !135
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !135
  %call10 = call ptr @fmt_scat(ptr %a.ptr, ptr %a.ptr9), !dbg !135
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !135
  %ret.ptr12 = inttoptr i64 %r.nat11 to ptr, !dbg !135
  ret ptr %ret.ptr12, !dbg !135
}

define ptr @fmt_debug_string(ptr %0) !dbg !136 {
entry:
  %s = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %s, align 8, !dbg !135
  %s1 = load ptr, ptr %s, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !137
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %call = call ptr @fmt_wrap(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !137
  %r.nat = ptrtoint ptr %call to i64, !dbg !137
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !137
  ret ptr %ret.ptr, !dbg !137
}

define ptr @fmt_debug_int(i64 %0) !dbg !138 {
entry:
  %val = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %val, align 8, !dbg !137
  %val1 = load i64, ptr %val, align 8, !dbg !139
  %call = call ptr @fmt_i64_to_str(i64 %val1), !dbg !139
  %r.nat = ptrtoint ptr %call to i64, !dbg !139
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139
}

define ptr @fmt_debug_bool(i1 %0) !dbg !140 {
entry:
  %val = alloca i64, align 8, !dbg !139
  %p.nat = zext i1 %0 to i64, !dbg !139
  store i64 %p.nat, ptr %val, align 8, !dbg !139
  %val1 = load i64, ptr %val, align 8, !dbg !141
  %a.i1 = trunc i64 %val1 to i1, !dbg !141
  %call = call ptr @fmt_bool_to_str(i1 %a.i1), !dbg !141
  %r.nat = ptrtoint ptr %call to i64, !dbg !141
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/fmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fmt_scat", linkageName: "fmt_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 14, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "fmt_i64_to_str", linkageName: "fmt_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14}
!8 = !DILocalVariable(name: "negated", scope: !6, file: !1, line: 22, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 27, type: !9)
!11 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 29, type: !9)
!12 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 30, type: !9)
!13 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 32, type: !9)
!14 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 33, type: !9)
!15 = !DILocation(line: 18, column: 19, scope: !6)
!16 = !DILocation(line: 22, column: 9, scope: !6)
!17 = !DILocation(line: 22, scope: !6)
!18 = !DILocation(line: 24, column: 13, scope: !6)
!19 = !DILocation(line: 27, column: 5, scope: !6)
!20 = !DILocation(line: 27, scope: !6)
!21 = !DILocation(line: 28, column: 18, scope: !6)
!22 = !DILocation(line: 29, column: 5, scope: !6)
!23 = !DILocation(line: 29, scope: !6)
!24 = !DILocation(line: 30, column: 5, scope: !6)
!25 = !DILocation(line: 30, scope: !6)
!26 = !DILocation(line: 31, column: 5, scope: !6)
!27 = !DILocation(line: 32, column: 9, scope: !6)
!28 = !DILocation(line: 32, scope: !6)
!29 = !DILocation(line: 33, column: 9, scope: !6)
!30 = !DILocation(line: 33, scope: !6)
!31 = !DILocation(line: 34, column: 13, scope: !6)
!32 = !DILocation(line: 35, column: 11, scope: !6)
!33 = !DILocation(line: 37, column: 22, scope: !6)
!34 = !DILocation(line: 38, column: 5, scope: !6)
!35 = distinct !DISubprogram(name: "fmt_bool_to_str", linkageName: "fmt_bool_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 42, column: 14, scope: !35)
!37 = !DILocation(line: 43, column: 5, scope: !35)
!38 = distinct !DISubprogram(name: "format_mode_name", linkageName: "format_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 61, column: 33, scope: !38)
!40 = !DILocation(line: 63, column: 5, scope: !38)
!41 = !DILocation(line: 59, column: 33, scope: !38)
!42 = !DILocation(line: 60, column: 31, scope: !38)
!43 = distinct !DISubprogram(name: "format_mode_to_i64", linkageName: "format_mode_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 71, column: 33, scope: !43)
!45 = !DILocation(line: 73, column: 5, scope: !43)
!46 = !DILocation(line: 69, column: 33, scope: !43)
!47 = !DILocation(line: 70, column: 31, scope: !43)
!48 = distinct !DISubprogram(name: "format_mode_eq", linkageName: "format_mode_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 78, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "sb_new", linkageName: "sb_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 96, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "sb_write", linkageName: "sb_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 104, column: 15, scope: !52)
!54 = !DILocation(line: 105, column: 14, scope: !52)
!55 = distinct !DISubprogram(name: "sb_write_i64", linkageName: "sb_write_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 110, column: 15, scope: !55)
!57 = !DILocation(line: 111, column: 14, scope: !55)
!58 = distinct !DISubprogram(name: "sb_write_bool", linkageName: "sb_write_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 116, column: 15, scope: !58)
!60 = !DILocation(line: 117, column: 14, scope: !58)
!61 = distinct !DISubprogram(name: "sb_len", linkageName: "sb_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 122, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "sb_write_count", linkageName: "sb_write_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 127, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "sb_to_string", linkageName: "sb_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 132, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "sb_reset", linkageName: "sb_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 137, column: 15, scope: !67)
!69 = !DILocation(line: 138, column: 14, scope: !67)
!70 = distinct !DISubprogram(name: "sb_is_empty", linkageName: "sb_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 143, column: 26, scope: !70)
!72 = !DILocation(line: 144, column: 5, scope: !70)
!73 = distinct !DISubprogram(name: "fmt_join2", linkageName: "fmt_join2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 153, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "fmt_wrap", linkageName: "fmt_wrap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 158, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "fmt_int", linkageName: "fmt_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 163, column: 5, scope: !77)
!79 = distinct !DISubprogram(name: "fmt_bool", linkageName: "fmt_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 168, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "fmt_kv", linkageName: "fmt_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 173, column: 5, scope: !81)
!83 = distinct !DISubprogram(name: "fmt_kv_int", linkageName: "fmt_kv_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 178, column: 5, scope: !83)
!85 = distinct !DISubprogram(name: "fmt_kv_bool", linkageName: "fmt_kv_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 183, column: 5, scope: !85)
!87 = distinct !DISubprogram(name: "fmt_sprint", linkageName: "fmt_sprint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "result", scope: !87, file: !1, line: 189, type: !9)
!90 = !DILocation(line: 189, column: 5, scope: !87)
!91 = !DILocation(line: 189, scope: !87)
!92 = !DILocation(line: 191, column: 16, scope: !87)
!93 = !DILocation(line: 192, column: 16, scope: !87)
!94 = !DILocation(line: 195, column: 16, scope: !87)
!95 = !DILocation(line: 196, column: 16, scope: !87)
!96 = !DILocation(line: 199, column: 16, scope: !87)
!97 = !DILocation(line: 200, column: 16, scope: !87)
!98 = !DILocation(line: 202, column: 5, scope: !87)
!99 = distinct !DISubprogram(name: "fmt_sprint2", linkageName: "fmt_sprint2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 207, column: 5, scope: !99)
!101 = distinct !DISubprogram(name: "fmt_sprint3", linkageName: "fmt_sprint3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 212, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "fmt_repeat", linkageName: "fmt_repeat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106}
!105 = !DILocalVariable(name: "result", scope: !103, file: !1, line: 218, type: !9)
!106 = !DILocalVariable(name: "i", scope: !103, file: !1, line: 219, type: !9)
!107 = !DILocation(line: 217, column: 17, scope: !103)
!108 = !DILocation(line: 218, column: 5, scope: !103)
!109 = !DILocation(line: 218, scope: !103)
!110 = !DILocation(line: 219, column: 5, scope: !103)
!111 = !DILocation(line: 219, scope: !103)
!112 = !DILocation(line: 220, column: 5, scope: !103)
!113 = !DILocation(line: 221, column: 16, scope: !103)
!114 = !DILocation(line: 222, column: 11, scope: !103)
!115 = !DILocation(line: 224, column: 5, scope: !103)
!116 = distinct !DISubprogram(name: "fmt_pad_right", linkageName: "fmt_pad_right", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "slen", scope: !116, file: !1, line: 229, type: !9)
!119 = !DILocalVariable(name: "padding", scope: !116, file: !1, line: 231, type: !9)
!120 = !DILocation(line: 229, column: 5, scope: !116)
!121 = !DILocation(line: 229, scope: !116)
!122 = !DILocation(line: 230, column: 28, scope: !116)
!123 = !DILocation(line: 231, column: 5, scope: !116)
!124 = !DILocation(line: 231, scope: !116)
!125 = !DILocation(line: 232, column: 5, scope: !116)
!126 = distinct !DISubprogram(name: "fmt_pad_left", linkageName: "fmt_pad_left", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129}
!128 = !DILocalVariable(name: "slen", scope: !126, file: !1, line: 237, type: !9)
!129 = !DILocalVariable(name: "padding", scope: !126, file: !1, line: 239, type: !9)
!130 = !DILocation(line: 237, column: 5, scope: !126)
!131 = !DILocation(line: 237, scope: !126)
!132 = !DILocation(line: 238, column: 28, scope: !126)
!133 = !DILocation(line: 239, column: 5, scope: !126)
!134 = !DILocation(line: 239, scope: !126)
!135 = !DILocation(line: 240, column: 5, scope: !126)
!136 = distinct !DISubprogram(name: "fmt_debug_string", linkageName: "fmt_debug_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 249, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "fmt_debug_int", linkageName: "fmt_debug_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 254, column: 5, scope: !138)
!140 = distinct !DISubprogram(name: "fmt_debug_bool", linkageName: "fmt_debug_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 259, column: 5, scope: !140)

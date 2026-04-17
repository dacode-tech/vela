; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/common.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/common.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.1 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"[]\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>

declare void @println(ptr)

define ptr @json_dq_char() !dbg !2 {
entry:
  %qr = alloca i64, align 8, !dbg !8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !8
    #dbg_declare(ptr %qr, !6, !DIExpression(), !9)
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !10
  %r.nat = ptrtoint ptr %call to i64, !dbg !10
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare ptr @slice(ptr, i64, i64)

define ptr @json_bs_char() !dbg !11 {
entry:
  %tbl = alloca i64, align 8, !dbg !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %tbl, align 8, !dbg !14
    #dbg_declare(ptr %tbl, !13, !DIExpression(), !15)
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 57, i64 58), !dbg !16
  %r.nat = ptrtoint ptr %call to i64, !dbg !16
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

define i1 @json_is_valid_escape(i64 %0) !dbg !17 {
entry:
  %b = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %b, align 8, !dbg !16
  %b1 = load i64, ptr %b, align 8, !dbg !16
  %eq = icmp eq i64 %b1, 34, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i1 true, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !18
  %eq3 = icmp eq i64 %b2, 92, !dbg !18
  %eq.i644 = zext i1 %eq3 to i64, !dbg !18
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  ret i1 true, !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !19
  %eq10 = icmp eq i64 %b9, 47, !dbg !19
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !19
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !19
  br i1 %cond12, label %then13, label %else14, !dbg !19

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !20

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !20

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !20
  %eq17 = icmp eq i64 %b16, 98, !dbg !20
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !20
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !20
  br i1 %cond19, label %then20, label %else21, !dbg !20

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !21

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !21

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !21
  %eq24 = icmp eq i64 %b23, 102, !dbg !21
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !21
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !21
  br i1 %cond26, label %then27, label %else28, !dbg !21

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !22

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !22

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !22
  %eq31 = icmp eq i64 %b30, 110, !dbg !22
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !22
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !22
  br i1 %cond33, label %then34, label %else35, !dbg !22

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !23

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !23

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !23
  %eq38 = icmp eq i64 %b37, 114, !dbg !23
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !23
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !23
  br i1 %cond40, label %then41, label %else42, !dbg !23

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !24

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !24

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !24
  %eq45 = icmp eq i64 %b44, 116, !dbg !24
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !24
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !24
  br i1 %cond47, label %then48, label %else49, !dbg !24

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !25

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !25

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !25
  %eq52 = icmp eq i64 %b51, 117, !dbg !25
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !25
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !25
  br i1 %cond54, label %then55, label %else56, !dbg !25

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !26

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !26

merge57:                                          ; preds = %else56
  ret i1 false, !dbg !27
}

define i1 @json_is_whitespace(i64 %0) !dbg !28 {
entry:
  %ch = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %ch, align 8, !dbg !27
  %ch1 = load i64, ptr %ch, align 8, !dbg !27
  %eq = icmp eq i64 %ch1, 32, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i1 true, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !29
  %eq3 = icmp eq i64 %ch2, 9, !dbg !29
  %eq.i644 = zext i1 %eq3 to i64, !dbg !29
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !29
  br i1 %cond5, label %then6, label %else7, !dbg !29

then6:                                            ; preds = %merge
  ret i1 true, !dbg !30

else7:                                            ; preds = %merge
  br label %merge8, !dbg !30

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 8, !dbg !30
  %eq10 = icmp eq i64 %ch9, 10, !dbg !30
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !30
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !30
  br i1 %cond12, label %then13, label %else14, !dbg !30

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !31

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !31

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 8, !dbg !31
  %eq17 = icmp eq i64 %ch16, 13, !dbg !31
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !31
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !31
  br i1 %cond19, label %then20, label %else21, !dbg !31

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !32

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !32

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !33
}

define i64 @json_skip_whitespace(ptr %0, i64 %1) !dbg !34 {
entry:
  %input = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %input, align 8, !dbg !33
  %pos = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %pos, align 8, !dbg !33
  %input1 = load ptr, ptr %input, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !38
  %call = call i64 @len(i64 %v.i64), !dbg !38
  %len = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %len, align 8, !dbg !38
    #dbg_declare(ptr %len, !36, !DIExpression(), !39)
  %p = alloca i64, align 8, !dbg !40
  %pos2 = load i64, ptr %pos, align 8, !dbg !40
  store i64 %pos2, ptr %p, align 8, !dbg !40
    #dbg_declare(ptr %p, !37, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !42
  %lt = icmp slt i64 %p3, %call, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %input4 = load ptr, ptr %input, align 8, !dbg !42
  %v.i645 = ptrtoint ptr %input4 to i64, !dbg !42
  %p6 = load i64, ptr %p, align 8, !dbg !42
  %chr = call i64 @byte_at(i64 %v.i645, i64 %p6), !dbg !42
  %call7 = call i1 @json_is_whitespace(i64 %chr), !dbg !42
  %p.nat = zext i1 %call7 to i64, !dbg !42
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !42
  %not = zext i1 %not.cmp to i64, !dbg !42
  %cond8 = trunc i64 %not to i1, !dbg !42
  br i1 %cond8, label %then, label %else, !dbg !42

while.end:                                        ; preds = %while.cond
  %p11 = load i64, ptr %p, align 8, !dbg !43
  ret i64 %p11, !dbg !43

then:                                             ; preds = %while.body
  %p9 = load i64, ptr %p, align 8, !dbg !44
  ret i64 %p9, !dbg !44

else:                                             ; preds = %while.body
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %p10 = load i64, ptr %p, align 8, !dbg !45
  %add = add i64 %p10, 1, !dbg !45
  store i64 %add, ptr %p, align 8, !dbg !45
  br label %while.cond, !dbg !45
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @json_escape_string(ptr %0) !dbg !46 {
entry:
  %input = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %input, align 8, !dbg !43
  %call = call ptr @json_bs_char(), !dbg !53
  %r.nat = ptrtoint ptr %call to i64, !dbg !53
  %bs = alloca i64, align 8, !dbg !53
  store i64 %r.nat, ptr %bs, align 8, !dbg !53
    #dbg_declare(ptr %bs, !48, !DIExpression(), !54)
  %call1 = call ptr @json_dq_char(), !dbg !55
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !55
  %dq = alloca i64, align 8, !dbg !55
  store i64 %r.nat2, ptr %dq, align 8, !dbg !55
    #dbg_declare(ptr %dq, !49, !DIExpression(), !56)
  %result = alloca ptr, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !57
    #dbg_declare(ptr %result, !50, !DIExpression(), !58)
  %input3 = load ptr, ptr %input, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %input3 to i64, !dbg !59
  %call4 = call i64 @len(i64 %v.i64), !dbg !59
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59
  br label %for.cond, !dbg !59

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !59
  %cmp = icmp slt i64 %i5, %call4, !dbg !59
  br i1 %cmp, label %for.body, label %for.end, !dbg !59

for.body:                                         ; preds = %for.cond
  %input6 = load ptr, ptr %input, align 8, !dbg !60
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !60
  %i8 = load i64, ptr %i, align 8, !dbg !60
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !60
  %b = alloca i64, align 8, !dbg !60
  store i64 %chr, ptr %b, align 8, !dbg !60
    #dbg_declare(ptr %b, !51, !DIExpression(), !61)
  %eq = icmp eq i64 %chr, 34, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !62
  %i.next = add i64 %i.cur, 1, !dbg !62
  store i64 %i.next, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.end:                                          ; preds = %for.cond
  %result105 = load ptr, ptr %result, align 8, !dbg !63
  %v.i64106 = ptrtoint ptr %result105 to i64, !dbg !63
  %ret.ptr = inttoptr i64 %v.i64106 to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63

then:                                             ; preds = %for.body
  %result9 = load ptr, ptr %result, align 8, !dbg !64
  %concat = call ptr @__vela_string_concat(ptr %result9, i64 %r.nat), !dbg !64
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !64
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat2), !dbg !64
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !64
  store i64 %concat.i6411, ptr %result, align 8, !dbg !64
  br label %merge, !dbg !64

else:                                             ; preds = %for.body
  %eq12 = icmp eq i64 %chr, 92, !dbg !64
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !64
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !64
  br i1 %cond14, label %then15, label %else16, !dbg !64

merge:                                            ; preds = %merge17, %then
  %ifval104 = phi i64 [ %concat.i6411, %then ], [ %ifval103, %merge17 ], !dbg !62
  br label %for.inc, !dbg !62

then15:                                           ; preds = %else
  %result18 = load ptr, ptr %result, align 8, !dbg !65
  %concat19 = call ptr @__vela_string_concat(ptr %result18, i64 %r.nat), !dbg !65
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !65
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.nat), !dbg !65
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !65
  store i64 %concat.i6422, ptr %result, align 8, !dbg !65
  br label %merge17, !dbg !65

else16:                                           ; preds = %else
  %eq23 = icmp eq i64 %chr, 10, !dbg !65
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !65
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !65
  br i1 %cond25, label %then26, label %else27, !dbg !65

merge17:                                          ; preds = %merge28, %then15
  %ifval103 = phi i64 [ %concat.i6422, %then15 ], [ %ifval102, %merge28 ], !dbg !62
  br label %merge, !dbg !62

then26:                                           ; preds = %else16
  %result29 = load ptr, ptr %result, align 8, !dbg !66
  %concat30 = call ptr @__vela_string_concat(ptr %result29, i64 %r.nat), !dbg !66
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !66
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !66
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !66
  store i64 %concat.i6433, ptr %result, align 8, !dbg !66
  br label %merge28, !dbg !66

else27:                                           ; preds = %else16
  %eq34 = icmp eq i64 %chr, 13, !dbg !66
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !66
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !66
  br i1 %cond36, label %then37, label %else38, !dbg !66

merge28:                                          ; preds = %merge39, %then26
  %ifval102 = phi i64 [ %concat.i6433, %then26 ], [ %ifval101, %merge39 ], !dbg !62
  br label %merge17, !dbg !62

then37:                                           ; preds = %else27
  %result40 = load ptr, ptr %result, align 8, !dbg !67
  %concat41 = call ptr @__vela_string_concat(ptr %result40, i64 %r.nat), !dbg !67
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !67
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !67
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !67
  store i64 %concat.i6444, ptr %result, align 8, !dbg !67
  br label %merge39, !dbg !67

else38:                                           ; preds = %else27
  %eq45 = icmp eq i64 %chr, 9, !dbg !67
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !67
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !67
  br i1 %cond47, label %then48, label %else49, !dbg !67

merge39:                                          ; preds = %merge50, %then37
  %ifval101 = phi i64 [ %concat.i6444, %then37 ], [ %ifval100, %merge50 ], !dbg !62
  br label %merge28, !dbg !62

then48:                                           ; preds = %else38
  %result51 = load ptr, ptr %result, align 8, !dbg !68
  %concat52 = call ptr @__vela_string_concat(ptr %result51, i64 %r.nat), !dbg !68
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !68
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !68
  store i64 %concat.i6455, ptr %result, align 8, !dbg !68
  br label %merge50, !dbg !68

else49:                                           ; preds = %else38
  %eq56 = icmp eq i64 %chr, 8, !dbg !68
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !68
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !68
  br i1 %cond58, label %then59, label %else60, !dbg !68

merge50:                                          ; preds = %merge61, %then48
  %ifval100 = phi i64 [ %concat.i6455, %then48 ], [ %ifval99, %merge61 ], !dbg !62
  br label %merge39, !dbg !62

then59:                                           ; preds = %else49
  %result62 = load ptr, ptr %result, align 8, !dbg !69
  %concat63 = call ptr @__vela_string_concat(ptr %result62, i64 %r.nat), !dbg !69
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !69
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !69
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !69
  store i64 %concat.i6466, ptr %result, align 8, !dbg !69
  br label %merge61, !dbg !69

else60:                                           ; preds = %else49
  %eq67 = icmp eq i64 %chr, 12, !dbg !69
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !69
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !69
  br i1 %cond69, label %then70, label %else71, !dbg !69

merge61:                                          ; preds = %merge72, %then59
  %ifval99 = phi i64 [ %concat.i6466, %then59 ], [ %ifval98, %merge72 ], !dbg !62
  br label %merge50, !dbg !62

then70:                                           ; preds = %else60
  %result73 = load ptr, ptr %result, align 8, !dbg !70
  %concat74 = call ptr @__vela_string_concat(ptr %result73, i64 %r.nat), !dbg !70
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !70
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !70
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !70
  store i64 %concat.i6477, ptr %result, align 8, !dbg !70
  br label %merge72, !dbg !70

else71:                                           ; preds = %else60
  %eq78 = icmp eq i64 %chr, 47, !dbg !70
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !70
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !70
  br i1 %cond80, label %then81, label %else82, !dbg !70

merge72:                                          ; preds = %merge83, %then70
  %ifval98 = phi i64 [ %concat.i6477, %then70 ], [ %ifval, %merge83 ], !dbg !62
  br label %merge61, !dbg !62

then81:                                           ; preds = %else71
  %result84 = load ptr, ptr %result, align 8, !dbg !71
  %concat85 = call ptr @__vela_string_concat(ptr %result84, i64 %r.nat), !dbg !71
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !71
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !71
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !71
  store i64 %concat.i6488, ptr %result, align 8, !dbg !71
  br label %merge83, !dbg !71

else82:                                           ; preds = %else71
  %input89 = load ptr, ptr %input, align 8, !dbg !72
  %v.i6490 = ptrtoint ptr %input89 to i64, !dbg !72
  %i91 = load i64, ptr %i, align 8, !dbg !72
  %i92 = load i64, ptr %i, align 8, !dbg !72
  %add = add i64 %i92, 1, !dbg !72
  %call93 = call ptr @slice(i64 %v.i6490, i64 %i91, i64 %add), !dbg !72
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !72
  %ch = alloca i64, align 8, !dbg !72
  store i64 %r.nat94, ptr %ch, align 8, !dbg !72
    #dbg_declare(ptr %ch, !52, !DIExpression(), !73)
  %result95 = load ptr, ptr %result, align 8, !dbg !62
  %concat96 = call ptr @__vela_string_concat(ptr %result95, i64 %r.nat94), !dbg !62
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !62
  store i64 %concat.i6497, ptr %result, align 8, !dbg !62
  br label %merge83, !dbg !62

merge83:                                          ; preds = %else82, %then81
  %ifval = phi i64 [ %concat.i6488, %then81 ], [ %concat.i6497, %else82 ], !dbg !62
  br label %merge72, !dbg !62
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @json_format_string(ptr %0) !dbg !74 {
entry:
  %val = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %val, align 8, !dbg !63
  %call = call ptr @json_dq_char(), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %dq = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %dq, align 8, !dbg !78
    #dbg_declare(ptr %dq, !76, !DIExpression(), !79)
  %val1 = load ptr, ptr %val, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !80
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %call2 = call ptr @json_escape_string(ptr %a.ptr), !dbg !80
  %r.nat3 = ptrtoint ptr %call2 to i64, !dbg !80
  %escaped = alloca i64, align 8, !dbg !80
  store i64 %r.nat3, ptr %escaped, align 8, !dbg !80
    #dbg_declare(ptr %escaped, !77, !DIExpression(), !81)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 %r.nat3), !dbg !82
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !82
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat), !dbg !82
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !82
  %ret.ptr = inttoptr i64 %concat.i645 to ptr, !dbg !82
  ret ptr %ret.ptr, !dbg !82
}

define ptr @json_format_number(i64 %0) !dbg !83 {
entry:
  %val = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %val, align 8, !dbg !82
  %digits = alloca i64, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !91
    #dbg_declare(ptr %digits, !85, !DIExpression(), !92)
  %val1 = load i64, ptr %val, align 8, !dbg !91
  %eq = icmp eq i64 %val1, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %v = alloca i64, align 8, !dbg !94
  %val2 = load i64, ptr %val, align 8, !dbg !94
  store i64 %val2, ptr %v, align 8, !dbg !94
    #dbg_declare(ptr %v, !86, !DIExpression(), !95)
  %neg = alloca i64, align 8, !dbg !96
  store i64 0, ptr %neg, align 8, !dbg !96
    #dbg_declare(ptr %neg, !87, !DIExpression(), !97)
  %v3 = load i64, ptr %v, align 8, !dbg !96
  %lt = icmp slt i64 %v3, 0, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond4, label %then5, label %else6, !dbg !96

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !98
  %v8 = load i64, ptr %v, align 8, !dbg !99
  %sub = sub i64 0, %v8, !dbg !99
  store i64 %sub, ptr %v, align 8, !dbg !99
  br label %merge7, !dbg !99

else6:                                            ; preds = %merge
  br label %merge7, !dbg !99

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !99
  %result = alloca ptr, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !100
    #dbg_declare(ptr %result, !88, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 8, !dbg !102
  %gt = icmp sgt i64 %v9, 0, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond10, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 8, !dbg !103
  %rem = srem i64 %v11, 10, !dbg !103
  %d = alloca i64, align 8, !dbg !103
  store i64 %rem, ptr %d, align 8, !dbg !103
    #dbg_declare(ptr %d, !89, !DIExpression(), !104)
  %add = add i64 %rem, 1, !dbg !105
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !105
  %r.nat = ptrtoint ptr %call to i64, !dbg !105
  %ch = alloca i64, align 8, !dbg !105
  store i64 %r.nat, ptr %ch, align 8, !dbg !105
    #dbg_declare(ptr %ch, !90, !DIExpression(), !106)
  %result12 = load ptr, ptr %result, align 8, !dbg !107
  %concat = call ptr @__vela_string_concat(i64 %r.nat, ptr %result12), !dbg !107
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !107
  store i64 %concat.i64, ptr %result, align 8, !dbg !107
  %v13 = load i64, ptr %v, align 8, !dbg !108
  %div = sdiv i64 %v13, 10, !dbg !108
  store i64 %div, ptr %v, align 8, !dbg !108
  br label %while.cond, !dbg !108

while.end:                                        ; preds = %while.cond
  %neg14 = load i64, ptr %neg, align 8, !dbg !108
  %cond15 = trunc i64 %neg14 to i1, !dbg !108
  br i1 %cond15, label %then16, label %else17, !dbg !108

then16:                                           ; preds = %while.end
  %result19 = load ptr, ptr %result, align 8, !dbg !109
  %concat20 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result19), !dbg !109
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !109
  %ret.ptr = inttoptr i64 %concat.i6421 to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !109

merge18:                                          ; preds = %else17
  %result22 = load ptr, ptr %result, align 8, !dbg !110
  %v.i64 = ptrtoint ptr %result22 to i64, !dbg !110
  %ret.ptr23 = inttoptr i64 %v.i64 to ptr, !dbg !110
  ret ptr %ret.ptr23, !dbg !110
}

define ptr @json_format_bool(i1 %0) !dbg !111 {
entry:
  %val = alloca i64, align 8, !dbg !110
  %p.nat = zext i1 %0 to i64, !dbg !110
  store i64 %p.nat, ptr %val, align 8, !dbg !110
  %val1 = load i64, ptr %val, align 8, !dbg !110
  %cond = trunc i64 %val1 to i1, !dbg !110
  br i1 %cond, label %then, label %else, !dbg !110

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !112

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !113
}

define ptr @json_format_null() !dbg !114 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !115
}

define ptr @json_format_kv(ptr %0, ptr %1) !dbg !116 {
entry:
  %key = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %key, align 8, !dbg !115
  %val = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %val, align 8, !dbg !115
  %key1 = load ptr, ptr %key, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !119
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %call = call ptr @json_format_string(ptr %a.ptr), !dbg !119
  %r.nat = ptrtoint ptr %call to i64, !dbg !119
  %fkey = alloca i64, align 8, !dbg !119
  store i64 %r.nat, ptr %fkey, align 8, !dbg !119
    #dbg_declare(ptr %fkey, !118, !DIExpression(), !120)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !121
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !121
  %val2 = load ptr, ptr %val, align 8, !dbg !121
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %val2), !dbg !121
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !121
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121
}

define ptr @json_cat(ptr %0, ptr %1) !dbg !122 {
entry:
  %a = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %a, align 8, !dbg !121
  %b = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %b, align 8, !dbg !121
  %a1 = load ptr, ptr %a, align 8, !dbg !123
  %b2 = load ptr, ptr %b, align 8, !dbg !123
  %concat = call ptr @__vela_string_concat(ptr %a1, ptr %b2), !dbg !123
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !123
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !123
  ret ptr %ret.ptr, !dbg !123
}

define ptr @json_format_object(ptr %0) !dbg !124 {
entry:
  %pairs = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %pairs, align 8, !dbg !123
  %lb = alloca i64, align 8, !dbg !128
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !128
    #dbg_declare(ptr %lb, !126, !DIExpression(), !129)
  %rb = alloca i64, align 8, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !130
    #dbg_declare(ptr %rb, !127, !DIExpression(), !131)
  %pairs1 = load ptr, ptr %pairs, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %pairs1 to i64, !dbg !130
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !130
  %cond = trunc i64 %streq to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !132
  ret ptr %ret.ptr, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %pairs2 = load ptr, ptr %pairs, align 8, !dbg !133
  %concat3 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %pairs2), !dbg !133
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !133
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !133
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !133
  %ret.ptr7 = inttoptr i64 %concat.i646 to ptr, !dbg !133
  ret ptr %ret.ptr7, !dbg !133
}

declare i64 @str_eq(ptr, ptr)

define ptr @json_format_array(ptr %0) !dbg !134 {
entry:
  %items = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %items, align 8, !dbg !133
  %items1 = load ptr, ptr %items, align 8, !dbg !133
  %v.i64 = ptrtoint ptr %items1 to i64, !dbg !133
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !133
  %cond = trunc i64 %streq to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !135

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %items2 = load ptr, ptr %items, align 8, !dbg !136
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %items2), !dbg !136
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !136
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !136
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !136
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136
}

define i64 @json_skip_string(ptr %0, i64 %1) !dbg !137 {
entry:
  %input = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %input, align 8, !dbg !136
  %pos = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %pos, align 8, !dbg !136
  %input1 = load ptr, ptr %input, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !142
  %call = call i64 @len(i64 %v.i64), !dbg !142
  %len = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %len, align 8, !dbg !142
    #dbg_declare(ptr %len, !139, !DIExpression(), !143)
  %p = alloca i64, align 8, !dbg !144
  %pos2 = load i64, ptr %pos, align 8, !dbg !144
  %add = add i64 %pos2, 1, !dbg !144
  store i64 %add, ptr %p, align 8, !dbg !144
    #dbg_declare(ptr %p, !140, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %merge15, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !146
  %lt = icmp slt i64 %p3, %call, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %input4 = load ptr, ptr %input, align 8, !dbg !147
  %v.i645 = ptrtoint ptr %input4 to i64, !dbg !147
  %p6 = load i64, ptr %p, align 8, !dbg !147
  %chr = call i64 @byte_at(i64 %v.i645, i64 %p6), !dbg !147
  %b = alloca i64, align 8, !dbg !147
  store i64 %chr, ptr %b, align 8, !dbg !147
    #dbg_declare(ptr %b, !141, !DIExpression(), !148)
  %eq = icmp eq i64 %chr, 34, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond7, label %then, label %else, !dbg !147

while.end:                                        ; preds = %while.cond
  %p36 = load i64, ptr %p, align 8, !dbg !149
  ret i64 %p36, !dbg !149

then:                                             ; preds = %while.body
  %p8 = load i64, ptr %p, align 8, !dbg !150
  %add9 = add i64 %p8, 1, !dbg !150
  ret i64 %add9, !dbg !150

else:                                             ; preds = %while.body
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %eq10 = icmp eq i64 %chr, 92, !dbg !150
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !150
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !150
  br i1 %cond12, label %then13, label %else14, !dbg !150

then13:                                           ; preds = %merge
  %p16 = load i64, ptr %p, align 8, !dbg !151
  %add17 = add i64 %p16, 1, !dbg !151
  store i64 %add17, ptr %p, align 8, !dbg !151
  %p18 = load i64, ptr %p, align 8, !dbg !151
  %lt19 = icmp slt i64 %p18, %call, !dbg !151
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !151
  %and.l = trunc i64 %lt.i6420 to i1, !dbg !151
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !151

else14:                                           ; preds = %merge
  br label %merge15, !dbg !152

merge15:                                          ; preds = %else14, %merge30
  %ifval33 = phi i64 [ %ifval, %merge30 ], [ 0, %else14 ], !dbg !152
  %p34 = load i64, ptr %p, align 8, !dbg !153
  %add35 = add i64 %p34, 1, !dbg !153
  store i64 %add35, ptr %p, align 8, !dbg !153
  br label %while.cond, !dbg !153

and.rhs:                                          ; preds = %then13
  %input21 = load ptr, ptr %input, align 8, !dbg !151
  %v.i6422 = ptrtoint ptr %input21 to i64, !dbg !151
  %p23 = load i64, ptr %p, align 8, !dbg !151
  %chr24 = call i64 @byte_at(i64 %v.i6422, i64 %p23), !dbg !151
  %eq25 = icmp eq i64 %chr24, 117, !dbg !151
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !151
  %and.r = trunc i64 %eq.i6426 to i1, !dbg !151
  br label %and.merge, !dbg !151

and.merge:                                        ; preds = %and.rhs, %then13
  %and = phi i64 [ 0, %then13 ], [ %eq.i6426, %and.rhs ], !dbg !151
  %cond27 = trunc i64 %and to i1, !dbg !151
  br i1 %cond27, label %then28, label %else29, !dbg !151

then28:                                           ; preds = %and.merge
  %p31 = load i64, ptr %p, align 8, !dbg !152
  %add32 = add i64 %p31, 4, !dbg !152
  store i64 %add32, ptr %p, align 8, !dbg !152
  br label %merge30, !dbg !152

else29:                                           ; preds = %and.merge
  br label %merge30, !dbg !152

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %add32, %then28 ], [ 0, %else29 ], !dbg !152
  br label %merge15, !dbg !152
}

define i64 @json_skip_number(ptr %0, i64 %1) !dbg !154 {
entry:
  %input = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %input, align 8, !dbg !149
  %pos = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %pos, align 8, !dbg !149
  %input1 = load ptr, ptr %input, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !159
  %call = call i64 @len(i64 %v.i64), !dbg !159
  %len = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %len, align 8, !dbg !159
    #dbg_declare(ptr %len, !156, !DIExpression(), !160)
  %p = alloca i64, align 8, !dbg !161
  %pos2 = load i64, ptr %pos, align 8, !dbg !161
  store i64 %pos2, ptr %p, align 8, !dbg !161
    #dbg_declare(ptr %p, !157, !DIExpression(), !162)
  %p3 = load i64, ptr %p, align 8, !dbg !161
  %lt = icmp slt i64 %p3, %call, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %and.l = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !161

and.rhs:                                          ; preds = %entry
  %input4 = load ptr, ptr %input, align 8, !dbg !161
  %v.i645 = ptrtoint ptr %input4 to i64, !dbg !161
  %p6 = load i64, ptr %p, align 8, !dbg !161
  %chr = call i64 @byte_at(i64 %v.i645, i64 %p6), !dbg !161
  %eq = icmp eq i64 %chr, 45, !dbg !161
  %eq.i64 = zext i1 %eq to i64, !dbg !161
  %and.r = trunc i64 %eq.i64 to i1, !dbg !161
  br label %and.merge, !dbg !161

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !161
  %cond = trunc i64 %and to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %and.merge
  %p7 = load i64, ptr %p, align 8, !dbg !163
  %add = add i64 %p7, 1, !dbg !163
  store i64 %add, ptr %p, align 8, !dbg !163
  br label %merge, !dbg !163

else:                                             ; preds = %and.merge
  br label %merge, !dbg !163

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !163
  br label %while.cond, !dbg !164

while.cond:                                       ; preds = %merge24, %merge
  %p8 = load i64, ptr %p, align 8, !dbg !164
  %lt9 = icmp slt i64 %p8, %call, !dbg !164
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !164
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !164
  br i1 %cond11, label %while.body, label %while.end, !dbg !164

while.body:                                       ; preds = %while.cond
  %input12 = load ptr, ptr %input, align 8, !dbg !165
  %v.i6413 = ptrtoint ptr %input12 to i64, !dbg !165
  %p14 = load i64, ptr %p, align 8, !dbg !165
  %chr15 = call i64 @byte_at(i64 %v.i6413, i64 %p14), !dbg !165
  %b = alloca i64, align 8, !dbg !165
  store i64 %chr15, ptr %b, align 8, !dbg !165
    #dbg_declare(ptr %b, !158, !DIExpression(), !166)
  %ge = icmp sge i64 %chr15, 48, !dbg !165
  %ge.i64 = zext i1 %ge to i64, !dbg !165
  %and.l16 = trunc i64 %ge.i64 to i1, !dbg !165
  br i1 %and.l16, label %and.rhs17, label %and.merge18, !dbg !165

while.end:                                        ; preds = %while.cond
  %p57 = load i64, ptr %p, align 8, !dbg !167
  ret i64 %p57, !dbg !167

and.rhs17:                                        ; preds = %while.body
  %le = icmp sle i64 %chr15, 57, !dbg !165
  %le.i64 = zext i1 %le to i64, !dbg !165
  %and.r19 = trunc i64 %le.i64 to i1, !dbg !165
  br label %and.merge18, !dbg !165

and.merge18:                                      ; preds = %and.rhs17, %while.body
  %and20 = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs17 ], !dbg !165
  %cond21 = trunc i64 %and20 to i1, !dbg !165
  br i1 %cond21, label %then22, label %else23, !dbg !165

then22:                                           ; preds = %and.merge18
  %p25 = load i64, ptr %p, align 8, !dbg !168
  %add26 = add i64 %p25, 1, !dbg !168
  store i64 %add26, ptr %p, align 8, !dbg !168
  br label %merge24, !dbg !168

else23:                                           ; preds = %and.merge18
  %eq27 = icmp eq i64 %chr15, 46, !dbg !168
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !168
  %or.l = trunc i64 %eq.i6428 to i1, !dbg !168
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !168

merge24:                                          ; preds = %merge52, %then22
  %ifval56 = phi i64 [ %add26, %then22 ], [ %add54, %merge52 ], !dbg !169
  br label %while.cond, !dbg !169

or.rhs:                                           ; preds = %else23
  %eq29 = icmp eq i64 %chr15, 101, !dbg !168
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !168
  br label %or.merge, !dbg !168

or.merge:                                         ; preds = %or.rhs, %else23
  %or = phi i64 [ 1, %else23 ], [ %eq.i6430, %or.rhs ], !dbg !168
  %or.l31 = trunc i64 %or to i1, !dbg !168
  br i1 %or.l31, label %or.merge33, label %or.rhs32, !dbg !168

or.rhs32:                                         ; preds = %or.merge
  %eq34 = icmp eq i64 %chr15, 69, !dbg !168
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !168
  br label %or.merge33, !dbg !168

or.merge33:                                       ; preds = %or.rhs32, %or.merge
  %or36 = phi i64 [ 1, %or.merge ], [ %eq.i6435, %or.rhs32 ], !dbg !168
  %or.l37 = trunc i64 %or36 to i1, !dbg !168
  br i1 %or.l37, label %or.merge39, label %or.rhs38, !dbg !168

or.rhs38:                                         ; preds = %or.merge33
  %eq40 = icmp eq i64 %chr15, 43, !dbg !168
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !168
  br label %or.merge39, !dbg !168

or.merge39:                                       ; preds = %or.rhs38, %or.merge33
  %or42 = phi i64 [ 1, %or.merge33 ], [ %eq.i6441, %or.rhs38 ], !dbg !168
  %or.l43 = trunc i64 %or42 to i1, !dbg !168
  br i1 %or.l43, label %or.merge45, label %or.rhs44, !dbg !168

or.rhs44:                                         ; preds = %or.merge39
  %eq46 = icmp eq i64 %chr15, 45, !dbg !168
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !168
  br label %or.merge45, !dbg !168

or.merge45:                                       ; preds = %or.rhs44, %or.merge39
  %or48 = phi i64 [ 1, %or.merge39 ], [ %eq.i6447, %or.rhs44 ], !dbg !168
  %cond49 = trunc i64 %or48 to i1, !dbg !168
  br i1 %cond49, label %then50, label %else51, !dbg !168

then50:                                           ; preds = %or.merge45
  %p53 = load i64, ptr %p, align 8, !dbg !170
  %add54 = add i64 %p53, 1, !dbg !170
  store i64 %add54, ptr %p, align 8, !dbg !170
  br label %merge52, !dbg !170

else51:                                           ; preds = %or.merge45
  %p55 = load i64, ptr %p, align 8, !dbg !169
  ret i64 %p55, !dbg !169

merge52:                                          ; preds = %then50
  br label %merge24, !dbg !169
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/common.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_dq_char", linkageName: "json_dq_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "qr", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 8, column: 5, scope: !2)
!9 = !DILocation(line: 8, scope: !2)
!10 = !DILocation(line: 11, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "json_bs_char", linkageName: "json_bs_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "tbl", scope: !11, file: !1, line: 15, type: !7)
!14 = !DILocation(line: 15, column: 5, scope: !11)
!15 = !DILocation(line: 15, scope: !11)
!16 = !DILocation(line: 16, column: 5, scope: !11)
!17 = distinct !DISubprogram(name: "json_is_valid_escape", linkageName: "json_is_valid_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 20, column: 18, scope: !17)
!19 = !DILocation(line: 21, column: 18, scope: !17)
!20 = !DILocation(line: 22, column: 18, scope: !17)
!21 = !DILocation(line: 23, column: 18, scope: !17)
!22 = !DILocation(line: 24, column: 19, scope: !17)
!23 = !DILocation(line: 25, column: 19, scope: !17)
!24 = !DILocation(line: 26, column: 19, scope: !17)
!25 = !DILocation(line: 27, column: 19, scope: !17)
!26 = !DILocation(line: 28, column: 19, scope: !17)
!27 = !DILocation(line: 29, column: 5, scope: !17)
!28 = distinct !DISubprogram(name: "json_is_whitespace", linkageName: "json_is_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 33, column: 19, scope: !28)
!30 = !DILocation(line: 34, column: 18, scope: !28)
!31 = !DILocation(line: 35, column: 19, scope: !28)
!32 = !DILocation(line: 36, column: 19, scope: !28)
!33 = !DILocation(line: 37, column: 5, scope: !28)
!34 = distinct !DISubprogram(name: "json_skip_whitespace", linkageName: "json_skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37}
!36 = !DILocalVariable(name: "len", scope: !34, file: !1, line: 41, type: !7)
!37 = !DILocalVariable(name: "p", scope: !34, file: !1, line: 42, type: !7)
!38 = !DILocation(line: 41, column: 5, scope: !34)
!39 = !DILocation(line: 41, scope: !34)
!40 = !DILocation(line: 42, column: 5, scope: !34)
!41 = !DILocation(line: 42, scope: !34)
!42 = !DILocation(line: 43, column: 5, scope: !34)
!43 = !DILocation(line: 49, column: 5, scope: !34)
!44 = !DILocation(line: 45, column: 13, scope: !34)
!45 = !DILocation(line: 47, column: 11, scope: !34)
!46 = distinct !DISubprogram(name: "json_escape_string", linkageName: "json_escape_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52}
!48 = !DILocalVariable(name: "bs", scope: !46, file: !1, line: 53, type: !7)
!49 = !DILocalVariable(name: "dq", scope: !46, file: !1, line: 54, type: !7)
!50 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 55, type: !7)
!51 = !DILocalVariable(name: "b", scope: !46, file: !1, line: 57, type: !7)
!52 = !DILocalVariable(name: "ch", scope: !46, file: !1, line: 75, type: !7)
!53 = !DILocation(line: 53, column: 5, scope: !46)
!54 = !DILocation(line: 53, scope: !46)
!55 = !DILocation(line: 54, column: 5, scope: !46)
!56 = !DILocation(line: 54, scope: !46)
!57 = !DILocation(line: 55, column: 5, scope: !46)
!58 = !DILocation(line: 55, scope: !46)
!59 = !DILocation(line: 56, column: 5, scope: !46)
!60 = !DILocation(line: 57, column: 9, scope: !46)
!61 = !DILocation(line: 57, scope: !46)
!62 = !DILocation(line: 76, column: 20, scope: !46)
!63 = !DILocation(line: 79, column: 5, scope: !46)
!64 = !DILocation(line: 59, column: 20, scope: !46)
!65 = !DILocation(line: 61, column: 20, scope: !46)
!66 = !DILocation(line: 63, column: 20, scope: !46)
!67 = !DILocation(line: 65, column: 20, scope: !46)
!68 = !DILocation(line: 67, column: 20, scope: !46)
!69 = !DILocation(line: 69, column: 20, scope: !46)
!70 = !DILocation(line: 71, column: 20, scope: !46)
!71 = !DILocation(line: 73, column: 20, scope: !46)
!72 = !DILocation(line: 75, column: 13, scope: !46)
!73 = !DILocation(line: 75, scope: !46)
!74 = distinct !DISubprogram(name: "json_format_string", linkageName: "json_format_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "dq", scope: !74, file: !1, line: 83, type: !7)
!77 = !DILocalVariable(name: "escaped", scope: !74, file: !1, line: 84, type: !7)
!78 = !DILocation(line: 83, column: 5, scope: !74)
!79 = !DILocation(line: 83, scope: !74)
!80 = !DILocation(line: 84, column: 5, scope: !74)
!81 = !DILocation(line: 84, scope: !74)
!82 = !DILocation(line: 85, column: 5, scope: !74)
!83 = distinct !DISubprogram(name: "json_format_number", linkageName: "json_format_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87, !88, !89, !90}
!85 = !DILocalVariable(name: "digits", scope: !83, file: !1, line: 89, type: !7)
!86 = !DILocalVariable(name: "v", scope: !83, file: !1, line: 91, type: !7)
!87 = !DILocalVariable(name: "neg", scope: !83, file: !1, line: 92, type: !7)
!88 = !DILocalVariable(name: "result", scope: !83, file: !1, line: 97, type: !7)
!89 = !DILocalVariable(name: "d", scope: !83, file: !1, line: 99, type: !7)
!90 = !DILocalVariable(name: "ch", scope: !83, file: !1, line: 100, type: !7)
!91 = !DILocation(line: 89, column: 5, scope: !83)
!92 = !DILocation(line: 89, scope: !83)
!93 = !DILocation(line: 90, column: 19, scope: !83)
!94 = !DILocation(line: 91, column: 5, scope: !83)
!95 = !DILocation(line: 91, scope: !83)
!96 = !DILocation(line: 92, column: 5, scope: !83)
!97 = !DILocation(line: 92, scope: !83)
!98 = !DILocation(line: 94, column: 13, scope: !83)
!99 = !DILocation(line: 95, column: 11, scope: !83)
!100 = !DILocation(line: 97, column: 5, scope: !83)
!101 = !DILocation(line: 97, scope: !83)
!102 = !DILocation(line: 98, column: 5, scope: !83)
!103 = !DILocation(line: 99, column: 9, scope: !83)
!104 = !DILocation(line: 99, scope: !83)
!105 = !DILocation(line: 100, column: 9, scope: !83)
!106 = !DILocation(line: 100, scope: !83)
!107 = !DILocation(line: 101, column: 16, scope: !83)
!108 = !DILocation(line: 102, column: 11, scope: !83)
!109 = !DILocation(line: 104, column: 14, scope: !83)
!110 = !DILocation(line: 105, column: 5, scope: !83)
!111 = distinct !DISubprogram(name: "json_format_bool", linkageName: "json_format_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 109, column: 14, scope: !111)
!113 = !DILocation(line: 110, column: 5, scope: !111)
!114 = distinct !DISubprogram(name: "json_format_null", linkageName: "json_format_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 114, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "json_format_kv", linkageName: "json_format_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "fkey", scope: !116, file: !1, line: 118, type: !7)
!119 = !DILocation(line: 118, column: 5, scope: !116)
!120 = !DILocation(line: 118, scope: !116)
!121 = !DILocation(line: 119, column: 5, scope: !116)
!122 = distinct !DISubprogram(name: "json_cat", linkageName: "json_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 125, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "json_format_object", linkageName: "json_format_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "lb", scope: !124, file: !1, line: 129, type: !7)
!127 = !DILocalVariable(name: "rb", scope: !124, file: !1, line: 130, type: !7)
!128 = !DILocation(line: 129, column: 5, scope: !124)
!129 = !DILocation(line: 129, scope: !124)
!130 = !DILocation(line: 130, column: 5, scope: !124)
!131 = !DILocation(line: 130, scope: !124)
!132 = !DILocation(line: 132, column: 9, scope: !124)
!133 = !DILocation(line: 134, column: 5, scope: !124)
!134 = distinct !DISubprogram(name: "json_format_array", linkageName: "json_format_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 138, column: 22, scope: !134)
!136 = !DILocation(line: 139, column: 5, scope: !134)
!137 = distinct !DISubprogram(name: "json_skip_string", linkageName: "json_skip_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141}
!139 = !DILocalVariable(name: "len", scope: !137, file: !1, line: 147, type: !7)
!140 = !DILocalVariable(name: "p", scope: !137, file: !1, line: 148, type: !7)
!141 = !DILocalVariable(name: "b", scope: !137, file: !1, line: 150, type: !7)
!142 = !DILocation(line: 147, column: 5, scope: !137)
!143 = !DILocation(line: 147, scope: !137)
!144 = !DILocation(line: 148, column: 5, scope: !137)
!145 = !DILocation(line: 148, scope: !137)
!146 = !DILocation(line: 149, column: 5, scope: !137)
!147 = !DILocation(line: 150, column: 9, scope: !137)
!148 = !DILocation(line: 150, scope: !137)
!149 = !DILocation(line: 160, column: 5, scope: !137)
!150 = !DILocation(line: 151, column: 22, scope: !137)
!151 = !DILocation(line: 153, column: 15, scope: !137)
!152 = !DILocation(line: 155, column: 19, scope: !137)
!153 = !DILocation(line: 158, column: 11, scope: !137)
!154 = distinct !DISubprogram(name: "json_skip_number", linkageName: "json_skip_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156, !157, !158}
!156 = !DILocalVariable(name: "len", scope: !154, file: !1, line: 166, type: !7)
!157 = !DILocalVariable(name: "p", scope: !154, file: !1, line: 167, type: !7)
!158 = !DILocalVariable(name: "b", scope: !154, file: !1, line: 170, type: !7)
!159 = !DILocation(line: 166, column: 5, scope: !154)
!160 = !DILocation(line: 166, scope: !154)
!161 = !DILocation(line: 167, column: 5, scope: !154)
!162 = !DILocation(line: 167, scope: !154)
!163 = !DILocation(line: 168, column: 39, scope: !154)
!164 = !DILocation(line: 169, column: 5, scope: !154)
!165 = !DILocation(line: 170, column: 9, scope: !154)
!166 = !DILocation(line: 170, scope: !154)
!167 = !DILocation(line: 179, column: 5, scope: !154)
!168 = !DILocation(line: 172, column: 15, scope: !154)
!169 = !DILocation(line: 176, column: 13, scope: !154)
!170 = !DILocation(line: 174, column: 15, scope: !154)

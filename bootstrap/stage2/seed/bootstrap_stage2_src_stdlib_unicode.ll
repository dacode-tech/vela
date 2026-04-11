; ModuleID = 'bootstrap/stage2/src/stdlib/unicode.vl'
source_filename = "bootstrap/stage2/src/stdlib/unicode.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"control\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"space\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"digit\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alpha\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"punct\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"other\00" }>

declare void @println(ptr)

define i64 @Utf8Info.__field_get_byte_length(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %byte_length = load i64, ptr %f.ptr, align 8
  ret i64 %byte_length
}

define i64 @Utf8Info.__field_set_byte_length(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_codepoint_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %codepoint_count = load i64, ptr %f.ptr, align 8
  ret i64 %codepoint_count
}

define i64 @Utf8Info.__field_set_codepoint_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_is_ascii(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_ascii = load i64, ptr %f.ptr, align 8
  ret i64 %is_ascii
}

define i64 @Utf8Info.__field_set_is_ascii(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_has_bom(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_bom = load i64, ptr %f.ptr, align 8
  ret i64 %has_bom
}

define i64 @Utf8Info.__field_set_has_bom(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteRange.__field_get_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @ByteRange.__field_set_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteRange.__field_get_end_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %end_val = load i64, ptr %f.ptr, align 8
  ret i64 %end_val
}

define i64 @ByteRange.__field_set_end_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CharClass.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @CharClass.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CharClass.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CharClass.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i1 @uni_is_ascii_byte(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8
  %ge = icmp sge i64 %b1, 0
  %ge.i64 = zext i1 %ge to i64
  %and.l = trunc i64 %ge.i64 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8
  %lt = icmp slt i64 %b2, 128
  %lt.i64 = zext i1 %lt to i64
  %and.r = trunc i64 %lt.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !5

else:                                             ; preds = %and.merge
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  ret i1 false, !dbg !6
}

define i1 @uni_is_ascii(ptr %0) !dbg !7 {
entry:
  %s = alloca ptr, align 8, !dbg !6
  store ptr %0, ptr %s, align 8, !dbg !6
  %s1 = load ptr, ptr %s, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !8
  %call = call i64 @len(i64 %v.i64), !dbg !8
  %i = alloca i64, align 8, !dbg !8
  store i64 0, ptr %i, align 8, !dbg !8
  br label %for.cond, !dbg !8

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !8
  %cmp = icmp slt i64 %i2, %call, !dbg !8
  br i1 %cmp, label %for.body, label %for.end, !dbg !8

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !8
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !8
  %i5 = load i64, ptr %i, align 8, !dbg !8
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !8
  %call6 = call i1 @uni_is_ascii_byte(i64 %chr), !dbg !8
  %p.i64 = zext i1 %call6 to i64, !dbg !8
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !8
  %not = zext i1 %not.cmp to i64, !dbg !8
  %cond = trunc i64 %not to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !9
  %i.next = add i64 %i.cur, 1, !dbg !9
  store i64 %i.next, ptr %i, align 8, !dbg !9
  br label %for.cond, !dbg !9

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !10

then:                                             ; preds = %for.body
  ret i1 false, !dbg !9

else:                                             ; preds = %for.body
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  br label %for.inc, !dbg !9
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i1 @uni_is_alpha(i64 %0) !dbg !11 {
entry:
  %b = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %b, align 8, !dbg !10
  %b1 = load i64, ptr %b, align 8, !dbg !10
  %ge = icmp sge i64 %b1, 65, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %and.l = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !10

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !10
  %le = icmp sle i64 %b2, 90, !dbg !10
  %le.i64 = zext i1 %le to i64, !dbg !10
  %and.r = trunc i64 %le.i64 to i1, !dbg !10
  br label %and.merge, !dbg !10

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !10
  %cond = trunc i64 %and to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !12

else:                                             ; preds = %and.merge
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %b3 = load i64, ptr %b, align 8, !dbg !12
  %ge4 = icmp sge i64 %b3, 97, !dbg !12
  %ge.i645 = zext i1 %ge4 to i64, !dbg !12
  %and.l6 = trunc i64 %ge.i645 to i1, !dbg !12
  br i1 %and.l6, label %and.rhs7, label %and.merge8, !dbg !12

and.rhs7:                                         ; preds = %merge
  %b9 = load i64, ptr %b, align 8, !dbg !12
  %le10 = icmp sle i64 %b9, 122, !dbg !12
  %le.i6411 = zext i1 %le10 to i64, !dbg !12
  %and.r12 = trunc i64 %le.i6411 to i1, !dbg !12
  br label %and.merge8, !dbg !12

and.merge8:                                       ; preds = %and.rhs7, %merge
  %and13 = phi i64 [ 0, %merge ], [ %le.i6411, %and.rhs7 ], !dbg !12
  %cond14 = trunc i64 %and13 to i1, !dbg !12
  br i1 %cond14, label %then15, label %else16, !dbg !12

then15:                                           ; preds = %and.merge8
  ret i1 true, !dbg !13

else16:                                           ; preds = %and.merge8
  br label %merge17, !dbg !13

merge17:                                          ; preds = %else16
  ret i1 false, !dbg !14
}

define i1 @uni_is_digit(i64 %0) !dbg !15 {
entry:
  %b = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %b, align 8, !dbg !14
  %b1 = load i64, ptr %b, align 8, !dbg !14
  %ge = icmp sge i64 %b1, 48, !dbg !14
  %ge.i64 = zext i1 %ge to i64, !dbg !14
  %and.l = trunc i64 %ge.i64 to i1, !dbg !14
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !14

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !14
  %le = icmp sle i64 %b2, 57, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %and.r = trunc i64 %le.i64 to i1, !dbg !14
  br label %and.merge, !dbg !14

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !14
  %cond = trunc i64 %and to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !16

else:                                             ; preds = %and.merge
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  ret i1 false, !dbg !17
}

define i1 @uni_is_alnum(i64 %0) !dbg !18 {
entry:
  %b = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %b, align 8, !dbg !17
  %b1 = load i64, ptr %b, align 8, !dbg !17
  %call = call i1 @uni_is_alpha(i64 %b1), !dbg !17
  %p.i64 = zext i1 %call to i64, !dbg !17
  %cond = trunc i64 %p.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i1 true, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !19
  %call3 = call i1 @uni_is_digit(i64 %b2), !dbg !19
  %p.i644 = zext i1 %call3 to i64, !dbg !19
  %cond5 = trunc i64 %p.i644 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i1 true, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !21
}

define i1 @uni_is_space(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %b1 = load i64, ptr %b, align 8, !dbg !21
  %eq = icmp eq i64 %b1, 32, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i1 true, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !23
  %eq3 = icmp eq i64 %b2, 9, !dbg !23
  %eq.i644 = zext i1 %eq3 to i64, !dbg !23
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !23
  br i1 %cond5, label %then6, label %else7, !dbg !23

then6:                                            ; preds = %merge
  ret i1 true, !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !24
  %eq10 = icmp eq i64 %b9, 10, !dbg !24
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !24
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !24
  br i1 %cond12, label %then13, label %else14, !dbg !24

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !25

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !25

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !25
  %eq17 = icmp eq i64 %b16, 13, !dbg !25
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !25
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !25
  br i1 %cond19, label %then20, label %else21, !dbg !25

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !26

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !26

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !27
}

define i1 @uni_is_upper(i64 %0) !dbg !28 {
entry:
  %b = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %b, align 8, !dbg !27
  %b1 = load i64, ptr %b, align 8, !dbg !27
  %ge = icmp sge i64 %b1, 65, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %and.l = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !27
  %le = icmp sle i64 %b2, 90, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %and.r = trunc i64 %le.i64 to i1, !dbg !27
  br label %and.merge, !dbg !27

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !27
  %cond = trunc i64 %and to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !29

else:                                             ; preds = %and.merge
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  ret i1 false, !dbg !30
}

define i1 @uni_is_lower(i64 %0) !dbg !31 {
entry:
  %b = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %b, align 8, !dbg !30
  %b1 = load i64, ptr %b, align 8, !dbg !30
  %ge = icmp sge i64 %b1, 97, !dbg !30
  %ge.i64 = zext i1 %ge to i64, !dbg !30
  %and.l = trunc i64 %ge.i64 to i1, !dbg !30
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !30

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !30
  %le = icmp sle i64 %b2, 122, !dbg !30
  %le.i64 = zext i1 %le to i64, !dbg !30
  %and.r = trunc i64 %le.i64 to i1, !dbg !30
  br label %and.merge, !dbg !30

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !30
  %cond = trunc i64 %and to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !32

else:                                             ; preds = %and.merge
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  ret i1 false, !dbg !33
}

define i64 @uni_to_upper(i64 %0) !dbg !34 {
entry:
  %b = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %b, align 8, !dbg !33
  %b1 = load i64, ptr %b, align 8, !dbg !33
  %ge = icmp sge i64 %b1, 97, !dbg !33
  %ge.i64 = zext i1 %ge to i64, !dbg !33
  %and.l = trunc i64 %ge.i64 to i1, !dbg !33
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !33

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !33
  %le = icmp sle i64 %b2, 122, !dbg !33
  %le.i64 = zext i1 %le to i64, !dbg !33
  %and.r = trunc i64 %le.i64 to i1, !dbg !33
  br label %and.merge, !dbg !33

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !33
  %cond = trunc i64 %and to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %and.merge
  %b3 = load i64, ptr %b, align 8, !dbg !35
  %sub = sub i64 %b3, 32, !dbg !35
  ret i64 %sub, !dbg !35

else:                                             ; preds = %and.merge
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !36
  ret i64 %b4, !dbg !36
}

define i64 @uni_to_lower(i64 %0) !dbg !37 {
entry:
  %b = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %b, align 8, !dbg !36
  %b1 = load i64, ptr %b, align 8, !dbg !36
  %ge = icmp sge i64 %b1, 65, !dbg !36
  %ge.i64 = zext i1 %ge to i64, !dbg !36
  %and.l = trunc i64 %ge.i64 to i1, !dbg !36
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !36

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !36
  %le = icmp sle i64 %b2, 90, !dbg !36
  %le.i64 = zext i1 %le to i64, !dbg !36
  %and.r = trunc i64 %le.i64 to i1, !dbg !36
  br label %and.merge, !dbg !36

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !36
  %cond = trunc i64 %and to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %and.merge
  %b3 = load i64, ptr %b, align 8, !dbg !38
  %add = add i64 %b3, 32, !dbg !38
  ret i64 %add, !dbg !38

else:                                             ; preds = %and.merge
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !39
  ret i64 %b4, !dbg !39
}

define i64 @uni_utf8_byte_length(i64 %0) !dbg !40 {
entry:
  %lead_byte = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %lead_byte, align 8, !dbg !39
  %lead_byte1 = load i64, ptr %lead_byte, align 8, !dbg !39
  %lt = icmp slt i64 %lead_byte1, 0, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 1, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %lead_byte2 = load i64, ptr %lead_byte, align 8, !dbg !41
  %lt3 = icmp slt i64 %lead_byte2, 128, !dbg !41
  %lt.i644 = zext i1 %lt3 to i64, !dbg !41
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !41
  br i1 %cond5, label %then6, label %else7, !dbg !41

then6:                                            ; preds = %merge
  ret i64 1, !dbg !42

else7:                                            ; preds = %merge
  br label %merge8, !dbg !42

merge8:                                           ; preds = %else7
  %lead_byte9 = load i64, ptr %lead_byte, align 8, !dbg !42
  %lt10 = icmp slt i64 %lead_byte9, 192, !dbg !42
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !42
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !42
  br i1 %cond12, label %then13, label %else14, !dbg !42

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !43

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !43

merge15:                                          ; preds = %else14
  %lead_byte16 = load i64, ptr %lead_byte, align 8, !dbg !43
  %lt17 = icmp slt i64 %lead_byte16, 224, !dbg !43
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !43
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !43
  br i1 %cond19, label %then20, label %else21, !dbg !43

then20:                                           ; preds = %merge15
  ret i64 2, !dbg !44

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !44

merge22:                                          ; preds = %else21
  %lead_byte23 = load i64, ptr %lead_byte, align 8, !dbg !44
  %lt24 = icmp slt i64 %lead_byte23, 240, !dbg !44
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !44
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !44
  br i1 %cond26, label %then27, label %else28, !dbg !44

then27:                                           ; preds = %merge22
  ret i64 3, !dbg !45

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !45

merge29:                                          ; preds = %else28
  %lead_byte30 = load i64, ptr %lead_byte, align 8, !dbg !45
  %lt31 = icmp slt i64 %lead_byte30, 248, !dbg !45
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !45
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !45
  br i1 %cond33, label %then34, label %else35, !dbg !45

then34:                                           ; preds = %merge29
  ret i64 4, !dbg !46

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !46

merge36:                                          ; preds = %else35
  ret i64 1, !dbg !47
}

define ptr @uni_analyze(ptr %0) !dbg !48 {
entry:
  %s = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %s, align 8, !dbg !47
  %s1 = load ptr, ptr %s, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !58
  %call = call i64 @len(i64 %v.i64), !dbg !58
  %slen = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %slen, align 8, !dbg !58
    #dbg_declare(ptr %slen, !50, !DIExpression(), !59)
  %codepoints = alloca i64, align 8, !dbg !60
  store i64 0, ptr %codepoints, align 8, !dbg !60
    #dbg_declare(ptr %codepoints, !52, !DIExpression(), !61)
  %all_ascii = alloca i64, align 8, !dbg !62
  store i64 1, ptr %all_ascii, align 8, !dbg !62
    #dbg_declare(ptr %all_ascii, !53, !DIExpression(), !63)
  %bom = alloca i64, align 8, !dbg !64
  store i64 0, ptr %bom, align 8, !dbg !64
    #dbg_declare(ptr %bom, !54, !DIExpression(), !65)
  %ge = icmp sge i64 %call, 3, !dbg !64
  %ge.i64 = zext i1 %ge to i64, !dbg !64
  %cond = trunc i64 %ge.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %s2 = load ptr, ptr %s, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !64
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !64
  %eq = icmp eq i64 %chr, 239, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %and.l = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %merge22
  %ifval23 = phi i64 [ %ifval, %merge22 ], [ 0, %else ], !dbg !66
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67
    #dbg_declare(ptr %i, !55, !DIExpression(), !68)
  br label %while.cond, !dbg !69

and.rhs:                                          ; preds = %then
  %s4 = load ptr, ptr %s, align 8, !dbg !64
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !64
  %chr6 = call i64 @byte_at(i64 %v.i645, i64 1), !dbg !64
  %eq7 = icmp eq i64 %chr6, 187, !dbg !64
  %eq.i648 = zext i1 %eq7 to i64, !dbg !64
  %and.r = trunc i64 %eq.i648 to i1, !dbg !64
  br label %and.merge, !dbg !64

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i648, %and.rhs ], !dbg !64
  %and.l9 = trunc i64 %and to i1, !dbg !64
  br i1 %and.l9, label %and.rhs10, label %and.merge11, !dbg !64

and.rhs10:                                        ; preds = %and.merge
  %s12 = load ptr, ptr %s, align 8, !dbg !64
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !64
  %chr14 = call i64 @byte_at(i64 %v.i6413, i64 2), !dbg !64
  %eq15 = icmp eq i64 %chr14, 191, !dbg !64
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !64
  %and.r17 = trunc i64 %eq.i6416 to i1, !dbg !64
  br label %and.merge11, !dbg !64

and.merge11:                                      ; preds = %and.rhs10, %and.merge
  %and18 = phi i64 [ 0, %and.merge ], [ %eq.i6416, %and.rhs10 ], !dbg !64
  %cond19 = trunc i64 %and18 to i1, !dbg !64
  br i1 %cond19, label %then20, label %else21, !dbg !64

then20:                                           ; preds = %and.merge11
  store i64 1, ptr %bom, align 8, !dbg !66
  br label %merge22, !dbg !66

else21:                                           ; preds = %and.merge11
  br label %merge22, !dbg !66

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !66
  br label %merge, !dbg !66

while.cond:                                       ; preds = %merge35, %merge
  %i24 = load i64, ptr %i, align 8, !dbg !69
  %lt = icmp slt i64 %i24, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond25, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %s26 = load ptr, ptr %s, align 8, !dbg !70
  %v.i6427 = ptrtoint ptr %s26 to i64, !dbg !70
  %i28 = load i64, ptr %i, align 8, !dbg !70
  %chr29 = call i64 @byte_at(i64 %v.i6427, i64 %i28), !dbg !70
  %b = alloca i64, align 8, !dbg !70
  store i64 %chr29, ptr %b, align 8, !dbg !70
    #dbg_declare(ptr %b, !56, !DIExpression(), !71)
  %ge30 = icmp sge i64 %chr29, 128, !dbg !70
  %ge.i6431 = zext i1 %ge30 to i64, !dbg !70
  %cond32 = trunc i64 %ge.i6431 to i1, !dbg !70
  br i1 %cond32, label %then33, label %else34, !dbg !70

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !72
  store i64 %call, ptr %field, align 8, !dbg !72
  %codepoints41 = load i64, ptr %codepoints, align 8, !dbg !72
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !72
  store i64 %codepoints41, ptr %field42, align 8, !dbg !72
  %all_ascii43 = load i64, ptr %all_ascii, align 8, !dbg !72
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !72
  store i64 %all_ascii43, ptr %field44, align 8, !dbg !72
  %bom45 = load i64, ptr %bom, align 8, !dbg !72
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !72
  store i64 %bom45, ptr %field46, align 8, !dbg !72
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !72
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !72
  ret ptr %ret.ptr, !dbg !72

then33:                                           ; preds = %while.body
  store i64 0, ptr %all_ascii, align 8, !dbg !73
  br label %merge35, !dbg !73

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !73

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !73
  %call37 = call i64 @uni_utf8_byte_length(i64 %chr29), !dbg !74
  %seq_len = alloca i64, align 8, !dbg !74
  store i64 %call37, ptr %seq_len, align 8, !dbg !74
    #dbg_declare(ptr %seq_len, !57, !DIExpression(), !75)
  %codepoints38 = load i64, ptr %codepoints, align 8, !dbg !76
  %add = add i64 %codepoints38, 1, !dbg !76
  store i64 %add, ptr %codepoints, align 8, !dbg !76
  %i39 = load i64, ptr %i, align 8, !dbg !77
  %add40 = add i64 %i39, %call37, !dbg !77
  store i64 %add40, ptr %i, align 8, !dbg !77
  br label %while.cond, !dbg !77
}

declare noalias ptr @malloc(i32)

define i64 @uni_byte_count(ptr %0) !dbg !78 {
entry:
  %s = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %s, align 8, !dbg !72
  %s1 = load ptr, ptr %s, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !79
  %call = call i64 @len(i64 %v.i64), !dbg !79
  ret i64 %call, !dbg !79
}

define ptr @uni_trim_left(ptr %0) !dbg !80 {
entry:
  %s = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %s, align 8, !dbg !79
  %s1 = load ptr, ptr %s, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !84
  %call = call i64 @len(i64 %v.i64), !dbg !84
  %slen = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %slen, align 8, !dbg !84
    #dbg_declare(ptr %slen, !82, !DIExpression(), !85)
  %eq = icmp eq i64 %call, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !87
  store i64 0, ptr %start, align 8, !dbg !87
    #dbg_declare(ptr %start, !83, !DIExpression(), !88)
  br label %while.cond, !dbg !89

while.cond:                                       ; preds = %merge11, %merge
  %start2 = load i64, ptr %start, align 8, !dbg !89
  %lt = icmp slt i64 %start2, %call, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond3, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !89
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !89
  %start6 = load i64, ptr %start, align 8, !dbg !89
  %chr = call i64 @byte_at(i64 %v.i645, i64 %start6), !dbg !89
  %call7 = call i1 @uni_is_space(i64 %chr), !dbg !89
  %p.i64 = zext i1 %call7 to i64, !dbg !89
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !89
  %not = zext i1 %not.cmp to i64, !dbg !89
  %cond8 = trunc i64 %not to i1, !dbg !89
  br i1 %cond8, label %then9, label %else10, !dbg !89

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !90

then9:                                            ; preds = %while.body
  %s12 = load ptr, ptr %s, align 8, !dbg !91
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !91
  %start14 = load i64, ptr %start, align 8, !dbg !91
  %call15 = call ptr @slice(i64 %v.i6413, i64 %start14, i64 %call), !dbg !91
  %r.i64 = ptrtoint ptr %call15 to i64, !dbg !91
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !91
  ret ptr %ret.ptr, !dbg !91

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !91

merge11:                                          ; preds = %else10
  %start16 = load i64, ptr %start, align 8, !dbg !92
  %add = add i64 %start16, 1, !dbg !92
  store i64 %add, ptr %start, align 8, !dbg !92
  br label %while.cond, !dbg !92
}

declare ptr @slice(ptr, i64, i64)

define ptr @uni_trim_right(ptr %0) !dbg !93 {
entry:
  %s = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %s, align 8, !dbg !90
  %s1 = load ptr, ptr %s, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !97
  %call = call i64 @len(i64 %v.i64), !dbg !97
  %slen = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %slen, align 8, !dbg !97
    #dbg_declare(ptr %slen, !95, !DIExpression(), !98)
  %eq = icmp eq i64 %call, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %end_pos = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %end_pos, align 8, !dbg !100
    #dbg_declare(ptr %end_pos, !96, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge11, %merge
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !102
  %gt = icmp sgt i64 %end_pos2, 0, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond3, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !102
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !102
  %end_pos6 = load i64, ptr %end_pos, align 8, !dbg !102
  %sub = sub i64 %end_pos6, 1, !dbg !102
  %chr = call i64 @byte_at(i64 %v.i645, i64 %sub), !dbg !102
  %call7 = call i1 @uni_is_space(i64 %chr), !dbg !102
  %p.i64 = zext i1 %call7 to i64, !dbg !102
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond8 = trunc i64 %not to i1, !dbg !102
  br i1 %cond8, label %then9, label %else10, !dbg !102

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !103

then9:                                            ; preds = %while.body
  %s12 = load ptr, ptr %s, align 8, !dbg !104
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !104
  %end_pos14 = load i64, ptr %end_pos, align 8, !dbg !104
  %call15 = call ptr @slice(i64 %v.i6413, i64 0, i64 %end_pos14), !dbg !104
  %r.i64 = ptrtoint ptr %call15 to i64, !dbg !104
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !104
  ret ptr %ret.ptr, !dbg !104

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !104

merge11:                                          ; preds = %else10
  %end_pos16 = load i64, ptr %end_pos, align 8, !dbg !105
  %sub17 = sub i64 %end_pos16, 1, !dbg !105
  store i64 %sub17, ptr %end_pos, align 8, !dbg !105
  br label %while.cond, !dbg !105
}

define ptr @uni_trim(ptr %0) !dbg !106 {
entry:
  %s = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %s, align 8, !dbg !103
  %s1 = load ptr, ptr %s, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !111
  %call = call i64 @len(i64 %v.i64), !dbg !111
  %slen = alloca i64, align 8, !dbg !111
  store i64 %call, ptr %slen, align 8, !dbg !111
    #dbg_declare(ptr %slen, !108, !DIExpression(), !112)
  %eq = icmp eq i64 %call, 0, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %cond = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !114
  store i64 0, ptr %start, align 8, !dbg !114
    #dbg_declare(ptr %start, !109, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %while.body, %merge
  %start2 = load i64, ptr %start, align 8, !dbg !116
  %lt = icmp slt i64 %start2, %call, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %and.l = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !116

while.body:                                       ; preds = %and.merge
  %start8 = load i64, ptr %start, align 8, !dbg !117
  %add = add i64 %start8, 1, !dbg !117
  store i64 %add, ptr %start, align 8, !dbg !117
  br label %while.cond, !dbg !117

while.end:                                        ; preds = %and.merge
  %start9 = load i64, ptr %start, align 8, !dbg !117
  %eq10 = icmp eq i64 %start9, %call, !dbg !117
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !117
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !117
  br i1 %cond12, label %then13, label %else14, !dbg !117

and.rhs:                                          ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !116
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !116
  %start5 = load i64, ptr %start, align 8, !dbg !116
  %chr = call i64 @byte_at(i64 %v.i644, i64 %start5), !dbg !116
  %call6 = call i1 @uni_is_space(i64 %chr), !dbg !116
  %p.i64 = zext i1 %call6 to i64, !dbg !116
  %and.r = trunc i64 %p.i64 to i1, !dbg !116
  br label %and.merge, !dbg !116

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %p.i64, %and.rhs ], !dbg !116
  %cond7 = trunc i64 %and to i1, !dbg !116
  br i1 %cond7, label %while.body, label %while.end, !dbg !116

then13:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !118

else14:                                           ; preds = %while.end
  br label %merge15, !dbg !118

merge15:                                          ; preds = %else14
  %end_pos = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %end_pos, align 8, !dbg !119
    #dbg_declare(ptr %end_pos, !110, !DIExpression(), !120)
  br label %while.cond16, !dbg !121

while.cond16:                                     ; preds = %while.body17, %merge15
  %end_pos19 = load i64, ptr %end_pos, align 8, !dbg !121
  %start20 = load i64, ptr %start, align 8, !dbg !121
  %gt = icmp sgt i64 %end_pos19, %start20, !dbg !121
  %gt.i64 = zext i1 %gt to i64, !dbg !121
  %and.l21 = trunc i64 %gt.i64 to i1, !dbg !121
  br i1 %and.l21, label %and.rhs22, label %and.merge23, !dbg !121

while.body17:                                     ; preds = %and.merge23
  %end_pos33 = load i64, ptr %end_pos, align 8, !dbg !122
  %sub34 = sub i64 %end_pos33, 1, !dbg !122
  store i64 %sub34, ptr %end_pos, align 8, !dbg !122
  br label %while.cond16, !dbg !122

while.end18:                                      ; preds = %and.merge23
  %s35 = load ptr, ptr %s, align 8, !dbg !123
  %v.i6436 = ptrtoint ptr %s35 to i64, !dbg !123
  %start37 = load i64, ptr %start, align 8, !dbg !123
  %end_pos38 = load i64, ptr %end_pos, align 8, !dbg !123
  %call39 = call ptr @slice(i64 %v.i6436, i64 %start37, i64 %end_pos38), !dbg !123
  %r.i64 = ptrtoint ptr %call39 to i64, !dbg !123
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !123
  ret ptr %ret.ptr, !dbg !123

and.rhs22:                                        ; preds = %while.cond16
  %s24 = load ptr, ptr %s, align 8, !dbg !121
  %v.i6425 = ptrtoint ptr %s24 to i64, !dbg !121
  %end_pos26 = load i64, ptr %end_pos, align 8, !dbg !121
  %sub = sub i64 %end_pos26, 1, !dbg !121
  %chr27 = call i64 @byte_at(i64 %v.i6425, i64 %sub), !dbg !121
  %call28 = call i1 @uni_is_space(i64 %chr27), !dbg !121
  %p.i6429 = zext i1 %call28 to i64, !dbg !121
  %and.r30 = trunc i64 %p.i6429 to i1, !dbg !121
  br label %and.merge23, !dbg !121

and.merge23:                                      ; preds = %and.rhs22, %while.cond16
  %and31 = phi i64 [ 0, %while.cond16 ], [ %p.i6429, %and.rhs22 ], !dbg !121
  %cond32 = trunc i64 %and31 to i1, !dbg !121
  br i1 %cond32, label %while.body17, label %while.end18, !dbg !121
}

define i1 @uni_starts_with(ptr %0, ptr %1) !dbg !124 {
entry:
  %s = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %s, align 8, !dbg !123
  %prefix = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %prefix, align 8, !dbg !123
  %prefix1 = load ptr, ptr %prefix, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %prefix1 to i64, !dbg !127
  %call = call i64 @len(i64 %v.i64), !dbg !127
  %plen = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %plen, align 8, !dbg !127
    #dbg_declare(ptr %plen, !126, !DIExpression(), !128)
  %s2 = load ptr, ptr %s, align 8, !dbg !127
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !127
  %call4 = call i64 @len(i64 %v.i643), !dbg !127
  %gt = icmp sgt i64 %call, %call4, !dbg !127
  %gt.i64 = zext i1 %gt to i64, !dbg !127
  %cond = trunc i64 %gt.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i1 false, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 0, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond5, label %then6, label %else7, !dbg !129

then6:                                            ; preds = %merge
  ret i1 true, !dbg !130

else7:                                            ; preds = %merge
  br label %merge8, !dbg !130

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131
  br label %for.cond, !dbg !131

for.cond:                                         ; preds = %for.inc, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !131
  %cmp = icmp slt i64 %i9, %call, !dbg !131
  br i1 %cmp, label %for.body, label %for.end, !dbg !131

for.body:                                         ; preds = %for.cond
  %s10 = load ptr, ptr %s, align 8, !dbg !131
  %v.i6411 = ptrtoint ptr %s10 to i64, !dbg !131
  %i12 = load i64, ptr %i, align 8, !dbg !131
  %chr = call i64 @byte_at(i64 %v.i6411, i64 %i12), !dbg !131
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !131
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !131
  %i15 = load i64, ptr %i, align 8, !dbg !131
  %chr16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !131
  %ne = icmp ne i64 %chr, %chr16, !dbg !131
  %ne.i64 = zext i1 %ne to i64, !dbg !131
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !131
  br i1 %cond17, label %then18, label %else19, !dbg !131

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !132
  %i.next = add i64 %i.cur, 1, !dbg !132
  store i64 %i.next, ptr %i, align 8, !dbg !132
  br label %for.cond, !dbg !132

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !133

then18:                                           ; preds = %for.body
  ret i1 false, !dbg !132

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !132

merge20:                                          ; preds = %else19
  br label %for.inc, !dbg !132
}

define i1 @uni_ends_with(ptr %0, ptr %1) !dbg !134 {
entry:
  %s = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %s, align 8, !dbg !133
  %suffix = alloca ptr, align 8, !dbg !133
  store ptr %1, ptr %suffix, align 8, !dbg !133
  %suffix1 = load ptr, ptr %suffix, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %suffix1 to i64, !dbg !138
  %call = call i64 @len(i64 %v.i64), !dbg !138
  %suflen = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %suflen, align 8, !dbg !138
    #dbg_declare(ptr %suflen, !136, !DIExpression(), !139)
  %s2 = load ptr, ptr %s, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !138
  %call4 = call i64 @len(i64 %v.i643), !dbg !138
  %gt = icmp sgt i64 %call, %call4, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret i1 false, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond5, label %then6, label %else7, !dbg !140

then6:                                            ; preds = %merge
  ret i1 true, !dbg !141

else7:                                            ; preds = %merge
  br label %merge8, !dbg !141

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !142
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !142
  %call11 = call i64 @len(i64 %v.i6410), !dbg !142
  %sub = sub i64 %call11, %call, !dbg !142
  %offset = alloca i64, align 8, !dbg !142
  store i64 %sub, ptr %offset, align 8, !dbg !142
    #dbg_declare(ptr %offset, !137, !DIExpression(), !143)
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144
  br label %for.cond, !dbg !144

for.cond:                                         ; preds = %for.inc, %merge8
  %i12 = load i64, ptr %i, align 8, !dbg !144
  %cmp = icmp slt i64 %i12, %call, !dbg !144
  br i1 %cmp, label %for.body, label %for.end, !dbg !144

for.body:                                         ; preds = %for.cond
  %s13 = load ptr, ptr %s, align 8, !dbg !144
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !144
  %i15 = load i64, ptr %i, align 8, !dbg !144
  %add = add i64 %sub, %i15, !dbg !144
  %chr = call i64 @byte_at(i64 %v.i6414, i64 %add), !dbg !144
  %suffix16 = load ptr, ptr %suffix, align 8, !dbg !144
  %v.i6417 = ptrtoint ptr %suffix16 to i64, !dbg !144
  %i18 = load i64, ptr %i, align 8, !dbg !144
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !144
  %ne = icmp ne i64 %chr, %chr19, !dbg !144
  %ne.i64 = zext i1 %ne to i64, !dbg !144
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !144
  br i1 %cond20, label %then21, label %else22, !dbg !144

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %i, align 8, !dbg !145
  %i.next = add i64 %i.cur, 1, !dbg !145
  store i64 %i.next, ptr %i, align 8, !dbg !145
  br label %for.cond, !dbg !145

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !146

then21:                                           ; preds = %for.body
  ret i1 false, !dbg !145

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !145

merge23:                                          ; preds = %else22
  br label %for.inc, !dbg !145
}

define i64 @uni_index_of(ptr %0, ptr %1) !dbg !147 {
entry:
  %s = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %s, align 8, !dbg !146
  %needle = alloca ptr, align 8, !dbg !146
  store ptr %1, ptr %needle, align 8, !dbg !146
  %s1 = load ptr, ptr %s, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !153
  %call = call i64 @len(i64 %v.i64), !dbg !153
  %slen = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %slen, align 8, !dbg !153
    #dbg_declare(ptr %slen, !149, !DIExpression(), !154)
  %needle2 = load ptr, ptr %needle, align 8, !dbg !155
  %v.i643 = ptrtoint ptr %needle2 to i64, !dbg !155
  %call4 = call i64 @len(i64 %v.i643), !dbg !155
  %nlen = alloca i64, align 8, !dbg !155
  store i64 %call4, ptr %nlen, align 8, !dbg !155
    #dbg_declare(ptr %nlen, !150, !DIExpression(), !156)
  %eq = icmp eq i64 %call4, 0, !dbg !155
  %eq.i64 = zext i1 %eq to i64, !dbg !155
  %cond = trunc i64 %eq.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  ret i64 0, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call4, %call, !dbg !157
  %gt.i64 = zext i1 %gt to i64, !dbg !157
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !157
  br i1 %cond5, label %then6, label %else7, !dbg !157

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !158

else7:                                            ; preds = %merge
  br label %merge8, !dbg !158

merge8:                                           ; preds = %else7
  %sub = sub i64 %call, %call4, !dbg !159
  %add = add i64 %sub, 1, !dbg !159
  %limit = alloca i64, align 8, !dbg !159
  store i64 %add, ptr %limit, align 8, !dbg !159
    #dbg_declare(ptr %limit, !151, !DIExpression(), !160)
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161
    #dbg_declare(ptr %i, !152, !DIExpression(), !162)
  br label %while.cond, !dbg !163

while.cond:                                       ; preds = %merge22, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !163
  %lt = icmp slt i64 %i9, %add, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond10, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %s11 = load ptr, ptr %s, align 8, !dbg !163
  %v.i6412 = ptrtoint ptr %s11 to i64, !dbg !163
  %i13 = load i64, ptr %i, align 8, !dbg !163
  %i14 = load i64, ptr %i, align 8, !dbg !163
  %add15 = add i64 %i14, %call4, !dbg !163
  %call16 = call ptr @slice(i64 %v.i6412, i64 %i13, i64 %add15), !dbg !163
  %r.i64 = ptrtoint ptr %call16 to i64, !dbg !163
  %needle17 = load ptr, ptr %needle, align 8, !dbg !163
  %v.i6418 = ptrtoint ptr %needle17 to i64, !dbg !163
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i6418), !dbg !163
  %cond19 = trunc i64 %streq to i1, !dbg !163
  br i1 %cond19, label %then20, label %else21, !dbg !163

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !164

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !165
  ret i64 %i23, !dbg !165

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !165

merge22:                                          ; preds = %else21
  %i24 = load i64, ptr %i, align 8, !dbg !166
  %add25 = add i64 %i24, 1, !dbg !166
  store i64 %add25, ptr %i, align 8, !dbg !166
  br label %while.cond, !dbg !166
}

declare i64 @str_eq(ptr, ptr)

define i1 @uni_contains(ptr %0, ptr %1) !dbg !167 {
entry:
  %s = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %s, align 8, !dbg !164
  %needle = alloca ptr, align 8, !dbg !164
  store ptr %1, ptr %needle, align 8, !dbg !164
  %s1 = load ptr, ptr %s, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !170
  %needle2 = load ptr, ptr %needle, align 8, !dbg !170
  %v.i643 = ptrtoint ptr %needle2 to i64, !dbg !170
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !170
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !170
  %call = call i64 @uni_index_of(ptr %a.ptr, ptr %a.ptr4), !dbg !170
  %idx = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %idx, align 8, !dbg !170
    #dbg_declare(ptr %idx, !169, !DIExpression(), !171)
  %ge = icmp sge i64 %call, 0, !dbg !170
  %ge.i64 = zext i1 %ge to i64, !dbg !170
  %cond = trunc i64 %ge.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  ret i1 true, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  ret i1 false, !dbg !173
}

define internal i64 @uni_byte_class(i64 %0) !dbg !174 {
entry:
  %b = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %b, align 8, !dbg !173
  %b1 = load i64, ptr %b, align 8, !dbg !173
  %eq = icmp eq i64 %b1, 32, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %or.l = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !173

or.rhs:                                           ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !173
  %eq3 = icmp eq i64 %b2, 9, !dbg !173
  %eq.i644 = zext i1 %eq3 to i64, !dbg !173
  br label %or.merge, !dbg !173

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i644, %or.rhs ], !dbg !173
  %or.l5 = trunc i64 %or to i1, !dbg !173
  br i1 %or.l5, label %or.merge7, label %or.rhs6, !dbg !173

or.rhs6:                                          ; preds = %or.merge
  %b8 = load i64, ptr %b, align 8, !dbg !173
  %eq9 = icmp eq i64 %b8, 10, !dbg !173
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !173
  br label %or.merge7, !dbg !173

or.merge7:                                        ; preds = %or.rhs6, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %eq.i6410, %or.rhs6 ], !dbg !173
  %or.l12 = trunc i64 %or11 to i1, !dbg !173
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !173

or.rhs13:                                         ; preds = %or.merge7
  %b15 = load i64, ptr %b, align 8, !dbg !173
  %eq16 = icmp eq i64 %b15, 13, !dbg !173
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !173
  br label %or.merge14, !dbg !173

or.merge14:                                       ; preds = %or.rhs13, %or.merge7
  %or18 = phi i64 [ 1, %or.merge7 ], [ %eq.i6417, %or.rhs13 ], !dbg !173
  %cond = trunc i64 %or18 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %or.merge14
  ret i64 1, !dbg !175

else:                                             ; preds = %or.merge14
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %b19 = load i64, ptr %b, align 8, !dbg !175
  %lt = icmp slt i64 %b19, 32, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %or.l20 = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !175

or.rhs21:                                         ; preds = %merge
  %b23 = load i64, ptr %b, align 8, !dbg !175
  %eq24 = icmp eq i64 %b23, 127, !dbg !175
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !175
  br label %or.merge22, !dbg !175

or.merge22:                                       ; preds = %or.rhs21, %merge
  %or26 = phi i64 [ 1, %merge ], [ %eq.i6425, %or.rhs21 ], !dbg !175
  %cond27 = trunc i64 %or26 to i1, !dbg !175
  br i1 %cond27, label %then28, label %else29, !dbg !175

then28:                                           ; preds = %or.merge22
  ret i64 0, !dbg !176

else29:                                           ; preds = %or.merge22
  br label %merge30, !dbg !176

merge30:                                          ; preds = %else29
  %b31 = load i64, ptr %b, align 8, !dbg !176
  %ge = icmp sge i64 %b31, 48, !dbg !176
  %ge.i64 = zext i1 %ge to i64, !dbg !176
  %and.l = trunc i64 %ge.i64 to i1, !dbg !176
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !176

and.rhs:                                          ; preds = %merge30
  %b32 = load i64, ptr %b, align 8, !dbg !176
  %le = icmp sle i64 %b32, 57, !dbg !176
  %le.i64 = zext i1 %le to i64, !dbg !176
  %and.r = trunc i64 %le.i64 to i1, !dbg !176
  br label %and.merge, !dbg !176

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %le.i64, %and.rhs ], !dbg !176
  %cond33 = trunc i64 %and to i1, !dbg !176
  br i1 %cond33, label %then34, label %else35, !dbg !176

then34:                                           ; preds = %and.merge
  ret i64 2, !dbg !177

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !177

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !177
  %ge38 = icmp sge i64 %b37, 65, !dbg !177
  %ge.i6439 = zext i1 %ge38 to i64, !dbg !177
  %and.l40 = trunc i64 %ge.i6439 to i1, !dbg !177
  br i1 %and.l40, label %and.rhs41, label %and.merge42, !dbg !177

and.rhs41:                                        ; preds = %merge36
  %b43 = load i64, ptr %b, align 8, !dbg !177
  %le44 = icmp sle i64 %b43, 90, !dbg !177
  %le.i6445 = zext i1 %le44 to i64, !dbg !177
  %and.r46 = trunc i64 %le.i6445 to i1, !dbg !177
  br label %and.merge42, !dbg !177

and.merge42:                                      ; preds = %and.rhs41, %merge36
  %and47 = phi i64 [ 0, %merge36 ], [ %le.i6445, %and.rhs41 ], !dbg !177
  %cond48 = trunc i64 %and47 to i1, !dbg !177
  br i1 %cond48, label %then49, label %else50, !dbg !177

then49:                                           ; preds = %and.merge42
  ret i64 3, !dbg !178

else50:                                           ; preds = %and.merge42
  br label %merge51, !dbg !178

merge51:                                          ; preds = %else50
  %b52 = load i64, ptr %b, align 8, !dbg !178
  %ge53 = icmp sge i64 %b52, 97, !dbg !178
  %ge.i6454 = zext i1 %ge53 to i64, !dbg !178
  %and.l55 = trunc i64 %ge.i6454 to i1, !dbg !178
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !178

and.rhs56:                                        ; preds = %merge51
  %b58 = load i64, ptr %b, align 8, !dbg !178
  %le59 = icmp sle i64 %b58, 122, !dbg !178
  %le.i6460 = zext i1 %le59 to i64, !dbg !178
  %and.r61 = trunc i64 %le.i6460 to i1, !dbg !178
  br label %and.merge57, !dbg !178

and.merge57:                                      ; preds = %and.rhs56, %merge51
  %and62 = phi i64 [ 0, %merge51 ], [ %le.i6460, %and.rhs56 ], !dbg !178
  %cond63 = trunc i64 %and62 to i1, !dbg !178
  br i1 %cond63, label %then64, label %else65, !dbg !178

then64:                                           ; preds = %and.merge57
  ret i64 3, !dbg !179

else65:                                           ; preds = %and.merge57
  br label %merge66, !dbg !179

merge66:                                          ; preds = %else65
  %b67 = load i64, ptr %b, align 8, !dbg !179
  %ge68 = icmp sge i64 %b67, 33, !dbg !179
  %ge.i6469 = zext i1 %ge68 to i64, !dbg !179
  %and.l70 = trunc i64 %ge.i6469 to i1, !dbg !179
  br i1 %and.l70, label %and.rhs71, label %and.merge72, !dbg !179

and.rhs71:                                        ; preds = %merge66
  %b73 = load i64, ptr %b, align 8, !dbg !179
  %le74 = icmp sle i64 %b73, 126, !dbg !179
  %le.i6475 = zext i1 %le74 to i64, !dbg !179
  %and.r76 = trunc i64 %le.i6475 to i1, !dbg !179
  br label %and.merge72, !dbg !179

and.merge72:                                      ; preds = %and.rhs71, %merge66
  %and77 = phi i64 [ 0, %merge66 ], [ %le.i6475, %and.rhs71 ], !dbg !179
  %cond78 = trunc i64 %and77 to i1, !dbg !179
  br i1 %cond78, label %then79, label %else80, !dbg !179

then79:                                           ; preds = %and.merge72
  ret i64 4, !dbg !180

else80:                                           ; preds = %and.merge72
  br label %merge81, !dbg !180

merge81:                                          ; preds = %else80
  ret i64 5, !dbg !181
}

define ptr @uni_char_class_name(i64 %0) !dbg !182 {
entry:
  %id = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %id, align 8, !dbg !181
  %id1 = load i64, ptr %id, align 8, !dbg !181
  %eq = icmp eq i64 %id1, 0, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !183
  %eq3 = icmp eq i64 %id2, 1, !dbg !183
  %eq.i644 = zext i1 %eq3 to i64, !dbg !183
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !183
  br i1 %cond5, label %then6, label %else7, !dbg !183

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !184

else7:                                            ; preds = %merge
  br label %merge8, !dbg !184

merge8:                                           ; preds = %else7
  %id9 = load i64, ptr %id, align 8, !dbg !184
  %eq10 = icmp eq i64 %id9, 2, !dbg !184
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !184
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !184
  br i1 %cond12, label %then13, label %else14, !dbg !184

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !185

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !185

merge15:                                          ; preds = %else14
  %id16 = load i64, ptr %id, align 8, !dbg !185
  %eq17 = icmp eq i64 %id16, 3, !dbg !185
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !185
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !185
  br i1 %cond19, label %then20, label %else21, !dbg !185

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !186

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !186

merge22:                                          ; preds = %else21
  %id23 = load i64, ptr %id, align 8, !dbg !186
  %eq24 = icmp eq i64 %id23, 4, !dbg !186
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !186
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !186
  br i1 %cond26, label %then27, label %else28, !dbg !186

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !187

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !187

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !188
}

define i64 @uni_count_bytes_matching(ptr %0, i64 %1) !dbg !189 {
entry:
  %s = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %s, align 8, !dbg !188
  %class_id = alloca i64, align 8, !dbg !188
  store i64 %1, ptr %class_id, align 8, !dbg !188
  %count = alloca i64, align 8, !dbg !192
  store i64 0, ptr %count, align 8, !dbg !192
    #dbg_declare(ptr %count, !191, !DIExpression(), !193)
  %s1 = load ptr, ptr %s, align 8, !dbg !194
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !194
  %call = call i64 @len(i64 %v.i64), !dbg !194
  %i = alloca i64, align 8, !dbg !194
  store i64 0, ptr %i, align 8, !dbg !194
  br label %for.cond, !dbg !194

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !194
  %cmp = icmp slt i64 %i2, %call, !dbg !194
  br i1 %cmp, label %for.body, label %for.end, !dbg !194

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !194
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !194
  %i5 = load i64, ptr %i, align 8, !dbg !194
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !194
  %call6 = call i64 @uni_byte_class(i64 %chr), !dbg !194
  %class_id7 = load i64, ptr %class_id, align 8, !dbg !194
  %eq = icmp eq i64 %call6, %class_id7, !dbg !194
  %eq.i64 = zext i1 %eq to i64, !dbg !194
  %cond = trunc i64 %eq.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !195
  %i.next = add i64 %i.cur, 1, !dbg !195
  store i64 %i.next, ptr %i, align 8, !dbg !195
  br label %for.cond, !dbg !195

for.end:                                          ; preds = %for.cond
  %count9 = load i64, ptr %count, align 8, !dbg !196
  ret i64 %count9, !dbg !196

then:                                             ; preds = %for.body
  %count8 = load i64, ptr %count, align 8, !dbg !195
  %add = add i64 %count8, 1, !dbg !195
  store i64 %add, ptr %count, align 8, !dbg !195
  br label %merge, !dbg !195

else:                                             ; preds = %for.body
  br label %merge, !dbg !195

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !195
  br label %for.inc, !dbg !195
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/unicode.vl", directory: ".")
!2 = distinct !DISubprogram(name: "uni_is_ascii_byte", linkageName: "uni_is_ascii_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 34, column: 9, scope: !2)
!6 = !DILocation(line: 36, column: 5, scope: !2)
!7 = distinct !DISubprogram(name: "uni_is_ascii", linkageName: "uni_is_ascii", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 39, column: 5, scope: !7)
!9 = !DILocation(line: 41, column: 13, scope: !7)
!10 = !DILocation(line: 44, column: 5, scope: !7)
!11 = distinct !DISubprogram(name: "uni_is_alpha", linkageName: "uni_is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 48, column: 9, scope: !11)
!13 = !DILocation(line: 51, column: 9, scope: !11)
!14 = !DILocation(line: 53, column: 5, scope: !11)
!15 = distinct !DISubprogram(name: "uni_is_digit", linkageName: "uni_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 57, column: 9, scope: !15)
!17 = !DILocation(line: 59, column: 5, scope: !15)
!18 = distinct !DISubprogram(name: "uni_is_alnum", linkageName: "uni_is_alnum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 63, column: 9, scope: !18)
!20 = !DILocation(line: 66, column: 9, scope: !18)
!21 = !DILocation(line: 68, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "uni_is_space", linkageName: "uni_is_space", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 71, column: 18, scope: !22)
!24 = !DILocation(line: 72, column: 17, scope: !22)
!25 = !DILocation(line: 73, column: 18, scope: !22)
!26 = !DILocation(line: 74, column: 18, scope: !22)
!27 = !DILocation(line: 75, column: 5, scope: !22)
!28 = distinct !DISubprogram(name: "uni_is_upper", linkageName: "uni_is_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 79, column: 9, scope: !28)
!30 = !DILocation(line: 81, column: 5, scope: !28)
!31 = distinct !DISubprogram(name: "uni_is_lower", linkageName: "uni_is_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 85, column: 9, scope: !31)
!33 = !DILocation(line: 87, column: 5, scope: !31)
!34 = distinct !DISubprogram(name: "uni_to_upper", linkageName: "uni_to_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 95, column: 9, scope: !34)
!36 = !DILocation(line: 97, column: 5, scope: !34)
!37 = distinct !DISubprogram(name: "uni_to_lower", linkageName: "uni_to_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 101, column: 9, scope: !37)
!39 = !DILocation(line: 103, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "uni_utf8_byte_length", linkageName: "uni_utf8_byte_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 111, column: 9, scope: !40)
!42 = !DILocation(line: 115, column: 9, scope: !40)
!43 = !DILocation(line: 119, column: 9, scope: !40)
!44 = !DILocation(line: 123, column: 9, scope: !40)
!45 = !DILocation(line: 127, column: 9, scope: !40)
!46 = !DILocation(line: 131, column: 9, scope: !40)
!47 = !DILocation(line: 133, column: 5, scope: !40)
!48 = distinct !DISubprogram(name: "uni_analyze", linkageName: "uni_analyze", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !52, !53, !54, !55, !56, !57}
!50 = !DILocalVariable(name: "slen", scope: !48, file: !1, line: 136, type: !51)
!51 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!52 = !DILocalVariable(name: "codepoints", scope: !48, file: !1, line: 137, type: !51)
!53 = !DILocalVariable(name: "all_ascii", scope: !48, file: !1, line: 138, type: !51)
!54 = !DILocalVariable(name: "bom", scope: !48, file: !1, line: 139, type: !51)
!55 = !DILocalVariable(name: "i", scope: !48, file: !1, line: 146, type: !51)
!56 = !DILocalVariable(name: "b", scope: !48, file: !1, line: 148, type: !51)
!57 = !DILocalVariable(name: "seq_len", scope: !48, file: !1, line: 152, type: !51)
!58 = !DILocation(line: 136, column: 5, scope: !48)
!59 = !DILocation(line: 136, scope: !48)
!60 = !DILocation(line: 137, column: 5, scope: !48)
!61 = !DILocation(line: 137, scope: !48)
!62 = !DILocation(line: 138, column: 5, scope: !48)
!63 = !DILocation(line: 138, scope: !48)
!64 = !DILocation(line: 139, column: 5, scope: !48)
!65 = !DILocation(line: 139, scope: !48)
!66 = !DILocation(line: 143, column: 17, scope: !48)
!67 = !DILocation(line: 146, column: 5, scope: !48)
!68 = !DILocation(line: 146, scope: !48)
!69 = !DILocation(line: 147, column: 5, scope: !48)
!70 = !DILocation(line: 148, column: 9, scope: !48)
!71 = !DILocation(line: 148, scope: !48)
!72 = !DILocation(line: 156, column: 5, scope: !48)
!73 = !DILocation(line: 150, column: 23, scope: !48)
!74 = !DILocation(line: 152, column: 9, scope: !48)
!75 = !DILocation(line: 152, scope: !48)
!76 = !DILocation(line: 153, column: 20, scope: !48)
!77 = !DILocation(line: 154, column: 11, scope: !48)
!78 = distinct !DISubprogram(name: "uni_byte_count", linkageName: "uni_byte_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 164, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "uni_trim_left", linkageName: "uni_trim_left", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "slen", scope: !80, file: !1, line: 171, type: !51)
!83 = !DILocalVariable(name: "start", scope: !80, file: !1, line: 175, type: !51)
!84 = !DILocation(line: 171, column: 5, scope: !80)
!85 = !DILocation(line: 171, scope: !80)
!86 = !DILocation(line: 173, column: 9, scope: !80)
!87 = !DILocation(line: 175, column: 5, scope: !80)
!88 = !DILocation(line: 175, scope: !80)
!89 = !DILocation(line: 176, column: 5, scope: !80)
!90 = !DILocation(line: 182, column: 5, scope: !80)
!91 = !DILocation(line: 178, column: 13, scope: !80)
!92 = !DILocation(line: 180, column: 15, scope: !80)
!93 = distinct !DISubprogram(name: "uni_trim_right", linkageName: "uni_trim_right", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96}
!95 = !DILocalVariable(name: "slen", scope: !93, file: !1, line: 185, type: !51)
!96 = !DILocalVariable(name: "end_pos", scope: !93, file: !1, line: 189, type: !51)
!97 = !DILocation(line: 185, column: 5, scope: !93)
!98 = !DILocation(line: 185, scope: !93)
!99 = !DILocation(line: 187, column: 9, scope: !93)
!100 = !DILocation(line: 189, column: 5, scope: !93)
!101 = !DILocation(line: 189, scope: !93)
!102 = !DILocation(line: 190, column: 5, scope: !93)
!103 = !DILocation(line: 196, column: 5, scope: !93)
!104 = !DILocation(line: 192, column: 13, scope: !93)
!105 = !DILocation(line: 194, column: 17, scope: !93)
!106 = distinct !DISubprogram(name: "uni_trim", linkageName: "uni_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110}
!108 = !DILocalVariable(name: "slen", scope: !106, file: !1, line: 199, type: !51)
!109 = !DILocalVariable(name: "start", scope: !106, file: !1, line: 203, type: !51)
!110 = !DILocalVariable(name: "end_pos", scope: !106, file: !1, line: 210, type: !51)
!111 = !DILocation(line: 199, column: 5, scope: !106)
!112 = !DILocation(line: 199, scope: !106)
!113 = !DILocation(line: 201, column: 9, scope: !106)
!114 = !DILocation(line: 203, column: 5, scope: !106)
!115 = !DILocation(line: 203, scope: !106)
!116 = !DILocation(line: 204, column: 5, scope: !106)
!117 = !DILocation(line: 205, column: 15, scope: !106)
!118 = !DILocation(line: 208, column: 9, scope: !106)
!119 = !DILocation(line: 210, column: 5, scope: !106)
!120 = !DILocation(line: 210, scope: !106)
!121 = !DILocation(line: 211, column: 5, scope: !106)
!122 = !DILocation(line: 212, column: 17, scope: !106)
!123 = !DILocation(line: 214, column: 5, scope: !106)
!124 = distinct !DISubprogram(name: "uni_starts_with", linkageName: "uni_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126}
!126 = !DILocalVariable(name: "plen", scope: !124, file: !1, line: 221, type: !51)
!127 = !DILocation(line: 221, column: 5, scope: !124)
!128 = !DILocation(line: 221, scope: !124)
!129 = !DILocation(line: 223, column: 9, scope: !124)
!130 = !DILocation(line: 226, column: 9, scope: !124)
!131 = !DILocation(line: 228, column: 5, scope: !124)
!132 = !DILocation(line: 230, column: 13, scope: !124)
!133 = !DILocation(line: 233, column: 5, scope: !124)
!134 = distinct !DISubprogram(name: "uni_ends_with", linkageName: "uni_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137}
!136 = !DILocalVariable(name: "suflen", scope: !134, file: !1, line: 236, type: !51)
!137 = !DILocalVariable(name: "offset", scope: !134, file: !1, line: 243, type: !51)
!138 = !DILocation(line: 236, column: 5, scope: !134)
!139 = !DILocation(line: 236, scope: !134)
!140 = !DILocation(line: 238, column: 9, scope: !134)
!141 = !DILocation(line: 241, column: 9, scope: !134)
!142 = !DILocation(line: 243, column: 5, scope: !134)
!143 = !DILocation(line: 243, scope: !134)
!144 = !DILocation(line: 244, column: 5, scope: !134)
!145 = !DILocation(line: 246, column: 13, scope: !134)
!146 = !DILocation(line: 249, column: 5, scope: !134)
!147 = distinct !DISubprogram(name: "uni_index_of", linkageName: "uni_index_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152}
!149 = !DILocalVariable(name: "slen", scope: !147, file: !1, line: 252, type: !51)
!150 = !DILocalVariable(name: "nlen", scope: !147, file: !1, line: 253, type: !51)
!151 = !DILocalVariable(name: "limit", scope: !147, file: !1, line: 260, type: !51)
!152 = !DILocalVariable(name: "i", scope: !147, file: !1, line: 261, type: !51)
!153 = !DILocation(line: 252, column: 5, scope: !147)
!154 = !DILocation(line: 252, scope: !147)
!155 = !DILocation(line: 253, column: 5, scope: !147)
!156 = !DILocation(line: 253, scope: !147)
!157 = !DILocation(line: 255, column: 9, scope: !147)
!158 = !DILocation(line: 258, column: 9, scope: !147)
!159 = !DILocation(line: 260, column: 5, scope: !147)
!160 = !DILocation(line: 260, scope: !147)
!161 = !DILocation(line: 261, column: 5, scope: !147)
!162 = !DILocation(line: 261, scope: !147)
!163 = !DILocation(line: 262, column: 5, scope: !147)
!164 = !DILocation(line: 268, column: 5, scope: !147)
!165 = !DILocation(line: 264, column: 13, scope: !147)
!166 = !DILocation(line: 266, column: 11, scope: !147)
!167 = distinct !DISubprogram(name: "uni_contains", linkageName: "uni_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169}
!169 = !DILocalVariable(name: "idx", scope: !167, file: !1, line: 271, type: !51)
!170 = !DILocation(line: 271, column: 5, scope: !167)
!171 = !DILocation(line: 271, scope: !167)
!172 = !DILocation(line: 273, column: 9, scope: !167)
!173 = !DILocation(line: 275, column: 5, scope: !167)
!174 = distinct !DISubprogram(name: "uni_byte_class", linkageName: "uni_byte_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!175 = !DILocation(line: 285, column: 9, scope: !174)
!176 = !DILocation(line: 289, column: 9, scope: !174)
!177 = !DILocation(line: 293, column: 9, scope: !174)
!178 = !DILocation(line: 297, column: 9, scope: !174)
!179 = !DILocation(line: 300, column: 9, scope: !174)
!180 = !DILocation(line: 304, column: 9, scope: !174)
!181 = !DILocation(line: 307, column: 5, scope: !174)
!182 = distinct !DISubprogram(name: "uni_char_class_name", linkageName: "uni_char_class_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!183 = !DILocation(line: 310, column: 18, scope: !182)
!184 = !DILocation(line: 311, column: 18, scope: !182)
!185 = !DILocation(line: 312, column: 18, scope: !182)
!186 = !DILocation(line: 313, column: 18, scope: !182)
!187 = !DILocation(line: 314, column: 18, scope: !182)
!188 = !DILocation(line: 315, column: 5, scope: !182)
!189 = distinct !DISubprogram(name: "uni_count_bytes_matching", linkageName: "uni_count_bytes_matching", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191}
!191 = !DILocalVariable(name: "count", scope: !189, file: !1, line: 318, type: !51)
!192 = !DILocation(line: 318, column: 5, scope: !189)
!193 = !DILocation(line: 318, scope: !189)
!194 = !DILocation(line: 319, column: 5, scope: !189)
!195 = !DILocation(line: 321, column: 19, scope: !189)
!196 = !DILocation(line: 324, column: 5, scope: !189)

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

declare i64 @println(i64)

define i64 @Utf8Info.__field_get_byte_length(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %byte_length = load i64, ptr %f.ptr, align 8
  ret i64 %byte_length
}

define i64 @Utf8Info.__field_set_byte_length(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_codepoint_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %codepoint_count = load i64, ptr %f.ptr, align 8
  ret i64 %codepoint_count
}

define i64 @Utf8Info.__field_set_codepoint_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_is_ascii(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_ascii = load i64, ptr %f.ptr, align 8
  ret i64 %is_ascii
}

define i64 @Utf8Info.__field_set_is_ascii(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Utf8Info.__field_get_has_bom(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_bom = load i64, ptr %f.ptr, align 8
  ret i64 %has_bom
}

define i64 @Utf8Info.__field_set_has_bom(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteRange.__field_get_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @ByteRange.__field_set_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteRange.__field_get_end_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %end_val = load i64, ptr %f.ptr, align 8
  ret i64 %end_val
}

define i64 @ByteRange.__field_set_end_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CharClass.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @CharClass.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CharClass.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CharClass.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @uni_is_ascii_byte(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8, !tbaa !5
  %ge = icmp sge i64 %b1, 0
  %ge.i64 = zext i1 %ge to i64
  %and.l = trunc i64 %ge.i64 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %lt = icmp slt i64 %b2, 128
  %lt.i64 = zext i1 %lt to i64
  %and.r = trunc i64 %lt.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !9

else:                                             ; preds = %and.merge
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  ret i64 0, !dbg !10
}

define i64 @uni_is_ascii(i64 %0) !dbg !11 {
entry:
  %s = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %s, align 8, !dbg !10
  %s1 = load i64, ptr %s, align 8, !dbg !12, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !12
  %i = alloca i64, align 8, !dbg !12
  store i64 0, ptr %i, align 8, !dbg !12
  br label %for.cond, !dbg !12

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !12
  %cmp = icmp slt i64 %i2, %call, !dbg !12
  br i1 %cmp, label %for.body, label %for.end, !dbg !12

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !12, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !12, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !12
  %call5 = call i64 @uni_is_ascii_byte(i64 %chr), !dbg !12
  %not.cmp = icmp eq i64 %call5, 0, !dbg !12
  %not = zext i1 %not.cmp to i64, !dbg !12
  %cond = trunc i64 %not to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !13
  %i.next = add i64 %i.cur, 1, !dbg !13
  store i64 %i.next, ptr %i, align 8, !dbg !13
  br label %for.cond, !dbg !13

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !14

then:                                             ; preds = %for.body
  ret i64 0, !dbg !13

else:                                             ; preds = %for.body
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  br label %for.inc, !dbg !13
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @uni_is_alpha(i64 %0) !dbg !15 {
entry:
  %b = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %b, align 8, !dbg !14
  %b1 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  %ge = icmp sge i64 %b1, 65, !dbg !14
  %ge.i64 = zext i1 %ge to i64, !dbg !14
  %and.l = trunc i64 %ge.i64 to i1, !dbg !14
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !14

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  %le = icmp sle i64 %b2, 90, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %and.r = trunc i64 %le.i64 to i1, !dbg !14
  br label %and.merge, !dbg !14

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !14
  %cond = trunc i64 %and to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !16

else:                                             ; preds = %and.merge
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %b3 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %ge4 = icmp sge i64 %b3, 97, !dbg !16
  %ge.i645 = zext i1 %ge4 to i64, !dbg !16
  %and.l6 = trunc i64 %ge.i645 to i1, !dbg !16
  br i1 %and.l6, label %and.rhs7, label %and.merge8, !dbg !16

and.rhs7:                                         ; preds = %merge
  %b9 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %le10 = icmp sle i64 %b9, 122, !dbg !16
  %le.i6411 = zext i1 %le10 to i64, !dbg !16
  %and.r12 = trunc i64 %le.i6411 to i1, !dbg !16
  br label %and.merge8, !dbg !16

and.merge8:                                       ; preds = %and.rhs7, %merge
  %and13 = phi i64 [ 0, %merge ], [ %le.i6411, %and.rhs7 ], !dbg !16
  %cond14 = trunc i64 %and13 to i1, !dbg !16
  br i1 %cond14, label %then15, label %else16, !dbg !16

then15:                                           ; preds = %and.merge8
  ret i64 1, !dbg !17

else16:                                           ; preds = %and.merge8
  br label %merge17, !dbg !17

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !18
}

define i64 @uni_is_digit(i64 %0) !dbg !19 {
entry:
  %b = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %b, align 8, !dbg !18
  %b1 = load i64, ptr %b, align 8, !dbg !18, !tbaa !5
  %ge = icmp sge i64 %b1, 48, !dbg !18
  %ge.i64 = zext i1 %ge to i64, !dbg !18
  %and.l = trunc i64 %ge.i64 to i1, !dbg !18
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !18

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !18, !tbaa !5
  %le = icmp sle i64 %b2, 57, !dbg !18
  %le.i64 = zext i1 %le to i64, !dbg !18
  %and.r = trunc i64 %le.i64 to i1, !dbg !18
  br label %and.merge, !dbg !18

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !18
  %cond = trunc i64 %and to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !20

else:                                             ; preds = %and.merge
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  ret i64 0, !dbg !21
}

define i64 @uni_is_alnum(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %b1 = load i64, ptr %b, align 8, !dbg !21, !tbaa !5
  %call = call i64 @uni_is_alpha(i64 %b1), !dbg !21
  %cond = trunc i64 %call to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 1, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !23, !tbaa !5
  %call3 = call i64 @uni_is_digit(i64 %b2), !dbg !23
  %cond4 = trunc i64 %call3 to i1, !dbg !23
  br i1 %cond4, label %then5, label %else6, !dbg !23

then5:                                            ; preds = %merge
  ret i64 1, !dbg !24

else6:                                            ; preds = %merge
  br label %merge7, !dbg !24

merge7:                                           ; preds = %else6
  ret i64 0, !dbg !25
}

define i64 @uni_is_space(i64 %0) !dbg !26 {
entry:
  %b = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %b, align 8, !dbg !25
  %b1 = load i64, ptr %b, align 8, !dbg !25, !tbaa !5
  %eq = icmp eq i64 %b1, 32, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 1, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !5
  %eq3 = icmp eq i64 %b2, 9, !dbg !27
  %eq.i644 = zext i1 %eq3 to i64, !dbg !27
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !27
  br i1 %cond5, label %then6, label %else7, !dbg !27

then6:                                            ; preds = %merge
  ret i64 1, !dbg !28

else7:                                            ; preds = %merge
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !28, !tbaa !5
  %eq10 = icmp eq i64 %b9, 10, !dbg !28
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !28
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !28
  br i1 %cond12, label %then13, label %else14, !dbg !28

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !29

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !29

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !29, !tbaa !5
  %eq17 = icmp eq i64 %b16, 13, !dbg !29
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !29
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !29
  br i1 %cond19, label %then20, label %else21, !dbg !29

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !30

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !30

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !31
}

define i64 @uni_is_upper(i64 %0) !dbg !32 {
entry:
  %b = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %b, align 8, !dbg !31
  %b1 = load i64, ptr %b, align 8, !dbg !31, !tbaa !5
  %ge = icmp sge i64 %b1, 65, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %and.l = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !31

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !31, !tbaa !5
  %le = icmp sle i64 %b2, 90, !dbg !31
  %le.i64 = zext i1 %le to i64, !dbg !31
  %and.r = trunc i64 %le.i64 to i1, !dbg !31
  br label %and.merge, !dbg !31

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !31
  %cond = trunc i64 %and to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !33

else:                                             ; preds = %and.merge
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  ret i64 0, !dbg !34
}

define i64 @uni_is_lower(i64 %0) !dbg !35 {
entry:
  %b = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %b, align 8, !dbg !34
  %b1 = load i64, ptr %b, align 8, !dbg !34, !tbaa !5
  %ge = icmp sge i64 %b1, 97, !dbg !34
  %ge.i64 = zext i1 %ge to i64, !dbg !34
  %and.l = trunc i64 %ge.i64 to i1, !dbg !34
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !34

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !34, !tbaa !5
  %le = icmp sle i64 %b2, 122, !dbg !34
  %le.i64 = zext i1 %le to i64, !dbg !34
  %and.r = trunc i64 %le.i64 to i1, !dbg !34
  br label %and.merge, !dbg !34

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !34
  %cond = trunc i64 %and to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !36

else:                                             ; preds = %and.merge
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  ret i64 0, !dbg !37
}

define i64 @uni_to_upper(i64 %0) !dbg !38 {
entry:
  %b = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %b, align 8, !dbg !37
  %b1 = load i64, ptr %b, align 8, !dbg !37, !tbaa !5
  %ge = icmp sge i64 %b1, 97, !dbg !37
  %ge.i64 = zext i1 %ge to i64, !dbg !37
  %and.l = trunc i64 %ge.i64 to i1, !dbg !37
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !37

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !37, !tbaa !5
  %le = icmp sle i64 %b2, 122, !dbg !37
  %le.i64 = zext i1 %le to i64, !dbg !37
  %and.r = trunc i64 %le.i64 to i1, !dbg !37
  br label %and.merge, !dbg !37

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !37
  %cond = trunc i64 %and to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %and.merge
  %b3 = load i64, ptr %b, align 8, !dbg !39, !tbaa !5
  %sub = sub i64 %b3, 32, !dbg !39
  ret i64 %sub, !dbg !39

else:                                             ; preds = %and.merge
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !40, !tbaa !5
  ret i64 %b4, !dbg !40
}

define i64 @uni_to_lower(i64 %0) !dbg !41 {
entry:
  %b = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %b, align 8, !dbg !40
  %b1 = load i64, ptr %b, align 8, !dbg !40, !tbaa !5
  %ge = icmp sge i64 %b1, 65, !dbg !40
  %ge.i64 = zext i1 %ge to i64, !dbg !40
  %and.l = trunc i64 %ge.i64 to i1, !dbg !40
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !40

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !40, !tbaa !5
  %le = icmp sle i64 %b2, 90, !dbg !40
  %le.i64 = zext i1 %le to i64, !dbg !40
  %and.r = trunc i64 %le.i64 to i1, !dbg !40
  br label %and.merge, !dbg !40

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !40
  %cond = trunc i64 %and to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %and.merge
  %b3 = load i64, ptr %b, align 8, !dbg !42, !tbaa !5
  %add = add i64 %b3, 32, !dbg !42
  ret i64 %add, !dbg !42

else:                                             ; preds = %and.merge
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !43, !tbaa !5
  ret i64 %b4, !dbg !43
}

define i64 @uni_utf8_byte_length(i64 %0) !dbg !44 {
entry:
  %lead_byte = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %lead_byte, align 8, !dbg !43
  %lead_byte1 = load i64, ptr %lead_byte, align 8, !dbg !43, !tbaa !5
  %lt = icmp slt i64 %lead_byte1, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 1, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %lead_byte2 = load i64, ptr %lead_byte, align 8, !dbg !45, !tbaa !5
  %lt3 = icmp slt i64 %lead_byte2, 128, !dbg !45
  %lt.i644 = zext i1 %lt3 to i64, !dbg !45
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !45
  br i1 %cond5, label %then6, label %else7, !dbg !45

then6:                                            ; preds = %merge
  ret i64 1, !dbg !46

else7:                                            ; preds = %merge
  br label %merge8, !dbg !46

merge8:                                           ; preds = %else7
  %lead_byte9 = load i64, ptr %lead_byte, align 8, !dbg !46, !tbaa !5
  %lt10 = icmp slt i64 %lead_byte9, 192, !dbg !46
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !46
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !46
  br i1 %cond12, label %then13, label %else14, !dbg !46

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !47

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !47

merge15:                                          ; preds = %else14
  %lead_byte16 = load i64, ptr %lead_byte, align 8, !dbg !47, !tbaa !5
  %lt17 = icmp slt i64 %lead_byte16, 224, !dbg !47
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !47
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !47
  br i1 %cond19, label %then20, label %else21, !dbg !47

then20:                                           ; preds = %merge15
  ret i64 2, !dbg !48

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !48

merge22:                                          ; preds = %else21
  %lead_byte23 = load i64, ptr %lead_byte, align 8, !dbg !48, !tbaa !5
  %lt24 = icmp slt i64 %lead_byte23, 240, !dbg !48
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !48
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !48
  br i1 %cond26, label %then27, label %else28, !dbg !48

then27:                                           ; preds = %merge22
  ret i64 3, !dbg !49

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !49

merge29:                                          ; preds = %else28
  %lead_byte30 = load i64, ptr %lead_byte, align 8, !dbg !49, !tbaa !5
  %lt31 = icmp slt i64 %lead_byte30, 248, !dbg !49
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !49
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !49
  br i1 %cond33, label %then34, label %else35, !dbg !49

then34:                                           ; preds = %merge29
  ret i64 4, !dbg !50

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !50

merge36:                                          ; preds = %else35
  ret i64 1, !dbg !51
}

define i64 @uni_analyze(i64 %0) !dbg !52 {
entry:
  %s = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %s, align 8, !dbg !51
  %s1 = load i64, ptr %s, align 8, !dbg !62, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !62
  %slen = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %slen, align 8, !dbg !62
    #dbg_declare(ptr %slen, !54, !DIExpression(), !63)
  %codepoints = alloca i64, align 8, !dbg !64
  store i64 0, ptr %codepoints, align 8, !dbg !64, !tbaa !5
    #dbg_declare(ptr %codepoints, !56, !DIExpression(), !65)
  %all_ascii = alloca i64, align 8, !dbg !66
  store i64 1, ptr %all_ascii, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %all_ascii, !57, !DIExpression(), !67)
  %bom = alloca i64, align 8, !dbg !68
  store i64 0, ptr %bom, align 8, !dbg !68, !tbaa !5
    #dbg_declare(ptr %bom, !58, !DIExpression(), !69)
  %ge = icmp sge i64 %call, 3, !dbg !68
  %ge.i64 = zext i1 %ge to i64, !dbg !68
  %cond = trunc i64 %ge.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %s2 = load i64, ptr %s, align 8, !dbg !68, !tbaa !5
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !68
  %eq = icmp eq i64 %chr, 239, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %and.l = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %merge19
  %ifval20 = phi i64 [ %ifval, %merge19 ], [ 0, %else ], !dbg !70
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %i, !59, !DIExpression(), !72)
  br label %while.cond, !dbg !73

and.rhs:                                          ; preds = %then
  %s3 = load i64, ptr %s, align 8, !dbg !68, !tbaa !5
  %chr4 = call i64 @byte_at(i64 %s3, i64 1), !dbg !68
  %eq5 = icmp eq i64 %chr4, 187, !dbg !68
  %eq.i646 = zext i1 %eq5 to i64, !dbg !68
  %and.r = trunc i64 %eq.i646 to i1, !dbg !68
  br label %and.merge, !dbg !68

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i646, %and.rhs ], !dbg !68
  %and.l7 = trunc i64 %and to i1, !dbg !68
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !68

and.rhs8:                                         ; preds = %and.merge
  %s10 = load i64, ptr %s, align 8, !dbg !68, !tbaa !5
  %chr11 = call i64 @byte_at(i64 %s10, i64 2), !dbg !68
  %eq12 = icmp eq i64 %chr11, 191, !dbg !68
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !68
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !68
  br label %and.merge9, !dbg !68

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and15 = phi i64 [ 0, %and.merge ], [ %eq.i6413, %and.rhs8 ], !dbg !68
  %cond16 = trunc i64 %and15 to i1, !dbg !68
  br i1 %cond16, label %then17, label %else18, !dbg !68

then17:                                           ; preds = %and.merge9
  store i64 1, ptr %bom, align 8, !dbg !70, !tbaa !5
  br label %merge19, !dbg !70

else18:                                           ; preds = %and.merge9
  br label %merge19, !dbg !70

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !70
  br label %merge, !dbg !70

while.cond:                                       ; preds = %merge31, %merge
  %i21 = load i64, ptr %i, align 8, !dbg !73, !tbaa !5
  %lt = icmp slt i64 %i21, %call, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond22, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %s23 = load i64, ptr %s, align 8, !dbg !74, !tbaa !5
  %i24 = load i64, ptr %i, align 8, !dbg !74, !tbaa !5
  %chr25 = call i64 @byte_at(i64 %s23, i64 %i24), !dbg !74
  %b = alloca i64, align 8, !dbg !74
  store i64 %chr25, ptr %b, align 8, !dbg !74
    #dbg_declare(ptr %b, !60, !DIExpression(), !75)
  %ge26 = icmp sge i64 %chr25, 128, !dbg !74
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !74
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !74
  br i1 %cond28, label %then29, label %else30, !dbg !74

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 %call, ptr %field, align 8, !dbg !76
  %codepoints37 = load i64, ptr %codepoints, align 8, !dbg !76, !tbaa !5
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 %codepoints37, ptr %field38, align 8, !dbg !76
  %all_ascii39 = load i64, ptr %all_ascii, align 8, !dbg !76, !tbaa !5
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 %all_ascii39, ptr %field40, align 8, !dbg !76
  %bom41 = load i64, ptr %bom, align 8, !dbg !76, !tbaa !5
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !76
  store i64 %bom41, ptr %field42, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  ret i64 %struct.i64, !dbg !76

then29:                                           ; preds = %while.body
  store i64 0, ptr %all_ascii, align 8, !dbg !77, !tbaa !5
  br label %merge31, !dbg !77

else30:                                           ; preds = %while.body
  br label %merge31, !dbg !77

merge31:                                          ; preds = %else30, %then29
  %ifval32 = phi i64 [ 0, %then29 ], [ 0, %else30 ], !dbg !77
  %call33 = call i64 @uni_utf8_byte_length(i64 %chr25), !dbg !78
  %seq_len = alloca i64, align 8, !dbg !78
  store i64 %call33, ptr %seq_len, align 8, !dbg !78
    #dbg_declare(ptr %seq_len, !61, !DIExpression(), !79)
  %codepoints34 = load i64, ptr %codepoints, align 8, !dbg !80, !tbaa !5
  %add = add i64 %codepoints34, 1, !dbg !80
  store i64 %add, ptr %codepoints, align 8, !dbg !80, !tbaa !5
  %i35 = load i64, ptr %i, align 8, !dbg !81, !tbaa !5
  %add36 = add i64 %i35, %call33, !dbg !81
  store i64 %add36, ptr %i, align 8, !dbg !81, !tbaa !5
  br label %while.cond, !dbg !81
}

declare noalias ptr @malloc(i32)

define i64 @uni_byte_count(i64 %0) !dbg !82 {
entry:
  %s = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %s, align 8, !dbg !76
  %s1 = load i64, ptr %s, align 8, !dbg !83, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !83
  ret i64 %call, !dbg !83
}

define i64 @uni_trim_left(i64 %0) !dbg !84 {
entry:
  %s = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %s, align 8, !dbg !83
  %s1 = load i64, ptr %s, align 8, !dbg !88, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !88
  %slen = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %slen, align 8, !dbg !88
    #dbg_declare(ptr %slen, !86, !DIExpression(), !89)
  %eq = icmp eq i64 %call, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !91
  store i64 0, ptr %start, align 8, !dbg !91, !tbaa !5
    #dbg_declare(ptr %start, !87, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge10, %merge
  %start2 = load i64, ptr %start, align 8, !dbg !93, !tbaa !5
  %lt = icmp slt i64 %start2, %call, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond3, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !93, !tbaa !5
  %start5 = load i64, ptr %start, align 8, !dbg !93, !tbaa !5
  %chr = call i64 @byte_at(i64 %s4, i64 %start5), !dbg !93
  %call6 = call i64 @uni_is_space(i64 %chr), !dbg !93
  %not.cmp = icmp eq i64 %call6, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %cond7 = trunc i64 %not to i1, !dbg !93
  br i1 %cond7, label %then8, label %else9, !dbg !93

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !94

then8:                                            ; preds = %while.body
  %s11 = load i64, ptr %s, align 8, !dbg !95, !tbaa !5
  %start12 = load i64, ptr %start, align 8, !dbg !95, !tbaa !5
  %call13 = call i64 @slice(i64 %s11, i64 %start12, i64 %call), !dbg !95
  ret i64 %call13, !dbg !95

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !95

merge10:                                          ; preds = %else9
  %start14 = load i64, ptr %start, align 8, !dbg !96, !tbaa !5
  %add = add i64 %start14, 1, !dbg !96
  store i64 %add, ptr %start, align 8, !dbg !96, !tbaa !5
  br label %while.cond, !dbg !96
}

declare i64 @slice(i64, i64, i64)

define i64 @uni_trim_right(i64 %0) !dbg !97 {
entry:
  %s = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %s, align 8, !dbg !94
  %s1 = load i64, ptr %s, align 8, !dbg !101, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !101
  %slen = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %slen, align 8, !dbg !101
    #dbg_declare(ptr %slen, !99, !DIExpression(), !102)
  %eq = icmp eq i64 %call, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %end_pos = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %end_pos, align 8, !dbg !104, !tbaa !5
    #dbg_declare(ptr %end_pos, !100, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %merge10, %merge
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !106, !tbaa !5
  %gt = icmp sgt i64 %end_pos2, 0, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond3, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !106, !tbaa !5
  %end_pos5 = load i64, ptr %end_pos, align 8, !dbg !106, !tbaa !5
  %sub = sub i64 %end_pos5, 1, !dbg !106
  %chr = call i64 @byte_at(i64 %s4, i64 %sub), !dbg !106
  %call6 = call i64 @uni_is_space(i64 %chr), !dbg !106
  %not.cmp = icmp eq i64 %call6, 0, !dbg !106
  %not = zext i1 %not.cmp to i64, !dbg !106
  %cond7 = trunc i64 %not to i1, !dbg !106
  br i1 %cond7, label %then8, label %else9, !dbg !106

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !107

then8:                                            ; preds = %while.body
  %s11 = load i64, ptr %s, align 8, !dbg !108, !tbaa !5
  %end_pos12 = load i64, ptr %end_pos, align 8, !dbg !108, !tbaa !5
  %call13 = call i64 @slice(i64 %s11, i64 0, i64 %end_pos12), !dbg !108
  ret i64 %call13, !dbg !108

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !108

merge10:                                          ; preds = %else9
  %end_pos14 = load i64, ptr %end_pos, align 8, !dbg !109, !tbaa !5
  %sub15 = sub i64 %end_pos14, 1, !dbg !109
  store i64 %sub15, ptr %end_pos, align 8, !dbg !109, !tbaa !5
  br label %while.cond, !dbg !109
}

define i64 @uni_trim(i64 %0) !dbg !110 {
entry:
  %s = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %s, align 8, !dbg !107
  %s1 = load i64, ptr %s, align 8, !dbg !115, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !115
  %slen = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %slen, align 8, !dbg !115
    #dbg_declare(ptr %slen, !112, !DIExpression(), !116)
  %eq = icmp eq i64 %call, 0, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %cond = trunc i64 %eq.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !118
  store i64 0, ptr %start, align 8, !dbg !118, !tbaa !5
    #dbg_declare(ptr %start, !113, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %while.body, %merge
  %start2 = load i64, ptr %start, align 8, !dbg !120, !tbaa !5
  %lt = icmp slt i64 %start2, %call, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %and.l = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !120

while.body:                                       ; preds = %and.merge
  %start7 = load i64, ptr %start, align 8, !dbg !121, !tbaa !5
  %add = add i64 %start7, 1, !dbg !121
  store i64 %add, ptr %start, align 8, !dbg !121, !tbaa !5
  br label %while.cond, !dbg !121

while.end:                                        ; preds = %and.merge
  %start8 = load i64, ptr %start, align 8, !dbg !121, !tbaa !5
  %eq9 = icmp eq i64 %start8, %call, !dbg !121
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !121
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !121
  br i1 %cond11, label %then12, label %else13, !dbg !121

and.rhs:                                          ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !120, !tbaa !5
  %start4 = load i64, ptr %start, align 8, !dbg !120, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %start4), !dbg !120
  %call5 = call i64 @uni_is_space(i64 %chr), !dbg !120
  %and.r = trunc i64 %call5 to i1, !dbg !120
  br label %and.merge, !dbg !120

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %call5, %and.rhs ], !dbg !120
  %cond6 = trunc i64 %and to i1, !dbg !120
  br i1 %cond6, label %while.body, label %while.end, !dbg !120

then12:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !122

else13:                                           ; preds = %while.end
  br label %merge14, !dbg !122

merge14:                                          ; preds = %else13
  %end_pos = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %end_pos, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %end_pos, !114, !DIExpression(), !124)
  br label %while.cond15, !dbg !125

while.cond15:                                     ; preds = %while.body16, %merge14
  %end_pos18 = load i64, ptr %end_pos, align 8, !dbg !125, !tbaa !5
  %start19 = load i64, ptr %start, align 8, !dbg !125, !tbaa !5
  %gt = icmp sgt i64 %end_pos18, %start19, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %and.l20 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %and.l20, label %and.rhs21, label %and.merge22, !dbg !125

while.body16:                                     ; preds = %and.merge22
  %end_pos30 = load i64, ptr %end_pos, align 8, !dbg !126, !tbaa !5
  %sub31 = sub i64 %end_pos30, 1, !dbg !126
  store i64 %sub31, ptr %end_pos, align 8, !dbg !126, !tbaa !5
  br label %while.cond15, !dbg !126

while.end17:                                      ; preds = %and.merge22
  %s32 = load i64, ptr %s, align 8, !dbg !127, !tbaa !5
  %start33 = load i64, ptr %start, align 8, !dbg !127, !tbaa !5
  %end_pos34 = load i64, ptr %end_pos, align 8, !dbg !127, !tbaa !5
  %call35 = call i64 @slice(i64 %s32, i64 %start33, i64 %end_pos34), !dbg !127
  ret i64 %call35, !dbg !127

and.rhs21:                                        ; preds = %while.cond15
  %s23 = load i64, ptr %s, align 8, !dbg !125, !tbaa !5
  %end_pos24 = load i64, ptr %end_pos, align 8, !dbg !125, !tbaa !5
  %sub = sub i64 %end_pos24, 1, !dbg !125
  %chr25 = call i64 @byte_at(i64 %s23, i64 %sub), !dbg !125
  %call26 = call i64 @uni_is_space(i64 %chr25), !dbg !125
  %and.r27 = trunc i64 %call26 to i1, !dbg !125
  br label %and.merge22, !dbg !125

and.merge22:                                      ; preds = %and.rhs21, %while.cond15
  %and28 = phi i64 [ 0, %while.cond15 ], [ %call26, %and.rhs21 ], !dbg !125
  %cond29 = trunc i64 %and28 to i1, !dbg !125
  br i1 %cond29, label %while.body16, label %while.end17, !dbg !125
}

define i64 @uni_starts_with(i64 %0, i64 %1) !dbg !128 {
entry:
  %s = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %s, align 8, !dbg !127
  %prefix = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %prefix, align 8, !dbg !127
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !131, !tbaa !5
  %call = call i64 @len(i64 %prefix1), !dbg !131
  %plen = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %plen, align 8, !dbg !131
    #dbg_declare(ptr %plen, !130, !DIExpression(), !132)
  %s2 = load i64, ptr %s, align 8, !dbg !131, !tbaa !5
  %call3 = call i64 @len(i64 %s2), !dbg !131
  %gt = icmp sgt i64 %call, %call3, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  ret i64 0, !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 0, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond4, label %then5, label %else6, !dbg !133

then5:                                            ; preds = %merge
  ret i64 1, !dbg !134

else6:                                            ; preds = %merge
  br label %merge7, !dbg !134

merge7:                                           ; preds = %else6
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.cond:                                         ; preds = %for.inc, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !135
  %cmp = icmp slt i64 %i8, %call, !dbg !135
  br i1 %cmp, label %for.body, label %for.end, !dbg !135

for.body:                                         ; preds = %for.cond
  %s9 = load i64, ptr %s, align 8, !dbg !135, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  %chr = call i64 @byte_at(i64 %s9, i64 %i10), !dbg !135
  %prefix11 = load i64, ptr %prefix, align 8, !dbg !135, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  %chr13 = call i64 @byte_at(i64 %prefix11, i64 %i12), !dbg !135
  %ne = icmp ne i64 %chr, %chr13, !dbg !135
  %ne.i64 = zext i1 %ne to i64, !dbg !135
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !135
  br i1 %cond14, label %then15, label %else16, !dbg !135

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !136
  %i.next = add i64 %i.cur, 1, !dbg !136
  store i64 %i.next, ptr %i, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !137

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !136

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !136

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !136
}

define i64 @uni_ends_with(i64 %0, i64 %1) !dbg !138 {
entry:
  %s = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %s, align 8, !dbg !137
  %suffix = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %suffix, align 8, !dbg !137
  %suffix1 = load i64, ptr %suffix, align 8, !dbg !142, !tbaa !5
  %call = call i64 @len(i64 %suffix1), !dbg !142
  %suflen = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %suflen, align 8, !dbg !142
    #dbg_declare(ptr %suflen, !140, !DIExpression(), !143)
  %s2 = load i64, ptr %s, align 8, !dbg !142, !tbaa !5
  %call3 = call i64 @len(i64 %s2), !dbg !142
  %gt = icmp sgt i64 %call, %call3, !dbg !142
  %gt.i64 = zext i1 %gt to i64, !dbg !142
  %cond = trunc i64 %gt.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 0, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %eq = icmp eq i64 %call, 0, !dbg !144
  %eq.i64 = zext i1 %eq to i64, !dbg !144
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !144
  br i1 %cond4, label %then5, label %else6, !dbg !144

then5:                                            ; preds = %merge
  ret i64 1, !dbg !145

else6:                                            ; preds = %merge
  br label %merge7, !dbg !145

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !146, !tbaa !5
  %call9 = call i64 @len(i64 %s8), !dbg !146
  %sub = sub i64 %call9, %call, !dbg !146
  %offset = alloca i64, align 8, !dbg !146
  store i64 %sub, ptr %offset, align 8, !dbg !146
    #dbg_declare(ptr %offset, !141, !DIExpression(), !147)
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148
  br label %for.cond, !dbg !148

for.cond:                                         ; preds = %for.inc, %merge7
  %i10 = load i64, ptr %i, align 8, !dbg !148
  %cmp = icmp slt i64 %i10, %call, !dbg !148
  br i1 %cmp, label %for.body, label %for.end, !dbg !148

for.body:                                         ; preds = %for.cond
  %s11 = load i64, ptr %s, align 8, !dbg !148, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !148, !tbaa !5
  %add = add i64 %sub, %i12, !dbg !148
  %chr = call i64 @byte_at(i64 %s11, i64 %add), !dbg !148
  %suffix13 = load i64, ptr %suffix, align 8, !dbg !148, !tbaa !5
  %i14 = load i64, ptr %i, align 8, !dbg !148, !tbaa !5
  %chr15 = call i64 @byte_at(i64 %suffix13, i64 %i14), !dbg !148
  %ne = icmp ne i64 %chr, %chr15, !dbg !148
  %ne.i64 = zext i1 %ne to i64, !dbg !148
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !148
  br i1 %cond16, label %then17, label %else18, !dbg !148

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !149
  %i.next = add i64 %i.cur, 1, !dbg !149
  store i64 %i.next, ptr %i, align 8, !dbg !149
  br label %for.cond, !dbg !149

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !150

then17:                                           ; preds = %for.body
  ret i64 0, !dbg !149

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !149

merge19:                                          ; preds = %else18
  br label %for.inc, !dbg !149
}

define i64 @uni_index_of(i64 %0, i64 %1) !dbg !151 {
entry:
  %s = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %s, align 8, !dbg !150
  %needle = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %needle, align 8, !dbg !150
  %s1 = load i64, ptr %s, align 8, !dbg !157, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !157
  %slen = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %slen, align 8, !dbg !157
    #dbg_declare(ptr %slen, !153, !DIExpression(), !158)
  %needle2 = load i64, ptr %needle, align 8, !dbg !159, !tbaa !5
  %call3 = call i64 @len(i64 %needle2), !dbg !159
  %nlen = alloca i64, align 8, !dbg !159
  store i64 %call3, ptr %nlen, align 8, !dbg !159
    #dbg_declare(ptr %nlen, !154, !DIExpression(), !160)
  %eq = icmp eq i64 %call3, 0, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %entry
  ret i64 0, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call3, %call, !dbg !161
  %gt.i64 = zext i1 %gt to i64, !dbg !161
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !161
  br i1 %cond4, label %then5, label %else6, !dbg !161

then5:                                            ; preds = %merge
  ret i64 -1, !dbg !162

else6:                                            ; preds = %merge
  br label %merge7, !dbg !162

merge7:                                           ; preds = %else6
  %sub = sub i64 %call, %call3, !dbg !163
  %add = add i64 %sub, 1, !dbg !163
  %limit = alloca i64, align 8, !dbg !163
  store i64 %add, ptr %limit, align 8, !dbg !163
    #dbg_declare(ptr %limit, !155, !DIExpression(), !164)
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165, !tbaa !5
    #dbg_declare(ptr %i, !156, !DIExpression(), !166)
  br label %while.cond, !dbg !167

while.cond:                                       ; preds = %merge19, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !167, !tbaa !5
  %lt = icmp slt i64 %i8, %add, !dbg !167
  %lt.i64 = zext i1 %lt to i64, !dbg !167
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !167
  br i1 %cond9, label %while.body, label %while.end, !dbg !167

while.body:                                       ; preds = %while.cond
  %s10 = load i64, ptr %s, align 8, !dbg !167, !tbaa !5
  %i11 = load i64, ptr %i, align 8, !dbg !167, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !167, !tbaa !5
  %add13 = add i64 %i12, %call3, !dbg !167
  %call14 = call i64 @slice(i64 %s10, i64 %i11, i64 %add13), !dbg !167
  %needle15 = load i64, ptr %needle, align 8, !dbg !167, !tbaa !5
  %streq = call i64 @str_eq(i64 %call14, i64 %needle15), !dbg !167
  %cond16 = trunc i64 %streq to i1, !dbg !167
  br i1 %cond16, label %then17, label %else18, !dbg !167

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !168

then17:                                           ; preds = %while.body
  %i20 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  ret i64 %i20, !dbg !169

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !169

merge19:                                          ; preds = %else18
  %i21 = load i64, ptr %i, align 8, !dbg !170, !tbaa !5
  %add22 = add i64 %i21, 1, !dbg !170
  store i64 %add22, ptr %i, align 8, !dbg !170, !tbaa !5
  br label %while.cond, !dbg !170
}

declare i64 @str_eq(i64, i64)

define i64 @uni_contains(i64 %0, i64 %1) !dbg !171 {
entry:
  %s = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %s, align 8, !dbg !168
  %needle = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %needle, align 8, !dbg !168
  %s1 = load i64, ptr %s, align 8, !dbg !174, !tbaa !5
  %needle2 = load i64, ptr %needle, align 8, !dbg !174, !tbaa !5
  %call = call i64 @uni_index_of(i64 %s1, i64 %needle2), !dbg !174
  %idx = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %idx, align 8, !dbg !174
    #dbg_declare(ptr %idx, !173, !DIExpression(), !175)
  %ge = icmp sge i64 %call, 0, !dbg !174
  %ge.i64 = zext i1 %ge to i64, !dbg !174
  %cond = trunc i64 %ge.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  ret i64 1, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  ret i64 0, !dbg !177
}

define internal i64 @uni_byte_class(i64 %0) !dbg !178 {
entry:
  %b = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %b, align 8, !dbg !177
  %b1 = load i64, ptr %b, align 8, !dbg !177, !tbaa !5
  %eq = icmp eq i64 %b1, 32, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %or.l = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !177

or.rhs:                                           ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !177, !tbaa !5
  %eq3 = icmp eq i64 %b2, 9, !dbg !177
  %eq.i644 = zext i1 %eq3 to i64, !dbg !177
  br label %or.merge, !dbg !177

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i644, %or.rhs ], !dbg !177
  %or.l5 = trunc i64 %or to i1, !dbg !177
  br i1 %or.l5, label %or.merge7, label %or.rhs6, !dbg !177

or.rhs6:                                          ; preds = %or.merge
  %b8 = load i64, ptr %b, align 8, !dbg !177, !tbaa !5
  %eq9 = icmp eq i64 %b8, 10, !dbg !177
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !177
  br label %or.merge7, !dbg !177

or.merge7:                                        ; preds = %or.rhs6, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %eq.i6410, %or.rhs6 ], !dbg !177
  %or.l12 = trunc i64 %or11 to i1, !dbg !177
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !177

or.rhs13:                                         ; preds = %or.merge7
  %b15 = load i64, ptr %b, align 8, !dbg !177, !tbaa !5
  %eq16 = icmp eq i64 %b15, 13, !dbg !177
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !177
  br label %or.merge14, !dbg !177

or.merge14:                                       ; preds = %or.rhs13, %or.merge7
  %or18 = phi i64 [ 1, %or.merge7 ], [ %eq.i6417, %or.rhs13 ], !dbg !177
  %cond = trunc i64 %or18 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %or.merge14
  ret i64 1, !dbg !179

else:                                             ; preds = %or.merge14
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %b19 = load i64, ptr %b, align 8, !dbg !179, !tbaa !5
  %lt = icmp slt i64 %b19, 32, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %or.l20 = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !179

or.rhs21:                                         ; preds = %merge
  %b23 = load i64, ptr %b, align 8, !dbg !179, !tbaa !5
  %eq24 = icmp eq i64 %b23, 127, !dbg !179
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !179
  br label %or.merge22, !dbg !179

or.merge22:                                       ; preds = %or.rhs21, %merge
  %or26 = phi i64 [ 1, %merge ], [ %eq.i6425, %or.rhs21 ], !dbg !179
  %cond27 = trunc i64 %or26 to i1, !dbg !179
  br i1 %cond27, label %then28, label %else29, !dbg !179

then28:                                           ; preds = %or.merge22
  ret i64 0, !dbg !180

else29:                                           ; preds = %or.merge22
  br label %merge30, !dbg !180

merge30:                                          ; preds = %else29
  %b31 = load i64, ptr %b, align 8, !dbg !180, !tbaa !5
  %ge = icmp sge i64 %b31, 48, !dbg !180
  %ge.i64 = zext i1 %ge to i64, !dbg !180
  %and.l = trunc i64 %ge.i64 to i1, !dbg !180
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !180

and.rhs:                                          ; preds = %merge30
  %b32 = load i64, ptr %b, align 8, !dbg !180, !tbaa !5
  %le = icmp sle i64 %b32, 57, !dbg !180
  %le.i64 = zext i1 %le to i64, !dbg !180
  %and.r = trunc i64 %le.i64 to i1, !dbg !180
  br label %and.merge, !dbg !180

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %le.i64, %and.rhs ], !dbg !180
  %cond33 = trunc i64 %and to i1, !dbg !180
  br i1 %cond33, label %then34, label %else35, !dbg !180

then34:                                           ; preds = %and.merge
  ret i64 2, !dbg !181

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !181

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !181, !tbaa !5
  %ge38 = icmp sge i64 %b37, 65, !dbg !181
  %ge.i6439 = zext i1 %ge38 to i64, !dbg !181
  %and.l40 = trunc i64 %ge.i6439 to i1, !dbg !181
  br i1 %and.l40, label %and.rhs41, label %and.merge42, !dbg !181

and.rhs41:                                        ; preds = %merge36
  %b43 = load i64, ptr %b, align 8, !dbg !181, !tbaa !5
  %le44 = icmp sle i64 %b43, 90, !dbg !181
  %le.i6445 = zext i1 %le44 to i64, !dbg !181
  %and.r46 = trunc i64 %le.i6445 to i1, !dbg !181
  br label %and.merge42, !dbg !181

and.merge42:                                      ; preds = %and.rhs41, %merge36
  %and47 = phi i64 [ 0, %merge36 ], [ %le.i6445, %and.rhs41 ], !dbg !181
  %cond48 = trunc i64 %and47 to i1, !dbg !181
  br i1 %cond48, label %then49, label %else50, !dbg !181

then49:                                           ; preds = %and.merge42
  ret i64 3, !dbg !182

else50:                                           ; preds = %and.merge42
  br label %merge51, !dbg !182

merge51:                                          ; preds = %else50
  %b52 = load i64, ptr %b, align 8, !dbg !182, !tbaa !5
  %ge53 = icmp sge i64 %b52, 97, !dbg !182
  %ge.i6454 = zext i1 %ge53 to i64, !dbg !182
  %and.l55 = trunc i64 %ge.i6454 to i1, !dbg !182
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !182

and.rhs56:                                        ; preds = %merge51
  %b58 = load i64, ptr %b, align 8, !dbg !182, !tbaa !5
  %le59 = icmp sle i64 %b58, 122, !dbg !182
  %le.i6460 = zext i1 %le59 to i64, !dbg !182
  %and.r61 = trunc i64 %le.i6460 to i1, !dbg !182
  br label %and.merge57, !dbg !182

and.merge57:                                      ; preds = %and.rhs56, %merge51
  %and62 = phi i64 [ 0, %merge51 ], [ %le.i6460, %and.rhs56 ], !dbg !182
  %cond63 = trunc i64 %and62 to i1, !dbg !182
  br i1 %cond63, label %then64, label %else65, !dbg !182

then64:                                           ; preds = %and.merge57
  ret i64 3, !dbg !183

else65:                                           ; preds = %and.merge57
  br label %merge66, !dbg !183

merge66:                                          ; preds = %else65
  %b67 = load i64, ptr %b, align 8, !dbg !183, !tbaa !5
  %ge68 = icmp sge i64 %b67, 33, !dbg !183
  %ge.i6469 = zext i1 %ge68 to i64, !dbg !183
  %and.l70 = trunc i64 %ge.i6469 to i1, !dbg !183
  br i1 %and.l70, label %and.rhs71, label %and.merge72, !dbg !183

and.rhs71:                                        ; preds = %merge66
  %b73 = load i64, ptr %b, align 8, !dbg !183, !tbaa !5
  %le74 = icmp sle i64 %b73, 126, !dbg !183
  %le.i6475 = zext i1 %le74 to i64, !dbg !183
  %and.r76 = trunc i64 %le.i6475 to i1, !dbg !183
  br label %and.merge72, !dbg !183

and.merge72:                                      ; preds = %and.rhs71, %merge66
  %and77 = phi i64 [ 0, %merge66 ], [ %le.i6475, %and.rhs71 ], !dbg !183
  %cond78 = trunc i64 %and77 to i1, !dbg !183
  br i1 %cond78, label %then79, label %else80, !dbg !183

then79:                                           ; preds = %and.merge72
  ret i64 4, !dbg !184

else80:                                           ; preds = %and.merge72
  br label %merge81, !dbg !184

merge81:                                          ; preds = %else80
  ret i64 5, !dbg !185
}

define i64 @uni_char_class_name(i64 %0) !dbg !186 {
entry:
  %id = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %id, align 8, !dbg !185
  %id1 = load i64, ptr %id, align 8, !dbg !185, !tbaa !5
  %eq = icmp eq i64 %id1, 0, !dbg !185
  %eq.i64 = zext i1 %eq to i64, !dbg !185
  %cond = trunc i64 %eq.i64 to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !187, !tbaa !5
  %eq3 = icmp eq i64 %id2, 1, !dbg !187
  %eq.i644 = zext i1 %eq3 to i64, !dbg !187
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !187
  br i1 %cond5, label %then6, label %else7, !dbg !187

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !188

else7:                                            ; preds = %merge
  br label %merge8, !dbg !188

merge8:                                           ; preds = %else7
  %id9 = load i64, ptr %id, align 8, !dbg !188, !tbaa !5
  %eq10 = icmp eq i64 %id9, 2, !dbg !188
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !188
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !188
  br i1 %cond12, label %then13, label %else14, !dbg !188

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !189

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !189

merge15:                                          ; preds = %else14
  %id16 = load i64, ptr %id, align 8, !dbg !189, !tbaa !5
  %eq17 = icmp eq i64 %id16, 3, !dbg !189
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !189
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !189
  br i1 %cond19, label %then20, label %else21, !dbg !189

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !190

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !190

merge22:                                          ; preds = %else21
  %id23 = load i64, ptr %id, align 8, !dbg !190, !tbaa !5
  %eq24 = icmp eq i64 %id23, 4, !dbg !190
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !190
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !190
  br i1 %cond26, label %then27, label %else28, !dbg !190

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !191

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !191

merge29:                                          ; preds = %else28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !192
}

define i64 @uni_count_bytes_matching(i64 %0, i64 %1) !dbg !193 {
entry:
  %s = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %s, align 8, !dbg !192
  %class_id = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %class_id, align 8, !dbg !192
  %count = alloca i64, align 8, !dbg !196
  store i64 0, ptr %count, align 8, !dbg !196, !tbaa !5
    #dbg_declare(ptr %count, !195, !DIExpression(), !197)
  %s1 = load i64, ptr %s, align 8, !dbg !198, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !198
  %i = alloca i64, align 8, !dbg !198
  store i64 0, ptr %i, align 8, !dbg !198
  br label %for.cond, !dbg !198

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !198
  %cmp = icmp slt i64 %i2, %call, !dbg !198
  br i1 %cmp, label %for.body, label %for.end, !dbg !198

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !198, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !198, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !198
  %call5 = call i64 @uni_byte_class(i64 %chr), !dbg !198
  %class_id6 = load i64, ptr %class_id, align 8, !dbg !198, !tbaa !5
  %eq = icmp eq i64 %call5, %class_id6, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %cond = trunc i64 %eq.i64 to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !199
  %i.next = add i64 %i.cur, 1, !dbg !199
  store i64 %i.next, ptr %i, align 8, !dbg !199
  br label %for.cond, !dbg !199

for.end:                                          ; preds = %for.cond
  %count8 = load i64, ptr %count, align 8, !dbg !200, !tbaa !5
  ret i64 %count8, !dbg !200

then:                                             ; preds = %for.body
  %count7 = load i64, ptr %count, align 8, !dbg !199, !tbaa !5
  %add = add i64 %count7, 1, !dbg !199
  store i64 %add, ptr %count, align 8, !dbg !199, !tbaa !5
  br label %merge, !dbg !199

else:                                             ; preds = %for.body
  br label %merge, !dbg !199

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !199
  br label %for.inc, !dbg !199
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/unicode.vl", directory: ".")
!2 = distinct !DISubprogram(name: "uni_is_ascii_byte", linkageName: "uni_is_ascii_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 34, column: 9, scope: !2)
!10 = !DILocation(line: 36, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "uni_is_ascii", linkageName: "uni_is_ascii", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 39, column: 5, scope: !11)
!13 = !DILocation(line: 41, column: 13, scope: !11)
!14 = !DILocation(line: 44, column: 5, scope: !11)
!15 = distinct !DISubprogram(name: "uni_is_alpha", linkageName: "uni_is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 48, column: 9, scope: !15)
!17 = !DILocation(line: 51, column: 9, scope: !15)
!18 = !DILocation(line: 53, column: 5, scope: !15)
!19 = distinct !DISubprogram(name: "uni_is_digit", linkageName: "uni_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 57, column: 9, scope: !19)
!21 = !DILocation(line: 59, column: 5, scope: !19)
!22 = distinct !DISubprogram(name: "uni_is_alnum", linkageName: "uni_is_alnum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 63, column: 9, scope: !22)
!24 = !DILocation(line: 66, column: 9, scope: !22)
!25 = !DILocation(line: 68, column: 5, scope: !22)
!26 = distinct !DISubprogram(name: "uni_is_space", linkageName: "uni_is_space", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 71, column: 18, scope: !26)
!28 = !DILocation(line: 72, column: 17, scope: !26)
!29 = !DILocation(line: 73, column: 18, scope: !26)
!30 = !DILocation(line: 74, column: 18, scope: !26)
!31 = !DILocation(line: 75, column: 5, scope: !26)
!32 = distinct !DISubprogram(name: "uni_is_upper", linkageName: "uni_is_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 79, column: 9, scope: !32)
!34 = !DILocation(line: 81, column: 5, scope: !32)
!35 = distinct !DISubprogram(name: "uni_is_lower", linkageName: "uni_is_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 85, column: 9, scope: !35)
!37 = !DILocation(line: 87, column: 5, scope: !35)
!38 = distinct !DISubprogram(name: "uni_to_upper", linkageName: "uni_to_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 95, column: 9, scope: !38)
!40 = !DILocation(line: 97, column: 5, scope: !38)
!41 = distinct !DISubprogram(name: "uni_to_lower", linkageName: "uni_to_lower", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 101, column: 9, scope: !41)
!43 = !DILocation(line: 103, column: 5, scope: !41)
!44 = distinct !DISubprogram(name: "uni_utf8_byte_length", linkageName: "uni_utf8_byte_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 111, column: 9, scope: !44)
!46 = !DILocation(line: 115, column: 9, scope: !44)
!47 = !DILocation(line: 119, column: 9, scope: !44)
!48 = !DILocation(line: 123, column: 9, scope: !44)
!49 = !DILocation(line: 127, column: 9, scope: !44)
!50 = !DILocation(line: 131, column: 9, scope: !44)
!51 = !DILocation(line: 133, column: 5, scope: !44)
!52 = distinct !DISubprogram(name: "uni_analyze", linkageName: "uni_analyze", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !56, !57, !58, !59, !60, !61}
!54 = !DILocalVariable(name: "slen", scope: !52, file: !1, line: 136, type: !55)
!55 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!56 = !DILocalVariable(name: "codepoints", scope: !52, file: !1, line: 137, type: !55)
!57 = !DILocalVariable(name: "all_ascii", scope: !52, file: !1, line: 138, type: !55)
!58 = !DILocalVariable(name: "bom", scope: !52, file: !1, line: 139, type: !55)
!59 = !DILocalVariable(name: "i", scope: !52, file: !1, line: 146, type: !55)
!60 = !DILocalVariable(name: "b", scope: !52, file: !1, line: 148, type: !55)
!61 = !DILocalVariable(name: "seq_len", scope: !52, file: !1, line: 152, type: !55)
!62 = !DILocation(line: 136, column: 5, scope: !52)
!63 = !DILocation(line: 136, scope: !52)
!64 = !DILocation(line: 137, column: 5, scope: !52)
!65 = !DILocation(line: 137, scope: !52)
!66 = !DILocation(line: 138, column: 5, scope: !52)
!67 = !DILocation(line: 138, scope: !52)
!68 = !DILocation(line: 139, column: 5, scope: !52)
!69 = !DILocation(line: 139, scope: !52)
!70 = !DILocation(line: 143, column: 17, scope: !52)
!71 = !DILocation(line: 146, column: 5, scope: !52)
!72 = !DILocation(line: 146, scope: !52)
!73 = !DILocation(line: 147, column: 5, scope: !52)
!74 = !DILocation(line: 148, column: 9, scope: !52)
!75 = !DILocation(line: 148, scope: !52)
!76 = !DILocation(line: 156, column: 5, scope: !52)
!77 = !DILocation(line: 150, column: 23, scope: !52)
!78 = !DILocation(line: 152, column: 9, scope: !52)
!79 = !DILocation(line: 152, scope: !52)
!80 = !DILocation(line: 153, column: 20, scope: !52)
!81 = !DILocation(line: 154, column: 11, scope: !52)
!82 = distinct !DISubprogram(name: "uni_byte_count", linkageName: "uni_byte_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 164, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "uni_trim_left", linkageName: "uni_trim_left", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "slen", scope: !84, file: !1, line: 171, type: !55)
!87 = !DILocalVariable(name: "start", scope: !84, file: !1, line: 175, type: !55)
!88 = !DILocation(line: 171, column: 5, scope: !84)
!89 = !DILocation(line: 171, scope: !84)
!90 = !DILocation(line: 173, column: 9, scope: !84)
!91 = !DILocation(line: 175, column: 5, scope: !84)
!92 = !DILocation(line: 175, scope: !84)
!93 = !DILocation(line: 176, column: 5, scope: !84)
!94 = !DILocation(line: 182, column: 5, scope: !84)
!95 = !DILocation(line: 178, column: 13, scope: !84)
!96 = !DILocation(line: 180, column: 15, scope: !84)
!97 = distinct !DISubprogram(name: "uni_trim_right", linkageName: "uni_trim_right", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100}
!99 = !DILocalVariable(name: "slen", scope: !97, file: !1, line: 185, type: !55)
!100 = !DILocalVariable(name: "end_pos", scope: !97, file: !1, line: 189, type: !55)
!101 = !DILocation(line: 185, column: 5, scope: !97)
!102 = !DILocation(line: 185, scope: !97)
!103 = !DILocation(line: 187, column: 9, scope: !97)
!104 = !DILocation(line: 189, column: 5, scope: !97)
!105 = !DILocation(line: 189, scope: !97)
!106 = !DILocation(line: 190, column: 5, scope: !97)
!107 = !DILocation(line: 196, column: 5, scope: !97)
!108 = !DILocation(line: 192, column: 13, scope: !97)
!109 = !DILocation(line: 194, column: 17, scope: !97)
!110 = distinct !DISubprogram(name: "uni_trim", linkageName: "uni_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113, !114}
!112 = !DILocalVariable(name: "slen", scope: !110, file: !1, line: 199, type: !55)
!113 = !DILocalVariable(name: "start", scope: !110, file: !1, line: 203, type: !55)
!114 = !DILocalVariable(name: "end_pos", scope: !110, file: !1, line: 210, type: !55)
!115 = !DILocation(line: 199, column: 5, scope: !110)
!116 = !DILocation(line: 199, scope: !110)
!117 = !DILocation(line: 201, column: 9, scope: !110)
!118 = !DILocation(line: 203, column: 5, scope: !110)
!119 = !DILocation(line: 203, scope: !110)
!120 = !DILocation(line: 204, column: 5, scope: !110)
!121 = !DILocation(line: 205, column: 15, scope: !110)
!122 = !DILocation(line: 208, column: 9, scope: !110)
!123 = !DILocation(line: 210, column: 5, scope: !110)
!124 = !DILocation(line: 210, scope: !110)
!125 = !DILocation(line: 211, column: 5, scope: !110)
!126 = !DILocation(line: 212, column: 17, scope: !110)
!127 = !DILocation(line: 214, column: 5, scope: !110)
!128 = distinct !DISubprogram(name: "uni_starts_with", linkageName: "uni_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130}
!130 = !DILocalVariable(name: "plen", scope: !128, file: !1, line: 221, type: !55)
!131 = !DILocation(line: 221, column: 5, scope: !128)
!132 = !DILocation(line: 221, scope: !128)
!133 = !DILocation(line: 223, column: 9, scope: !128)
!134 = !DILocation(line: 226, column: 9, scope: !128)
!135 = !DILocation(line: 228, column: 5, scope: !128)
!136 = !DILocation(line: 230, column: 13, scope: !128)
!137 = !DILocation(line: 233, column: 5, scope: !128)
!138 = distinct !DISubprogram(name: "uni_ends_with", linkageName: "uni_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "suflen", scope: !138, file: !1, line: 236, type: !55)
!141 = !DILocalVariable(name: "offset", scope: !138, file: !1, line: 243, type: !55)
!142 = !DILocation(line: 236, column: 5, scope: !138)
!143 = !DILocation(line: 236, scope: !138)
!144 = !DILocation(line: 238, column: 9, scope: !138)
!145 = !DILocation(line: 241, column: 9, scope: !138)
!146 = !DILocation(line: 243, column: 5, scope: !138)
!147 = !DILocation(line: 243, scope: !138)
!148 = !DILocation(line: 244, column: 5, scope: !138)
!149 = !DILocation(line: 246, column: 13, scope: !138)
!150 = !DILocation(line: 249, column: 5, scope: !138)
!151 = distinct !DISubprogram(name: "uni_index_of", linkageName: "uni_index_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155, !156}
!153 = !DILocalVariable(name: "slen", scope: !151, file: !1, line: 252, type: !55)
!154 = !DILocalVariable(name: "nlen", scope: !151, file: !1, line: 253, type: !55)
!155 = !DILocalVariable(name: "limit", scope: !151, file: !1, line: 260, type: !55)
!156 = !DILocalVariable(name: "i", scope: !151, file: !1, line: 261, type: !55)
!157 = !DILocation(line: 252, column: 5, scope: !151)
!158 = !DILocation(line: 252, scope: !151)
!159 = !DILocation(line: 253, column: 5, scope: !151)
!160 = !DILocation(line: 253, scope: !151)
!161 = !DILocation(line: 255, column: 9, scope: !151)
!162 = !DILocation(line: 258, column: 9, scope: !151)
!163 = !DILocation(line: 260, column: 5, scope: !151)
!164 = !DILocation(line: 260, scope: !151)
!165 = !DILocation(line: 261, column: 5, scope: !151)
!166 = !DILocation(line: 261, scope: !151)
!167 = !DILocation(line: 262, column: 5, scope: !151)
!168 = !DILocation(line: 268, column: 5, scope: !151)
!169 = !DILocation(line: 264, column: 13, scope: !151)
!170 = !DILocation(line: 266, column: 11, scope: !151)
!171 = distinct !DISubprogram(name: "uni_contains", linkageName: "uni_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173}
!173 = !DILocalVariable(name: "idx", scope: !171, file: !1, line: 271, type: !55)
!174 = !DILocation(line: 271, column: 5, scope: !171)
!175 = !DILocation(line: 271, scope: !171)
!176 = !DILocation(line: 273, column: 9, scope: !171)
!177 = !DILocation(line: 275, column: 5, scope: !171)
!178 = distinct !DISubprogram(name: "uni_byte_class", linkageName: "uni_byte_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!179 = !DILocation(line: 285, column: 9, scope: !178)
!180 = !DILocation(line: 289, column: 9, scope: !178)
!181 = !DILocation(line: 293, column: 9, scope: !178)
!182 = !DILocation(line: 297, column: 9, scope: !178)
!183 = !DILocation(line: 300, column: 9, scope: !178)
!184 = !DILocation(line: 304, column: 9, scope: !178)
!185 = !DILocation(line: 307, column: 5, scope: !178)
!186 = distinct !DISubprogram(name: "uni_char_class_name", linkageName: "uni_char_class_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = !DILocation(line: 310, column: 18, scope: !186)
!188 = !DILocation(line: 311, column: 18, scope: !186)
!189 = !DILocation(line: 312, column: 18, scope: !186)
!190 = !DILocation(line: 313, column: 18, scope: !186)
!191 = !DILocation(line: 314, column: 18, scope: !186)
!192 = !DILocation(line: 315, column: 5, scope: !186)
!193 = distinct !DISubprogram(name: "uni_count_bytes_matching", linkageName: "uni_count_bytes_matching", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "count", scope: !193, file: !1, line: 318, type: !55)
!196 = !DILocation(line: 318, column: 5, scope: !193)
!197 = !DILocation(line: 318, scope: !193)
!198 = !DILocation(line: 319, column: 5, scope: !193)
!199 = !DILocation(line: 321, column: 19, scope: !193)
!200 = !DILocation(line: 324, column: 5, scope: !193)

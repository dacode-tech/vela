; ModuleID = 'bootstrap/stage2/src/checker/narrowing.vl'
source_filename = "bootstrap/stage2/src/checker/narrowing.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_I8 = external global i64
@TYPE_I16 = external global i64
@TYPE_I32 = external global i64
@TYPE_I64 = external global i64
@TYPE_U8 = external global i64
@TYPE_U16 = external global i64
@TYPE_U32 = external global i64
@TYPE_U64 = external global i64
@TYPE_F32 = external global i64
@TYPE_F64 = external global i64
@SIZE_8 = constant i64 8
@SIZE_16 = constant i64 16
@SIZE_32 = constant i64 32
@SIZE_64 = constant i64 64
@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"type mismatch\00" }>
@.vstr.55 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"implicit sign conversion; use explicit cast\00" }>
@.vstr.56 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"implicit narrowing from float to integer; use explicit cast\00" }>
@.vstr.57 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"implicit narrowing; use explicit cast\00" }>

define i64 @integer_bit_size(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8
  %s.ptr = inttoptr i64 %payload to ptr
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %field, align 8
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

match.next:                                       ; preds = %entry
  br label %match.arm66, !dbg !10

then:                                             ; preds = %match.arm
  ret i64 8, !dbg !11

else:                                             ; preds = %match.arm
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !11
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !11
  %name4 = load i64, ptr %field3, align 8, !dbg !11
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !11
  %cond6 = trunc i64 %streq5 to i1, !dbg !11
  br i1 %cond6, label %then7, label %else8, !dbg !11

then7:                                            ; preds = %merge
  ret i64 8, !dbg !12

else8:                                            ; preds = %merge
  br label %merge9, !dbg !12

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !12
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !12
  %name12 = load i64, ptr %field11, align 8, !dbg !12
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !12
  %cond14 = trunc i64 %streq13 to i1, !dbg !12
  br i1 %cond14, label %then15, label %else16, !dbg !12

then15:                                           ; preds = %merge9
  ret i64 8, !dbg !13

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !13

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !13
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !13
  %name20 = load i64, ptr %field19, align 8, !dbg !13
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !13
  %cond22 = trunc i64 %streq21 to i1, !dbg !13
  br i1 %cond22, label %then23, label %else24, !dbg !13

then23:                                           ; preds = %merge17
  ret i64 16, !dbg !14

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !14

merge25:                                          ; preds = %else24
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !14
  %field27 = getelementptr inbounds nuw { i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !14
  %name28 = load i64, ptr %field27, align 8, !dbg !14
  %streq29 = call i64 @str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !14
  %cond30 = trunc i64 %streq29 to i1, !dbg !14
  br i1 %cond30, label %then31, label %else32, !dbg !14

then31:                                           ; preds = %merge25
  ret i64 16, !dbg !15

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !15

merge33:                                          ; preds = %else32
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !15
  %field35 = getelementptr inbounds nuw { i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !15
  %name36 = load i64, ptr %field35, align 8, !dbg !15
  %streq37 = call i64 @str_eq(i64 %name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !15
  %cond38 = trunc i64 %streq37 to i1, !dbg !15
  br i1 %cond38, label %then39, label %else40, !dbg !15

then39:                                           ; preds = %merge33
  ret i64 32, !dbg !16

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !16

merge41:                                          ; preds = %else40
  %s.ptr42 = inttoptr i64 %payload to ptr, !dbg !16
  %field43 = getelementptr inbounds nuw { i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !16
  %name44 = load i64, ptr %field43, align 8, !dbg !16
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !16
  %cond46 = trunc i64 %streq45 to i1, !dbg !16
  br i1 %cond46, label %then47, label %else48, !dbg !16

then47:                                           ; preds = %merge41
  ret i64 32, !dbg !17

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !17

merge49:                                          ; preds = %else48
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !17
  %field51 = getelementptr inbounds nuw { i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !17
  %name52 = load i64, ptr %field51, align 8, !dbg !17
  %streq53 = call i64 @str_eq(i64 %name52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !17
  %cond54 = trunc i64 %streq53 to i1, !dbg !17
  br i1 %cond54, label %then55, label %else56, !dbg !17

then55:                                           ; preds = %merge49
  ret i64 64, !dbg !18

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !18

merge57:                                          ; preds = %else56
  %s.ptr58 = inttoptr i64 %payload to ptr, !dbg !18
  %field59 = getelementptr inbounds nuw { i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !18
  %name60 = load i64, ptr %field59, align 8, !dbg !18
  %streq61 = call i64 @str_eq(i64 %name60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !18
  %cond62 = trunc i64 %streq61 to i1, !dbg !18
  br i1 %cond62, label %then63, label %else64, !dbg !18

then63:                                           ; preds = %merge57
  ret i64 64, !dbg !19

else64:                                           ; preds = %merge57
  br label %merge65, !dbg !19

merge65:                                          ; preds = %else64
  ret i64 0, !dbg !10

match.arm66:                                      ; preds = %match.next
  ret i64 0, !dbg !9
}

declare i64 @str_eq(i64, i64)

define i64 @float_bit_size(i64 %0) !dbg !20 {
entry:
  %t = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %t, align 8, !dbg !9
  %t1 = load i64, ptr %t, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %t1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !9
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !9
  %name = load i64, ptr %field, align 8, !dbg !9
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !9
  %cond = trunc i64 %streq to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

match.next:                                       ; preds = %entry
  br label %match.arm10, !dbg !22

then:                                             ; preds = %match.arm
  ret i64 32, !dbg !23

else:                                             ; preds = %match.arm
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !23
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !23
  %name4 = load i64, ptr %field3, align 8, !dbg !23
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !23
  %cond6 = trunc i64 %streq5 to i1, !dbg !23
  br i1 %cond6, label %then7, label %else8, !dbg !23

then7:                                            ; preds = %merge
  ret i64 64, !dbg !24

else8:                                            ; preds = %merge
  br label %merge9, !dbg !24

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !22

match.arm10:                                      ; preds = %match.next
  ret i64 0, !dbg !21
}

define i64 @is_signed_integer(i64 %0) !dbg !25 {
entry:
  %t = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %t, align 8, !dbg !21
  %t1 = load i64, ptr %t, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %t1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  ret i64 %match.val, !dbg !26

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !21
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %name = load i64, ptr %field, align 8, !dbg !21
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !21
  %cond = trunc i64 %streq to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

match.next:                                       ; preds = %entry
  br label %match.arm26, !dbg !27

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !28

else:                                             ; preds = %match.arm
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !28
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !28
  %name4 = load i64, ptr %field3, align 8, !dbg !28
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !28
  %cond6 = trunc i64 %streq5 to i1, !dbg !28
  br i1 %cond6, label %then7, label %else8, !dbg !28

then7:                                            ; preds = %merge
  ret i64 1, !dbg !29

else8:                                            ; preds = %merge
  br label %merge9, !dbg !29

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !29
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !29
  %name12 = load i64, ptr %field11, align 8, !dbg !29
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !29
  %cond14 = trunc i64 %streq13 to i1, !dbg !29
  br i1 %cond14, label %then15, label %else16, !dbg !29

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !30

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !30

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !30
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !30
  %name20 = load i64, ptr %field19, align 8, !dbg !30
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !30
  %cond22 = trunc i64 %streq21 to i1, !dbg !30
  br i1 %cond22, label %then23, label %else24, !dbg !30

then23:                                           ; preds = %merge17
  ret i64 1, !dbg !31

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !31

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !27

match.arm26:                                      ; preds = %match.next
  ret i64 0, !dbg !26
}

define i64 @is_unsigned_integer(i64 %0) !dbg !32 {
entry:
  %t = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %t, align 8, !dbg !26
  %t1 = load i64, ptr %t, align 8, !dbg !26, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %t1, 255, !dbg !26
  %match.cmp = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 %match.val, !dbg !33

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !26
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %field, align 8, !dbg !26
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !26
  %cond = trunc i64 %streq to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

match.next:                                       ; preds = %entry
  br label %match.arm34, !dbg !34

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !35

else:                                             ; preds = %match.arm
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !35
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !35
  %name4 = load i64, ptr %field3, align 8, !dbg !35
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !35
  %cond6 = trunc i64 %streq5 to i1, !dbg !35
  br i1 %cond6, label %then7, label %else8, !dbg !35

then7:                                            ; preds = %merge
  ret i64 1, !dbg !36

else8:                                            ; preds = %merge
  br label %merge9, !dbg !36

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !36
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !36
  %name12 = load i64, ptr %field11, align 8, !dbg !36
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !36
  %cond14 = trunc i64 %streq13 to i1, !dbg !36
  br i1 %cond14, label %then15, label %else16, !dbg !36

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !37

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !37

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !37
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !37
  %name20 = load i64, ptr %field19, align 8, !dbg !37
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !37
  %cond22 = trunc i64 %streq21 to i1, !dbg !37
  br i1 %cond22, label %then23, label %else24, !dbg !37

then23:                                           ; preds = %merge17
  ret i64 1, !dbg !38

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !38

merge25:                                          ; preds = %else24
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !38
  %field27 = getelementptr inbounds nuw { i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !38
  %name28 = load i64, ptr %field27, align 8, !dbg !38
  %streq29 = call i64 @str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !38
  %cond30 = trunc i64 %streq29 to i1, !dbg !38
  br i1 %cond30, label %then31, label %else32, !dbg !38

then31:                                           ; preds = %merge25
  ret i64 1, !dbg !39

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !39

merge33:                                          ; preds = %else32
  ret i64 0, !dbg !34

match.arm34:                                      ; preds = %match.next
  ret i64 0, !dbg !33
}

define internal i64 @canonical_name(i64 %0) !dbg !40 {
entry:
  %t = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %t, align 8, !dbg !33
  %t1 = load i64, ptr %t, align 8, !dbg !33, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %t1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  ret i64 %match.val, !dbg !41

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !33
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %name = load i64, ptr %field, align 8, !dbg !33
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !33
  %cond = trunc i64 %streq to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

match.next:                                       ; preds = %entry
  br label %match.arm5, !dbg !42

then:                                             ; preds = %match.arm
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !43

else:                                             ; preds = %match.arm
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !42
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !42
  %name4 = load i64, ptr %field3, align 8, !dbg !42
  ret i64 %name4, !dbg !42

match.arm5:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !41
}

define internal i64 @normalize_byte(i64 %0) !dbg !44 {
entry:
  %t = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %t, align 8, !dbg !41
  %t1 = load i64, ptr %t, align 8, !dbg !41, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %t1, 255, !dbg !41
  %match.cmp = icmp eq i64 %tag, 0, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  ret i64 %match.val, !dbg !45

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !41
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %name = load i64, ptr %field, align 8, !dbg !41
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !46

then:                                             ; preds = %match.arm
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !47, !tbaa !5
  ret i64 %TYPE_U8, !dbg !47

else:                                             ; preds = %match.arm
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %t2 = load i64, ptr %t, align 8, !dbg !46, !tbaa !5
  ret i64 %t2, !dbg !46

match.arm3:                                       ; preds = %match.next
  %t4 = load i64, ptr %t, align 8, !dbg !45, !tbaa !5
  ret i64 %t4, !dbg !45
}

define i64 @is_widening(i64 %0, i64 %1) !dbg !48 {
entry:
  %from = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %from, align 8, !dbg !45
  %to = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %to, align 8, !dbg !45
  %from1 = load i64, ptr %from, align 8, !dbg !53, !tbaa !5
  %call = call i64 @canonical_name(i64 %from1), !dbg !53
  %from_name = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %from_name, align 8, !dbg !53
    #dbg_declare(ptr %from_name, !50, !DIExpression(), !54)
  %to2 = load i64, ptr %to, align 8, !dbg !55, !tbaa !5
  %call3 = call i64 @canonical_name(i64 %to2), !dbg !55
  %to_name = alloca i64, align 8, !dbg !55
  store i64 %call3, ptr %to_name, align 8, !dbg !55
    #dbg_declare(ptr %to_name, !52, !DIExpression(), !56)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !55
  %cond = trunc i64 %streq to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i64 0, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %streq4 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !57
  %cond5 = trunc i64 %streq4 to i1, !dbg !57
  br i1 %cond5, label %then6, label %else7, !dbg !57

then6:                                            ; preds = %merge
  ret i64 0, !dbg !58

else7:                                            ; preds = %merge
  br label %merge8, !dbg !58

merge8:                                           ; preds = %else7
  %streq9 = call i64 @str_eq(i64 %call, i64 %call3), !dbg !58
  %cond10 = trunc i64 %streq9 to i1, !dbg !58
  br i1 %cond10, label %then11, label %else12, !dbg !58

then11:                                           ; preds = %merge8
  ret i64 0, !dbg !59

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !59

merge13:                                          ; preds = %else12
  %streq14 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !59
  %cond15 = trunc i64 %streq14 to i1, !dbg !59
  br i1 %cond15, label %then16, label %else17, !dbg !59

then16:                                           ; preds = %merge13
  %streq19 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !59
  %cond20 = trunc i64 %streq19 to i1, !dbg !59
  br i1 %cond20, label %then21, label %else22, !dbg !59

else17:                                           ; preds = %merge13
  br label %merge18, !dbg !60

merge18:                                          ; preds = %else17
  %streq34 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !60
  %cond35 = trunc i64 %streq34 to i1, !dbg !60
  br i1 %cond35, label %then36, label %else37, !dbg !60

then21:                                           ; preds = %then16
  ret i64 1, !dbg !61

else22:                                           ; preds = %then16
  br label %merge23, !dbg !61

merge23:                                          ; preds = %else22
  %streq24 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !61
  %cond25 = trunc i64 %streq24 to i1, !dbg !61
  br i1 %cond25, label %then26, label %else27, !dbg !61

then26:                                           ; preds = %merge23
  ret i64 1, !dbg !62

else27:                                           ; preds = %merge23
  br label %merge28, !dbg !62

merge28:                                          ; preds = %else27
  %streq29 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !62
  %cond30 = trunc i64 %streq29 to i1, !dbg !62
  br i1 %cond30, label %then31, label %else32, !dbg !62

then31:                                           ; preds = %merge28
  ret i64 1, !dbg !63

else32:                                           ; preds = %merge28
  br label %merge33, !dbg !63

merge33:                                          ; preds = %else32
  ret i64 0, !dbg !60

then36:                                           ; preds = %merge18
  %streq39 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !60
  %cond40 = trunc i64 %streq39 to i1, !dbg !60
  br i1 %cond40, label %then41, label %else42, !dbg !60

else37:                                           ; preds = %merge18
  br label %merge38, !dbg !64

merge38:                                          ; preds = %else37
  %streq49 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !64
  %cond50 = trunc i64 %streq49 to i1, !dbg !64
  br i1 %cond50, label %then51, label %else52, !dbg !64

then41:                                           ; preds = %then36
  ret i64 1, !dbg !65

else42:                                           ; preds = %then36
  br label %merge43, !dbg !65

merge43:                                          ; preds = %else42
  %streq44 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !65
  %cond45 = trunc i64 %streq44 to i1, !dbg !65
  br i1 %cond45, label %then46, label %else47, !dbg !65

then46:                                           ; preds = %merge43
  ret i64 1, !dbg !66

else47:                                           ; preds = %merge43
  br label %merge48, !dbg !66

merge48:                                          ; preds = %else47
  ret i64 0, !dbg !64

then51:                                           ; preds = %merge38
  %streq54 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !64
  %cond55 = trunc i64 %streq54 to i1, !dbg !64
  br i1 %cond55, label %then56, label %else57, !dbg !64

else52:                                           ; preds = %merge38
  br label %merge53, !dbg !67

merge53:                                          ; preds = %else52
  %streq59 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !67
  %cond60 = trunc i64 %streq59 to i1, !dbg !67
  br i1 %cond60, label %then61, label %else62, !dbg !67

then56:                                           ; preds = %then51
  ret i64 1, !dbg !68

else57:                                           ; preds = %then51
  br label %merge58, !dbg !68

merge58:                                          ; preds = %else57
  ret i64 0, !dbg !67

then61:                                           ; preds = %merge53
  %streq64 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !67
  %cond65 = trunc i64 %streq64 to i1, !dbg !67
  br i1 %cond65, label %then66, label %else67, !dbg !67

else62:                                           ; preds = %merge53
  br label %merge63, !dbg !69

merge63:                                          ; preds = %else62
  %streq94 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !69
  %cond95 = trunc i64 %streq94 to i1, !dbg !69
  br i1 %cond95, label %then96, label %else97, !dbg !69

then66:                                           ; preds = %then61
  ret i64 1, !dbg !70

else67:                                           ; preds = %then61
  br label %merge68, !dbg !70

merge68:                                          ; preds = %else67
  %streq69 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !70
  %cond70 = trunc i64 %streq69 to i1, !dbg !70
  br i1 %cond70, label %then71, label %else72, !dbg !70

then71:                                           ; preds = %merge68
  ret i64 1, !dbg !71

else72:                                           ; preds = %merge68
  br label %merge73, !dbg !71

merge73:                                          ; preds = %else72
  %streq74 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !71
  %cond75 = trunc i64 %streq74 to i1, !dbg !71
  br i1 %cond75, label %then76, label %else77, !dbg !71

then76:                                           ; preds = %merge73
  ret i64 1, !dbg !72

else77:                                           ; preds = %merge73
  br label %merge78, !dbg !72

merge78:                                          ; preds = %else77
  %streq79 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !72
  %cond80 = trunc i64 %streq79 to i1, !dbg !72
  br i1 %cond80, label %then81, label %else82, !dbg !72

then81:                                           ; preds = %merge78
  ret i64 1, !dbg !73

else82:                                           ; preds = %merge78
  br label %merge83, !dbg !73

merge83:                                          ; preds = %else82
  %streq84 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !73
  %cond85 = trunc i64 %streq84 to i1, !dbg !73
  br i1 %cond85, label %then86, label %else87, !dbg !73

then86:                                           ; preds = %merge83
  ret i64 1, !dbg !74

else87:                                           ; preds = %merge83
  br label %merge88, !dbg !74

merge88:                                          ; preds = %else87
  %streq89 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !74
  %cond90 = trunc i64 %streq89 to i1, !dbg !74
  br i1 %cond90, label %then91, label %else92, !dbg !74

then91:                                           ; preds = %merge88
  ret i64 1, !dbg !75

else92:                                           ; preds = %merge88
  br label %merge93, !dbg !75

merge93:                                          ; preds = %else92
  ret i64 0, !dbg !69

then96:                                           ; preds = %merge63
  %streq99 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !69
  %cond100 = trunc i64 %streq99 to i1, !dbg !69
  br i1 %cond100, label %then101, label %else102, !dbg !69

else97:                                           ; preds = %merge63
  br label %merge98, !dbg !76

merge98:                                          ; preds = %else97
  %streq119 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !76
  %cond120 = trunc i64 %streq119 to i1, !dbg !76
  br i1 %cond120, label %then121, label %else122, !dbg !76

then101:                                          ; preds = %then96
  ret i64 1, !dbg !77

else102:                                          ; preds = %then96
  br label %merge103, !dbg !77

merge103:                                         ; preds = %else102
  %streq104 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !77
  %cond105 = trunc i64 %streq104 to i1, !dbg !77
  br i1 %cond105, label %then106, label %else107, !dbg !77

then106:                                          ; preds = %merge103
  ret i64 1, !dbg !78

else107:                                          ; preds = %merge103
  br label %merge108, !dbg !78

merge108:                                         ; preds = %else107
  %streq109 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !78
  %cond110 = trunc i64 %streq109 to i1, !dbg !78
  br i1 %cond110, label %then111, label %else112, !dbg !78

then111:                                          ; preds = %merge108
  ret i64 1, !dbg !79

else112:                                          ; preds = %merge108
  br label %merge113, !dbg !79

merge113:                                         ; preds = %else112
  %streq114 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !79
  %cond115 = trunc i64 %streq114 to i1, !dbg !79
  br i1 %cond115, label %then116, label %else117, !dbg !79

then116:                                          ; preds = %merge113
  ret i64 1, !dbg !80

else117:                                          ; preds = %merge113
  br label %merge118, !dbg !80

merge118:                                         ; preds = %else117
  ret i64 0, !dbg !76

then121:                                          ; preds = %merge98
  %streq124 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !76
  %cond125 = trunc i64 %streq124 to i1, !dbg !76
  br i1 %cond125, label %then126, label %else127, !dbg !76

else122:                                          ; preds = %merge98
  br label %merge123, !dbg !81

merge123:                                         ; preds = %else122
  %streq134 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !81
  %cond135 = trunc i64 %streq134 to i1, !dbg !81
  br i1 %cond135, label %then136, label %else137, !dbg !81

then126:                                          ; preds = %then121
  ret i64 1, !dbg !82

else127:                                          ; preds = %then121
  br label %merge128, !dbg !82

merge128:                                         ; preds = %else127
  %streq129 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !82
  %cond130 = trunc i64 %streq129 to i1, !dbg !82
  br i1 %cond130, label %then131, label %else132, !dbg !82

then131:                                          ; preds = %merge128
  ret i64 1, !dbg !83

else132:                                          ; preds = %merge128
  br label %merge133, !dbg !83

merge133:                                         ; preds = %else132
  ret i64 0, !dbg !81

then136:                                          ; preds = %merge123
  %streq139 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !81
  %cond140 = trunc i64 %streq139 to i1, !dbg !81
  br i1 %cond140, label %then141, label %else142, !dbg !81

else137:                                          ; preds = %merge123
  br label %merge138, !dbg !84

merge138:                                         ; preds = %else137
  ret i64 0, !dbg !85

then141:                                          ; preds = %then136
  ret i64 1, !dbg !86

else142:                                          ; preds = %then136
  br label %merge143, !dbg !86

merge143:                                         ; preds = %else142
  ret i64 0, !dbg !84
}

define i64 @is_narrowing(i64 %0, i64 %1) !dbg !87 {
entry:
  %from = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %from, align 8, !dbg !85
  %to = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %to, align 8, !dbg !85
  %from1 = load i64, ptr %from, align 8, !dbg !95, !tbaa !5
  %call = call i64 @canonical_name(i64 %from1), !dbg !95
  %from_name = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %from_name, align 8, !dbg !95
    #dbg_declare(ptr %from_name, !89, !DIExpression(), !96)
  %to2 = load i64, ptr %to, align 8, !dbg !97, !tbaa !5
  %call3 = call i64 @canonical_name(i64 %to2), !dbg !97
  %to_name = alloca i64, align 8, !dbg !97
  store i64 %call3, ptr %to_name, align 8, !dbg !97
    #dbg_declare(ptr %to_name, !90, !DIExpression(), !98)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !97
  %cond = trunc i64 %streq to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %streq4 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !99
  %cond5 = trunc i64 %streq4 to i1, !dbg !99
  br i1 %cond5, label %then6, label %else7, !dbg !99

then6:                                            ; preds = %merge
  ret i64 0, !dbg !100

else7:                                            ; preds = %merge
  br label %merge8, !dbg !100

merge8:                                           ; preds = %else7
  %streq9 = call i64 @str_eq(i64 %call, i64 %call3), !dbg !100
  %cond10 = trunc i64 %streq9 to i1, !dbg !100
  br i1 %cond10, label %then11, label %else12, !dbg !100

then11:                                           ; preds = %merge8
  ret i64 0, !dbg !101

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !101

merge13:                                          ; preds = %else12
  %from14 = load i64, ptr %from, align 8, !dbg !102, !tbaa !5
  %call15 = call i64 @integer_bit_size(i64 %from14), !dbg !102
  %from_int = alloca i64, align 8, !dbg !102
  store i64 %call15, ptr %from_int, align 8, !dbg !102
    #dbg_declare(ptr %from_int, !91, !DIExpression(), !103)
  %to16 = load i64, ptr %to, align 8, !dbg !104, !tbaa !5
  %call17 = call i64 @integer_bit_size(i64 %to16), !dbg !104
  %to_int = alloca i64, align 8, !dbg !104
  store i64 %call17, ptr %to_int, align 8, !dbg !104
    #dbg_declare(ptr %to_int, !92, !DIExpression(), !105)
  %from18 = load i64, ptr %from, align 8, !dbg !106, !tbaa !5
  %call19 = call i64 @float_bit_size(i64 %from18), !dbg !106
  %from_flt = alloca i64, align 8, !dbg !106
  store i64 %call19, ptr %from_flt, align 8, !dbg !106
    #dbg_declare(ptr %from_flt, !93, !DIExpression(), !107)
  %to20 = load i64, ptr %to, align 8, !dbg !108, !tbaa !5
  %call21 = call i64 @float_bit_size(i64 %to20), !dbg !108
  %to_flt = alloca i64, align 8, !dbg !108
  store i64 %call21, ptr %to_flt, align 8, !dbg !108
    #dbg_declare(ptr %to_flt, !94, !DIExpression(), !109)
  %gt = icmp sgt i64 %call15, 0, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %and.l = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !108

and.rhs:                                          ; preds = %merge13
  %gt22 = icmp sgt i64 %call17, 0, !dbg !108
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !108
  %and.r = trunc i64 %gt.i6423 to i1, !dbg !108
  br label %and.merge, !dbg !108

and.merge:                                        ; preds = %and.rhs, %merge13
  %and = phi i64 [ 0, %merge13 ], [ %gt.i6423, %and.rhs ], !dbg !108
  %cond24 = trunc i64 %and to i1, !dbg !108
  br i1 %cond24, label %then25, label %else26, !dbg !108

then25:                                           ; preds = %and.merge
  %from28 = load i64, ptr %from, align 8, !dbg !108, !tbaa !5
  %to29 = load i64, ptr %to, align 8, !dbg !108, !tbaa !5
  %call30 = call i64 @is_cross_sign(i64 %from28, i64 %to29), !dbg !108
  %cond31 = trunc i64 %call30 to i1, !dbg !108
  br i1 %cond31, label %then32, label %else33, !dbg !108

else26:                                           ; preds = %and.merge
  br label %merge27, !dbg !110

merge27:                                          ; preds = %else26
  %gt41 = icmp sgt i64 %call19, 0, !dbg !110
  %gt.i6442 = zext i1 %gt41 to i64, !dbg !110
  %and.l43 = trunc i64 %gt.i6442 to i1, !dbg !110
  br i1 %and.l43, label %and.rhs44, label %and.merge45, !dbg !110

then32:                                           ; preds = %then25
  ret i64 1, !dbg !111

else33:                                           ; preds = %then25
  br label %merge34, !dbg !111

merge34:                                          ; preds = %else33
  %gt35 = icmp sgt i64 %call15, %call17, !dbg !111
  %gt.i6436 = zext i1 %gt35 to i64, !dbg !111
  %cond37 = trunc i64 %gt.i6436 to i1, !dbg !111
  br i1 %cond37, label %then38, label %else39, !dbg !111

then38:                                           ; preds = %merge34
  ret i64 1, !dbg !112

else39:                                           ; preds = %merge34
  br label %merge40, !dbg !112

merge40:                                          ; preds = %else39
  ret i64 0, !dbg !110

and.rhs44:                                        ; preds = %merge27
  %gt46 = icmp sgt i64 %call21, 0, !dbg !110
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !110
  %and.r48 = trunc i64 %gt.i6447 to i1, !dbg !110
  br label %and.merge45, !dbg !110

and.merge45:                                      ; preds = %and.rhs44, %merge27
  %and49 = phi i64 [ 0, %merge27 ], [ %gt.i6447, %and.rhs44 ], !dbg !110
  %cond50 = trunc i64 %and49 to i1, !dbg !110
  br i1 %cond50, label %then51, label %else52, !dbg !110

then51:                                           ; preds = %and.merge45
  %gt54 = icmp sgt i64 %call19, %call21, !dbg !110
  %gt.i6455 = zext i1 %gt54 to i64, !dbg !110
  %cond56 = trunc i64 %gt.i6455 to i1, !dbg !110
  br i1 %cond56, label %then57, label %else58, !dbg !110

else52:                                           ; preds = %and.merge45
  br label %merge53, !dbg !113

merge53:                                          ; preds = %else52
  %gt60 = icmp sgt i64 %call19, 0, !dbg !113
  %gt.i6461 = zext i1 %gt60 to i64, !dbg !113
  %and.l62 = trunc i64 %gt.i6461 to i1, !dbg !113
  br i1 %and.l62, label %and.rhs63, label %and.merge64, !dbg !113

then57:                                           ; preds = %then51
  ret i64 1, !dbg !114

else58:                                           ; preds = %then51
  br label %merge59, !dbg !114

merge59:                                          ; preds = %else58
  ret i64 0, !dbg !113

and.rhs63:                                        ; preds = %merge53
  %gt65 = icmp sgt i64 %call17, 0, !dbg !113
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !113
  %and.r67 = trunc i64 %gt.i6466 to i1, !dbg !113
  br label %and.merge64, !dbg !113

and.merge64:                                      ; preds = %and.rhs63, %merge53
  %and68 = phi i64 [ 0, %merge53 ], [ %gt.i6466, %and.rhs63 ], !dbg !113
  %cond69 = trunc i64 %and68 to i1, !dbg !113
  br i1 %cond69, label %then70, label %else71, !dbg !113

then70:                                           ; preds = %and.merge64
  ret i64 1, !dbg !115

else71:                                           ; preds = %and.merge64
  br label %merge72, !dbg !115

merge72:                                          ; preds = %else71
  %gt73 = icmp sgt i64 %call15, 0, !dbg !115
  %gt.i6474 = zext i1 %gt73 to i64, !dbg !115
  %and.l75 = trunc i64 %gt.i6474 to i1, !dbg !115
  br i1 %and.l75, label %and.rhs76, label %and.merge77, !dbg !115

and.rhs76:                                        ; preds = %merge72
  %gt78 = icmp sgt i64 %call21, 0, !dbg !115
  %gt.i6479 = zext i1 %gt78 to i64, !dbg !115
  %and.r80 = trunc i64 %gt.i6479 to i1, !dbg !115
  br label %and.merge77, !dbg !115

and.merge77:                                      ; preds = %and.rhs76, %merge72
  %and81 = phi i64 [ 0, %merge72 ], [ %gt.i6479, %and.rhs76 ], !dbg !115
  %cond82 = trunc i64 %and81 to i1, !dbg !115
  br i1 %cond82, label %then83, label %else84, !dbg !115

then83:                                           ; preds = %and.merge77
  %call86 = call i64 @is_int_to_float_narrowing(i64 %call15, i64 %call21), !dbg !116
  ret i64 %call86, !dbg !116

else84:                                           ; preds = %and.merge77
  br label %merge85, !dbg !116

merge85:                                          ; preds = %else84
  ret i64 0, !dbg !117
}

define i64 @is_cross_sign(i64 %0, i64 %1) !dbg !118 {
entry:
  %from = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %from, align 8, !dbg !117
  %to = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %to, align 8, !dbg !117
  %from1 = load i64, ptr %from, align 8, !dbg !117, !tbaa !5
  %call = call i64 @is_signed_integer(i64 %from1), !dbg !117
  %and.l = trunc i64 %call to i1, !dbg !117
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !117

and.rhs:                                          ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !117, !tbaa !5
  %call3 = call i64 @is_unsigned_integer(i64 %to2), !dbg !117
  %and.r = trunc i64 %call3 to i1, !dbg !117
  br label %and.merge, !dbg !117

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %call3, %and.rhs ], !dbg !117
  %cond = trunc i64 %and to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !122

else:                                             ; preds = %and.merge
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %from4 = load i64, ptr %from, align 8, !dbg !122, !tbaa !5
  %call5 = call i64 @is_unsigned_integer(i64 %from4), !dbg !122
  %and.l6 = trunc i64 %call5 to i1, !dbg !122
  br i1 %and.l6, label %and.rhs7, label %and.merge8, !dbg !122

and.rhs7:                                         ; preds = %merge
  %to9 = load i64, ptr %to, align 8, !dbg !122, !tbaa !5
  %call10 = call i64 @is_signed_integer(i64 %to9), !dbg !122
  %and.r11 = trunc i64 %call10 to i1, !dbg !122
  br label %and.merge8, !dbg !122

and.merge8:                                       ; preds = %and.rhs7, %merge
  %and12 = phi i64 [ 0, %merge ], [ %call10, %and.rhs7 ], !dbg !122
  %cond13 = trunc i64 %and12 to i1, !dbg !122
  br i1 %cond13, label %then14, label %else15, !dbg !122

then14:                                           ; preds = %and.merge8
  %from17 = load i64, ptr %from, align 8, !dbg !123, !tbaa !5
  %call18 = call i64 @integer_bit_size(i64 %from17), !dbg !123
  %from_bits = alloca i64, align 8, !dbg !123
  store i64 %call18, ptr %from_bits, align 8, !dbg !123
    #dbg_declare(ptr %from_bits, !120, !DIExpression(), !124)
  %to19 = load i64, ptr %to, align 8, !dbg !125, !tbaa !5
  %call20 = call i64 @integer_bit_size(i64 %to19), !dbg !125
  %to_bits = alloca i64, align 8, !dbg !125
  store i64 %call20, ptr %to_bits, align 8, !dbg !125
    #dbg_declare(ptr %to_bits, !121, !DIExpression(), !126)
  %le = icmp sle i64 %call20, %call18, !dbg !125
  %le.i64 = zext i1 %le to i64, !dbg !125
  %cond21 = trunc i64 %le.i64 to i1, !dbg !125
  br i1 %cond21, label %then22, label %else23, !dbg !125

else15:                                           ; preds = %and.merge8
  br label %merge16, !dbg !127

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !128

then22:                                           ; preds = %then14
  ret i64 1, !dbg !129

else23:                                           ; preds = %then14
  br label %merge24, !dbg !129

merge24:                                          ; preds = %else23
  ret i64 0, !dbg !127
}

define internal i64 @is_int_to_float_narrowing(i64 %0, i64 %1) !dbg !130 {
entry:
  %int_bits = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %int_bits, align 8, !dbg !128
  %float_bits = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %float_bits, align 8, !dbg !128
  %F32_MANTISSA = alloca i64, align 8, !dbg !134
  store i64 24, ptr %F32_MANTISSA, align 8, !dbg !134
    #dbg_declare(ptr %F32_MANTISSA, !132, !DIExpression(), !135)
  %F64_MANTISSA = alloca i64, align 8, !dbg !136
  store i64 53, ptr %F64_MANTISSA, align 8, !dbg !136
    #dbg_declare(ptr %F64_MANTISSA, !133, !DIExpression(), !137)
  %float_bits1 = load i64, ptr %float_bits, align 8, !dbg !136, !tbaa !5
  %eq = icmp eq i64 %float_bits1, 32, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %int_bits2 = load i64, ptr %int_bits, align 8, !dbg !136, !tbaa !5
  %gt = icmp sgt i64 %int_bits2, 24, !dbg !136
  %gt.i64 = zext i1 %gt to i64, !dbg !136
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !136
  br i1 %cond3, label %then4, label %else5, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %float_bits7 = load i64, ptr %float_bits, align 8, !dbg !138, !tbaa !5
  %eq8 = icmp eq i64 %float_bits7, 64, !dbg !138
  %eq.i649 = zext i1 %eq8 to i64, !dbg !138
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !138
  br i1 %cond10, label %then11, label %else12, !dbg !138

then4:                                            ; preds = %then
  ret i64 1, !dbg !139

else5:                                            ; preds = %then
  br label %merge6, !dbg !139

merge6:                                           ; preds = %else5
  ret i64 0, !dbg !138

then11:                                           ; preds = %merge
  %int_bits14 = load i64, ptr %int_bits, align 8, !dbg !138, !tbaa !5
  %gt15 = icmp sgt i64 %int_bits14, 53, !dbg !138
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !138
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !138
  br i1 %cond17, label %then18, label %else19, !dbg !138

else12:                                           ; preds = %merge
  br label %merge13, !dbg !140

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !141

then18:                                           ; preds = %then11
  ret i64 1, !dbg !142

else19:                                           ; preds = %then11
  br label %merge20, !dbg !142

merge20:                                          ; preds = %else19
  ret i64 0, !dbg !140
}

define i64 @Checker.check_narrowing_conversion(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !143 {
entry:
  %self = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %self, align 8, !dbg !141
  %pos = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %pos, align 8, !dbg !141
  %from = alloca i64, align 8, !dbg !141
  store i64 %2, ptr %from, align 8, !dbg !141
  %to = alloca i64, align 8, !dbg !141
  store i64 %3, ptr %to, align 8, !dbg !141
  %from1 = load i64, ptr %from, align 8, !dbg !141, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res, align 8, !dbg !141
  %tag = and i64 %from1, 255, !dbg !141
  %match.cmp = icmp eq i64 %tag, 11, !dbg !141
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !141

match.end:                                        ; preds = %match.arm5
  %match.val = load i64, ptr %match.res, align 8, !dbg !147
  %to6 = load i64, ptr %to, align 8, !dbg !147, !tbaa !5
  %match.res7 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %match.res7, align 8, !dbg !147
  %tag8 = and i64 %to6, 255, !dbg !147
  %match.cmp11 = icmp eq i64 %tag8, 11, !dbg !147
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !147

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !148

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !148
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !148

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !147

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !147

match.arm5:                                       ; preds = %match.next4
  br label %match.end, !dbg !147

match.end9:                                       ; preds = %match.arm16
  %match.val17 = load i64, ptr %match.res7, align 8, !dbg !149
  %from18 = load i64, ptr %from, align 8, !dbg !150, !tbaa !5
  %call = call i64 @normalize_byte(i64 %from18), !dbg !150
  %norm_from = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %norm_from, align 8, !dbg !150
    #dbg_declare(ptr %norm_from, !145, !DIExpression(), !151)
  %to19 = load i64, ptr %to, align 8, !dbg !152, !tbaa !5
  %call20 = call i64 @normalize_byte(i64 %to19), !dbg !152
  %norm_to = alloca i64, align 8, !dbg !152
  store i64 %call20, ptr %norm_to, align 8, !dbg !152
    #dbg_declare(ptr %norm_to, !146, !DIExpression(), !153)
  %call21 = call i64 @types_equal(i64 %call, i64 %call20), !dbg !152
  %cond = trunc i64 %call21 to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

match.arm10:                                      ; preds = %match.end
  ret i64 0, !dbg !154

match.next12:                                     ; preds = %match.end
  %match.cmp14 = icmp eq i64 %tag8, 1, !dbg !154
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !154

match.arm13:                                      ; preds = %match.next12
  ret i64 0, !dbg !149

match.next15:                                     ; preds = %match.next12
  br label %match.arm16, !dbg !149

match.arm16:                                      ; preds = %match.next15
  br label %match.end9, !dbg !149

then:                                             ; preds = %match.end9
  ret i64 0, !dbg !155

else:                                             ; preds = %match.end9
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %call22 = call i64 @is_numeric(i64 %call), !dbg !155
  %not.cmp = icmp eq i64 %call22, 0, !dbg !155
  %not = zext i1 %not.cmp to i64, !dbg !155
  %or.l = trunc i64 %not to i1, !dbg !155
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !155

or.rhs:                                           ; preds = %merge
  %call23 = call i64 @is_numeric(i64 %call20), !dbg !155
  %not.cmp24 = icmp eq i64 %call23, 0, !dbg !155
  %not25 = zext i1 %not.cmp24 to i64, !dbg !155
  br label %or.merge, !dbg !155

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %not25, %or.rhs ], !dbg !155
  %cond26 = trunc i64 %or to i1, !dbg !155
  br i1 %cond26, label %then27, label %else28, !dbg !155

then27:                                           ; preds = %or.merge
  %self30 = load i64, ptr %self, align 8, !dbg !155, !tbaa !5
  %pos31 = load i64, ptr %pos, align 8, !dbg !155, !tbaa !5
  %call32 = call i64 @Checker.error(i64 %self30, i64 %pos31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !155
  ret i64 0, !dbg !156

else28:                                           ; preds = %or.merge
  br label %merge29, !dbg !156

merge29:                                          ; preds = %else28
  %call33 = call i64 @is_widening(i64 %call, i64 %call20), !dbg !156
  %cond34 = trunc i64 %call33 to i1, !dbg !156
  br i1 %cond34, label %then35, label %else36, !dbg !156

then35:                                           ; preds = %merge29
  ret i64 0, !dbg !157

else36:                                           ; preds = %merge29
  br label %merge37, !dbg !157

merge37:                                          ; preds = %else36
  %call38 = call i64 @is_narrowing(i64 %call, i64 %call20), !dbg !157
  %not.cmp39 = icmp eq i64 %call38, 0, !dbg !157
  %not40 = zext i1 %not.cmp39 to i64, !dbg !157
  %cond41 = trunc i64 %not40 to i1, !dbg !157
  br i1 %cond41, label %then42, label %else43, !dbg !157

then42:                                           ; preds = %merge37
  ret i64 0, !dbg !158

else43:                                           ; preds = %merge37
  br label %merge44, !dbg !158

merge44:                                          ; preds = %else43
  %call45 = call i64 @has_sign_mismatch(i64 %call, i64 %call20), !dbg !158
  %cond46 = trunc i64 %call45 to i1, !dbg !158
  br i1 %cond46, label %then47, label %else48, !dbg !158

then47:                                           ; preds = %merge44
  %self50 = load i64, ptr %self, align 8, !dbg !158, !tbaa !5
  %pos51 = load i64, ptr %pos, align 8, !dbg !158, !tbaa !5
  %call52 = call i64 @Checker.error(i64 %self50, i64 %pos51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !158
  ret i64 0, !dbg !159

else48:                                           ; preds = %merge44
  br label %merge49, !dbg !159

merge49:                                          ; preds = %else48
  %call53 = call i64 @is_float(i64 %call), !dbg !159
  %and.l = trunc i64 %call53 to i1, !dbg !159
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !159

and.rhs:                                          ; preds = %merge49
  %call54 = call i64 @is_integer(i64 %call20), !dbg !159
  %and.r = trunc i64 %call54 to i1, !dbg !159
  br label %and.merge, !dbg !159

and.merge:                                        ; preds = %and.rhs, %merge49
  %and = phi i64 [ 0, %merge49 ], [ %call54, %and.rhs ], !dbg !159
  %cond55 = trunc i64 %and to i1, !dbg !159
  br i1 %cond55, label %then56, label %else57, !dbg !159

then56:                                           ; preds = %and.merge
  %self59 = load i64, ptr %self, align 8, !dbg !159, !tbaa !5
  %pos60 = load i64, ptr %pos, align 8, !dbg !159, !tbaa !5
  %call61 = call i64 @Checker.error(i64 %self59, i64 %pos60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !159
  ret i64 0, !dbg !160

else57:                                           ; preds = %and.merge
  br label %merge58, !dbg !160

merge58:                                          ; preds = %else57
  %self62 = load i64, ptr %self, align 8, !dbg !160, !tbaa !5
  %pos63 = load i64, ptr %pos, align 8, !dbg !160, !tbaa !5
  %call64 = call i64 @Checker.error(i64 %self62, i64 %pos63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !160
  ret i64 %call64, !dbg !160
}

declare i64 @types_equal(i64, i64)

declare i64 @is_numeric(i64)

declare i64 @Checker.error(i64, i64, i64)

define internal i64 @has_sign_mismatch(i64 %0, i64 %1) !dbg !161 {
entry:
  %from = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %from, align 8, !dbg !160
  %to = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %to, align 8, !dbg !160
  %from1 = load i64, ptr %from, align 8, !dbg !160, !tbaa !5
  %call = call i64 @is_integer(i64 %from1), !dbg !160
  %not.cmp = icmp eq i64 %call, 0, !dbg !160
  %not = zext i1 %not.cmp to i64, !dbg !160
  %cond = trunc i64 %not to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 0, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %to2 = load i64, ptr %to, align 8, !dbg !165, !tbaa !5
  %call3 = call i64 @is_integer(i64 %to2), !dbg !165
  %not.cmp4 = icmp eq i64 %call3, 0, !dbg !165
  %not5 = zext i1 %not.cmp4 to i64, !dbg !165
  %cond6 = trunc i64 %not5 to i1, !dbg !165
  br i1 %cond6, label %then7, label %else8, !dbg !165

then7:                                            ; preds = %merge
  ret i64 0, !dbg !166

else8:                                            ; preds = %merge
  br label %merge9, !dbg !166

merge9:                                           ; preds = %else8
  %from10 = load i64, ptr %from, align 8, !dbg !166, !tbaa !5
  %call11 = call i64 @is_signed_integer(i64 %from10), !dbg !166
  %and.l = trunc i64 %call11 to i1, !dbg !166
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !166

and.rhs:                                          ; preds = %merge9
  %to12 = load i64, ptr %to, align 8, !dbg !166, !tbaa !5
  %call13 = call i64 @is_unsigned_integer(i64 %to12), !dbg !166
  %and.r = trunc i64 %call13 to i1, !dbg !166
  br label %and.merge, !dbg !166

and.merge:                                        ; preds = %and.rhs, %merge9
  %and = phi i64 [ 0, %merge9 ], [ %call13, %and.rhs ], !dbg !166
  %cond14 = trunc i64 %and to i1, !dbg !166
  br i1 %cond14, label %then15, label %else16, !dbg !166

then15:                                           ; preds = %and.merge
  ret i64 1, !dbg !167

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !167

merge17:                                          ; preds = %else16
  %from18 = load i64, ptr %from, align 8, !dbg !167, !tbaa !5
  %call19 = call i64 @is_unsigned_integer(i64 %from18), !dbg !167
  %and.l20 = trunc i64 %call19 to i1, !dbg !167
  br i1 %and.l20, label %and.rhs21, label %and.merge22, !dbg !167

and.rhs21:                                        ; preds = %merge17
  %to23 = load i64, ptr %to, align 8, !dbg !167, !tbaa !5
  %call24 = call i64 @is_signed_integer(i64 %to23), !dbg !167
  %and.r25 = trunc i64 %call24 to i1, !dbg !167
  br label %and.merge22, !dbg !167

and.merge22:                                      ; preds = %and.rhs21, %merge17
  %and26 = phi i64 [ 0, %merge17 ], [ %call24, %and.rhs21 ], !dbg !167
  %cond27 = trunc i64 %and26 to i1, !dbg !167
  br i1 %cond27, label %then28, label %else29, !dbg !167

then28:                                           ; preds = %and.merge22
  %from31 = load i64, ptr %from, align 8, !dbg !168, !tbaa !5
  %call32 = call i64 @integer_bit_size(i64 %from31), !dbg !168
  %from_bits = alloca i64, align 8, !dbg !168
  store i64 %call32, ptr %from_bits, align 8, !dbg !168
    #dbg_declare(ptr %from_bits, !163, !DIExpression(), !169)
  %to33 = load i64, ptr %to, align 8, !dbg !170, !tbaa !5
  %call34 = call i64 @integer_bit_size(i64 %to33), !dbg !170
  %to_bits = alloca i64, align 8, !dbg !170
  store i64 %call34, ptr %to_bits, align 8, !dbg !170
    #dbg_declare(ptr %to_bits, !164, !DIExpression(), !171)
  %le = icmp sle i64 %call34, %call32, !dbg !170
  %le.i64 = zext i1 %le to i64, !dbg !170
  %cond35 = trunc i64 %le.i64 to i1, !dbg !170
  br i1 %cond35, label %then36, label %else37, !dbg !170

else29:                                           ; preds = %and.merge22
  br label %merge30, !dbg !172

merge30:                                          ; preds = %else29
  ret i64 0, !dbg !173

then36:                                           ; preds = %then28
  ret i64 1, !dbg !174

else37:                                           ; preds = %then28
  br label %merge38, !dbg !174

merge38:                                          ; preds = %else37
  ret i64 0, !dbg !172
}

declare i64 @is_float(i64)

declare i64 @is_integer(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/narrowing.vl", directory: ".")
!2 = distinct !DISubprogram(name: "integer_bit_size", linkageName: "integer_bit_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 44, column: 16, scope: !2)
!10 = !DILocation(line: 42, column: 13, scope: !2)
!11 = !DILocation(line: 33, column: 33, scope: !2)
!12 = !DILocation(line: 34, column: 33, scope: !2)
!13 = !DILocation(line: 35, column: 35, scope: !2)
!14 = !DILocation(line: 36, column: 34, scope: !2)
!15 = !DILocation(line: 37, column: 34, scope: !2)
!16 = !DILocation(line: 38, column: 34, scope: !2)
!17 = !DILocation(line: 39, column: 34, scope: !2)
!18 = !DILocation(line: 40, column: 34, scope: !2)
!19 = !DILocation(line: 41, column: 34, scope: !2)
!20 = distinct !DISubprogram(name: "float_bit_size", linkageName: "float_bit_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 56, column: 16, scope: !20)
!22 = !DILocation(line: 54, column: 13, scope: !20)
!23 = !DILocation(line: 52, column: 34, scope: !20)
!24 = !DILocation(line: 53, column: 34, scope: !20)
!25 = distinct !DISubprogram(name: "is_signed_integer", linkageName: "is_signed_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 70, column: 16, scope: !25)
!27 = !DILocation(line: 68, column: 13, scope: !25)
!28 = !DILocation(line: 64, column: 33, scope: !25)
!29 = !DILocation(line: 65, column: 34, scope: !25)
!30 = !DILocation(line: 66, column: 34, scope: !25)
!31 = !DILocation(line: 67, column: 34, scope: !25)
!32 = distinct !DISubprogram(name: "is_unsigned_integer", linkageName: "is_unsigned_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 85, column: 16, scope: !32)
!34 = !DILocation(line: 83, column: 13, scope: !32)
!35 = !DILocation(line: 78, column: 33, scope: !32)
!36 = !DILocation(line: 79, column: 34, scope: !32)
!37 = !DILocation(line: 80, column: 34, scope: !32)
!38 = !DILocation(line: 81, column: 34, scope: !32)
!39 = !DILocation(line: 82, column: 35, scope: !32)
!40 = distinct !DISubprogram(name: "canonical_name", linkageName: "canonical_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 101, column: 16, scope: !40)
!42 = !DILocation(line: 99, column: 13, scope: !40)
!43 = !DILocation(line: 97, column: 17, scope: !40)
!44 = distinct !DISubprogram(name: "normalize_byte", linkageName: "normalize_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 114, column: 16, scope: !44)
!46 = !DILocation(line: 112, column: 13, scope: !44)
!47 = !DILocation(line: 110, column: 17, scope: !44)
!48 = distinct !DISubprogram(name: "is_widening", linkageName: "is_widening", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !52}
!50 = !DILocalVariable(name: "from_name", scope: !48, file: !1, line: 129, type: !51)
!51 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!52 = !DILocalVariable(name: "to_name", scope: !48, file: !1, line: 130, type: !51)
!53 = !DILocation(line: 129, column: 5, scope: !48)
!54 = !DILocation(line: 129, scope: !48)
!55 = !DILocation(line: 130, column: 5, scope: !48)
!56 = !DILocation(line: 130, scope: !48)
!57 = !DILocation(line: 133, column: 26, scope: !48)
!58 = !DILocation(line: 134, column: 24, scope: !48)
!59 = !DILocation(line: 137, column: 31, scope: !48)
!60 = !DILocation(line: 144, column: 9, scope: !48)
!61 = !DILocation(line: 141, column: 31, scope: !48)
!62 = !DILocation(line: 142, column: 31, scope: !48)
!63 = !DILocation(line: 143, column: 31, scope: !48)
!64 = !DILocation(line: 149, column: 9, scope: !48)
!65 = !DILocation(line: 147, column: 31, scope: !48)
!66 = !DILocation(line: 148, column: 31, scope: !48)
!67 = !DILocation(line: 153, column: 9, scope: !48)
!68 = !DILocation(line: 152, column: 31, scope: !48)
!69 = !DILocation(line: 165, column: 9, scope: !48)
!70 = !DILocation(line: 158, column: 31, scope: !48)
!71 = !DILocation(line: 159, column: 31, scope: !48)
!72 = !DILocation(line: 160, column: 31, scope: !48)
!73 = !DILocation(line: 162, column: 31, scope: !48)
!74 = !DILocation(line: 163, column: 31, scope: !48)
!75 = !DILocation(line: 164, column: 31, scope: !48)
!76 = !DILocation(line: 173, column: 9, scope: !48)
!77 = !DILocation(line: 168, column: 31, scope: !48)
!78 = !DILocation(line: 169, column: 31, scope: !48)
!79 = !DILocation(line: 171, column: 31, scope: !48)
!80 = !DILocation(line: 172, column: 31, scope: !48)
!81 = !DILocation(line: 179, column: 9, scope: !48)
!82 = !DILocation(line: 176, column: 31, scope: !48)
!83 = !DILocation(line: 178, column: 31, scope: !48)
!84 = !DILocation(line: 185, column: 9, scope: !48)
!85 = !DILocation(line: 188, column: 5, scope: !48)
!86 = !DILocation(line: 184, column: 31, scope: !48)
!87 = distinct !DISubprogram(name: "is_narrowing", linkageName: "is_narrowing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93, !94}
!89 = !DILocalVariable(name: "from_name", scope: !87, file: !1, line: 203, type: !51)
!90 = !DILocalVariable(name: "to_name", scope: !87, file: !1, line: 204, type: !51)
!91 = !DILocalVariable(name: "from_int", scope: !87, file: !1, line: 210, type: !51)
!92 = !DILocalVariable(name: "to_int", scope: !87, file: !1, line: 211, type: !51)
!93 = !DILocalVariable(name: "from_flt", scope: !87, file: !1, line: 212, type: !51)
!94 = !DILocalVariable(name: "to_flt", scope: !87, file: !1, line: 213, type: !51)
!95 = !DILocation(line: 203, column: 5, scope: !87)
!96 = !DILocation(line: 203, scope: !87)
!97 = !DILocation(line: 204, column: 5, scope: !87)
!98 = !DILocation(line: 204, scope: !87)
!99 = !DILocation(line: 206, column: 26, scope: !87)
!100 = !DILocation(line: 207, column: 24, scope: !87)
!101 = !DILocation(line: 208, column: 31, scope: !87)
!102 = !DILocation(line: 210, column: 5, scope: !87)
!103 = !DILocation(line: 210, scope: !87)
!104 = !DILocation(line: 211, column: 5, scope: !87)
!105 = !DILocation(line: 211, scope: !87)
!106 = !DILocation(line: 212, column: 5, scope: !87)
!107 = !DILocation(line: 212, scope: !87)
!108 = !DILocation(line: 213, column: 5, scope: !87)
!109 = !DILocation(line: 213, scope: !87)
!110 = !DILocation(line: 225, column: 9, scope: !87)
!111 = !DILocation(line: 219, column: 13, scope: !87)
!112 = !DILocation(line: 223, column: 13, scope: !87)
!113 = !DILocation(line: 234, column: 9, scope: !87)
!114 = !DILocation(line: 232, column: 13, scope: !87)
!115 = !DILocation(line: 239, column: 9, scope: !87)
!116 = !DILocation(line: 247, column: 9, scope: !87)
!117 = !DILocation(line: 250, column: 5, scope: !87)
!118 = distinct !DISubprogram(name: "is_cross_sign", linkageName: "is_cross_sign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "from_bits", scope: !118, file: !1, line: 263, type: !51)
!121 = !DILocalVariable(name: "to_bits", scope: !118, file: !1, line: 264, type: !51)
!122 = !DILocation(line: 256, column: 9, scope: !118)
!123 = !DILocation(line: 263, column: 9, scope: !118)
!124 = !DILocation(line: 263, scope: !118)
!125 = !DILocation(line: 264, column: 9, scope: !118)
!126 = !DILocation(line: 264, scope: !118)
!127 = !DILocation(line: 268, column: 9, scope: !118)
!128 = !DILocation(line: 270, column: 5, scope: !118)
!129 = !DILocation(line: 266, column: 13, scope: !118)
!130 = distinct !DISubprogram(name: "is_int_to_float_narrowing", linkageName: "is_int_to_float_narrowing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "F32_MANTISSA", scope: !130, file: !1, line: 276, type: !51)
!133 = !DILocalVariable(name: "F64_MANTISSA", scope: !130, file: !1, line: 277, type: !51)
!134 = !DILocation(line: 276, column: 5, scope: !130)
!135 = !DILocation(line: 276, scope: !130)
!136 = !DILocation(line: 277, column: 5, scope: !130)
!137 = !DILocation(line: 277, scope: !130)
!138 = !DILocation(line: 284, column: 9, scope: !130)
!139 = !DILocation(line: 282, column: 13, scope: !130)
!140 = !DILocation(line: 291, column: 9, scope: !130)
!141 = !DILocation(line: 293, column: 5, scope: !130)
!142 = !DILocation(line: 289, column: 13, scope: !130)
!143 = distinct !DISubprogram(name: "Checker.check_narrowing_conversion", linkageName: "Checker.check_narrowing_conversion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146}
!145 = !DILocalVariable(name: "norm_from", scope: !143, file: !1, line: 321, type: !51)
!146 = !DILocalVariable(name: "norm_to", scope: !143, file: !1, line: 322, type: !51)
!147 = !DILocation(line: 311, column: 28, scope: !143)
!148 = !DILocation(line: 310, column: 29, scope: !143)
!149 = !DILocation(line: 316, column: 28, scope: !143)
!150 = !DILocation(line: 321, column: 9, scope: !143)
!151 = !DILocation(line: 321, scope: !143)
!152 = !DILocation(line: 322, column: 9, scope: !143)
!153 = !DILocation(line: 322, scope: !143)
!154 = !DILocation(line: 315, column: 29, scope: !143)
!155 = !DILocation(line: 326, column: 13, scope: !143)
!156 = !DILocation(line: 332, column: 13, scope: !143)
!157 = !DILocation(line: 337, column: 13, scope: !143)
!158 = !DILocation(line: 342, column: 13, scope: !143)
!159 = !DILocation(line: 348, column: 13, scope: !143)
!160 = !DILocation(line: 354, column: 13, scope: !143)
!161 = distinct !DISubprogram(name: "has_sign_mismatch", linkageName: "has_sign_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164}
!163 = !DILocalVariable(name: "from_bits", scope: !161, file: !1, line: 373, type: !51)
!164 = !DILocalVariable(name: "to_bits", scope: !161, file: !1, line: 374, type: !51)
!165 = !DILocation(line: 365, column: 31, scope: !161)
!166 = !DILocation(line: 366, column: 29, scope: !161)
!167 = !DILocation(line: 369, column: 9, scope: !161)
!168 = !DILocation(line: 373, column: 9, scope: !161)
!169 = !DILocation(line: 373, scope: !161)
!170 = !DILocation(line: 374, column: 9, scope: !161)
!171 = !DILocation(line: 374, scope: !161)
!172 = !DILocation(line: 378, column: 9, scope: !161)
!173 = !DILocation(line: 380, column: 5, scope: !161)
!174 = !DILocation(line: 376, column: 13, scope: !161)

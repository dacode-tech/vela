; ModuleID = 'bootstrap/stage2/src/checker/narrowing.vl'
source_filename = "bootstrap/stage2/src/checker/narrowing.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }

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

define i64 @integer_bit_size(ptr %0) !dbg !2 {
entry:
  %t = alloca ptr, align 8
  store ptr %0, ptr %t, align 8
  %t1 = load ptr, ptr %t, align 8
  %v.i64 = ptrtoint ptr %t1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Type.Prim()
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 %match.val, !dbg !5

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %xm.ptr = inttoptr i64 %payload to ptr
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr)
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

match.next:                                       ; preds = %tag.done
  br label %match.arm58, !dbg !6

then:                                             ; preds = %match.arm
  ret i64 8, !dbg !7

else:                                             ; preds = %match.arm
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !7
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !7
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !7
  %cond5 = trunc i64 %streq4 to i1, !dbg !7
  br i1 %cond5, label %then6, label %else7, !dbg !7

then6:                                            ; preds = %merge
  ret i64 8, !dbg !8

else7:                                            ; preds = %merge
  br label %merge8, !dbg !8

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !8
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !8
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !8
  %cond12 = trunc i64 %streq11 to i1, !dbg !8
  br i1 %cond12, label %then13, label %else14, !dbg !8

then13:                                           ; preds = %merge8
  ret i64 8, !dbg !9

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !9

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !9
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !9
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !9
  %cond19 = trunc i64 %streq18 to i1, !dbg !9
  br i1 %cond19, label %then20, label %else21, !dbg !9

then20:                                           ; preds = %merge15
  ret i64 16, !dbg !10

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !10

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !10
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !10
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !10
  %cond26 = trunc i64 %streq25 to i1, !dbg !10
  br i1 %cond26, label %then27, label %else28, !dbg !10

then27:                                           ; preds = %merge22
  ret i64 16, !dbg !11

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !11

merge29:                                          ; preds = %else28
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !11
  %fget31 = call i64 @PrimType.__field_get_name(ptr %xm.ptr30), !dbg !11
  %streq32 = call i64 @str_eq(i64 %fget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !11
  %cond33 = trunc i64 %streq32 to i1, !dbg !11
  br i1 %cond33, label %then34, label %else35, !dbg !11

then34:                                           ; preds = %merge29
  ret i64 32, !dbg !12

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !12

merge36:                                          ; preds = %else35
  %xm.ptr37 = inttoptr i64 %payload to ptr, !dbg !12
  %fget38 = call i64 @PrimType.__field_get_name(ptr %xm.ptr37), !dbg !12
  %streq39 = call i64 @str_eq(i64 %fget38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !12
  %cond40 = trunc i64 %streq39 to i1, !dbg !12
  br i1 %cond40, label %then41, label %else42, !dbg !12

then41:                                           ; preds = %merge36
  ret i64 32, !dbg !13

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !13

merge43:                                          ; preds = %else42
  %xm.ptr44 = inttoptr i64 %payload to ptr, !dbg !13
  %fget45 = call i64 @PrimType.__field_get_name(ptr %xm.ptr44), !dbg !13
  %streq46 = call i64 @str_eq(i64 %fget45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !13
  %cond47 = trunc i64 %streq46 to i1, !dbg !13
  br i1 %cond47, label %then48, label %else49, !dbg !13

then48:                                           ; preds = %merge43
  ret i64 64, !dbg !14

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !14

merge50:                                          ; preds = %else49
  %xm.ptr51 = inttoptr i64 %payload to ptr, !dbg !14
  %fget52 = call i64 @PrimType.__field_get_name(ptr %xm.ptr51), !dbg !14
  %streq53 = call i64 @str_eq(i64 %fget52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !14
  %cond54 = trunc i64 %streq53 to i1, !dbg !14
  br i1 %cond54, label %then55, label %else56, !dbg !14

then55:                                           ; preds = %merge50
  ret i64 64, !dbg !15

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !15

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !6

match.arm58:                                      ; preds = %match.next
  ret i64 0, !dbg !5
}

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

define i64 @float_bit_size(ptr %0) !dbg !16 {
entry:
  %t = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %t, align 8, !dbg !5
  %t1 = load ptr, ptr %t, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %is.null = icmp eq i64 %v.i64, 0, !dbg !5
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !5

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !5
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !5
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !5
  br label %tag.done, !dbg !5

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !5
  br label %tag.done, !dbg !5

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !5
  %ctor.ptr = call ptr @Type.Prim(), !dbg !5
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !5
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !5
  %ctag = zext i8 %ctag.i8 to i64, !dbg !5
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !5
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !5
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !5
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !5
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !5
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !5
  %cond = trunc i64 %streq to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

match.next:                                       ; preds = %tag.done
  br label %match.arm9, !dbg !18

then:                                             ; preds = %match.arm
  ret i64 32, !dbg !19

else:                                             ; preds = %match.arm
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !19
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !19
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !19
  %cond5 = trunc i64 %streq4 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i64 64, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !18

match.arm9:                                       ; preds = %match.next
  ret i64 0, !dbg !17
}

define i1 @is_signed_integer(ptr %0) !dbg !21 {
entry:
  %t = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %t, align 8, !dbg !17
  %t1 = load ptr, ptr %t, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %is.null = icmp eq i64 %v.i64, 0, !dbg !17
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !17

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !17
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !17
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !17
  br label %tag.done, !dbg !17

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !17
  br label %tag.done, !dbg !17

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !17
  %ctor.ptr = call ptr @Type.Prim(), !dbg !17
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !17
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !17
  %ctag = zext i8 %ctag.i8 to i64, !dbg !17
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  %r.i1 = trunc i64 %match.val to i1, !dbg !22
  ret i1 %r.i1, !dbg !22

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !17
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !17
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !17
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !17
  %cond = trunc i64 %streq to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

match.next:                                       ; preds = %tag.done
  br label %match.arm23, !dbg !23

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !24

else:                                             ; preds = %match.arm
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !24
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !24
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !24
  %cond5 = trunc i64 %streq4 to i1, !dbg !24
  br i1 %cond5, label %then6, label %else7, !dbg !24

then6:                                            ; preds = %merge
  ret i1 true, !dbg !25

else7:                                            ; preds = %merge
  br label %merge8, !dbg !25

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !25
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !25
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !25
  %cond12 = trunc i64 %streq11 to i1, !dbg !25
  br i1 %cond12, label %then13, label %else14, !dbg !25

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !26

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !26

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !26
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !26
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !26
  %cond19 = trunc i64 %streq18 to i1, !dbg !26
  br i1 %cond19, label %then20, label %else21, !dbg !26

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !27

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !27

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !23

match.arm23:                                      ; preds = %match.next
  ret i1 false, !dbg !22
}

define i1 @is_unsigned_integer(ptr %0) !dbg !28 {
entry:
  %t = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %t, align 8, !dbg !22
  %t1 = load ptr, ptr %t, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !22
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %is.null = icmp eq i64 %v.i64, 0, !dbg !22
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !22

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !22
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !22
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !22
  br label %tag.done, !dbg !22

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !22
  br label %tag.done, !dbg !22

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !22
  %ctor.ptr = call ptr @Type.Prim(), !dbg !22
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !22
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !22
  %ctag = zext i8 %ctag.i8 to i64, !dbg !22
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  %r.i1 = trunc i64 %match.val to i1, !dbg !29
  ret i1 %r.i1, !dbg !29

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !22
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !22
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !22
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !22
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !22
  %cond = trunc i64 %streq to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

match.next:                                       ; preds = %tag.done
  br label %match.arm30, !dbg !30

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !31

else:                                             ; preds = %match.arm
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !31
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !31
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !31
  %cond5 = trunc i64 %streq4 to i1, !dbg !31
  br i1 %cond5, label %then6, label %else7, !dbg !31

then6:                                            ; preds = %merge
  ret i1 true, !dbg !32

else7:                                            ; preds = %merge
  br label %merge8, !dbg !32

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !32
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !32
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !32
  %cond12 = trunc i64 %streq11 to i1, !dbg !32
  br i1 %cond12, label %then13, label %else14, !dbg !32

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !33

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !33

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !33
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !33
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !33
  %cond19 = trunc i64 %streq18 to i1, !dbg !33
  br i1 %cond19, label %then20, label %else21, !dbg !33

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !34

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !34

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !34
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !34
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !34
  %cond26 = trunc i64 %streq25 to i1, !dbg !34
  br i1 %cond26, label %then27, label %else28, !dbg !34

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !35

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !35

merge29:                                          ; preds = %else28
  ret i1 false, !dbg !30

match.arm30:                                      ; preds = %match.next
  ret i1 false, !dbg !29
}

define internal ptr @canonical_name(ptr %0) !dbg !36 {
entry:
  %t = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %t, align 8, !dbg !29
  %t1 = load ptr, ptr %t, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !29
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %is.null = icmp eq i64 %v.i64, 0, !dbg !29
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !29

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !29
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !29
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !29
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !29
  br label %tag.done, !dbg !29

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !29
  br label %tag.done, !dbg !29

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !29
  %ctor.ptr = call ptr @Type.Prim(), !dbg !29
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !29
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !29
  %ctag = zext i8 %ctag.i8 to i64, !dbg !29
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  %ret.ptr5 = inttoptr i64 %match.val to ptr, !dbg !37
  ret ptr %ret.ptr5, !dbg !37

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !29
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !29
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !29
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !29
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !29
  %cond = trunc i64 %streq to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !38

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !39

else:                                             ; preds = %match.arm
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !38
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !38
  %ret.ptr = inttoptr i64 %fget3 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

match.arm4:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !37
}

define internal ptr @normalize_byte(ptr %0) !dbg !40 {
entry:
  %t = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %t, align 8, !dbg !37
  %t1 = load ptr, ptr %t, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !37
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %is.null = icmp eq i64 %v.i64, 0, !dbg !37
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !37

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !37
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !37
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !37
  br label %tag.done, !dbg !37

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !37
  br label %tag.done, !dbg !37

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !37
  %ctor.ptr = call ptr @Type.Prim(), !dbg !37
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !37
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !37
  %ctag = zext i8 %ctag.i8 to i64, !dbg !37
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  %ret.ptr9 = inttoptr i64 %match.val to ptr, !dbg !41
  ret ptr %ret.ptr9, !dbg !41

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !37
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !37
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !37
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !37
  %cond = trunc i64 %streq to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

match.next:                                       ; preds = %tag.done
  br label %match.arm5, !dbg !42

then:                                             ; preds = %match.arm
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !43
  %ret.ptr = inttoptr i64 %TYPE_U8 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43

else:                                             ; preds = %match.arm
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %t2 = load ptr, ptr %t, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %t2 to i64, !dbg !42
  %ret.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !42
  ret ptr %ret.ptr4, !dbg !42

match.arm5:                                       ; preds = %match.next
  %t6 = load ptr, ptr %t, align 8, !dbg !41
  %v.i647 = ptrtoint ptr %t6 to i64, !dbg !41
  %ret.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !41
  ret ptr %ret.ptr8, !dbg !41
}

define i1 @is_widening(ptr %0, ptr %1) !dbg !44 {
entry:
  %from = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %from, align 8, !dbg !41
  %to = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %to, align 8, !dbg !41
  %from1 = load ptr, ptr %from, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %from1 to i64, !dbg !49
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %call = call ptr @canonical_name(ptr %a.ptr), !dbg !49
  %r.nat = ptrtoint ptr %call to i64, !dbg !49
  %from_name = alloca i64, align 8, !dbg !49
  store i64 %r.nat, ptr %from_name, align 8, !dbg !49
    #dbg_declare(ptr %from_name, !46, !DIExpression(), !50)
  %to2 = load ptr, ptr %to, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %to2 to i64, !dbg !51
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !51
  %call5 = call ptr @canonical_name(ptr %a.ptr4), !dbg !51
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !51
  %to_name = alloca i64, align 8, !dbg !51
  store i64 %r.nat6, ptr %to_name, align 8, !dbg !51
    #dbg_declare(ptr %to_name, !48, !DIExpression(), !52)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !51
  %cond = trunc i64 %streq to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i1 false, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %streq7 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !53
  %cond8 = trunc i64 %streq7 to i1, !dbg !53
  br i1 %cond8, label %then9, label %else10, !dbg !53

then9:                                            ; preds = %merge
  ret i1 false, !dbg !54

else10:                                           ; preds = %merge
  br label %merge11, !dbg !54

merge11:                                          ; preds = %else10
  %streq12 = call i64 @str_eq(i64 %r.nat, i64 %r.nat6), !dbg !54
  %cond13 = trunc i64 %streq12 to i1, !dbg !54
  br i1 %cond13, label %then14, label %else15, !dbg !54

then14:                                           ; preds = %merge11
  ret i1 false, !dbg !55

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !55

merge16:                                          ; preds = %else15
  %streq17 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !55
  %cond18 = trunc i64 %streq17 to i1, !dbg !55
  br i1 %cond18, label %then19, label %else20, !dbg !55

then19:                                           ; preds = %merge16
  %streq22 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !55
  %cond23 = trunc i64 %streq22 to i1, !dbg !55
  br i1 %cond23, label %then24, label %else25, !dbg !55

else20:                                           ; preds = %merge16
  br label %merge21, !dbg !56

merge21:                                          ; preds = %else20
  %streq37 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !56
  %cond38 = trunc i64 %streq37 to i1, !dbg !56
  br i1 %cond38, label %then39, label %else40, !dbg !56

then24:                                           ; preds = %then19
  ret i1 true, !dbg !57

else25:                                           ; preds = %then19
  br label %merge26, !dbg !57

merge26:                                          ; preds = %else25
  %streq27 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !57
  %cond28 = trunc i64 %streq27 to i1, !dbg !57
  br i1 %cond28, label %then29, label %else30, !dbg !57

then29:                                           ; preds = %merge26
  ret i1 true, !dbg !58

else30:                                           ; preds = %merge26
  br label %merge31, !dbg !58

merge31:                                          ; preds = %else30
  %streq32 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !58
  %cond33 = trunc i64 %streq32 to i1, !dbg !58
  br i1 %cond33, label %then34, label %else35, !dbg !58

then34:                                           ; preds = %merge31
  ret i1 true, !dbg !59

else35:                                           ; preds = %merge31
  br label %merge36, !dbg !59

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !56

then39:                                           ; preds = %merge21
  %streq42 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !56
  %cond43 = trunc i64 %streq42 to i1, !dbg !56
  br i1 %cond43, label %then44, label %else45, !dbg !56

else40:                                           ; preds = %merge21
  br label %merge41, !dbg !60

merge41:                                          ; preds = %else40
  %streq52 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !60
  %cond53 = trunc i64 %streq52 to i1, !dbg !60
  br i1 %cond53, label %then54, label %else55, !dbg !60

then44:                                           ; preds = %then39
  ret i1 true, !dbg !61

else45:                                           ; preds = %then39
  br label %merge46, !dbg !61

merge46:                                          ; preds = %else45
  %streq47 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !61
  %cond48 = trunc i64 %streq47 to i1, !dbg !61
  br i1 %cond48, label %then49, label %else50, !dbg !61

then49:                                           ; preds = %merge46
  ret i1 true, !dbg !62

else50:                                           ; preds = %merge46
  br label %merge51, !dbg !62

merge51:                                          ; preds = %else50
  ret i1 false, !dbg !60

then54:                                           ; preds = %merge41
  %streq57 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !60
  %cond58 = trunc i64 %streq57 to i1, !dbg !60
  br i1 %cond58, label %then59, label %else60, !dbg !60

else55:                                           ; preds = %merge41
  br label %merge56, !dbg !63

merge56:                                          ; preds = %else55
  %streq62 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !63
  %cond63 = trunc i64 %streq62 to i1, !dbg !63
  br i1 %cond63, label %then64, label %else65, !dbg !63

then59:                                           ; preds = %then54
  ret i1 true, !dbg !64

else60:                                           ; preds = %then54
  br label %merge61, !dbg !64

merge61:                                          ; preds = %else60
  ret i1 false, !dbg !63

then64:                                           ; preds = %merge56
  %streq67 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !63
  %cond68 = trunc i64 %streq67 to i1, !dbg !63
  br i1 %cond68, label %then69, label %else70, !dbg !63

else65:                                           ; preds = %merge56
  br label %merge66, !dbg !65

merge66:                                          ; preds = %else65
  %streq97 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !65
  %cond98 = trunc i64 %streq97 to i1, !dbg !65
  br i1 %cond98, label %then99, label %else100, !dbg !65

then69:                                           ; preds = %then64
  ret i1 true, !dbg !66

else70:                                           ; preds = %then64
  br label %merge71, !dbg !66

merge71:                                          ; preds = %else70
  %streq72 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !66
  %cond73 = trunc i64 %streq72 to i1, !dbg !66
  br i1 %cond73, label %then74, label %else75, !dbg !66

then74:                                           ; preds = %merge71
  ret i1 true, !dbg !67

else75:                                           ; preds = %merge71
  br label %merge76, !dbg !67

merge76:                                          ; preds = %else75
  %streq77 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !67
  %cond78 = trunc i64 %streq77 to i1, !dbg !67
  br i1 %cond78, label %then79, label %else80, !dbg !67

then79:                                           ; preds = %merge76
  ret i1 true, !dbg !68

else80:                                           ; preds = %merge76
  br label %merge81, !dbg !68

merge81:                                          ; preds = %else80
  %streq82 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !68
  %cond83 = trunc i64 %streq82 to i1, !dbg !68
  br i1 %cond83, label %then84, label %else85, !dbg !68

then84:                                           ; preds = %merge81
  ret i1 true, !dbg !69

else85:                                           ; preds = %merge81
  br label %merge86, !dbg !69

merge86:                                          ; preds = %else85
  %streq87 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !69
  %cond88 = trunc i64 %streq87 to i1, !dbg !69
  br i1 %cond88, label %then89, label %else90, !dbg !69

then89:                                           ; preds = %merge86
  ret i1 true, !dbg !70

else90:                                           ; preds = %merge86
  br label %merge91, !dbg !70

merge91:                                          ; preds = %else90
  %streq92 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !70
  %cond93 = trunc i64 %streq92 to i1, !dbg !70
  br i1 %cond93, label %then94, label %else95, !dbg !70

then94:                                           ; preds = %merge91
  ret i1 true, !dbg !71

else95:                                           ; preds = %merge91
  br label %merge96, !dbg !71

merge96:                                          ; preds = %else95
  ret i1 false, !dbg !65

then99:                                           ; preds = %merge66
  %streq102 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !65
  %cond103 = trunc i64 %streq102 to i1, !dbg !65
  br i1 %cond103, label %then104, label %else105, !dbg !65

else100:                                          ; preds = %merge66
  br label %merge101, !dbg !72

merge101:                                         ; preds = %else100
  %streq122 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !72
  %cond123 = trunc i64 %streq122 to i1, !dbg !72
  br i1 %cond123, label %then124, label %else125, !dbg !72

then104:                                          ; preds = %then99
  ret i1 true, !dbg !73

else105:                                          ; preds = %then99
  br label %merge106, !dbg !73

merge106:                                         ; preds = %else105
  %streq107 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !73
  %cond108 = trunc i64 %streq107 to i1, !dbg !73
  br i1 %cond108, label %then109, label %else110, !dbg !73

then109:                                          ; preds = %merge106
  ret i1 true, !dbg !74

else110:                                          ; preds = %merge106
  br label %merge111, !dbg !74

merge111:                                         ; preds = %else110
  %streq112 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !74
  %cond113 = trunc i64 %streq112 to i1, !dbg !74
  br i1 %cond113, label %then114, label %else115, !dbg !74

then114:                                          ; preds = %merge111
  ret i1 true, !dbg !75

else115:                                          ; preds = %merge111
  br label %merge116, !dbg !75

merge116:                                         ; preds = %else115
  %streq117 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !75
  %cond118 = trunc i64 %streq117 to i1, !dbg !75
  br i1 %cond118, label %then119, label %else120, !dbg !75

then119:                                          ; preds = %merge116
  ret i1 true, !dbg !76

else120:                                          ; preds = %merge116
  br label %merge121, !dbg !76

merge121:                                         ; preds = %else120
  ret i1 false, !dbg !72

then124:                                          ; preds = %merge101
  %streq127 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !72
  %cond128 = trunc i64 %streq127 to i1, !dbg !72
  br i1 %cond128, label %then129, label %else130, !dbg !72

else125:                                          ; preds = %merge101
  br label %merge126, !dbg !77

merge126:                                         ; preds = %else125
  %streq137 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !77
  %cond138 = trunc i64 %streq137 to i1, !dbg !77
  br i1 %cond138, label %then139, label %else140, !dbg !77

then129:                                          ; preds = %then124
  ret i1 true, !dbg !78

else130:                                          ; preds = %then124
  br label %merge131, !dbg !78

merge131:                                         ; preds = %else130
  %streq132 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !78
  %cond133 = trunc i64 %streq132 to i1, !dbg !78
  br i1 %cond133, label %then134, label %else135, !dbg !78

then134:                                          ; preds = %merge131
  ret i1 true, !dbg !79

else135:                                          ; preds = %merge131
  br label %merge136, !dbg !79

merge136:                                         ; preds = %else135
  ret i1 false, !dbg !77

then139:                                          ; preds = %merge126
  %streq142 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !77
  %cond143 = trunc i64 %streq142 to i1, !dbg !77
  br i1 %cond143, label %then144, label %else145, !dbg !77

else140:                                          ; preds = %merge126
  br label %merge141, !dbg !80

merge141:                                         ; preds = %else140
  ret i1 false, !dbg !81

then144:                                          ; preds = %then139
  ret i1 true, !dbg !82

else145:                                          ; preds = %then139
  br label %merge146, !dbg !82

merge146:                                         ; preds = %else145
  ret i1 false, !dbg !80
}

define i1 @is_narrowing(ptr %0, ptr %1) !dbg !83 {
entry:
  %from = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %from, align 8, !dbg !81
  %to = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %to, align 8, !dbg !81
  %from1 = load ptr, ptr %from, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %from1 to i64, !dbg !91
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %call = call ptr @canonical_name(ptr %a.ptr), !dbg !91
  %r.nat = ptrtoint ptr %call to i64, !dbg !91
  %from_name = alloca i64, align 8, !dbg !91
  store i64 %r.nat, ptr %from_name, align 8, !dbg !91
    #dbg_declare(ptr %from_name, !85, !DIExpression(), !92)
  %to2 = load ptr, ptr %to, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %to2 to i64, !dbg !93
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !93
  %call5 = call ptr @canonical_name(ptr %a.ptr4), !dbg !93
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !93
  %to_name = alloca i64, align 8, !dbg !93
  store i64 %r.nat6, ptr %to_name, align 8, !dbg !93
    #dbg_declare(ptr %to_name, !86, !DIExpression(), !94)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !93
  %cond = trunc i64 %streq to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i1 false, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %streq7 = call i64 @str_eq(i64 %r.nat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !95
  %cond8 = trunc i64 %streq7 to i1, !dbg !95
  br i1 %cond8, label %then9, label %else10, !dbg !95

then9:                                            ; preds = %merge
  ret i1 false, !dbg !96

else10:                                           ; preds = %merge
  br label %merge11, !dbg !96

merge11:                                          ; preds = %else10
  %streq12 = call i64 @str_eq(i64 %r.nat, i64 %r.nat6), !dbg !96
  %cond13 = trunc i64 %streq12 to i1, !dbg !96
  br i1 %cond13, label %then14, label %else15, !dbg !96

then14:                                           ; preds = %merge11
  ret i1 false, !dbg !97

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !97

merge16:                                          ; preds = %else15
  %from17 = load ptr, ptr %from, align 8, !dbg !98
  %v.i6418 = ptrtoint ptr %from17 to i64, !dbg !98
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !98
  %call20 = call i64 @integer_bit_size(ptr %a.ptr19), !dbg !98
  %from_int = alloca i64, align 8, !dbg !98
  store i64 %call20, ptr %from_int, align 8, !dbg !98
    #dbg_declare(ptr %from_int, !87, !DIExpression(), !99)
  %to21 = load ptr, ptr %to, align 8, !dbg !100
  %v.i6422 = ptrtoint ptr %to21 to i64, !dbg !100
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !100
  %call24 = call i64 @integer_bit_size(ptr %a.ptr23), !dbg !100
  %to_int = alloca i64, align 8, !dbg !100
  store i64 %call24, ptr %to_int, align 8, !dbg !100
    #dbg_declare(ptr %to_int, !88, !DIExpression(), !101)
  %from25 = load ptr, ptr %from, align 8, !dbg !102
  %v.i6426 = ptrtoint ptr %from25 to i64, !dbg !102
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !102
  %call28 = call i64 @float_bit_size(ptr %a.ptr27), !dbg !102
  %from_flt = alloca i64, align 8, !dbg !102
  store i64 %call28, ptr %from_flt, align 8, !dbg !102
    #dbg_declare(ptr %from_flt, !89, !DIExpression(), !103)
  %to29 = load ptr, ptr %to, align 8, !dbg !104
  %v.i6430 = ptrtoint ptr %to29 to i64, !dbg !104
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !104
  %call32 = call i64 @float_bit_size(ptr %a.ptr31), !dbg !104
  %to_flt = alloca i64, align 8, !dbg !104
  store i64 %call32, ptr %to_flt, align 8, !dbg !104
    #dbg_declare(ptr %to_flt, !90, !DIExpression(), !105)
  %gt = icmp sgt i64 %call20, 0, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %and.l = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !104

and.rhs:                                          ; preds = %merge16
  %gt33 = icmp sgt i64 %call24, 0, !dbg !104
  %gt.i6434 = zext i1 %gt33 to i64, !dbg !104
  %and.r = trunc i64 %gt.i6434 to i1, !dbg !104
  br label %and.merge, !dbg !104

and.merge:                                        ; preds = %and.rhs, %merge16
  %and = phi i64 [ 0, %merge16 ], [ %gt.i6434, %and.rhs ], !dbg !104
  %cond35 = trunc i64 %and to i1, !dbg !104
  br i1 %cond35, label %then36, label %else37, !dbg !104

then36:                                           ; preds = %and.merge
  %from39 = load ptr, ptr %from, align 8, !dbg !104
  %v.i6440 = ptrtoint ptr %from39 to i64, !dbg !104
  %to41 = load ptr, ptr %to, align 8, !dbg !104
  %v.i6442 = ptrtoint ptr %to41 to i64, !dbg !104
  %a.ptr43 = inttoptr i64 %v.i6440 to ptr, !dbg !104
  %a.ptr44 = inttoptr i64 %v.i6442 to ptr, !dbg !104
  %call45 = call i1 @is_cross_sign(ptr %a.ptr43, ptr %a.ptr44), !dbg !104
  %p.nat = zext i1 %call45 to i64, !dbg !104
  %cond46 = trunc i64 %p.nat to i1, !dbg !104
  br i1 %cond46, label %then47, label %else48, !dbg !104

else37:                                           ; preds = %and.merge
  br label %merge38, !dbg !106

merge38:                                          ; preds = %else37
  %gt56 = icmp sgt i64 %call28, 0, !dbg !106
  %gt.i6457 = zext i1 %gt56 to i64, !dbg !106
  %and.l58 = trunc i64 %gt.i6457 to i1, !dbg !106
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !106

then47:                                           ; preds = %then36
  ret i1 true, !dbg !107

else48:                                           ; preds = %then36
  br label %merge49, !dbg !107

merge49:                                          ; preds = %else48
  %gt50 = icmp sgt i64 %call20, %call24, !dbg !107
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !107
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !107
  br i1 %cond52, label %then53, label %else54, !dbg !107

then53:                                           ; preds = %merge49
  ret i1 true, !dbg !108

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !108

merge55:                                          ; preds = %else54
  ret i1 false, !dbg !106

and.rhs59:                                        ; preds = %merge38
  %gt61 = icmp sgt i64 %call32, 0, !dbg !106
  %gt.i6462 = zext i1 %gt61 to i64, !dbg !106
  %and.r63 = trunc i64 %gt.i6462 to i1, !dbg !106
  br label %and.merge60, !dbg !106

and.merge60:                                      ; preds = %and.rhs59, %merge38
  %and64 = phi i64 [ 0, %merge38 ], [ %gt.i6462, %and.rhs59 ], !dbg !106
  %cond65 = trunc i64 %and64 to i1, !dbg !106
  br i1 %cond65, label %then66, label %else67, !dbg !106

then66:                                           ; preds = %and.merge60
  %gt69 = icmp sgt i64 %call28, %call32, !dbg !106
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !106
  %cond71 = trunc i64 %gt.i6470 to i1, !dbg !106
  br i1 %cond71, label %then72, label %else73, !dbg !106

else67:                                           ; preds = %and.merge60
  br label %merge68, !dbg !109

merge68:                                          ; preds = %else67
  %gt75 = icmp sgt i64 %call28, 0, !dbg !109
  %gt.i6476 = zext i1 %gt75 to i64, !dbg !109
  %and.l77 = trunc i64 %gt.i6476 to i1, !dbg !109
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !109

then72:                                           ; preds = %then66
  ret i1 true, !dbg !110

else73:                                           ; preds = %then66
  br label %merge74, !dbg !110

merge74:                                          ; preds = %else73
  ret i1 false, !dbg !109

and.rhs78:                                        ; preds = %merge68
  %gt80 = icmp sgt i64 %call24, 0, !dbg !109
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !109
  %and.r82 = trunc i64 %gt.i6481 to i1, !dbg !109
  br label %and.merge79, !dbg !109

and.merge79:                                      ; preds = %and.rhs78, %merge68
  %and83 = phi i64 [ 0, %merge68 ], [ %gt.i6481, %and.rhs78 ], !dbg !109
  %cond84 = trunc i64 %and83 to i1, !dbg !109
  br i1 %cond84, label %then85, label %else86, !dbg !109

then85:                                           ; preds = %and.merge79
  ret i1 true, !dbg !111

else86:                                           ; preds = %and.merge79
  br label %merge87, !dbg !111

merge87:                                          ; preds = %else86
  %gt88 = icmp sgt i64 %call20, 0, !dbg !111
  %gt.i6489 = zext i1 %gt88 to i64, !dbg !111
  %and.l90 = trunc i64 %gt.i6489 to i1, !dbg !111
  br i1 %and.l90, label %and.rhs91, label %and.merge92, !dbg !111

and.rhs91:                                        ; preds = %merge87
  %gt93 = icmp sgt i64 %call32, 0, !dbg !111
  %gt.i6494 = zext i1 %gt93 to i64, !dbg !111
  %and.r95 = trunc i64 %gt.i6494 to i1, !dbg !111
  br label %and.merge92, !dbg !111

and.merge92:                                      ; preds = %and.rhs91, %merge87
  %and96 = phi i64 [ 0, %merge87 ], [ %gt.i6494, %and.rhs91 ], !dbg !111
  %cond97 = trunc i64 %and96 to i1, !dbg !111
  br i1 %cond97, label %then98, label %else99, !dbg !111

then98:                                           ; preds = %and.merge92
  %call101 = call i1 @is_int_to_float_narrowing(i64 %call20, i64 %call32), !dbg !112
  %p.nat102 = zext i1 %call101 to i64, !dbg !112
  %r.i1 = trunc i64 %p.nat102 to i1, !dbg !112
  ret i1 %r.i1, !dbg !112

else99:                                           ; preds = %and.merge92
  br label %merge100, !dbg !112

merge100:                                         ; preds = %else99
  ret i1 false, !dbg !113
}

define i1 @is_cross_sign(ptr %0, ptr %1) !dbg !114 {
entry:
  %from = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %from, align 8, !dbg !113
  %to = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %to, align 8, !dbg !113
  %from1 = load ptr, ptr %from, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %from1 to i64, !dbg !113
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %call = call i1 @is_signed_integer(ptr %a.ptr), !dbg !113
  %p.nat = zext i1 %call to i64, !dbg !113
  %and.l = trunc i64 %p.nat to i1, !dbg !113
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !113

and.rhs:                                          ; preds = %entry
  %to2 = load ptr, ptr %to, align 8, !dbg !113
  %v.i643 = ptrtoint ptr %to2 to i64, !dbg !113
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !113
  %call5 = call i1 @is_unsigned_integer(ptr %a.ptr4), !dbg !113
  %p.nat6 = zext i1 %call5 to i64, !dbg !113
  %and.r = trunc i64 %p.nat6 to i1, !dbg !113
  br label %and.merge, !dbg !113

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %p.nat6, %and.rhs ], !dbg !113
  %cond = trunc i64 %and to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !118

else:                                             ; preds = %and.merge
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %from7 = load ptr, ptr %from, align 8, !dbg !118
  %v.i648 = ptrtoint ptr %from7 to i64, !dbg !118
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !118
  %call10 = call i1 @is_unsigned_integer(ptr %a.ptr9), !dbg !118
  %p.nat11 = zext i1 %call10 to i64, !dbg !118
  %and.l12 = trunc i64 %p.nat11 to i1, !dbg !118
  br i1 %and.l12, label %and.rhs13, label %and.merge14, !dbg !118

and.rhs13:                                        ; preds = %merge
  %to15 = load ptr, ptr %to, align 8, !dbg !118
  %v.i6416 = ptrtoint ptr %to15 to i64, !dbg !118
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !118
  %call18 = call i1 @is_signed_integer(ptr %a.ptr17), !dbg !118
  %p.nat19 = zext i1 %call18 to i64, !dbg !118
  %and.r20 = trunc i64 %p.nat19 to i1, !dbg !118
  br label %and.merge14, !dbg !118

and.merge14:                                      ; preds = %and.rhs13, %merge
  %and21 = phi i64 [ 0, %merge ], [ %p.nat19, %and.rhs13 ], !dbg !118
  %cond22 = trunc i64 %and21 to i1, !dbg !118
  br i1 %cond22, label %then23, label %else24, !dbg !118

then23:                                           ; preds = %and.merge14
  %from26 = load ptr, ptr %from, align 8, !dbg !119
  %v.i6427 = ptrtoint ptr %from26 to i64, !dbg !119
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !119
  %call29 = call i64 @integer_bit_size(ptr %a.ptr28), !dbg !119
  %from_bits = alloca i64, align 8, !dbg !119
  store i64 %call29, ptr %from_bits, align 8, !dbg !119
    #dbg_declare(ptr %from_bits, !116, !DIExpression(), !120)
  %to30 = load ptr, ptr %to, align 8, !dbg !121
  %v.i6431 = ptrtoint ptr %to30 to i64, !dbg !121
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !121
  %call33 = call i64 @integer_bit_size(ptr %a.ptr32), !dbg !121
  %to_bits = alloca i64, align 8, !dbg !121
  store i64 %call33, ptr %to_bits, align 8, !dbg !121
    #dbg_declare(ptr %to_bits, !117, !DIExpression(), !122)
  %le = icmp sle i64 %call33, %call29, !dbg !121
  %le.i64 = zext i1 %le to i64, !dbg !121
  %cond34 = trunc i64 %le.i64 to i1, !dbg !121
  br i1 %cond34, label %then35, label %else36, !dbg !121

else24:                                           ; preds = %and.merge14
  br label %merge25, !dbg !123

merge25:                                          ; preds = %else24
  ret i1 false, !dbg !124

then35:                                           ; preds = %then23
  ret i1 true, !dbg !125

else36:                                           ; preds = %then23
  br label %merge37, !dbg !125

merge37:                                          ; preds = %else36
  ret i1 false, !dbg !123
}

define internal i1 @is_int_to_float_narrowing(i64 %0, i64 %1) !dbg !126 {
entry:
  %int_bits = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %int_bits, align 8, !dbg !124
  %float_bits = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %float_bits, align 8, !dbg !124
  %F32_MANTISSA = alloca i64, align 8, !dbg !130
  store i64 24, ptr %F32_MANTISSA, align 8, !dbg !130
    #dbg_declare(ptr %F32_MANTISSA, !128, !DIExpression(), !131)
  %F64_MANTISSA = alloca i64, align 8, !dbg !132
  store i64 53, ptr %F64_MANTISSA, align 8, !dbg !132
    #dbg_declare(ptr %F64_MANTISSA, !129, !DIExpression(), !133)
  %float_bits1 = load i64, ptr %float_bits, align 8, !dbg !132
  %eq = icmp eq i64 %float_bits1, 32, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  %int_bits2 = load i64, ptr %int_bits, align 8, !dbg !132
  %gt = icmp sgt i64 %int_bits2, 24, !dbg !132
  %gt.i64 = zext i1 %gt to i64, !dbg !132
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !132
  br i1 %cond3, label %then4, label %else5, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %float_bits7 = load i64, ptr %float_bits, align 8, !dbg !134
  %eq8 = icmp eq i64 %float_bits7, 64, !dbg !134
  %eq.i649 = zext i1 %eq8 to i64, !dbg !134
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !134
  br i1 %cond10, label %then11, label %else12, !dbg !134

then4:                                            ; preds = %then
  ret i1 true, !dbg !135

else5:                                            ; preds = %then
  br label %merge6, !dbg !135

merge6:                                           ; preds = %else5
  ret i1 false, !dbg !134

then11:                                           ; preds = %merge
  %int_bits14 = load i64, ptr %int_bits, align 8, !dbg !134
  %gt15 = icmp sgt i64 %int_bits14, 53, !dbg !134
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !134
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !134
  br i1 %cond17, label %then18, label %else19, !dbg !134

else12:                                           ; preds = %merge
  br label %merge13, !dbg !136

merge13:                                          ; preds = %else12
  ret i1 false, !dbg !137

then18:                                           ; preds = %then11
  ret i1 true, !dbg !138

else19:                                           ; preds = %then11
  br label %merge20, !dbg !138

merge20:                                          ; preds = %else19
  ret i1 false, !dbg !136
}

define void @Checker.check_narrowing_conversion(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !139 {
entry:
  %self = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %self, align 8, !dbg !137
  %pos = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %pos, align 8, !dbg !137
  %from = alloca ptr, align 8, !dbg !137
  store ptr %2, ptr %from, align 8, !dbg !137
  %to = alloca ptr, align 8, !dbg !137
  store ptr %3, ptr %to, align 8, !dbg !137
  %from1 = load ptr, ptr %from, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %from1 to i64, !dbg !137
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %is.null = icmp eq i64 %v.i64, 0, !dbg !137
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !137

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !137
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !137
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !137
  br label %tag.done, !dbg !137

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !137
  br label %tag.done, !dbg !137

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !137
  %ctor.ptr = call ptr @Type.Error(), !dbg !137
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !137
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !137
  %ctag = zext i8 %ctag.i8 to i64, !dbg !137
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.arm9
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  %to10 = load ptr, ptr %to, align 8, !dbg !143
  %v.i6411 = ptrtoint ptr %to10 to i64, !dbg !143
  %match.res12 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res12, align 8, !dbg !143
  %is.null13 = icmp eq i64 %v.i6411, 0, !dbg !143
  br i1 %is.null13, label %tag.null15, label %tag.gep14, !dbg !143

match.arm:                                        ; preds = %tag.done
  ret void, !dbg !144

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Void(), !dbg !144
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !144
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !144
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !144
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !144
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !144

match.arm2:                                       ; preds = %match.next
  ret void, !dbg !143

match.next8:                                      ; preds = %match.next
  br label %match.arm9, !dbg !143

match.arm9:                                       ; preds = %match.next8
  br label %match.end, !dbg !143

tag.gep14:                                        ; preds = %match.end
  %subj.ptr17 = inttoptr i64 %v.i6411 to ptr, !dbg !143
  %tag.ptr18 = getelementptr inbounds nuw %Type, ptr %subj.ptr17, i32 0, i32 0, !dbg !143
  %tag.i819 = load i8, ptr %tag.ptr18, align 1, !dbg !143
  %tag.ext20 = zext i8 %tag.i819 to i64, !dbg !143
  br label %tag.done16, !dbg !143

tag.null15:                                       ; preds = %match.end
  %tag.mask21 = and i64 %v.i6411, 255, !dbg !143
  br label %tag.done16, !dbg !143

tag.done16:                                       ; preds = %tag.null15, %tag.gep14
  %tag22 = phi i64 [ %tag.ext20, %tag.gep14 ], [ %tag.mask21, %tag.null15 ], !dbg !143
  %ctor.ptr25 = call ptr @Type.Error(), !dbg !143
  %ctag.ptr26 = getelementptr inbounds nuw %Type, ptr %ctor.ptr25, i32 0, i32 0, !dbg !143
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !143
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !143
  %match.cmp29 = icmp eq i64 %tag22, %ctag28, !dbg !143
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !143

match.end23:                                      ; preds = %match.arm38
  %match.val39 = load i64, ptr %match.res12, align 8, !dbg !145
  %from40 = load ptr, ptr %from, align 8, !dbg !146
  %v.i6441 = ptrtoint ptr %from40 to i64, !dbg !146
  %a.ptr = inttoptr i64 %v.i6441 to ptr, !dbg !146
  %call = call ptr @normalize_byte(ptr %a.ptr), !dbg !146
  %r.nat = ptrtoint ptr %call to i64, !dbg !146
  %norm_from = alloca i64, align 8, !dbg !146
  store i64 %r.nat, ptr %norm_from, align 8, !dbg !146
    #dbg_declare(ptr %norm_from, !141, !DIExpression(), !147)
  %to42 = load ptr, ptr %to, align 8, !dbg !148
  %v.i6443 = ptrtoint ptr %to42 to i64, !dbg !148
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !148
  %call45 = call ptr @normalize_byte(ptr %a.ptr44), !dbg !148
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !148
  %norm_to = alloca i64, align 8, !dbg !148
  store i64 %r.nat46, ptr %norm_to, align 8, !dbg !148
    #dbg_declare(ptr %norm_to, !142, !DIExpression(), !149)
  %call47 = call i64 @types_equal(i64 %r.nat, i64 %r.nat46), !dbg !148
  %cond = trunc i64 %call47 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

match.arm24:                                      ; preds = %tag.done16
  ret void, !dbg !150

match.next30:                                     ; preds = %tag.done16
  %ctor.ptr32 = call ptr @Type.Void(), !dbg !150
  %ctag.ptr33 = getelementptr inbounds nuw %Type, ptr %ctor.ptr32, i32 0, i32 0, !dbg !150
  %ctag.i834 = load i8, ptr %ctag.ptr33, align 1, !dbg !150
  %ctag35 = zext i8 %ctag.i834 to i64, !dbg !150
  %match.cmp36 = icmp eq i64 %tag22, %ctag35, !dbg !150
  br i1 %match.cmp36, label %match.arm31, label %match.next37, !dbg !150

match.arm31:                                      ; preds = %match.next30
  ret void, !dbg !145

match.next37:                                     ; preds = %match.next30
  br label %match.arm38, !dbg !145

match.arm38:                                      ; preds = %match.next37
  br label %match.end23, !dbg !145

then:                                             ; preds = %match.end23
  ret void, !dbg !151

else:                                             ; preds = %match.end23
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %call48 = call i64 @is_numeric(i64 %r.nat), !dbg !151
  %not.cmp = icmp eq i64 %call48, 0, !dbg !151
  %not = zext i1 %not.cmp to i64, !dbg !151
  %or.l = trunc i64 %not to i1, !dbg !151
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !151

or.rhs:                                           ; preds = %merge
  %call49 = call i64 @is_numeric(i64 %r.nat46), !dbg !151
  %not.cmp50 = icmp eq i64 %call49, 0, !dbg !151
  %not51 = zext i1 %not.cmp50 to i64, !dbg !151
  br label %or.merge, !dbg !151

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %not51, %or.rhs ], !dbg !151
  %cond52 = trunc i64 %or to i1, !dbg !151
  br i1 %cond52, label %then53, label %else54, !dbg !151

then53:                                           ; preds = %or.merge
  %self56 = load i64, ptr %self, align 8, !dbg !151
  %pos57 = load i64, ptr %pos, align 8, !dbg !151
  %call58 = call i64 @Checker.error(i64 %self56, i64 %pos57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !151
  ret void, !dbg !152

else54:                                           ; preds = %or.merge
  br label %merge55, !dbg !152

merge55:                                          ; preds = %else54
  %a.ptr59 = inttoptr i64 %r.nat to ptr, !dbg !152
  %a.ptr60 = inttoptr i64 %r.nat46 to ptr, !dbg !152
  %call61 = call i1 @is_widening(ptr %a.ptr59, ptr %a.ptr60), !dbg !152
  %p.nat = zext i1 %call61 to i64, !dbg !152
  %cond62 = trunc i64 %p.nat to i1, !dbg !152
  br i1 %cond62, label %then63, label %else64, !dbg !152

then63:                                           ; preds = %merge55
  ret void, !dbg !153

else64:                                           ; preds = %merge55
  br label %merge65, !dbg !153

merge65:                                          ; preds = %else64
  %a.ptr66 = inttoptr i64 %r.nat to ptr, !dbg !153
  %a.ptr67 = inttoptr i64 %r.nat46 to ptr, !dbg !153
  %call68 = call i1 @is_narrowing(ptr %a.ptr66, ptr %a.ptr67), !dbg !153
  %p.nat69 = zext i1 %call68 to i64, !dbg !153
  %not.cmp70 = icmp eq i64 %p.nat69, 0, !dbg !153
  %not71 = zext i1 %not.cmp70 to i64, !dbg !153
  %cond72 = trunc i64 %not71 to i1, !dbg !153
  br i1 %cond72, label %then73, label %else74, !dbg !153

then73:                                           ; preds = %merge65
  ret void, !dbg !154

else74:                                           ; preds = %merge65
  br label %merge75, !dbg !154

merge75:                                          ; preds = %else74
  %a.ptr76 = inttoptr i64 %r.nat to ptr, !dbg !154
  %a.ptr77 = inttoptr i64 %r.nat46 to ptr, !dbg !154
  %call78 = call i1 @has_sign_mismatch(ptr %a.ptr76, ptr %a.ptr77), !dbg !154
  %p.nat79 = zext i1 %call78 to i64, !dbg !154
  %cond80 = trunc i64 %p.nat79 to i1, !dbg !154
  br i1 %cond80, label %then81, label %else82, !dbg !154

then81:                                           ; preds = %merge75
  %self84 = load i64, ptr %self, align 8, !dbg !154
  %pos85 = load i64, ptr %pos, align 8, !dbg !154
  %call86 = call i64 @Checker.error(i64 %self84, i64 %pos85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !154
  ret void, !dbg !155

else82:                                           ; preds = %merge75
  br label %merge83, !dbg !155

merge83:                                          ; preds = %else82
  %call87 = call i64 @is_float(i64 %r.nat), !dbg !155
  %and.l = trunc i64 %call87 to i1, !dbg !155
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !155

and.rhs:                                          ; preds = %merge83
  %call88 = call i64 @is_integer(i64 %r.nat46), !dbg !155
  %and.r = trunc i64 %call88 to i1, !dbg !155
  br label %and.merge, !dbg !155

and.merge:                                        ; preds = %and.rhs, %merge83
  %and = phi i64 [ 0, %merge83 ], [ %call88, %and.rhs ], !dbg !155
  %cond89 = trunc i64 %and to i1, !dbg !155
  br i1 %cond89, label %then90, label %else91, !dbg !155

then90:                                           ; preds = %and.merge
  %self93 = load i64, ptr %self, align 8, !dbg !155
  %pos94 = load i64, ptr %pos, align 8, !dbg !155
  %call95 = call i64 @Checker.error(i64 %self93, i64 %pos94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !155
  ret void, !dbg !156

else91:                                           ; preds = %and.merge
  br label %merge92, !dbg !156

merge92:                                          ; preds = %else91
  %self96 = load i64, ptr %self, align 8, !dbg !156
  %pos97 = load i64, ptr %pos, align 8, !dbg !156
  %call98 = call i64 @Checker.error(i64 %self96, i64 %pos97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !156
  ret void, !dbg !156
}

declare i64 @Type.Error()

declare i64 @Type.Void()

declare i64 @types_equal(i64, i64)

declare i64 @is_numeric(i64)

declare i64 @Checker.error(i64, i64, i64)

define internal i1 @has_sign_mismatch(ptr %0, ptr %1) !dbg !157 {
entry:
  %from = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %from, align 8, !dbg !156
  %to = alloca ptr, align 8, !dbg !156
  store ptr %1, ptr %to, align 8, !dbg !156
  %from1 = load ptr, ptr %from, align 8, !dbg !156
  %v.i64 = ptrtoint ptr %from1 to i64, !dbg !156
  %call = call i64 @is_integer(i64 %v.i64), !dbg !156
  %not.cmp = icmp eq i64 %call, 0, !dbg !156
  %not = zext i1 %not.cmp to i64, !dbg !156
  %cond = trunc i64 %not to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret i1 false, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %to2 = load ptr, ptr %to, align 8, !dbg !161
  %v.i643 = ptrtoint ptr %to2 to i64, !dbg !161
  %call4 = call i64 @is_integer(i64 %v.i643), !dbg !161
  %not.cmp5 = icmp eq i64 %call4, 0, !dbg !161
  %not6 = zext i1 %not.cmp5 to i64, !dbg !161
  %cond7 = trunc i64 %not6 to i1, !dbg !161
  br i1 %cond7, label %then8, label %else9, !dbg !161

then8:                                            ; preds = %merge
  ret i1 false, !dbg !162

else9:                                            ; preds = %merge
  br label %merge10, !dbg !162

merge10:                                          ; preds = %else9
  %from11 = load ptr, ptr %from, align 8, !dbg !162
  %v.i6412 = ptrtoint ptr %from11 to i64, !dbg !162
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !162
  %call13 = call i1 @is_signed_integer(ptr %a.ptr), !dbg !162
  %p.nat = zext i1 %call13 to i64, !dbg !162
  %and.l = trunc i64 %p.nat to i1, !dbg !162
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !162

and.rhs:                                          ; preds = %merge10
  %to14 = load ptr, ptr %to, align 8, !dbg !162
  %v.i6415 = ptrtoint ptr %to14 to i64, !dbg !162
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !162
  %call17 = call i1 @is_unsigned_integer(ptr %a.ptr16), !dbg !162
  %p.nat18 = zext i1 %call17 to i64, !dbg !162
  %and.r = trunc i64 %p.nat18 to i1, !dbg !162
  br label %and.merge, !dbg !162

and.merge:                                        ; preds = %and.rhs, %merge10
  %and = phi i64 [ 0, %merge10 ], [ %p.nat18, %and.rhs ], !dbg !162
  %cond19 = trunc i64 %and to i1, !dbg !162
  br i1 %cond19, label %then20, label %else21, !dbg !162

then20:                                           ; preds = %and.merge
  ret i1 true, !dbg !163

else21:                                           ; preds = %and.merge
  br label %merge22, !dbg !163

merge22:                                          ; preds = %else21
  %from23 = load ptr, ptr %from, align 8, !dbg !163
  %v.i6424 = ptrtoint ptr %from23 to i64, !dbg !163
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !163
  %call26 = call i1 @is_unsigned_integer(ptr %a.ptr25), !dbg !163
  %p.nat27 = zext i1 %call26 to i64, !dbg !163
  %and.l28 = trunc i64 %p.nat27 to i1, !dbg !163
  br i1 %and.l28, label %and.rhs29, label %and.merge30, !dbg !163

and.rhs29:                                        ; preds = %merge22
  %to31 = load ptr, ptr %to, align 8, !dbg !163
  %v.i6432 = ptrtoint ptr %to31 to i64, !dbg !163
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !163
  %call34 = call i1 @is_signed_integer(ptr %a.ptr33), !dbg !163
  %p.nat35 = zext i1 %call34 to i64, !dbg !163
  %and.r36 = trunc i64 %p.nat35 to i1, !dbg !163
  br label %and.merge30, !dbg !163

and.merge30:                                      ; preds = %and.rhs29, %merge22
  %and37 = phi i64 [ 0, %merge22 ], [ %p.nat35, %and.rhs29 ], !dbg !163
  %cond38 = trunc i64 %and37 to i1, !dbg !163
  br i1 %cond38, label %then39, label %else40, !dbg !163

then39:                                           ; preds = %and.merge30
  %from42 = load ptr, ptr %from, align 8, !dbg !164
  %v.i6443 = ptrtoint ptr %from42 to i64, !dbg !164
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !164
  %call45 = call i64 @integer_bit_size(ptr %a.ptr44), !dbg !164
  %from_bits = alloca i64, align 8, !dbg !164
  store i64 %call45, ptr %from_bits, align 8, !dbg !164
    #dbg_declare(ptr %from_bits, !159, !DIExpression(), !165)
  %to46 = load ptr, ptr %to, align 8, !dbg !166
  %v.i6447 = ptrtoint ptr %to46 to i64, !dbg !166
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !166
  %call49 = call i64 @integer_bit_size(ptr %a.ptr48), !dbg !166
  %to_bits = alloca i64, align 8, !dbg !166
  store i64 %call49, ptr %to_bits, align 8, !dbg !166
    #dbg_declare(ptr %to_bits, !160, !DIExpression(), !167)
  %le = icmp sle i64 %call49, %call45, !dbg !166
  %le.i64 = zext i1 %le to i64, !dbg !166
  %cond50 = trunc i64 %le.i64 to i1, !dbg !166
  br i1 %cond50, label %then51, label %else52, !dbg !166

else40:                                           ; preds = %and.merge30
  br label %merge41, !dbg !168

merge41:                                          ; preds = %else40
  ret i1 false, !dbg !169

then51:                                           ; preds = %then39
  ret i1 true, !dbg !170

else52:                                           ; preds = %then39
  br label %merge53, !dbg !170

merge53:                                          ; preds = %else52
  ret i1 false, !dbg !168
}

declare i64 @is_float(i64)

declare i64 @is_integer(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/narrowing.vl", directory: ".")
!2 = distinct !DISubprogram(name: "integer_bit_size", linkageName: "integer_bit_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 44, column: 16, scope: !2)
!6 = !DILocation(line: 42, column: 13, scope: !2)
!7 = !DILocation(line: 33, column: 33, scope: !2)
!8 = !DILocation(line: 34, column: 33, scope: !2)
!9 = !DILocation(line: 35, column: 35, scope: !2)
!10 = !DILocation(line: 36, column: 34, scope: !2)
!11 = !DILocation(line: 37, column: 34, scope: !2)
!12 = !DILocation(line: 38, column: 34, scope: !2)
!13 = !DILocation(line: 39, column: 34, scope: !2)
!14 = !DILocation(line: 40, column: 34, scope: !2)
!15 = !DILocation(line: 41, column: 34, scope: !2)
!16 = distinct !DISubprogram(name: "float_bit_size", linkageName: "float_bit_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 56, column: 16, scope: !16)
!18 = !DILocation(line: 54, column: 13, scope: !16)
!19 = !DILocation(line: 52, column: 34, scope: !16)
!20 = !DILocation(line: 53, column: 34, scope: !16)
!21 = distinct !DISubprogram(name: "is_signed_integer", linkageName: "is_signed_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 70, column: 16, scope: !21)
!23 = !DILocation(line: 68, column: 13, scope: !21)
!24 = !DILocation(line: 64, column: 33, scope: !21)
!25 = !DILocation(line: 65, column: 34, scope: !21)
!26 = !DILocation(line: 66, column: 34, scope: !21)
!27 = !DILocation(line: 67, column: 34, scope: !21)
!28 = distinct !DISubprogram(name: "is_unsigned_integer", linkageName: "is_unsigned_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 85, column: 16, scope: !28)
!30 = !DILocation(line: 83, column: 13, scope: !28)
!31 = !DILocation(line: 78, column: 33, scope: !28)
!32 = !DILocation(line: 79, column: 34, scope: !28)
!33 = !DILocation(line: 80, column: 34, scope: !28)
!34 = !DILocation(line: 81, column: 34, scope: !28)
!35 = !DILocation(line: 82, column: 35, scope: !28)
!36 = distinct !DISubprogram(name: "canonical_name", linkageName: "canonical_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 101, column: 16, scope: !36)
!38 = !DILocation(line: 99, column: 13, scope: !36)
!39 = !DILocation(line: 97, column: 17, scope: !36)
!40 = distinct !DISubprogram(name: "normalize_byte", linkageName: "normalize_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 114, column: 16, scope: !40)
!42 = !DILocation(line: 112, column: 13, scope: !40)
!43 = !DILocation(line: 110, column: 17, scope: !40)
!44 = distinct !DISubprogram(name: "is_widening", linkageName: "is_widening", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !48}
!46 = !DILocalVariable(name: "from_name", scope: !44, file: !1, line: 129, type: !47)
!47 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!48 = !DILocalVariable(name: "to_name", scope: !44, file: !1, line: 130, type: !47)
!49 = !DILocation(line: 129, column: 5, scope: !44)
!50 = !DILocation(line: 129, scope: !44)
!51 = !DILocation(line: 130, column: 5, scope: !44)
!52 = !DILocation(line: 130, scope: !44)
!53 = !DILocation(line: 133, column: 26, scope: !44)
!54 = !DILocation(line: 134, column: 24, scope: !44)
!55 = !DILocation(line: 137, column: 31, scope: !44)
!56 = !DILocation(line: 144, column: 9, scope: !44)
!57 = !DILocation(line: 141, column: 31, scope: !44)
!58 = !DILocation(line: 142, column: 31, scope: !44)
!59 = !DILocation(line: 143, column: 31, scope: !44)
!60 = !DILocation(line: 149, column: 9, scope: !44)
!61 = !DILocation(line: 147, column: 31, scope: !44)
!62 = !DILocation(line: 148, column: 31, scope: !44)
!63 = !DILocation(line: 153, column: 9, scope: !44)
!64 = !DILocation(line: 152, column: 31, scope: !44)
!65 = !DILocation(line: 165, column: 9, scope: !44)
!66 = !DILocation(line: 158, column: 31, scope: !44)
!67 = !DILocation(line: 159, column: 31, scope: !44)
!68 = !DILocation(line: 160, column: 31, scope: !44)
!69 = !DILocation(line: 162, column: 31, scope: !44)
!70 = !DILocation(line: 163, column: 31, scope: !44)
!71 = !DILocation(line: 164, column: 31, scope: !44)
!72 = !DILocation(line: 173, column: 9, scope: !44)
!73 = !DILocation(line: 168, column: 31, scope: !44)
!74 = !DILocation(line: 169, column: 31, scope: !44)
!75 = !DILocation(line: 171, column: 31, scope: !44)
!76 = !DILocation(line: 172, column: 31, scope: !44)
!77 = !DILocation(line: 179, column: 9, scope: !44)
!78 = !DILocation(line: 176, column: 31, scope: !44)
!79 = !DILocation(line: 178, column: 31, scope: !44)
!80 = !DILocation(line: 185, column: 9, scope: !44)
!81 = !DILocation(line: 188, column: 5, scope: !44)
!82 = !DILocation(line: 184, column: 31, scope: !44)
!83 = distinct !DISubprogram(name: "is_narrowing", linkageName: "is_narrowing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87, !88, !89, !90}
!85 = !DILocalVariable(name: "from_name", scope: !83, file: !1, line: 203, type: !47)
!86 = !DILocalVariable(name: "to_name", scope: !83, file: !1, line: 204, type: !47)
!87 = !DILocalVariable(name: "from_int", scope: !83, file: !1, line: 210, type: !47)
!88 = !DILocalVariable(name: "to_int", scope: !83, file: !1, line: 211, type: !47)
!89 = !DILocalVariable(name: "from_flt", scope: !83, file: !1, line: 212, type: !47)
!90 = !DILocalVariable(name: "to_flt", scope: !83, file: !1, line: 213, type: !47)
!91 = !DILocation(line: 203, column: 5, scope: !83)
!92 = !DILocation(line: 203, scope: !83)
!93 = !DILocation(line: 204, column: 5, scope: !83)
!94 = !DILocation(line: 204, scope: !83)
!95 = !DILocation(line: 206, column: 26, scope: !83)
!96 = !DILocation(line: 207, column: 24, scope: !83)
!97 = !DILocation(line: 208, column: 31, scope: !83)
!98 = !DILocation(line: 210, column: 5, scope: !83)
!99 = !DILocation(line: 210, scope: !83)
!100 = !DILocation(line: 211, column: 5, scope: !83)
!101 = !DILocation(line: 211, scope: !83)
!102 = !DILocation(line: 212, column: 5, scope: !83)
!103 = !DILocation(line: 212, scope: !83)
!104 = !DILocation(line: 213, column: 5, scope: !83)
!105 = !DILocation(line: 213, scope: !83)
!106 = !DILocation(line: 225, column: 9, scope: !83)
!107 = !DILocation(line: 219, column: 13, scope: !83)
!108 = !DILocation(line: 223, column: 13, scope: !83)
!109 = !DILocation(line: 234, column: 9, scope: !83)
!110 = !DILocation(line: 232, column: 13, scope: !83)
!111 = !DILocation(line: 239, column: 9, scope: !83)
!112 = !DILocation(line: 247, column: 9, scope: !83)
!113 = !DILocation(line: 250, column: 5, scope: !83)
!114 = distinct !DISubprogram(name: "is_cross_sign", linkageName: "is_cross_sign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "from_bits", scope: !114, file: !1, line: 263, type: !47)
!117 = !DILocalVariable(name: "to_bits", scope: !114, file: !1, line: 264, type: !47)
!118 = !DILocation(line: 256, column: 9, scope: !114)
!119 = !DILocation(line: 263, column: 9, scope: !114)
!120 = !DILocation(line: 263, scope: !114)
!121 = !DILocation(line: 264, column: 9, scope: !114)
!122 = !DILocation(line: 264, scope: !114)
!123 = !DILocation(line: 268, column: 9, scope: !114)
!124 = !DILocation(line: 270, column: 5, scope: !114)
!125 = !DILocation(line: 266, column: 13, scope: !114)
!126 = distinct !DISubprogram(name: "is_int_to_float_narrowing", linkageName: "is_int_to_float_narrowing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129}
!128 = !DILocalVariable(name: "F32_MANTISSA", scope: !126, file: !1, line: 276, type: !47)
!129 = !DILocalVariable(name: "F64_MANTISSA", scope: !126, file: !1, line: 277, type: !47)
!130 = !DILocation(line: 276, column: 5, scope: !126)
!131 = !DILocation(line: 276, scope: !126)
!132 = !DILocation(line: 277, column: 5, scope: !126)
!133 = !DILocation(line: 277, scope: !126)
!134 = !DILocation(line: 284, column: 9, scope: !126)
!135 = !DILocation(line: 282, column: 13, scope: !126)
!136 = !DILocation(line: 291, column: 9, scope: !126)
!137 = !DILocation(line: 293, column: 5, scope: !126)
!138 = !DILocation(line: 289, column: 13, scope: !126)
!139 = distinct !DISubprogram(name: "Checker.check_narrowing_conversion", linkageName: "Checker.check_narrowing_conversion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142}
!141 = !DILocalVariable(name: "norm_from", scope: !139, file: !1, line: 321, type: !47)
!142 = !DILocalVariable(name: "norm_to", scope: !139, file: !1, line: 322, type: !47)
!143 = !DILocation(line: 311, column: 28, scope: !139)
!144 = !DILocation(line: 310, column: 29, scope: !139)
!145 = !DILocation(line: 316, column: 28, scope: !139)
!146 = !DILocation(line: 321, column: 9, scope: !139)
!147 = !DILocation(line: 321, scope: !139)
!148 = !DILocation(line: 322, column: 9, scope: !139)
!149 = !DILocation(line: 322, scope: !139)
!150 = !DILocation(line: 315, column: 29, scope: !139)
!151 = !DILocation(line: 326, column: 13, scope: !139)
!152 = !DILocation(line: 332, column: 13, scope: !139)
!153 = !DILocation(line: 337, column: 13, scope: !139)
!154 = !DILocation(line: 342, column: 13, scope: !139)
!155 = !DILocation(line: 348, column: 13, scope: !139)
!156 = !DILocation(line: 354, column: 13, scope: !139)
!157 = distinct !DISubprogram(name: "has_sign_mismatch", linkageName: "has_sign_mismatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160}
!159 = !DILocalVariable(name: "from_bits", scope: !157, file: !1, line: 373, type: !47)
!160 = !DILocalVariable(name: "to_bits", scope: !157, file: !1, line: 374, type: !47)
!161 = !DILocation(line: 365, column: 31, scope: !157)
!162 = !DILocation(line: 366, column: 29, scope: !157)
!163 = !DILocation(line: 369, column: 9, scope: !157)
!164 = !DILocation(line: 373, column: 9, scope: !157)
!165 = !DILocation(line: 373, scope: !157)
!166 = !DILocation(line: 374, column: 9, scope: !157)
!167 = !DILocation(line: 374, scope: !157)
!168 = !DILocation(line: 378, column: 9, scope: !157)
!169 = !DILocation(line: 380, column: 5, scope: !157)
!170 = !DILocation(line: 376, column: 13, scope: !157)

; ModuleID = 'bootstrap/stage2/src/checker/secret.vl'
source_filename = "bootstrap/stage2/src/checker/secret.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }

@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Secret.new\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Secret.new\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Secret\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"F\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"R\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Secret.expose\00" }>
@.vstr.16 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Secret.expose\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"R\00" }>
@.vstr.18 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Secret.redacted\00" }>
@.vstr.19 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Secret.redacted\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.22 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Secret.secure_eq\00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Secret.secure_eq\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"new\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"expose\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"redacted\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"secure_eq\00" }>
@.vstr.28 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"unknown Secret method '\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.30 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"Secret.new() requires exactly one argument\00" }>
@.vstr.31 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"cannot nest Secret types; value is already Secret\00" }>
@.vstr.32 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"Secret.expose() requires exactly one closure argument\00" }>
@.vstr.33 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"Secret.expose() called on non-Secret type\00" }>
@.vstr.34 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"Secret.expose() closure must accept exactly one parameter\00" }>
@.vstr.35 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"Secret.expose() closure parameter type mismatch\00" }>
@.vstr.36 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"Secret.expose() requires a closure argument\00" }>
@.vstr.37 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"Secret.redacted() takes no arguments\00" }>
@.vstr.38 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"Secret.redacted() called on non-Secret type\00" }>
@.vstr.39 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"Secret.secure_eq() requires one argument of matching Secret type\00" }>
@.vstr.40 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"Secret.secure_eq() called on non-Secret type\00" }>
@.vstr.41 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"Secret.secure_eq() requires one argument of matching Secret type\00" }>
@.vstr.42 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"Secret.secure_eq() type mismatch: \00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" vs \00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.45 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c" does not implement Eq; use .secure_eq() for constant-time comparison\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.47 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c" does not implement Eq; use .secure_eq() for constant-time comparison\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"display\00" }>
@.vstr.49 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c" does not implement Display; use .expose() to access inner value\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"print\00" }>
@.vstr.51 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c" does not implement Display; use .expose() to access inner value\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"format\00" }>
@.vstr.53 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c" does not implement Display; use .expose() to access inner value\00" }>
@.vstr.54 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"interpolation\00" }>
@.vstr.55 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c" does not implement Display; use .expose() to access inner value\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"debug\00" }>
@.vstr.57 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c" does not implement Debug; use .expose() or .redacted()\00" }>
@.vstr.58 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c" cannot be used in this context; use .expose() to access inner value\00" }>

define internal ptr @make_secret_type(ptr %0) !dbg !2 {
entry:
  %inner = alloca ptr, align 8
  store ptr %0, ptr %inner, align 8
  %args = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %args, align 8, !dbg !8
    #dbg_declare(ptr %args, !6, !DIExpression(), !9)
  %args1 = load i64, ptr %args, align 8, !dbg !8
  %inner2 = load ptr, ptr %inner, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %inner2 to i64, !dbg !8
  %call3 = call i64 @List.push(i64 %args1, i64 %v.i64), !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !10
  %args4 = load i64, ptr %args, align 8, !dbg !10
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !10
  store i64 %args4, ptr %field5, align 8, !dbg !10
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !10
  %enum.ptr = call ptr @Type.GenericInst(i64 %struct.i64), !dbg !10
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !10
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare ptr @Type.GenericInst(i64)

declare noalias ptr @malloc(i32)

define i1 @is_secret_type(ptr %0) !dbg !11 {
entry:
  %t = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %t, align 8, !dbg !10
  %t1 = load ptr, ptr %t, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !10
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %is.null = icmp eq i64 %v.i64, 0, !dbg !10
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !10

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !10
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !10
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !10
  br label %tag.done, !dbg !10

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !10
  br label %tag.done, !dbg !10

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !10
  %ctor.ptr = call ptr @Type.GenericInst(), !dbg !10
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !10
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !10
  %ctag = zext i8 %ctag.i8 to i64, !dbg !10
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  %r.i115 = trunc i64 %match.val to i1, !dbg !12
  ret i1 %r.i115, !dbg !12

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !10
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !10
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !10
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %name = load i64, ptr %field, align 8, !dbg !13
  %call = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !13
  %r.i1 = trunc i64 %call to i1, !dbg !13
  ret i1 %r.i1, !dbg !13

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Ref(), !dbg !13
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !13
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !13
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !13
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !13
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !13

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !13
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !13
  %xm.ptr = inttoptr i64 %payload11 to ptr, !dbg !14
  %fget = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !14
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !14
  %call12 = call i1 @is_secret_type(ptr %a.ptr), !dbg !14
  %p.nat = zext i1 %call12 to i64, !dbg !14
  %r.i113 = trunc i64 %p.nat to i1, !dbg !14
  ret i1 %r.i113, !dbg !14

match.next8:                                      ; preds = %match.next
  br label %match.arm14, !dbg !14

match.arm14:                                      ; preds = %match.next8
  ret i1 false, !dbg !12
}

declare i64 @str_eq(ptr, ptr)

declare ptr @Type.Ref(i64)

declare i64 @RefTypeInfo.__field_get_elem(i64)

define ptr @unwrap_secret_inner(ptr %0) !dbg !15 {
entry:
  %t = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %t, align 8, !dbg !12
  %t1 = load ptr, ptr %t, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !12
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %is.null = icmp eq i64 %v.i64, 0, !dbg !12
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !12

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !12
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !12
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !12
  br label %tag.done, !dbg !12

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !12
  br label %tag.done, !dbg !12

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !12
  %ctor.ptr = call ptr @Type.GenericInst(), !dbg !12
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !12
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !12
  %ctag = zext i8 %ctag.i8 to i64, !dbg !12
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr29 = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr29, !dbg !16

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !12
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !12
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !12
  %name = load i64, ptr %field, align 8, !dbg !12
  %call = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !12
  %cond = trunc i64 %call to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

match.next:                                       ; preds = %tag.done
  %ctor.ptr14 = call ptr @Type.Ref(), !dbg !17
  %ctag.ptr15 = getelementptr inbounds nuw %Type, ptr %ctor.ptr14, i32 0, i32 0, !dbg !17
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !17
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !17
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !17
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !17

then:                                             ; preds = %match.arm
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !12
  %args = load i64, ptr %field3, align 8, !dbg !12
  %call4 = call i64 @List.len(i64 %args), !dbg !12
  %eq = icmp eq i64 %call4, 1, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond5, label %then6, label %else7, !dbg !12

else:                                             ; preds = %match.arm
  br label %merge, !dbg !18

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ 0, %merge8 ], [ 0, %else ], !dbg !18
  %etag = call ptr @Type.Error(), !dbg !17
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !17
  %ret.ptr12 = inttoptr i64 %enum.i64 to ptr, !dbg !17
  ret ptr %ret.ptr12, !dbg !17

then6:                                            ; preds = %then
  %s.ptr9 = inttoptr i64 %payload to ptr, !dbg !18
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !18
  %args11 = load i64, ptr %field10, align 8, !dbg !18
  %idx = call i64 @List.__index(i64 %args11, i64 0), !dbg !18
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18

else7:                                            ; preds = %then
  br label %merge8, !dbg !18

merge8:                                           ; preds = %else7
  br label %merge, !dbg !18

match.arm13:                                      ; preds = %match.next
  %subj.ptr220 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr21 = getelementptr inbounds nuw %Type, ptr %subj.ptr220, i32 0, i32 1, !dbg !17
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %payload22 to ptr, !dbg !19
  %fget = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !19
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !19
  %call23 = call ptr @unwrap_secret_inner(ptr %a.ptr), !dbg !19
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !19
  %ret.ptr24 = inttoptr i64 %r.nat to ptr, !dbg !19
  ret ptr %ret.ptr24, !dbg !19

match.next19:                                     ; preds = %match.next
  br label %match.arm25, !dbg !19

match.arm25:                                      ; preds = %match.next19
  %etag26 = call ptr @Type.Error(), !dbg !16
  %enum.i6427 = ptrtoint ptr %etag26 to i64, !dbg !16
  %ret.ptr28 = inttoptr i64 %enum.i6427 to ptr, !dbg !16
  ret ptr %ret.ptr28, !dbg !16
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @Type.Error()

define void @Checker.register_secret_type(ptr %0) !dbg !20 {
entry:
  %self = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %self, align 8, !dbg !16
  %tparams = alloca i64, align 8, !dbg !31
  %call = call i64 @List.new(), !dbg !31
  store i64 %call, ptr %tparams, align 8, !dbg !31
    #dbg_declare(ptr %tparams, !22, !DIExpression(), !32)
  %tparams1 = load i64, ptr %tparams, align 8, !dbg !31
  %call2 = call i64 @List.push(i64 %tparams1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !31
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !33
  %call3 = call i64 @List.new(), !dbg !33
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %call3, ptr %field4, align 8, !dbg !33
  %tparams5 = load i64, ptr %tparams, align 8, !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 %tparams5, ptr %field6, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i64), !dbg !33
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !33
  %secret_base = alloca i64, align 8, !dbg !33
  store i64 %enum.i64, ptr %secret_base, align 8, !dbg !33
    #dbg_declare(ptr %secret_base, !23, !DIExpression(), !34)
  %self7 = load i64, ptr %self, align 8, !dbg !33
  %xm.ptr = inttoptr i64 %self7 to ptr, !dbg !33
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !33
  %call8 = call i64 @Map.set(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %enum.i64), !dbg !33
  %new_params = alloca i64, align 8, !dbg !35
  %call9 = call i64 @List.new(), !dbg !35
  store i64 %call9, ptr %new_params, align 8, !dbg !35
    #dbg_declare(ptr %new_params, !24, !DIExpression(), !36)
  %new_params10 = load i64, ptr %new_params, align 8, !dbg !35
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !35
  %call13 = call i64 @List.new(), !dbg !35
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !35
  store i64 %call13, ptr %field14, align 8, !dbg !35
  %struct.i6415 = ptrtoint ptr %struct11 to i64, !dbg !35
  %enum.ptr16 = call ptr @Type.TypeParam(i64 %struct.i6415), !dbg !35
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !35
  %call18 = call i64 @List.push(i64 %new_params10, i64 %enum.i6417), !dbg !35
  %new_tparams = alloca i64, align 8, !dbg !37
  %call19 = call i64 @List.new(), !dbg !37
  store i64 %call19, ptr %new_tparams, align 8, !dbg !37
    #dbg_declare(ptr %new_tparams, !25, !DIExpression(), !38)
  %new_tparams20 = load i64, ptr %new_tparams, align 8, !dbg !37
  %call21 = call i64 @List.push(i64 %new_tparams20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !37
  %new_ret_args = alloca i64, align 8, !dbg !39
  %call22 = call i64 @List.new(), !dbg !39
  store i64 %call22, ptr %new_ret_args, align 8, !dbg !39
    #dbg_declare(ptr %new_ret_args, !26, !DIExpression(), !40)
  %new_ret_args23 = load i64, ptr %new_ret_args, align 8, !dbg !39
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !39
  %call26 = call i64 @List.new(), !dbg !39
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !39
  store i64 %call26, ptr %field27, align 8, !dbg !39
  %struct.i6428 = ptrtoint ptr %struct24 to i64, !dbg !39
  %enum.ptr29 = call ptr @Type.TypeParam(i64 %struct.i6428), !dbg !39
  %enum.i6430 = ptrtoint ptr %enum.ptr29 to i64, !dbg !39
  %call31 = call i64 @List.push(i64 %new_ret_args23, i64 %enum.i6430), !dbg !39
  %self32 = load i64, ptr %self, align 8, !dbg !39
  %xm.ptr33 = inttoptr i64 %self32 to ptr, !dbg !39
  %fget34 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr33), !dbg !39
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !39
  %new_params37 = load i64, ptr %new_params, align 8, !dbg !39
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !39
  store i64 %new_params37, ptr %field38, align 8, !dbg !39
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field40, align 8, !dbg !39
  %new_ret_args41 = load i64, ptr %new_ret_args, align 8, !dbg !39
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !39
  store i64 %new_ret_args41, ptr %field42, align 8, !dbg !39
  %struct.i6443 = ptrtoint ptr %struct39 to i64, !dbg !39
  %enum.ptr44 = call ptr @Type.GenericInst(i64 %struct.i6443), !dbg !39
  %enum.i6445 = ptrtoint ptr %enum.ptr44 to i64, !dbg !39
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !39
  store i64 %enum.i6445, ptr %field46, align 8, !dbg !39
  %new_tparams47 = load i64, ptr %new_tparams, align 8, !dbg !39
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 3, !dbg !39
  store i64 %new_tparams47, ptr %field48, align 8, !dbg !39
  %call49 = call i64 @List.new(), !dbg !39
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 4, !dbg !39
  store i64 %call49, ptr %field50, align 8, !dbg !39
  %struct.i6451 = ptrtoint ptr %struct35 to i64, !dbg !39
  %call52 = call i64 @Map.set(i64 %fget34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %struct.i6451), !dbg !39
  %expose_params = alloca i64, align 8, !dbg !41
  %call53 = call i64 @List.new(), !dbg !41
  store i64 %call53, ptr %expose_params, align 8, !dbg !41
    #dbg_declare(ptr %expose_params, !27, !DIExpression(), !42)
  %expose_params54 = load i64, ptr %expose_params, align 8, !dbg !41
  %struct55 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field56 = getelementptr inbounds nuw { i64, i64 }, ptr %struct55, i32 0, i32 0, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field56, align 8, !dbg !41
  %call57 = call i64 @List.new(), !dbg !41
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct55, i32 0, i32 1, !dbg !41
  store i64 %call57, ptr %field58, align 8, !dbg !41
  %struct.i6459 = ptrtoint ptr %struct55 to i64, !dbg !41
  %enum.ptr60 = call ptr @Type.TypeParam(i64 %struct.i6459), !dbg !41
  %enum.i6461 = ptrtoint ptr %enum.ptr60 to i64, !dbg !41
  %call62 = call i64 @List.push(i64 %expose_params54, i64 %enum.i6461), !dbg !41
  %expose_tparams = alloca i64, align 8, !dbg !43
  %call63 = call i64 @List.new(), !dbg !43
  store i64 %call63, ptr %expose_tparams, align 8, !dbg !43
    #dbg_declare(ptr %expose_tparams, !28, !DIExpression(), !44)
  %expose_tparams64 = load i64, ptr %expose_tparams, align 8, !dbg !43
  %call65 = call i64 @List.push(i64 %expose_tparams64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !43
  %expose_tparams66 = load i64, ptr %expose_tparams, align 8, !dbg !43
  %call67 = call i64 @List.push(i64 %expose_tparams66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !43
  %self68 = load i64, ptr %self, align 8, !dbg !43
  %xm.ptr69 = inttoptr i64 %self68 to ptr, !dbg !43
  %fget70 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr69), !dbg !43
  %struct71 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field72, align 8, !dbg !43
  %expose_params73 = load i64, ptr %expose_params, align 8, !dbg !43
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 1, !dbg !43
  store i64 %expose_params73, ptr %field74, align 8, !dbg !43
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field76 = getelementptr inbounds nuw { i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field76, align 8, !dbg !43
  %call77 = call i64 @List.new(), !dbg !43
  %field78 = getelementptr inbounds nuw { i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !43
  store i64 %call77, ptr %field78, align 8, !dbg !43
  %struct.i6479 = ptrtoint ptr %struct75 to i64, !dbg !43
  %enum.ptr80 = call ptr @Type.TypeParam(i64 %struct.i6479), !dbg !43
  %enum.i6481 = ptrtoint ptr %enum.ptr80 to i64, !dbg !43
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 2, !dbg !43
  store i64 %enum.i6481, ptr %field82, align 8, !dbg !43
  %expose_tparams83 = load i64, ptr %expose_tparams, align 8, !dbg !43
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 3, !dbg !43
  store i64 %expose_tparams83, ptr %field84, align 8, !dbg !43
  %call85 = call i64 @List.new(), !dbg !43
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct71, i32 0, i32 4, !dbg !43
  store i64 %call85, ptr %field86, align 8, !dbg !43
  %struct.i6487 = ptrtoint ptr %struct71 to i64, !dbg !43
  %call88 = call i64 @Map.set(i64 %fget70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %struct.i6487), !dbg !43
  %self89 = load i64, ptr %self, align 8, !dbg !43
  %xm.ptr90 = inttoptr i64 %self89 to ptr, !dbg !43
  %fget91 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr90), !dbg !43
  %struct92 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct92, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field93, align 8, !dbg !43
  %call94 = call i64 @List.new(), !dbg !43
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct92, i32 0, i32 1, !dbg !43
  store i64 %call94, ptr %field95, align 8, !dbg !43
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !43
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct92, i32 0, i32 2, !dbg !43
  store i64 %TYPE_STRING, ptr %field96, align 8, !dbg !43
  %call97 = call i64 @List.new(), !dbg !43
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct92, i32 0, i32 3, !dbg !43
  store i64 %call97, ptr %field98, align 8, !dbg !43
  %call99 = call i64 @List.new(), !dbg !43
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct92, i32 0, i32 4, !dbg !43
  store i64 %call99, ptr %field100, align 8, !dbg !43
  %struct.i64101 = ptrtoint ptr %struct92 to i64, !dbg !43
  %call102 = call i64 @Map.set(i64 %fget91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %struct.i64101), !dbg !43
  %eq_params = alloca i64, align 8, !dbg !45
  %call103 = call i64 @List.new(), !dbg !45
  store i64 %call103, ptr %eq_params, align 8, !dbg !45
    #dbg_declare(ptr %eq_params, !29, !DIExpression(), !46)
  %eq_params104 = load i64, ptr %eq_params, align 8, !dbg !45
  %struct105 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %struct105, i32 0, i32 0, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field106, align 8, !dbg !45
  %call107 = call i64 @List.new(), !dbg !45
  %field108 = getelementptr inbounds nuw { i64, i64 }, ptr %struct105, i32 0, i32 1, !dbg !45
  store i64 %call107, ptr %field108, align 8, !dbg !45
  %struct.i64109 = ptrtoint ptr %struct105 to i64, !dbg !45
  %enum.ptr110 = call ptr @Type.TypeParam(i64 %struct.i64109), !dbg !45
  %enum.i64111 = ptrtoint ptr %enum.ptr110 to i64, !dbg !45
  %call112 = call i64 @List.push(i64 %eq_params104, i64 %enum.i64111), !dbg !45
  %eq_tparams = alloca i64, align 8, !dbg !47
  %call113 = call i64 @List.new(), !dbg !47
  store i64 %call113, ptr %eq_tparams, align 8, !dbg !47
    #dbg_declare(ptr %eq_tparams, !30, !DIExpression(), !48)
  %eq_tparams114 = load i64, ptr %eq_tparams, align 8, !dbg !47
  %call115 = call i64 @List.push(i64 %eq_tparams114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !47
  %self116 = load i64, ptr %self, align 8, !dbg !47
  %xm.ptr117 = inttoptr i64 %self116 to ptr, !dbg !47
  %fget118 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr117), !dbg !47
  %struct119 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct119, i32 0, i32 0, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field120, align 8, !dbg !47
  %eq_params121 = load i64, ptr %eq_params, align 8, !dbg !47
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct119, i32 0, i32 1, !dbg !47
  store i64 %eq_params121, ptr %field122, align 8, !dbg !47
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !47
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct119, i32 0, i32 2, !dbg !47
  store i64 %TYPE_BOOL, ptr %field123, align 8, !dbg !47
  %eq_tparams124 = load i64, ptr %eq_tparams, align 8, !dbg !47
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct119, i32 0, i32 3, !dbg !47
  store i64 %eq_tparams124, ptr %field125, align 8, !dbg !47
  %call126 = call i64 @List.new(), !dbg !47
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct119, i32 0, i32 4, !dbg !47
  store i64 %call126, ptr %field127, align 8, !dbg !47
  %struct.i64128 = ptrtoint ptr %struct119 to i64, !dbg !47
  %call129 = call i64 @Map.set(i64 %fget118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %struct.i64128), !dbg !47
  ret void, !dbg !47
}

declare ptr @Type.Struct(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare ptr @Type.TypeParam(i64)

declare i64 @Checker.__field_get_funcs(i64)

define ptr @Checker.check_secret_method_call(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %method_name = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %method_name, align 8, !dbg !47
  %call = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %call, align 8, !dbg !47
  %receiver_type = alloca ptr, align 8, !dbg !47
  store ptr %3, ptr %receiver_type, align 8, !dbg !47
  %method_name1 = load ptr, ptr %method_name, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %method_name1 to i64, !dbg !47
  %call2 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !47
  %cond = trunc i64 %call2 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !50
  %call4 = load i64, ptr %call, align 8, !dbg !50
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !50
  %a.ptr5 = inttoptr i64 %call4 to ptr, !dbg !50
  %call6 = call i64 @Checker.check_secret_new(ptr %a.ptr, ptr %a.ptr5), !dbg !50
  %ret.ptr = inttoptr i64 %call6 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %method_name7 = load ptr, ptr %method_name, align 8, !dbg !50
  %v.i648 = ptrtoint ptr %method_name7 to i64, !dbg !50
  %call9 = call i64 @str_eq(i64 %v.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !50
  %cond10 = trunc i64 %call9 to i1, !dbg !50
  br i1 %cond10, label %then11, label %else12, !dbg !50

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !51
  %call15 = load i64, ptr %call, align 8, !dbg !51
  %receiver_type16 = load ptr, ptr %receiver_type, align 8, !dbg !51
  %v.i6417 = ptrtoint ptr %receiver_type16 to i64, !dbg !51
  %a.ptr18 = inttoptr i64 %self14 to ptr, !dbg !51
  %a.ptr19 = inttoptr i64 %call15 to ptr, !dbg !51
  %a.ptr20 = inttoptr i64 %v.i6417 to ptr, !dbg !51
  %call21 = call i64 @Checker.check_secret_expose(ptr %a.ptr18, ptr %a.ptr19, ptr %a.ptr20), !dbg !51
  %ret.ptr22 = inttoptr i64 %call21 to ptr, !dbg !51
  ret ptr %ret.ptr22, !dbg !51

else12:                                           ; preds = %merge
  br label %merge13, !dbg !51

merge13:                                          ; preds = %else12
  %method_name23 = load ptr, ptr %method_name, align 8, !dbg !51
  %v.i6424 = ptrtoint ptr %method_name23 to i64, !dbg !51
  %call25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !51
  %cond26 = trunc i64 %call25 to i1, !dbg !51
  br i1 %cond26, label %then27, label %else28, !dbg !51

then27:                                           ; preds = %merge13
  %self30 = load i64, ptr %self, align 8, !dbg !52
  %call31 = load i64, ptr %call, align 8, !dbg !52
  %receiver_type32 = load ptr, ptr %receiver_type, align 8, !dbg !52
  %v.i6433 = ptrtoint ptr %receiver_type32 to i64, !dbg !52
  %a.ptr34 = inttoptr i64 %self30 to ptr, !dbg !52
  %a.ptr35 = inttoptr i64 %call31 to ptr, !dbg !52
  %a.ptr36 = inttoptr i64 %v.i6433 to ptr, !dbg !52
  %call37 = call i64 @Checker.check_secret_redacted(ptr %a.ptr34, ptr %a.ptr35, ptr %a.ptr36), !dbg !52
  %ret.ptr38 = inttoptr i64 %call37 to ptr, !dbg !52
  ret ptr %ret.ptr38, !dbg !52

else28:                                           ; preds = %merge13
  br label %merge29, !dbg !52

merge29:                                          ; preds = %else28
  %method_name39 = load ptr, ptr %method_name, align 8, !dbg !52
  %v.i6440 = ptrtoint ptr %method_name39 to i64, !dbg !52
  %call41 = call i64 @str_eq(i64 %v.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !52
  %cond42 = trunc i64 %call41 to i1, !dbg !52
  br i1 %cond42, label %then43, label %else44, !dbg !52

then43:                                           ; preds = %merge29
  %self46 = load i64, ptr %self, align 8, !dbg !53
  %call47 = load i64, ptr %call, align 8, !dbg !53
  %receiver_type48 = load ptr, ptr %receiver_type, align 8, !dbg !53
  %v.i6449 = ptrtoint ptr %receiver_type48 to i64, !dbg !53
  %a.ptr50 = inttoptr i64 %self46 to ptr, !dbg !53
  %a.ptr51 = inttoptr i64 %call47 to ptr, !dbg !53
  %a.ptr52 = inttoptr i64 %v.i6449 to ptr, !dbg !53
  %call53 = call i64 @Checker.check_secret_secure_eq(ptr %a.ptr50, ptr %a.ptr51, ptr %a.ptr52), !dbg !53
  %ret.ptr54 = inttoptr i64 %call53 to ptr, !dbg !53
  ret ptr %ret.ptr54, !dbg !53

else44:                                           ; preds = %merge29
  br label %merge45, !dbg !53

merge45:                                          ; preds = %else44
  %self55 = load i64, ptr %self, align 8, !dbg !53
  %call56 = load i64, ptr %call, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %call56 to ptr, !dbg !53
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !53
  %method_name57 = load ptr, ptr %method_name, align 8, !dbg !53
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %method_name57), !dbg !53
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !53
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !53
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !53
  %call60 = call i64 @Checker.error(i64 %self55, i64 %fget, i64 %concat.i6459), !dbg !53
  %etag = call ptr @Type.Error(), !dbg !54
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !54
  %ret.ptr61 = inttoptr i64 %enum.i64 to ptr, !dbg !54
  ret ptr %ret.ptr61, !dbg !54
}

define i64 @Checker.check_secret_new(ptr %0, ptr %1) !dbg !55 {
entry:
  %self = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %self, align 8, !dbg !54
  %call = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %call, align 8, !dbg !54
  %call1 = load i64, ptr %call, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !54
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !54
  %call2 = call i64 @List.len(i64 %fget), !dbg !54
  %ne = icmp ne i64 %call2, 1, !dbg !54
  %ne.i64 = zext i1 %ne to i64, !dbg !54
  %cond = trunc i64 %ne.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !54
  %call4 = load i64, ptr %call, align 8, !dbg !54
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !54
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !54
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !54
  %etag = call ptr @Type.Error(), !dbg !58
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !58
  ret i64 %enum.i64, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %self8 = load i64, ptr %self, align 8, !dbg !59
  %call9 = load i64, ptr %call, align 8, !dbg !59
  %xm.ptr10 = inttoptr i64 %call9 to ptr, !dbg !59
  %fget11 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr10), !dbg !59
  %idx = call i64 @List.__index(i64 %fget11, i64 0), !dbg !59
  %call12 = call i64 @Checker.check_expr(i64 %self8, i64 %idx), !dbg !59
  %arg_type = alloca i64, align 8, !dbg !59
  store i64 %call12, ptr %arg_type, align 8, !dbg !59
    #dbg_declare(ptr %arg_type, !57, !DIExpression(), !60)
  %match.res = alloca i64, align 8, !dbg !59
  store i64 0, ptr %match.res, align 8, !dbg !59
  %is.null = icmp eq i64 %call12, 0, !dbg !59
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !59

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %call12 to ptr, !dbg !59
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !59
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !59
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !59
  br label %tag.done, !dbg !59

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %call12, 255, !dbg !59
  br label %tag.done, !dbg !59

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !59
  %ctor.ptr = call ptr @Type.Error(), !dbg !59
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !59
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !59
  %ctag = zext i8 %ctag.i8 to i64, !dbg !59
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !59
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !59

match.end:                                        ; preds = %match.arm15
  %match.val = load i64, ptr %match.res, align 8, !dbg !61
  %a.ptr = inttoptr i64 %call12 to ptr, !dbg !61
  %call16 = call i1 @is_secret_type(ptr %a.ptr), !dbg !61
  %p.nat = zext i1 %call16 to i64, !dbg !61
  %cond17 = trunc i64 %p.nat to i1, !dbg !61
  br i1 %cond17, label %then18, label %else19, !dbg !61

match.arm:                                        ; preds = %tag.done
  %etag13 = call ptr @Type.Error(), !dbg !61
  %enum.i6414 = ptrtoint ptr %etag13 to i64, !dbg !61
  ret i64 %enum.i6414, !dbg !61

match.next:                                       ; preds = %tag.done
  br label %match.arm15, !dbg !61

match.arm15:                                      ; preds = %match.next
  br label %match.end, !dbg !61

then18:                                           ; preds = %match.end
  %self21 = load i64, ptr %self, align 8, !dbg !61
  %call22 = load i64, ptr %call, align 8, !dbg !61
  %xm.ptr23 = inttoptr i64 %call22 to ptr, !dbg !61
  %fget24 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr23), !dbg !61
  %call25 = call i64 @Checker.error(i64 %self21, i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !61
  %etag26 = call ptr @Type.Error(), !dbg !62
  %enum.i6427 = ptrtoint ptr %etag26 to i64, !dbg !62
  ret i64 %enum.i6427, !dbg !62

else19:                                           ; preds = %match.end
  br label %merge20, !dbg !62

merge20:                                          ; preds = %else19
  %a.ptr28 = inttoptr i64 %call12 to ptr, !dbg !63
  %call29 = call ptr @make_secret_type(ptr %a.ptr28), !dbg !63
  %r.nat = ptrtoint ptr %call29 to i64, !dbg !63
  ret i64 %r.nat, !dbg !63
}

define i64 @Checker.check_secret_expose(ptr %0, ptr %1, ptr %2) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %self, align 8, !dbg !63
  %call = alloca ptr, align 8, !dbg !63
  store ptr %1, ptr %call, align 8, !dbg !63
  %receiver_type = alloca ptr, align 8, !dbg !63
  store ptr %2, ptr %receiver_type, align 8, !dbg !63
  %call1 = load i64, ptr %call, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !63
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !63
  %call2 = call i64 @List.len(i64 %fget), !dbg !63
  %ne = icmp ne i64 %call2, 1, !dbg !63
  %ne.i64 = zext i1 %ne to i64, !dbg !63
  %cond = trunc i64 %ne.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !63
  %call4 = load i64, ptr %call, align 8, !dbg !63
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !63
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !63
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !63
  %etag = call ptr @Type.Error(), !dbg !73
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !73
  ret i64 %enum.i64, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %receiver_type8 = load ptr, ptr %receiver_type, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %receiver_type8 to i64, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %call9 = call ptr @unwrap_secret_inner(ptr %a.ptr), !dbg !74
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !74
  %inner = alloca i64, align 8, !dbg !74
  store i64 %r.nat, ptr %inner, align 8, !dbg !74
    #dbg_declare(ptr %inner, !66, !DIExpression(), !75)
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %is.null = icmp eq i64 %r.nat, 0, !dbg !74
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !74

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %r.nat to ptr, !dbg !74
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !74
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !74
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !74
  br label %tag.done, !dbg !74

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %r.nat, 255, !dbg !74
  br label %tag.done, !dbg !74

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !74
  %ctor.ptr = call ptr @Type.Error(), !dbg !74
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !74
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !74
  %ctag = zext i8 %ctag.i8 to i64, !dbg !74
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; preds = %match.arm17
  %match.val = load i64, ptr %match.res, align 8, !dbg !76
  %self18 = load i64, ptr %self, align 8, !dbg !77
  %call19 = load i64, ptr %call, align 8, !dbg !77
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !77
  %fget21 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr20), !dbg !77
  %idx = call i64 @List.__index(i64 %fget21, i64 0), !dbg !77
  %call22 = call i64 @Checker.check_expr(i64 %self18, i64 %idx), !dbg !77
  %arg_type = alloca i64, align 8, !dbg !77
  store i64 %call22, ptr %arg_type, align 8, !dbg !77
    #dbg_declare(ptr %arg_type, !67, !DIExpression(), !78)
  %match.res23 = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res23, align 8, !dbg !77
  %is.null24 = icmp eq i64 %call22, 0, !dbg !77
  br i1 %is.null24, label %tag.null26, label %tag.gep25, !dbg !77

match.arm:                                        ; preds = %tag.done
  %self10 = load i64, ptr %self, align 8, !dbg !74
  %call11 = load i64, ptr %call, align 8, !dbg !74
  %xm.ptr12 = inttoptr i64 %call11 to ptr, !dbg !74
  %fget13 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr12), !dbg !74
  %call14 = call i64 @Checker.error(i64 %self10, i64 %fget13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !74
  %etag15 = call ptr @Type.Error(), !dbg !76
  %enum.i6416 = ptrtoint ptr %etag15 to i64, !dbg !76
  ret i64 %enum.i6416, !dbg !76

match.next:                                       ; preds = %tag.done
  br label %match.arm17, !dbg !76

match.arm17:                                      ; preds = %match.next
  br label %match.end, !dbg !76

tag.gep25:                                        ; preds = %match.end
  %subj.ptr28 = inttoptr i64 %call22 to ptr, !dbg !77
  %tag.ptr29 = getelementptr inbounds nuw %Type, ptr %subj.ptr28, i32 0, i32 0, !dbg !77
  %tag.i830 = load i8, ptr %tag.ptr29, align 1, !dbg !77
  %tag.ext31 = zext i8 %tag.i830 to i64, !dbg !77
  br label %tag.done27, !dbg !77

tag.null26:                                       ; preds = %match.end
  %tag.mask32 = and i64 %call22, 255, !dbg !77
  br label %tag.done27, !dbg !77

tag.done27:                                       ; preds = %tag.null26, %tag.gep25
  %tag33 = phi i64 [ %tag.ext31, %tag.gep25 ], [ %tag.mask32, %tag.null26 ], !dbg !77
  %ctor.ptr36 = call ptr @Type.Func(), !dbg !77
  %ctag.ptr37 = getelementptr inbounds nuw %Type, ptr %ctor.ptr36, i32 0, i32 0, !dbg !77
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !77
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !77
  %match.cmp40 = icmp eq i64 %tag33, %ctag39, !dbg !77
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !77

match.end34:                                      ; No predecessors!
  %match.val94 = load i64, ptr %match.res23, align 8, !dbg !79
  ret i64 %match.val94, !dbg !79

match.arm35:                                      ; preds = %tag.done27
  %subj.ptr2 = inttoptr i64 %call22 to ptr, !dbg !77
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !77
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !77
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %params = load i64, ptr %field, align 8, !dbg !77
  %call42 = call i64 @List.len(i64 %params), !dbg !77
  %ne43 = icmp ne i64 %call42, 1, !dbg !77
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !77
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !77
  br i1 %cond45, label %then46, label %else47, !dbg !77

match.next41:                                     ; preds = %tag.done27
  br label %match.arm86, !dbg !80

then46:                                           ; preds = %match.arm35
  %self49 = load i64, ptr %self, align 8, !dbg !77
  %call50 = load i64, ptr %call, align 8, !dbg !77
  %xm.ptr51 = inttoptr i64 %call50 to ptr, !dbg !77
  %fget52 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr51), !dbg !77
  %call53 = call i64 @Checker.error(i64 %self49, i64 %fget52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !77
  %etag54 = call ptr @Type.Error(), !dbg !81
  %enum.i6455 = ptrtoint ptr %etag54 to i64, !dbg !81
  ret i64 %enum.i6455, !dbg !81

else47:                                           ; preds = %match.arm35
  br label %merge48, !dbg !81

merge48:                                          ; preds = %else47
  %s.ptr56 = inttoptr i64 %payload to ptr, !dbg !82
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !82
  %params58 = load i64, ptr %field57, align 8, !dbg !82
  %idx59 = call i64 @List.__index(i64 %params58, i64 0), !dbg !82
  %param = alloca i64, align 8, !dbg !82
  store i64 %idx59, ptr %param, align 8, !dbg !82
    #dbg_declare(ptr %param, !68, !DIExpression(), !83)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field60, align 8, !dbg !84
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %r.nat, ptr %field61, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !84
  %enum.i6462 = ptrtoint ptr %enum.ptr to i64, !dbg !84
  %ref_inner = alloca i64, align 8, !dbg !84
  store i64 %enum.i6462, ptr %ref_inner, align 8, !dbg !84
    #dbg_declare(ptr %ref_inner, !69, !DIExpression(), !85)
  %call63 = call i64 @types_equal(i64 %idx59, i64 %r.nat), !dbg !84
  %not.cmp = icmp eq i64 %call63, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond64 = trunc i64 %not to i1, !dbg !84
  br i1 %cond64, label %then65, label %else66, !dbg !84

then65:                                           ; preds = %merge48
  %call68 = call i64 @types_equal(i64 %idx59, i64 %enum.i6462), !dbg !84
  %not.cmp69 = icmp eq i64 %call68, 0, !dbg !84
  %not70 = zext i1 %not.cmp69 to i64, !dbg !84
  %cond71 = trunc i64 %not70 to i1, !dbg !84
  br i1 %cond71, label %then72, label %else73, !dbg !84

else66:                                           ; preds = %merge48
  br label %merge67, !dbg !86

merge67:                                          ; preds = %else66, %merge74
  %ifval = phi i64 [ 0, %merge74 ], [ 0, %else66 ], !dbg !86
  %s.ptr84 = inttoptr i64 %payload to ptr, !dbg !80
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 2, !dbg !80
  %ret = load i64, ptr %field85, align 8, !dbg !80
  ret i64 %ret, !dbg !80

then72:                                           ; preds = %then65
  %call75 = call i64 @type_name(i64 %r.nat), !dbg !87
  %expected = alloca i64, align 8, !dbg !87
  store i64 %call75, ptr %expected, align 8, !dbg !87
    #dbg_declare(ptr %expected, !70, !DIExpression(), !88)
  %call76 = call i64 @type_name(i64 %idx59), !dbg !89
  %got = alloca i64, align 8, !dbg !89
  store i64 %call76, ptr %got, align 8, !dbg !89
    #dbg_declare(ptr %got, !71, !DIExpression(), !90)
  %msg = alloca i64, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %msg, align 8, !dbg !91
    #dbg_declare(ptr %msg, !72, !DIExpression(), !92)
  %self77 = load i64, ptr %self, align 8, !dbg !91
  %call78 = load i64, ptr %call, align 8, !dbg !91
  %xm.ptr79 = inttoptr i64 %call78 to ptr, !dbg !91
  %fget80 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr79), !dbg !91
  %call81 = call i64 @Checker.error(i64 %self77, i64 %fget80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !91
  %etag82 = call ptr @Type.Error(), !dbg !86
  %enum.i6483 = ptrtoint ptr %etag82 to i64, !dbg !86
  ret i64 %enum.i6483, !dbg !86

else73:                                           ; preds = %then65
  br label %merge74, !dbg !86

merge74:                                          ; preds = %else73
  br label %merge67, !dbg !86

match.arm86:                                      ; preds = %match.next41
  %self87 = load i64, ptr %self, align 8, !dbg !80
  %call88 = load i64, ptr %call, align 8, !dbg !80
  %xm.ptr89 = inttoptr i64 %call88 to ptr, !dbg !80
  %fget90 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr89), !dbg !80
  %call91 = call i64 @Checker.error(i64 %self87, i64 %fget90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !80
  %etag92 = call ptr @Type.Error(), !dbg !79
  %enum.i6493 = ptrtoint ptr %etag92 to i64, !dbg !79
  ret i64 %enum.i6493, !dbg !79
}

define i64 @Checker.check_secret_redacted(ptr %0, ptr %1, ptr %2) !dbg !93 {
entry:
  %self = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %self, align 8, !dbg !79
  %call = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %call, align 8, !dbg !79
  %receiver_type = alloca ptr, align 8, !dbg !79
  store ptr %2, ptr %receiver_type, align 8, !dbg !79
  %call1 = load i64, ptr %call, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !79
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !79
  %call2 = call i64 @List.len(i64 %fget), !dbg !79
  %ne = icmp ne i64 %call2, 0, !dbg !79
  %ne.i64 = zext i1 %ne to i64, !dbg !79
  %cond = trunc i64 %ne.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !79
  %call4 = load i64, ptr %call, align 8, !dbg !79
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !79
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !79
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !79
  %etag = call ptr @Type.Error(), !dbg !94
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !94
  ret i64 %enum.i64, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %receiver_type8 = load ptr, ptr %receiver_type, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %receiver_type8 to i64, !dbg !94
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %call9 = call i1 @is_secret_type(ptr %a.ptr), !dbg !94
  %p.nat = zext i1 %call9 to i64, !dbg !94
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !94
  %not = zext i1 %not.cmp to i64, !dbg !94
  %cond10 = trunc i64 %not to i1, !dbg !94
  br i1 %cond10, label %then11, label %else12, !dbg !94

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !94
  %call15 = load i64, ptr %call, align 8, !dbg !94
  %xm.ptr16 = inttoptr i64 %call15 to ptr, !dbg !94
  %fget17 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr16), !dbg !94
  %call18 = call i64 @Checker.error(i64 %self14, i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !94
  %etag19 = call ptr @Type.Error(), !dbg !95
  %enum.i6420 = ptrtoint ptr %etag19 to i64, !dbg !95
  ret i64 %enum.i6420, !dbg !95

else12:                                           ; preds = %merge
  br label %merge13, !dbg !95

merge13:                                          ; preds = %else12
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !96
  ret i64 %TYPE_STRING, !dbg !96
}

define i64 @Checker.check_secret_secure_eq(ptr %0, ptr %1, ptr %2) !dbg !97 {
entry:
  %self = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %self, align 8, !dbg !96
  %call = alloca ptr, align 8, !dbg !96
  store ptr %1, ptr %call, align 8, !dbg !96
  %receiver_type = alloca ptr, align 8, !dbg !96
  store ptr %2, ptr %receiver_type, align 8, !dbg !96
  %call1 = load i64, ptr %call, align 8, !dbg !96
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !96
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !96
  %call2 = call i64 @List.len(i64 %fget), !dbg !96
  %ne = icmp ne i64 %call2, 1, !dbg !96
  %ne.i64 = zext i1 %ne to i64, !dbg !96
  %cond = trunc i64 %ne.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !96
  %call4 = load i64, ptr %call, align 8, !dbg !96
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !96
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !96
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !96
  %etag = call ptr @Type.Error(), !dbg !104
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !104
  ret i64 %enum.i64, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %receiver_type8 = load ptr, ptr %receiver_type, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %receiver_type8 to i64, !dbg !105
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %call9 = call ptr @unwrap_secret_inner(ptr %a.ptr), !dbg !105
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !105
  %receiver_inner = alloca i64, align 8, !dbg !105
  store i64 %r.nat, ptr %receiver_inner, align 8, !dbg !105
    #dbg_declare(ptr %receiver_inner, !99, !DIExpression(), !106)
  %match.res = alloca i64, align 8, !dbg !105
  store i64 0, ptr %match.res, align 8, !dbg !105
  %is.null = icmp eq i64 %r.nat, 0, !dbg !105
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !105

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %r.nat to ptr, !dbg !105
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !105
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !105
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !105
  br label %tag.done, !dbg !105

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %r.nat, 255, !dbg !105
  br label %tag.done, !dbg !105

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !105
  %ctor.ptr = call ptr @Type.Error(), !dbg !105
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !105
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !105
  %ctag = zext i8 %ctag.i8 to i64, !dbg !105
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !105
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !105

match.end:                                        ; preds = %match.arm17
  %match.val = load i64, ptr %match.res, align 8, !dbg !107
  %self18 = load i64, ptr %self, align 8, !dbg !108
  %call19 = load i64, ptr %call, align 8, !dbg !108
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !108
  %fget21 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr20), !dbg !108
  %idx = call i64 @List.__index(i64 %fget21, i64 0), !dbg !108
  %call22 = call i64 @Checker.check_expr(i64 %self18, i64 %idx), !dbg !108
  %arg_type = alloca i64, align 8, !dbg !108
  store i64 %call22, ptr %arg_type, align 8, !dbg !108
    #dbg_declare(ptr %arg_type, !100, !DIExpression(), !109)
  %a.ptr23 = inttoptr i64 %call22 to ptr, !dbg !108
  %call24 = call i1 @is_secret_type(ptr %a.ptr23), !dbg !108
  %p.nat = zext i1 %call24 to i64, !dbg !108
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !108
  %not = zext i1 %not.cmp to i64, !dbg !108
  %cond25 = trunc i64 %not to i1, !dbg !108
  br i1 %cond25, label %then26, label %else27, !dbg !108

match.arm:                                        ; preds = %tag.done
  %self10 = load i64, ptr %self, align 8, !dbg !105
  %call11 = load i64, ptr %call, align 8, !dbg !105
  %xm.ptr12 = inttoptr i64 %call11 to ptr, !dbg !105
  %fget13 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr12), !dbg !105
  %call14 = call i64 @Checker.error(i64 %self10, i64 %fget13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !105
  %etag15 = call ptr @Type.Error(), !dbg !107
  %enum.i6416 = ptrtoint ptr %etag15 to i64, !dbg !107
  ret i64 %enum.i6416, !dbg !107

match.next:                                       ; preds = %tag.done
  br label %match.arm17, !dbg !107

match.arm17:                                      ; preds = %match.next
  br label %match.end, !dbg !107

then26:                                           ; preds = %match.end
  %self29 = load i64, ptr %self, align 8, !dbg !108
  %call30 = load i64, ptr %call, align 8, !dbg !108
  %xm.ptr31 = inttoptr i64 %call30 to ptr, !dbg !108
  %fget32 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr31), !dbg !108
  %call33 = call i64 @Checker.error(i64 %self29, i64 %fget32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !108
  %etag34 = call ptr @Type.Error(), !dbg !110
  %enum.i6435 = ptrtoint ptr %etag34 to i64, !dbg !110
  ret i64 %enum.i6435, !dbg !110

else27:                                           ; preds = %match.end
  br label %merge28, !dbg !110

merge28:                                          ; preds = %else27
  %a.ptr36 = inttoptr i64 %call22 to ptr, !dbg !111
  %call37 = call ptr @unwrap_secret_inner(ptr %a.ptr36), !dbg !111
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !111
  %arg_inner = alloca i64, align 8, !dbg !111
  store i64 %r.nat38, ptr %arg_inner, align 8, !dbg !111
    #dbg_declare(ptr %arg_inner, !101, !DIExpression(), !112)
  %call39 = call i64 @types_equal(i64 %r.nat, i64 %r.nat38), !dbg !111
  %not.cmp40 = icmp eq i64 %call39, 0, !dbg !111
  %not41 = zext i1 %not.cmp40 to i64, !dbg !111
  %cond42 = trunc i64 %not41 to i1, !dbg !111
  br i1 %cond42, label %then43, label %else44, !dbg !111

then43:                                           ; preds = %merge28
  %receiver_type46 = load ptr, ptr %receiver_type, align 8, !dbg !113
  %v.i6447 = ptrtoint ptr %receiver_type46 to i64, !dbg !113
  %call48 = call i64 @type_name(i64 %v.i6447), !dbg !113
  %rname = alloca i64, align 8, !dbg !113
  store i64 %call48, ptr %rname, align 8, !dbg !113
    #dbg_declare(ptr %rname, !102, !DIExpression(), !114)
  %call49 = call i64 @type_name(i64 %call22), !dbg !115
  %aname = alloca i64, align 8, !dbg !115
  store i64 %call49, ptr %aname, align 8, !dbg !115
    #dbg_declare(ptr %aname, !103, !DIExpression(), !116)
  %self50 = load i64, ptr %self, align 8, !dbg !115
  %call51 = load i64, ptr %call, align 8, !dbg !115
  %xm.ptr52 = inttoptr i64 %call51 to ptr, !dbg !115
  %fget53 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr52), !dbg !115
  %istr = call ptr @__vela_i64_to_string(i64 %call48), !dbg !115
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !115
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !115
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !115
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !115
  %istr56 = call ptr @__vela_i64_to_string(i64 %call49), !dbg !115
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !115
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 %istr.i6457), !dbg !115
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !115
  %call60 = call i64 @Checker.error(i64 %self50, i64 %fget53, i64 %concat.i6459), !dbg !115
  %etag61 = call ptr @Type.Error(), !dbg !117
  %enum.i6462 = ptrtoint ptr %etag61 to i64, !dbg !117
  ret i64 %enum.i6462, !dbg !117

else44:                                           ; preds = %merge28
  br label %merge45, !dbg !117

merge45:                                          ; preds = %else44
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !118
  ret i64 %TYPE_BOOL, !dbg !118
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @Checker.check_expr(i64, i64)

declare ptr @Type.Func(i64)

declare i64 @types_equal(i64, i64)

declare i64 @type_name(i64)

declare ptr @__vela_i64_to_string(i64)

define void @Checker.check_secret_forbidden_ops(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !119 {
entry:
  %self = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %self, align 8, !dbg !118
  %pos = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %pos, align 8, !dbg !118
  %t = alloca ptr, align 8, !dbg !118
  store ptr %2, ptr %t, align 8, !dbg !118
  %context = alloca ptr, align 8, !dbg !118
  store ptr %3, ptr %context, align 8, !dbg !118
  %t1 = load ptr, ptr %t, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !118
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %call = call i1 @is_secret_type(ptr %a.ptr), !dbg !118
  %p.nat = zext i1 %call to i64, !dbg !118
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !118
  %not = zext i1 %not.cmp to i64, !dbg !118
  %cond = trunc i64 %not to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret void, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %t2 = load ptr, ptr %t, align 8, !dbg !123
  %v.i643 = ptrtoint ptr %t2 to i64, !dbg !123
  %call4 = call i64 @type_name(i64 %v.i643), !dbg !123
  %tname = alloca i64, align 8, !dbg !123
  store i64 %call4, ptr %tname, align 8, !dbg !123
    #dbg_declare(ptr %tname, !121, !DIExpression(), !124)
  %context5 = load ptr, ptr %context, align 8, !dbg !123
  %v.i646 = ptrtoint ptr %context5 to i64, !dbg !123
  %call7 = call i64 @str_eq(i64 %v.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !123
  %cond8 = trunc i64 %call7 to i1, !dbg !123
  br i1 %cond8, label %then9, label %else10, !dbg !123

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !123
  %pos13 = load i64, ptr %pos, align 8, !dbg !123
  %istr = call ptr @__vela_i64_to_string(i64 %call4), !dbg !123
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !123
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !123
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !123
  %call14 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 %concat.i64), !dbg !123
  ret void, !dbg !125

else10:                                           ; preds = %merge
  br label %merge11, !dbg !125

merge11:                                          ; preds = %else10
  %context15 = load ptr, ptr %context, align 8, !dbg !125
  %v.i6416 = ptrtoint ptr %context15 to i64, !dbg !125
  %call17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !125
  %cond18 = trunc i64 %call17 to i1, !dbg !125
  br i1 %cond18, label %then19, label %else20, !dbg !125

then19:                                           ; preds = %merge11
  %self22 = load i64, ptr %self, align 8, !dbg !125
  %pos23 = load i64, ptr %pos, align 8, !dbg !125
  %istr24 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !125
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !125
  %concat26 = call ptr @__vela_string_concat(i64 %istr.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !125
  %call28 = call i64 @Checker.error(i64 %self22, i64 %pos23, i64 %concat.i6427), !dbg !125
  ret void, !dbg !126

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !126

merge21:                                          ; preds = %else20
  %context29 = load ptr, ptr %context, align 8, !dbg !126
  %v.i6430 = ptrtoint ptr %context29 to i64, !dbg !126
  %call31 = call i64 @str_eq(i64 %v.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !126
  %cond32 = trunc i64 %call31 to i1, !dbg !126
  br i1 %cond32, label %then33, label %else34, !dbg !126

then33:                                           ; preds = %merge21
  %self36 = load i64, ptr %self, align 8, !dbg !126
  %pos37 = load i64, ptr %pos, align 8, !dbg !126
  %istr38 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !126
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !126
  %concat40 = call ptr @__vela_string_concat(i64 %istr.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !126
  %call42 = call i64 @Checker.error(i64 %self36, i64 %pos37, i64 %concat.i6441), !dbg !126
  ret void, !dbg !127

else34:                                           ; preds = %merge21
  br label %merge35, !dbg !127

merge35:                                          ; preds = %else34
  %context43 = load ptr, ptr %context, align 8, !dbg !127
  %v.i6444 = ptrtoint ptr %context43 to i64, !dbg !127
  %call45 = call i64 @str_eq(i64 %v.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !127
  %cond46 = trunc i64 %call45 to i1, !dbg !127
  br i1 %cond46, label %then47, label %else48, !dbg !127

then47:                                           ; preds = %merge35
  %self50 = load i64, ptr %self, align 8, !dbg !127
  %pos51 = load i64, ptr %pos, align 8, !dbg !127
  %istr52 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !127
  %istr.i6453 = ptrtoint ptr %istr52 to i64, !dbg !127
  %concat54 = call ptr @__vela_string_concat(i64 %istr.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !127
  %call56 = call i64 @Checker.error(i64 %self50, i64 %pos51, i64 %concat.i6455), !dbg !127
  ret void, !dbg !128

else48:                                           ; preds = %merge35
  br label %merge49, !dbg !128

merge49:                                          ; preds = %else48
  %context57 = load ptr, ptr %context, align 8, !dbg !128
  %v.i6458 = ptrtoint ptr %context57 to i64, !dbg !128
  %call59 = call i64 @str_eq(i64 %v.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !128
  %cond60 = trunc i64 %call59 to i1, !dbg !128
  br i1 %cond60, label %then61, label %else62, !dbg !128

then61:                                           ; preds = %merge49
  %self64 = load i64, ptr %self, align 8, !dbg !128
  %pos65 = load i64, ptr %pos, align 8, !dbg !128
  %istr66 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !128
  %istr.i6467 = ptrtoint ptr %istr66 to i64, !dbg !128
  %concat68 = call ptr @__vela_string_concat(i64 %istr.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !128
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !128
  %call70 = call i64 @Checker.error(i64 %self64, i64 %pos65, i64 %concat.i6469), !dbg !128
  ret void, !dbg !129

else62:                                           ; preds = %merge49
  br label %merge63, !dbg !129

merge63:                                          ; preds = %else62
  %context71 = load ptr, ptr %context, align 8, !dbg !129
  %v.i6472 = ptrtoint ptr %context71 to i64, !dbg !129
  %call73 = call i64 @str_eq(i64 %v.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !129
  %cond74 = trunc i64 %call73 to i1, !dbg !129
  br i1 %cond74, label %then75, label %else76, !dbg !129

then75:                                           ; preds = %merge63
  %self78 = load i64, ptr %self, align 8, !dbg !129
  %pos79 = load i64, ptr %pos, align 8, !dbg !129
  %istr80 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !129
  %istr.i6481 = ptrtoint ptr %istr80 to i64, !dbg !129
  %concat82 = call ptr @__vela_string_concat(i64 %istr.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !129
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !129
  %call84 = call i64 @Checker.error(i64 %self78, i64 %pos79, i64 %concat.i6483), !dbg !129
  ret void, !dbg !130

else76:                                           ; preds = %merge63
  br label %merge77, !dbg !130

merge77:                                          ; preds = %else76
  %context85 = load ptr, ptr %context, align 8, !dbg !130
  %v.i6486 = ptrtoint ptr %context85 to i64, !dbg !130
  %call87 = call i64 @str_eq(i64 %v.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !130
  %cond88 = trunc i64 %call87 to i1, !dbg !130
  br i1 %cond88, label %then89, label %else90, !dbg !130

then89:                                           ; preds = %merge77
  %self92 = load i64, ptr %self, align 8, !dbg !130
  %pos93 = load i64, ptr %pos, align 8, !dbg !130
  %istr94 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !130
  %istr.i6495 = ptrtoint ptr %istr94 to i64, !dbg !130
  %concat96 = call ptr @__vela_string_concat(i64 %istr.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !130
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !130
  %call98 = call i64 @Checker.error(i64 %self92, i64 %pos93, i64 %concat.i6497), !dbg !130
  ret void, !dbg !131

else90:                                           ; preds = %merge77
  br label %merge91, !dbg !131

merge91:                                          ; preds = %else90
  %self99 = load i64, ptr %self, align 8, !dbg !131
  %pos100 = load i64, ptr %pos, align 8, !dbg !131
  %istr101 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !131
  %istr.i64102 = ptrtoint ptr %istr101 to i64, !dbg !131
  %concat103 = call ptr @__vela_string_concat(i64 %istr.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !131
  %call105 = call i64 @Checker.error(i64 %self99, i64 %pos100, i64 %concat.i64104), !dbg !131
  ret void, !dbg !131
}

define void @Checker.define_symbol(ptr %0, ptr %1, ptr %2, i1 %3) !dbg !132 {
entry:
  %self = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %self, align 8, !dbg !131
  %name = alloca ptr, align 8, !dbg !131
  store ptr %1, ptr %name, align 8, !dbg !131
  %t = alloca ptr, align 8, !dbg !131
  store ptr %2, ptr %t, align 8, !dbg !131
  %mutable = alloca i64, align 8, !dbg !131
  %p.nat = zext i1 %3 to i64, !dbg !131
  store i64 %p.nat, ptr %mutable, align 8, !dbg !131
  %self1 = load i64, ptr %self, align 8, !dbg !131
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !131
  %fget = call i64 @Checker.__field_get_scope(ptr %xm.ptr), !dbg !131
  %name2 = load ptr, ptr %name, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %name3 = load ptr, ptr %name, align 8, !dbg !131
  %v.i644 = ptrtoint ptr %name3 to i64, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !131
  store i64 %v.i644, ptr %field, align 8, !dbg !131
  %t5 = load ptr, ptr %t, align 8, !dbg !131
  %v.i646 = ptrtoint ptr %t5 to i64, !dbg !131
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !131
  store i64 %v.i646, ptr %field7, align 8, !dbg !131
  %mutable8 = load i64, ptr %mutable, align 8, !dbg !131
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !131
  store i64 %mutable8, ptr %field9, align 8, !dbg !131
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !131
  %call = call i64 @Scope.define(i64 %fget, i64 %v.i64, i64 %struct.i64), !dbg !131
  ret void, !dbg !131
}

declare i64 @Scope.define(i64, i64, i64)

declare i64 @Checker.__field_get_scope(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/secret.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_secret_type", linkageName: "make_secret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 27, column: 5, scope: !2)
!9 = !DILocation(line: 27, scope: !2)
!10 = !DILocation(line: 29, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "is_secret_type", linkageName: "is_secret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 46, column: 13, scope: !11)
!13 = !DILocation(line: 40, column: 13, scope: !11)
!14 = !DILocation(line: 43, column: 13, scope: !11)
!15 = distinct !DISubprogram(name: "unwrap_secret_inner", linkageName: "unwrap_secret_inner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 67, column: 13, scope: !15)
!17 = !DILocation(line: 61, column: 13, scope: !15)
!18 = !DILocation(line: 58, column: 21, scope: !15)
!19 = !DILocation(line: 64, column: 13, scope: !15)
!20 = distinct !DISubprogram(name: "Checker.register_secret_type", linkageName: "Checker.register_secret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23, !24, !25, !26, !27, !28, !29, !30}
!22 = !DILocalVariable(name: "tparams", scope: !20, file: !1, line: 81, type: !7)
!23 = !DILocalVariable(name: "secret_base", scope: !20, file: !1, line: 83, type: !7)
!24 = !DILocalVariable(name: "new_params", scope: !20, file: !1, line: 91, type: !7)
!25 = !DILocalVariable(name: "new_tparams", scope: !20, file: !1, line: 96, type: !7)
!26 = !DILocalVariable(name: "new_ret_args", scope: !20, file: !1, line: 98, type: !7)
!27 = !DILocalVariable(name: "expose_params", scope: !20, file: !1, line: 115, type: !7)
!28 = !DILocalVariable(name: "expose_tparams", scope: !20, file: !1, line: 120, type: !7)
!29 = !DILocalVariable(name: "eq_params", scope: !20, file: !1, line: 144, type: !7)
!30 = !DILocalVariable(name: "eq_tparams", scope: !20, file: !1, line: 149, type: !7)
!31 = !DILocation(line: 81, column: 9, scope: !20)
!32 = !DILocation(line: 81, scope: !20)
!33 = !DILocation(line: 83, column: 9, scope: !20)
!34 = !DILocation(line: 83, scope: !20)
!35 = !DILocation(line: 91, column: 9, scope: !20)
!36 = !DILocation(line: 91, scope: !20)
!37 = !DILocation(line: 96, column: 9, scope: !20)
!38 = !DILocation(line: 96, scope: !20)
!39 = !DILocation(line: 98, column: 9, scope: !20)
!40 = !DILocation(line: 98, scope: !20)
!41 = !DILocation(line: 115, column: 9, scope: !20)
!42 = !DILocation(line: 115, scope: !20)
!43 = !DILocation(line: 120, column: 9, scope: !20)
!44 = !DILocation(line: 120, scope: !20)
!45 = !DILocation(line: 144, column: 9, scope: !20)
!46 = !DILocation(line: 144, scope: !20)
!47 = !DILocation(line: 149, column: 9, scope: !20)
!48 = !DILocation(line: 149, scope: !20)
!49 = distinct !DISubprogram(name: "Checker.check_secret_method_call", linkageName: "Checker.check_secret_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 173, column: 13, scope: !49)
!51 = !DILocation(line: 176, column: 13, scope: !49)
!52 = !DILocation(line: 179, column: 13, scope: !49)
!53 = !DILocation(line: 182, column: 13, scope: !49)
!54 = !DILocation(line: 186, column: 9, scope: !49)
!55 = distinct !DISubprogram(name: "Checker.check_secret_new", linkageName: "Checker.check_secret_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "arg_type", scope: !55, file: !1, line: 199, type: !7)
!58 = !DILocation(line: 197, column: 13, scope: !55)
!59 = !DILocation(line: 199, column: 9, scope: !55)
!60 = !DILocation(line: 199, scope: !55)
!61 = !DILocation(line: 201, column: 29, scope: !55)
!62 = !DILocation(line: 206, column: 13, scope: !55)
!63 = !DILocation(line: 208, column: 9, scope: !55)
!64 = distinct !DISubprogram(name: "Checker.check_secret_expose", linkageName: "Checker.check_secret_expose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72}
!66 = !DILocalVariable(name: "inner", scope: !64, file: !1, line: 217, type: !7)
!67 = !DILocalVariable(name: "arg_type", scope: !64, file: !1, line: 225, type: !7)
!68 = !DILocalVariable(name: "param", scope: !64, file: !1, line: 233, type: !7)
!69 = !DILocalVariable(name: "ref_inner", scope: !64, file: !1, line: 234, type: !7)
!70 = !DILocalVariable(name: "expected", scope: !64, file: !1, line: 237, type: !7)
!71 = !DILocalVariable(name: "got", scope: !64, file: !1, line: 238, type: !7)
!72 = !DILocalVariable(name: "msg", scope: !64, file: !1, line: 239, type: !7)
!73 = !DILocation(line: 215, column: 13, scope: !64)
!74 = !DILocation(line: 217, column: 9, scope: !64)
!75 = !DILocation(line: 217, scope: !64)
!76 = !DILocation(line: 221, column: 17, scope: !64)
!77 = !DILocation(line: 225, column: 9, scope: !64)
!78 = !DILocation(line: 225, scope: !64)
!79 = !DILocation(line: 248, column: 17, scope: !64)
!80 = !DILocation(line: 244, column: 17, scope: !64)
!81 = !DILocation(line: 230, column: 21, scope: !64)
!82 = !DILocation(line: 233, column: 17, scope: !64)
!83 = !DILocation(line: 233, scope: !64)
!84 = !DILocation(line: 234, column: 17, scope: !64)
!85 = !DILocation(line: 234, scope: !64)
!86 = !DILocation(line: 241, column: 25, scope: !64)
!87 = !DILocation(line: 237, column: 25, scope: !64)
!88 = !DILocation(line: 237, scope: !64)
!89 = !DILocation(line: 238, column: 25, scope: !64)
!90 = !DILocation(line: 238, scope: !64)
!91 = !DILocation(line: 239, column: 25, scope: !64)
!92 = !DILocation(line: 239, scope: !64)
!93 = distinct !DISubprogram(name: "Checker.check_secret_redacted", linkageName: "Checker.check_secret_redacted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 257, column: 13, scope: !93)
!95 = !DILocation(line: 261, column: 13, scope: !93)
!96 = !DILocation(line: 263, column: 9, scope: !93)
!97 = distinct !DISubprogram(name: "Checker.check_secret_secure_eq", linkageName: "Checker.check_secret_secure_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103}
!99 = !DILocalVariable(name: "receiver_inner", scope: !97, file: !1, line: 272, type: !7)
!100 = !DILocalVariable(name: "arg_type", scope: !97, file: !1, line: 280, type: !7)
!101 = !DILocalVariable(name: "arg_inner", scope: !97, file: !1, line: 285, type: !7)
!102 = !DILocalVariable(name: "rname", scope: !97, file: !1, line: 287, type: !7)
!103 = !DILocalVariable(name: "aname", scope: !97, file: !1, line: 288, type: !7)
!104 = !DILocation(line: 270, column: 13, scope: !97)
!105 = !DILocation(line: 272, column: 9, scope: !97)
!106 = !DILocation(line: 272, scope: !97)
!107 = !DILocation(line: 276, column: 17, scope: !97)
!108 = !DILocation(line: 280, column: 9, scope: !97)
!109 = !DILocation(line: 280, scope: !97)
!110 = !DILocation(line: 283, column: 13, scope: !97)
!111 = !DILocation(line: 285, column: 9, scope: !97)
!112 = !DILocation(line: 285, scope: !97)
!113 = !DILocation(line: 287, column: 13, scope: !97)
!114 = !DILocation(line: 287, scope: !97)
!115 = !DILocation(line: 288, column: 13, scope: !97)
!116 = !DILocation(line: 288, scope: !97)
!117 = !DILocation(line: 290, column: 13, scope: !97)
!118 = !DILocation(line: 292, column: 9, scope: !97)
!119 = distinct !DISubprogram(name: "Checker.check_secret_forbidden_ops", linkageName: "Checker.check_secret_forbidden_ops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "tname", scope: !119, file: !1, line: 310, type: !7)
!122 = !DILocation(line: 308, column: 13, scope: !119)
!123 = !DILocation(line: 310, column: 9, scope: !119)
!124 = !DILocation(line: 310, scope: !119)
!125 = !DILocation(line: 314, column: 13, scope: !119)
!126 = !DILocation(line: 318, column: 13, scope: !119)
!127 = !DILocation(line: 322, column: 13, scope: !119)
!128 = !DILocation(line: 326, column: 13, scope: !119)
!129 = !DILocation(line: 330, column: 13, scope: !119)
!130 = !DILocation(line: 334, column: 13, scope: !119)
!131 = !DILocation(line: 338, column: 13, scope: !119)
!132 = distinct !DISubprogram(name: "Checker.define_symbol", linkageName: "Checker.define_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)

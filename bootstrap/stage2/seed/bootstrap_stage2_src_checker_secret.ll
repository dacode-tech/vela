; ModuleID = 'bootstrap/stage2/src/checker/secret.vl'
source_filename = "bootstrap/stage2/src/checker/secret.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define internal i64 @make_secret_type(i64 %0) !dbg !2 {
entry:
  %inner = alloca i64, align 8
  store i64 %0, ptr %inner, align 8
  %args = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %args, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %args, !6, !DIExpression(), !13)
  %args1 = load i64, ptr %args, align 8, !dbg !8, !tbaa !9
  %inner2 = load i64, ptr %inner, align 8, !dbg !8, !tbaa !9
  %call3 = call i64 @List.push(i64 %args1, i64 %inner2), !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !14
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !14
  %args4 = load i64, ptr %args, align 8, !dbg !14, !tbaa !9
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !14
  store i64 %args4, ptr %field5, align 8, !dbg !14
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !14
  %shl = shl i64 %struct.i64, 8, !dbg !14
  %enum = or i64 %shl, 8, !dbg !14
  ret i64 %enum, !dbg !14
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare noalias ptr @malloc(i32)

define i64 @is_secret_type(i64 %0) !dbg !15 {
entry:
  %t = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %t, align 8, !dbg !14
  %t1 = load i64, ptr %t, align 8, !dbg !14, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %t1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 8, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret i64 %match.val, !dbg !16

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !14
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %name = load i64, ptr %field, align 8, !dbg !17
  %call = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !17
  ret i64 %call, !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !17
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !18
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !18
  %elem = load i64, ptr %field7, align 8, !dbg !18
  %call8 = call i64 @is_secret_type(i64 %elem), !dbg !18
  ret i64 %call8, !dbg !18

match.next4:                                      ; preds = %match.next
  br label %match.arm9, !dbg !18

match.arm9:                                       ; preds = %match.next4
  ret i64 0, !dbg !16
}

declare i64 @str_eq(i64, i64)

define i64 @unwrap_secret_inner(i64 %0) !dbg !19 {
entry:
  %t = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %t, align 8, !dbg !16
  %t1 = load i64, ptr %t, align 8, !dbg !16, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %t1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 8, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 %match.val, !dbg !20

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !16
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %name = load i64, ptr %field, align 8, !dbg !16
  %call = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !16
  %cond = trunc i64 %call to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !21

then:                                             ; preds = %match.arm
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !16
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !16
  %args = load i64, ptr %field3, align 8, !dbg !16
  %call4 = call i64 @List.len(i64 %args), !dbg !16
  %eq = icmp eq i64 %call4, 1, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond5, label %then6, label %else7, !dbg !16

else:                                             ; preds = %match.arm
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ 0, %merge8 ], [ 0, %else ], !dbg !22
  ret i64 11, !dbg !21

then6:                                            ; preds = %then
  %s.ptr9 = inttoptr i64 %payload to ptr, !dbg !22
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !22
  %args11 = load i64, ptr %field10, align 8, !dbg !22
  %idx = call i64 @List.__index(i64 %args11, i64 0), !dbg !22
  ret i64 %idx, !dbg !22

else7:                                            ; preds = %then
  br label %merge8, !dbg !22

merge8:                                           ; preds = %else7
  br label %merge, !dbg !22

match.arm12:                                      ; preds = %match.next
  %payload15 = ashr i64 %t1, 8, !dbg !21
  %s.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !23
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !23
  %elem = load i64, ptr %field17, align 8, !dbg !23
  %call18 = call i64 @unwrap_secret_inner(i64 %elem), !dbg !23
  ret i64 %call18, !dbg !23

match.next14:                                     ; preds = %match.next
  br label %match.arm19, !dbg !23

match.arm19:                                      ; preds = %match.next14
  ret i64 11, !dbg !20
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.register_secret_type(i64 %0) !dbg !24 {
entry:
  %self = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %self, align 8, !dbg !20
  %tparams = alloca i64, align 8, !dbg !35
  %call = call i64 @List.new(), !dbg !35
  store i64 %call, ptr %tparams, align 8, !dbg !35, !tbaa !9
    #dbg_declare(ptr %tparams, !26, !DIExpression(), !36)
  %tparams1 = load i64, ptr %tparams, align 8, !dbg !35, !tbaa !9
  %call2 = call i64 @List.push(i64 %tparams1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !37
  %call3 = call i64 @List.new(), !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %call3, ptr %field4, align 8, !dbg !37
  %tparams5 = load i64, ptr %tparams, align 8, !dbg !37, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %tparams5, ptr %field6, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %shl = shl i64 %struct.i64, 8, !dbg !37
  %enum = or i64 %shl, 5, !dbg !37
  %secret_base = alloca i64, align 8, !dbg !37
  store i64 %enum, ptr %secret_base, align 8, !dbg !37
    #dbg_declare(ptr %secret_base, !27, !DIExpression(), !38)
  %self7 = load i64, ptr %self, align 8, !dbg !37, !tbaa !9
  %s.ptr = inttoptr i64 %self7 to ptr, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %types = load i64, ptr %field8, align 8, !dbg !37
  %call9 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %enum), !dbg !37
  %new_params = alloca i64, align 8, !dbg !39
  %call10 = call i64 @List.new(), !dbg !39
  store i64 %call10, ptr %new_params, align 8, !dbg !39, !tbaa !9
    #dbg_declare(ptr %new_params, !28, !DIExpression(), !40)
  %new_params11 = load i64, ptr %new_params, align 8, !dbg !39, !tbaa !9
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !39
  %call14 = call i64 @List.new(), !dbg !39
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !39
  store i64 %call14, ptr %field15, align 8, !dbg !39
  %struct.i6416 = ptrtoint ptr %struct12 to i64, !dbg !39
  %shl17 = shl i64 %struct.i6416, 8, !dbg !39
  %enum18 = or i64 %shl17, 9, !dbg !39
  %call19 = call i64 @List.push(i64 %new_params11, i64 %enum18), !dbg !39
  %new_tparams = alloca i64, align 8, !dbg !41
  %call20 = call i64 @List.new(), !dbg !41
  store i64 %call20, ptr %new_tparams, align 8, !dbg !41, !tbaa !9
    #dbg_declare(ptr %new_tparams, !29, !DIExpression(), !42)
  %new_tparams21 = load i64, ptr %new_tparams, align 8, !dbg !41, !tbaa !9
  %call22 = call i64 @List.push(i64 %new_tparams21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !41
  %new_ret_args = alloca i64, align 8, !dbg !43
  %call23 = call i64 @List.new(), !dbg !43
  store i64 %call23, ptr %new_ret_args, align 8, !dbg !43, !tbaa !9
    #dbg_declare(ptr %new_ret_args, !30, !DIExpression(), !44)
  %new_ret_args24 = load i64, ptr %new_ret_args, align 8, !dbg !43, !tbaa !9
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !43
  %call27 = call i64 @List.new(), !dbg !43
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !43
  store i64 %call27, ptr %field28, align 8, !dbg !43
  %struct.i6429 = ptrtoint ptr %struct25 to i64, !dbg !43
  %shl30 = shl i64 %struct.i6429, 8, !dbg !43
  %enum31 = or i64 %shl30, 9, !dbg !43
  %call32 = call i64 @List.push(i64 %new_ret_args24, i64 %enum31), !dbg !43
  %self33 = load i64, ptr %self, align 8, !dbg !43, !tbaa !9
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !43
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !43
  %funcs = load i64, ptr %field35, align 8, !dbg !43
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !43
  %new_params38 = load i64, ptr %new_params, align 8, !dbg !43, !tbaa !9
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !43
  store i64 %new_params38, ptr %field39, align 8, !dbg !43
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !43
  %new_ret_args42 = load i64, ptr %new_ret_args, align 8, !dbg !43, !tbaa !9
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !43
  store i64 %new_ret_args42, ptr %field43, align 8, !dbg !43
  %struct.i6444 = ptrtoint ptr %struct40 to i64, !dbg !43
  %shl45 = shl i64 %struct.i6444, 8, !dbg !43
  %enum46 = or i64 %shl45, 8, !dbg !43
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !43
  store i64 %enum46, ptr %field47, align 8, !dbg !43
  %new_tparams48 = load i64, ptr %new_tparams, align 8, !dbg !43, !tbaa !9
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !43
  store i64 %new_tparams48, ptr %field49, align 8, !dbg !43
  %call50 = call i64 @List.new(), !dbg !43
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !43
  store i64 %call50, ptr %field51, align 8, !dbg !43
  %struct.i6452 = ptrtoint ptr %struct36 to i64, !dbg !43
  %call53 = call i64 @Map.set(i64 %funcs, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %struct.i6452), !dbg !43
  %expose_params = alloca i64, align 8, !dbg !45
  %call54 = call i64 @List.new(), !dbg !45
  store i64 %call54, ptr %expose_params, align 8, !dbg !45, !tbaa !9
    #dbg_declare(ptr %expose_params, !31, !DIExpression(), !46)
  %expose_params55 = load i64, ptr %expose_params, align 8, !dbg !45, !tbaa !9
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field57, align 8, !dbg !45
  %call58 = call i64 @List.new(), !dbg !45
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !45
  store i64 %call58, ptr %field59, align 8, !dbg !45
  %struct.i6460 = ptrtoint ptr %struct56 to i64, !dbg !45
  %shl61 = shl i64 %struct.i6460, 8, !dbg !45
  %enum62 = or i64 %shl61, 9, !dbg !45
  %call63 = call i64 @List.push(i64 %expose_params55, i64 %enum62), !dbg !45
  %expose_tparams = alloca i64, align 8, !dbg !47
  %call64 = call i64 @List.new(), !dbg !47
  store i64 %call64, ptr %expose_tparams, align 8, !dbg !47, !tbaa !9
    #dbg_declare(ptr %expose_tparams, !32, !DIExpression(), !48)
  %expose_tparams65 = load i64, ptr %expose_tparams, align 8, !dbg !47, !tbaa !9
  %call66 = call i64 @List.push(i64 %expose_tparams65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !47
  %expose_tparams67 = load i64, ptr %expose_tparams, align 8, !dbg !47, !tbaa !9
  %call68 = call i64 @List.push(i64 %expose_tparams67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !47
  %self69 = load i64, ptr %self, align 8, !dbg !47, !tbaa !9
  %s.ptr70 = inttoptr i64 %self69 to ptr, !dbg !47
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 4, !dbg !47
  %funcs72 = load i64, ptr %field71, align 8, !dbg !47
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field74, align 8, !dbg !47
  %expose_params75 = load i64, ptr %expose_params, align 8, !dbg !47, !tbaa !9
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !47
  store i64 %expose_params75, ptr %field76, align 8, !dbg !47
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field78 = getelementptr inbounds nuw { i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field78, align 8, !dbg !47
  %call79 = call i64 @List.new(), !dbg !47
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !47
  store i64 %call79, ptr %field80, align 8, !dbg !47
  %struct.i6481 = ptrtoint ptr %struct77 to i64, !dbg !47
  %shl82 = shl i64 %struct.i6481, 8, !dbg !47
  %enum83 = or i64 %shl82, 9, !dbg !47
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 2, !dbg !47
  store i64 %enum83, ptr %field84, align 8, !dbg !47
  %expose_tparams85 = load i64, ptr %expose_tparams, align 8, !dbg !47, !tbaa !9
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 3, !dbg !47
  store i64 %expose_tparams85, ptr %field86, align 8, !dbg !47
  %call87 = call i64 @List.new(), !dbg !47
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 4, !dbg !47
  store i64 %call87, ptr %field88, align 8, !dbg !47
  %struct.i6489 = ptrtoint ptr %struct73 to i64, !dbg !47
  %call90 = call i64 @Map.set(i64 %funcs72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %struct.i6489), !dbg !47
  %self91 = load i64, ptr %self, align 8, !dbg !47, !tbaa !9
  %s.ptr92 = inttoptr i64 %self91 to ptr, !dbg !47
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 4, !dbg !47
  %funcs94 = load i64, ptr %field93, align 8, !dbg !47
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field96, align 8, !dbg !47
  %call97 = call i64 @List.new(), !dbg !47
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !47
  store i64 %call97, ptr %field98, align 8, !dbg !47
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !47, !tbaa !9
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !47
  store i64 %TYPE_STRING, ptr %field99, align 8, !dbg !47
  %call100 = call i64 @List.new(), !dbg !47
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !47
  store i64 %call100, ptr %field101, align 8, !dbg !47
  %call102 = call i64 @List.new(), !dbg !47
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 4, !dbg !47
  store i64 %call102, ptr %field103, align 8, !dbg !47
  %struct.i64104 = ptrtoint ptr %struct95 to i64, !dbg !47
  %call105 = call i64 @Map.set(i64 %funcs94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %struct.i64104), !dbg !47
  %eq_params = alloca i64, align 8, !dbg !49
  %call106 = call i64 @List.new(), !dbg !49
  store i64 %call106, ptr %eq_params, align 8, !dbg !49, !tbaa !9
    #dbg_declare(ptr %eq_params, !33, !DIExpression(), !50)
  %eq_params107 = load i64, ptr %eq_params, align 8, !dbg !49, !tbaa !9
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field109 = getelementptr inbounds nuw { i64, i64 }, ptr %struct108, i32 0, i32 0, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field109, align 8, !dbg !49
  %call110 = call i64 @List.new(), !dbg !49
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct108, i32 0, i32 1, !dbg !49
  store i64 %call110, ptr %field111, align 8, !dbg !49
  %struct.i64112 = ptrtoint ptr %struct108 to i64, !dbg !49
  %shl113 = shl i64 %struct.i64112, 8, !dbg !49
  %enum114 = or i64 %shl113, 9, !dbg !49
  %call115 = call i64 @List.push(i64 %eq_params107, i64 %enum114), !dbg !49
  %eq_tparams = alloca i64, align 8, !dbg !51
  %call116 = call i64 @List.new(), !dbg !51
  store i64 %call116, ptr %eq_tparams, align 8, !dbg !51, !tbaa !9
    #dbg_declare(ptr %eq_tparams, !34, !DIExpression(), !52)
  %eq_tparams117 = load i64, ptr %eq_tparams, align 8, !dbg !51, !tbaa !9
  %call118 = call i64 @List.push(i64 %eq_tparams117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !51
  %self119 = load i64, ptr %self, align 8, !dbg !51, !tbaa !9
  %s.ptr120 = inttoptr i64 %self119 to ptr, !dbg !51
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 4, !dbg !51
  %funcs122 = load i64, ptr %field121, align 8, !dbg !51
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field124, align 8, !dbg !51
  %eq_params125 = load i64, ptr %eq_params, align 8, !dbg !51, !tbaa !9
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !51
  store i64 %eq_params125, ptr %field126, align 8, !dbg !51
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !51, !tbaa !9
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !51
  store i64 %TYPE_BOOL, ptr %field127, align 8, !dbg !51
  %eq_tparams128 = load i64, ptr %eq_tparams, align 8, !dbg !51, !tbaa !9
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 3, !dbg !51
  store i64 %eq_tparams128, ptr %field129, align 8, !dbg !51
  %call130 = call i64 @List.new(), !dbg !51
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 4, !dbg !51
  store i64 %call130, ptr %field131, align 8, !dbg !51
  %struct.i64132 = ptrtoint ptr %struct123 to i64, !dbg !51
  %call133 = call i64 @Map.set(i64 %funcs122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %struct.i64132), !dbg !51
  ret i64 %call133, !dbg !51
}

declare i64 @Map.set(i64, i64, i64)

define i64 @Checker.check_secret_method_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !53 {
entry:
  %self = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %self, align 8, !dbg !51
  %method_name = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %method_name, align 8, !dbg !51
  %call = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %call, align 8, !dbg !51
  %receiver_type = alloca i64, align 8, !dbg !51
  store i64 %3, ptr %receiver_type, align 8, !dbg !51
  %method_name1 = load i64, ptr %method_name, align 8, !dbg !51, !tbaa !9
  %call2 = call i64 @str_eq(i64 %method_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !51
  %cond = trunc i64 %call2 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !54, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !54, !tbaa !9
  %call5 = call i64 @Checker.check_secret_new(i64 %self3, i64 %call4), !dbg !54
  ret i64 %call5, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %method_name6 = load i64, ptr %method_name, align 8, !dbg !54, !tbaa !9
  %call7 = call i64 @str_eq(i64 %method_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !54
  %cond8 = trunc i64 %call7 to i1, !dbg !54
  br i1 %cond8, label %then9, label %else10, !dbg !54

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !55, !tbaa !9
  %call13 = load i64, ptr %call, align 8, !dbg !55, !tbaa !9
  %receiver_type14 = load i64, ptr %receiver_type, align 8, !dbg !55, !tbaa !9
  %call15 = call i64 @Checker.check_secret_expose(i64 %self12, i64 %call13, i64 %receiver_type14), !dbg !55
  ret i64 %call15, !dbg !55

else10:                                           ; preds = %merge
  br label %merge11, !dbg !55

merge11:                                          ; preds = %else10
  %method_name16 = load i64, ptr %method_name, align 8, !dbg !55, !tbaa !9
  %call17 = call i64 @str_eq(i64 %method_name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !55
  %cond18 = trunc i64 %call17 to i1, !dbg !55
  br i1 %cond18, label %then19, label %else20, !dbg !55

then19:                                           ; preds = %merge11
  %self22 = load i64, ptr %self, align 8, !dbg !56, !tbaa !9
  %call23 = load i64, ptr %call, align 8, !dbg !56, !tbaa !9
  %receiver_type24 = load i64, ptr %receiver_type, align 8, !dbg !56, !tbaa !9
  %call25 = call i64 @Checker.check_secret_redacted(i64 %self22, i64 %call23, i64 %receiver_type24), !dbg !56
  ret i64 %call25, !dbg !56

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !56

merge21:                                          ; preds = %else20
  %method_name26 = load i64, ptr %method_name, align 8, !dbg !56, !tbaa !9
  %call27 = call i64 @str_eq(i64 %method_name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !56
  %cond28 = trunc i64 %call27 to i1, !dbg !56
  br i1 %cond28, label %then29, label %else30, !dbg !56

then29:                                           ; preds = %merge21
  %self32 = load i64, ptr %self, align 8, !dbg !57, !tbaa !9
  %call33 = load i64, ptr %call, align 8, !dbg !57, !tbaa !9
  %receiver_type34 = load i64, ptr %receiver_type, align 8, !dbg !57, !tbaa !9
  %call35 = call i64 @Checker.check_secret_secure_eq(i64 %self32, i64 %call33, i64 %receiver_type34), !dbg !57
  ret i64 %call35, !dbg !57

else30:                                           ; preds = %merge21
  br label %merge31, !dbg !57

merge31:                                          ; preds = %else30
  %self36 = load i64, ptr %self, align 8, !dbg !57, !tbaa !9
  %call37 = load i64, ptr %call, align 8, !dbg !57, !tbaa !9
  %s.ptr = inttoptr i64 %call37 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !57
  %lp_pos = load i64, ptr %field, align 8, !dbg !57
  %method_name38 = load i64, ptr %method_name, align 8, !dbg !57, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %method_name38), !dbg !57
  %concat39 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !57
  %call40 = call i64 @Checker.error(i64 %self36, i64 %lp_pos, i64 %concat39), !dbg !57
  ret i64 11, !dbg !58
}

define i64 @Checker.check_secret_new(i64 %0, i64 %1) !dbg !59 {
entry:
  %self = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %self, align 8, !dbg !58
  %call = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %call, align 8, !dbg !58
  %call1 = load i64, ptr %call, align 8, !dbg !58, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !58
  %args = load i64, ptr %field, align 8, !dbg !58
  %call2 = call i64 @List.len(i64 %args), !dbg !58
  %ne = icmp ne i64 %call2, 1, !dbg !58
  %ne.i64 = zext i1 %ne to i64, !dbg !58
  %cond = trunc i64 %ne.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !58, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !58, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !58
  %lp_pos = load i64, ptr %field6, align 8, !dbg !58
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !58
  ret i64 11, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %self8 = load i64, ptr %self, align 8, !dbg !63, !tbaa !9
  %call9 = load i64, ptr %call, align 8, !dbg !63, !tbaa !9
  %s.ptr10 = inttoptr i64 %call9 to ptr, !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !63
  %args12 = load i64, ptr %field11, align 8, !dbg !63
  %idx = call i64 @List.__index(i64 %args12, i64 0), !dbg !63
  %call13 = call i64 @Checker.check_expr(i64 %self8, i64 %idx), !dbg !63
  %arg_type = alloca i64, align 8, !dbg !63
  store i64 %call13, ptr %arg_type, align 8, !dbg !63
    #dbg_declare(ptr %arg_type, !61, !DIExpression(), !64)
  %match.res = alloca i64, align 8, !dbg !63
  store i64 0, ptr %match.res, align 8, !dbg !63
  %tag = and i64 %call13, 255, !dbg !63
  %match.cmp = icmp eq i64 %tag, 11, !dbg !63
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !63

match.end:                                        ; preds = %match.arm14
  %match.val = load i64, ptr %match.res, align 8, !dbg !65
  %call15 = call i64 @is_secret_type(i64 %call13), !dbg !65
  %cond16 = trunc i64 %call15 to i1, !dbg !65
  br i1 %cond16, label %then17, label %else18, !dbg !65

match.arm:                                        ; preds = %merge
  ret i64 11, !dbg !65

match.next:                                       ; preds = %merge
  br label %match.arm14, !dbg !65

match.arm14:                                      ; preds = %match.next
  br label %match.end, !dbg !65

then17:                                           ; preds = %match.end
  %self20 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %call21 = load i64, ptr %call, align 8, !dbg !65, !tbaa !9
  %s.ptr22 = inttoptr i64 %call21 to ptr, !dbg !65
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !65
  %lp_pos24 = load i64, ptr %field23, align 8, !dbg !65
  %call25 = call i64 @Checker.error(i64 %self20, i64 %lp_pos24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !65
  ret i64 11, !dbg !66

else18:                                           ; preds = %match.end
  br label %merge19, !dbg !66

merge19:                                          ; preds = %else18
  %call26 = call i64 @make_secret_type(i64 %call13), !dbg !67
  ret i64 %call26, !dbg !67
}

define i64 @Checker.check_secret_expose(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %self = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %self, align 8, !dbg !67
  %call = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %call, align 8, !dbg !67
  %receiver_type = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %receiver_type, align 8, !dbg !67
  %call1 = load i64, ptr %call, align 8, !dbg !67, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !67
  %args = load i64, ptr %field, align 8, !dbg !67
  %call2 = call i64 @List.len(i64 %args), !dbg !67
  %ne = icmp ne i64 %call2, 1, !dbg !67
  %ne.i64 = zext i1 %ne to i64, !dbg !67
  %cond = trunc i64 %ne.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !67, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !67, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !67
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !67
  %lp_pos = load i64, ptr %field6, align 8, !dbg !67
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !67
  ret i64 11, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %receiver_type8 = load i64, ptr %receiver_type, align 8, !dbg !78, !tbaa !9
  %call9 = call i64 @unwrap_secret_inner(i64 %receiver_type8), !dbg !78
  %inner = alloca i64, align 8, !dbg !78
  store i64 %call9, ptr %inner, align 8, !dbg !78
    #dbg_declare(ptr %inner, !70, !DIExpression(), !79)
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %tag = and i64 %call9, 255, !dbg !78
  %match.cmp = icmp eq i64 %tag, 11, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; preds = %match.arm16
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %self17 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call18 = load i64, ptr %call, align 8, !dbg !81, !tbaa !9
  %s.ptr19 = inttoptr i64 %call18 to ptr, !dbg !81
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !81
  %args21 = load i64, ptr %field20, align 8, !dbg !81
  %idx = call i64 @List.__index(i64 %args21, i64 0), !dbg !81
  %call22 = call i64 @Checker.check_expr(i64 %self17, i64 %idx), !dbg !81
  %arg_type = alloca i64, align 8, !dbg !81
  store i64 %call22, ptr %arg_type, align 8, !dbg !81
    #dbg_declare(ptr %arg_type, !71, !DIExpression(), !82)
  %match.res23 = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res23, align 8, !dbg !81
  %tag24 = and i64 %call22, 255, !dbg !81
  %match.cmp27 = icmp eq i64 %tag24, 7, !dbg !81
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !81

match.arm:                                        ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !78, !tbaa !9
  %call11 = load i64, ptr %call, align 8, !dbg !78, !tbaa !9
  %s.ptr12 = inttoptr i64 %call11 to ptr, !dbg !78
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !78
  %lp_pos14 = load i64, ptr %field13, align 8, !dbg !78
  %call15 = call i64 @Checker.error(i64 %self10, i64 %lp_pos14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !78
  ret i64 11, !dbg !80

match.next:                                       ; preds = %merge
  br label %match.arm16, !dbg !80

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !80

match.end25:                                      ; No predecessors!
  %match.val79 = load i64, ptr %match.res23, align 8, !dbg !83
  ret i64 %match.val79, !dbg !83

match.arm26:                                      ; preds = %match.end
  %payload = ashr i64 %call22, 8, !dbg !81
  %s.ptr29 = inttoptr i64 %payload to ptr, !dbg !81
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !81
  %params = load i64, ptr %field30, align 8, !dbg !81
  %call31 = call i64 @List.len(i64 %params), !dbg !81
  %ne32 = icmp ne i64 %call31, 1, !dbg !81
  %ne.i6433 = zext i1 %ne32 to i64, !dbg !81
  %cond34 = trunc i64 %ne.i6433 to i1, !dbg !81
  br i1 %cond34, label %then35, label %else36, !dbg !81

match.next28:                                     ; preds = %match.end
  br label %match.arm72, !dbg !84

then35:                                           ; preds = %match.arm26
  %self38 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call39 = load i64, ptr %call, align 8, !dbg !81, !tbaa !9
  %s.ptr40 = inttoptr i64 %call39 to ptr, !dbg !81
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !81
  %lp_pos42 = load i64, ptr %field41, align 8, !dbg !81
  %call43 = call i64 @Checker.error(i64 %self38, i64 %lp_pos42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !81
  ret i64 11, !dbg !85

else36:                                           ; preds = %match.arm26
  br label %merge37, !dbg !85

merge37:                                          ; preds = %else36
  %s.ptr44 = inttoptr i64 %payload to ptr, !dbg !86
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !86
  %params46 = load i64, ptr %field45, align 8, !dbg !86
  %idx47 = call i64 @List.__index(i64 %params46, i64 0), !dbg !86
  %param = alloca i64, align 8, !dbg !86
  store i64 %idx47, ptr %param, align 8, !dbg !86
    #dbg_declare(ptr %param, !72, !DIExpression(), !87)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %field48 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 0, ptr %field48, align 8, !dbg !88
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !88
  store i64 %call9, ptr %field49, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  %shl = shl i64 %struct.i64, 8, !dbg !88
  %enum = or i64 %shl, 2, !dbg !88
  %ref_inner = alloca i64, align 8, !dbg !88
  store i64 %enum, ptr %ref_inner, align 8, !dbg !88
    #dbg_declare(ptr %ref_inner, !73, !DIExpression(), !89)
  %call50 = call i64 @types_equal(i64 %idx47, i64 %call9), !dbg !88
  %not.cmp = icmp eq i64 %call50, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond51 = trunc i64 %not to i1, !dbg !88
  br i1 %cond51, label %then52, label %else53, !dbg !88

then52:                                           ; preds = %merge37
  %call55 = call i64 @types_equal(i64 %idx47, i64 %enum), !dbg !88
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !88
  %not57 = zext i1 %not.cmp56 to i64, !dbg !88
  %cond58 = trunc i64 %not57 to i1, !dbg !88
  br i1 %cond58, label %then59, label %else60, !dbg !88

else53:                                           ; preds = %merge37
  br label %merge54, !dbg !90

merge54:                                          ; preds = %else53, %merge61
  %ifval = phi i64 [ 0, %merge61 ], [ 0, %else53 ], !dbg !90
  %s.ptr70 = inttoptr i64 %payload to ptr, !dbg !84
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !84
  %ret = load i64, ptr %field71, align 8, !dbg !84
  ret i64 %ret, !dbg !84

then59:                                           ; preds = %then52
  %call62 = call i64 @type_name(i64 %call9), !dbg !91
  %expected = alloca i64, align 8, !dbg !91
  store i64 %call62, ptr %expected, align 8, !dbg !91
    #dbg_declare(ptr %expected, !74, !DIExpression(), !92)
  %call63 = call i64 @type_name(i64 %idx47), !dbg !93
  %got = alloca i64, align 8, !dbg !93
  store i64 %call63, ptr %got, align 8, !dbg !93
    #dbg_declare(ptr %got, !75, !DIExpression(), !94)
  %msg = alloca i64, align 8, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %msg, align 8, !dbg !95
    #dbg_declare(ptr %msg, !76, !DIExpression(), !96)
  %self64 = load i64, ptr %self, align 8, !dbg !95, !tbaa !9
  %call65 = load i64, ptr %call, align 8, !dbg !95, !tbaa !9
  %s.ptr66 = inttoptr i64 %call65 to ptr, !dbg !95
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !95
  %lp_pos68 = load i64, ptr %field67, align 8, !dbg !95
  %call69 = call i64 @Checker.error(i64 %self64, i64 %lp_pos68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !95
  ret i64 11, !dbg !90

else60:                                           ; preds = %then52
  br label %merge61, !dbg !90

merge61:                                          ; preds = %else60
  br label %merge54, !dbg !90

match.arm72:                                      ; preds = %match.next28
  %self73 = load i64, ptr %self, align 8, !dbg !84, !tbaa !9
  %call74 = load i64, ptr %call, align 8, !dbg !84, !tbaa !9
  %s.ptr75 = inttoptr i64 %call74 to ptr, !dbg !84
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !84
  %lp_pos77 = load i64, ptr %field76, align 8, !dbg !84
  %call78 = call i64 @Checker.error(i64 %self73, i64 %lp_pos77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !84
  ret i64 11, !dbg !83
}

define i64 @Checker.check_secret_redacted(i64 %0, i64 %1, i64 %2) !dbg !97 {
entry:
  %self = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %self, align 8, !dbg !83
  %call = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %call, align 8, !dbg !83
  %receiver_type = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %receiver_type, align 8, !dbg !83
  %call1 = load i64, ptr %call, align 8, !dbg !83, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  %args = load i64, ptr %field, align 8, !dbg !83
  %call2 = call i64 @List.len(i64 %args), !dbg !83
  %ne = icmp ne i64 %call2, 0, !dbg !83
  %ne.i64 = zext i1 %ne to i64, !dbg !83
  %cond = trunc i64 %ne.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !83, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !83, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !83
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !83
  %lp_pos = load i64, ptr %field6, align 8, !dbg !83
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !83
  ret i64 11, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %receiver_type8 = load i64, ptr %receiver_type, align 8, !dbg !98, !tbaa !9
  %call9 = call i64 @is_secret_type(i64 %receiver_type8), !dbg !98
  %not.cmp = icmp eq i64 %call9, 0, !dbg !98
  %not = zext i1 %not.cmp to i64, !dbg !98
  %cond10 = trunc i64 %not to i1, !dbg !98
  br i1 %cond10, label %then11, label %else12, !dbg !98

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %call15 = load i64, ptr %call, align 8, !dbg !98, !tbaa !9
  %s.ptr16 = inttoptr i64 %call15 to ptr, !dbg !98
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !98
  %lp_pos18 = load i64, ptr %field17, align 8, !dbg !98
  %call19 = call i64 @Checker.error(i64 %self14, i64 %lp_pos18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !98
  ret i64 11, !dbg !99

else12:                                           ; preds = %merge
  br label %merge13, !dbg !99

merge13:                                          ; preds = %else12
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !100, !tbaa !9
  ret i64 %TYPE_STRING, !dbg !100
}

define i64 @Checker.check_secret_secure_eq(i64 %0, i64 %1, i64 %2) !dbg !101 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %call = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %call, align 8, !dbg !100
  %receiver_type = alloca i64, align 8, !dbg !100
  store i64 %2, ptr %receiver_type, align 8, !dbg !100
  %call1 = load i64, ptr %call, align 8, !dbg !100, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !100
  %args = load i64, ptr %field, align 8, !dbg !100
  %call2 = call i64 @List.len(i64 %args), !dbg !100
  %ne = icmp ne i64 %call2, 1, !dbg !100
  %ne.i64 = zext i1 %ne to i64, !dbg !100
  %cond = trunc i64 %ne.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !100, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !100
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !100
  %lp_pos = load i64, ptr %field6, align 8, !dbg !100
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !100
  ret i64 11, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %receiver_type8 = load i64, ptr %receiver_type, align 8, !dbg !109, !tbaa !9
  %call9 = call i64 @unwrap_secret_inner(i64 %receiver_type8), !dbg !109
  %receiver_inner = alloca i64, align 8, !dbg !109
  store i64 %call9, ptr %receiver_inner, align 8, !dbg !109
    #dbg_declare(ptr %receiver_inner, !103, !DIExpression(), !110)
  %match.res = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res, align 8, !dbg !109
  %tag = and i64 %call9, 255, !dbg !109
  %match.cmp = icmp eq i64 %tag, 11, !dbg !109
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !109

match.end:                                        ; preds = %match.arm16
  %match.val = load i64, ptr %match.res, align 8, !dbg !111
  %self17 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %call18 = load i64, ptr %call, align 8, !dbg !112, !tbaa !9
  %s.ptr19 = inttoptr i64 %call18 to ptr, !dbg !112
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !112
  %args21 = load i64, ptr %field20, align 8, !dbg !112
  %idx = call i64 @List.__index(i64 %args21, i64 0), !dbg !112
  %call22 = call i64 @Checker.check_expr(i64 %self17, i64 %idx), !dbg !112
  %arg_type = alloca i64, align 8, !dbg !112
  store i64 %call22, ptr %arg_type, align 8, !dbg !112
    #dbg_declare(ptr %arg_type, !104, !DIExpression(), !113)
  %call23 = call i64 @is_secret_type(i64 %call22), !dbg !112
  %not.cmp = icmp eq i64 %call23, 0, !dbg !112
  %not = zext i1 %not.cmp to i64, !dbg !112
  %cond24 = trunc i64 %not to i1, !dbg !112
  br i1 %cond24, label %then25, label %else26, !dbg !112

match.arm:                                        ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %call11 = load i64, ptr %call, align 8, !dbg !109, !tbaa !9
  %s.ptr12 = inttoptr i64 %call11 to ptr, !dbg !109
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !109
  %lp_pos14 = load i64, ptr %field13, align 8, !dbg !109
  %call15 = call i64 @Checker.error(i64 %self10, i64 %lp_pos14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !109
  ret i64 11, !dbg !111

match.next:                                       ; preds = %merge
  br label %match.arm16, !dbg !111

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !111

then25:                                           ; preds = %match.end
  %self28 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %call29 = load i64, ptr %call, align 8, !dbg !112, !tbaa !9
  %s.ptr30 = inttoptr i64 %call29 to ptr, !dbg !112
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !112
  %lp_pos32 = load i64, ptr %field31, align 8, !dbg !112
  %call33 = call i64 @Checker.error(i64 %self28, i64 %lp_pos32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !112
  ret i64 11, !dbg !114

else26:                                           ; preds = %match.end
  br label %merge27, !dbg !114

merge27:                                          ; preds = %else26
  %call34 = call i64 @unwrap_secret_inner(i64 %call22), !dbg !115
  %arg_inner = alloca i64, align 8, !dbg !115
  store i64 %call34, ptr %arg_inner, align 8, !dbg !115
    #dbg_declare(ptr %arg_inner, !105, !DIExpression(), !116)
  %call35 = call i64 @types_equal(i64 %call9, i64 %call34), !dbg !115
  %not.cmp36 = icmp eq i64 %call35, 0, !dbg !115
  %not37 = zext i1 %not.cmp36 to i64, !dbg !115
  %cond38 = trunc i64 %not37 to i1, !dbg !115
  br i1 %cond38, label %then39, label %else40, !dbg !115

then39:                                           ; preds = %merge27
  %receiver_type42 = load i64, ptr %receiver_type, align 8, !dbg !117, !tbaa !9
  %call43 = call i64 @type_name(i64 %receiver_type42), !dbg !117
  %rname = alloca i64, align 8, !dbg !117
  store i64 %call43, ptr %rname, align 8, !dbg !117
    #dbg_declare(ptr %rname, !106, !DIExpression(), !118)
  %call44 = call i64 @type_name(i64 %call22), !dbg !119
  %aname = alloca i64, align 8, !dbg !119
  store i64 %call44, ptr %aname, align 8, !dbg !119
    #dbg_declare(ptr %aname, !107, !DIExpression(), !120)
  %self45 = load i64, ptr %self, align 8, !dbg !119, !tbaa !9
  %call46 = load i64, ptr %call, align 8, !dbg !119, !tbaa !9
  %s.ptr47 = inttoptr i64 %call46 to ptr, !dbg !119
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !119
  %lp_pos49 = load i64, ptr %field48, align 8, !dbg !119
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call43), !dbg !119
  %concat50 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !119
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 %call44), !dbg !119
  %call52 = call i64 @Checker.error(i64 %self45, i64 %lp_pos49, i64 %concat51), !dbg !119
  ret i64 11, !dbg !121

else40:                                           ; preds = %merge27
  br label %merge41, !dbg !121

merge41:                                          ; preds = %else40
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !122, !tbaa !9
  ret i64 %TYPE_BOOL, !dbg !122
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @Checker.check_expr(i64, i64)

declare i64 @types_equal(i64, i64)

declare i64 @type_name(i64)

define i64 @Checker.check_secret_forbidden_ops(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !123 {
entry:
  %self = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %self, align 8, !dbg !122
  %pos = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %pos, align 8, !dbg !122
  %t = alloca i64, align 8, !dbg !122
  store i64 %2, ptr %t, align 8, !dbg !122
  %context = alloca i64, align 8, !dbg !122
  store i64 %3, ptr %context, align 8, !dbg !122
  %t1 = load i64, ptr %t, align 8, !dbg !122, !tbaa !9
  %call = call i64 @is_secret_type(i64 %t1), !dbg !122
  %not.cmp = icmp eq i64 %call, 0, !dbg !122
  %not = zext i1 %not.cmp to i64, !dbg !122
  %cond = trunc i64 %not to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i64 0, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %t2 = load i64, ptr %t, align 8, !dbg !127, !tbaa !9
  %call3 = call i64 @type_name(i64 %t2), !dbg !127
  %tname = alloca i64, align 8, !dbg !127
  store i64 %call3, ptr %tname, align 8, !dbg !127
    #dbg_declare(ptr %tname, !125, !DIExpression(), !128)
  %context4 = load i64, ptr %context, align 8, !dbg !127, !tbaa !9
  %call5 = call i64 @str_eq(i64 %context4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !127
  %cond6 = trunc i64 %call5 to i1, !dbg !127
  br i1 %cond6, label %then7, label %else8, !dbg !127

then7:                                            ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %pos11 = load i64, ptr %pos, align 8, !dbg !127, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !127
  %call12 = call i64 @Checker.error(i64 %self10, i64 %pos11, i64 %concat), !dbg !127
  ret i64 0, !dbg !129

else8:                                            ; preds = %merge
  br label %merge9, !dbg !129

merge9:                                           ; preds = %else8
  %context13 = load i64, ptr %context, align 8, !dbg !129, !tbaa !9
  %call14 = call i64 @str_eq(i64 %context13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !129
  %cond15 = trunc i64 %call14 to i1, !dbg !129
  br i1 %cond15, label %then16, label %else17, !dbg !129

then16:                                           ; preds = %merge9
  %self19 = load i64, ptr %self, align 8, !dbg !129, !tbaa !9
  %pos20 = load i64, ptr %pos, align 8, !dbg !129, !tbaa !9
  %concat21 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !129
  %call22 = call i64 @Checker.error(i64 %self19, i64 %pos20, i64 %concat21), !dbg !129
  ret i64 0, !dbg !130

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !130

merge18:                                          ; preds = %else17
  %context23 = load i64, ptr %context, align 8, !dbg !130, !tbaa !9
  %call24 = call i64 @str_eq(i64 %context23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !130
  %cond25 = trunc i64 %call24 to i1, !dbg !130
  br i1 %cond25, label %then26, label %else27, !dbg !130

then26:                                           ; preds = %merge18
  %self29 = load i64, ptr %self, align 8, !dbg !130, !tbaa !9
  %pos30 = load i64, ptr %pos, align 8, !dbg !130, !tbaa !9
  %concat31 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !130
  %call32 = call i64 @Checker.error(i64 %self29, i64 %pos30, i64 %concat31), !dbg !130
  ret i64 0, !dbg !131

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !131

merge28:                                          ; preds = %else27
  %context33 = load i64, ptr %context, align 8, !dbg !131, !tbaa !9
  %call34 = call i64 @str_eq(i64 %context33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !131
  %cond35 = trunc i64 %call34 to i1, !dbg !131
  br i1 %cond35, label %then36, label %else37, !dbg !131

then36:                                           ; preds = %merge28
  %self39 = load i64, ptr %self, align 8, !dbg !131, !tbaa !9
  %pos40 = load i64, ptr %pos, align 8, !dbg !131, !tbaa !9
  %concat41 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !131
  %call42 = call i64 @Checker.error(i64 %self39, i64 %pos40, i64 %concat41), !dbg !131
  ret i64 0, !dbg !132

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !132

merge38:                                          ; preds = %else37
  %context43 = load i64, ptr %context, align 8, !dbg !132, !tbaa !9
  %call44 = call i64 @str_eq(i64 %context43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !132
  %cond45 = trunc i64 %call44 to i1, !dbg !132
  br i1 %cond45, label %then46, label %else47, !dbg !132

then46:                                           ; preds = %merge38
  %self49 = load i64, ptr %self, align 8, !dbg !132, !tbaa !9
  %pos50 = load i64, ptr %pos, align 8, !dbg !132, !tbaa !9
  %concat51 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !132
  %call52 = call i64 @Checker.error(i64 %self49, i64 %pos50, i64 %concat51), !dbg !132
  ret i64 0, !dbg !133

else47:                                           ; preds = %merge38
  br label %merge48, !dbg !133

merge48:                                          ; preds = %else47
  %context53 = load i64, ptr %context, align 8, !dbg !133, !tbaa !9
  %call54 = call i64 @str_eq(i64 %context53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !133
  %cond55 = trunc i64 %call54 to i1, !dbg !133
  br i1 %cond55, label %then56, label %else57, !dbg !133

then56:                                           ; preds = %merge48
  %self59 = load i64, ptr %self, align 8, !dbg !133, !tbaa !9
  %pos60 = load i64, ptr %pos, align 8, !dbg !133, !tbaa !9
  %concat61 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !133
  %call62 = call i64 @Checker.error(i64 %self59, i64 %pos60, i64 %concat61), !dbg !133
  ret i64 0, !dbg !134

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !134

merge58:                                          ; preds = %else57
  %context63 = load i64, ptr %context, align 8, !dbg !134, !tbaa !9
  %call64 = call i64 @str_eq(i64 %context63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !134
  %cond65 = trunc i64 %call64 to i1, !dbg !134
  br i1 %cond65, label %then66, label %else67, !dbg !134

then66:                                           ; preds = %merge58
  %self69 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %pos70 = load i64, ptr %pos, align 8, !dbg !134, !tbaa !9
  %concat71 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !134
  %call72 = call i64 @Checker.error(i64 %self69, i64 %pos70, i64 %concat71), !dbg !134
  ret i64 0, !dbg !135

else67:                                           ; preds = %merge58
  br label %merge68, !dbg !135

merge68:                                          ; preds = %else67
  %self73 = load i64, ptr %self, align 8, !dbg !135, !tbaa !9
  %pos74 = load i64, ptr %pos, align 8, !dbg !135, !tbaa !9
  %concat75 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !135
  %call76 = call i64 @Checker.error(i64 %self73, i64 %pos74, i64 %concat75), !dbg !135
  ret i64 %call76, !dbg !135
}

define i64 @Checker.define_symbol(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !136 {
entry:
  %self = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %self, align 8, !dbg !135
  %name = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %name, align 8, !dbg !135
  %t = alloca i64, align 8, !dbg !135
  store i64 %2, ptr %t, align 8, !dbg !135
  %mutable = alloca i64, align 8, !dbg !135
  store i64 %3, ptr %mutable, align 8, !dbg !135
  %self1 = load i64, ptr %self, align 8, !dbg !135, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !135
  %scope = load i64, ptr %field, align 8, !dbg !135
  %name2 = load i64, ptr %name, align 8, !dbg !135, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !135
  %name3 = load i64, ptr %name, align 8, !dbg !135, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !135
  store i64 %name3, ptr %field4, align 8, !dbg !135
  %t5 = load i64, ptr %t, align 8, !dbg !135, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !135
  store i64 %t5, ptr %field6, align 8, !dbg !135
  %mutable7 = load i64, ptr %mutable, align 8, !dbg !135, !tbaa !9
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !135
  store i64 %mutable7, ptr %field8, align 8, !dbg !135
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !135
  %call = call i64 @Scope.define(i64 %scope, i64 %name2, i64 %struct.i64), !dbg !135
  ret i64 %call, !dbg !135
}

declare i64 @Scope.define(i64, i64, i64)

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
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 27, scope: !2)
!14 = !DILocation(line: 29, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "is_secret_type", linkageName: "is_secret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 46, column: 13, scope: !15)
!17 = !DILocation(line: 40, column: 13, scope: !15)
!18 = !DILocation(line: 43, column: 13, scope: !15)
!19 = distinct !DISubprogram(name: "unwrap_secret_inner", linkageName: "unwrap_secret_inner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 67, column: 13, scope: !19)
!21 = !DILocation(line: 61, column: 13, scope: !19)
!22 = !DILocation(line: 58, column: 21, scope: !19)
!23 = !DILocation(line: 64, column: 13, scope: !19)
!24 = distinct !DISubprogram(name: "Checker.register_secret_type", linkageName: "Checker.register_secret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34}
!26 = !DILocalVariable(name: "tparams", scope: !24, file: !1, line: 81, type: !7)
!27 = !DILocalVariable(name: "secret_base", scope: !24, file: !1, line: 83, type: !7)
!28 = !DILocalVariable(name: "new_params", scope: !24, file: !1, line: 91, type: !7)
!29 = !DILocalVariable(name: "new_tparams", scope: !24, file: !1, line: 96, type: !7)
!30 = !DILocalVariable(name: "new_ret_args", scope: !24, file: !1, line: 98, type: !7)
!31 = !DILocalVariable(name: "expose_params", scope: !24, file: !1, line: 115, type: !7)
!32 = !DILocalVariable(name: "expose_tparams", scope: !24, file: !1, line: 120, type: !7)
!33 = !DILocalVariable(name: "eq_params", scope: !24, file: !1, line: 144, type: !7)
!34 = !DILocalVariable(name: "eq_tparams", scope: !24, file: !1, line: 149, type: !7)
!35 = !DILocation(line: 81, column: 9, scope: !24)
!36 = !DILocation(line: 81, scope: !24)
!37 = !DILocation(line: 83, column: 9, scope: !24)
!38 = !DILocation(line: 83, scope: !24)
!39 = !DILocation(line: 91, column: 9, scope: !24)
!40 = !DILocation(line: 91, scope: !24)
!41 = !DILocation(line: 96, column: 9, scope: !24)
!42 = !DILocation(line: 96, scope: !24)
!43 = !DILocation(line: 98, column: 9, scope: !24)
!44 = !DILocation(line: 98, scope: !24)
!45 = !DILocation(line: 115, column: 9, scope: !24)
!46 = !DILocation(line: 115, scope: !24)
!47 = !DILocation(line: 120, column: 9, scope: !24)
!48 = !DILocation(line: 120, scope: !24)
!49 = !DILocation(line: 144, column: 9, scope: !24)
!50 = !DILocation(line: 144, scope: !24)
!51 = !DILocation(line: 149, column: 9, scope: !24)
!52 = !DILocation(line: 149, scope: !24)
!53 = distinct !DISubprogram(name: "Checker.check_secret_method_call", linkageName: "Checker.check_secret_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 173, column: 13, scope: !53)
!55 = !DILocation(line: 176, column: 13, scope: !53)
!56 = !DILocation(line: 179, column: 13, scope: !53)
!57 = !DILocation(line: 182, column: 13, scope: !53)
!58 = !DILocation(line: 186, column: 9, scope: !53)
!59 = distinct !DISubprogram(name: "Checker.check_secret_new", linkageName: "Checker.check_secret_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "arg_type", scope: !59, file: !1, line: 199, type: !7)
!62 = !DILocation(line: 197, column: 13, scope: !59)
!63 = !DILocation(line: 199, column: 9, scope: !59)
!64 = !DILocation(line: 199, scope: !59)
!65 = !DILocation(line: 201, column: 29, scope: !59)
!66 = !DILocation(line: 206, column: 13, scope: !59)
!67 = !DILocation(line: 208, column: 9, scope: !59)
!68 = distinct !DISubprogram(name: "Checker.check_secret_expose", linkageName: "Checker.check_secret_expose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76}
!70 = !DILocalVariable(name: "inner", scope: !68, file: !1, line: 217, type: !7)
!71 = !DILocalVariable(name: "arg_type", scope: !68, file: !1, line: 225, type: !7)
!72 = !DILocalVariable(name: "param", scope: !68, file: !1, line: 233, type: !7)
!73 = !DILocalVariable(name: "ref_inner", scope: !68, file: !1, line: 234, type: !7)
!74 = !DILocalVariable(name: "expected", scope: !68, file: !1, line: 237, type: !7)
!75 = !DILocalVariable(name: "got", scope: !68, file: !1, line: 238, type: !7)
!76 = !DILocalVariable(name: "msg", scope: !68, file: !1, line: 239, type: !7)
!77 = !DILocation(line: 215, column: 13, scope: !68)
!78 = !DILocation(line: 217, column: 9, scope: !68)
!79 = !DILocation(line: 217, scope: !68)
!80 = !DILocation(line: 221, column: 17, scope: !68)
!81 = !DILocation(line: 225, column: 9, scope: !68)
!82 = !DILocation(line: 225, scope: !68)
!83 = !DILocation(line: 248, column: 17, scope: !68)
!84 = !DILocation(line: 244, column: 17, scope: !68)
!85 = !DILocation(line: 230, column: 21, scope: !68)
!86 = !DILocation(line: 233, column: 17, scope: !68)
!87 = !DILocation(line: 233, scope: !68)
!88 = !DILocation(line: 234, column: 17, scope: !68)
!89 = !DILocation(line: 234, scope: !68)
!90 = !DILocation(line: 241, column: 25, scope: !68)
!91 = !DILocation(line: 237, column: 25, scope: !68)
!92 = !DILocation(line: 237, scope: !68)
!93 = !DILocation(line: 238, column: 25, scope: !68)
!94 = !DILocation(line: 238, scope: !68)
!95 = !DILocation(line: 239, column: 25, scope: !68)
!96 = !DILocation(line: 239, scope: !68)
!97 = distinct !DISubprogram(name: "Checker.check_secret_redacted", linkageName: "Checker.check_secret_redacted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 257, column: 13, scope: !97)
!99 = !DILocation(line: 261, column: 13, scope: !97)
!100 = !DILocation(line: 263, column: 9, scope: !97)
!101 = distinct !DISubprogram(name: "Checker.check_secret_secure_eq", linkageName: "Checker.check_secret_secure_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107}
!103 = !DILocalVariable(name: "receiver_inner", scope: !101, file: !1, line: 272, type: !7)
!104 = !DILocalVariable(name: "arg_type", scope: !101, file: !1, line: 280, type: !7)
!105 = !DILocalVariable(name: "arg_inner", scope: !101, file: !1, line: 285, type: !7)
!106 = !DILocalVariable(name: "rname", scope: !101, file: !1, line: 287, type: !7)
!107 = !DILocalVariable(name: "aname", scope: !101, file: !1, line: 288, type: !7)
!108 = !DILocation(line: 270, column: 13, scope: !101)
!109 = !DILocation(line: 272, column: 9, scope: !101)
!110 = !DILocation(line: 272, scope: !101)
!111 = !DILocation(line: 276, column: 17, scope: !101)
!112 = !DILocation(line: 280, column: 9, scope: !101)
!113 = !DILocation(line: 280, scope: !101)
!114 = !DILocation(line: 283, column: 13, scope: !101)
!115 = !DILocation(line: 285, column: 9, scope: !101)
!116 = !DILocation(line: 285, scope: !101)
!117 = !DILocation(line: 287, column: 13, scope: !101)
!118 = !DILocation(line: 287, scope: !101)
!119 = !DILocation(line: 288, column: 13, scope: !101)
!120 = !DILocation(line: 288, scope: !101)
!121 = !DILocation(line: 290, column: 13, scope: !101)
!122 = !DILocation(line: 292, column: 9, scope: !101)
!123 = distinct !DISubprogram(name: "Checker.check_secret_forbidden_ops", linkageName: "Checker.check_secret_forbidden_ops", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "tname", scope: !123, file: !1, line: 310, type: !7)
!126 = !DILocation(line: 308, column: 13, scope: !123)
!127 = !DILocation(line: 310, column: 9, scope: !123)
!128 = !DILocation(line: 310, scope: !123)
!129 = !DILocation(line: 314, column: 13, scope: !123)
!130 = !DILocation(line: 318, column: 13, scope: !123)
!131 = !DILocation(line: 322, column: 13, scope: !123)
!132 = !DILocation(line: 326, column: 13, scope: !123)
!133 = !DILocation(line: 330, column: 13, scope: !123)
!134 = !DILocation(line: 334, column: 13, scope: !123)
!135 = !DILocation(line: 338, column: 13, scope: !123)
!136 = distinct !DISubprogram(name: "Checker.define_symbol", linkageName: "Checker.define_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)

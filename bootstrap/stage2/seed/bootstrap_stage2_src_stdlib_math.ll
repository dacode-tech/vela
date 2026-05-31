; ModuleID = 'bootstrap/stage2/src/stdlib/math.vl'
source_filename = "bootstrap/stage2/src/stdlib/math.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @println(i64)

define i64 @MathStats.__field_get_operations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %operations = load i64, ptr %f.ptr, align 8
  ret i64 %operations
}

define i64 @MathStats.__field_set_operations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MathStats.__field_get_overflow_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %overflow_count = load i64, ptr %f.ptr, align 8
  ret i64 %overflow_count
}

define i64 @MathStats.__field_set_overflow_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @Range.__field_set_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %end_val = load i64, ptr %f.ptr, align 8
  ret i64 %end_val
}

define i64 @Range.__field_set_end_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_step(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %step = load i64, ptr %f.ptr, align 8
  ret i64 %step
}

define i64 @Range.__field_set_step(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @math_abs(i64 %0) !dbg !2 {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 8
  %x1 = load i64, ptr %x, align 8, !tbaa !5
  %eq = icmp eq i64 %x1, -9223372036854775808
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 9223372036854775807, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !9, !tbaa !5
  %lt = icmp slt i64 %x2, 0, !dbg !9
  %lt.i64 = zext i1 %lt to i64, !dbg !9
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !9
  br i1 %cond3, label %then4, label %else5, !dbg !9

then4:                                            ; preds = %merge
  %x7 = load i64, ptr %x, align 8, !dbg !10, !tbaa !5
  %sub = sub i64 0, %x7, !dbg !10
  ret i64 %sub, !dbg !10

else5:                                            ; preds = %merge
  br label %merge6, !dbg !10

merge6:                                           ; preds = %else5
  %x8 = load i64, ptr %x, align 8, !dbg !11, !tbaa !5
  ret i64 %x8, !dbg !11
}

define i64 @math_min(i64 %0, i64 %1) !dbg !12 {
entry:
  %a = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %a, align 8, !dbg !11
  %b = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %b, align 8, !dbg !11
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !5
  %lt = icmp slt i64 %a1, %b2, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !13, !tbaa !5
  ret i64 %a3, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  ret i64 %b4, !dbg !14
}

define i64 @math_max(i64 %0, i64 %1) !dbg !15 {
entry:
  %a = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %a, align 8, !dbg !14
  %b = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %b, align 8, !dbg !14
  %a1 = load i64, ptr %a, align 8, !dbg !14, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  %gt = icmp sgt i64 %a1, %b2, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !16, !tbaa !5
  ret i64 %a3, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !17, !tbaa !5
  ret i64 %b4, !dbg !17
}

define i64 @math_clamp(i64 %0, i64 %1, i64 %2) !dbg !18 {
entry:
  %val = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %val, align 8, !dbg !17
  %lo = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %lo, align 8, !dbg !17
  %hi = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %hi, align 8, !dbg !17
  %val1 = load i64, ptr %val, align 8, !dbg !17, !tbaa !5
  %lo2 = load i64, ptr %lo, align 8, !dbg !17, !tbaa !5
  %lt = icmp slt i64 %val1, %lo2, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %lo3 = load i64, ptr %lo, align 8, !dbg !19, !tbaa !5
  ret i64 %lo3, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %val4 = load i64, ptr %val, align 8, !dbg !19, !tbaa !5
  %hi5 = load i64, ptr %hi, align 8, !dbg !19, !tbaa !5
  %gt = icmp sgt i64 %val4, %hi5, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond6, label %then7, label %else8, !dbg !19

then7:                                            ; preds = %merge
  %hi10 = load i64, ptr %hi, align 8, !dbg !20, !tbaa !5
  ret i64 %hi10, !dbg !20

else8:                                            ; preds = %merge
  br label %merge9, !dbg !20

merge9:                                           ; preds = %else8
  %val11 = load i64, ptr %val, align 8, !dbg !21, !tbaa !5
  ret i64 %val11, !dbg !21
}

define i64 @math_pow(i64 %0, i64 %1) !dbg !22 {
entry:
  %base = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %base, align 8, !dbg !21
  %exp = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %exp, align 8, !dbg !21
  %exp1 = load i64, ptr %exp, align 8, !dbg !21, !tbaa !5
  %lt = icmp slt i64 %exp1, 0, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %exp2 = load i64, ptr %exp, align 8, !dbg !26, !tbaa !5
  %eq = icmp eq i64 %exp2, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond3, label %then4, label %else5, !dbg !26

then4:                                            ; preds = %merge
  ret i64 1, !dbg !27

else5:                                            ; preds = %merge
  br label %merge6, !dbg !27

merge6:                                           ; preds = %else5
  %result = alloca i64, align 8, !dbg !28
  store i64 1, ptr %result, align 8, !dbg !28, !tbaa !5
    #dbg_declare(ptr %result, !24, !DIExpression(), !29)
  %exp7 = load i64, ptr %exp, align 8, !dbg !30, !tbaa !5
  %i = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i, align 8, !dbg !30
  br label %for.cond, !dbg !30

for.cond:                                         ; preds = %for.inc, %merge6
  %i8 = load i64, ptr %i, align 8, !dbg !30
  %cmp = icmp slt i64 %i8, %exp7, !dbg !30
  br i1 %cmp, label %for.body, label %for.end, !dbg !30

for.body:                                         ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !31, !tbaa !5
  %base10 = load i64, ptr %base, align 8, !dbg !31, !tbaa !5
  %mul = mul i64 %result9, %base10, !dbg !31
  store i64 %mul, ptr %result, align 8, !dbg !31, !tbaa !5
  br label %for.inc, !dbg !31

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !32, !tbaa !5
  ret i64 %result11, !dbg !32
}

define i64 @math_sqrt_int(i64 %0) !dbg !33 {
entry:
  %x = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %x, align 8, !dbg !32
  %x1 = load i64, ptr %x, align 8, !dbg !32, !tbaa !5
  %le = icmp sle i64 %x1, 0, !dbg !32
  %le.i64 = zext i1 %le to i64, !dbg !32
  %cond = trunc i64 %le.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i64 0, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !38, !tbaa !5
  %eq = icmp eq i64 %x2, 1, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond3, label %then4, label %else5, !dbg !38

then4:                                            ; preds = %merge
  ret i64 1, !dbg !39

else5:                                            ; preds = %merge
  br label %merge6, !dbg !39

merge6:                                           ; preds = %else5
  %lo = alloca i64, align 8, !dbg !40
  store i64 1, ptr %lo, align 8, !dbg !40, !tbaa !5
    #dbg_declare(ptr %lo, !35, !DIExpression(), !41)
  %hi = alloca i64, align 8, !dbg !42
  %x7 = load i64, ptr %x, align 8, !dbg !42, !tbaa !5
  store i64 %x7, ptr %hi, align 8, !dbg !42, !tbaa !5
    #dbg_declare(ptr %hi, !36, !DIExpression(), !43)
  %hi8 = load i64, ptr %hi, align 8, !dbg !42, !tbaa !5
  %gt = icmp sgt i64 %hi8, 3037000499, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond9, label %then10, label %else11, !dbg !42

then10:                                           ; preds = %merge6
  store i64 3037000499, ptr %hi, align 8, !dbg !44, !tbaa !5
  br label %merge12, !dbg !44

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !44

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ 3037000499, %then10 ], [ 0, %else11 ], !dbg !44
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge28, %merge12
  %lo13 = load i64, ptr %lo, align 8, !dbg !45, !tbaa !5
  %hi14 = load i64, ptr %hi, align 8, !dbg !45, !tbaa !5
  %le15 = icmp sle i64 %lo13, %hi14, !dbg !45
  %le.i6416 = zext i1 %le15 to i64, !dbg !45
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !45
  br i1 %cond17, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %lo18 = load i64, ptr %lo, align 8, !dbg !46, !tbaa !5
  %hi19 = load i64, ptr %hi, align 8, !dbg !46, !tbaa !5
  %lo20 = load i64, ptr %lo, align 8, !dbg !46, !tbaa !5
  %sub = sub i64 %hi19, %lo20, !dbg !46
  %div = sdiv i64 %sub, 2, !dbg !46
  %add = add i64 %lo18, %div, !dbg !46
  %mid = alloca i64, align 8, !dbg !46
  store i64 %add, ptr %mid, align 8, !dbg !46
    #dbg_declare(ptr %mid, !37, !DIExpression(), !47)
  %x21 = load i64, ptr %x, align 8, !dbg !46, !tbaa !5
  %div22 = sdiv i64 %x21, %add, !dbg !46
  %le23 = icmp sle i64 %add, %div22, !dbg !46
  %le.i6424 = zext i1 %le23 to i64, !dbg !46
  %cond25 = trunc i64 %le.i6424 to i1, !dbg !46
  br i1 %cond25, label %then26, label %else27, !dbg !46

while.end:                                        ; preds = %while.cond
  %hi32 = load i64, ptr %hi, align 8, !dbg !48, !tbaa !5
  ret i64 %hi32, !dbg !48

then26:                                           ; preds = %while.body
  %add29 = add i64 %add, 1, !dbg !49
  store i64 %add29, ptr %lo, align 8, !dbg !49, !tbaa !5
  br label %merge28, !dbg !49

else27:                                           ; preds = %while.body
  %sub30 = sub i64 %add, 1, !dbg !50
  store i64 %sub30, ptr %hi, align 8, !dbg !50, !tbaa !5
  br label %merge28, !dbg !50

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %add29, %then26 ], [ %sub30, %else27 ], !dbg !50
  br label %while.cond, !dbg !50
}

define i64 @math_gcd(i64 %0, i64 %1) !dbg !51 {
entry:
  %a = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %a, align 8, !dbg !48
  %b = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %b, align 8, !dbg !48
  %x = alloca i64, align 8, !dbg !56
  %a1 = load i64, ptr %a, align 8, !dbg !56, !tbaa !5
  %call = call i64 @math_abs(i64 %a1), !dbg !56
  store i64 %call, ptr %x, align 8, !dbg !56, !tbaa !5
    #dbg_declare(ptr %x, !53, !DIExpression(), !57)
  %y = alloca i64, align 8, !dbg !58
  %b2 = load i64, ptr %b, align 8, !dbg !58, !tbaa !5
  %call3 = call i64 @math_abs(i64 %b2), !dbg !58
  store i64 %call3, ptr %y, align 8, !dbg !58, !tbaa !5
    #dbg_declare(ptr %y, !54, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %while.body, %entry
  %y4 = load i64, ptr %y, align 8, !dbg !60, !tbaa !5
  %gt = icmp sgt i64 %y4, 0, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %y5 = load i64, ptr %y, align 8, !dbg !61, !tbaa !5
  %tmp = alloca i64, align 8, !dbg !61
  store i64 %y5, ptr %tmp, align 8, !dbg !61
    #dbg_declare(ptr %tmp, !55, !DIExpression(), !62)
  %x6 = load i64, ptr %x, align 8, !dbg !63, !tbaa !5
  %y7 = load i64, ptr %y, align 8, !dbg !63, !tbaa !5
  %rem = srem i64 %x6, %y7, !dbg !63
  store i64 %rem, ptr %y, align 8, !dbg !63, !tbaa !5
  store i64 %y5, ptr %x, align 8, !dbg !64, !tbaa !5
  br label %while.cond, !dbg !64

while.end:                                        ; preds = %while.cond
  %x8 = load i64, ptr %x, align 8, !dbg !65, !tbaa !5
  ret i64 %x8, !dbg !65
}

define i64 @math_lcm(i64 %0, i64 %1) !dbg !66 {
entry:
  %a = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %a, align 8, !dbg !65
  %b = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %b, align 8, !dbg !65
  %a1 = load i64, ptr %a, align 8, !dbg !65, !tbaa !5
  %eq = icmp eq i64 %a1, 0, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i64 0, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !67, !tbaa !5
  %eq3 = icmp eq i64 %b2, 0, !dbg !67
  %eq.i644 = zext i1 %eq3 to i64, !dbg !67
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !67
  br i1 %cond5, label %then6, label %else7, !dbg !67

then6:                                            ; preds = %merge
  ret i64 0, !dbg !68

else7:                                            ; preds = %merge
  br label %merge8, !dbg !68

merge8:                                           ; preds = %else7
  %a9 = load i64, ptr %a, align 8, !dbg !69, !tbaa !5
  %call = call i64 @math_abs(i64 %a9), !dbg !69
  %a10 = load i64, ptr %a, align 8, !dbg !69, !tbaa !5
  %b11 = load i64, ptr %b, align 8, !dbg !69, !tbaa !5
  %call12 = call i64 @math_gcd(i64 %a10, i64 %b11), !dbg !69
  %div = sdiv i64 %call, %call12, !dbg !69
  %b13 = load i64, ptr %b, align 8, !dbg !69, !tbaa !5
  %call14 = call i64 @math_abs(i64 %b13), !dbg !69
  %mul = mul i64 %div, %call14, !dbg !69
  ret i64 %mul, !dbg !69
}

define i64 @math_is_prime(i64 %0) !dbg !70 {
entry:
  %n = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %n, align 8, !dbg !69
  %n1 = load i64, ptr %n, align 8, !dbg !69, !tbaa !5
  %lt = icmp slt i64 %n1, 2, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 0, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !73, !tbaa !5
  %lt3 = icmp slt i64 %n2, 4, !dbg !73
  %lt.i644 = zext i1 %lt3 to i64, !dbg !73
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 1, !dbg !74

else7:                                            ; preds = %merge
  br label %merge8, !dbg !74

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !74, !tbaa !5
  %rem = srem i64 %n9, 2, !dbg !74
  %eq = icmp eq i64 %rem, 0, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond10, label %then11, label %else12, !dbg !74

then11:                                           ; preds = %merge8
  ret i64 0, !dbg !75

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !75

merge13:                                          ; preds = %else12
  %n14 = load i64, ptr %n, align 8, !dbg !75, !tbaa !5
  %rem15 = srem i64 %n14, 3, !dbg !75
  %eq16 = icmp eq i64 %rem15, 0, !dbg !75
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !75
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !75
  br i1 %cond18, label %then19, label %else20, !dbg !75

then19:                                           ; preds = %merge13
  ret i64 0, !dbg !76

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !76

merge21:                                          ; preds = %else20
  %i = alloca i64, align 8, !dbg !77
  store i64 5, ptr %i, align 8, !dbg !77, !tbaa !5
    #dbg_declare(ptr %i, !72, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge43, %merge21
  %i22 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %i23 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %mul = mul i64 %i22, %i23, !dbg !79
  %n24 = load i64, ptr %n, align 8, !dbg !79, !tbaa !5
  %le = icmp sle i64 %mul, %n24, !dbg !79
  %le.i64 = zext i1 %le to i64, !dbg !79
  %cond25 = trunc i64 %le.i64 to i1, !dbg !79
  br i1 %cond25, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %n26 = load i64, ptr %n, align 8, !dbg !79, !tbaa !5
  %i27 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %rem28 = srem i64 %n26, %i27, !dbg !79
  %eq29 = icmp eq i64 %rem28, 0, !dbg !79
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !79
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !79
  br i1 %cond31, label %then32, label %else33, !dbg !79

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !80

then32:                                           ; preds = %while.body
  ret i64 0, !dbg !81

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !81

merge34:                                          ; preds = %else33
  %n35 = load i64, ptr %n, align 8, !dbg !81, !tbaa !5
  %i36 = load i64, ptr %i, align 8, !dbg !81, !tbaa !5
  %add = add i64 %i36, 2, !dbg !81
  %rem37 = srem i64 %n35, %add, !dbg !81
  %eq38 = icmp eq i64 %rem37, 0, !dbg !81
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !81
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !81
  br i1 %cond40, label %then41, label %else42, !dbg !81

then41:                                           ; preds = %merge34
  ret i64 0, !dbg !82

else42:                                           ; preds = %merge34
  br label %merge43, !dbg !82

merge43:                                          ; preds = %else42
  %i44 = load i64, ptr %i, align 8, !dbg !83, !tbaa !5
  %add45 = add i64 %i44, 6, !dbg !83
  store i64 %add45, ptr %i, align 8, !dbg !83, !tbaa !5
  br label %while.cond, !dbg !83
}

define i64 @math_log2(i64 %0) !dbg !84 {
entry:
  %x = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %x, align 8, !dbg !80
  %x1 = load i64, ptr %x, align 8, !dbg !80, !tbaa !5
  %le = icmp sle i64 %x1, 0, !dbg !80
  %le.i64 = zext i1 %le to i64, !dbg !80
  %cond = trunc i64 %le.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i64 -1, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !89
  store i64 0, ptr %result, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %result, !86, !DIExpression(), !90)
  %val = alloca i64, align 8, !dbg !91
  %x2 = load i64, ptr %x, align 8, !dbg !91, !tbaa !5
  store i64 %x2, ptr %val, align 8, !dbg !91, !tbaa !5
    #dbg_declare(ptr %val, !87, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %while.body, %merge
  %val3 = load i64, ptr %val, align 8, !dbg !93, !tbaa !5
  %gt = icmp sgt i64 %val3, 1, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond4, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %val5 = load i64, ptr %val, align 8, !dbg !94, !tbaa !5
  %shr = ashr i64 %val5, 1, !dbg !94
  store i64 %shr, ptr %val, align 8, !dbg !94, !tbaa !5
  %result6 = load i64, ptr %result, align 8, !dbg !95, !tbaa !5
  %add = add i64 %result6, 1, !dbg !95
  store i64 %add, ptr %result, align 8, !dbg !95, !tbaa !5
  br label %while.cond, !dbg !95

while.end:                                        ; preds = %while.cond
  %result7 = load i64, ptr %result, align 8, !dbg !96, !tbaa !5
  ret i64 %result7, !dbg !96
}

define i64 @math_is_power_of_two(i64 %0) !dbg !97 {
entry:
  %x = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %x, align 8, !dbg !96
  %x1 = load i64, ptr %x, align 8, !dbg !96, !tbaa !5
  %le = icmp sle i64 %x1, 0, !dbg !96
  %le.i64 = zext i1 %le to i64, !dbg !96
  %cond = trunc i64 %le.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 0, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !99, !tbaa !5
  %x3 = load i64, ptr %x, align 8, !dbg !99, !tbaa !5
  %sub = sub i64 %x3, 1, !dbg !99
  %and = and i64 %x2, %sub, !dbg !99
  %eq = icmp eq i64 %and, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  ret i64 %eq.i64, !dbg !99
}

define i64 @math_next_power_of_two(i64 %0) !dbg !100 {
entry:
  %x = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %x, align 8, !dbg !99
  %x1 = load i64, ptr %x, align 8, !dbg !99, !tbaa !5
  %le = icmp sle i64 %x1, 1, !dbg !99
  %le.i64 = zext i1 %le to i64, !dbg !99
  %cond = trunc i64 %le.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i64 1, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !103, !tbaa !5
  %gt = icmp sgt i64 %x2, 4611686018427387904, !dbg !103
  %gt.i64 = zext i1 %gt to i64, !dbg !103
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !103
  br i1 %cond3, label %then4, label %else5, !dbg !103

then4:                                            ; preds = %merge
  ret i64 4611686018427387904, !dbg !104

else5:                                            ; preds = %merge
  br label %merge6, !dbg !104

merge6:                                           ; preds = %else5
  %v = alloca i64, align 8, !dbg !105
  %x7 = load i64, ptr %x, align 8, !dbg !105, !tbaa !5
  %sub = sub i64 %x7, 1, !dbg !105
  store i64 %sub, ptr %v, align 8, !dbg !105, !tbaa !5
    #dbg_declare(ptr %v, !102, !DIExpression(), !106)
  %v8 = load i64, ptr %v, align 8, !dbg !107, !tbaa !5
  %v9 = load i64, ptr %v, align 8, !dbg !107, !tbaa !5
  %shr = ashr i64 %v9, 1, !dbg !107
  %or = or i64 %v8, %shr, !dbg !107
  store i64 %or, ptr %v, align 8, !dbg !107, !tbaa !5
  %v10 = load i64, ptr %v, align 8, !dbg !108, !tbaa !5
  %v11 = load i64, ptr %v, align 8, !dbg !108, !tbaa !5
  %shr12 = ashr i64 %v11, 2, !dbg !108
  %or13 = or i64 %v10, %shr12, !dbg !108
  store i64 %or13, ptr %v, align 8, !dbg !108, !tbaa !5
  %v14 = load i64, ptr %v, align 8, !dbg !109, !tbaa !5
  %v15 = load i64, ptr %v, align 8, !dbg !109, !tbaa !5
  %shr16 = ashr i64 %v15, 4, !dbg !109
  %or17 = or i64 %v14, %shr16, !dbg !109
  store i64 %or17, ptr %v, align 8, !dbg !109, !tbaa !5
  %v18 = load i64, ptr %v, align 8, !dbg !110, !tbaa !5
  %v19 = load i64, ptr %v, align 8, !dbg !110, !tbaa !5
  %shr20 = ashr i64 %v19, 8, !dbg !110
  %or21 = or i64 %v18, %shr20, !dbg !110
  store i64 %or21, ptr %v, align 8, !dbg !110, !tbaa !5
  %v22 = load i64, ptr %v, align 8, !dbg !111, !tbaa !5
  %v23 = load i64, ptr %v, align 8, !dbg !111, !tbaa !5
  %shr24 = ashr i64 %v23, 16, !dbg !111
  %or25 = or i64 %v22, %shr24, !dbg !111
  store i64 %or25, ptr %v, align 8, !dbg !111, !tbaa !5
  %v26 = load i64, ptr %v, align 8, !dbg !112, !tbaa !5
  %v27 = load i64, ptr %v, align 8, !dbg !112, !tbaa !5
  %shr28 = ashr i64 %v27, 32, !dbg !112
  %or29 = or i64 %v26, %shr28, !dbg !112
  store i64 %or29, ptr %v, align 8, !dbg !112, !tbaa !5
  %v30 = load i64, ptr %v, align 8, !dbg !113, !tbaa !5
  %add = add i64 %v30, 1, !dbg !113
  ret i64 %add, !dbg !113
}

define i64 @math_count_bits(i64 %0) !dbg !114 {
entry:
  %x = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %x, align 8, !dbg !113
  %count = alloca i64, align 8, !dbg !118
  store i64 0, ptr %count, align 8, !dbg !118, !tbaa !5
    #dbg_declare(ptr %count, !116, !DIExpression(), !119)
  %val = alloca i64, align 8, !dbg !120
  %x1 = load i64, ptr %x, align 8, !dbg !120, !tbaa !5
  store i64 %x1, ptr %val, align 8, !dbg !120, !tbaa !5
    #dbg_declare(ptr %val, !117, !DIExpression(), !121)
  %val2 = load i64, ptr %val, align 8, !dbg !120, !tbaa !5
  %lt = icmp slt i64 %val2, 0, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %cond = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  store i64 1, ptr %count, align 8, !dbg !122, !tbaa !5
  %val3 = load i64, ptr %val, align 8, !dbg !123, !tbaa !5
  %and = and i64 %val3, 9223372036854775807, !dbg !123
  store i64 %and, ptr %val, align 8, !dbg !123, !tbaa !5
  br label %merge, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %and, %then ], [ 0, %else ], !dbg !123
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %while.body, %merge
  %val4 = load i64, ptr %val, align 8, !dbg !124, !tbaa !5
  %gt = icmp sgt i64 %val4, 0, !dbg !124
  %gt.i64 = zext i1 %gt to i64, !dbg !124
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !124
  br i1 %cond5, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !125, !tbaa !5
  %val7 = load i64, ptr %val, align 8, !dbg !125, !tbaa !5
  %and8 = and i64 %val7, 1, !dbg !125
  %add = add i64 %count6, %and8, !dbg !125
  store i64 %add, ptr %count, align 8, !dbg !125, !tbaa !5
  %val9 = load i64, ptr %val, align 8, !dbg !126, !tbaa !5
  %shr = ashr i64 %val9, 1, !dbg !126
  store i64 %shr, ptr %val, align 8, !dbg !126, !tbaa !5
  br label %while.cond, !dbg !126

while.end:                                        ; preds = %while.cond
  %count10 = load i64, ptr %count, align 8, !dbg !127, !tbaa !5
  ret i64 %count10, !dbg !127
}

define i64 @math_leading_zeros(i64 %0) !dbg !128 {
entry:
  %x = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %x, align 8, !dbg !127
  %x1 = load i64, ptr %x, align 8, !dbg !127, !tbaa !5
  %eq = icmp eq i64 %x1, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 64, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !132, !tbaa !5
  %lt = icmp slt i64 %x2, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond3, label %then4, label %else5, !dbg !132

then4:                                            ; preds = %merge
  ret i64 0, !dbg !133

else5:                                            ; preds = %merge
  br label %merge6, !dbg !133

merge6:                                           ; preds = %else5
  %bits = alloca i64, align 8, !dbg !134
  store i64 0, ptr %bits, align 8, !dbg !134, !tbaa !5
    #dbg_declare(ptr %bits, !130, !DIExpression(), !135)
  %val = alloca i64, align 8, !dbg !136
  %x7 = load i64, ptr %x, align 8, !dbg !136, !tbaa !5
  store i64 %x7, ptr %val, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %val, !131, !DIExpression(), !137)
  br label %while.cond, !dbg !138

while.cond:                                       ; preds = %while.body, %merge6
  %val8 = load i64, ptr %val, align 8, !dbg !138, !tbaa !5
  %gt = icmp sgt i64 %val8, 0, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond9, label %while.body, label %while.end, !dbg !138

while.body:                                       ; preds = %while.cond
  %val10 = load i64, ptr %val, align 8, !dbg !139, !tbaa !5
  %shr = ashr i64 %val10, 1, !dbg !139
  store i64 %shr, ptr %val, align 8, !dbg !139, !tbaa !5
  %bits11 = load i64, ptr %bits, align 8, !dbg !140, !tbaa !5
  %add = add i64 %bits11, 1, !dbg !140
  store i64 %add, ptr %bits, align 8, !dbg !140, !tbaa !5
  br label %while.cond, !dbg !140

while.end:                                        ; preds = %while.cond
  %bits12 = load i64, ptr %bits, align 8, !dbg !141, !tbaa !5
  %sub = sub i64 64, %bits12, !dbg !141
  ret i64 %sub, !dbg !141
}

define i64 @math_align_up(i64 %0, i64 %1) !dbg !142 {
entry:
  %val = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %val, align 8, !dbg !141
  %alignment = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %alignment, align 8, !dbg !141
  %alignment1 = load i64, ptr %alignment, align 8, !dbg !141, !tbaa !5
  %le = icmp sle i64 %alignment1, 0, !dbg !141
  %le.i64 = zext i1 %le to i64, !dbg !141
  %cond = trunc i64 %le.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !145, !tbaa !5
  ret i64 %val2, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  %alignment3 = load i64, ptr %alignment, align 8, !dbg !146, !tbaa !5
  %sub = sub i64 %alignment3, 1, !dbg !146
  %mask = alloca i64, align 8, !dbg !146
  store i64 %sub, ptr %mask, align 8, !dbg !146
    #dbg_declare(ptr %mask, !144, !DIExpression(), !147)
  %val4 = load i64, ptr %val, align 8, !dbg !148, !tbaa !5
  %add = add i64 %val4, %sub, !dbg !148
  %alignment5 = load i64, ptr %alignment, align 8, !dbg !148, !tbaa !5
  %sub6 = sub i64 0, %alignment5, !dbg !148
  %and = and i64 %add, %sub6, !dbg !148
  ret i64 %and, !dbg !148
}

define i64 @math_align_down(i64 %0, i64 %1) !dbg !149 {
entry:
  %val = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %val, align 8, !dbg !148
  %alignment = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %alignment, align 8, !dbg !148
  %alignment1 = load i64, ptr %alignment, align 8, !dbg !148, !tbaa !5
  %le = icmp sle i64 %alignment1, 0, !dbg !148
  %le.i64 = zext i1 %le to i64, !dbg !148
  %cond = trunc i64 %le.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !150, !tbaa !5
  ret i64 %val2, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %val3 = load i64, ptr %val, align 8, !dbg !151, !tbaa !5
  %alignment4 = load i64, ptr %alignment, align 8, !dbg !151, !tbaa !5
  %sub = sub i64 0, %alignment4, !dbg !151
  %and = and i64 %val3, %sub, !dbg !151
  ret i64 %and, !dbg !151
}

define i64 @math_range_create(i64 %0, i64 %1, i64 %2) !dbg !152 {
entry:
  %start = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %start, align 8, !dbg !151
  %end_val = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %end_val, align 8, !dbg !151
  %step = alloca i64, align 8, !dbg !151
  store i64 %2, ptr %step, align 8, !dbg !151
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %start1 = load i64, ptr %start, align 8, !dbg !153, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !153
  store i64 %start1, ptr %field, align 8, !dbg !153
  %end_val2 = load i64, ptr %end_val, align 8, !dbg !153, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !153
  store i64 %end_val2, ptr %field3, align 8, !dbg !153
  %step4 = load i64, ptr %step, align 8, !dbg !153, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !153
  store i64 %step4, ptr %field5, align 8, !dbg !153
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !153
  ret i64 %struct.i64, !dbg !153
}

declare noalias ptr @malloc(i32)

define i64 @math_range_contains(i64 %0, i64 %1) !dbg !154 {
entry:
  %r = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %r, align 8, !dbg !153
  %val = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %val, align 8, !dbg !153
  %r1 = load i64, ptr %r, align 8, !dbg !153, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !153
  %step = load i64, ptr %field, align 8, !dbg !153
  %gt = icmp sgt i64 %step, 0, !dbg !153
  %gt.i64 = zext i1 %gt to i64, !dbg !153
  %cond = trunc i64 %gt.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !153, !tbaa !5
  %r3 = load i64, ptr %r, align 8, !dbg !153, !tbaa !5
  %s.ptr4 = inttoptr i64 %r3 to ptr, !dbg !153
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !153
  %start = load i64, ptr %field5, align 8, !dbg !153
  %lt = icmp slt i64 %val2, %start, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond6, label %then7, label %else8, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %r27 = load i64, ptr %r, align 8, !dbg !157, !tbaa !5
  %s.ptr28 = inttoptr i64 %r27 to ptr, !dbg !157
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !157
  %step30 = load i64, ptr %field29, align 8, !dbg !157
  %lt31 = icmp slt i64 %step30, 0, !dbg !157
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !157
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !157
  br i1 %cond33, label %then34, label %else35, !dbg !157

then7:                                            ; preds = %then
  ret i64 0, !dbg !158

else8:                                            ; preds = %then
  br label %merge9, !dbg !158

merge9:                                           ; preds = %else8
  %val10 = load i64, ptr %val, align 8, !dbg !158, !tbaa !5
  %r11 = load i64, ptr %r, align 8, !dbg !158, !tbaa !5
  %s.ptr12 = inttoptr i64 %r11 to ptr, !dbg !158
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !158
  %end_val = load i64, ptr %field13, align 8, !dbg !158
  %ge = icmp sge i64 %val10, %end_val, !dbg !158
  %ge.i64 = zext i1 %ge to i64, !dbg !158
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !158
  br i1 %cond14, label %then15, label %else16, !dbg !158

then15:                                           ; preds = %merge9
  ret i64 0, !dbg !159

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !159

merge17:                                          ; preds = %else16
  %val18 = load i64, ptr %val, align 8, !dbg !157, !tbaa !5
  %r19 = load i64, ptr %r, align 8, !dbg !157, !tbaa !5
  %s.ptr20 = inttoptr i64 %r19 to ptr, !dbg !157
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !157
  %start22 = load i64, ptr %field21, align 8, !dbg !157
  %sub = sub i64 %val18, %start22, !dbg !157
  %r23 = load i64, ptr %r, align 8, !dbg !157, !tbaa !5
  %s.ptr24 = inttoptr i64 %r23 to ptr, !dbg !157
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !157
  %step26 = load i64, ptr %field25, align 8, !dbg !157
  %rem = srem i64 %sub, %step26, !dbg !157
  %eq = icmp eq i64 %rem, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  ret i64 %eq.i64, !dbg !157

then34:                                           ; preds = %merge
  %val37 = load i64, ptr %val, align 8, !dbg !157, !tbaa !5
  %r38 = load i64, ptr %r, align 8, !dbg !157, !tbaa !5
  %s.ptr39 = inttoptr i64 %r38 to ptr, !dbg !157
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !157
  %start41 = load i64, ptr %field40, align 8, !dbg !157
  %gt42 = icmp sgt i64 %val37, %start41, !dbg !157
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !157
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !157
  br i1 %cond44, label %then45, label %else46, !dbg !157

else35:                                           ; preds = %merge
  br label %merge36, !dbg !160

merge36:                                          ; preds = %else35
  ret i64 0, !dbg !161

then45:                                           ; preds = %then34
  ret i64 0, !dbg !162

else46:                                           ; preds = %then34
  br label %merge47, !dbg !162

merge47:                                          ; preds = %else46
  %val48 = load i64, ptr %val, align 8, !dbg !162, !tbaa !5
  %r49 = load i64, ptr %r, align 8, !dbg !162, !tbaa !5
  %s.ptr50 = inttoptr i64 %r49 to ptr, !dbg !162
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !162
  %end_val52 = load i64, ptr %field51, align 8, !dbg !162
  %le = icmp sle i64 %val48, %end_val52, !dbg !162
  %le.i64 = zext i1 %le to i64, !dbg !162
  %cond53 = trunc i64 %le.i64 to i1, !dbg !162
  br i1 %cond53, label %then54, label %else55, !dbg !162

then54:                                           ; preds = %merge47
  ret i64 0, !dbg !163

else55:                                           ; preds = %merge47
  br label %merge56, !dbg !163

merge56:                                          ; preds = %else55
  %r57 = load i64, ptr %r, align 8, !dbg !164, !tbaa !5
  %s.ptr58 = inttoptr i64 %r57 to ptr, !dbg !164
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !164
  %step60 = load i64, ptr %field59, align 8, !dbg !164
  %sub61 = sub i64 0, %step60, !dbg !164
  %neg_step = alloca i64, align 8, !dbg !164
  store i64 %sub61, ptr %neg_step, align 8, !dbg !164
    #dbg_declare(ptr %neg_step, !156, !DIExpression(), !165)
  %r62 = load i64, ptr %r, align 8, !dbg !160, !tbaa !5
  %s.ptr63 = inttoptr i64 %r62 to ptr, !dbg !160
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !160
  %start65 = load i64, ptr %field64, align 8, !dbg !160
  %val66 = load i64, ptr %val, align 8, !dbg !160, !tbaa !5
  %sub67 = sub i64 %start65, %val66, !dbg !160
  %rem68 = srem i64 %sub67, %sub61, !dbg !160
  %eq69 = icmp eq i64 %rem68, 0, !dbg !160
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !160
  ret i64 %eq.i6470, !dbg !160
}

define i64 @math_range_count(i64 %0) !dbg !166 {
entry:
  %r = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %r, align 8, !dbg !161
  %r1 = load i64, ptr %r, align 8, !dbg !161, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !161
  %step = load i64, ptr %field, align 8, !dbg !161
  %eq = icmp eq i64 %step, 0, !dbg !161
  %eq.i64 = zext i1 %eq to i64, !dbg !161
  %cond = trunc i64 %eq.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  ret i64 0, !dbg !169

else:                                             ; preds = %entry
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %r2 = load i64, ptr %r, align 8, !dbg !169, !tbaa !5
  %s.ptr3 = inttoptr i64 %r2 to ptr, !dbg !169
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !169
  %step5 = load i64, ptr %field4, align 8, !dbg !169
  %gt = icmp sgt i64 %step5, 0, !dbg !169
  %gt.i64 = zext i1 %gt to i64, !dbg !169
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !169
  br i1 %cond6, label %then7, label %else8, !dbg !169

then7:                                            ; preds = %merge
  %r10 = load i64, ptr %r, align 8, !dbg !169, !tbaa !5
  %s.ptr11 = inttoptr i64 %r10 to ptr, !dbg !169
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !169
  %end_val = load i64, ptr %field12, align 8, !dbg !169
  %r13 = load i64, ptr %r, align 8, !dbg !169, !tbaa !5
  %s.ptr14 = inttoptr i64 %r13 to ptr, !dbg !169
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !169
  %start = load i64, ptr %field15, align 8, !dbg !169
  %le = icmp sle i64 %end_val, %start, !dbg !169
  %le.i64 = zext i1 %le to i64, !dbg !169
  %cond16 = trunc i64 %le.i64 to i1, !dbg !169
  br i1 %cond16, label %then17, label %else18, !dbg !169

else8:                                            ; preds = %merge
  br label %merge9, !dbg !170

merge9:                                           ; preds = %else8
  %r37 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr38 = inttoptr i64 %r37 to ptr, !dbg !170
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !170
  %start40 = load i64, ptr %field39, align 8, !dbg !170
  %r41 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr42 = inttoptr i64 %r41 to ptr, !dbg !170
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !170
  %end_val44 = load i64, ptr %field43, align 8, !dbg !170
  %le45 = icmp sle i64 %start40, %end_val44, !dbg !170
  %le.i6446 = zext i1 %le45 to i64, !dbg !170
  %cond47 = trunc i64 %le.i6446 to i1, !dbg !170
  br i1 %cond47, label %then48, label %else49, !dbg !170

then17:                                           ; preds = %then7
  ret i64 0, !dbg !171

else18:                                           ; preds = %then7
  br label %merge19, !dbg !171

merge19:                                          ; preds = %else18
  %r20 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr21 = inttoptr i64 %r20 to ptr, !dbg !170
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !170
  %end_val23 = load i64, ptr %field22, align 8, !dbg !170
  %r24 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr25 = inttoptr i64 %r24 to ptr, !dbg !170
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !170
  %start27 = load i64, ptr %field26, align 8, !dbg !170
  %sub = sub i64 %end_val23, %start27, !dbg !170
  %r28 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr29 = inttoptr i64 %r28 to ptr, !dbg !170
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !170
  %step31 = load i64, ptr %field30, align 8, !dbg !170
  %add = add i64 %sub, %step31, !dbg !170
  %sub32 = sub i64 %add, 1, !dbg !170
  %r33 = load i64, ptr %r, align 8, !dbg !170, !tbaa !5
  %s.ptr34 = inttoptr i64 %r33 to ptr, !dbg !170
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !170
  %step36 = load i64, ptr %field35, align 8, !dbg !170
  %div = sdiv i64 %sub32, %step36, !dbg !170
  ret i64 %div, !dbg !170

then48:                                           ; preds = %merge9
  ret i64 0, !dbg !172

else49:                                           ; preds = %merge9
  br label %merge50, !dbg !172

merge50:                                          ; preds = %else49
  %r51 = load i64, ptr %r, align 8, !dbg !173, !tbaa !5
  %s.ptr52 = inttoptr i64 %r51 to ptr, !dbg !173
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !173
  %step54 = load i64, ptr %field53, align 8, !dbg !173
  %sub55 = sub i64 0, %step54, !dbg !173
  %neg_step = alloca i64, align 8, !dbg !173
  store i64 %sub55, ptr %neg_step, align 8, !dbg !173
    #dbg_declare(ptr %neg_step, !168, !DIExpression(), !174)
  %r56 = load i64, ptr %r, align 8, !dbg !175, !tbaa !5
  %s.ptr57 = inttoptr i64 %r56 to ptr, !dbg !175
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !175
  %start59 = load i64, ptr %field58, align 8, !dbg !175
  %r60 = load i64, ptr %r, align 8, !dbg !175, !tbaa !5
  %s.ptr61 = inttoptr i64 %r60 to ptr, !dbg !175
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 1, !dbg !175
  %end_val63 = load i64, ptr %field62, align 8, !dbg !175
  %sub64 = sub i64 %start59, %end_val63, !dbg !175
  %add65 = add i64 %sub64, %sub55, !dbg !175
  %sub66 = sub i64 %add65, 1, !dbg !175
  %div67 = sdiv i64 %sub66, %sub55, !dbg !175
  ret i64 %div67, !dbg !175
}

define i64 @math_saturating_add(i64 %0, i64 %1) !dbg !176 {
entry:
  %a = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %a, align 8, !dbg !175
  %b = alloca i64, align 8, !dbg !175
  store i64 %1, ptr %b, align 8, !dbg !175
  %max_val = alloca i64, align 8, !dbg !180
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !180
    #dbg_declare(ptr %max_val, !178, !DIExpression(), !181)
  %min_val = alloca i64, align 8, !dbg !182
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !182
    #dbg_declare(ptr %min_val, !179, !DIExpression(), !183)
  %b1 = load i64, ptr %b, align 8, !dbg !182, !tbaa !5
  %gt = icmp sgt i64 %b1, 0, !dbg !182
  %gt.i64 = zext i1 %gt to i64, !dbg !182
  %cond = trunc i64 %gt.i64 to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  %a2 = load i64, ptr %a, align 8, !dbg !182, !tbaa !5
  %b3 = load i64, ptr %b, align 8, !dbg !182, !tbaa !5
  %sub = sub i64 9223372036854775807, %b3, !dbg !182
  %gt4 = icmp sgt i64 %a2, %sub, !dbg !182
  %gt.i645 = zext i1 %gt4 to i64, !dbg !182
  %cond6 = trunc i64 %gt.i645 to i1, !dbg !182
  br i1 %cond6, label %then7, label %else8, !dbg !182

else:                                             ; preds = %entry
  %b10 = load i64, ptr %b, align 8, !dbg !184, !tbaa !5
  %lt = icmp slt i64 %b10, 0, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond11, label %then12, label %else13, !dbg !184

merge:                                            ; preds = %merge14, %merge9
  %ifval24 = phi i64 [ 0, %merge9 ], [ %ifval, %merge14 ], !dbg !185
  %a25 = load i64, ptr %a, align 8, !dbg !186, !tbaa !5
  %b26 = load i64, ptr %b, align 8, !dbg !186, !tbaa !5
  %add = add i64 %a25, %b26, !dbg !186
  ret i64 %add, !dbg !186

then7:                                            ; preds = %then
  ret i64 9223372036854775807, !dbg !184

else8:                                            ; preds = %then
  br label %merge9, !dbg !184

merge9:                                           ; preds = %else8
  br label %merge, !dbg !184

then12:                                           ; preds = %else
  %a15 = load i64, ptr %a, align 8, !dbg !184, !tbaa !5
  %b16 = load i64, ptr %b, align 8, !dbg !184, !tbaa !5
  %sub17 = sub i64 -9223372036854775808, %b16, !dbg !184
  %lt18 = icmp slt i64 %a15, %sub17, !dbg !184
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !184
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !184
  br i1 %cond20, label %then21, label %else22, !dbg !184

else13:                                           ; preds = %else
  br label %merge14, !dbg !185

merge14:                                          ; preds = %else13, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else13 ], !dbg !185
  br label %merge, !dbg !185

then21:                                           ; preds = %then12
  ret i64 -9223372036854775808, !dbg !185

else22:                                           ; preds = %then12
  br label %merge23, !dbg !185

merge23:                                          ; preds = %else22
  br label %merge14, !dbg !185
}

define i64 @math_saturating_sub(i64 %0, i64 %1) !dbg !187 {
entry:
  %a = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %a, align 8, !dbg !186
  %b = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %b, align 8, !dbg !186
  %max_val = alloca i64, align 8, !dbg !191
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !191
    #dbg_declare(ptr %max_val, !189, !DIExpression(), !192)
  %min_val = alloca i64, align 8, !dbg !193
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !193
    #dbg_declare(ptr %min_val, !190, !DIExpression(), !194)
  %b1 = load i64, ptr %b, align 8, !dbg !193, !tbaa !5
  %lt = icmp slt i64 %b1, 0, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %entry
  %a2 = load i64, ptr %a, align 8, !dbg !193, !tbaa !5
  %b3 = load i64, ptr %b, align 8, !dbg !193, !tbaa !5
  %add = add i64 9223372036854775807, %b3, !dbg !193
  %gt = icmp sgt i64 %a2, %add, !dbg !193
  %gt.i64 = zext i1 %gt to i64, !dbg !193
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !193
  br i1 %cond4, label %then5, label %else6, !dbg !193

else:                                             ; preds = %entry
  %b8 = load i64, ptr %b, align 8, !dbg !195, !tbaa !5
  %gt9 = icmp sgt i64 %b8, 0, !dbg !195
  %gt.i6410 = zext i1 %gt9 to i64, !dbg !195
  %cond11 = trunc i64 %gt.i6410 to i1, !dbg !195
  br i1 %cond11, label %then12, label %else13, !dbg !195

merge:                                            ; preds = %merge14, %merge7
  %ifval24 = phi i64 [ 0, %merge7 ], [ %ifval, %merge14 ], !dbg !196
  %a25 = load i64, ptr %a, align 8, !dbg !197, !tbaa !5
  %b26 = load i64, ptr %b, align 8, !dbg !197, !tbaa !5
  %sub = sub i64 %a25, %b26, !dbg !197
  ret i64 %sub, !dbg !197

then5:                                            ; preds = %then
  ret i64 9223372036854775807, !dbg !195

else6:                                            ; preds = %then
  br label %merge7, !dbg !195

merge7:                                           ; preds = %else6
  br label %merge, !dbg !195

then12:                                           ; preds = %else
  %a15 = load i64, ptr %a, align 8, !dbg !195, !tbaa !5
  %b16 = load i64, ptr %b, align 8, !dbg !195, !tbaa !5
  %add17 = add i64 -9223372036854775808, %b16, !dbg !195
  %lt18 = icmp slt i64 %a15, %add17, !dbg !195
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !195
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !195
  br i1 %cond20, label %then21, label %else22, !dbg !195

else13:                                           ; preds = %else
  br label %merge14, !dbg !196

merge14:                                          ; preds = %else13, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else13 ], !dbg !196
  br label %merge, !dbg !196

then21:                                           ; preds = %then12
  ret i64 -9223372036854775808, !dbg !196

else22:                                           ; preds = %then12
  br label %merge23, !dbg !196

merge23:                                          ; preds = %else22
  br label %merge14, !dbg !196
}

define i64 @math_saturating_mul(i64 %0, i64 %1) !dbg !198 {
entry:
  %a = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %a, align 8, !dbg !197
  %b = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %b, align 8, !dbg !197
  %a1 = load i64, ptr %a, align 8, !dbg !197, !tbaa !5
  %eq = icmp eq i64 %a1, 0, !dbg !197
  %eq.i64 = zext i1 %eq to i64, !dbg !197
  %cond = trunc i64 %eq.i64 to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

then:                                             ; preds = %entry
  ret i64 0, !dbg !202

else:                                             ; preds = %entry
  br label %merge, !dbg !202

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !202, !tbaa !5
  %eq3 = icmp eq i64 %b2, 0, !dbg !202
  %eq.i644 = zext i1 %eq3 to i64, !dbg !202
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !202
  br i1 %cond5, label %then6, label %else7, !dbg !202

then6:                                            ; preds = %merge
  ret i64 0, !dbg !203

else7:                                            ; preds = %merge
  br label %merge8, !dbg !203

merge8:                                           ; preds = %else7
  %max_val = alloca i64, align 8, !dbg !204
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !204
    #dbg_declare(ptr %max_val, !200, !DIExpression(), !205)
  %min_val = alloca i64, align 8, !dbg !206
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !206
    #dbg_declare(ptr %min_val, !201, !DIExpression(), !207)
  %a9 = load i64, ptr %a, align 8, !dbg !206, !tbaa !5
  %gt = icmp sgt i64 %a9, 0, !dbg !206
  %gt.i64 = zext i1 %gt to i64, !dbg !206
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !206
  br i1 %cond10, label %then11, label %else12, !dbg !206

then11:                                           ; preds = %merge8
  %b14 = load i64, ptr %b, align 8, !dbg !206, !tbaa !5
  %gt15 = icmp sgt i64 %b14, 0, !dbg !206
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !206
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !206
  br i1 %cond17, label %then18, label %else19, !dbg !206

else12:                                           ; preds = %merge8
  %b36 = load i64, ptr %b, align 8, !dbg !208, !tbaa !5
  %gt37 = icmp sgt i64 %b36, 0, !dbg !208
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !208
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !208
  br i1 %cond39, label %then40, label %else41, !dbg !208

merge13:                                          ; preds = %merge42, %merge20
  %ifval62 = phi i64 [ %ifval, %merge20 ], [ %ifval61, %merge42 ], !dbg !209
  %a63 = load i64, ptr %a, align 8, !dbg !210, !tbaa !5
  %b64 = load i64, ptr %b, align 8, !dbg !210, !tbaa !5
  %mul = mul i64 %a63, %b64, !dbg !210
  ret i64 %mul, !dbg !210

then18:                                           ; preds = %then11
  %a21 = load i64, ptr %a, align 8, !dbg !206, !tbaa !5
  %b22 = load i64, ptr %b, align 8, !dbg !206, !tbaa !5
  %div = sdiv i64 9223372036854775807, %b22, !dbg !206
  %gt23 = icmp sgt i64 %a21, %div, !dbg !206
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !206
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !206
  br i1 %cond25, label %then26, label %else27, !dbg !206

else19:                                           ; preds = %then11
  %b29 = load i64, ptr %b, align 8, !dbg !211, !tbaa !5
  %a30 = load i64, ptr %a, align 8, !dbg !211, !tbaa !5
  %div31 = sdiv i64 -9223372036854775808, %a30, !dbg !211
  %lt = icmp slt i64 %b29, %div31, !dbg !211
  %lt.i64 = zext i1 %lt to i64, !dbg !211
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !211
  br i1 %cond32, label %then33, label %else34, !dbg !211

merge20:                                          ; preds = %merge35, %merge28
  %ifval = phi i64 [ 0, %merge28 ], [ 0, %merge35 ], !dbg !208
  br label %merge13, !dbg !208

then26:                                           ; preds = %then18
  ret i64 9223372036854775807, !dbg !211

else27:                                           ; preds = %then18
  br label %merge28, !dbg !211

merge28:                                          ; preds = %else27
  br label %merge20, !dbg !211

then33:                                           ; preds = %else19
  ret i64 -9223372036854775808, !dbg !208

else34:                                           ; preds = %else19
  br label %merge35, !dbg !208

merge35:                                          ; preds = %else34
  br label %merge20, !dbg !208

then40:                                           ; preds = %else12
  %a43 = load i64, ptr %a, align 8, !dbg !208, !tbaa !5
  %b44 = load i64, ptr %b, align 8, !dbg !208, !tbaa !5
  %div45 = sdiv i64 -9223372036854775808, %b44, !dbg !208
  %lt46 = icmp slt i64 %a43, %div45, !dbg !208
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !208
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !208
  br i1 %cond48, label %then49, label %else50, !dbg !208

else41:                                           ; preds = %else12
  %a52 = load i64, ptr %a, align 8, !dbg !212, !tbaa !5
  %b53 = load i64, ptr %b, align 8, !dbg !212, !tbaa !5
  %div54 = sdiv i64 9223372036854775807, %b53, !dbg !212
  %lt55 = icmp slt i64 %a52, %div54, !dbg !212
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !212
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !212
  br i1 %cond57, label %then58, label %else59, !dbg !212

merge42:                                          ; preds = %merge60, %merge51
  %ifval61 = phi i64 [ 0, %merge51 ], [ 0, %merge60 ], !dbg !209
  br label %merge13, !dbg !209

then49:                                           ; preds = %then40
  ret i64 -9223372036854775808, !dbg !212

else50:                                           ; preds = %then40
  br label %merge51, !dbg !212

merge51:                                          ; preds = %else50
  br label %merge42, !dbg !212

then58:                                           ; preds = %else41
  ret i64 9223372036854775807, !dbg !209

else59:                                           ; preds = %else41
  br label %merge60, !dbg !209

merge60:                                          ; preds = %else59
  br label %merge42, !dbg !209
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/math.vl", directory: ".")
!2 = distinct !DISubprogram(name: "math_abs", linkageName: "math_abs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 27, column: 43, scope: !2)
!10 = !DILocation(line: 29, column: 9, scope: !2)
!11 = !DILocation(line: 31, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "math_min", linkageName: "math_min", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 35, column: 9, scope: !12)
!14 = !DILocation(line: 37, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "math_max", linkageName: "math_max", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 41, column: 9, scope: !15)
!17 = !DILocation(line: 43, column: 5, scope: !15)
!18 = distinct !DISubprogram(name: "math_clamp", linkageName: "math_clamp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 47, column: 9, scope: !18)
!20 = !DILocation(line: 50, column: 9, scope: !18)
!21 = !DILocation(line: 52, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "math_pow", linkageName: "math_pow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "result", scope: !22, file: !1, line: 65, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocation(line: 60, column: 9, scope: !22)
!27 = !DILocation(line: 63, column: 9, scope: !22)
!28 = !DILocation(line: 65, column: 5, scope: !22)
!29 = !DILocation(line: 65, scope: !22)
!30 = !DILocation(line: 66, column: 5, scope: !22)
!31 = !DILocation(line: 67, column: 16, scope: !22)
!32 = !DILocation(line: 69, column: 5, scope: !22)
!33 = distinct !DISubprogram(name: "math_sqrt_int", linkageName: "math_sqrt_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37}
!35 = !DILocalVariable(name: "lo", scope: !33, file: !1, line: 78, type: !25)
!36 = !DILocalVariable(name: "hi", scope: !33, file: !1, line: 79, type: !25)
!37 = !DILocalVariable(name: "mid", scope: !33, file: !1, line: 84, type: !25)
!38 = !DILocation(line: 73, column: 9, scope: !33)
!39 = !DILocation(line: 76, column: 9, scope: !33)
!40 = !DILocation(line: 78, column: 5, scope: !33)
!41 = !DILocation(line: 78, scope: !33)
!42 = !DILocation(line: 79, column: 5, scope: !33)
!43 = !DILocation(line: 79, scope: !33)
!44 = !DILocation(line: 81, column: 12, scope: !33)
!45 = !DILocation(line: 83, column: 5, scope: !33)
!46 = !DILocation(line: 84, column: 9, scope: !33)
!47 = !DILocation(line: 84, scope: !33)
!48 = !DILocation(line: 91, column: 5, scope: !33)
!49 = !DILocation(line: 86, column: 16, scope: !33)
!50 = !DILocation(line: 88, column: 16, scope: !33)
!51 = distinct !DISubprogram(name: "math_gcd", linkageName: "math_gcd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "x", scope: !51, file: !1, line: 98, type: !25)
!54 = !DILocalVariable(name: "y", scope: !51, file: !1, line: 99, type: !25)
!55 = !DILocalVariable(name: "tmp", scope: !51, file: !1, line: 101, type: !25)
!56 = !DILocation(line: 98, column: 5, scope: !51)
!57 = !DILocation(line: 98, scope: !51)
!58 = !DILocation(line: 99, column: 5, scope: !51)
!59 = !DILocation(line: 99, scope: !51)
!60 = !DILocation(line: 100, column: 5, scope: !51)
!61 = !DILocation(line: 101, column: 9, scope: !51)
!62 = !DILocation(line: 101, scope: !51)
!63 = !DILocation(line: 102, column: 11, scope: !51)
!64 = !DILocation(line: 103, column: 11, scope: !51)
!65 = !DILocation(line: 105, column: 5, scope: !51)
!66 = distinct !DISubprogram(name: "math_lcm", linkageName: "math_lcm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 109, column: 9, scope: !66)
!68 = !DILocation(line: 112, column: 9, scope: !66)
!69 = !DILocation(line: 114, column: 5, scope: !66)
!70 = distinct !DISubprogram(name: "math_is_prime", linkageName: "math_is_prime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "i", scope: !70, file: !1, line: 129, type: !25)
!73 = !DILocation(line: 118, column: 9, scope: !70)
!74 = !DILocation(line: 121, column: 9, scope: !70)
!75 = !DILocation(line: 124, column: 9, scope: !70)
!76 = !DILocation(line: 127, column: 9, scope: !70)
!77 = !DILocation(line: 129, column: 5, scope: !70)
!78 = !DILocation(line: 129, scope: !70)
!79 = !DILocation(line: 130, column: 5, scope: !70)
!80 = !DILocation(line: 139, column: 5, scope: !70)
!81 = !DILocation(line: 132, column: 13, scope: !70)
!82 = !DILocation(line: 135, column: 13, scope: !70)
!83 = !DILocation(line: 137, column: 11, scope: !70)
!84 = distinct !DISubprogram(name: "math_log2", linkageName: "math_log2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "result", scope: !84, file: !1, line: 149, type: !25)
!87 = !DILocalVariable(name: "val", scope: !84, file: !1, line: 150, type: !25)
!88 = !DILocation(line: 147, column: 9, scope: !84)
!89 = !DILocation(line: 149, column: 5, scope: !84)
!90 = !DILocation(line: 149, scope: !84)
!91 = !DILocation(line: 150, column: 5, scope: !84)
!92 = !DILocation(line: 150, scope: !84)
!93 = !DILocation(line: 151, column: 5, scope: !84)
!94 = !DILocation(line: 152, column: 13, scope: !84)
!95 = !DILocation(line: 153, column: 16, scope: !84)
!96 = !DILocation(line: 155, column: 5, scope: !84)
!97 = distinct !DISubprogram(name: "math_is_power_of_two", linkageName: "math_is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 159, column: 9, scope: !97)
!99 = !DILocation(line: 161, column: 5, scope: !97)
!100 = distinct !DISubprogram(name: "math_next_power_of_two", linkageName: "math_next_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "v", scope: !100, file: !1, line: 169, type: !25)
!103 = !DILocation(line: 165, column: 9, scope: !100)
!104 = !DILocation(line: 168, column: 34, scope: !100)
!105 = !DILocation(line: 169, column: 5, scope: !100)
!106 = !DILocation(line: 169, scope: !100)
!107 = !DILocation(line: 170, column: 7, scope: !100)
!108 = !DILocation(line: 171, column: 7, scope: !100)
!109 = !DILocation(line: 172, column: 7, scope: !100)
!110 = !DILocation(line: 173, column: 7, scope: !100)
!111 = !DILocation(line: 174, column: 7, scope: !100)
!112 = !DILocation(line: 175, column: 7, scope: !100)
!113 = !DILocation(line: 176, column: 5, scope: !100)
!114 = distinct !DISubprogram(name: "math_count_bits", linkageName: "math_count_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "count", scope: !114, file: !1, line: 179, type: !25)
!117 = !DILocalVariable(name: "val", scope: !114, file: !1, line: 180, type: !25)
!118 = !DILocation(line: 179, column: 5, scope: !114)
!119 = !DILocation(line: 179, scope: !114)
!120 = !DILocation(line: 180, column: 5, scope: !114)
!121 = !DILocation(line: 180, scope: !114)
!122 = !DILocation(line: 183, column: 15, scope: !114)
!123 = !DILocation(line: 184, column: 13, scope: !114)
!124 = !DILocation(line: 186, column: 5, scope: !114)
!125 = !DILocation(line: 187, column: 15, scope: !114)
!126 = !DILocation(line: 188, column: 13, scope: !114)
!127 = !DILocation(line: 190, column: 5, scope: !114)
!128 = distinct !DISubprogram(name: "math_leading_zeros", linkageName: "math_leading_zeros", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "bits", scope: !128, file: !1, line: 199, type: !25)
!131 = !DILocalVariable(name: "val", scope: !128, file: !1, line: 200, type: !25)
!132 = !DILocation(line: 194, column: 9, scope: !128)
!133 = !DILocation(line: 197, column: 9, scope: !128)
!134 = !DILocation(line: 199, column: 5, scope: !128)
!135 = !DILocation(line: 199, scope: !128)
!136 = !DILocation(line: 200, column: 5, scope: !128)
!137 = !DILocation(line: 200, scope: !128)
!138 = !DILocation(line: 201, column: 5, scope: !128)
!139 = !DILocation(line: 202, column: 13, scope: !128)
!140 = !DILocation(line: 203, column: 14, scope: !128)
!141 = !DILocation(line: 205, column: 5, scope: !128)
!142 = distinct !DISubprogram(name: "math_align_up", linkageName: "math_align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144}
!144 = !DILocalVariable(name: "mask", scope: !142, file: !1, line: 215, type: !25)
!145 = !DILocation(line: 213, column: 9, scope: !142)
!146 = !DILocation(line: 215, column: 5, scope: !142)
!147 = !DILocation(line: 215, scope: !142)
!148 = !DILocation(line: 216, column: 5, scope: !142)
!149 = distinct !DISubprogram(name: "math_align_down", linkageName: "math_align_down", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 220, column: 9, scope: !149)
!151 = !DILocation(line: 222, column: 5, scope: !149)
!152 = distinct !DISubprogram(name: "math_range_create", linkageName: "math_range_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 229, column: 5, scope: !152)
!154 = distinct !DISubprogram(name: "math_range_contains", linkageName: "math_range_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156}
!156 = !DILocalVariable(name: "neg_step", scope: !154, file: !1, line: 252, type: !25)
!157 = !DILocation(line: 243, column: 9, scope: !154)
!158 = !DILocation(line: 238, column: 13, scope: !154)
!159 = !DILocation(line: 241, column: 13, scope: !154)
!160 = !DILocation(line: 253, column: 9, scope: !154)
!161 = !DILocation(line: 255, column: 5, scope: !154)
!162 = !DILocation(line: 247, column: 13, scope: !154)
!163 = !DILocation(line: 250, column: 13, scope: !154)
!164 = !DILocation(line: 252, column: 9, scope: !154)
!165 = !DILocation(line: 252, scope: !154)
!166 = distinct !DISubprogram(name: "math_range_count", linkageName: "math_range_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168}
!168 = !DILocalVariable(name: "neg_step", scope: !166, file: !1, line: 270, type: !25)
!169 = !DILocation(line: 259, column: 9, scope: !166)
!170 = !DILocation(line: 265, column: 9, scope: !166)
!171 = !DILocation(line: 263, column: 13, scope: !166)
!172 = !DILocation(line: 268, column: 9, scope: !166)
!173 = !DILocation(line: 270, column: 5, scope: !166)
!174 = !DILocation(line: 270, scope: !166)
!175 = !DILocation(line: 271, column: 5, scope: !166)
!176 = distinct !DISubprogram(name: "math_saturating_add", linkageName: "math_saturating_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179}
!178 = !DILocalVariable(name: "max_val", scope: !176, file: !1, line: 278, type: !25)
!179 = !DILocalVariable(name: "min_val", scope: !176, file: !1, line: 279, type: !25)
!180 = !DILocation(line: 278, column: 5, scope: !176)
!181 = !DILocation(line: 278, scope: !176)
!182 = !DILocation(line: 279, column: 5, scope: !176)
!183 = !DILocation(line: 279, scope: !176)
!184 = !DILocation(line: 282, column: 13, scope: !176)
!185 = !DILocation(line: 286, column: 13, scope: !176)
!186 = !DILocation(line: 289, column: 5, scope: !176)
!187 = distinct !DISubprogram(name: "math_saturating_sub", linkageName: "math_saturating_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190}
!189 = !DILocalVariable(name: "max_val", scope: !187, file: !1, line: 292, type: !25)
!190 = !DILocalVariable(name: "min_val", scope: !187, file: !1, line: 293, type: !25)
!191 = !DILocation(line: 292, column: 5, scope: !187)
!192 = !DILocation(line: 292, scope: !187)
!193 = !DILocation(line: 293, column: 5, scope: !187)
!194 = !DILocation(line: 293, scope: !187)
!195 = !DILocation(line: 296, column: 13, scope: !187)
!196 = !DILocation(line: 300, column: 13, scope: !187)
!197 = !DILocation(line: 303, column: 5, scope: !187)
!198 = distinct !DISubprogram(name: "math_saturating_mul", linkageName: "math_saturating_mul", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201}
!200 = !DILocalVariable(name: "max_val", scope: !198, file: !1, line: 312, type: !25)
!201 = !DILocalVariable(name: "min_val", scope: !198, file: !1, line: 313, type: !25)
!202 = !DILocation(line: 307, column: 9, scope: !198)
!203 = !DILocation(line: 310, column: 9, scope: !198)
!204 = !DILocation(line: 312, column: 5, scope: !198)
!205 = !DILocation(line: 312, scope: !198)
!206 = !DILocation(line: 313, column: 5, scope: !198)
!207 = !DILocation(line: 313, scope: !198)
!208 = !DILocation(line: 321, column: 17, scope: !198)
!209 = !DILocation(line: 331, column: 17, scope: !198)
!210 = !DILocation(line: 335, column: 5, scope: !198)
!211 = !DILocation(line: 317, column: 17, scope: !198)
!212 = !DILocation(line: 327, column: 17, scope: !198)

; ModuleID = 'bootstrap/stage2/src/stdlib/math.vl'
source_filename = "bootstrap/stage2/src/stdlib/math.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare void @println(ptr)

define i64 @MathStats.__field_get_operations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %operations = load i64, ptr %f.ptr, align 8
  ret i64 %operations
}

define i64 @MathStats.__field_set_operations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MathStats.__field_get_overflow_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %overflow_count = load i64, ptr %f.ptr, align 8
  ret i64 %overflow_count
}

define i64 @MathStats.__field_set_overflow_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @Range.__field_set_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_end_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %end_val = load i64, ptr %f.ptr, align 8
  ret i64 %end_val
}

define i64 @Range.__field_set_end_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Range.__field_get_step(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %step = load i64, ptr %f.ptr, align 8
  ret i64 %step
}

define i64 @Range.__field_set_step(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @math_abs(i64 %0) !dbg !2 {
entry:
  %x = alloca i64, align 8
  store i64 %0, ptr %x, align 8
  %x1 = load i64, ptr %x, align 8
  %eq = icmp eq i64 %x1, -9223372036854775808
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 9223372036854775807, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !5
  %lt = icmp slt i64 %x2, 0, !dbg !5
  %lt.i64 = zext i1 %lt to i64, !dbg !5
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !5
  br i1 %cond3, label %then4, label %else5, !dbg !5

then4:                                            ; preds = %merge
  %x7 = load i64, ptr %x, align 8, !dbg !6
  %sub = sub i64 0, %x7, !dbg !6
  ret i64 %sub, !dbg !6

else5:                                            ; preds = %merge
  br label %merge6, !dbg !6

merge6:                                           ; preds = %else5
  %x8 = load i64, ptr %x, align 8, !dbg !7
  ret i64 %x8, !dbg !7
}

define i64 @math_min(i64 %0, i64 %1) !dbg !8 {
entry:
  %a = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %a, align 8, !dbg !7
  %b = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %b, align 8, !dbg !7
  %a1 = load i64, ptr %a, align 8, !dbg !7
  %b2 = load i64, ptr %b, align 8, !dbg !7
  %lt = icmp slt i64 %a1, %b2, !dbg !7
  %lt.i64 = zext i1 %lt to i64, !dbg !7
  %cond = trunc i64 %lt.i64 to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !9
  ret i64 %a3, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !10
  ret i64 %b4, !dbg !10
}

define i64 @math_max(i64 %0, i64 %1) !dbg !11 {
entry:
  %a = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %a, align 8, !dbg !10
  %b = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %b, align 8, !dbg !10
  %a1 = load i64, ptr %a, align 8, !dbg !10
  %b2 = load i64, ptr %b, align 8, !dbg !10
  %gt = icmp sgt i64 %a1, %b2, !dbg !10
  %gt.i64 = zext i1 %gt to i64, !dbg !10
  %cond = trunc i64 %gt.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !12
  ret i64 %a3, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %b4 = load i64, ptr %b, align 8, !dbg !13
  ret i64 %b4, !dbg !13
}

define i64 @math_clamp(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %val = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %val, align 8, !dbg !13
  %lo = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %lo, align 8, !dbg !13
  %hi = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %hi, align 8, !dbg !13
  %val1 = load i64, ptr %val, align 8, !dbg !13
  %lo2 = load i64, ptr %lo, align 8, !dbg !13
  %lt = icmp slt i64 %val1, %lo2, !dbg !13
  %lt.i64 = zext i1 %lt to i64, !dbg !13
  %cond = trunc i64 %lt.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %lo3 = load i64, ptr %lo, align 8, !dbg !15
  ret i64 %lo3, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %val4 = load i64, ptr %val, align 8, !dbg !15
  %hi5 = load i64, ptr %hi, align 8, !dbg !15
  %gt = icmp sgt i64 %val4, %hi5, !dbg !15
  %gt.i64 = zext i1 %gt to i64, !dbg !15
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !15
  br i1 %cond6, label %then7, label %else8, !dbg !15

then7:                                            ; preds = %merge
  %hi10 = load i64, ptr %hi, align 8, !dbg !16
  ret i64 %hi10, !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %val11 = load i64, ptr %val, align 8, !dbg !17
  ret i64 %val11, !dbg !17
}

define i64 @math_pow(i64 %0, i64 %1) !dbg !18 {
entry:
  %base = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %base, align 8, !dbg !17
  %exp = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %exp, align 8, !dbg !17
  %exp1 = load i64, ptr %exp, align 8, !dbg !17
  %lt = icmp slt i64 %exp1, 0, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i64 0, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %exp2 = load i64, ptr %exp, align 8, !dbg !22
  %eq = icmp eq i64 %exp2, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond3, label %then4, label %else5, !dbg !22

then4:                                            ; preds = %merge
  ret i64 1, !dbg !23

else5:                                            ; preds = %merge
  br label %merge6, !dbg !23

merge6:                                           ; preds = %else5
  %result = alloca i64, align 8, !dbg !24
  store i64 1, ptr %result, align 8, !dbg !24
    #dbg_declare(ptr %result, !20, !DIExpression(), !25)
  %exp7 = load i64, ptr %exp, align 8, !dbg !26
  %i = alloca i64, align 8, !dbg !26
  store i64 0, ptr %i, align 8, !dbg !26
  br label %for.cond, !dbg !26

for.cond:                                         ; preds = %for.inc, %merge6
  %i8 = load i64, ptr %i, align 8, !dbg !26
  %cmp = icmp slt i64 %i8, %exp7, !dbg !26
  br i1 %cmp, label %for.body, label %for.end, !dbg !26

for.body:                                         ; preds = %for.cond
  %result9 = load i64, ptr %result, align 8, !dbg !27
  %base10 = load i64, ptr %base, align 8, !dbg !27
  %mul = mul i64 %result9, %base10, !dbg !27
  store i64 %mul, ptr %result, align 8, !dbg !27
  br label %for.inc, !dbg !27

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !28
  ret i64 %result11, !dbg !28
}

define i64 @math_sqrt_int(i64 %0) !dbg !29 {
entry:
  %x = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %x, align 8, !dbg !28
  %x1 = load i64, ptr %x, align 8, !dbg !28
  %le = icmp sle i64 %x1, 0, !dbg !28
  %le.i64 = zext i1 %le to i64, !dbg !28
  %cond = trunc i64 %le.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !34
  %eq = icmp eq i64 %x2, 1, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond3, label %then4, label %else5, !dbg !34

then4:                                            ; preds = %merge
  ret i64 1, !dbg !35

else5:                                            ; preds = %merge
  br label %merge6, !dbg !35

merge6:                                           ; preds = %else5
  %lo = alloca i64, align 8, !dbg !36
  store i64 1, ptr %lo, align 8, !dbg !36
    #dbg_declare(ptr %lo, !31, !DIExpression(), !37)
  %hi = alloca i64, align 8, !dbg !38
  %x7 = load i64, ptr %x, align 8, !dbg !38
  store i64 %x7, ptr %hi, align 8, !dbg !38
    #dbg_declare(ptr %hi, !32, !DIExpression(), !39)
  %hi8 = load i64, ptr %hi, align 8, !dbg !38
  %gt = icmp sgt i64 %hi8, 3037000499, !dbg !38
  %gt.i64 = zext i1 %gt to i64, !dbg !38
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !38
  br i1 %cond9, label %then10, label %else11, !dbg !38

then10:                                           ; preds = %merge6
  store i64 3037000499, ptr %hi, align 8, !dbg !40
  br label %merge12, !dbg !40

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !40

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ 3037000499, %then10 ], [ 0, %else11 ], !dbg !40
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge28, %merge12
  %lo13 = load i64, ptr %lo, align 8, !dbg !41
  %hi14 = load i64, ptr %hi, align 8, !dbg !41
  %le15 = icmp sle i64 %lo13, %hi14, !dbg !41
  %le.i6416 = zext i1 %le15 to i64, !dbg !41
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !41
  br i1 %cond17, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %lo18 = load i64, ptr %lo, align 8, !dbg !42
  %hi19 = load i64, ptr %hi, align 8, !dbg !42
  %lo20 = load i64, ptr %lo, align 8, !dbg !42
  %sub = sub i64 %hi19, %lo20, !dbg !42
  %div = sdiv i64 %sub, 2, !dbg !42
  %add = add i64 %lo18, %div, !dbg !42
  %mid = alloca i64, align 8, !dbg !42
  store i64 %add, ptr %mid, align 8, !dbg !42
    #dbg_declare(ptr %mid, !33, !DIExpression(), !43)
  %x21 = load i64, ptr %x, align 8, !dbg !42
  %div22 = sdiv i64 %x21, %add, !dbg !42
  %le23 = icmp sle i64 %add, %div22, !dbg !42
  %le.i6424 = zext i1 %le23 to i64, !dbg !42
  %cond25 = trunc i64 %le.i6424 to i1, !dbg !42
  br i1 %cond25, label %then26, label %else27, !dbg !42

while.end:                                        ; preds = %while.cond
  %hi32 = load i64, ptr %hi, align 8, !dbg !44
  ret i64 %hi32, !dbg !44

then26:                                           ; preds = %while.body
  %add29 = add i64 %add, 1, !dbg !45
  store i64 %add29, ptr %lo, align 8, !dbg !45
  br label %merge28, !dbg !45

else27:                                           ; preds = %while.body
  %sub30 = sub i64 %add, 1, !dbg !46
  store i64 %sub30, ptr %hi, align 8, !dbg !46
  br label %merge28, !dbg !46

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %add29, %then26 ], [ %sub30, %else27 ], !dbg !46
  br label %while.cond, !dbg !46
}

define i64 @math_gcd(i64 %0, i64 %1) !dbg !47 {
entry:
  %a = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %a, align 8, !dbg !44
  %b = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %b, align 8, !dbg !44
  %x = alloca i64, align 8, !dbg !52
  %a1 = load i64, ptr %a, align 8, !dbg !52
  %call = call i64 @math_abs(i64 %a1), !dbg !52
  store i64 %call, ptr %x, align 8, !dbg !52
    #dbg_declare(ptr %x, !49, !DIExpression(), !53)
  %y = alloca i64, align 8, !dbg !54
  %b2 = load i64, ptr %b, align 8, !dbg !54
  %call3 = call i64 @math_abs(i64 %b2), !dbg !54
  store i64 %call3, ptr %y, align 8, !dbg !54
    #dbg_declare(ptr %y, !50, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %while.body, %entry
  %y4 = load i64, ptr %y, align 8, !dbg !56
  %gt = icmp sgt i64 %y4, 0, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %y5 = load i64, ptr %y, align 8, !dbg !57
  %tmp = alloca i64, align 8, !dbg !57
  store i64 %y5, ptr %tmp, align 8, !dbg !57
    #dbg_declare(ptr %tmp, !51, !DIExpression(), !58)
  %x6 = load i64, ptr %x, align 8, !dbg !59
  %y7 = load i64, ptr %y, align 8, !dbg !59
  %rem = srem i64 %x6, %y7, !dbg !59
  store i64 %rem, ptr %y, align 8, !dbg !59
  store i64 %y5, ptr %x, align 8, !dbg !60
  br label %while.cond, !dbg !60

while.end:                                        ; preds = %while.cond
  %x8 = load i64, ptr %x, align 8, !dbg !61
  ret i64 %x8, !dbg !61
}

define i64 @math_lcm(i64 %0, i64 %1) !dbg !62 {
entry:
  %a = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %a, align 8, !dbg !61
  %b = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %b, align 8, !dbg !61
  %a1 = load i64, ptr %a, align 8, !dbg !61
  %eq = icmp eq i64 %a1, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 0, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !63
  %eq3 = icmp eq i64 %b2, 0, !dbg !63
  %eq.i644 = zext i1 %eq3 to i64, !dbg !63
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !63
  br i1 %cond5, label %then6, label %else7, !dbg !63

then6:                                            ; preds = %merge
  ret i64 0, !dbg !64

else7:                                            ; preds = %merge
  br label %merge8, !dbg !64

merge8:                                           ; preds = %else7
  %a9 = load i64, ptr %a, align 8, !dbg !65
  %call = call i64 @math_abs(i64 %a9), !dbg !65
  %a10 = load i64, ptr %a, align 8, !dbg !65
  %b11 = load i64, ptr %b, align 8, !dbg !65
  %call12 = call i64 @math_gcd(i64 %a10, i64 %b11), !dbg !65
  %div = sdiv i64 %call, %call12, !dbg !65
  %b13 = load i64, ptr %b, align 8, !dbg !65
  %call14 = call i64 @math_abs(i64 %b13), !dbg !65
  %mul = mul i64 %div, %call14, !dbg !65
  ret i64 %mul, !dbg !65
}

define i1 @math_is_prime(i64 %0) !dbg !66 {
entry:
  %n = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %n, align 8, !dbg !65
  %n1 = load i64, ptr %n, align 8, !dbg !65
  %lt = icmp slt i64 %n1, 2, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i1 false, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !69
  %lt3 = icmp slt i64 %n2, 4, !dbg !69
  %lt.i644 = zext i1 %lt3 to i64, !dbg !69
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !69
  br i1 %cond5, label %then6, label %else7, !dbg !69

then6:                                            ; preds = %merge
  ret i1 true, !dbg !70

else7:                                            ; preds = %merge
  br label %merge8, !dbg !70

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !70
  %rem = srem i64 %n9, 2, !dbg !70
  %eq = icmp eq i64 %rem, 0, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond10, label %then11, label %else12, !dbg !70

then11:                                           ; preds = %merge8
  ret i1 false, !dbg !71

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !71

merge13:                                          ; preds = %else12
  %n14 = load i64, ptr %n, align 8, !dbg !71
  %rem15 = srem i64 %n14, 3, !dbg !71
  %eq16 = icmp eq i64 %rem15, 0, !dbg !71
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !71
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !71
  br i1 %cond18, label %then19, label %else20, !dbg !71

then19:                                           ; preds = %merge13
  ret i1 false, !dbg !72

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !72

merge21:                                          ; preds = %else20
  %i = alloca i64, align 8, !dbg !73
  store i64 5, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !68, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge43, %merge21
  %i22 = load i64, ptr %i, align 8, !dbg !75
  %i23 = load i64, ptr %i, align 8, !dbg !75
  %mul = mul i64 %i22, %i23, !dbg !75
  %n24 = load i64, ptr %n, align 8, !dbg !75
  %le = icmp sle i64 %mul, %n24, !dbg !75
  %le.i64 = zext i1 %le to i64, !dbg !75
  %cond25 = trunc i64 %le.i64 to i1, !dbg !75
  br i1 %cond25, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %n26 = load i64, ptr %n, align 8, !dbg !75
  %i27 = load i64, ptr %i, align 8, !dbg !75
  %rem28 = srem i64 %n26, %i27, !dbg !75
  %eq29 = icmp eq i64 %rem28, 0, !dbg !75
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !75
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !75
  br i1 %cond31, label %then32, label %else33, !dbg !75

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !76

then32:                                           ; preds = %while.body
  ret i1 false, !dbg !77

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !77

merge34:                                          ; preds = %else33
  %n35 = load i64, ptr %n, align 8, !dbg !77
  %i36 = load i64, ptr %i, align 8, !dbg !77
  %add = add i64 %i36, 2, !dbg !77
  %rem37 = srem i64 %n35, %add, !dbg !77
  %eq38 = icmp eq i64 %rem37, 0, !dbg !77
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !77
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !77
  br i1 %cond40, label %then41, label %else42, !dbg !77

then41:                                           ; preds = %merge34
  ret i1 false, !dbg !78

else42:                                           ; preds = %merge34
  br label %merge43, !dbg !78

merge43:                                          ; preds = %else42
  %i44 = load i64, ptr %i, align 8, !dbg !79
  %add45 = add i64 %i44, 6, !dbg !79
  store i64 %add45, ptr %i, align 8, !dbg !79
  br label %while.cond, !dbg !79
}

define i64 @math_log2(i64 %0) !dbg !80 {
entry:
  %x = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %x, align 8, !dbg !76
  %x1 = load i64, ptr %x, align 8, !dbg !76
  %le = icmp sle i64 %x1, 0, !dbg !76
  %le.i64 = zext i1 %le to i64, !dbg !76
  %cond = trunc i64 %le.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 -1, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !85
  store i64 0, ptr %result, align 8, !dbg !85
    #dbg_declare(ptr %result, !82, !DIExpression(), !86)
  %val = alloca i64, align 8, !dbg !87
  %x2 = load i64, ptr %x, align 8, !dbg !87
  store i64 %x2, ptr %val, align 8, !dbg !87
    #dbg_declare(ptr %val, !83, !DIExpression(), !88)
  br label %while.cond, !dbg !89

while.cond:                                       ; preds = %while.body, %merge
  %val3 = load i64, ptr %val, align 8, !dbg !89
  %gt = icmp sgt i64 %val3, 1, !dbg !89
  %gt.i64 = zext i1 %gt to i64, !dbg !89
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !89
  br i1 %cond4, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %val5 = load i64, ptr %val, align 8, !dbg !90
  %shr = ashr i64 %val5, 1, !dbg !90
  store i64 %shr, ptr %val, align 8, !dbg !90
  %result6 = load i64, ptr %result, align 8, !dbg !91
  %add = add i64 %result6, 1, !dbg !91
  store i64 %add, ptr %result, align 8, !dbg !91
  br label %while.cond, !dbg !91

while.end:                                        ; preds = %while.cond
  %result7 = load i64, ptr %result, align 8, !dbg !92
  ret i64 %result7, !dbg !92
}

define i1 @math_is_power_of_two(i64 %0) !dbg !93 {
entry:
  %x = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %x, align 8, !dbg !92
  %x1 = load i64, ptr %x, align 8, !dbg !92
  %le = icmp sle i64 %x1, 0, !dbg !92
  %le.i64 = zext i1 %le to i64, !dbg !92
  %cond = trunc i64 %le.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i1 false, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !95
  %x3 = load i64, ptr %x, align 8, !dbg !95
  %sub = sub i64 %x3, 1, !dbg !95
  %and = and i64 %x2, %sub, !dbg !95
  %eq = icmp eq i64 %and, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !95
  ret i1 %r.i1, !dbg !95
}

define i64 @math_next_power_of_two(i64 %0) !dbg !96 {
entry:
  %x = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %x, align 8, !dbg !95
  %x1 = load i64, ptr %x, align 8, !dbg !95
  %le = icmp sle i64 %x1, 1, !dbg !95
  %le.i64 = zext i1 %le to i64, !dbg !95
  %cond = trunc i64 %le.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 1, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !99
  %gt = icmp sgt i64 %x2, 4611686018427387904, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond3, label %then4, label %else5, !dbg !99

then4:                                            ; preds = %merge
  ret i64 4611686018427387904, !dbg !100

else5:                                            ; preds = %merge
  br label %merge6, !dbg !100

merge6:                                           ; preds = %else5
  %v = alloca i64, align 8, !dbg !101
  %x7 = load i64, ptr %x, align 8, !dbg !101
  %sub = sub i64 %x7, 1, !dbg !101
  store i64 %sub, ptr %v, align 8, !dbg !101
    #dbg_declare(ptr %v, !98, !DIExpression(), !102)
  %v8 = load i64, ptr %v, align 8, !dbg !103
  %v9 = load i64, ptr %v, align 8, !dbg !103
  %shr = ashr i64 %v9, 1, !dbg !103
  %or = or i64 %v8, %shr, !dbg !103
  store i64 %or, ptr %v, align 8, !dbg !103
  %v10 = load i64, ptr %v, align 8, !dbg !104
  %v11 = load i64, ptr %v, align 8, !dbg !104
  %shr12 = ashr i64 %v11, 2, !dbg !104
  %or13 = or i64 %v10, %shr12, !dbg !104
  store i64 %or13, ptr %v, align 8, !dbg !104
  %v14 = load i64, ptr %v, align 8, !dbg !105
  %v15 = load i64, ptr %v, align 8, !dbg !105
  %shr16 = ashr i64 %v15, 4, !dbg !105
  %or17 = or i64 %v14, %shr16, !dbg !105
  store i64 %or17, ptr %v, align 8, !dbg !105
  %v18 = load i64, ptr %v, align 8, !dbg !106
  %v19 = load i64, ptr %v, align 8, !dbg !106
  %shr20 = ashr i64 %v19, 8, !dbg !106
  %or21 = or i64 %v18, %shr20, !dbg !106
  store i64 %or21, ptr %v, align 8, !dbg !106
  %v22 = load i64, ptr %v, align 8, !dbg !107
  %v23 = load i64, ptr %v, align 8, !dbg !107
  %shr24 = ashr i64 %v23, 16, !dbg !107
  %or25 = or i64 %v22, %shr24, !dbg !107
  store i64 %or25, ptr %v, align 8, !dbg !107
  %v26 = load i64, ptr %v, align 8, !dbg !108
  %v27 = load i64, ptr %v, align 8, !dbg !108
  %shr28 = ashr i64 %v27, 32, !dbg !108
  %or29 = or i64 %v26, %shr28, !dbg !108
  store i64 %or29, ptr %v, align 8, !dbg !108
  %v30 = load i64, ptr %v, align 8, !dbg !109
  %add = add i64 %v30, 1, !dbg !109
  ret i64 %add, !dbg !109
}

define i64 @math_count_bits(i64 %0) !dbg !110 {
entry:
  %x = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %x, align 8, !dbg !109
  %count = alloca i64, align 8, !dbg !114
  store i64 0, ptr %count, align 8, !dbg !114
    #dbg_declare(ptr %count, !112, !DIExpression(), !115)
  %val = alloca i64, align 8, !dbg !116
  %x1 = load i64, ptr %x, align 8, !dbg !116
  store i64 %x1, ptr %val, align 8, !dbg !116
    #dbg_declare(ptr %val, !113, !DIExpression(), !117)
  %val2 = load i64, ptr %val, align 8, !dbg !116
  %lt = icmp slt i64 %val2, 0, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  store i64 1, ptr %count, align 8, !dbg !118
  %val3 = load i64, ptr %val, align 8, !dbg !119
  %and = and i64 %val3, 9223372036854775807, !dbg !119
  store i64 %and, ptr %val, align 8, !dbg !119
  br label %merge, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %and, %then ], [ 0, %else ], !dbg !119
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %while.body, %merge
  %val4 = load i64, ptr %val, align 8, !dbg !120
  %gt = icmp sgt i64 %val4, 0, !dbg !120
  %gt.i64 = zext i1 %gt to i64, !dbg !120
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !120
  br i1 %cond5, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !121
  %val7 = load i64, ptr %val, align 8, !dbg !121
  %and8 = and i64 %val7, 1, !dbg !121
  %add = add i64 %count6, %and8, !dbg !121
  store i64 %add, ptr %count, align 8, !dbg !121
  %val9 = load i64, ptr %val, align 8, !dbg !122
  %shr = ashr i64 %val9, 1, !dbg !122
  store i64 %shr, ptr %val, align 8, !dbg !122
  br label %while.cond, !dbg !122

while.end:                                        ; preds = %while.cond
  %count10 = load i64, ptr %count, align 8, !dbg !123
  ret i64 %count10, !dbg !123
}

define i64 @math_leading_zeros(i64 %0) !dbg !124 {
entry:
  %x = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %x, align 8, !dbg !123
  %x1 = load i64, ptr %x, align 8, !dbg !123
  %eq = icmp eq i64 %x1, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 64, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %x2 = load i64, ptr %x, align 8, !dbg !128
  %lt = icmp slt i64 %x2, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond3, label %then4, label %else5, !dbg !128

then4:                                            ; preds = %merge
  ret i64 0, !dbg !129

else5:                                            ; preds = %merge
  br label %merge6, !dbg !129

merge6:                                           ; preds = %else5
  %bits = alloca i64, align 8, !dbg !130
  store i64 0, ptr %bits, align 8, !dbg !130
    #dbg_declare(ptr %bits, !126, !DIExpression(), !131)
  %val = alloca i64, align 8, !dbg !132
  %x7 = load i64, ptr %x, align 8, !dbg !132
  store i64 %x7, ptr %val, align 8, !dbg !132
    #dbg_declare(ptr %val, !127, !DIExpression(), !133)
  br label %while.cond, !dbg !134

while.cond:                                       ; preds = %while.body, %merge6
  %val8 = load i64, ptr %val, align 8, !dbg !134
  %gt = icmp sgt i64 %val8, 0, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !134
  br i1 %cond9, label %while.body, label %while.end, !dbg !134

while.body:                                       ; preds = %while.cond
  %val10 = load i64, ptr %val, align 8, !dbg !135
  %shr = ashr i64 %val10, 1, !dbg !135
  store i64 %shr, ptr %val, align 8, !dbg !135
  %bits11 = load i64, ptr %bits, align 8, !dbg !136
  %add = add i64 %bits11, 1, !dbg !136
  store i64 %add, ptr %bits, align 8, !dbg !136
  br label %while.cond, !dbg !136

while.end:                                        ; preds = %while.cond
  %bits12 = load i64, ptr %bits, align 8, !dbg !137
  %sub = sub i64 64, %bits12, !dbg !137
  ret i64 %sub, !dbg !137
}

define i64 @math_align_up(i64 %0, i64 %1) !dbg !138 {
entry:
  %val = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %val, align 8, !dbg !137
  %alignment = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %alignment, align 8, !dbg !137
  %alignment1 = load i64, ptr %alignment, align 8, !dbg !137
  %le = icmp sle i64 %alignment1, 0, !dbg !137
  %le.i64 = zext i1 %le to i64, !dbg !137
  %cond = trunc i64 %le.i64 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !141
  ret i64 %val2, !dbg !141

else:                                             ; preds = %entry
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %alignment3 = load i64, ptr %alignment, align 8, !dbg !142
  %sub = sub i64 %alignment3, 1, !dbg !142
  %mask = alloca i64, align 8, !dbg !142
  store i64 %sub, ptr %mask, align 8, !dbg !142
    #dbg_declare(ptr %mask, !140, !DIExpression(), !143)
  %val4 = load i64, ptr %val, align 8, !dbg !144
  %add = add i64 %val4, %sub, !dbg !144
  %alignment5 = load i64, ptr %alignment, align 8, !dbg !144
  %sub6 = sub i64 0, %alignment5, !dbg !144
  %and = and i64 %add, %sub6, !dbg !144
  ret i64 %and, !dbg !144
}

define i64 @math_align_down(i64 %0, i64 %1) !dbg !145 {
entry:
  %val = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %val, align 8, !dbg !144
  %alignment = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %alignment, align 8, !dbg !144
  %alignment1 = load i64, ptr %alignment, align 8, !dbg !144
  %le = icmp sle i64 %alignment1, 0, !dbg !144
  %le.i64 = zext i1 %le to i64, !dbg !144
  %cond = trunc i64 %le.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !146
  ret i64 %val2, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %val3 = load i64, ptr %val, align 8, !dbg !147
  %alignment4 = load i64, ptr %alignment, align 8, !dbg !147
  %sub = sub i64 0, %alignment4, !dbg !147
  %and = and i64 %val3, %sub, !dbg !147
  ret i64 %and, !dbg !147
}

define ptr @math_range_create(i64 %0, i64 %1, i64 %2) !dbg !148 {
entry:
  %start = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %start, align 8, !dbg !147
  %end_val = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %end_val, align 8, !dbg !147
  %step = alloca i64, align 8, !dbg !147
  store i64 %2, ptr %step, align 8, !dbg !147
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !149
  %start1 = load i64, ptr %start, align 8, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !149
  store i64 %start1, ptr %field, align 8, !dbg !149
  %end_val2 = load i64, ptr %end_val, align 8, !dbg !149
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !149
  store i64 %end_val2, ptr %field3, align 8, !dbg !149
  %step4 = load i64, ptr %step, align 8, !dbg !149
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !149
  store i64 %step4, ptr %field5, align 8, !dbg !149
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !149
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !149
  ret ptr %ret.ptr, !dbg !149
}

declare noalias ptr @malloc(i32)

define i1 @math_range_contains(ptr %0, i64 %1) !dbg !150 {
entry:
  %r = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %r, align 8, !dbg !149
  %val = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %val, align 8, !dbg !149
  %r1 = load ptr, ptr %r, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !149
  %step = load i64, ptr %field, align 8, !dbg !149
  %gt = icmp sgt i64 %step, 0, !dbg !149
  %gt.i64 = zext i1 %gt to i64, !dbg !149
  %cond = trunc i64 %gt.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !149
  %r3 = load ptr, ptr %r, align 8, !dbg !149
  %v.i644 = ptrtoint ptr %r3 to i64, !dbg !149
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !149
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !149
  %start = load i64, ptr %field6, align 8, !dbg !149
  %lt = icmp slt i64 %val2, %start, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond7, label %then8, label %else9, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %r31 = load ptr, ptr %r, align 8, !dbg !153
  %v.i6432 = ptrtoint ptr %r31 to i64, !dbg !153
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !153
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !153
  %step35 = load i64, ptr %field34, align 8, !dbg !153
  %lt36 = icmp slt i64 %step35, 0, !dbg !153
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !153
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !153
  br i1 %cond38, label %then39, label %else40, !dbg !153

then8:                                            ; preds = %then
  ret i1 false, !dbg !154

else9:                                            ; preds = %then
  br label %merge10, !dbg !154

merge10:                                          ; preds = %else9
  %val11 = load i64, ptr %val, align 8, !dbg !154
  %r12 = load ptr, ptr %r, align 8, !dbg !154
  %v.i6413 = ptrtoint ptr %r12 to i64, !dbg !154
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !154
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !154
  %end_val = load i64, ptr %field15, align 8, !dbg !154
  %ge = icmp sge i64 %val11, %end_val, !dbg !154
  %ge.i64 = zext i1 %ge to i64, !dbg !154
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !154
  br i1 %cond16, label %then17, label %else18, !dbg !154

then17:                                           ; preds = %merge10
  ret i1 false, !dbg !155

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !155

merge19:                                          ; preds = %else18
  %val20 = load i64, ptr %val, align 8, !dbg !153
  %r21 = load ptr, ptr %r, align 8, !dbg !153
  %v.i6422 = ptrtoint ptr %r21 to i64, !dbg !153
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !153
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !153
  %start25 = load i64, ptr %field24, align 8, !dbg !153
  %sub = sub i64 %val20, %start25, !dbg !153
  %r26 = load ptr, ptr %r, align 8, !dbg !153
  %v.i6427 = ptrtoint ptr %r26 to i64, !dbg !153
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !153
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !153
  %step30 = load i64, ptr %field29, align 8, !dbg !153
  %rem = srem i64 %sub, %step30, !dbg !153
  %eq = icmp eq i64 %rem, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !153
  ret i1 %r.i1, !dbg !153

then39:                                           ; preds = %merge
  %val42 = load i64, ptr %val, align 8, !dbg !153
  %r43 = load ptr, ptr %r, align 8, !dbg !153
  %v.i6444 = ptrtoint ptr %r43 to i64, !dbg !153
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !153
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !153
  %start47 = load i64, ptr %field46, align 8, !dbg !153
  %gt48 = icmp sgt i64 %val42, %start47, !dbg !153
  %gt.i6449 = zext i1 %gt48 to i64, !dbg !153
  %cond50 = trunc i64 %gt.i6449 to i1, !dbg !153
  br i1 %cond50, label %then51, label %else52, !dbg !153

else40:                                           ; preds = %merge
  br label %merge41, !dbg !156

merge41:                                          ; preds = %else40
  ret i1 false, !dbg !157

then51:                                           ; preds = %then39
  ret i1 false, !dbg !158

else52:                                           ; preds = %then39
  br label %merge53, !dbg !158

merge53:                                          ; preds = %else52
  %val54 = load i64, ptr %val, align 8, !dbg !158
  %r55 = load ptr, ptr %r, align 8, !dbg !158
  %v.i6456 = ptrtoint ptr %r55 to i64, !dbg !158
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !158
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !158
  %end_val59 = load i64, ptr %field58, align 8, !dbg !158
  %le = icmp sle i64 %val54, %end_val59, !dbg !158
  %le.i64 = zext i1 %le to i64, !dbg !158
  %cond60 = trunc i64 %le.i64 to i1, !dbg !158
  br i1 %cond60, label %then61, label %else62, !dbg !158

then61:                                           ; preds = %merge53
  ret i1 false, !dbg !159

else62:                                           ; preds = %merge53
  br label %merge63, !dbg !159

merge63:                                          ; preds = %else62
  %r64 = load ptr, ptr %r, align 8, !dbg !160
  %v.i6465 = ptrtoint ptr %r64 to i64, !dbg !160
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !160
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 2, !dbg !160
  %step68 = load i64, ptr %field67, align 8, !dbg !160
  %sub69 = sub i64 0, %step68, !dbg !160
  %neg_step = alloca i64, align 8, !dbg !160
  store i64 %sub69, ptr %neg_step, align 8, !dbg !160
    #dbg_declare(ptr %neg_step, !152, !DIExpression(), !161)
  %r70 = load ptr, ptr %r, align 8, !dbg !156
  %v.i6471 = ptrtoint ptr %r70 to i64, !dbg !156
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !156
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !156
  %start74 = load i64, ptr %field73, align 8, !dbg !156
  %val75 = load i64, ptr %val, align 8, !dbg !156
  %sub76 = sub i64 %start74, %val75, !dbg !156
  %rem77 = srem i64 %sub76, %sub69, !dbg !156
  %eq78 = icmp eq i64 %rem77, 0, !dbg !156
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !156
  %r.i180 = trunc i64 %eq.i6479 to i1, !dbg !156
  ret i1 %r.i180, !dbg !156
}

define i64 @math_range_count(ptr %0) !dbg !162 {
entry:
  %r = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %r, align 8, !dbg !157
  %r1 = load ptr, ptr %r, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !157
  %step = load i64, ptr %field, align 8, !dbg !157
  %eq = icmp eq i64 %step, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i64 0, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %r2 = load ptr, ptr %r, align 8, !dbg !165
  %v.i643 = ptrtoint ptr %r2 to i64, !dbg !165
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !165
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !165
  %step6 = load i64, ptr %field5, align 8, !dbg !165
  %gt = icmp sgt i64 %step6, 0, !dbg !165
  %gt.i64 = zext i1 %gt to i64, !dbg !165
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !165
  br i1 %cond7, label %then8, label %else9, !dbg !165

then8:                                            ; preds = %merge
  %r11 = load ptr, ptr %r, align 8, !dbg !165
  %v.i6412 = ptrtoint ptr %r11 to i64, !dbg !165
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !165
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !165
  %end_val = load i64, ptr %field14, align 8, !dbg !165
  %r15 = load ptr, ptr %r, align 8, !dbg !165
  %v.i6416 = ptrtoint ptr %r15 to i64, !dbg !165
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !165
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !165
  %start = load i64, ptr %field18, align 8, !dbg !165
  %le = icmp sle i64 %end_val, %start, !dbg !165
  %le.i64 = zext i1 %le to i64, !dbg !165
  %cond19 = trunc i64 %le.i64 to i1, !dbg !165
  br i1 %cond19, label %then20, label %else21, !dbg !165

else9:                                            ; preds = %merge
  br label %merge10, !dbg !166

merge10:                                          ; preds = %else9
  %r44 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6445 = ptrtoint ptr %r44 to i64, !dbg !166
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !166
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !166
  %start48 = load i64, ptr %field47, align 8, !dbg !166
  %r49 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6450 = ptrtoint ptr %r49 to i64, !dbg !166
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !166
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !166
  %end_val53 = load i64, ptr %field52, align 8, !dbg !166
  %le54 = icmp sle i64 %start48, %end_val53, !dbg !166
  %le.i6455 = zext i1 %le54 to i64, !dbg !166
  %cond56 = trunc i64 %le.i6455 to i1, !dbg !166
  br i1 %cond56, label %then57, label %else58, !dbg !166

then20:                                           ; preds = %then8
  ret i64 0, !dbg !167

else21:                                           ; preds = %then8
  br label %merge22, !dbg !167

merge22:                                          ; preds = %else21
  %r23 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6424 = ptrtoint ptr %r23 to i64, !dbg !166
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !166
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !166
  %end_val27 = load i64, ptr %field26, align 8, !dbg !166
  %r28 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6429 = ptrtoint ptr %r28 to i64, !dbg !166
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !166
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !166
  %start32 = load i64, ptr %field31, align 8, !dbg !166
  %sub = sub i64 %end_val27, %start32, !dbg !166
  %r33 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6434 = ptrtoint ptr %r33 to i64, !dbg !166
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !166
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !166
  %step37 = load i64, ptr %field36, align 8, !dbg !166
  %add = add i64 %sub, %step37, !dbg !166
  %sub38 = sub i64 %add, 1, !dbg !166
  %r39 = load ptr, ptr %r, align 8, !dbg !166
  %v.i6440 = ptrtoint ptr %r39 to i64, !dbg !166
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !166
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !166
  %step43 = load i64, ptr %field42, align 8, !dbg !166
  %div = sdiv i64 %sub38, %step43, !dbg !166
  ret i64 %div, !dbg !166

then57:                                           ; preds = %merge10
  ret i64 0, !dbg !168

else58:                                           ; preds = %merge10
  br label %merge59, !dbg !168

merge59:                                          ; preds = %else58
  %r60 = load ptr, ptr %r, align 8, !dbg !169
  %v.i6461 = ptrtoint ptr %r60 to i64, !dbg !169
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !169
  %field63 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !169
  %step64 = load i64, ptr %field63, align 8, !dbg !169
  %sub65 = sub i64 0, %step64, !dbg !169
  %neg_step = alloca i64, align 8, !dbg !169
  store i64 %sub65, ptr %neg_step, align 8, !dbg !169
    #dbg_declare(ptr %neg_step, !164, !DIExpression(), !170)
  %r66 = load ptr, ptr %r, align 8, !dbg !171
  %v.i6467 = ptrtoint ptr %r66 to i64, !dbg !171
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !171
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !171
  %start70 = load i64, ptr %field69, align 8, !dbg !171
  %r71 = load ptr, ptr %r, align 8, !dbg !171
  %v.i6472 = ptrtoint ptr %r71 to i64, !dbg !171
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !171
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 1, !dbg !171
  %end_val75 = load i64, ptr %field74, align 8, !dbg !171
  %sub76 = sub i64 %start70, %end_val75, !dbg !171
  %add77 = add i64 %sub76, %sub65, !dbg !171
  %sub78 = sub i64 %add77, 1, !dbg !171
  %div79 = sdiv i64 %sub78, %sub65, !dbg !171
  ret i64 %div79, !dbg !171
}

define i64 @math_saturating_add(i64 %0, i64 %1) !dbg !172 {
entry:
  %a = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %a, align 8, !dbg !171
  %b = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %b, align 8, !dbg !171
  %max_val = alloca i64, align 8, !dbg !176
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !176
    #dbg_declare(ptr %max_val, !174, !DIExpression(), !177)
  %min_val = alloca i64, align 8, !dbg !178
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !178
    #dbg_declare(ptr %min_val, !175, !DIExpression(), !179)
  %b1 = load i64, ptr %b, align 8, !dbg !178
  %gt = icmp sgt i64 %b1, 0, !dbg !178
  %gt.i64 = zext i1 %gt to i64, !dbg !178
  %cond = trunc i64 %gt.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  %a2 = load i64, ptr %a, align 8, !dbg !178
  %b3 = load i64, ptr %b, align 8, !dbg !178
  %sub = sub i64 9223372036854775807, %b3, !dbg !178
  %gt4 = icmp sgt i64 %a2, %sub, !dbg !178
  %gt.i645 = zext i1 %gt4 to i64, !dbg !178
  %cond6 = trunc i64 %gt.i645 to i1, !dbg !178
  br i1 %cond6, label %then7, label %else8, !dbg !178

else:                                             ; preds = %entry
  %b10 = load i64, ptr %b, align 8, !dbg !180
  %lt = icmp slt i64 %b10, 0, !dbg !180
  %lt.i64 = zext i1 %lt to i64, !dbg !180
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !180
  br i1 %cond11, label %then12, label %else13, !dbg !180

merge:                                            ; preds = %merge14, %merge9
  %ifval24 = phi i64 [ 0, %merge9 ], [ %ifval, %merge14 ], !dbg !181
  %a25 = load i64, ptr %a, align 8, !dbg !182
  %b26 = load i64, ptr %b, align 8, !dbg !182
  %add = add i64 %a25, %b26, !dbg !182
  ret i64 %add, !dbg !182

then7:                                            ; preds = %then
  ret i64 9223372036854775807, !dbg !180

else8:                                            ; preds = %then
  br label %merge9, !dbg !180

merge9:                                           ; preds = %else8
  br label %merge, !dbg !180

then12:                                           ; preds = %else
  %a15 = load i64, ptr %a, align 8, !dbg !180
  %b16 = load i64, ptr %b, align 8, !dbg !180
  %sub17 = sub i64 -9223372036854775808, %b16, !dbg !180
  %lt18 = icmp slt i64 %a15, %sub17, !dbg !180
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !180
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !180
  br i1 %cond20, label %then21, label %else22, !dbg !180

else13:                                           ; preds = %else
  br label %merge14, !dbg !181

merge14:                                          ; preds = %else13, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else13 ], !dbg !181
  br label %merge, !dbg !181

then21:                                           ; preds = %then12
  ret i64 -9223372036854775808, !dbg !181

else22:                                           ; preds = %then12
  br label %merge23, !dbg !181

merge23:                                          ; preds = %else22
  br label %merge14, !dbg !181
}

define i64 @math_saturating_sub(i64 %0, i64 %1) !dbg !183 {
entry:
  %a = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %a, align 8, !dbg !182
  %b = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %b, align 8, !dbg !182
  %max_val = alloca i64, align 8, !dbg !187
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !187
    #dbg_declare(ptr %max_val, !185, !DIExpression(), !188)
  %min_val = alloca i64, align 8, !dbg !189
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !189
    #dbg_declare(ptr %min_val, !186, !DIExpression(), !190)
  %b1 = load i64, ptr %b, align 8, !dbg !189
  %lt = icmp slt i64 %b1, 0, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  %a2 = load i64, ptr %a, align 8, !dbg !189
  %b3 = load i64, ptr %b, align 8, !dbg !189
  %add = add i64 9223372036854775807, %b3, !dbg !189
  %gt = icmp sgt i64 %a2, %add, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond4, label %then5, label %else6, !dbg !189

else:                                             ; preds = %entry
  %b8 = load i64, ptr %b, align 8, !dbg !191
  %gt9 = icmp sgt i64 %b8, 0, !dbg !191
  %gt.i6410 = zext i1 %gt9 to i64, !dbg !191
  %cond11 = trunc i64 %gt.i6410 to i1, !dbg !191
  br i1 %cond11, label %then12, label %else13, !dbg !191

merge:                                            ; preds = %merge14, %merge7
  %ifval24 = phi i64 [ 0, %merge7 ], [ %ifval, %merge14 ], !dbg !192
  %a25 = load i64, ptr %a, align 8, !dbg !193
  %b26 = load i64, ptr %b, align 8, !dbg !193
  %sub = sub i64 %a25, %b26, !dbg !193
  ret i64 %sub, !dbg !193

then5:                                            ; preds = %then
  ret i64 9223372036854775807, !dbg !191

else6:                                            ; preds = %then
  br label %merge7, !dbg !191

merge7:                                           ; preds = %else6
  br label %merge, !dbg !191

then12:                                           ; preds = %else
  %a15 = load i64, ptr %a, align 8, !dbg !191
  %b16 = load i64, ptr %b, align 8, !dbg !191
  %add17 = add i64 -9223372036854775808, %b16, !dbg !191
  %lt18 = icmp slt i64 %a15, %add17, !dbg !191
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !191
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !191
  br i1 %cond20, label %then21, label %else22, !dbg !191

else13:                                           ; preds = %else
  br label %merge14, !dbg !192

merge14:                                          ; preds = %else13, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else13 ], !dbg !192
  br label %merge, !dbg !192

then21:                                           ; preds = %then12
  ret i64 -9223372036854775808, !dbg !192

else22:                                           ; preds = %then12
  br label %merge23, !dbg !192

merge23:                                          ; preds = %else22
  br label %merge14, !dbg !192
}

define i64 @math_saturating_mul(i64 %0, i64 %1) !dbg !194 {
entry:
  %a = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %a, align 8, !dbg !193
  %b = alloca i64, align 8, !dbg !193
  store i64 %1, ptr %b, align 8, !dbg !193
  %a1 = load i64, ptr %a, align 8, !dbg !193
  %eq = icmp eq i64 %a1, 0, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %cond = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %entry
  ret i64 0, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !198
  %eq3 = icmp eq i64 %b2, 0, !dbg !198
  %eq.i644 = zext i1 %eq3 to i64, !dbg !198
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !198
  br i1 %cond5, label %then6, label %else7, !dbg !198

then6:                                            ; preds = %merge
  ret i64 0, !dbg !199

else7:                                            ; preds = %merge
  br label %merge8, !dbg !199

merge8:                                           ; preds = %else7
  %max_val = alloca i64, align 8, !dbg !200
  store i64 9223372036854775807, ptr %max_val, align 8, !dbg !200
    #dbg_declare(ptr %max_val, !196, !DIExpression(), !201)
  %min_val = alloca i64, align 8, !dbg !202
  store i64 -9223372036854775808, ptr %min_val, align 8, !dbg !202
    #dbg_declare(ptr %min_val, !197, !DIExpression(), !203)
  %a9 = load i64, ptr %a, align 8, !dbg !202
  %gt = icmp sgt i64 %a9, 0, !dbg !202
  %gt.i64 = zext i1 %gt to i64, !dbg !202
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !202
  br i1 %cond10, label %then11, label %else12, !dbg !202

then11:                                           ; preds = %merge8
  %b14 = load i64, ptr %b, align 8, !dbg !202
  %gt15 = icmp sgt i64 %b14, 0, !dbg !202
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !202
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !202
  br i1 %cond17, label %then18, label %else19, !dbg !202

else12:                                           ; preds = %merge8
  %b36 = load i64, ptr %b, align 8, !dbg !204
  %gt37 = icmp sgt i64 %b36, 0, !dbg !204
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !204
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !204
  br i1 %cond39, label %then40, label %else41, !dbg !204

merge13:                                          ; preds = %merge42, %merge20
  %ifval62 = phi i64 [ %ifval, %merge20 ], [ %ifval61, %merge42 ], !dbg !205
  %a63 = load i64, ptr %a, align 8, !dbg !206
  %b64 = load i64, ptr %b, align 8, !dbg !206
  %mul = mul i64 %a63, %b64, !dbg !206
  ret i64 %mul, !dbg !206

then18:                                           ; preds = %then11
  %a21 = load i64, ptr %a, align 8, !dbg !202
  %b22 = load i64, ptr %b, align 8, !dbg !202
  %div = sdiv i64 9223372036854775807, %b22, !dbg !202
  %gt23 = icmp sgt i64 %a21, %div, !dbg !202
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !202
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !202
  br i1 %cond25, label %then26, label %else27, !dbg !202

else19:                                           ; preds = %then11
  %b29 = load i64, ptr %b, align 8, !dbg !207
  %a30 = load i64, ptr %a, align 8, !dbg !207
  %div31 = sdiv i64 -9223372036854775808, %a30, !dbg !207
  %lt = icmp slt i64 %b29, %div31, !dbg !207
  %lt.i64 = zext i1 %lt to i64, !dbg !207
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !207
  br i1 %cond32, label %then33, label %else34, !dbg !207

merge20:                                          ; preds = %merge35, %merge28
  %ifval = phi i64 [ 0, %merge28 ], [ 0, %merge35 ], !dbg !204
  br label %merge13, !dbg !204

then26:                                           ; preds = %then18
  ret i64 9223372036854775807, !dbg !207

else27:                                           ; preds = %then18
  br label %merge28, !dbg !207

merge28:                                          ; preds = %else27
  br label %merge20, !dbg !207

then33:                                           ; preds = %else19
  ret i64 -9223372036854775808, !dbg !204

else34:                                           ; preds = %else19
  br label %merge35, !dbg !204

merge35:                                          ; preds = %else34
  br label %merge20, !dbg !204

then40:                                           ; preds = %else12
  %a43 = load i64, ptr %a, align 8, !dbg !204
  %b44 = load i64, ptr %b, align 8, !dbg !204
  %div45 = sdiv i64 -9223372036854775808, %b44, !dbg !204
  %lt46 = icmp slt i64 %a43, %div45, !dbg !204
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !204
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !204
  br i1 %cond48, label %then49, label %else50, !dbg !204

else41:                                           ; preds = %else12
  %a52 = load i64, ptr %a, align 8, !dbg !208
  %b53 = load i64, ptr %b, align 8, !dbg !208
  %div54 = sdiv i64 9223372036854775807, %b53, !dbg !208
  %lt55 = icmp slt i64 %a52, %div54, !dbg !208
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !208
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !208
  br i1 %cond57, label %then58, label %else59, !dbg !208

merge42:                                          ; preds = %merge60, %merge51
  %ifval61 = phi i64 [ 0, %merge51 ], [ 0, %merge60 ], !dbg !205
  br label %merge13, !dbg !205

then49:                                           ; preds = %then40
  ret i64 -9223372036854775808, !dbg !208

else50:                                           ; preds = %then40
  br label %merge51, !dbg !208

merge51:                                          ; preds = %else50
  br label %merge42, !dbg !208

then58:                                           ; preds = %else41
  ret i64 9223372036854775807, !dbg !205

else59:                                           ; preds = %else41
  br label %merge60, !dbg !205

merge60:                                          ; preds = %else59
  br label %merge42, !dbg !205
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/math.vl", directory: ".")
!2 = distinct !DISubprogram(name: "math_abs", linkageName: "math_abs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 27, column: 43, scope: !2)
!6 = !DILocation(line: 29, column: 9, scope: !2)
!7 = !DILocation(line: 31, column: 5, scope: !2)
!8 = distinct !DISubprogram(name: "math_min", linkageName: "math_min", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 35, column: 9, scope: !8)
!10 = !DILocation(line: 37, column: 5, scope: !8)
!11 = distinct !DISubprogram(name: "math_max", linkageName: "math_max", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 41, column: 9, scope: !11)
!13 = !DILocation(line: 43, column: 5, scope: !11)
!14 = distinct !DISubprogram(name: "math_clamp", linkageName: "math_clamp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 47, column: 9, scope: !14)
!16 = !DILocation(line: 50, column: 9, scope: !14)
!17 = !DILocation(line: 52, column: 5, scope: !14)
!18 = distinct !DISubprogram(name: "math_pow", linkageName: "math_pow", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "result", scope: !18, file: !1, line: 65, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocation(line: 60, column: 9, scope: !18)
!23 = !DILocation(line: 63, column: 9, scope: !18)
!24 = !DILocation(line: 65, column: 5, scope: !18)
!25 = !DILocation(line: 65, scope: !18)
!26 = !DILocation(line: 66, column: 5, scope: !18)
!27 = !DILocation(line: 67, column: 16, scope: !18)
!28 = !DILocation(line: 69, column: 5, scope: !18)
!29 = distinct !DISubprogram(name: "math_sqrt_int", linkageName: "math_sqrt_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33}
!31 = !DILocalVariable(name: "lo", scope: !29, file: !1, line: 78, type: !21)
!32 = !DILocalVariable(name: "hi", scope: !29, file: !1, line: 79, type: !21)
!33 = !DILocalVariable(name: "mid", scope: !29, file: !1, line: 84, type: !21)
!34 = !DILocation(line: 73, column: 9, scope: !29)
!35 = !DILocation(line: 76, column: 9, scope: !29)
!36 = !DILocation(line: 78, column: 5, scope: !29)
!37 = !DILocation(line: 78, scope: !29)
!38 = !DILocation(line: 79, column: 5, scope: !29)
!39 = !DILocation(line: 79, scope: !29)
!40 = !DILocation(line: 81, column: 12, scope: !29)
!41 = !DILocation(line: 83, column: 5, scope: !29)
!42 = !DILocation(line: 84, column: 9, scope: !29)
!43 = !DILocation(line: 84, scope: !29)
!44 = !DILocation(line: 91, column: 5, scope: !29)
!45 = !DILocation(line: 86, column: 16, scope: !29)
!46 = !DILocation(line: 88, column: 16, scope: !29)
!47 = distinct !DISubprogram(name: "math_gcd", linkageName: "math_gcd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "x", scope: !47, file: !1, line: 98, type: !21)
!50 = !DILocalVariable(name: "y", scope: !47, file: !1, line: 99, type: !21)
!51 = !DILocalVariable(name: "tmp", scope: !47, file: !1, line: 101, type: !21)
!52 = !DILocation(line: 98, column: 5, scope: !47)
!53 = !DILocation(line: 98, scope: !47)
!54 = !DILocation(line: 99, column: 5, scope: !47)
!55 = !DILocation(line: 99, scope: !47)
!56 = !DILocation(line: 100, column: 5, scope: !47)
!57 = !DILocation(line: 101, column: 9, scope: !47)
!58 = !DILocation(line: 101, scope: !47)
!59 = !DILocation(line: 102, column: 11, scope: !47)
!60 = !DILocation(line: 103, column: 11, scope: !47)
!61 = !DILocation(line: 105, column: 5, scope: !47)
!62 = distinct !DISubprogram(name: "math_lcm", linkageName: "math_lcm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 109, column: 9, scope: !62)
!64 = !DILocation(line: 112, column: 9, scope: !62)
!65 = !DILocation(line: 114, column: 5, scope: !62)
!66 = distinct !DISubprogram(name: "math_is_prime", linkageName: "math_is_prime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "i", scope: !66, file: !1, line: 129, type: !21)
!69 = !DILocation(line: 118, column: 9, scope: !66)
!70 = !DILocation(line: 121, column: 9, scope: !66)
!71 = !DILocation(line: 124, column: 9, scope: !66)
!72 = !DILocation(line: 127, column: 9, scope: !66)
!73 = !DILocation(line: 129, column: 5, scope: !66)
!74 = !DILocation(line: 129, scope: !66)
!75 = !DILocation(line: 130, column: 5, scope: !66)
!76 = !DILocation(line: 139, column: 5, scope: !66)
!77 = !DILocation(line: 132, column: 13, scope: !66)
!78 = !DILocation(line: 135, column: 13, scope: !66)
!79 = !DILocation(line: 137, column: 11, scope: !66)
!80 = distinct !DISubprogram(name: "math_log2", linkageName: "math_log2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "result", scope: !80, file: !1, line: 149, type: !21)
!83 = !DILocalVariable(name: "val", scope: !80, file: !1, line: 150, type: !21)
!84 = !DILocation(line: 147, column: 9, scope: !80)
!85 = !DILocation(line: 149, column: 5, scope: !80)
!86 = !DILocation(line: 149, scope: !80)
!87 = !DILocation(line: 150, column: 5, scope: !80)
!88 = !DILocation(line: 150, scope: !80)
!89 = !DILocation(line: 151, column: 5, scope: !80)
!90 = !DILocation(line: 152, column: 13, scope: !80)
!91 = !DILocation(line: 153, column: 16, scope: !80)
!92 = !DILocation(line: 155, column: 5, scope: !80)
!93 = distinct !DISubprogram(name: "math_is_power_of_two", linkageName: "math_is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 159, column: 9, scope: !93)
!95 = !DILocation(line: 161, column: 5, scope: !93)
!96 = distinct !DISubprogram(name: "math_next_power_of_two", linkageName: "math_next_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98}
!98 = !DILocalVariable(name: "v", scope: !96, file: !1, line: 169, type: !21)
!99 = !DILocation(line: 165, column: 9, scope: !96)
!100 = !DILocation(line: 168, column: 34, scope: !96)
!101 = !DILocation(line: 169, column: 5, scope: !96)
!102 = !DILocation(line: 169, scope: !96)
!103 = !DILocation(line: 170, column: 7, scope: !96)
!104 = !DILocation(line: 171, column: 7, scope: !96)
!105 = !DILocation(line: 172, column: 7, scope: !96)
!106 = !DILocation(line: 173, column: 7, scope: !96)
!107 = !DILocation(line: 174, column: 7, scope: !96)
!108 = !DILocation(line: 175, column: 7, scope: !96)
!109 = !DILocation(line: 176, column: 5, scope: !96)
!110 = distinct !DISubprogram(name: "math_count_bits", linkageName: "math_count_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113}
!112 = !DILocalVariable(name: "count", scope: !110, file: !1, line: 179, type: !21)
!113 = !DILocalVariable(name: "val", scope: !110, file: !1, line: 180, type: !21)
!114 = !DILocation(line: 179, column: 5, scope: !110)
!115 = !DILocation(line: 179, scope: !110)
!116 = !DILocation(line: 180, column: 5, scope: !110)
!117 = !DILocation(line: 180, scope: !110)
!118 = !DILocation(line: 183, column: 15, scope: !110)
!119 = !DILocation(line: 184, column: 13, scope: !110)
!120 = !DILocation(line: 186, column: 5, scope: !110)
!121 = !DILocation(line: 187, column: 15, scope: !110)
!122 = !DILocation(line: 188, column: 13, scope: !110)
!123 = !DILocation(line: 190, column: 5, scope: !110)
!124 = distinct !DISubprogram(name: "math_leading_zeros", linkageName: "math_leading_zeros", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "bits", scope: !124, file: !1, line: 199, type: !21)
!127 = !DILocalVariable(name: "val", scope: !124, file: !1, line: 200, type: !21)
!128 = !DILocation(line: 194, column: 9, scope: !124)
!129 = !DILocation(line: 197, column: 9, scope: !124)
!130 = !DILocation(line: 199, column: 5, scope: !124)
!131 = !DILocation(line: 199, scope: !124)
!132 = !DILocation(line: 200, column: 5, scope: !124)
!133 = !DILocation(line: 200, scope: !124)
!134 = !DILocation(line: 201, column: 5, scope: !124)
!135 = !DILocation(line: 202, column: 13, scope: !124)
!136 = !DILocation(line: 203, column: 14, scope: !124)
!137 = !DILocation(line: 205, column: 5, scope: !124)
!138 = distinct !DISubprogram(name: "math_align_up", linkageName: "math_align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "mask", scope: !138, file: !1, line: 215, type: !21)
!141 = !DILocation(line: 213, column: 9, scope: !138)
!142 = !DILocation(line: 215, column: 5, scope: !138)
!143 = !DILocation(line: 215, scope: !138)
!144 = !DILocation(line: 216, column: 5, scope: !138)
!145 = distinct !DISubprogram(name: "math_align_down", linkageName: "math_align_down", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 220, column: 9, scope: !145)
!147 = !DILocation(line: 222, column: 5, scope: !145)
!148 = distinct !DISubprogram(name: "math_range_create", linkageName: "math_range_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 229, column: 5, scope: !148)
!150 = distinct !DISubprogram(name: "math_range_contains", linkageName: "math_range_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152}
!152 = !DILocalVariable(name: "neg_step", scope: !150, file: !1, line: 252, type: !21)
!153 = !DILocation(line: 243, column: 9, scope: !150)
!154 = !DILocation(line: 238, column: 13, scope: !150)
!155 = !DILocation(line: 241, column: 13, scope: !150)
!156 = !DILocation(line: 253, column: 9, scope: !150)
!157 = !DILocation(line: 255, column: 5, scope: !150)
!158 = !DILocation(line: 247, column: 13, scope: !150)
!159 = !DILocation(line: 250, column: 13, scope: !150)
!160 = !DILocation(line: 252, column: 9, scope: !150)
!161 = !DILocation(line: 252, scope: !150)
!162 = distinct !DISubprogram(name: "math_range_count", linkageName: "math_range_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164}
!164 = !DILocalVariable(name: "neg_step", scope: !162, file: !1, line: 270, type: !21)
!165 = !DILocation(line: 259, column: 9, scope: !162)
!166 = !DILocation(line: 265, column: 9, scope: !162)
!167 = !DILocation(line: 263, column: 13, scope: !162)
!168 = !DILocation(line: 268, column: 9, scope: !162)
!169 = !DILocation(line: 270, column: 5, scope: !162)
!170 = !DILocation(line: 270, scope: !162)
!171 = !DILocation(line: 271, column: 5, scope: !162)
!172 = distinct !DISubprogram(name: "math_saturating_add", linkageName: "math_saturating_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175}
!174 = !DILocalVariable(name: "max_val", scope: !172, file: !1, line: 278, type: !21)
!175 = !DILocalVariable(name: "min_val", scope: !172, file: !1, line: 279, type: !21)
!176 = !DILocation(line: 278, column: 5, scope: !172)
!177 = !DILocation(line: 278, scope: !172)
!178 = !DILocation(line: 279, column: 5, scope: !172)
!179 = !DILocation(line: 279, scope: !172)
!180 = !DILocation(line: 282, column: 13, scope: !172)
!181 = !DILocation(line: 286, column: 13, scope: !172)
!182 = !DILocation(line: 289, column: 5, scope: !172)
!183 = distinct !DISubprogram(name: "math_saturating_sub", linkageName: "math_saturating_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186}
!185 = !DILocalVariable(name: "max_val", scope: !183, file: !1, line: 292, type: !21)
!186 = !DILocalVariable(name: "min_val", scope: !183, file: !1, line: 293, type: !21)
!187 = !DILocation(line: 292, column: 5, scope: !183)
!188 = !DILocation(line: 292, scope: !183)
!189 = !DILocation(line: 293, column: 5, scope: !183)
!190 = !DILocation(line: 293, scope: !183)
!191 = !DILocation(line: 296, column: 13, scope: !183)
!192 = !DILocation(line: 300, column: 13, scope: !183)
!193 = !DILocation(line: 303, column: 5, scope: !183)
!194 = distinct !DISubprogram(name: "math_saturating_mul", linkageName: "math_saturating_mul", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197}
!196 = !DILocalVariable(name: "max_val", scope: !194, file: !1, line: 312, type: !21)
!197 = !DILocalVariable(name: "min_val", scope: !194, file: !1, line: 313, type: !21)
!198 = !DILocation(line: 307, column: 9, scope: !194)
!199 = !DILocation(line: 310, column: 9, scope: !194)
!200 = !DILocation(line: 312, column: 5, scope: !194)
!201 = !DILocation(line: 312, scope: !194)
!202 = !DILocation(line: 313, column: 5, scope: !194)
!203 = !DILocation(line: 313, scope: !194)
!204 = !DILocation(line: 321, column: 17, scope: !194)
!205 = !DILocation(line: 331, column: 17, scope: !194)
!206 = !DILocation(line: 335, column: 5, scope: !194)
!207 = !DILocation(line: 317, column: 17, scope: !194)
!208 = !DILocation(line: 327, column: 17, scope: !194)

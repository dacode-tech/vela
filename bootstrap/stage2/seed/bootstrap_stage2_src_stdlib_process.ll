; ModuleID = 'bootstrap/stage2/src/stdlib/process.vl'
source_filename = "bootstrap/stage2/src/stdlib/process.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"success\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"signal\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGHUP\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGINT\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGQUIT\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGILL\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTRAP\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGABRT\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGEMT\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGFPE\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGKILL\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGBUS\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSEGV\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGSYS\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPIPE\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGALRM\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTERM\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR1\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR2\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGHUP\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGINT\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGQUIT\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGILL\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTRAP\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGABRT\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGEMT\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGFPE\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGKILL\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGBUS\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSEGV\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGSYS\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPIPE\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGALRM\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTERM\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR1\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR2\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.43 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"killed by signal \00" }>
@.vstr.44 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"killed by \00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.46 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"killed by signal \00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"killed by \00" }>
@.vstr.48 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"killed by signal \00" }>
@.vstr.49 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"exited successfully\00" }>
@.vstr.50 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"exited with code \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"''\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"'\\''\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

declare void @println(ptr)

define internal i1 @str_eq_impl(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8
  %v.i64 = ptrtoint ptr %a1 to i64
  %call = call i64 @len(i64 %v.i64)
  %b2 = load ptr, ptr %b, align 8
  %v.i643 = ptrtoint ptr %b2 to i64
  %call4 = call i64 @len(i64 %v.i643)
  %ne = icmp ne i64 %call, %call4
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %a5 = load ptr, ptr %a, align 8, !dbg !6
  %v.i646 = ptrtoint ptr %a5 to i64, !dbg !6
  %call7 = call i64 @len(i64 %v.i646), !dbg !6
  %i = alloca i64, align 8, !dbg !6
  store i64 0, ptr %i, align 8, !dbg !6
  br label %for.cond, !dbg !6

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !6
  %cmp = icmp slt i64 %i8, %call7, !dbg !6
  br i1 %cmp, label %for.body, label %for.end, !dbg !6

for.body:                                         ; preds = %for.cond
  %a9 = load ptr, ptr %a, align 8, !dbg !6
  %v.i6410 = ptrtoint ptr %a9 to i64, !dbg !6
  %i11 = load i64, ptr %i, align 8, !dbg !6
  %chr = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !6
  %b12 = load ptr, ptr %b, align 8, !dbg !6
  %v.i6413 = ptrtoint ptr %b12 to i64, !dbg !6
  %i14 = load i64, ptr %i, align 8, !dbg !6
  %chr15 = call i64 @byte_at(i64 %v.i6413, i64 %i14), !dbg !6
  %ne16 = icmp ne i64 %chr, %chr15, !dbg !6
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !6
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !6
  br i1 %cond18, label %then19, label %else20, !dbg !6

for.inc:                                          ; preds = %merge21
  %i.cur = load i64, ptr %i, align 8, !dbg !7
  %i.next = add i64 %i.cur, 1, !dbg !7
  store i64 %i.next, ptr %i, align 8, !dbg !7
  br label %for.cond, !dbg !7

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !8

then19:                                           ; preds = %for.body
  ret i1 false, !dbg !7

else20:                                           ; preds = %for.body
  br label %merge21, !dbg !7

merge21:                                          ; preds = %else20
  br label %for.inc, !dbg !7
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @proc_is_upper_byte(i64 %0) !dbg !9 {
entry:
  %b = alloca i64, align 8, !dbg !8
  store i64 %0, ptr %b, align 8, !dbg !8
  %b1 = load i64, ptr %b, align 8, !dbg !8
  %ge = icmp sge i64 %b1, 65, !dbg !8
  %ge.i64 = zext i1 %ge to i64, !dbg !8
  %and.l = trunc i64 %ge.i64 to i1, !dbg !8
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !8

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !8
  %le = icmp sle i64 %b2, 90, !dbg !8
  %le.i64 = zext i1 %le to i64, !dbg !8
  %and.r = trunc i64 %le.i64 to i1, !dbg !8
  br label %and.merge, !dbg !8

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !8
  %cond = trunc i64 %and to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !10

else:                                             ; preds = %and.merge
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  ret i1 false, !dbg !11
}

define internal i1 @proc_is_lower_byte(i64 %0) !dbg !12 {
entry:
  %b = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %b, align 8, !dbg !11
  %b1 = load i64, ptr %b, align 8, !dbg !11
  %ge = icmp sge i64 %b1, 97, !dbg !11
  %ge.i64 = zext i1 %ge to i64, !dbg !11
  %and.l = trunc i64 %ge.i64 to i1, !dbg !11
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !11

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !11
  %le = icmp sle i64 %b2, 122, !dbg !11
  %le.i64 = zext i1 %le to i64, !dbg !11
  %and.r = trunc i64 %le.i64 to i1, !dbg !11
  br label %and.merge, !dbg !11

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !11
  %cond = trunc i64 %and to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !13

else:                                             ; preds = %and.merge
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  ret i1 false, !dbg !14
}

define internal i1 @proc_is_digit_byte(i64 %0) !dbg !15 {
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

define internal i1 @proc_is_env_char(i64 %0) !dbg !18 {
entry:
  %b = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %b, align 8, !dbg !17
  %b1 = load i64, ptr %b, align 8, !dbg !17
  %call = call i1 @proc_is_upper_byte(i64 %b1), !dbg !17
  %p.nat = zext i1 %call to i64, !dbg !17
  %cond = trunc i64 %p.nat to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i1 true, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !19
  %call3 = call i1 @proc_is_lower_byte(i64 %b2), !dbg !19
  %p.nat4 = zext i1 %call3 to i64, !dbg !19
  %cond5 = trunc i64 %p.nat4 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i1 true, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !20
  %call10 = call i1 @proc_is_digit_byte(i64 %b9), !dbg !20
  %p.nat11 = zext i1 %call10 to i64, !dbg !20
  %cond12 = trunc i64 %p.nat11 to i1, !dbg !20
  br i1 %cond12, label %then13, label %else14, !dbg !20

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !21

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !21

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !21
  %eq = icmp eq i64 %b16, 95, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond17, label %then18, label %else19, !dbg !21

then18:                                           ; preds = %merge15
  ret i1 true, !dbg !22

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !22

merge20:                                          ; preds = %else19
  ret i1 false, !dbg !23
}

define internal i1 @proc_is_safe_shell_byte(i64 %0) !dbg !24 {
entry:
  %b = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %b, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23
  %call = call i1 @proc_is_upper_byte(i64 %b1), !dbg !23
  %p.nat = zext i1 %call to i64, !dbg !23
  %cond = trunc i64 %p.nat to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i1 true, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !25
  %call3 = call i1 @proc_is_lower_byte(i64 %b2), !dbg !25
  %p.nat4 = zext i1 %call3 to i64, !dbg !25
  %cond5 = trunc i64 %p.nat4 to i1, !dbg !25
  br i1 %cond5, label %then6, label %else7, !dbg !25

then6:                                            ; preds = %merge
  ret i1 true, !dbg !26

else7:                                            ; preds = %merge
  br label %merge8, !dbg !26

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !26
  %call10 = call i1 @proc_is_digit_byte(i64 %b9), !dbg !26
  %p.nat11 = zext i1 %call10 to i64, !dbg !26
  %cond12 = trunc i64 %p.nat11 to i1, !dbg !26
  br i1 %cond12, label %then13, label %else14, !dbg !26

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !27

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !27

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !27
  %eq = icmp eq i64 %b16, 45, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond17, label %then18, label %else19, !dbg !27

then18:                                           ; preds = %merge15
  ret i1 true, !dbg !28

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !28

merge20:                                          ; preds = %else19
  %b21 = load i64, ptr %b, align 8, !dbg !28
  %eq22 = icmp eq i64 %b21, 46, !dbg !28
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !28
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !28
  br i1 %cond24, label %then25, label %else26, !dbg !28

then25:                                           ; preds = %merge20
  ret i1 true, !dbg !29

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !29

merge27:                                          ; preds = %else26
  %b28 = load i64, ptr %b, align 8, !dbg !29
  %eq29 = icmp eq i64 %b28, 95, !dbg !29
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !29
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !29
  br i1 %cond31, label %then32, label %else33, !dbg !29

then32:                                           ; preds = %merge27
  ret i1 true, !dbg !30

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !30

merge34:                                          ; preds = %else33
  %b35 = load i64, ptr %b, align 8, !dbg !30
  %eq36 = icmp eq i64 %b35, 47, !dbg !30
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !30
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !30
  br i1 %cond38, label %then39, label %else40, !dbg !30

then39:                                           ; preds = %merge34
  ret i1 true, !dbg !31

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !31

merge41:                                          ; preds = %else40
  %b42 = load i64, ptr %b, align 8, !dbg !31
  %eq43 = icmp eq i64 %b42, 58, !dbg !31
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !31
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !31
  br i1 %cond45, label %then46, label %else47, !dbg !31

then46:                                           ; preds = %merge41
  ret i1 true, !dbg !32

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !32

merge48:                                          ; preds = %else47
  %b49 = load i64, ptr %b, align 8, !dbg !32
  %eq50 = icmp eq i64 %b49, 64, !dbg !32
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !32
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !32
  br i1 %cond52, label %then53, label %else54, !dbg !32

then53:                                           ; preds = %merge48
  ret i1 true, !dbg !33

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !33

merge55:                                          ; preds = %else54
  %b56 = load i64, ptr %b, align 8, !dbg !33
  %eq57 = icmp eq i64 %b56, 44, !dbg !33
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !33
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !33
  br i1 %cond59, label %then60, label %else61, !dbg !33

then60:                                           ; preds = %merge55
  ret i1 true, !dbg !34

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !34

merge62:                                          ; preds = %else61
  %b63 = load i64, ptr %b, align 8, !dbg !34
  %eq64 = icmp eq i64 %b63, 43, !dbg !34
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !34
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !34
  br i1 %cond66, label %then67, label %else68, !dbg !34

then67:                                           ; preds = %merge62
  ret i1 true, !dbg !35

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !35

merge69:                                          ; preds = %else68
  ret i1 false, !dbg !36
}

define i1 @proc_is_success(i64 %0) !dbg !37 {
entry:
  %exit_code = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %exit_code, align 8, !dbg !36
  %exit_code1 = load i64, ptr %exit_code, align 8, !dbg !36
  %eq = icmp eq i64 %exit_code1, 0, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i1 true, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  ret i1 false, !dbg !39
}

define ptr @proc_exit_code_name(i64 %0) !dbg !40 {
entry:
  %code = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %code, align 8, !dbg !39
  %code1 = load i64, ptr %code, align 8, !dbg !39
  %eq = icmp eq i64 %code1, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !41
  %gt = icmp sgt i64 %code2, 0, !dbg !41
  %gt.i64 = zext i1 %gt to i64, !dbg !41
  %and.l = trunc i64 %gt.i64 to i1, !dbg !41
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !41

and.rhs:                                          ; preds = %merge
  %code3 = load i64, ptr %code, align 8, !dbg !41
  %lt = icmp slt i64 %code3, 128, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %and.r = trunc i64 %lt.i64 to i1, !dbg !41
  br label %and.merge, !dbg !41

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !41
  %cond4 = trunc i64 %and to i1, !dbg !41
  br i1 %cond4, label %then5, label %else6, !dbg !41

then5:                                            ; preds = %and.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !42

else6:                                            ; preds = %and.merge
  br label %merge7, !dbg !42

merge7:                                           ; preds = %else6
  %code8 = load i64, ptr %code, align 8, !dbg !42
  %ge = icmp sge i64 %code8, 128, !dbg !42
  %ge.i64 = zext i1 %ge to i64, !dbg !42
  %and.l9 = trunc i64 %ge.i64 to i1, !dbg !42
  br i1 %and.l9, label %and.rhs10, label %and.merge11, !dbg !42

and.rhs10:                                        ; preds = %merge7
  %code12 = load i64, ptr %code, align 8, !dbg !42
  %lt13 = icmp slt i64 %code12, 256, !dbg !42
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !42
  %and.r15 = trunc i64 %lt.i6414 to i1, !dbg !42
  br label %and.merge11, !dbg !42

and.merge11:                                      ; preds = %and.rhs10, %merge7
  %and16 = phi i64 [ 0, %merge7 ], [ %lt.i6414, %and.rhs10 ], !dbg !42
  %cond17 = trunc i64 %and16 to i1, !dbg !42
  br i1 %cond17, label %then18, label %else19, !dbg !42

then18:                                           ; preds = %and.merge11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !43

else19:                                           ; preds = %and.merge11
  br label %merge20, !dbg !43

merge20:                                          ; preds = %else19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !44
}

define ptr @proc_signal_name(i64 %0) !dbg !45 {
entry:
  %sig = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %sig, align 8, !dbg !44
  %sig1 = load i64, ptr %sig, align 8, !dbg !44
  %eq = icmp eq i64 %sig1, 1, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %sig2 = load i64, ptr %sig, align 8, !dbg !46
  %eq3 = icmp eq i64 %sig2, 2, !dbg !46
  %eq.i644 = zext i1 %eq3 to i64, !dbg !46
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !46
  br i1 %cond5, label %then6, label %else7, !dbg !46

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !47

else7:                                            ; preds = %merge
  br label %merge8, !dbg !47

merge8:                                           ; preds = %else7
  %sig9 = load i64, ptr %sig, align 8, !dbg !47
  %eq10 = icmp eq i64 %sig9, 3, !dbg !47
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !47
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !47
  br i1 %cond12, label %then13, label %else14, !dbg !47

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !48

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !48

merge15:                                          ; preds = %else14
  %sig16 = load i64, ptr %sig, align 8, !dbg !48
  %eq17 = icmp eq i64 %sig16, 4, !dbg !48
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !48
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !48
  br i1 %cond19, label %then20, label %else21, !dbg !48

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !49

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !49

merge22:                                          ; preds = %else21
  %sig23 = load i64, ptr %sig, align 8, !dbg !49
  %eq24 = icmp eq i64 %sig23, 5, !dbg !49
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !49
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !49
  br i1 %cond26, label %then27, label %else28, !dbg !49

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !50

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !50

merge29:                                          ; preds = %else28
  %sig30 = load i64, ptr %sig, align 8, !dbg !50
  %eq31 = icmp eq i64 %sig30, 6, !dbg !50
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !50
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !50
  br i1 %cond33, label %then34, label %else35, !dbg !50

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !51

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !51

merge36:                                          ; preds = %else35
  %sig37 = load i64, ptr %sig, align 8, !dbg !51
  %eq38 = icmp eq i64 %sig37, 7, !dbg !51
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !51
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !51
  br i1 %cond40, label %then41, label %else42, !dbg !51

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !52

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !52

merge43:                                          ; preds = %else42
  %sig44 = load i64, ptr %sig, align 8, !dbg !52
  %eq45 = icmp eq i64 %sig44, 8, !dbg !52
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !52
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !52
  br i1 %cond47, label %then48, label %else49, !dbg !52

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !53

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !53

merge50:                                          ; preds = %else49
  %sig51 = load i64, ptr %sig, align 8, !dbg !53
  %eq52 = icmp eq i64 %sig51, 9, !dbg !53
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !53
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !53
  br i1 %cond54, label %then55, label %else56, !dbg !53

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !54

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !54

merge57:                                          ; preds = %else56
  %sig58 = load i64, ptr %sig, align 8, !dbg !54
  %eq59 = icmp eq i64 %sig58, 10, !dbg !54
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !54
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !54
  br i1 %cond61, label %then62, label %else63, !dbg !54

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !55

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !55

merge64:                                          ; preds = %else63
  %sig65 = load i64, ptr %sig, align 8, !dbg !55
  %eq66 = icmp eq i64 %sig65, 11, !dbg !55
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !55
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !55
  br i1 %cond68, label %then69, label %else70, !dbg !55

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !56

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !56

merge71:                                          ; preds = %else70
  %sig72 = load i64, ptr %sig, align 8, !dbg !56
  %eq73 = icmp eq i64 %sig72, 12, !dbg !56
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !56
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !56
  br i1 %cond75, label %then76, label %else77, !dbg !56

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !57

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !57

merge78:                                          ; preds = %else77
  %sig79 = load i64, ptr %sig, align 8, !dbg !57
  %eq80 = icmp eq i64 %sig79, 13, !dbg !57
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !57
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !57
  br i1 %cond82, label %then83, label %else84, !dbg !57

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !58

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !58

merge85:                                          ; preds = %else84
  %sig86 = load i64, ptr %sig, align 8, !dbg !58
  %eq87 = icmp eq i64 %sig86, 14, !dbg !58
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !58
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !58
  br i1 %cond89, label %then90, label %else91, !dbg !58

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !59

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !59

merge92:                                          ; preds = %else91
  %sig93 = load i64, ptr %sig, align 8, !dbg !59
  %eq94 = icmp eq i64 %sig93, 15, !dbg !59
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !59
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !59
  br i1 %cond96, label %then97, label %else98, !dbg !59

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !60

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !60

merge99:                                          ; preds = %else98
  %sig100 = load i64, ptr %sig, align 8, !dbg !60
  %eq101 = icmp eq i64 %sig100, 30, !dbg !60
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !60
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !60
  br i1 %cond103, label %then104, label %else105, !dbg !60

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !61

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !61

merge106:                                         ; preds = %else105
  %sig107 = load i64, ptr %sig, align 8, !dbg !61
  %eq108 = icmp eq i64 %sig107, 31, !dbg !61
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !61
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !61
  br i1 %cond110, label %then111, label %else112, !dbg !61

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !62

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !62

merge113:                                         ; preds = %else112
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !63
}

define i64 @proc_signal_number(ptr %0) !dbg !64 {
entry:
  %name = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %name, align 8, !dbg !63
  %name1 = load ptr, ptr %name, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !63
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !63
  %cond = trunc i64 %streq to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 1, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !65
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !65
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !65
  %cond5 = trunc i64 %streq4 to i1, !dbg !65
  br i1 %cond5, label %then6, label %else7, !dbg !65

then6:                                            ; preds = %merge
  ret i64 2, !dbg !66

else7:                                            ; preds = %merge
  br label %merge8, !dbg !66

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !66
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !66
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !66
  %cond12 = trunc i64 %streq11 to i1, !dbg !66
  br i1 %cond12, label %then13, label %else14, !dbg !66

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !67

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !67

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !67
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !67
  %cond19 = trunc i64 %streq18 to i1, !dbg !67
  br i1 %cond19, label %then20, label %else21, !dbg !67

then20:                                           ; preds = %merge15
  ret i64 4, !dbg !68

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !68

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !68
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !68
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !68
  %cond26 = trunc i64 %streq25 to i1, !dbg !68
  br i1 %cond26, label %then27, label %else28, !dbg !68

then27:                                           ; preds = %merge22
  ret i64 5, !dbg !69

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !69

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !69
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !69
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !69
  %cond33 = trunc i64 %streq32 to i1, !dbg !69
  br i1 %cond33, label %then34, label %else35, !dbg !69

then34:                                           ; preds = %merge29
  ret i64 6, !dbg !70

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !70

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !70
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !70
  %cond40 = trunc i64 %streq39 to i1, !dbg !70
  br i1 %cond40, label %then41, label %else42, !dbg !70

then41:                                           ; preds = %merge36
  ret i64 7, !dbg !71

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !71

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !71
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !71
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !71
  %cond47 = trunc i64 %streq46 to i1, !dbg !71
  br i1 %cond47, label %then48, label %else49, !dbg !71

then48:                                           ; preds = %merge43
  ret i64 8, !dbg !72

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !72

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !72
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !72
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !72
  %cond54 = trunc i64 %streq53 to i1, !dbg !72
  br i1 %cond54, label %then55, label %else56, !dbg !72

then55:                                           ; preds = %merge50
  ret i64 9, !dbg !73

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !73

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !73
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !73
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !73
  %cond61 = trunc i64 %streq60 to i1, !dbg !73
  br i1 %cond61, label %then62, label %else63, !dbg !73

then62:                                           ; preds = %merge57
  ret i64 10, !dbg !74

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !74

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !74
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !74
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !74
  %cond68 = trunc i64 %streq67 to i1, !dbg !74
  br i1 %cond68, label %then69, label %else70, !dbg !74

then69:                                           ; preds = %merge64
  ret i64 11, !dbg !75

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !75

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !75
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !75
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !75
  %cond75 = trunc i64 %streq74 to i1, !dbg !75
  br i1 %cond75, label %then76, label %else77, !dbg !75

then76:                                           ; preds = %merge71
  ret i64 12, !dbg !76

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !76

merge78:                                          ; preds = %else77
  %name79 = load ptr, ptr %name, align 8, !dbg !76
  %v.i6480 = ptrtoint ptr %name79 to i64, !dbg !76
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !76
  %cond82 = trunc i64 %streq81 to i1, !dbg !76
  br i1 %cond82, label %then83, label %else84, !dbg !76

then83:                                           ; preds = %merge78
  ret i64 13, !dbg !77

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !77

merge85:                                          ; preds = %else84
  %name86 = load ptr, ptr %name, align 8, !dbg !77
  %v.i6487 = ptrtoint ptr %name86 to i64, !dbg !77
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !77
  %cond89 = trunc i64 %streq88 to i1, !dbg !77
  br i1 %cond89, label %then90, label %else91, !dbg !77

then90:                                           ; preds = %merge85
  ret i64 14, !dbg !78

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !78

merge92:                                          ; preds = %else91
  %name93 = load ptr, ptr %name, align 8, !dbg !78
  %v.i6494 = ptrtoint ptr %name93 to i64, !dbg !78
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !78
  %cond96 = trunc i64 %streq95 to i1, !dbg !78
  br i1 %cond96, label %then97, label %else98, !dbg !78

then97:                                           ; preds = %merge92
  ret i64 15, !dbg !79

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !79

merge99:                                          ; preds = %else98
  %name100 = load ptr, ptr %name, align 8, !dbg !79
  %v.i64101 = ptrtoint ptr %name100 to i64, !dbg !79
  %streq102 = call i64 @str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !79
  %cond103 = trunc i64 %streq102 to i1, !dbg !79
  br i1 %cond103, label %then104, label %else105, !dbg !79

then104:                                          ; preds = %merge99
  ret i64 30, !dbg !80

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !80

merge106:                                         ; preds = %else105
  %name107 = load ptr, ptr %name, align 8, !dbg !80
  %v.i64108 = ptrtoint ptr %name107 to i64, !dbg !80
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !80
  %cond110 = trunc i64 %streq109 to i1, !dbg !80
  br i1 %cond110, label %then111, label %else112, !dbg !80

then111:                                          ; preds = %merge106
  ret i64 31, !dbg !81

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !81

merge113:                                         ; preds = %else112
  ret i64 -1, !dbg !82
}

declare i64 @str_eq(ptr, ptr)

define ptr @proc_env_parse_kv(ptr %0) !dbg !83 {
entry:
  %line = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %line, align 8, !dbg !82
  %line1 = load ptr, ptr %line, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !84
  %call = call i64 @len(i64 %v.i64), !dbg !84
  %i = alloca i64, align 8, !dbg !84
  store i64 0, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !84
  %cmp = icmp slt i64 %i2, %call, !dbg !84
  br i1 %cmp, label %for.body, label %for.end, !dbg !84

for.body:                                         ; preds = %for.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !84
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !84
  %i5 = load i64, ptr %i, align 8, !dbg !84
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !84
  %eq = icmp eq i64 %chr, 61, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !85
  %i.next = add i64 %i.cur, 1, !dbg !85
  store i64 %i.next, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !86

then:                                             ; preds = %for.body
  %line6 = load ptr, ptr %line, align 8, !dbg !85
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !85
  %i8 = load i64, ptr %i, align 8, !dbg !85
  %call9 = call ptr @slice(i64 %v.i647, i64 0, i64 %i8), !dbg !85
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !85
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85

else:                                             ; preds = %for.body
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  br label %for.inc, !dbg !85
}

declare ptr @slice(ptr, i64, i64)

define ptr @proc_env_parse_value(ptr %0) !dbg !87 {
entry:
  %line = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %line, align 8, !dbg !86
  %line1 = load ptr, ptr %line, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !88
  %call = call i64 @len(i64 %v.i64), !dbg !88
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !88
  %cmp = icmp slt i64 %i2, %call, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !88
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !88
  %i5 = load i64, ptr %i, align 8, !dbg !88
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !88
  %eq = icmp eq i64 %chr, 61, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !89
  %i.next = add i64 %i.cur, 1, !dbg !89
  store i64 %i.next, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !90

then:                                             ; preds = %for.body
  %line6 = load ptr, ptr %line, align 8, !dbg !89
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !89
  %i8 = load i64, ptr %i, align 8, !dbg !89
  %add = add i64 %i8, 1, !dbg !89
  %line9 = load ptr, ptr %line, align 8, !dbg !89
  %v.i6410 = ptrtoint ptr %line9 to i64, !dbg !89
  %call11 = call i64 @len(i64 %v.i6410), !dbg !89
  %call12 = call ptr @slice(i64 %v.i647, i64 %add, i64 %call11), !dbg !89
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !89
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !89
  ret ptr %ret.ptr, !dbg !89

else:                                             ; preds = %for.body
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  br label %for.inc, !dbg !89
}

define ptr @proc_env_format(ptr %0, ptr %1) !dbg !91 {
entry:
  %key = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %key, align 8, !dbg !90
  %val = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %val, align 8, !dbg !90
  %key1 = load ptr, ptr %key, align 8, !dbg !92
  %concat = call ptr @__vela_string_concat(ptr %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !92
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !92
  %val2 = load ptr, ptr %val, align 8, !dbg !92
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %val2), !dbg !92
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !92
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92
}

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @proc_env_is_valid_key(ptr %0) !dbg !93 {
entry:
  %key = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %key, align 8, !dbg !92
  %key1 = load ptr, ptr %key, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !92
  %call = call i64 @len(i64 %v.i64), !dbg !92
  %eq = icmp eq i64 %call, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i1 false, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %key2 = load ptr, ptr %key, align 8, !dbg !94
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !94
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !94
  %call4 = call i1 @proc_is_digit_byte(i64 %chr), !dbg !94
  %p.nat = zext i1 %call4 to i64, !dbg !94
  %cond5 = trunc i64 %p.nat to i1, !dbg !94
  br i1 %cond5, label %then6, label %else7, !dbg !94

then6:                                            ; preds = %merge
  ret i1 false, !dbg !95

else7:                                            ; preds = %merge
  br label %merge8, !dbg !95

merge8:                                           ; preds = %else7
  %key9 = load ptr, ptr %key, align 8, !dbg !96
  %v.i6410 = ptrtoint ptr %key9 to i64, !dbg !96
  %call11 = call i64 @len(i64 %v.i6410), !dbg !96
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.cond:                                         ; preds = %for.inc, %merge8
  %i12 = load i64, ptr %i, align 8, !dbg !96
  %cmp = icmp slt i64 %i12, %call11, !dbg !96
  br i1 %cmp, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  %key13 = load ptr, ptr %key, align 8, !dbg !96
  %v.i6414 = ptrtoint ptr %key13 to i64, !dbg !96
  %i15 = load i64, ptr %i, align 8, !dbg !96
  %chr16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !96
  %call17 = call i1 @proc_is_env_char(i64 %chr16), !dbg !96
  %p.nat18 = zext i1 %call17 to i64, !dbg !96
  %not.cmp = icmp eq i64 %p.nat18, 0, !dbg !96
  %not = zext i1 %not.cmp to i64, !dbg !96
  %cond19 = trunc i64 %not to i1, !dbg !96
  br i1 %cond19, label %then20, label %else21, !dbg !96

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !97
  %i.next = add i64 %i.cur, 1, !dbg !97
  store i64 %i.next, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !98

then20:                                           ; preds = %for.body
  ret i1 false, !dbg !97

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !97

merge22:                                          ; preds = %else21
  br label %for.inc, !dbg !97
}

define i1 @proc_pid_valid(i64 %0) !dbg !99 {
entry:
  %pid = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %pid, align 8, !dbg !98
  %pid1 = load i64, ptr %pid, align 8, !dbg !98
  %gt = icmp sgt i64 %pid1, 0, !dbg !98
  %gt.i64 = zext i1 %gt to i64, !dbg !98
  %cond = trunc i64 %gt.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i1 true, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  ret i1 false, !dbg !101
}

define ptr @proc_status_describe(i64 %0, i1 %1) !dbg !102 {
entry:
  %exit_code = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %exit_code, align 8, !dbg !101
  %signaled = alloca i64, align 8, !dbg !101
  %p.nat = zext i1 %1 to i64, !dbg !101
  store i64 %p.nat, ptr %signaled, align 8, !dbg !101
  %signaled1 = load i64, ptr %signaled, align 8, !dbg !101
  %cond = trunc i64 %signaled1 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  %exit_code2 = load i64, ptr %exit_code, align 8, !dbg !101
  %ge = icmp sge i64 %exit_code2, 128, !dbg !101
  %ge.i64 = zext i1 %ge to i64, !dbg !101
  %and.l = trunc i64 %ge.i64 to i1, !dbg !101
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %exit_code51 = load i64, ptr %exit_code, align 8, !dbg !108
  %eq = icmp eq i64 %exit_code51, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond52, label %then53, label %else54, !dbg !108

and.rhs:                                          ; preds = %then
  %exit_code3 = load i64, ptr %exit_code, align 8, !dbg !101
  %lt = icmp slt i64 %exit_code3, 256, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %and.r = trunc i64 %lt.i64 to i1, !dbg !101
  br label %and.merge, !dbg !101

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i64, %and.rhs ], !dbg !101
  %cond4 = trunc i64 %and to i1, !dbg !101
  br i1 %cond4, label %then5, label %else6, !dbg !101

then5:                                            ; preds = %and.merge
  %exit_code8 = load i64, ptr %exit_code, align 8, !dbg !109
  %sub = sub i64 %exit_code8, 128, !dbg !109
  %sig_num = alloca i64, align 8, !dbg !109
  store i64 %sub, ptr %sig_num, align 8, !dbg !109
    #dbg_declare(ptr %sig_num, !104, !DIExpression(), !110)
  %call = call ptr @proc_signal_name(i64 %sub), !dbg !111
  %r.nat = ptrtoint ptr %call to i64, !dbg !111
  %sig_name = alloca i64, align 8, !dbg !111
  store i64 %r.nat, ptr %sig_name, align 8, !dbg !111
    #dbg_declare(ptr %sig_name, !106, !DIExpression(), !112)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !111
  %cond9 = trunc i64 %streq to i1, !dbg !111
  br i1 %cond9, label %then10, label %else11, !dbg !111

else6:                                            ; preds = %and.merge
  br label %merge7, !dbg !113

merge7:                                           ; preds = %else6
  %exit_code16 = load i64, ptr %exit_code, align 8, !dbg !113
  %gt = icmp sgt i64 %exit_code16, 0, !dbg !113
  %gt.i64 = zext i1 %gt to i64, !dbg !113
  %and.l17 = trunc i64 %gt.i64 to i1, !dbg !113
  br i1 %and.l17, label %and.rhs18, label %and.merge19, !dbg !113

then10:                                           ; preds = %then5
  %istr = call ptr @__vela_i64_to_string(i64 %sub), !dbg !114
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !114
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !114
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !114
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !114
  ret ptr %ret.ptr, !dbg !114

else11:                                           ; preds = %then5
  br label %merge12, !dbg !114

merge12:                                          ; preds = %else11
  %concat13 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %r.nat), !dbg !113
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !113
  %ret.ptr15 = inttoptr i64 %concat.i6414 to ptr, !dbg !113
  ret ptr %ret.ptr15, !dbg !113

and.rhs18:                                        ; preds = %merge7
  %exit_code20 = load i64, ptr %exit_code, align 8, !dbg !113
  %le = icmp sle i64 %exit_code20, 15, !dbg !113
  %le.i64 = zext i1 %le to i64, !dbg !113
  %and.r21 = trunc i64 %le.i64 to i1, !dbg !113
  br label %and.merge19, !dbg !113

and.merge19:                                      ; preds = %and.rhs18, %merge7
  %and22 = phi i64 [ 0, %merge7 ], [ %le.i64, %and.rhs18 ], !dbg !113
  %cond23 = trunc i64 %and22 to i1, !dbg !113
  br i1 %cond23, label %then24, label %else25, !dbg !113

then24:                                           ; preds = %and.merge19
  %exit_code27 = load i64, ptr %exit_code, align 8, !dbg !115
  %call28 = call ptr @proc_signal_name(i64 %exit_code27), !dbg !115
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !115
  %sig_name30 = alloca i64, align 8, !dbg !115
  store i64 %r.nat29, ptr %sig_name30, align 8, !dbg !115
    #dbg_declare(ptr %sig_name30, !107, !DIExpression(), !116)
  %streq31 = call i64 @str_eq(i64 %r.nat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !115
  %cond32 = trunc i64 %streq31 to i1, !dbg !115
  br i1 %cond32, label %then33, label %else34, !dbg !115

else25:                                           ; preds = %and.merge19
  br label %merge26, !dbg !117

merge26:                                          ; preds = %else25
  %exit_code45 = load i64, ptr %exit_code, align 8, !dbg !108
  %istr46 = call ptr @__vela_i64_to_string(i64 %exit_code45), !dbg !108
  %istr.i6447 = ptrtoint ptr %istr46 to i64, !dbg !108
  %concat48 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %istr.i6447), !dbg !108
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !108
  %ret.ptr50 = inttoptr i64 %concat.i6449 to ptr, !dbg !108
  ret ptr %ret.ptr50, !dbg !108

then33:                                           ; preds = %then24
  %exit_code36 = load i64, ptr %exit_code, align 8, !dbg !118
  %istr37 = call ptr @__vela_i64_to_string(i64 %exit_code36), !dbg !118
  %istr.i6438 = ptrtoint ptr %istr37 to i64, !dbg !118
  %concat39 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %istr.i6438), !dbg !118
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !118
  %ret.ptr41 = inttoptr i64 %concat.i6440 to ptr, !dbg !118
  ret ptr %ret.ptr41, !dbg !118

else34:                                           ; preds = %then24
  br label %merge35, !dbg !118

merge35:                                          ; preds = %else34
  %concat42 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %r.nat29), !dbg !117
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !117
  %ret.ptr44 = inttoptr i64 %concat.i6443 to ptr, !dbg !117
  ret ptr %ret.ptr44, !dbg !117

then53:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !119

else54:                                           ; preds = %merge
  br label %merge55, !dbg !119

merge55:                                          ; preds = %else54
  %exit_code56 = load i64, ptr %exit_code, align 8, !dbg !120
  %istr57 = call ptr @__vela_i64_to_string(i64 %exit_code56), !dbg !120
  %istr.i6458 = ptrtoint ptr %istr57 to i64, !dbg !120
  %concat59 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %istr.i6458), !dbg !120
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !120
  %ret.ptr61 = inttoptr i64 %concat.i6460 to ptr, !dbg !120
  ret ptr %ret.ptr61, !dbg !120
}

declare ptr @__vela_i64_to_string(i64)

define ptr @proc_command_format(ptr %0, ptr %1) !dbg !121 {
entry:
  %cmd = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %cmd, align 8, !dbg !120
  %args = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %args, align 8, !dbg !120
  %args1 = load ptr, ptr %args, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %args1 to i64, !dbg !120
  %call = call i64 @len(i64 %v.i64), !dbg !120
  %eq = icmp eq i64 %call, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %cmd2 = load ptr, ptr %cmd, align 8, !dbg !122
  %v.i643 = ptrtoint ptr %cmd2 to i64, !dbg !122
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %cmd4 = load ptr, ptr %cmd, align 8, !dbg !123
  %concat = call ptr @__vela_string_concat(ptr %cmd4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !123
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !123
  %args5 = load ptr, ptr %args, align 8, !dbg !123
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %args5), !dbg !123
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !123
  %ret.ptr8 = inttoptr i64 %concat.i647 to ptr, !dbg !123
  ret ptr %ret.ptr8, !dbg !123
}

define ptr @proc_command_escape_arg(ptr %0) !dbg !124 {
entry:
  %arg = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %arg, align 8, !dbg !123
  %arg1 = load ptr, ptr %arg, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %arg1 to i64, !dbg !123
  %call = call i64 @len(i64 %v.i64), !dbg !123
  %eq = icmp eq i64 %call, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %needs_quote = alloca i64, align 8, !dbg !132
  store i64 0, ptr %needs_quote, align 8, !dbg !132
    #dbg_declare(ptr %needs_quote, !126, !DIExpression(), !133)
  %arg2 = load ptr, ptr %arg, align 8, !dbg !134
  %v.i643 = ptrtoint ptr %arg2 to i64, !dbg !134
  %call4 = call i64 @len(i64 %v.i643), !dbg !134
  %i = alloca i64, align 8, !dbg !134
  store i64 0, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !134
  %cmp = icmp slt i64 %i5, %call4, !dbg !134
  br i1 %cmp, label %for.body, label %for.end, !dbg !134

for.body:                                         ; preds = %for.cond
  %arg6 = load ptr, ptr %arg, align 8, !dbg !134
  %v.i647 = ptrtoint ptr %arg6 to i64, !dbg !134
  %i8 = load i64, ptr %i, align 8, !dbg !134
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !134
  %call9 = call i1 @proc_is_safe_shell_byte(i64 %chr), !dbg !134
  %p.nat = zext i1 %call9 to i64, !dbg !134
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %cond10 = trunc i64 %not to i1, !dbg !134
  br i1 %cond10, label %then11, label %else12, !dbg !134

for.inc:                                          ; preds = %merge13
  %i.cur = load i64, ptr %i, align 8, !dbg !135
  %i.next = add i64 %i.cur, 1, !dbg !135
  store i64 %i.next, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.end:                                          ; preds = %for.cond
  %needs_quote14 = load i64, ptr %needs_quote, align 8, !dbg !135
  %not.cmp15 = icmp eq i64 %needs_quote14, 0, !dbg !135
  %not16 = zext i1 %not.cmp15 to i64, !dbg !135
  %cond17 = trunc i64 %not16 to i1, !dbg !135
  br i1 %cond17, label %then18, label %else19, !dbg !135

then11:                                           ; preds = %for.body
  store i64 1, ptr %needs_quote, align 8, !dbg !135
  br label %merge13, !dbg !135

else12:                                           ; preds = %for.body
  br label %merge13, !dbg !135

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ 1, %then11 ], [ 0, %else12 ], !dbg !135
  br label %for.inc, !dbg !135

then18:                                           ; preds = %for.end
  %arg21 = load ptr, ptr %arg, align 8, !dbg !136
  %v.i6422 = ptrtoint ptr %arg21 to i64, !dbg !136
  %ret.ptr = inttoptr i64 %v.i6422 to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136

else19:                                           ; preds = %for.end
  br label %merge20, !dbg !136

merge20:                                          ; preds = %else19
  %result = alloca ptr, align 8, !dbg !137
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !137
    #dbg_declare(ptr %result, !127, !DIExpression(), !138)
  %arg23 = load ptr, ptr %arg, align 8, !dbg !139
  %v.i6424 = ptrtoint ptr %arg23 to i64, !dbg !139
  %call25 = call i64 @len(i64 %v.i6424), !dbg !139
  %i26 = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i26, align 8, !dbg !139
  br label %for.cond27, !dbg !139

for.cond27:                                       ; preds = %for.inc29, %merge20
  %i31 = load i64, ptr %i26, align 8, !dbg !139
  %cmp32 = icmp slt i64 %i31, %call25, !dbg !139
  br i1 %cmp32, label %for.body28, label %for.end30, !dbg !139

for.body28:                                       ; preds = %for.cond27
  %arg33 = load ptr, ptr %arg, align 8, !dbg !140
  %v.i6434 = ptrtoint ptr %arg33 to i64, !dbg !140
  %i35 = load i64, ptr %i26, align 8, !dbg !140
  %chr36 = call i64 @byte_at(i64 %v.i6434, i64 %i35), !dbg !140
  %b = alloca i64, align 8, !dbg !140
  store i64 %chr36, ptr %b, align 8, !dbg !140
    #dbg_declare(ptr %b, !128, !DIExpression(), !141)
  %eq37 = icmp eq i64 %chr36, 39, !dbg !140
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !140
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !140
  br i1 %cond39, label %then40, label %else41, !dbg !140

for.inc29:                                        ; preds = %merge42
  %i.cur53 = load i64, ptr %i26, align 8, !dbg !142
  %i.next54 = add i64 %i.cur53, 1, !dbg !142
  store i64 %i.next54, ptr %i26, align 8, !dbg !142
  br label %for.cond27, !dbg !142

for.end30:                                        ; preds = %for.cond27
  %result55 = load ptr, ptr %result, align 8, !dbg !143
  %concat56 = call ptr @__vela_string_concat(ptr %result55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !143
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !143
  store i64 %concat.i6457, ptr %result, align 8, !dbg !143
  %result58 = load ptr, ptr %result, align 8, !dbg !144
  %v.i6459 = ptrtoint ptr %result58 to i64, !dbg !144
  %ret.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !144
  ret ptr %ret.ptr60, !dbg !144

then40:                                           ; preds = %for.body28
  %sq_escape = alloca i64, align 8, !dbg !145
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %sq_escape, align 8, !dbg !145
    #dbg_declare(ptr %sq_escape, !129, !DIExpression(), !146)
  %result43 = load ptr, ptr %result, align 8, !dbg !147
  %concat = call ptr @__vela_string_concat(ptr %result43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !147
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !147
  store i64 %concat.i64, ptr %result, align 8, !dbg !147
  br label %merge42, !dbg !147

else41:                                           ; preds = %for.body28
  %arg44 = load ptr, ptr %arg, align 8, !dbg !148
  %v.i6445 = ptrtoint ptr %arg44 to i64, !dbg !148
  %i46 = load i64, ptr %i26, align 8, !dbg !148
  %i47 = load i64, ptr %i26, align 8, !dbg !148
  %add = add i64 %i47, 1, !dbg !148
  %call48 = call ptr @slice(i64 %v.i6445, i64 %i46, i64 %add), !dbg !148
  %r.nat = ptrtoint ptr %call48 to i64, !dbg !148
  %ch = alloca i64, align 8, !dbg !148
  store i64 %r.nat, ptr %ch, align 8, !dbg !148
    #dbg_declare(ptr %ch, !130, !DIExpression(), !149)
  %result49 = load ptr, ptr %result, align 8, !dbg !142
  %concat50 = call ptr @__vela_string_concat(ptr %result49, i64 %r.nat), !dbg !142
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !142
  store i64 %concat.i6451, ptr %result, align 8, !dbg !142
  br label %merge42, !dbg !142

merge42:                                          ; preds = %else41, %then40
  %ifval52 = phi i64 [ %concat.i64, %then40 ], [ %concat.i6451, %else41 ], !dbg !142
  br label %for.inc29, !dbg !142
}

define i64 @proc_signal_exit_code(i64 %0) !dbg !150 {
entry:
  %sig = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %sig, align 8, !dbg !144
  %sig1 = load i64, ptr %sig, align 8, !dbg !151
  %add = add i64 128, %sig1, !dbg !151
  ret i64 %add, !dbg !151
}

define i1 @proc_is_signal_exit(i64 %0) !dbg !152 {
entry:
  %code = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %code, align 8, !dbg !151
  %code1 = load i64, ptr %code, align 8, !dbg !151
  %ge = icmp sge i64 %code1, 128, !dbg !151
  %ge.i64 = zext i1 %ge to i64, !dbg !151
  %and.l = trunc i64 %ge.i64 to i1, !dbg !151
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !151

and.rhs:                                          ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !151
  %lt = icmp slt i64 %code2, 256, !dbg !151
  %lt.i64 = zext i1 %lt to i64, !dbg !151
  %and.r = trunc i64 %lt.i64 to i1, !dbg !151
  br label %and.merge, !dbg !151

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ], !dbg !151
  %cond = trunc i64 %and to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !153

else:                                             ; preds = %and.merge
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  ret i1 false, !dbg !154
}

define i64 @proc_signal_from_exit(i64 %0) !dbg !155 {
entry:
  %code = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %code, align 8, !dbg !154
  %code1 = load i64, ptr %code, align 8, !dbg !154
  %ge = icmp sge i64 %code1, 128, !dbg !154
  %ge.i64 = zext i1 %ge to i64, !dbg !154
  %and.l = trunc i64 %ge.i64 to i1, !dbg !154
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !154

and.rhs:                                          ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !154
  %lt = icmp slt i64 %code2, 256, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %and.r = trunc i64 %lt.i64 to i1, !dbg !154
  br label %and.merge, !dbg !154

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ], !dbg !154
  %cond = trunc i64 %and to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %and.merge
  %code3 = load i64, ptr %code, align 8, !dbg !156
  %sub = sub i64 %code3, 128, !dbg !156
  ret i64 %sub, !dbg !156

else:                                             ; preds = %and.merge
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  ret i64 -1, !dbg !157
}

define i1 @proc_command_valid(ptr %0) !dbg !158 {
entry:
  %cmd = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %cmd, align 8, !dbg !157
  %cmd1 = load ptr, ptr %cmd, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %cmd1 to i64, !dbg !157
  %call = call i64 @len(i64 %v.i64), !dbg !157
  %eq = icmp eq i64 %call, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i1 false, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %cmd2 = load ptr, ptr %cmd, align 8, !dbg !160
  %v.i643 = ptrtoint ptr %cmd2 to i64, !dbg !160
  %call4 = call i64 @len(i64 %v.i643), !dbg !160
  %i = alloca i64, align 8, !dbg !160
  store i64 0, ptr %i, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !160
  %cmp = icmp slt i64 %i5, %call4, !dbg !160
  br i1 %cmp, label %for.body, label %for.end, !dbg !160

for.body:                                         ; preds = %for.cond
  %cmd6 = load ptr, ptr %cmd, align 8, !dbg !160
  %v.i647 = ptrtoint ptr %cmd6 to i64, !dbg !160
  %i8 = load i64, ptr %i, align 8, !dbg !160
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !160
  %eq9 = icmp eq i64 %chr, 0, !dbg !160
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !160
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !160
  br i1 %cond11, label %then12, label %else13, !dbg !160

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !161
  %i.next = add i64 %i.cur, 1, !dbg !161
  store i64 %i.next, ptr %i, align 8, !dbg !161
  br label %for.cond, !dbg !161

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !162

then12:                                           ; preds = %for.body
  ret i1 false, !dbg !161

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !161

merge14:                                          ; preds = %else13
  br label %for.inc, !dbg !161
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/process.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_eq_impl", linkageName: "str_eq_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 11, column: 29, scope: !2)
!6 = !DILocation(line: 12, column: 5, scope: !2)
!7 = !DILocation(line: 13, column: 27, scope: !2)
!8 = !DILocation(line: 15, column: 5, scope: !2)
!9 = distinct !DISubprogram(name: "proc_is_upper_byte", linkageName: "proc_is_upper_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 20, column: 30, scope: !9)
!11 = !DILocation(line: 21, column: 5, scope: !9)
!12 = distinct !DISubprogram(name: "proc_is_lower_byte", linkageName: "proc_is_lower_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 26, column: 31, scope: !12)
!14 = !DILocation(line: 27, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "proc_is_digit_byte", linkageName: "proc_is_digit_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 32, column: 30, scope: !15)
!17 = !DILocation(line: 33, column: 5, scope: !15)
!18 = distinct !DISubprogram(name: "proc_is_env_char", linkageName: "proc_is_env_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 38, column: 32, scope: !18)
!20 = !DILocation(line: 39, column: 32, scope: !18)
!21 = !DILocation(line: 40, column: 32, scope: !18)
!22 = !DILocation(line: 41, column: 18, scope: !18)
!23 = !DILocation(line: 42, column: 5, scope: !18)
!24 = distinct !DISubprogram(name: "proc_is_safe_shell_byte", linkageName: "proc_is_safe_shell_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 47, column: 32, scope: !24)
!26 = !DILocation(line: 48, column: 32, scope: !24)
!27 = !DILocation(line: 49, column: 32, scope: !24)
!28 = !DILocation(line: 51, column: 18, scope: !24)
!29 = !DILocation(line: 52, column: 18, scope: !24)
!30 = !DILocation(line: 53, column: 18, scope: !24)
!31 = !DILocation(line: 54, column: 18, scope: !24)
!32 = !DILocation(line: 55, column: 18, scope: !24)
!33 = !DILocation(line: 56, column: 18, scope: !24)
!34 = !DILocation(line: 57, column: 18, scope: !24)
!35 = !DILocation(line: 58, column: 18, scope: !24)
!36 = !DILocation(line: 59, column: 5, scope: !24)
!37 = distinct !DISubprogram(name: "proc_is_success", linkageName: "proc_is_success", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 68, column: 9, scope: !37)
!39 = !DILocation(line: 70, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "proc_exit_code_name", linkageName: "proc_exit_code_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 75, column: 9, scope: !40)
!42 = !DILocation(line: 78, column: 9, scope: !40)
!43 = !DILocation(line: 81, column: 9, scope: !40)
!44 = !DILocation(line: 83, column: 5, scope: !40)
!45 = distinct !DISubprogram(name: "proc_signal_name", linkageName: "proc_signal_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 92, column: 19, scope: !45)
!47 = !DILocation(line: 93, column: 19, scope: !45)
!48 = !DILocation(line: 94, column: 19, scope: !45)
!49 = !DILocation(line: 95, column: 19, scope: !45)
!50 = !DILocation(line: 96, column: 19, scope: !45)
!51 = !DILocation(line: 97, column: 19, scope: !45)
!52 = !DILocation(line: 98, column: 19, scope: !45)
!53 = !DILocation(line: 99, column: 19, scope: !45)
!54 = !DILocation(line: 100, column: 19, scope: !45)
!55 = !DILocation(line: 101, column: 20, scope: !45)
!56 = !DILocation(line: 102, column: 20, scope: !45)
!57 = !DILocation(line: 103, column: 20, scope: !45)
!58 = !DILocation(line: 104, column: 20, scope: !45)
!59 = !DILocation(line: 105, column: 20, scope: !45)
!60 = !DILocation(line: 106, column: 20, scope: !45)
!61 = !DILocation(line: 107, column: 20, scope: !45)
!62 = !DILocation(line: 108, column: 20, scope: !45)
!63 = !DILocation(line: 109, column: 5, scope: !45)
!64 = distinct !DISubprogram(name: "proc_signal_number", linkageName: "proc_signal_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 114, column: 27, scope: !64)
!66 = !DILocation(line: 115, column: 27, scope: !64)
!67 = !DILocation(line: 116, column: 28, scope: !64)
!68 = !DILocation(line: 117, column: 27, scope: !64)
!69 = !DILocation(line: 118, column: 28, scope: !64)
!70 = !DILocation(line: 119, column: 28, scope: !64)
!71 = !DILocation(line: 120, column: 27, scope: !64)
!72 = !DILocation(line: 121, column: 27, scope: !64)
!73 = !DILocation(line: 122, column: 28, scope: !64)
!74 = !DILocation(line: 123, column: 27, scope: !64)
!75 = !DILocation(line: 124, column: 28, scope: !64)
!76 = !DILocation(line: 125, column: 27, scope: !64)
!77 = !DILocation(line: 126, column: 28, scope: !64)
!78 = !DILocation(line: 127, column: 28, scope: !64)
!79 = !DILocation(line: 128, column: 28, scope: !64)
!80 = !DILocation(line: 129, column: 28, scope: !64)
!81 = !DILocation(line: 130, column: 28, scope: !64)
!82 = !DILocation(line: 131, column: 5, scope: !64)
!83 = distinct !DISubprogram(name: "proc_env_parse_kv", linkageName: "proc_env_parse_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 139, column: 5, scope: !83)
!85 = !DILocation(line: 141, column: 13, scope: !83)
!86 = !DILocation(line: 144, column: 5, scope: !83)
!87 = distinct !DISubprogram(name: "proc_env_parse_value", linkageName: "proc_env_parse_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 148, column: 5, scope: !87)
!89 = !DILocation(line: 150, column: 13, scope: !87)
!90 = !DILocation(line: 153, column: 5, scope: !87)
!91 = distinct !DISubprogram(name: "proc_env_format", linkageName: "proc_env_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 157, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "proc_env_is_valid_key", linkageName: "proc_env_is_valid_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 162, column: 9, scope: !93)
!95 = !DILocation(line: 166, column: 9, scope: !93)
!96 = !DILocation(line: 168, column: 5, scope: !93)
!97 = !DILocation(line: 170, column: 13, scope: !93)
!98 = !DILocation(line: 173, column: 5, scope: !93)
!99 = distinct !DISubprogram(name: "proc_pid_valid", linkageName: "proc_pid_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 182, column: 9, scope: !99)
!101 = !DILocation(line: 184, column: 5, scope: !99)
!102 = distinct !DISubprogram(name: "proc_status_describe", linkageName: "proc_status_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !106, !107}
!104 = !DILocalVariable(name: "sig_num", scope: !102, file: !1, line: 194, type: !105)
!105 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!106 = !DILocalVariable(name: "sig_name", scope: !102, file: !1, line: 195, type: !105)
!107 = !DILocalVariable(name: "sig_name", scope: !102, file: !1, line: 202, type: !105)
!108 = !DILocation(line: 208, column: 9, scope: !102)
!109 = !DILocation(line: 194, column: 13, scope: !102)
!110 = !DILocation(line: 194, scope: !102)
!111 = !DILocation(line: 195, column: 13, scope: !102)
!112 = !DILocation(line: 195, scope: !102)
!113 = !DILocation(line: 199, column: 13, scope: !102)
!114 = !DILocation(line: 197, column: 17, scope: !102)
!115 = !DILocation(line: 202, column: 13, scope: !102)
!116 = !DILocation(line: 202, scope: !102)
!117 = !DILocation(line: 206, column: 13, scope: !102)
!118 = !DILocation(line: 204, column: 17, scope: !102)
!119 = !DILocation(line: 211, column: 9, scope: !102)
!120 = !DILocation(line: 213, column: 5, scope: !102)
!121 = distinct !DISubprogram(name: "proc_command_format", linkageName: "proc_command_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 222, column: 9, scope: !121)
!123 = !DILocation(line: 224, column: 5, scope: !121)
!124 = distinct !DISubprogram(name: "proc_command_escape_arg", linkageName: "proc_command_escape_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128, !129, !130}
!126 = !DILocalVariable(name: "needs_quote", scope: !124, file: !1, line: 232, type: !105)
!127 = !DILocalVariable(name: "result", scope: !124, file: !1, line: 243, type: !105)
!128 = !DILocalVariable(name: "b", scope: !124, file: !1, line: 245, type: !105)
!129 = !DILocalVariable(name: "sq_escape", scope: !124, file: !1, line: 248, type: !105)
!130 = !DILocalVariable(name: "ch", scope: !124, file: !1, line: 251, type: !105)
!131 = !DILocation(line: 229, column: 9, scope: !124)
!132 = !DILocation(line: 232, column: 5, scope: !124)
!133 = !DILocation(line: 232, scope: !124)
!134 = !DILocation(line: 233, column: 5, scope: !124)
!135 = !DILocation(line: 235, column: 25, scope: !124)
!136 = !DILocation(line: 239, column: 9, scope: !124)
!137 = !DILocation(line: 243, column: 5, scope: !124)
!138 = !DILocation(line: 243, scope: !124)
!139 = !DILocation(line: 244, column: 5, scope: !124)
!140 = !DILocation(line: 245, column: 9, scope: !124)
!141 = !DILocation(line: 245, scope: !124)
!142 = !DILocation(line: 252, column: 20, scope: !124)
!143 = !DILocation(line: 255, column: 12, scope: !124)
!144 = !DILocation(line: 256, column: 5, scope: !124)
!145 = !DILocation(line: 248, column: 13, scope: !124)
!146 = !DILocation(line: 248, scope: !124)
!147 = !DILocation(line: 249, column: 20, scope: !124)
!148 = !DILocation(line: 251, column: 13, scope: !124)
!149 = !DILocation(line: 251, scope: !124)
!150 = distinct !DISubprogram(name: "proc_signal_exit_code", linkageName: "proc_signal_exit_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 265, column: 5, scope: !150)
!152 = distinct !DISubprogram(name: "proc_is_signal_exit", linkageName: "proc_is_signal_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 271, column: 9, scope: !152)
!154 = !DILocation(line: 273, column: 5, scope: !152)
!155 = distinct !DISubprogram(name: "proc_signal_from_exit", linkageName: "proc_signal_from_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 279, column: 9, scope: !155)
!157 = !DILocation(line: 281, column: 5, scope: !155)
!158 = distinct !DISubprogram(name: "proc_command_valid", linkageName: "proc_command_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 287, column: 9, scope: !158)
!160 = !DILocation(line: 289, column: 5, scope: !158)
!161 = !DILocation(line: 291, column: 13, scope: !158)
!162 = !DILocation(line: 294, column: 5, scope: !158)

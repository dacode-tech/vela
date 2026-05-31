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

declare i64 @println(i64)

define internal i64 @str_eq_impl(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !tbaa !5
  %call = call i64 @len(i64 %a1)
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %call3 = call i64 @len(i64 %b2)
  %ne = icmp ne i64 %call, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !10, !tbaa !5
  %call5 = call i64 @len(i64 %a4), !dbg !10
  %i = alloca i64, align 8, !dbg !10
  store i64 0, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !10
  %cmp = icmp slt i64 %i6, %call5, !dbg !10
  br i1 %cmp, label %for.body, label %for.end, !dbg !10

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !10, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !10, !tbaa !5
  %chr = call i64 @byte_at(i64 %a7, i64 %i8), !dbg !10
  %b9 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !10, !tbaa !5
  %chr11 = call i64 @byte_at(i64 %b9, i64 %i10), !dbg !10
  %ne12 = icmp ne i64 %chr, %chr11, !dbg !10
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !10
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !10
  br i1 %cond14, label %then15, label %else16, !dbg !10

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !11
  %i.next = add i64 %i.cur, 1, !dbg !11
  store i64 %i.next, ptr %i, align 8, !dbg !11
  br label %for.cond, !dbg !11

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !12

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !11

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !11

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !11
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @proc_is_upper_byte(i64 %0) !dbg !13 {
entry:
  %b = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %b, align 8, !dbg !12
  %b1 = load i64, ptr %b, align 8, !dbg !12, !tbaa !5
  %ge = icmp sge i64 %b1, 65, !dbg !12
  %ge.i64 = zext i1 %ge to i64, !dbg !12
  %and.l = trunc i64 %ge.i64 to i1, !dbg !12
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !12

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !12, !tbaa !5
  %le = icmp sle i64 %b2, 90, !dbg !12
  %le.i64 = zext i1 %le to i64, !dbg !12
  %and.r = trunc i64 %le.i64 to i1, !dbg !12
  br label %and.merge, !dbg !12

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !12
  %cond = trunc i64 %and to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !14

else:                                             ; preds = %and.merge
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  ret i64 0, !dbg !15
}

define internal i64 @proc_is_lower_byte(i64 %0) !dbg !16 {
entry:
  %b = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %b, align 8, !dbg !15
  %b1 = load i64, ptr %b, align 8, !dbg !15, !tbaa !5
  %ge = icmp sge i64 %b1, 97, !dbg !15
  %ge.i64 = zext i1 %ge to i64, !dbg !15
  %and.l = trunc i64 %ge.i64 to i1, !dbg !15
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !15

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !15, !tbaa !5
  %le = icmp sle i64 %b2, 122, !dbg !15
  %le.i64 = zext i1 %le to i64, !dbg !15
  %and.r = trunc i64 %le.i64 to i1, !dbg !15
  br label %and.merge, !dbg !15

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !15
  %cond = trunc i64 %and to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !17

else:                                             ; preds = %and.merge
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  ret i64 0, !dbg !18
}

define internal i64 @proc_is_digit_byte(i64 %0) !dbg !19 {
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

define internal i64 @proc_is_env_char(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %b1 = load i64, ptr %b, align 8, !dbg !21, !tbaa !5
  %call = call i64 @proc_is_upper_byte(i64 %b1), !dbg !21
  %cond = trunc i64 %call to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 1, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !23, !tbaa !5
  %call3 = call i64 @proc_is_lower_byte(i64 %b2), !dbg !23
  %cond4 = trunc i64 %call3 to i1, !dbg !23
  br i1 %cond4, label %then5, label %else6, !dbg !23

then5:                                            ; preds = %merge
  ret i64 1, !dbg !24

else6:                                            ; preds = %merge
  br label %merge7, !dbg !24

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !24, !tbaa !5
  %call9 = call i64 @proc_is_digit_byte(i64 %b8), !dbg !24
  %cond10 = trunc i64 %call9 to i1, !dbg !24
  br i1 %cond10, label %then11, label %else12, !dbg !24

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !25

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !25

merge13:                                          ; preds = %else12
  %b14 = load i64, ptr %b, align 8, !dbg !25, !tbaa !5
  %eq = icmp eq i64 %b14, 95, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond15, label %then16, label %else17, !dbg !25

then16:                                           ; preds = %merge13
  ret i64 1, !dbg !26

else17:                                           ; preds = %merge13
  br label %merge18, !dbg !26

merge18:                                          ; preds = %else17
  ret i64 0, !dbg !27
}

define internal i64 @proc_is_safe_shell_byte(i64 %0) !dbg !28 {
entry:
  %b = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %b, align 8, !dbg !27
  %b1 = load i64, ptr %b, align 8, !dbg !27, !tbaa !5
  %call = call i64 @proc_is_upper_byte(i64 %b1), !dbg !27
  %cond = trunc i64 %call to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 1, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !29, !tbaa !5
  %call3 = call i64 @proc_is_lower_byte(i64 %b2), !dbg !29
  %cond4 = trunc i64 %call3 to i1, !dbg !29
  br i1 %cond4, label %then5, label %else6, !dbg !29

then5:                                            ; preds = %merge
  ret i64 1, !dbg !30

else6:                                            ; preds = %merge
  br label %merge7, !dbg !30

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !30, !tbaa !5
  %call9 = call i64 @proc_is_digit_byte(i64 %b8), !dbg !30
  %cond10 = trunc i64 %call9 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !31

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !31

merge13:                                          ; preds = %else12
  %b14 = load i64, ptr %b, align 8, !dbg !31, !tbaa !5
  %eq = icmp eq i64 %b14, 45, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond15, label %then16, label %else17, !dbg !31

then16:                                           ; preds = %merge13
  ret i64 1, !dbg !32

else17:                                           ; preds = %merge13
  br label %merge18, !dbg !32

merge18:                                          ; preds = %else17
  %b19 = load i64, ptr %b, align 8, !dbg !32, !tbaa !5
  %eq20 = icmp eq i64 %b19, 46, !dbg !32
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !32
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !32
  br i1 %cond22, label %then23, label %else24, !dbg !32

then23:                                           ; preds = %merge18
  ret i64 1, !dbg !33

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !33

merge25:                                          ; preds = %else24
  %b26 = load i64, ptr %b, align 8, !dbg !33, !tbaa !5
  %eq27 = icmp eq i64 %b26, 95, !dbg !33
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !33
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !33
  br i1 %cond29, label %then30, label %else31, !dbg !33

then30:                                           ; preds = %merge25
  ret i64 1, !dbg !34

else31:                                           ; preds = %merge25
  br label %merge32, !dbg !34

merge32:                                          ; preds = %else31
  %b33 = load i64, ptr %b, align 8, !dbg !34, !tbaa !5
  %eq34 = icmp eq i64 %b33, 47, !dbg !34
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !34
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !34
  br i1 %cond36, label %then37, label %else38, !dbg !34

then37:                                           ; preds = %merge32
  ret i64 1, !dbg !35

else38:                                           ; preds = %merge32
  br label %merge39, !dbg !35

merge39:                                          ; preds = %else38
  %b40 = load i64, ptr %b, align 8, !dbg !35, !tbaa !5
  %eq41 = icmp eq i64 %b40, 58, !dbg !35
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !35
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !35
  br i1 %cond43, label %then44, label %else45, !dbg !35

then44:                                           ; preds = %merge39
  ret i64 1, !dbg !36

else45:                                           ; preds = %merge39
  br label %merge46, !dbg !36

merge46:                                          ; preds = %else45
  %b47 = load i64, ptr %b, align 8, !dbg !36, !tbaa !5
  %eq48 = icmp eq i64 %b47, 64, !dbg !36
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !36
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !36
  br i1 %cond50, label %then51, label %else52, !dbg !36

then51:                                           ; preds = %merge46
  ret i64 1, !dbg !37

else52:                                           ; preds = %merge46
  br label %merge53, !dbg !37

merge53:                                          ; preds = %else52
  %b54 = load i64, ptr %b, align 8, !dbg !37, !tbaa !5
  %eq55 = icmp eq i64 %b54, 44, !dbg !37
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !37
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !37
  br i1 %cond57, label %then58, label %else59, !dbg !37

then58:                                           ; preds = %merge53
  ret i64 1, !dbg !38

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !38

merge60:                                          ; preds = %else59
  %b61 = load i64, ptr %b, align 8, !dbg !38, !tbaa !5
  %eq62 = icmp eq i64 %b61, 43, !dbg !38
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !38
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !38
  br i1 %cond64, label %then65, label %else66, !dbg !38

then65:                                           ; preds = %merge60
  ret i64 1, !dbg !39

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !39

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !40
}

define i64 @proc_is_success(i64 %0) !dbg !41 {
entry:
  %exit_code = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %exit_code, align 8, !dbg !40
  %exit_code1 = load i64, ptr %exit_code, align 8, !dbg !40, !tbaa !5
  %eq = icmp eq i64 %exit_code1, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 1, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  ret i64 0, !dbg !43
}

define i64 @proc_exit_code_name(i64 %0) !dbg !44 {
entry:
  %code = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %code, align 8, !dbg !43
  %code1 = load i64, ptr %code, align 8, !dbg !43, !tbaa !5
  %eq = icmp eq i64 %code1, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !45, !tbaa !5
  %gt = icmp sgt i64 %code2, 0, !dbg !45
  %gt.i64 = zext i1 %gt to i64, !dbg !45
  %and.l = trunc i64 %gt.i64 to i1, !dbg !45
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !45

and.rhs:                                          ; preds = %merge
  %code3 = load i64, ptr %code, align 8, !dbg !45, !tbaa !5
  %lt = icmp slt i64 %code3, 128, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %and.r = trunc i64 %lt.i64 to i1, !dbg !45
  br label %and.merge, !dbg !45

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !45
  %cond4 = trunc i64 %and to i1, !dbg !45
  br i1 %cond4, label %then5, label %else6, !dbg !45

then5:                                            ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !46

else6:                                            ; preds = %and.merge
  br label %merge7, !dbg !46

merge7:                                           ; preds = %else6
  %code8 = load i64, ptr %code, align 8, !dbg !46, !tbaa !5
  %ge = icmp sge i64 %code8, 128, !dbg !46
  %ge.i64 = zext i1 %ge to i64, !dbg !46
  %and.l9 = trunc i64 %ge.i64 to i1, !dbg !46
  br i1 %and.l9, label %and.rhs10, label %and.merge11, !dbg !46

and.rhs10:                                        ; preds = %merge7
  %code12 = load i64, ptr %code, align 8, !dbg !46, !tbaa !5
  %lt13 = icmp slt i64 %code12, 256, !dbg !46
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !46
  %and.r15 = trunc i64 %lt.i6414 to i1, !dbg !46
  br label %and.merge11, !dbg !46

and.merge11:                                      ; preds = %and.rhs10, %merge7
  %and16 = phi i64 [ 0, %merge7 ], [ %lt.i6414, %and.rhs10 ], !dbg !46
  %cond17 = trunc i64 %and16 to i1, !dbg !46
  br i1 %cond17, label %then18, label %else19, !dbg !46

then18:                                           ; preds = %and.merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !47

else19:                                           ; preds = %and.merge11
  br label %merge20, !dbg !47

merge20:                                          ; preds = %else19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !48
}

define i64 @proc_signal_name(i64 %0) !dbg !49 {
entry:
  %sig = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %sig, align 8, !dbg !48
  %sig1 = load i64, ptr %sig, align 8, !dbg !48, !tbaa !5
  %eq = icmp eq i64 %sig1, 1, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %sig2 = load i64, ptr %sig, align 8, !dbg !50, !tbaa !5
  %eq3 = icmp eq i64 %sig2, 2, !dbg !50
  %eq.i644 = zext i1 %eq3 to i64, !dbg !50
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !50
  br i1 %cond5, label %then6, label %else7, !dbg !50

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !51

else7:                                            ; preds = %merge
  br label %merge8, !dbg !51

merge8:                                           ; preds = %else7
  %sig9 = load i64, ptr %sig, align 8, !dbg !51, !tbaa !5
  %eq10 = icmp eq i64 %sig9, 3, !dbg !51
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !51
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !51
  br i1 %cond12, label %then13, label %else14, !dbg !51

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !52

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !52

merge15:                                          ; preds = %else14
  %sig16 = load i64, ptr %sig, align 8, !dbg !52, !tbaa !5
  %eq17 = icmp eq i64 %sig16, 4, !dbg !52
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !52
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !52
  br i1 %cond19, label %then20, label %else21, !dbg !52

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !53

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !53

merge22:                                          ; preds = %else21
  %sig23 = load i64, ptr %sig, align 8, !dbg !53, !tbaa !5
  %eq24 = icmp eq i64 %sig23, 5, !dbg !53
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !53
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !53
  br i1 %cond26, label %then27, label %else28, !dbg !53

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !54

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !54

merge29:                                          ; preds = %else28
  %sig30 = load i64, ptr %sig, align 8, !dbg !54, !tbaa !5
  %eq31 = icmp eq i64 %sig30, 6, !dbg !54
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !54
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !54
  br i1 %cond33, label %then34, label %else35, !dbg !54

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !55

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !55

merge36:                                          ; preds = %else35
  %sig37 = load i64, ptr %sig, align 8, !dbg !55, !tbaa !5
  %eq38 = icmp eq i64 %sig37, 7, !dbg !55
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !55
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !55
  br i1 %cond40, label %then41, label %else42, !dbg !55

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !56

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !56

merge43:                                          ; preds = %else42
  %sig44 = load i64, ptr %sig, align 8, !dbg !56, !tbaa !5
  %eq45 = icmp eq i64 %sig44, 8, !dbg !56
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !56
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !56
  br i1 %cond47, label %then48, label %else49, !dbg !56

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !57

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !57

merge50:                                          ; preds = %else49
  %sig51 = load i64, ptr %sig, align 8, !dbg !57, !tbaa !5
  %eq52 = icmp eq i64 %sig51, 9, !dbg !57
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !57
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !57
  br i1 %cond54, label %then55, label %else56, !dbg !57

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !58

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !58

merge57:                                          ; preds = %else56
  %sig58 = load i64, ptr %sig, align 8, !dbg !58, !tbaa !5
  %eq59 = icmp eq i64 %sig58, 10, !dbg !58
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !58
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !58
  br i1 %cond61, label %then62, label %else63, !dbg !58

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !59

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !59

merge64:                                          ; preds = %else63
  %sig65 = load i64, ptr %sig, align 8, !dbg !59, !tbaa !5
  %eq66 = icmp eq i64 %sig65, 11, !dbg !59
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !59
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !59
  br i1 %cond68, label %then69, label %else70, !dbg !59

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !60

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !60

merge71:                                          ; preds = %else70
  %sig72 = load i64, ptr %sig, align 8, !dbg !60, !tbaa !5
  %eq73 = icmp eq i64 %sig72, 12, !dbg !60
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !60
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !60
  br i1 %cond75, label %then76, label %else77, !dbg !60

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !61

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !61

merge78:                                          ; preds = %else77
  %sig79 = load i64, ptr %sig, align 8, !dbg !61, !tbaa !5
  %eq80 = icmp eq i64 %sig79, 13, !dbg !61
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !61
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !61
  br i1 %cond82, label %then83, label %else84, !dbg !61

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !62

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !62

merge85:                                          ; preds = %else84
  %sig86 = load i64, ptr %sig, align 8, !dbg !62, !tbaa !5
  %eq87 = icmp eq i64 %sig86, 14, !dbg !62
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !62
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !62
  br i1 %cond89, label %then90, label %else91, !dbg !62

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !63

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !63

merge92:                                          ; preds = %else91
  %sig93 = load i64, ptr %sig, align 8, !dbg !63, !tbaa !5
  %eq94 = icmp eq i64 %sig93, 15, !dbg !63
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !63
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !63
  br i1 %cond96, label %then97, label %else98, !dbg !63

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !64

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !64

merge99:                                          ; preds = %else98
  %sig100 = load i64, ptr %sig, align 8, !dbg !64, !tbaa !5
  %eq101 = icmp eq i64 %sig100, 30, !dbg !64
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !64
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !64
  br i1 %cond103, label %then104, label %else105, !dbg !64

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !65

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !65

merge106:                                         ; preds = %else105
  %sig107 = load i64, ptr %sig, align 8, !dbg !65, !tbaa !5
  %eq108 = icmp eq i64 %sig107, 31, !dbg !65
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !65
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !65
  br i1 %cond110, label %then111, label %else112, !dbg !65

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !66

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !66

merge113:                                         ; preds = %else112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !67
}

define i64 @proc_signal_number(i64 %0) !dbg !68 {
entry:
  %name = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %name, align 8, !dbg !67
  %name1 = load i64, ptr %name, align 8, !dbg !67, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !67
  %cond = trunc i64 %streq to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 1, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !69, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !69
  %cond4 = trunc i64 %streq3 to i1, !dbg !69
  br i1 %cond4, label %then5, label %else6, !dbg !69

then5:                                            ; preds = %merge
  ret i64 2, !dbg !70

else6:                                            ; preds = %merge
  br label %merge7, !dbg !70

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !70, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !70
  %cond10 = trunc i64 %streq9 to i1, !dbg !70
  br i1 %cond10, label %then11, label %else12, !dbg !70

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !71

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !71

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !71
  %cond16 = trunc i64 %streq15 to i1, !dbg !71
  br i1 %cond16, label %then17, label %else18, !dbg !71

then17:                                           ; preds = %merge13
  ret i64 4, !dbg !72

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !72

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !72, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !72
  %cond22 = trunc i64 %streq21 to i1, !dbg !72
  br i1 %cond22, label %then23, label %else24, !dbg !72

then23:                                           ; preds = %merge19
  ret i64 5, !dbg !73

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !73

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !73, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !73
  %cond28 = trunc i64 %streq27 to i1, !dbg !73
  br i1 %cond28, label %then29, label %else30, !dbg !73

then29:                                           ; preds = %merge25
  ret i64 6, !dbg !74

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !74

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !74, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !74
  %cond34 = trunc i64 %streq33 to i1, !dbg !74
  br i1 %cond34, label %then35, label %else36, !dbg !74

then35:                                           ; preds = %merge31
  ret i64 7, !dbg !75

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !75

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !75, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !75
  %cond40 = trunc i64 %streq39 to i1, !dbg !75
  br i1 %cond40, label %then41, label %else42, !dbg !75

then41:                                           ; preds = %merge37
  ret i64 8, !dbg !76

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !76

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !76, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !76
  %cond46 = trunc i64 %streq45 to i1, !dbg !76
  br i1 %cond46, label %then47, label %else48, !dbg !76

then47:                                           ; preds = %merge43
  ret i64 9, !dbg !77

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !77

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !77, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !77
  %cond52 = trunc i64 %streq51 to i1, !dbg !77
  br i1 %cond52, label %then53, label %else54, !dbg !77

then53:                                           ; preds = %merge49
  ret i64 10, !dbg !78

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !78

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !78, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !78
  %cond58 = trunc i64 %streq57 to i1, !dbg !78
  br i1 %cond58, label %then59, label %else60, !dbg !78

then59:                                           ; preds = %merge55
  ret i64 11, !dbg !79

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !79

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !79, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !79
  %cond64 = trunc i64 %streq63 to i1, !dbg !79
  br i1 %cond64, label %then65, label %else66, !dbg !79

then65:                                           ; preds = %merge61
  ret i64 12, !dbg !80

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !80

merge67:                                          ; preds = %else66
  %name68 = load i64, ptr %name, align 8, !dbg !80, !tbaa !5
  %streq69 = call i64 @str_eq(i64 %name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !80
  %cond70 = trunc i64 %streq69 to i1, !dbg !80
  br i1 %cond70, label %then71, label %else72, !dbg !80

then71:                                           ; preds = %merge67
  ret i64 13, !dbg !81

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !81

merge73:                                          ; preds = %else72
  %name74 = load i64, ptr %name, align 8, !dbg !81, !tbaa !5
  %streq75 = call i64 @str_eq(i64 %name74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !81
  %cond76 = trunc i64 %streq75 to i1, !dbg !81
  br i1 %cond76, label %then77, label %else78, !dbg !81

then77:                                           ; preds = %merge73
  ret i64 14, !dbg !82

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !82

merge79:                                          ; preds = %else78
  %name80 = load i64, ptr %name, align 8, !dbg !82, !tbaa !5
  %streq81 = call i64 @str_eq(i64 %name80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !82
  %cond82 = trunc i64 %streq81 to i1, !dbg !82
  br i1 %cond82, label %then83, label %else84, !dbg !82

then83:                                           ; preds = %merge79
  ret i64 15, !dbg !83

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !83

merge85:                                          ; preds = %else84
  %name86 = load i64, ptr %name, align 8, !dbg !83, !tbaa !5
  %streq87 = call i64 @str_eq(i64 %name86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !83
  %cond88 = trunc i64 %streq87 to i1, !dbg !83
  br i1 %cond88, label %then89, label %else90, !dbg !83

then89:                                           ; preds = %merge85
  ret i64 30, !dbg !84

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !84

merge91:                                          ; preds = %else90
  %name92 = load i64, ptr %name, align 8, !dbg !84, !tbaa !5
  %streq93 = call i64 @str_eq(i64 %name92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !84
  %cond94 = trunc i64 %streq93 to i1, !dbg !84
  br i1 %cond94, label %then95, label %else96, !dbg !84

then95:                                           ; preds = %merge91
  ret i64 31, !dbg !85

else96:                                           ; preds = %merge91
  br label %merge97, !dbg !85

merge97:                                          ; preds = %else96
  ret i64 -1, !dbg !86
}

declare i64 @str_eq(i64, i64)

define i64 @proc_env_parse_kv(i64 %0) !dbg !87 {
entry:
  %line = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %line, align 8, !dbg !86
  %line1 = load i64, ptr %line, align 8, !dbg !88, !tbaa !5
  %call = call i64 @len(i64 %line1), !dbg !88
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !88
  %cmp = icmp slt i64 %i2, %call, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %line3 = load i64, ptr %line, align 8, !dbg !88, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !88, !tbaa !5
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !88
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !90

then:                                             ; preds = %for.body
  %line5 = load i64, ptr %line, align 8, !dbg !89, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !89, !tbaa !5
  %call7 = call i64 @slice(i64 %line5, i64 0, i64 %i6), !dbg !89
  ret i64 %call7, !dbg !89

else:                                             ; preds = %for.body
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  br label %for.inc, !dbg !89
}

declare i64 @slice(i64, i64, i64)

define i64 @proc_env_parse_value(i64 %0) !dbg !91 {
entry:
  %line = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %line, align 8, !dbg !90
  %line1 = load i64, ptr %line, align 8, !dbg !92, !tbaa !5
  %call = call i64 @len(i64 %line1), !dbg !92
  %i = alloca i64, align 8, !dbg !92
  store i64 0, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !92
  %cmp = icmp slt i64 %i2, %call, !dbg !92
  br i1 %cmp, label %for.body, label %for.end, !dbg !92

for.body:                                         ; preds = %for.cond
  %line3 = load i64, ptr %line, align 8, !dbg !92, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !92, !tbaa !5
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !92
  %eq = icmp eq i64 %chr, 61, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !93
  %i.next = add i64 %i.cur, 1, !dbg !93
  store i64 %i.next, ptr %i, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !94

then:                                             ; preds = %for.body
  %line5 = load i64, ptr %line, align 8, !dbg !93, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !93, !tbaa !5
  %add = add i64 %i6, 1, !dbg !93
  %line7 = load i64, ptr %line, align 8, !dbg !93, !tbaa !5
  %call8 = call i64 @len(i64 %line7), !dbg !93
  %call9 = call i64 @slice(i64 %line5, i64 %add, i64 %call8), !dbg !93
  ret i64 %call9, !dbg !93

else:                                             ; preds = %for.body
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  br label %for.inc, !dbg !93
}

define i64 @proc_env_format(i64 %0, i64 %1) !dbg !95 {
entry:
  %key = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %key, align 8, !dbg !94
  %val = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %val, align 8, !dbg !94
  %key1 = load i64, ptr %key, align 8, !dbg !96, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %key1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !96
  %val2 = load i64, ptr %val, align 8, !dbg !96, !tbaa !5
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %val2), !dbg !96
  ret i64 %concat3, !dbg !96
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @proc_env_is_valid_key(i64 %0) !dbg !97 {
entry:
  %key = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %key, align 8, !dbg !96
  %key1 = load i64, ptr %key, align 8, !dbg !96, !tbaa !5
  %call = call i64 @len(i64 %key1), !dbg !96
  %eq = icmp eq i64 %call, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 0, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %key2 = load i64, ptr %key, align 8, !dbg !98, !tbaa !5
  %chr = call i64 @byte_at(i64 %key2, i64 0), !dbg !98
  %call3 = call i64 @proc_is_digit_byte(i64 %chr), !dbg !98
  %cond4 = trunc i64 %call3 to i1, !dbg !98
  br i1 %cond4, label %then5, label %else6, !dbg !98

then5:                                            ; preds = %merge
  ret i64 0, !dbg !99

else6:                                            ; preds = %merge
  br label %merge7, !dbg !99

merge7:                                           ; preds = %else6
  %key8 = load i64, ptr %key, align 8, !dbg !100, !tbaa !5
  %call9 = call i64 @len(i64 %key8), !dbg !100
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %merge7
  %i10 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i10, %call9, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %key11 = load i64, ptr %key, align 8, !dbg !100, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !100, !tbaa !5
  %chr13 = call i64 @byte_at(i64 %key11, i64 %i12), !dbg !100
  %call14 = call i64 @proc_is_env_char(i64 %chr13), !dbg !100
  %not.cmp = icmp eq i64 %call14, 0, !dbg !100
  %not = zext i1 %not.cmp to i64, !dbg !100
  %cond15 = trunc i64 %not to i1, !dbg !100
  br i1 %cond15, label %then16, label %else17, !dbg !100

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %i, align 8, !dbg !101
  %i.next = add i64 %i.cur, 1, !dbg !101
  store i64 %i.next, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !102

then16:                                           ; preds = %for.body
  ret i64 0, !dbg !101

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !101

merge18:                                          ; preds = %else17
  br label %for.inc, !dbg !101
}

define i64 @proc_pid_valid(i64 %0) !dbg !103 {
entry:
  %pid = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %pid, align 8, !dbg !102
  %pid1 = load i64, ptr %pid, align 8, !dbg !102, !tbaa !5
  %gt = icmp sgt i64 %pid1, 0, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 1, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  ret i64 0, !dbg !105
}

define i64 @proc_status_describe(i64 %0, i64 %1) !dbg !106 {
entry:
  %exit_code = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %exit_code, align 8, !dbg !105
  %signaled = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %signaled, align 8, !dbg !105
  %signaled1 = load i64, ptr %signaled, align 8, !dbg !105, !tbaa !5
  %cond = trunc i64 %signaled1 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  %exit_code2 = load i64, ptr %exit_code, align 8, !dbg !105, !tbaa !5
  %ge = icmp sge i64 %exit_code2, 128, !dbg !105
  %ge.i64 = zext i1 %ge to i64, !dbg !105
  %and.l = trunc i64 %ge.i64 to i1, !dbg !105
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !105

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %exit_code40 = load i64, ptr %exit_code, align 8, !dbg !112, !tbaa !5
  %eq = icmp eq i64 %exit_code40, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond41 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond41, label %then42, label %else43, !dbg !112

and.rhs:                                          ; preds = %then
  %exit_code3 = load i64, ptr %exit_code, align 8, !dbg !105, !tbaa !5
  %lt = icmp slt i64 %exit_code3, 256, !dbg !105
  %lt.i64 = zext i1 %lt to i64, !dbg !105
  %and.r = trunc i64 %lt.i64 to i1, !dbg !105
  br label %and.merge, !dbg !105

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i64, %and.rhs ], !dbg !105
  %cond4 = trunc i64 %and to i1, !dbg !105
  br i1 %cond4, label %then5, label %else6, !dbg !105

then5:                                            ; preds = %and.merge
  %exit_code8 = load i64, ptr %exit_code, align 8, !dbg !113, !tbaa !5
  %sub = sub i64 %exit_code8, 128, !dbg !113
  %sig_num = alloca i64, align 8, !dbg !113
  store i64 %sub, ptr %sig_num, align 8, !dbg !113
    #dbg_declare(ptr %sig_num, !108, !DIExpression(), !114)
  %call = call i64 @proc_signal_name(i64 %sub), !dbg !115
  %sig_name = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %sig_name, align 8, !dbg !115
    #dbg_declare(ptr %sig_name, !110, !DIExpression(), !116)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !115
  %cond9 = trunc i64 %streq to i1, !dbg !115
  br i1 %cond9, label %then10, label %else11, !dbg !115

else6:                                            ; preds = %and.merge
  br label %merge7, !dbg !117

merge7:                                           ; preds = %else6
  %exit_code14 = load i64, ptr %exit_code, align 8, !dbg !117, !tbaa !5
  %gt = icmp sgt i64 %exit_code14, 0, !dbg !117
  %gt.i64 = zext i1 %gt to i64, !dbg !117
  %and.l15 = trunc i64 %gt.i64 to i1, !dbg !117
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !117

then10:                                           ; preds = %then5
  %istr = call i64 @__vela_i64_to_string(i64 %sub), !dbg !118
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %istr), !dbg !118
  ret i64 %concat, !dbg !118

else11:                                           ; preds = %then5
  br label %merge12, !dbg !118

merge12:                                          ; preds = %else11
  %concat13 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %call), !dbg !117
  ret i64 %concat13, !dbg !117

and.rhs16:                                        ; preds = %merge7
  %exit_code18 = load i64, ptr %exit_code, align 8, !dbg !117, !tbaa !5
  %le = icmp sle i64 %exit_code18, 15, !dbg !117
  %le.i64 = zext i1 %le to i64, !dbg !117
  %and.r19 = trunc i64 %le.i64 to i1, !dbg !117
  br label %and.merge17, !dbg !117

and.merge17:                                      ; preds = %and.rhs16, %merge7
  %and20 = phi i64 [ 0, %merge7 ], [ %le.i64, %and.rhs16 ], !dbg !117
  %cond21 = trunc i64 %and20 to i1, !dbg !117
  br i1 %cond21, label %then22, label %else23, !dbg !117

then22:                                           ; preds = %and.merge17
  %exit_code25 = load i64, ptr %exit_code, align 8, !dbg !119, !tbaa !5
  %call26 = call i64 @proc_signal_name(i64 %exit_code25), !dbg !119
  %sig_name27 = alloca i64, align 8, !dbg !119
  store i64 %call26, ptr %sig_name27, align 8, !dbg !119
    #dbg_declare(ptr %sig_name27, !111, !DIExpression(), !120)
  %streq28 = call i64 @str_eq(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !119
  %cond29 = trunc i64 %streq28 to i1, !dbg !119
  br i1 %cond29, label %then30, label %else31, !dbg !119

else23:                                           ; preds = %and.merge17
  br label %merge24, !dbg !121

merge24:                                          ; preds = %else23
  %exit_code37 = load i64, ptr %exit_code, align 8, !dbg !112, !tbaa !5
  %istr38 = call i64 @__vela_i64_to_string(i64 %exit_code37), !dbg !112
  %concat39 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %istr38), !dbg !112
  ret i64 %concat39, !dbg !112

then30:                                           ; preds = %then22
  %exit_code33 = load i64, ptr %exit_code, align 8, !dbg !122, !tbaa !5
  %istr34 = call i64 @__vela_i64_to_string(i64 %exit_code33), !dbg !122
  %concat35 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %istr34), !dbg !122
  ret i64 %concat35, !dbg !122

else31:                                           ; preds = %then22
  br label %merge32, !dbg !122

merge32:                                          ; preds = %else31
  %concat36 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call26), !dbg !121
  ret i64 %concat36, !dbg !121

then42:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !123

else43:                                           ; preds = %merge
  br label %merge44, !dbg !123

merge44:                                          ; preds = %else43
  %exit_code45 = load i64, ptr %exit_code, align 8, !dbg !124, !tbaa !5
  %istr46 = call i64 @__vela_i64_to_string(i64 %exit_code45), !dbg !124
  %concat47 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %istr46), !dbg !124
  ret i64 %concat47, !dbg !124
}

declare i64 @__vela_i64_to_string(i64)

define i64 @proc_command_format(i64 %0, i64 %1) !dbg !125 {
entry:
  %cmd = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %cmd, align 8, !dbg !124
  %args = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %args, align 8, !dbg !124
  %args1 = load i64, ptr %args, align 8, !dbg !124, !tbaa !5
  %call = call i64 @len(i64 %args1), !dbg !124
  %eq = icmp eq i64 %call, 0, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  %cmd2 = load i64, ptr %cmd, align 8, !dbg !126, !tbaa !5
  ret i64 %cmd2, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %cmd3 = load i64, ptr %cmd, align 8, !dbg !127, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %cmd3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !127
  %args4 = load i64, ptr %args, align 8, !dbg !127, !tbaa !5
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %args4), !dbg !127
  ret i64 %concat5, !dbg !127
}

define i64 @proc_command_escape_arg(i64 %0) !dbg !128 {
entry:
  %arg = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %arg, align 8, !dbg !127
  %arg1 = load i64, ptr %arg, align 8, !dbg !127, !tbaa !5
  %call = call i64 @len(i64 %arg1), !dbg !127
  %eq = icmp eq i64 %call, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !135

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %needs_quote = alloca i64, align 8, !dbg !136
  store i64 0, ptr %needs_quote, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %needs_quote, !130, !DIExpression(), !137)
  %arg2 = load i64, ptr %arg, align 8, !dbg !138, !tbaa !5
  %call3 = call i64 @len(i64 %arg2), !dbg !138
  %i = alloca i64, align 8, !dbg !138
  store i64 0, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !138
  %cmp = icmp slt i64 %i4, %call3, !dbg !138
  br i1 %cmp, label %for.body, label %for.end, !dbg !138

for.body:                                         ; preds = %for.cond
  %arg5 = load i64, ptr %arg, align 8, !dbg !138, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %chr = call i64 @byte_at(i64 %arg5, i64 %i6), !dbg !138
  %call7 = call i64 @proc_is_safe_shell_byte(i64 %chr), !dbg !138
  %not.cmp = icmp eq i64 %call7, 0, !dbg !138
  %not = zext i1 %not.cmp to i64, !dbg !138
  %cond8 = trunc i64 %not to i1, !dbg !138
  br i1 %cond8, label %then9, label %else10, !dbg !138

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !139
  %i.next = add i64 %i.cur, 1, !dbg !139
  store i64 %i.next, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.end:                                          ; preds = %for.cond
  %needs_quote12 = load i64, ptr %needs_quote, align 8, !dbg !139, !tbaa !5
  %not.cmp13 = icmp eq i64 %needs_quote12, 0, !dbg !139
  %not14 = zext i1 %not.cmp13 to i64, !dbg !139
  %cond15 = trunc i64 %not14 to i1, !dbg !139
  br i1 %cond15, label %then16, label %else17, !dbg !139

then9:                                            ; preds = %for.body
  store i64 1, ptr %needs_quote, align 8, !dbg !139, !tbaa !5
  br label %merge11, !dbg !139

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !139

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 1, %then9 ], [ 0, %else10 ], !dbg !139
  br label %for.inc, !dbg !139

then16:                                           ; preds = %for.end
  %arg19 = load i64, ptr %arg, align 8, !dbg !140, !tbaa !5
  ret i64 %arg19, !dbg !140

else17:                                           ; preds = %for.end
  br label %merge18, !dbg !140

merge18:                                          ; preds = %else17
  %result = alloca i64, align 8, !dbg !141
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %result, !131, !DIExpression(), !142)
  %arg20 = load i64, ptr %arg, align 8, !dbg !143, !tbaa !5
  %call21 = call i64 @len(i64 %arg20), !dbg !143
  %i22 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %i22, align 8, !dbg !143
  br label %for.cond23, !dbg !143

for.cond23:                                       ; preds = %for.inc25, %merge18
  %i27 = load i64, ptr %i22, align 8, !dbg !143
  %cmp28 = icmp slt i64 %i27, %call21, !dbg !143
  br i1 %cmp28, label %for.body24, label %for.end26, !dbg !143

for.body24:                                       ; preds = %for.cond23
  %arg29 = load i64, ptr %arg, align 8, !dbg !144, !tbaa !5
  %i30 = load i64, ptr %i22, align 8, !dbg !144, !tbaa !5
  %chr31 = call i64 @byte_at(i64 %arg29, i64 %i30), !dbg !144
  %b = alloca i64, align 8, !dbg !144
  store i64 %chr31, ptr %b, align 8, !dbg !144
    #dbg_declare(ptr %b, !132, !DIExpression(), !145)
  %eq32 = icmp eq i64 %chr31, 39, !dbg !144
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !144
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !144
  br i1 %cond34, label %then35, label %else36, !dbg !144

for.inc25:                                        ; preds = %merge37
  %i.cur46 = load i64, ptr %i22, align 8, !dbg !146
  %i.next47 = add i64 %i.cur46, 1, !dbg !146
  store i64 %i.next47, ptr %i22, align 8, !dbg !146
  br label %for.cond23, !dbg !146

for.end26:                                        ; preds = %for.cond23
  %result48 = load i64, ptr %result, align 8, !dbg !147, !tbaa !5
  %concat49 = call i64 @__vela_string_concat(i64 %result48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !147
  store i64 %concat49, ptr %result, align 8, !dbg !147, !tbaa !5
  %result50 = load i64, ptr %result, align 8, !dbg !148, !tbaa !5
  ret i64 %result50, !dbg !148

then35:                                           ; preds = %for.body24
  %sq_escape = alloca i64, align 8, !dbg !149
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %sq_escape, align 8, !dbg !149
    #dbg_declare(ptr %sq_escape, !133, !DIExpression(), !150)
  %result38 = load i64, ptr %result, align 8, !dbg !151, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !151
  store i64 %concat, ptr %result, align 8, !dbg !151, !tbaa !5
  br label %merge37, !dbg !151

else36:                                           ; preds = %for.body24
  %arg39 = load i64, ptr %arg, align 8, !dbg !152, !tbaa !5
  %i40 = load i64, ptr %i22, align 8, !dbg !152, !tbaa !5
  %i41 = load i64, ptr %i22, align 8, !dbg !152, !tbaa !5
  %add = add i64 %i41, 1, !dbg !152
  %call42 = call i64 @slice(i64 %arg39, i64 %i40, i64 %add), !dbg !152
  %ch = alloca i64, align 8, !dbg !152
  store i64 %call42, ptr %ch, align 8, !dbg !152
    #dbg_declare(ptr %ch, !134, !DIExpression(), !153)
  %result43 = load i64, ptr %result, align 8, !dbg !146, !tbaa !5
  %concat44 = call i64 @__vela_string_concat(i64 %result43, i64 %call42), !dbg !146
  store i64 %concat44, ptr %result, align 8, !dbg !146, !tbaa !5
  br label %merge37, !dbg !146

merge37:                                          ; preds = %else36, %then35
  %ifval45 = phi i64 [ %concat, %then35 ], [ %concat44, %else36 ], !dbg !146
  br label %for.inc25, !dbg !146
}

define i64 @proc_signal_exit_code(i64 %0) !dbg !154 {
entry:
  %sig = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %sig, align 8, !dbg !148
  %sig1 = load i64, ptr %sig, align 8, !dbg !155, !tbaa !5
  %add = add i64 128, %sig1, !dbg !155
  ret i64 %add, !dbg !155
}

define i64 @proc_is_signal_exit(i64 %0) !dbg !156 {
entry:
  %code = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %code, align 8, !dbg !155
  %code1 = load i64, ptr %code, align 8, !dbg !155, !tbaa !5
  %ge = icmp sge i64 %code1, 128, !dbg !155
  %ge.i64 = zext i1 %ge to i64, !dbg !155
  %and.l = trunc i64 %ge.i64 to i1, !dbg !155
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !155

and.rhs:                                          ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !155, !tbaa !5
  %lt = icmp slt i64 %code2, 256, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %and.r = trunc i64 %lt.i64 to i1, !dbg !155
  br label %and.merge, !dbg !155

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ], !dbg !155
  %cond = trunc i64 %and to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !157

else:                                             ; preds = %and.merge
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  ret i64 0, !dbg !158
}

define i64 @proc_signal_from_exit(i64 %0) !dbg !159 {
entry:
  %code = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %code, align 8, !dbg !158
  %code1 = load i64, ptr %code, align 8, !dbg !158, !tbaa !5
  %ge = icmp sge i64 %code1, 128, !dbg !158
  %ge.i64 = zext i1 %ge to i64, !dbg !158
  %and.l = trunc i64 %ge.i64 to i1, !dbg !158
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !158

and.rhs:                                          ; preds = %entry
  %code2 = load i64, ptr %code, align 8, !dbg !158, !tbaa !5
  %lt = icmp slt i64 %code2, 256, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %and.r = trunc i64 %lt.i64 to i1, !dbg !158
  br label %and.merge, !dbg !158

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %lt.i64, %and.rhs ], !dbg !158
  %cond = trunc i64 %and to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %and.merge
  %code3 = load i64, ptr %code, align 8, !dbg !160, !tbaa !5
  %sub = sub i64 %code3, 128, !dbg !160
  ret i64 %sub, !dbg !160

else:                                             ; preds = %and.merge
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  ret i64 -1, !dbg !161
}

define i64 @proc_command_valid(i64 %0) !dbg !162 {
entry:
  %cmd = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %cmd, align 8, !dbg !161
  %cmd1 = load i64, ptr %cmd, align 8, !dbg !161, !tbaa !5
  %call = call i64 @len(i64 %cmd1), !dbg !161
  %eq = icmp eq i64 %call, 0, !dbg !161
  %eq.i64 = zext i1 %eq to i64, !dbg !161
  %cond = trunc i64 %eq.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  ret i64 0, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %cmd2 = load i64, ptr %cmd, align 8, !dbg !164, !tbaa !5
  %call3 = call i64 @len(i64 %cmd2), !dbg !164
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164
  br label %for.cond, !dbg !164

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !164
  %cmp = icmp slt i64 %i4, %call3, !dbg !164
  br i1 %cmp, label %for.body, label %for.end, !dbg !164

for.body:                                         ; preds = %for.cond
  %cmd5 = load i64, ptr %cmd, align 8, !dbg !164, !tbaa !5
  %i6 = load i64, ptr %i, align 8, !dbg !164, !tbaa !5
  %chr = call i64 @byte_at(i64 %cmd5, i64 %i6), !dbg !164
  %eq7 = icmp eq i64 %chr, 0, !dbg !164
  %eq.i648 = zext i1 %eq7 to i64, !dbg !164
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !164
  br i1 %cond9, label %then10, label %else11, !dbg !164

for.inc:                                          ; preds = %merge12
  %i.cur = load i64, ptr %i, align 8, !dbg !165
  %i.next = add i64 %i.cur, 1, !dbg !165
  store i64 %i.next, ptr %i, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !166

then10:                                           ; preds = %for.body
  ret i64 0, !dbg !165

else11:                                           ; preds = %for.body
  br label %merge12, !dbg !165

merge12:                                          ; preds = %else11
  br label %for.inc, !dbg !165
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/process.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_eq_impl", linkageName: "str_eq_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 11, column: 29, scope: !2)
!10 = !DILocation(line: 12, column: 5, scope: !2)
!11 = !DILocation(line: 13, column: 27, scope: !2)
!12 = !DILocation(line: 15, column: 5, scope: !2)
!13 = distinct !DISubprogram(name: "proc_is_upper_byte", linkageName: "proc_is_upper_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 20, column: 30, scope: !13)
!15 = !DILocation(line: 21, column: 5, scope: !13)
!16 = distinct !DISubprogram(name: "proc_is_lower_byte", linkageName: "proc_is_lower_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 26, column: 31, scope: !16)
!18 = !DILocation(line: 27, column: 5, scope: !16)
!19 = distinct !DISubprogram(name: "proc_is_digit_byte", linkageName: "proc_is_digit_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 32, column: 30, scope: !19)
!21 = !DILocation(line: 33, column: 5, scope: !19)
!22 = distinct !DISubprogram(name: "proc_is_env_char", linkageName: "proc_is_env_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 38, column: 32, scope: !22)
!24 = !DILocation(line: 39, column: 32, scope: !22)
!25 = !DILocation(line: 40, column: 32, scope: !22)
!26 = !DILocation(line: 41, column: 18, scope: !22)
!27 = !DILocation(line: 42, column: 5, scope: !22)
!28 = distinct !DISubprogram(name: "proc_is_safe_shell_byte", linkageName: "proc_is_safe_shell_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 47, column: 32, scope: !28)
!30 = !DILocation(line: 48, column: 32, scope: !28)
!31 = !DILocation(line: 49, column: 32, scope: !28)
!32 = !DILocation(line: 51, column: 18, scope: !28)
!33 = !DILocation(line: 52, column: 18, scope: !28)
!34 = !DILocation(line: 53, column: 18, scope: !28)
!35 = !DILocation(line: 54, column: 18, scope: !28)
!36 = !DILocation(line: 55, column: 18, scope: !28)
!37 = !DILocation(line: 56, column: 18, scope: !28)
!38 = !DILocation(line: 57, column: 18, scope: !28)
!39 = !DILocation(line: 58, column: 18, scope: !28)
!40 = !DILocation(line: 59, column: 5, scope: !28)
!41 = distinct !DISubprogram(name: "proc_is_success", linkageName: "proc_is_success", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 68, column: 9, scope: !41)
!43 = !DILocation(line: 70, column: 5, scope: !41)
!44 = distinct !DISubprogram(name: "proc_exit_code_name", linkageName: "proc_exit_code_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 75, column: 9, scope: !44)
!46 = !DILocation(line: 78, column: 9, scope: !44)
!47 = !DILocation(line: 81, column: 9, scope: !44)
!48 = !DILocation(line: 83, column: 5, scope: !44)
!49 = distinct !DISubprogram(name: "proc_signal_name", linkageName: "proc_signal_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 92, column: 19, scope: !49)
!51 = !DILocation(line: 93, column: 19, scope: !49)
!52 = !DILocation(line: 94, column: 19, scope: !49)
!53 = !DILocation(line: 95, column: 19, scope: !49)
!54 = !DILocation(line: 96, column: 19, scope: !49)
!55 = !DILocation(line: 97, column: 19, scope: !49)
!56 = !DILocation(line: 98, column: 19, scope: !49)
!57 = !DILocation(line: 99, column: 19, scope: !49)
!58 = !DILocation(line: 100, column: 19, scope: !49)
!59 = !DILocation(line: 101, column: 20, scope: !49)
!60 = !DILocation(line: 102, column: 20, scope: !49)
!61 = !DILocation(line: 103, column: 20, scope: !49)
!62 = !DILocation(line: 104, column: 20, scope: !49)
!63 = !DILocation(line: 105, column: 20, scope: !49)
!64 = !DILocation(line: 106, column: 20, scope: !49)
!65 = !DILocation(line: 107, column: 20, scope: !49)
!66 = !DILocation(line: 108, column: 20, scope: !49)
!67 = !DILocation(line: 109, column: 5, scope: !49)
!68 = distinct !DISubprogram(name: "proc_signal_number", linkageName: "proc_signal_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 114, column: 27, scope: !68)
!70 = !DILocation(line: 115, column: 27, scope: !68)
!71 = !DILocation(line: 116, column: 28, scope: !68)
!72 = !DILocation(line: 117, column: 27, scope: !68)
!73 = !DILocation(line: 118, column: 28, scope: !68)
!74 = !DILocation(line: 119, column: 28, scope: !68)
!75 = !DILocation(line: 120, column: 27, scope: !68)
!76 = !DILocation(line: 121, column: 27, scope: !68)
!77 = !DILocation(line: 122, column: 28, scope: !68)
!78 = !DILocation(line: 123, column: 27, scope: !68)
!79 = !DILocation(line: 124, column: 28, scope: !68)
!80 = !DILocation(line: 125, column: 27, scope: !68)
!81 = !DILocation(line: 126, column: 28, scope: !68)
!82 = !DILocation(line: 127, column: 28, scope: !68)
!83 = !DILocation(line: 128, column: 28, scope: !68)
!84 = !DILocation(line: 129, column: 28, scope: !68)
!85 = !DILocation(line: 130, column: 28, scope: !68)
!86 = !DILocation(line: 131, column: 5, scope: !68)
!87 = distinct !DISubprogram(name: "proc_env_parse_kv", linkageName: "proc_env_parse_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 139, column: 5, scope: !87)
!89 = !DILocation(line: 141, column: 13, scope: !87)
!90 = !DILocation(line: 144, column: 5, scope: !87)
!91 = distinct !DISubprogram(name: "proc_env_parse_value", linkageName: "proc_env_parse_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 148, column: 5, scope: !91)
!93 = !DILocation(line: 150, column: 13, scope: !91)
!94 = !DILocation(line: 153, column: 5, scope: !91)
!95 = distinct !DISubprogram(name: "proc_env_format", linkageName: "proc_env_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 157, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "proc_env_is_valid_key", linkageName: "proc_env_is_valid_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 162, column: 9, scope: !97)
!99 = !DILocation(line: 166, column: 9, scope: !97)
!100 = !DILocation(line: 168, column: 5, scope: !97)
!101 = !DILocation(line: 170, column: 13, scope: !97)
!102 = !DILocation(line: 173, column: 5, scope: !97)
!103 = distinct !DISubprogram(name: "proc_pid_valid", linkageName: "proc_pid_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 182, column: 9, scope: !103)
!105 = !DILocation(line: 184, column: 5, scope: !103)
!106 = distinct !DISubprogram(name: "proc_status_describe", linkageName: "proc_status_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !110, !111}
!108 = !DILocalVariable(name: "sig_num", scope: !106, file: !1, line: 194, type: !109)
!109 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!110 = !DILocalVariable(name: "sig_name", scope: !106, file: !1, line: 195, type: !109)
!111 = !DILocalVariable(name: "sig_name", scope: !106, file: !1, line: 202, type: !109)
!112 = !DILocation(line: 208, column: 9, scope: !106)
!113 = !DILocation(line: 194, column: 13, scope: !106)
!114 = !DILocation(line: 194, scope: !106)
!115 = !DILocation(line: 195, column: 13, scope: !106)
!116 = !DILocation(line: 195, scope: !106)
!117 = !DILocation(line: 199, column: 13, scope: !106)
!118 = !DILocation(line: 197, column: 17, scope: !106)
!119 = !DILocation(line: 202, column: 13, scope: !106)
!120 = !DILocation(line: 202, scope: !106)
!121 = !DILocation(line: 206, column: 13, scope: !106)
!122 = !DILocation(line: 204, column: 17, scope: !106)
!123 = !DILocation(line: 211, column: 9, scope: !106)
!124 = !DILocation(line: 213, column: 5, scope: !106)
!125 = distinct !DISubprogram(name: "proc_command_format", linkageName: "proc_command_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 222, column: 9, scope: !125)
!127 = !DILocation(line: 224, column: 5, scope: !125)
!128 = distinct !DISubprogram(name: "proc_command_escape_arg", linkageName: "proc_command_escape_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133, !134}
!130 = !DILocalVariable(name: "needs_quote", scope: !128, file: !1, line: 232, type: !109)
!131 = !DILocalVariable(name: "result", scope: !128, file: !1, line: 243, type: !109)
!132 = !DILocalVariable(name: "b", scope: !128, file: !1, line: 245, type: !109)
!133 = !DILocalVariable(name: "sq_escape", scope: !128, file: !1, line: 248, type: !109)
!134 = !DILocalVariable(name: "ch", scope: !128, file: !1, line: 251, type: !109)
!135 = !DILocation(line: 229, column: 9, scope: !128)
!136 = !DILocation(line: 232, column: 5, scope: !128)
!137 = !DILocation(line: 232, scope: !128)
!138 = !DILocation(line: 233, column: 5, scope: !128)
!139 = !DILocation(line: 235, column: 25, scope: !128)
!140 = !DILocation(line: 239, column: 9, scope: !128)
!141 = !DILocation(line: 243, column: 5, scope: !128)
!142 = !DILocation(line: 243, scope: !128)
!143 = !DILocation(line: 244, column: 5, scope: !128)
!144 = !DILocation(line: 245, column: 9, scope: !128)
!145 = !DILocation(line: 245, scope: !128)
!146 = !DILocation(line: 252, column: 20, scope: !128)
!147 = !DILocation(line: 255, column: 12, scope: !128)
!148 = !DILocation(line: 256, column: 5, scope: !128)
!149 = !DILocation(line: 248, column: 13, scope: !128)
!150 = !DILocation(line: 248, scope: !128)
!151 = !DILocation(line: 249, column: 20, scope: !128)
!152 = !DILocation(line: 251, column: 13, scope: !128)
!153 = !DILocation(line: 251, scope: !128)
!154 = distinct !DISubprogram(name: "proc_signal_exit_code", linkageName: "proc_signal_exit_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 265, column: 5, scope: !154)
!156 = distinct !DISubprogram(name: "proc_is_signal_exit", linkageName: "proc_is_signal_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 271, column: 9, scope: !156)
!158 = !DILocation(line: 273, column: 5, scope: !156)
!159 = distinct !DISubprogram(name: "proc_signal_from_exit", linkageName: "proc_signal_from_exit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 279, column: 9, scope: !159)
!161 = !DILocation(line: 281, column: 5, scope: !159)
!162 = distinct !DISubprogram(name: "proc_command_valid", linkageName: "proc_command_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 287, column: 9, scope: !162)
!164 = !DILocation(line: 289, column: 5, scope: !162)
!165 = !DILocation(line: 291, column: 13, scope: !162)
!166 = !DILocation(line: 294, column: 5, scope: !162)

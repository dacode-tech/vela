; ModuleID = 'bootstrap/stage2/src/stdlib/signal.vl'
source_filename = "bootstrap/stage2/src/stdlib/signal.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGHUP\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGINT\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGQUIT\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGILL\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTRAP\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGABRT\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGEMT\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGFPE\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGKILL\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGBUS\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSEGV\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGSYS\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPIPE\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGALRM\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTERM\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGURG\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSTOP\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTSTP\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGCONT\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGCHLD\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTTIN\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTTOU\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"SIGIO\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGXCPU\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGXFSZ\00" }>
@.vstr.25 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"SIGVTALRM\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPROF\00" }>
@.vstr.27 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"SIGWINCH\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGINFO\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR1\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR2\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGHUP\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGINT\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGQUIT\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGILL\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTRAP\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGABRT\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGEMT\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGFPE\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGKILL\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGBUS\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSEGV\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGSYS\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPIPE\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGALRM\00" }>
@.vstr.46 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTERM\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SIGURG\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGSTOP\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTSTP\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGCONT\00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGCHLD\00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTTIN\00" }>
@.vstr.53 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGTTOU\00" }>
@.vstr.54 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"SIGIO\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGXCPU\00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGXFSZ\00" }>
@.vstr.57 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"SIGVTALRM\00" }>
@.vstr.58 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGPROF\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"SIGWINCH\00" }>
@.vstr.60 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGINFO\00" }>
@.vstr.61 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR1\00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"SIGUSR2\00" }>
@.vstr.63 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"Hangup detected on controlling terminal\00" }>
@.vstr.64 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"Interrupt from keyboard\00" }>
@.vstr.65 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Quit from keyboard\00" }>
@.vstr.66 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Illegal instruction\00" }>
@.vstr.67 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Trace/breakpoint trap\00" }>
@.vstr.68 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Abort signal\00" }>
@.vstr.69 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"EMT instruction\00" }>
@.vstr.70 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"Floating-point exception\00" }>
@.vstr.71 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Kill signal (cannot be caught)\00" }>
@.vstr.72 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"Bus error (bad memory access)\00" }>
@.vstr.73 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"Segmentation fault (invalid memory reference)\00" }>
@.vstr.74 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Bad system call\00" }>
@.vstr.75 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Broken pipe\00" }>
@.vstr.76 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Alarm clock\00" }>
@.vstr.77 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Termination signal\00" }>
@.vstr.78 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"Urgent condition on socket\00" }>
@.vstr.79 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"Stop process (cannot be caught)\00" }>
@.vstr.80 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"Stop typed at terminal\00" }>
@.vstr.81 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Continue if stopped\00" }>
@.vstr.82 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"Child stopped or terminated\00" }>
@.vstr.83 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"Terminal input for background process\00" }>
@.vstr.84 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"Terminal output for background process\00" }>
@.vstr.85 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"I/O now possible\00" }>
@.vstr.86 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"CPU time limit exceeded\00" }>
@.vstr.87 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"File size limit exceeded\00" }>
@.vstr.88 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Virtual alarm clock\00" }>
@.vstr.89 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"Profiling timer expired\00" }>
@.vstr.90 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Window size change\00" }>
@.vstr.91 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"Status request from keyboard\00" }>
@.vstr.92 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"User-defined signal 1\00" }>
@.vstr.93 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"User-defined signal 2\00" }>
@.vstr.94 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Unknown signal\00" }>
@.vstr.95 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.96 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.97 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.99 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.102 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"core\00" }>
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"stop\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"stop\00" }>
@.vstr.108 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"stop\00" }>
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"stop\00" }>
@.vstr.110 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ignore\00" }>
@.vstr.111 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ignore\00" }>
@.vstr.112 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ignore\00" }>
@.vstr.113 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ignore\00" }>
@.vstr.114 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.115 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.116 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.117 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.118 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.119 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.120 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.121 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.122 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.123 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.124 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.125 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"terminate\00" }>
@.vstr.126 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>

declare void @println(ptr)

define ptr @sig_name(i64 %0) !dbg !2 {
entry:
  %num = alloca i64, align 8
  store i64 %0, ptr %num, align 8
  %num1 = load i64, ptr %num, align 8
  %eq = icmp eq i64 %num1, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !5
  %eq3 = icmp eq i64 %num2, 2, !dbg !5
  %eq.i644 = zext i1 %eq3 to i64, !dbg !5
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !6
  %eq10 = icmp eq i64 %num9, 3, !dbg !6
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !6
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !7
  %eq17 = icmp eq i64 %num16, 4, !dbg !7
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !7
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !8
  %eq24 = icmp eq i64 %num23, 5, !dbg !8
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !8
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !9
  %eq31 = icmp eq i64 %num30, 6, !dbg !9
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !9
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !10
  %eq38 = icmp eq i64 %num37, 7, !dbg !10
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !10
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !11
  %eq45 = icmp eq i64 %num44, 8, !dbg !11
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !11
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !12
  %eq52 = icmp eq i64 %num51, 9, !dbg !12
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !12
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !13
  %eq59 = icmp eq i64 %num58, 10, !dbg !13
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !13
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !13
  br i1 %cond61, label %then62, label %else63, !dbg !13

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !14

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !14

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !14
  %eq66 = icmp eq i64 %num65, 11, !dbg !14
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !14
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !14
  br i1 %cond68, label %then69, label %else70, !dbg !14

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !15

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !15

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !15
  %eq73 = icmp eq i64 %num72, 12, !dbg !15
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !15
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !15
  br i1 %cond75, label %then76, label %else77, !dbg !15

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !16

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !16

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !16
  %eq80 = icmp eq i64 %num79, 13, !dbg !16
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !16
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !16
  br i1 %cond82, label %then83, label %else84, !dbg !16

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !17

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !17

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !17
  %eq87 = icmp eq i64 %num86, 14, !dbg !17
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !17
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !17
  br i1 %cond89, label %then90, label %else91, !dbg !17

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !18

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !18

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !18
  %eq94 = icmp eq i64 %num93, 15, !dbg !18
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !18
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !18
  br i1 %cond96, label %then97, label %else98, !dbg !18

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !19

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !19

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !19
  %eq101 = icmp eq i64 %num100, 16, !dbg !19
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !19
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !19
  br i1 %cond103, label %then104, label %else105, !dbg !19

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !20

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !20

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !20
  %eq108 = icmp eq i64 %num107, 17, !dbg !20
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !20
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !20
  br i1 %cond110, label %then111, label %else112, !dbg !20

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !21

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !21

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !21
  %eq115 = icmp eq i64 %num114, 18, !dbg !21
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !21
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !21
  br i1 %cond117, label %then118, label %else119, !dbg !21

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !22

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !22

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !22
  %eq122 = icmp eq i64 %num121, 19, !dbg !22
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !22
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !22
  br i1 %cond124, label %then125, label %else126, !dbg !22

then125:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !23

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !23

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !23
  %eq129 = icmp eq i64 %num128, 20, !dbg !23
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !23
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !23
  br i1 %cond131, label %then132, label %else133, !dbg !23

then132:                                          ; preds = %merge127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !24

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !24

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !24
  %eq136 = icmp eq i64 %num135, 21, !dbg !24
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !24
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !24
  br i1 %cond138, label %then139, label %else140, !dbg !24

then139:                                          ; preds = %merge134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !25

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !25

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !25
  %eq143 = icmp eq i64 %num142, 22, !dbg !25
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !25
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !25
  br i1 %cond145, label %then146, label %else147, !dbg !25

then146:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !26

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !26

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !26
  %eq150 = icmp eq i64 %num149, 23, !dbg !26
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !26
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !26
  br i1 %cond152, label %then153, label %else154, !dbg !26

then153:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !27

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !27

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !27
  %eq157 = icmp eq i64 %num156, 24, !dbg !27
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !27
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !27
  br i1 %cond159, label %then160, label %else161, !dbg !27

then160:                                          ; preds = %merge155
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !28

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !28

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !28
  %eq164 = icmp eq i64 %num163, 25, !dbg !28
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !28
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !28
  br i1 %cond166, label %then167, label %else168, !dbg !28

then167:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !29

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !29

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !29
  %eq171 = icmp eq i64 %num170, 26, !dbg !29
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !29
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !29
  br i1 %cond173, label %then174, label %else175, !dbg !29

then174:                                          ; preds = %merge169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !30

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !30

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !30
  %eq178 = icmp eq i64 %num177, 27, !dbg !30
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !30
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !30
  br i1 %cond180, label %then181, label %else182, !dbg !30

then181:                                          ; preds = %merge176
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !31

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !31

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !31
  %eq185 = icmp eq i64 %num184, 28, !dbg !31
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !31
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !31
  br i1 %cond187, label %then188, label %else189, !dbg !31

then188:                                          ; preds = %merge183
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !32

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !32

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !32
  %eq192 = icmp eq i64 %num191, 29, !dbg !32
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !32
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !32
  br i1 %cond194, label %then195, label %else196, !dbg !32

then195:                                          ; preds = %merge190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !33

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !33

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !33
  %eq199 = icmp eq i64 %num198, 30, !dbg !33
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !33
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !33
  br i1 %cond201, label %then202, label %else203, !dbg !33

then202:                                          ; preds = %merge197
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !34

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !34

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !34
  %eq206 = icmp eq i64 %num205, 31, !dbg !34
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !34
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !34
  br i1 %cond208, label %then209, label %else210, !dbg !34

then209:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !35

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !35

merge211:                                         ; preds = %else210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !36
}

define i64 @sig_number(ptr %0) !dbg !37 {
entry:
  %name = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %name, align 8, !dbg !36
  %name1 = load ptr, ptr %name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !36
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !36
  %cond = trunc i64 %streq to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 1, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !38
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !38
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !38
  %cond5 = trunc i64 %streq4 to i1, !dbg !38
  br i1 %cond5, label %then6, label %else7, !dbg !38

then6:                                            ; preds = %merge
  ret i64 2, !dbg !39

else7:                                            ; preds = %merge
  br label %merge8, !dbg !39

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !39
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !39
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !39
  %cond12 = trunc i64 %streq11 to i1, !dbg !39
  br i1 %cond12, label %then13, label %else14, !dbg !39

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !40

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !40

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !40
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !40
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !40
  %cond19 = trunc i64 %streq18 to i1, !dbg !40
  br i1 %cond19, label %then20, label %else21, !dbg !40

then20:                                           ; preds = %merge15
  ret i64 4, !dbg !41

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !41

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !41
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !41
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !41
  %cond26 = trunc i64 %streq25 to i1, !dbg !41
  br i1 %cond26, label %then27, label %else28, !dbg !41

then27:                                           ; preds = %merge22
  ret i64 5, !dbg !42

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !42

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !42
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !42
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !42
  %cond33 = trunc i64 %streq32 to i1, !dbg !42
  br i1 %cond33, label %then34, label %else35, !dbg !42

then34:                                           ; preds = %merge29
  ret i64 6, !dbg !43

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !43

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !43
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !43
  %cond40 = trunc i64 %streq39 to i1, !dbg !43
  br i1 %cond40, label %then41, label %else42, !dbg !43

then41:                                           ; preds = %merge36
  ret i64 7, !dbg !44

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !44

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !44
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !44
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !44
  %cond47 = trunc i64 %streq46 to i1, !dbg !44
  br i1 %cond47, label %then48, label %else49, !dbg !44

then48:                                           ; preds = %merge43
  ret i64 8, !dbg !45

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !45

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !45
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !45
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !45
  %cond54 = trunc i64 %streq53 to i1, !dbg !45
  br i1 %cond54, label %then55, label %else56, !dbg !45

then55:                                           ; preds = %merge50
  ret i64 9, !dbg !46

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !46

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !46
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !46
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !46
  %cond61 = trunc i64 %streq60 to i1, !dbg !46
  br i1 %cond61, label %then62, label %else63, !dbg !46

then62:                                           ; preds = %merge57
  ret i64 10, !dbg !47

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !47

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !47
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !47
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !47
  %cond68 = trunc i64 %streq67 to i1, !dbg !47
  br i1 %cond68, label %then69, label %else70, !dbg !47

then69:                                           ; preds = %merge64
  ret i64 11, !dbg !48

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !48

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !48
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !48
  %cond75 = trunc i64 %streq74 to i1, !dbg !48
  br i1 %cond75, label %then76, label %else77, !dbg !48

then76:                                           ; preds = %merge71
  ret i64 12, !dbg !49

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !49

merge78:                                          ; preds = %else77
  %name79 = load ptr, ptr %name, align 8, !dbg !49
  %v.i6480 = ptrtoint ptr %name79 to i64, !dbg !49
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !49
  %cond82 = trunc i64 %streq81 to i1, !dbg !49
  br i1 %cond82, label %then83, label %else84, !dbg !49

then83:                                           ; preds = %merge78
  ret i64 13, !dbg !50

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !50

merge85:                                          ; preds = %else84
  %name86 = load ptr, ptr %name, align 8, !dbg !50
  %v.i6487 = ptrtoint ptr %name86 to i64, !dbg !50
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !50
  %cond89 = trunc i64 %streq88 to i1, !dbg !50
  br i1 %cond89, label %then90, label %else91, !dbg !50

then90:                                           ; preds = %merge85
  ret i64 14, !dbg !51

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !51

merge92:                                          ; preds = %else91
  %name93 = load ptr, ptr %name, align 8, !dbg !51
  %v.i6494 = ptrtoint ptr %name93 to i64, !dbg !51
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !51
  %cond96 = trunc i64 %streq95 to i1, !dbg !51
  br i1 %cond96, label %then97, label %else98, !dbg !51

then97:                                           ; preds = %merge92
  ret i64 15, !dbg !52

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !52

merge99:                                          ; preds = %else98
  %name100 = load ptr, ptr %name, align 8, !dbg !52
  %v.i64101 = ptrtoint ptr %name100 to i64, !dbg !52
  %streq102 = call i64 @str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !52
  %cond103 = trunc i64 %streq102 to i1, !dbg !52
  br i1 %cond103, label %then104, label %else105, !dbg !52

then104:                                          ; preds = %merge99
  ret i64 16, !dbg !53

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !53

merge106:                                         ; preds = %else105
  %name107 = load ptr, ptr %name, align 8, !dbg !53
  %v.i64108 = ptrtoint ptr %name107 to i64, !dbg !53
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !53
  %cond110 = trunc i64 %streq109 to i1, !dbg !53
  br i1 %cond110, label %then111, label %else112, !dbg !53

then111:                                          ; preds = %merge106
  ret i64 17, !dbg !54

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !54

merge113:                                         ; preds = %else112
  %name114 = load ptr, ptr %name, align 8, !dbg !54
  %v.i64115 = ptrtoint ptr %name114 to i64, !dbg !54
  %streq116 = call i64 @str_eq(i64 %v.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !54
  %cond117 = trunc i64 %streq116 to i1, !dbg !54
  br i1 %cond117, label %then118, label %else119, !dbg !54

then118:                                          ; preds = %merge113
  ret i64 18, !dbg !55

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !55

merge120:                                         ; preds = %else119
  %name121 = load ptr, ptr %name, align 8, !dbg !55
  %v.i64122 = ptrtoint ptr %name121 to i64, !dbg !55
  %streq123 = call i64 @str_eq(i64 %v.i64122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !55
  %cond124 = trunc i64 %streq123 to i1, !dbg !55
  br i1 %cond124, label %then125, label %else126, !dbg !55

then125:                                          ; preds = %merge120
  ret i64 19, !dbg !56

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !56

merge127:                                         ; preds = %else126
  %name128 = load ptr, ptr %name, align 8, !dbg !56
  %v.i64129 = ptrtoint ptr %name128 to i64, !dbg !56
  %streq130 = call i64 @str_eq(i64 %v.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !56
  %cond131 = trunc i64 %streq130 to i1, !dbg !56
  br i1 %cond131, label %then132, label %else133, !dbg !56

then132:                                          ; preds = %merge127
  ret i64 20, !dbg !57

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !57

merge134:                                         ; preds = %else133
  %name135 = load ptr, ptr %name, align 8, !dbg !57
  %v.i64136 = ptrtoint ptr %name135 to i64, !dbg !57
  %streq137 = call i64 @str_eq(i64 %v.i64136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !57
  %cond138 = trunc i64 %streq137 to i1, !dbg !57
  br i1 %cond138, label %then139, label %else140, !dbg !57

then139:                                          ; preds = %merge134
  ret i64 21, !dbg !58

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !58

merge141:                                         ; preds = %else140
  %name142 = load ptr, ptr %name, align 8, !dbg !58
  %v.i64143 = ptrtoint ptr %name142 to i64, !dbg !58
  %streq144 = call i64 @str_eq(i64 %v.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !58
  %cond145 = trunc i64 %streq144 to i1, !dbg !58
  br i1 %cond145, label %then146, label %else147, !dbg !58

then146:                                          ; preds = %merge141
  ret i64 22, !dbg !59

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !59

merge148:                                         ; preds = %else147
  %name149 = load ptr, ptr %name, align 8, !dbg !59
  %v.i64150 = ptrtoint ptr %name149 to i64, !dbg !59
  %streq151 = call i64 @str_eq(i64 %v.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !59
  %cond152 = trunc i64 %streq151 to i1, !dbg !59
  br i1 %cond152, label %then153, label %else154, !dbg !59

then153:                                          ; preds = %merge148
  ret i64 23, !dbg !60

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !60

merge155:                                         ; preds = %else154
  %name156 = load ptr, ptr %name, align 8, !dbg !60
  %v.i64157 = ptrtoint ptr %name156 to i64, !dbg !60
  %streq158 = call i64 @str_eq(i64 %v.i64157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !60
  %cond159 = trunc i64 %streq158 to i1, !dbg !60
  br i1 %cond159, label %then160, label %else161, !dbg !60

then160:                                          ; preds = %merge155
  ret i64 24, !dbg !61

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !61

merge162:                                         ; preds = %else161
  %name163 = load ptr, ptr %name, align 8, !dbg !61
  %v.i64164 = ptrtoint ptr %name163 to i64, !dbg !61
  %streq165 = call i64 @str_eq(i64 %v.i64164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !61
  %cond166 = trunc i64 %streq165 to i1, !dbg !61
  br i1 %cond166, label %then167, label %else168, !dbg !61

then167:                                          ; preds = %merge162
  ret i64 25, !dbg !62

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !62

merge169:                                         ; preds = %else168
  %name170 = load ptr, ptr %name, align 8, !dbg !62
  %v.i64171 = ptrtoint ptr %name170 to i64, !dbg !62
  %streq172 = call i64 @str_eq(i64 %v.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !62
  %cond173 = trunc i64 %streq172 to i1, !dbg !62
  br i1 %cond173, label %then174, label %else175, !dbg !62

then174:                                          ; preds = %merge169
  ret i64 26, !dbg !63

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !63

merge176:                                         ; preds = %else175
  %name177 = load ptr, ptr %name, align 8, !dbg !63
  %v.i64178 = ptrtoint ptr %name177 to i64, !dbg !63
  %streq179 = call i64 @str_eq(i64 %v.i64178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !63
  %cond180 = trunc i64 %streq179 to i1, !dbg !63
  br i1 %cond180, label %then181, label %else182, !dbg !63

then181:                                          ; preds = %merge176
  ret i64 27, !dbg !64

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !64

merge183:                                         ; preds = %else182
  %name184 = load ptr, ptr %name, align 8, !dbg !64
  %v.i64185 = ptrtoint ptr %name184 to i64, !dbg !64
  %streq186 = call i64 @str_eq(i64 %v.i64185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !64
  %cond187 = trunc i64 %streq186 to i1, !dbg !64
  br i1 %cond187, label %then188, label %else189, !dbg !64

then188:                                          ; preds = %merge183
  ret i64 28, !dbg !65

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !65

merge190:                                         ; preds = %else189
  %name191 = load ptr, ptr %name, align 8, !dbg !65
  %v.i64192 = ptrtoint ptr %name191 to i64, !dbg !65
  %streq193 = call i64 @str_eq(i64 %v.i64192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !65
  %cond194 = trunc i64 %streq193 to i1, !dbg !65
  br i1 %cond194, label %then195, label %else196, !dbg !65

then195:                                          ; preds = %merge190
  ret i64 29, !dbg !66

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !66

merge197:                                         ; preds = %else196
  %name198 = load ptr, ptr %name, align 8, !dbg !66
  %v.i64199 = ptrtoint ptr %name198 to i64, !dbg !66
  %streq200 = call i64 @str_eq(i64 %v.i64199, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !66
  %cond201 = trunc i64 %streq200 to i1, !dbg !66
  br i1 %cond201, label %then202, label %else203, !dbg !66

then202:                                          ; preds = %merge197
  ret i64 30, !dbg !67

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !67

merge204:                                         ; preds = %else203
  %name205 = load ptr, ptr %name, align 8, !dbg !67
  %v.i64206 = ptrtoint ptr %name205 to i64, !dbg !67
  %streq207 = call i64 @str_eq(i64 %v.i64206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !67
  %cond208 = trunc i64 %streq207 to i1, !dbg !67
  br i1 %cond208, label %then209, label %else210, !dbg !67

then209:                                          ; preds = %merge204
  ret i64 31, !dbg !68

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !68

merge211:                                         ; preds = %else210
  ret i64 -1, !dbg !69
}

declare i64 @str_eq(ptr, ptr)

define i1 @sig_is_fatal(i64 %0) !dbg !70 {
entry:
  %num = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %num, align 8, !dbg !69
  %num1 = load i64, ptr %num, align 8, !dbg !69
  %eq = icmp eq i64 %num1, 1, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i1 true, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !71
  %eq3 = icmp eq i64 %num2, 2, !dbg !71
  %eq.i644 = zext i1 %eq3 to i64, !dbg !71
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !71
  br i1 %cond5, label %then6, label %else7, !dbg !71

then6:                                            ; preds = %merge
  ret i1 true, !dbg !72

else7:                                            ; preds = %merge
  br label %merge8, !dbg !72

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !72
  %eq10 = icmp eq i64 %num9, 3, !dbg !72
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !72
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !72
  br i1 %cond12, label %then13, label %else14, !dbg !72

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !73

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !73

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !73
  %eq17 = icmp eq i64 %num16, 4, !dbg !73
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !73
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !73
  br i1 %cond19, label %then20, label %else21, !dbg !73

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !74

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !74

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !74
  %eq24 = icmp eq i64 %num23, 5, !dbg !74
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !74
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !74
  br i1 %cond26, label %then27, label %else28, !dbg !74

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !75

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !75

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !75
  %eq31 = icmp eq i64 %num30, 6, !dbg !75
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !75
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !75
  br i1 %cond33, label %then34, label %else35, !dbg !75

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !76

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !76

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !76
  %eq38 = icmp eq i64 %num37, 7, !dbg !76
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !76
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !76
  br i1 %cond40, label %then41, label %else42, !dbg !76

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !77

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !77

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !77
  %eq45 = icmp eq i64 %num44, 8, !dbg !77
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !77
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !77
  br i1 %cond47, label %then48, label %else49, !dbg !77

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !78

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !78

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !78
  %eq52 = icmp eq i64 %num51, 9, !dbg !78
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !78
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !78
  br i1 %cond54, label %then55, label %else56, !dbg !78

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !79

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !79

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !79
  %eq59 = icmp eq i64 %num58, 10, !dbg !79
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !79
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !79
  br i1 %cond61, label %then62, label %else63, !dbg !79

then62:                                           ; preds = %merge57
  ret i1 true, !dbg !80

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !80

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !80
  %eq66 = icmp eq i64 %num65, 11, !dbg !80
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !80
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !80
  br i1 %cond68, label %then69, label %else70, !dbg !80

then69:                                           ; preds = %merge64
  ret i1 true, !dbg !81

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !81

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !81
  %eq73 = icmp eq i64 %num72, 12, !dbg !81
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !81
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !81
  br i1 %cond75, label %then76, label %else77, !dbg !81

then76:                                           ; preds = %merge71
  ret i1 true, !dbg !82

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !82

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !82
  %eq80 = icmp eq i64 %num79, 13, !dbg !82
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !82
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !82
  br i1 %cond82, label %then83, label %else84, !dbg !82

then83:                                           ; preds = %merge78
  ret i1 true, !dbg !83

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !83

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !83
  %eq87 = icmp eq i64 %num86, 14, !dbg !83
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !83
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !83
  br i1 %cond89, label %then90, label %else91, !dbg !83

then90:                                           ; preds = %merge85
  ret i1 true, !dbg !84

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !84

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !84
  %eq94 = icmp eq i64 %num93, 15, !dbg !84
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !84
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !84
  br i1 %cond96, label %then97, label %else98, !dbg !84

then97:                                           ; preds = %merge92
  ret i1 true, !dbg !85

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !85

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !85
  %eq101 = icmp eq i64 %num100, 24, !dbg !85
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !85
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !85
  br i1 %cond103, label %then104, label %else105, !dbg !85

then104:                                          ; preds = %merge99
  ret i1 true, !dbg !86

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !86

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !86
  %eq108 = icmp eq i64 %num107, 25, !dbg !86
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !86
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !86
  br i1 %cond110, label %then111, label %else112, !dbg !86

then111:                                          ; preds = %merge106
  ret i1 true, !dbg !87

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !87

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !87
  %eq115 = icmp eq i64 %num114, 30, !dbg !87
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !87
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !87
  br i1 %cond117, label %then118, label %else119, !dbg !87

then118:                                          ; preds = %merge113
  ret i1 true, !dbg !88

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !88

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !88
  %eq122 = icmp eq i64 %num121, 31, !dbg !88
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !88
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !88
  br i1 %cond124, label %then125, label %else126, !dbg !88

then125:                                          ; preds = %merge120
  ret i1 true, !dbg !89

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !89

merge127:                                         ; preds = %else126
  ret i1 false, !dbg !90
}

define i1 @sig_is_catchable(i64 %0) !dbg !91 {
entry:
  %num = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %num, align 8, !dbg !90
  %num1 = load i64, ptr %num, align 8, !dbg !90
  %eq = icmp eq i64 %num1, 9, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret i1 false, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !92
  %eq3 = icmp eq i64 %num2, 17, !dbg !92
  %eq.i644 = zext i1 %eq3 to i64, !dbg !92
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !92
  br i1 %cond5, label %then6, label %else7, !dbg !92

then6:                                            ; preds = %merge
  ret i1 false, !dbg !93

else7:                                            ; preds = %merge
  br label %merge8, !dbg !93

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !93
  %lt = icmp slt i64 %num9, 1, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond10, label %then11, label %else12, !dbg !93

then11:                                           ; preds = %merge8
  ret i1 false, !dbg !94

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !94

merge13:                                          ; preds = %else12
  %num14 = load i64, ptr %num, align 8, !dbg !94
  %gt = icmp sgt i64 %num14, 31, !dbg !94
  %gt.i64 = zext i1 %gt to i64, !dbg !94
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !94
  br i1 %cond15, label %then16, label %else17, !dbg !94

then16:                                           ; preds = %merge13
  ret i1 false, !dbg !95

else17:                                           ; preds = %merge13
  br label %merge18, !dbg !95

merge18:                                          ; preds = %else17
  ret i1 true, !dbg !96
}

define ptr @sig_describe(i64 %0) !dbg !97 {
entry:
  %num = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %num, align 8, !dbg !96
  %num1 = load i64, ptr %num, align 8, !dbg !96
  %eq = icmp eq i64 %num1, 1, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !98
  %eq3 = icmp eq i64 %num2, 2, !dbg !98
  %eq.i644 = zext i1 %eq3 to i64, !dbg !98
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !98
  br i1 %cond5, label %then6, label %else7, !dbg !98

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !99

else7:                                            ; preds = %merge
  br label %merge8, !dbg !99

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !99
  %eq10 = icmp eq i64 %num9, 3, !dbg !99
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !99
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !99
  br i1 %cond12, label %then13, label %else14, !dbg !99

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !100

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !100

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !100
  %eq17 = icmp eq i64 %num16, 4, !dbg !100
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !100
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !100
  br i1 %cond19, label %then20, label %else21, !dbg !100

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !101

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !101

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !101
  %eq24 = icmp eq i64 %num23, 5, !dbg !101
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !101
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !101
  br i1 %cond26, label %then27, label %else28, !dbg !101

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !102

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !102

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !102
  %eq31 = icmp eq i64 %num30, 6, !dbg !102
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !102
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !102
  br i1 %cond33, label %then34, label %else35, !dbg !102

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !103

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !103

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !103
  %eq38 = icmp eq i64 %num37, 7, !dbg !103
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !103
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !103
  br i1 %cond40, label %then41, label %else42, !dbg !103

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !104

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !104

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !104
  %eq45 = icmp eq i64 %num44, 8, !dbg !104
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !104
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !104
  br i1 %cond47, label %then48, label %else49, !dbg !104

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !105

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !105

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !105
  %eq52 = icmp eq i64 %num51, 9, !dbg !105
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !105
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !105
  br i1 %cond54, label %then55, label %else56, !dbg !105

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !106

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !106

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !106
  %eq59 = icmp eq i64 %num58, 10, !dbg !106
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !106
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !106
  br i1 %cond61, label %then62, label %else63, !dbg !106

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !107

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !107

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !107
  %eq66 = icmp eq i64 %num65, 11, !dbg !107
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !107
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !107
  br i1 %cond68, label %then69, label %else70, !dbg !107

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), !dbg !108

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !108

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !108
  %eq73 = icmp eq i64 %num72, 12, !dbg !108
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !108
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !108
  br i1 %cond75, label %then76, label %else77, !dbg !108

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !109

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !109

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !109
  %eq80 = icmp eq i64 %num79, 13, !dbg !109
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !109
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !109
  br i1 %cond82, label %then83, label %else84, !dbg !109

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !110

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !110

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !110
  %eq87 = icmp eq i64 %num86, 14, !dbg !110
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !110
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !110
  br i1 %cond89, label %then90, label %else91, !dbg !110

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !111

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !111

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !111
  %eq94 = icmp eq i64 %num93, 15, !dbg !111
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !111
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !111
  br i1 %cond96, label %then97, label %else98, !dbg !111

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !112

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !112

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !112
  %eq101 = icmp eq i64 %num100, 16, !dbg !112
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !112
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !112
  br i1 %cond103, label %then104, label %else105, !dbg !112

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !113

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !113

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !113
  %eq108 = icmp eq i64 %num107, 17, !dbg !113
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !113
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !113
  br i1 %cond110, label %then111, label %else112, !dbg !113

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !114

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !114

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !114
  %eq115 = icmp eq i64 %num114, 18, !dbg !114
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !114
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !114
  br i1 %cond117, label %then118, label %else119, !dbg !114

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !115

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !115

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !115
  %eq122 = icmp eq i64 %num121, 19, !dbg !115
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !115
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !115
  br i1 %cond124, label %then125, label %else126, !dbg !115

then125:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !116

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !116

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !116
  %eq129 = icmp eq i64 %num128, 20, !dbg !116
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !116
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !116
  br i1 %cond131, label %then132, label %else133, !dbg !116

then132:                                          ; preds = %merge127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !117

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !117

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !117
  %eq136 = icmp eq i64 %num135, 21, !dbg !117
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !117
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !117
  br i1 %cond138, label %then139, label %else140, !dbg !117

then139:                                          ; preds = %merge134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !118

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !118

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !118
  %eq143 = icmp eq i64 %num142, 22, !dbg !118
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !118
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !118
  br i1 %cond145, label %then146, label %else147, !dbg !118

then146:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !119

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !119

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !119
  %eq150 = icmp eq i64 %num149, 23, !dbg !119
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !119
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !119
  br i1 %cond152, label %then153, label %else154, !dbg !119

then153:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !120

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !120

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !120
  %eq157 = icmp eq i64 %num156, 24, !dbg !120
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !120
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !120
  br i1 %cond159, label %then160, label %else161, !dbg !120

then160:                                          ; preds = %merge155
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !121

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !121

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !121
  %eq164 = icmp eq i64 %num163, 25, !dbg !121
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !121
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !121
  br i1 %cond166, label %then167, label %else168, !dbg !121

then167:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !122

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !122

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !122
  %eq171 = icmp eq i64 %num170, 26, !dbg !122
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !122
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !122
  br i1 %cond173, label %then174, label %else175, !dbg !122

then174:                                          ; preds = %merge169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !123

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !123

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !123
  %eq178 = icmp eq i64 %num177, 27, !dbg !123
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !123
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !123
  br i1 %cond180, label %then181, label %else182, !dbg !123

then181:                                          ; preds = %merge176
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !124

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !124

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !124
  %eq185 = icmp eq i64 %num184, 28, !dbg !124
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !124
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !124
  br i1 %cond187, label %then188, label %else189, !dbg !124

then188:                                          ; preds = %merge183
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !125

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !125

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !125
  %eq192 = icmp eq i64 %num191, 29, !dbg !125
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !125
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !125
  br i1 %cond194, label %then195, label %else196, !dbg !125

then195:                                          ; preds = %merge190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !126

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !126

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !126
  %eq199 = icmp eq i64 %num198, 30, !dbg !126
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !126
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !126
  br i1 %cond201, label %then202, label %else203, !dbg !126

then202:                                          ; preds = %merge197
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !127

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !127

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !127
  %eq206 = icmp eq i64 %num205, 31, !dbg !127
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !127
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !127
  br i1 %cond208, label %then209, label %else210, !dbg !127

then209:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !128

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !128

merge211:                                         ; preds = %else210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !129
}

define ptr @sig_default_action(i64 %0) !dbg !130 {
entry:
  %num = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %num, align 8, !dbg !129
  %num1 = load i64, ptr %num, align 8, !dbg !129
  %eq = icmp eq i64 %num1, 3, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !131
  %eq3 = icmp eq i64 %num2, 4, !dbg !131
  %eq.i644 = zext i1 %eq3 to i64, !dbg !131
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !131
  br i1 %cond5, label %then6, label %else7, !dbg !131

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !132

else7:                                            ; preds = %merge
  br label %merge8, !dbg !132

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !132
  %eq10 = icmp eq i64 %num9, 5, !dbg !132
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !132
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !132
  br i1 %cond12, label %then13, label %else14, !dbg !132

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !133

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !133

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !133
  %eq17 = icmp eq i64 %num16, 6, !dbg !133
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !133
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !133
  br i1 %cond19, label %then20, label %else21, !dbg !133

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), !dbg !134

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !134

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !134
  %eq24 = icmp eq i64 %num23, 7, !dbg !134
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !134
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !134
  br i1 %cond26, label %then27, label %else28, !dbg !134

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !135

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !135

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !135
  %eq31 = icmp eq i64 %num30, 8, !dbg !135
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !135
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !135
  br i1 %cond33, label %then34, label %else35, !dbg !135

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), !dbg !136

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !136

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !136
  %eq38 = icmp eq i64 %num37, 10, !dbg !136
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !136
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !136
  br i1 %cond40, label %then41, label %else42, !dbg !136

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !137

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !137

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !137
  %eq45 = icmp eq i64 %num44, 11, !dbg !137
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !137
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !137
  br i1 %cond47, label %then48, label %else49, !dbg !137

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), !dbg !138

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !138

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !138
  %eq52 = icmp eq i64 %num51, 12, !dbg !138
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !138
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !138
  br i1 %cond54, label %then55, label %else56, !dbg !138

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), !dbg !139

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !139

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !139
  %eq59 = icmp eq i64 %num58, 24, !dbg !139
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !139
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !139
  br i1 %cond61, label %then62, label %else63, !dbg !139

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), !dbg !140

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !140

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !140
  %eq66 = icmp eq i64 %num65, 25, !dbg !140
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !140
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !140
  br i1 %cond68, label %then69, label %else70, !dbg !140

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), !dbg !141

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !141

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !141
  %eq73 = icmp eq i64 %num72, 17, !dbg !141
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !141
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !141
  br i1 %cond75, label %then76, label %else77, !dbg !141

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), !dbg !142

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !142

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !142
  %eq80 = icmp eq i64 %num79, 18, !dbg !142
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !142
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !142
  br i1 %cond82, label %then83, label %else84, !dbg !142

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), !dbg !143

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !143

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !143
  %eq87 = icmp eq i64 %num86, 21, !dbg !143
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !143
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !143
  br i1 %cond89, label %then90, label %else91, !dbg !143

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), !dbg !144

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !144

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !144
  %eq94 = icmp eq i64 %num93, 22, !dbg !144
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !144
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !144
  br i1 %cond96, label %then97, label %else98, !dbg !144

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), !dbg !145

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !145

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !145
  %eq101 = icmp eq i64 %num100, 19, !dbg !145
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !145
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !145
  br i1 %cond103, label %then104, label %else105, !dbg !145

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr), !dbg !146

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !146

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !146
  %eq108 = icmp eq i64 %num107, 20, !dbg !146
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !146
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !146
  br i1 %cond110, label %then111, label %else112, !dbg !146

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), !dbg !147

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !147

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !147
  %eq115 = icmp eq i64 %num114, 16, !dbg !147
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !147
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !147
  br i1 %cond117, label %then118, label %else119, !dbg !147

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), !dbg !148

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !148

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !148
  %eq122 = icmp eq i64 %num121, 28, !dbg !148
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !148
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !148
  br i1 %cond124, label %then125, label %else126, !dbg !148

then125:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), !dbg !149

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !149

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !149
  %eq129 = icmp eq i64 %num128, 1, !dbg !149
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !149
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !149
  br i1 %cond131, label %then132, label %else133, !dbg !149

then132:                                          ; preds = %merge127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), !dbg !150

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !150

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !150
  %eq136 = icmp eq i64 %num135, 2, !dbg !150
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !150
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !150
  br i1 %cond138, label %then139, label %else140, !dbg !150

then139:                                          ; preds = %merge134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), !dbg !151

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !151

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !151
  %eq143 = icmp eq i64 %num142, 9, !dbg !151
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !151
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !151
  br i1 %cond145, label %then146, label %else147, !dbg !151

then146:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr), !dbg !152

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !152

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !152
  %eq150 = icmp eq i64 %num149, 13, !dbg !152
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !152
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !152
  br i1 %cond152, label %then153, label %else154, !dbg !152

then153:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), !dbg !153

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !153

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !153
  %eq157 = icmp eq i64 %num156, 14, !dbg !153
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !153
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !153
  br i1 %cond159, label %then160, label %else161, !dbg !153

then160:                                          ; preds = %merge155
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), !dbg !154

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !154

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !154
  %eq164 = icmp eq i64 %num163, 15, !dbg !154
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !154
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !154
  br i1 %cond166, label %then167, label %else168, !dbg !154

then167:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr), !dbg !155

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !155

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !155
  %eq171 = icmp eq i64 %num170, 23, !dbg !155
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !155
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !155
  br i1 %cond173, label %then174, label %else175, !dbg !155

then174:                                          ; preds = %merge169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr), !dbg !156

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !156

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !156
  %eq178 = icmp eq i64 %num177, 26, !dbg !156
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !156
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !156
  br i1 %cond180, label %then181, label %else182, !dbg !156

then181:                                          ; preds = %merge176
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr), !dbg !157

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !157

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !157
  %eq185 = icmp eq i64 %num184, 27, !dbg !157
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !157
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !157
  br i1 %cond187, label %then188, label %else189, !dbg !157

then188:                                          ; preds = %merge183
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr), !dbg !158

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !158

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !158
  %eq192 = icmp eq i64 %num191, 29, !dbg !158
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !158
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !158
  br i1 %cond194, label %then195, label %else196, !dbg !158

then195:                                          ; preds = %merge190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), !dbg !159

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !159

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !159
  %eq199 = icmp eq i64 %num198, 30, !dbg !159
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !159
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !159
  br i1 %cond201, label %then202, label %else203, !dbg !159

then202:                                          ; preds = %merge197
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr), !dbg !160

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !160

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !160
  %eq206 = icmp eq i64 %num205, 31, !dbg !160
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !160
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !160
  br i1 %cond208, label %then209, label %else210, !dbg !160

then209:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr), !dbg !161

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !161

merge211:                                         ; preds = %else210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr), !dbg !162
}

define i64 @sig_mask_create() !dbg !163 {
entry:
  ret i64 0, !dbg !164
}

define i64 @sig_mask_add(i64 %0, i64 %1) !dbg !165 {
entry:
  %mask = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %mask, align 8, !dbg !164
  %sig = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %sig, align 8, !dbg !164
  %sig1 = load i64, ptr %sig, align 8, !dbg !164
  %lt = icmp slt i64 %sig1, 1, !dbg !164
  %lt.i64 = zext i1 %lt to i64, !dbg !164
  %cond = trunc i64 %lt.i64 to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  %mask2 = load i64, ptr %mask, align 8, !dbg !169
  ret i64 %mask2, !dbg !169

else:                                             ; preds = %entry
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %sig3 = load i64, ptr %sig, align 8, !dbg !169
  %gt = icmp sgt i64 %sig3, 63, !dbg !169
  %gt.i64 = zext i1 %gt to i64, !dbg !169
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !169
  br i1 %cond4, label %then5, label %else6, !dbg !169

then5:                                            ; preds = %merge
  %mask8 = load i64, ptr %mask, align 8, !dbg !170
  ret i64 %mask8, !dbg !170

else6:                                            ; preds = %merge
  br label %merge7, !dbg !170

merge7:                                           ; preds = %else6
  %sig9 = load i64, ptr %sig, align 8, !dbg !171
  %sub = sub i64 %sig9, 1, !dbg !171
  %shl = shl i64 1, %sub, !dbg !171
  %bit = alloca i64, align 8, !dbg !171
  store i64 %shl, ptr %bit, align 8, !dbg !171
    #dbg_declare(ptr %bit, !167, !DIExpression(), !172)
  %mask10 = load i64, ptr %mask, align 8, !dbg !173
  %or = or i64 %mask10, %shl, !dbg !173
  ret i64 %or, !dbg !173
}

define i1 @sig_mask_has(i64 %0, i64 %1) !dbg !174 {
entry:
  %mask = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %mask, align 8, !dbg !173
  %sig = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %sig, align 8, !dbg !173
  %sig1 = load i64, ptr %sig, align 8, !dbg !173
  %lt = icmp slt i64 %sig1, 1, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret i1 false, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %sig2 = load i64, ptr %sig, align 8, !dbg !178
  %gt = icmp sgt i64 %sig2, 63, !dbg !178
  %gt.i64 = zext i1 %gt to i64, !dbg !178
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !178
  br i1 %cond3, label %then4, label %else5, !dbg !178

then4:                                            ; preds = %merge
  ret i1 false, !dbg !179

else5:                                            ; preds = %merge
  br label %merge6, !dbg !179

merge6:                                           ; preds = %else5
  %sig7 = load i64, ptr %sig, align 8, !dbg !180
  %sub = sub i64 %sig7, 1, !dbg !180
  %shl = shl i64 1, %sub, !dbg !180
  %bit = alloca i64, align 8, !dbg !180
  store i64 %shl, ptr %bit, align 8, !dbg !180
    #dbg_declare(ptr %bit, !176, !DIExpression(), !181)
  %mask8 = load i64, ptr %mask, align 8, !dbg !182
  %and = and i64 %mask8, %shl, !dbg !182
  %result = alloca i64, align 8, !dbg !182
  store i64 %and, ptr %result, align 8, !dbg !182
    #dbg_declare(ptr %result, !177, !DIExpression(), !183)
  %ne = icmp ne i64 %and, 0, !dbg !182
  %ne.i64 = zext i1 %ne to i64, !dbg !182
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !182
  br i1 %cond9, label %then10, label %else11, !dbg !182

then10:                                           ; preds = %merge6
  ret i1 true, !dbg !184

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !184

merge12:                                          ; preds = %else11
  ret i1 false, !dbg !185
}

define i64 @sig_mask_remove(i64 %0, i64 %1) !dbg !186 {
entry:
  %mask = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %mask, align 8, !dbg !185
  %sig = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %sig, align 8, !dbg !185
  %sig1 = load i64, ptr %sig, align 8, !dbg !185
  %lt = icmp slt i64 %sig1, 1, !dbg !185
  %lt.i64 = zext i1 %lt to i64, !dbg !185
  %cond = trunc i64 %lt.i64 to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  %mask2 = load i64, ptr %mask, align 8, !dbg !189
  ret i64 %mask2, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %sig3 = load i64, ptr %sig, align 8, !dbg !189
  %gt = icmp sgt i64 %sig3, 63, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond4, label %then5, label %else6, !dbg !189

then5:                                            ; preds = %merge
  %mask8 = load i64, ptr %mask, align 8, !dbg !190
  ret i64 %mask8, !dbg !190

else6:                                            ; preds = %merge
  br label %merge7, !dbg !190

merge7:                                           ; preds = %else6
  %sig9 = load i64, ptr %sig, align 8, !dbg !191
  %sub = sub i64 %sig9, 1, !dbg !191
  %shl = shl i64 1, %sub, !dbg !191
  %bit = alloca i64, align 8, !dbg !191
  store i64 %shl, ptr %bit, align 8, !dbg !191
    #dbg_declare(ptr %bit, !188, !DIExpression(), !192)
  %mask10 = load i64, ptr %mask, align 8, !dbg !191
  %sig11 = load i64, ptr %sig, align 8, !dbg !191
  %call = call i1 @sig_mask_has(i64 %mask10, i64 %sig11), !dbg !191
  %p.nat = zext i1 %call to i64, !dbg !191
  %cond12 = trunc i64 %p.nat to i1, !dbg !191
  br i1 %cond12, label %then13, label %else14, !dbg !191

then13:                                           ; preds = %merge7
  %mask16 = load i64, ptr %mask, align 8, !dbg !193
  %xor = xor i64 %mask16, %shl, !dbg !193
  ret i64 %xor, !dbg !193

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !193

merge15:                                          ; preds = %else14
  %mask17 = load i64, ptr %mask, align 8, !dbg !194
  ret i64 %mask17, !dbg !194
}

define i64 @sig_mask_count(i64 %0) !dbg !195 {
entry:
  %mask = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %mask, align 8, !dbg !194
  %count = alloca i64, align 8, !dbg !199
  store i64 0, ptr %count, align 8, !dbg !199
    #dbg_declare(ptr %count, !197, !DIExpression(), !200)
  %val = alloca i64, align 8, !dbg !201
  %mask1 = load i64, ptr %mask, align 8, !dbg !201
  store i64 %mask1, ptr %val, align 8, !dbg !201
    #dbg_declare(ptr %val, !198, !DIExpression(), !202)
  %val2 = load i64, ptr %val, align 8, !dbg !201
  %lt = icmp slt i64 %val2, 0, !dbg !201
  %lt.i64 = zext i1 %lt to i64, !dbg !201
  %cond = trunc i64 %lt.i64 to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  store i64 1, ptr %count, align 8, !dbg !203
  %val3 = load i64, ptr %val, align 8, !dbg !204
  %and = and i64 %val3, 9223372036854775807, !dbg !204
  store i64 %and, ptr %val, align 8, !dbg !204
  br label %merge, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %and, %then ], [ 0, %else ], !dbg !204
  br label %while.cond, !dbg !205

while.cond:                                       ; preds = %merge11, %merge
  %val4 = load i64, ptr %val, align 8, !dbg !205
  %gt = icmp sgt i64 %val4, 0, !dbg !205
  %gt.i64 = zext i1 %gt to i64, !dbg !205
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !205
  br i1 %cond5, label %while.body, label %while.end, !dbg !205

while.body:                                       ; preds = %while.cond
  %val6 = load i64, ptr %val, align 8, !dbg !205
  %and7 = and i64 %val6, 1, !dbg !205
  %eq = icmp eq i64 %and7, 1, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond8, label %then9, label %else10, !dbg !205

while.end:                                        ; preds = %while.cond
  %count15 = load i64, ptr %count, align 8, !dbg !206
  ret i64 %count15, !dbg !206

then9:                                            ; preds = %while.body
  %count12 = load i64, ptr %count, align 8, !dbg !207
  %add = add i64 %count12, 1, !dbg !207
  store i64 %add, ptr %count, align 8, !dbg !207
  br label %merge11, !dbg !207

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !207

merge11:                                          ; preds = %else10, %then9
  %ifval13 = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !207
  %val14 = load i64, ptr %val, align 8, !dbg !208
  %shr = ashr i64 %val14, 1, !dbg !208
  store i64 %shr, ptr %val, align 8, !dbg !208
  br label %while.cond, !dbg !208
}

define i64 @sig_mask_union(i64 %0, i64 %1) !dbg !209 {
entry:
  %a = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %a, align 8, !dbg !206
  %b = alloca i64, align 8, !dbg !206
  store i64 %1, ptr %b, align 8, !dbg !206
  %a1 = load i64, ptr %a, align 8, !dbg !210
  %b2 = load i64, ptr %b, align 8, !dbg !210
  %or = or i64 %a1, %b2, !dbg !210
  ret i64 %or, !dbg !210
}

define i64 @sig_mask_intersect(i64 %0, i64 %1) !dbg !211 {
entry:
  %a = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %a, align 8, !dbg !210
  %b = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %b, align 8, !dbg !210
  %a1 = load i64, ptr %a, align 8, !dbg !212
  %b2 = load i64, ptr %b, align 8, !dbg !212
  %and = and i64 %a1, %b2, !dbg !212
  ret i64 %and, !dbg !212
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/signal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "sig_name", linkageName: "sig_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 14, column: 19, scope: !2)
!6 = !DILocation(line: 15, column: 19, scope: !2)
!7 = !DILocation(line: 16, column: 19, scope: !2)
!8 = !DILocation(line: 17, column: 19, scope: !2)
!9 = !DILocation(line: 18, column: 19, scope: !2)
!10 = !DILocation(line: 19, column: 19, scope: !2)
!11 = !DILocation(line: 20, column: 19, scope: !2)
!12 = !DILocation(line: 21, column: 19, scope: !2)
!13 = !DILocation(line: 22, column: 19, scope: !2)
!14 = !DILocation(line: 23, column: 20, scope: !2)
!15 = !DILocation(line: 24, column: 20, scope: !2)
!16 = !DILocation(line: 25, column: 20, scope: !2)
!17 = !DILocation(line: 26, column: 20, scope: !2)
!18 = !DILocation(line: 27, column: 20, scope: !2)
!19 = !DILocation(line: 28, column: 20, scope: !2)
!20 = !DILocation(line: 29, column: 20, scope: !2)
!21 = !DILocation(line: 30, column: 20, scope: !2)
!22 = !DILocation(line: 31, column: 20, scope: !2)
!23 = !DILocation(line: 32, column: 20, scope: !2)
!24 = !DILocation(line: 33, column: 20, scope: !2)
!25 = !DILocation(line: 34, column: 20, scope: !2)
!26 = !DILocation(line: 35, column: 20, scope: !2)
!27 = !DILocation(line: 36, column: 20, scope: !2)
!28 = !DILocation(line: 37, column: 20, scope: !2)
!29 = !DILocation(line: 38, column: 20, scope: !2)
!30 = !DILocation(line: 39, column: 20, scope: !2)
!31 = !DILocation(line: 40, column: 20, scope: !2)
!32 = !DILocation(line: 41, column: 20, scope: !2)
!33 = !DILocation(line: 42, column: 20, scope: !2)
!34 = !DILocation(line: 43, column: 20, scope: !2)
!35 = !DILocation(line: 44, column: 20, scope: !2)
!36 = !DILocation(line: 45, column: 5, scope: !2)
!37 = distinct !DISubprogram(name: "sig_number", linkageName: "sig_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 50, column: 27, scope: !37)
!39 = !DILocation(line: 51, column: 27, scope: !37)
!40 = !DILocation(line: 52, column: 28, scope: !37)
!41 = !DILocation(line: 53, column: 27, scope: !37)
!42 = !DILocation(line: 54, column: 28, scope: !37)
!43 = !DILocation(line: 55, column: 28, scope: !37)
!44 = !DILocation(line: 56, column: 27, scope: !37)
!45 = !DILocation(line: 57, column: 27, scope: !37)
!46 = !DILocation(line: 58, column: 28, scope: !37)
!47 = !DILocation(line: 59, column: 27, scope: !37)
!48 = !DILocation(line: 60, column: 28, scope: !37)
!49 = !DILocation(line: 61, column: 27, scope: !37)
!50 = !DILocation(line: 62, column: 28, scope: !37)
!51 = !DILocation(line: 63, column: 28, scope: !37)
!52 = !DILocation(line: 64, column: 28, scope: !37)
!53 = !DILocation(line: 65, column: 27, scope: !37)
!54 = !DILocation(line: 66, column: 28, scope: !37)
!55 = !DILocation(line: 67, column: 28, scope: !37)
!56 = !DILocation(line: 68, column: 28, scope: !37)
!57 = !DILocation(line: 69, column: 28, scope: !37)
!58 = !DILocation(line: 70, column: 28, scope: !37)
!59 = !DILocation(line: 71, column: 28, scope: !37)
!60 = !DILocation(line: 72, column: 26, scope: !37)
!61 = !DILocation(line: 73, column: 28, scope: !37)
!62 = !DILocation(line: 74, column: 28, scope: !37)
!63 = !DILocation(line: 75, column: 30, scope: !37)
!64 = !DILocation(line: 76, column: 28, scope: !37)
!65 = !DILocation(line: 77, column: 29, scope: !37)
!66 = !DILocation(line: 78, column: 28, scope: !37)
!67 = !DILocation(line: 79, column: 28, scope: !37)
!68 = !DILocation(line: 80, column: 28, scope: !37)
!69 = !DILocation(line: 81, column: 5, scope: !37)
!70 = distinct !DISubprogram(name: "sig_is_fatal", linkageName: "sig_is_fatal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 90, column: 19, scope: !70)
!72 = !DILocation(line: 91, column: 19, scope: !70)
!73 = !DILocation(line: 92, column: 19, scope: !70)
!74 = !DILocation(line: 93, column: 19, scope: !70)
!75 = !DILocation(line: 94, column: 19, scope: !70)
!76 = !DILocation(line: 95, column: 19, scope: !70)
!77 = !DILocation(line: 96, column: 19, scope: !70)
!78 = !DILocation(line: 97, column: 19, scope: !70)
!79 = !DILocation(line: 98, column: 19, scope: !70)
!80 = !DILocation(line: 99, column: 20, scope: !70)
!81 = !DILocation(line: 100, column: 20, scope: !70)
!82 = !DILocation(line: 101, column: 20, scope: !70)
!83 = !DILocation(line: 102, column: 20, scope: !70)
!84 = !DILocation(line: 103, column: 20, scope: !70)
!85 = !DILocation(line: 104, column: 20, scope: !70)
!86 = !DILocation(line: 105, column: 20, scope: !70)
!87 = !DILocation(line: 106, column: 20, scope: !70)
!88 = !DILocation(line: 107, column: 20, scope: !70)
!89 = !DILocation(line: 108, column: 20, scope: !70)
!90 = !DILocation(line: 109, column: 5, scope: !70)
!91 = distinct !DISubprogram(name: "sig_is_catchable", linkageName: "sig_is_catchable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 114, column: 19, scope: !91)
!93 = !DILocation(line: 115, column: 20, scope: !91)
!94 = !DILocation(line: 117, column: 18, scope: !91)
!95 = !DILocation(line: 118, column: 19, scope: !91)
!96 = !DILocation(line: 119, column: 5, scope: !91)
!97 = distinct !DISubprogram(name: "sig_describe", linkageName: "sig_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 128, column: 19, scope: !97)
!99 = !DILocation(line: 129, column: 19, scope: !97)
!100 = !DILocation(line: 130, column: 19, scope: !97)
!101 = !DILocation(line: 131, column: 19, scope: !97)
!102 = !DILocation(line: 132, column: 19, scope: !97)
!103 = !DILocation(line: 133, column: 19, scope: !97)
!104 = !DILocation(line: 134, column: 19, scope: !97)
!105 = !DILocation(line: 135, column: 19, scope: !97)
!106 = !DILocation(line: 136, column: 19, scope: !97)
!107 = !DILocation(line: 137, column: 20, scope: !97)
!108 = !DILocation(line: 138, column: 20, scope: !97)
!109 = !DILocation(line: 139, column: 20, scope: !97)
!110 = !DILocation(line: 140, column: 20, scope: !97)
!111 = !DILocation(line: 141, column: 20, scope: !97)
!112 = !DILocation(line: 142, column: 20, scope: !97)
!113 = !DILocation(line: 143, column: 20, scope: !97)
!114 = !DILocation(line: 144, column: 20, scope: !97)
!115 = !DILocation(line: 145, column: 20, scope: !97)
!116 = !DILocation(line: 146, column: 20, scope: !97)
!117 = !DILocation(line: 147, column: 20, scope: !97)
!118 = !DILocation(line: 148, column: 20, scope: !97)
!119 = !DILocation(line: 149, column: 20, scope: !97)
!120 = !DILocation(line: 150, column: 20, scope: !97)
!121 = !DILocation(line: 151, column: 20, scope: !97)
!122 = !DILocation(line: 152, column: 20, scope: !97)
!123 = !DILocation(line: 153, column: 20, scope: !97)
!124 = !DILocation(line: 154, column: 20, scope: !97)
!125 = !DILocation(line: 155, column: 20, scope: !97)
!126 = !DILocation(line: 156, column: 20, scope: !97)
!127 = !DILocation(line: 157, column: 20, scope: !97)
!128 = !DILocation(line: 158, column: 20, scope: !97)
!129 = !DILocation(line: 159, column: 5, scope: !97)
!130 = distinct !DISubprogram(name: "sig_default_action", linkageName: "sig_default_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 168, column: 19, scope: !130)
!132 = !DILocation(line: 169, column: 19, scope: !130)
!133 = !DILocation(line: 170, column: 19, scope: !130)
!134 = !DILocation(line: 171, column: 19, scope: !130)
!135 = !DILocation(line: 172, column: 19, scope: !130)
!136 = !DILocation(line: 173, column: 19, scope: !130)
!137 = !DILocation(line: 174, column: 20, scope: !130)
!138 = !DILocation(line: 175, column: 20, scope: !130)
!139 = !DILocation(line: 176, column: 20, scope: !130)
!140 = !DILocation(line: 177, column: 20, scope: !130)
!141 = !DILocation(line: 178, column: 20, scope: !130)
!142 = !DILocation(line: 180, column: 20, scope: !130)
!143 = !DILocation(line: 181, column: 20, scope: !130)
!144 = !DILocation(line: 182, column: 20, scope: !130)
!145 = !DILocation(line: 183, column: 20, scope: !130)
!146 = !DILocation(line: 185, column: 20, scope: !130)
!147 = !DILocation(line: 186, column: 20, scope: !130)
!148 = !DILocation(line: 187, column: 20, scope: !130)
!149 = !DILocation(line: 188, column: 20, scope: !130)
!150 = !DILocation(line: 190, column: 19, scope: !130)
!151 = !DILocation(line: 191, column: 19, scope: !130)
!152 = !DILocation(line: 192, column: 19, scope: !130)
!153 = !DILocation(line: 193, column: 20, scope: !130)
!154 = !DILocation(line: 194, column: 20, scope: !130)
!155 = !DILocation(line: 195, column: 20, scope: !130)
!156 = !DILocation(line: 196, column: 20, scope: !130)
!157 = !DILocation(line: 197, column: 20, scope: !130)
!158 = !DILocation(line: 198, column: 20, scope: !130)
!159 = !DILocation(line: 199, column: 20, scope: !130)
!160 = !DILocation(line: 200, column: 20, scope: !130)
!161 = !DILocation(line: 201, column: 20, scope: !130)
!162 = !DILocation(line: 202, column: 5, scope: !130)
!163 = distinct !DISubprogram(name: "sig_mask_create", linkageName: "sig_mask_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 210, column: 5, scope: !163)
!165 = distinct !DISubprogram(name: "sig_mask_add", linkageName: "sig_mask_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167}
!167 = !DILocalVariable(name: "bit", scope: !165, file: !1, line: 217, type: !168)
!168 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!169 = !DILocation(line: 214, column: 18, scope: !165)
!170 = !DILocation(line: 215, column: 19, scope: !165)
!171 = !DILocation(line: 217, column: 5, scope: !165)
!172 = !DILocation(line: 217, scope: !165)
!173 = !DILocation(line: 218, column: 5, scope: !165)
!174 = distinct !DISubprogram(name: "sig_mask_has", linkageName: "sig_mask_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177}
!176 = !DILocalVariable(name: "bit", scope: !174, file: !1, line: 224, type: !168)
!177 = !DILocalVariable(name: "result", scope: !174, file: !1, line: 225, type: !168)
!178 = !DILocation(line: 222, column: 18, scope: !174)
!179 = !DILocation(line: 223, column: 19, scope: !174)
!180 = !DILocation(line: 224, column: 5, scope: !174)
!181 = !DILocation(line: 224, scope: !174)
!182 = !DILocation(line: 225, column: 5, scope: !174)
!183 = !DILocation(line: 225, scope: !174)
!184 = !DILocation(line: 227, column: 9, scope: !174)
!185 = !DILocation(line: 229, column: 5, scope: !174)
!186 = distinct !DISubprogram(name: "sig_mask_remove", linkageName: "sig_mask_remove", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188}
!188 = !DILocalVariable(name: "bit", scope: !186, file: !1, line: 235, type: !168)
!189 = !DILocation(line: 233, column: 18, scope: !186)
!190 = !DILocation(line: 234, column: 19, scope: !186)
!191 = !DILocation(line: 235, column: 5, scope: !186)
!192 = !DILocation(line: 235, scope: !186)
!193 = !DILocation(line: 238, column: 9, scope: !186)
!194 = !DILocation(line: 240, column: 5, scope: !186)
!195 = distinct !DISubprogram(name: "sig_mask_count", linkageName: "sig_mask_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198}
!197 = !DILocalVariable(name: "count", scope: !195, file: !1, line: 245, type: !168)
!198 = !DILocalVariable(name: "val", scope: !195, file: !1, line: 246, type: !168)
!199 = !DILocation(line: 245, column: 5, scope: !195)
!200 = !DILocation(line: 245, scope: !195)
!201 = !DILocation(line: 246, column: 5, scope: !195)
!202 = !DILocation(line: 246, scope: !195)
!203 = !DILocation(line: 249, column: 15, scope: !195)
!204 = !DILocation(line: 251, column: 13, scope: !195)
!205 = !DILocation(line: 253, column: 5, scope: !195)
!206 = !DILocation(line: 259, column: 5, scope: !195)
!207 = !DILocation(line: 255, column: 19, scope: !195)
!208 = !DILocation(line: 257, column: 13, scope: !195)
!209 = distinct !DISubprogram(name: "sig_mask_union", linkageName: "sig_mask_union", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 263, column: 5, scope: !209)
!211 = distinct !DISubprogram(name: "sig_mask_intersect", linkageName: "sig_mask_intersect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 267, column: 5, scope: !211)

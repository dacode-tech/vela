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

declare i64 @println(i64)

define i64 @sig_name(i64 %0) !dbg !2 {
entry:
  %num = alloca i64, align 8
  store i64 %0, ptr %num, align 8
  %num1 = load i64, ptr %num, align 8, !tbaa !5
  %eq = icmp eq i64 %num1, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !9, !tbaa !5
  %eq3 = icmp eq i64 %num2, 2, !dbg !9
  %eq.i644 = zext i1 %eq3 to i64, !dbg !9
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10

else7:                                            ; preds = %merge
  br label %merge8, !dbg !10

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !10, !tbaa !5
  %eq10 = icmp eq i64 %num9, 3, !dbg !10
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !10
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !10
  br i1 %cond12, label %then13, label %else14, !dbg !10

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !11

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !11

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !11, !tbaa !5
  %eq17 = icmp eq i64 %num16, 4, !dbg !11
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !11
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !11
  br i1 %cond19, label %then20, label %else21, !dbg !11

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !12

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !12

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !12, !tbaa !5
  %eq24 = icmp eq i64 %num23, 5, !dbg !12
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !12
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !13

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !13, !tbaa !5
  %eq31 = icmp eq i64 %num30, 6, !dbg !13
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !13
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !13
  br i1 %cond33, label %then34, label %else35, !dbg !13

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !14

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !14

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !14, !tbaa !5
  %eq38 = icmp eq i64 %num37, 7, !dbg !14
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !14
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !14
  br i1 %cond40, label %then41, label %else42, !dbg !14

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !15

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !15

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !15, !tbaa !5
  %eq45 = icmp eq i64 %num44, 8, !dbg !15
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !15
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !15
  br i1 %cond47, label %then48, label %else49, !dbg !15

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !16

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !16

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !16, !tbaa !5
  %eq52 = icmp eq i64 %num51, 9, !dbg !16
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !16
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !17

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !17, !tbaa !5
  %eq59 = icmp eq i64 %num58, 10, !dbg !17
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !17
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !17
  br i1 %cond61, label %then62, label %else63, !dbg !17

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !18

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !18

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !18, !tbaa !5
  %eq66 = icmp eq i64 %num65, 11, !dbg !18
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !18
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !18
  br i1 %cond68, label %then69, label %else70, !dbg !18

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !19

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !19

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !19, !tbaa !5
  %eq73 = icmp eq i64 %num72, 12, !dbg !19
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !19
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !19
  br i1 %cond75, label %then76, label %else77, !dbg !19

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !20

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !20

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !20, !tbaa !5
  %eq80 = icmp eq i64 %num79, 13, !dbg !20
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !20
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !20
  br i1 %cond82, label %then83, label %else84, !dbg !20

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !21

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !21

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !21, !tbaa !5
  %eq87 = icmp eq i64 %num86, 14, !dbg !21
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !21
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !21
  br i1 %cond89, label %then90, label %else91, !dbg !21

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !22

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !22

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !22, !tbaa !5
  %eq94 = icmp eq i64 %num93, 15, !dbg !22
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !22
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !22
  br i1 %cond96, label %then97, label %else98, !dbg !22

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !23

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !23

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !23, !tbaa !5
  %eq101 = icmp eq i64 %num100, 16, !dbg !23
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !23
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !23
  br i1 %cond103, label %then104, label %else105, !dbg !23

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !24

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !24

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !24, !tbaa !5
  %eq108 = icmp eq i64 %num107, 17, !dbg !24
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !24
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !24
  br i1 %cond110, label %then111, label %else112, !dbg !24

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !25

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !25

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !25, !tbaa !5
  %eq115 = icmp eq i64 %num114, 18, !dbg !25
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !25
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !25
  br i1 %cond117, label %then118, label %else119, !dbg !25

then118:                                          ; preds = %merge113
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !26

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !26

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !26, !tbaa !5
  %eq122 = icmp eq i64 %num121, 19, !dbg !26
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !26
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !26
  br i1 %cond124, label %then125, label %else126, !dbg !26

then125:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !27

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !27

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !27, !tbaa !5
  %eq129 = icmp eq i64 %num128, 20, !dbg !27
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !27
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !27
  br i1 %cond131, label %then132, label %else133, !dbg !27

then132:                                          ; preds = %merge127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !28

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !28

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !28, !tbaa !5
  %eq136 = icmp eq i64 %num135, 21, !dbg !28
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !28
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !28
  br i1 %cond138, label %then139, label %else140, !dbg !28

then139:                                          ; preds = %merge134
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !29

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !29

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !29, !tbaa !5
  %eq143 = icmp eq i64 %num142, 22, !dbg !29
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !29
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !29
  br i1 %cond145, label %then146, label %else147, !dbg !29

then146:                                          ; preds = %merge141
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !30

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !30

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !30, !tbaa !5
  %eq150 = icmp eq i64 %num149, 23, !dbg !30
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !30
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !30
  br i1 %cond152, label %then153, label %else154, !dbg !30

then153:                                          ; preds = %merge148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !31

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !31

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !31, !tbaa !5
  %eq157 = icmp eq i64 %num156, 24, !dbg !31
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !31
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !31
  br i1 %cond159, label %then160, label %else161, !dbg !31

then160:                                          ; preds = %merge155
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !32

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !32

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !32, !tbaa !5
  %eq164 = icmp eq i64 %num163, 25, !dbg !32
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !32
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !32
  br i1 %cond166, label %then167, label %else168, !dbg !32

then167:                                          ; preds = %merge162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !33

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !33

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !33, !tbaa !5
  %eq171 = icmp eq i64 %num170, 26, !dbg !33
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !33
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !33
  br i1 %cond173, label %then174, label %else175, !dbg !33

then174:                                          ; preds = %merge169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !34

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !34

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !34, !tbaa !5
  %eq178 = icmp eq i64 %num177, 27, !dbg !34
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !34
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !34
  br i1 %cond180, label %then181, label %else182, !dbg !34

then181:                                          ; preds = %merge176
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !35

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !35

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !35, !tbaa !5
  %eq185 = icmp eq i64 %num184, 28, !dbg !35
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !35
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !35
  br i1 %cond187, label %then188, label %else189, !dbg !35

then188:                                          ; preds = %merge183
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !36

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !36

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !36, !tbaa !5
  %eq192 = icmp eq i64 %num191, 29, !dbg !36
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !36
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !36
  br i1 %cond194, label %then195, label %else196, !dbg !36

then195:                                          ; preds = %merge190
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !37

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !37

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !37, !tbaa !5
  %eq199 = icmp eq i64 %num198, 30, !dbg !37
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !37
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !37
  br i1 %cond201, label %then202, label %else203, !dbg !37

then202:                                          ; preds = %merge197
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !38

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !38

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !38, !tbaa !5
  %eq206 = icmp eq i64 %num205, 31, !dbg !38
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !38
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !38
  br i1 %cond208, label %then209, label %else210, !dbg !38

then209:                                          ; preds = %merge204
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !39

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !39

merge211:                                         ; preds = %else210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !40
}

define i64 @sig_number(i64 %0) !dbg !41 {
entry:
  %name = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %name, align 8, !dbg !40
  %name1 = load i64, ptr %name, align 8, !dbg !40, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !40
  %cond = trunc i64 %streq to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 1, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !42, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !42
  %cond4 = trunc i64 %streq3 to i1, !dbg !42
  br i1 %cond4, label %then5, label %else6, !dbg !42

then5:                                            ; preds = %merge
  ret i64 2, !dbg !43

else6:                                            ; preds = %merge
  br label %merge7, !dbg !43

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !43, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !43
  %cond10 = trunc i64 %streq9 to i1, !dbg !43
  br i1 %cond10, label %then11, label %else12, !dbg !43

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !44

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !44

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !44, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !44
  %cond16 = trunc i64 %streq15 to i1, !dbg !44
  br i1 %cond16, label %then17, label %else18, !dbg !44

then17:                                           ; preds = %merge13
  ret i64 4, !dbg !45

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !45

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !45, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !45
  %cond22 = trunc i64 %streq21 to i1, !dbg !45
  br i1 %cond22, label %then23, label %else24, !dbg !45

then23:                                           ; preds = %merge19
  ret i64 5, !dbg !46

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !46

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !46, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !46
  %cond28 = trunc i64 %streq27 to i1, !dbg !46
  br i1 %cond28, label %then29, label %else30, !dbg !46

then29:                                           ; preds = %merge25
  ret i64 6, !dbg !47

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !47

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !47, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !47
  %cond34 = trunc i64 %streq33 to i1, !dbg !47
  br i1 %cond34, label %then35, label %else36, !dbg !47

then35:                                           ; preds = %merge31
  ret i64 7, !dbg !48

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !48

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !48, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !48
  %cond40 = trunc i64 %streq39 to i1, !dbg !48
  br i1 %cond40, label %then41, label %else42, !dbg !48

then41:                                           ; preds = %merge37
  ret i64 8, !dbg !49

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !49

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !49, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !49
  %cond46 = trunc i64 %streq45 to i1, !dbg !49
  br i1 %cond46, label %then47, label %else48, !dbg !49

then47:                                           ; preds = %merge43
  ret i64 9, !dbg !50

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !50

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !50, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !50
  %cond52 = trunc i64 %streq51 to i1, !dbg !50
  br i1 %cond52, label %then53, label %else54, !dbg !50

then53:                                           ; preds = %merge49
  ret i64 10, !dbg !51

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !51

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !51, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !51
  %cond58 = trunc i64 %streq57 to i1, !dbg !51
  br i1 %cond58, label %then59, label %else60, !dbg !51

then59:                                           ; preds = %merge55
  ret i64 11, !dbg !52

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !52

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !52, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !52
  %cond64 = trunc i64 %streq63 to i1, !dbg !52
  br i1 %cond64, label %then65, label %else66, !dbg !52

then65:                                           ; preds = %merge61
  ret i64 12, !dbg !53

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !53

merge67:                                          ; preds = %else66
  %name68 = load i64, ptr %name, align 8, !dbg !53, !tbaa !5
  %streq69 = call i64 @str_eq(i64 %name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !53
  %cond70 = trunc i64 %streq69 to i1, !dbg !53
  br i1 %cond70, label %then71, label %else72, !dbg !53

then71:                                           ; preds = %merge67
  ret i64 13, !dbg !54

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !54

merge73:                                          ; preds = %else72
  %name74 = load i64, ptr %name, align 8, !dbg !54, !tbaa !5
  %streq75 = call i64 @str_eq(i64 %name74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !54
  %cond76 = trunc i64 %streq75 to i1, !dbg !54
  br i1 %cond76, label %then77, label %else78, !dbg !54

then77:                                           ; preds = %merge73
  ret i64 14, !dbg !55

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !55

merge79:                                          ; preds = %else78
  %name80 = load i64, ptr %name, align 8, !dbg !55, !tbaa !5
  %streq81 = call i64 @str_eq(i64 %name80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !55
  %cond82 = trunc i64 %streq81 to i1, !dbg !55
  br i1 %cond82, label %then83, label %else84, !dbg !55

then83:                                           ; preds = %merge79
  ret i64 15, !dbg !56

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !56

merge85:                                          ; preds = %else84
  %name86 = load i64, ptr %name, align 8, !dbg !56, !tbaa !5
  %streq87 = call i64 @str_eq(i64 %name86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !56
  %cond88 = trunc i64 %streq87 to i1, !dbg !56
  br i1 %cond88, label %then89, label %else90, !dbg !56

then89:                                           ; preds = %merge85
  ret i64 16, !dbg !57

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !57

merge91:                                          ; preds = %else90
  %name92 = load i64, ptr %name, align 8, !dbg !57, !tbaa !5
  %streq93 = call i64 @str_eq(i64 %name92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !57
  %cond94 = trunc i64 %streq93 to i1, !dbg !57
  br i1 %cond94, label %then95, label %else96, !dbg !57

then95:                                           ; preds = %merge91
  ret i64 17, !dbg !58

else96:                                           ; preds = %merge91
  br label %merge97, !dbg !58

merge97:                                          ; preds = %else96
  %name98 = load i64, ptr %name, align 8, !dbg !58, !tbaa !5
  %streq99 = call i64 @str_eq(i64 %name98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !58
  %cond100 = trunc i64 %streq99 to i1, !dbg !58
  br i1 %cond100, label %then101, label %else102, !dbg !58

then101:                                          ; preds = %merge97
  ret i64 18, !dbg !59

else102:                                          ; preds = %merge97
  br label %merge103, !dbg !59

merge103:                                         ; preds = %else102
  %name104 = load i64, ptr %name, align 8, !dbg !59, !tbaa !5
  %streq105 = call i64 @str_eq(i64 %name104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !59
  %cond106 = trunc i64 %streq105 to i1, !dbg !59
  br i1 %cond106, label %then107, label %else108, !dbg !59

then107:                                          ; preds = %merge103
  ret i64 19, !dbg !60

else108:                                          ; preds = %merge103
  br label %merge109, !dbg !60

merge109:                                         ; preds = %else108
  %name110 = load i64, ptr %name, align 8, !dbg !60, !tbaa !5
  %streq111 = call i64 @str_eq(i64 %name110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !60
  %cond112 = trunc i64 %streq111 to i1, !dbg !60
  br i1 %cond112, label %then113, label %else114, !dbg !60

then113:                                          ; preds = %merge109
  ret i64 20, !dbg !61

else114:                                          ; preds = %merge109
  br label %merge115, !dbg !61

merge115:                                         ; preds = %else114
  %name116 = load i64, ptr %name, align 8, !dbg !61, !tbaa !5
  %streq117 = call i64 @str_eq(i64 %name116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !61
  %cond118 = trunc i64 %streq117 to i1, !dbg !61
  br i1 %cond118, label %then119, label %else120, !dbg !61

then119:                                          ; preds = %merge115
  ret i64 21, !dbg !62

else120:                                          ; preds = %merge115
  br label %merge121, !dbg !62

merge121:                                         ; preds = %else120
  %name122 = load i64, ptr %name, align 8, !dbg !62, !tbaa !5
  %streq123 = call i64 @str_eq(i64 %name122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !62
  %cond124 = trunc i64 %streq123 to i1, !dbg !62
  br i1 %cond124, label %then125, label %else126, !dbg !62

then125:                                          ; preds = %merge121
  ret i64 22, !dbg !63

else126:                                          ; preds = %merge121
  br label %merge127, !dbg !63

merge127:                                         ; preds = %else126
  %name128 = load i64, ptr %name, align 8, !dbg !63, !tbaa !5
  %streq129 = call i64 @str_eq(i64 %name128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !63
  %cond130 = trunc i64 %streq129 to i1, !dbg !63
  br i1 %cond130, label %then131, label %else132, !dbg !63

then131:                                          ; preds = %merge127
  ret i64 23, !dbg !64

else132:                                          ; preds = %merge127
  br label %merge133, !dbg !64

merge133:                                         ; preds = %else132
  %name134 = load i64, ptr %name, align 8, !dbg !64, !tbaa !5
  %streq135 = call i64 @str_eq(i64 %name134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !64
  %cond136 = trunc i64 %streq135 to i1, !dbg !64
  br i1 %cond136, label %then137, label %else138, !dbg !64

then137:                                          ; preds = %merge133
  ret i64 24, !dbg !65

else138:                                          ; preds = %merge133
  br label %merge139, !dbg !65

merge139:                                         ; preds = %else138
  %name140 = load i64, ptr %name, align 8, !dbg !65, !tbaa !5
  %streq141 = call i64 @str_eq(i64 %name140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !65
  %cond142 = trunc i64 %streq141 to i1, !dbg !65
  br i1 %cond142, label %then143, label %else144, !dbg !65

then143:                                          ; preds = %merge139
  ret i64 25, !dbg !66

else144:                                          ; preds = %merge139
  br label %merge145, !dbg !66

merge145:                                         ; preds = %else144
  %name146 = load i64, ptr %name, align 8, !dbg !66, !tbaa !5
  %streq147 = call i64 @str_eq(i64 %name146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !66
  %cond148 = trunc i64 %streq147 to i1, !dbg !66
  br i1 %cond148, label %then149, label %else150, !dbg !66

then149:                                          ; preds = %merge145
  ret i64 26, !dbg !67

else150:                                          ; preds = %merge145
  br label %merge151, !dbg !67

merge151:                                         ; preds = %else150
  %name152 = load i64, ptr %name, align 8, !dbg !67, !tbaa !5
  %streq153 = call i64 @str_eq(i64 %name152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !67
  %cond154 = trunc i64 %streq153 to i1, !dbg !67
  br i1 %cond154, label %then155, label %else156, !dbg !67

then155:                                          ; preds = %merge151
  ret i64 27, !dbg !68

else156:                                          ; preds = %merge151
  br label %merge157, !dbg !68

merge157:                                         ; preds = %else156
  %name158 = load i64, ptr %name, align 8, !dbg !68, !tbaa !5
  %streq159 = call i64 @str_eq(i64 %name158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !68
  %cond160 = trunc i64 %streq159 to i1, !dbg !68
  br i1 %cond160, label %then161, label %else162, !dbg !68

then161:                                          ; preds = %merge157
  ret i64 28, !dbg !69

else162:                                          ; preds = %merge157
  br label %merge163, !dbg !69

merge163:                                         ; preds = %else162
  %name164 = load i64, ptr %name, align 8, !dbg !69, !tbaa !5
  %streq165 = call i64 @str_eq(i64 %name164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !69
  %cond166 = trunc i64 %streq165 to i1, !dbg !69
  br i1 %cond166, label %then167, label %else168, !dbg !69

then167:                                          ; preds = %merge163
  ret i64 29, !dbg !70

else168:                                          ; preds = %merge163
  br label %merge169, !dbg !70

merge169:                                         ; preds = %else168
  %name170 = load i64, ptr %name, align 8, !dbg !70, !tbaa !5
  %streq171 = call i64 @str_eq(i64 %name170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !70
  %cond172 = trunc i64 %streq171 to i1, !dbg !70
  br i1 %cond172, label %then173, label %else174, !dbg !70

then173:                                          ; preds = %merge169
  ret i64 30, !dbg !71

else174:                                          ; preds = %merge169
  br label %merge175, !dbg !71

merge175:                                         ; preds = %else174
  %name176 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %streq177 = call i64 @str_eq(i64 %name176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !71
  %cond178 = trunc i64 %streq177 to i1, !dbg !71
  br i1 %cond178, label %then179, label %else180, !dbg !71

then179:                                          ; preds = %merge175
  ret i64 31, !dbg !72

else180:                                          ; preds = %merge175
  br label %merge181, !dbg !72

merge181:                                         ; preds = %else180
  ret i64 -1, !dbg !73
}

declare i64 @str_eq(i64, i64)

define i64 @sig_is_fatal(i64 %0) !dbg !74 {
entry:
  %num = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %num, align 8, !dbg !73
  %num1 = load i64, ptr %num, align 8, !dbg !73, !tbaa !5
  %eq = icmp eq i64 %num1, 1, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 1, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !75, !tbaa !5
  %eq3 = icmp eq i64 %num2, 2, !dbg !75
  %eq.i644 = zext i1 %eq3 to i64, !dbg !75
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !75
  br i1 %cond5, label %then6, label %else7, !dbg !75

then6:                                            ; preds = %merge
  ret i64 1, !dbg !76

else7:                                            ; preds = %merge
  br label %merge8, !dbg !76

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !76, !tbaa !5
  %eq10 = icmp eq i64 %num9, 3, !dbg !76
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !76
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !76
  br i1 %cond12, label %then13, label %else14, !dbg !76

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !77

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !77

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !77, !tbaa !5
  %eq17 = icmp eq i64 %num16, 4, !dbg !77
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !77
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !77
  br i1 %cond19, label %then20, label %else21, !dbg !77

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !78

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !78

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !78, !tbaa !5
  %eq24 = icmp eq i64 %num23, 5, !dbg !78
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !78
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !78
  br i1 %cond26, label %then27, label %else28, !dbg !78

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !79

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !79

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !79, !tbaa !5
  %eq31 = icmp eq i64 %num30, 6, !dbg !79
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !79
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !79
  br i1 %cond33, label %then34, label %else35, !dbg !79

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !80

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !80

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !80, !tbaa !5
  %eq38 = icmp eq i64 %num37, 7, !dbg !80
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !80
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !80
  br i1 %cond40, label %then41, label %else42, !dbg !80

then41:                                           ; preds = %merge36
  ret i64 1, !dbg !81

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !81

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !81, !tbaa !5
  %eq45 = icmp eq i64 %num44, 8, !dbg !81
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !81
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !81
  br i1 %cond47, label %then48, label %else49, !dbg !81

then48:                                           ; preds = %merge43
  ret i64 1, !dbg !82

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !82

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !82, !tbaa !5
  %eq52 = icmp eq i64 %num51, 9, !dbg !82
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !82
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !82
  br i1 %cond54, label %then55, label %else56, !dbg !82

then55:                                           ; preds = %merge50
  ret i64 1, !dbg !83

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !83

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !83, !tbaa !5
  %eq59 = icmp eq i64 %num58, 10, !dbg !83
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !83
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !83
  br i1 %cond61, label %then62, label %else63, !dbg !83

then62:                                           ; preds = %merge57
  ret i64 1, !dbg !84

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !84

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !84, !tbaa !5
  %eq66 = icmp eq i64 %num65, 11, !dbg !84
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !84
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !84
  br i1 %cond68, label %then69, label %else70, !dbg !84

then69:                                           ; preds = %merge64
  ret i64 1, !dbg !85

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !85

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !85, !tbaa !5
  %eq73 = icmp eq i64 %num72, 12, !dbg !85
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !85
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !85
  br i1 %cond75, label %then76, label %else77, !dbg !85

then76:                                           ; preds = %merge71
  ret i64 1, !dbg !86

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !86

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !86, !tbaa !5
  %eq80 = icmp eq i64 %num79, 13, !dbg !86
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !86
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !86
  br i1 %cond82, label %then83, label %else84, !dbg !86

then83:                                           ; preds = %merge78
  ret i64 1, !dbg !87

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !87

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !87, !tbaa !5
  %eq87 = icmp eq i64 %num86, 14, !dbg !87
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !87
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !87
  br i1 %cond89, label %then90, label %else91, !dbg !87

then90:                                           ; preds = %merge85
  ret i64 1, !dbg !88

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !88

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !88, !tbaa !5
  %eq94 = icmp eq i64 %num93, 15, !dbg !88
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !88
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !88
  br i1 %cond96, label %then97, label %else98, !dbg !88

then97:                                           ; preds = %merge92
  ret i64 1, !dbg !89

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !89

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !89, !tbaa !5
  %eq101 = icmp eq i64 %num100, 24, !dbg !89
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !89
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !89
  br i1 %cond103, label %then104, label %else105, !dbg !89

then104:                                          ; preds = %merge99
  ret i64 1, !dbg !90

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !90

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !90, !tbaa !5
  %eq108 = icmp eq i64 %num107, 25, !dbg !90
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !90
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !90
  br i1 %cond110, label %then111, label %else112, !dbg !90

then111:                                          ; preds = %merge106
  ret i64 1, !dbg !91

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !91

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !91, !tbaa !5
  %eq115 = icmp eq i64 %num114, 30, !dbg !91
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !91
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !91
  br i1 %cond117, label %then118, label %else119, !dbg !91

then118:                                          ; preds = %merge113
  ret i64 1, !dbg !92

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !92

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !92, !tbaa !5
  %eq122 = icmp eq i64 %num121, 31, !dbg !92
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !92
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !92
  br i1 %cond124, label %then125, label %else126, !dbg !92

then125:                                          ; preds = %merge120
  ret i64 1, !dbg !93

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !93

merge127:                                         ; preds = %else126
  ret i64 0, !dbg !94
}

define i64 @sig_is_catchable(i64 %0) !dbg !95 {
entry:
  %num = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %num, align 8, !dbg !94
  %num1 = load i64, ptr %num, align 8, !dbg !94, !tbaa !5
  %eq = icmp eq i64 %num1, 9, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  ret i64 0, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !96, !tbaa !5
  %eq3 = icmp eq i64 %num2, 17, !dbg !96
  %eq.i644 = zext i1 %eq3 to i64, !dbg !96
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !96
  br i1 %cond5, label %then6, label %else7, !dbg !96

then6:                                            ; preds = %merge
  ret i64 0, !dbg !97

else7:                                            ; preds = %merge
  br label %merge8, !dbg !97

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !97, !tbaa !5
  %lt = icmp slt i64 %num9, 1, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond10, label %then11, label %else12, !dbg !97

then11:                                           ; preds = %merge8
  ret i64 0, !dbg !98

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !98

merge13:                                          ; preds = %else12
  %num14 = load i64, ptr %num, align 8, !dbg !98, !tbaa !5
  %gt = icmp sgt i64 %num14, 31, !dbg !98
  %gt.i64 = zext i1 %gt to i64, !dbg !98
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !98
  br i1 %cond15, label %then16, label %else17, !dbg !98

then16:                                           ; preds = %merge13
  ret i64 0, !dbg !99

else17:                                           ; preds = %merge13
  br label %merge18, !dbg !99

merge18:                                          ; preds = %else17
  ret i64 1, !dbg !100
}

define i64 @sig_describe(i64 %0) !dbg !101 {
entry:
  %num = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %num, align 8, !dbg !100
  %num1 = load i64, ptr %num, align 8, !dbg !100, !tbaa !5
  %eq = icmp eq i64 %num1, 1, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !102, !tbaa !5
  %eq3 = icmp eq i64 %num2, 2, !dbg !102
  %eq.i644 = zext i1 %eq3 to i64, !dbg !102
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !102
  br i1 %cond5, label %then6, label %else7, !dbg !102

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !103

else7:                                            ; preds = %merge
  br label %merge8, !dbg !103

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !103, !tbaa !5
  %eq10 = icmp eq i64 %num9, 3, !dbg !103
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !103
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !103
  br i1 %cond12, label %then13, label %else14, !dbg !103

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !104

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !104

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !104, !tbaa !5
  %eq17 = icmp eq i64 %num16, 4, !dbg !104
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !104
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !104
  br i1 %cond19, label %then20, label %else21, !dbg !104

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !105

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !105

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !105, !tbaa !5
  %eq24 = icmp eq i64 %num23, 5, !dbg !105
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !105
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !105
  br i1 %cond26, label %then27, label %else28, !dbg !105

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !106

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !106

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !106, !tbaa !5
  %eq31 = icmp eq i64 %num30, 6, !dbg !106
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !106
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !106
  br i1 %cond33, label %then34, label %else35, !dbg !106

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !107

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !107

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !107, !tbaa !5
  %eq38 = icmp eq i64 %num37, 7, !dbg !107
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !107
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !107
  br i1 %cond40, label %then41, label %else42, !dbg !107

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !108

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !108

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !108, !tbaa !5
  %eq45 = icmp eq i64 %num44, 8, !dbg !108
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !108
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !108
  br i1 %cond47, label %then48, label %else49, !dbg !108

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !109

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !109

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !109, !tbaa !5
  %eq52 = icmp eq i64 %num51, 9, !dbg !109
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !109
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !109
  br i1 %cond54, label %then55, label %else56, !dbg !109

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !110

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !110

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !110, !tbaa !5
  %eq59 = icmp eq i64 %num58, 10, !dbg !110
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !110
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !110
  br i1 %cond61, label %then62, label %else63, !dbg !110

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !111

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !111

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !111, !tbaa !5
  %eq66 = icmp eq i64 %num65, 11, !dbg !111
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !111
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !111
  br i1 %cond68, label %then69, label %else70, !dbg !111

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !112

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !112

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !112, !tbaa !5
  %eq73 = icmp eq i64 %num72, 12, !dbg !112
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !112
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !112
  br i1 %cond75, label %then76, label %else77, !dbg !112

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !113

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !113

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !113, !tbaa !5
  %eq80 = icmp eq i64 %num79, 13, !dbg !113
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !113
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !113
  br i1 %cond82, label %then83, label %else84, !dbg !113

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !114

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !114

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !114, !tbaa !5
  %eq87 = icmp eq i64 %num86, 14, !dbg !114
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !114
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !114
  br i1 %cond89, label %then90, label %else91, !dbg !114

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !115

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !115

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !115, !tbaa !5
  %eq94 = icmp eq i64 %num93, 15, !dbg !115
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !115
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !115
  br i1 %cond96, label %then97, label %else98, !dbg !115

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !116

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !116

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !116, !tbaa !5
  %eq101 = icmp eq i64 %num100, 16, !dbg !116
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !116
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !116
  br i1 %cond103, label %then104, label %else105, !dbg !116

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !117

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !117

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !117, !tbaa !5
  %eq108 = icmp eq i64 %num107, 17, !dbg !117
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !117
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !117
  br i1 %cond110, label %then111, label %else112, !dbg !117

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !118

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !118

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !118, !tbaa !5
  %eq115 = icmp eq i64 %num114, 18, !dbg !118
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !118
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !118
  br i1 %cond117, label %then118, label %else119, !dbg !118

then118:                                          ; preds = %merge113
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !119

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !119

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !119, !tbaa !5
  %eq122 = icmp eq i64 %num121, 19, !dbg !119
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !119
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !119
  br i1 %cond124, label %then125, label %else126, !dbg !119

then125:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !120

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !120

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !120, !tbaa !5
  %eq129 = icmp eq i64 %num128, 20, !dbg !120
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !120
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !120
  br i1 %cond131, label %then132, label %else133, !dbg !120

then132:                                          ; preds = %merge127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !121

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !121

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !121, !tbaa !5
  %eq136 = icmp eq i64 %num135, 21, !dbg !121
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !121
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !121
  br i1 %cond138, label %then139, label %else140, !dbg !121

then139:                                          ; preds = %merge134
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !122

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !122

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !122, !tbaa !5
  %eq143 = icmp eq i64 %num142, 22, !dbg !122
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !122
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !122
  br i1 %cond145, label %then146, label %else147, !dbg !122

then146:                                          ; preds = %merge141
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !123

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !123

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !123, !tbaa !5
  %eq150 = icmp eq i64 %num149, 23, !dbg !123
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !123
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !123
  br i1 %cond152, label %then153, label %else154, !dbg !123

then153:                                          ; preds = %merge148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !124

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !124

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !124, !tbaa !5
  %eq157 = icmp eq i64 %num156, 24, !dbg !124
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !124
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !124
  br i1 %cond159, label %then160, label %else161, !dbg !124

then160:                                          ; preds = %merge155
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !125

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !125

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !125, !tbaa !5
  %eq164 = icmp eq i64 %num163, 25, !dbg !125
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !125
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !125
  br i1 %cond166, label %then167, label %else168, !dbg !125

then167:                                          ; preds = %merge162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !126

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !126

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !126, !tbaa !5
  %eq171 = icmp eq i64 %num170, 26, !dbg !126
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !126
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !126
  br i1 %cond173, label %then174, label %else175, !dbg !126

then174:                                          ; preds = %merge169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !127

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !127

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !127, !tbaa !5
  %eq178 = icmp eq i64 %num177, 27, !dbg !127
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !127
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !127
  br i1 %cond180, label %then181, label %else182, !dbg !127

then181:                                          ; preds = %merge176
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !128

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !128

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !128, !tbaa !5
  %eq185 = icmp eq i64 %num184, 28, !dbg !128
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !128
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !128
  br i1 %cond187, label %then188, label %else189, !dbg !128

then188:                                          ; preds = %merge183
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !129

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !129

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !129, !tbaa !5
  %eq192 = icmp eq i64 %num191, 29, !dbg !129
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !129
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !129
  br i1 %cond194, label %then195, label %else196, !dbg !129

then195:                                          ; preds = %merge190
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !130

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !130

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !130, !tbaa !5
  %eq199 = icmp eq i64 %num198, 30, !dbg !130
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !130
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !130
  br i1 %cond201, label %then202, label %else203, !dbg !130

then202:                                          ; preds = %merge197
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !131

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !131

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !131, !tbaa !5
  %eq206 = icmp eq i64 %num205, 31, !dbg !131
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !131
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !131
  br i1 %cond208, label %then209, label %else210, !dbg !131

then209:                                          ; preds = %merge204
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !132

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !132

merge211:                                         ; preds = %else210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !133
}

define i64 @sig_default_action(i64 %0) !dbg !134 {
entry:
  %num = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %num, align 8, !dbg !133
  %num1 = load i64, ptr %num, align 8, !dbg !133, !tbaa !5
  %eq = icmp eq i64 %num1, 3, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !135

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %num2 = load i64, ptr %num, align 8, !dbg !135, !tbaa !5
  %eq3 = icmp eq i64 %num2, 4, !dbg !135
  %eq.i644 = zext i1 %eq3 to i64, !dbg !135
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !135
  br i1 %cond5, label %then6, label %else7, !dbg !135

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !136

else7:                                            ; preds = %merge
  br label %merge8, !dbg !136

merge8:                                           ; preds = %else7
  %num9 = load i64, ptr %num, align 8, !dbg !136, !tbaa !5
  %eq10 = icmp eq i64 %num9, 5, !dbg !136
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !136
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !136
  br i1 %cond12, label %then13, label %else14, !dbg !136

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !137

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !137

merge15:                                          ; preds = %else14
  %num16 = load i64, ptr %num, align 8, !dbg !137, !tbaa !5
  %eq17 = icmp eq i64 %num16, 6, !dbg !137
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !137
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !137
  br i1 %cond19, label %then20, label %else21, !dbg !137

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !138

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !138

merge22:                                          ; preds = %else21
  %num23 = load i64, ptr %num, align 8, !dbg !138, !tbaa !5
  %eq24 = icmp eq i64 %num23, 7, !dbg !138
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !138
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !138
  br i1 %cond26, label %then27, label %else28, !dbg !138

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !139

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !139

merge29:                                          ; preds = %else28
  %num30 = load i64, ptr %num, align 8, !dbg !139, !tbaa !5
  %eq31 = icmp eq i64 %num30, 8, !dbg !139
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !139
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !139
  br i1 %cond33, label %then34, label %else35, !dbg !139

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !140

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !140

merge36:                                          ; preds = %else35
  %num37 = load i64, ptr %num, align 8, !dbg !140, !tbaa !5
  %eq38 = icmp eq i64 %num37, 10, !dbg !140
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !140
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !140
  br i1 %cond40, label %then41, label %else42, !dbg !140

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), !dbg !141

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !141

merge43:                                          ; preds = %else42
  %num44 = load i64, ptr %num, align 8, !dbg !141, !tbaa !5
  %eq45 = icmp eq i64 %num44, 11, !dbg !141
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !141
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !141
  br i1 %cond47, label %then48, label %else49, !dbg !141

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), !dbg !142

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !142

merge50:                                          ; preds = %else49
  %num51 = load i64, ptr %num, align 8, !dbg !142, !tbaa !5
  %eq52 = icmp eq i64 %num51, 12, !dbg !142
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !142
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !142
  br i1 %cond54, label %then55, label %else56, !dbg !142

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), !dbg !143

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !143

merge57:                                          ; preds = %else56
  %num58 = load i64, ptr %num, align 8, !dbg !143, !tbaa !5
  %eq59 = icmp eq i64 %num58, 24, !dbg !143
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !143
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !143
  br i1 %cond61, label %then62, label %else63, !dbg !143

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), !dbg !144

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !144

merge64:                                          ; preds = %else63
  %num65 = load i64, ptr %num, align 8, !dbg !144, !tbaa !5
  %eq66 = icmp eq i64 %num65, 25, !dbg !144
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !144
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !144
  br i1 %cond68, label %then69, label %else70, !dbg !144

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), !dbg !145

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !145

merge71:                                          ; preds = %else70
  %num72 = load i64, ptr %num, align 8, !dbg !145, !tbaa !5
  %eq73 = icmp eq i64 %num72, 17, !dbg !145
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !145
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !145
  br i1 %cond75, label %then76, label %else77, !dbg !145

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), !dbg !146

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !146

merge78:                                          ; preds = %else77
  %num79 = load i64, ptr %num, align 8, !dbg !146, !tbaa !5
  %eq80 = icmp eq i64 %num79, 18, !dbg !146
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !146
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !146
  br i1 %cond82, label %then83, label %else84, !dbg !146

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), !dbg !147

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !147

merge85:                                          ; preds = %else84
  %num86 = load i64, ptr %num, align 8, !dbg !147, !tbaa !5
  %eq87 = icmp eq i64 %num86, 21, !dbg !147
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !147
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !147
  br i1 %cond89, label %then90, label %else91, !dbg !147

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), !dbg !148

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !148

merge92:                                          ; preds = %else91
  %num93 = load i64, ptr %num, align 8, !dbg !148, !tbaa !5
  %eq94 = icmp eq i64 %num93, 22, !dbg !148
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !148
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !148
  br i1 %cond96, label %then97, label %else98, !dbg !148

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), !dbg !149

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !149

merge99:                                          ; preds = %else98
  %num100 = load i64, ptr %num, align 8, !dbg !149, !tbaa !5
  %eq101 = icmp eq i64 %num100, 19, !dbg !149
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !149
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !149
  br i1 %cond103, label %then104, label %else105, !dbg !149

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), !dbg !150

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !150

merge106:                                         ; preds = %else105
  %num107 = load i64, ptr %num, align 8, !dbg !150, !tbaa !5
  %eq108 = icmp eq i64 %num107, 20, !dbg !150
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !150
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !150
  br i1 %cond110, label %then111, label %else112, !dbg !150

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), !dbg !151

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !151

merge113:                                         ; preds = %else112
  %num114 = load i64, ptr %num, align 8, !dbg !151, !tbaa !5
  %eq115 = icmp eq i64 %num114, 16, !dbg !151
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !151
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !151
  br i1 %cond117, label %then118, label %else119, !dbg !151

then118:                                          ; preds = %merge113
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), !dbg !152

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !152

merge120:                                         ; preds = %else119
  %num121 = load i64, ptr %num, align 8, !dbg !152, !tbaa !5
  %eq122 = icmp eq i64 %num121, 28, !dbg !152
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !152
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !152
  br i1 %cond124, label %then125, label %else126, !dbg !152

then125:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), !dbg !153

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !153

merge127:                                         ; preds = %else126
  %num128 = load i64, ptr %num, align 8, !dbg !153, !tbaa !5
  %eq129 = icmp eq i64 %num128, 1, !dbg !153
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !153
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !153
  br i1 %cond131, label %then132, label %else133, !dbg !153

then132:                                          ; preds = %merge127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), !dbg !154

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !154

merge134:                                         ; preds = %else133
  %num135 = load i64, ptr %num, align 8, !dbg !154, !tbaa !5
  %eq136 = icmp eq i64 %num135, 2, !dbg !154
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !154
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !154
  br i1 %cond138, label %then139, label %else140, !dbg !154

then139:                                          ; preds = %merge134
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), !dbg !155

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !155

merge141:                                         ; preds = %else140
  %num142 = load i64, ptr %num, align 8, !dbg !155, !tbaa !5
  %eq143 = icmp eq i64 %num142, 9, !dbg !155
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !155
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !155
  br i1 %cond145, label %then146, label %else147, !dbg !155

then146:                                          ; preds = %merge141
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), !dbg !156

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !156

merge148:                                         ; preds = %else147
  %num149 = load i64, ptr %num, align 8, !dbg !156, !tbaa !5
  %eq150 = icmp eq i64 %num149, 13, !dbg !156
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !156
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !156
  br i1 %cond152, label %then153, label %else154, !dbg !156

then153:                                          ; preds = %merge148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), !dbg !157

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !157

merge155:                                         ; preds = %else154
  %num156 = load i64, ptr %num, align 8, !dbg !157, !tbaa !5
  %eq157 = icmp eq i64 %num156, 14, !dbg !157
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !157
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !157
  br i1 %cond159, label %then160, label %else161, !dbg !157

then160:                                          ; preds = %merge155
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), !dbg !158

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !158

merge162:                                         ; preds = %else161
  %num163 = load i64, ptr %num, align 8, !dbg !158, !tbaa !5
  %eq164 = icmp eq i64 %num163, 15, !dbg !158
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !158
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !158
  br i1 %cond166, label %then167, label %else168, !dbg !158

then167:                                          ; preds = %merge162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), !dbg !159

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !159

merge169:                                         ; preds = %else168
  %num170 = load i64, ptr %num, align 8, !dbg !159, !tbaa !5
  %eq171 = icmp eq i64 %num170, 23, !dbg !159
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !159
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !159
  br i1 %cond173, label %then174, label %else175, !dbg !159

then174:                                          ; preds = %merge169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), !dbg !160

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !160

merge176:                                         ; preds = %else175
  %num177 = load i64, ptr %num, align 8, !dbg !160, !tbaa !5
  %eq178 = icmp eq i64 %num177, 26, !dbg !160
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !160
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !160
  br i1 %cond180, label %then181, label %else182, !dbg !160

then181:                                          ; preds = %merge176
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), !dbg !161

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !161

merge183:                                         ; preds = %else182
  %num184 = load i64, ptr %num, align 8, !dbg !161, !tbaa !5
  %eq185 = icmp eq i64 %num184, 27, !dbg !161
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !161
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !161
  br i1 %cond187, label %then188, label %else189, !dbg !161

then188:                                          ; preds = %merge183
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), !dbg !162

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !162

merge190:                                         ; preds = %else189
  %num191 = load i64, ptr %num, align 8, !dbg !162, !tbaa !5
  %eq192 = icmp eq i64 %num191, 29, !dbg !162
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !162
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !162
  br i1 %cond194, label %then195, label %else196, !dbg !162

then195:                                          ; preds = %merge190
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), !dbg !163

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !163

merge197:                                         ; preds = %else196
  %num198 = load i64, ptr %num, align 8, !dbg !163, !tbaa !5
  %eq199 = icmp eq i64 %num198, 30, !dbg !163
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !163
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !163
  br i1 %cond201, label %then202, label %else203, !dbg !163

then202:                                          ; preds = %merge197
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), !dbg !164

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !164

merge204:                                         ; preds = %else203
  %num205 = load i64, ptr %num, align 8, !dbg !164, !tbaa !5
  %eq206 = icmp eq i64 %num205, 31, !dbg !164
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !164
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !164
  br i1 %cond208, label %then209, label %else210, !dbg !164

then209:                                          ; preds = %merge204
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), !dbg !165

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !165

merge211:                                         ; preds = %else210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), !dbg !166
}

define i64 @sig_mask_create() !dbg !167 {
entry:
  ret i64 0, !dbg !168
}

define i64 @sig_mask_add(i64 %0, i64 %1) !dbg !169 {
entry:
  %mask = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %mask, align 8, !dbg !168
  %sig = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %sig, align 8, !dbg !168
  %sig1 = load i64, ptr %sig, align 8, !dbg !168, !tbaa !5
  %lt = icmp slt i64 %sig1, 1, !dbg !168
  %lt.i64 = zext i1 %lt to i64, !dbg !168
  %cond = trunc i64 %lt.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %mask2 = load i64, ptr %mask, align 8, !dbg !173, !tbaa !5
  ret i64 %mask2, !dbg !173

else:                                             ; preds = %entry
  br label %merge, !dbg !173

merge:                                            ; preds = %else
  %sig3 = load i64, ptr %sig, align 8, !dbg !173, !tbaa !5
  %gt = icmp sgt i64 %sig3, 63, !dbg !173
  %gt.i64 = zext i1 %gt to i64, !dbg !173
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !173
  br i1 %cond4, label %then5, label %else6, !dbg !173

then5:                                            ; preds = %merge
  %mask8 = load i64, ptr %mask, align 8, !dbg !174, !tbaa !5
  ret i64 %mask8, !dbg !174

else6:                                            ; preds = %merge
  br label %merge7, !dbg !174

merge7:                                           ; preds = %else6
  %sig9 = load i64, ptr %sig, align 8, !dbg !175, !tbaa !5
  %sub = sub i64 %sig9, 1, !dbg !175
  %shl = shl i64 1, %sub, !dbg !175
  %bit = alloca i64, align 8, !dbg !175
  store i64 %shl, ptr %bit, align 8, !dbg !175
    #dbg_declare(ptr %bit, !171, !DIExpression(), !176)
  %mask10 = load i64, ptr %mask, align 8, !dbg !177, !tbaa !5
  %or = or i64 %mask10, %shl, !dbg !177
  ret i64 %or, !dbg !177
}

define i64 @sig_mask_has(i64 %0, i64 %1) !dbg !178 {
entry:
  %mask = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %mask, align 8, !dbg !177
  %sig = alloca i64, align 8, !dbg !177
  store i64 %1, ptr %sig, align 8, !dbg !177
  %sig1 = load i64, ptr %sig, align 8, !dbg !177, !tbaa !5
  %lt = icmp slt i64 %sig1, 1, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  ret i64 0, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %sig2 = load i64, ptr %sig, align 8, !dbg !182, !tbaa !5
  %gt = icmp sgt i64 %sig2, 63, !dbg !182
  %gt.i64 = zext i1 %gt to i64, !dbg !182
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !182
  br i1 %cond3, label %then4, label %else5, !dbg !182

then4:                                            ; preds = %merge
  ret i64 0, !dbg !183

else5:                                            ; preds = %merge
  br label %merge6, !dbg !183

merge6:                                           ; preds = %else5
  %sig7 = load i64, ptr %sig, align 8, !dbg !184, !tbaa !5
  %sub = sub i64 %sig7, 1, !dbg !184
  %shl = shl i64 1, %sub, !dbg !184
  %bit = alloca i64, align 8, !dbg !184
  store i64 %shl, ptr %bit, align 8, !dbg !184
    #dbg_declare(ptr %bit, !180, !DIExpression(), !185)
  %mask8 = load i64, ptr %mask, align 8, !dbg !186, !tbaa !5
  %and = and i64 %mask8, %shl, !dbg !186
  %result = alloca i64, align 8, !dbg !186
  store i64 %and, ptr %result, align 8, !dbg !186
    #dbg_declare(ptr %result, !181, !DIExpression(), !187)
  %ne = icmp ne i64 %and, 0, !dbg !186
  %ne.i64 = zext i1 %ne to i64, !dbg !186
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !186
  br i1 %cond9, label %then10, label %else11, !dbg !186

then10:                                           ; preds = %merge6
  ret i64 1, !dbg !188

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !188

merge12:                                          ; preds = %else11
  ret i64 0, !dbg !189
}

define i64 @sig_mask_remove(i64 %0, i64 %1) !dbg !190 {
entry:
  %mask = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %mask, align 8, !dbg !189
  %sig = alloca i64, align 8, !dbg !189
  store i64 %1, ptr %sig, align 8, !dbg !189
  %sig1 = load i64, ptr %sig, align 8, !dbg !189, !tbaa !5
  %lt = icmp slt i64 %sig1, 1, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  %mask2 = load i64, ptr %mask, align 8, !dbg !193, !tbaa !5
  ret i64 %mask2, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %sig3 = load i64, ptr %sig, align 8, !dbg !193, !tbaa !5
  %gt = icmp sgt i64 %sig3, 63, !dbg !193
  %gt.i64 = zext i1 %gt to i64, !dbg !193
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !193
  br i1 %cond4, label %then5, label %else6, !dbg !193

then5:                                            ; preds = %merge
  %mask8 = load i64, ptr %mask, align 8, !dbg !194, !tbaa !5
  ret i64 %mask8, !dbg !194

else6:                                            ; preds = %merge
  br label %merge7, !dbg !194

merge7:                                           ; preds = %else6
  %sig9 = load i64, ptr %sig, align 8, !dbg !195, !tbaa !5
  %sub = sub i64 %sig9, 1, !dbg !195
  %shl = shl i64 1, %sub, !dbg !195
  %bit = alloca i64, align 8, !dbg !195
  store i64 %shl, ptr %bit, align 8, !dbg !195
    #dbg_declare(ptr %bit, !192, !DIExpression(), !196)
  %mask10 = load i64, ptr %mask, align 8, !dbg !195, !tbaa !5
  %sig11 = load i64, ptr %sig, align 8, !dbg !195, !tbaa !5
  %call = call i64 @sig_mask_has(i64 %mask10, i64 %sig11), !dbg !195
  %cond12 = trunc i64 %call to i1, !dbg !195
  br i1 %cond12, label %then13, label %else14, !dbg !195

then13:                                           ; preds = %merge7
  %mask16 = load i64, ptr %mask, align 8, !dbg !197, !tbaa !5
  %xor = xor i64 %mask16, %shl, !dbg !197
  ret i64 %xor, !dbg !197

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !197

merge15:                                          ; preds = %else14
  %mask17 = load i64, ptr %mask, align 8, !dbg !198, !tbaa !5
  ret i64 %mask17, !dbg !198
}

define i64 @sig_mask_count(i64 %0) !dbg !199 {
entry:
  %mask = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %mask, align 8, !dbg !198
  %count = alloca i64, align 8, !dbg !203
  store i64 0, ptr %count, align 8, !dbg !203, !tbaa !5
    #dbg_declare(ptr %count, !201, !DIExpression(), !204)
  %val = alloca i64, align 8, !dbg !205
  %mask1 = load i64, ptr %mask, align 8, !dbg !205, !tbaa !5
  store i64 %mask1, ptr %val, align 8, !dbg !205, !tbaa !5
    #dbg_declare(ptr %val, !202, !DIExpression(), !206)
  %val2 = load i64, ptr %val, align 8, !dbg !205, !tbaa !5
  %lt = icmp slt i64 %val2, 0, !dbg !205
  %lt.i64 = zext i1 %lt to i64, !dbg !205
  %cond = trunc i64 %lt.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  store i64 1, ptr %count, align 8, !dbg !207, !tbaa !5
  %val3 = load i64, ptr %val, align 8, !dbg !208, !tbaa !5
  %and = and i64 %val3, 9223372036854775807, !dbg !208
  store i64 %and, ptr %val, align 8, !dbg !208, !tbaa !5
  br label %merge, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %and, %then ], [ 0, %else ], !dbg !208
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge11, %merge
  %val4 = load i64, ptr %val, align 8, !dbg !209, !tbaa !5
  %gt = icmp sgt i64 %val4, 0, !dbg !209
  %gt.i64 = zext i1 %gt to i64, !dbg !209
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !209
  br i1 %cond5, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %val6 = load i64, ptr %val, align 8, !dbg !209, !tbaa !5
  %and7 = and i64 %val6, 1, !dbg !209
  %eq = icmp eq i64 %and7, 1, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond8, label %then9, label %else10, !dbg !209

while.end:                                        ; preds = %while.cond
  %count15 = load i64, ptr %count, align 8, !dbg !210, !tbaa !5
  ret i64 %count15, !dbg !210

then9:                                            ; preds = %while.body
  %count12 = load i64, ptr %count, align 8, !dbg !211, !tbaa !5
  %add = add i64 %count12, 1, !dbg !211
  store i64 %add, ptr %count, align 8, !dbg !211, !tbaa !5
  br label %merge11, !dbg !211

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !211

merge11:                                          ; preds = %else10, %then9
  %ifval13 = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !211
  %val14 = load i64, ptr %val, align 8, !dbg !212, !tbaa !5
  %shr = ashr i64 %val14, 1, !dbg !212
  store i64 %shr, ptr %val, align 8, !dbg !212, !tbaa !5
  br label %while.cond, !dbg !212
}

define i64 @sig_mask_union(i64 %0, i64 %1) !dbg !213 {
entry:
  %a = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %a, align 8, !dbg !210
  %b = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %b, align 8, !dbg !210
  %a1 = load i64, ptr %a, align 8, !dbg !214, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !214, !tbaa !5
  %or = or i64 %a1, %b2, !dbg !214
  ret i64 %or, !dbg !214
}

define i64 @sig_mask_intersect(i64 %0, i64 %1) !dbg !215 {
entry:
  %a = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %a, align 8, !dbg !214
  %b = alloca i64, align 8, !dbg !214
  store i64 %1, ptr %b, align 8, !dbg !214
  %a1 = load i64, ptr %a, align 8, !dbg !216, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !216, !tbaa !5
  %and = and i64 %a1, %b2, !dbg !216
  ret i64 %and, !dbg !216
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/signal.vl", directory: ".")
!2 = distinct !DISubprogram(name: "sig_name", linkageName: "sig_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 14, column: 19, scope: !2)
!10 = !DILocation(line: 15, column: 19, scope: !2)
!11 = !DILocation(line: 16, column: 19, scope: !2)
!12 = !DILocation(line: 17, column: 19, scope: !2)
!13 = !DILocation(line: 18, column: 19, scope: !2)
!14 = !DILocation(line: 19, column: 19, scope: !2)
!15 = !DILocation(line: 20, column: 19, scope: !2)
!16 = !DILocation(line: 21, column: 19, scope: !2)
!17 = !DILocation(line: 22, column: 19, scope: !2)
!18 = !DILocation(line: 23, column: 20, scope: !2)
!19 = !DILocation(line: 24, column: 20, scope: !2)
!20 = !DILocation(line: 25, column: 20, scope: !2)
!21 = !DILocation(line: 26, column: 20, scope: !2)
!22 = !DILocation(line: 27, column: 20, scope: !2)
!23 = !DILocation(line: 28, column: 20, scope: !2)
!24 = !DILocation(line: 29, column: 20, scope: !2)
!25 = !DILocation(line: 30, column: 20, scope: !2)
!26 = !DILocation(line: 31, column: 20, scope: !2)
!27 = !DILocation(line: 32, column: 20, scope: !2)
!28 = !DILocation(line: 33, column: 20, scope: !2)
!29 = !DILocation(line: 34, column: 20, scope: !2)
!30 = !DILocation(line: 35, column: 20, scope: !2)
!31 = !DILocation(line: 36, column: 20, scope: !2)
!32 = !DILocation(line: 37, column: 20, scope: !2)
!33 = !DILocation(line: 38, column: 20, scope: !2)
!34 = !DILocation(line: 39, column: 20, scope: !2)
!35 = !DILocation(line: 40, column: 20, scope: !2)
!36 = !DILocation(line: 41, column: 20, scope: !2)
!37 = !DILocation(line: 42, column: 20, scope: !2)
!38 = !DILocation(line: 43, column: 20, scope: !2)
!39 = !DILocation(line: 44, column: 20, scope: !2)
!40 = !DILocation(line: 45, column: 5, scope: !2)
!41 = distinct !DISubprogram(name: "sig_number", linkageName: "sig_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 50, column: 27, scope: !41)
!43 = !DILocation(line: 51, column: 27, scope: !41)
!44 = !DILocation(line: 52, column: 28, scope: !41)
!45 = !DILocation(line: 53, column: 27, scope: !41)
!46 = !DILocation(line: 54, column: 28, scope: !41)
!47 = !DILocation(line: 55, column: 28, scope: !41)
!48 = !DILocation(line: 56, column: 27, scope: !41)
!49 = !DILocation(line: 57, column: 27, scope: !41)
!50 = !DILocation(line: 58, column: 28, scope: !41)
!51 = !DILocation(line: 59, column: 27, scope: !41)
!52 = !DILocation(line: 60, column: 28, scope: !41)
!53 = !DILocation(line: 61, column: 27, scope: !41)
!54 = !DILocation(line: 62, column: 28, scope: !41)
!55 = !DILocation(line: 63, column: 28, scope: !41)
!56 = !DILocation(line: 64, column: 28, scope: !41)
!57 = !DILocation(line: 65, column: 27, scope: !41)
!58 = !DILocation(line: 66, column: 28, scope: !41)
!59 = !DILocation(line: 67, column: 28, scope: !41)
!60 = !DILocation(line: 68, column: 28, scope: !41)
!61 = !DILocation(line: 69, column: 28, scope: !41)
!62 = !DILocation(line: 70, column: 28, scope: !41)
!63 = !DILocation(line: 71, column: 28, scope: !41)
!64 = !DILocation(line: 72, column: 26, scope: !41)
!65 = !DILocation(line: 73, column: 28, scope: !41)
!66 = !DILocation(line: 74, column: 28, scope: !41)
!67 = !DILocation(line: 75, column: 30, scope: !41)
!68 = !DILocation(line: 76, column: 28, scope: !41)
!69 = !DILocation(line: 77, column: 29, scope: !41)
!70 = !DILocation(line: 78, column: 28, scope: !41)
!71 = !DILocation(line: 79, column: 28, scope: !41)
!72 = !DILocation(line: 80, column: 28, scope: !41)
!73 = !DILocation(line: 81, column: 5, scope: !41)
!74 = distinct !DISubprogram(name: "sig_is_fatal", linkageName: "sig_is_fatal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 90, column: 19, scope: !74)
!76 = !DILocation(line: 91, column: 19, scope: !74)
!77 = !DILocation(line: 92, column: 19, scope: !74)
!78 = !DILocation(line: 93, column: 19, scope: !74)
!79 = !DILocation(line: 94, column: 19, scope: !74)
!80 = !DILocation(line: 95, column: 19, scope: !74)
!81 = !DILocation(line: 96, column: 19, scope: !74)
!82 = !DILocation(line: 97, column: 19, scope: !74)
!83 = !DILocation(line: 98, column: 19, scope: !74)
!84 = !DILocation(line: 99, column: 20, scope: !74)
!85 = !DILocation(line: 100, column: 20, scope: !74)
!86 = !DILocation(line: 101, column: 20, scope: !74)
!87 = !DILocation(line: 102, column: 20, scope: !74)
!88 = !DILocation(line: 103, column: 20, scope: !74)
!89 = !DILocation(line: 104, column: 20, scope: !74)
!90 = !DILocation(line: 105, column: 20, scope: !74)
!91 = !DILocation(line: 106, column: 20, scope: !74)
!92 = !DILocation(line: 107, column: 20, scope: !74)
!93 = !DILocation(line: 108, column: 20, scope: !74)
!94 = !DILocation(line: 109, column: 5, scope: !74)
!95 = distinct !DISubprogram(name: "sig_is_catchable", linkageName: "sig_is_catchable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 114, column: 19, scope: !95)
!97 = !DILocation(line: 115, column: 20, scope: !95)
!98 = !DILocation(line: 117, column: 18, scope: !95)
!99 = !DILocation(line: 118, column: 19, scope: !95)
!100 = !DILocation(line: 119, column: 5, scope: !95)
!101 = distinct !DISubprogram(name: "sig_describe", linkageName: "sig_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 128, column: 19, scope: !101)
!103 = !DILocation(line: 129, column: 19, scope: !101)
!104 = !DILocation(line: 130, column: 19, scope: !101)
!105 = !DILocation(line: 131, column: 19, scope: !101)
!106 = !DILocation(line: 132, column: 19, scope: !101)
!107 = !DILocation(line: 133, column: 19, scope: !101)
!108 = !DILocation(line: 134, column: 19, scope: !101)
!109 = !DILocation(line: 135, column: 19, scope: !101)
!110 = !DILocation(line: 136, column: 19, scope: !101)
!111 = !DILocation(line: 137, column: 20, scope: !101)
!112 = !DILocation(line: 138, column: 20, scope: !101)
!113 = !DILocation(line: 139, column: 20, scope: !101)
!114 = !DILocation(line: 140, column: 20, scope: !101)
!115 = !DILocation(line: 141, column: 20, scope: !101)
!116 = !DILocation(line: 142, column: 20, scope: !101)
!117 = !DILocation(line: 143, column: 20, scope: !101)
!118 = !DILocation(line: 144, column: 20, scope: !101)
!119 = !DILocation(line: 145, column: 20, scope: !101)
!120 = !DILocation(line: 146, column: 20, scope: !101)
!121 = !DILocation(line: 147, column: 20, scope: !101)
!122 = !DILocation(line: 148, column: 20, scope: !101)
!123 = !DILocation(line: 149, column: 20, scope: !101)
!124 = !DILocation(line: 150, column: 20, scope: !101)
!125 = !DILocation(line: 151, column: 20, scope: !101)
!126 = !DILocation(line: 152, column: 20, scope: !101)
!127 = !DILocation(line: 153, column: 20, scope: !101)
!128 = !DILocation(line: 154, column: 20, scope: !101)
!129 = !DILocation(line: 155, column: 20, scope: !101)
!130 = !DILocation(line: 156, column: 20, scope: !101)
!131 = !DILocation(line: 157, column: 20, scope: !101)
!132 = !DILocation(line: 158, column: 20, scope: !101)
!133 = !DILocation(line: 159, column: 5, scope: !101)
!134 = distinct !DISubprogram(name: "sig_default_action", linkageName: "sig_default_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 168, column: 19, scope: !134)
!136 = !DILocation(line: 169, column: 19, scope: !134)
!137 = !DILocation(line: 170, column: 19, scope: !134)
!138 = !DILocation(line: 171, column: 19, scope: !134)
!139 = !DILocation(line: 172, column: 19, scope: !134)
!140 = !DILocation(line: 173, column: 19, scope: !134)
!141 = !DILocation(line: 174, column: 20, scope: !134)
!142 = !DILocation(line: 175, column: 20, scope: !134)
!143 = !DILocation(line: 176, column: 20, scope: !134)
!144 = !DILocation(line: 177, column: 20, scope: !134)
!145 = !DILocation(line: 178, column: 20, scope: !134)
!146 = !DILocation(line: 180, column: 20, scope: !134)
!147 = !DILocation(line: 181, column: 20, scope: !134)
!148 = !DILocation(line: 182, column: 20, scope: !134)
!149 = !DILocation(line: 183, column: 20, scope: !134)
!150 = !DILocation(line: 185, column: 20, scope: !134)
!151 = !DILocation(line: 186, column: 20, scope: !134)
!152 = !DILocation(line: 187, column: 20, scope: !134)
!153 = !DILocation(line: 188, column: 20, scope: !134)
!154 = !DILocation(line: 190, column: 19, scope: !134)
!155 = !DILocation(line: 191, column: 19, scope: !134)
!156 = !DILocation(line: 192, column: 19, scope: !134)
!157 = !DILocation(line: 193, column: 20, scope: !134)
!158 = !DILocation(line: 194, column: 20, scope: !134)
!159 = !DILocation(line: 195, column: 20, scope: !134)
!160 = !DILocation(line: 196, column: 20, scope: !134)
!161 = !DILocation(line: 197, column: 20, scope: !134)
!162 = !DILocation(line: 198, column: 20, scope: !134)
!163 = !DILocation(line: 199, column: 20, scope: !134)
!164 = !DILocation(line: 200, column: 20, scope: !134)
!165 = !DILocation(line: 201, column: 20, scope: !134)
!166 = !DILocation(line: 202, column: 5, scope: !134)
!167 = distinct !DISubprogram(name: "sig_mask_create", linkageName: "sig_mask_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 210, column: 5, scope: !167)
!169 = distinct !DISubprogram(name: "sig_mask_add", linkageName: "sig_mask_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171}
!171 = !DILocalVariable(name: "bit", scope: !169, file: !1, line: 217, type: !172)
!172 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!173 = !DILocation(line: 214, column: 18, scope: !169)
!174 = !DILocation(line: 215, column: 19, scope: !169)
!175 = !DILocation(line: 217, column: 5, scope: !169)
!176 = !DILocation(line: 217, scope: !169)
!177 = !DILocation(line: 218, column: 5, scope: !169)
!178 = distinct !DISubprogram(name: "sig_mask_has", linkageName: "sig_mask_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "bit", scope: !178, file: !1, line: 224, type: !172)
!181 = !DILocalVariable(name: "result", scope: !178, file: !1, line: 225, type: !172)
!182 = !DILocation(line: 222, column: 18, scope: !178)
!183 = !DILocation(line: 223, column: 19, scope: !178)
!184 = !DILocation(line: 224, column: 5, scope: !178)
!185 = !DILocation(line: 224, scope: !178)
!186 = !DILocation(line: 225, column: 5, scope: !178)
!187 = !DILocation(line: 225, scope: !178)
!188 = !DILocation(line: 227, column: 9, scope: !178)
!189 = !DILocation(line: 229, column: 5, scope: !178)
!190 = distinct !DISubprogram(name: "sig_mask_remove", linkageName: "sig_mask_remove", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192}
!192 = !DILocalVariable(name: "bit", scope: !190, file: !1, line: 235, type: !172)
!193 = !DILocation(line: 233, column: 18, scope: !190)
!194 = !DILocation(line: 234, column: 19, scope: !190)
!195 = !DILocation(line: 235, column: 5, scope: !190)
!196 = !DILocation(line: 235, scope: !190)
!197 = !DILocation(line: 238, column: 9, scope: !190)
!198 = !DILocation(line: 240, column: 5, scope: !190)
!199 = distinct !DISubprogram(name: "sig_mask_count", linkageName: "sig_mask_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202}
!201 = !DILocalVariable(name: "count", scope: !199, file: !1, line: 245, type: !172)
!202 = !DILocalVariable(name: "val", scope: !199, file: !1, line: 246, type: !172)
!203 = !DILocation(line: 245, column: 5, scope: !199)
!204 = !DILocation(line: 245, scope: !199)
!205 = !DILocation(line: 246, column: 5, scope: !199)
!206 = !DILocation(line: 246, scope: !199)
!207 = !DILocation(line: 249, column: 15, scope: !199)
!208 = !DILocation(line: 251, column: 13, scope: !199)
!209 = !DILocation(line: 253, column: 5, scope: !199)
!210 = !DILocation(line: 259, column: 5, scope: !199)
!211 = !DILocation(line: 255, column: 19, scope: !199)
!212 = !DILocation(line: 257, column: 13, scope: !199)
!213 = distinct !DISubprogram(name: "sig_mask_union", linkageName: "sig_mask_union", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 263, column: 5, scope: !213)
!215 = distinct !DISubprogram(name: "sig_mask_intersect", linkageName: "sig_mask_intersect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 267, column: 5, scope: !215)

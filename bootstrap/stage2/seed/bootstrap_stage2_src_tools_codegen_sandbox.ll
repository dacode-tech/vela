; ModuleID = 'bootstrap/stage2/src/tools/codegen/sandbox.vl'
source_filename = "bootstrap/stage2/src/tools/codegen/sandbox.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"minimal\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"standard\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strict\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"custom\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.12 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"max_cpu_secs must be positive\00" }>
@.vstr.13 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"max_memory_mb must be positive\00" }>
@.vstr.14 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"max_fds must be positive\00" }>
@.vstr.15 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"timeout_ms must be positive\00" }>
@.vstr.16 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"max_cpu_secs exceeds 3600s limit\00" }>
@.vstr.17 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"max_memory_mb exceeds 4096MB limit\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"policy must have at least one profile\00" }>
@.vstr.20 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"default_profile_idx must be non-negative\00" }>
@.vstr.21 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"default_profile_idx out of range\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"profile \00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{p.name}\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"SandboxConfig:\00" }>
@.vstr.27 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"\0A  max_cpu_secs: \00" }>
@.vstr.28 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"\0A  max_memory_mb: \00" }>
@.vstr.29 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  max_fds: \00" }>
@.vstr.30 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"\0A  timeout_ms: \00" }>
@.vstr.31 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"\0A  allowed_paths: \00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0A    - \00" }>
@.vstr.33 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"\0A  denied_syscalls: \00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0A    - \00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"max_cpu_secs\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.41 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"max_memory_mb\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"max_fds\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"timeout_ms\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"allowed_paths\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"], \00" }>
@.vstr.54 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"denied_syscalls\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.58 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"SandboxResult:\00" }>
@.vstr.59 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A  exit_code: \00" }>
@.vstr.60 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A  timed_out: \00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A  killed: \00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\0A  error: \00" }>
@.vstr.63 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  stdout: (\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.65 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  stderr: (\00" }>
@.vstr.66 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"process timed out\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define internal i64 @str_has(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !11
  %call = call i64 @len(i64 %needle1)
  %haystack2 = load i64, ptr %haystack, align 8, !tbaa !11
  %call3 = call i64 @len(i64 %haystack2)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %needle4 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !11
  %call5 = call i64 @len(i64 %needle4), !dbg !15
  %eq = icmp eq i64 %call5, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond6, label %then7, label %else8, !dbg !15

then7:                                            ; preds = %merge
  ret i64 1, !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !18)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !11
  %call11 = call i64 @len(i64 %haystack10), !dbg !19
  %needle12 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !11
  %call13 = call i64 @len(i64 %needle12), !dbg !19
  %sub = sub i64 %call11, %call13, !dbg !19
  %add = add i64 %sub, 1, !dbg !19
  %limit = alloca i64, align 8, !dbg !19
  store i64 %add, ptr %limit, align 8, !dbg !19
    #dbg_declare(ptr %limit, !8, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge44, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt = icmp slt i64 %i14, %add, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond15, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !22
  store i64 0, ptr %j, align 8, !dbg !22, !tbaa !11
    #dbg_declare(ptr %j, !9, !DIExpression(), !23)
  %matched = alloca i64, align 8, !dbg !24
  store i64 1, ptr %matched, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %matched, !10, !DIExpression(), !25)
  br label %while.cond16, !dbg !26

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !27

while.cond16:                                     ; preds = %merge35, %while.body
  %j19 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %needle20 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %call21 = call i64 @len(i64 %needle20), !dbg !26
  %lt22 = icmp slt i64 %j19, %call21, !dbg !26
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !26
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !26
  br i1 %cond24, label %while.body17, label %while.end18, !dbg !26

while.body17:                                     ; preds = %while.cond16
  %haystack25 = load i64, ptr %haystack, align 8, !dbg !26, !tbaa !11
  %i26 = load i64, ptr %i, align 8, !dbg !26, !tbaa !11
  %j27 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %add28 = add i64 %i26, %j27, !dbg !26
  %chr = call i64 @byte_at(i64 %haystack25, i64 %add28), !dbg !26
  %needle29 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %j30 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %chr31 = call i64 @byte_at(i64 %needle29, i64 %j30), !dbg !26
  %ne = icmp ne i64 %chr, %chr31, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond32, label %then33, label %else34, !dbg !26

while.end18:                                      ; preds = %while.cond16
  %matched40 = load i64, ptr %matched, align 8, !dbg !28, !tbaa !11
  %cond41 = trunc i64 %matched40 to i1, !dbg !28
  br i1 %cond41, label %then42, label %else43, !dbg !28

then33:                                           ; preds = %while.body17
  store i64 0, ptr %matched, align 8, !dbg !29, !tbaa !11
  %needle36 = load i64, ptr %needle, align 8, !dbg !30, !tbaa !11
  %call37 = call i64 @len(i64 %needle36), !dbg !30
  store i64 %call37, ptr %j, align 8, !dbg !30, !tbaa !11
  br label %merge35, !dbg !30

else34:                                           ; preds = %while.body17
  br label %merge35, !dbg !30

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call37, %then33 ], [ 0, %else34 ], !dbg !30
  %j38 = load i64, ptr %j, align 8, !dbg !28, !tbaa !11
  %add39 = add i64 %j38, 1, !dbg !28
  store i64 %add39, ptr %j, align 8, !dbg !28, !tbaa !11
  br label %while.cond16, !dbg !28

then42:                                           ; preds = %while.end18
  ret i64 1, !dbg !31

else43:                                           ; preds = %while.end18
  br label %merge44, !dbg !31

merge44:                                          ; preds = %else43
  %i45 = load i64, ptr %i, align 8, !dbg !32, !tbaa !11
  %add46 = add i64 %i45, 1, !dbg !32
  store i64 %add46, ptr %i, align 8, !dbg !32, !tbaa !11
  br label %while.cond, !dbg !32
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @sandbox_escape_json(i64 %0) !dbg !33 {
entry:
  %s = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %s, align 8, !dbg !27
  %out = alloca i64, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !38, !tbaa !11
    #dbg_declare(ptr %out, !35, !DIExpression(), !39)
  %i = alloca i64, align 8, !dbg !40
  store i64 0, ptr %i, align 8, !dbg !40, !tbaa !11
    #dbg_declare(ptr %i, !36, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !42, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !42, !tbaa !11
  %call = call i64 @len(i64 %s2), !dbg !42
  %lt = icmp slt i64 %i1, %call, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !43, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !43, !tbaa !11
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %chr, ptr %b, align 8, !dbg !43
    #dbg_declare(ptr %b, !37, !DIExpression(), !44)
  %eq = icmp eq i64 %chr, 92, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond5, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  %out57 = load i64, ptr %out, align 8, !dbg !45, !tbaa !11
  ret i64 %out57, !dbg !45

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !46, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !46
  store i64 %concat, ptr %out, align 8, !dbg !46, !tbaa !11
  br label %merge, !dbg !46

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !46
  %eq.i648 = zext i1 %eq7 to i64, !dbg !46
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !46
  br i1 %cond9, label %then10, label %else11, !dbg !46

merge:                                            ; preds = %merge12, %then
  %ifval54 = phi i64 [ %concat, %then ], [ %ifval53, %merge12 ], !dbg !47
  %i55 = load i64, ptr %i, align 8, !dbg !48, !tbaa !11
  %add56 = add i64 %i55, 1, !dbg !48
  store i64 %add56, ptr %i, align 8, !dbg !48, !tbaa !11
  br label %while.cond, !dbg !48

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !49, !tbaa !11
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  store i64 %concat14, ptr %out, align 8, !dbg !49, !tbaa !11
  br label %merge12, !dbg !49

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 13, !dbg !49
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !49
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !49
  br i1 %cond17, label %then18, label %else19, !dbg !49

merge12:                                          ; preds = %merge20, %then10
  %ifval53 = phi i64 [ %concat14, %then10 ], [ %ifval52, %merge20 ], !dbg !47
  br label %merge, !dbg !47

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !50, !tbaa !11
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !50
  store i64 %concat22, ptr %out, align 8, !dbg !50, !tbaa !11
  br label %merge20, !dbg !50

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 9, !dbg !50
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !50
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !50
  br i1 %cond25, label %then26, label %else27, !dbg !50

merge20:                                          ; preds = %merge28, %then18
  %ifval52 = phi i64 [ %concat22, %then18 ], [ %ifval51, %merge28 ], !dbg !47
  br label %merge12, !dbg !47

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !51, !tbaa !11
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !51
  store i64 %concat30, ptr %out, align 8, !dbg !51, !tbaa !11
  br label %merge28, !dbg !51

else27:                                           ; preds = %else19
  %eq31 = icmp eq i64 %chr, 34, !dbg !51
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !51
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !51
  br i1 %cond33, label %then34, label %else35, !dbg !51

merge28:                                          ; preds = %merge36, %then26
  %ifval51 = phi i64 [ %concat30, %then26 ], [ %ifval, %merge36 ], !dbg !47
  br label %merge20, !dbg !47

then34:                                           ; preds = %else27
  %out37 = load i64, ptr %out, align 8, !dbg !52, !tbaa !11
  %concat38 = call i64 @__vela_string_concat(i64 %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !52
  %s39 = load i64, ptr %s, align 8, !dbg !52, !tbaa !11
  %i40 = load i64, ptr %i, align 8, !dbg !52, !tbaa !11
  %i41 = load i64, ptr %i, align 8, !dbg !52, !tbaa !11
  %add = add i64 %i41, 1, !dbg !52
  %call42 = call i64 @slice(i64 %s39, i64 %i40, i64 %add), !dbg !52
  %concat43 = call i64 @__vela_string_concat(i64 %concat38, i64 %call42), !dbg !52
  store i64 %concat43, ptr %out, align 8, !dbg !52, !tbaa !11
  br label %merge36, !dbg !52

else35:                                           ; preds = %else27
  %out44 = load i64, ptr %out, align 8, !dbg !47, !tbaa !11
  %s45 = load i64, ptr %s, align 8, !dbg !47, !tbaa !11
  %i46 = load i64, ptr %i, align 8, !dbg !47, !tbaa !11
  %i47 = load i64, ptr %i, align 8, !dbg !47, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !47
  %call49 = call i64 @slice(i64 %s45, i64 %i46, i64 %add48), !dbg !47
  %concat50 = call i64 @__vela_string_concat(i64 %out44, i64 %call49), !dbg !47
  store i64 %concat50, ptr %out, align 8, !dbg !47, !tbaa !11
  br label %merge36, !dbg !47

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat43, %then34 ], [ %concat50, %else35 ], !dbg !47
  br label %merge28, !dbg !47
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @SandboxConfig.__field_get_max_cpu_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %max_cpu_secs = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %max_cpu_secs, !dbg !45
}

define i64 @SandboxConfig.__field_set_max_cpu_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxConfig.__field_get_max_memory_mb(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %max_memory_mb = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %max_memory_mb, !dbg !45
}

define i64 @SandboxConfig.__field_set_max_memory_mb(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxConfig.__field_get_max_fds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %max_fds = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %max_fds, !dbg !45
}

define i64 @SandboxConfig.__field_set_max_fds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxConfig.__field_get_allowed_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %allowed_paths = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %allowed_paths, !dbg !45
}

define i64 @SandboxConfig.__field_set_allowed_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxConfig.__field_get_denied_syscalls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %denied_syscalls = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %denied_syscalls, !dbg !45
}

define i64 @SandboxConfig.__field_set_denied_syscalls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %timeout_ms, !dbg !45
}

define i64 @SandboxConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_exit_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %exit_code = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %exit_code, !dbg !45
}

define i64 @SandboxResult.__field_set_exit_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_stdout_output(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %stdout_output = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %stdout_output, !dbg !45
}

define i64 @SandboxResult.__field_set_stdout_output(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_stderr_output(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %stderr_output = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %stderr_output, !dbg !45
}

define i64 @SandboxResult.__field_set_stderr_output(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_timed_out(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %timed_out = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %timed_out, !dbg !45
}

define i64 @SandboxResult.__field_set_timed_out(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_killed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %killed = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %killed, !dbg !45
}

define i64 @SandboxResult.__field_set_killed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxResult.__field_get_error_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  %error_message = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %error_message, !dbg !45
}

define i64 @SandboxResult.__field_set_error_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxProfile.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %name = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %name, !dbg !45
}

define i64 @SandboxProfile.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxProfile.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %config = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %config, !dbg !45
}

define i64 @SandboxProfile.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxProfile.__field_get_allowed_executables(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %allowed_executables = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %allowed_executables, !dbg !45
}

define i64 @SandboxProfile.__field_set_allowed_executables(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxPolicy.__field_get_profiles(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %profiles = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %profiles, !dbg !45
}

define i64 @SandboxPolicy.__field_set_profiles(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxPolicy.__field_get_default_profile_idx(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %default_profile_idx = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %default_profile_idx, !dbg !45
}

define i64 @SandboxPolicy.__field_set_default_profile_idx(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxPolicy.__field_get_audit_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %audit_mode = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %audit_mode, !dbg !45
}

define i64 @SandboxPolicy.__field_set_audit_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxValidation.__field_get_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %valid = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %valid, !dbg !45
}

define i64 @SandboxValidation.__field_set_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @SandboxValidation.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %error = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %error, !dbg !45
}

define i64 @SandboxValidation.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @sandbox_create_config(i64 %0, i64 %1) !dbg !53 {
entry:
  %max_cpu = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %max_cpu, align 8, !dbg !45
  %max_mem = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %max_mem, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %max_cpu1 = load i64, ptr %max_cpu, align 8, !dbg !54, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 %max_cpu1, ptr %field, align 8, !dbg !54
  %max_mem2 = load i64, ptr %max_mem, align 8, !dbg !54, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 %max_mem2, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 64, ptr %field4, align 8, !dbg !54
  %call = call i64 @List.new(), !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 %call, ptr %field5, align 8, !dbg !54
  %call6 = call i64 @List.new(), !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 %call6, ptr %field7, align 8, !dbg !54
  %max_cpu8 = load i64, ptr %max_cpu, align 8, !dbg !54, !tbaa !11
  %mul = mul i64 %max_cpu8, 1000, !dbg !54
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !54
  store i64 %mul, ptr %field9, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  ret i64 %struct.i64, !dbg !54
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @sandbox_default_config() !dbg !55 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 60, ptr %field, align 8, !dbg !56
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 256, ptr %field1, align 8, !dbg !56
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 64, ptr %field2, align 8, !dbg !56
  %call = call i64 @List.new(), !dbg !56
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %call, ptr %field3, align 8, !dbg !56
  %call4 = call i64 @List.new(), !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 %call4, ptr %field5, align 8, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !56
  store i64 60000, ptr %field6, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

define i64 @sandbox_strict_config() !dbg !57 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 10, ptr %field, align 8, !dbg !58
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 64, ptr %field1, align 8, !dbg !58
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 16, ptr %field2, align 8, !dbg !58
  %call = call i64 @List.new(), !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 %call, ptr %field3, align 8, !dbg !58
  %call4 = call i64 @List.new(), !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 %call4, ptr %field5, align 8, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 10000, ptr %field6, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58
}

define i64 @sandbox_create_profile(i64 %0, i64 %1) !dbg !59 {
entry:
  %name = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %name, align 8, !dbg !58
  %config = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %config, align 8, !dbg !58
  %paths = alloca i64, align 8, !dbg !65
  %call = call i64 @List.new(), !dbg !65
  store i64 %call, ptr %paths, align 8, !dbg !65, !tbaa !11
    #dbg_declare(ptr %paths, !61, !DIExpression(), !66)
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67, !tbaa !11
    #dbg_declare(ptr %i, !62, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !69, !tbaa !11
  %config2 = load i64, ptr %config, align 8, !dbg !69, !tbaa !11
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !69
  %allowed_paths = load i64, ptr %field, align 8, !dbg !69
  %call3 = call i64 @List.len(i64 %allowed_paths), !dbg !69
  %lt = icmp slt i64 %i1, %call3, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %paths4 = load i64, ptr %paths, align 8, !dbg !69, !tbaa !11
  %config5 = load i64, ptr %config, align 8, !dbg !69, !tbaa !11
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !69
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !69
  %allowed_paths8 = load i64, ptr %field7, align 8, !dbg !69
  %i9 = load i64, ptr %i, align 8, !dbg !69, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %allowed_paths8, i64 %i9), !dbg !69
  %call10 = call i64 @List.push(i64 %paths4, i64 %tget), !dbg !69
  %i11 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %add = add i64 %i11, 1, !dbg !70
  store i64 %add, ptr %i, align 8, !dbg !70, !tbaa !11
  br label %while.cond, !dbg !70

while.end:                                        ; preds = %while.cond
  %syscalls = alloca i64, align 8, !dbg !71
  %call12 = call i64 @List.new(), !dbg !71
  store i64 %call12, ptr %syscalls, align 8, !dbg !71, !tbaa !11
    #dbg_declare(ptr %syscalls, !63, !DIExpression(), !72)
  %j = alloca i64, align 8, !dbg !73
  store i64 0, ptr %j, align 8, !dbg !73, !tbaa !11
    #dbg_declare(ptr %j, !64, !DIExpression(), !74)
  br label %while.cond13, !dbg !75

while.cond13:                                     ; preds = %while.body14, %while.end
  %j16 = load i64, ptr %j, align 8, !dbg !75, !tbaa !11
  %config17 = load i64, ptr %config, align 8, !dbg !75, !tbaa !11
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !75
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !75
  %denied_syscalls = load i64, ptr %field19, align 8, !dbg !75
  %call20 = call i64 @List.len(i64 %denied_syscalls), !dbg !75
  %lt21 = icmp slt i64 %j16, %call20, !dbg !75
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !75
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !75
  br i1 %cond23, label %while.body14, label %while.end15, !dbg !75

while.body14:                                     ; preds = %while.cond13
  %syscalls24 = load i64, ptr %syscalls, align 8, !dbg !75, !tbaa !11
  %config25 = load i64, ptr %config, align 8, !dbg !75, !tbaa !11
  %s.ptr26 = inttoptr i64 %config25 to ptr, !dbg !75
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 4, !dbg !75
  %denied_syscalls28 = load i64, ptr %field27, align 8, !dbg !75
  %j29 = load i64, ptr %j, align 8, !dbg !75, !tbaa !11
  %tget30 = call i64 @__typed_list_get_8(i64 %denied_syscalls28, i64 %j29), !dbg !75
  %call31 = call i64 @List.push(i64 %syscalls24, i64 %tget30), !dbg !75
  %j32 = load i64, ptr %j, align 8, !dbg !76, !tbaa !11
  %add33 = add i64 %j32, 1, !dbg !76
  store i64 %add33, ptr %j, align 8, !dbg !76, !tbaa !11
  br label %while.cond13, !dbg !76

while.end15:                                      ; preds = %while.cond13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %name34 = load i64, ptr %name, align 8, !dbg !77, !tbaa !11
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 %name34, ptr %field35, align 8, !dbg !77
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %config37 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr38 = inttoptr i64 %config37 to ptr, !dbg !77
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !77
  %max_cpu_secs = load i64, ptr %field39, align 8, !dbg !77
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !77
  store i64 %max_cpu_secs, ptr %field40, align 8, !dbg !77
  %config41 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr42 = inttoptr i64 %config41 to ptr, !dbg !77
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !77
  %max_memory_mb = load i64, ptr %field43, align 8, !dbg !77
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !77
  store i64 %max_memory_mb, ptr %field44, align 8, !dbg !77
  %config45 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr46 = inttoptr i64 %config45 to ptr, !dbg !77
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !77
  %max_fds = load i64, ptr %field47, align 8, !dbg !77
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !77
  store i64 %max_fds, ptr %field48, align 8, !dbg !77
  %paths49 = load i64, ptr %paths, align 8, !dbg !77, !tbaa !11
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !77
  store i64 %paths49, ptr %field50, align 8, !dbg !77
  %syscalls51 = load i64, ptr %syscalls, align 8, !dbg !77, !tbaa !11
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !77
  store i64 %syscalls51, ptr %field52, align 8, !dbg !77
  %config53 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr54 = inttoptr i64 %config53 to ptr, !dbg !77
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 5, !dbg !77
  %timeout_ms = load i64, ptr %field55, align 8, !dbg !77
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 5, !dbg !77
  store i64 %timeout_ms, ptr %field56, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct36 to i64, !dbg !77
  %field57 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 %struct.i64, ptr %field57, align 8, !dbg !77
  %call58 = call i64 @List.new(), !dbg !77
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 %call58, ptr %field59, align 8, !dbg !77
  %struct.i6460 = ptrtoint ptr %struct to i64, !dbg !77
  ret i64 %struct.i6460, !dbg !77
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @sandbox_add_allowed_path(i64 %0, i64 %1) !dbg !78 {
entry:
  %config = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %config, align 8, !dbg !77
  %path = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %path, align 8, !dbg !77
  %config1 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %allowed_paths = load i64, ptr %field, align 8, !dbg !77
  %path2 = load i64, ptr %path, align 8, !dbg !77, !tbaa !11
  %call = call i64 @List.push(i64 %allowed_paths, i64 %path2), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @sandbox_add_denied_syscall(i64 %0, i64 %1) !dbg !79 {
entry:
  %config = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %config, align 8, !dbg !77
  %syscall = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %syscall, align 8, !dbg !77
  %config1 = load i64, ptr %config, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  %denied_syscalls = load i64, ptr %field, align 8, !dbg !77
  %syscall2 = load i64, ptr %syscall, align 8, !dbg !77, !tbaa !11
  %call = call i64 @List.push(i64 %denied_syscalls, i64 %syscall2), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @sandbox_add_allowed_exec(i64 %0, i64 %1) !dbg !80 {
entry:
  %profile = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %profile, align 8, !dbg !77
  %exec_path = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %exec_path, align 8, !dbg !77
  %profile1 = load i64, ptr %profile, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %allowed_executables = load i64, ptr %field, align 8, !dbg !77
  %exec_path2 = load i64, ptr %exec_path, align 8, !dbg !77, !tbaa !11
  %call = call i64 @List.push(i64 %allowed_executables, i64 %exec_path2), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @sandbox_create_policy() !dbg !81 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %call = call i64 @List.new(), !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !82
  store i64 %call, ptr %field, align 8, !dbg !82
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !82
  store i64 0, ptr %field1, align 8, !dbg !82
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !82
  store i64 0, ptr %field2, align 8, !dbg !82
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !82
  ret i64 %struct.i64, !dbg !82
}

define i64 @sandbox_add_profile(i64 %0, i64 %1) !dbg !83 {
entry:
  %policy = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %policy, align 8, !dbg !82
  %profile = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %profile, align 8, !dbg !82
  %policy1 = load i64, ptr %policy, align 8, !dbg !82, !tbaa !11
  %s.ptr = inttoptr i64 %policy1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !82
  %profiles = load i64, ptr %field, align 8, !dbg !82
  %profile2 = load i64, ptr %profile, align 8, !dbg !82, !tbaa !11
  %call = call i64 @List.push(i64 %profiles, i64 %profile2), !dbg !82
  ret i64 %call, !dbg !82
}

define i64 @sandbox_profile_name(i64 %0) !dbg !84 {
entry:
  %idx = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %idx, align 8, !dbg !82
  %idx1 = load i64, ptr %idx, align 8, !dbg !82, !tbaa !11
  %eq = icmp eq i64 %idx1, 0, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !85, !tbaa !11
  %eq3 = icmp eq i64 %idx2, 1, !dbg !85
  %eq.i644 = zext i1 %eq3 to i64, !dbg !85
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !85
  br i1 %cond5, label %then6, label %else7, !dbg !85

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !86

else7:                                            ; preds = %merge
  br label %merge8, !dbg !86

merge8:                                           ; preds = %else7
  %idx9 = load i64, ptr %idx, align 8, !dbg !86, !tbaa !11
  %eq10 = icmp eq i64 %idx9, 2, !dbg !86
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !86
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !86
  br i1 %cond12, label %then13, label %else14, !dbg !86

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !87

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !87

merge15:                                          ; preds = %else14
  %idx16 = load i64, ptr %idx, align 8, !dbg !87, !tbaa !11
  %eq17 = icmp eq i64 %idx16, 3, !dbg !87
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !87
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !87
  br i1 %cond19, label %then20, label %else21, !dbg !87

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !88

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !88

merge22:                                          ; preds = %else21
  %idx23 = load i64, ptr %idx, align 8, !dbg !88, !tbaa !11
  %eq24 = icmp eq i64 %idx23, 4, !dbg !88
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !88
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !88
  br i1 %cond26, label %then27, label %else28, !dbg !88

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !89

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !89

merge29:                                          ; preds = %else28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !90
}

define i64 @sandbox_result_ok(i64 %0) !dbg !91 {
entry:
  %result = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %result, align 8, !dbg !90
  %result1 = load i64, ptr %result, align 8, !dbg !90, !tbaa !11
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %exit_code = load i64, ptr %field, align 8, !dbg !90
  %ne = icmp ne i64 %exit_code, 0, !dbg !90
  %ne.i64 = zext i1 %ne to i64, !dbg !90
  %cond = trunc i64 %ne.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret i64 0, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !92, !tbaa !11
  %s.ptr3 = inttoptr i64 %result2 to ptr, !dbg !92
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !92
  %timed_out = load i64, ptr %field4, align 8, !dbg !92
  %cond5 = trunc i64 %timed_out to i1, !dbg !92
  br i1 %cond5, label %then6, label %else7, !dbg !92

then6:                                            ; preds = %merge
  ret i64 0, !dbg !93

else7:                                            ; preds = %merge
  br label %merge8, !dbg !93

merge8:                                           ; preds = %else7
  %result9 = load i64, ptr %result, align 8, !dbg !93, !tbaa !11
  %s.ptr10 = inttoptr i64 %result9 to ptr, !dbg !93
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !93
  %killed = load i64, ptr %field11, align 8, !dbg !93
  %cond12 = trunc i64 %killed to i1, !dbg !93
  br i1 %cond12, label %then13, label %else14, !dbg !93

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !94

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !94

merge15:                                          ; preds = %else14
  ret i64 1, !dbg !95
}

define i64 @sandbox_validate_config(i64 %0) !dbg !96 {
entry:
  %config = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %config, align 8, !dbg !95
  %config1 = load i64, ptr %config, align 8, !dbg !95, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !95
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !95
  %le = icmp sle i64 %max_cpu_secs, 0, !dbg !95
  %le.i64 = zext i1 %le to i64, !dbg !95
  %cond = trunc i64 %le.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 0, ptr %field2, align 8, !dbg !97
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  ret i64 %struct.i64, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %config4 = load i64, ptr %config, align 8, !dbg !97, !tbaa !11
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !97
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !97
  %max_memory_mb = load i64, ptr %field6, align 8, !dbg !97
  %le7 = icmp sle i64 %max_memory_mb, 0, !dbg !97
  %le.i648 = zext i1 %le7 to i64, !dbg !97
  %cond9 = trunc i64 %le.i648 to i1, !dbg !97
  br i1 %cond9, label %then10, label %else11, !dbg !97

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !98
  store i64 0, ptr %field14, align 8, !dbg !98
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !98
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !98
  %struct.i6416 = ptrtoint ptr %struct13 to i64, !dbg !98
  ret i64 %struct.i6416, !dbg !98

else11:                                           ; preds = %merge
  br label %merge12, !dbg !98

merge12:                                          ; preds = %else11
  %config17 = load i64, ptr %config, align 8, !dbg !98, !tbaa !11
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !98
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !98
  %max_fds = load i64, ptr %field19, align 8, !dbg !98
  %le20 = icmp sle i64 %max_fds, 0, !dbg !98
  %le.i6421 = zext i1 %le20 to i64, !dbg !98
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !98
  br i1 %cond22, label %then23, label %else24, !dbg !98

then23:                                           ; preds = %merge12
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !99
  store i64 0, ptr %field27, align 8, !dbg !99
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field28, align 8, !dbg !99
  %struct.i6429 = ptrtoint ptr %struct26 to i64, !dbg !99
  ret i64 %struct.i6429, !dbg !99

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !99

merge25:                                          ; preds = %else24
  %config30 = load i64, ptr %config, align 8, !dbg !99, !tbaa !11
  %s.ptr31 = inttoptr i64 %config30 to ptr, !dbg !99
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 5, !dbg !99
  %timeout_ms = load i64, ptr %field32, align 8, !dbg !99
  %le33 = icmp sle i64 %timeout_ms, 0, !dbg !99
  %le.i6434 = zext i1 %le33 to i64, !dbg !99
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !99
  br i1 %cond35, label %then36, label %else37, !dbg !99

then36:                                           ; preds = %merge25
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !100
  store i64 0, ptr %field40, align 8, !dbg !100
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !100
  %struct.i6442 = ptrtoint ptr %struct39 to i64, !dbg !100
  ret i64 %struct.i6442, !dbg !100

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !100

merge38:                                          ; preds = %else37
  %config43 = load i64, ptr %config, align 8, !dbg !100, !tbaa !11
  %s.ptr44 = inttoptr i64 %config43 to ptr, !dbg !100
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !100
  %max_cpu_secs46 = load i64, ptr %field45, align 8, !dbg !100
  %gt = icmp sgt i64 %max_cpu_secs46, 3600, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond47, label %then48, label %else49, !dbg !100

then48:                                           ; preds = %merge38
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !101
  store i64 0, ptr %field52, align 8, !dbg !101
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !101
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field53, align 8, !dbg !101
  %struct.i6454 = ptrtoint ptr %struct51 to i64, !dbg !101
  ret i64 %struct.i6454, !dbg !101

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !101

merge50:                                          ; preds = %else49
  %config55 = load i64, ptr %config, align 8, !dbg !101, !tbaa !11
  %s.ptr56 = inttoptr i64 %config55 to ptr, !dbg !101
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !101
  %max_memory_mb58 = load i64, ptr %field57, align 8, !dbg !101
  %gt59 = icmp sgt i64 %max_memory_mb58, 4096, !dbg !101
  %gt.i6460 = zext i1 %gt59 to i64, !dbg !101
  %cond61 = trunc i64 %gt.i6460 to i1, !dbg !101
  br i1 %cond61, label %then62, label %else63, !dbg !101

then62:                                           ; preds = %merge50
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !102
  store i64 0, ptr %field66, align 8, !dbg !102
  %field67 = getelementptr inbounds nuw { i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !102
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field67, align 8, !dbg !102
  %struct.i6468 = ptrtoint ptr %struct65 to i64, !dbg !102
  ret i64 %struct.i6468, !dbg !102

else63:                                           ; preds = %merge50
  br label %merge64, !dbg !102

merge64:                                          ; preds = %else63
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field70 = getelementptr inbounds nuw { i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !103
  store i64 1, ptr %field70, align 8, !dbg !103
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !103
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field71, align 8, !dbg !103
  %struct.i6472 = ptrtoint ptr %struct69 to i64, !dbg !103
  ret i64 %struct.i6472, !dbg !103
}

define i64 @sandbox_validate_policy(i64 %0) !dbg !104 {
entry:
  %policy = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %policy, align 8, !dbg !103
  %policy1 = load i64, ptr %policy, align 8, !dbg !103, !tbaa !11
  %s.ptr = inttoptr i64 %policy1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %profiles = load i64, ptr %field, align 8, !dbg !103
  %call = call i64 @List.len(i64 %profiles), !dbg !103
  %eq = icmp eq i64 %call, 0, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 0, ptr %field2, align 8, !dbg !109
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  ret i64 %struct.i64, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %policy4 = load i64, ptr %policy, align 8, !dbg !109, !tbaa !11
  %s.ptr5 = inttoptr i64 %policy4 to ptr, !dbg !109
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !109
  %default_profile_idx = load i64, ptr %field6, align 8, !dbg !109
  %lt = icmp slt i64 %default_profile_idx, 0, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond7, label %then8, label %else9, !dbg !109

then8:                                            ; preds = %merge
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !110
  store i64 0, ptr %field12, align 8, !dbg !110
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !110
  %struct.i6414 = ptrtoint ptr %struct11 to i64, !dbg !110
  ret i64 %struct.i6414, !dbg !110

else9:                                            ; preds = %merge
  br label %merge10, !dbg !110

merge10:                                          ; preds = %else9
  %policy15 = load i64, ptr %policy, align 8, !dbg !110, !tbaa !11
  %s.ptr16 = inttoptr i64 %policy15 to ptr, !dbg !110
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !110
  %default_profile_idx18 = load i64, ptr %field17, align 8, !dbg !110
  %policy19 = load i64, ptr %policy, align 8, !dbg !110, !tbaa !11
  %s.ptr20 = inttoptr i64 %policy19 to ptr, !dbg !110
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !110
  %profiles22 = load i64, ptr %field21, align 8, !dbg !110
  %call23 = call i64 @List.len(i64 %profiles22), !dbg !110
  %ge = icmp sge i64 %default_profile_idx18, %call23, !dbg !110
  %ge.i64 = zext i1 %ge to i64, !dbg !110
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !110
  br i1 %cond24, label %then25, label %else26, !dbg !110

then25:                                           ; preds = %merge10
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !111
  store i64 0, ptr %field29, align 8, !dbg !111
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !111
  %struct.i6431 = ptrtoint ptr %struct28 to i64, !dbg !111
  ret i64 %struct.i6431, !dbg !111

else26:                                           ; preds = %merge10
  br label %merge27, !dbg !111

merge27:                                          ; preds = %else26
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112, !tbaa !11
    #dbg_declare(ptr %i, !106, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %merge53, %merge27
  %i32 = load i64, ptr %i, align 8, !dbg !114, !tbaa !11
  %policy33 = load i64, ptr %policy, align 8, !dbg !114, !tbaa !11
  %s.ptr34 = inttoptr i64 %policy33 to ptr, !dbg !114
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !114
  %profiles36 = load i64, ptr %field35, align 8, !dbg !114
  %call37 = call i64 @List.len(i64 %profiles36), !dbg !114
  %lt38 = icmp slt i64 %i32, %call37, !dbg !114
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !114
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !114
  br i1 %cond40, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %policy41 = load i64, ptr %policy, align 8, !dbg !115, !tbaa !11
  %s.ptr42 = inttoptr i64 %policy41 to ptr, !dbg !115
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !115
  %profiles44 = load i64, ptr %field43, align 8, !dbg !115
  %i45 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %call46 = call i64 @List.get(i64 %profiles44, i64 %i45), !dbg !115
  %p = alloca i64, align 8, !dbg !115
  store i64 %call46, ptr %p, align 8, !dbg !115
    #dbg_declare(ptr %p, !107, !DIExpression(), !116)
  %fget = call i64 @SandboxProfile.__field_get_config(i64 %call46), !dbg !117
  %call47 = call i64 @sandbox_validate_config(i64 %fget), !dbg !117
  %v = alloca i64, align 8, !dbg !117
  store i64 %call47, ptr %v, align 8, !dbg !117
    #dbg_declare(ptr %v, !108, !DIExpression(), !118)
  %s.ptr48 = inttoptr i64 %call47 to ptr, !dbg !117
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !117
  %valid = load i64, ptr %field49, align 8, !dbg !117
  %not.cmp = icmp eq i64 %valid, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond50 = trunc i64 %not to i1, !dbg !117
  br i1 %cond50, label %then51, label %else52, !dbg !117

while.end:                                        ; preds = %while.cond
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !119
  store i64 1, ptr %field64, align 8, !dbg !119
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field65, align 8, !dbg !119
  %struct.i6466 = ptrtoint ptr %struct63 to i64, !dbg !119
  ret i64 %struct.i6466, !dbg !119

then51:                                           ; preds = %while.body
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !120
  store i64 0, ptr %field55, align 8, !dbg !120
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !120
  %concat56 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !120
  %s.ptr57 = inttoptr i64 %call47 to ptr, !dbg !120
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !120
  %error = load i64, ptr %field58, align 8, !dbg !120
  %concat59 = call i64 @__vela_string_concat(i64 %concat56, i64 %error), !dbg !120
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !120
  store i64 %concat59, ptr %field60, align 8, !dbg !120
  %struct.i6461 = ptrtoint ptr %struct54 to i64, !dbg !120
  ret i64 %struct.i6461, !dbg !120

else52:                                           ; preds = %while.body
  br label %merge53, !dbg !120

merge53:                                          ; preds = %else52
  %i62 = load i64, ptr %i, align 8, !dbg !121, !tbaa !11
  %add = add i64 %i62, 1, !dbg !121
  store i64 %add, ptr %i, align 8, !dbg !121, !tbaa !11
  br label %while.cond, !dbg !121
}

declare i64 @List.get(i64, i64)

define i64 @sandbox_format_config_text(i64 %0) !dbg !122 {
entry:
  %config = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %config, align 8, !dbg !119
  %out = alloca i64, align 8, !dbg !129
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !129, !tbaa !11
    #dbg_declare(ptr %out, !124, !DIExpression(), !130)
  %out1 = load i64, ptr %out, align 8, !dbg !131, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !131
  %config2 = load i64, ptr %config, align 8, !dbg !131, !tbaa !11
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !131
  %istr = call i64 @__vela_i64_to_string(i64 %max_cpu_secs), !dbg !131
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !131
  store i64 %concat3, ptr %out, align 8, !dbg !131, !tbaa !11
  %out4 = load i64, ptr %out, align 8, !dbg !132, !tbaa !11
  %concat5 = call i64 @__vela_string_concat(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !132
  %config6 = load i64, ptr %config, align 8, !dbg !132, !tbaa !11
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !132
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !132
  %max_memory_mb = load i64, ptr %field8, align 8, !dbg !132
  %istr9 = call i64 @__vela_i64_to_string(i64 %max_memory_mb), !dbg !132
  %concat10 = call i64 @__vela_string_concat(i64 %concat5, i64 %istr9), !dbg !132
  store i64 %concat10, ptr %out, align 8, !dbg !132, !tbaa !11
  %out11 = load i64, ptr %out, align 8, !dbg !133, !tbaa !11
  %concat12 = call i64 @__vela_string_concat(i64 %out11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !133
  %config13 = load i64, ptr %config, align 8, !dbg !133, !tbaa !11
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !133
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !133
  %max_fds = load i64, ptr %field15, align 8, !dbg !133
  %istr16 = call i64 @__vela_i64_to_string(i64 %max_fds), !dbg !133
  %concat17 = call i64 @__vela_string_concat(i64 %concat12, i64 %istr16), !dbg !133
  store i64 %concat17, ptr %out, align 8, !dbg !133, !tbaa !11
  %out18 = load i64, ptr %out, align 8, !dbg !134, !tbaa !11
  %concat19 = call i64 @__vela_string_concat(i64 %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !134
  %config20 = load i64, ptr %config, align 8, !dbg !134, !tbaa !11
  %s.ptr21 = inttoptr i64 %config20 to ptr, !dbg !134
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 5, !dbg !134
  %timeout_ms = load i64, ptr %field22, align 8, !dbg !134
  %istr23 = call i64 @__vela_i64_to_string(i64 %timeout_ms), !dbg !134
  %concat24 = call i64 @__vela_string_concat(i64 %concat19, i64 %istr23), !dbg !134
  store i64 %concat24, ptr %out, align 8, !dbg !134, !tbaa !11
  %out25 = load i64, ptr %out, align 8, !dbg !135, !tbaa !11
  %concat26 = call i64 @__vela_string_concat(i64 %out25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !135
  %config27 = load i64, ptr %config, align 8, !dbg !135, !tbaa !11
  %s.ptr28 = inttoptr i64 %config27 to ptr, !dbg !135
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !135
  %allowed_paths = load i64, ptr %field29, align 8, !dbg !135
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !135
  %istr30 = call i64 @__vela_i64_to_string(i64 %call), !dbg !135
  %concat31 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr30), !dbg !135
  store i64 %concat31, ptr %out, align 8, !dbg !135, !tbaa !11
  %i = alloca i64, align 8, !dbg !136
  store i64 0, ptr %i, align 8, !dbg !136, !tbaa !11
    #dbg_declare(ptr %i, !125, !DIExpression(), !137)
  br label %while.cond, !dbg !138

while.cond:                                       ; preds = %while.body, %entry
  %i32 = load i64, ptr %i, align 8, !dbg !138, !tbaa !11
  %config33 = load i64, ptr %config, align 8, !dbg !138, !tbaa !11
  %s.ptr34 = inttoptr i64 %config33 to ptr, !dbg !138
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !138
  %allowed_paths36 = load i64, ptr %field35, align 8, !dbg !138
  %call37 = call i64 @List.len(i64 %allowed_paths36), !dbg !138
  %lt = icmp slt i64 %i32, %call37, !dbg !138
  %lt.i64 = zext i1 %lt to i64, !dbg !138
  %cond = trunc i64 %lt.i64 to i1, !dbg !138
  br i1 %cond, label %while.body, label %while.end, !dbg !138

while.body:                                       ; preds = %while.cond
  %config38 = load i64, ptr %config, align 8, !dbg !139, !tbaa !11
  %s.ptr39 = inttoptr i64 %config38 to ptr, !dbg !139
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 3, !dbg !139
  %allowed_paths41 = load i64, ptr %field40, align 8, !dbg !139
  %i42 = load i64, ptr %i, align 8, !dbg !139, !tbaa !11
  %call43 = call i64 @List.get(i64 %allowed_paths41, i64 %i42), !dbg !139
  %p = alloca i64, align 8, !dbg !139
  store i64 %call43, ptr %p, align 8, !dbg !139
    #dbg_declare(ptr %p, !126, !DIExpression(), !140)
  %out44 = load i64, ptr %out, align 8, !dbg !141, !tbaa !11
  %concat45 = call i64 @__vela_string_concat(i64 %out44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !141
  %istr46 = call i64 @__vela_i64_to_string(i64 %call43), !dbg !141
  %concat47 = call i64 @__vela_string_concat(i64 %concat45, i64 %istr46), !dbg !141
  store i64 %concat47, ptr %out, align 8, !dbg !141, !tbaa !11
  %i48 = load i64, ptr %i, align 8, !dbg !142, !tbaa !11
  %add = add i64 %i48, 1, !dbg !142
  store i64 %add, ptr %i, align 8, !dbg !142, !tbaa !11
  br label %while.cond, !dbg !142

while.end:                                        ; preds = %while.cond
  %out49 = load i64, ptr %out, align 8, !dbg !143, !tbaa !11
  %concat50 = call i64 @__vela_string_concat(i64 %out49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !143
  %config51 = load i64, ptr %config, align 8, !dbg !143, !tbaa !11
  %s.ptr52 = inttoptr i64 %config51 to ptr, !dbg !143
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !143
  %denied_syscalls = load i64, ptr %field53, align 8, !dbg !143
  %call54 = call i64 @List.len(i64 %denied_syscalls), !dbg !143
  %istr55 = call i64 @__vela_i64_to_string(i64 %call54), !dbg !143
  %concat56 = call i64 @__vela_string_concat(i64 %concat50, i64 %istr55), !dbg !143
  store i64 %concat56, ptr %out, align 8, !dbg !143, !tbaa !11
  %j = alloca i64, align 8, !dbg !144
  store i64 0, ptr %j, align 8, !dbg !144, !tbaa !11
    #dbg_declare(ptr %j, !127, !DIExpression(), !145)
  br label %while.cond57, !dbg !146

while.cond57:                                     ; preds = %while.body58, %while.end
  %j60 = load i64, ptr %j, align 8, !dbg !146, !tbaa !11
  %config61 = load i64, ptr %config, align 8, !dbg !146, !tbaa !11
  %s.ptr62 = inttoptr i64 %config61 to ptr, !dbg !146
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 4, !dbg !146
  %denied_syscalls64 = load i64, ptr %field63, align 8, !dbg !146
  %call65 = call i64 @List.len(i64 %denied_syscalls64), !dbg !146
  %lt66 = icmp slt i64 %j60, %call65, !dbg !146
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !146
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !146
  br i1 %cond68, label %while.body58, label %while.end59, !dbg !146

while.body58:                                     ; preds = %while.cond57
  %config69 = load i64, ptr %config, align 8, !dbg !147, !tbaa !11
  %s.ptr70 = inttoptr i64 %config69 to ptr, !dbg !147
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 4, !dbg !147
  %denied_syscalls72 = load i64, ptr %field71, align 8, !dbg !147
  %j73 = load i64, ptr %j, align 8, !dbg !147, !tbaa !11
  %call74 = call i64 @List.get(i64 %denied_syscalls72, i64 %j73), !dbg !147
  %sc = alloca i64, align 8, !dbg !147
  store i64 %call74, ptr %sc, align 8, !dbg !147
    #dbg_declare(ptr %sc, !128, !DIExpression(), !148)
  %out75 = load i64, ptr %out, align 8, !dbg !149, !tbaa !11
  %concat76 = call i64 @__vela_string_concat(i64 %out75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !149
  %istr77 = call i64 @__vela_i64_to_string(i64 %call74), !dbg !149
  %concat78 = call i64 @__vela_string_concat(i64 %concat76, i64 %istr77), !dbg !149
  store i64 %concat78, ptr %out, align 8, !dbg !149, !tbaa !11
  %j79 = load i64, ptr %j, align 8, !dbg !150, !tbaa !11
  %add80 = add i64 %j79, 1, !dbg !150
  store i64 %add80, ptr %j, align 8, !dbg !150, !tbaa !11
  br label %while.cond57, !dbg !150

while.end59:                                      ; preds = %while.cond57
  %out81 = load i64, ptr %out, align 8, !dbg !151, !tbaa !11
  ret i64 %out81, !dbg !151
}

declare i64 @__vela_i64_to_string(i64)

define i64 @sandbox_format_config_json(i64 %0) !dbg !152 {
entry:
  %config = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %config, align 8, !dbg !151
  %lb = alloca i64, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !164
    #dbg_declare(ptr %lb, !154, !DIExpression(), !165)
  %rb = alloca i64, align 8, !dbg !166
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !166
    #dbg_declare(ptr %rb, !155, !DIExpression(), !167)
  %q = alloca i64, align 8, !dbg !168
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !168
    #dbg_declare(ptr %q, !156, !DIExpression(), !169)
  %out = alloca i64, align 8, !dbg !170
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat1 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !170
  %concat2 = call i64 @__vela_string_concat(i64 %concat1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !170
  %config4 = load i64, ptr %config, align 8, !dbg !170, !tbaa !11
  %s.ptr = inttoptr i64 %config4 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !170
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !170
  %istr = call i64 @__vela_i64_to_string(i64 %max_cpu_secs), !dbg !170
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %istr), !dbg !170
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !170
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !170
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !170
  %config11 = load i64, ptr %config, align 8, !dbg !170, !tbaa !11
  %s.ptr12 = inttoptr i64 %config11 to ptr, !dbg !170
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !170
  %max_memory_mb = load i64, ptr %field13, align 8, !dbg !170
  %istr14 = call i64 @__vela_i64_to_string(i64 %max_memory_mb), !dbg !170
  %concat15 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr14), !dbg !170
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !170
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !170
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !170
  %config21 = load i64, ptr %config, align 8, !dbg !170, !tbaa !11
  %s.ptr22 = inttoptr i64 %config21 to ptr, !dbg !170
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !170
  %max_fds = load i64, ptr %field23, align 8, !dbg !170
  %istr24 = call i64 @__vela_i64_to_string(i64 %max_fds), !dbg !170
  %concat25 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr24), !dbg !170
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !170
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !170
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !170
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !170
  %config31 = load i64, ptr %config, align 8, !dbg !170, !tbaa !11
  %s.ptr32 = inttoptr i64 %config31 to ptr, !dbg !170
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !170
  %timeout_ms = load i64, ptr %field33, align 8, !dbg !170
  %istr34 = call i64 @__vela_i64_to_string(i64 %timeout_ms), !dbg !170
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !170
  store i64 %concat35, ptr %out, align 8, !dbg !170, !tbaa !11
    #dbg_declare(ptr %out, !157, !DIExpression(), !171)
  %out36 = load i64, ptr %out, align 8, !dbg !172, !tbaa !11
  %istr37 = call i64 @__vela_i64_to_string(i64 %out36), !dbg !172
  %concat38 = call i64 @__vela_string_concat(i64 %istr37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !172
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !172
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !172
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !172
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !172
  store i64 %concat42, ptr %out, align 8, !dbg !172, !tbaa !11
  %i = alloca i64, align 8, !dbg !173
  store i64 0, ptr %i, align 8, !dbg !173, !tbaa !11
    #dbg_declare(ptr %i, !158, !DIExpression(), !174)
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %merge, %entry
  %i43 = load i64, ptr %i, align 8, !dbg !175, !tbaa !11
  %config44 = load i64, ptr %config, align 8, !dbg !175, !tbaa !11
  %s.ptr45 = inttoptr i64 %config44 to ptr, !dbg !175
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !175
  %allowed_paths = load i64, ptr %field46, align 8, !dbg !175
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !175
  %lt = icmp slt i64 %i43, %call, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  %config47 = load i64, ptr %config, align 8, !dbg !176, !tbaa !11
  %s.ptr48 = inttoptr i64 %config47 to ptr, !dbg !176
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !176
  %allowed_paths50 = load i64, ptr %field49, align 8, !dbg !176
  %i51 = load i64, ptr %i, align 8, !dbg !176, !tbaa !11
  %call52 = call i64 @List.get(i64 %allowed_paths50, i64 %i51), !dbg !176
  %p = alloca i64, align 8, !dbg !176
  store i64 %call52, ptr %p, align 8, !dbg !176
    #dbg_declare(ptr %p, !159, !DIExpression(), !177)
  %call53 = call i64 @sandbox_escape_json(i64 %call52), !dbg !178
  %esc = alloca i64, align 8, !dbg !178
  store i64 %call53, ptr %esc, align 8, !dbg !178
    #dbg_declare(ptr %esc, !160, !DIExpression(), !179)
  %i54 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %gt = icmp sgt i64 %i54, 0, !dbg !178
  %gt.i64 = zext i1 %gt to i64, !dbg !178
  %cond55 = trunc i64 %gt.i64 to i1, !dbg !178
  br i1 %cond55, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %out65 = load i64, ptr %out, align 8, !dbg !180, !tbaa !11
  %istr66 = call i64 @__vela_i64_to_string(i64 %out65), !dbg !180
  %concat67 = call i64 @__vela_string_concat(i64 %istr66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !180
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !180
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !180
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !180
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat71, ptr %out, align 8, !dbg !180, !tbaa !11
  %j = alloca i64, align 8, !dbg !181
  store i64 0, ptr %j, align 8, !dbg !181, !tbaa !11
    #dbg_declare(ptr %j, !161, !DIExpression(), !182)
  br label %while.cond72, !dbg !183

then:                                             ; preds = %while.body
  %out56 = load i64, ptr %out, align 8, !dbg !184, !tbaa !11
  %istr57 = call i64 @__vela_i64_to_string(i64 %out56), !dbg !184
  %concat58 = call i64 @__vela_string_concat(i64 %istr57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !184
  store i64 %concat58, ptr %out, align 8, !dbg !184, !tbaa !11
  br label %merge, !dbg !184

else:                                             ; preds = %while.body
  br label %merge, !dbg !184

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat58, %then ], [ 0, %else ], !dbg !184
  %out59 = load i64, ptr %out, align 8, !dbg !185, !tbaa !11
  %istr60 = call i64 @__vela_i64_to_string(i64 %out59), !dbg !185
  %concat61 = call i64 @__vela_string_concat(i64 %istr60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !185
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 %call53), !dbg !185
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !185
  store i64 %concat63, ptr %out, align 8, !dbg !185, !tbaa !11
  %i64 = load i64, ptr %i, align 8, !dbg !186, !tbaa !11
  %add = add i64 %i64, 1, !dbg !186
  store i64 %add, ptr %i, align 8, !dbg !186, !tbaa !11
  br label %while.cond, !dbg !186

while.cond72:                                     ; preds = %merge97, %while.end
  %j75 = load i64, ptr %j, align 8, !dbg !183, !tbaa !11
  %config76 = load i64, ptr %config, align 8, !dbg !183, !tbaa !11
  %s.ptr77 = inttoptr i64 %config76 to ptr, !dbg !183
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 4, !dbg !183
  %denied_syscalls = load i64, ptr %field78, align 8, !dbg !183
  %call79 = call i64 @List.len(i64 %denied_syscalls), !dbg !183
  %lt80 = icmp slt i64 %j75, %call79, !dbg !183
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !183
  %cond82 = trunc i64 %lt.i6481 to i1, !dbg !183
  br i1 %cond82, label %while.body73, label %while.end74, !dbg !183

while.body73:                                     ; preds = %while.cond72
  %config83 = load i64, ptr %config, align 8, !dbg !187, !tbaa !11
  %s.ptr84 = inttoptr i64 %config83 to ptr, !dbg !187
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 4, !dbg !187
  %denied_syscalls86 = load i64, ptr %field85, align 8, !dbg !187
  %j87 = load i64, ptr %j, align 8, !dbg !187, !tbaa !11
  %call88 = call i64 @List.get(i64 %denied_syscalls86, i64 %j87), !dbg !187
  %sc = alloca i64, align 8, !dbg !187
  store i64 %call88, ptr %sc, align 8, !dbg !187
    #dbg_declare(ptr %sc, !162, !DIExpression(), !188)
  %call89 = call i64 @sandbox_escape_json(i64 %call88), !dbg !189
  %esc90 = alloca i64, align 8, !dbg !189
  store i64 %call89, ptr %esc90, align 8, !dbg !189
    #dbg_declare(ptr %esc90, !163, !DIExpression(), !190)
  %j91 = load i64, ptr %j, align 8, !dbg !189, !tbaa !11
  %gt92 = icmp sgt i64 %j91, 0, !dbg !189
  %gt.i6493 = zext i1 %gt92 to i64, !dbg !189
  %cond94 = trunc i64 %gt.i6493 to i1, !dbg !189
  br i1 %cond94, label %then95, label %else96, !dbg !189

while.end74:                                      ; preds = %while.cond72
  %out109 = load i64, ptr %out, align 8, !dbg !191, !tbaa !11
  %istr110 = call i64 @__vela_i64_to_string(i64 %out109), !dbg !191
  %concat111 = call i64 @__vela_string_concat(i64 %istr110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !191
  %concat112 = call i64 @__vela_string_concat(i64 %concat111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !191
  store i64 %concat112, ptr %out, align 8, !dbg !191, !tbaa !11
  %out113 = load i64, ptr %out, align 8, !dbg !192, !tbaa !11
  ret i64 %out113, !dbg !192

then95:                                           ; preds = %while.body73
  %out98 = load i64, ptr %out, align 8, !dbg !193, !tbaa !11
  %istr99 = call i64 @__vela_i64_to_string(i64 %out98), !dbg !193
  %concat100 = call i64 @__vela_string_concat(i64 %istr99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat100, ptr %out, align 8, !dbg !193, !tbaa !11
  br label %merge97, !dbg !193

else96:                                           ; preds = %while.body73
  br label %merge97, !dbg !193

merge97:                                          ; preds = %else96, %then95
  %ifval101 = phi i64 [ %concat100, %then95 ], [ 0, %else96 ], !dbg !193
  %out102 = load i64, ptr %out, align 8, !dbg !194, !tbaa !11
  %istr103 = call i64 @__vela_i64_to_string(i64 %out102), !dbg !194
  %concat104 = call i64 @__vela_string_concat(i64 %istr103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !194
  %concat105 = call i64 @__vela_string_concat(i64 %concat104, i64 %call89), !dbg !194
  %concat106 = call i64 @__vela_string_concat(i64 %concat105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat106, ptr %out, align 8, !dbg !194, !tbaa !11
  %j107 = load i64, ptr %j, align 8, !dbg !195, !tbaa !11
  %add108 = add i64 %j107, 1, !dbg !195
  store i64 %add108, ptr %j, align 8, !dbg !195, !tbaa !11
  br label %while.cond72, !dbg !195
}

define i64 @sandbox_format_result_text(i64 %0) !dbg !196 {
entry:
  %result = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %result, align 8, !dbg !192
  %out = alloca i64, align 8, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !199, !tbaa !11
    #dbg_declare(ptr %out, !198, !DIExpression(), !200)
  %out1 = load i64, ptr %out, align 8, !dbg !201, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !201
  %result2 = load i64, ptr %result, align 8, !dbg !201, !tbaa !11
  %s.ptr = inttoptr i64 %result2 to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !201
  %exit_code = load i64, ptr %field, align 8, !dbg !201
  %istr = call i64 @__vela_i64_to_string(i64 %exit_code), !dbg !201
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !201
  store i64 %concat3, ptr %out, align 8, !dbg !201, !tbaa !11
  %out4 = load i64, ptr %out, align 8, !dbg !202, !tbaa !11
  %concat5 = call i64 @__vela_string_concat(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !202
  %result6 = load i64, ptr %result, align 8, !dbg !202, !tbaa !11
  %s.ptr7 = inttoptr i64 %result6 to ptr, !dbg !202
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !202
  %timed_out = load i64, ptr %field8, align 8, !dbg !202
  %bval = trunc i64 %timed_out to i1, !dbg !202
  %bstr = call i64 @__vela_bool_to_string(i1 %bval), !dbg !202
  %concat9 = call i64 @__vela_string_concat(i64 %concat5, i64 %bstr), !dbg !202
  store i64 %concat9, ptr %out, align 8, !dbg !202, !tbaa !11
  %out10 = load i64, ptr %out, align 8, !dbg !203, !tbaa !11
  %concat11 = call i64 @__vela_string_concat(i64 %out10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !203
  %result12 = load i64, ptr %result, align 8, !dbg !203, !tbaa !11
  %s.ptr13 = inttoptr i64 %result12 to ptr, !dbg !203
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !203
  %killed = load i64, ptr %field14, align 8, !dbg !203
  %bval15 = trunc i64 %killed to i1, !dbg !203
  %bstr16 = call i64 @__vela_bool_to_string(i1 %bval15), !dbg !203
  %concat17 = call i64 @__vela_string_concat(i64 %concat11, i64 %bstr16), !dbg !203
  store i64 %concat17, ptr %out, align 8, !dbg !203, !tbaa !11
  %result18 = load i64, ptr %result, align 8, !dbg !203, !tbaa !11
  %s.ptr19 = inttoptr i64 %result18 to ptr, !dbg !203
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 5, !dbg !203
  %error_message = load i64, ptr %field20, align 8, !dbg !203
  %call = call i64 @len(i64 %error_message), !dbg !203
  %gt = icmp sgt i64 %call, 0, !dbg !203
  %gt.i64 = zext i1 %gt to i64, !dbg !203
  %cond = trunc i64 %gt.i64 to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  %out21 = load i64, ptr %out, align 8, !dbg !204, !tbaa !11
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !204
  %result23 = load i64, ptr %result, align 8, !dbg !204, !tbaa !11
  %s.ptr24 = inttoptr i64 %result23 to ptr, !dbg !204
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !204
  %error_message26 = load i64, ptr %field25, align 8, !dbg !204
  %concat27 = call i64 @__vela_string_concat(i64 %concat22, i64 %error_message26), !dbg !204
  store i64 %concat27, ptr %out, align 8, !dbg !204, !tbaa !11
  br label %merge, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat27, %then ], [ 0, %else ], !dbg !204
  %result28 = load i64, ptr %result, align 8, !dbg !204, !tbaa !11
  %s.ptr29 = inttoptr i64 %result28 to ptr, !dbg !204
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !204
  %stdout_output = load i64, ptr %field30, align 8, !dbg !204
  %call31 = call i64 @len(i64 %stdout_output), !dbg !204
  %gt32 = icmp sgt i64 %call31, 0, !dbg !204
  %gt.i6433 = zext i1 %gt32 to i64, !dbg !204
  %cond34 = trunc i64 %gt.i6433 to i1, !dbg !204
  br i1 %cond34, label %then35, label %else36, !dbg !204

then35:                                           ; preds = %merge
  %out38 = load i64, ptr %out, align 8, !dbg !205, !tbaa !11
  %concat39 = call i64 @__vela_string_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !205
  %result40 = load i64, ptr %result, align 8, !dbg !205, !tbaa !11
  %s.ptr41 = inttoptr i64 %result40 to ptr, !dbg !205
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !205
  %stdout_output43 = load i64, ptr %field42, align 8, !dbg !205
  %call44 = call i64 @len(i64 %stdout_output43), !dbg !205
  %istr45 = call i64 @__vela_i64_to_string(i64 %call44), !dbg !205
  %concat46 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr45), !dbg !205
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !205
  store i64 %concat47, ptr %out, align 8, !dbg !205, !tbaa !11
  br label %merge37, !dbg !205

else36:                                           ; preds = %merge
  br label %merge37, !dbg !205

merge37:                                          ; preds = %else36, %then35
  %ifval48 = phi i64 [ %concat47, %then35 ], [ 0, %else36 ], !dbg !205
  %result49 = load i64, ptr %result, align 8, !dbg !205, !tbaa !11
  %s.ptr50 = inttoptr i64 %result49 to ptr, !dbg !205
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !205
  %stderr_output = load i64, ptr %field51, align 8, !dbg !205
  %call52 = call i64 @len(i64 %stderr_output), !dbg !205
  %gt53 = icmp sgt i64 %call52, 0, !dbg !205
  %gt.i6454 = zext i1 %gt53 to i64, !dbg !205
  %cond55 = trunc i64 %gt.i6454 to i1, !dbg !205
  br i1 %cond55, label %then56, label %else57, !dbg !205

then56:                                           ; preds = %merge37
  %out59 = load i64, ptr %out, align 8, !dbg !206, !tbaa !11
  %concat60 = call i64 @__vela_string_concat(i64 %out59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !206
  %result61 = load i64, ptr %result, align 8, !dbg !206, !tbaa !11
  %s.ptr62 = inttoptr i64 %result61 to ptr, !dbg !206
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !206
  %stderr_output64 = load i64, ptr %field63, align 8, !dbg !206
  %call65 = call i64 @len(i64 %stderr_output64), !dbg !206
  %istr66 = call i64 @__vela_i64_to_string(i64 %call65), !dbg !206
  %concat67 = call i64 @__vela_string_concat(i64 %concat60, i64 %istr66), !dbg !206
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !206
  store i64 %concat68, ptr %out, align 8, !dbg !206, !tbaa !11
  br label %merge58, !dbg !206

else57:                                           ; preds = %merge37
  br label %merge58, !dbg !206

merge58:                                          ; preds = %else57, %then56
  %ifval69 = phi i64 [ %concat68, %then56 ], [ 0, %else57 ], !dbg !206
  %out70 = load i64, ptr %out, align 8, !dbg !207, !tbaa !11
  ret i64 %out70, !dbg !207
}

declare i64 @__vela_bool_to_string(i64)

define i64 @sandbox_create_result(i64 %0, i64 %1, i64 %2) !dbg !208 {
entry:
  %exit_code = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %exit_code, align 8, !dbg !207
  %stdout_out = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %stdout_out, align 8, !dbg !207
  %stderr_out = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %stderr_out, align 8, !dbg !207
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %exit_code1 = load i64, ptr %exit_code, align 8, !dbg !209, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 %exit_code1, ptr %field, align 8, !dbg !209
  %stdout_out2 = load i64, ptr %stdout_out, align 8, !dbg !209, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 %stdout_out2, ptr %field3, align 8, !dbg !209
  %stderr_out4 = load i64, ptr %stderr_out, align 8, !dbg !209, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !209
  store i64 %stderr_out4, ptr %field5, align 8, !dbg !209
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !209
  store i64 0, ptr %field6, align 8, !dbg !209
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !209
  store i64 0, ptr %field7, align 8, !dbg !209
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  ret i64 %struct.i64, !dbg !209
}

define i64 @sandbox_create_timeout_result(i64 %0) !dbg !210 {
entry:
  %stderr_out = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %stderr_out, align 8, !dbg !209
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !211
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !211
  store i64 -1, ptr %field, align 8, !dbg !211
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !211
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !211
  %stderr_out2 = load i64, ptr %stderr_out, align 8, !dbg !211, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !211
  store i64 %stderr_out2, ptr %field3, align 8, !dbg !211
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !211
  store i64 1, ptr %field4, align 8, !dbg !211
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !211
  store i64 1, ptr %field5, align 8, !dbg !211
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !211
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !211
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !211
  ret i64 %struct.i64, !dbg !211
}

define i64 @sandbox_create_error_result(i64 %0) !dbg !212 {
entry:
  %msg = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %msg, align 8, !dbg !211
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !213
  store i64 -1, ptr %field, align 8, !dbg !213
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !213
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !213
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !213
  store i64 0, ptr %field3, align 8, !dbg !213
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !213
  store i64 0, ptr %field4, align 8, !dbg !213
  %msg5 = load i64, ptr %msg, align 8, !dbg !213, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !213
  store i64 %msg5, ptr %field6, align 8, !dbg !213
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !213
  ret i64 %struct.i64, !dbg !213
}

define i64 @sandbox_policy_profile_count(i64 %0) !dbg !214 {
entry:
  %policy = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %policy, align 8, !dbg !213
  %policy1 = load i64, ptr %policy, align 8, !dbg !215, !tbaa !11
  %s.ptr = inttoptr i64 %policy1 to ptr, !dbg !215
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !215
  %profiles = load i64, ptr %field, align 8, !dbg !215
  %call = call i64 @List.len(i64 %profiles), !dbg !215
  ret i64 %call, !dbg !215
}

define i64 @sandbox_has_profile_named(i64 %0, i64 %1) !dbg !216 {
entry:
  %policy = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %policy, align 8, !dbg !215
  %name = alloca i64, align 8, !dbg !215
  store i64 %1, ptr %name, align 8, !dbg !215
  %i = alloca i64, align 8, !dbg !220
  store i64 0, ptr %i, align 8, !dbg !220, !tbaa !11
    #dbg_declare(ptr %i, !218, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !222, !tbaa !11
  %policy2 = load i64, ptr %policy, align 8, !dbg !222, !tbaa !11
  %s.ptr = inttoptr i64 %policy2 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !222
  %profiles = load i64, ptr %field, align 8, !dbg !222
  %call = call i64 @List.len(i64 %profiles), !dbg !222
  %lt = icmp slt i64 %i1, %call, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %policy3 = load i64, ptr %policy, align 8, !dbg !223, !tbaa !11
  %s.ptr4 = inttoptr i64 %policy3 to ptr, !dbg !223
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !223
  %profiles6 = load i64, ptr %field5, align 8, !dbg !223
  %i7 = load i64, ptr %i, align 8, !dbg !223, !tbaa !11
  %call8 = call i64 @List.get(i64 %profiles6, i64 %i7), !dbg !223
  %p = alloca i64, align 8, !dbg !223
  store i64 %call8, ptr %p, align 8, !dbg !223
    #dbg_declare(ptr %p, !219, !DIExpression(), !224)
  %fget = call i64 @SandboxProfile.__field_get_name(i64 %call8), !dbg !223
  %name9 = load i64, ptr %name, align 8, !dbg !223, !tbaa !11
  %streq = call i64 @str_eq(i64 %fget, i64 %name9), !dbg !223
  %cond10 = trunc i64 %streq to i1, !dbg !223
  br i1 %cond10, label %then, label %else, !dbg !223

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !225

then:                                             ; preds = %while.body
  ret i64 1, !dbg !226

else:                                             ; preds = %while.body
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !227, !tbaa !11
  %add = add i64 %i11, 1, !dbg !227
  store i64 %add, ptr %i, align 8, !dbg !227, !tbaa !11
  br label %while.cond, !dbg !227
}

declare i64 @str_eq(i64, i64)

define i64 @sandbox_config_allows_path(i64 %0, i64 %1) !dbg !228 {
entry:
  %config = alloca i64, align 8, !dbg !225
  store i64 %0, ptr %config, align 8, !dbg !225
  %path = alloca i64, align 8, !dbg !225
  store i64 %1, ptr %path, align 8, !dbg !225
  %config1 = load i64, ptr %config, align 8, !dbg !225, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !225
  %allowed_paths = load i64, ptr %field, align 8, !dbg !225
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !225
  %eq = icmp eq i64 %call, 0, !dbg !225
  %eq.i64 = zext i1 %eq to i64, !dbg !225
  %cond = trunc i64 %eq.i64 to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

then:                                             ; preds = %entry
  ret i64 1, !dbg !232

else:                                             ; preds = %entry
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !233
  store i64 0, ptr %i, align 8, !dbg !233, !tbaa !11
    #dbg_declare(ptr %i, !230, !DIExpression(), !234)
  br label %while.cond, !dbg !235

while.cond:                                       ; preds = %merge25, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !235, !tbaa !11
  %config3 = load i64, ptr %config, align 8, !dbg !235, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !235
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !235
  %allowed_paths6 = load i64, ptr %field5, align 8, !dbg !235
  %call7 = call i64 @List.len(i64 %allowed_paths6), !dbg !235
  %lt = icmp slt i64 %i2, %call7, !dbg !235
  %lt.i64 = zext i1 %lt to i64, !dbg !235
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !235
  br i1 %cond8, label %while.body, label %while.end, !dbg !235

while.body:                                       ; preds = %while.cond
  %config9 = load i64, ptr %config, align 8, !dbg !236, !tbaa !11
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !236
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !236
  %allowed_paths12 = load i64, ptr %field11, align 8, !dbg !236
  %i13 = load i64, ptr %i, align 8, !dbg !236, !tbaa !11
  %call14 = call i64 @List.get(i64 %allowed_paths12, i64 %i13), !dbg !236
  %allowed = alloca i64, align 8, !dbg !236
  store i64 %call14, ptr %allowed, align 8, !dbg !236
    #dbg_declare(ptr %allowed, !231, !DIExpression(), !237)
  %path15 = load i64, ptr %path, align 8, !dbg !236, !tbaa !11
  %streq = call i64 @str_eq(i64 %path15, i64 %call14), !dbg !236
  %cond16 = trunc i64 %streq to i1, !dbg !236
  br i1 %cond16, label %then17, label %else18, !dbg !236

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !238

then17:                                           ; preds = %while.body
  ret i64 1, !dbg !239

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !239

merge19:                                          ; preds = %else18
  %path20 = load i64, ptr %path, align 8, !dbg !239, !tbaa !11
  %call21 = call i64 @starts_with(i64 %path20, i64 %call14), !dbg !239
  %cond22 = trunc i64 %call21 to i1, !dbg !239
  br i1 %cond22, label %then23, label %else24, !dbg !239

then23:                                           ; preds = %merge19
  %path26 = load i64, ptr %path, align 8, !dbg !239, !tbaa !11
  %call27 = call i64 @len(i64 %path26), !dbg !239
  %call28 = call i64 @List.len(i64 %call14), !dbg !239
  %gt = icmp sgt i64 %call27, %call28, !dbg !239
  %gt.i64 = zext i1 %gt to i64, !dbg !239
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !239
  br i1 %cond29, label %then30, label %else31, !dbg !239

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !240

merge25:                                          ; preds = %else24, %merge32
  %ifval41 = phi i64 [ %ifval, %merge32 ], [ 0, %else24 ], !dbg !240
  %i42 = load i64, ptr %i, align 8, !dbg !241, !tbaa !11
  %add = add i64 %i42, 1, !dbg !241
  store i64 %add, ptr %i, align 8, !dbg !241, !tbaa !11
  br label %while.cond, !dbg !241

then30:                                           ; preds = %then23
  %path33 = load i64, ptr %path, align 8, !dbg !239, !tbaa !11
  %call34 = call i64 @List.len(i64 %call14), !dbg !239
  %chr = call i64 @byte_at(i64 %path33, i64 %call34), !dbg !239
  %eq35 = icmp eq i64 %chr, 47, !dbg !239
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !239
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !239
  br i1 %cond37, label %then38, label %else39, !dbg !239

else31:                                           ; preds = %then23
  br label %merge32, !dbg !240

merge32:                                          ; preds = %else31, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else31 ], !dbg !240
  br label %merge25, !dbg !240

then38:                                           ; preds = %then30
  ret i64 1, !dbg !240

else39:                                           ; preds = %then30
  br label %merge40, !dbg !240

merge40:                                          ; preds = %else39
  br label %merge32, !dbg !240
}

declare i64 @starts_with(i64, i64)

define i64 @sandbox_config_denies_syscall(i64 %0, i64 %1) !dbg !242 {
entry:
  %config = alloca i64, align 8, !dbg !238
  store i64 %0, ptr %config, align 8, !dbg !238
  %syscall = alloca i64, align 8, !dbg !238
  store i64 %1, ptr %syscall, align 8, !dbg !238
  %i = alloca i64, align 8, !dbg !246
  store i64 0, ptr %i, align 8, !dbg !246, !tbaa !11
    #dbg_declare(ptr %i, !244, !DIExpression(), !247)
  br label %while.cond, !dbg !248

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !248, !tbaa !11
  %config2 = load i64, ptr %config, align 8, !dbg !248, !tbaa !11
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !248
  %denied_syscalls = load i64, ptr %field, align 8, !dbg !248
  %call = call i64 @List.len(i64 %denied_syscalls), !dbg !248
  %lt = icmp slt i64 %i1, %call, !dbg !248
  %lt.i64 = zext i1 %lt to i64, !dbg !248
  %cond = trunc i64 %lt.i64 to i1, !dbg !248
  br i1 %cond, label %while.body, label %while.end, !dbg !248

while.body:                                       ; preds = %while.cond
  %config3 = load i64, ptr %config, align 8, !dbg !249, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !249
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !249
  %denied_syscalls6 = load i64, ptr %field5, align 8, !dbg !249
  %i7 = load i64, ptr %i, align 8, !dbg !249, !tbaa !11
  %call8 = call i64 @List.get(i64 %denied_syscalls6, i64 %i7), !dbg !249
  %denied = alloca i64, align 8, !dbg !249
  store i64 %call8, ptr %denied, align 8, !dbg !249
    #dbg_declare(ptr %denied, !245, !DIExpression(), !250)
  %syscall9 = load i64, ptr %syscall, align 8, !dbg !249, !tbaa !11
  %streq = call i64 @str_eq(i64 %call8, i64 %syscall9), !dbg !249
  %cond10 = trunc i64 %streq to i1, !dbg !249
  br i1 %cond10, label %then, label %else, !dbg !249

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !251

then:                                             ; preds = %while.body
  ret i64 1, !dbg !252

else:                                             ; preds = %while.body
  br label %merge, !dbg !252

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !253, !tbaa !11
  %add = add i64 %i11, 1, !dbg !253
  store i64 %add, ptr %i, align 8, !dbg !253, !tbaa !11
  br label %while.cond, !dbg !253
}

define i64 @sandbox_profile_allows_exec(i64 %0, i64 %1) !dbg !254 {
entry:
  %profile = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %profile, align 8, !dbg !251
  %exec_path = alloca i64, align 8, !dbg !251
  store i64 %1, ptr %exec_path, align 8, !dbg !251
  %profile1 = load i64, ptr %profile, align 8, !dbg !251, !tbaa !11
  %s.ptr = inttoptr i64 %profile1 to ptr, !dbg !251
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !251
  %allowed_executables = load i64, ptr %field, align 8, !dbg !251
  %call = call i64 @List.len(i64 %allowed_executables), !dbg !251
  %eq = icmp eq i64 %call, 0, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %cond = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  ret i64 1, !dbg !258

else:                                             ; preds = %entry
  br label %merge, !dbg !258

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !259
  store i64 0, ptr %i, align 8, !dbg !259, !tbaa !11
    #dbg_declare(ptr %i, !256, !DIExpression(), !260)
  br label %while.cond, !dbg !261

while.cond:                                       ; preds = %merge19, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !261, !tbaa !11
  %profile3 = load i64, ptr %profile, align 8, !dbg !261, !tbaa !11
  %s.ptr4 = inttoptr i64 %profile3 to ptr, !dbg !261
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !261
  %allowed_executables6 = load i64, ptr %field5, align 8, !dbg !261
  %call7 = call i64 @List.len(i64 %allowed_executables6), !dbg !261
  %lt = icmp slt i64 %i2, %call7, !dbg !261
  %lt.i64 = zext i1 %lt to i64, !dbg !261
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !261
  br i1 %cond8, label %while.body, label %while.end, !dbg !261

while.body:                                       ; preds = %while.cond
  %profile9 = load i64, ptr %profile, align 8, !dbg !262, !tbaa !11
  %s.ptr10 = inttoptr i64 %profile9 to ptr, !dbg !262
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !262
  %allowed_executables12 = load i64, ptr %field11, align 8, !dbg !262
  %i13 = load i64, ptr %i, align 8, !dbg !262, !tbaa !11
  %call14 = call i64 @List.get(i64 %allowed_executables12, i64 %i13), !dbg !262
  %allowed = alloca i64, align 8, !dbg !262
  store i64 %call14, ptr %allowed, align 8, !dbg !262
    #dbg_declare(ptr %allowed, !257, !DIExpression(), !263)
  %exec_path15 = load i64, ptr %exec_path, align 8, !dbg !262, !tbaa !11
  %streq = call i64 @str_eq(i64 %call14, i64 %exec_path15), !dbg !262
  %cond16 = trunc i64 %streq to i1, !dbg !262
  br i1 %cond16, label %then17, label %else18, !dbg !262

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !264

then17:                                           ; preds = %while.body
  ret i64 1, !dbg !265

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !265

merge19:                                          ; preds = %else18
  %i20 = load i64, ptr %i, align 8, !dbg !266, !tbaa !11
  %add = add i64 %i20, 1, !dbg !266
  store i64 %add, ptr %i, align 8, !dbg !266, !tbaa !11
  br label %while.cond, !dbg !266
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/codegen/sandbox.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 9, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 10, type: !7)
!9 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 12, type: !7)
!10 = !DILocalVariable(name: "matched", scope: !2, file: !1, line: 13, type: !7)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 7, column: 40, scope: !2)
!16 = !DILocation(line: 8, column: 28, scope: !2)
!17 = !DILocation(line: 9, column: 5, scope: !2)
!18 = !DILocation(line: 9, scope: !2)
!19 = !DILocation(line: 10, column: 5, scope: !2)
!20 = !DILocation(line: 10, scope: !2)
!21 = !DILocation(line: 11, column: 5, scope: !2)
!22 = !DILocation(line: 12, column: 9, scope: !2)
!23 = !DILocation(line: 12, scope: !2)
!24 = !DILocation(line: 13, column: 9, scope: !2)
!25 = !DILocation(line: 13, scope: !2)
!26 = !DILocation(line: 14, column: 9, scope: !2)
!27 = !DILocation(line: 24, column: 5, scope: !2)
!28 = !DILocation(line: 19, column: 15, scope: !2)
!29 = !DILocation(line: 16, column: 25, scope: !2)
!30 = !DILocation(line: 17, column: 19, scope: !2)
!31 = !DILocation(line: 21, column: 22, scope: !2)
!32 = !DILocation(line: 22, column: 11, scope: !2)
!33 = distinct !DISubprogram(name: "sandbox_escape_json", linkageName: "sandbox_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37}
!35 = !DILocalVariable(name: "out", scope: !33, file: !1, line: 27, type: !7)
!36 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 28, type: !7)
!37 = !DILocalVariable(name: "b", scope: !33, file: !1, line: 30, type: !7)
!38 = !DILocation(line: 27, column: 5, scope: !33)
!39 = !DILocation(line: 27, scope: !33)
!40 = !DILocation(line: 28, column: 5, scope: !33)
!41 = !DILocation(line: 28, scope: !33)
!42 = !DILocation(line: 29, column: 5, scope: !33)
!43 = !DILocation(line: 30, column: 9, scope: !33)
!44 = !DILocation(line: 30, scope: !33)
!45 = !DILocation(line: 39, column: 5, scope: !33)
!46 = !DILocation(line: 31, column: 26, scope: !33)
!47 = !DILocation(line: 36, column: 20, scope: !33)
!48 = !DILocation(line: 37, column: 11, scope: !33)
!49 = !DILocation(line: 32, column: 31, scope: !33)
!50 = !DILocation(line: 33, column: 31, scope: !33)
!51 = !DILocation(line: 34, column: 30, scope: !33)
!52 = !DILocation(line: 35, column: 31, scope: !33)
!53 = distinct !DISubprogram(name: "sandbox_create_config", linkageName: "sandbox_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 74, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "sandbox_default_config", linkageName: "sandbox_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 81, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "sandbox_strict_config", linkageName: "sandbox_strict_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 88, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "sandbox_create_profile", linkageName: "sandbox_create_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DILocalVariable(name: "paths", scope: !59, file: !1, line: 95, type: !7)
!62 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 96, type: !7)
!63 = !DILocalVariable(name: "syscalls", scope: !59, file: !1, line: 101, type: !7)
!64 = !DILocalVariable(name: "j", scope: !59, file: !1, line: 102, type: !7)
!65 = !DILocation(line: 95, column: 5, scope: !59)
!66 = !DILocation(line: 95, scope: !59)
!67 = !DILocation(line: 96, column: 5, scope: !59)
!68 = !DILocation(line: 96, scope: !59)
!69 = !DILocation(line: 97, column: 5, scope: !59)
!70 = !DILocation(line: 99, column: 11, scope: !59)
!71 = !DILocation(line: 101, column: 5, scope: !59)
!72 = !DILocation(line: 101, scope: !59)
!73 = !DILocation(line: 102, column: 5, scope: !59)
!74 = !DILocation(line: 102, scope: !59)
!75 = !DILocation(line: 103, column: 5, scope: !59)
!76 = !DILocation(line: 105, column: 11, scope: !59)
!77 = !DILocation(line: 107, column: 5, scope: !59)
!78 = distinct !DISubprogram(name: "sandbox_add_allowed_path", linkageName: "sandbox_add_allowed_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = distinct !DISubprogram(name: "sandbox_add_denied_syscall", linkageName: "sandbox_add_denied_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = distinct !DISubprogram(name: "sandbox_add_allowed_exec", linkageName: "sandbox_add_allowed_exec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = distinct !DISubprogram(name: "sandbox_create_policy", linkageName: "sandbox_create_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 127, column: 5, scope: !81)
!83 = distinct !DISubprogram(name: "sandbox_add_profile", linkageName: "sandbox_add_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = distinct !DISubprogram(name: "sandbox_profile_name", linkageName: "sandbox_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 138, column: 19, scope: !84)
!86 = !DILocation(line: 139, column: 19, scope: !84)
!87 = !DILocation(line: 140, column: 19, scope: !84)
!88 = !DILocation(line: 141, column: 19, scope: !84)
!89 = !DILocation(line: 142, column: 19, scope: !84)
!90 = !DILocation(line: 143, column: 5, scope: !84)
!91 = distinct !DISubprogram(name: "sandbox_result_ok", linkageName: "sandbox_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 147, column: 32, scope: !91)
!93 = !DILocation(line: 148, column: 27, scope: !91)
!94 = !DILocation(line: 149, column: 24, scope: !91)
!95 = !DILocation(line: 150, column: 5, scope: !91)
!96 = distinct !DISubprogram(name: "sandbox_validate_config", linkageName: "sandbox_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 155, column: 9, scope: !96)
!98 = !DILocation(line: 158, column: 9, scope: !96)
!99 = !DILocation(line: 161, column: 9, scope: !96)
!100 = !DILocation(line: 164, column: 9, scope: !96)
!101 = !DILocation(line: 167, column: 9, scope: !96)
!102 = !DILocation(line: 170, column: 9, scope: !96)
!103 = !DILocation(line: 172, column: 5, scope: !96)
!104 = distinct !DISubprogram(name: "sandbox_validate_policy", linkageName: "sandbox_validate_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108}
!106 = !DILocalVariable(name: "i", scope: !104, file: !1, line: 184, type: !7)
!107 = !DILocalVariable(name: "p", scope: !104, file: !1, line: 186, type: !7)
!108 = !DILocalVariable(name: "v", scope: !104, file: !1, line: 187, type: !7)
!109 = !DILocation(line: 176, column: 9, scope: !104)
!110 = !DILocation(line: 179, column: 9, scope: !104)
!111 = !DILocation(line: 182, column: 9, scope: !104)
!112 = !DILocation(line: 184, column: 5, scope: !104)
!113 = !DILocation(line: 184, scope: !104)
!114 = !DILocation(line: 185, column: 5, scope: !104)
!115 = !DILocation(line: 186, column: 9, scope: !104)
!116 = !DILocation(line: 186, scope: !104)
!117 = !DILocation(line: 187, column: 9, scope: !104)
!118 = !DILocation(line: 187, scope: !104)
!119 = !DILocation(line: 193, column: 5, scope: !104)
!120 = !DILocation(line: 189, column: 13, scope: !104)
!121 = !DILocation(line: 191, column: 11, scope: !104)
!122 = distinct !DISubprogram(name: "sandbox_format_config_text", linkageName: "sandbox_format_config_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128}
!124 = !DILocalVariable(name: "out", scope: !122, file: !1, line: 197, type: !7)
!125 = !DILocalVariable(name: "i", scope: !122, file: !1, line: 203, type: !7)
!126 = !DILocalVariable(name: "p", scope: !122, file: !1, line: 205, type: !7)
!127 = !DILocalVariable(name: "j", scope: !122, file: !1, line: 210, type: !7)
!128 = !DILocalVariable(name: "sc", scope: !122, file: !1, line: 212, type: !7)
!129 = !DILocation(line: 197, column: 5, scope: !122)
!130 = !DILocation(line: 197, scope: !122)
!131 = !DILocation(line: 198, column: 9, scope: !122)
!132 = !DILocation(line: 199, column: 9, scope: !122)
!133 = !DILocation(line: 200, column: 9, scope: !122)
!134 = !DILocation(line: 201, column: 9, scope: !122)
!135 = !DILocation(line: 202, column: 9, scope: !122)
!136 = !DILocation(line: 203, column: 5, scope: !122)
!137 = !DILocation(line: 203, scope: !122)
!138 = !DILocation(line: 204, column: 5, scope: !122)
!139 = !DILocation(line: 205, column: 9, scope: !122)
!140 = !DILocation(line: 205, scope: !122)
!141 = !DILocation(line: 206, column: 13, scope: !122)
!142 = !DILocation(line: 207, column: 11, scope: !122)
!143 = !DILocation(line: 209, column: 9, scope: !122)
!144 = !DILocation(line: 210, column: 5, scope: !122)
!145 = !DILocation(line: 210, scope: !122)
!146 = !DILocation(line: 211, column: 5, scope: !122)
!147 = !DILocation(line: 212, column: 9, scope: !122)
!148 = !DILocation(line: 212, scope: !122)
!149 = !DILocation(line: 213, column: 13, scope: !122)
!150 = !DILocation(line: 214, column: 11, scope: !122)
!151 = !DILocation(line: 216, column: 5, scope: !122)
!152 = distinct !DISubprogram(name: "sandbox_format_config_json", linkageName: "sandbox_format_config_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155, !156, !157, !158, !159, !160, !161, !162, !163}
!154 = !DILocalVariable(name: "lb", scope: !152, file: !1, line: 219, type: !7)
!155 = !DILocalVariable(name: "rb", scope: !152, file: !1, line: 220, type: !7)
!156 = !DILocalVariable(name: "q", scope: !152, file: !1, line: 221, type: !7)
!157 = !DILocalVariable(name: "out", scope: !152, file: !1, line: 224, type: !7)
!158 = !DILocalVariable(name: "i", scope: !152, file: !1, line: 226, type: !7)
!159 = !DILocalVariable(name: "p", scope: !152, file: !1, line: 228, type: !7)
!160 = !DILocalVariable(name: "esc", scope: !152, file: !1, line: 229, type: !7)
!161 = !DILocalVariable(name: "j", scope: !152, file: !1, line: 235, type: !7)
!162 = !DILocalVariable(name: "sc", scope: !152, file: !1, line: 237, type: !7)
!163 = !DILocalVariable(name: "esc", scope: !152, file: !1, line: 238, type: !7)
!164 = !DILocation(line: 219, column: 5, scope: !152)
!165 = !DILocation(line: 219, scope: !152)
!166 = !DILocation(line: 220, column: 5, scope: !152)
!167 = !DILocation(line: 220, scope: !152)
!168 = !DILocation(line: 221, column: 5, scope: !152)
!169 = !DILocation(line: 221, scope: !152)
!170 = !DILocation(line: 224, column: 5, scope: !152)
!171 = !DILocation(line: 224, scope: !152)
!172 = !DILocation(line: 225, column: 9, scope: !152)
!173 = !DILocation(line: 226, column: 5, scope: !152)
!174 = !DILocation(line: 226, scope: !152)
!175 = !DILocation(line: 227, column: 5, scope: !152)
!176 = !DILocation(line: 228, column: 9, scope: !152)
!177 = !DILocation(line: 228, scope: !152)
!178 = !DILocation(line: 229, column: 9, scope: !152)
!179 = !DILocation(line: 229, scope: !152)
!180 = !DILocation(line: 234, column: 9, scope: !152)
!181 = !DILocation(line: 235, column: 5, scope: !152)
!182 = !DILocation(line: 235, scope: !152)
!183 = !DILocation(line: 236, column: 5, scope: !152)
!184 = !DILocation(line: 230, column: 24, scope: !152)
!185 = !DILocation(line: 231, column: 13, scope: !152)
!186 = !DILocation(line: 232, column: 11, scope: !152)
!187 = !DILocation(line: 237, column: 9, scope: !152)
!188 = !DILocation(line: 237, scope: !152)
!189 = !DILocation(line: 238, column: 9, scope: !152)
!190 = !DILocation(line: 238, scope: !152)
!191 = !DILocation(line: 243, column: 9, scope: !152)
!192 = !DILocation(line: 244, column: 5, scope: !152)
!193 = !DILocation(line: 239, column: 24, scope: !152)
!194 = !DILocation(line: 240, column: 13, scope: !152)
!195 = !DILocation(line: 241, column: 11, scope: !152)
!196 = distinct !DISubprogram(name: "sandbox_format_result_text", linkageName: "sandbox_format_result_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198}
!198 = !DILocalVariable(name: "out", scope: !196, file: !1, line: 248, type: !7)
!199 = !DILocation(line: 248, column: 5, scope: !196)
!200 = !DILocation(line: 248, scope: !196)
!201 = !DILocation(line: 249, column: 9, scope: !196)
!202 = !DILocation(line: 250, column: 9, scope: !196)
!203 = !DILocation(line: 251, column: 9, scope: !196)
!204 = !DILocation(line: 253, column: 13, scope: !196)
!205 = !DILocation(line: 256, column: 13, scope: !196)
!206 = !DILocation(line: 259, column: 13, scope: !196)
!207 = !DILocation(line: 261, column: 5, scope: !196)
!208 = distinct !DISubprogram(name: "sandbox_create_result", linkageName: "sandbox_create_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 264, column: 5, scope: !208)
!210 = distinct !DISubprogram(name: "sandbox_create_timeout_result", linkageName: "sandbox_create_timeout_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = !DILocation(line: 270, column: 5, scope: !210)
!212 = distinct !DISubprogram(name: "sandbox_create_error_result", linkageName: "sandbox_create_error_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = !DILocation(line: 276, column: 5, scope: !212)
!214 = distinct !DISubprogram(name: "sandbox_policy_profile_count", linkageName: "sandbox_policy_profile_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!215 = !DILocation(line: 283, column: 5, scope: !214)
!216 = distinct !DISubprogram(name: "sandbox_has_profile_named", linkageName: "sandbox_has_profile_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "i", scope: !216, file: !1, line: 286, type: !7)
!219 = !DILocalVariable(name: "p", scope: !216, file: !1, line: 288, type: !7)
!220 = !DILocation(line: 286, column: 5, scope: !216)
!221 = !DILocation(line: 286, scope: !216)
!222 = !DILocation(line: 287, column: 5, scope: !216)
!223 = !DILocation(line: 288, column: 9, scope: !216)
!224 = !DILocation(line: 288, scope: !216)
!225 = !DILocation(line: 292, column: 5, scope: !216)
!226 = !DILocation(line: 289, column: 29, scope: !216)
!227 = !DILocation(line: 290, column: 11, scope: !216)
!228 = distinct !DISubprogram(name: "sandbox_config_allows_path", linkageName: "sandbox_config_allows_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231}
!230 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 296, type: !7)
!231 = !DILocalVariable(name: "allowed", scope: !228, file: !1, line: 298, type: !7)
!232 = !DILocation(line: 295, column: 42, scope: !228)
!233 = !DILocation(line: 296, column: 5, scope: !228)
!234 = !DILocation(line: 296, scope: !228)
!235 = !DILocation(line: 297, column: 5, scope: !228)
!236 = !DILocation(line: 298, column: 9, scope: !228)
!237 = !DILocation(line: 298, scope: !228)
!238 = !DILocation(line: 308, column: 5, scope: !228)
!239 = !DILocation(line: 299, column: 30, scope: !228)
!240 = !DILocation(line: 303, column: 48, scope: !228)
!241 = !DILocation(line: 306, column: 11, scope: !228)
!242 = distinct !DISubprogram(name: "sandbox_config_denies_syscall", linkageName: "sandbox_config_denies_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244, !245}
!244 = !DILocalVariable(name: "i", scope: !242, file: !1, line: 311, type: !7)
!245 = !DILocalVariable(name: "denied", scope: !242, file: !1, line: 313, type: !7)
!246 = !DILocation(line: 311, column: 5, scope: !242)
!247 = !DILocation(line: 311, scope: !242)
!248 = !DILocation(line: 312, column: 5, scope: !242)
!249 = !DILocation(line: 313, column: 9, scope: !242)
!250 = !DILocation(line: 313, scope: !242)
!251 = !DILocation(line: 317, column: 5, scope: !242)
!252 = !DILocation(line: 314, column: 32, scope: !242)
!253 = !DILocation(line: 315, column: 11, scope: !242)
!254 = distinct !DISubprogram(name: "sandbox_profile_allows_exec", linkageName: "sandbox_profile_allows_exec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256, !257}
!256 = !DILocalVariable(name: "i", scope: !254, file: !1, line: 321, type: !7)
!257 = !DILocalVariable(name: "allowed", scope: !254, file: !1, line: 323, type: !7)
!258 = !DILocation(line: 320, column: 49, scope: !254)
!259 = !DILocation(line: 321, column: 5, scope: !254)
!260 = !DILocation(line: 321, scope: !254)
!261 = !DILocation(line: 322, column: 5, scope: !254)
!262 = !DILocation(line: 323, column: 9, scope: !254)
!263 = !DILocation(line: 323, scope: !254)
!264 = !DILocation(line: 327, column: 5, scope: !254)
!265 = !DILocation(line: 324, column: 35, scope: !254)
!266 = !DILocation(line: 325, column: 11, scope: !254)

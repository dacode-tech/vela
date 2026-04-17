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
@.vstr.6 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"minimal\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"standard\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strict\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"custom\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.14 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"max_cpu_secs must be positive\00" }>
@.vstr.15 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"max_memory_mb must be positive\00" }>
@.vstr.16 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"max_fds must be positive\00" }>
@.vstr.17 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"timeout_ms must be positive\00" }>
@.vstr.18 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"max_cpu_secs exceeds 3600s limit\00" }>
@.vstr.19 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"max_memory_mb exceeds 4096MB limit\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"policy must have at least one profile\00" }>
@.vstr.22 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"default_profile_idx must be non-negative\00" }>
@.vstr.23 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"default_profile_idx out of range\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"profile \00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"p.name}\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"SandboxConfig:\00" }>
@.vstr.29 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"\0A  max_cpu_secs: \00" }>
@.vstr.30 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"\0A  max_memory_mb: \00" }>
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  max_fds: \00" }>
@.vstr.32 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"\0A  timeout_ms: \00" }>
@.vstr.33 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"\0A  allowed_paths: \00" }>
@.vstr.34 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"config.allowed_paths.len()}\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0A    - \00" }>
@.vstr.36 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"\0A  denied_syscalls: \00" }>
@.vstr.37 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"config.denied_syscalls.len()}\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0A    - \00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.42 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"max_cpu_secs\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.45 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"max_memory_mb\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"max_fds\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"timeout_ms\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.54 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"allowed_paths\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"], \00" }>
@.vstr.58 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"denied_syscalls\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.62 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"SandboxResult:\00" }>
@.vstr.63 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A  exit_code: \00" }>
@.vstr.64 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A  timed_out: \00" }>
@.vstr.65 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A  killed: \00" }>
@.vstr.66 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\0A  error: \00" }>
@.vstr.67 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  stdout: (\00" }>
@.vstr.68 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"result.stdout_output.len()}\00" }>
@.vstr.69 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.70 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A  stderr: (\00" }>
@.vstr.71 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"result.stderr_output.len()}\00" }>
@.vstr.72 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.73 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"process timed out\00" }>
@.vstr.76 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

define internal i1 @str_has(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %haystack2 = load ptr, ptr %haystack, align 8
  %v.i643 = ptrtoint ptr %haystack2 to i64
  %call4 = call i64 @len(i64 %v.i643)
  %gt = icmp sgt i64 %call, %call4
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %needle5 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !11
  %call7 = call i64 @len(i64 %v.i646), !dbg !11
  %eq = icmp eq i64 %call7, 0, !dbg !11
  %eq.i64 = zext i1 %eq to i64, !dbg !11
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !11
  br i1 %cond8, label %then9, label %else10, !dbg !11

then9:                                            ; preds = %merge
  ret i1 true, !dbg !12

else10:                                           ; preds = %merge
  br label %merge11, !dbg !12

merge11:                                          ; preds = %else10
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !6, !DIExpression(), !14)
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !15
  %call14 = call i64 @len(i64 %v.i6413), !dbg !15
  %needle15 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !15
  %call17 = call i64 @len(i64 %v.i6416), !dbg !15
  %sub = sub i64 %call14, %call17, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !8, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge52, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !17
  %lt = icmp slt i64 %i18, %add, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond19, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !18
  store i64 0, ptr %j, align 8, !dbg !18
    #dbg_declare(ptr %j, !9, !DIExpression(), !19)
  %matched = alloca i64, align 8, !dbg !20
  store i64 1, ptr %matched, align 8, !dbg !20
    #dbg_declare(ptr %matched, !10, !DIExpression(), !21)
  br label %while.cond20, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !23

while.cond20:                                     ; preds = %merge42, %while.body
  %j23 = load i64, ptr %j, align 8, !dbg !22
  %needle24 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6425 = ptrtoint ptr %needle24 to i64, !dbg !22
  %call26 = call i64 @len(i64 %v.i6425), !dbg !22
  %lt27 = icmp slt i64 %j23, %call26, !dbg !22
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !22
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !22
  br i1 %cond29, label %while.body21, label %while.end22, !dbg !22

while.body21:                                     ; preds = %while.cond20
  %haystack30 = load ptr, ptr %haystack, align 8, !dbg !22
  %v.i6431 = ptrtoint ptr %haystack30 to i64, !dbg !22
  %i32 = load i64, ptr %i, align 8, !dbg !22
  %j33 = load i64, ptr %j, align 8, !dbg !22
  %add34 = add i64 %i32, %j33, !dbg !22
  %chr = call i64 @byte_at(i64 %v.i6431, i64 %add34), !dbg !22
  %needle35 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6436 = ptrtoint ptr %needle35 to i64, !dbg !22
  %j37 = load i64, ptr %j, align 8, !dbg !22
  %chr38 = call i64 @byte_at(i64 %v.i6436, i64 %j37), !dbg !22
  %ne = icmp ne i64 %chr, %chr38, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond39 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond39, label %then40, label %else41, !dbg !22

while.end22:                                      ; preds = %while.cond20
  %matched48 = load i64, ptr %matched, align 8, !dbg !24
  %cond49 = trunc i64 %matched48 to i1, !dbg !24
  br i1 %cond49, label %then50, label %else51, !dbg !24

then40:                                           ; preds = %while.body21
  store i64 0, ptr %matched, align 8, !dbg !25
  %needle43 = load ptr, ptr %needle, align 8, !dbg !26
  %v.i6444 = ptrtoint ptr %needle43 to i64, !dbg !26
  %call45 = call i64 @len(i64 %v.i6444), !dbg !26
  store i64 %call45, ptr %j, align 8, !dbg !26
  br label %merge42, !dbg !26

else41:                                           ; preds = %while.body21
  br label %merge42, !dbg !26

merge42:                                          ; preds = %else41, %then40
  %ifval = phi i64 [ %call45, %then40 ], [ 0, %else41 ], !dbg !26
  %j46 = load i64, ptr %j, align 8, !dbg !24
  %add47 = add i64 %j46, 1, !dbg !24
  store i64 %add47, ptr %j, align 8, !dbg !24
  br label %while.cond20, !dbg !24

then50:                                           ; preds = %while.end22
  ret i1 true, !dbg !27

else51:                                           ; preds = %while.end22
  br label %merge52, !dbg !27

merge52:                                          ; preds = %else51
  %i53 = load i64, ptr %i, align 8, !dbg !28
  %add54 = add i64 %i53, 1, !dbg !28
  store i64 %add54, ptr %i, align 8, !dbg !28
  br label %while.cond, !dbg !28
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @sandbox_escape_json(ptr %0) !dbg !29 {
entry:
  %s = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %s, align 8, !dbg !23
  %out = alloca ptr, align 8, !dbg !34
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !34
    #dbg_declare(ptr %out, !31, !DIExpression(), !35)
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
    #dbg_declare(ptr %i, !32, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !38
  %s2 = load ptr, ptr %s, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !38
  %call = call i64 @len(i64 %v.i64), !dbg !38
  %lt = icmp slt i64 %i1, %call, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !39
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !39
  %i5 = load i64, ptr %i, align 8, !dbg !39
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !39
  %b = alloca i64, align 8, !dbg !39
  store i64 %chr, ptr %b, align 8, !dbg !39
    #dbg_declare(ptr %b, !33, !DIExpression(), !40)
  %eq = icmp eq i64 %chr, 92, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond6, label %then, label %else, !dbg !39

while.end:                                        ; preds = %while.cond
  %out54 = load ptr, ptr %out, align 8, !dbg !41
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !41
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !42
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  store i64 %concat.i64, ptr %out, align 8, !dbg !42
  br label %merge, !dbg !42

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !42
  %eq.i649 = zext i1 %eq8 to i64, !dbg !42
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !42
  br i1 %cond10, label %then11, label %else12, !dbg !42

merge:                                            ; preds = %merge13, %then
  %ifval52 = phi i64 [ %concat.i64, %then ], [ %ifval51, %merge13 ], !dbg !43
  %i53 = load i64, ptr %i, align 8, !dbg !44
  %add = add i64 %i53, 1, !dbg !44
  store i64 %add, ptr %i, align 8, !dbg !44
  br label %while.cond, !dbg !44

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !45
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !45
  store i64 %concat.i6416, ptr %out, align 8, !dbg !45
  br label %merge13, !dbg !45

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 13, !dbg !45
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !45
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !45
  br i1 %cond19, label %then20, label %else21, !dbg !45

merge13:                                          ; preds = %merge22, %then11
  %ifval51 = phi i64 [ %concat.i6416, %then11 ], [ %ifval50, %merge22 ], !dbg !43
  br label %merge, !dbg !43

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !46
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !46
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !46
  store i64 %concat.i6425, ptr %out, align 8, !dbg !46
  br label %merge22, !dbg !46

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 9, !dbg !46
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !46
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !46
  br i1 %cond28, label %then29, label %else30, !dbg !46

merge22:                                          ; preds = %merge31, %then20
  %ifval50 = phi i64 [ %concat.i6425, %then20 ], [ %ifval49, %merge31 ], !dbg !43
  br label %merge13, !dbg !43

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !47
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !47
  store i64 %concat.i6434, ptr %out, align 8, !dbg !47
  br label %merge31, !dbg !47

else30:                                           ; preds = %else21
  %eq35 = icmp eq i64 %chr, 34, !dbg !47
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !47
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !47
  br i1 %cond37, label %then38, label %else39, !dbg !47

merge31:                                          ; preds = %merge40, %then29
  %ifval49 = phi i64 [ %concat.i6434, %then29 ], [ %ifval, %merge40 ], !dbg !43
  br label %merge22, !dbg !43

then38:                                           ; preds = %else30
  %out41 = load ptr, ptr %out, align 8, !dbg !48
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !48
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !48
  store i64 %concat.i6445, ptr %out, align 8, !dbg !48
  br label %merge40, !dbg !48

else39:                                           ; preds = %else30
  %out46 = load ptr, ptr %out, align 8, !dbg !43
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !43
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !43
  store i64 %concat.i6448, ptr %out, align 8, !dbg !43
  br label %merge40, !dbg !43

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %concat.i6445, %then38 ], [ %concat.i6448, %else39 ], !dbg !43
  br label %merge31, !dbg !43
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @SandboxConfig.__field_get_max_cpu_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %max_cpu_secs = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %max_cpu_secs, !dbg !41
}

define i64 @SandboxConfig.__field_set_max_cpu_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxConfig.__field_get_max_memory_mb(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %max_memory_mb = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %max_memory_mb, !dbg !41
}

define i64 @SandboxConfig.__field_set_max_memory_mb(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxConfig.__field_get_max_fds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %max_fds = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %max_fds, !dbg !41
}

define i64 @SandboxConfig.__field_set_max_fds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxConfig.__field_get_allowed_paths(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  %allowed_paths = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %allowed_paths, !dbg !41
}

define i64 @SandboxConfig.__field_set_allowed_paths(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxConfig.__field_get_denied_syscalls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  %denied_syscalls = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %denied_syscalls, !dbg !41
}

define i64 @SandboxConfig.__field_set_denied_syscalls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %timeout_ms, !dbg !41
}

define i64 @SandboxConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_exit_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %exit_code = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %exit_code, !dbg !41
}

define i64 @SandboxResult.__field_set_exit_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_stdout_output(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %stdout_output = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %stdout_output, !dbg !41
}

define i64 @SandboxResult.__field_set_stdout_output(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_stderr_output(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %stderr_output = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %stderr_output, !dbg !41
}

define i64 @SandboxResult.__field_set_stderr_output(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_timed_out(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  %timed_out = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %timed_out, !dbg !41
}

define i64 @SandboxResult.__field_set_timed_out(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_killed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  %killed = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %killed, !dbg !41
}

define i64 @SandboxResult.__field_set_killed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxResult.__field_get_error_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  %error_message = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %error_message, !dbg !41
}

define i64 @SandboxResult.__field_set_error_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxProfile.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %name = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %name, !dbg !41
}

define i64 @SandboxProfile.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxProfile.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %config = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %config, !dbg !41
}

define i64 @SandboxProfile.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxProfile.__field_get_allowed_executables(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %allowed_executables = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %allowed_executables, !dbg !41
}

define i64 @SandboxProfile.__field_set_allowed_executables(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxPolicy.__field_get_profiles(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %profiles = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %profiles, !dbg !41
}

define i64 @SandboxPolicy.__field_set_profiles(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxPolicy.__field_get_default_profile_idx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %default_profile_idx = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %default_profile_idx, !dbg !41
}

define i64 @SandboxPolicy.__field_set_default_profile_idx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxPolicy.__field_get_audit_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %audit_mode = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %audit_mode, !dbg !41
}

define i64 @SandboxPolicy.__field_set_audit_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxValidation.__field_get_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %valid = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %valid, !dbg !41
}

define i64 @SandboxValidation.__field_set_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @SandboxValidation.__field_get_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %error = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %error, !dbg !41
}

define i64 @SandboxValidation.__field_set_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define ptr @sandbox_create_config(i64 %0, i64 %1) !dbg !49 {
entry:
  %max_cpu = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %max_cpu, align 8, !dbg !41
  %max_mem = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %max_mem, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %max_cpu1 = load i64, ptr %max_cpu, align 8, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %max_cpu1, ptr %field, align 8, !dbg !50
  %max_mem2 = load i64, ptr %max_mem, align 8, !dbg !50
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %max_mem2, ptr %field3, align 8, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 64, ptr %field4, align 8, !dbg !50
  %call = call i64 @List.new(), !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 %call, ptr %field5, align 8, !dbg !50
  %call6 = call i64 @List.new(), !dbg !50
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !50
  store i64 %call6, ptr %field7, align 8, !dbg !50
  %max_cpu8 = load i64, ptr %max_cpu, align 8, !dbg !50
  %mul = mul i64 %max_cpu8, 1000, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !50
  store i64 %mul, ptr %field9, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @sandbox_default_config() !dbg !51 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 60, ptr %field, align 8, !dbg !52
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 256, ptr %field1, align 8, !dbg !52
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 64, ptr %field2, align 8, !dbg !52
  %call = call i64 @List.new(), !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %call, ptr %field3, align 8, !dbg !52
  %call4 = call i64 @List.new(), !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 %call4, ptr %field5, align 8, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !52
  store i64 60000, ptr %field6, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

define ptr @sandbox_strict_config() !dbg !53 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 10, ptr %field, align 8, !dbg !54
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 64, ptr %field1, align 8, !dbg !54
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 16, ptr %field2, align 8, !dbg !54
  %call = call i64 @List.new(), !dbg !54
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 %call, ptr %field3, align 8, !dbg !54
  %call4 = call i64 @List.new(), !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 %call4, ptr %field5, align 8, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !54
  store i64 10000, ptr %field6, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54
}

define ptr @sandbox_create_profile(ptr %0, ptr %1) !dbg !55 {
entry:
  %name = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %name, align 8, !dbg !54
  %config = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %config, align 8, !dbg !54
  %paths = alloca i64, align 8, !dbg !61
  %call = call i64 @List.new(), !dbg !61
  store i64 %call, ptr %paths, align 8, !dbg !61
    #dbg_declare(ptr %paths, !57, !DIExpression(), !62)
  %i = alloca i64, align 8, !dbg !63
  store i64 0, ptr %i, align 8, !dbg !63
    #dbg_declare(ptr %i, !58, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !65
  %config2 = load ptr, ptr %config, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !65
  %allowed_paths = load i64, ptr %field, align 8, !dbg !65
  %call3 = call i64 @List.len(i64 %allowed_paths), !dbg !65
  %lt = icmp slt i64 %i1, %call3, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %paths4 = load i64, ptr %paths, align 8, !dbg !65
  %config5 = load ptr, ptr %config, align 8, !dbg !65
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !65
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !65
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !65
  %allowed_paths9 = load i64, ptr %field8, align 8, !dbg !65
  %i10 = load i64, ptr %i, align 8, !dbg !65
  %idx = call i64 @List.__index(i64 %allowed_paths9, i64 %i10), !dbg !65
  %call11 = call i64 @List.push(i64 %paths4, i64 %idx), !dbg !65
  %i12 = load i64, ptr %i, align 8, !dbg !66
  %add = add i64 %i12, 1, !dbg !66
  store i64 %add, ptr %i, align 8, !dbg !66
  br label %while.cond, !dbg !66

while.end:                                        ; preds = %while.cond
  %syscalls = alloca i64, align 8, !dbg !67
  %call13 = call i64 @List.new(), !dbg !67
  store i64 %call13, ptr %syscalls, align 8, !dbg !67
    #dbg_declare(ptr %syscalls, !59, !DIExpression(), !68)
  %j = alloca i64, align 8, !dbg !69
  store i64 0, ptr %j, align 8, !dbg !69
    #dbg_declare(ptr %j, !60, !DIExpression(), !70)
  br label %while.cond14, !dbg !71

while.cond14:                                     ; preds = %while.body15, %while.end
  %j17 = load i64, ptr %j, align 8, !dbg !71
  %config18 = load ptr, ptr %config, align 8, !dbg !71
  %v.i6419 = ptrtoint ptr %config18 to i64, !dbg !71
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !71
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !71
  %denied_syscalls = load i64, ptr %field21, align 8, !dbg !71
  %call22 = call i64 @List.len(i64 %denied_syscalls), !dbg !71
  %lt23 = icmp slt i64 %j17, %call22, !dbg !71
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !71
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !71
  br i1 %cond25, label %while.body15, label %while.end16, !dbg !71

while.body15:                                     ; preds = %while.cond14
  %syscalls26 = load i64, ptr %syscalls, align 8, !dbg !71
  %config27 = load ptr, ptr %config, align 8, !dbg !71
  %v.i6428 = ptrtoint ptr %config27 to i64, !dbg !71
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !71
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !71
  %denied_syscalls31 = load i64, ptr %field30, align 8, !dbg !71
  %j32 = load i64, ptr %j, align 8, !dbg !71
  %idx33 = call i64 @List.__index(i64 %denied_syscalls31, i64 %j32), !dbg !71
  %call34 = call i64 @List.push(i64 %syscalls26, i64 %idx33), !dbg !71
  %j35 = load i64, ptr %j, align 8, !dbg !72
  %add36 = add i64 %j35, 1, !dbg !72
  store i64 %add36, ptr %j, align 8, !dbg !72
  br label %while.cond14, !dbg !72

while.end16:                                      ; preds = %while.cond14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %name37 = load ptr, ptr %name, align 8, !dbg !73
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !73
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %v.i6438, ptr %field39, align 8, !dbg !73
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %config41 = load ptr, ptr %config, align 8, !dbg !73
  %v.i6442 = ptrtoint ptr %config41 to i64, !dbg !73
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !73
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !73
  %max_cpu_secs = load i64, ptr %field44, align 8, !dbg !73
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !73
  store i64 %max_cpu_secs, ptr %field45, align 8, !dbg !73
  %config46 = load ptr, ptr %config, align 8, !dbg !73
  %v.i6447 = ptrtoint ptr %config46 to i64, !dbg !73
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !73
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !73
  %max_memory_mb = load i64, ptr %field49, align 8, !dbg !73
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !73
  store i64 %max_memory_mb, ptr %field50, align 8, !dbg !73
  %config51 = load ptr, ptr %config, align 8, !dbg !73
  %v.i6452 = ptrtoint ptr %config51 to i64, !dbg !73
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !73
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !73
  %max_fds = load i64, ptr %field54, align 8, !dbg !73
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !73
  store i64 %max_fds, ptr %field55, align 8, !dbg !73
  %paths56 = load i64, ptr %paths, align 8, !dbg !73
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 3, !dbg !73
  store i64 %paths56, ptr %field57, align 8, !dbg !73
  %syscalls58 = load i64, ptr %syscalls, align 8, !dbg !73
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 4, !dbg !73
  store i64 %syscalls58, ptr %field59, align 8, !dbg !73
  %config60 = load ptr, ptr %config, align 8, !dbg !73
  %v.i6461 = ptrtoint ptr %config60 to i64, !dbg !73
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !73
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 5, !dbg !73
  %timeout_ms = load i64, ptr %field63, align 8, !dbg !73
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 5, !dbg !73
  store i64 %timeout_ms, ptr %field64, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct40 to i64, !dbg !73
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %struct.i64, ptr %field65, align 8, !dbg !73
  %call66 = call i64 @List.new(), !dbg !73
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %call66, ptr %field67, align 8, !dbg !73
  %struct.i6468 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i6468 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define void @sandbox_add_allowed_path(ptr %0, ptr %1) !dbg !74 {
entry:
  %config = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %config, align 8, !dbg !73
  %path = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %path, align 8, !dbg !73
  %config1 = load ptr, ptr %config, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !73
  %allowed_paths = load i64, ptr %field, align 8, !dbg !73
  %path2 = load ptr, ptr %path, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !73
  %call = call i64 @List.push(i64 %allowed_paths, i64 %v.i643), !dbg !73
  ret void, !dbg !73
}

define void @sandbox_add_denied_syscall(ptr %0, ptr %1) !dbg !75 {
entry:
  %config = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %config, align 8, !dbg !73
  %syscall = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %syscall, align 8, !dbg !73
  %config1 = load ptr, ptr %config, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !73
  %denied_syscalls = load i64, ptr %field, align 8, !dbg !73
  %syscall2 = load ptr, ptr %syscall, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %syscall2 to i64, !dbg !73
  %call = call i64 @List.push(i64 %denied_syscalls, i64 %v.i643), !dbg !73
  ret void, !dbg !73
}

define void @sandbox_add_allowed_exec(ptr %0, ptr %1) !dbg !76 {
entry:
  %profile = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %profile, align 8, !dbg !73
  %exec_path = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %exec_path, align 8, !dbg !73
  %profile1 = load ptr, ptr %profile, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !73
  %allowed_executables = load i64, ptr %field, align 8, !dbg !73
  %exec_path2 = load ptr, ptr %exec_path, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %exec_path2 to i64, !dbg !73
  %call = call i64 @List.push(i64 %allowed_executables, i64 %v.i643), !dbg !73
  ret void, !dbg !73
}

define ptr @sandbox_create_policy() !dbg !77 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %call = call i64 @List.new(), !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !78
  store i64 %call, ptr %field, align 8, !dbg !78
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !78
  store i64 0, ptr %field1, align 8, !dbg !78
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !78
  store i64 0, ptr %field2, align 8, !dbg !78
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !78
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78
}

define void @sandbox_add_profile(ptr %0, ptr %1) !dbg !79 {
entry:
  %policy = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %policy, align 8, !dbg !78
  %profile = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %profile, align 8, !dbg !78
  %policy1 = load ptr, ptr %policy, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %policy1 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %profiles = load i64, ptr %field, align 8, !dbg !78
  %profile2 = load ptr, ptr %profile, align 8, !dbg !78
  %v.i643 = ptrtoint ptr %profile2 to i64, !dbg !78
  %call = call i64 @List.push(i64 %profiles, i64 %v.i643), !dbg !78
  ret void, !dbg !78
}

define ptr @sandbox_profile_name(i64 %0) !dbg !80 {
entry:
  %idx = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %idx, align 8, !dbg !78
  %idx1 = load i64, ptr %idx, align 8, !dbg !78
  %eq = icmp eq i64 %idx1, 0, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %idx2 = load i64, ptr %idx, align 8, !dbg !81
  %eq3 = icmp eq i64 %idx2, 1, !dbg !81
  %eq.i644 = zext i1 %eq3 to i64, !dbg !81
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !81
  br i1 %cond5, label %then6, label %else7, !dbg !81

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !82

else7:                                            ; preds = %merge
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  %idx9 = load i64, ptr %idx, align 8, !dbg !82
  %eq10 = icmp eq i64 %idx9, 2, !dbg !82
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !82
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !82
  br i1 %cond12, label %then13, label %else14, !dbg !82

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !83

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !83

merge15:                                          ; preds = %else14
  %idx16 = load i64, ptr %idx, align 8, !dbg !83
  %eq17 = icmp eq i64 %idx16, 3, !dbg !83
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !83
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !83
  br i1 %cond19, label %then20, label %else21, !dbg !83

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !84

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !84

merge22:                                          ; preds = %else21
  %idx23 = load i64, ptr %idx, align 8, !dbg !84
  %eq24 = icmp eq i64 %idx23, 4, !dbg !84
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !84
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !84
  br i1 %cond26, label %then27, label %else28, !dbg !84

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !85

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !85

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !86
}

define i1 @sandbox_result_ok(ptr %0) !dbg !87 {
entry:
  %result = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %result, align 8, !dbg !86
  %result1 = load ptr, ptr %result, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !86
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !86
  %exit_code = load i64, ptr %field, align 8, !dbg !86
  %ne = icmp ne i64 %exit_code, 0, !dbg !86
  %ne.i64 = zext i1 %ne to i64, !dbg !86
  %cond = trunc i64 %ne.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  ret i1 false, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !88
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !88
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !88
  %timed_out = load i64, ptr %field5, align 8, !dbg !88
  %cond6 = trunc i64 %timed_out to i1, !dbg !88
  br i1 %cond6, label %then7, label %else8, !dbg !88

then7:                                            ; preds = %merge
  ret i1 false, !dbg !89

else8:                                            ; preds = %merge
  br label %merge9, !dbg !89

merge9:                                           ; preds = %else8
  %result10 = load ptr, ptr %result, align 8, !dbg !89
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !89
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !89
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !89
  %killed = load i64, ptr %field13, align 8, !dbg !89
  %cond14 = trunc i64 %killed to i1, !dbg !89
  br i1 %cond14, label %then15, label %else16, !dbg !89

then15:                                           ; preds = %merge9
  ret i1 false, !dbg !90

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !90

merge17:                                          ; preds = %else16
  ret i1 true, !dbg !91
}

define ptr @sandbox_validate_config(ptr %0) !dbg !92 {
entry:
  %config = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %config, align 8, !dbg !91
  %config1 = load ptr, ptr %config, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !91
  %le = icmp sle i64 %max_cpu_secs, 0, !dbg !91
  %le.i64 = zext i1 %le to i64, !dbg !91
  %cond = trunc i64 %le.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 0, ptr %field2, align 8, !dbg !93
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !93
  ret ptr %ret.ptr, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %config4 = load ptr, ptr %config, align 8, !dbg !93
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !93
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !93
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !93
  %max_memory_mb = load i64, ptr %field7, align 8, !dbg !93
  %le8 = icmp sle i64 %max_memory_mb, 0, !dbg !93
  %le.i649 = zext i1 %le8 to i64, !dbg !93
  %cond10 = trunc i64 %le.i649 to i1, !dbg !93
  br i1 %cond10, label %then11, label %else12, !dbg !93

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !94
  store i64 0, ptr %field15, align 8, !dbg !94
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field16, align 8, !dbg !94
  %struct.i6417 = ptrtoint ptr %struct14 to i64, !dbg !94
  %ret.ptr18 = inttoptr i64 %struct.i6417 to ptr, !dbg !94
  ret ptr %ret.ptr18, !dbg !94

else12:                                           ; preds = %merge
  br label %merge13, !dbg !94

merge13:                                          ; preds = %else12
  %config19 = load ptr, ptr %config, align 8, !dbg !94
  %v.i6420 = ptrtoint ptr %config19 to i64, !dbg !94
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !94
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !94
  %max_fds = load i64, ptr %field22, align 8, !dbg !94
  %le23 = icmp sle i64 %max_fds, 0, !dbg !94
  %le.i6424 = zext i1 %le23 to i64, !dbg !94
  %cond25 = trunc i64 %le.i6424 to i1, !dbg !94
  br i1 %cond25, label %then26, label %else27, !dbg !94

then26:                                           ; preds = %merge13
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !95
  store i64 0, ptr %field30, align 8, !dbg !95
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field31, align 8, !dbg !95
  %struct.i6432 = ptrtoint ptr %struct29 to i64, !dbg !95
  %ret.ptr33 = inttoptr i64 %struct.i6432 to ptr, !dbg !95
  ret ptr %ret.ptr33, !dbg !95

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !95

merge28:                                          ; preds = %else27
  %config34 = load ptr, ptr %config, align 8, !dbg !95
  %v.i6435 = ptrtoint ptr %config34 to i64, !dbg !95
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !95
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 5, !dbg !95
  %timeout_ms = load i64, ptr %field37, align 8, !dbg !95
  %le38 = icmp sle i64 %timeout_ms, 0, !dbg !95
  %le.i6439 = zext i1 %le38 to i64, !dbg !95
  %cond40 = trunc i64 %le.i6439 to i1, !dbg !95
  br i1 %cond40, label %then41, label %else42, !dbg !95

then41:                                           ; preds = %merge28
  %struct44 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct44, i32 0, i32 0, !dbg !96
  store i64 0, ptr %field45, align 8, !dbg !96
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %struct44, i32 0, i32 1, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !96
  %struct.i6447 = ptrtoint ptr %struct44 to i64, !dbg !96
  %ret.ptr48 = inttoptr i64 %struct.i6447 to ptr, !dbg !96
  ret ptr %ret.ptr48, !dbg !96

else42:                                           ; preds = %merge28
  br label %merge43, !dbg !96

merge43:                                          ; preds = %else42
  %config49 = load ptr, ptr %config, align 8, !dbg !96
  %v.i6450 = ptrtoint ptr %config49 to i64, !dbg !96
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !96
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !96
  %max_cpu_secs53 = load i64, ptr %field52, align 8, !dbg !96
  %gt = icmp sgt i64 %max_cpu_secs53, 3600, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond54 = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond54, label %then55, label %else56, !dbg !96

then55:                                           ; preds = %merge43
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !97
  store i64 0, ptr %field59, align 8, !dbg !97
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field60, align 8, !dbg !97
  %struct.i6461 = ptrtoint ptr %struct58 to i64, !dbg !97
  %ret.ptr62 = inttoptr i64 %struct.i6461 to ptr, !dbg !97
  ret ptr %ret.ptr62, !dbg !97

else56:                                           ; preds = %merge43
  br label %merge57, !dbg !97

merge57:                                          ; preds = %else56
  %config63 = load ptr, ptr %config, align 8, !dbg !97
  %v.i6464 = ptrtoint ptr %config63 to i64, !dbg !97
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !97
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !97
  %max_memory_mb67 = load i64, ptr %field66, align 8, !dbg !97
  %gt68 = icmp sgt i64 %max_memory_mb67, 4096, !dbg !97
  %gt.i6469 = zext i1 %gt68 to i64, !dbg !97
  %cond70 = trunc i64 %gt.i6469 to i1, !dbg !97
  br i1 %cond70, label %then71, label %else72, !dbg !97

then71:                                           ; preds = %merge57
  %struct74 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %struct74, i32 0, i32 0, !dbg !98
  store i64 0, ptr %field75, align 8, !dbg !98
  %field76 = getelementptr inbounds nuw { i64, i64 }, ptr %struct74, i32 0, i32 1, !dbg !98
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field76, align 8, !dbg !98
  %struct.i6477 = ptrtoint ptr %struct74 to i64, !dbg !98
  %ret.ptr78 = inttoptr i64 %struct.i6477 to ptr, !dbg !98
  ret ptr %ret.ptr78, !dbg !98

else72:                                           ; preds = %merge57
  br label %merge73, !dbg !98

merge73:                                          ; preds = %else72
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !99
  store i64 1, ptr %field80, align 8, !dbg !99
  %field81 = getelementptr inbounds nuw { i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field81, align 8, !dbg !99
  %struct.i6482 = ptrtoint ptr %struct79 to i64, !dbg !99
  %ret.ptr83 = inttoptr i64 %struct.i6482 to ptr, !dbg !99
  ret ptr %ret.ptr83, !dbg !99
}

define ptr @sandbox_validate_policy(ptr %0) !dbg !100 {
entry:
  %policy = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %policy, align 8, !dbg !99
  %policy1 = load ptr, ptr %policy, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %policy1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %profiles = load i64, ptr %field, align 8, !dbg !99
  %call = call i64 @List.len(i64 %profiles), !dbg !99
  %eq = icmp eq i64 %call, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 0, ptr %field2, align 8, !dbg !105
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105

else:                                             ; preds = %entry
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  %policy4 = load ptr, ptr %policy, align 8, !dbg !105
  %v.i645 = ptrtoint ptr %policy4 to i64, !dbg !105
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !105
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !105
  %default_profile_idx = load i64, ptr %field7, align 8, !dbg !105
  %lt = icmp slt i64 %default_profile_idx, 0, !dbg !105
  %lt.i64 = zext i1 %lt to i64, !dbg !105
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !105
  br i1 %cond8, label %then9, label %else10, !dbg !105

then9:                                            ; preds = %merge
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !106
  store i64 0, ptr %field13, align 8, !dbg !106
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !106
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !106
  %struct.i6415 = ptrtoint ptr %struct12 to i64, !dbg !106
  %ret.ptr16 = inttoptr i64 %struct.i6415 to ptr, !dbg !106
  ret ptr %ret.ptr16, !dbg !106

else10:                                           ; preds = %merge
  br label %merge11, !dbg !106

merge11:                                          ; preds = %else10
  %policy17 = load ptr, ptr %policy, align 8, !dbg !106
  %v.i6418 = ptrtoint ptr %policy17 to i64, !dbg !106
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !106
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !106
  %default_profile_idx21 = load i64, ptr %field20, align 8, !dbg !106
  %policy22 = load ptr, ptr %policy, align 8, !dbg !106
  %v.i6423 = ptrtoint ptr %policy22 to i64, !dbg !106
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !106
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !106
  %profiles26 = load i64, ptr %field25, align 8, !dbg !106
  %call27 = call i64 @List.len(i64 %profiles26), !dbg !106
  %ge = icmp sge i64 %default_profile_idx21, %call27, !dbg !106
  %ge.i64 = zext i1 %ge to i64, !dbg !106
  %cond28 = trunc i64 %ge.i64 to i1, !dbg !106
  br i1 %cond28, label %then29, label %else30, !dbg !106

then29:                                           ; preds = %merge11
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !107
  store i64 0, ptr %field33, align 8, !dbg !107
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !107
  %struct.i6435 = ptrtoint ptr %struct32 to i64, !dbg !107
  %ret.ptr36 = inttoptr i64 %struct.i6435 to ptr, !dbg !107
  ret ptr %ret.ptr36, !dbg !107

else30:                                           ; preds = %merge11
  br label %merge31, !dbg !107

merge31:                                          ; preds = %else30
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108
    #dbg_declare(ptr %i, !102, !DIExpression(), !109)
  br label %while.cond, !dbg !110

while.cond:                                       ; preds = %merge60, %merge31
  %i37 = load i64, ptr %i, align 8, !dbg !110
  %policy38 = load ptr, ptr %policy, align 8, !dbg !110
  %v.i6439 = ptrtoint ptr %policy38 to i64, !dbg !110
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !110
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !110
  %profiles42 = load i64, ptr %field41, align 8, !dbg !110
  %call43 = call i64 @List.len(i64 %profiles42), !dbg !110
  %lt44 = icmp slt i64 %i37, %call43, !dbg !110
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !110
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !110
  br i1 %cond46, label %while.body, label %while.end, !dbg !110

while.body:                                       ; preds = %while.cond
  %policy47 = load ptr, ptr %policy, align 8, !dbg !111
  %v.i6448 = ptrtoint ptr %policy47 to i64, !dbg !111
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !111
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !111
  %profiles51 = load i64, ptr %field50, align 8, !dbg !111
  %i52 = load i64, ptr %i, align 8, !dbg !111
  %call53 = call i64 @List.get(i64 %profiles51, i64 %i52), !dbg !111
  %p = alloca i64, align 8, !dbg !111
  store i64 %call53, ptr %p, align 8, !dbg !111
    #dbg_declare(ptr %p, !103, !DIExpression(), !112)
  %f.ptr = inttoptr i64 %call53 to ptr, !dbg !113
  %fget = call i64 @SandboxProfile.__field_get_config(ptr %f.ptr), !dbg !113
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !113
  %call54 = call ptr @sandbox_validate_config(ptr %a.ptr), !dbg !113
  %r.nat = ptrtoint ptr %call54 to i64, !dbg !113
  %v = alloca i64, align 8, !dbg !113
  store i64 %r.nat, ptr %v, align 8, !dbg !113
    #dbg_declare(ptr %v, !104, !DIExpression(), !114)
  %s.ptr55 = inttoptr i64 %r.nat to ptr, !dbg !113
  %field56 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !113
  %valid = load i64, ptr %field56, align 8, !dbg !113
  %not.cmp = icmp eq i64 %valid, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond57 = trunc i64 %not to i1, !dbg !113
  br i1 %cond57, label %then58, label %else59, !dbg !113

while.end:                                        ; preds = %while.cond
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field73 = getelementptr inbounds nuw { i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !115
  store i64 1, ptr %field73, align 8, !dbg !115
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field74, align 8, !dbg !115
  %struct.i6475 = ptrtoint ptr %struct72 to i64, !dbg !115
  %ret.ptr76 = inttoptr i64 %struct.i6475 to ptr, !dbg !115
  ret ptr %ret.ptr76, !dbg !115

then58:                                           ; preds = %while.body
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !116
  store i64 0, ptr %field62, align 8, !dbg !116
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !116
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !116
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !116
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !116
  %field65 = call i64 @SandboxValidation.__field_get_error(i64 %r.nat), !dbg !116
  %istr = call ptr @__vela_i64_to_string(i64 %field65), !dbg !116
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !116
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 %istr.i64), !dbg !116
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !116
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !116
  store i64 %concat.i6467, ptr %field68, align 8, !dbg !116
  %struct.i6469 = ptrtoint ptr %struct61 to i64, !dbg !116
  %ret.ptr70 = inttoptr i64 %struct.i6469 to ptr, !dbg !116
  ret ptr %ret.ptr70, !dbg !116

else59:                                           ; preds = %while.body
  br label %merge60, !dbg !116

merge60:                                          ; preds = %else59
  %i71 = load i64, ptr %i, align 8, !dbg !117
  %add = add i64 %i71, 1, !dbg !117
  store i64 %add, ptr %i, align 8, !dbg !117
  br label %while.cond, !dbg !117
}

declare i64 @List.get(i64, i64)

declare ptr @__vela_i64_to_string(i64)

define ptr @sandbox_format_config_text(ptr %0) !dbg !118 {
entry:
  %config = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %config, align 8, !dbg !115
  %out = alloca ptr, align 8, !dbg !125
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !125
    #dbg_declare(ptr %out, !120, !DIExpression(), !126)
  %out1 = load ptr, ptr %out, align 8, !dbg !127
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !127
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !127
  %config2 = load ptr, ptr %config, align 8, !dbg !127
  %field = call i64 @SandboxConfig.__field_get_max_cpu_secs(ptr %config2), !dbg !127
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !127
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !127
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !127
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !127
  store i64 %concat.i644, ptr %out, align 8, !dbg !127
  %out5 = load ptr, ptr %out, align 8, !dbg !128
  %concat6 = call ptr @__vela_string_concat(ptr %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !128
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !128
  %config8 = load ptr, ptr %config, align 8, !dbg !128
  %field9 = call i64 @SandboxConfig.__field_get_max_memory_mb(ptr %config8), !dbg !128
  %istr10 = call ptr @__vela_i64_to_string(i64 %field9), !dbg !128
  %istr.i6411 = ptrtoint ptr %istr10 to i64, !dbg !128
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %istr.i6411), !dbg !128
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !128
  store i64 %concat.i6413, ptr %out, align 8, !dbg !128
  %out14 = load ptr, ptr %out, align 8, !dbg !129
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !129
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !129
  %config17 = load ptr, ptr %config, align 8, !dbg !129
  %field18 = call i64 @SandboxConfig.__field_get_max_fds(ptr %config17), !dbg !129
  %istr19 = call ptr @__vela_i64_to_string(i64 %field18), !dbg !129
  %istr.i6420 = ptrtoint ptr %istr19 to i64, !dbg !129
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %istr.i6420), !dbg !129
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !129
  store i64 %concat.i6422, ptr %out, align 8, !dbg !129
  %out23 = load ptr, ptr %out, align 8, !dbg !130
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !130
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !130
  %config26 = load ptr, ptr %config, align 8, !dbg !130
  %field27 = call i64 @SandboxConfig.__field_get_timeout_ms(ptr %config26), !dbg !130
  %istr28 = call ptr @__vela_i64_to_string(i64 %field27), !dbg !130
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !130
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %istr.i6429), !dbg !130
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !130
  store i64 %concat.i6431, ptr %out, align 8, !dbg !130
  %out32 = load ptr, ptr %out, align 8, !dbg !131
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !131
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !131
  store i64 %concat.i6436, ptr %out, align 8, !dbg !131
  %i = alloca i64, align 8, !dbg !132
  store i64 0, ptr %i, align 8, !dbg !132
    #dbg_declare(ptr %i, !121, !DIExpression(), !133)
  br label %while.cond, !dbg !134

while.cond:                                       ; preds = %while.body, %entry
  %i37 = load i64, ptr %i, align 8, !dbg !134
  %config38 = load ptr, ptr %config, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %config38 to i64, !dbg !134
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !134
  %allowed_paths = load i64, ptr %field39, align 8, !dbg !134
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !134
  %lt = icmp slt i64 %i37, %call, !dbg !134
  %lt.i64 = zext i1 %lt to i64, !dbg !134
  %cond = trunc i64 %lt.i64 to i1, !dbg !134
  br i1 %cond, label %while.body, label %while.end, !dbg !134

while.body:                                       ; preds = %while.cond
  %config40 = load ptr, ptr %config, align 8, !dbg !135
  %v.i6441 = ptrtoint ptr %config40 to i64, !dbg !135
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !135
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !135
  %allowed_paths44 = load i64, ptr %field43, align 8, !dbg !135
  %i45 = load i64, ptr %i, align 8, !dbg !135
  %call46 = call i64 @List.get(i64 %allowed_paths44, i64 %i45), !dbg !135
  %p = alloca i64, align 8, !dbg !135
  store i64 %call46, ptr %p, align 8, !dbg !135
    #dbg_declare(ptr %p, !122, !DIExpression(), !136)
  %out47 = load ptr, ptr %out, align 8, !dbg !137
  %concat48 = call ptr @__vela_string_concat(ptr %out47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !137
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !137
  %istr50 = call ptr @__vela_i64_to_string(i64 %call46), !dbg !137
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !137
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 %istr.i6451), !dbg !137
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !137
  store i64 %concat.i6453, ptr %out, align 8, !dbg !137
  %i54 = load i64, ptr %i, align 8, !dbg !138
  %add = add i64 %i54, 1, !dbg !138
  store i64 %add, ptr %i, align 8, !dbg !138
  br label %while.cond, !dbg !138

while.end:                                        ; preds = %while.cond
  %out55 = load ptr, ptr %out, align 8, !dbg !139
  %concat56 = call ptr @__vela_string_concat(ptr %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !139
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !139
  store i64 %concat.i6459, ptr %out, align 8, !dbg !139
  %j = alloca i64, align 8, !dbg !140
  store i64 0, ptr %j, align 8, !dbg !140
    #dbg_declare(ptr %j, !123, !DIExpression(), !141)
  br label %while.cond60, !dbg !142

while.cond60:                                     ; preds = %while.body61, %while.end
  %j63 = load i64, ptr %j, align 8, !dbg !142
  %config64 = load ptr, ptr %config, align 8, !dbg !142
  %v.i6465 = ptrtoint ptr %config64 to i64, !dbg !142
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !142
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 4, !dbg !142
  %denied_syscalls = load i64, ptr %field67, align 8, !dbg !142
  %call68 = call i64 @List.len(i64 %denied_syscalls), !dbg !142
  %lt69 = icmp slt i64 %j63, %call68, !dbg !142
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !142
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !142
  br i1 %cond71, label %while.body61, label %while.end62, !dbg !142

while.body61:                                     ; preds = %while.cond60
  %config72 = load ptr, ptr %config, align 8, !dbg !143
  %v.i6473 = ptrtoint ptr %config72 to i64, !dbg !143
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !143
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 4, !dbg !143
  %denied_syscalls76 = load i64, ptr %field75, align 8, !dbg !143
  %j77 = load i64, ptr %j, align 8, !dbg !143
  %call78 = call i64 @List.get(i64 %denied_syscalls76, i64 %j77), !dbg !143
  %sc = alloca i64, align 8, !dbg !143
  store i64 %call78, ptr %sc, align 8, !dbg !143
    #dbg_declare(ptr %sc, !124, !DIExpression(), !144)
  %out79 = load ptr, ptr %out, align 8, !dbg !145
  %concat80 = call ptr @__vela_string_concat(ptr %out79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !145
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !145
  %istr82 = call ptr @__vela_i64_to_string(i64 %call78), !dbg !145
  %istr.i6483 = ptrtoint ptr %istr82 to i64, !dbg !145
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 %istr.i6483), !dbg !145
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !145
  store i64 %concat.i6485, ptr %out, align 8, !dbg !145
  %j86 = load i64, ptr %j, align 8, !dbg !146
  %add87 = add i64 %j86, 1, !dbg !146
  store i64 %add87, ptr %j, align 8, !dbg !146
  br label %while.cond60, !dbg !146

while.end62:                                      ; preds = %while.cond60
  %out88 = load ptr, ptr %out, align 8, !dbg !147
  %v.i6489 = ptrtoint ptr %out88 to i64, !dbg !147
  %ret.ptr = inttoptr i64 %v.i6489 to ptr, !dbg !147
  ret ptr %ret.ptr, !dbg !147
}

define ptr @sandbox_format_config_json(ptr %0) !dbg !148 {
entry:
  %config = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %config, align 8, !dbg !147
  %lb = alloca i64, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !160
    #dbg_declare(ptr %lb, !150, !DIExpression(), !161)
  %rb = alloca i64, align 8, !dbg !162
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !162
    #dbg_declare(ptr %rb, !151, !DIExpression(), !163)
  %q = alloca i64, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !164
    #dbg_declare(ptr %q, !152, !DIExpression(), !165)
  %out = alloca ptr, align 8, !dbg !166
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !166
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !166
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !166
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !166
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !166
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !166
  %config7 = load ptr, ptr %config, align 8, !dbg !166
  %field = call i64 @SandboxConfig.__field_get_max_cpu_secs(ptr %config7), !dbg !166
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !166
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !166
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %istr.i64), !dbg !166
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !166
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !166
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !166
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !166
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !166
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !166
  %config20 = load ptr, ptr %config, align 8, !dbg !166
  %field21 = call i64 @SandboxConfig.__field_get_max_memory_mb(ptr %config20), !dbg !166
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !166
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !166
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !166
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !166
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !166
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !166
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !166
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !166
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !166
  %config36 = load ptr, ptr %config, align 8, !dbg !166
  %field37 = call i64 @SandboxConfig.__field_get_max_fds(ptr %config36), !dbg !166
  %istr38 = call ptr @__vela_i64_to_string(i64 %field37), !dbg !166
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !166
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i6439), !dbg !166
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !166
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !166
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !166
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !166
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !166
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !166
  %config52 = load ptr, ptr %config, align 8, !dbg !166
  %field53 = call i64 @SandboxConfig.__field_get_timeout_ms(ptr %config52), !dbg !166
  %istr54 = call ptr @__vela_i64_to_string(i64 %field53), !dbg !166
  %istr.i6455 = ptrtoint ptr %istr54 to i64, !dbg !166
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 %istr.i6455), !dbg !166
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !166
  store i64 %concat.i6457, ptr %out, align 8, !dbg !166
    #dbg_declare(ptr %out, !153, !DIExpression(), !167)
  %out58 = load ptr, ptr %out, align 8, !dbg !168
  %concat59 = call ptr @__vela_string_concat(ptr %out58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !168
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !168
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !168
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !168
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !168
  store i64 %concat.i6468, ptr %out, align 8, !dbg !168
  %i = alloca i64, align 8, !dbg !169
  store i64 0, ptr %i, align 8, !dbg !169
    #dbg_declare(ptr %i, !154, !DIExpression(), !170)
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %merge, %entry
  %i69 = load i64, ptr %i, align 8, !dbg !171
  %config70 = load ptr, ptr %config, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %config70 to i64, !dbg !171
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !171
  %allowed_paths = load i64, ptr %field71, align 8, !dbg !171
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !171
  %lt = icmp slt i64 %i69, %call, !dbg !171
  %lt.i64 = zext i1 %lt to i64, !dbg !171
  %cond = trunc i64 %lt.i64 to i1, !dbg !171
  br i1 %cond, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %config72 = load ptr, ptr %config, align 8, !dbg !172
  %v.i6473 = ptrtoint ptr %config72 to i64, !dbg !172
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !172
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !172
  %allowed_paths76 = load i64, ptr %field75, align 8, !dbg !172
  %i77 = load i64, ptr %i, align 8, !dbg !172
  %call78 = call i64 @List.get(i64 %allowed_paths76, i64 %i77), !dbg !172
  %p = alloca i64, align 8, !dbg !172
  store i64 %call78, ptr %p, align 8, !dbg !172
    #dbg_declare(ptr %p, !155, !DIExpression(), !173)
  %a.ptr = inttoptr i64 %call78 to ptr, !dbg !174
  %call79 = call ptr @sandbox_escape_json(ptr %a.ptr), !dbg !174
  %r.nat = ptrtoint ptr %call79 to i64, !dbg !174
  %esc = alloca i64, align 8, !dbg !174
  store i64 %r.nat, ptr %esc, align 8, !dbg !174
    #dbg_declare(ptr %esc, !156, !DIExpression(), !175)
  %i80 = load i64, ptr %i, align 8, !dbg !174
  %gt = icmp sgt i64 %i80, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond81 = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond81, label %then, label %else, !dbg !174

while.end:                                        ; preds = %while.cond
  %out93 = load ptr, ptr %out, align 8, !dbg !176
  %concat94 = call ptr @__vela_string_concat(ptr %out93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !176
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !176
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !176
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !176
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !176
  store i64 %concat.i64103, ptr %out, align 8, !dbg !176
  %j = alloca i64, align 8, !dbg !177
  store i64 0, ptr %j, align 8, !dbg !177
    #dbg_declare(ptr %j, !157, !DIExpression(), !178)
  br label %while.cond104, !dbg !179

then:                                             ; preds = %while.body
  %out82 = load ptr, ptr %out, align 8, !dbg !180
  %concat83 = call ptr @__vela_string_concat(ptr %out82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !180
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !180
  store i64 %concat.i6484, ptr %out, align 8, !dbg !180
  br label %merge, !dbg !180

else:                                             ; preds = %while.body
  br label %merge, !dbg !180

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6484, %then ], [ 0, %else ], !dbg !180
  %out85 = load ptr, ptr %out, align 8, !dbg !181
  %concat86 = call ptr @__vela_string_concat(ptr %out85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !181
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6487, i64 %r.nat), !dbg !181
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !181
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6489, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !181
  store i64 %concat.i6491, ptr %out, align 8, !dbg !181
  %i92 = load i64, ptr %i, align 8, !dbg !182
  %add = add i64 %i92, 1, !dbg !182
  store i64 %add, ptr %i, align 8, !dbg !182
  br label %while.cond, !dbg !182

while.cond104:                                    ; preds = %merge133, %while.end
  %j107 = load i64, ptr %j, align 8, !dbg !179
  %config108 = load ptr, ptr %config, align 8, !dbg !179
  %v.i64109 = ptrtoint ptr %config108 to i64, !dbg !179
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !179
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 4, !dbg !179
  %denied_syscalls = load i64, ptr %field111, align 8, !dbg !179
  %call112 = call i64 @List.len(i64 %denied_syscalls), !dbg !179
  %lt113 = icmp slt i64 %j107, %call112, !dbg !179
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !179
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !179
  br i1 %cond115, label %while.body105, label %while.end106, !dbg !179

while.body105:                                    ; preds = %while.cond104
  %config116 = load ptr, ptr %config, align 8, !dbg !183
  %v.i64117 = ptrtoint ptr %config116 to i64, !dbg !183
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !183
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 4, !dbg !183
  %denied_syscalls120 = load i64, ptr %field119, align 8, !dbg !183
  %j121 = load i64, ptr %j, align 8, !dbg !183
  %call122 = call i64 @List.get(i64 %denied_syscalls120, i64 %j121), !dbg !183
  %sc = alloca i64, align 8, !dbg !183
  store i64 %call122, ptr %sc, align 8, !dbg !183
    #dbg_declare(ptr %sc, !158, !DIExpression(), !184)
  %a.ptr123 = inttoptr i64 %call122 to ptr, !dbg !185
  %call124 = call ptr @sandbox_escape_json(ptr %a.ptr123), !dbg !185
  %r.nat125 = ptrtoint ptr %call124 to i64, !dbg !185
  %esc126 = alloca i64, align 8, !dbg !185
  store i64 %r.nat125, ptr %esc126, align 8, !dbg !185
    #dbg_declare(ptr %esc126, !159, !DIExpression(), !186)
  %j127 = load i64, ptr %j, align 8, !dbg !185
  %gt128 = icmp sgt i64 %j127, 0, !dbg !185
  %gt.i64129 = zext i1 %gt128 to i64, !dbg !185
  %cond130 = trunc i64 %gt.i64129 to i1, !dbg !185
  br i1 %cond130, label %then131, label %else132, !dbg !185

while.end106:                                     ; preds = %while.cond104
  %out147 = load ptr, ptr %out, align 8, !dbg !187
  %concat148 = call ptr @__vela_string_concat(ptr %out147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !187
  %concat150 = call ptr @__vela_string_concat(i64 %concat.i64149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64151 = ptrtoint ptr %concat150 to i64, !dbg !187
  store i64 %concat.i64151, ptr %out, align 8, !dbg !187
  %out152 = load ptr, ptr %out, align 8, !dbg !188
  %v.i64153 = ptrtoint ptr %out152 to i64, !dbg !188
  %ret.ptr = inttoptr i64 %v.i64153 to ptr, !dbg !188
  ret ptr %ret.ptr, !dbg !188

then131:                                          ; preds = %while.body105
  %out134 = load ptr, ptr %out, align 8, !dbg !189
  %concat135 = call ptr @__vela_string_concat(ptr %out134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !189
  store i64 %concat.i64136, ptr %out, align 8, !dbg !189
  br label %merge133, !dbg !189

else132:                                          ; preds = %while.body105
  br label %merge133, !dbg !189

merge133:                                         ; preds = %else132, %then131
  %ifval137 = phi i64 [ %concat.i64136, %then131 ], [ 0, %else132 ], !dbg !189
  %out138 = load ptr, ptr %out, align 8, !dbg !190
  %concat139 = call ptr @__vela_string_concat(ptr %out138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !190
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 %r.nat125), !dbg !190
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !190
  %concat143 = call ptr @__vela_string_concat(i64 %concat.i64142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64144 = ptrtoint ptr %concat143 to i64, !dbg !190
  store i64 %concat.i64144, ptr %out, align 8, !dbg !190
  %j145 = load i64, ptr %j, align 8, !dbg !191
  %add146 = add i64 %j145, 1, !dbg !191
  store i64 %add146, ptr %j, align 8, !dbg !191
  br label %while.cond104, !dbg !191
}

define ptr @sandbox_format_result_text(ptr %0) !dbg !192 {
entry:
  %result = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %result, align 8, !dbg !188
  %out = alloca ptr, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !195
    #dbg_declare(ptr %out, !194, !DIExpression(), !196)
  %out1 = load ptr, ptr %out, align 8, !dbg !197
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !197
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !197
  %result2 = load ptr, ptr %result, align 8, !dbg !197
  %field = call i64 @SandboxResult.__field_get_exit_code(ptr %result2), !dbg !197
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !197
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !197
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !197
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !197
  store i64 %concat.i644, ptr %out, align 8, !dbg !197
  %out5 = load ptr, ptr %out, align 8, !dbg !198
  %concat6 = call ptr @__vela_string_concat(ptr %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !198
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !198
  %result8 = load ptr, ptr %result, align 8, !dbg !198
  %field9 = call i64 @SandboxResult.__field_get_timed_out(ptr %result8), !dbg !198
  %istr10 = call ptr @__vela_i64_to_string(i64 %field9), !dbg !198
  %istr.i6411 = ptrtoint ptr %istr10 to i64, !dbg !198
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %istr.i6411), !dbg !198
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !198
  store i64 %concat.i6413, ptr %out, align 8, !dbg !198
  %out14 = load ptr, ptr %out, align 8, !dbg !199
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !199
  %result17 = load ptr, ptr %result, align 8, !dbg !199
  %field18 = call i64 @SandboxResult.__field_get_killed(ptr %result17), !dbg !199
  %istr19 = call ptr @__vela_i64_to_string(i64 %field18), !dbg !199
  %istr.i6420 = ptrtoint ptr %istr19 to i64, !dbg !199
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %istr.i6420), !dbg !199
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !199
  store i64 %concat.i6422, ptr %out, align 8, !dbg !199
  %result23 = load ptr, ptr %result, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %result23 to i64, !dbg !199
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !199
  %error_message = load i64, ptr %field24, align 8, !dbg !199
  %call = call i64 @len(i64 %error_message), !dbg !199
  %gt = icmp sgt i64 %call, 0, !dbg !199
  %gt.i64 = zext i1 %gt to i64, !dbg !199
  %cond = trunc i64 %gt.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  %out25 = load ptr, ptr %out, align 8, !dbg !200
  %concat26 = call ptr @__vela_string_concat(ptr %out25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !200
  %result28 = load ptr, ptr %result, align 8, !dbg !200
  %field29 = call i64 @SandboxResult.__field_get_error_message(ptr %result28), !dbg !200
  %istr30 = call ptr @__vela_i64_to_string(i64 %field29), !dbg !200
  %istr.i6431 = ptrtoint ptr %istr30 to i64, !dbg !200
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6431), !dbg !200
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !200
  store i64 %concat.i6433, ptr %out, align 8, !dbg !200
  br label %merge, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6433, %then ], [ 0, %else ], !dbg !200
  %result34 = load ptr, ptr %result, align 8, !dbg !200
  %v.i6435 = ptrtoint ptr %result34 to i64, !dbg !200
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !200
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !200
  %stdout_output = load i64, ptr %field37, align 8, !dbg !200
  %call38 = call i64 @len(i64 %stdout_output), !dbg !200
  %gt39 = icmp sgt i64 %call38, 0, !dbg !200
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !200
  %cond41 = trunc i64 %gt.i6440 to i1, !dbg !200
  br i1 %cond41, label %then42, label %else43, !dbg !200

then42:                                           ; preds = %merge
  %out45 = load ptr, ptr %out, align 8, !dbg !201
  %concat46 = call ptr @__vela_string_concat(ptr %out45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !201
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !201
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !201
  store i64 %concat.i6451, ptr %out, align 8, !dbg !201
  br label %merge44, !dbg !201

else43:                                           ; preds = %merge
  br label %merge44, !dbg !201

merge44:                                          ; preds = %else43, %then42
  %ifval52 = phi i64 [ %concat.i6451, %then42 ], [ 0, %else43 ], !dbg !201
  %result53 = load ptr, ptr %result, align 8, !dbg !201
  %v.i6454 = ptrtoint ptr %result53 to i64, !dbg !201
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !201
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !201
  %stderr_output = load i64, ptr %field56, align 8, !dbg !201
  %call57 = call i64 @len(i64 %stderr_output), !dbg !201
  %gt58 = icmp sgt i64 %call57, 0, !dbg !201
  %gt.i6459 = zext i1 %gt58 to i64, !dbg !201
  %cond60 = trunc i64 %gt.i6459 to i1, !dbg !201
  br i1 %cond60, label %then61, label %else62, !dbg !201

then61:                                           ; preds = %merge44
  %out64 = load ptr, ptr %out, align 8, !dbg !202
  %concat65 = call ptr @__vela_string_concat(ptr %out64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !202
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !202
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !202
  store i64 %concat.i6470, ptr %out, align 8, !dbg !202
  br label %merge63, !dbg !202

else62:                                           ; preds = %merge44
  br label %merge63, !dbg !202

merge63:                                          ; preds = %else62, %then61
  %ifval71 = phi i64 [ %concat.i6470, %then61 ], [ 0, %else62 ], !dbg !202
  %out72 = load ptr, ptr %out, align 8, !dbg !203
  %v.i6473 = ptrtoint ptr %out72 to i64, !dbg !203
  %ret.ptr = inttoptr i64 %v.i6473 to ptr, !dbg !203
  ret ptr %ret.ptr, !dbg !203
}

define ptr @sandbox_create_result(i64 %0, ptr %1, ptr %2) !dbg !204 {
entry:
  %exit_code = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %exit_code, align 8, !dbg !203
  %stdout_out = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %stdout_out, align 8, !dbg !203
  %stderr_out = alloca ptr, align 8, !dbg !203
  store ptr %2, ptr %stderr_out, align 8, !dbg !203
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !205
  %exit_code1 = load i64, ptr %exit_code, align 8, !dbg !205
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !205
  store i64 %exit_code1, ptr %field, align 8, !dbg !205
  %stdout_out2 = load ptr, ptr %stdout_out, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %stdout_out2 to i64, !dbg !205
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !205
  store i64 %v.i64, ptr %field3, align 8, !dbg !205
  %stderr_out4 = load ptr, ptr %stderr_out, align 8, !dbg !205
  %v.i645 = ptrtoint ptr %stderr_out4 to i64, !dbg !205
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !205
  store i64 %v.i645, ptr %field6, align 8, !dbg !205
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !205
  store i64 0, ptr %field7, align 8, !dbg !205
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !205
  store i64 0, ptr %field8, align 8, !dbg !205
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !205
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !205
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !205
  ret ptr %ret.ptr, !dbg !205
}

define ptr @sandbox_create_timeout_result(ptr %0) !dbg !206 {
entry:
  %stderr_out = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %stderr_out, align 8, !dbg !205
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !207
  store i64 -1, ptr %field, align 8, !dbg !207
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !207
  %stderr_out2 = load ptr, ptr %stderr_out, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %stderr_out2 to i64, !dbg !207
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !207
  store i64 %v.i64, ptr %field3, align 8, !dbg !207
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !207
  store i64 1, ptr %field4, align 8, !dbg !207
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !207
  store i64 1, ptr %field5, align 8, !dbg !207
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !207
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !207
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207
}

define ptr @sandbox_create_error_result(ptr %0) !dbg !208 {
entry:
  %msg = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %msg, align 8, !dbg !207
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 -1, ptr %field, align 8, !dbg !209
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !209
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !209
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !209
  store i64 0, ptr %field3, align 8, !dbg !209
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !209
  store i64 0, ptr %field4, align 8, !dbg !209
  %msg5 = load ptr, ptr %msg, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %msg5 to i64, !dbg !209
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !209
  store i64 %v.i64, ptr %field6, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !209
  ret ptr %ret.ptr, !dbg !209
}

define i64 @sandbox_policy_profile_count(ptr %0) !dbg !210 {
entry:
  %policy = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %policy, align 8, !dbg !209
  %policy1 = load ptr, ptr %policy, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %policy1 to i64, !dbg !211
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !211
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !211
  %profiles = load i64, ptr %field, align 8, !dbg !211
  %call = call i64 @List.len(i64 %profiles), !dbg !211
  ret i64 %call, !dbg !211
}

define i1 @sandbox_has_profile_named(ptr %0, ptr %1) !dbg !212 {
entry:
  %policy = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %policy, align 8, !dbg !211
  %name = alloca ptr, align 8, !dbg !211
  store ptr %1, ptr %name, align 8, !dbg !211
  %i = alloca i64, align 8, !dbg !216
  store i64 0, ptr %i, align 8, !dbg !216
    #dbg_declare(ptr %i, !214, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !218
  %policy2 = load ptr, ptr %policy, align 8, !dbg !218
  %v.i64 = ptrtoint ptr %policy2 to i64, !dbg !218
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !218
  %profiles = load i64, ptr %field, align 8, !dbg !218
  %call = call i64 @List.len(i64 %profiles), !dbg !218
  %lt = icmp slt i64 %i1, %call, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %policy3 = load ptr, ptr %policy, align 8, !dbg !219
  %v.i644 = ptrtoint ptr %policy3 to i64, !dbg !219
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !219
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !219
  %profiles7 = load i64, ptr %field6, align 8, !dbg !219
  %i8 = load i64, ptr %i, align 8, !dbg !219
  %call9 = call i64 @List.get(i64 %profiles7, i64 %i8), !dbg !219
  %p = alloca i64, align 8, !dbg !219
  store i64 %call9, ptr %p, align 8, !dbg !219
    #dbg_declare(ptr %p, !215, !DIExpression(), !220)
  %f.ptr = inttoptr i64 %call9 to ptr, !dbg !219
  %fget = call i64 @SandboxProfile.__field_get_name(ptr %f.ptr), !dbg !219
  %name10 = load ptr, ptr %name, align 8, !dbg !219
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !219
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !219
  %cond12 = trunc i64 %streq to i1, !dbg !219
  br i1 %cond12, label %then, label %else, !dbg !219

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !221

then:                                             ; preds = %while.body
  ret i1 true, !dbg !222

else:                                             ; preds = %while.body
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !223
  %add = add i64 %i13, 1, !dbg !223
  store i64 %add, ptr %i, align 8, !dbg !223
  br label %while.cond, !dbg !223
}

declare i64 @str_eq(ptr, ptr)

define i1 @sandbox_config_allows_path(ptr %0, ptr %1) !dbg !224 {
entry:
  %config = alloca ptr, align 8, !dbg !221
  store ptr %0, ptr %config, align 8, !dbg !221
  %path = alloca ptr, align 8, !dbg !221
  store ptr %1, ptr %path, align 8, !dbg !221
  %config1 = load ptr, ptr %config, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !221
  %allowed_paths = load i64, ptr %field, align 8, !dbg !221
  %call = call i64 @List.len(i64 %allowed_paths), !dbg !221
  %eq = icmp eq i64 %call, 0, !dbg !221
  %eq.i64 = zext i1 %eq to i64, !dbg !221
  %cond = trunc i64 %eq.i64 to i1, !dbg !221
  br i1 %cond, label %then, label %else, !dbg !221

then:                                             ; preds = %entry
  ret i1 true, !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229
    #dbg_declare(ptr %i, !226, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %merge29, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !231
  %config3 = load ptr, ptr %config, align 8, !dbg !231
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !231
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !231
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !231
  %allowed_paths7 = load i64, ptr %field6, align 8, !dbg !231
  %call8 = call i64 @List.len(i64 %allowed_paths7), !dbg !231
  %lt = icmp slt i64 %i2, %call8, !dbg !231
  %lt.i64 = zext i1 %lt to i64, !dbg !231
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !231
  br i1 %cond9, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %config10 = load ptr, ptr %config, align 8, !dbg !232
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !232
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !232
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !232
  %allowed_paths14 = load i64, ptr %field13, align 8, !dbg !232
  %i15 = load i64, ptr %i, align 8, !dbg !232
  %call16 = call i64 @List.get(i64 %allowed_paths14, i64 %i15), !dbg !232
  %allowed = alloca i64, align 8, !dbg !232
  store i64 %call16, ptr %allowed, align 8, !dbg !232
    #dbg_declare(ptr %allowed, !227, !DIExpression(), !233)
  %path17 = load ptr, ptr %path, align 8, !dbg !232
  %v.i6418 = ptrtoint ptr %path17 to i64, !dbg !232
  %streq = call i64 @str_eq(i64 %v.i6418, i64 %call16), !dbg !232
  %cond19 = trunc i64 %streq to i1, !dbg !232
  br i1 %cond19, label %then20, label %else21, !dbg !232

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !234

then20:                                           ; preds = %while.body
  ret i1 true, !dbg !235

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !235

merge22:                                          ; preds = %else21
  %path23 = load ptr, ptr %path, align 8, !dbg !235
  %v.i6424 = ptrtoint ptr %path23 to i64, !dbg !235
  %call25 = call i64 @starts_with(i64 %v.i6424, i64 %call16), !dbg !235
  %cond26 = trunc i64 %call25 to i1, !dbg !235
  br i1 %cond26, label %then27, label %else28, !dbg !235

then27:                                           ; preds = %merge22
  %path30 = load ptr, ptr %path, align 8, !dbg !235
  %v.i6431 = ptrtoint ptr %path30 to i64, !dbg !235
  %call32 = call i64 @len(i64 %v.i6431), !dbg !235
  %call33 = call i64 @List.len(i64 %call16), !dbg !235
  %gt = icmp sgt i64 %call32, %call33, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond34 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond34, label %then35, label %else36, !dbg !235

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !236

merge29:                                          ; preds = %else28, %merge37
  %ifval47 = phi i64 [ %ifval, %merge37 ], [ 0, %else28 ], !dbg !236
  %i48 = load i64, ptr %i, align 8, !dbg !237
  %add = add i64 %i48, 1, !dbg !237
  store i64 %add, ptr %i, align 8, !dbg !237
  br label %while.cond, !dbg !237

then35:                                           ; preds = %then27
  %path38 = load ptr, ptr %path, align 8, !dbg !235
  %v.i6439 = ptrtoint ptr %path38 to i64, !dbg !235
  %call40 = call i64 @List.len(i64 %call16), !dbg !235
  %chr = call i64 @byte_at(i64 %v.i6439, i64 %call40), !dbg !235
  %eq41 = icmp eq i64 %chr, 47, !dbg !235
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !235
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !235
  br i1 %cond43, label %then44, label %else45, !dbg !235

else36:                                           ; preds = %then27
  br label %merge37, !dbg !236

merge37:                                          ; preds = %else36, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else36 ], !dbg !236
  br label %merge29, !dbg !236

then44:                                           ; preds = %then35
  ret i1 true, !dbg !236

else45:                                           ; preds = %then35
  br label %merge46, !dbg !236

merge46:                                          ; preds = %else45
  br label %merge37, !dbg !236
}

declare i64 @starts_with(i64, i64)

define i1 @sandbox_config_denies_syscall(ptr %0, ptr %1) !dbg !238 {
entry:
  %config = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %config, align 8, !dbg !234
  %syscall = alloca ptr, align 8, !dbg !234
  store ptr %1, ptr %syscall, align 8, !dbg !234
  %i = alloca i64, align 8, !dbg !242
  store i64 0, ptr %i, align 8, !dbg !242
    #dbg_declare(ptr %i, !240, !DIExpression(), !243)
  br label %while.cond, !dbg !244

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !244
  %config2 = load ptr, ptr %config, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !244
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !244
  %denied_syscalls = load i64, ptr %field, align 8, !dbg !244
  %call = call i64 @List.len(i64 %denied_syscalls), !dbg !244
  %lt = icmp slt i64 %i1, %call, !dbg !244
  %lt.i64 = zext i1 %lt to i64, !dbg !244
  %cond = trunc i64 %lt.i64 to i1, !dbg !244
  br i1 %cond, label %while.body, label %while.end, !dbg !244

while.body:                                       ; preds = %while.cond
  %config3 = load ptr, ptr %config, align 8, !dbg !245
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !245
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !245
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !245
  %denied_syscalls7 = load i64, ptr %field6, align 8, !dbg !245
  %i8 = load i64, ptr %i, align 8, !dbg !245
  %call9 = call i64 @List.get(i64 %denied_syscalls7, i64 %i8), !dbg !245
  %denied = alloca i64, align 8, !dbg !245
  store i64 %call9, ptr %denied, align 8, !dbg !245
    #dbg_declare(ptr %denied, !241, !DIExpression(), !246)
  %syscall10 = load ptr, ptr %syscall, align 8, !dbg !245
  %v.i6411 = ptrtoint ptr %syscall10 to i64, !dbg !245
  %streq = call i64 @str_eq(i64 %call9, i64 %v.i6411), !dbg !245
  %cond12 = trunc i64 %streq to i1, !dbg !245
  br i1 %cond12, label %then, label %else, !dbg !245

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !247

then:                                             ; preds = %while.body
  ret i1 true, !dbg !248

else:                                             ; preds = %while.body
  br label %merge, !dbg !248

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !249
  %add = add i64 %i13, 1, !dbg !249
  store i64 %add, ptr %i, align 8, !dbg !249
  br label %while.cond, !dbg !249
}

define i1 @sandbox_profile_allows_exec(ptr %0, ptr %1) !dbg !250 {
entry:
  %profile = alloca ptr, align 8, !dbg !247
  store ptr %0, ptr %profile, align 8, !dbg !247
  %exec_path = alloca ptr, align 8, !dbg !247
  store ptr %1, ptr %exec_path, align 8, !dbg !247
  %profile1 = load ptr, ptr %profile, align 8, !dbg !247
  %v.i64 = ptrtoint ptr %profile1 to i64, !dbg !247
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !247
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !247
  %allowed_executables = load i64, ptr %field, align 8, !dbg !247
  %call = call i64 @List.len(i64 %allowed_executables), !dbg !247
  %eq = icmp eq i64 %call, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  ret i1 true, !dbg !254

else:                                             ; preds = %entry
  br label %merge, !dbg !254

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !255
  store i64 0, ptr %i, align 8, !dbg !255
    #dbg_declare(ptr %i, !252, !DIExpression(), !256)
  br label %while.cond, !dbg !257

while.cond:                                       ; preds = %merge22, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !257
  %profile3 = load ptr, ptr %profile, align 8, !dbg !257
  %v.i644 = ptrtoint ptr %profile3 to i64, !dbg !257
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !257
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !257
  %allowed_executables7 = load i64, ptr %field6, align 8, !dbg !257
  %call8 = call i64 @List.len(i64 %allowed_executables7), !dbg !257
  %lt = icmp slt i64 %i2, %call8, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond9, label %while.body, label %while.end, !dbg !257

while.body:                                       ; preds = %while.cond
  %profile10 = load ptr, ptr %profile, align 8, !dbg !258
  %v.i6411 = ptrtoint ptr %profile10 to i64, !dbg !258
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !258
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !258
  %allowed_executables14 = load i64, ptr %field13, align 8, !dbg !258
  %i15 = load i64, ptr %i, align 8, !dbg !258
  %call16 = call i64 @List.get(i64 %allowed_executables14, i64 %i15), !dbg !258
  %allowed = alloca i64, align 8, !dbg !258
  store i64 %call16, ptr %allowed, align 8, !dbg !258
    #dbg_declare(ptr %allowed, !253, !DIExpression(), !259)
  %exec_path17 = load ptr, ptr %exec_path, align 8, !dbg !258
  %v.i6418 = ptrtoint ptr %exec_path17 to i64, !dbg !258
  %streq = call i64 @str_eq(i64 %call16, i64 %v.i6418), !dbg !258
  %cond19 = trunc i64 %streq to i1, !dbg !258
  br i1 %cond19, label %then20, label %else21, !dbg !258

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !260

then20:                                           ; preds = %while.body
  ret i1 true, !dbg !261

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !261

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 8, !dbg !262
  %add = add i64 %i23, 1, !dbg !262
  store i64 %add, ptr %i, align 8, !dbg !262
  br label %while.cond, !dbg !262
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
!11 = !DILocation(line: 7, column: 40, scope: !2)
!12 = !DILocation(line: 8, column: 28, scope: !2)
!13 = !DILocation(line: 9, column: 5, scope: !2)
!14 = !DILocation(line: 9, scope: !2)
!15 = !DILocation(line: 10, column: 5, scope: !2)
!16 = !DILocation(line: 10, scope: !2)
!17 = !DILocation(line: 11, column: 5, scope: !2)
!18 = !DILocation(line: 12, column: 9, scope: !2)
!19 = !DILocation(line: 12, scope: !2)
!20 = !DILocation(line: 13, column: 9, scope: !2)
!21 = !DILocation(line: 13, scope: !2)
!22 = !DILocation(line: 14, column: 9, scope: !2)
!23 = !DILocation(line: 24, column: 5, scope: !2)
!24 = !DILocation(line: 19, column: 15, scope: !2)
!25 = !DILocation(line: 16, column: 25, scope: !2)
!26 = !DILocation(line: 17, column: 19, scope: !2)
!27 = !DILocation(line: 21, column: 22, scope: !2)
!28 = !DILocation(line: 22, column: 11, scope: !2)
!29 = distinct !DISubprogram(name: "sandbox_escape_json", linkageName: "sandbox_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33}
!31 = !DILocalVariable(name: "out", scope: !29, file: !1, line: 27, type: !7)
!32 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 28, type: !7)
!33 = !DILocalVariable(name: "b", scope: !29, file: !1, line: 30, type: !7)
!34 = !DILocation(line: 27, column: 5, scope: !29)
!35 = !DILocation(line: 27, scope: !29)
!36 = !DILocation(line: 28, column: 5, scope: !29)
!37 = !DILocation(line: 28, scope: !29)
!38 = !DILocation(line: 29, column: 5, scope: !29)
!39 = !DILocation(line: 30, column: 9, scope: !29)
!40 = !DILocation(line: 30, scope: !29)
!41 = !DILocation(line: 39, column: 5, scope: !29)
!42 = !DILocation(line: 31, column: 26, scope: !29)
!43 = !DILocation(line: 36, column: 20, scope: !29)
!44 = !DILocation(line: 37, column: 11, scope: !29)
!45 = !DILocation(line: 32, column: 31, scope: !29)
!46 = !DILocation(line: 33, column: 31, scope: !29)
!47 = !DILocation(line: 34, column: 30, scope: !29)
!48 = !DILocation(line: 35, column: 31, scope: !29)
!49 = distinct !DISubprogram(name: "sandbox_create_config", linkageName: "sandbox_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 74, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "sandbox_default_config", linkageName: "sandbox_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 81, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "sandbox_strict_config", linkageName: "sandbox_strict_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 88, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "sandbox_create_profile", linkageName: "sandbox_create_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DILocalVariable(name: "paths", scope: !55, file: !1, line: 95, type: !7)
!58 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 96, type: !7)
!59 = !DILocalVariable(name: "syscalls", scope: !55, file: !1, line: 101, type: !7)
!60 = !DILocalVariable(name: "j", scope: !55, file: !1, line: 102, type: !7)
!61 = !DILocation(line: 95, column: 5, scope: !55)
!62 = !DILocation(line: 95, scope: !55)
!63 = !DILocation(line: 96, column: 5, scope: !55)
!64 = !DILocation(line: 96, scope: !55)
!65 = !DILocation(line: 97, column: 5, scope: !55)
!66 = !DILocation(line: 99, column: 11, scope: !55)
!67 = !DILocation(line: 101, column: 5, scope: !55)
!68 = !DILocation(line: 101, scope: !55)
!69 = !DILocation(line: 102, column: 5, scope: !55)
!70 = !DILocation(line: 102, scope: !55)
!71 = !DILocation(line: 103, column: 5, scope: !55)
!72 = !DILocation(line: 105, column: 11, scope: !55)
!73 = !DILocation(line: 107, column: 5, scope: !55)
!74 = distinct !DISubprogram(name: "sandbox_add_allowed_path", linkageName: "sandbox_add_allowed_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = distinct !DISubprogram(name: "sandbox_add_denied_syscall", linkageName: "sandbox_add_denied_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = distinct !DISubprogram(name: "sandbox_add_allowed_exec", linkageName: "sandbox_add_allowed_exec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = distinct !DISubprogram(name: "sandbox_create_policy", linkageName: "sandbox_create_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 127, column: 5, scope: !77)
!79 = distinct !DISubprogram(name: "sandbox_add_profile", linkageName: "sandbox_add_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = distinct !DISubprogram(name: "sandbox_profile_name", linkageName: "sandbox_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 138, column: 19, scope: !80)
!82 = !DILocation(line: 139, column: 19, scope: !80)
!83 = !DILocation(line: 140, column: 19, scope: !80)
!84 = !DILocation(line: 141, column: 19, scope: !80)
!85 = !DILocation(line: 142, column: 19, scope: !80)
!86 = !DILocation(line: 143, column: 5, scope: !80)
!87 = distinct !DISubprogram(name: "sandbox_result_ok", linkageName: "sandbox_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 147, column: 32, scope: !87)
!89 = !DILocation(line: 148, column: 27, scope: !87)
!90 = !DILocation(line: 149, column: 24, scope: !87)
!91 = !DILocation(line: 150, column: 5, scope: !87)
!92 = distinct !DISubprogram(name: "sandbox_validate_config", linkageName: "sandbox_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 155, column: 9, scope: !92)
!94 = !DILocation(line: 158, column: 9, scope: !92)
!95 = !DILocation(line: 161, column: 9, scope: !92)
!96 = !DILocation(line: 164, column: 9, scope: !92)
!97 = !DILocation(line: 167, column: 9, scope: !92)
!98 = !DILocation(line: 170, column: 9, scope: !92)
!99 = !DILocation(line: 172, column: 5, scope: !92)
!100 = distinct !DISubprogram(name: "sandbox_validate_policy", linkageName: "sandbox_validate_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104}
!102 = !DILocalVariable(name: "i", scope: !100, file: !1, line: 184, type: !7)
!103 = !DILocalVariable(name: "p", scope: !100, file: !1, line: 186, type: !7)
!104 = !DILocalVariable(name: "v", scope: !100, file: !1, line: 187, type: !7)
!105 = !DILocation(line: 176, column: 9, scope: !100)
!106 = !DILocation(line: 179, column: 9, scope: !100)
!107 = !DILocation(line: 182, column: 9, scope: !100)
!108 = !DILocation(line: 184, column: 5, scope: !100)
!109 = !DILocation(line: 184, scope: !100)
!110 = !DILocation(line: 185, column: 5, scope: !100)
!111 = !DILocation(line: 186, column: 9, scope: !100)
!112 = !DILocation(line: 186, scope: !100)
!113 = !DILocation(line: 187, column: 9, scope: !100)
!114 = !DILocation(line: 187, scope: !100)
!115 = !DILocation(line: 193, column: 5, scope: !100)
!116 = !DILocation(line: 189, column: 13, scope: !100)
!117 = !DILocation(line: 191, column: 11, scope: !100)
!118 = distinct !DISubprogram(name: "sandbox_format_config_text", linkageName: "sandbox_format_config_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122, !123, !124}
!120 = !DILocalVariable(name: "out", scope: !118, file: !1, line: 197, type: !7)
!121 = !DILocalVariable(name: "i", scope: !118, file: !1, line: 203, type: !7)
!122 = !DILocalVariable(name: "p", scope: !118, file: !1, line: 205, type: !7)
!123 = !DILocalVariable(name: "j", scope: !118, file: !1, line: 210, type: !7)
!124 = !DILocalVariable(name: "sc", scope: !118, file: !1, line: 212, type: !7)
!125 = !DILocation(line: 197, column: 5, scope: !118)
!126 = !DILocation(line: 197, scope: !118)
!127 = !DILocation(line: 198, column: 9, scope: !118)
!128 = !DILocation(line: 199, column: 9, scope: !118)
!129 = !DILocation(line: 200, column: 9, scope: !118)
!130 = !DILocation(line: 201, column: 9, scope: !118)
!131 = !DILocation(line: 202, column: 9, scope: !118)
!132 = !DILocation(line: 203, column: 5, scope: !118)
!133 = !DILocation(line: 203, scope: !118)
!134 = !DILocation(line: 204, column: 5, scope: !118)
!135 = !DILocation(line: 205, column: 9, scope: !118)
!136 = !DILocation(line: 205, scope: !118)
!137 = !DILocation(line: 206, column: 13, scope: !118)
!138 = !DILocation(line: 207, column: 11, scope: !118)
!139 = !DILocation(line: 209, column: 9, scope: !118)
!140 = !DILocation(line: 210, column: 5, scope: !118)
!141 = !DILocation(line: 210, scope: !118)
!142 = !DILocation(line: 211, column: 5, scope: !118)
!143 = !DILocation(line: 212, column: 9, scope: !118)
!144 = !DILocation(line: 212, scope: !118)
!145 = !DILocation(line: 213, column: 13, scope: !118)
!146 = !DILocation(line: 214, column: 11, scope: !118)
!147 = !DILocation(line: 216, column: 5, scope: !118)
!148 = distinct !DISubprogram(name: "sandbox_format_config_json", linkageName: "sandbox_format_config_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152, !153, !154, !155, !156, !157, !158, !159}
!150 = !DILocalVariable(name: "lb", scope: !148, file: !1, line: 219, type: !7)
!151 = !DILocalVariable(name: "rb", scope: !148, file: !1, line: 220, type: !7)
!152 = !DILocalVariable(name: "q", scope: !148, file: !1, line: 221, type: !7)
!153 = !DILocalVariable(name: "out", scope: !148, file: !1, line: 224, type: !7)
!154 = !DILocalVariable(name: "i", scope: !148, file: !1, line: 226, type: !7)
!155 = !DILocalVariable(name: "p", scope: !148, file: !1, line: 228, type: !7)
!156 = !DILocalVariable(name: "esc", scope: !148, file: !1, line: 229, type: !7)
!157 = !DILocalVariable(name: "j", scope: !148, file: !1, line: 235, type: !7)
!158 = !DILocalVariable(name: "sc", scope: !148, file: !1, line: 237, type: !7)
!159 = !DILocalVariable(name: "esc", scope: !148, file: !1, line: 238, type: !7)
!160 = !DILocation(line: 219, column: 5, scope: !148)
!161 = !DILocation(line: 219, scope: !148)
!162 = !DILocation(line: 220, column: 5, scope: !148)
!163 = !DILocation(line: 220, scope: !148)
!164 = !DILocation(line: 221, column: 5, scope: !148)
!165 = !DILocation(line: 221, scope: !148)
!166 = !DILocation(line: 224, column: 5, scope: !148)
!167 = !DILocation(line: 224, scope: !148)
!168 = !DILocation(line: 225, column: 9, scope: !148)
!169 = !DILocation(line: 226, column: 5, scope: !148)
!170 = !DILocation(line: 226, scope: !148)
!171 = !DILocation(line: 227, column: 5, scope: !148)
!172 = !DILocation(line: 228, column: 9, scope: !148)
!173 = !DILocation(line: 228, scope: !148)
!174 = !DILocation(line: 229, column: 9, scope: !148)
!175 = !DILocation(line: 229, scope: !148)
!176 = !DILocation(line: 234, column: 9, scope: !148)
!177 = !DILocation(line: 235, column: 5, scope: !148)
!178 = !DILocation(line: 235, scope: !148)
!179 = !DILocation(line: 236, column: 5, scope: !148)
!180 = !DILocation(line: 230, column: 24, scope: !148)
!181 = !DILocation(line: 231, column: 13, scope: !148)
!182 = !DILocation(line: 232, column: 11, scope: !148)
!183 = !DILocation(line: 237, column: 9, scope: !148)
!184 = !DILocation(line: 237, scope: !148)
!185 = !DILocation(line: 238, column: 9, scope: !148)
!186 = !DILocation(line: 238, scope: !148)
!187 = !DILocation(line: 243, column: 9, scope: !148)
!188 = !DILocation(line: 244, column: 5, scope: !148)
!189 = !DILocation(line: 239, column: 24, scope: !148)
!190 = !DILocation(line: 240, column: 13, scope: !148)
!191 = !DILocation(line: 241, column: 11, scope: !148)
!192 = distinct !DISubprogram(name: "sandbox_format_result_text", linkageName: "sandbox_format_result_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194}
!194 = !DILocalVariable(name: "out", scope: !192, file: !1, line: 248, type: !7)
!195 = !DILocation(line: 248, column: 5, scope: !192)
!196 = !DILocation(line: 248, scope: !192)
!197 = !DILocation(line: 249, column: 9, scope: !192)
!198 = !DILocation(line: 250, column: 9, scope: !192)
!199 = !DILocation(line: 251, column: 9, scope: !192)
!200 = !DILocation(line: 253, column: 13, scope: !192)
!201 = !DILocation(line: 256, column: 13, scope: !192)
!202 = !DILocation(line: 259, column: 13, scope: !192)
!203 = !DILocation(line: 261, column: 5, scope: !192)
!204 = distinct !DISubprogram(name: "sandbox_create_result", linkageName: "sandbox_create_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!205 = !DILocation(line: 264, column: 5, scope: !204)
!206 = distinct !DISubprogram(name: "sandbox_create_timeout_result", linkageName: "sandbox_create_timeout_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 270, column: 5, scope: !206)
!208 = distinct !DISubprogram(name: "sandbox_create_error_result", linkageName: "sandbox_create_error_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 276, column: 5, scope: !208)
!210 = distinct !DISubprogram(name: "sandbox_policy_profile_count", linkageName: "sandbox_policy_profile_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = !DILocation(line: 283, column: 5, scope: !210)
!212 = distinct !DISubprogram(name: "sandbox_has_profile_named", linkageName: "sandbox_has_profile_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215}
!214 = !DILocalVariable(name: "i", scope: !212, file: !1, line: 286, type: !7)
!215 = !DILocalVariable(name: "p", scope: !212, file: !1, line: 288, type: !7)
!216 = !DILocation(line: 286, column: 5, scope: !212)
!217 = !DILocation(line: 286, scope: !212)
!218 = !DILocation(line: 287, column: 5, scope: !212)
!219 = !DILocation(line: 288, column: 9, scope: !212)
!220 = !DILocation(line: 288, scope: !212)
!221 = !DILocation(line: 292, column: 5, scope: !212)
!222 = !DILocation(line: 289, column: 29, scope: !212)
!223 = !DILocation(line: 290, column: 11, scope: !212)
!224 = distinct !DISubprogram(name: "sandbox_config_allows_path", linkageName: "sandbox_config_allows_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227}
!226 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 296, type: !7)
!227 = !DILocalVariable(name: "allowed", scope: !224, file: !1, line: 298, type: !7)
!228 = !DILocation(line: 295, column: 42, scope: !224)
!229 = !DILocation(line: 296, column: 5, scope: !224)
!230 = !DILocation(line: 296, scope: !224)
!231 = !DILocation(line: 297, column: 5, scope: !224)
!232 = !DILocation(line: 298, column: 9, scope: !224)
!233 = !DILocation(line: 298, scope: !224)
!234 = !DILocation(line: 308, column: 5, scope: !224)
!235 = !DILocation(line: 299, column: 30, scope: !224)
!236 = !DILocation(line: 303, column: 48, scope: !224)
!237 = !DILocation(line: 306, column: 11, scope: !224)
!238 = distinct !DISubprogram(name: "sandbox_config_denies_syscall", linkageName: "sandbox_config_denies_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !239)
!239 = !{!240, !241}
!240 = !DILocalVariable(name: "i", scope: !238, file: !1, line: 311, type: !7)
!241 = !DILocalVariable(name: "denied", scope: !238, file: !1, line: 313, type: !7)
!242 = !DILocation(line: 311, column: 5, scope: !238)
!243 = !DILocation(line: 311, scope: !238)
!244 = !DILocation(line: 312, column: 5, scope: !238)
!245 = !DILocation(line: 313, column: 9, scope: !238)
!246 = !DILocation(line: 313, scope: !238)
!247 = !DILocation(line: 317, column: 5, scope: !238)
!248 = !DILocation(line: 314, column: 32, scope: !238)
!249 = !DILocation(line: 315, column: 11, scope: !238)
!250 = distinct !DISubprogram(name: "sandbox_profile_allows_exec", linkageName: "sandbox_profile_allows_exec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253}
!252 = !DILocalVariable(name: "i", scope: !250, file: !1, line: 321, type: !7)
!253 = !DILocalVariable(name: "allowed", scope: !250, file: !1, line: 323, type: !7)
!254 = !DILocation(line: 320, column: 49, scope: !250)
!255 = !DILocation(line: 321, column: 5, scope: !250)
!256 = !DILocation(line: 321, scope: !250)
!257 = !DILocation(line: 322, column: 5, scope: !250)
!258 = !DILocation(line: 323, column: 9, scope: !250)
!259 = !DILocation(line: 323, scope: !250)
!260 = !DILocation(line: 327, column: 5, scope: !250)
!261 = !DILocation(line: 324, column: 35, scope: !250)
!262 = !DILocation(line: 325, column: 11, scope: !250)

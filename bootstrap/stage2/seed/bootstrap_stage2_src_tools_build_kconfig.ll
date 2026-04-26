; ModuleID = 'bootstrap/stage2/src/tools/build/kconfig.vl'
source_filename = "bootstrap/stage2/src/tools/build/kconfig.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gnu\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"debug\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"missing required feature: \00" }>
@.vstr.9 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"disabled by configuration\00" }>
@.vstr.10 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"all dependencies satisfied\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"feature \00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" conflicts with \00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"feature \00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.16 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" requires itself\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"yes\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"on\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"build\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"opt_level\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"debug_info\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lto\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"profile\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arch\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cpu\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"abi\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vendor\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"[build]\0A\00" }>
@.vstr.50 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"profile = \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.52 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"opt_level = \00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.54 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"debug_info = true\0A\00" }>
@.vstr.55 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"debug_info = false\0A\00" }>
@.vstr.56 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"lto = true\0A\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"lto = false\0A\00" }>
@.vstr.58 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\0A[target]\0A\00" }>
@.vstr.59 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"arch = \00" }>
@.vstr.60 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"config.target.arch}\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.62 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"os = \00" }>
@.vstr.63 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"config.target.os}\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"cpu = \00" }>
@.vstr.66 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"config.target.cpu}\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.68 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"abi = \00" }>
@.vstr.69 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"config.target.abi}\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.71 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vendor = \00" }>
@.vstr.72 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"config.target.vendor}\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.74 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A[features]\0A\00" }>
@.vstr.75 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.76 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" = true\0A\00" }>
@.vstr.77 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.78 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" = false\0A\00" }>
@.vstr.79 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"no features configured\00" }>
@.vstr.80 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Features: \00" }>
@.vstr.81 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" enabled, \00" }>
@.vstr.82 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" disabled\0A\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  + \00" }>
@.vstr.84 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.86 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"f.description}\00" }>
@.vstr.87 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  - \00" }>
@.vstr.89 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"f.name}\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.91 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"f.description}\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare void @println(ptr)

define internal ptr @trim_spaces(ptr %0) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %s1 = load ptr, ptr %s, align 8
  %v.i64 = ptrtoint ptr %s1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %s2 = load ptr, ptr %s, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !9
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !10
  store i64 0, ptr %start, align 8, !dbg !10
    #dbg_declare(ptr %start, !6, !DIExpression(), !11)
  br label %while.cond, !dbg !12

while.cond:                                       ; preds = %merge17, %merge
  %start4 = load i64, ptr %start, align 8, !dbg !12
  %s5 = load ptr, ptr %s, align 8, !dbg !12
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !12
  %call7 = call i64 @len(i64 %v.i646), !dbg !12
  %lt = icmp slt i64 %start4, %call7, !dbg !12
  %lt.i64 = zext i1 %lt to i64, !dbg !12
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !12
  br i1 %cond8, label %while.body, label %while.end, !dbg !12

while.body:                                       ; preds = %while.cond
  %s9 = load ptr, ptr %s, align 8, !dbg !12
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !12
  %start11 = load i64, ptr %start, align 8, !dbg !12
  %chr = call i64 @byte_at(i64 %v.i6410, i64 %start11), !dbg !12
  %eq12 = icmp eq i64 %chr, 32, !dbg !12
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !12
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !12
  br i1 %cond14, label %then15, label %else16, !dbg !12

while.end:                                        ; preds = %else16, %while.cond
  %end = alloca i64, align 8, !dbg !13
  %s19 = load ptr, ptr %s, align 8, !dbg !13
  %v.i6420 = ptrtoint ptr %s19 to i64, !dbg !13
  %call21 = call i64 @len(i64 %v.i6420), !dbg !13
  store i64 %call21, ptr %end, align 8, !dbg !13
    #dbg_declare(ptr %end, !8, !DIExpression(), !14)
  br label %while.cond22, !dbg !15

then15:                                           ; preds = %while.body
  %start18 = load i64, ptr %start, align 8, !dbg !16
  %add = add i64 %start18, 1, !dbg !16
  store i64 %add, ptr %start, align 8, !dbg !16
  br label %merge17, !dbg !16

else16:                                           ; preds = %while.body
  br label %while.end, !dbg !17

merge17:                                          ; preds = %post.break, %then15
  %ifval = phi i64 [ %add, %then15 ], [ 0, %post.break ], !dbg !17
  br label %while.cond, !dbg !17

post.break:                                       ; No predecessors!
  br label %merge17, !dbg !17

while.cond22:                                     ; preds = %merge37, %while.end
  %end25 = load i64, ptr %end, align 8, !dbg !15
  %start26 = load i64, ptr %start, align 8, !dbg !15
  %gt = icmp sgt i64 %end25, %start26, !dbg !15
  %gt.i64 = zext i1 %gt to i64, !dbg !15
  %cond27 = trunc i64 %gt.i64 to i1, !dbg !15
  br i1 %cond27, label %while.body23, label %while.end24, !dbg !15

while.body23:                                     ; preds = %while.cond22
  %s28 = load ptr, ptr %s, align 8, !dbg !15
  %v.i6429 = ptrtoint ptr %s28 to i64, !dbg !15
  %end30 = load i64, ptr %end, align 8, !dbg !15
  %sub = sub i64 %end30, 1, !dbg !15
  %chr31 = call i64 @byte_at(i64 %v.i6429, i64 %sub), !dbg !15
  %eq32 = icmp eq i64 %chr31, 32, !dbg !15
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !15
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !15
  br i1 %cond34, label %then35, label %else36, !dbg !15

while.end24:                                      ; preds = %else36, %while.cond22
  %start42 = load i64, ptr %start, align 8, !dbg !18
  %eq43 = icmp eq i64 %start42, 0, !dbg !18
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !18
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !18
  br i1 %cond45, label %then46, label %else47, !dbg !18

then35:                                           ; preds = %while.body23
  %end38 = load i64, ptr %end, align 8, !dbg !19
  %sub39 = sub i64 %end38, 1, !dbg !19
  store i64 %sub39, ptr %end, align 8, !dbg !19
  br label %merge37, !dbg !19

else36:                                           ; preds = %while.body23
  br label %while.end24, !dbg !18

merge37:                                          ; preds = %post.break40, %then35
  %ifval41 = phi i64 [ %sub39, %then35 ], [ 0, %post.break40 ], !dbg !18
  br label %while.cond22, !dbg !18

post.break40:                                     ; No predecessors!
  br label %merge37, !dbg !18

then46:                                           ; preds = %while.end24
  %end49 = load i64, ptr %end, align 8, !dbg !18
  %s50 = load ptr, ptr %s, align 8, !dbg !18
  %v.i6451 = ptrtoint ptr %s50 to i64, !dbg !18
  %call52 = call i64 @len(i64 %v.i6451), !dbg !18
  %eq53 = icmp eq i64 %end49, %call52, !dbg !18
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !18
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !18
  br i1 %cond55, label %then56, label %else57, !dbg !18

else47:                                           ; preds = %while.end24
  br label %merge48, !dbg !20

merge48:                                          ; preds = %else47, %merge58
  %ifval62 = phi i64 [ 0, %merge58 ], [ 0, %else47 ], !dbg !20
  %s63 = load ptr, ptr %s, align 8, !dbg !21
  %v.i6464 = ptrtoint ptr %s63 to i64, !dbg !21
  %start65 = load i64, ptr %start, align 8, !dbg !21
  %end66 = load i64, ptr %end, align 8, !dbg !21
  %call67 = call ptr @slice(i64 %v.i6464, i64 %start65, i64 %end66), !dbg !21
  %r.nat = ptrtoint ptr %call67 to i64, !dbg !21
  %ret.ptr68 = inttoptr i64 %r.nat to ptr, !dbg !21
  ret ptr %ret.ptr68, !dbg !21

then56:                                           ; preds = %then46
  %s59 = load ptr, ptr %s, align 8, !dbg !20
  %v.i6460 = ptrtoint ptr %s59 to i64, !dbg !20
  %ret.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !20
  ret ptr %ret.ptr61, !dbg !20

else57:                                           ; preds = %then46
  br label %merge58, !dbg !20

merge58:                                          ; preds = %else57
  br label %merge48, !dbg !20
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define i64 @FeatureFlag.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %name, !dbg !21
}

define i64 @FeatureFlag.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureFlag.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %description = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %description, !dbg !21
}

define i64 @FeatureFlag.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureFlag.__field_get_default_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %default_enabled = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %default_enabled, !dbg !21
}

define i64 @FeatureFlag.__field_set_default_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureFlag.__field_get_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  %enabled = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %enabled, !dbg !21
}

define i64 @FeatureFlag.__field_set_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureFlag.__field_get_requires(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  %requires = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %requires, !dbg !21
}

define i64 @FeatureFlag.__field_set_requires(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureFlag.__field_get_conflicts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !21
  %conflicts = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %conflicts, !dbg !21
}

define i64 @FeatureFlag.__field_set_conflicts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildTarget.__field_get_arch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %arch = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %arch, !dbg !21
}

define i64 @BuildTarget.__field_set_arch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildTarget.__field_get_os(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %os = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %os, !dbg !21
}

define i64 @BuildTarget.__field_set_os(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildTarget.__field_get_cpu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %cpu = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %cpu, !dbg !21
}

define i64 @BuildTarget.__field_set_cpu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildTarget.__field_get_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  %abi = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %abi, !dbg !21
}

define i64 @BuildTarget.__field_set_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildTarget.__field_get_vendor(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  %vendor = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %vendor, !dbg !21
}

define i64 @BuildTarget.__field_set_vendor(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %features = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %features, !dbg !21
}

define i64 @BuildConfig.__field_set_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %target = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %target, !dbg !21
}

define i64 @BuildConfig.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_opt_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %opt_level = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %opt_level, !dbg !21
}

define i64 @BuildConfig.__field_set_opt_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_debug_info(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  %debug_info = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %debug_info, !dbg !21
}

define i64 @BuildConfig.__field_set_debug_info(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_lto(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  %lto = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %lto, !dbg !21
}

define i64 @BuildConfig.__field_set_lto(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @BuildConfig.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !21
  %profile_name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %profile_name, !dbg !21
}

define i64 @BuildConfig.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ConfigError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %message = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %message, !dbg !21
}

define i64 @ConfigError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ConfigError.__field_get_line_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %line_num, !dbg !21
}

define i64 @ConfigError.__field_set_line_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ConfigEntry.__field_get_key(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %key = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %key, !dbg !21
}

define i64 @ConfigEntry.__field_set_key(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ConfigEntry.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %value = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %value, !dbg !21
}

define i64 @ConfigEntry.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @ConfigEntry.__field_get_section(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %section = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %section, !dbg !21
}

define i64 @ConfigEntry.__field_set_section(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureResolution.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  %name = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %name, !dbg !21
}

define i64 @FeatureResolution.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureResolution.__field_get_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  %enabled = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %enabled, !dbg !21
}

define i64 @FeatureResolution.__field_set_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define i64 @FeatureResolution.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  %reason = load i64, ptr %f.ptr, align 8, !dbg !21
  ret i64 %reason, !dbg !21
}

define i64 @FeatureResolution.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !21
  store i64 %1, ptr %f.ptr, align 8, !dbg !21
  ret i64 0, !dbg !21
}

define ptr @create_default_target() !dbg !22 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !23
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !23
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23
}

declare noalias ptr @malloc(i32)

define ptr @create_build_config() !dbg !24 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %call = call i64 @List.new(), !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 %call, ptr %field, align 8, !dbg !25
  %call1 = call ptr @create_default_target(), !dbg !25
  %r.nat = ptrtoint ptr %call1 to i64, !dbg !25
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 %r.nat, ptr %field2, align 8, !dbg !25
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 0, ptr %field3, align 8, !dbg !25
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !25
  store i64 1, ptr %field4, align 8, !dbg !25
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !25
  store i64 0, ptr %field5, align 8, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

declare i64 @List.new()

define ptr @create_feature(ptr %0, ptr %1, i1 %2) !dbg !26 {
entry:
  %name = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %name, align 8, !dbg !25
  %desc = alloca ptr, align 8, !dbg !25
  store ptr %1, ptr %desc, align 8, !dbg !25
  %default_on = alloca i64, align 8, !dbg !25
  %p.nat = zext i1 %2 to i64, !dbg !25
  store i64 %p.nat, ptr %default_on, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %name1 = load ptr, ptr %name, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %v.i64, ptr %field, align 8, !dbg !27
  %desc2 = load ptr, ptr %desc, align 8, !dbg !27
  %v.i643 = ptrtoint ptr %desc2 to i64, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %v.i643, ptr %field4, align 8, !dbg !27
  %default_on5 = load i64, ptr %default_on, align 8, !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %default_on5, ptr %field6, align 8, !dbg !27
  %default_on7 = load i64, ptr %default_on, align 8, !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %default_on7, ptr %field8, align 8, !dbg !27
  %call = call i64 @List.new(), !dbg !27
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %call, ptr %field9, align 8, !dbg !27
  %call10 = call i64 @List.new(), !dbg !27
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 %call10, ptr %field11, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

define void @add_feature(ptr %0, ptr %1) !dbg !28 {
entry:
  %config = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %config, align 8, !dbg !27
  %feature = alloca ptr, align 8, !dbg !27
  store ptr %1, ptr %feature, align 8, !dbg !27
  %config1 = load ptr, ptr %config, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !27
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %features = load i64, ptr %field, align 8, !dbg !27
  %feature2 = load ptr, ptr %feature, align 8, !dbg !27
  %v.i643 = ptrtoint ptr %feature2 to i64, !dbg !27
  %call = call i64 @List.push(i64 %features, i64 %v.i643), !dbg !27
  ret void, !dbg !27
}

declare i64 @List.push(i64, i64)

define i1 @set_feature(ptr %0, ptr %1, i1 %2) !dbg !29 {
entry:
  %config = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %config, align 8, !dbg !27
  %name = alloca ptr, align 8, !dbg !27
  store ptr %1, ptr %name, align 8, !dbg !27
  %enabled = alloca i64, align 8, !dbg !27
  %p.nat = zext i1 %2 to i64, !dbg !27
  store i64 %p.nat, ptr %enabled, align 8, !dbg !27
  %found = alloca i64, align 8, !dbg !36
  store i64 0, ptr %found, align 8, !dbg !36
    #dbg_declare(ptr %found, !31, !DIExpression(), !37)
  %new_list = alloca i64, align 8, !dbg !38
  %call = call i64 @List.new(), !dbg !38
  store i64 %call, ptr %new_list, align 8, !dbg !38
    #dbg_declare(ptr %new_list, !32, !DIExpression(), !39)
  %i = alloca i64, align 8, !dbg !40
  store i64 0, ptr %i, align 8, !dbg !40
    #dbg_declare(ptr %i, !33, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !42
  %config2 = load ptr, ptr %config, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !42
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %features = load i64, ptr %field, align 8, !dbg !42
  %call3 = call i64 @List.len(i64 %features), !dbg !42
  %lt = icmp slt i64 %i1, %call3, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %config4 = load ptr, ptr %config, align 8, !dbg !43
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !43
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !43
  %features8 = load i64, ptr %field7, align 8, !dbg !43
  %i9 = load i64, ptr %i, align 8, !dbg !43
  %call10 = call i64 @List.get(i64 %features8, i64 %i9), !dbg !43
  %f = alloca i64, align 8, !dbg !43
  store i64 %call10, ptr %f, align 8, !dbg !43
    #dbg_declare(ptr %f, !34, !DIExpression(), !44)
  %f.ptr = inttoptr i64 %call10 to ptr, !dbg !43
  %fget = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr), !dbg !43
  %name11 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !43
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6412), !dbg !43
  %cond13 = trunc i64 %streq to i1, !dbg !43
  br i1 %cond13, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  %found38 = load i64, ptr %found, align 8, !dbg !45
  %cond39 = trunc i64 %found38 to i1, !dbg !45
  br i1 %cond39, label %then40, label %else41, !dbg !45

then:                                             ; preds = %while.body
  store i64 1, ptr %found, align 8, !dbg !46
  %updated = alloca ptr, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %f.ptr14 = inttoptr i64 %call10 to ptr, !dbg !47
  %fget15 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr14), !dbg !47
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %fget15, ptr %field16, align 8, !dbg !47
  %f.ptr17 = inttoptr i64 %call10 to ptr, !dbg !47
  %fget18 = call i64 @FeatureFlag.__field_get_description(ptr %f.ptr17), !dbg !47
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %fget18, ptr %field19, align 8, !dbg !47
  %f.ptr20 = inttoptr i64 %call10 to ptr, !dbg !47
  %fget21 = call i64 @FeatureFlag.__field_get_default_enabled(ptr %f.ptr20), !dbg !47
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %fget21, ptr %field22, align 8, !dbg !47
  %enabled23 = load i64, ptr %enabled, align 8, !dbg !47
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 %enabled23, ptr %field24, align 8, !dbg !47
  %f.ptr25 = inttoptr i64 %call10 to ptr, !dbg !47
  %fget26 = call i64 @FeatureFlag.__field_get_requires(ptr %f.ptr25), !dbg !47
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 %fget26, ptr %field27, align 8, !dbg !47
  %f.ptr28 = inttoptr i64 %call10 to ptr, !dbg !47
  %fget29 = call i64 @FeatureFlag.__field_get_conflicts(ptr %f.ptr28), !dbg !47
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 %fget29, ptr %field30, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  store i64 %struct.i64, ptr %updated, align 8, !dbg !47
    #dbg_declare(ptr %updated, !35, !DIExpression(), !48)
  %new_list31 = load i64, ptr %new_list, align 8, !dbg !47
  %updated32 = load ptr, ptr %updated, align 8, !dbg !47
  %v.i6433 = ptrtoint ptr %updated32 to i64, !dbg !47
  %call34 = call i64 @List.push(i64 %new_list31, i64 %v.i6433), !dbg !47
  br label %merge, !dbg !47

else:                                             ; preds = %while.body
  %new_list35 = load i64, ptr %new_list, align 8, !dbg !47
  %call36 = call i64 @List.push(i64 %new_list35, i64 %call10), !dbg !47
  br label %merge, !dbg !47

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call34, %then ], [ %call36, %else ], !dbg !47
  %i37 = load i64, ptr %i, align 8, !dbg !45
  %add = add i64 %i37, 1, !dbg !45
  store i64 %add, ptr %i, align 8, !dbg !45
  br label %while.cond, !dbg !45

then40:                                           ; preds = %while.end
  %new_list43 = load i64, ptr %new_list, align 8, !dbg !49
  %config44 = load ptr, ptr %config, align 8, !dbg !49
  %v.i6445 = ptrtoint ptr %config44 to i64, !dbg !49
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !49
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !49
  store i64 %new_list43, ptr %field47, align 8, !dbg !49
  br label %merge42, !dbg !49

else41:                                           ; preds = %while.end
  br label %merge42, !dbg !49

merge42:                                          ; preds = %else41, %then40
  %ifval48 = phi i64 [ %new_list43, %then40 ], [ 0, %else41 ], !dbg !49
  %found49 = load i64, ptr %found, align 8, !dbg !50
  %r.i1 = trunc i64 %found49 to i1, !dbg !50
  ret i1 %r.i1, !dbg !50
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @is_feature_enabled(ptr %0, ptr %1) !dbg !51 {
entry:
  %config = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %config, align 8, !dbg !50
  %name = alloca ptr, align 8, !dbg !50
  store ptr %1, ptr %name, align 8, !dbg !50
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55
    #dbg_declare(ptr %i, !53, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !57
  %config2 = load ptr, ptr %config, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %features = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @List.len(i64 %features), !dbg !57
  %lt = icmp slt i64 %i1, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %config3 = load ptr, ptr %config, align 8, !dbg !58
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !58
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !58
  %features7 = load i64, ptr %field6, align 8, !dbg !58
  %i8 = load i64, ptr %i, align 8, !dbg !58
  %call9 = call i64 @List.get(i64 %features7, i64 %i8), !dbg !58
  %f = alloca i64, align 8, !dbg !58
  store i64 %call9, ptr %f, align 8, !dbg !58
    #dbg_declare(ptr %f, !54, !DIExpression(), !59)
  %f.ptr = inttoptr i64 %call9 to ptr, !dbg !58
  %fget = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr), !dbg !58
  %name10 = load ptr, ptr %name, align 8, !dbg !58
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !58
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !58
  %cond12 = trunc i64 %streq to i1, !dbg !58
  br i1 %cond12, label %then, label %else, !dbg !58

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !60

then:                                             ; preds = %while.body
  %f.ptr13 = inttoptr i64 %call9 to ptr, !dbg !61
  %fget14 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr13), !dbg !61
  %r.i1 = trunc i64 %fget14 to i1, !dbg !61
  ret i1 %r.i1, !dbg !61

else:                                             ; preds = %while.body
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %i15 = load i64, ptr %i, align 8, !dbg !62
  %add = add i64 %i15, 1, !dbg !62
  store i64 %add, ptr %i, align 8, !dbg !62
  br label %while.cond, !dbg !62
}

define ptr @resolve_features(ptr %0) !dbg !63 {
entry:
  %config = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %config, align 8, !dbg !60
  %results = alloca i64, align 8, !dbg !86
  %call = call i64 @List.new(), !dbg !86
  store i64 %call, ptr %results, align 8, !dbg !86
    #dbg_declare(ptr %results, !65, !DIExpression(), !87)
  %enabled_names = alloca i64, align 8, !dbg !88
  %call1 = call i64 @List.new(), !dbg !88
  store i64 %call1, ptr %enabled_names, align 8, !dbg !88
    #dbg_declare(ptr %enabled_names, !66, !DIExpression(), !89)
  %i = alloca i64, align 8, !dbg !90
  store i64 0, ptr %i, align 8, !dbg !90
    #dbg_declare(ptr %i, !67, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !92
  %config3 = load ptr, ptr %config, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !92
  %features = load i64, ptr %field, align 8, !dbg !92
  %call4 = call i64 @List.len(i64 %features), !dbg !92
  %lt = icmp slt i64 %i2, %call4, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %config5 = load ptr, ptr %config, align 8, !dbg !93
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !93
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !93
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !93
  %features9 = load i64, ptr %field8, align 8, !dbg !93
  %i10 = load i64, ptr %i, align 8, !dbg !93
  %call11 = call i64 @List.get(i64 %features9, i64 %i10), !dbg !93
  %f = alloca i64, align 8, !dbg !93
  store i64 %call11, ptr %f, align 8, !dbg !93
    #dbg_declare(ptr %f, !68, !DIExpression(), !94)
  %results12 = load i64, ptr %results, align 8, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %f.ptr = inttoptr i64 %call11 to ptr, !dbg !93
  %fget = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr), !dbg !93
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 %fget, ptr %field13, align 8, !dbg !93
  %f.ptr14 = inttoptr i64 %call11 to ptr, !dbg !93
  %fget15 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr14), !dbg !93
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 %fget15, ptr %field16, align 8, !dbg !93
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %call18 = call i64 @List.push(i64 %results12, i64 %struct.i64), !dbg !93
  %f.ptr19 = inttoptr i64 %call11 to ptr, !dbg !93
  %fget20 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr19), !dbg !93
  %cond21 = trunc i64 %fget20 to i1, !dbg !93
  br i1 %cond21, label %then, label %else, !dbg !93

while.end:                                        ; preds = %while.cond
  %changed = alloca i64, align 8, !dbg !95
  store i64 1, ptr %changed, align 8, !dbg !95
    #dbg_declare(ptr %changed, !69, !DIExpression(), !96)
  br label %while.cond27, !dbg !97

then:                                             ; preds = %while.body
  %enabled_names22 = load i64, ptr %enabled_names, align 8, !dbg !93
  %f.ptr23 = inttoptr i64 %call11 to ptr, !dbg !93
  %fget24 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr23), !dbg !93
  %call25 = call i64 @List.push(i64 %enabled_names22, i64 %fget24), !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %while.body
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call25, %then ], [ 0, %else ], !dbg !93
  %i26 = load i64, ptr %i, align 8, !dbg !98
  %add = add i64 %i26, 1, !dbg !98
  store i64 %add, ptr %i, align 8, !dbg !98
  br label %while.cond, !dbg !98

while.cond27:                                     ; preds = %while.end34, %while.end
  %changed30 = load i64, ptr %changed, align 8, !dbg !97
  %cond31 = trunc i64 %changed30 to i1, !dbg !97
  br i1 %cond31, label %while.body28, label %while.end29, !dbg !97

while.body28:                                     ; preds = %while.cond27
  store i64 0, ptr %changed, align 8, !dbg !99
  %fi = alloca i64, align 8, !dbg !100
  store i64 0, ptr %fi, align 8, !dbg !100
    #dbg_declare(ptr %fi, !70, !DIExpression(), !101)
  br label %while.cond32, !dbg !102

while.end29:                                      ; preds = %while.cond27
  %ri2 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %ri2, align 8, !dbg !103
    #dbg_declare(ptr %ri2, !81, !DIExpression(), !104)
  br label %while.cond156, !dbg !105

while.cond32:                                     ; preds = %merge61, %while.body28
  %fi35 = load i64, ptr %fi, align 8, !dbg !102
  %config36 = load ptr, ptr %config, align 8, !dbg !102
  %v.i6437 = ptrtoint ptr %config36 to i64, !dbg !102
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !102
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !102
  %features40 = load i64, ptr %field39, align 8, !dbg !102
  %call41 = call i64 @List.len(i64 %features40), !dbg !102
  %lt42 = icmp slt i64 %fi35, %call41, !dbg !102
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !102
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !102
  br i1 %cond44, label %while.body33, label %while.end34, !dbg !102

while.body33:                                     ; preds = %while.cond32
  %config45 = load ptr, ptr %config, align 8, !dbg !106
  %v.i6446 = ptrtoint ptr %config45 to i64, !dbg !106
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !106
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !106
  %features49 = load i64, ptr %field48, align 8, !dbg !106
  %fi50 = load i64, ptr %fi, align 8, !dbg !106
  %call51 = call i64 @List.get(i64 %features49, i64 %fi50), !dbg !106
  %f52 = alloca i64, align 8, !dbg !106
  store i64 %call51, ptr %f52, align 8, !dbg !106
    #dbg_declare(ptr %f52, !71, !DIExpression(), !107)
  %results53 = load i64, ptr %results, align 8, !dbg !108
  %fi54 = load i64, ptr %fi, align 8, !dbg !108
  %call55 = call i64 @List.get(i64 %results53, i64 %fi54), !dbg !108
  %cur = alloca i64, align 8, !dbg !108
  store i64 %call55, ptr %cur, align 8, !dbg !108
    #dbg_declare(ptr %cur, !72, !DIExpression(), !109)
  %f.ptr56 = inttoptr i64 %call55 to ptr, !dbg !108
  %fget57 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr56), !dbg !108
  %cond58 = trunc i64 %fget57 to i1, !dbg !108
  br i1 %cond58, label %then59, label %else60, !dbg !108

while.end34:                                      ; preds = %while.cond32
  br label %while.cond27, !dbg !110

then59:                                           ; preds = %while.body33
  %ri = alloca i64, align 8, !dbg !111
  store i64 0, ptr %ri, align 8, !dbg !111
    #dbg_declare(ptr %ri, !73, !DIExpression(), !112)
  %deps_ok = alloca i64, align 8, !dbg !113
  store i64 1, ptr %deps_ok, align 8, !dbg !113
    #dbg_declare(ptr %deps_ok, !74, !DIExpression(), !114)
  %missing_dep = alloca ptr, align 8, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %missing_dep, align 8, !dbg !115
    #dbg_declare(ptr %missing_dep, !75, !DIExpression(), !116)
  br label %while.cond62, !dbg !117

else60:                                           ; preds = %while.body33
  br label %merge61, !dbg !118

merge61:                                          ; preds = %else60, %merge116
  %ifval153 = phi i64 [ %ifval152, %merge116 ], [ 0, %else60 ], !dbg !118
  %fi154 = load i64, ptr %fi, align 8, !dbg !110
  %add155 = add i64 %fi154, 1, !dbg !110
  store i64 %add155, ptr %fi, align 8, !dbg !110
  br label %while.cond32, !dbg !110

while.cond62:                                     ; preds = %merge106, %then59
  %ri65 = load i64, ptr %ri, align 8, !dbg !117
  %f.ptr66 = inttoptr i64 %call51 to ptr, !dbg !117
  %fget67 = call i64 @FeatureFlag.__field_get_requires(ptr %f.ptr66), !dbg !117
  %call68 = call i64 @List.len(i64 %fget67), !dbg !117
  %lt69 = icmp slt i64 %ri65, %call68, !dbg !117
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !117
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !117
  br i1 %cond71, label %while.body63, label %while.end64, !dbg !117

while.body63:                                     ; preds = %while.cond62
  %f.ptr72 = inttoptr i64 %call51 to ptr, !dbg !119
  %fget73 = call i64 @FeatureFlag.__field_get_requires(ptr %f.ptr72), !dbg !119
  %ri74 = load i64, ptr %ri, align 8, !dbg !119
  %call75 = call i64 @Map.get(i64 %fget73, i64 %ri74), !dbg !119
  %req = alloca i64, align 8, !dbg !119
  store i64 %call75, ptr %req, align 8, !dbg !119
    #dbg_declare(ptr %req, !76, !DIExpression(), !120)
  %found_enabled = alloca i64, align 8, !dbg !121
  store i64 0, ptr %found_enabled, align 8, !dbg !121
    #dbg_declare(ptr %found_enabled, !77, !DIExpression(), !122)
  %si = alloca i64, align 8, !dbg !123
  store i64 0, ptr %si, align 8, !dbg !123
    #dbg_declare(ptr %si, !78, !DIExpression(), !124)
  br label %while.cond76, !dbg !125

while.end64:                                      ; preds = %while.cond62
  %deps_ok110 = load i64, ptr %deps_ok, align 8, !dbg !126
  %not.cmp111 = icmp eq i64 %deps_ok110, 0, !dbg !126
  %not112 = zext i1 %not.cmp111 to i64, !dbg !126
  %cond113 = trunc i64 %not112 to i1, !dbg !126
  br i1 %cond113, label %then114, label %else115, !dbg !126

while.cond76:                                     ; preds = %merge98, %while.body63
  %si79 = load i64, ptr %si, align 8, !dbg !125
  %results80 = load i64, ptr %results, align 8, !dbg !125
  %call81 = call i64 @List.len(i64 %results80), !dbg !125
  %lt82 = icmp slt i64 %si79, %call81, !dbg !125
  %lt.i6483 = zext i1 %lt82 to i64, !dbg !125
  %cond84 = trunc i64 %lt.i6483 to i1, !dbg !125
  br i1 %cond84, label %while.body77, label %while.end78, !dbg !125

while.body77:                                     ; preds = %while.cond76
  %results85 = load i64, ptr %results, align 8, !dbg !125
  %si86 = load i64, ptr %si, align 8, !dbg !125
  %call87 = call i64 @List.get(i64 %results85, i64 %si86), !dbg !125
  %f.ptr88 = inttoptr i64 %call87 to ptr, !dbg !125
  %fget89 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr88), !dbg !125
  %streq = call i64 @str_eq(i64 %fget89, i64 %call75), !dbg !125
  %and.l = trunc i64 %streq to i1, !dbg !125
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !125

while.end78:                                      ; preds = %while.cond76
  %found_enabled102 = load i64, ptr %found_enabled, align 8, !dbg !127
  %not.cmp = icmp eq i64 %found_enabled102, 0, !dbg !127
  %not = zext i1 %not.cmp to i64, !dbg !127
  %cond103 = trunc i64 %not to i1, !dbg !127
  br i1 %cond103, label %then104, label %else105, !dbg !127

and.rhs:                                          ; preds = %while.body77
  %results90 = load i64, ptr %results, align 8, !dbg !125
  %si91 = load i64, ptr %si, align 8, !dbg !125
  %call92 = call i64 @List.get(i64 %results90, i64 %si91), !dbg !125
  %f.ptr93 = inttoptr i64 %call92 to ptr, !dbg !125
  %fget94 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr93), !dbg !125
  %and.r = trunc i64 %fget94 to i1, !dbg !125
  br label %and.merge, !dbg !125

and.merge:                                        ; preds = %and.rhs, %while.body77
  %and = phi i64 [ 0, %while.body77 ], [ %fget94, %and.rhs ], !dbg !125
  %cond95 = trunc i64 %and to i1, !dbg !125
  br i1 %cond95, label %then96, label %else97, !dbg !125

then96:                                           ; preds = %and.merge
  store i64 1, ptr %found_enabled, align 8, !dbg !128
  br label %merge98, !dbg !128

else97:                                           ; preds = %and.merge
  br label %merge98, !dbg !128

merge98:                                          ; preds = %else97, %then96
  %ifval99 = phi i64 [ 1, %then96 ], [ 0, %else97 ], !dbg !128
  %si100 = load i64, ptr %si, align 8, !dbg !127
  %add101 = add i64 %si100, 1, !dbg !127
  store i64 %add101, ptr %si, align 8, !dbg !127
  br label %while.cond76, !dbg !127

then104:                                          ; preds = %while.end78
  store i64 0, ptr %deps_ok, align 8, !dbg !129
  store i64 %call75, ptr %missing_dep, align 8, !dbg !130
  br label %merge106, !dbg !130

else105:                                          ; preds = %while.end78
  br label %merge106, !dbg !130

merge106:                                         ; preds = %else105, %then104
  %ifval107 = phi i64 [ %call75, %then104 ], [ 0, %else105 ], !dbg !130
  %ri108 = load i64, ptr %ri, align 8, !dbg !126
  %add109 = add i64 %ri108, 1, !dbg !126
  store i64 %add109, ptr %ri, align 8, !dbg !126
  br label %while.cond62, !dbg !126

then114:                                          ; preds = %while.end64
  %new_results = alloca i64, align 8, !dbg !131
  %call117 = call i64 @List.new(), !dbg !131
  store i64 %call117, ptr %new_results, align 8, !dbg !131
    #dbg_declare(ptr %new_results, !79, !DIExpression(), !132)
  %ni = alloca i64, align 8, !dbg !133
  store i64 0, ptr %ni, align 8, !dbg !133
    #dbg_declare(ptr %ni, !80, !DIExpression(), !134)
  br label %while.cond118, !dbg !135

else115:                                          ; preds = %while.end64
  br label %merge116, !dbg !118

merge116:                                         ; preds = %else115, %while.end120
  %ifval152 = phi i64 [ 1, %while.end120 ], [ 0, %else115 ], !dbg !118
  br label %merge61, !dbg !118

while.cond118:                                    ; preds = %merge132, %then114
  %ni121 = load i64, ptr %ni, align 8, !dbg !135
  %results122 = load i64, ptr %results, align 8, !dbg !135
  %call123 = call i64 @List.len(i64 %results122), !dbg !135
  %lt124 = icmp slt i64 %ni121, %call123, !dbg !135
  %lt.i64125 = zext i1 %lt124 to i64, !dbg !135
  %cond126 = trunc i64 %lt.i64125 to i1, !dbg !135
  br i1 %cond126, label %while.body119, label %while.end120, !dbg !135

while.body119:                                    ; preds = %while.cond118
  %ni127 = load i64, ptr %ni, align 8, !dbg !135
  %fi128 = load i64, ptr %fi, align 8, !dbg !135
  %eq = icmp eq i64 %ni127, %fi128, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond129 = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond129, label %then130, label %else131, !dbg !135

while.end120:                                     ; preds = %while.cond118
  %new_results151 = load i64, ptr %new_results, align 8, !dbg !136
  store i64 %new_results151, ptr %results, align 8, !dbg !136
  store i64 1, ptr %changed, align 8, !dbg !118
  br label %merge116, !dbg !118

then130:                                          ; preds = %while.body119
  %new_results133 = load i64, ptr %new_results, align 8, !dbg !135
  %struct134 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !135
  %f.ptr135 = inttoptr i64 %call51 to ptr, !dbg !135
  %fget136 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr135), !dbg !135
  %field137 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 0, !dbg !135
  store i64 %fget136, ptr %field137, align 8, !dbg !135
  %field138 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 1, !dbg !135
  store i64 0, ptr %field138, align 8, !dbg !135
  %missing_dep139 = load ptr, ptr %missing_dep, align 8, !dbg !135
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %missing_dep139), !dbg !135
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !135
  %field140 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 2, !dbg !135
  store i64 %concat.i64, ptr %field140, align 8, !dbg !135
  %struct.i64141 = ptrtoint ptr %struct134 to i64, !dbg !135
  %call142 = call i64 @List.push(i64 %new_results133, i64 %struct.i64141), !dbg !135
  br label %merge132, !dbg !135

else131:                                          ; preds = %while.body119
  %new_results143 = load i64, ptr %new_results, align 8, !dbg !135
  %results144 = load i64, ptr %results, align 8, !dbg !135
  %ni145 = load i64, ptr %ni, align 8, !dbg !135
  %call146 = call i64 @List.get(i64 %results144, i64 %ni145), !dbg !135
  %call147 = call i64 @List.push(i64 %new_results143, i64 %call146), !dbg !135
  br label %merge132, !dbg !135

merge132:                                         ; preds = %else131, %then130
  %ifval148 = phi i64 [ %call142, %then130 ], [ %call147, %else131 ], !dbg !135
  %ni149 = load i64, ptr %ni, align 8, !dbg !137
  %add150 = add i64 %ni149, 1, !dbg !137
  store i64 %add150, ptr %ni, align 8, !dbg !137
  br label %while.cond118, !dbg !137

while.cond156:                                    ; preds = %merge176, %while.end29
  %ri2159 = load i64, ptr %ri2, align 8, !dbg !105
  %results160 = load i64, ptr %results, align 8, !dbg !105
  %call161 = call i64 @List.len(i64 %results160), !dbg !105
  %lt162 = icmp slt i64 %ri2159, %call161, !dbg !105
  %lt.i64163 = zext i1 %lt162 to i64, !dbg !105
  %cond164 = trunc i64 %lt.i64163 to i1, !dbg !105
  br i1 %cond164, label %while.body157, label %while.end158, !dbg !105

while.body157:                                    ; preds = %while.cond156
  %results165 = load i64, ptr %results, align 8, !dbg !138
  %ri2166 = load i64, ptr %ri2, align 8, !dbg !138
  %call167 = call i64 @List.get(i64 %results165, i64 %ri2166), !dbg !138
  %r = alloca i64, align 8, !dbg !138
  store i64 %call167, ptr %r, align 8, !dbg !138
    #dbg_declare(ptr %r, !82, !DIExpression(), !139)
  %f.ptr168 = inttoptr i64 %call167 to ptr, !dbg !138
  %fget169 = call i64 @FeatureResolution.__field_get_reason(ptr %f.ptr168), !dbg !138
  %call170 = call i64 @List.len(i64 %fget169), !dbg !138
  %eq171 = icmp eq i64 %call170, 0, !dbg !138
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !138
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !138
  br i1 %cond173, label %then174, label %else175, !dbg !138

while.end158:                                     ; preds = %while.cond156
  %results227 = load i64, ptr %results, align 8, !dbg !140
  %ret.ptr = inttoptr i64 %results227 to ptr, !dbg !140
  ret ptr %ret.ptr, !dbg !140

then174:                                          ; preds = %while.body157
  %new_results2 = alloca i64, align 8, !dbg !141
  %call177 = call i64 @List.new(), !dbg !141
  store i64 %call177, ptr %new_results2, align 8, !dbg !141
    #dbg_declare(ptr %new_results2, !83, !DIExpression(), !142)
  %ni2 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %ni2, align 8, !dbg !143
    #dbg_declare(ptr %ni2, !84, !DIExpression(), !144)
  br label %while.cond178, !dbg !145

else175:                                          ; preds = %while.body157
  br label %merge176, !dbg !146

merge176:                                         ; preds = %else175, %while.end180
  %ifval224 = phi i64 [ %new_results2223, %while.end180 ], [ 0, %else175 ], !dbg !146
  %ri2225 = load i64, ptr %ri2, align 8, !dbg !147
  %add226 = add i64 %ri2225, 1, !dbg !147
  store i64 %add226, ptr %ri2, align 8, !dbg !147
  br label %while.cond156, !dbg !147

while.cond178:                                    ; preds = %merge194, %then174
  %ni2181 = load i64, ptr %ni2, align 8, !dbg !145
  %results182 = load i64, ptr %results, align 8, !dbg !145
  %call183 = call i64 @List.len(i64 %results182), !dbg !145
  %lt184 = icmp slt i64 %ni2181, %call183, !dbg !145
  %lt.i64185 = zext i1 %lt184 to i64, !dbg !145
  %cond186 = trunc i64 %lt.i64185 to i1, !dbg !145
  br i1 %cond186, label %while.body179, label %while.end180, !dbg !145

while.body179:                                    ; preds = %while.cond178
  %ni2187 = load i64, ptr %ni2, align 8, !dbg !145
  %ri2188 = load i64, ptr %ri2, align 8, !dbg !145
  %eq189 = icmp eq i64 %ni2187, %ri2188, !dbg !145
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !145
  %cond191 = trunc i64 %eq.i64190 to i1, !dbg !145
  br i1 %cond191, label %then192, label %else193, !dbg !145

while.end180:                                     ; preds = %while.cond178
  %new_results2223 = load i64, ptr %new_results2, align 8, !dbg !146
  store i64 %new_results2223, ptr %results, align 8, !dbg !146
  br label %merge176, !dbg !146

then192:                                          ; preds = %while.body179
  %reason = alloca ptr, align 8, !dbg !148
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !148
    #dbg_declare(ptr %reason, !85, !DIExpression(), !149)
  %f.ptr195 = inttoptr i64 %call167 to ptr, !dbg !148
  %fget196 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr195), !dbg !148
  %cond197 = trunc i64 %fget196 to i1, !dbg !148
  br i1 %cond197, label %then198, label %else199, !dbg !148

else193:                                          ; preds = %while.body179
  %new_results2215 = load i64, ptr %new_results2, align 8, !dbg !150
  %results216 = load i64, ptr %results, align 8, !dbg !150
  %ni2217 = load i64, ptr %ni2, align 8, !dbg !150
  %call218 = call i64 @List.get(i64 %results216, i64 %ni2217), !dbg !150
  %call219 = call i64 @List.push(i64 %new_results2215, i64 %call218), !dbg !150
  br label %merge194, !dbg !150

merge194:                                         ; preds = %else193, %merge200
  %ifval220 = phi i64 [ %call214, %merge200 ], [ %call219, %else193 ], !dbg !150
  %ni2221 = load i64, ptr %ni2, align 8, !dbg !151
  %add222 = add i64 %ni2221, 1, !dbg !151
  store i64 %add222, ptr %ni2, align 8, !dbg !151
  br label %while.cond178, !dbg !151

then198:                                          ; preds = %then192
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !150
  br label %merge200, !dbg !150

else199:                                          ; preds = %then192
  br label %merge200, !dbg !150

merge200:                                         ; preds = %else199, %then198
  %ifval201 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), %then198 ], [ 0, %else199 ], !dbg !150
  %new_results2202 = load i64, ptr %new_results2, align 8, !dbg !150
  %struct203 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %f.ptr204 = inttoptr i64 %call167 to ptr, !dbg !150
  %fget205 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr204), !dbg !150
  %field206 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct203, i32 0, i32 0, !dbg !150
  store i64 %fget205, ptr %field206, align 8, !dbg !150
  %f.ptr207 = inttoptr i64 %call167 to ptr, !dbg !150
  %fget208 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr207), !dbg !150
  %field209 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct203, i32 0, i32 1, !dbg !150
  store i64 %fget208, ptr %field209, align 8, !dbg !150
  %reason210 = load ptr, ptr %reason, align 8, !dbg !150
  %v.i64211 = ptrtoint ptr %reason210 to i64, !dbg !150
  %field212 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct203, i32 0, i32 2, !dbg !150
  store i64 %v.i64211, ptr %field212, align 8, !dbg !150
  %struct.i64213 = ptrtoint ptr %struct203 to i64, !dbg !150
  %call214 = call i64 @List.push(i64 %new_results2202, i64 %struct.i64213), !dbg !150
  br label %merge194, !dbg !150
}

declare i64 @Map.get(i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @validate_features(ptr %0) !dbg !152 {
entry:
  %config = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %config, align 8, !dbg !140
  %i = alloca i64, align 8, !dbg !159
  store i64 0, ptr %i, align 8, !dbg !159
    #dbg_declare(ptr %i, !154, !DIExpression(), !160)
  br label %while.cond, !dbg !161

while.cond:                                       ; preds = %while.end42, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !161
  %config2 = load ptr, ptr %config, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !161
  %features = load i64, ptr %field, align 8, !dbg !161
  %call = call i64 @List.len(i64 %features), !dbg !161
  %lt = icmp slt i64 %i1, %call, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %cond = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %cond, label %while.body, label %while.end, !dbg !161

while.body:                                       ; preds = %while.cond
  %config3 = load ptr, ptr %config, align 8, !dbg !162
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !162
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !162
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !162
  %features7 = load i64, ptr %field6, align 8, !dbg !162
  %i8 = load i64, ptr %i, align 8, !dbg !162
  %call9 = call i64 @List.get(i64 %features7, i64 %i8), !dbg !162
  %f = alloca i64, align 8, !dbg !162
  store i64 %call9, ptr %f, align 8, !dbg !162
    #dbg_declare(ptr %f, !155, !DIExpression(), !163)
  %f.ptr = inttoptr i64 %call9 to ptr, !dbg !162
  %fget = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr), !dbg !162
  %not.cmp = icmp eq i64 %fget, 0, !dbg !162
  %not = zext i1 %not.cmp to i64, !dbg !162
  %cond10 = trunc i64 %not to i1, !dbg !162
  br i1 %cond10, label %then, label %else, !dbg !162

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !164

then:                                             ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !165
  %add = add i64 %i11, 1, !dbg !165
  store i64 %add, ptr %i, align 8, !dbg !165
  br label %while.cond, !dbg !166

else:                                             ; preds = %while.body
  br label %merge, !dbg !166

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !166
  %ci = alloca i64, align 8, !dbg !167
  store i64 0, ptr %ci, align 8, !dbg !167
    #dbg_declare(ptr %ci, !156, !DIExpression(), !168)
  br label %while.cond12, !dbg !169

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !166

while.cond12:                                     ; preds = %merge33, %merge
  %ci15 = load i64, ptr %ci, align 8, !dbg !169
  %f.ptr16 = inttoptr i64 %call9 to ptr, !dbg !169
  %fget17 = call i64 @FeatureFlag.__field_get_conflicts(ptr %f.ptr16), !dbg !169
  %call18 = call i64 @List.len(i64 %fget17), !dbg !169
  %lt19 = icmp slt i64 %ci15, %call18, !dbg !169
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !169
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !169
  br i1 %cond21, label %while.body13, label %while.end14, !dbg !169

while.body13:                                     ; preds = %while.cond12
  %f.ptr22 = inttoptr i64 %call9 to ptr, !dbg !170
  %fget23 = call i64 @FeatureFlag.__field_get_conflicts(ptr %f.ptr22), !dbg !170
  %ci24 = load i64, ptr %ci, align 8, !dbg !170
  %call25 = call i64 @Map.get(i64 %fget23, i64 %ci24), !dbg !170
  %cname = alloca i64, align 8, !dbg !170
  store i64 %call25, ptr %cname, align 8, !dbg !170
    #dbg_declare(ptr %cname, !157, !DIExpression(), !171)
  %config26 = load ptr, ptr %config, align 8, !dbg !170
  %v.i6427 = ptrtoint ptr %config26 to i64, !dbg !170
  %a.ptr = inttoptr i64 %v.i6427 to ptr, !dbg !170
  %a.ptr28 = inttoptr i64 %call25 to ptr, !dbg !170
  %call29 = call i1 @is_feature_enabled(ptr %a.ptr, ptr %a.ptr28), !dbg !170
  %p.nat = zext i1 %call29 to i64, !dbg !170
  %cond30 = trunc i64 %p.nat to i1, !dbg !170
  br i1 %cond30, label %then31, label %else32, !dbg !170

while.end14:                                      ; preds = %while.cond12
  %ri = alloca i64, align 8, !dbg !172
  store i64 0, ptr %ri, align 8, !dbg !172
    #dbg_declare(ptr %ri, !158, !DIExpression(), !173)
  br label %while.cond40, !dbg !174

then31:                                           ; preds = %while.body13
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !175
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !175
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !175
  %istr = call ptr @__vela_i64_to_string(i64 %call25), !dbg !175
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !175
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i64), !dbg !175
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !175
  %ret.ptr = inttoptr i64 %concat.i6437 to ptr, !dbg !175
  ret ptr %ret.ptr, !dbg !175

else32:                                           ; preds = %while.body13
  br label %merge33, !dbg !175

merge33:                                          ; preds = %else32
  %ci38 = load i64, ptr %ci, align 8, !dbg !176
  %add39 = add i64 %ci38, 1, !dbg !176
  store i64 %add39, ptr %ci, align 8, !dbg !176
  br label %while.cond12, !dbg !176

while.cond40:                                     ; preds = %merge59, %while.end14
  %ri43 = load i64, ptr %ri, align 8, !dbg !174
  %f.ptr44 = inttoptr i64 %call9 to ptr, !dbg !174
  %fget45 = call i64 @FeatureFlag.__field_get_requires(ptr %f.ptr44), !dbg !174
  %call46 = call i64 @List.len(i64 %fget45), !dbg !174
  %lt47 = icmp slt i64 %ri43, %call46, !dbg !174
  %lt.i6448 = zext i1 %lt47 to i64, !dbg !174
  %cond49 = trunc i64 %lt.i6448 to i1, !dbg !174
  br i1 %cond49, label %while.body41, label %while.end42, !dbg !174

while.body41:                                     ; preds = %while.cond40
  %f.ptr50 = inttoptr i64 %call9 to ptr, !dbg !174
  %fget51 = call i64 @FeatureFlag.__field_get_requires(ptr %f.ptr50), !dbg !174
  %ri52 = load i64, ptr %ri, align 8, !dbg !174
  %call53 = call i64 @Map.get(i64 %fget51, i64 %ri52), !dbg !174
  %f.ptr54 = inttoptr i64 %call9 to ptr, !dbg !174
  %fget55 = call i64 @FeatureResolution.__field_get_name(ptr %f.ptr54), !dbg !174
  %streq = call i64 @str_eq(i64 %call53, i64 %fget55), !dbg !174
  %cond56 = trunc i64 %streq to i1, !dbg !174
  br i1 %cond56, label %then57, label %else58, !dbg !174

while.end42:                                      ; preds = %while.cond40
  %i67 = load i64, ptr %i, align 8, !dbg !177
  %add68 = add i64 %i67, 1, !dbg !177
  store i64 %add68, ptr %i, align 8, !dbg !177
  br label %while.cond, !dbg !177

then57:                                           ; preds = %while.body41
  %concat60 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !178
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !178
  %ret.ptr64 = inttoptr i64 %concat.i6463 to ptr, !dbg !178
  ret ptr %ret.ptr64, !dbg !178

else58:                                           ; preds = %while.body41
  br label %merge59, !dbg !178

merge59:                                          ; preds = %else58
  %ri65 = load i64, ptr %ri, align 8, !dbg !179
  %add66 = add i64 %ri65, 1, !dbg !179
  store i64 %add66, ptr %ri, align 8, !dbg !179
  br label %while.cond40, !dbg !179
}

declare ptr @__vela_i64_to_string(i64)

define ptr @parse_config_line(ptr %0) !dbg !180 {
entry:
  %line = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %line, align 8, !dbg !164
  %line1 = load ptr, ptr %line, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !188
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !188
  %call = call ptr @trim_spaces(ptr %a.ptr), !dbg !188
  %r.nat = ptrtoint ptr %call to i64, !dbg !188
  %trimmed = alloca i64, align 8, !dbg !188
  store i64 %r.nat, ptr %trimmed, align 8, !dbg !188
    #dbg_declare(ptr %trimmed, !182, !DIExpression(), !189)
  %call2 = call i64 @len(i64 %r.nat), !dbg !188
  %eq = icmp eq i64 %call2, 0, !dbg !188
  %eq.i64 = zext i1 %eq to i64, !dbg !188
  %cond = trunc i64 %eq.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !190
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !190
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !190
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !190
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !190
  ret ptr %ret.ptr, !dbg !190

else:                                             ; preds = %entry
  br label %merge, !dbg !190

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %r.nat, i64 0), !dbg !190
  %eq5 = icmp eq i64 %chr, 35, !dbg !190
  %eq.i646 = zext i1 %eq5 to i64, !dbg !190
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !190
  br i1 %cond7, label %then8, label %else9, !dbg !190

then8:                                            ; preds = %merge
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !191
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !191
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !191
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 2, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !191
  %struct.i6415 = ptrtoint ptr %struct11 to i64, !dbg !191
  %ret.ptr16 = inttoptr i64 %struct.i6415 to ptr, !dbg !191
  ret ptr %ret.ptr16, !dbg !191

else9:                                            ; preds = %merge
  br label %merge10, !dbg !191

merge10:                                          ; preds = %else9
  %chr17 = call i64 @byte_at(i64 %r.nat, i64 0), !dbg !191
  %eq18 = icmp eq i64 %chr17, 91, !dbg !191
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !191
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !191
  br i1 %cond20, label %then21, label %else22, !dbg !191

then21:                                           ; preds = %merge10
  %end = alloca i64, align 8, !dbg !192
  store i64 1, ptr %end, align 8, !dbg !192
    #dbg_declare(ptr %end, !183, !DIExpression(), !193)
  br label %while.cond, !dbg !194

else22:                                           ; preds = %merge10
  br label %merge23, !dbg !195

merge23:                                          ; preds = %else22
  %eq_pos = alloca i64, align 8, !dbg !196
  store i64 -1, ptr %eq_pos, align 8, !dbg !196
    #dbg_declare(ptr %eq_pos, !184, !DIExpression(), !197)
  %si = alloca i64, align 8, !dbg !198
  store i64 0, ptr %si, align 8, !dbg !198
    #dbg_declare(ptr %si, !185, !DIExpression(), !199)
  br label %while.cond45, !dbg !200

while.cond:                                       ; preds = %merge34, %then21
  %end24 = load i64, ptr %end, align 8, !dbg !194
  %call25 = call i64 @len(i64 %r.nat), !dbg !194
  %lt = icmp slt i64 %end24, %call25, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond26 = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond26, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %end27 = load i64, ptr %end, align 8, !dbg !194
  %chr28 = call i64 @byte_at(i64 %r.nat, i64 %end27), !dbg !194
  %eq29 = icmp eq i64 %chr28, 93, !dbg !194
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !194
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !194
  br i1 %cond31, label %then32, label %else33, !dbg !194

while.end:                                        ; preds = %then32, %while.cond
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !195
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field38, align 8, !dbg !195
  %end39 = load i64, ptr %end, align 8, !dbg !195
  %call40 = call ptr @slice(i64 %r.nat, i64 1, i64 %end39), !dbg !195
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !195
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !195
  store i64 %r.nat41, ptr %field42, align 8, !dbg !195
  %struct.i6443 = ptrtoint ptr %struct36 to i64, !dbg !195
  %ret.ptr44 = inttoptr i64 %struct.i6443 to ptr, !dbg !195
  ret ptr %ret.ptr44, !dbg !195

then32:                                           ; preds = %while.body
  br label %while.end, !dbg !201

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !201

merge34:                                          ; preds = %else33, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else33 ], !dbg !201
  %end35 = load i64, ptr %end, align 8, !dbg !202
  %add = add i64 %end35, 1, !dbg !202
  store i64 %add, ptr %end, align 8, !dbg !202
  br label %while.cond, !dbg !202

post.break:                                       ; No predecessors!
  br label %merge34, !dbg !201

while.cond45:                                     ; preds = %merge60, %merge23
  %si48 = load i64, ptr %si, align 8, !dbg !200
  %call49 = call i64 @len(i64 %r.nat), !dbg !200
  %lt50 = icmp slt i64 %si48, %call49, !dbg !200
  %lt.i6451 = zext i1 %lt50 to i64, !dbg !200
  %cond52 = trunc i64 %lt.i6451 to i1, !dbg !200
  br i1 %cond52, label %while.body46, label %while.end47, !dbg !200

while.body46:                                     ; preds = %while.cond45
  %si53 = load i64, ptr %si, align 8, !dbg !200
  %chr54 = call i64 @byte_at(i64 %r.nat, i64 %si53), !dbg !200
  %eq55 = icmp eq i64 %chr54, 61, !dbg !200
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !200
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !200
  br i1 %cond57, label %then58, label %else59, !dbg !200

while.end47:                                      ; preds = %then58, %while.cond45
  %eq_pos66 = load i64, ptr %eq_pos, align 8, !dbg !203
  %lt67 = icmp slt i64 %eq_pos66, 0, !dbg !203
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !203
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !203
  br i1 %cond69, label %then70, label %else71, !dbg !203

then58:                                           ; preds = %while.body46
  %si61 = load i64, ptr %si, align 8, !dbg !204
  store i64 %si61, ptr %eq_pos, align 8, !dbg !204
  br label %while.end47, !dbg !205

else59:                                           ; preds = %while.body46
  br label %merge60, !dbg !205

merge60:                                          ; preds = %else59, %post.break62
  %ifval63 = phi i64 [ 0, %post.break62 ], [ 0, %else59 ], !dbg !205
  %si64 = load i64, ptr %si, align 8, !dbg !203
  %add65 = add i64 %si64, 1, !dbg !203
  store i64 %add65, ptr %si, align 8, !dbg !203
  br label %while.cond45, !dbg !203

post.break62:                                     ; No predecessors!
  br label %merge60, !dbg !205

then70:                                           ; preds = %while.end47
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !206
  store i64 %r.nat, ptr %field74, align 8, !dbg !206
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field75, align 8, !dbg !206
  %field76 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 2, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field76, align 8, !dbg !206
  %struct.i6477 = ptrtoint ptr %struct73 to i64, !dbg !206
  %ret.ptr78 = inttoptr i64 %struct.i6477 to ptr, !dbg !206
  ret ptr %ret.ptr78, !dbg !206

else71:                                           ; preds = %while.end47
  br label %merge72, !dbg !206

merge72:                                          ; preds = %else71
  %eq_pos79 = load i64, ptr %eq_pos, align 8, !dbg !207
  %call80 = call ptr @slice(i64 %r.nat, i64 0, i64 %eq_pos79), !dbg !207
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !207
  %raw_key = alloca i64, align 8, !dbg !207
  store i64 %r.nat81, ptr %raw_key, align 8, !dbg !207
    #dbg_declare(ptr %raw_key, !186, !DIExpression(), !208)
  %raw_val = alloca ptr, align 8, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %raw_val, align 8, !dbg !209
    #dbg_declare(ptr %raw_val, !187, !DIExpression(), !210)
  %eq_pos82 = load i64, ptr %eq_pos, align 8, !dbg !209
  %add83 = add i64 %eq_pos82, 1, !dbg !209
  %call84 = call i64 @len(i64 %r.nat), !dbg !209
  %lt85 = icmp slt i64 %add83, %call84, !dbg !209
  %lt.i6486 = zext i1 %lt85 to i64, !dbg !209
  %cond87 = trunc i64 %lt.i6486 to i1, !dbg !209
  br i1 %cond87, label %then88, label %else89, !dbg !209

then88:                                           ; preds = %merge72
  %eq_pos91 = load i64, ptr %eq_pos, align 8, !dbg !211
  %add92 = add i64 %eq_pos91, 1, !dbg !211
  %call93 = call i64 @len(i64 %r.nat), !dbg !211
  %call94 = call ptr @slice(i64 %r.nat, i64 %add92, i64 %call93), !dbg !211
  %r.nat95 = ptrtoint ptr %call94 to i64, !dbg !211
  store i64 %r.nat95, ptr %raw_val, align 8, !dbg !211
  br label %merge90, !dbg !211

else89:                                           ; preds = %merge72
  br label %merge90, !dbg !211

merge90:                                          ; preds = %else89, %then88
  %ifval96 = phi i64 [ %r.nat95, %then88 ], [ 0, %else89 ], !dbg !211
  %struct97 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %a.ptr98 = inttoptr i64 %r.nat81 to ptr, !dbg !212
  %call99 = call ptr @trim_spaces(ptr %a.ptr98), !dbg !212
  %r.nat100 = ptrtoint ptr %call99 to i64, !dbg !212
  %field101 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct97, i32 0, i32 0, !dbg !212
  store i64 %r.nat100, ptr %field101, align 8, !dbg !212
  %raw_val102 = load ptr, ptr %raw_val, align 8, !dbg !212
  %v.i64103 = ptrtoint ptr %raw_val102 to i64, !dbg !212
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !212
  %call105 = call ptr @trim_spaces(ptr %a.ptr104), !dbg !212
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !212
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct97, i32 0, i32 1, !dbg !212
  store i64 %r.nat106, ptr %field107, align 8, !dbg !212
  %field108 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct97, i32 0, i32 2, !dbg !212
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field108, align 8, !dbg !212
  %struct.i64109 = ptrtoint ptr %struct97 to i64, !dbg !212
  %ret.ptr110 = inttoptr i64 %struct.i64109 to ptr, !dbg !212
  ret ptr %ret.ptr110, !dbg !212
}

define ptr @parse_config_file(ptr %0) !dbg !213 {
entry:
  %content = alloca ptr, align 8, !dbg !212
  store ptr %0, ptr %content, align 8, !dbg !212
  %entries = alloca i64, align 8, !dbg !222
  %call = call i64 @List.new(), !dbg !222
  store i64 %call, ptr %entries, align 8, !dbg !222
    #dbg_declare(ptr %entries, !215, !DIExpression(), !223)
  %current_section = alloca ptr, align 8, !dbg !224
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %current_section, align 8, !dbg !224
    #dbg_declare(ptr %current_section, !216, !DIExpression(), !225)
  %line_start = alloca i64, align 8, !dbg !226
  store i64 0, ptr %line_start, align 8, !dbg !226
    #dbg_declare(ptr %line_start, !217, !DIExpression(), !227)
  %pos = alloca i64, align 8, !dbg !228
  store i64 0, ptr %pos, align 8, !dbg !228
    #dbg_declare(ptr %pos, !218, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %merge29, %entry
  %pos1 = load i64, ptr %pos, align 8, !dbg !230
  %content2 = load ptr, ptr %content, align 8, !dbg !230
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !230
  %call3 = call i64 @len(i64 %v.i64), !dbg !230
  %le = icmp sle i64 %pos1, %call3, !dbg !230
  %le.i64 = zext i1 %le to i64, !dbg !230
  %cond = trunc i64 %le.i64 to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !231
  store i64 0, ptr %is_nl, align 8, !dbg !231
    #dbg_declare(ptr %is_nl, !219, !DIExpression(), !232)
  %pos4 = load i64, ptr %pos, align 8, !dbg !231
  %content5 = load ptr, ptr %content, align 8, !dbg !231
  %v.i646 = ptrtoint ptr %content5 to i64, !dbg !231
  %call7 = call i64 @len(i64 %v.i646), !dbg !231
  %eq = icmp eq i64 %pos4, %call7, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond8, label %then, label %else, !dbg !231

while.end:                                        ; preds = %while.cond
  %entries92 = load i64, ptr %entries, align 8, !dbg !233
  %ret.ptr = inttoptr i64 %entries92 to ptr, !dbg !233
  ret ptr %ret.ptr, !dbg !233

then:                                             ; preds = %while.body
  store i64 1, ptr %is_nl, align 8, !dbg !234
  br label %merge, !dbg !234

else:                                             ; preds = %while.body
  br label %merge, !dbg !234

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !234
  %is_nl9 = load i64, ptr %is_nl, align 8, !dbg !234
  %not.cmp = icmp eq i64 %is_nl9, 0, !dbg !234
  %not = zext i1 %not.cmp to i64, !dbg !234
  %cond10 = trunc i64 %not to i1, !dbg !234
  br i1 %cond10, label %then11, label %else12, !dbg !234

then11:                                           ; preds = %merge
  %content14 = load ptr, ptr %content, align 8, !dbg !234
  %v.i6415 = ptrtoint ptr %content14 to i64, !dbg !234
  %pos16 = load i64, ptr %pos, align 8, !dbg !234
  %chr = call i64 @byte_at(i64 %v.i6415, i64 %pos16), !dbg !234
  %eq17 = icmp eq i64 %chr, 10, !dbg !234
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !234
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !234
  br i1 %cond19, label %then20, label %else21, !dbg !234

else12:                                           ; preds = %merge
  br label %merge13, !dbg !235

merge13:                                          ; preds = %else12, %merge22
  %ifval24 = phi i64 [ %ifval23, %merge22 ], [ 0, %else12 ], !dbg !235
  %is_nl25 = load i64, ptr %is_nl, align 8, !dbg !235
  %cond26 = trunc i64 %is_nl25 to i1, !dbg !235
  br i1 %cond26, label %then27, label %else28, !dbg !235

then20:                                           ; preds = %then11
  store i64 1, ptr %is_nl, align 8, !dbg !235
  br label %merge22, !dbg !235

else21:                                           ; preds = %then11
  br label %merge22, !dbg !235

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !235
  br label %merge13, !dbg !235

then27:                                           ; preds = %merge13
  %pos30 = load i64, ptr %pos, align 8, !dbg !235
  %line_start31 = load i64, ptr %line_start, align 8, !dbg !235
  %gt = icmp sgt i64 %pos30, %line_start31, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond32, label %then33, label %else34, !dbg !235

else28:                                           ; preds = %merge13
  br label %merge29, !dbg !236

merge29:                                          ; preds = %else28, %merge35
  %ifval89 = phi i64 [ %add, %merge35 ], [ 0, %else28 ], !dbg !236
  %pos90 = load i64, ptr %pos, align 8, !dbg !237
  %add91 = add i64 %pos90, 1, !dbg !237
  store i64 %add91, ptr %pos, align 8, !dbg !237
  br label %while.cond, !dbg !237

then33:                                           ; preds = %then27
  %content36 = load ptr, ptr %content, align 8, !dbg !238
  %v.i6437 = ptrtoint ptr %content36 to i64, !dbg !238
  %line_start38 = load i64, ptr %line_start, align 8, !dbg !238
  %pos39 = load i64, ptr %pos, align 8, !dbg !238
  %call40 = call ptr @slice(i64 %v.i6437, i64 %line_start38, i64 %pos39), !dbg !238
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !238
  %line = alloca i64, align 8, !dbg !238
  store i64 %r.nat, ptr %line, align 8, !dbg !238
    #dbg_declare(ptr %line, !220, !DIExpression(), !239)
  %entry41 = alloca ptr, align 8, !dbg !240
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !240
  %call42 = call ptr @parse_config_line(ptr %a.ptr), !dbg !240
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !240
  store i64 %r.nat43, ptr %entry41, align 8, !dbg !240
    #dbg_declare(ptr %entry41, !221, !DIExpression(), !241)
  %entry44 = load ptr, ptr %entry41, align 8, !dbg !240
  %v.i6445 = ptrtoint ptr %entry44 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i6445 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !240
  %section = load i64, ptr %field, align 8, !dbg !240
  %call46 = call i64 @len(i64 %section), !dbg !240
  %gt47 = icmp sgt i64 %call46, 0, !dbg !240
  %gt.i6448 = zext i1 %gt47 to i64, !dbg !240
  %cond49 = trunc i64 %gt.i6448 to i1, !dbg !240
  br i1 %cond49, label %then50, label %else51, !dbg !240

else34:                                           ; preds = %then27
  br label %merge35, !dbg !242

merge35:                                          ; preds = %else34, %merge52
  %ifval87 = phi i64 [ %ifval86, %merge52 ], [ 0, %else34 ], !dbg !242
  %pos88 = load i64, ptr %pos, align 8, !dbg !236
  %add = add i64 %pos88, 1, !dbg !236
  store i64 %add, ptr %line_start, align 8, !dbg !236
  br label %merge29, !dbg !236

then50:                                           ; preds = %then33
  %entry53 = load ptr, ptr %entry41, align 8, !dbg !242
  %v.i6454 = ptrtoint ptr %entry53 to i64, !dbg !242
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !242
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !242
  %section57 = load i64, ptr %field56, align 8, !dbg !242
  store i64 %section57, ptr %current_section, align 8, !dbg !242
  br label %merge52, !dbg !242

else51:                                           ; preds = %then33
  %entry58 = load ptr, ptr %entry41, align 8, !dbg !242
  %v.i6459 = ptrtoint ptr %entry58 to i64, !dbg !242
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !242
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !242
  %key = load i64, ptr %field61, align 8, !dbg !242
  %call62 = call i64 @len(i64 %key), !dbg !242
  %gt63 = icmp sgt i64 %call62, 0, !dbg !242
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !242
  %cond65 = trunc i64 %gt.i6464 to i1, !dbg !242
  br i1 %cond65, label %then66, label %else67, !dbg !242

merge52:                                          ; preds = %merge68, %then50
  %ifval86 = phi i64 [ %section57, %then50 ], [ %ifval85, %merge68 ], !dbg !242
  br label %merge35, !dbg !242

then66:                                           ; preds = %else51
  %entries69 = load i64, ptr %entries, align 8, !dbg !242
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !242
  %entry70 = load ptr, ptr %entry41, align 8, !dbg !242
  %v.i6471 = ptrtoint ptr %entry70 to i64, !dbg !242
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !242
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !242
  %key74 = load i64, ptr %field73, align 8, !dbg !242
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !242
  store i64 %key74, ptr %field75, align 8, !dbg !242
  %entry76 = load ptr, ptr %entry41, align 8, !dbg !242
  %v.i6477 = ptrtoint ptr %entry76 to i64, !dbg !242
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !242
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !242
  %value = load i64, ptr %field79, align 8, !dbg !242
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !242
  store i64 %value, ptr %field80, align 8, !dbg !242
  %current_section81 = load ptr, ptr %current_section, align 8, !dbg !242
  %v.i6482 = ptrtoint ptr %current_section81 to i64, !dbg !242
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !242
  store i64 %v.i6482, ptr %field83, align 8, !dbg !242
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !242
  %call84 = call i64 @List.push(i64 %entries69, i64 %struct.i64), !dbg !242
  br label %merge68, !dbg !242

else67:                                           ; preds = %else51
  br label %merge68, !dbg !242

merge68:                                          ; preds = %else67, %then66
  %ifval85 = phi i64 [ %call84, %then66 ], [ 0, %else67 ], !dbg !242
  br label %merge52, !dbg !242
}

define internal i64 @parse_i64_simple(ptr %0) !dbg !243 {
entry:
  %s = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %s, align 8, !dbg !233
  %result = alloca i64, align 8, !dbg !249
  store i64 0, ptr %result, align 8, !dbg !249
    #dbg_declare(ptr %result, !245, !DIExpression(), !250)
  %neg = alloca i64, align 8, !dbg !251
  store i64 0, ptr %neg, align 8, !dbg !251
    #dbg_declare(ptr %neg, !246, !DIExpression(), !252)
  %i = alloca i64, align 8, !dbg !253
  store i64 0, ptr %i, align 8, !dbg !253
    #dbg_declare(ptr %i, !247, !DIExpression(), !254)
  %s1 = load ptr, ptr %s, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !253
  %call = call i64 @len(i64 %v.i64), !dbg !253
  %gt = icmp sgt i64 %call, 0, !dbg !253
  %gt.i64 = zext i1 %gt to i64, !dbg !253
  %cond = trunc i64 %gt.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  %s2 = load ptr, ptr %s, align 8, !dbg !253
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !253
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !253
  %eq = icmp eq i64 %chr, 45, !dbg !253
  %eq.i64 = zext i1 %eq to i64, !dbg !253
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !253
  br i1 %cond4, label %then5, label %else6, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else, %merge7
  %ifval8 = phi i64 [ %ifval, %merge7 ], [ 0, %else ], !dbg !255
  br label %while.cond, !dbg !256

then5:                                            ; preds = %then
  store i64 1, ptr %neg, align 8, !dbg !257
  store i64 1, ptr %i, align 8, !dbg !255
  br label %merge7, !dbg !255

else6:                                            ; preds = %then
  br label %merge7, !dbg !255

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ 1, %then5 ], [ 0, %else6 ], !dbg !255
  br label %merge, !dbg !255

while.cond:                                       ; preds = %merge21, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !256
  %s10 = load ptr, ptr %s, align 8, !dbg !256
  %v.i6411 = ptrtoint ptr %s10 to i64, !dbg !256
  %call12 = call i64 @len(i64 %v.i6411), !dbg !256
  %lt = icmp slt i64 %i9, %call12, !dbg !256
  %lt.i64 = zext i1 %lt to i64, !dbg !256
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !256
  br i1 %cond13, label %while.body, label %while.end, !dbg !256

while.body:                                       ; preds = %while.cond
  %s14 = load ptr, ptr %s, align 8, !dbg !258
  %v.i6415 = ptrtoint ptr %s14 to i64, !dbg !258
  %i16 = load i64, ptr %i, align 8, !dbg !258
  %chr17 = call i64 @byte_at(i64 %v.i6415, i64 %i16), !dbg !258
  %ch = alloca i64, align 8, !dbg !258
  store i64 %chr17, ptr %ch, align 8, !dbg !258
    #dbg_declare(ptr %ch, !248, !DIExpression(), !259)
  %ge = icmp sge i64 %chr17, 48, !dbg !258
  %ge.i64 = zext i1 %ge to i64, !dbg !258
  %cond18 = trunc i64 %ge.i64 to i1, !dbg !258
  br i1 %cond18, label %then19, label %else20, !dbg !258

while.end:                                        ; preds = %while.cond
  %neg31 = load i64, ptr %neg, align 8, !dbg !260
  %cond32 = trunc i64 %neg31 to i1, !dbg !260
  br i1 %cond32, label %then33, label %else34, !dbg !260

then19:                                           ; preds = %while.body
  %le = icmp sle i64 %chr17, 57, !dbg !258
  %le.i64 = zext i1 %le to i64, !dbg !258
  %cond22 = trunc i64 %le.i64 to i1, !dbg !258
  br i1 %cond22, label %then23, label %else24, !dbg !258

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !261

merge21:                                          ; preds = %else20, %merge25
  %ifval28 = phi i64 [ %ifval27, %merge25 ], [ 0, %else20 ], !dbg !261
  %i29 = load i64, ptr %i, align 8, !dbg !260
  %add30 = add i64 %i29, 1, !dbg !260
  store i64 %add30, ptr %i, align 8, !dbg !260
  br label %while.cond, !dbg !260

then23:                                           ; preds = %then19
  %result26 = load i64, ptr %result, align 8, !dbg !261
  %mul = mul i64 %result26, 10, !dbg !261
  %sub = sub i64 %chr17, 48, !dbg !261
  %add = add i64 %mul, %sub, !dbg !261
  store i64 %add, ptr %result, align 8, !dbg !261
  br label %merge25, !dbg !261

else24:                                           ; preds = %then19
  br label %merge25, !dbg !261

merge25:                                          ; preds = %else24, %then23
  %ifval27 = phi i64 [ %add, %then23 ], [ 0, %else24 ], !dbg !261
  br label %merge21, !dbg !261

then33:                                           ; preds = %while.end
  %result36 = load i64, ptr %result, align 8, !dbg !262
  %sub37 = sub i64 0, %result36, !dbg !262
  ret i64 %sub37, !dbg !262

else34:                                           ; preds = %while.end
  br label %merge35, !dbg !262

merge35:                                          ; preds = %else34
  %result38 = load i64, ptr %result, align 8, !dbg !263
  ret i64 %result38, !dbg !263
}

define internal i1 @is_truthy(ptr %0) !dbg !264 {
entry:
  %s = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %s, align 8, !dbg !263
  %s1 = load ptr, ptr %s, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !263
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !263
  %cond = trunc i64 %streq to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

then:                                             ; preds = %entry
  ret i1 true, !dbg !265

else:                                             ; preds = %entry
  br label %merge, !dbg !265

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !265
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !265
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !265
  %cond5 = trunc i64 %streq4 to i1, !dbg !265
  br i1 %cond5, label %then6, label %else7, !dbg !265

then6:                                            ; preds = %merge
  ret i1 true, !dbg !266

else7:                                            ; preds = %merge
  br label %merge8, !dbg !266

merge8:                                           ; preds = %else7
  %s9 = load ptr, ptr %s, align 8, !dbg !266
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !266
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !266
  %cond12 = trunc i64 %streq11 to i1, !dbg !266
  br i1 %cond12, label %then13, label %else14, !dbg !266

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !267

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !267

merge15:                                          ; preds = %else14
  %s16 = load ptr, ptr %s, align 8, !dbg !267
  %v.i6417 = ptrtoint ptr %s16 to i64, !dbg !267
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !267
  %cond19 = trunc i64 %streq18 to i1, !dbg !267
  br i1 %cond19, label %then20, label %else21, !dbg !267

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !268

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !268

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !269
}

define ptr @apply_config_entries(ptr %0, ptr %1) !dbg !270 {
entry:
  %config = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %config, align 8, !dbg !269
  %entries = alloca ptr, align 8, !dbg !269
  store ptr %1, ptr %entries, align 8, !dbg !269
  %i = alloca i64, align 8, !dbg !275
  store i64 0, ptr %i, align 8, !dbg !275
    #dbg_declare(ptr %i, !272, !DIExpression(), !276)
  br label %while.cond, !dbg !277

while.cond:                                       ; preds = %merge164, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !277
  %entries2 = load i64, ptr %entries, align 8, !dbg !277
  %call = call i64 @List.len(i64 %entries2), !dbg !277
  %lt = icmp slt i64 %i1, %call, !dbg !277
  %lt.i64 = zext i1 %lt to i64, !dbg !277
  %cond = trunc i64 %lt.i64 to i1, !dbg !277
  br i1 %cond, label %while.body, label %while.end, !dbg !277

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !278
  %i4 = load i64, ptr %i, align 8, !dbg !278
  %call5 = call i64 @List.get(i64 %entries3, i64 %i4), !dbg !278
  %e = alloca i64, align 8, !dbg !278
  store i64 %call5, ptr %e, align 8, !dbg !278
    #dbg_declare(ptr %e, !273, !DIExpression(), !279)
  %f.ptr = inttoptr i64 %call5 to ptr, !dbg !278
  %fget = call i64 @ConfigEntry.__field_get_section(ptr %f.ptr), !dbg !278
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !278
  %cond6 = trunc i64 %streq to i1, !dbg !278
  br i1 %cond6, label %then, label %else, !dbg !278

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !280

then:                                             ; preds = %while.body
  %f.ptr7 = inttoptr i64 %call5 to ptr, !dbg !278
  %fget8 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr7), !dbg !278
  %streq9 = call i64 @str_eq(i64 %fget8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !278
  %cond10 = trunc i64 %streq9 to i1, !dbg !278
  br i1 %cond10, label %then11, label %else12, !dbg !278

else:                                             ; preds = %while.body
  br label %merge, !dbg !281

merge:                                            ; preds = %else, %merge57
  %ifval65 = phi i64 [ %ifval64, %merge57 ], [ 0, %else ], !dbg !281
  %f.ptr66 = inttoptr i64 %call5 to ptr, !dbg !281
  %fget67 = call i64 @ConfigEntry.__field_get_section(ptr %f.ptr66), !dbg !281
  %streq68 = call i64 @str_eq(i64 %fget67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !281
  %cond69 = trunc i64 %streq68 to i1, !dbg !281
  br i1 %cond69, label %then70, label %else71, !dbg !281

then11:                                           ; preds = %then
  %f.ptr14 = inttoptr i64 %call5 to ptr, !dbg !282
  %fget15 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr14), !dbg !282
  %a.ptr = inttoptr i64 %fget15 to ptr, !dbg !282
  %call16 = call i64 @parse_i64_simple(ptr %a.ptr), !dbg !282
  %config17 = load ptr, ptr %config, align 8, !dbg !282
  %v.i64 = ptrtoint ptr %config17 to i64, !dbg !282
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !282
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !282
  store i64 %call16, ptr %field, align 8, !dbg !282
  br label %merge13, !dbg !282

else12:                                           ; preds = %then
  br label %merge13, !dbg !282

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call16, %then11 ], [ 0, %else12 ], !dbg !282
  %f.ptr18 = inttoptr i64 %call5 to ptr, !dbg !282
  %fget19 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr18), !dbg !282
  %streq20 = call i64 @str_eq(i64 %fget19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !282
  %cond21 = trunc i64 %streq20 to i1, !dbg !282
  br i1 %cond21, label %then22, label %else23, !dbg !282

then22:                                           ; preds = %merge13
  %f.ptr25 = inttoptr i64 %call5 to ptr, !dbg !283
  %fget26 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr25), !dbg !283
  %a.ptr27 = inttoptr i64 %fget26 to ptr, !dbg !283
  %call28 = call i1 @is_truthy(ptr %a.ptr27), !dbg !283
  %p.nat = zext i1 %call28 to i64, !dbg !283
  %config29 = load ptr, ptr %config, align 8, !dbg !283
  %v.i6430 = ptrtoint ptr %config29 to i64, !dbg !283
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !283
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !283
  store i64 %p.nat, ptr %field32, align 8, !dbg !283
  br label %merge24, !dbg !283

else23:                                           ; preds = %merge13
  br label %merge24, !dbg !283

merge24:                                          ; preds = %else23, %then22
  %ifval33 = phi i64 [ %p.nat, %then22 ], [ 0, %else23 ], !dbg !283
  %f.ptr34 = inttoptr i64 %call5 to ptr, !dbg !283
  %fget35 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr34), !dbg !283
  %streq36 = call i64 @str_eq(i64 %fget35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !283
  %cond37 = trunc i64 %streq36 to i1, !dbg !283
  br i1 %cond37, label %then38, label %else39, !dbg !283

then38:                                           ; preds = %merge24
  %f.ptr41 = inttoptr i64 %call5 to ptr, !dbg !284
  %fget42 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr41), !dbg !284
  %a.ptr43 = inttoptr i64 %fget42 to ptr, !dbg !284
  %call44 = call i1 @is_truthy(ptr %a.ptr43), !dbg !284
  %p.nat45 = zext i1 %call44 to i64, !dbg !284
  %config46 = load ptr, ptr %config, align 8, !dbg !284
  %v.i6447 = ptrtoint ptr %config46 to i64, !dbg !284
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !284
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 4, !dbg !284
  store i64 %p.nat45, ptr %field49, align 8, !dbg !284
  br label %merge40, !dbg !284

else39:                                           ; preds = %merge24
  br label %merge40, !dbg !284

merge40:                                          ; preds = %else39, %then38
  %ifval50 = phi i64 [ %p.nat45, %then38 ], [ 0, %else39 ], !dbg !284
  %f.ptr51 = inttoptr i64 %call5 to ptr, !dbg !284
  %fget52 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr51), !dbg !284
  %streq53 = call i64 @str_eq(i64 %fget52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !284
  %cond54 = trunc i64 %streq53 to i1, !dbg !284
  br i1 %cond54, label %then55, label %else56, !dbg !284

then55:                                           ; preds = %merge40
  %f.ptr58 = inttoptr i64 %call5 to ptr, !dbg !281
  %fget59 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr58), !dbg !281
  %config60 = load ptr, ptr %config, align 8, !dbg !281
  %v.i6461 = ptrtoint ptr %config60 to i64, !dbg !281
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !281
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 5, !dbg !281
  store i64 %fget59, ptr %field63, align 8, !dbg !281
  br label %merge57, !dbg !281

else56:                                           ; preds = %merge40
  br label %merge57, !dbg !281

merge57:                                          ; preds = %else56, %then55
  %ifval64 = phi i64 [ %fget59, %then55 ], [ 0, %else56 ], !dbg !281
  br label %merge, !dbg !281

then70:                                           ; preds = %merge
  %f.ptr73 = inttoptr i64 %call5 to ptr, !dbg !281
  %fget74 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr73), !dbg !281
  %streq75 = call i64 @str_eq(i64 %fget74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !281
  %cond76 = trunc i64 %streq75 to i1, !dbg !281
  br i1 %cond76, label %then77, label %else78, !dbg !281

else71:                                           ; preds = %merge
  br label %merge72, !dbg !285

merge72:                                          ; preds = %else71, %merge146
  %ifval157 = phi i64 [ %ifval156, %merge146 ], [ 0, %else71 ], !dbg !285
  %f.ptr158 = inttoptr i64 %call5 to ptr, !dbg !285
  %fget159 = call i64 @ConfigEntry.__field_get_section(ptr %f.ptr158), !dbg !285
  %streq160 = call i64 @str_eq(i64 %fget159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !285
  %cond161 = trunc i64 %streq160 to i1, !dbg !285
  br i1 %cond161, label %then162, label %else163, !dbg !285

then77:                                           ; preds = %then70
  %f.ptr80 = inttoptr i64 %call5 to ptr, !dbg !286
  %fget81 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr80), !dbg !286
  %config82 = load ptr, ptr %config, align 8, !dbg !286
  %v.i6483 = ptrtoint ptr %config82 to i64, !dbg !286
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !286
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 1, !dbg !286
  %target = load i64, ptr %field85, align 8, !dbg !286
  %s.ptr86 = inttoptr i64 %target to ptr, !dbg !286
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !286
  store i64 %fget81, ptr %field87, align 8, !dbg !286
  br label %merge79, !dbg !286

else78:                                           ; preds = %then70
  br label %merge79, !dbg !286

merge79:                                          ; preds = %else78, %then77
  %ifval88 = phi i64 [ %fget81, %then77 ], [ 0, %else78 ], !dbg !286
  %f.ptr89 = inttoptr i64 %call5 to ptr, !dbg !286
  %fget90 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr89), !dbg !286
  %streq91 = call i64 @str_eq(i64 %fget90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !286
  %cond92 = trunc i64 %streq91 to i1, !dbg !286
  br i1 %cond92, label %then93, label %else94, !dbg !286

then93:                                           ; preds = %merge79
  %f.ptr96 = inttoptr i64 %call5 to ptr, !dbg !287
  %fget97 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr96), !dbg !287
  %config98 = load ptr, ptr %config, align 8, !dbg !287
  %v.i6499 = ptrtoint ptr %config98 to i64, !dbg !287
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !287
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 1, !dbg !287
  %target102 = load i64, ptr %field101, align 8, !dbg !287
  %s.ptr103 = inttoptr i64 %target102 to ptr, !dbg !287
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 1, !dbg !287
  store i64 %fget97, ptr %field104, align 8, !dbg !287
  br label %merge95, !dbg !287

else94:                                           ; preds = %merge79
  br label %merge95, !dbg !287

merge95:                                          ; preds = %else94, %then93
  %ifval105 = phi i64 [ %fget97, %then93 ], [ 0, %else94 ], !dbg !287
  %f.ptr106 = inttoptr i64 %call5 to ptr, !dbg !287
  %fget107 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr106), !dbg !287
  %streq108 = call i64 @str_eq(i64 %fget107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !287
  %cond109 = trunc i64 %streq108 to i1, !dbg !287
  br i1 %cond109, label %then110, label %else111, !dbg !287

then110:                                          ; preds = %merge95
  %f.ptr113 = inttoptr i64 %call5 to ptr, !dbg !288
  %fget114 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr113), !dbg !288
  %config115 = load ptr, ptr %config, align 8, !dbg !288
  %v.i64116 = ptrtoint ptr %config115 to i64, !dbg !288
  %s.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !288
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 1, !dbg !288
  %target119 = load i64, ptr %field118, align 8, !dbg !288
  %s.ptr120 = inttoptr i64 %target119 to ptr, !dbg !288
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 2, !dbg !288
  store i64 %fget114, ptr %field121, align 8, !dbg !288
  br label %merge112, !dbg !288

else111:                                          ; preds = %merge95
  br label %merge112, !dbg !288

merge112:                                         ; preds = %else111, %then110
  %ifval122 = phi i64 [ %fget114, %then110 ], [ 0, %else111 ], !dbg !288
  %f.ptr123 = inttoptr i64 %call5 to ptr, !dbg !288
  %fget124 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr123), !dbg !288
  %streq125 = call i64 @str_eq(i64 %fget124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !288
  %cond126 = trunc i64 %streq125 to i1, !dbg !288
  br i1 %cond126, label %then127, label %else128, !dbg !288

then127:                                          ; preds = %merge112
  %f.ptr130 = inttoptr i64 %call5 to ptr, !dbg !289
  %fget131 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr130), !dbg !289
  %config132 = load ptr, ptr %config, align 8, !dbg !289
  %v.i64133 = ptrtoint ptr %config132 to i64, !dbg !289
  %s.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !289
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 1, !dbg !289
  %target136 = load i64, ptr %field135, align 8, !dbg !289
  %s.ptr137 = inttoptr i64 %target136 to ptr, !dbg !289
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 3, !dbg !289
  store i64 %fget131, ptr %field138, align 8, !dbg !289
  br label %merge129, !dbg !289

else128:                                          ; preds = %merge112
  br label %merge129, !dbg !289

merge129:                                         ; preds = %else128, %then127
  %ifval139 = phi i64 [ %fget131, %then127 ], [ 0, %else128 ], !dbg !289
  %f.ptr140 = inttoptr i64 %call5 to ptr, !dbg !289
  %fget141 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr140), !dbg !289
  %streq142 = call i64 @str_eq(i64 %fget141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !289
  %cond143 = trunc i64 %streq142 to i1, !dbg !289
  br i1 %cond143, label %then144, label %else145, !dbg !289

then144:                                          ; preds = %merge129
  %f.ptr147 = inttoptr i64 %call5 to ptr, !dbg !285
  %fget148 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr147), !dbg !285
  %config149 = load ptr, ptr %config, align 8, !dbg !285
  %v.i64150 = ptrtoint ptr %config149 to i64, !dbg !285
  %s.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !285
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 1, !dbg !285
  %target153 = load i64, ptr %field152, align 8, !dbg !285
  %s.ptr154 = inttoptr i64 %target153 to ptr, !dbg !285
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 4, !dbg !285
  store i64 %fget148, ptr %field155, align 8, !dbg !285
  br label %merge146, !dbg !285

else145:                                          ; preds = %merge129
  br label %merge146, !dbg !285

merge146:                                         ; preds = %else145, %then144
  %ifval156 = phi i64 [ %fget148, %then144 ], [ 0, %else145 ], !dbg !285
  br label %merge72, !dbg !285

then162:                                          ; preds = %merge72
  %config165 = load ptr, ptr %config, align 8, !dbg !290
  %v.i64166 = ptrtoint ptr %config165 to i64, !dbg !290
  %f.ptr167 = inttoptr i64 %call5 to ptr, !dbg !290
  %fget168 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr167), !dbg !290
  %f.ptr169 = inttoptr i64 %call5 to ptr, !dbg !290
  %fget170 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr169), !dbg !290
  %a.ptr171 = inttoptr i64 %fget170 to ptr, !dbg !290
  %call172 = call i1 @is_truthy(ptr %a.ptr171), !dbg !290
  %p.nat173 = zext i1 %call172 to i64, !dbg !290
  %a.ptr174 = inttoptr i64 %v.i64166 to ptr, !dbg !290
  %a.ptr175 = inttoptr i64 %fget168 to ptr, !dbg !290
  %a.i1 = trunc i64 %p.nat173 to i1, !dbg !290
  %call176 = call i1 @set_feature(ptr %a.ptr174, ptr %a.ptr175, i1 %a.i1), !dbg !290
  %p.nat177 = zext i1 %call176 to i64, !dbg !290
  %found = alloca i64, align 8, !dbg !290
  store i64 %p.nat177, ptr %found, align 8, !dbg !290
    #dbg_declare(ptr %found, !274, !DIExpression(), !291)
  %not.cmp = icmp eq i64 %p.nat177, 0, !dbg !290
  %not = zext i1 %not.cmp to i64, !dbg !290
  %cond178 = trunc i64 %not to i1, !dbg !290
  br i1 %cond178, label %then179, label %else180, !dbg !290

else163:                                          ; preds = %merge72
  br label %merge164, !dbg !290

merge164:                                         ; preds = %else163, %merge181
  %ifval197 = phi i64 [ %ifval196, %merge181 ], [ 0, %else163 ], !dbg !290
  %i198 = load i64, ptr %i, align 8, !dbg !292
  %add = add i64 %i198, 1, !dbg !292
  store i64 %add, ptr %i, align 8, !dbg !292
  br label %while.cond, !dbg !292

then179:                                          ; preds = %then162
  %config182 = load ptr, ptr %config, align 8, !dbg !290
  %v.i64183 = ptrtoint ptr %config182 to i64, !dbg !290
  %f.ptr184 = inttoptr i64 %call5 to ptr, !dbg !290
  %fget185 = call i64 @ConfigEntry.__field_get_key(ptr %f.ptr184), !dbg !290
  %f.ptr186 = inttoptr i64 %call5 to ptr, !dbg !290
  %fget187 = call i64 @ConfigEntry.__field_get_value(ptr %f.ptr186), !dbg !290
  %a.ptr188 = inttoptr i64 %fget187 to ptr, !dbg !290
  %call189 = call i1 @is_truthy(ptr %a.ptr188), !dbg !290
  %p.nat190 = zext i1 %call189 to i64, !dbg !290
  %a.ptr191 = inttoptr i64 %fget185 to ptr, !dbg !290
  %a.i1192 = trunc i64 %p.nat190 to i1, !dbg !290
  %call193 = call ptr @create_feature(ptr %a.ptr191, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i1 %a.i1192), !dbg !290
  %r.nat = ptrtoint ptr %call193 to i64, !dbg !290
  %a.ptr194 = inttoptr i64 %v.i64183 to ptr, !dbg !290
  %a.ptr195 = inttoptr i64 %r.nat to ptr, !dbg !290
  call void @add_feature(ptr %a.ptr194, ptr %a.ptr195), !dbg !290
  br label %merge181, !dbg !290

else180:                                          ; preds = %then162
  br label %merge181, !dbg !290

merge181:                                         ; preds = %else180, %then179
  %ifval196 = phi i64 [ 0, %then179 ], [ 0, %else180 ], !dbg !290
  br label %merge164, !dbg !290
}

define void @set_target(ptr %0, ptr %1, ptr %2) !dbg !293 {
entry:
  %config = alloca ptr, align 8, !dbg !280
  store ptr %0, ptr %config, align 8, !dbg !280
  %arch = alloca ptr, align 8, !dbg !280
  store ptr %1, ptr %arch, align 8, !dbg !280
  %os = alloca ptr, align 8, !dbg !280
  store ptr %2, ptr %os, align 8, !dbg !280
  %arch1 = load ptr, ptr %arch, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !294
  %config2 = load ptr, ptr %config, align 8, !dbg !294
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !294
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !294
  %target = load i64, ptr %field, align 8, !dbg !294
  %s.ptr4 = inttoptr i64 %target to ptr, !dbg !294
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !294
  store i64 %v.i64, ptr %field5, align 8, !dbg !294
  %os6 = load ptr, ptr %os, align 8, !dbg !295
  %v.i647 = ptrtoint ptr %os6 to i64, !dbg !295
  %config8 = load ptr, ptr %config, align 8, !dbg !295
  %v.i649 = ptrtoint ptr %config8 to i64, !dbg !295
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !295
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !295
  %target12 = load i64, ptr %field11, align 8, !dbg !295
  %s.ptr13 = inttoptr i64 %target12 to ptr, !dbg !295
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !295
  store i64 %v.i647, ptr %field14, align 8, !dbg !295
  ret void, !dbg !295
}

define i1 @matches_target(ptr %0, ptr %1, ptr %2) !dbg !296 {
entry:
  %config = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %config, align 8, !dbg !295
  %arch = alloca ptr, align 8, !dbg !295
  store ptr %1, ptr %arch, align 8, !dbg !295
  %os = alloca ptr, align 8, !dbg !295
  store ptr %2, ptr %os, align 8, !dbg !295
  %config1 = load ptr, ptr %config, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !295
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !295
  %target = load i64, ptr %field, align 8, !dbg !295
  %s.ptr2 = inttoptr i64 %target to ptr, !dbg !295
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !295
  %arch4 = load i64, ptr %field3, align 8, !dbg !295
  %arch5 = load ptr, ptr %arch, align 8, !dbg !295
  %v.i646 = ptrtoint ptr %arch5 to i64, !dbg !295
  %streq = call i64 @str_eq(i64 %arch4, i64 %v.i646), !dbg !295
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !295
  %strne = zext i1 %strne.cmp to i64, !dbg !295
  %cond = trunc i64 %strne to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  ret i1 false, !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %config7 = load ptr, ptr %config, align 8, !dbg !297
  %v.i648 = ptrtoint ptr %config7 to i64, !dbg !297
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !297
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !297
  %target11 = load i64, ptr %field10, align 8, !dbg !297
  %s.ptr12 = inttoptr i64 %target11 to ptr, !dbg !297
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !297
  %os14 = load i64, ptr %field13, align 8, !dbg !297
  %os15 = load ptr, ptr %os, align 8, !dbg !297
  %v.i6416 = ptrtoint ptr %os15 to i64, !dbg !297
  %streq17 = call i64 @str_eq(i64 %os14, i64 %v.i6416), !dbg !297
  %strne.cmp18 = icmp eq i64 %streq17, 0, !dbg !297
  %strne19 = zext i1 %strne.cmp18 to i64, !dbg !297
  %cond20 = trunc i64 %strne19 to i1, !dbg !297
  br i1 %cond20, label %then21, label %else22, !dbg !297

then21:                                           ; preds = %merge
  ret i1 false, !dbg !298

else22:                                           ; preds = %merge
  br label %merge23, !dbg !298

merge23:                                          ; preds = %else22
  ret i1 true, !dbg !299
}

define ptr @format_config(ptr %0) !dbg !300 {
entry:
  %config = alloca ptr, align 8, !dbg !299
  store ptr %0, ptr %config, align 8, !dbg !299
  %out = alloca ptr, align 8, !dbg !305
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !305
    #dbg_declare(ptr %out, !302, !DIExpression(), !306)
  %out1 = load ptr, ptr %out, align 8, !dbg !307
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !307
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !307
  %config2 = load ptr, ptr %config, align 8, !dbg !307
  %field = call i64 @BuildConfig.__field_get_profile_name(ptr %config2), !dbg !307
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !307
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !307
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !307
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !307
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !307
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !307
  store i64 %concat.i646, ptr %out, align 8, !dbg !307
  %out7 = load ptr, ptr %out, align 8, !dbg !308
  %concat8 = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !308
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !308
  %config10 = load ptr, ptr %config, align 8, !dbg !308
  %field11 = call i64 @BuildConfig.__field_get_opt_level(ptr %config10), !dbg !308
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !308
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !308
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !308
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !308
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !308
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !308
  store i64 %concat.i6417, ptr %out, align 8, !dbg !308
  %config18 = load ptr, ptr %config, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %config18 to i64, !dbg !308
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !308
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !308
  %debug_info = load i64, ptr %field19, align 8, !dbg !308
  %cond = trunc i64 %debug_info to i1, !dbg !308
  br i1 %cond, label %then, label %else, !dbg !308

then:                                             ; preds = %entry
  %out20 = load ptr, ptr %out, align 8, !dbg !309
  %concat21 = call ptr @__vela_string_concat(ptr %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !309
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !309
  store i64 %concat.i6422, ptr %out, align 8, !dbg !309
  br label %merge, !dbg !309

else:                                             ; preds = %entry
  %out23 = load ptr, ptr %out, align 8, !dbg !310
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !310
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !310
  store i64 %concat.i6425, ptr %out, align 8, !dbg !310
  br label %merge, !dbg !310

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6422, %then ], [ %concat.i6425, %else ], !dbg !310
  %config26 = load ptr, ptr %config, align 8, !dbg !310
  %v.i6427 = ptrtoint ptr %config26 to i64, !dbg !310
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !310
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !310
  %lto = load i64, ptr %field29, align 8, !dbg !310
  %cond30 = trunc i64 %lto to i1, !dbg !310
  br i1 %cond30, label %then31, label %else32, !dbg !310

then31:                                           ; preds = %merge
  %out34 = load ptr, ptr %out, align 8, !dbg !311
  %concat35 = call ptr @__vela_string_concat(ptr %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !311
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !311
  store i64 %concat.i6436, ptr %out, align 8, !dbg !311
  br label %merge33, !dbg !311

else32:                                           ; preds = %merge
  %out37 = load ptr, ptr %out, align 8, !dbg !312
  %concat38 = call ptr @__vela_string_concat(ptr %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !312
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !312
  store i64 %concat.i6439, ptr %out, align 8, !dbg !312
  br label %merge33, !dbg !312

merge33:                                          ; preds = %else32, %then31
  %ifval40 = phi i64 [ %concat.i6436, %then31 ], [ %concat.i6439, %else32 ], !dbg !312
  %out41 = load ptr, ptr %out, align 8, !dbg !313
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !313
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !313
  store i64 %concat.i6443, ptr %out, align 8, !dbg !313
  %out44 = load ptr, ptr %out, align 8, !dbg !314
  %concat45 = call ptr @__vela_string_concat(ptr %out44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !314
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !314
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !314
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !314
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !314
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !314
  store i64 %concat.i6450, ptr %out, align 8, !dbg !314
  %out51 = load ptr, ptr %out, align 8, !dbg !315
  %concat52 = call ptr @__vela_string_concat(ptr %out51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !315
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !315
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !315
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !315
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !315
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !315
  store i64 %concat.i6457, ptr %out, align 8, !dbg !315
  %out58 = load ptr, ptr %out, align 8, !dbg !316
  %concat59 = call ptr @__vela_string_concat(ptr %out58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !316
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !316
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !316
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !316
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !316
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !316
  store i64 %concat.i6464, ptr %out, align 8, !dbg !316
  %out65 = load ptr, ptr %out, align 8, !dbg !317
  %concat66 = call ptr @__vela_string_concat(ptr %out65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !317
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !317
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !317
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !317
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !317
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !317
  store i64 %concat.i6471, ptr %out, align 8, !dbg !317
  %out72 = load ptr, ptr %out, align 8, !dbg !318
  %concat73 = call ptr @__vela_string_concat(ptr %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !318
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !318
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !318
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !318
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !318
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !318
  store i64 %concat.i6478, ptr %out, align 8, !dbg !318
  %config79 = load ptr, ptr %config, align 8, !dbg !318
  %v.i6480 = ptrtoint ptr %config79 to i64, !dbg !318
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !318
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 0, !dbg !318
  %features = load i64, ptr %field82, align 8, !dbg !318
  %call = call i64 @List.len(i64 %features), !dbg !318
  %gt = icmp sgt i64 %call, 0, !dbg !318
  %gt.i64 = zext i1 %gt to i64, !dbg !318
  %cond83 = trunc i64 %gt.i64 to i1, !dbg !318
  br i1 %cond83, label %then84, label %else85, !dbg !318

then84:                                           ; preds = %merge33
  %out87 = load ptr, ptr %out, align 8, !dbg !319
  %concat88 = call ptr @__vela_string_concat(ptr %out87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !319
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !319
  store i64 %concat.i6489, ptr %out, align 8, !dbg !319
  %i = alloca i64, align 8, !dbg !320
  store i64 0, ptr %i, align 8, !dbg !320
    #dbg_declare(ptr %i, !303, !DIExpression(), !321)
  br label %while.cond, !dbg !322

else85:                                           ; preds = %merge33
  br label %merge86, !dbg !323

merge86:                                          ; preds = %else85, %while.end
  %ifval121 = phi i64 [ 0, %while.end ], [ 0, %else85 ], !dbg !323
  %out122 = load ptr, ptr %out, align 8, !dbg !324
  %v.i64123 = ptrtoint ptr %out122 to i64, !dbg !324
  %ret.ptr = inttoptr i64 %v.i64123 to ptr, !dbg !324
  ret ptr %ret.ptr, !dbg !324

while.cond:                                       ; preds = %merge108, %then84
  %i90 = load i64, ptr %i, align 8, !dbg !322
  %config91 = load ptr, ptr %config, align 8, !dbg !322
  %v.i6492 = ptrtoint ptr %config91 to i64, !dbg !322
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !322
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 0, !dbg !322
  %features95 = load i64, ptr %field94, align 8, !dbg !322
  %call96 = call i64 @List.len(i64 %features95), !dbg !322
  %lt = icmp slt i64 %i90, %call96, !dbg !322
  %lt.i64 = zext i1 %lt to i64, !dbg !322
  %cond97 = trunc i64 %lt.i64 to i1, !dbg !322
  br i1 %cond97, label %while.body, label %while.end, !dbg !322

while.body:                                       ; preds = %while.cond
  %config98 = load ptr, ptr %config, align 8, !dbg !325
  %v.i6499 = ptrtoint ptr %config98 to i64, !dbg !325
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !325
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 0, !dbg !325
  %features102 = load i64, ptr %field101, align 8, !dbg !325
  %i103 = load i64, ptr %i, align 8, !dbg !325
  %call104 = call i64 @List.get(i64 %features102, i64 %i103), !dbg !325
  %f = alloca i64, align 8, !dbg !325
  store i64 %call104, ptr %f, align 8, !dbg !325
    #dbg_declare(ptr %f, !304, !DIExpression(), !326)
  %f.ptr = inttoptr i64 %call104 to ptr, !dbg !325
  %fget = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr), !dbg !325
  %cond105 = trunc i64 %fget to i1, !dbg !325
  br i1 %cond105, label %then106, label %else107, !dbg !325

while.end:                                        ; preds = %while.cond
  br label %merge86, !dbg !323

then106:                                          ; preds = %while.body
  %out109 = load ptr, ptr %out, align 8, !dbg !327
  %concat110 = call ptr @__vela_string_concat(ptr %out109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !327
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !327
  %concat112 = call ptr @__vela_string_concat(i64 %concat.i64111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !327
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !327
  store i64 %concat.i64113, ptr %out, align 8, !dbg !327
  br label %merge108, !dbg !327

else107:                                          ; preds = %while.body
  %out114 = load ptr, ptr %out, align 8, !dbg !328
  %concat115 = call ptr @__vela_string_concat(ptr %out114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !328
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !328
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !328
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !328
  store i64 %concat.i64118, ptr %out, align 8, !dbg !328
  br label %merge108, !dbg !328

merge108:                                         ; preds = %else107, %then106
  %ifval119 = phi i64 [ %concat.i64113, %then106 ], [ %concat.i64118, %else107 ], !dbg !328
  %i120 = load i64, ptr %i, align 8, !dbg !323
  %add = add i64 %i120, 1, !dbg !323
  store i64 %add, ptr %i, align 8, !dbg !323
  br label %while.cond, !dbg !323
}

define ptr @format_feature_summary(ptr %0) !dbg !329 {
entry:
  %config = alloca ptr, align 8, !dbg !324
  store ptr %0, ptr %config, align 8, !dbg !324
  %config1 = load ptr, ptr %config, align 8, !dbg !324
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !324
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !324
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !324
  %features = load i64, ptr %field, align 8, !dbg !324
  %call = call i64 @List.len(i64 %features), !dbg !324
  %eq = icmp eq i64 %call, 0, !dbg !324
  %eq.i64 = zext i1 %eq to i64, !dbg !324
  %cond = trunc i64 %eq.i64 to i1, !dbg !324
  br i1 %cond, label %then, label %else, !dbg !324

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %en = alloca i64, align 8, !dbg !337
  store i64 0, ptr %en, align 8, !dbg !337
    #dbg_declare(ptr %en, !331, !DIExpression(), !338)
  %dis = alloca i64, align 8, !dbg !339
  store i64 0, ptr %dis, align 8, !dbg !339
    #dbg_declare(ptr %dis, !332, !DIExpression(), !340)
  %i = alloca i64, align 8, !dbg !341
  store i64 0, ptr %i, align 8, !dbg !341
    #dbg_declare(ptr %i, !333, !DIExpression(), !342)
  br label %while.cond, !dbg !343

while.cond:                                       ; preds = %merge20, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !343
  %config3 = load ptr, ptr %config, align 8, !dbg !343
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !343
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !343
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !343
  %features7 = load i64, ptr %field6, align 8, !dbg !343
  %call8 = call i64 @List.len(i64 %features7), !dbg !343
  %lt = icmp slt i64 %i2, %call8, !dbg !343
  %lt.i64 = zext i1 %lt to i64, !dbg !343
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !343
  br i1 %cond9, label %while.body, label %while.end, !dbg !343

while.body:                                       ; preds = %while.cond
  %config10 = load ptr, ptr %config, align 8, !dbg !343
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !343
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !343
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !343
  %features14 = load i64, ptr %field13, align 8, !dbg !343
  %i15 = load i64, ptr %i, align 8, !dbg !343
  %call16 = call i64 @List.get(i64 %features14, i64 %i15), !dbg !343
  %f.ptr = inttoptr i64 %call16 to ptr, !dbg !343
  %fget = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr), !dbg !343
  %cond17 = trunc i64 %fget to i1, !dbg !343
  br i1 %cond17, label %then18, label %else19, !dbg !343

while.end:                                        ; preds = %while.cond
  %out = alloca ptr, align 8, !dbg !344
  %en26 = load i64, ptr %en, align 8, !dbg !344
  %istr = call ptr @__vela_i64_to_string(i64 %en26), !dbg !344
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !344
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !344
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !344
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !344
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !344
  %dis29 = load i64, ptr %dis, align 8, !dbg !344
  %istr30 = call ptr @__vela_i64_to_string(i64 %dis29), !dbg !344
  %istr.i6431 = ptrtoint ptr %istr30 to i64, !dbg !344
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i6431), !dbg !344
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !344
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !344
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !344
  store i64 %concat.i6435, ptr %out, align 8, !dbg !344
    #dbg_declare(ptr %out, !334, !DIExpression(), !345)
  store i64 0, ptr %i, align 8, !dbg !346
  br label %while.cond36, !dbg !347

then18:                                           ; preds = %while.body
  %en21 = load i64, ptr %en, align 8, !dbg !348
  %add = add i64 %en21, 1, !dbg !348
  store i64 %add, ptr %en, align 8, !dbg !348
  br label %merge20, !dbg !348

else19:                                           ; preds = %while.body
  %dis22 = load i64, ptr %dis, align 8, !dbg !349
  %add23 = add i64 %dis22, 1, !dbg !349
  store i64 %add23, ptr %dis, align 8, !dbg !349
  br label %merge20, !dbg !349

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %add, %then18 ], [ %add23, %else19 ], !dbg !349
  %i24 = load i64, ptr %i, align 8, !dbg !350
  %add25 = add i64 %i24, 1, !dbg !350
  store i64 %add25, ptr %i, align 8, !dbg !350
  br label %while.cond, !dbg !350

while.cond36:                                     ; preds = %merge61, %while.end
  %i39 = load i64, ptr %i, align 8, !dbg !347
  %config40 = load ptr, ptr %config, align 8, !dbg !347
  %v.i6441 = ptrtoint ptr %config40 to i64, !dbg !347
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !347
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !347
  %features44 = load i64, ptr %field43, align 8, !dbg !347
  %call45 = call i64 @List.len(i64 %features44), !dbg !347
  %lt46 = icmp slt i64 %i39, %call45, !dbg !347
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !347
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !347
  br i1 %cond48, label %while.body37, label %while.end38, !dbg !347

while.body37:                                     ; preds = %while.cond36
  %config49 = load ptr, ptr %config, align 8, !dbg !351
  %v.i6450 = ptrtoint ptr %config49 to i64, !dbg !351
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !351
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !351
  %features53 = load i64, ptr %field52, align 8, !dbg !351
  %i54 = load i64, ptr %i, align 8, !dbg !351
  %call55 = call i64 @List.get(i64 %features53, i64 %i54), !dbg !351
  %f = alloca i64, align 8, !dbg !351
  store i64 %call55, ptr %f, align 8, !dbg !351
    #dbg_declare(ptr %f, !335, !DIExpression(), !352)
  %f.ptr56 = inttoptr i64 %call55 to ptr, !dbg !351
  %fget57 = call i64 @FeatureResolution.__field_get_enabled(ptr %f.ptr56), !dbg !351
  %cond58 = trunc i64 %fget57 to i1, !dbg !351
  br i1 %cond58, label %then59, label %else60, !dbg !351

while.end38:                                      ; preds = %while.cond36
  %out87 = load ptr, ptr %out, align 8, !dbg !353
  %v.i6488 = ptrtoint ptr %out87 to i64, !dbg !353
  %ret.ptr = inttoptr i64 %v.i6488 to ptr, !dbg !353
  ret ptr %ret.ptr, !dbg !353

then59:                                           ; preds = %while.body37
  %out62 = load ptr, ptr %out, align 8, !dbg !354
  %concat63 = call ptr @__vela_string_concat(ptr %out62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !354
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !354
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !354
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !354
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !354
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !354
  store i64 %concat.i6472, ptr %out, align 8, !dbg !354
  br label %merge61, !dbg !354

else60:                                           ; preds = %while.body37
  %out73 = load ptr, ptr %out, align 8, !dbg !355
  %concat74 = call ptr @__vela_string_concat(ptr %out73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !355
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !355
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !355
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !355
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !355
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !355
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !355
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !355
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !355
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !355
  store i64 %concat.i6483, ptr %out, align 8, !dbg !355
  br label %merge61, !dbg !355

merge61:                                          ; preds = %else60, %then59
  %ifval84 = phi i64 [ %concat.i6472, %then59 ], [ %concat.i6483, %else60 ], !dbg !355
  %i85 = load i64, ptr %i, align 8, !dbg !356
  %add86 = add i64 %i85, 1, !dbg !356
  store i64 %add86, ptr %i, align 8, !dbg !356
  br label %while.cond36, !dbg !356
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/kconfig.vl", directory: ".")
!2 = distinct !DISubprogram(name: "trim_spaces", linkageName: "trim_spaces", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "start", scope: !2, file: !1, line: 9, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "end", scope: !2, file: !1, line: 13, type: !7)
!9 = !DILocation(line: 8, column: 23, scope: !2)
!10 = !DILocation(line: 9, column: 5, scope: !2)
!11 = !DILocation(line: 9, scope: !2)
!12 = !DILocation(line: 10, column: 5, scope: !2)
!13 = !DILocation(line: 13, column: 5, scope: !2)
!14 = !DILocation(line: 13, scope: !2)
!15 = !DILocation(line: 14, column: 5, scope: !2)
!16 = !DILocation(line: 11, column: 35, scope: !2)
!17 = !DILocation(line: 11, column: 56, scope: !2)
!18 = !DILocation(line: 15, column: 54, scope: !2)
!19 = !DILocation(line: 15, column: 35, scope: !2)
!20 = !DILocation(line: 18, column: 29, scope: !2)
!21 = !DILocation(line: 20, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "create_default_target", linkageName: "create_default_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 71, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "create_build_config", linkageName: "create_build_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 75, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "create_feature", linkageName: "create_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 86, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "add_feature", linkageName: "add_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = distinct !DISubprogram(name: "set_feature", linkageName: "set_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35}
!31 = !DILocalVariable(name: "found", scope: !29, file: !1, line: 117, type: !7)
!32 = !DILocalVariable(name: "new_list", scope: !29, file: !1, line: 118, type: !7)
!33 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 119, type: !7)
!34 = !DILocalVariable(name: "f", scope: !29, file: !1, line: 121, type: !7)
!35 = !DILocalVariable(name: "updated", scope: !29, file: !1, line: 124, type: !7)
!36 = !DILocation(line: 117, column: 5, scope: !29)
!37 = !DILocation(line: 117, scope: !29)
!38 = !DILocation(line: 118, column: 5, scope: !29)
!39 = !DILocation(line: 118, scope: !29)
!40 = !DILocation(line: 119, column: 5, scope: !29)
!41 = !DILocation(line: 119, scope: !29)
!42 = !DILocation(line: 120, column: 5, scope: !29)
!43 = !DILocation(line: 121, column: 9, scope: !29)
!44 = !DILocation(line: 121, scope: !29)
!45 = !DILocation(line: 132, column: 11, scope: !29)
!46 = !DILocation(line: 123, column: 19, scope: !29)
!47 = !DILocation(line: 124, column: 13, scope: !29)
!48 = !DILocation(line: 124, scope: !29)
!49 = !DILocation(line: 134, column: 32, scope: !29)
!50 = !DILocation(line: 135, column: 5, scope: !29)
!51 = distinct !DISubprogram(name: "is_feature_enabled", linkageName: "is_feature_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54}
!53 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 139, type: !7)
!54 = !DILocalVariable(name: "f", scope: !51, file: !1, line: 141, type: !7)
!55 = !DILocation(line: 139, column: 5, scope: !51)
!56 = !DILocation(line: 139, scope: !51)
!57 = !DILocation(line: 140, column: 5, scope: !51)
!58 = !DILocation(line: 141, column: 9, scope: !51)
!59 = !DILocation(line: 141, scope: !51)
!60 = !DILocation(line: 145, column: 5, scope: !51)
!61 = !DILocation(line: 142, column: 29, scope: !51)
!62 = !DILocation(line: 143, column: 11, scope: !51)
!63 = distinct !DISubprogram(name: "resolve_features", linkageName: "resolve_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85}
!65 = !DILocalVariable(name: "results", scope: !63, file: !1, line: 174, type: !7)
!66 = !DILocalVariable(name: "enabled_names", scope: !63, file: !1, line: 176, type: !7)
!67 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 177, type: !7)
!68 = !DILocalVariable(name: "f", scope: !63, file: !1, line: 179, type: !7)
!69 = !DILocalVariable(name: "changed", scope: !63, file: !1, line: 185, type: !7)
!70 = !DILocalVariable(name: "fi", scope: !63, file: !1, line: 188, type: !7)
!71 = !DILocalVariable(name: "f", scope: !63, file: !1, line: 190, type: !7)
!72 = !DILocalVariable(name: "cur", scope: !63, file: !1, line: 191, type: !7)
!73 = !DILocalVariable(name: "ri", scope: !63, file: !1, line: 193, type: !7)
!74 = !DILocalVariable(name: "deps_ok", scope: !63, file: !1, line: 194, type: !7)
!75 = !DILocalVariable(name: "missing_dep", scope: !63, file: !1, line: 195, type: !7)
!76 = !DILocalVariable(name: "req", scope: !63, file: !1, line: 197, type: !7)
!77 = !DILocalVariable(name: "found_enabled", scope: !63, file: !1, line: 198, type: !7)
!78 = !DILocalVariable(name: "si", scope: !63, file: !1, line: 199, type: !7)
!79 = !DILocalVariable(name: "new_results", scope: !63, file: !1, line: 212, type: !7)
!80 = !DILocalVariable(name: "ni", scope: !63, file: !1, line: 213, type: !7)
!81 = !DILocalVariable(name: "ri2", scope: !63, file: !1, line: 228, type: !7)
!82 = !DILocalVariable(name: "r", scope: !63, file: !1, line: 230, type: !7)
!83 = !DILocalVariable(name: "new_results2", scope: !63, file: !1, line: 232, type: !7)
!84 = !DILocalVariable(name: "ni2", scope: !63, file: !1, line: 233, type: !7)
!85 = !DILocalVariable(name: "reason", scope: !63, file: !1, line: 236, type: !7)
!86 = !DILocation(line: 174, column: 5, scope: !63)
!87 = !DILocation(line: 174, scope: !63)
!88 = !DILocation(line: 176, column: 5, scope: !63)
!89 = !DILocation(line: 176, scope: !63)
!90 = !DILocation(line: 177, column: 5, scope: !63)
!91 = !DILocation(line: 177, scope: !63)
!92 = !DILocation(line: 178, column: 5, scope: !63)
!93 = !DILocation(line: 179, column: 9, scope: !63)
!94 = !DILocation(line: 179, scope: !63)
!95 = !DILocation(line: 185, column: 5, scope: !63)
!96 = !DILocation(line: 185, scope: !63)
!97 = !DILocation(line: 186, column: 5, scope: !63)
!98 = !DILocation(line: 182, column: 11, scope: !63)
!99 = !DILocation(line: 187, column: 17, scope: !63)
!100 = !DILocation(line: 188, column: 9, scope: !63)
!101 = !DILocation(line: 188, scope: !63)
!102 = !DILocation(line: 189, column: 9, scope: !63)
!103 = !DILocation(line: 228, column: 5, scope: !63)
!104 = !DILocation(line: 228, scope: !63)
!105 = !DILocation(line: 229, column: 5, scope: !63)
!106 = !DILocation(line: 190, column: 13, scope: !63)
!107 = !DILocation(line: 190, scope: !63)
!108 = !DILocation(line: 191, column: 13, scope: !63)
!109 = !DILocation(line: 191, scope: !63)
!110 = !DILocation(line: 224, column: 16, scope: !63)
!111 = !DILocation(line: 193, column: 17, scope: !63)
!112 = !DILocation(line: 193, scope: !63)
!113 = !DILocation(line: 194, column: 17, scope: !63)
!114 = !DILocation(line: 194, scope: !63)
!115 = !DILocation(line: 195, column: 17, scope: !63)
!116 = !DILocation(line: 195, scope: !63)
!117 = !DILocation(line: 196, column: 17, scope: !63)
!118 = !DILocation(line: 221, column: 29, scope: !63)
!119 = !DILocation(line: 197, column: 21, scope: !63)
!120 = !DILocation(line: 197, scope: !63)
!121 = !DILocation(line: 198, column: 21, scope: !63)
!122 = !DILocation(line: 198, scope: !63)
!123 = !DILocation(line: 199, column: 21, scope: !63)
!124 = !DILocation(line: 199, scope: !63)
!125 = !DILocation(line: 200, column: 21, scope: !63)
!126 = !DILocation(line: 208, column: 24, scope: !63)
!127 = !DILocation(line: 202, column: 28, scope: !63)
!128 = !DILocation(line: 201, column: 100, scope: !63)
!129 = !DILocation(line: 205, column: 33, scope: !63)
!130 = !DILocation(line: 206, column: 37, scope: !63)
!131 = !DILocation(line: 212, column: 21, scope: !63)
!132 = !DILocation(line: 212, scope: !63)
!133 = !DILocation(line: 213, column: 21, scope: !63)
!134 = !DILocation(line: 213, scope: !63)
!135 = !DILocation(line: 214, column: 21, scope: !63)
!136 = !DILocation(line: 220, column: 29, scope: !63)
!137 = !DILocation(line: 218, column: 28, scope: !63)
!138 = !DILocation(line: 230, column: 9, scope: !63)
!139 = !DILocation(line: 230, scope: !63)
!140 = !DILocation(line: 246, column: 5, scope: !63)
!141 = !DILocation(line: 232, column: 13, scope: !63)
!142 = !DILocation(line: 232, scope: !63)
!143 = !DILocation(line: 233, column: 13, scope: !63)
!144 = !DILocation(line: 233, scope: !63)
!145 = !DILocation(line: 234, column: 13, scope: !63)
!146 = !DILocation(line: 242, column: 21, scope: !63)
!147 = !DILocation(line: 244, column: 13, scope: !63)
!148 = !DILocation(line: 236, column: 21, scope: !63)
!149 = !DILocation(line: 236, scope: !63)
!150 = !DILocation(line: 237, column: 43, scope: !63)
!151 = !DILocation(line: 240, column: 21, scope: !63)
!152 = distinct !DISubprogram(name: "validate_features", linkageName: "validate_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155, !156, !157, !158}
!154 = !DILocalVariable(name: "i", scope: !152, file: !1, line: 274, type: !7)
!155 = !DILocalVariable(name: "f", scope: !152, file: !1, line: 276, type: !7)
!156 = !DILocalVariable(name: "ci", scope: !152, file: !1, line: 281, type: !7)
!157 = !DILocalVariable(name: "cname", scope: !152, file: !1, line: 283, type: !7)
!158 = !DILocalVariable(name: "ri", scope: !152, file: !1, line: 289, type: !7)
!159 = !DILocation(line: 274, column: 5, scope: !152)
!160 = !DILocation(line: 274, scope: !152)
!161 = !DILocation(line: 275, column: 5, scope: !152)
!162 = !DILocation(line: 276, column: 9, scope: !152)
!163 = !DILocation(line: 276, scope: !152)
!164 = !DILocation(line: 298, column: 5, scope: !152)
!165 = !DILocation(line: 278, column: 15, scope: !152)
!166 = !DILocation(line: 279, column: 13, scope: !152)
!167 = !DILocation(line: 281, column: 9, scope: !152)
!168 = !DILocation(line: 281, scope: !152)
!169 = !DILocation(line: 282, column: 9, scope: !152)
!170 = !DILocation(line: 283, column: 13, scope: !152)
!171 = !DILocation(line: 283, scope: !152)
!172 = !DILocation(line: 289, column: 9, scope: !152)
!173 = !DILocation(line: 289, scope: !152)
!174 = !DILocation(line: 290, column: 9, scope: !152)
!175 = !DILocation(line: 285, column: 17, scope: !152)
!176 = !DILocation(line: 287, column: 16, scope: !152)
!177 = !DILocation(line: 296, column: 11, scope: !152)
!178 = !DILocation(line: 292, column: 17, scope: !152)
!179 = !DILocation(line: 294, column: 16, scope: !152)
!180 = distinct !DISubprogram(name: "parse_config_line", linkageName: "parse_config_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183, !184, !185, !186, !187}
!182 = !DILocalVariable(name: "trimmed", scope: !180, file: !1, line: 322, type: !7)
!183 = !DILocalVariable(name: "end", scope: !180, file: !1, line: 326, type: !7)
!184 = !DILocalVariable(name: "eq_pos", scope: !180, file: !1, line: 333, type: !7)
!185 = !DILocalVariable(name: "si", scope: !180, file: !1, line: 334, type: !7)
!186 = !DILocalVariable(name: "raw_key", scope: !180, file: !1, line: 343, type: !7)
!187 = !DILocalVariable(name: "raw_val", scope: !180, file: !1, line: 344, type: !7)
!188 = !DILocation(line: 322, column: 5, scope: !180)
!189 = !DILocation(line: 322, scope: !180)
!190 = !DILocation(line: 323, column: 29, scope: !180)
!191 = !DILocation(line: 324, column: 27, scope: !180)
!192 = !DILocation(line: 326, column: 9, scope: !180)
!193 = !DILocation(line: 326, scope: !180)
!194 = !DILocation(line: 327, column: 9, scope: !180)
!195 = !DILocation(line: 331, column: 9, scope: !180)
!196 = !DILocation(line: 333, column: 5, scope: !180)
!197 = !DILocation(line: 333, scope: !180)
!198 = !DILocation(line: 334, column: 5, scope: !180)
!199 = !DILocation(line: 334, scope: !180)
!200 = !DILocation(line: 335, column: 5, scope: !180)
!201 = !DILocation(line: 328, column: 37, scope: !180)
!202 = !DILocation(line: 329, column: 17, scope: !180)
!203 = !DILocation(line: 340, column: 12, scope: !180)
!204 = !DILocation(line: 337, column: 20, scope: !180)
!205 = !DILocation(line: 338, column: 13, scope: !180)
!206 = !DILocation(line: 342, column: 21, scope: !180)
!207 = !DILocation(line: 343, column: 5, scope: !180)
!208 = !DILocation(line: 343, scope: !180)
!209 = !DILocation(line: 344, column: 5, scope: !180)
!210 = !DILocation(line: 344, scope: !180)
!211 = !DILocation(line: 345, column: 45, scope: !180)
!212 = !DILocation(line: 346, column: 5, scope: !180)
!213 = distinct !DISubprogram(name: "parse_config_file", linkageName: "parse_config_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220, !221}
!215 = !DILocalVariable(name: "entries", scope: !213, file: !1, line: 350, type: !7)
!216 = !DILocalVariable(name: "current_section", scope: !213, file: !1, line: 351, type: !7)
!217 = !DILocalVariable(name: "line_start", scope: !213, file: !1, line: 352, type: !7)
!218 = !DILocalVariable(name: "pos", scope: !213, file: !1, line: 353, type: !7)
!219 = !DILocalVariable(name: "is_nl", scope: !213, file: !1, line: 355, type: !7)
!220 = !DILocalVariable(name: "line", scope: !213, file: !1, line: 362, type: !7)
!221 = !DILocalVariable(name: "entry", scope: !213, file: !1, line: 363, type: !7)
!222 = !DILocation(line: 350, column: 5, scope: !213)
!223 = !DILocation(line: 350, scope: !213)
!224 = !DILocation(line: 351, column: 5, scope: !213)
!225 = !DILocation(line: 351, scope: !213)
!226 = !DILocation(line: 352, column: 5, scope: !213)
!227 = !DILocation(line: 352, scope: !213)
!228 = !DILocation(line: 353, column: 5, scope: !213)
!229 = !DILocation(line: 353, scope: !213)
!230 = !DILocation(line: 354, column: 5, scope: !213)
!231 = !DILocation(line: 355, column: 9, scope: !213)
!232 = !DILocation(line: 355, scope: !213)
!233 = !DILocation(line: 376, column: 5, scope: !213)
!234 = !DILocation(line: 356, column: 41, scope: !213)
!235 = !DILocation(line: 358, column: 43, scope: !213)
!236 = !DILocation(line: 372, column: 24, scope: !213)
!237 = !DILocation(line: 374, column: 13, scope: !213)
!238 = !DILocation(line: 362, column: 17, scope: !213)
!239 = !DILocation(line: 362, scope: !213)
!240 = !DILocation(line: 363, column: 17, scope: !213)
!241 = !DILocation(line: 363, scope: !213)
!242 = !DILocation(line: 365, column: 37, scope: !213)
!243 = distinct !DISubprogram(name: "parse_i64_simple", linkageName: "parse_i64_simple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !244)
!244 = !{!245, !246, !247, !248}
!245 = !DILocalVariable(name: "result", scope: !243, file: !1, line: 399, type: !7)
!246 = !DILocalVariable(name: "neg", scope: !243, file: !1, line: 400, type: !7)
!247 = !DILocalVariable(name: "i", scope: !243, file: !1, line: 401, type: !7)
!248 = !DILocalVariable(name: "ch", scope: !243, file: !1, line: 409, type: !7)
!249 = !DILocation(line: 399, column: 5, scope: !243)
!250 = !DILocation(line: 399, scope: !243)
!251 = !DILocation(line: 400, column: 5, scope: !243)
!252 = !DILocation(line: 400, scope: !243)
!253 = !DILocation(line: 401, column: 5, scope: !243)
!254 = !DILocation(line: 401, scope: !243)
!255 = !DILocation(line: 405, column: 15, scope: !243)
!256 = !DILocation(line: 408, column: 5, scope: !243)
!257 = !DILocation(line: 404, column: 17, scope: !243)
!258 = !DILocation(line: 409, column: 9, scope: !243)
!259 = !DILocation(line: 409, scope: !243)
!260 = !DILocation(line: 413, column: 11, scope: !243)
!261 = !DILocation(line: 411, column: 34, scope: !243)
!262 = !DILocation(line: 415, column: 14, scope: !243)
!263 = !DILocation(line: 416, column: 5, scope: !243)
!264 = distinct !DISubprogram(name: "is_truthy", linkageName: "is_truthy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 420, column: 22, scope: !264)
!266 = !DILocation(line: 421, column: 19, scope: !264)
!267 = !DILocation(line: 422, column: 21, scope: !264)
!268 = !DILocation(line: 423, column: 20, scope: !264)
!269 = !DILocation(line: 424, column: 5, scope: !264)
!270 = distinct !DISubprogram(name: "apply_config_entries", linkageName: "apply_config_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272, !273, !274}
!272 = !DILocalVariable(name: "i", scope: !270, file: !1, line: 428, type: !7)
!273 = !DILocalVariable(name: "e", scope: !270, file: !1, line: 430, type: !7)
!274 = !DILocalVariable(name: "found", scope: !270, file: !1, line: 445, type: !7)
!275 = !DILocation(line: 428, column: 5, scope: !270)
!276 = !DILocation(line: 428, scope: !270)
!277 = !DILocation(line: 429, column: 5, scope: !270)
!278 = !DILocation(line: 430, column: 9, scope: !270)
!279 = !DILocation(line: 430, scope: !270)
!280 = !DILocation(line: 452, column: 5, scope: !270)
!281 = !DILocation(line: 435, column: 57, scope: !270)
!282 = !DILocation(line: 432, column: 56, scope: !270)
!283 = !DILocation(line: 433, column: 58, scope: !270)
!284 = !DILocation(line: 434, column: 44, scope: !270)
!285 = !DILocation(line: 442, column: 57, scope: !270)
!286 = !DILocation(line: 438, column: 53, scope: !270)
!287 = !DILocation(line: 439, column: 49, scope: !270)
!288 = !DILocation(line: 440, column: 51, scope: !270)
!289 = !DILocation(line: 441, column: 51, scope: !270)
!290 = !DILocation(line: 445, column: 13, scope: !270)
!291 = !DILocation(line: 445, scope: !270)
!292 = !DILocation(line: 450, column: 11, scope: !270)
!293 = distinct !DISubprogram(name: "set_target", linkageName: "set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 472, column: 24, scope: !293)
!295 = !DILocation(line: 473, column: 22, scope: !293)
!296 = distinct !DISubprogram(name: "matches_target", linkageName: "matches_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!297 = !DILocation(line: 477, column: 37, scope: !296)
!298 = !DILocation(line: 478, column: 33, scope: !296)
!299 = !DILocation(line: 479, column: 5, scope: !296)
!300 = distinct !DISubprogram(name: "format_config", linkageName: "format_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304}
!302 = !DILocalVariable(name: "out", scope: !300, file: !1, line: 496, type: !7)
!303 = !DILocalVariable(name: "i", scope: !300, file: !1, line: 509, type: !7)
!304 = !DILocalVariable(name: "f", scope: !300, file: !1, line: 511, type: !7)
!305 = !DILocation(line: 496, column: 5, scope: !300)
!306 = !DILocation(line: 496, scope: !300)
!307 = !DILocation(line: 497, column: 9, scope: !300)
!308 = !DILocation(line: 498, column: 9, scope: !300)
!309 = !DILocation(line: 499, column: 32, scope: !300)
!310 = !DILocation(line: 499, column: 74, scope: !300)
!311 = !DILocation(line: 500, column: 25, scope: !300)
!312 = !DILocation(line: 500, column: 60, scope: !300)
!313 = !DILocation(line: 501, column: 9, scope: !300)
!314 = !DILocation(line: 502, column: 9, scope: !300)
!315 = !DILocation(line: 503, column: 9, scope: !300)
!316 = !DILocation(line: 504, column: 9, scope: !300)
!317 = !DILocation(line: 505, column: 9, scope: !300)
!318 = !DILocation(line: 506, column: 9, scope: !300)
!319 = !DILocation(line: 508, column: 13, scope: !300)
!320 = !DILocation(line: 509, column: 9, scope: !300)
!321 = !DILocation(line: 509, scope: !300)
!322 = !DILocation(line: 510, column: 9, scope: !300)
!323 = !DILocation(line: 513, column: 15, scope: !300)
!324 = !DILocation(line: 516, column: 5, scope: !300)
!325 = !DILocation(line: 511, column: 13, scope: !300)
!326 = !DILocation(line: 511, scope: !300)
!327 = !DILocation(line: 512, column: 32, scope: !300)
!328 = !DILocation(line: 512, column: 72, scope: !300)
!329 = distinct !DISubprogram(name: "format_feature_summary", linkageName: "format_feature_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331, !332, !333, !334, !335}
!331 = !DILocalVariable(name: "en", scope: !329, file: !1, line: 521, type: !7)
!332 = !DILocalVariable(name: "dis", scope: !329, file: !1, line: 522, type: !7)
!333 = !DILocalVariable(name: "i", scope: !329, file: !1, line: 523, type: !7)
!334 = !DILocalVariable(name: "out", scope: !329, file: !1, line: 528, type: !7)
!335 = !DILocalVariable(name: "f", scope: !329, file: !1, line: 531, type: !7)
!336 = !DILocation(line: 520, column: 37, scope: !329)
!337 = !DILocation(line: 521, column: 5, scope: !329)
!338 = !DILocation(line: 521, scope: !329)
!339 = !DILocation(line: 522, column: 5, scope: !329)
!340 = !DILocation(line: 522, scope: !329)
!341 = !DILocation(line: 523, column: 5, scope: !329)
!342 = !DILocation(line: 523, scope: !329)
!343 = !DILocation(line: 524, column: 5, scope: !329)
!344 = !DILocation(line: 528, column: 5, scope: !329)
!345 = !DILocation(line: 528, scope: !329)
!346 = !DILocation(line: 529, column: 7, scope: !329)
!347 = !DILocation(line: 530, column: 5, scope: !329)
!348 = !DILocation(line: 525, column: 48, scope: !329)
!349 = !DILocation(line: 525, column: 70, scope: !329)
!350 = !DILocation(line: 526, column: 11, scope: !329)
!351 = !DILocation(line: 531, column: 9, scope: !329)
!352 = !DILocation(line: 531, scope: !329)
!353 = !DILocation(line: 535, column: 5, scope: !329)
!354 = !DILocation(line: 532, column: 28, scope: !329)
!355 = !DILocation(line: 532, column: 82, scope: !329)
!356 = !DILocation(line: 533, column: 11, scope: !329)

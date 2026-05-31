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
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" conflicts with \00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"feature \00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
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
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"os = \00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"cpu = \00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"abi = \00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vendor = \00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.69 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A[features]\0A\00" }>
@.vstr.70 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
@.vstr.71 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" = true\0A\00" }>
@.vstr.72 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
@.vstr.73 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" = false\0A\00" }>
@.vstr.74 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"no features configured\00" }>
@.vstr.75 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Features: \00" }>
@.vstr.76 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" enabled, \00" }>
@.vstr.77 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" disabled\0A\00" }>
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  + \00" }>
@.vstr.79 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.81 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"{f.description}\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  - \00" }>
@.vstr.84 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{f.name}\00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.86 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"{f.description}\00" }>
@.vstr.87 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare i64 @println(i64)

define internal i64 @trim_spaces(i64 %0) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %s1 = load i64, ptr %s, align 8, !tbaa !9
  %call = call i64 @len(i64 %s1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %s2 = load i64, ptr %s, align 8, !dbg !13, !tbaa !9
  ret i64 %s2, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !14
  store i64 0, ptr %start, align 8, !dbg !14, !tbaa !9
    #dbg_declare(ptr %start, !6, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge14, %merge
  %start3 = load i64, ptr %start, align 8, !dbg !16, !tbaa !9
  %s4 = load i64, ptr %s, align 8, !dbg !16, !tbaa !9
  %call5 = call i64 @len(i64 %s4), !dbg !16
  %lt = icmp slt i64 %start3, %call5, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond6, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %s7 = load i64, ptr %s, align 8, !dbg !16, !tbaa !9
  %start8 = load i64, ptr %start, align 8, !dbg !16, !tbaa !9
  %chr = call i64 @byte_at(i64 %s7, i64 %start8), !dbg !16
  %eq9 = icmp eq i64 %chr, 32, !dbg !16
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !16
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !16
  br i1 %cond11, label %then12, label %else13, !dbg !16

while.end:                                        ; preds = %else13, %while.cond
  %end = alloca i64, align 8, !dbg !17
  %s16 = load i64, ptr %s, align 8, !dbg !17, !tbaa !9
  %call17 = call i64 @len(i64 %s16), !dbg !17
  store i64 %call17, ptr %end, align 8, !dbg !17, !tbaa !9
    #dbg_declare(ptr %end, !8, !DIExpression(), !18)
  br label %while.cond18, !dbg !19

then12:                                           ; preds = %while.body
  %start15 = load i64, ptr %start, align 8, !dbg !20, !tbaa !9
  %add = add i64 %start15, 1, !dbg !20
  store i64 %add, ptr %start, align 8, !dbg !20, !tbaa !9
  br label %merge14, !dbg !20

else13:                                           ; preds = %while.body
  br label %while.end, !dbg !21

merge14:                                          ; preds = %post.break, %then12
  %ifval = phi i64 [ %add, %then12 ], [ 0, %post.break ], !dbg !21
  br label %while.cond, !dbg !21

post.break:                                       ; No predecessors!
  br label %merge14, !dbg !21

while.cond18:                                     ; preds = %merge32, %while.end
  %end21 = load i64, ptr %end, align 8, !dbg !19, !tbaa !9
  %start22 = load i64, ptr %start, align 8, !dbg !19, !tbaa !9
  %gt = icmp sgt i64 %end21, %start22, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond23, label %while.body19, label %while.end20, !dbg !19

while.body19:                                     ; preds = %while.cond18
  %s24 = load i64, ptr %s, align 8, !dbg !19, !tbaa !9
  %end25 = load i64, ptr %end, align 8, !dbg !19, !tbaa !9
  %sub = sub i64 %end25, 1, !dbg !19
  %chr26 = call i64 @byte_at(i64 %s24, i64 %sub), !dbg !19
  %eq27 = icmp eq i64 %chr26, 32, !dbg !19
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !19
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !19
  br i1 %cond29, label %then30, label %else31, !dbg !19

while.end20:                                      ; preds = %else31, %while.cond18
  %start37 = load i64, ptr %start, align 8, !dbg !22, !tbaa !9
  %eq38 = icmp eq i64 %start37, 0, !dbg !22
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !22
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !22
  br i1 %cond40, label %then41, label %else42, !dbg !22

then30:                                           ; preds = %while.body19
  %end33 = load i64, ptr %end, align 8, !dbg !23, !tbaa !9
  %sub34 = sub i64 %end33, 1, !dbg !23
  store i64 %sub34, ptr %end, align 8, !dbg !23, !tbaa !9
  br label %merge32, !dbg !23

else31:                                           ; preds = %while.body19
  br label %while.end20, !dbg !22

merge32:                                          ; preds = %post.break35, %then30
  %ifval36 = phi i64 [ %sub34, %then30 ], [ 0, %post.break35 ], !dbg !22
  br label %while.cond18, !dbg !22

post.break35:                                     ; No predecessors!
  br label %merge32, !dbg !22

then41:                                           ; preds = %while.end20
  %end44 = load i64, ptr %end, align 8, !dbg !22, !tbaa !9
  %s45 = load i64, ptr %s, align 8, !dbg !22, !tbaa !9
  %call46 = call i64 @len(i64 %s45), !dbg !22
  %eq47 = icmp eq i64 %end44, %call46, !dbg !22
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !22
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !22
  br i1 %cond49, label %then50, label %else51, !dbg !22

else42:                                           ; preds = %while.end20
  br label %merge43, !dbg !24

merge43:                                          ; preds = %else42, %merge52
  %ifval54 = phi i64 [ 0, %merge52 ], [ 0, %else42 ], !dbg !24
  %s55 = load i64, ptr %s, align 8, !dbg !25, !tbaa !9
  %start56 = load i64, ptr %start, align 8, !dbg !25, !tbaa !9
  %end57 = load i64, ptr %end, align 8, !dbg !25, !tbaa !9
  %call58 = call i64 @slice(i64 %s55, i64 %start56, i64 %end57), !dbg !25
  ret i64 %call58, !dbg !25

then50:                                           ; preds = %then41
  %s53 = load i64, ptr %s, align 8, !dbg !24, !tbaa !9
  ret i64 %s53, !dbg !24

else51:                                           ; preds = %then41
  br label %merge52, !dbg !24

merge52:                                          ; preds = %else51
  br label %merge43, !dbg !24
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @FeatureFlag.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %name = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %name, !dbg !25
}

define i64 @FeatureFlag.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureFlag.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %description = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %description, !dbg !25
}

define i64 @FeatureFlag.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureFlag.__field_get_default_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %default_enabled = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %default_enabled, !dbg !25
}

define i64 @FeatureFlag.__field_set_default_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureFlag.__field_get_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %enabled = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %enabled, !dbg !25
}

define i64 @FeatureFlag.__field_set_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureFlag.__field_get_requires(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  %requires = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %requires, !dbg !25
}

define i64 @FeatureFlag.__field_set_requires(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureFlag.__field_get_conflicts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !25
  %conflicts = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %conflicts, !dbg !25
}

define i64 @FeatureFlag.__field_set_conflicts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildTarget.__field_get_arch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %arch = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %arch, !dbg !25
}

define i64 @BuildTarget.__field_set_arch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildTarget.__field_get_os(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %os = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %os, !dbg !25
}

define i64 @BuildTarget.__field_set_os(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildTarget.__field_get_cpu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %cpu = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %cpu, !dbg !25
}

define i64 @BuildTarget.__field_set_cpu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildTarget.__field_get_abi(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %abi = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %abi, !dbg !25
}

define i64 @BuildTarget.__field_set_abi(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildTarget.__field_get_vendor(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  %vendor = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %vendor, !dbg !25
}

define i64 @BuildTarget.__field_set_vendor(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %features = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %features, !dbg !25
}

define i64 @BuildConfig.__field_set_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %target = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %target, !dbg !25
}

define i64 @BuildConfig.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_opt_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %opt_level = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %opt_level, !dbg !25
}

define i64 @BuildConfig.__field_set_opt_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_debug_info(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %debug_info = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %debug_info, !dbg !25
}

define i64 @BuildConfig.__field_set_debug_info(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_lto(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  %lto = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %lto, !dbg !25
}

define i64 @BuildConfig.__field_set_lto(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @BuildConfig.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !25
  %profile_name = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %profile_name, !dbg !25
}

define i64 @BuildConfig.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ConfigError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %message = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %message, !dbg !25
}

define i64 @ConfigError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ConfigError.__field_get_line_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %line_num, !dbg !25
}

define i64 @ConfigError.__field_set_line_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ConfigEntry.__field_get_key(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %key = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %key, !dbg !25
}

define i64 @ConfigEntry.__field_set_key(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ConfigEntry.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %value = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %value, !dbg !25
}

define i64 @ConfigEntry.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ConfigEntry.__field_get_section(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %section = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %section, !dbg !25
}

define i64 @ConfigEntry.__field_set_section(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureResolution.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %name = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %name, !dbg !25
}

define i64 @FeatureResolution.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureResolution.__field_get_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %enabled = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %enabled, !dbg !25
}

define i64 @FeatureResolution.__field_set_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @FeatureResolution.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %reason = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %reason, !dbg !25
}

define i64 @FeatureResolution.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !25
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @create_default_target() !dbg !26 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !27
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !27
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !27
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  ret i64 %struct.i64, !dbg !27
}

declare noalias ptr @malloc(i32)

define i64 @create_build_config() !dbg !28 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %call = call i64 @List.new(), !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %call, ptr %field, align 8, !dbg !29
  %call1 = call i64 @create_default_target(), !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %call1, ptr %field2, align 8, !dbg !29
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 0, ptr %field3, align 8, !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 1, ptr %field4, align 8, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field5, align 8, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  ret i64 %struct.i64, !dbg !29
}

declare i64 @List.new()

define i64 @create_feature(i64 %0, i64 %1, i64 %2) !dbg !30 {
entry:
  %name = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %name, align 8, !dbg !29
  %desc = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %desc, align 8, !dbg !29
  %default_on = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %default_on, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %name1 = load i64, ptr %name, align 8, !dbg !31, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 %name1, ptr %field, align 8, !dbg !31
  %desc2 = load i64, ptr %desc, align 8, !dbg !31, !tbaa !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %desc2, ptr %field3, align 8, !dbg !31
  %default_on4 = load i64, ptr %default_on, align 8, !dbg !31, !tbaa !9
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 %default_on4, ptr %field5, align 8, !dbg !31
  %default_on6 = load i64, ptr %default_on, align 8, !dbg !31, !tbaa !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 %default_on6, ptr %field7, align 8, !dbg !31
  %call = call i64 @List.new(), !dbg !31
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !31
  store i64 %call, ptr %field8, align 8, !dbg !31
  %call9 = call i64 @List.new(), !dbg !31
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !31
  store i64 %call9, ptr %field10, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  ret i64 %struct.i64, !dbg !31
}

define i64 @add_feature(i64 %0, i64 %1) !dbg !32 {
entry:
  %config = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %config, align 8, !dbg !31
  %feature = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %feature, align 8, !dbg !31
  %config1 = load i64, ptr %config, align 8, !dbg !31, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %features = load i64, ptr %field, align 8, !dbg !31
  %feature2 = load i64, ptr %feature, align 8, !dbg !31, !tbaa !9
  %call = call i64 @List.push(i64 %features, i64 %feature2), !dbg !31
  ret i64 %call, !dbg !31
}

declare i64 @List.push(i64, i64)

define i64 @set_feature(i64 %0, i64 %1, i64 %2) !dbg !33 {
entry:
  %config = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %config, align 8, !dbg !31
  %name = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %name, align 8, !dbg !31
  %enabled = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %enabled, align 8, !dbg !31
  %found = alloca i64, align 8, !dbg !40
  store i64 0, ptr %found, align 8, !dbg !40, !tbaa !9
    #dbg_declare(ptr %found, !35, !DIExpression(), !41)
  %new_list = alloca i64, align 8, !dbg !42
  %call = call i64 @List.new(), !dbg !42
  store i64 %call, ptr %new_list, align 8, !dbg !42, !tbaa !9
    #dbg_declare(ptr %new_list, !36, !DIExpression(), !43)
  %i = alloca i64, align 8, !dbg !44
  store i64 0, ptr %i, align 8, !dbg !44, !tbaa !9
    #dbg_declare(ptr %i, !37, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !46, !tbaa !9
  %config2 = load i64, ptr %config, align 8, !dbg !46, !tbaa !9
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %features = load i64, ptr %field, align 8, !dbg !46
  %call3 = call i64 @List.len(i64 %features), !dbg !46
  %lt = icmp slt i64 %i1, %call3, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %config4 = load i64, ptr %config, align 8, !dbg !47, !tbaa !9
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !47
  %features7 = load i64, ptr %field6, align 8, !dbg !47
  %i8 = load i64, ptr %i, align 8, !dbg !47, !tbaa !9
  %call9 = call i64 @List.get(i64 %features7, i64 %i8), !dbg !47
  %f = alloca i64, align 8, !dbg !47
  store i64 %call9, ptr %f, align 8, !dbg !47
    #dbg_declare(ptr %f, !38, !DIExpression(), !48)
  %fget = call i64 @FeatureResolution.__field_get_name(i64 %call9), !dbg !47
  %name10 = load i64, ptr %name, align 8, !dbg !47, !tbaa !9
  %streq = call i64 @str_eq(i64 %fget, i64 %name10), !dbg !47
  %cond11 = trunc i64 %streq to i1, !dbg !47
  br i1 %cond11, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  %found30 = load i64, ptr %found, align 8, !dbg !49, !tbaa !9
  %cond31 = trunc i64 %found30 to i1, !dbg !49
  br i1 %cond31, label %then32, label %else33, !dbg !49

then:                                             ; preds = %while.body
  store i64 1, ptr %found, align 8, !dbg !50, !tbaa !9
  %updated = alloca i64, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %fget12 = call i64 @FeatureResolution.__field_get_name(i64 %call9), !dbg !51
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %fget12, ptr %field13, align 8, !dbg !51
  %fget14 = call i64 @FeatureFlag.__field_get_description(i64 %call9), !dbg !51
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %fget14, ptr %field15, align 8, !dbg !51
  %fget16 = call i64 @FeatureFlag.__field_get_default_enabled(i64 %call9), !dbg !51
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %fget16, ptr %field17, align 8, !dbg !51
  %enabled18 = load i64, ptr %enabled, align 8, !dbg !51, !tbaa !9
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 %enabled18, ptr %field19, align 8, !dbg !51
  %fget20 = call i64 @FeatureFlag.__field_get_requires(i64 %call9), !dbg !51
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 %fget20, ptr %field21, align 8, !dbg !51
  %fget22 = call i64 @FeatureFlag.__field_get_conflicts(i64 %call9), !dbg !51
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 %fget22, ptr %field23, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  store i64 %struct.i64, ptr %updated, align 8, !dbg !51, !tbaa !9
    #dbg_declare(ptr %updated, !39, !DIExpression(), !52)
  %new_list24 = load i64, ptr %new_list, align 8, !dbg !51, !tbaa !9
  %updated25 = load i64, ptr %updated, align 8, !dbg !51, !tbaa !9
  %call26 = call i64 @List.push(i64 %new_list24, i64 %updated25), !dbg !51
  br label %merge, !dbg !51

else:                                             ; preds = %while.body
  %new_list27 = load i64, ptr %new_list, align 8, !dbg !51, !tbaa !9
  %call28 = call i64 @List.push(i64 %new_list27, i64 %call9), !dbg !51
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call26, %then ], [ %call28, %else ], !dbg !51
  %i29 = load i64, ptr %i, align 8, !dbg !49, !tbaa !9
  %add = add i64 %i29, 1, !dbg !49
  store i64 %add, ptr %i, align 8, !dbg !49, !tbaa !9
  br label %while.cond, !dbg !49

then32:                                           ; preds = %while.end
  %new_list35 = load i64, ptr %new_list, align 8, !dbg !53, !tbaa !9
  %config36 = load i64, ptr %config, align 8, !dbg !53, !tbaa !9
  %s.ptr37 = inttoptr i64 %config36 to ptr, !dbg !53
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !53
  store i64 %new_list35, ptr %field38, align 8, !dbg !53
  br label %merge34, !dbg !53

else33:                                           ; preds = %while.end
  br label %merge34, !dbg !53

merge34:                                          ; preds = %else33, %then32
  %ifval39 = phi i64 [ %new_list35, %then32 ], [ 0, %else33 ], !dbg !53
  %found40 = load i64, ptr %found, align 8, !dbg !54, !tbaa !9
  ret i64 %found40, !dbg !54
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @is_feature_enabled(i64 %0, i64 %1) !dbg !55 {
entry:
  %config = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %config, align 8, !dbg !54
  %name = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %name, align 8, !dbg !54
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !9
    #dbg_declare(ptr %i, !57, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !61, !tbaa !9
  %config2 = load i64, ptr %config, align 8, !dbg !61, !tbaa !9
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %features = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @List.len(i64 %features), !dbg !61
  %lt = icmp slt i64 %i1, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %config3 = load i64, ptr %config, align 8, !dbg !62, !tbaa !9
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !62
  %features6 = load i64, ptr %field5, align 8, !dbg !62
  %i7 = load i64, ptr %i, align 8, !dbg !62, !tbaa !9
  %call8 = call i64 @List.get(i64 %features6, i64 %i7), !dbg !62
  %f = alloca i64, align 8, !dbg !62
  store i64 %call8, ptr %f, align 8, !dbg !62
    #dbg_declare(ptr %f, !58, !DIExpression(), !63)
  %fget = call i64 @FeatureResolution.__field_get_name(i64 %call8), !dbg !62
  %name9 = load i64, ptr %name, align 8, !dbg !62, !tbaa !9
  %streq = call i64 @str_eq(i64 %fget, i64 %name9), !dbg !62
  %cond10 = trunc i64 %streq to i1, !dbg !62
  br i1 %cond10, label %then, label %else, !dbg !62

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !64

then:                                             ; preds = %while.body
  %fget11 = call i64 @FeatureResolution.__field_get_enabled(i64 %call8), !dbg !65
  ret i64 %fget11, !dbg !65

else:                                             ; preds = %while.body
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !66, !tbaa !9
  %add = add i64 %i12, 1, !dbg !66
  store i64 %add, ptr %i, align 8, !dbg !66, !tbaa !9
  br label %while.cond, !dbg !66
}

define i64 @resolve_features(i64 %0) !dbg !67 {
entry:
  %config = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %config, align 8, !dbg !64
  %results = alloca i64, align 8, !dbg !90
  %call = call i64 @List.new(), !dbg !90
  store i64 %call, ptr %results, align 8, !dbg !90, !tbaa !9
    #dbg_declare(ptr %results, !69, !DIExpression(), !91)
  %enabled_names = alloca i64, align 8, !dbg !92
  %call1 = call i64 @List.new(), !dbg !92
  store i64 %call1, ptr %enabled_names, align 8, !dbg !92, !tbaa !9
    #dbg_declare(ptr %enabled_names, !70, !DIExpression(), !93)
  %i = alloca i64, align 8, !dbg !94
  store i64 0, ptr %i, align 8, !dbg !94, !tbaa !9
    #dbg_declare(ptr %i, !71, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !96, !tbaa !9
  %config3 = load i64, ptr %config, align 8, !dbg !96, !tbaa !9
  %s.ptr = inttoptr i64 %config3 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !96
  %features = load i64, ptr %field, align 8, !dbg !96
  %call4 = call i64 @List.len(i64 %features), !dbg !96
  %lt = icmp slt i64 %i2, %call4, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %config5 = load i64, ptr %config, align 8, !dbg !97, !tbaa !9
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !97
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !97
  %features8 = load i64, ptr %field7, align 8, !dbg !97
  %i9 = load i64, ptr %i, align 8, !dbg !97, !tbaa !9
  %call10 = call i64 @List.get(i64 %features8, i64 %i9), !dbg !97
  %f = alloca i64, align 8, !dbg !97
  store i64 %call10, ptr %f, align 8, !dbg !97
    #dbg_declare(ptr %f, !72, !DIExpression(), !98)
  %results11 = load i64, ptr %results, align 8, !dbg !97, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %fget = call i64 @FeatureResolution.__field_get_name(i64 %call10), !dbg !97
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 %fget, ptr %field12, align 8, !dbg !97
  %fget13 = call i64 @FeatureResolution.__field_get_enabled(i64 %call10), !dbg !97
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 %fget13, ptr %field14, align 8, !dbg !97
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  %call16 = call i64 @List.push(i64 %results11, i64 %struct.i64), !dbg !97
  %fget17 = call i64 @FeatureResolution.__field_get_enabled(i64 %call10), !dbg !97
  %cond18 = trunc i64 %fget17 to i1, !dbg !97
  br i1 %cond18, label %then, label %else, !dbg !97

while.end:                                        ; preds = %while.cond
  %changed = alloca i64, align 8, !dbg !99
  store i64 1, ptr %changed, align 8, !dbg !99, !tbaa !9
    #dbg_declare(ptr %changed, !73, !DIExpression(), !100)
  br label %while.cond23, !dbg !101

then:                                             ; preds = %while.body
  %enabled_names19 = load i64, ptr %enabled_names, align 8, !dbg !97, !tbaa !9
  %fget20 = call i64 @FeatureResolution.__field_get_name(i64 %call10), !dbg !97
  %call21 = call i64 @List.push(i64 %enabled_names19, i64 %fget20), !dbg !97
  br label %merge, !dbg !97

else:                                             ; preds = %while.body
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !97
  %i22 = load i64, ptr %i, align 8, !dbg !102, !tbaa !9
  %add = add i64 %i22, 1, !dbg !102
  store i64 %add, ptr %i, align 8, !dbg !102, !tbaa !9
  br label %while.cond, !dbg !102

while.cond23:                                     ; preds = %while.end30, %while.end
  %changed26 = load i64, ptr %changed, align 8, !dbg !101, !tbaa !9
  %cond27 = trunc i64 %changed26 to i1, !dbg !101
  br i1 %cond27, label %while.body24, label %while.end25, !dbg !101

while.body24:                                     ; preds = %while.cond23
  store i64 0, ptr %changed, align 8, !dbg !103, !tbaa !9
  %fi = alloca i64, align 8, !dbg !104
  store i64 0, ptr %fi, align 8, !dbg !104, !tbaa !9
    #dbg_declare(ptr %fi, !74, !DIExpression(), !105)
  br label %while.cond28, !dbg !106

while.end25:                                      ; preds = %while.cond23
  %ri2 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %ri2, align 8, !dbg !107, !tbaa !9
    #dbg_declare(ptr %ri2, !85, !DIExpression(), !108)
  br label %while.cond144, !dbg !109

while.cond28:                                     ; preds = %merge54, %while.body24
  %fi31 = load i64, ptr %fi, align 8, !dbg !106, !tbaa !9
  %config32 = load i64, ptr %config, align 8, !dbg !106, !tbaa !9
  %s.ptr33 = inttoptr i64 %config32 to ptr, !dbg !106
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !106
  %features35 = load i64, ptr %field34, align 8, !dbg !106
  %call36 = call i64 @List.len(i64 %features35), !dbg !106
  %lt37 = icmp slt i64 %fi31, %call36, !dbg !106
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !106
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !106
  br i1 %cond39, label %while.body29, label %while.end30, !dbg !106

while.body29:                                     ; preds = %while.cond28
  %config40 = load i64, ptr %config, align 8, !dbg !110, !tbaa !9
  %s.ptr41 = inttoptr i64 %config40 to ptr, !dbg !110
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !110
  %features43 = load i64, ptr %field42, align 8, !dbg !110
  %fi44 = load i64, ptr %fi, align 8, !dbg !110, !tbaa !9
  %call45 = call i64 @List.get(i64 %features43, i64 %fi44), !dbg !110
  %f46 = alloca i64, align 8, !dbg !110
  store i64 %call45, ptr %f46, align 8, !dbg !110
    #dbg_declare(ptr %f46, !75, !DIExpression(), !111)
  %results47 = load i64, ptr %results, align 8, !dbg !112, !tbaa !9
  %fi48 = load i64, ptr %fi, align 8, !dbg !112, !tbaa !9
  %call49 = call i64 @List.get(i64 %results47, i64 %fi48), !dbg !112
  %cur = alloca i64, align 8, !dbg !112
  store i64 %call49, ptr %cur, align 8, !dbg !112
    #dbg_declare(ptr %cur, !76, !DIExpression(), !113)
  %fget50 = call i64 @FeatureResolution.__field_get_enabled(i64 %call49), !dbg !112
  %cond51 = trunc i64 %fget50 to i1, !dbg !112
  br i1 %cond51, label %then52, label %else53, !dbg !112

while.end30:                                      ; preds = %while.cond28
  br label %while.cond23, !dbg !114

then52:                                           ; preds = %while.body29
  %ri = alloca i64, align 8, !dbg !115
  store i64 0, ptr %ri, align 8, !dbg !115, !tbaa !9
    #dbg_declare(ptr %ri, !77, !DIExpression(), !116)
  %deps_ok = alloca i64, align 8, !dbg !117
  store i64 1, ptr %deps_ok, align 8, !dbg !117, !tbaa !9
    #dbg_declare(ptr %deps_ok, !78, !DIExpression(), !118)
  %missing_dep = alloca i64, align 8, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %missing_dep, align 8, !dbg !119, !tbaa !9
    #dbg_declare(ptr %missing_dep, !79, !DIExpression(), !120)
  br label %while.cond55, !dbg !121

else53:                                           ; preds = %while.body29
  br label %merge54, !dbg !122

merge54:                                          ; preds = %else53, %merge105
  %ifval141 = phi i64 [ %ifval140, %merge105 ], [ 0, %else53 ], !dbg !122
  %fi142 = load i64, ptr %fi, align 8, !dbg !114, !tbaa !9
  %add143 = add i64 %fi142, 1, !dbg !114
  store i64 %add143, ptr %fi, align 8, !dbg !114, !tbaa !9
  br label %while.cond28, !dbg !114

while.cond55:                                     ; preds = %merge95, %then52
  %ri58 = load i64, ptr %ri, align 8, !dbg !121, !tbaa !9
  %fget59 = call i64 @FeatureFlag.__field_get_requires(i64 %call45), !dbg !121
  %call60 = call i64 @List.len(i64 %fget59), !dbg !121
  %lt61 = icmp slt i64 %ri58, %call60, !dbg !121
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !121
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !121
  br i1 %cond63, label %while.body56, label %while.end57, !dbg !121

while.body56:                                     ; preds = %while.cond55
  %fget64 = call i64 @FeatureFlag.__field_get_requires(i64 %call45), !dbg !123
  %ri65 = load i64, ptr %ri, align 8, !dbg !123, !tbaa !9
  %call66 = call i64 @Map.get(i64 %fget64, i64 %ri65), !dbg !123
  %req = alloca i64, align 8, !dbg !123
  store i64 %call66, ptr %req, align 8, !dbg !123
    #dbg_declare(ptr %req, !80, !DIExpression(), !124)
  %found_enabled = alloca i64, align 8, !dbg !125
  store i64 0, ptr %found_enabled, align 8, !dbg !125, !tbaa !9
    #dbg_declare(ptr %found_enabled, !81, !DIExpression(), !126)
  %si = alloca i64, align 8, !dbg !127
  store i64 0, ptr %si, align 8, !dbg !127, !tbaa !9
    #dbg_declare(ptr %si, !82, !DIExpression(), !128)
  br label %while.cond67, !dbg !129

while.end57:                                      ; preds = %while.cond55
  %deps_ok99 = load i64, ptr %deps_ok, align 8, !dbg !130, !tbaa !9
  %not.cmp100 = icmp eq i64 %deps_ok99, 0, !dbg !130
  %not101 = zext i1 %not.cmp100 to i64, !dbg !130
  %cond102 = trunc i64 %not101 to i1, !dbg !130
  br i1 %cond102, label %then103, label %else104, !dbg !130

while.cond67:                                     ; preds = %merge87, %while.body56
  %si70 = load i64, ptr %si, align 8, !dbg !129, !tbaa !9
  %results71 = load i64, ptr %results, align 8, !dbg !129, !tbaa !9
  %call72 = call i64 @List.len(i64 %results71), !dbg !129
  %lt73 = icmp slt i64 %si70, %call72, !dbg !129
  %lt.i6474 = zext i1 %lt73 to i64, !dbg !129
  %cond75 = trunc i64 %lt.i6474 to i1, !dbg !129
  br i1 %cond75, label %while.body68, label %while.end69, !dbg !129

while.body68:                                     ; preds = %while.cond67
  %results76 = load i64, ptr %results, align 8, !dbg !129, !tbaa !9
  %si77 = load i64, ptr %si, align 8, !dbg !129, !tbaa !9
  %call78 = call i64 @List.get(i64 %results76, i64 %si77), !dbg !129
  %fget79 = call i64 @FeatureResolution.__field_get_name(i64 %call78), !dbg !129
  %streq = call i64 @str_eq(i64 %fget79, i64 %call66), !dbg !129
  %and.l = trunc i64 %streq to i1, !dbg !129
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !129

while.end69:                                      ; preds = %while.cond67
  %found_enabled91 = load i64, ptr %found_enabled, align 8, !dbg !131, !tbaa !9
  %not.cmp = icmp eq i64 %found_enabled91, 0, !dbg !131
  %not = zext i1 %not.cmp to i64, !dbg !131
  %cond92 = trunc i64 %not to i1, !dbg !131
  br i1 %cond92, label %then93, label %else94, !dbg !131

and.rhs:                                          ; preds = %while.body68
  %results80 = load i64, ptr %results, align 8, !dbg !129, !tbaa !9
  %si81 = load i64, ptr %si, align 8, !dbg !129, !tbaa !9
  %call82 = call i64 @List.get(i64 %results80, i64 %si81), !dbg !129
  %fget83 = call i64 @FeatureResolution.__field_get_enabled(i64 %call82), !dbg !129
  %and.r = trunc i64 %fget83 to i1, !dbg !129
  br label %and.merge, !dbg !129

and.merge:                                        ; preds = %and.rhs, %while.body68
  %and = phi i64 [ 0, %while.body68 ], [ %fget83, %and.rhs ], !dbg !129
  %cond84 = trunc i64 %and to i1, !dbg !129
  br i1 %cond84, label %then85, label %else86, !dbg !129

then85:                                           ; preds = %and.merge
  store i64 1, ptr %found_enabled, align 8, !dbg !132, !tbaa !9
  br label %merge87, !dbg !132

else86:                                           ; preds = %and.merge
  br label %merge87, !dbg !132

merge87:                                          ; preds = %else86, %then85
  %ifval88 = phi i64 [ 1, %then85 ], [ 0, %else86 ], !dbg !132
  %si89 = load i64, ptr %si, align 8, !dbg !131, !tbaa !9
  %add90 = add i64 %si89, 1, !dbg !131
  store i64 %add90, ptr %si, align 8, !dbg !131, !tbaa !9
  br label %while.cond67, !dbg !131

then93:                                           ; preds = %while.end69
  store i64 0, ptr %deps_ok, align 8, !dbg !133, !tbaa !9
  store i64 %call66, ptr %missing_dep, align 8, !dbg !134, !tbaa !9
  br label %merge95, !dbg !134

else94:                                           ; preds = %while.end69
  br label %merge95, !dbg !134

merge95:                                          ; preds = %else94, %then93
  %ifval96 = phi i64 [ %call66, %then93 ], [ 0, %else94 ], !dbg !134
  %ri97 = load i64, ptr %ri, align 8, !dbg !130, !tbaa !9
  %add98 = add i64 %ri97, 1, !dbg !130
  store i64 %add98, ptr %ri, align 8, !dbg !130, !tbaa !9
  br label %while.cond55, !dbg !130

then103:                                          ; preds = %while.end57
  %new_results = alloca i64, align 8, !dbg !135
  %call106 = call i64 @List.new(), !dbg !135
  store i64 %call106, ptr %new_results, align 8, !dbg !135, !tbaa !9
    #dbg_declare(ptr %new_results, !83, !DIExpression(), !136)
  %ni = alloca i64, align 8, !dbg !137
  store i64 0, ptr %ni, align 8, !dbg !137, !tbaa !9
    #dbg_declare(ptr %ni, !84, !DIExpression(), !138)
  br label %while.cond107, !dbg !139

else104:                                          ; preds = %while.end57
  br label %merge105, !dbg !122

merge105:                                         ; preds = %else104, %while.end109
  %ifval140 = phi i64 [ 1, %while.end109 ], [ 0, %else104 ], !dbg !122
  br label %merge54, !dbg !122

while.cond107:                                    ; preds = %merge121, %then103
  %ni110 = load i64, ptr %ni, align 8, !dbg !139, !tbaa !9
  %results111 = load i64, ptr %results, align 8, !dbg !139, !tbaa !9
  %call112 = call i64 @List.len(i64 %results111), !dbg !139
  %lt113 = icmp slt i64 %ni110, %call112, !dbg !139
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !139
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !139
  br i1 %cond115, label %while.body108, label %while.end109, !dbg !139

while.body108:                                    ; preds = %while.cond107
  %ni116 = load i64, ptr %ni, align 8, !dbg !139, !tbaa !9
  %fi117 = load i64, ptr %fi, align 8, !dbg !139, !tbaa !9
  %eq = icmp eq i64 %ni116, %fi117, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond118 = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond118, label %then119, label %else120, !dbg !139

while.end109:                                     ; preds = %while.cond107
  %new_results139 = load i64, ptr %new_results, align 8, !dbg !140, !tbaa !9
  store i64 %new_results139, ptr %results, align 8, !dbg !140, !tbaa !9
  store i64 1, ptr %changed, align 8, !dbg !122, !tbaa !9
  br label %merge105, !dbg !122

then119:                                          ; preds = %while.body108
  %new_results122 = load i64, ptr %new_results, align 8, !dbg !139, !tbaa !9
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %fget124 = call i64 @FeatureResolution.__field_get_name(i64 %call45), !dbg !139
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !139
  store i64 %fget124, ptr %field125, align 8, !dbg !139
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !139
  store i64 0, ptr %field126, align 8, !dbg !139
  %missing_dep127 = load i64, ptr %missing_dep, align 8, !dbg !139, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %missing_dep127), !dbg !139
  %field128 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !139
  store i64 %concat, ptr %field128, align 8, !dbg !139
  %struct.i64129 = ptrtoint ptr %struct123 to i64, !dbg !139
  %call130 = call i64 @List.push(i64 %new_results122, i64 %struct.i64129), !dbg !139
  br label %merge121, !dbg !139

else120:                                          ; preds = %while.body108
  %new_results131 = load i64, ptr %new_results, align 8, !dbg !139, !tbaa !9
  %results132 = load i64, ptr %results, align 8, !dbg !139, !tbaa !9
  %ni133 = load i64, ptr %ni, align 8, !dbg !139, !tbaa !9
  %call134 = call i64 @List.get(i64 %results132, i64 %ni133), !dbg !139
  %call135 = call i64 @List.push(i64 %new_results131, i64 %call134), !dbg !139
  br label %merge121, !dbg !139

merge121:                                         ; preds = %else120, %then119
  %ifval136 = phi i64 [ %call130, %then119 ], [ %call135, %else120 ], !dbg !139
  %ni137 = load i64, ptr %ni, align 8, !dbg !141, !tbaa !9
  %add138 = add i64 %ni137, 1, !dbg !141
  store i64 %add138, ptr %ni, align 8, !dbg !141, !tbaa !9
  br label %while.cond107, !dbg !141

while.cond144:                                    ; preds = %merge163, %while.end25
  %ri2147 = load i64, ptr %ri2, align 8, !dbg !109, !tbaa !9
  %results148 = load i64, ptr %results, align 8, !dbg !109, !tbaa !9
  %call149 = call i64 @List.len(i64 %results148), !dbg !109
  %lt150 = icmp slt i64 %ri2147, %call149, !dbg !109
  %lt.i64151 = zext i1 %lt150 to i64, !dbg !109
  %cond152 = trunc i64 %lt.i64151 to i1, !dbg !109
  br i1 %cond152, label %while.body145, label %while.end146, !dbg !109

while.body145:                                    ; preds = %while.cond144
  %results153 = load i64, ptr %results, align 8, !dbg !142, !tbaa !9
  %ri2154 = load i64, ptr %ri2, align 8, !dbg !142, !tbaa !9
  %call155 = call i64 @List.get(i64 %results153, i64 %ri2154), !dbg !142
  %r = alloca i64, align 8, !dbg !142
  store i64 %call155, ptr %r, align 8, !dbg !142
    #dbg_declare(ptr %r, !86, !DIExpression(), !143)
  %fget156 = call i64 @FeatureResolution.__field_get_reason(i64 %call155), !dbg !142
  %call157 = call i64 @List.len(i64 %fget156), !dbg !142
  %eq158 = icmp eq i64 %call157, 0, !dbg !142
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !142
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !142
  br i1 %cond160, label %then161, label %else162, !dbg !142

while.end146:                                     ; preds = %while.cond144
  %results210 = load i64, ptr %results, align 8, !dbg !144, !tbaa !9
  ret i64 %results210, !dbg !144

then161:                                          ; preds = %while.body145
  %new_results2 = alloca i64, align 8, !dbg !145
  %call164 = call i64 @List.new(), !dbg !145
  store i64 %call164, ptr %new_results2, align 8, !dbg !145, !tbaa !9
    #dbg_declare(ptr %new_results2, !87, !DIExpression(), !146)
  %ni2 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %ni2, align 8, !dbg !147, !tbaa !9
    #dbg_declare(ptr %ni2, !88, !DIExpression(), !148)
  br label %while.cond165, !dbg !149

else162:                                          ; preds = %while.body145
  br label %merge163, !dbg !150

merge163:                                         ; preds = %else162, %while.end167
  %ifval207 = phi i64 [ %new_results2206, %while.end167 ], [ 0, %else162 ], !dbg !150
  %ri2208 = load i64, ptr %ri2, align 8, !dbg !151, !tbaa !9
  %add209 = add i64 %ri2208, 1, !dbg !151
  store i64 %add209, ptr %ri2, align 8, !dbg !151, !tbaa !9
  br label %while.cond144, !dbg !151

while.cond165:                                    ; preds = %merge181, %then161
  %ni2168 = load i64, ptr %ni2, align 8, !dbg !149, !tbaa !9
  %results169 = load i64, ptr %results, align 8, !dbg !149, !tbaa !9
  %call170 = call i64 @List.len(i64 %results169), !dbg !149
  %lt171 = icmp slt i64 %ni2168, %call170, !dbg !149
  %lt.i64172 = zext i1 %lt171 to i64, !dbg !149
  %cond173 = trunc i64 %lt.i64172 to i1, !dbg !149
  br i1 %cond173, label %while.body166, label %while.end167, !dbg !149

while.body166:                                    ; preds = %while.cond165
  %ni2174 = load i64, ptr %ni2, align 8, !dbg !149, !tbaa !9
  %ri2175 = load i64, ptr %ri2, align 8, !dbg !149, !tbaa !9
  %eq176 = icmp eq i64 %ni2174, %ri2175, !dbg !149
  %eq.i64177 = zext i1 %eq176 to i64, !dbg !149
  %cond178 = trunc i64 %eq.i64177 to i1, !dbg !149
  br i1 %cond178, label %then179, label %else180, !dbg !149

while.end167:                                     ; preds = %while.cond165
  %new_results2206 = load i64, ptr %new_results2, align 8, !dbg !150, !tbaa !9
  store i64 %new_results2206, ptr %results, align 8, !dbg !150, !tbaa !9
  br label %merge163, !dbg !150

then179:                                          ; preds = %while.body166
  %reason = alloca i64, align 8, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !152, !tbaa !9
    #dbg_declare(ptr %reason, !89, !DIExpression(), !153)
  %fget182 = call i64 @FeatureResolution.__field_get_enabled(i64 %call155), !dbg !152
  %cond183 = trunc i64 %fget182 to i1, !dbg !152
  br i1 %cond183, label %then184, label %else185, !dbg !152

else180:                                          ; preds = %while.body166
  %new_results2198 = load i64, ptr %new_results2, align 8, !dbg !154, !tbaa !9
  %results199 = load i64, ptr %results, align 8, !dbg !154, !tbaa !9
  %ni2200 = load i64, ptr %ni2, align 8, !dbg !154, !tbaa !9
  %call201 = call i64 @List.get(i64 %results199, i64 %ni2200), !dbg !154
  %call202 = call i64 @List.push(i64 %new_results2198, i64 %call201), !dbg !154
  br label %merge181, !dbg !154

merge181:                                         ; preds = %else180, %merge186
  %ifval203 = phi i64 [ %call197, %merge186 ], [ %call202, %else180 ], !dbg !154
  %ni2204 = load i64, ptr %ni2, align 8, !dbg !155, !tbaa !9
  %add205 = add i64 %ni2204, 1, !dbg !155
  store i64 %add205, ptr %ni2, align 8, !dbg !155, !tbaa !9
  br label %while.cond165, !dbg !155

then184:                                          ; preds = %then179
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !154, !tbaa !9
  br label %merge186, !dbg !154

else185:                                          ; preds = %then179
  br label %merge186, !dbg !154

merge186:                                         ; preds = %else185, %then184
  %ifval187 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), %then184 ], [ 0, %else185 ], !dbg !154
  %new_results2188 = load i64, ptr %new_results2, align 8, !dbg !154, !tbaa !9
  %struct189 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %fget190 = call i64 @FeatureResolution.__field_get_name(i64 %call155), !dbg !154
  %field191 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct189, i32 0, i32 0, !dbg !154
  store i64 %fget190, ptr %field191, align 8, !dbg !154
  %fget192 = call i64 @FeatureResolution.__field_get_enabled(i64 %call155), !dbg !154
  %field193 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct189, i32 0, i32 1, !dbg !154
  store i64 %fget192, ptr %field193, align 8, !dbg !154
  %reason194 = load i64, ptr %reason, align 8, !dbg !154, !tbaa !9
  %field195 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct189, i32 0, i32 2, !dbg !154
  store i64 %reason194, ptr %field195, align 8, !dbg !154
  %struct.i64196 = ptrtoint ptr %struct189 to i64, !dbg !154
  %call197 = call i64 @List.push(i64 %new_results2188, i64 %struct.i64196), !dbg !154
  br label %merge181, !dbg !154
}

declare i64 @Map.get(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @validate_features(i64 %0) !dbg !156 {
entry:
  %config = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %config, align 8, !dbg !144
  %i = alloca i64, align 8, !dbg !163
  store i64 0, ptr %i, align 8, !dbg !163, !tbaa !9
    #dbg_declare(ptr %i, !158, !DIExpression(), !164)
  br label %while.cond, !dbg !165

while.cond:                                       ; preds = %while.end35, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !165, !tbaa !9
  %config2 = load i64, ptr %config, align 8, !dbg !165, !tbaa !9
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !165
  %features = load i64, ptr %field, align 8, !dbg !165
  %call = call i64 @List.len(i64 %features), !dbg !165
  %lt = icmp slt i64 %i1, %call, !dbg !165
  %lt.i64 = zext i1 %lt to i64, !dbg !165
  %cond = trunc i64 %lt.i64 to i1, !dbg !165
  br i1 %cond, label %while.body, label %while.end, !dbg !165

while.body:                                       ; preds = %while.cond
  %config3 = load i64, ptr %config, align 8, !dbg !166, !tbaa !9
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !166
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !166
  %features6 = load i64, ptr %field5, align 8, !dbg !166
  %i7 = load i64, ptr %i, align 8, !dbg !166, !tbaa !9
  %call8 = call i64 @List.get(i64 %features6, i64 %i7), !dbg !166
  %f = alloca i64, align 8, !dbg !166
  store i64 %call8, ptr %f, align 8, !dbg !166
    #dbg_declare(ptr %f, !159, !DIExpression(), !167)
  %fget = call i64 @FeatureResolution.__field_get_enabled(i64 %call8), !dbg !166
  %not.cmp = icmp eq i64 %fget, 0, !dbg !166
  %not = zext i1 %not.cmp to i64, !dbg !166
  %cond9 = trunc i64 %not to i1, !dbg !166
  br i1 %cond9, label %then, label %else, !dbg !166

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !168

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !169, !tbaa !9
  %add = add i64 %i10, 1, !dbg !169
  store i64 %add, ptr %i, align 8, !dbg !169, !tbaa !9
  br label %while.cond, !dbg !170

else:                                             ; preds = %while.body
  br label %merge, !dbg !170

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !170
  %ci = alloca i64, align 8, !dbg !171
  store i64 0, ptr %ci, align 8, !dbg !171, !tbaa !9
    #dbg_declare(ptr %ci, !160, !DIExpression(), !172)
  br label %while.cond11, !dbg !173

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !170

while.cond11:                                     ; preds = %merge28, %merge
  %ci14 = load i64, ptr %ci, align 8, !dbg !173, !tbaa !9
  %fget15 = call i64 @FeatureFlag.__field_get_conflicts(i64 %call8), !dbg !173
  %call16 = call i64 @List.len(i64 %fget15), !dbg !173
  %lt17 = icmp slt i64 %ci14, %call16, !dbg !173
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !173
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !173
  br i1 %cond19, label %while.body12, label %while.end13, !dbg !173

while.body12:                                     ; preds = %while.cond11
  %fget20 = call i64 @FeatureFlag.__field_get_conflicts(i64 %call8), !dbg !174
  %ci21 = load i64, ptr %ci, align 8, !dbg !174, !tbaa !9
  %call22 = call i64 @Map.get(i64 %fget20, i64 %ci21), !dbg !174
  %cname = alloca i64, align 8, !dbg !174
  store i64 %call22, ptr %cname, align 8, !dbg !174
    #dbg_declare(ptr %cname, !161, !DIExpression(), !175)
  %config23 = load i64, ptr %config, align 8, !dbg !174, !tbaa !9
  %call24 = call i64 @is_feature_enabled(i64 %config23, i64 %call22), !dbg !174
  %cond25 = trunc i64 %call24 to i1, !dbg !174
  br i1 %cond25, label %then26, label %else27, !dbg !174

while.end13:                                      ; preds = %while.cond11
  %ri = alloca i64, align 8, !dbg !176
  store i64 0, ptr %ri, align 8, !dbg !176, !tbaa !9
    #dbg_declare(ptr %ri, !162, !DIExpression(), !177)
  br label %while.cond33, !dbg !178

then26:                                           ; preds = %while.body12
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !179
  %concat29 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !179
  %istr = call i64 @__vela_i64_to_string(i64 %call22), !dbg !179
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 %istr), !dbg !179
  ret i64 %concat30, !dbg !179

else27:                                           ; preds = %while.body12
  br label %merge28, !dbg !179

merge28:                                          ; preds = %else27
  %ci31 = load i64, ptr %ci, align 8, !dbg !180, !tbaa !9
  %add32 = add i64 %ci31, 1, !dbg !180
  store i64 %add32, ptr %ci, align 8, !dbg !180, !tbaa !9
  br label %while.cond11, !dbg !180

while.cond33:                                     ; preds = %merge49, %while.end13
  %ri36 = load i64, ptr %ri, align 8, !dbg !178, !tbaa !9
  %fget37 = call i64 @FeatureFlag.__field_get_requires(i64 %call8), !dbg !178
  %call38 = call i64 @List.len(i64 %fget37), !dbg !178
  %lt39 = icmp slt i64 %ri36, %call38, !dbg !178
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !178
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !178
  br i1 %cond41, label %while.body34, label %while.end35, !dbg !178

while.body34:                                     ; preds = %while.cond33
  %fget42 = call i64 @FeatureFlag.__field_get_requires(i64 %call8), !dbg !178
  %ri43 = load i64, ptr %ri, align 8, !dbg !178, !tbaa !9
  %call44 = call i64 @Map.get(i64 %fget42, i64 %ri43), !dbg !178
  %fget45 = call i64 @FeatureResolution.__field_get_name(i64 %call8), !dbg !178
  %streq = call i64 @str_eq(i64 %call44, i64 %fget45), !dbg !178
  %cond46 = trunc i64 %streq to i1, !dbg !178
  br i1 %cond46, label %then47, label %else48, !dbg !178

while.end35:                                      ; preds = %while.cond33
  %i54 = load i64, ptr %i, align 8, !dbg !181, !tbaa !9
  %add55 = add i64 %i54, 1, !dbg !181
  store i64 %add55, ptr %i, align 8, !dbg !181, !tbaa !9
  br label %while.cond, !dbg !181

then47:                                           ; preds = %while.body34
  %concat50 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !182
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !182
  ret i64 %concat51, !dbg !182

else48:                                           ; preds = %while.body34
  br label %merge49, !dbg !182

merge49:                                          ; preds = %else48
  %ri52 = load i64, ptr %ri, align 8, !dbg !183, !tbaa !9
  %add53 = add i64 %ri52, 1, !dbg !183
  store i64 %add53, ptr %ri, align 8, !dbg !183, !tbaa !9
  br label %while.cond33, !dbg !183
}

declare i64 @__vela_i64_to_string(i64)

define i64 @parse_config_line(i64 %0) !dbg !184 {
entry:
  %line = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %line, align 8, !dbg !168
  %line1 = load i64, ptr %line, align 8, !dbg !192, !tbaa !9
  %call = call i64 @trim_spaces(i64 %line1), !dbg !192
  %trimmed = alloca i64, align 8, !dbg !192
  store i64 %call, ptr %trimmed, align 8, !dbg !192
    #dbg_declare(ptr %trimmed, !186, !DIExpression(), !193)
  %call2 = call i64 @len(i64 %call), !dbg !192
  %eq = icmp eq i64 %call2, 0, !dbg !192
  %eq.i64 = zext i1 %eq to i64, !dbg !192
  %cond = trunc i64 %eq.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !194
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !194
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !194
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !194
  ret i64 %struct.i64, !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !194
  %eq5 = icmp eq i64 %chr, 35, !dbg !194
  %eq.i646 = zext i1 %eq5 to i64, !dbg !194
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !194
  br i1 %cond7, label %then8, label %else9, !dbg !194

then8:                                            ; preds = %merge
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !195
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !195
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 2, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !195
  %struct.i6415 = ptrtoint ptr %struct11 to i64, !dbg !195
  ret i64 %struct.i6415, !dbg !195

else9:                                            ; preds = %merge
  br label %merge10, !dbg !195

merge10:                                          ; preds = %else9
  %chr16 = call i64 @byte_at(i64 %call, i64 0), !dbg !195
  %eq17 = icmp eq i64 %chr16, 91, !dbg !195
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !195
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !195
  br i1 %cond19, label %then20, label %else21, !dbg !195

then20:                                           ; preds = %merge10
  %end = alloca i64, align 8, !dbg !196
  store i64 1, ptr %end, align 8, !dbg !196, !tbaa !9
    #dbg_declare(ptr %end, !187, !DIExpression(), !197)
  br label %while.cond, !dbg !198

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !199

merge22:                                          ; preds = %else21
  %eq_pos = alloca i64, align 8, !dbg !200
  store i64 -1, ptr %eq_pos, align 8, !dbg !200, !tbaa !9
    #dbg_declare(ptr %eq_pos, !188, !DIExpression(), !201)
  %si = alloca i64, align 8, !dbg !202
  store i64 0, ptr %si, align 8, !dbg !202, !tbaa !9
    #dbg_declare(ptr %si, !189, !DIExpression(), !203)
  br label %while.cond42, !dbg !204

while.cond:                                       ; preds = %merge33, %then20
  %end23 = load i64, ptr %end, align 8, !dbg !198, !tbaa !9
  %call24 = call i64 @len(i64 %call), !dbg !198
  %lt = icmp slt i64 %end23, %call24, !dbg !198
  %lt.i64 = zext i1 %lt to i64, !dbg !198
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !198
  br i1 %cond25, label %while.body, label %while.end, !dbg !198

while.body:                                       ; preds = %while.cond
  %end26 = load i64, ptr %end, align 8, !dbg !198, !tbaa !9
  %chr27 = call i64 @byte_at(i64 %call, i64 %end26), !dbg !198
  %eq28 = icmp eq i64 %chr27, 93, !dbg !198
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !198
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !198
  br i1 %cond30, label %then31, label %else32, !dbg !198

while.end:                                        ; preds = %then31, %while.cond
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !199
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !199
  %end38 = load i64, ptr %end, align 8, !dbg !199, !tbaa !9
  %call39 = call i64 @slice(i64 %call, i64 1, i64 %end38), !dbg !199
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !199
  store i64 %call39, ptr %field40, align 8, !dbg !199
  %struct.i6441 = ptrtoint ptr %struct35 to i64, !dbg !199
  ret i64 %struct.i6441, !dbg !199

then31:                                           ; preds = %while.body
  br label %while.end, !dbg !205

else32:                                           ; preds = %while.body
  br label %merge33, !dbg !205

merge33:                                          ; preds = %else32, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else32 ], !dbg !205
  %end34 = load i64, ptr %end, align 8, !dbg !206, !tbaa !9
  %add = add i64 %end34, 1, !dbg !206
  store i64 %add, ptr %end, align 8, !dbg !206, !tbaa !9
  br label %while.cond, !dbg !206

post.break:                                       ; No predecessors!
  br label %merge33, !dbg !205

while.cond42:                                     ; preds = %merge57, %merge22
  %si45 = load i64, ptr %si, align 8, !dbg !204, !tbaa !9
  %call46 = call i64 @len(i64 %call), !dbg !204
  %lt47 = icmp slt i64 %si45, %call46, !dbg !204
  %lt.i6448 = zext i1 %lt47 to i64, !dbg !204
  %cond49 = trunc i64 %lt.i6448 to i1, !dbg !204
  br i1 %cond49, label %while.body43, label %while.end44, !dbg !204

while.body43:                                     ; preds = %while.cond42
  %si50 = load i64, ptr %si, align 8, !dbg !204, !tbaa !9
  %chr51 = call i64 @byte_at(i64 %call, i64 %si50), !dbg !204
  %eq52 = icmp eq i64 %chr51, 61, !dbg !204
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !204
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !204
  br i1 %cond54, label %then55, label %else56, !dbg !204

while.end44:                                      ; preds = %then55, %while.cond42
  %eq_pos63 = load i64, ptr %eq_pos, align 8, !dbg !207, !tbaa !9
  %lt64 = icmp slt i64 %eq_pos63, 0, !dbg !207
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !207
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !207
  br i1 %cond66, label %then67, label %else68, !dbg !207

then55:                                           ; preds = %while.body43
  %si58 = load i64, ptr %si, align 8, !dbg !208, !tbaa !9
  store i64 %si58, ptr %eq_pos, align 8, !dbg !208, !tbaa !9
  br label %while.end44, !dbg !209

else56:                                           ; preds = %while.body43
  br label %merge57, !dbg !209

merge57:                                          ; preds = %else56, %post.break59
  %ifval60 = phi i64 [ 0, %post.break59 ], [ 0, %else56 ], !dbg !209
  %si61 = load i64, ptr %si, align 8, !dbg !207, !tbaa !9
  %add62 = add i64 %si61, 1, !dbg !207
  store i64 %add62, ptr %si, align 8, !dbg !207, !tbaa !9
  br label %while.cond42, !dbg !207

post.break59:                                     ; No predecessors!
  br label %merge57, !dbg !209

then67:                                           ; preds = %while.end44
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !210
  store i64 %call, ptr %field71, align 8, !dbg !210
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !210
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field72, align 8, !dbg !210
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !210
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field73, align 8, !dbg !210
  %struct.i6474 = ptrtoint ptr %struct70 to i64, !dbg !210
  ret i64 %struct.i6474, !dbg !210

else68:                                           ; preds = %while.end44
  br label %merge69, !dbg !210

merge69:                                          ; preds = %else68
  %eq_pos75 = load i64, ptr %eq_pos, align 8, !dbg !211, !tbaa !9
  %call76 = call i64 @slice(i64 %call, i64 0, i64 %eq_pos75), !dbg !211
  %raw_key = alloca i64, align 8, !dbg !211
  store i64 %call76, ptr %raw_key, align 8, !dbg !211
    #dbg_declare(ptr %raw_key, !190, !DIExpression(), !212)
  %raw_val = alloca i64, align 8, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %raw_val, align 8, !dbg !213, !tbaa !9
    #dbg_declare(ptr %raw_val, !191, !DIExpression(), !214)
  %eq_pos77 = load i64, ptr %eq_pos, align 8, !dbg !213, !tbaa !9
  %add78 = add i64 %eq_pos77, 1, !dbg !213
  %call79 = call i64 @len(i64 %call), !dbg !213
  %lt80 = icmp slt i64 %add78, %call79, !dbg !213
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !213
  %cond82 = trunc i64 %lt.i6481 to i1, !dbg !213
  br i1 %cond82, label %then83, label %else84, !dbg !213

then83:                                           ; preds = %merge69
  %eq_pos86 = load i64, ptr %eq_pos, align 8, !dbg !215, !tbaa !9
  %add87 = add i64 %eq_pos86, 1, !dbg !215
  %call88 = call i64 @len(i64 %call), !dbg !215
  %call89 = call i64 @slice(i64 %call, i64 %add87, i64 %call88), !dbg !215
  store i64 %call89, ptr %raw_val, align 8, !dbg !215, !tbaa !9
  br label %merge85, !dbg !215

else84:                                           ; preds = %merge69
  br label %merge85, !dbg !215

merge85:                                          ; preds = %else84, %then83
  %ifval90 = phi i64 [ %call89, %then83 ], [ 0, %else84 ], !dbg !215
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %call92 = call i64 @trim_spaces(i64 %call76), !dbg !216
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !216
  store i64 %call92, ptr %field93, align 8, !dbg !216
  %raw_val94 = load i64, ptr %raw_val, align 8, !dbg !216, !tbaa !9
  %call95 = call i64 @trim_spaces(i64 %raw_val94), !dbg !216
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !216
  store i64 %call95, ptr %field96, align 8, !dbg !216
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !216
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field97, align 8, !dbg !216
  %struct.i6498 = ptrtoint ptr %struct91 to i64, !dbg !216
  ret i64 %struct.i6498, !dbg !216
}

define i64 @parse_config_file(i64 %0) !dbg !217 {
entry:
  %content = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %content, align 8, !dbg !216
  %entries = alloca i64, align 8, !dbg !226
  %call = call i64 @List.new(), !dbg !226
  store i64 %call, ptr %entries, align 8, !dbg !226, !tbaa !9
    #dbg_declare(ptr %entries, !219, !DIExpression(), !227)
  %current_section = alloca i64, align 8, !dbg !228
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %current_section, align 8, !dbg !228, !tbaa !9
    #dbg_declare(ptr %current_section, !220, !DIExpression(), !229)
  %line_start = alloca i64, align 8, !dbg !230
  store i64 0, ptr %line_start, align 8, !dbg !230, !tbaa !9
    #dbg_declare(ptr %line_start, !221, !DIExpression(), !231)
  %pos = alloca i64, align 8, !dbg !232
  store i64 0, ptr %pos, align 8, !dbg !232, !tbaa !9
    #dbg_declare(ptr %pos, !222, !DIExpression(), !233)
  br label %while.cond, !dbg !234

while.cond:                                       ; preds = %merge27, %entry
  %pos1 = load i64, ptr %pos, align 8, !dbg !234, !tbaa !9
  %content2 = load i64, ptr %content, align 8, !dbg !234, !tbaa !9
  %call3 = call i64 @len(i64 %content2), !dbg !234
  %le = icmp sle i64 %pos1, %call3, !dbg !234
  %le.i64 = zext i1 %le to i64, !dbg !234
  %cond = trunc i64 %le.i64 to i1, !dbg !234
  br i1 %cond, label %while.body, label %while.end, !dbg !234

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !235
  store i64 0, ptr %is_nl, align 8, !dbg !235, !tbaa !9
    #dbg_declare(ptr %is_nl, !223, !DIExpression(), !236)
  %pos4 = load i64, ptr %pos, align 8, !dbg !235, !tbaa !9
  %content5 = load i64, ptr %content, align 8, !dbg !235, !tbaa !9
  %call6 = call i64 @len(i64 %content5), !dbg !235
  %eq = icmp eq i64 %pos4, %call6, !dbg !235
  %eq.i64 = zext i1 %eq to i64, !dbg !235
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !235
  br i1 %cond7, label %then, label %else, !dbg !235

while.end:                                        ; preds = %while.cond
  %entries82 = load i64, ptr %entries, align 8, !dbg !237, !tbaa !9
  ret i64 %entries82, !dbg !237

then:                                             ; preds = %while.body
  store i64 1, ptr %is_nl, align 8, !dbg !238, !tbaa !9
  br label %merge, !dbg !238

else:                                             ; preds = %while.body
  br label %merge, !dbg !238

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !238
  %is_nl8 = load i64, ptr %is_nl, align 8, !dbg !238, !tbaa !9
  %not.cmp = icmp eq i64 %is_nl8, 0, !dbg !238
  %not = zext i1 %not.cmp to i64, !dbg !238
  %cond9 = trunc i64 %not to i1, !dbg !238
  br i1 %cond9, label %then10, label %else11, !dbg !238

then10:                                           ; preds = %merge
  %content13 = load i64, ptr %content, align 8, !dbg !238, !tbaa !9
  %pos14 = load i64, ptr %pos, align 8, !dbg !238, !tbaa !9
  %chr = call i64 @byte_at(i64 %content13, i64 %pos14), !dbg !238
  %eq15 = icmp eq i64 %chr, 10, !dbg !238
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !238
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !238
  br i1 %cond17, label %then18, label %else19, !dbg !238

else11:                                           ; preds = %merge
  br label %merge12, !dbg !239

merge12:                                          ; preds = %else11, %merge20
  %ifval22 = phi i64 [ %ifval21, %merge20 ], [ 0, %else11 ], !dbg !239
  %is_nl23 = load i64, ptr %is_nl, align 8, !dbg !239, !tbaa !9
  %cond24 = trunc i64 %is_nl23 to i1, !dbg !239
  br i1 %cond24, label %then25, label %else26, !dbg !239

then18:                                           ; preds = %then10
  store i64 1, ptr %is_nl, align 8, !dbg !239, !tbaa !9
  br label %merge20, !dbg !239

else19:                                           ; preds = %then10
  br label %merge20, !dbg !239

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !239
  br label %merge12, !dbg !239

then25:                                           ; preds = %merge12
  %pos28 = load i64, ptr %pos, align 8, !dbg !239, !tbaa !9
  %line_start29 = load i64, ptr %line_start, align 8, !dbg !239, !tbaa !9
  %gt = icmp sgt i64 %pos28, %line_start29, !dbg !239
  %gt.i64 = zext i1 %gt to i64, !dbg !239
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !239
  br i1 %cond30, label %then31, label %else32, !dbg !239

else26:                                           ; preds = %merge12
  br label %merge27, !dbg !240

merge27:                                          ; preds = %else26, %merge33
  %ifval79 = phi i64 [ %add, %merge33 ], [ 0, %else26 ], !dbg !240
  %pos80 = load i64, ptr %pos, align 8, !dbg !241, !tbaa !9
  %add81 = add i64 %pos80, 1, !dbg !241
  store i64 %add81, ptr %pos, align 8, !dbg !241, !tbaa !9
  br label %while.cond, !dbg !241

then31:                                           ; preds = %then25
  %content34 = load i64, ptr %content, align 8, !dbg !242, !tbaa !9
  %line_start35 = load i64, ptr %line_start, align 8, !dbg !242, !tbaa !9
  %pos36 = load i64, ptr %pos, align 8, !dbg !242, !tbaa !9
  %call37 = call i64 @slice(i64 %content34, i64 %line_start35, i64 %pos36), !dbg !242
  %line = alloca i64, align 8, !dbg !242
  store i64 %call37, ptr %line, align 8, !dbg !242
    #dbg_declare(ptr %line, !224, !DIExpression(), !243)
  %entry38 = alloca i64, align 8, !dbg !244
  %call39 = call i64 @parse_config_line(i64 %call37), !dbg !244
  store i64 %call39, ptr %entry38, align 8, !dbg !244, !tbaa !9
    #dbg_declare(ptr %entry38, !225, !DIExpression(), !245)
  %entry40 = load i64, ptr %entry38, align 8, !dbg !244, !tbaa !9
  %s.ptr = inttoptr i64 %entry40 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !244
  %section = load i64, ptr %field, align 8, !dbg !244
  %call41 = call i64 @len(i64 %section), !dbg !244
  %gt42 = icmp sgt i64 %call41, 0, !dbg !244
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !244
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !244
  br i1 %cond44, label %then45, label %else46, !dbg !244

else32:                                           ; preds = %then25
  br label %merge33, !dbg !246

merge33:                                          ; preds = %else32, %merge47
  %ifval77 = phi i64 [ %ifval76, %merge47 ], [ 0, %else32 ], !dbg !246
  %pos78 = load i64, ptr %pos, align 8, !dbg !240, !tbaa !9
  %add = add i64 %pos78, 1, !dbg !240
  store i64 %add, ptr %line_start, align 8, !dbg !240, !tbaa !9
  br label %merge27, !dbg !240

then45:                                           ; preds = %then31
  %entry48 = load i64, ptr %entry38, align 8, !dbg !246, !tbaa !9
  %s.ptr49 = inttoptr i64 %entry48 to ptr, !dbg !246
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !246
  %section51 = load i64, ptr %field50, align 8, !dbg !246
  store i64 %section51, ptr %current_section, align 8, !dbg !246, !tbaa !9
  br label %merge47, !dbg !246

else46:                                           ; preds = %then31
  %entry52 = load i64, ptr %entry38, align 8, !dbg !246, !tbaa !9
  %s.ptr53 = inttoptr i64 %entry52 to ptr, !dbg !246
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !246
  %key = load i64, ptr %field54, align 8, !dbg !246
  %call55 = call i64 @len(i64 %key), !dbg !246
  %gt56 = icmp sgt i64 %call55, 0, !dbg !246
  %gt.i6457 = zext i1 %gt56 to i64, !dbg !246
  %cond58 = trunc i64 %gt.i6457 to i1, !dbg !246
  br i1 %cond58, label %then59, label %else60, !dbg !246

merge47:                                          ; preds = %merge61, %then45
  %ifval76 = phi i64 [ %section51, %then45 ], [ %ifval75, %merge61 ], !dbg !246
  br label %merge33, !dbg !246

then59:                                           ; preds = %else46
  %entries62 = load i64, ptr %entries, align 8, !dbg !246, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %entry63 = load i64, ptr %entry38, align 8, !dbg !246, !tbaa !9
  %s.ptr64 = inttoptr i64 %entry63 to ptr, !dbg !246
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 0, !dbg !246
  %key66 = load i64, ptr %field65, align 8, !dbg !246
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !246
  store i64 %key66, ptr %field67, align 8, !dbg !246
  %entry68 = load i64, ptr %entry38, align 8, !dbg !246, !tbaa !9
  %s.ptr69 = inttoptr i64 %entry68 to ptr, !dbg !246
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !246
  %value = load i64, ptr %field70, align 8, !dbg !246
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !246
  store i64 %value, ptr %field71, align 8, !dbg !246
  %current_section72 = load i64, ptr %current_section, align 8, !dbg !246, !tbaa !9
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !246
  store i64 %current_section72, ptr %field73, align 8, !dbg !246
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !246
  %call74 = call i64 @List.push(i64 %entries62, i64 %struct.i64), !dbg !246
  br label %merge61, !dbg !246

else60:                                           ; preds = %else46
  br label %merge61, !dbg !246

merge61:                                          ; preds = %else60, %then59
  %ifval75 = phi i64 [ %call74, %then59 ], [ 0, %else60 ], !dbg !246
  br label %merge47, !dbg !246
}

define internal i64 @parse_i64_simple(i64 %0) !dbg !247 {
entry:
  %s = alloca i64, align 8, !dbg !237
  store i64 %0, ptr %s, align 8, !dbg !237
  %result = alloca i64, align 8, !dbg !253
  store i64 0, ptr %result, align 8, !dbg !253, !tbaa !9
    #dbg_declare(ptr %result, !249, !DIExpression(), !254)
  %neg = alloca i64, align 8, !dbg !255
  store i64 0, ptr %neg, align 8, !dbg !255, !tbaa !9
    #dbg_declare(ptr %neg, !250, !DIExpression(), !256)
  %i = alloca i64, align 8, !dbg !257
  store i64 0, ptr %i, align 8, !dbg !257, !tbaa !9
    #dbg_declare(ptr %i, !251, !DIExpression(), !258)
  %s1 = load i64, ptr %s, align 8, !dbg !257, !tbaa !9
  %call = call i64 @len(i64 %s1), !dbg !257
  %gt = icmp sgt i64 %call, 0, !dbg !257
  %gt.i64 = zext i1 %gt to i64, !dbg !257
  %cond = trunc i64 %gt.i64 to i1, !dbg !257
  br i1 %cond, label %then, label %else, !dbg !257

then:                                             ; preds = %entry
  %s2 = load i64, ptr %s, align 8, !dbg !257, !tbaa !9
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !257
  %eq = icmp eq i64 %chr, 45, !dbg !257
  %eq.i64 = zext i1 %eq to i64, !dbg !257
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !257
  br i1 %cond3, label %then4, label %else5, !dbg !257

else:                                             ; preds = %entry
  br label %merge, !dbg !259

merge:                                            ; preds = %else, %merge6
  %ifval7 = phi i64 [ %ifval, %merge6 ], [ 0, %else ], !dbg !259
  br label %while.cond, !dbg !260

then4:                                            ; preds = %then
  store i64 1, ptr %neg, align 8, !dbg !261, !tbaa !9
  store i64 1, ptr %i, align 8, !dbg !259, !tbaa !9
  br label %merge6, !dbg !259

else5:                                            ; preds = %then
  br label %merge6, !dbg !259

merge6:                                           ; preds = %else5, %then4
  %ifval = phi i64 [ 1, %then4 ], [ 0, %else5 ], !dbg !259
  br label %merge, !dbg !259

while.cond:                                       ; preds = %merge18, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !260, !tbaa !9
  %s9 = load i64, ptr %s, align 8, !dbg !260, !tbaa !9
  %call10 = call i64 @len(i64 %s9), !dbg !260
  %lt = icmp slt i64 %i8, %call10, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond11, label %while.body, label %while.end, !dbg !260

while.body:                                       ; preds = %while.cond
  %s12 = load i64, ptr %s, align 8, !dbg !262, !tbaa !9
  %i13 = load i64, ptr %i, align 8, !dbg !262, !tbaa !9
  %chr14 = call i64 @byte_at(i64 %s12, i64 %i13), !dbg !262
  %ch = alloca i64, align 8, !dbg !262
  store i64 %chr14, ptr %ch, align 8, !dbg !262
    #dbg_declare(ptr %ch, !252, !DIExpression(), !263)
  %ge = icmp sge i64 %chr14, 48, !dbg !262
  %ge.i64 = zext i1 %ge to i64, !dbg !262
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !262
  br i1 %cond15, label %then16, label %else17, !dbg !262

while.end:                                        ; preds = %while.cond
  %neg28 = load i64, ptr %neg, align 8, !dbg !264, !tbaa !9
  %cond29 = trunc i64 %neg28 to i1, !dbg !264
  br i1 %cond29, label %then30, label %else31, !dbg !264

then16:                                           ; preds = %while.body
  %le = icmp sle i64 %chr14, 57, !dbg !262
  %le.i64 = zext i1 %le to i64, !dbg !262
  %cond19 = trunc i64 %le.i64 to i1, !dbg !262
  br i1 %cond19, label %then20, label %else21, !dbg !262

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !265

merge18:                                          ; preds = %else17, %merge22
  %ifval25 = phi i64 [ %ifval24, %merge22 ], [ 0, %else17 ], !dbg !265
  %i26 = load i64, ptr %i, align 8, !dbg !264, !tbaa !9
  %add27 = add i64 %i26, 1, !dbg !264
  store i64 %add27, ptr %i, align 8, !dbg !264, !tbaa !9
  br label %while.cond, !dbg !264

then20:                                           ; preds = %then16
  %result23 = load i64, ptr %result, align 8, !dbg !265, !tbaa !9
  %mul = mul i64 %result23, 10, !dbg !265
  %sub = sub i64 %chr14, 48, !dbg !265
  %add = add i64 %mul, %sub, !dbg !265
  store i64 %add, ptr %result, align 8, !dbg !265, !tbaa !9
  br label %merge22, !dbg !265

else21:                                           ; preds = %then16
  br label %merge22, !dbg !265

merge22:                                          ; preds = %else21, %then20
  %ifval24 = phi i64 [ %add, %then20 ], [ 0, %else21 ], !dbg !265
  br label %merge18, !dbg !265

then30:                                           ; preds = %while.end
  %result33 = load i64, ptr %result, align 8, !dbg !266, !tbaa !9
  %sub34 = sub i64 0, %result33, !dbg !266
  ret i64 %sub34, !dbg !266

else31:                                           ; preds = %while.end
  br label %merge32, !dbg !266

merge32:                                          ; preds = %else31
  %result35 = load i64, ptr %result, align 8, !dbg !267, !tbaa !9
  ret i64 %result35, !dbg !267
}

define internal i64 @is_truthy(i64 %0) !dbg !268 {
entry:
  %s = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %s, align 8, !dbg !267
  %s1 = load i64, ptr %s, align 8, !dbg !267, !tbaa !9
  %streq = call i64 @str_eq(i64 %s1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !267
  %cond = trunc i64 %streq to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  ret i64 1, !dbg !269

else:                                             ; preds = %entry
  br label %merge, !dbg !269

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !269, !tbaa !9
  %streq3 = call i64 @str_eq(i64 %s2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !269
  %cond4 = trunc i64 %streq3 to i1, !dbg !269
  br i1 %cond4, label %then5, label %else6, !dbg !269

then5:                                            ; preds = %merge
  ret i64 1, !dbg !270

else6:                                            ; preds = %merge
  br label %merge7, !dbg !270

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !270, !tbaa !9
  %streq9 = call i64 @str_eq(i64 %s8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !270
  %cond10 = trunc i64 %streq9 to i1, !dbg !270
  br i1 %cond10, label %then11, label %else12, !dbg !270

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !271

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !271

merge13:                                          ; preds = %else12
  %s14 = load i64, ptr %s, align 8, !dbg !271, !tbaa !9
  %streq15 = call i64 @str_eq(i64 %s14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !271
  %cond16 = trunc i64 %streq15 to i1, !dbg !271
  br i1 %cond16, label %then17, label %else18, !dbg !271

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !272

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !272

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !273
}

define i64 @apply_config_entries(i64 %0, i64 %1) !dbg !274 {
entry:
  %config = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %config, align 8, !dbg !273
  %entries = alloca i64, align 8, !dbg !273
  store i64 %1, ptr %entries, align 8, !dbg !273
  %i = alloca i64, align 8, !dbg !279
  store i64 0, ptr %i, align 8, !dbg !279, !tbaa !9
    #dbg_declare(ptr %i, !276, !DIExpression(), !280)
  br label %while.cond, !dbg !281

while.cond:                                       ; preds = %merge132, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !281, !tbaa !9
  %entries2 = load i64, ptr %entries, align 8, !dbg !281, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %entries2), !dbg !281
  %lt = icmp slt i64 %i1, %tlen, !dbg !281
  %lt.i64 = zext i1 %lt to i64, !dbg !281
  %cond = trunc i64 %lt.i64 to i1, !dbg !281
  br i1 %cond, label %while.body, label %while.end, !dbg !281

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !282, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !282, !tbaa !9
  %call = call i64 @List.get(i64 %entries3, i64 %i4), !dbg !282
  %e = alloca i64, align 8, !dbg !282
  store i64 %call, ptr %e, align 8, !dbg !282
    #dbg_declare(ptr %e, !277, !DIExpression(), !283)
  %fget = call i64 @ConfigEntry.__field_get_section(i64 %call), !dbg !282
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !282
  %cond5 = trunc i64 %streq to i1, !dbg !282
  br i1 %cond5, label %then, label %else, !dbg !282

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !284

then:                                             ; preds = %while.body
  %fget6 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !282
  %streq7 = call i64 @str_eq(i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !282
  %cond8 = trunc i64 %streq7 to i1, !dbg !282
  br i1 %cond8, label %then9, label %else10, !dbg !282

else:                                             ; preds = %while.body
  br label %merge, !dbg !285

merge:                                            ; preds = %else, %merge44
  %ifval50 = phi i64 [ %ifval49, %merge44 ], [ 0, %else ], !dbg !285
  %fget51 = call i64 @ConfigEntry.__field_get_section(i64 %call), !dbg !285
  %streq52 = call i64 @str_eq(i64 %fget51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !285
  %cond53 = trunc i64 %streq52 to i1, !dbg !285
  br i1 %cond53, label %then54, label %else55, !dbg !285

then9:                                            ; preds = %then
  %fget12 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !286
  %call13 = call i64 @parse_i64_simple(i64 %fget12), !dbg !286
  %config14 = load i64, ptr %config, align 8, !dbg !286, !tbaa !9
  %s.ptr = inttoptr i64 %config14 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !286
  store i64 %call13, ptr %field, align 8, !dbg !286
  br label %merge11, !dbg !286

else10:                                           ; preds = %then
  br label %merge11, !dbg !286

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %call13, %then9 ], [ 0, %else10 ], !dbg !286
  %fget15 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !286
  %streq16 = call i64 @str_eq(i64 %fget15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !286
  %cond17 = trunc i64 %streq16 to i1, !dbg !286
  br i1 %cond17, label %then18, label %else19, !dbg !286

then18:                                           ; preds = %merge11
  %fget21 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !287
  %call22 = call i64 @is_truthy(i64 %fget21), !dbg !287
  %config23 = load i64, ptr %config, align 8, !dbg !287, !tbaa !9
  %s.ptr24 = inttoptr i64 %config23 to ptr, !dbg !287
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !287
  store i64 %call22, ptr %field25, align 8, !dbg !287
  br label %merge20, !dbg !287

else19:                                           ; preds = %merge11
  br label %merge20, !dbg !287

merge20:                                          ; preds = %else19, %then18
  %ifval26 = phi i64 [ %call22, %then18 ], [ 0, %else19 ], !dbg !287
  %fget27 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !287
  %streq28 = call i64 @str_eq(i64 %fget27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !287
  %cond29 = trunc i64 %streq28 to i1, !dbg !287
  br i1 %cond29, label %then30, label %else31, !dbg !287

then30:                                           ; preds = %merge20
  %fget33 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !288
  %call34 = call i64 @is_truthy(i64 %fget33), !dbg !288
  %config35 = load i64, ptr %config, align 8, !dbg !288, !tbaa !9
  %s.ptr36 = inttoptr i64 %config35 to ptr, !dbg !288
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 4, !dbg !288
  store i64 %call34, ptr %field37, align 8, !dbg !288
  br label %merge32, !dbg !288

else31:                                           ; preds = %merge20
  br label %merge32, !dbg !288

merge32:                                          ; preds = %else31, %then30
  %ifval38 = phi i64 [ %call34, %then30 ], [ 0, %else31 ], !dbg !288
  %fget39 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !288
  %streq40 = call i64 @str_eq(i64 %fget39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !288
  %cond41 = trunc i64 %streq40 to i1, !dbg !288
  br i1 %cond41, label %then42, label %else43, !dbg !288

then42:                                           ; preds = %merge32
  %fget45 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !285
  %config46 = load i64, ptr %config, align 8, !dbg !285, !tbaa !9
  %s.ptr47 = inttoptr i64 %config46 to ptr, !dbg !285
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 5, !dbg !285
  store i64 %fget45, ptr %field48, align 8, !dbg !285
  br label %merge44, !dbg !285

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !285

merge44:                                          ; preds = %else43, %then42
  %ifval49 = phi i64 [ %fget45, %then42 ], [ 0, %else43 ], !dbg !285
  br label %merge, !dbg !285

then54:                                           ; preds = %merge
  %fget57 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !285
  %streq58 = call i64 @str_eq(i64 %fget57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !285
  %cond59 = trunc i64 %streq58 to i1, !dbg !285
  br i1 %cond59, label %then60, label %else61, !dbg !285

else55:                                           ; preds = %merge
  br label %merge56, !dbg !289

merge56:                                          ; preds = %else55, %merge117
  %ifval126 = phi i64 [ %ifval125, %merge117 ], [ 0, %else55 ], !dbg !289
  %fget127 = call i64 @ConfigEntry.__field_get_section(i64 %call), !dbg !289
  %streq128 = call i64 @str_eq(i64 %fget127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !289
  %cond129 = trunc i64 %streq128 to i1, !dbg !289
  br i1 %cond129, label %then130, label %else131, !dbg !289

then60:                                           ; preds = %then54
  %fget63 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !290
  %config64 = load i64, ptr %config, align 8, !dbg !290, !tbaa !9
  %s.ptr65 = inttoptr i64 %config64 to ptr, !dbg !290
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !290
  %target = load i64, ptr %field66, align 8, !dbg !290
  %s.ptr67 = inttoptr i64 %target to ptr, !dbg !290
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !290
  store i64 %fget63, ptr %field68, align 8, !dbg !290
  br label %merge62, !dbg !290

else61:                                           ; preds = %then54
  br label %merge62, !dbg !290

merge62:                                          ; preds = %else61, %then60
  %ifval69 = phi i64 [ %fget63, %then60 ], [ 0, %else61 ], !dbg !290
  %fget70 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !290
  %streq71 = call i64 @str_eq(i64 %fget70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !290
  %cond72 = trunc i64 %streq71 to i1, !dbg !290
  br i1 %cond72, label %then73, label %else74, !dbg !290

then73:                                           ; preds = %merge62
  %fget76 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !291
  %config77 = load i64, ptr %config, align 8, !dbg !291, !tbaa !9
  %s.ptr78 = inttoptr i64 %config77 to ptr, !dbg !291
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !291
  %target80 = load i64, ptr %field79, align 8, !dbg !291
  %s.ptr81 = inttoptr i64 %target80 to ptr, !dbg !291
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 1, !dbg !291
  store i64 %fget76, ptr %field82, align 8, !dbg !291
  br label %merge75, !dbg !291

else74:                                           ; preds = %merge62
  br label %merge75, !dbg !291

merge75:                                          ; preds = %else74, %then73
  %ifval83 = phi i64 [ %fget76, %then73 ], [ 0, %else74 ], !dbg !291
  %fget84 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !291
  %streq85 = call i64 @str_eq(i64 %fget84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !291
  %cond86 = trunc i64 %streq85 to i1, !dbg !291
  br i1 %cond86, label %then87, label %else88, !dbg !291

then87:                                           ; preds = %merge75
  %fget90 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !292
  %config91 = load i64, ptr %config, align 8, !dbg !292, !tbaa !9
  %s.ptr92 = inttoptr i64 %config91 to ptr, !dbg !292
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 1, !dbg !292
  %target94 = load i64, ptr %field93, align 8, !dbg !292
  %s.ptr95 = inttoptr i64 %target94 to ptr, !dbg !292
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 2, !dbg !292
  store i64 %fget90, ptr %field96, align 8, !dbg !292
  br label %merge89, !dbg !292

else88:                                           ; preds = %merge75
  br label %merge89, !dbg !292

merge89:                                          ; preds = %else88, %then87
  %ifval97 = phi i64 [ %fget90, %then87 ], [ 0, %else88 ], !dbg !292
  %fget98 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !292
  %streq99 = call i64 @str_eq(i64 %fget98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !292
  %cond100 = trunc i64 %streq99 to i1, !dbg !292
  br i1 %cond100, label %then101, label %else102, !dbg !292

then101:                                          ; preds = %merge89
  %fget104 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !293
  %config105 = load i64, ptr %config, align 8, !dbg !293, !tbaa !9
  %s.ptr106 = inttoptr i64 %config105 to ptr, !dbg !293
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !293
  %target108 = load i64, ptr %field107, align 8, !dbg !293
  %s.ptr109 = inttoptr i64 %target108 to ptr, !dbg !293
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 3, !dbg !293
  store i64 %fget104, ptr %field110, align 8, !dbg !293
  br label %merge103, !dbg !293

else102:                                          ; preds = %merge89
  br label %merge103, !dbg !293

merge103:                                         ; preds = %else102, %then101
  %ifval111 = phi i64 [ %fget104, %then101 ], [ 0, %else102 ], !dbg !293
  %fget112 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !293
  %streq113 = call i64 @str_eq(i64 %fget112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !293
  %cond114 = trunc i64 %streq113 to i1, !dbg !293
  br i1 %cond114, label %then115, label %else116, !dbg !293

then115:                                          ; preds = %merge103
  %fget118 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !289
  %config119 = load i64, ptr %config, align 8, !dbg !289, !tbaa !9
  %s.ptr120 = inttoptr i64 %config119 to ptr, !dbg !289
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 1, !dbg !289
  %target122 = load i64, ptr %field121, align 8, !dbg !289
  %s.ptr123 = inttoptr i64 %target122 to ptr, !dbg !289
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 4, !dbg !289
  store i64 %fget118, ptr %field124, align 8, !dbg !289
  br label %merge117, !dbg !289

else116:                                          ; preds = %merge103
  br label %merge117, !dbg !289

merge117:                                         ; preds = %else116, %then115
  %ifval125 = phi i64 [ %fget118, %then115 ], [ 0, %else116 ], !dbg !289
  br label %merge56, !dbg !289

then130:                                          ; preds = %merge56
  %config133 = load i64, ptr %config, align 8, !dbg !294, !tbaa !9
  %fget134 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !294
  %fget135 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !294
  %call136 = call i64 @is_truthy(i64 %fget135), !dbg !294
  %call137 = call i64 @set_feature(i64 %config133, i64 %fget134, i64 %call136), !dbg !294
  %found = alloca i64, align 8, !dbg !294
  store i64 %call137, ptr %found, align 8, !dbg !294
    #dbg_declare(ptr %found, !278, !DIExpression(), !295)
  %not.cmp = icmp eq i64 %call137, 0, !dbg !294
  %not = zext i1 %not.cmp to i64, !dbg !294
  %cond138 = trunc i64 %not to i1, !dbg !294
  br i1 %cond138, label %then139, label %else140, !dbg !294

else131:                                          ; preds = %merge56
  br label %merge132, !dbg !294

merge132:                                         ; preds = %else131, %merge141
  %ifval149 = phi i64 [ %ifval148, %merge141 ], [ 0, %else131 ], !dbg !294
  %i150 = load i64, ptr %i, align 8, !dbg !296, !tbaa !9
  %add = add i64 %i150, 1, !dbg !296
  store i64 %add, ptr %i, align 8, !dbg !296, !tbaa !9
  br label %while.cond, !dbg !296

then139:                                          ; preds = %then130
  %config142 = load i64, ptr %config, align 8, !dbg !294, !tbaa !9
  %fget143 = call i64 @ConfigEntry.__field_get_key(i64 %call), !dbg !294
  %fget144 = call i64 @ConfigEntry.__field_get_value(i64 %call), !dbg !294
  %call145 = call i64 @is_truthy(i64 %fget144), !dbg !294
  %call146 = call i64 @create_feature(i64 %fget143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call145), !dbg !294
  %call147 = call i64 @add_feature(i64 %config142, i64 %call146), !dbg !294
  br label %merge141, !dbg !294

else140:                                          ; preds = %then130
  br label %merge141, !dbg !294

merge141:                                         ; preds = %else140, %then139
  %ifval148 = phi i64 [ %call147, %then139 ], [ 0, %else140 ], !dbg !294
  br label %merge132, !dbg !294
}

declare i64 @__typed_list_len(i64)

define i64 @set_target(i64 %0, i64 %1, i64 %2) !dbg !297 {
entry:
  %config = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %config, align 8, !dbg !284
  %arch = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %arch, align 8, !dbg !284
  %os = alloca i64, align 8, !dbg !284
  store i64 %2, ptr %os, align 8, !dbg !284
  %arch1 = load i64, ptr %arch, align 8, !dbg !298, !tbaa !9
  %config2 = load i64, ptr %config, align 8, !dbg !298, !tbaa !9
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !298
  %target = load i64, ptr %field, align 8, !dbg !298
  %s.ptr3 = inttoptr i64 %target to ptr, !dbg !298
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !298
  store i64 %arch1, ptr %field4, align 8, !dbg !298
  %os5 = load i64, ptr %os, align 8, !dbg !299, !tbaa !9
  %config6 = load i64, ptr %config, align 8, !dbg !299, !tbaa !9
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !299
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !299
  %target9 = load i64, ptr %field8, align 8, !dbg !299
  %s.ptr10 = inttoptr i64 %target9 to ptr, !dbg !299
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !299
  store i64 %os5, ptr %field11, align 8, !dbg !299
  ret i64 %os5, !dbg !299
}

define i64 @matches_target(i64 %0, i64 %1, i64 %2) !dbg !300 {
entry:
  %config = alloca i64, align 8, !dbg !299
  store i64 %0, ptr %config, align 8, !dbg !299
  %arch = alloca i64, align 8, !dbg !299
  store i64 %1, ptr %arch, align 8, !dbg !299
  %os = alloca i64, align 8, !dbg !299
  store i64 %2, ptr %os, align 8, !dbg !299
  %config1 = load i64, ptr %config, align 8, !dbg !299, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !299
  %target = load i64, ptr %field, align 8, !dbg !299
  %s.ptr2 = inttoptr i64 %target to ptr, !dbg !299
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !299
  %arch4 = load i64, ptr %field3, align 8, !dbg !299
  %arch5 = load i64, ptr %arch, align 8, !dbg !299, !tbaa !9
  %streq = call i64 @str_eq(i64 %arch4, i64 %arch5), !dbg !299
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !299
  %strne = zext i1 %strne.cmp to i64, !dbg !299
  %cond = trunc i64 %strne to i1, !dbg !299
  br i1 %cond, label %then, label %else, !dbg !299

then:                                             ; preds = %entry
  ret i64 0, !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  %config6 = load i64, ptr %config, align 8, !dbg !301, !tbaa !9
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !301
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !301
  %target9 = load i64, ptr %field8, align 8, !dbg !301
  %s.ptr10 = inttoptr i64 %target9 to ptr, !dbg !301
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !301
  %os12 = load i64, ptr %field11, align 8, !dbg !301
  %os13 = load i64, ptr %os, align 8, !dbg !301, !tbaa !9
  %streq14 = call i64 @str_eq(i64 %os12, i64 %os13), !dbg !301
  %strne.cmp15 = icmp eq i64 %streq14, 0, !dbg !301
  %strne16 = zext i1 %strne.cmp15 to i64, !dbg !301
  %cond17 = trunc i64 %strne16 to i1, !dbg !301
  br i1 %cond17, label %then18, label %else19, !dbg !301

then18:                                           ; preds = %merge
  ret i64 0, !dbg !302

else19:                                           ; preds = %merge
  br label %merge20, !dbg !302

merge20:                                          ; preds = %else19
  ret i64 1, !dbg !303
}

define i64 @format_config(i64 %0) !dbg !304 {
entry:
  %config = alloca i64, align 8, !dbg !303
  store i64 %0, ptr %config, align 8, !dbg !303
  %out = alloca i64, align 8, !dbg !309
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !309, !tbaa !9
    #dbg_declare(ptr %out, !306, !DIExpression(), !310)
  %out1 = load i64, ptr %out, align 8, !dbg !311, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !311
  %config2 = load i64, ptr %config, align 8, !dbg !311, !tbaa !9
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !311
  %profile_name = load i64, ptr %field, align 8, !dbg !311
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %profile_name), !dbg !311
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !311
  store i64 %concat4, ptr %out, align 8, !dbg !311, !tbaa !9
  %out5 = load i64, ptr %out, align 8, !dbg !312, !tbaa !9
  %concat6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !312
  %config7 = load i64, ptr %config, align 8, !dbg !312, !tbaa !9
  %s.ptr8 = inttoptr i64 %config7 to ptr, !dbg !312
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !312
  %opt_level = load i64, ptr %field9, align 8, !dbg !312
  %istr = call i64 @__vela_i64_to_string(i64 %opt_level), !dbg !312
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr), !dbg !312
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !312
  store i64 %concat11, ptr %out, align 8, !dbg !312, !tbaa !9
  %config12 = load i64, ptr %config, align 8, !dbg !312, !tbaa !9
  %s.ptr13 = inttoptr i64 %config12 to ptr, !dbg !312
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !312
  %debug_info = load i64, ptr %field14, align 8, !dbg !312
  %cond = trunc i64 %debug_info to i1, !dbg !312
  br i1 %cond, label %then, label %else, !dbg !312

then:                                             ; preds = %entry
  %out15 = load i64, ptr %out, align 8, !dbg !313, !tbaa !9
  %concat16 = call i64 @__vela_string_concat(i64 %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !313
  store i64 %concat16, ptr %out, align 8, !dbg !313, !tbaa !9
  br label %merge, !dbg !313

else:                                             ; preds = %entry
  %out17 = load i64, ptr %out, align 8, !dbg !314, !tbaa !9
  %concat18 = call i64 @__vela_string_concat(i64 %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !314
  store i64 %concat18, ptr %out, align 8, !dbg !314, !tbaa !9
  br label %merge, !dbg !314

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat16, %then ], [ %concat18, %else ], !dbg !314
  %config19 = load i64, ptr %config, align 8, !dbg !314, !tbaa !9
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !314
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !314
  %lto = load i64, ptr %field21, align 8, !dbg !314
  %cond22 = trunc i64 %lto to i1, !dbg !314
  br i1 %cond22, label %then23, label %else24, !dbg !314

then23:                                           ; preds = %merge
  %out26 = load i64, ptr %out, align 8, !dbg !315, !tbaa !9
  %concat27 = call i64 @__vela_string_concat(i64 %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !315
  store i64 %concat27, ptr %out, align 8, !dbg !315, !tbaa !9
  br label %merge25, !dbg !315

else24:                                           ; preds = %merge
  %out28 = load i64, ptr %out, align 8, !dbg !316, !tbaa !9
  %concat29 = call i64 @__vela_string_concat(i64 %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !316
  store i64 %concat29, ptr %out, align 8, !dbg !316, !tbaa !9
  br label %merge25, !dbg !316

merge25:                                          ; preds = %else24, %then23
  %ifval30 = phi i64 [ %concat27, %then23 ], [ %concat29, %else24 ], !dbg !316
  %out31 = load i64, ptr %out, align 8, !dbg !317, !tbaa !9
  %concat32 = call i64 @__vela_string_concat(i64 %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !317
  store i64 %concat32, ptr %out, align 8, !dbg !317, !tbaa !9
  %out33 = load i64, ptr %out, align 8, !dbg !318, !tbaa !9
  %concat34 = call i64 @__vela_string_concat(i64 %out33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !318
  %config35 = load i64, ptr %config, align 8, !dbg !318, !tbaa !9
  %s.ptr36 = inttoptr i64 %config35 to ptr, !dbg !318
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !318
  %target = load i64, ptr %field37, align 8, !dbg !318
  %s.ptr38 = inttoptr i64 %target to ptr, !dbg !318
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !318
  %arch = load i64, ptr %field39, align 8, !dbg !318
  %concat40 = call i64 @__vela_string_concat(i64 %concat34, i64 %arch), !dbg !318
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !318
  store i64 %concat41, ptr %out, align 8, !dbg !318, !tbaa !9
  %out42 = load i64, ptr %out, align 8, !dbg !319, !tbaa !9
  %concat43 = call i64 @__vela_string_concat(i64 %out42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !319
  %config44 = load i64, ptr %config, align 8, !dbg !319, !tbaa !9
  %s.ptr45 = inttoptr i64 %config44 to ptr, !dbg !319
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !319
  %target47 = load i64, ptr %field46, align 8, !dbg !319
  %s.ptr48 = inttoptr i64 %target47 to ptr, !dbg !319
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !319
  %os = load i64, ptr %field49, align 8, !dbg !319
  %concat50 = call i64 @__vela_string_concat(i64 %concat43, i64 %os), !dbg !319
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !319
  store i64 %concat51, ptr %out, align 8, !dbg !319, !tbaa !9
  %out52 = load i64, ptr %out, align 8, !dbg !320, !tbaa !9
  %concat53 = call i64 @__vela_string_concat(i64 %out52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !320
  %config54 = load i64, ptr %config, align 8, !dbg !320, !tbaa !9
  %s.ptr55 = inttoptr i64 %config54 to ptr, !dbg !320
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !320
  %target57 = load i64, ptr %field56, align 8, !dbg !320
  %s.ptr58 = inttoptr i64 %target57 to ptr, !dbg !320
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !320
  %cpu = load i64, ptr %field59, align 8, !dbg !320
  %concat60 = call i64 @__vela_string_concat(i64 %concat53, i64 %cpu), !dbg !320
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !320
  store i64 %concat61, ptr %out, align 8, !dbg !320, !tbaa !9
  %out62 = load i64, ptr %out, align 8, !dbg !321, !tbaa !9
  %concat63 = call i64 @__vela_string_concat(i64 %out62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !321
  %config64 = load i64, ptr %config, align 8, !dbg !321, !tbaa !9
  %s.ptr65 = inttoptr i64 %config64 to ptr, !dbg !321
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !321
  %target67 = load i64, ptr %field66, align 8, !dbg !321
  %s.ptr68 = inttoptr i64 %target67 to ptr, !dbg !321
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !321
  %abi = load i64, ptr %field69, align 8, !dbg !321
  %concat70 = call i64 @__vela_string_concat(i64 %concat63, i64 %abi), !dbg !321
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !321
  store i64 %concat71, ptr %out, align 8, !dbg !321, !tbaa !9
  %out72 = load i64, ptr %out, align 8, !dbg !322, !tbaa !9
  %concat73 = call i64 @__vela_string_concat(i64 %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !322
  %config74 = load i64, ptr %config, align 8, !dbg !322, !tbaa !9
  %s.ptr75 = inttoptr i64 %config74 to ptr, !dbg !322
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !322
  %target77 = load i64, ptr %field76, align 8, !dbg !322
  %s.ptr78 = inttoptr i64 %target77 to ptr, !dbg !322
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 4, !dbg !322
  %vendor = load i64, ptr %field79, align 8, !dbg !322
  %concat80 = call i64 @__vela_string_concat(i64 %concat73, i64 %vendor), !dbg !322
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !322
  store i64 %concat81, ptr %out, align 8, !dbg !322, !tbaa !9
  %config82 = load i64, ptr %config, align 8, !dbg !322, !tbaa !9
  %s.ptr83 = inttoptr i64 %config82 to ptr, !dbg !322
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !322
  %features = load i64, ptr %field84, align 8, !dbg !322
  %call = call i64 @List.len(i64 %features), !dbg !322
  %gt = icmp sgt i64 %call, 0, !dbg !322
  %gt.i64 = zext i1 %gt to i64, !dbg !322
  %cond85 = trunc i64 %gt.i64 to i1, !dbg !322
  br i1 %cond85, label %then86, label %else87, !dbg !322

then86:                                           ; preds = %merge25
  %out89 = load i64, ptr %out, align 8, !dbg !323, !tbaa !9
  %concat90 = call i64 @__vela_string_concat(i64 %out89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !323
  store i64 %concat90, ptr %out, align 8, !dbg !323, !tbaa !9
  %i = alloca i64, align 8, !dbg !324
  store i64 0, ptr %i, align 8, !dbg !324, !tbaa !9
    #dbg_declare(ptr %i, !307, !DIExpression(), !325)
  br label %while.cond, !dbg !326

else87:                                           ; preds = %merge25
  br label %merge88, !dbg !327

merge88:                                          ; preds = %else87, %while.end
  %ifval116 = phi i64 [ 0, %while.end ], [ 0, %else87 ], !dbg !327
  %out117 = load i64, ptr %out, align 8, !dbg !328, !tbaa !9
  ret i64 %out117, !dbg !328

while.cond:                                       ; preds = %merge107, %then86
  %i91 = load i64, ptr %i, align 8, !dbg !326, !tbaa !9
  %config92 = load i64, ptr %config, align 8, !dbg !326, !tbaa !9
  %s.ptr93 = inttoptr i64 %config92 to ptr, !dbg !326
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 0, !dbg !326
  %features95 = load i64, ptr %field94, align 8, !dbg !326
  %call96 = call i64 @List.len(i64 %features95), !dbg !326
  %lt = icmp slt i64 %i91, %call96, !dbg !326
  %lt.i64 = zext i1 %lt to i64, !dbg !326
  %cond97 = trunc i64 %lt.i64 to i1, !dbg !326
  br i1 %cond97, label %while.body, label %while.end, !dbg !326

while.body:                                       ; preds = %while.cond
  %config98 = load i64, ptr %config, align 8, !dbg !329, !tbaa !9
  %s.ptr99 = inttoptr i64 %config98 to ptr, !dbg !329
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 0, !dbg !329
  %features101 = load i64, ptr %field100, align 8, !dbg !329
  %i102 = load i64, ptr %i, align 8, !dbg !329, !tbaa !9
  %call103 = call i64 @List.get(i64 %features101, i64 %i102), !dbg !329
  %f = alloca i64, align 8, !dbg !329
  store i64 %call103, ptr %f, align 8, !dbg !329
    #dbg_declare(ptr %f, !308, !DIExpression(), !330)
  %fget = call i64 @FeatureResolution.__field_get_enabled(i64 %call103), !dbg !329
  %cond104 = trunc i64 %fget to i1, !dbg !329
  br i1 %cond104, label %then105, label %else106, !dbg !329

while.end:                                        ; preds = %while.cond
  br label %merge88, !dbg !327

then105:                                          ; preds = %while.body
  %out108 = load i64, ptr %out, align 8, !dbg !331, !tbaa !9
  %concat109 = call i64 @__vela_string_concat(i64 %out108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !331
  %concat110 = call i64 @__vela_string_concat(i64 %concat109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !331
  store i64 %concat110, ptr %out, align 8, !dbg !331, !tbaa !9
  br label %merge107, !dbg !331

else106:                                          ; preds = %while.body
  %out111 = load i64, ptr %out, align 8, !dbg !332, !tbaa !9
  %concat112 = call i64 @__vela_string_concat(i64 %out111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !332
  %concat113 = call i64 @__vela_string_concat(i64 %concat112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !332
  store i64 %concat113, ptr %out, align 8, !dbg !332, !tbaa !9
  br label %merge107, !dbg !332

merge107:                                         ; preds = %else106, %then105
  %ifval114 = phi i64 [ %concat110, %then105 ], [ %concat113, %else106 ], !dbg !332
  %i115 = load i64, ptr %i, align 8, !dbg !327, !tbaa !9
  %add = add i64 %i115, 1, !dbg !327
  store i64 %add, ptr %i, align 8, !dbg !327, !tbaa !9
  br label %while.cond, !dbg !327
}

define i64 @format_feature_summary(i64 %0) !dbg !333 {
entry:
  %config = alloca i64, align 8, !dbg !328
  store i64 %0, ptr %config, align 8, !dbg !328
  %config1 = load i64, ptr %config, align 8, !dbg !328, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !328
  %features = load i64, ptr %field, align 8, !dbg !328
  %call = call i64 @List.len(i64 %features), !dbg !328
  %eq = icmp eq i64 %call, 0, !dbg !328
  %eq.i64 = zext i1 %eq to i64, !dbg !328
  %cond = trunc i64 %eq.i64 to i1, !dbg !328
  br i1 %cond, label %then, label %else, !dbg !328

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !340

else:                                             ; preds = %entry
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %en = alloca i64, align 8, !dbg !341
  store i64 0, ptr %en, align 8, !dbg !341, !tbaa !9
    #dbg_declare(ptr %en, !335, !DIExpression(), !342)
  %dis = alloca i64, align 8, !dbg !343
  store i64 0, ptr %dis, align 8, !dbg !343, !tbaa !9
    #dbg_declare(ptr %dis, !336, !DIExpression(), !344)
  %i = alloca i64, align 8, !dbg !345
  store i64 0, ptr %i, align 8, !dbg !345, !tbaa !9
    #dbg_declare(ptr %i, !337, !DIExpression(), !346)
  br label %while.cond, !dbg !347

while.cond:                                       ; preds = %merge18, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !347, !tbaa !9
  %config3 = load i64, ptr %config, align 8, !dbg !347, !tbaa !9
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !347
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !347
  %features6 = load i64, ptr %field5, align 8, !dbg !347
  %call7 = call i64 @List.len(i64 %features6), !dbg !347
  %lt = icmp slt i64 %i2, %call7, !dbg !347
  %lt.i64 = zext i1 %lt to i64, !dbg !347
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !347
  br i1 %cond8, label %while.body, label %while.end, !dbg !347

while.body:                                       ; preds = %while.cond
  %config9 = load i64, ptr %config, align 8, !dbg !347, !tbaa !9
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !347
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !347
  %features12 = load i64, ptr %field11, align 8, !dbg !347
  %i13 = load i64, ptr %i, align 8, !dbg !347, !tbaa !9
  %call14 = call i64 @List.get(i64 %features12, i64 %i13), !dbg !347
  %fget = call i64 @FeatureResolution.__field_get_enabled(i64 %call14), !dbg !347
  %cond15 = trunc i64 %fget to i1, !dbg !347
  br i1 %cond15, label %then16, label %else17, !dbg !347

while.end:                                        ; preds = %while.cond
  %out = alloca i64, align 8, !dbg !348
  %en24 = load i64, ptr %en, align 8, !dbg !348, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %en24), !dbg !348
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 %istr), !dbg !348
  %concat25 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !348
  %dis26 = load i64, ptr %dis, align 8, !dbg !348, !tbaa !9
  %istr27 = call i64 @__vela_i64_to_string(i64 %dis26), !dbg !348
  %concat28 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr27), !dbg !348
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !348
  store i64 %concat29, ptr %out, align 8, !dbg !348, !tbaa !9
    #dbg_declare(ptr %out, !338, !DIExpression(), !349)
  store i64 0, ptr %i, align 8, !dbg !350, !tbaa !9
  br label %while.cond30, !dbg !351

then16:                                           ; preds = %while.body
  %en19 = load i64, ptr %en, align 8, !dbg !352, !tbaa !9
  %add = add i64 %en19, 1, !dbg !352
  store i64 %add, ptr %en, align 8, !dbg !352, !tbaa !9
  br label %merge18, !dbg !352

else17:                                           ; preds = %while.body
  %dis20 = load i64, ptr %dis, align 8, !dbg !353, !tbaa !9
  %add21 = add i64 %dis20, 1, !dbg !353
  store i64 %add21, ptr %dis, align 8, !dbg !353, !tbaa !9
  br label %merge18, !dbg !353

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %add, %then16 ], [ %add21, %else17 ], !dbg !353
  %i22 = load i64, ptr %i, align 8, !dbg !354, !tbaa !9
  %add23 = add i64 %i22, 1, !dbg !354
  store i64 %add23, ptr %i, align 8, !dbg !354, !tbaa !9
  br label %while.cond, !dbg !354

while.cond30:                                     ; preds = %merge52, %while.end
  %i33 = load i64, ptr %i, align 8, !dbg !351, !tbaa !9
  %config34 = load i64, ptr %config, align 8, !dbg !351, !tbaa !9
  %s.ptr35 = inttoptr i64 %config34 to ptr, !dbg !351
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !351
  %features37 = load i64, ptr %field36, align 8, !dbg !351
  %call38 = call i64 @List.len(i64 %features37), !dbg !351
  %lt39 = icmp slt i64 %i33, %call38, !dbg !351
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !351
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !351
  br i1 %cond41, label %while.body31, label %while.end32, !dbg !351

while.body31:                                     ; preds = %while.cond30
  %config42 = load i64, ptr %config, align 8, !dbg !355, !tbaa !9
  %s.ptr43 = inttoptr i64 %config42 to ptr, !dbg !355
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !355
  %features45 = load i64, ptr %field44, align 8, !dbg !355
  %i46 = load i64, ptr %i, align 8, !dbg !355, !tbaa !9
  %call47 = call i64 @List.get(i64 %features45, i64 %i46), !dbg !355
  %f = alloca i64, align 8, !dbg !355
  store i64 %call47, ptr %f, align 8, !dbg !355
    #dbg_declare(ptr %f, !339, !DIExpression(), !356)
  %fget48 = call i64 @FeatureResolution.__field_get_enabled(i64 %call47), !dbg !355
  %cond49 = trunc i64 %fget48 to i1, !dbg !355
  br i1 %cond49, label %then50, label %else51, !dbg !355

while.end32:                                      ; preds = %while.cond30
  %out70 = load i64, ptr %out, align 8, !dbg !357, !tbaa !9
  ret i64 %out70, !dbg !357

then50:                                           ; preds = %while.body31
  %out53 = load i64, ptr %out, align 8, !dbg !358, !tbaa !9
  %istr54 = call i64 @__vela_i64_to_string(i64 %out53), !dbg !358
  %concat55 = call i64 @__vela_string_concat(i64 %istr54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !358
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !358
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !358
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !358
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !358
  store i64 %concat59, ptr %out, align 8, !dbg !358, !tbaa !9
  br label %merge52, !dbg !358

else51:                                           ; preds = %while.body31
  %out60 = load i64, ptr %out, align 8, !dbg !359, !tbaa !9
  %istr61 = call i64 @__vela_i64_to_string(i64 %out60), !dbg !359
  %concat62 = call i64 @__vela_string_concat(i64 %istr61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !359
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !359
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !359
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !359
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !359
  store i64 %concat66, ptr %out, align 8, !dbg !359, !tbaa !9
  br label %merge52, !dbg !359

merge52:                                          ; preds = %else51, %then50
  %ifval67 = phi i64 [ %concat59, %then50 ], [ %concat66, %else51 ], !dbg !359
  %i68 = load i64, ptr %i, align 8, !dbg !360, !tbaa !9
  %add69 = add i64 %i68, 1, !dbg !360
  store i64 %add69, ptr %i, align 8, !dbg !360, !tbaa !9
  br label %while.cond30, !dbg !360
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
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 8, column: 23, scope: !2)
!14 = !DILocation(line: 9, column: 5, scope: !2)
!15 = !DILocation(line: 9, scope: !2)
!16 = !DILocation(line: 10, column: 5, scope: !2)
!17 = !DILocation(line: 13, column: 5, scope: !2)
!18 = !DILocation(line: 13, scope: !2)
!19 = !DILocation(line: 14, column: 5, scope: !2)
!20 = !DILocation(line: 11, column: 35, scope: !2)
!21 = !DILocation(line: 11, column: 56, scope: !2)
!22 = !DILocation(line: 15, column: 54, scope: !2)
!23 = !DILocation(line: 15, column: 35, scope: !2)
!24 = !DILocation(line: 18, column: 29, scope: !2)
!25 = !DILocation(line: 20, column: 5, scope: !2)
!26 = distinct !DISubprogram(name: "create_default_target", linkageName: "create_default_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 71, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "create_build_config", linkageName: "create_build_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 75, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "create_feature", linkageName: "create_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 86, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "add_feature", linkageName: "add_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "set_feature", linkageName: "set_feature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39}
!35 = !DILocalVariable(name: "found", scope: !33, file: !1, line: 117, type: !7)
!36 = !DILocalVariable(name: "new_list", scope: !33, file: !1, line: 118, type: !7)
!37 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 119, type: !7)
!38 = !DILocalVariable(name: "f", scope: !33, file: !1, line: 121, type: !7)
!39 = !DILocalVariable(name: "updated", scope: !33, file: !1, line: 124, type: !7)
!40 = !DILocation(line: 117, column: 5, scope: !33)
!41 = !DILocation(line: 117, scope: !33)
!42 = !DILocation(line: 118, column: 5, scope: !33)
!43 = !DILocation(line: 118, scope: !33)
!44 = !DILocation(line: 119, column: 5, scope: !33)
!45 = !DILocation(line: 119, scope: !33)
!46 = !DILocation(line: 120, column: 5, scope: !33)
!47 = !DILocation(line: 121, column: 9, scope: !33)
!48 = !DILocation(line: 121, scope: !33)
!49 = !DILocation(line: 132, column: 11, scope: !33)
!50 = !DILocation(line: 123, column: 19, scope: !33)
!51 = !DILocation(line: 124, column: 13, scope: !33)
!52 = !DILocation(line: 124, scope: !33)
!53 = !DILocation(line: 134, column: 32, scope: !33)
!54 = !DILocation(line: 135, column: 5, scope: !33)
!55 = distinct !DISubprogram(name: "is_feature_enabled", linkageName: "is_feature_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58}
!57 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 139, type: !7)
!58 = !DILocalVariable(name: "f", scope: !55, file: !1, line: 141, type: !7)
!59 = !DILocation(line: 139, column: 5, scope: !55)
!60 = !DILocation(line: 139, scope: !55)
!61 = !DILocation(line: 140, column: 5, scope: !55)
!62 = !DILocation(line: 141, column: 9, scope: !55)
!63 = !DILocation(line: 141, scope: !55)
!64 = !DILocation(line: 145, column: 5, scope: !55)
!65 = !DILocation(line: 142, column: 29, scope: !55)
!66 = !DILocation(line: 143, column: 11, scope: !55)
!67 = distinct !DISubprogram(name: "resolve_features", linkageName: "resolve_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89}
!69 = !DILocalVariable(name: "results", scope: !67, file: !1, line: 174, type: !7)
!70 = !DILocalVariable(name: "enabled_names", scope: !67, file: !1, line: 176, type: !7)
!71 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 177, type: !7)
!72 = !DILocalVariable(name: "f", scope: !67, file: !1, line: 179, type: !7)
!73 = !DILocalVariable(name: "changed", scope: !67, file: !1, line: 185, type: !7)
!74 = !DILocalVariable(name: "fi", scope: !67, file: !1, line: 188, type: !7)
!75 = !DILocalVariable(name: "f", scope: !67, file: !1, line: 190, type: !7)
!76 = !DILocalVariable(name: "cur", scope: !67, file: !1, line: 191, type: !7)
!77 = !DILocalVariable(name: "ri", scope: !67, file: !1, line: 193, type: !7)
!78 = !DILocalVariable(name: "deps_ok", scope: !67, file: !1, line: 194, type: !7)
!79 = !DILocalVariable(name: "missing_dep", scope: !67, file: !1, line: 195, type: !7)
!80 = !DILocalVariable(name: "req", scope: !67, file: !1, line: 197, type: !7)
!81 = !DILocalVariable(name: "found_enabled", scope: !67, file: !1, line: 198, type: !7)
!82 = !DILocalVariable(name: "si", scope: !67, file: !1, line: 199, type: !7)
!83 = !DILocalVariable(name: "new_results", scope: !67, file: !1, line: 212, type: !7)
!84 = !DILocalVariable(name: "ni", scope: !67, file: !1, line: 213, type: !7)
!85 = !DILocalVariable(name: "ri2", scope: !67, file: !1, line: 228, type: !7)
!86 = !DILocalVariable(name: "r", scope: !67, file: !1, line: 230, type: !7)
!87 = !DILocalVariable(name: "new_results2", scope: !67, file: !1, line: 232, type: !7)
!88 = !DILocalVariable(name: "ni2", scope: !67, file: !1, line: 233, type: !7)
!89 = !DILocalVariable(name: "reason", scope: !67, file: !1, line: 236, type: !7)
!90 = !DILocation(line: 174, column: 5, scope: !67)
!91 = !DILocation(line: 174, scope: !67)
!92 = !DILocation(line: 176, column: 5, scope: !67)
!93 = !DILocation(line: 176, scope: !67)
!94 = !DILocation(line: 177, column: 5, scope: !67)
!95 = !DILocation(line: 177, scope: !67)
!96 = !DILocation(line: 178, column: 5, scope: !67)
!97 = !DILocation(line: 179, column: 9, scope: !67)
!98 = !DILocation(line: 179, scope: !67)
!99 = !DILocation(line: 185, column: 5, scope: !67)
!100 = !DILocation(line: 185, scope: !67)
!101 = !DILocation(line: 186, column: 5, scope: !67)
!102 = !DILocation(line: 182, column: 11, scope: !67)
!103 = !DILocation(line: 187, column: 17, scope: !67)
!104 = !DILocation(line: 188, column: 9, scope: !67)
!105 = !DILocation(line: 188, scope: !67)
!106 = !DILocation(line: 189, column: 9, scope: !67)
!107 = !DILocation(line: 228, column: 5, scope: !67)
!108 = !DILocation(line: 228, scope: !67)
!109 = !DILocation(line: 229, column: 5, scope: !67)
!110 = !DILocation(line: 190, column: 13, scope: !67)
!111 = !DILocation(line: 190, scope: !67)
!112 = !DILocation(line: 191, column: 13, scope: !67)
!113 = !DILocation(line: 191, scope: !67)
!114 = !DILocation(line: 224, column: 16, scope: !67)
!115 = !DILocation(line: 193, column: 17, scope: !67)
!116 = !DILocation(line: 193, scope: !67)
!117 = !DILocation(line: 194, column: 17, scope: !67)
!118 = !DILocation(line: 194, scope: !67)
!119 = !DILocation(line: 195, column: 17, scope: !67)
!120 = !DILocation(line: 195, scope: !67)
!121 = !DILocation(line: 196, column: 17, scope: !67)
!122 = !DILocation(line: 221, column: 29, scope: !67)
!123 = !DILocation(line: 197, column: 21, scope: !67)
!124 = !DILocation(line: 197, scope: !67)
!125 = !DILocation(line: 198, column: 21, scope: !67)
!126 = !DILocation(line: 198, scope: !67)
!127 = !DILocation(line: 199, column: 21, scope: !67)
!128 = !DILocation(line: 199, scope: !67)
!129 = !DILocation(line: 200, column: 21, scope: !67)
!130 = !DILocation(line: 208, column: 24, scope: !67)
!131 = !DILocation(line: 202, column: 28, scope: !67)
!132 = !DILocation(line: 201, column: 100, scope: !67)
!133 = !DILocation(line: 205, column: 33, scope: !67)
!134 = !DILocation(line: 206, column: 37, scope: !67)
!135 = !DILocation(line: 212, column: 21, scope: !67)
!136 = !DILocation(line: 212, scope: !67)
!137 = !DILocation(line: 213, column: 21, scope: !67)
!138 = !DILocation(line: 213, scope: !67)
!139 = !DILocation(line: 214, column: 21, scope: !67)
!140 = !DILocation(line: 220, column: 29, scope: !67)
!141 = !DILocation(line: 218, column: 28, scope: !67)
!142 = !DILocation(line: 230, column: 9, scope: !67)
!143 = !DILocation(line: 230, scope: !67)
!144 = !DILocation(line: 246, column: 5, scope: !67)
!145 = !DILocation(line: 232, column: 13, scope: !67)
!146 = !DILocation(line: 232, scope: !67)
!147 = !DILocation(line: 233, column: 13, scope: !67)
!148 = !DILocation(line: 233, scope: !67)
!149 = !DILocation(line: 234, column: 13, scope: !67)
!150 = !DILocation(line: 242, column: 21, scope: !67)
!151 = !DILocation(line: 244, column: 13, scope: !67)
!152 = !DILocation(line: 236, column: 21, scope: !67)
!153 = !DILocation(line: 236, scope: !67)
!154 = !DILocation(line: 237, column: 43, scope: !67)
!155 = !DILocation(line: 240, column: 21, scope: !67)
!156 = distinct !DISubprogram(name: "validate_features", linkageName: "validate_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162}
!158 = !DILocalVariable(name: "i", scope: !156, file: !1, line: 274, type: !7)
!159 = !DILocalVariable(name: "f", scope: !156, file: !1, line: 276, type: !7)
!160 = !DILocalVariable(name: "ci", scope: !156, file: !1, line: 281, type: !7)
!161 = !DILocalVariable(name: "cname", scope: !156, file: !1, line: 283, type: !7)
!162 = !DILocalVariable(name: "ri", scope: !156, file: !1, line: 289, type: !7)
!163 = !DILocation(line: 274, column: 5, scope: !156)
!164 = !DILocation(line: 274, scope: !156)
!165 = !DILocation(line: 275, column: 5, scope: !156)
!166 = !DILocation(line: 276, column: 9, scope: !156)
!167 = !DILocation(line: 276, scope: !156)
!168 = !DILocation(line: 298, column: 5, scope: !156)
!169 = !DILocation(line: 278, column: 15, scope: !156)
!170 = !DILocation(line: 279, column: 13, scope: !156)
!171 = !DILocation(line: 281, column: 9, scope: !156)
!172 = !DILocation(line: 281, scope: !156)
!173 = !DILocation(line: 282, column: 9, scope: !156)
!174 = !DILocation(line: 283, column: 13, scope: !156)
!175 = !DILocation(line: 283, scope: !156)
!176 = !DILocation(line: 289, column: 9, scope: !156)
!177 = !DILocation(line: 289, scope: !156)
!178 = !DILocation(line: 290, column: 9, scope: !156)
!179 = !DILocation(line: 285, column: 17, scope: !156)
!180 = !DILocation(line: 287, column: 16, scope: !156)
!181 = !DILocation(line: 296, column: 11, scope: !156)
!182 = !DILocation(line: 292, column: 17, scope: !156)
!183 = !DILocation(line: 294, column: 16, scope: !156)
!184 = distinct !DISubprogram(name: "parse_config_line", linkageName: "parse_config_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187, !188, !189, !190, !191}
!186 = !DILocalVariable(name: "trimmed", scope: !184, file: !1, line: 322, type: !7)
!187 = !DILocalVariable(name: "end", scope: !184, file: !1, line: 326, type: !7)
!188 = !DILocalVariable(name: "eq_pos", scope: !184, file: !1, line: 333, type: !7)
!189 = !DILocalVariable(name: "si", scope: !184, file: !1, line: 334, type: !7)
!190 = !DILocalVariable(name: "raw_key", scope: !184, file: !1, line: 343, type: !7)
!191 = !DILocalVariable(name: "raw_val", scope: !184, file: !1, line: 344, type: !7)
!192 = !DILocation(line: 322, column: 5, scope: !184)
!193 = !DILocation(line: 322, scope: !184)
!194 = !DILocation(line: 323, column: 29, scope: !184)
!195 = !DILocation(line: 324, column: 27, scope: !184)
!196 = !DILocation(line: 326, column: 9, scope: !184)
!197 = !DILocation(line: 326, scope: !184)
!198 = !DILocation(line: 327, column: 9, scope: !184)
!199 = !DILocation(line: 331, column: 9, scope: !184)
!200 = !DILocation(line: 333, column: 5, scope: !184)
!201 = !DILocation(line: 333, scope: !184)
!202 = !DILocation(line: 334, column: 5, scope: !184)
!203 = !DILocation(line: 334, scope: !184)
!204 = !DILocation(line: 335, column: 5, scope: !184)
!205 = !DILocation(line: 328, column: 37, scope: !184)
!206 = !DILocation(line: 329, column: 17, scope: !184)
!207 = !DILocation(line: 340, column: 12, scope: !184)
!208 = !DILocation(line: 337, column: 20, scope: !184)
!209 = !DILocation(line: 338, column: 13, scope: !184)
!210 = !DILocation(line: 342, column: 21, scope: !184)
!211 = !DILocation(line: 343, column: 5, scope: !184)
!212 = !DILocation(line: 343, scope: !184)
!213 = !DILocation(line: 344, column: 5, scope: !184)
!214 = !DILocation(line: 344, scope: !184)
!215 = !DILocation(line: 345, column: 45, scope: !184)
!216 = !DILocation(line: 346, column: 5, scope: !184)
!217 = distinct !DISubprogram(name: "parse_config_file", linkageName: "parse_config_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221, !222, !223, !224, !225}
!219 = !DILocalVariable(name: "entries", scope: !217, file: !1, line: 350, type: !7)
!220 = !DILocalVariable(name: "current_section", scope: !217, file: !1, line: 351, type: !7)
!221 = !DILocalVariable(name: "line_start", scope: !217, file: !1, line: 352, type: !7)
!222 = !DILocalVariable(name: "pos", scope: !217, file: !1, line: 353, type: !7)
!223 = !DILocalVariable(name: "is_nl", scope: !217, file: !1, line: 355, type: !7)
!224 = !DILocalVariable(name: "line", scope: !217, file: !1, line: 362, type: !7)
!225 = !DILocalVariable(name: "entry", scope: !217, file: !1, line: 363, type: !7)
!226 = !DILocation(line: 350, column: 5, scope: !217)
!227 = !DILocation(line: 350, scope: !217)
!228 = !DILocation(line: 351, column: 5, scope: !217)
!229 = !DILocation(line: 351, scope: !217)
!230 = !DILocation(line: 352, column: 5, scope: !217)
!231 = !DILocation(line: 352, scope: !217)
!232 = !DILocation(line: 353, column: 5, scope: !217)
!233 = !DILocation(line: 353, scope: !217)
!234 = !DILocation(line: 354, column: 5, scope: !217)
!235 = !DILocation(line: 355, column: 9, scope: !217)
!236 = !DILocation(line: 355, scope: !217)
!237 = !DILocation(line: 376, column: 5, scope: !217)
!238 = !DILocation(line: 356, column: 41, scope: !217)
!239 = !DILocation(line: 358, column: 43, scope: !217)
!240 = !DILocation(line: 372, column: 24, scope: !217)
!241 = !DILocation(line: 374, column: 13, scope: !217)
!242 = !DILocation(line: 362, column: 17, scope: !217)
!243 = !DILocation(line: 362, scope: !217)
!244 = !DILocation(line: 363, column: 17, scope: !217)
!245 = !DILocation(line: 363, scope: !217)
!246 = !DILocation(line: 365, column: 37, scope: !217)
!247 = distinct !DISubprogram(name: "parse_i64_simple", linkageName: "parse_i64_simple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252}
!249 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 399, type: !7)
!250 = !DILocalVariable(name: "neg", scope: !247, file: !1, line: 400, type: !7)
!251 = !DILocalVariable(name: "i", scope: !247, file: !1, line: 401, type: !7)
!252 = !DILocalVariable(name: "ch", scope: !247, file: !1, line: 409, type: !7)
!253 = !DILocation(line: 399, column: 5, scope: !247)
!254 = !DILocation(line: 399, scope: !247)
!255 = !DILocation(line: 400, column: 5, scope: !247)
!256 = !DILocation(line: 400, scope: !247)
!257 = !DILocation(line: 401, column: 5, scope: !247)
!258 = !DILocation(line: 401, scope: !247)
!259 = !DILocation(line: 405, column: 15, scope: !247)
!260 = !DILocation(line: 408, column: 5, scope: !247)
!261 = !DILocation(line: 404, column: 17, scope: !247)
!262 = !DILocation(line: 409, column: 9, scope: !247)
!263 = !DILocation(line: 409, scope: !247)
!264 = !DILocation(line: 413, column: 11, scope: !247)
!265 = !DILocation(line: 411, column: 34, scope: !247)
!266 = !DILocation(line: 415, column: 14, scope: !247)
!267 = !DILocation(line: 416, column: 5, scope: !247)
!268 = distinct !DISubprogram(name: "is_truthy", linkageName: "is_truthy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = !DILocation(line: 420, column: 22, scope: !268)
!270 = !DILocation(line: 421, column: 19, scope: !268)
!271 = !DILocation(line: 422, column: 21, scope: !268)
!272 = !DILocation(line: 423, column: 20, scope: !268)
!273 = !DILocation(line: 424, column: 5, scope: !268)
!274 = distinct !DISubprogram(name: "apply_config_entries", linkageName: "apply_config_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276, !277, !278}
!276 = !DILocalVariable(name: "i", scope: !274, file: !1, line: 428, type: !7)
!277 = !DILocalVariable(name: "e", scope: !274, file: !1, line: 430, type: !7)
!278 = !DILocalVariable(name: "found", scope: !274, file: !1, line: 445, type: !7)
!279 = !DILocation(line: 428, column: 5, scope: !274)
!280 = !DILocation(line: 428, scope: !274)
!281 = !DILocation(line: 429, column: 5, scope: !274)
!282 = !DILocation(line: 430, column: 9, scope: !274)
!283 = !DILocation(line: 430, scope: !274)
!284 = !DILocation(line: 452, column: 5, scope: !274)
!285 = !DILocation(line: 435, column: 57, scope: !274)
!286 = !DILocation(line: 432, column: 56, scope: !274)
!287 = !DILocation(line: 433, column: 58, scope: !274)
!288 = !DILocation(line: 434, column: 44, scope: !274)
!289 = !DILocation(line: 442, column: 57, scope: !274)
!290 = !DILocation(line: 438, column: 53, scope: !274)
!291 = !DILocation(line: 439, column: 49, scope: !274)
!292 = !DILocation(line: 440, column: 51, scope: !274)
!293 = !DILocation(line: 441, column: 51, scope: !274)
!294 = !DILocation(line: 445, column: 13, scope: !274)
!295 = !DILocation(line: 445, scope: !274)
!296 = !DILocation(line: 450, column: 11, scope: !274)
!297 = distinct !DISubprogram(name: "set_target", linkageName: "set_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!298 = !DILocation(line: 472, column: 24, scope: !297)
!299 = !DILocation(line: 473, column: 22, scope: !297)
!300 = distinct !DISubprogram(name: "matches_target", linkageName: "matches_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 477, column: 37, scope: !300)
!302 = !DILocation(line: 478, column: 33, scope: !300)
!303 = !DILocation(line: 479, column: 5, scope: !300)
!304 = distinct !DISubprogram(name: "format_config", linkageName: "format_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307, !308}
!306 = !DILocalVariable(name: "out", scope: !304, file: !1, line: 496, type: !7)
!307 = !DILocalVariable(name: "i", scope: !304, file: !1, line: 509, type: !7)
!308 = !DILocalVariable(name: "f", scope: !304, file: !1, line: 511, type: !7)
!309 = !DILocation(line: 496, column: 5, scope: !304)
!310 = !DILocation(line: 496, scope: !304)
!311 = !DILocation(line: 497, column: 9, scope: !304)
!312 = !DILocation(line: 498, column: 9, scope: !304)
!313 = !DILocation(line: 499, column: 32, scope: !304)
!314 = !DILocation(line: 499, column: 74, scope: !304)
!315 = !DILocation(line: 500, column: 25, scope: !304)
!316 = !DILocation(line: 500, column: 60, scope: !304)
!317 = !DILocation(line: 501, column: 9, scope: !304)
!318 = !DILocation(line: 502, column: 9, scope: !304)
!319 = !DILocation(line: 503, column: 9, scope: !304)
!320 = !DILocation(line: 504, column: 9, scope: !304)
!321 = !DILocation(line: 505, column: 9, scope: !304)
!322 = !DILocation(line: 506, column: 9, scope: !304)
!323 = !DILocation(line: 508, column: 13, scope: !304)
!324 = !DILocation(line: 509, column: 9, scope: !304)
!325 = !DILocation(line: 509, scope: !304)
!326 = !DILocation(line: 510, column: 9, scope: !304)
!327 = !DILocation(line: 513, column: 15, scope: !304)
!328 = !DILocation(line: 516, column: 5, scope: !304)
!329 = !DILocation(line: 511, column: 13, scope: !304)
!330 = !DILocation(line: 511, scope: !304)
!331 = !DILocation(line: 512, column: 32, scope: !304)
!332 = !DILocation(line: 512, column: 72, scope: !304)
!333 = distinct !DISubprogram(name: "format_feature_summary", linkageName: "format_feature_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !334)
!334 = !{!335, !336, !337, !338, !339}
!335 = !DILocalVariable(name: "en", scope: !333, file: !1, line: 521, type: !7)
!336 = !DILocalVariable(name: "dis", scope: !333, file: !1, line: 522, type: !7)
!337 = !DILocalVariable(name: "i", scope: !333, file: !1, line: 523, type: !7)
!338 = !DILocalVariable(name: "out", scope: !333, file: !1, line: 528, type: !7)
!339 = !DILocalVariable(name: "f", scope: !333, file: !1, line: 531, type: !7)
!340 = !DILocation(line: 520, column: 37, scope: !333)
!341 = !DILocation(line: 521, column: 5, scope: !333)
!342 = !DILocation(line: 521, scope: !333)
!343 = !DILocation(line: 522, column: 5, scope: !333)
!344 = !DILocation(line: 522, scope: !333)
!345 = !DILocation(line: 523, column: 5, scope: !333)
!346 = !DILocation(line: 523, scope: !333)
!347 = !DILocation(line: 524, column: 5, scope: !333)
!348 = !DILocation(line: 528, column: 5, scope: !333)
!349 = !DILocation(line: 528, scope: !333)
!350 = !DILocation(line: 529, column: 7, scope: !333)
!351 = !DILocation(line: 530, column: 5, scope: !333)
!352 = !DILocation(line: 525, column: 48, scope: !333)
!353 = !DILocation(line: 525, column: 70, scope: !333)
!354 = !DILocation(line: 526, column: 11, scope: !333)
!355 = !DILocation(line: 531, column: 9, scope: !333)
!356 = !DILocation(line: 531, scope: !333)
!357 = !DILocation(line: 535, column: 5, scope: !333)
!358 = !DILocation(line: 532, column: 28, scope: !333)
!359 = !DILocation(line: 532, column: 82, scope: !333)
!360 = !DILocation(line: 533, column: 11, scope: !333)

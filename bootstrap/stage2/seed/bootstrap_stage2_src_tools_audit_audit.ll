; ModuleID = 'bootstrap/stage2/src/tools/audit/audit.vl'
source_filename = "bootstrap/stage2/src/tools/audit/audit.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"info\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.17 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"not unsafe(\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"trust(internal)\00" }>
@.vstr.21 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"trust(syscall)\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"trust(ffi)\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unsafe(\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"missing-reason\00" }>
@.vstr.28 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"trust block at level \00" }>
@.vstr.29 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" has no reason\00" }>
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"ffi-no-wrapper\00" }>
@.vstr.31 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"FFI trust block not in a named wrapper function\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" trust(\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c") - \00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" trust(\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.38 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_trust_level must be >= 0\00" }>
@.vstr.39 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_trust_level must be <= 3\00" }>
@.vstr.40 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"output_format must be 0 or 1\00" }>
@.vstr.41 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"output_format must be 0 or 1\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"=== Vela Security Audit Report ===\0A\00" }>
@.vstr.44 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Files scanned: \00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.46 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"Total trust blocks: \00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  internal (level 1): \00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.50 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  syscall  (level 2): \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.52 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  ffi      (level 3): \00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.54 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Missing reasons: \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"  reason: \00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.63 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  at \00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.71 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"total_unsafe_blocks\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.75 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"files_scanned\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.77 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.79 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"missing_reason_count\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.81 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.83 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level1_count\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.87 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level2_count\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.91 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level3_count\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.93 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"blocks\00" }>
@.vstr.96 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c": [\0A\00" }>
@.vstr.97 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.99 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.100 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.102 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.103 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.104 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.106 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.107 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.108 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.109 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"level\00" }>
@.vstr.110 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.111 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.112 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.113 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"reason\00" }>
@.vstr.114 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.115 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.116 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.118 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  ],\0A\00" }>
@.vstr.119 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.120 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"findings\00" }>
@.vstr.121 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c": [\0A\00" }>
@.vstr.122 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.124 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.125 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.126 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.127 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.128 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.129 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.130 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"category\00" }>
@.vstr.131 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.132 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.133 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.134 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.135 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.136 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.137 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.138 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.139 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.140 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.141 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.142 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.143 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.144 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.145 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.146 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.147 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  ]\0A\00" }>

declare i64 @println(i64)

define internal i64 @contains_substr(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !10
  %call = call i64 @len(i64 %needle1)
  %haystack2 = load i64, ptr %haystack, align 8, !tbaa !10
  %call3 = call i64 @len(i64 %haystack2)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15, !tbaa !10
    #dbg_declare(ptr %i, !6, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge33, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !17, !tbaa !10
  %haystack5 = load i64, ptr %haystack, align 8, !dbg !17, !tbaa !10
  %call6 = call i64 @len(i64 %haystack5), !dbg !17
  %needle7 = load i64, ptr %needle, align 8, !dbg !17, !tbaa !10
  %call8 = call i64 @len(i64 %needle7), !dbg !17
  %sub = sub i64 %call6, %call8, !dbg !17
  %le = icmp sle i64 %i4, %sub, !dbg !17
  %le.i64 = zext i1 %le to i64, !dbg !17
  %cond9 = trunc i64 %le.i64 to i1, !dbg !17
  br i1 %cond9, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %match_found = alloca i64, align 8, !dbg !18
  store i64 1, ptr %match_found, align 8, !dbg !18, !tbaa !10
    #dbg_declare(ptr %match_found, !8, !DIExpression(), !19)
  %j = alloca i64, align 8, !dbg !20
  store i64 0, ptr %j, align 8, !dbg !20, !tbaa !10
    #dbg_declare(ptr %j, !9, !DIExpression(), !21)
  br label %while.cond10, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !23

while.cond10:                                     ; preds = %merge26, %while.body
  %j13 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %needle14 = load i64, ptr %needle, align 8, !dbg !22, !tbaa !10
  %call15 = call i64 @len(i64 %needle14), !dbg !22
  %lt = icmp slt i64 %j13, %call15, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond16, label %while.body11, label %while.end12, !dbg !22

while.body11:                                     ; preds = %while.cond10
  %haystack17 = load i64, ptr %haystack, align 8, !dbg !22, !tbaa !10
  %i18 = load i64, ptr %i, align 8, !dbg !22, !tbaa !10
  %j19 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %add = add i64 %i18, %j19, !dbg !22
  %chr = call i64 @byte_at(i64 %haystack17, i64 %add), !dbg !22
  %needle20 = load i64, ptr %needle, align 8, !dbg !22, !tbaa !10
  %j21 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %chr22 = call i64 @byte_at(i64 %needle20, i64 %j21), !dbg !22
  %ne = icmp ne i64 %chr, %chr22, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond23, label %then24, label %else25, !dbg !22

while.end12:                                      ; preds = %while.cond10
  %match_found29 = load i64, ptr %match_found, align 8, !dbg !24, !tbaa !10
  %cond30 = trunc i64 %match_found29 to i1, !dbg !24
  br i1 %cond30, label %then31, label %else32, !dbg !24

then24:                                           ; preds = %while.body11
  store i64 0, ptr %match_found, align 8, !dbg !25, !tbaa !10
  br label %merge26, !dbg !25

else25:                                           ; preds = %while.body11
  br label %merge26, !dbg !25

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 0, %then24 ], [ 0, %else25 ], !dbg !25
  %j27 = load i64, ptr %j, align 8, !dbg !24, !tbaa !10
  %add28 = add i64 %j27, 1, !dbg !24
  store i64 %add28, ptr %j, align 8, !dbg !24, !tbaa !10
  br label %while.cond10, !dbg !24

then31:                                           ; preds = %while.end12
  ret i64 1, !dbg !26

else32:                                           ; preds = %while.end12
  br label %merge33, !dbg !26

merge33:                                          ; preds = %else32
  %i34 = load i64, ptr %i, align 8, !dbg !27, !tbaa !10
  %add35 = add i64 %i34, 1, !dbg !27
  store i64 %add35, ptr %i, align 8, !dbg !27, !tbaa !10
  br label %while.cond, !dbg !27
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @audit_escape_json(i64 %0) !dbg !28 {
entry:
  %s = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %s, align 8, !dbg !23
  %out = alloca i64, align 8, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !33, !tbaa !10
    #dbg_declare(ptr %out, !30, !DIExpression(), !34)
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35, !tbaa !10
    #dbg_declare(ptr %i, !31, !DIExpression(), !36)
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !37, !tbaa !10
  %s2 = load i64, ptr %s, align 8, !dbg !37, !tbaa !10
  %call = call i64 @len(i64 %s2), !dbg !37
  %lt = icmp slt i64 %i1, %call, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !38, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !38, !tbaa !10
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !38
  %b = alloca i64, align 8, !dbg !38
  store i64 %chr, ptr %b, align 8, !dbg !38
    #dbg_declare(ptr %b, !32, !DIExpression(), !39)
  %eq = icmp eq i64 %chr, 92, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond5, label %then, label %else, !dbg !38

while.end:                                        ; preds = %while.cond
  %out57 = load i64, ptr %out, align 8, !dbg !40, !tbaa !10
  ret i64 %out57, !dbg !40

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !41, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !41
  store i64 %concat, ptr %out, align 8, !dbg !41, !tbaa !10
  br label %merge, !dbg !41

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !41
  %eq.i648 = zext i1 %eq7 to i64, !dbg !41
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !41
  br i1 %cond9, label %then10, label %else11, !dbg !41

merge:                                            ; preds = %merge12, %then
  %ifval54 = phi i64 [ %concat, %then ], [ %ifval53, %merge12 ], !dbg !42
  %i55 = load i64, ptr %i, align 8, !dbg !43, !tbaa !10
  %add56 = add i64 %i55, 1, !dbg !43
  store i64 %add56, ptr %i, align 8, !dbg !43, !tbaa !10
  br label %while.cond, !dbg !43

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !44, !tbaa !10
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !44
  store i64 %concat14, ptr %out, align 8, !dbg !44, !tbaa !10
  br label %merge12, !dbg !44

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 13, !dbg !44
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !44
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

merge12:                                          ; preds = %merge20, %then10
  %ifval53 = phi i64 [ %concat14, %then10 ], [ %ifval52, %merge20 ], !dbg !42
  br label %merge, !dbg !42

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !45, !tbaa !10
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !45
  store i64 %concat22, ptr %out, align 8, !dbg !45, !tbaa !10
  br label %merge20, !dbg !45

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 9, !dbg !45
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !45
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !45
  br i1 %cond25, label %then26, label %else27, !dbg !45

merge20:                                          ; preds = %merge28, %then18
  %ifval52 = phi i64 [ %concat22, %then18 ], [ %ifval51, %merge28 ], !dbg !42
  br label %merge12, !dbg !42

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !46, !tbaa !10
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !46
  store i64 %concat30, ptr %out, align 8, !dbg !46, !tbaa !10
  br label %merge28, !dbg !46

else27:                                           ; preds = %else19
  %eq31 = icmp eq i64 %chr, 34, !dbg !46
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !46
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !46
  br i1 %cond33, label %then34, label %else35, !dbg !46

merge28:                                          ; preds = %merge36, %then26
  %ifval51 = phi i64 [ %concat30, %then26 ], [ %ifval, %merge36 ], !dbg !42
  br label %merge20, !dbg !42

then34:                                           ; preds = %else27
  %out37 = load i64, ptr %out, align 8, !dbg !47, !tbaa !10
  %concat38 = call i64 @__vela_string_concat(i64 %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !47
  %s39 = load i64, ptr %s, align 8, !dbg !47, !tbaa !10
  %i40 = load i64, ptr %i, align 8, !dbg !47, !tbaa !10
  %i41 = load i64, ptr %i, align 8, !dbg !47, !tbaa !10
  %add = add i64 %i41, 1, !dbg !47
  %call42 = call i64 @slice(i64 %s39, i64 %i40, i64 %add), !dbg !47
  %concat43 = call i64 @__vela_string_concat(i64 %concat38, i64 %call42), !dbg !47
  store i64 %concat43, ptr %out, align 8, !dbg !47, !tbaa !10
  br label %merge36, !dbg !47

else35:                                           ; preds = %else27
  %out44 = load i64, ptr %out, align 8, !dbg !42, !tbaa !10
  %s45 = load i64, ptr %s, align 8, !dbg !42, !tbaa !10
  %i46 = load i64, ptr %i, align 8, !dbg !42, !tbaa !10
  %i47 = load i64, ptr %i, align 8, !dbg !42, !tbaa !10
  %add48 = add i64 %i47, 1, !dbg !42
  %call49 = call i64 @slice(i64 %s45, i64 %i46, i64 %add48), !dbg !42
  %concat50 = call i64 @__vela_string_concat(i64 %out44, i64 %call49), !dbg !42
  store i64 %concat50, ptr %out, align 8, !dbg !42, !tbaa !10
  br label %merge36, !dbg !42

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat43, %then34 ], [ %concat50, %else35 ], !dbg !42
  br label %merge28, !dbg !42
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @AuditConfig.__field_get_include_reasons(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %include_reasons = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %include_reasons, !dbg !40
}

define i64 @AuditConfig.__field_set_include_reasons(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditConfig.__field_get_include_stats(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %include_stats = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %include_stats, !dbg !40
}

define i64 @AuditConfig.__field_set_include_stats(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditConfig.__field_get_min_trust_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %min_trust_level = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %min_trust_level, !dbg !40
}

define i64 @AuditConfig.__field_set_min_trust_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditConfig.__field_get_output_format(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %output_format, !dbg !40
}

define i64 @AuditConfig.__field_set_output_format(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @TrustBlock.__field_get_file_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %file_path, !dbg !40
}

define i64 @TrustBlock.__field_set_file_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @TrustBlock.__field_get_line_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %line_num, !dbg !40
}

define i64 @TrustBlock.__field_set_line_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @TrustBlock.__field_get_trust_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %trust_level = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %trust_level, !dbg !40
}

define i64 @TrustBlock.__field_set_trust_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @TrustBlock.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %reason = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %reason, !dbg !40
}

define i64 @TrustBlock.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @TrustBlock.__field_get_function_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %function_name = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %function_name, !dbg !40
}

define i64 @TrustBlock.__field_set_function_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditFinding.__field_get_severity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %severity = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %severity, !dbg !40
}

define i64 @AuditFinding.__field_set_severity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditFinding.__field_get_category(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %category = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %category, !dbg !40
}

define i64 @AuditFinding.__field_set_category(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditFinding.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %message = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %message, !dbg !40
}

define i64 @AuditFinding.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditFinding.__field_get_file_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %file_path, !dbg !40
}

define i64 @AuditFinding.__field_set_file_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditFinding.__field_get_line_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %line_num, !dbg !40
}

define i64 @AuditFinding.__field_set_line_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %blocks = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %blocks, !dbg !40
}

define i64 @AuditReport.__field_set_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_findings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %findings = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %findings, !dbg !40
}

define i64 @AuditReport.__field_set_findings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_total_unsafe_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %total_unsafe_blocks = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %total_unsafe_blocks, !dbg !40
}

define i64 @AuditReport.__field_set_total_unsafe_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_level1_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %level1_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %level1_count, !dbg !40
}

define i64 @AuditReport.__field_set_level1_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_level2_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %level2_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %level2_count, !dbg !40
}

define i64 @AuditReport.__field_set_level2_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_level3_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  %level3_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %level3_count, !dbg !40
}

define i64 @AuditReport.__field_set_level3_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_files_scanned(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !40
  %files_scanned = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %files_scanned, !dbg !40
}

define i64 @AuditReport.__field_set_files_scanned(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @AuditReport.__field_get_missing_reason_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !40
  %missing_reason_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %missing_reason_count, !dbg !40
}

define i64 @AuditReport.__field_set_missing_reason_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @create_audit_config() !dbg !48 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 1, ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 1, ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field3, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

declare noalias ptr @malloc(i32)

define i64 @create_audit_report() !dbg !50 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %call = call i64 @List.new(), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %call, ptr %field, align 8, !dbg !51
  %call1 = call i64 @List.new(), !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %call1, ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 0, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field4, align 8, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 0, ptr %field5, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field6, align 8, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !51
  store i64 0, ptr %field7, align 8, !dbg !51
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !51
  store i64 0, ptr %field8, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

declare i64 @List.new()

define i64 @audit_trust_name(i64 %0) !dbg !52 {
entry:
  %level = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %level, align 8, !dbg !51
  %level1 = load i64, ptr %level, align 8, !dbg !51, !tbaa !10
  %eq = icmp eq i64 %level1, 1, !dbg !51
  %eq.i64 = zext i1 %eq to i64, !dbg !51
  %cond = trunc i64 %eq.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !53, !tbaa !10
  %eq3 = icmp eq i64 %level2, 2, !dbg !53
  %eq.i644 = zext i1 %eq3 to i64, !dbg !53
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !53
  br i1 %cond5, label %then6, label %else7, !dbg !53

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !54

else7:                                            ; preds = %merge
  br label %merge8, !dbg !54

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !54, !tbaa !10
  %eq10 = icmp eq i64 %level9, 3, !dbg !54
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !54
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !54
  br i1 %cond12, label %then13, label %else14, !dbg !54

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !55

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !55

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !56
}

define i64 @audit_trust_from_name(i64 %0) !dbg !57 {
entry:
  %name = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %name, align 8, !dbg !56
  %name1 = load i64, ptr %name, align 8, !dbg !56, !tbaa !10
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !56
  %cond = trunc i64 %streq to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 1, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !58, !tbaa !10
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !58
  %cond4 = trunc i64 %streq3 to i1, !dbg !58
  br i1 %cond4, label %then5, label %else6, !dbg !58

then5:                                            ; preds = %merge
  ret i64 2, !dbg !59

else6:                                            ; preds = %merge
  br label %merge7, !dbg !59

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !59, !tbaa !10
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !59
  %cond10 = trunc i64 %streq9 to i1, !dbg !59
  br i1 %cond10, label %then11, label %else12, !dbg !59

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !60

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !60

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !61
}

declare i64 @str_eq(i64, i64)

define i64 @severity_name(i64 %0) !dbg !62 {
entry:
  %sev = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %sev, align 8, !dbg !61
  %sev1 = load i64, ptr %sev, align 8, !dbg !61, !tbaa !10
  %eq = icmp eq i64 %sev1, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %sev2 = load i64, ptr %sev, align 8, !dbg !63, !tbaa !10
  %eq3 = icmp eq i64 %sev2, 1, !dbg !63
  %eq.i644 = zext i1 %eq3 to i64, !dbg !63
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !63
  br i1 %cond5, label %then6, label %else7, !dbg !63

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !64

else7:                                            ; preds = %merge
  br label %merge8, !dbg !64

merge8:                                           ; preds = %else7
  %sev9 = load i64, ptr %sev, align 8, !dbg !64, !tbaa !10
  %eq10 = icmp eq i64 %sev9, 2, !dbg !64
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !64
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !64
  br i1 %cond12, label %then13, label %else14, !dbg !64

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !65

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !65

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !66
}

define i64 @extract_reason(i64 %0) !dbg !67 {
entry:
  %line = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %line, align 8, !dbg !66
  %line1 = load i64, ptr %line, align 8, !dbg !66, !tbaa !10
  %call = call i64 @contains_substr(i64 %line1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !66
  %cond = trunc i64 %call to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %first_quote = alloca i64, align 8, !dbg !73
  store i64 0, ptr %first_quote, align 8, !dbg !73, !tbaa !10
    #dbg_declare(ptr %first_quote, !69, !DIExpression(), !74)
  %found_quote = alloca i64, align 8, !dbg !75
  store i64 0, ptr %found_quote, align 8, !dbg !75, !tbaa !10
    #dbg_declare(ptr %found_quote, !70, !DIExpression(), !76)
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77, !tbaa !10
    #dbg_declare(ptr %i, !71, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !79, !tbaa !10
  %line3 = load i64, ptr %line, align 8, !dbg !79, !tbaa !10
  %call4 = call i64 @len(i64 %line3), !dbg !79
  %lt = icmp slt i64 %i2, %call4, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond5, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %line6 = load i64, ptr %line, align 8, !dbg !79, !tbaa !10
  %i7 = load i64, ptr %i, align 8, !dbg !79, !tbaa !10
  %chr = call i64 @byte_at(i64 %line6, i64 %i7), !dbg !79
  %eq = icmp eq i64 %chr, 34, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond8, label %then9, label %else10, !dbg !79

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !80

then9:                                            ; preds = %while.body
  %found_quote12 = load i64, ptr %found_quote, align 8, !dbg !79, !tbaa !10
  %not.cmp = icmp eq i64 %found_quote12, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond13 = trunc i64 %not to i1, !dbg !79
  br i1 %cond13, label %then14, label %else15, !dbg !79

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !81

merge11:                                          ; preds = %else10, %merge16
  %ifval = phi i64 [ 1, %merge16 ], [ 0, %else10 ], !dbg !81
  %i22 = load i64, ptr %i, align 8, !dbg !82, !tbaa !10
  %add23 = add i64 %i22, 1, !dbg !82
  store i64 %add23, ptr %i, align 8, !dbg !82, !tbaa !10
  br label %while.cond, !dbg !82

then14:                                           ; preds = %then9
  %i17 = load i64, ptr %i, align 8, !dbg !83, !tbaa !10
  %add = add i64 %i17, 1, !dbg !83
  store i64 %add, ptr %first_quote, align 8, !dbg !83, !tbaa !10
  store i64 1, ptr %found_quote, align 8, !dbg !84, !tbaa !10
  br label %merge16, !dbg !84

else15:                                           ; preds = %then9
  %line18 = load i64, ptr %line, align 8, !dbg !81, !tbaa !10
  %first_quote19 = load i64, ptr %first_quote, align 8, !dbg !81, !tbaa !10
  %i20 = load i64, ptr %i, align 8, !dbg !81, !tbaa !10
  %call21 = call i64 @slice(i64 %line18, i64 %first_quote19, i64 %i20), !dbg !81
  ret i64 %call21, !dbg !81

merge16:                                          ; preds = %then14
  br label %merge11, !dbg !81
}

define i64 @parse_trust_annotation(i64 %0) !dbg !85 {
entry:
  %line = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %line, align 8, !dbg !80
  %level = alloca i64, align 8, !dbg !89
  store i64 0, ptr %level, align 8, !dbg !89, !tbaa !10
    #dbg_declare(ptr %level, !87, !DIExpression(), !90)
  %line1 = load i64, ptr %line, align 8, !dbg !89, !tbaa !10
  %call = call i64 @contains_substr(i64 %line1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !89
  %cond = trunc i64 %call to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  store i64 1, ptr %level, align 8, !dbg !91, !tbaa !10
  br label %merge, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !91
  %line2 = load i64, ptr %line, align 8, !dbg !91, !tbaa !10
  %call3 = call i64 @contains_substr(i64 %line2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !91
  %cond4 = trunc i64 %call3 to i1, !dbg !91
  br i1 %cond4, label %then5, label %else6, !dbg !91

then5:                                            ; preds = %merge
  store i64 2, ptr %level, align 8, !dbg !92, !tbaa !10
  br label %merge7, !dbg !92

else6:                                            ; preds = %merge
  br label %merge7, !dbg !92

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ 2, %then5 ], [ 0, %else6 ], !dbg !92
  %line9 = load i64, ptr %line, align 8, !dbg !92, !tbaa !10
  %call10 = call i64 @contains_substr(i64 %line9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !92
  %cond11 = trunc i64 %call10 to i1, !dbg !92
  br i1 %cond11, label %then12, label %else13, !dbg !92

then12:                                           ; preds = %merge7
  store i64 3, ptr %level, align 8, !dbg !93, !tbaa !10
  br label %merge14, !dbg !93

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !93

merge14:                                          ; preds = %else13, %then12
  %ifval15 = phi i64 [ 3, %then12 ], [ 0, %else13 ], !dbg !93
  %reason = alloca i64, align 8, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !94, !tbaa !10
    #dbg_declare(ptr %reason, !88, !DIExpression(), !95)
  %line16 = load i64, ptr %line, align 8, !dbg !94, !tbaa !10
  %call17 = call i64 @contains_substr(i64 %line16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !94
  %cond18 = trunc i64 %call17 to i1, !dbg !94
  br i1 %cond18, label %then19, label %else20, !dbg !94

then19:                                           ; preds = %merge14
  %line22 = load i64, ptr %line, align 8, !dbg !96, !tbaa !10
  %call23 = call i64 @extract_reason(i64 %line22), !dbg !96
  store i64 %call23, ptr %reason, align 8, !dbg !96, !tbaa !10
  br label %merge21, !dbg !96

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !96

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !96
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !97
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 0, ptr %field25, align 8, !dbg !97
  %level26 = load i64, ptr %level, align 8, !dbg !97, !tbaa !10
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 %level26, ptr %field27, align 8, !dbg !97
  %reason28 = load i64, ptr %reason, align 8, !dbg !97, !tbaa !10
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !97
  store i64 %reason28, ptr %field29, align 8, !dbg !97
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  ret i64 %struct.i64, !dbg !97
}

define i64 @scan_line_for_trust(i64 %0, i64 %1, i64 %2) !dbg !98 {
entry:
  %line = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %line, align 8, !dbg !97
  %file_path = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %file_path, align 8, !dbg !97
  %line_num = alloca i64, align 8, !dbg !97
  store i64 %2, ptr %line_num, align 8, !dbg !97
  %parsed = alloca i64, align 8, !dbg !101
  %line1 = load i64, ptr %line, align 8, !dbg !101, !tbaa !10
  %call = call i64 @parse_trust_annotation(i64 %line1), !dbg !101
  store i64 %call, ptr %parsed, align 8, !dbg !101, !tbaa !10
    #dbg_declare(ptr %parsed, !100, !DIExpression(), !102)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %file_path2 = load i64, ptr %file_path, align 8, !dbg !103, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 %file_path2, ptr %field, align 8, !dbg !103
  %line_num3 = load i64, ptr %line_num, align 8, !dbg !103, !tbaa !10
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 %line_num3, ptr %field4, align 8, !dbg !103
  %parsed5 = load i64, ptr %parsed, align 8, !dbg !103, !tbaa !10
  %s.ptr = inttoptr i64 %parsed5 to ptr, !dbg !103
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !103
  %trust_level = load i64, ptr %field6, align 8, !dbg !103
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %trust_level, ptr %field7, align 8, !dbg !103
  %parsed8 = load i64, ptr %parsed, align 8, !dbg !103, !tbaa !10
  %s.ptr9 = inttoptr i64 %parsed8 to ptr, !dbg !103
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !103
  %reason = load i64, ptr %field10, align 8, !dbg !103
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 %reason, ptr %field11, align 8, !dbg !103
  %parsed12 = load i64, ptr %parsed, align 8, !dbg !103, !tbaa !10
  %s.ptr13 = inttoptr i64 %parsed12 to ptr, !dbg !103
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !103
  %function_name = load i64, ptr %field14, align 8, !dbg !103
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 %function_name, ptr %field15, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  ret i64 %struct.i64, !dbg !103
}

define i64 @audit_add_block(i64 %0, i64 %1) !dbg !104 {
entry:
  %report = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %report, align 8, !dbg !103
  %block = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %block, align 8, !dbg !103
  %report1 = load i64, ptr %report, align 8, !dbg !103, !tbaa !10
  %s.ptr = inttoptr i64 %report1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %blocks = load i64, ptr %field, align 8, !dbg !103
  %block2 = load i64, ptr %block, align 8, !dbg !103, !tbaa !10
  %call = call i64 @List.push(i64 %blocks, i64 %block2), !dbg !103
  %report3 = load i64, ptr %report, align 8, !dbg !105, !tbaa !10
  %s.ptr4 = inttoptr i64 %report3 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !105
  %total_unsafe_blocks = load i64, ptr %field5, align 8, !dbg !105
  %add = add i64 %total_unsafe_blocks, 1, !dbg !105
  %report6 = load i64, ptr %report, align 8, !dbg !105, !tbaa !10
  %s.ptr7 = inttoptr i64 %report6 to ptr, !dbg !105
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !105
  store i64 %add, ptr %field8, align 8, !dbg !105
  %block9 = load i64, ptr %block, align 8, !dbg !105, !tbaa !10
  %s.ptr10 = inttoptr i64 %block9 to ptr, !dbg !105
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !105
  %trust_level = load i64, ptr %field11, align 8, !dbg !105
  %eq = icmp eq i64 %trust_level, 1, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  %report12 = load i64, ptr %report, align 8, !dbg !106, !tbaa !10
  %s.ptr13 = inttoptr i64 %report12 to ptr, !dbg !106
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !106
  %level1_count = load i64, ptr %field14, align 8, !dbg !106
  %add15 = add i64 %level1_count, 1, !dbg !106
  %report16 = load i64, ptr %report, align 8, !dbg !106, !tbaa !10
  %s.ptr17 = inttoptr i64 %report16 to ptr, !dbg !106
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !106
  store i64 %add15, ptr %field18, align 8, !dbg !106
  br label %merge, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add15, %then ], [ 0, %else ], !dbg !106
  %block19 = load i64, ptr %block, align 8, !dbg !106, !tbaa !10
  %s.ptr20 = inttoptr i64 %block19 to ptr, !dbg !106
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !106
  %trust_level22 = load i64, ptr %field21, align 8, !dbg !106
  %eq23 = icmp eq i64 %trust_level22, 2, !dbg !106
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !106
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !106
  br i1 %cond25, label %then26, label %else27, !dbg !106

then26:                                           ; preds = %merge
  %report29 = load i64, ptr %report, align 8, !dbg !107, !tbaa !10
  %s.ptr30 = inttoptr i64 %report29 to ptr, !dbg !107
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !107
  %level2_count = load i64, ptr %field31, align 8, !dbg !107
  %add32 = add i64 %level2_count, 1, !dbg !107
  %report33 = load i64, ptr %report, align 8, !dbg !107, !tbaa !10
  %s.ptr34 = inttoptr i64 %report33 to ptr, !dbg !107
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !107
  store i64 %add32, ptr %field35, align 8, !dbg !107
  br label %merge28, !dbg !107

else27:                                           ; preds = %merge
  br label %merge28, !dbg !107

merge28:                                          ; preds = %else27, %then26
  %ifval36 = phi i64 [ %add32, %then26 ], [ 0, %else27 ], !dbg !107
  %block37 = load i64, ptr %block, align 8, !dbg !107, !tbaa !10
  %s.ptr38 = inttoptr i64 %block37 to ptr, !dbg !107
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !107
  %trust_level40 = load i64, ptr %field39, align 8, !dbg !107
  %eq41 = icmp eq i64 %trust_level40, 3, !dbg !107
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !107
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !107
  br i1 %cond43, label %then44, label %else45, !dbg !107

then44:                                           ; preds = %merge28
  %report47 = load i64, ptr %report, align 8, !dbg !108, !tbaa !10
  %s.ptr48 = inttoptr i64 %report47 to ptr, !dbg !108
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 5, !dbg !108
  %level3_count = load i64, ptr %field49, align 8, !dbg !108
  %add50 = add i64 %level3_count, 1, !dbg !108
  %report51 = load i64, ptr %report, align 8, !dbg !108, !tbaa !10
  %s.ptr52 = inttoptr i64 %report51 to ptr, !dbg !108
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !108
  store i64 %add50, ptr %field53, align 8, !dbg !108
  br label %merge46, !dbg !108

else45:                                           ; preds = %merge28
  br label %merge46, !dbg !108

merge46:                                          ; preds = %else45, %then44
  %ifval54 = phi i64 [ %add50, %then44 ], [ 0, %else45 ], !dbg !108
  ret i64 %ifval54, !dbg !108
}

declare i64 @List.push(i64, i64)

define i64 @check_missing_reasons(i64 %0) !dbg !109 {
entry:
  %report = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %report, align 8, !dbg !108
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114, !tbaa !10
    #dbg_declare(ptr %i, !111, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !116, !tbaa !10
  %report2 = load i64, ptr %report, align 8, !dbg !116, !tbaa !10
  %s.ptr = inttoptr i64 %report2 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !116
  %blocks = load i64, ptr %field, align 8, !dbg !116
  %call = call i64 @List.len(i64 %blocks), !dbg !116
  %lt = icmp slt i64 %i1, %call, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %report3 = load i64, ptr %report, align 8, !dbg !117, !tbaa !10
  %s.ptr4 = inttoptr i64 %report3 to ptr, !dbg !117
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !117
  %blocks6 = load i64, ptr %field5, align 8, !dbg !117
  %i7 = load i64, ptr %i, align 8, !dbg !117, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %blocks6, i64 %i7), !dbg !117
  %block = alloca i64, align 8, !dbg !117
  store i64 %tget, ptr %block, align 8, !dbg !117
    #dbg_declare(ptr %block, !112, !DIExpression(), !118)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !117
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !117
  %reason = load i64, ptr %field9, align 8, !dbg !117
  %call10 = call i64 @len(i64 %reason), !dbg !117
  %eq = icmp eq i64 %call10, 0, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !117
  br i1 %cond11, label %then, label %else, !dbg !117

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !119

then:                                             ; preds = %while.body
  %report12 = load i64, ptr %report, align 8, !dbg !120, !tbaa !10
  %s.ptr13 = inttoptr i64 %report12 to ptr, !dbg !120
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 7, !dbg !120
  %missing_reason_count = load i64, ptr %field14, align 8, !dbg !120
  %add = add i64 %missing_reason_count, 1, !dbg !120
  %report15 = load i64, ptr %report, align 8, !dbg !120, !tbaa !10
  %s.ptr16 = inttoptr i64 %report15 to ptr, !dbg !120
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 7, !dbg !120
  store i64 %add, ptr %field17, align 8, !dbg !120
  %s.ptr18 = inttoptr i64 %tget to ptr, !dbg !121
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !121
  %trust_level = load i64, ptr %field19, align 8, !dbg !121
  %call20 = call i64 @audit_trust_name(i64 %trust_level), !dbg !121
  %lvl = alloca i64, align 8, !dbg !121
  store i64 %call20, ptr %lvl, align 8, !dbg !121
    #dbg_declare(ptr %lvl, !113, !DIExpression(), !122)
  %report21 = load i64, ptr %report, align 8, !dbg !121, !tbaa !10
  %s.ptr22 = inttoptr i64 %report21 to ptr, !dbg !121
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !121
  %findings = load i64, ptr %field23, align 8, !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !121
  store i64 1, ptr %field24, align 8, !dbg !121
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !121
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !121
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call20), !dbg !121
  %concat26 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !121
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !121
  store i64 %concat26, ptr %field27, align 8, !dbg !121
  %s.ptr28 = inttoptr i64 %tget to ptr, !dbg !121
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !121
  %file_path = load i64, ptr %field29, align 8, !dbg !121
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !121
  store i64 %file_path, ptr %field30, align 8, !dbg !121
  %s.ptr31 = inttoptr i64 %tget to ptr, !dbg !121
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !121
  %line_num = load i64, ptr %field32, align 8, !dbg !121
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !121
  store i64 %line_num, ptr %field33, align 8, !dbg !121
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !121
  %call34 = call i64 @List.push(i64 %findings, i64 %struct.i64), !dbg !121
  br label %merge, !dbg !121

else:                                             ; preds = %while.body
  br label %merge, !dbg !121

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call34, %then ], [ 0, %else ], !dbg !121
  %i35 = load i64, ptr %i, align 8, !dbg !119, !tbaa !10
  %add36 = add i64 %i35, 1, !dbg !119
  store i64 %add36, ptr %i, align 8, !dbg !119, !tbaa !10
  br label %while.cond, !dbg !119
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @check_ffi_without_wrapper(i64 %0) !dbg !123 {
entry:
  %report = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %report, align 8, !dbg !119
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127, !tbaa !10
    #dbg_declare(ptr %i, !125, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !129, !tbaa !10
  %report2 = load i64, ptr %report, align 8, !dbg !129, !tbaa !10
  %s.ptr = inttoptr i64 %report2 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !129
  %blocks = load i64, ptr %field, align 8, !dbg !129
  %call = call i64 @List.len(i64 %blocks), !dbg !129
  %lt = icmp slt i64 %i1, %call, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %report3 = load i64, ptr %report, align 8, !dbg !130, !tbaa !10
  %s.ptr4 = inttoptr i64 %report3 to ptr, !dbg !130
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !130
  %blocks6 = load i64, ptr %field5, align 8, !dbg !130
  %i7 = load i64, ptr %i, align 8, !dbg !130, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %blocks6, i64 %i7), !dbg !130
  %block = alloca i64, align 8, !dbg !130
  store i64 %tget, ptr %block, align 8, !dbg !130
    #dbg_declare(ptr %block, !126, !DIExpression(), !131)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !130
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !130
  %trust_level = load i64, ptr %field9, align 8, !dbg !130
  %eq = icmp eq i64 %trust_level, 3, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond10, label %then, label %else, !dbg !130

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !132

then:                                             ; preds = %while.body
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !130
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !130
  %function_name = load i64, ptr %field12, align 8, !dbg !130
  %call13 = call i64 @len(i64 %function_name), !dbg !130
  %eq14 = icmp eq i64 %call13, 0, !dbg !130
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !130
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !130
  br i1 %cond16, label %then17, label %else18, !dbg !130

else:                                             ; preds = %while.body
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %merge19
  %ifval33 = phi i64 [ %ifval, %merge19 ], [ 0, %else ], !dbg !130
  %i34 = load i64, ptr %i, align 8, !dbg !132, !tbaa !10
  %add = add i64 %i34, 1, !dbg !132
  store i64 %add, ptr %i, align 8, !dbg !132, !tbaa !10
  br label %while.cond, !dbg !132

then17:                                           ; preds = %then
  %report20 = load i64, ptr %report, align 8, !dbg !130, !tbaa !10
  %s.ptr21 = inttoptr i64 %report20 to ptr, !dbg !130
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !130
  %findings = load i64, ptr %field22, align 8, !dbg !130
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 1, ptr %field23, align 8, !dbg !130
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !130
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !130
  %s.ptr26 = inttoptr i64 %tget to ptr, !dbg !130
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !130
  %file_path = load i64, ptr %field27, align 8, !dbg !130
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !130
  store i64 %file_path, ptr %field28, align 8, !dbg !130
  %s.ptr29 = inttoptr i64 %tget to ptr, !dbg !130
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !130
  %line_num = load i64, ptr %field30, align 8, !dbg !130
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !130
  store i64 %line_num, ptr %field31, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  %call32 = call i64 @List.push(i64 %findings, i64 %struct.i64), !dbg !130
  br label %merge19, !dbg !130

else18:                                           ; preds = %then
  br label %merge19, !dbg !130

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call32, %then17 ], [ 0, %else18 ], !dbg !130
  br label %merge, !dbg !130
}

define i64 @audit_filter_level(i64 %0, i64 %1) !dbg !133 {
entry:
  %report = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %report, align 8, !dbg !132
  %min_level = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %min_level, align 8, !dbg !132
  %result = alloca i64, align 8, !dbg !138
  %call = call i64 @List.new(), !dbg !138
  store i64 %call, ptr %result, align 8, !dbg !138, !tbaa !10
    #dbg_declare(ptr %result, !135, !DIExpression(), !139)
  %i = alloca i64, align 8, !dbg !140
  store i64 0, ptr %i, align 8, !dbg !140, !tbaa !10
    #dbg_declare(ptr %i, !136, !DIExpression(), !141)
  br label %while.cond, !dbg !142

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !142, !tbaa !10
  %report2 = load i64, ptr %report, align 8, !dbg !142, !tbaa !10
  %s.ptr = inttoptr i64 %report2 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !142
  %blocks = load i64, ptr %field, align 8, !dbg !142
  %call3 = call i64 @List.len(i64 %blocks), !dbg !142
  %lt = icmp slt i64 %i1, %call3, !dbg !142
  %lt.i64 = zext i1 %lt to i64, !dbg !142
  %cond = trunc i64 %lt.i64 to i1, !dbg !142
  br i1 %cond, label %while.body, label %while.end, !dbg !142

while.body:                                       ; preds = %while.cond
  %report4 = load i64, ptr %report, align 8, !dbg !143, !tbaa !10
  %s.ptr5 = inttoptr i64 %report4 to ptr, !dbg !143
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !143
  %blocks7 = load i64, ptr %field6, align 8, !dbg !143
  %i8 = load i64, ptr %i, align 8, !dbg !143, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %blocks7, i64 %i8), !dbg !143
  %block = alloca i64, align 8, !dbg !143
  store i64 %tget, ptr %block, align 8, !dbg !143
    #dbg_declare(ptr %block, !137, !DIExpression(), !144)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !143
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !143
  %trust_level = load i64, ptr %field10, align 8, !dbg !143
  %min_level11 = load i64, ptr %min_level, align 8, !dbg !143, !tbaa !10
  %ge = icmp sge i64 %trust_level, %min_level11, !dbg !143
  %ge.i64 = zext i1 %ge to i64, !dbg !143
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !143
  br i1 %cond12, label %then, label %else, !dbg !143

while.end:                                        ; preds = %while.cond
  %result16 = load i64, ptr %result, align 8, !dbg !145, !tbaa !10
  ret i64 %result16, !dbg !145

then:                                             ; preds = %while.body
  %result13 = load i64, ptr %result, align 8, !dbg !143, !tbaa !10
  %call14 = call i64 @List.push(i64 %result13, i64 %tget), !dbg !143
  br label %merge, !dbg !143

else:                                             ; preds = %while.body
  br label %merge, !dbg !143

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !143
  %i15 = load i64, ptr %i, align 8, !dbg !146, !tbaa !10
  %add = add i64 %i15, 1, !dbg !146
  store i64 %add, ptr %i, align 8, !dbg !146, !tbaa !10
  br label %while.cond, !dbg !146
}

define i64 @format_block_summary(i64 %0) !dbg !147 {
entry:
  %block = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %block, align 8, !dbg !145
  %block1 = load i64, ptr %block, align 8, !dbg !150, !tbaa !10
  %s.ptr = inttoptr i64 %block1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !150
  %trust_level = load i64, ptr %field, align 8, !dbg !150
  %call = call i64 @audit_trust_name(i64 %trust_level), !dbg !150
  %lvl = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %lvl, align 8, !dbg !150
    #dbg_declare(ptr %lvl, !149, !DIExpression(), !151)
  %block2 = load i64, ptr %block, align 8, !dbg !150, !tbaa !10
  %s.ptr3 = inttoptr i64 %block2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !150
  %reason = load i64, ptr %field4, align 8, !dbg !150
  %call5 = call i64 @len(i64 %reason), !dbg !150
  %gt = icmp sgt i64 %call5, 0, !dbg !150
  %gt.i64 = zext i1 %gt to i64, !dbg !150
  %cond = trunc i64 %gt.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %block6 = load i64, ptr %block, align 8, !dbg !152, !tbaa !10
  %s.ptr7 = inttoptr i64 %block6 to ptr, !dbg !152
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !152
  %file_path = load i64, ptr %field8, align 8, !dbg !152
  %concat = call i64 @__vela_string_concat(i64 %file_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !152
  %block9 = load i64, ptr %block, align 8, !dbg !152, !tbaa !10
  %s.ptr10 = inttoptr i64 %block9 to ptr, !dbg !152
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !152
  %line_num = load i64, ptr %field11, align 8, !dbg !152
  %istr = call i64 @__vela_i64_to_string(i64 %line_num), !dbg !152
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !152
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !152
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call), !dbg !152
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !152
  %block16 = load i64, ptr %block, align 8, !dbg !152, !tbaa !10
  %s.ptr17 = inttoptr i64 %block16 to ptr, !dbg !152
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !152
  %reason19 = load i64, ptr %field18, align 8, !dbg !152
  %concat20 = call i64 @__vela_string_concat(i64 %concat15, i64 %reason19), !dbg !152
  ret i64 %concat20, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %block21 = load i64, ptr %block, align 8, !dbg !153, !tbaa !10
  %s.ptr22 = inttoptr i64 %block21 to ptr, !dbg !153
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !153
  %file_path24 = load i64, ptr %field23, align 8, !dbg !153
  %concat25 = call i64 @__vela_string_concat(i64 %file_path24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !153
  %block26 = load i64, ptr %block, align 8, !dbg !153, !tbaa !10
  %s.ptr27 = inttoptr i64 %block26 to ptr, !dbg !153
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !153
  %line_num29 = load i64, ptr %field28, align 8, !dbg !153
  %istr30 = call i64 @__vela_i64_to_string(i64 %line_num29), !dbg !153
  %concat31 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr30), !dbg !153
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !153
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 %call), !dbg !153
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !153
  ret i64 %concat34, !dbg !153
}

declare i64 @__vela_i64_to_string(i64)

define i64 @validate_audit_config(i64 %0) !dbg !154 {
entry:
  %config = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %config, align 8, !dbg !153
  %config1 = load i64, ptr %config, align 8, !dbg !153, !tbaa !10
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !153
  %min_trust_level = load i64, ptr %field, align 8, !dbg !153
  %lt = icmp slt i64 %min_trust_level, 0, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !155, !tbaa !10
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !155
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !155
  %min_trust_level5 = load i64, ptr %field4, align 8, !dbg !155
  %gt = icmp sgt i64 %min_trust_level5, 3, !dbg !155
  %gt.i64 = zext i1 %gt to i64, !dbg !155
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !155
  br i1 %cond6, label %then7, label %else8, !dbg !155

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !156

else8:                                            ; preds = %merge
  br label %merge9, !dbg !156

merge9:                                           ; preds = %else8
  %config10 = load i64, ptr %config, align 8, !dbg !156, !tbaa !10
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !156
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !156
  %output_format = load i64, ptr %field12, align 8, !dbg !156
  %lt13 = icmp slt i64 %output_format, 0, !dbg !156
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !156
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !156
  br i1 %cond15, label %then16, label %else17, !dbg !156

then16:                                           ; preds = %merge9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !157

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !157

merge18:                                          ; preds = %else17
  %config19 = load i64, ptr %config, align 8, !dbg !157, !tbaa !10
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !157
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !157
  %output_format22 = load i64, ptr %field21, align 8, !dbg !157
  %gt23 = icmp sgt i64 %output_format22, 1, !dbg !157
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !157
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !157
  br i1 %cond25, label %then26, label %else27, !dbg !157

then26:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !158

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !158

merge28:                                          ; preds = %else27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !159
}

define i64 @audit_format_text(i64 %0, i64 %1) !dbg !160 {
entry:
  %report = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %report, align 8, !dbg !159
  %config = alloca i64, align 8, !dbg !159
  store i64 %1, ptr %config, align 8, !dbg !159
  %out = alloca i64, align 8, !dbg !169
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !169, !tbaa !10
    #dbg_declare(ptr %out, !162, !DIExpression(), !170)
  %config1 = load i64, ptr %config, align 8, !dbg !169, !tbaa !10
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !169
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !169
  %include_stats = load i64, ptr %field, align 8, !dbg !169
  %cond = trunc i64 %include_stats to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  %out2 = load i64, ptr %out, align 8, !dbg !171, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !171
  %report3 = load i64, ptr %report, align 8, !dbg !171, !tbaa !10
  %s.ptr4 = inttoptr i64 %report3 to ptr, !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !171
  %files_scanned = load i64, ptr %field5, align 8, !dbg !171
  %istr = call i64 @__vela_i64_to_string(i64 %files_scanned), !dbg !171
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !171
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !171
  store i64 %concat7, ptr %out, align 8, !dbg !171, !tbaa !10
  %out8 = load i64, ptr %out, align 8, !dbg !172, !tbaa !10
  %concat9 = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !172
  %report10 = load i64, ptr %report, align 8, !dbg !172, !tbaa !10
  %s.ptr11 = inttoptr i64 %report10 to ptr, !dbg !172
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !172
  %total_unsafe_blocks = load i64, ptr %field12, align 8, !dbg !172
  %istr13 = call i64 @__vela_i64_to_string(i64 %total_unsafe_blocks), !dbg !172
  %concat14 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr13), !dbg !172
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !172
  store i64 %concat15, ptr %out, align 8, !dbg !172, !tbaa !10
  %out16 = load i64, ptr %out, align 8, !dbg !173, !tbaa !10
  %concat17 = call i64 @__vela_string_concat(i64 %out16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !173
  %report18 = load i64, ptr %report, align 8, !dbg !173, !tbaa !10
  %s.ptr19 = inttoptr i64 %report18 to ptr, !dbg !173
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !173
  %level1_count = load i64, ptr %field20, align 8, !dbg !173
  %istr21 = call i64 @__vela_i64_to_string(i64 %level1_count), !dbg !173
  %concat22 = call i64 @__vela_string_concat(i64 %concat17, i64 %istr21), !dbg !173
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !173
  store i64 %concat23, ptr %out, align 8, !dbg !173, !tbaa !10
  %out24 = load i64, ptr %out, align 8, !dbg !174, !tbaa !10
  %concat25 = call i64 @__vela_string_concat(i64 %out24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !174
  %report26 = load i64, ptr %report, align 8, !dbg !174, !tbaa !10
  %s.ptr27 = inttoptr i64 %report26 to ptr, !dbg !174
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !174
  %level2_count = load i64, ptr %field28, align 8, !dbg !174
  %istr29 = call i64 @__vela_i64_to_string(i64 %level2_count), !dbg !174
  %concat30 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr29), !dbg !174
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !174
  store i64 %concat31, ptr %out, align 8, !dbg !174, !tbaa !10
  %out32 = load i64, ptr %out, align 8, !dbg !175, !tbaa !10
  %concat33 = call i64 @__vela_string_concat(i64 %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !175
  %report34 = load i64, ptr %report, align 8, !dbg !175, !tbaa !10
  %s.ptr35 = inttoptr i64 %report34 to ptr, !dbg !175
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 5, !dbg !175
  %level3_count = load i64, ptr %field36, align 8, !dbg !175
  %istr37 = call i64 @__vela_i64_to_string(i64 %level3_count), !dbg !175
  %concat38 = call i64 @__vela_string_concat(i64 %concat33, i64 %istr37), !dbg !175
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !175
  store i64 %concat39, ptr %out, align 8, !dbg !175, !tbaa !10
  %out40 = load i64, ptr %out, align 8, !dbg !176, !tbaa !10
  %concat41 = call i64 @__vela_string_concat(i64 %out40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !176
  %report42 = load i64, ptr %report, align 8, !dbg !176, !tbaa !10
  %s.ptr43 = inttoptr i64 %report42 to ptr, !dbg !176
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 7, !dbg !176
  %missing_reason_count = load i64, ptr %field44, align 8, !dbg !176
  %istr45 = call i64 @__vela_i64_to_string(i64 %missing_reason_count), !dbg !176
  %concat46 = call i64 @__vela_string_concat(i64 %concat41, i64 %istr45), !dbg !176
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !176
  store i64 %concat47, ptr %out, align 8, !dbg !176, !tbaa !10
  br label %merge, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat47, %then ], [ 0, %else ], !dbg !176
  %i = alloca i64, align 8, !dbg !177
  store i64 0, ptr %i, align 8, !dbg !177, !tbaa !10
    #dbg_declare(ptr %i, !163, !DIExpression(), !178)
  br label %while.cond, !dbg !179

while.cond:                                       ; preds = %merge66, %merge
  %i48 = load i64, ptr %i, align 8, !dbg !179, !tbaa !10
  %report49 = load i64, ptr %report, align 8, !dbg !179, !tbaa !10
  %s.ptr50 = inttoptr i64 %report49 to ptr, !dbg !179
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !179
  %blocks = load i64, ptr %field51, align 8, !dbg !179
  %call = call i64 @List.len(i64 %blocks), !dbg !179
  %lt = icmp slt i64 %i48, %call, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %cond52, label %while.body, label %while.end, !dbg !179

while.body:                                       ; preds = %while.cond
  %report53 = load i64, ptr %report, align 8, !dbg !180, !tbaa !10
  %s.ptr54 = inttoptr i64 %report53 to ptr, !dbg !180
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !180
  %blocks56 = load i64, ptr %field55, align 8, !dbg !180
  %i57 = load i64, ptr %i, align 8, !dbg !180, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %blocks56, i64 %i57), !dbg !180
  %block = alloca i64, align 8, !dbg !180
  store i64 %tget, ptr %block, align 8, !dbg !180
    #dbg_declare(ptr %block, !164, !DIExpression(), !181)
  %s.ptr58 = inttoptr i64 %tget to ptr, !dbg !180
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !180
  %trust_level = load i64, ptr %field59, align 8, !dbg !180
  %config60 = load i64, ptr %config, align 8, !dbg !180, !tbaa !10
  %s.ptr61 = inttoptr i64 %config60 to ptr, !dbg !180
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !180
  %min_trust_level = load i64, ptr %field62, align 8, !dbg !180
  %ge = icmp sge i64 %trust_level, %min_trust_level, !dbg !180
  %ge.i64 = zext i1 %ge to i64, !dbg !180
  %cond63 = trunc i64 %ge.i64 to i1, !dbg !180
  br i1 %cond63, label %then64, label %else65, !dbg !180

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !182
  store i64 0, ptr %j, align 8, !dbg !182, !tbaa !10
    #dbg_declare(ptr %j, !166, !DIExpression(), !183)
  br label %while.cond96, !dbg !184

then64:                                           ; preds = %while.body
  %call67 = call i64 @format_block_summary(i64 %tget), !dbg !185
  %summary = alloca i64, align 8, !dbg !185
  store i64 %call67, ptr %summary, align 8, !dbg !185
    #dbg_declare(ptr %summary, !165, !DIExpression(), !186)
  %out68 = load i64, ptr %out, align 8, !dbg !187, !tbaa !10
  %concat69 = call i64 @__vela_string_concat(i64 %out68, i64 %call67), !dbg !187
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !187
  store i64 %concat70, ptr %out, align 8, !dbg !187, !tbaa !10
  %config71 = load i64, ptr %config, align 8, !dbg !187, !tbaa !10
  %s.ptr72 = inttoptr i64 %config71 to ptr, !dbg !187
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !187
  %include_reasons = load i64, ptr %field73, align 8, !dbg !187
  %cond74 = trunc i64 %include_reasons to i1, !dbg !187
  br i1 %cond74, label %then75, label %else76, !dbg !187

else65:                                           ; preds = %while.body
  br label %merge66, !dbg !188

merge66:                                          ; preds = %else65, %merge77
  %ifval94 = phi i64 [ %ifval93, %merge77 ], [ 0, %else65 ], !dbg !188
  %i95 = load i64, ptr %i, align 8, !dbg !189, !tbaa !10
  %add = add i64 %i95, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189, !tbaa !10
  br label %while.cond, !dbg !189

then75:                                           ; preds = %then64
  %s.ptr78 = inttoptr i64 %tget to ptr, !dbg !187
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 3, !dbg !187
  %reason = load i64, ptr %field79, align 8, !dbg !187
  %call80 = call i64 @len(i64 %reason), !dbg !187
  %gt = icmp sgt i64 %call80, 0, !dbg !187
  %gt.i64 = zext i1 %gt to i64, !dbg !187
  %cond81 = trunc i64 %gt.i64 to i1, !dbg !187
  br i1 %cond81, label %then82, label %else83, !dbg !187

else76:                                           ; preds = %then64
  br label %merge77, !dbg !188

merge77:                                          ; preds = %else76, %merge84
  %ifval93 = phi i64 [ %ifval92, %merge84 ], [ 0, %else76 ], !dbg !188
  br label %merge66, !dbg !188

then82:                                           ; preds = %then75
  %out85 = load i64, ptr %out, align 8, !dbg !188, !tbaa !10
  %concat86 = call i64 @__vela_string_concat(i64 %out85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !188
  %s.ptr87 = inttoptr i64 %tget to ptr, !dbg !188
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 3, !dbg !188
  %reason89 = load i64, ptr %field88, align 8, !dbg !188
  %concat90 = call i64 @__vela_string_concat(i64 %concat86, i64 %reason89), !dbg !188
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !188
  store i64 %concat91, ptr %out, align 8, !dbg !188, !tbaa !10
  br label %merge84, !dbg !188

else83:                                           ; preds = %then75
  br label %merge84, !dbg !188

merge84:                                          ; preds = %else83, %then82
  %ifval92 = phi i64 [ %concat91, %then82 ], [ 0, %else83 ], !dbg !188
  br label %merge77, !dbg !188

while.cond96:                                     ; preds = %while.body97, %while.end
  %j99 = load i64, ptr %j, align 8, !dbg !184, !tbaa !10
  %report100 = load i64, ptr %report, align 8, !dbg !184, !tbaa !10
  %s.ptr101 = inttoptr i64 %report100 to ptr, !dbg !184
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 1, !dbg !184
  %findings = load i64, ptr %field102, align 8, !dbg !184
  %call103 = call i64 @List.len(i64 %findings), !dbg !184
  %lt104 = icmp slt i64 %j99, %call103, !dbg !184
  %lt.i64105 = zext i1 %lt104 to i64, !dbg !184
  %cond106 = trunc i64 %lt.i64105 to i1, !dbg !184
  br i1 %cond106, label %while.body97, label %while.end98, !dbg !184

while.body97:                                     ; preds = %while.cond96
  %report107 = load i64, ptr %report, align 8, !dbg !190, !tbaa !10
  %s.ptr108 = inttoptr i64 %report107 to ptr, !dbg !190
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 1, !dbg !190
  %findings110 = load i64, ptr %field109, align 8, !dbg !190
  %j111 = load i64, ptr %j, align 8, !dbg !190, !tbaa !10
  %tget112 = call i64 @__typed_list_get_8(i64 %findings110, i64 %j111), !dbg !190
  %f = alloca i64, align 8, !dbg !190
  store i64 %tget112, ptr %f, align 8, !dbg !190
    #dbg_declare(ptr %f, !167, !DIExpression(), !191)
  %s.ptr113 = inttoptr i64 %tget112 to ptr, !dbg !192
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !192
  %severity = load i64, ptr %field114, align 8, !dbg !192
  %call115 = call i64 @severity_name(i64 %severity), !dbg !192
  %sev = alloca i64, align 8, !dbg !192
  store i64 %call115, ptr %sev, align 8, !dbg !192
    #dbg_declare(ptr %sev, !168, !DIExpression(), !193)
  %out116 = load i64, ptr %out, align 8, !dbg !194, !tbaa !10
  %concat117 = call i64 @__vela_string_concat(i64 %out116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !194
  %concat118 = call i64 @__vela_string_concat(i64 %concat117, i64 %call115), !dbg !194
  %concat119 = call i64 @__vela_string_concat(i64 %concat118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !194
  %s.ptr120 = inttoptr i64 %tget112 to ptr, !dbg !194
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 1, !dbg !194
  %category = load i64, ptr %field121, align 8, !dbg !194
  %concat122 = call i64 @__vela_string_concat(i64 %concat119, i64 %category), !dbg !194
  %concat123 = call i64 @__vela_string_concat(i64 %concat122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !194
  %s.ptr124 = inttoptr i64 %tget112 to ptr, !dbg !194
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 2, !dbg !194
  %message = load i64, ptr %field125, align 8, !dbg !194
  %concat126 = call i64 @__vela_string_concat(i64 %concat123, i64 %message), !dbg !194
  %concat127 = call i64 @__vela_string_concat(i64 %concat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat127, ptr %out, align 8, !dbg !194, !tbaa !10
  %out128 = load i64, ptr %out, align 8, !dbg !195, !tbaa !10
  %concat129 = call i64 @__vela_string_concat(i64 %out128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !195
  %s.ptr130 = inttoptr i64 %tget112 to ptr, !dbg !195
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 3, !dbg !195
  %file_path = load i64, ptr %field131, align 8, !dbg !195
  %concat132 = call i64 @__vela_string_concat(i64 %concat129, i64 %file_path), !dbg !195
  %concat133 = call i64 @__vela_string_concat(i64 %concat132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !195
  %s.ptr134 = inttoptr i64 %tget112 to ptr, !dbg !195
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 4, !dbg !195
  %line_num = load i64, ptr %field135, align 8, !dbg !195
  %istr136 = call i64 @__vela_i64_to_string(i64 %line_num), !dbg !195
  %concat137 = call i64 @__vela_string_concat(i64 %concat133, i64 %istr136), !dbg !195
  %concat138 = call i64 @__vela_string_concat(i64 %concat137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !195
  store i64 %concat138, ptr %out, align 8, !dbg !195, !tbaa !10
  %j139 = load i64, ptr %j, align 8, !dbg !196, !tbaa !10
  %add140 = add i64 %j139, 1, !dbg !196
  store i64 %add140, ptr %j, align 8, !dbg !196, !tbaa !10
  br label %while.cond96, !dbg !196

while.end98:                                      ; preds = %while.cond96
  %out141 = load i64, ptr %out, align 8, !dbg !197, !tbaa !10
  ret i64 %out141, !dbg !197
}

define i64 @audit_format_json(i64 %0, i64 %1) !dbg !198 {
entry:
  %report = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %report, align 8, !dbg !197
  %config = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %config, align 8, !dbg !197
  %lb = alloca i64, align 8, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !217
    #dbg_declare(ptr %lb, !200, !DIExpression(), !218)
  %rb = alloca i64, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !219
    #dbg_declare(ptr %rb, !201, !DIExpression(), !220)
  %q = alloca i64, align 8, !dbg !221
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !221
    #dbg_declare(ptr %q, !202, !DIExpression(), !222)
  %out = alloca i64, align 8, !dbg !223
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !223
  store i64 %concat, ptr %out, align 8, !dbg !223, !tbaa !10
    #dbg_declare(ptr %out, !203, !DIExpression(), !224)
  %out1 = load i64, ptr %out, align 8, !dbg !225, !tbaa !10
  %istr = call i64 @__vela_i64_to_string(i64 %out1), !dbg !225
  %concat2 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !225
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !225
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !225
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !225
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !225
  %report7 = load i64, ptr %report, align 8, !dbg !225, !tbaa !10
  %s.ptr = inttoptr i64 %report7 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !225
  %total_unsafe_blocks = load i64, ptr %field, align 8, !dbg !225
  %istr8 = call i64 @__vela_i64_to_string(i64 %total_unsafe_blocks), !dbg !225
  %concat9 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr8), !dbg !225
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !225
  store i64 %concat10, ptr %out, align 8, !dbg !225, !tbaa !10
  %out11 = load i64, ptr %out, align 8, !dbg !226, !tbaa !10
  %istr12 = call i64 @__vela_i64_to_string(i64 %out11), !dbg !226
  %concat13 = call i64 @__vela_string_concat(i64 %istr12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !226
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !226
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !226
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !226
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !226
  %report18 = load i64, ptr %report, align 8, !dbg !226, !tbaa !10
  %s.ptr19 = inttoptr i64 %report18 to ptr, !dbg !226
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !226
  %files_scanned = load i64, ptr %field20, align 8, !dbg !226
  %istr21 = call i64 @__vela_i64_to_string(i64 %files_scanned), !dbg !226
  %concat22 = call i64 @__vela_string_concat(i64 %concat17, i64 %istr21), !dbg !226
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !226
  store i64 %concat23, ptr %out, align 8, !dbg !226, !tbaa !10
  %out24 = load i64, ptr %out, align 8, !dbg !227, !tbaa !10
  %istr25 = call i64 @__vela_i64_to_string(i64 %out24), !dbg !227
  %concat26 = call i64 @__vela_string_concat(i64 %istr25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !227
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !227
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !227
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !227
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !227
  %report31 = load i64, ptr %report, align 8, !dbg !227, !tbaa !10
  %s.ptr32 = inttoptr i64 %report31 to ptr, !dbg !227
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 7, !dbg !227
  %missing_reason_count = load i64, ptr %field33, align 8, !dbg !227
  %istr34 = call i64 @__vela_i64_to_string(i64 %missing_reason_count), !dbg !227
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !227
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !227
  store i64 %concat36, ptr %out, align 8, !dbg !227, !tbaa !10
  %out37 = load i64, ptr %out, align 8, !dbg !228, !tbaa !10
  %istr38 = call i64 @__vela_i64_to_string(i64 %out37), !dbg !228
  %concat39 = call i64 @__vela_string_concat(i64 %istr38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !228
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !228
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !228
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !228
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !228
  %report44 = load i64, ptr %report, align 8, !dbg !228, !tbaa !10
  %s.ptr45 = inttoptr i64 %report44 to ptr, !dbg !228
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !228
  %level1_count = load i64, ptr %field46, align 8, !dbg !228
  %istr47 = call i64 @__vela_i64_to_string(i64 %level1_count), !dbg !228
  %concat48 = call i64 @__vela_string_concat(i64 %concat43, i64 %istr47), !dbg !228
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !228
  store i64 %concat49, ptr %out, align 8, !dbg !228, !tbaa !10
  %out50 = load i64, ptr %out, align 8, !dbg !229, !tbaa !10
  %istr51 = call i64 @__vela_i64_to_string(i64 %out50), !dbg !229
  %concat52 = call i64 @__vela_string_concat(i64 %istr51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !229
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !229
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !229
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !229
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !229
  %report57 = load i64, ptr %report, align 8, !dbg !229, !tbaa !10
  %s.ptr58 = inttoptr i64 %report57 to ptr, !dbg !229
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 4, !dbg !229
  %level2_count = load i64, ptr %field59, align 8, !dbg !229
  %istr60 = call i64 @__vela_i64_to_string(i64 %level2_count), !dbg !229
  %concat61 = call i64 @__vela_string_concat(i64 %concat56, i64 %istr60), !dbg !229
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !229
  store i64 %concat62, ptr %out, align 8, !dbg !229, !tbaa !10
  %out63 = load i64, ptr %out, align 8, !dbg !230, !tbaa !10
  %istr64 = call i64 @__vela_i64_to_string(i64 %out63), !dbg !230
  %concat65 = call i64 @__vela_string_concat(i64 %istr64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !230
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !230
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !230
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !230
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !230
  %report70 = load i64, ptr %report, align 8, !dbg !230, !tbaa !10
  %s.ptr71 = inttoptr i64 %report70 to ptr, !dbg !230
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 5, !dbg !230
  %level3_count = load i64, ptr %field72, align 8, !dbg !230
  %istr73 = call i64 @__vela_i64_to_string(i64 %level3_count), !dbg !230
  %concat74 = call i64 @__vela_string_concat(i64 %concat69, i64 %istr73), !dbg !230
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !230
  store i64 %concat75, ptr %out, align 8, !dbg !230, !tbaa !10
  %out76 = load i64, ptr %out, align 8, !dbg !231, !tbaa !10
  %istr77 = call i64 @__vela_i64_to_string(i64 %out76), !dbg !231
  %concat78 = call i64 @__vela_string_concat(i64 %istr77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !231
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !231
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !231
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !231
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !231
  store i64 %concat82, ptr %out, align 8, !dbg !231, !tbaa !10
  %i = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i, align 8, !dbg !232, !tbaa !10
    #dbg_declare(ptr %i, !204, !DIExpression(), !233)
  %block_count = alloca i64, align 8, !dbg !234
  store i64 0, ptr %block_count, align 8, !dbg !234, !tbaa !10
    #dbg_declare(ptr %block_count, !205, !DIExpression(), !235)
  br label %while.cond, !dbg !236

while.cond:                                       ; preds = %merge, %entry
  %i83 = load i64, ptr %i, align 8, !dbg !236, !tbaa !10
  %report84 = load i64, ptr %report, align 8, !dbg !236, !tbaa !10
  %s.ptr85 = inttoptr i64 %report84 to ptr, !dbg !236
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 0, !dbg !236
  %blocks = load i64, ptr %field86, align 8, !dbg !236
  %call = call i64 @List.len(i64 %blocks), !dbg !236
  %lt = icmp slt i64 %i83, %call, !dbg !236
  %lt.i64 = zext i1 %lt to i64, !dbg !236
  %cond = trunc i64 %lt.i64 to i1, !dbg !236
  br i1 %cond, label %while.body, label %while.end, !dbg !236

while.body:                                       ; preds = %while.cond
  %report87 = load i64, ptr %report, align 8, !dbg !237, !tbaa !10
  %s.ptr88 = inttoptr i64 %report87 to ptr, !dbg !237
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !237
  %blocks90 = load i64, ptr %field89, align 8, !dbg !237
  %i91 = load i64, ptr %i, align 8, !dbg !237, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %blocks90, i64 %i91), !dbg !237
  %block = alloca i64, align 8, !dbg !237
  store i64 %tget, ptr %block, align 8, !dbg !237
    #dbg_declare(ptr %block, !206, !DIExpression(), !238)
  %s.ptr92 = inttoptr i64 %tget to ptr, !dbg !237
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !237
  %trust_level = load i64, ptr %field93, align 8, !dbg !237
  %config94 = load i64, ptr %config, align 8, !dbg !237, !tbaa !10
  %s.ptr95 = inttoptr i64 %config94 to ptr, !dbg !237
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 2, !dbg !237
  %min_trust_level = load i64, ptr %field96, align 8, !dbg !237
  %ge = icmp sge i64 %trust_level, %min_trust_level, !dbg !237
  %ge.i64 = zext i1 %ge to i64, !dbg !237
  %cond97 = trunc i64 %ge.i64 to i1, !dbg !237
  br i1 %cond97, label %then, label %else, !dbg !237

while.end:                                        ; preds = %while.cond
  %block_count174 = load i64, ptr %block_count, align 8, !dbg !239, !tbaa !10
  %gt175 = icmp sgt i64 %block_count174, 0, !dbg !239
  %gt.i64176 = zext i1 %gt175 to i64, !dbg !239
  %cond177 = trunc i64 %gt.i64176 to i1, !dbg !239
  br i1 %cond177, label %then178, label %else179, !dbg !239

then:                                             ; preds = %while.body
  %block_count98 = load i64, ptr %block_count, align 8, !dbg !237, !tbaa !10
  %gt = icmp sgt i64 %block_count98, 0, !dbg !237
  %gt.i64 = zext i1 %gt to i64, !dbg !237
  %cond99 = trunc i64 %gt.i64 to i1, !dbg !237
  br i1 %cond99, label %then100, label %else101, !dbg !237

else:                                             ; preds = %while.body
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %merge102
  %ifval171 = phi i64 [ %add, %merge102 ], [ 0, %else ], !dbg !240
  %i172 = load i64, ptr %i, align 8, !dbg !239, !tbaa !10
  %add173 = add i64 %i172, 1, !dbg !239
  store i64 %add173, ptr %i, align 8, !dbg !239, !tbaa !10
  br label %while.cond, !dbg !239

then100:                                          ; preds = %then
  %out103 = load i64, ptr %out, align 8, !dbg !241, !tbaa !10
  %istr104 = call i64 @__vela_i64_to_string(i64 %out103), !dbg !241
  %concat105 = call i64 @__vela_string_concat(i64 %istr104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !241
  store i64 %concat105, ptr %out, align 8, !dbg !241, !tbaa !10
  br label %merge102, !dbg !241

else101:                                          ; preds = %then
  br label %merge102, !dbg !241

merge102:                                         ; preds = %else101, %then100
  %ifval = phi i64 [ %concat105, %then100 ], [ 0, %else101 ], !dbg !241
  %s.ptr106 = inttoptr i64 %tget to ptr, !dbg !242
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 2, !dbg !242
  %trust_level108 = load i64, ptr %field107, align 8, !dbg !242
  %call109 = call i64 @audit_trust_name(i64 %trust_level108), !dbg !242
  %lvl = alloca i64, align 8, !dbg !242
  store i64 %call109, ptr %lvl, align 8, !dbg !242
    #dbg_declare(ptr %lvl, !207, !DIExpression(), !243)
  %s.ptr110 = inttoptr i64 %tget to ptr, !dbg !244
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !244
  %file_path = load i64, ptr %field111, align 8, !dbg !244
  %call112 = call i64 @audit_escape_json(i64 %file_path), !dbg !244
  %esc_file = alloca i64, align 8, !dbg !244
  store i64 %call112, ptr %esc_file, align 8, !dbg !244
    #dbg_declare(ptr %esc_file, !208, !DIExpression(), !245)
  %s.ptr113 = inttoptr i64 %tget to ptr, !dbg !246
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !246
  %reason = load i64, ptr %field114, align 8, !dbg !246
  %call115 = call i64 @audit_escape_json(i64 %reason), !dbg !246
  %esc_reason = alloca i64, align 8, !dbg !246
  store i64 %call115, ptr %esc_reason, align 8, !dbg !246
    #dbg_declare(ptr %esc_reason, !209, !DIExpression(), !247)
  %out116 = load i64, ptr %out, align 8, !dbg !248, !tbaa !10
  %istr117 = call i64 @__vela_i64_to_string(i64 %out116), !dbg !248
  %concat118 = call i64 @__vela_string_concat(i64 %istr117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !248
  %concat119 = call i64 @__vela_string_concat(i64 %concat118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !248
  %concat120 = call i64 @__vela_string_concat(i64 %concat119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !248
  store i64 %concat120, ptr %out, align 8, !dbg !248, !tbaa !10
  %out121 = load i64, ptr %out, align 8, !dbg !249, !tbaa !10
  %istr122 = call i64 @__vela_i64_to_string(i64 %out121), !dbg !249
  %concat123 = call i64 @__vela_string_concat(i64 %istr122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !249
  %concat124 = call i64 @__vela_string_concat(i64 %concat123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !249
  %concat125 = call i64 @__vela_string_concat(i64 %concat124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !249
  %concat126 = call i64 @__vela_string_concat(i64 %concat125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !249
  %concat127 = call i64 @__vela_string_concat(i64 %concat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !249
  %concat128 = call i64 @__vela_string_concat(i64 %concat127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !249
  %concat129 = call i64 @__vela_string_concat(i64 %concat128, i64 %call112), !dbg !249
  %concat130 = call i64 @__vela_string_concat(i64 %concat129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !249
  %concat131 = call i64 @__vela_string_concat(i64 %concat130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !249
  store i64 %concat131, ptr %out, align 8, !dbg !249, !tbaa !10
  %out132 = load i64, ptr %out, align 8, !dbg !250, !tbaa !10
  %istr133 = call i64 @__vela_i64_to_string(i64 %out132), !dbg !250
  %concat134 = call i64 @__vela_string_concat(i64 %istr133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !250
  %concat135 = call i64 @__vela_string_concat(i64 %concat134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !250
  %concat136 = call i64 @__vela_string_concat(i64 %concat135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !250
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !250
  %concat138 = call i64 @__vela_string_concat(i64 %concat137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !250
  %s.ptr139 = inttoptr i64 %tget to ptr, !dbg !250
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 1, !dbg !250
  %line_num = load i64, ptr %field140, align 8, !dbg !250
  %istr141 = call i64 @__vela_i64_to_string(i64 %line_num), !dbg !250
  %concat142 = call i64 @__vela_string_concat(i64 %concat138, i64 %istr141), !dbg !250
  %concat143 = call i64 @__vela_string_concat(i64 %concat142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !250
  store i64 %concat143, ptr %out, align 8, !dbg !250, !tbaa !10
  %out144 = load i64, ptr %out, align 8, !dbg !251, !tbaa !10
  %istr145 = call i64 @__vela_i64_to_string(i64 %out144), !dbg !251
  %concat146 = call i64 @__vela_string_concat(i64 %istr145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !251
  %concat147 = call i64 @__vela_string_concat(i64 %concat146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !251
  %concat148 = call i64 @__vela_string_concat(i64 %concat147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !251
  %concat149 = call i64 @__vela_string_concat(i64 %concat148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !251
  %concat150 = call i64 @__vela_string_concat(i64 %concat149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !251
  %concat151 = call i64 @__vela_string_concat(i64 %concat150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !251
  %concat152 = call i64 @__vela_string_concat(i64 %concat151, i64 %call109), !dbg !251
  %concat153 = call i64 @__vela_string_concat(i64 %concat152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !251
  %concat154 = call i64 @__vela_string_concat(i64 %concat153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !251
  store i64 %concat154, ptr %out, align 8, !dbg !251, !tbaa !10
  %out155 = load i64, ptr %out, align 8, !dbg !252, !tbaa !10
  %istr156 = call i64 @__vela_i64_to_string(i64 %out155), !dbg !252
  %concat157 = call i64 @__vela_string_concat(i64 %istr156, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !252
  %concat158 = call i64 @__vela_string_concat(i64 %concat157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !252
  %concat159 = call i64 @__vela_string_concat(i64 %concat158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !252
  %concat160 = call i64 @__vela_string_concat(i64 %concat159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !252
  %concat161 = call i64 @__vela_string_concat(i64 %concat160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !252
  %concat162 = call i64 @__vela_string_concat(i64 %concat161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !252
  %concat163 = call i64 @__vela_string_concat(i64 %concat162, i64 %call115), !dbg !252
  %concat164 = call i64 @__vela_string_concat(i64 %concat163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !252
  %concat165 = call i64 @__vela_string_concat(i64 %concat164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !252
  store i64 %concat165, ptr %out, align 8, !dbg !252, !tbaa !10
  %out166 = load i64, ptr %out, align 8, !dbg !253, !tbaa !10
  %istr167 = call i64 @__vela_i64_to_string(i64 %out166), !dbg !253
  %concat168 = call i64 @__vela_string_concat(i64 %istr167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !253
  %concat169 = call i64 @__vela_string_concat(i64 %concat168, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !253
  store i64 %concat169, ptr %out, align 8, !dbg !253, !tbaa !10
  %block_count170 = load i64, ptr %block_count, align 8, !dbg !240, !tbaa !10
  %add = add i64 %block_count170, 1, !dbg !240
  store i64 %add, ptr %block_count, align 8, !dbg !240, !tbaa !10
  br label %merge, !dbg !240

then178:                                          ; preds = %while.end
  %out181 = load i64, ptr %out, align 8, !dbg !254, !tbaa !10
  %istr182 = call i64 @__vela_i64_to_string(i64 %out181), !dbg !254
  %concat183 = call i64 @__vela_string_concat(i64 %istr182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !254
  store i64 %concat183, ptr %out, align 8, !dbg !254, !tbaa !10
  br label %merge180, !dbg !254

else179:                                          ; preds = %while.end
  br label %merge180, !dbg !254

merge180:                                         ; preds = %else179, %then178
  %ifval184 = phi i64 [ %concat183, %then178 ], [ 0, %else179 ], !dbg !254
  %out185 = load i64, ptr %out, align 8, !dbg !255, !tbaa !10
  %istr186 = call i64 @__vela_i64_to_string(i64 %out185), !dbg !255
  %concat187 = call i64 @__vela_string_concat(i64 %istr186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !255
  store i64 %concat187, ptr %out, align 8, !dbg !255, !tbaa !10
  %out188 = load i64, ptr %out, align 8, !dbg !256, !tbaa !10
  %istr189 = call i64 @__vela_i64_to_string(i64 %out188), !dbg !256
  %concat190 = call i64 @__vela_string_concat(i64 %istr189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !256
  %concat191 = call i64 @__vela_string_concat(i64 %concat190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !256
  %concat192 = call i64 @__vela_string_concat(i64 %concat191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !256
  %concat193 = call i64 @__vela_string_concat(i64 %concat192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !256
  %concat194 = call i64 @__vela_string_concat(i64 %concat193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !256
  store i64 %concat194, ptr %out, align 8, !dbg !256, !tbaa !10
  %j = alloca i64, align 8, !dbg !257
  store i64 0, ptr %j, align 8, !dbg !257, !tbaa !10
    #dbg_declare(ptr %j, !210, !DIExpression(), !258)
  %finding_count = alloca i64, align 8, !dbg !259
  store i64 0, ptr %finding_count, align 8, !dbg !259, !tbaa !10
    #dbg_declare(ptr %finding_count, !211, !DIExpression(), !260)
  br label %while.cond195, !dbg !261

while.cond195:                                    ; preds = %merge218, %merge180
  %j198 = load i64, ptr %j, align 8, !dbg !261, !tbaa !10
  %report199 = load i64, ptr %report, align 8, !dbg !261, !tbaa !10
  %s.ptr200 = inttoptr i64 %report199 to ptr, !dbg !261
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 1, !dbg !261
  %findings = load i64, ptr %field201, align 8, !dbg !261
  %call202 = call i64 @List.len(i64 %findings), !dbg !261
  %lt203 = icmp slt i64 %j198, %call202, !dbg !261
  %lt.i64204 = zext i1 %lt203 to i64, !dbg !261
  %cond205 = trunc i64 %lt.i64204 to i1, !dbg !261
  br i1 %cond205, label %while.body196, label %while.end197, !dbg !261

while.body196:                                    ; preds = %while.cond195
  %report206 = load i64, ptr %report, align 8, !dbg !262, !tbaa !10
  %s.ptr207 = inttoptr i64 %report206 to ptr, !dbg !262
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 1, !dbg !262
  %findings209 = load i64, ptr %field208, align 8, !dbg !262
  %j210 = load i64, ptr %j, align 8, !dbg !262, !tbaa !10
  %tget211 = call i64 @__typed_list_get_8(i64 %findings209, i64 %j210), !dbg !262
  %f = alloca i64, align 8, !dbg !262
  store i64 %tget211, ptr %f, align 8, !dbg !262
    #dbg_declare(ptr %f, !212, !DIExpression(), !263)
  %finding_count212 = load i64, ptr %finding_count, align 8, !dbg !262, !tbaa !10
  %gt213 = icmp sgt i64 %finding_count212, 0, !dbg !262
  %gt.i64214 = zext i1 %gt213 to i64, !dbg !262
  %cond215 = trunc i64 %gt.i64214 to i1, !dbg !262
  br i1 %cond215, label %then216, label %else217, !dbg !262

while.end197:                                     ; preds = %while.cond195
  %finding_count306 = load i64, ptr %finding_count, align 8, !dbg !264, !tbaa !10
  %gt307 = icmp sgt i64 %finding_count306, 0, !dbg !264
  %gt.i64308 = zext i1 %gt307 to i64, !dbg !264
  %cond309 = trunc i64 %gt.i64308 to i1, !dbg !264
  br i1 %cond309, label %then310, label %else311, !dbg !264

then216:                                          ; preds = %while.body196
  %out219 = load i64, ptr %out, align 8, !dbg !265, !tbaa !10
  %istr220 = call i64 @__vela_i64_to_string(i64 %out219), !dbg !265
  %concat221 = call i64 @__vela_string_concat(i64 %istr220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !265
  store i64 %concat221, ptr %out, align 8, !dbg !265, !tbaa !10
  br label %merge218, !dbg !265

else217:                                          ; preds = %while.body196
  br label %merge218, !dbg !265

merge218:                                         ; preds = %else217, %then216
  %ifval222 = phi i64 [ %concat221, %then216 ], [ 0, %else217 ], !dbg !265
  %s.ptr223 = inttoptr i64 %tget211 to ptr, !dbg !266
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 0, !dbg !266
  %severity = load i64, ptr %field224, align 8, !dbg !266
  %call225 = call i64 @severity_name(i64 %severity), !dbg !266
  %sev = alloca i64, align 8, !dbg !266
  store i64 %call225, ptr %sev, align 8, !dbg !266
    #dbg_declare(ptr %sev, !213, !DIExpression(), !267)
  %s.ptr226 = inttoptr i64 %tget211 to ptr, !dbg !268
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr226, i32 0, i32 1, !dbg !268
  %category = load i64, ptr %field227, align 8, !dbg !268
  %call228 = call i64 @audit_escape_json(i64 %category), !dbg !268
  %esc_cat = alloca i64, align 8, !dbg !268
  store i64 %call228, ptr %esc_cat, align 8, !dbg !268
    #dbg_declare(ptr %esc_cat, !214, !DIExpression(), !269)
  %s.ptr229 = inttoptr i64 %tget211 to ptr, !dbg !270
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 2, !dbg !270
  %message = load i64, ptr %field230, align 8, !dbg !270
  %call231 = call i64 @audit_escape_json(i64 %message), !dbg !270
  %esc_msg = alloca i64, align 8, !dbg !270
  store i64 %call231, ptr %esc_msg, align 8, !dbg !270
    #dbg_declare(ptr %esc_msg, !215, !DIExpression(), !271)
  %s.ptr232 = inttoptr i64 %tget211 to ptr, !dbg !272
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 3, !dbg !272
  %file_path234 = load i64, ptr %field233, align 8, !dbg !272
  %call235 = call i64 @audit_escape_json(i64 %file_path234), !dbg !272
  %esc_fp = alloca i64, align 8, !dbg !272
  store i64 %call235, ptr %esc_fp, align 8, !dbg !272
    #dbg_declare(ptr %esc_fp, !216, !DIExpression(), !273)
  %out236 = load i64, ptr %out, align 8, !dbg !274, !tbaa !10
  %istr237 = call i64 @__vela_i64_to_string(i64 %out236), !dbg !274
  %concat238 = call i64 @__vela_string_concat(i64 %istr237, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !274
  %concat239 = call i64 @__vela_string_concat(i64 %concat238, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !274
  %concat240 = call i64 @__vela_string_concat(i64 %concat239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !274
  store i64 %concat240, ptr %out, align 8, !dbg !274, !tbaa !10
  %out241 = load i64, ptr %out, align 8, !dbg !275, !tbaa !10
  %istr242 = call i64 @__vela_i64_to_string(i64 %out241), !dbg !275
  %concat243 = call i64 @__vela_string_concat(i64 %istr242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !275
  %concat244 = call i64 @__vela_string_concat(i64 %concat243, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !275
  %concat245 = call i64 @__vela_string_concat(i64 %concat244, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !275
  %concat246 = call i64 @__vela_string_concat(i64 %concat245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !275
  %concat247 = call i64 @__vela_string_concat(i64 %concat246, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !275
  %concat248 = call i64 @__vela_string_concat(i64 %concat247, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !275
  %concat249 = call i64 @__vela_string_concat(i64 %concat248, i64 %call225), !dbg !275
  %concat250 = call i64 @__vela_string_concat(i64 %concat249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !275
  %concat251 = call i64 @__vela_string_concat(i64 %concat250, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !275
  store i64 %concat251, ptr %out, align 8, !dbg !275, !tbaa !10
  %out252 = load i64, ptr %out, align 8, !dbg !276, !tbaa !10
  %istr253 = call i64 @__vela_i64_to_string(i64 %out252), !dbg !276
  %concat254 = call i64 @__vela_string_concat(i64 %istr253, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !276
  %concat255 = call i64 @__vela_string_concat(i64 %concat254, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !276
  %concat256 = call i64 @__vela_string_concat(i64 %concat255, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !276
  %concat257 = call i64 @__vela_string_concat(i64 %concat256, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !276
  %concat258 = call i64 @__vela_string_concat(i64 %concat257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !276
  %concat259 = call i64 @__vela_string_concat(i64 %concat258, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !276
  %concat260 = call i64 @__vela_string_concat(i64 %concat259, i64 %call228), !dbg !276
  %concat261 = call i64 @__vela_string_concat(i64 %concat260, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !276
  %concat262 = call i64 @__vela_string_concat(i64 %concat261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !276
  store i64 %concat262, ptr %out, align 8, !dbg !276, !tbaa !10
  %out263 = load i64, ptr %out, align 8, !dbg !277, !tbaa !10
  %istr264 = call i64 @__vela_i64_to_string(i64 %out263), !dbg !277
  %concat265 = call i64 @__vela_string_concat(i64 %istr264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !277
  %concat266 = call i64 @__vela_string_concat(i64 %concat265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !277
  %concat267 = call i64 @__vela_string_concat(i64 %concat266, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !277
  %concat268 = call i64 @__vela_string_concat(i64 %concat267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !277
  %concat269 = call i64 @__vela_string_concat(i64 %concat268, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !277
  %concat270 = call i64 @__vela_string_concat(i64 %concat269, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !277
  %concat271 = call i64 @__vela_string_concat(i64 %concat270, i64 %call231), !dbg !277
  %concat272 = call i64 @__vela_string_concat(i64 %concat271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !277
  %concat273 = call i64 @__vela_string_concat(i64 %concat272, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !277
  store i64 %concat273, ptr %out, align 8, !dbg !277, !tbaa !10
  %out274 = load i64, ptr %out, align 8, !dbg !278, !tbaa !10
  %istr275 = call i64 @__vela_i64_to_string(i64 %out274), !dbg !278
  %concat276 = call i64 @__vela_string_concat(i64 %istr275, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !278
  %concat277 = call i64 @__vela_string_concat(i64 %concat276, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !278
  %concat278 = call i64 @__vela_string_concat(i64 %concat277, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !278
  %concat279 = call i64 @__vela_string_concat(i64 %concat278, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !278
  %concat280 = call i64 @__vela_string_concat(i64 %concat279, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !278
  %concat281 = call i64 @__vela_string_concat(i64 %concat280, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !278
  %concat282 = call i64 @__vela_string_concat(i64 %concat281, i64 %call235), !dbg !278
  %concat283 = call i64 @__vela_string_concat(i64 %concat282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !278
  %concat284 = call i64 @__vela_string_concat(i64 %concat283, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !278
  store i64 %concat284, ptr %out, align 8, !dbg !278, !tbaa !10
  %out285 = load i64, ptr %out, align 8, !dbg !279, !tbaa !10
  %istr286 = call i64 @__vela_i64_to_string(i64 %out285), !dbg !279
  %concat287 = call i64 @__vela_string_concat(i64 %istr286, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !279
  %concat288 = call i64 @__vela_string_concat(i64 %concat287, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !279
  %concat289 = call i64 @__vela_string_concat(i64 %concat288, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !279
  %concat290 = call i64 @__vela_string_concat(i64 %concat289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !279
  %concat291 = call i64 @__vela_string_concat(i64 %concat290, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !279
  %s.ptr292 = inttoptr i64 %tget211 to ptr, !dbg !279
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr292, i32 0, i32 4, !dbg !279
  %line_num294 = load i64, ptr %field293, align 8, !dbg !279
  %istr295 = call i64 @__vela_i64_to_string(i64 %line_num294), !dbg !279
  %concat296 = call i64 @__vela_string_concat(i64 %concat291, i64 %istr295), !dbg !279
  %concat297 = call i64 @__vela_string_concat(i64 %concat296, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !279
  store i64 %concat297, ptr %out, align 8, !dbg !279, !tbaa !10
  %out298 = load i64, ptr %out, align 8, !dbg !280, !tbaa !10
  %istr299 = call i64 @__vela_i64_to_string(i64 %out298), !dbg !280
  %concat300 = call i64 @__vela_string_concat(i64 %istr299, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !280
  %concat301 = call i64 @__vela_string_concat(i64 %concat300, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !280
  store i64 %concat301, ptr %out, align 8, !dbg !280, !tbaa !10
  %finding_count302 = load i64, ptr %finding_count, align 8, !dbg !281, !tbaa !10
  %add303 = add i64 %finding_count302, 1, !dbg !281
  store i64 %add303, ptr %finding_count, align 8, !dbg !281, !tbaa !10
  %j304 = load i64, ptr %j, align 8, !dbg !264, !tbaa !10
  %add305 = add i64 %j304, 1, !dbg !264
  store i64 %add305, ptr %j, align 8, !dbg !264, !tbaa !10
  br label %while.cond195, !dbg !264

then310:                                          ; preds = %while.end197
  %out313 = load i64, ptr %out, align 8, !dbg !282, !tbaa !10
  %istr314 = call i64 @__vela_i64_to_string(i64 %out313), !dbg !282
  %concat315 = call i64 @__vela_string_concat(i64 %istr314, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !282
  store i64 %concat315, ptr %out, align 8, !dbg !282, !tbaa !10
  br label %merge312, !dbg !282

else311:                                          ; preds = %while.end197
  br label %merge312, !dbg !282

merge312:                                         ; preds = %else311, %then310
  %ifval316 = phi i64 [ %concat315, %then310 ], [ 0, %else311 ], !dbg !282
  %out317 = load i64, ptr %out, align 8, !dbg !283, !tbaa !10
  %istr318 = call i64 @__vela_i64_to_string(i64 %out317), !dbg !283
  %concat319 = call i64 @__vela_string_concat(i64 %istr318, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !283
  store i64 %concat319, ptr %out, align 8, !dbg !283, !tbaa !10
  %out320 = load i64, ptr %out, align 8, !dbg !284, !tbaa !10
  %istr321 = call i64 @__vela_i64_to_string(i64 %out320), !dbg !284
  %concat322 = call i64 @__vela_string_concat(i64 %istr321, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !284
  store i64 %concat322, ptr %out, align 8, !dbg !284, !tbaa !10
  %out323 = load i64, ptr %out, align 8, !dbg !285, !tbaa !10
  ret i64 %out323, !dbg !285
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/audit/audit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "match_found", scope: !2, file: !1, line: 10, type: !7)
!9 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 11, type: !7)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 7, column: 40, scope: !2)
!15 = !DILocation(line: 8, column: 5, scope: !2)
!16 = !DILocation(line: 8, scope: !2)
!17 = !DILocation(line: 9, column: 5, scope: !2)
!18 = !DILocation(line: 10, column: 9, scope: !2)
!19 = !DILocation(line: 10, scope: !2)
!20 = !DILocation(line: 11, column: 9, scope: !2)
!21 = !DILocation(line: 11, scope: !2)
!22 = !DILocation(line: 12, column: 9, scope: !2)
!23 = !DILocation(line: 19, column: 5, scope: !2)
!24 = !DILocation(line: 14, column: 15, scope: !2)
!25 = !DILocation(line: 13, column: 59, scope: !2)
!26 = !DILocation(line: 16, column: 26, scope: !2)
!27 = !DILocation(line: 17, column: 11, scope: !2)
!28 = distinct !DISubprogram(name: "audit_escape_json", linkageName: "audit_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32}
!30 = !DILocalVariable(name: "out", scope: !28, file: !1, line: 22, type: !7)
!31 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 23, type: !7)
!32 = !DILocalVariable(name: "b", scope: !28, file: !1, line: 25, type: !7)
!33 = !DILocation(line: 22, column: 5, scope: !28)
!34 = !DILocation(line: 22, scope: !28)
!35 = !DILocation(line: 23, column: 5, scope: !28)
!36 = !DILocation(line: 23, scope: !28)
!37 = !DILocation(line: 24, column: 5, scope: !28)
!38 = !DILocation(line: 25, column: 9, scope: !28)
!39 = !DILocation(line: 25, scope: !28)
!40 = !DILocation(line: 34, column: 5, scope: !28)
!41 = !DILocation(line: 26, column: 26, scope: !28)
!42 = !DILocation(line: 31, column: 20, scope: !28)
!43 = !DILocation(line: 32, column: 11, scope: !28)
!44 = !DILocation(line: 27, column: 31, scope: !28)
!45 = !DILocation(line: 28, column: 31, scope: !28)
!46 = !DILocation(line: 29, column: 30, scope: !28)
!47 = !DILocation(line: 30, column: 31, scope: !28)
!48 = distinct !DISubprogram(name: "create_audit_config", linkageName: "create_audit_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 69, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "create_audit_report", linkageName: "create_audit_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 77, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "audit_trust_name", linkageName: "audit_trust_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 89, column: 21, scope: !52)
!54 = !DILocation(line: 90, column: 21, scope: !52)
!55 = !DILocation(line: 91, column: 21, scope: !52)
!56 = !DILocation(line: 92, column: 5, scope: !52)
!57 = distinct !DISubprogram(name: "audit_trust_from_name", linkageName: "audit_trust_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 95, column: 29, scope: !57)
!59 = !DILocation(line: 96, column: 28, scope: !57)
!60 = !DILocation(line: 97, column: 24, scope: !57)
!61 = !DILocation(line: 98, column: 5, scope: !57)
!62 = distinct !DISubprogram(name: "severity_name", linkageName: "severity_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 101, column: 19, scope: !62)
!64 = !DILocation(line: 102, column: 19, scope: !62)
!65 = !DILocation(line: 103, column: 19, scope: !62)
!66 = !DILocation(line: 104, column: 5, scope: !62)
!67 = distinct !DISubprogram(name: "extract_reason", linkageName: "extract_reason", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71}
!69 = !DILocalVariable(name: "first_quote", scope: !67, file: !1, line: 108, type: !7)
!70 = !DILocalVariable(name: "found_quote", scope: !67, file: !1, line: 109, type: !7)
!71 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 110, type: !7)
!72 = !DILocation(line: 107, column: 47, scope: !67)
!73 = !DILocation(line: 108, column: 5, scope: !67)
!74 = !DILocation(line: 108, scope: !67)
!75 = !DILocation(line: 109, column: 5, scope: !67)
!76 = !DILocation(line: 109, scope: !67)
!77 = !DILocation(line: 110, column: 5, scope: !67)
!78 = !DILocation(line: 110, scope: !67)
!79 = !DILocation(line: 111, column: 5, scope: !67)
!80 = !DILocation(line: 122, column: 5, scope: !67)
!81 = !DILocation(line: 117, column: 17, scope: !67)
!82 = !DILocation(line: 120, column: 11, scope: !67)
!83 = !DILocation(line: 114, column: 29, scope: !67)
!84 = !DILocation(line: 115, column: 29, scope: !67)
!85 = distinct !DISubprogram(name: "parse_trust_annotation", linkageName: "parse_trust_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88}
!87 = !DILocalVariable(name: "level", scope: !85, file: !1, line: 125, type: !7)
!88 = !DILocalVariable(name: "reason", scope: !85, file: !1, line: 129, type: !7)
!89 = !DILocation(line: 125, column: 5, scope: !85)
!90 = !DILocation(line: 125, scope: !85)
!91 = !DILocation(line: 126, column: 57, scope: !85)
!92 = !DILocation(line: 127, column: 56, scope: !85)
!93 = !DILocation(line: 128, column: 52, scope: !85)
!94 = !DILocation(line: 129, column: 5, scope: !85)
!95 = !DILocation(line: 129, scope: !85)
!96 = !DILocation(line: 131, column: 16, scope: !85)
!97 = !DILocation(line: 133, column: 5, scope: !85)
!98 = distinct !DISubprogram(name: "scan_line_for_trust", linkageName: "scan_line_for_trust", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100}
!100 = !DILocalVariable(name: "parsed", scope: !98, file: !1, line: 142, type: !7)
!101 = !DILocation(line: 142, column: 5, scope: !98)
!102 = !DILocation(line: 142, scope: !98)
!103 = !DILocation(line: 143, column: 5, scope: !98)
!104 = distinct !DISubprogram(name: "audit_add_block", linkageName: "audit_add_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 153, column: 32, scope: !104)
!106 = !DILocation(line: 155, column: 29, scope: !104)
!107 = !DILocation(line: 158, column: 29, scope: !104)
!108 = !DILocation(line: 161, column: 29, scope: !104)
!109 = distinct !DISubprogram(name: "check_missing_reasons", linkageName: "check_missing_reasons", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "i", scope: !109, file: !1, line: 165, type: !7)
!112 = !DILocalVariable(name: "block", scope: !109, file: !1, line: 167, type: !7)
!113 = !DILocalVariable(name: "lvl", scope: !109, file: !1, line: 170, type: !7)
!114 = !DILocation(line: 165, column: 5, scope: !109)
!115 = !DILocation(line: 165, scope: !109)
!116 = !DILocation(line: 166, column: 5, scope: !109)
!117 = !DILocation(line: 167, column: 9, scope: !109)
!118 = !DILocation(line: 167, scope: !109)
!119 = !DILocation(line: 179, column: 11, scope: !109)
!120 = !DILocation(line: 169, column: 41, scope: !109)
!121 = !DILocation(line: 170, column: 13, scope: !109)
!122 = !DILocation(line: 170, scope: !109)
!123 = distinct !DISubprogram(name: "check_ffi_without_wrapper", linkageName: "check_ffi_without_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "i", scope: !123, file: !1, line: 183, type: !7)
!126 = !DILocalVariable(name: "block", scope: !123, file: !1, line: 185, type: !7)
!127 = !DILocation(line: 183, column: 5, scope: !123)
!128 = !DILocation(line: 183, scope: !123)
!129 = !DILocation(line: 184, column: 5, scope: !123)
!130 = !DILocation(line: 185, column: 9, scope: !123)
!131 = !DILocation(line: 185, scope: !123)
!132 = !DILocation(line: 197, column: 11, scope: !123)
!133 = distinct !DISubprogram(name: "audit_filter_level", linkageName: "audit_filter_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137}
!135 = !DILocalVariable(name: "result", scope: !133, file: !1, line: 201, type: !7)
!136 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 202, type: !7)
!137 = !DILocalVariable(name: "block", scope: !133, file: !1, line: 204, type: !7)
!138 = !DILocation(line: 201, column: 5, scope: !133)
!139 = !DILocation(line: 201, scope: !133)
!140 = !DILocation(line: 202, column: 5, scope: !133)
!141 = !DILocation(line: 202, scope: !133)
!142 = !DILocation(line: 203, column: 5, scope: !133)
!143 = !DILocation(line: 204, column: 9, scope: !133)
!144 = !DILocation(line: 204, scope: !133)
!145 = !DILocation(line: 210, column: 5, scope: !133)
!146 = !DILocation(line: 208, column: 11, scope: !133)
!147 = distinct !DISubprogram(name: "format_block_summary", linkageName: "format_block_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "lvl", scope: !147, file: !1, line: 213, type: !7)
!150 = !DILocation(line: 213, column: 5, scope: !147)
!151 = !DILocation(line: 213, scope: !147)
!152 = !DILocation(line: 215, column: 9, scope: !147)
!153 = !DILocation(line: 217, column: 5, scope: !147)
!154 = distinct !DISubprogram(name: "validate_audit_config", linkageName: "validate_audit_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 220, column: 37, scope: !154)
!156 = !DILocation(line: 221, column: 37, scope: !154)
!157 = !DILocation(line: 222, column: 35, scope: !154)
!158 = !DILocation(line: 223, column: 35, scope: !154)
!159 = !DILocation(line: 224, column: 5, scope: !154)
!160 = distinct !DISubprogram(name: "audit_format_text", linkageName: "audit_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168}
!162 = !DILocalVariable(name: "out", scope: !160, file: !1, line: 227, type: !7)
!163 = !DILocalVariable(name: "i", scope: !160, file: !1, line: 236, type: !7)
!164 = !DILocalVariable(name: "block", scope: !160, file: !1, line: 238, type: !7)
!165 = !DILocalVariable(name: "summary", scope: !160, file: !1, line: 240, type: !7)
!166 = !DILocalVariable(name: "j", scope: !160, file: !1, line: 250, type: !7)
!167 = !DILocalVariable(name: "f", scope: !160, file: !1, line: 252, type: !7)
!168 = !DILocalVariable(name: "sev", scope: !160, file: !1, line: 253, type: !7)
!169 = !DILocation(line: 227, column: 5, scope: !160)
!170 = !DILocation(line: 227, scope: !160)
!171 = !DILocation(line: 229, column: 13, scope: !160)
!172 = !DILocation(line: 230, column: 13, scope: !160)
!173 = !DILocation(line: 231, column: 13, scope: !160)
!174 = !DILocation(line: 232, column: 13, scope: !160)
!175 = !DILocation(line: 233, column: 13, scope: !160)
!176 = !DILocation(line: 234, column: 13, scope: !160)
!177 = !DILocation(line: 236, column: 5, scope: !160)
!178 = !DILocation(line: 236, scope: !160)
!179 = !DILocation(line: 237, column: 5, scope: !160)
!180 = !DILocation(line: 238, column: 9, scope: !160)
!181 = !DILocation(line: 238, scope: !160)
!182 = !DILocation(line: 250, column: 5, scope: !160)
!183 = !DILocation(line: 250, scope: !160)
!184 = !DILocation(line: 251, column: 5, scope: !160)
!185 = !DILocation(line: 240, column: 13, scope: !160)
!186 = !DILocation(line: 240, scope: !160)
!187 = !DILocation(line: 241, column: 17, scope: !160)
!188 = !DILocation(line: 244, column: 25, scope: !160)
!189 = !DILocation(line: 248, column: 11, scope: !160)
!190 = !DILocation(line: 252, column: 9, scope: !160)
!191 = !DILocation(line: 252, scope: !160)
!192 = !DILocation(line: 253, column: 9, scope: !160)
!193 = !DILocation(line: 253, scope: !160)
!194 = !DILocation(line: 254, column: 13, scope: !160)
!195 = !DILocation(line: 255, column: 13, scope: !160)
!196 = !DILocation(line: 256, column: 11, scope: !160)
!197 = !DILocation(line: 258, column: 5, scope: !160)
!198 = distinct !DISubprogram(name: "audit_format_json", linkageName: "audit_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216}
!200 = !DILocalVariable(name: "lb", scope: !198, file: !1, line: 261, type: !7)
!201 = !DILocalVariable(name: "rb", scope: !198, file: !1, line: 262, type: !7)
!202 = !DILocalVariable(name: "q", scope: !198, file: !1, line: 263, type: !7)
!203 = !DILocalVariable(name: "out", scope: !198, file: !1, line: 266, type: !7)
!204 = !DILocalVariable(name: "i", scope: !198, file: !1, line: 274, type: !7)
!205 = !DILocalVariable(name: "block_count", scope: !198, file: !1, line: 275, type: !7)
!206 = !DILocalVariable(name: "block", scope: !198, file: !1, line: 277, type: !7)
!207 = !DILocalVariable(name: "lvl", scope: !198, file: !1, line: 282, type: !7)
!208 = !DILocalVariable(name: "esc_file", scope: !198, file: !1, line: 283, type: !7)
!209 = !DILocalVariable(name: "esc_reason", scope: !198, file: !1, line: 284, type: !7)
!210 = !DILocalVariable(name: "j", scope: !198, file: !1, line: 300, type: !7)
!211 = !DILocalVariable(name: "finding_count", scope: !198, file: !1, line: 301, type: !7)
!212 = !DILocalVariable(name: "f", scope: !198, file: !1, line: 303, type: !7)
!213 = !DILocalVariable(name: "sev", scope: !198, file: !1, line: 307, type: !7)
!214 = !DILocalVariable(name: "esc_cat", scope: !198, file: !1, line: 308, type: !7)
!215 = !DILocalVariable(name: "esc_msg", scope: !198, file: !1, line: 309, type: !7)
!216 = !DILocalVariable(name: "esc_fp", scope: !198, file: !1, line: 310, type: !7)
!217 = !DILocation(line: 261, column: 5, scope: !198)
!218 = !DILocation(line: 261, scope: !198)
!219 = !DILocation(line: 262, column: 5, scope: !198)
!220 = !DILocation(line: 262, scope: !198)
!221 = !DILocation(line: 263, column: 5, scope: !198)
!222 = !DILocation(line: 263, scope: !198)
!223 = !DILocation(line: 266, column: 5, scope: !198)
!224 = !DILocation(line: 266, scope: !198)
!225 = !DILocation(line: 267, column: 9, scope: !198)
!226 = !DILocation(line: 268, column: 9, scope: !198)
!227 = !DILocation(line: 269, column: 9, scope: !198)
!228 = !DILocation(line: 270, column: 9, scope: !198)
!229 = !DILocation(line: 271, column: 9, scope: !198)
!230 = !DILocation(line: 272, column: 9, scope: !198)
!231 = !DILocation(line: 273, column: 9, scope: !198)
!232 = !DILocation(line: 274, column: 5, scope: !198)
!233 = !DILocation(line: 274, scope: !198)
!234 = !DILocation(line: 275, column: 5, scope: !198)
!235 = !DILocation(line: 275, scope: !198)
!236 = !DILocation(line: 276, column: 5, scope: !198)
!237 = !DILocation(line: 277, column: 9, scope: !198)
!238 = !DILocation(line: 277, scope: !198)
!239 = !DILocation(line: 293, column: 11, scope: !198)
!240 = !DILocation(line: 291, column: 25, scope: !198)
!241 = !DILocation(line: 280, column: 21, scope: !198)
!242 = !DILocation(line: 282, column: 13, scope: !198)
!243 = !DILocation(line: 282, scope: !198)
!244 = !DILocation(line: 283, column: 13, scope: !198)
!245 = !DILocation(line: 283, scope: !198)
!246 = !DILocation(line: 284, column: 13, scope: !198)
!247 = !DILocation(line: 284, scope: !198)
!248 = !DILocation(line: 285, column: 17, scope: !198)
!249 = !DILocation(line: 286, column: 17, scope: !198)
!250 = !DILocation(line: 287, column: 17, scope: !198)
!251 = !DILocation(line: 288, column: 17, scope: !198)
!252 = !DILocation(line: 289, column: 17, scope: !198)
!253 = !DILocation(line: 290, column: 17, scope: !198)
!254 = !DILocation(line: 296, column: 13, scope: !198)
!255 = !DILocation(line: 298, column: 9, scope: !198)
!256 = !DILocation(line: 299, column: 9, scope: !198)
!257 = !DILocation(line: 300, column: 5, scope: !198)
!258 = !DILocation(line: 300, scope: !198)
!259 = !DILocation(line: 301, column: 5, scope: !198)
!260 = !DILocation(line: 301, scope: !198)
!261 = !DILocation(line: 302, column: 5, scope: !198)
!262 = !DILocation(line: 303, column: 9, scope: !198)
!263 = !DILocation(line: 303, scope: !198)
!264 = !DILocation(line: 319, column: 11, scope: !198)
!265 = !DILocation(line: 305, column: 17, scope: !198)
!266 = !DILocation(line: 307, column: 9, scope: !198)
!267 = !DILocation(line: 307, scope: !198)
!268 = !DILocation(line: 308, column: 9, scope: !198)
!269 = !DILocation(line: 308, scope: !198)
!270 = !DILocation(line: 309, column: 9, scope: !198)
!271 = !DILocation(line: 309, scope: !198)
!272 = !DILocation(line: 310, column: 9, scope: !198)
!273 = !DILocation(line: 310, scope: !198)
!274 = !DILocation(line: 311, column: 13, scope: !198)
!275 = !DILocation(line: 312, column: 13, scope: !198)
!276 = !DILocation(line: 313, column: 13, scope: !198)
!277 = !DILocation(line: 314, column: 13, scope: !198)
!278 = !DILocation(line: 315, column: 13, scope: !198)
!279 = !DILocation(line: 316, column: 13, scope: !198)
!280 = !DILocation(line: 317, column: 13, scope: !198)
!281 = !DILocation(line: 318, column: 23, scope: !198)
!282 = !DILocation(line: 322, column: 13, scope: !198)
!283 = !DILocation(line: 324, column: 9, scope: !198)
!284 = !DILocation(line: 325, column: 9, scope: !198)
!285 = !DILocation(line: 326, column: 5, scope: !198)

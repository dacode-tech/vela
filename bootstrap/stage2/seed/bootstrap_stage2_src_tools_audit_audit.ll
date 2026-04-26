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
@.vstr.6 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"info\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.19 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"not unsafe(\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"trust(internal)\00" }>
@.vstr.23 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"trust(syscall)\00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"trust(ffi)\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unsafe(\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"missing-reason\00" }>
@.vstr.30 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"trust block at level \00" }>
@.vstr.31 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" has no reason\00" }>
@.vstr.32 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"ffi-no-wrapper\00" }>
@.vstr.33 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"FFI trust block not in a named wrapper function\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" trust(\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c") - \00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" trust(\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.40 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_trust_level must be >= 0\00" }>
@.vstr.41 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_trust_level must be <= 3\00" }>
@.vstr.42 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"output_format must be 0 or 1\00" }>
@.vstr.43 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"output_format must be 0 or 1\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"=== Vela Security Audit Report ===\0A\00" }>
@.vstr.46 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Files scanned: \00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"Total trust blocks: \00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.50 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  internal (level 1): \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.52 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  syscall  (level 2): \00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.54 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"  ffi      (level 3): \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.56 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Missing reasons: \00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.59 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"  reason: \00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  at \00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.73 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"total_unsafe_blocks\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.77 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"files_scanned\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.81 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"missing_reason_count\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.83 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.85 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level1_count\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.89 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level2_count\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.93 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"level3_count\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.95 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"blocks\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c": [\0A\00" }>
@.vstr.99 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.101 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.104 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.105 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.106 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.108 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.109 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.110 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.111 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"level\00" }>
@.vstr.112 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.113 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.114 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.115 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"reason\00" }>
@.vstr.116 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.118 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.120 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  ],\0A\00" }>
@.vstr.121 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.122 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"findings\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c": [\0A\00" }>
@.vstr.124 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.125 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.126 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.127 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.128 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.129 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.130 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.131 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.132 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"category\00" }>
@.vstr.133 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.134 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.135 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.136 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.137 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.138 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.139 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.140 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.141 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.142 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.143 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.144 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.145 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.146 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.147 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.148 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.149 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  ]\0A\00" }>

declare void @println(ptr)

define internal i1 @contains_substr(ptr %0, ptr %1) !dbg !2 {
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
  ret i1 false, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !12)
  br label %while.cond, !dbg !13

while.cond:                                       ; preds = %merge39, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !13
  %haystack6 = load ptr, ptr %haystack, align 8, !dbg !13
  %v.i647 = ptrtoint ptr %haystack6 to i64, !dbg !13
  %call8 = call i64 @len(i64 %v.i647), !dbg !13
  %needle9 = load ptr, ptr %needle, align 8, !dbg !13
  %v.i6410 = ptrtoint ptr %needle9 to i64, !dbg !13
  %call11 = call i64 @len(i64 %v.i6410), !dbg !13
  %sub = sub i64 %call8, %call11, !dbg !13
  %le = icmp sle i64 %i5, %sub, !dbg !13
  %le.i64 = zext i1 %le to i64, !dbg !13
  %cond12 = trunc i64 %le.i64 to i1, !dbg !13
  br i1 %cond12, label %while.body, label %while.end, !dbg !13

while.body:                                       ; preds = %while.cond
  %match_found = alloca i64, align 8, !dbg !14
  store i64 1, ptr %match_found, align 8, !dbg !14
    #dbg_declare(ptr %match_found, !8, !DIExpression(), !15)
  %j = alloca i64, align 8, !dbg !16
  store i64 0, ptr %j, align 8, !dbg !16
    #dbg_declare(ptr %j, !9, !DIExpression(), !17)
  br label %while.cond13, !dbg !18

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !19

while.cond13:                                     ; preds = %merge32, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !18
  %needle17 = load ptr, ptr %needle, align 8, !dbg !18
  %v.i6418 = ptrtoint ptr %needle17 to i64, !dbg !18
  %call19 = call i64 @len(i64 %v.i6418), !dbg !18
  %lt = icmp slt i64 %j16, %call19, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond20, label %while.body14, label %while.end15, !dbg !18

while.body14:                                     ; preds = %while.cond13
  %haystack21 = load ptr, ptr %haystack, align 8, !dbg !18
  %v.i6422 = ptrtoint ptr %haystack21 to i64, !dbg !18
  %i23 = load i64, ptr %i, align 8, !dbg !18
  %j24 = load i64, ptr %j, align 8, !dbg !18
  %add = add i64 %i23, %j24, !dbg !18
  %chr = call i64 @byte_at(i64 %v.i6422, i64 %add), !dbg !18
  %needle25 = load ptr, ptr %needle, align 8, !dbg !18
  %v.i6426 = ptrtoint ptr %needle25 to i64, !dbg !18
  %j27 = load i64, ptr %j, align 8, !dbg !18
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %j27), !dbg !18
  %ne = icmp ne i64 %chr, %chr28, !dbg !18
  %ne.i64 = zext i1 %ne to i64, !dbg !18
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !18
  br i1 %cond29, label %then30, label %else31, !dbg !18

while.end15:                                      ; preds = %while.cond13
  %match_found35 = load i64, ptr %match_found, align 8, !dbg !20
  %cond36 = trunc i64 %match_found35 to i1, !dbg !20
  br i1 %cond36, label %then37, label %else38, !dbg !20

then30:                                           ; preds = %while.body14
  store i64 0, ptr %match_found, align 8, !dbg !21
  br label %merge32, !dbg !21

else31:                                           ; preds = %while.body14
  br label %merge32, !dbg !21

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ 0, %then30 ], [ 0, %else31 ], !dbg !21
  %j33 = load i64, ptr %j, align 8, !dbg !20
  %add34 = add i64 %j33, 1, !dbg !20
  store i64 %add34, ptr %j, align 8, !dbg !20
  br label %while.cond13, !dbg !20

then37:                                           ; preds = %while.end15
  ret i1 true, !dbg !22

else38:                                           ; preds = %while.end15
  br label %merge39, !dbg !22

merge39:                                          ; preds = %else38
  %i40 = load i64, ptr %i, align 8, !dbg !23
  %add41 = add i64 %i40, 1, !dbg !23
  store i64 %add41, ptr %i, align 8, !dbg !23
  br label %while.cond, !dbg !23
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @audit_escape_json(ptr %0) !dbg !24 {
entry:
  %s = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %s, align 8, !dbg !19
  %out = alloca ptr, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !29
    #dbg_declare(ptr %out, !26, !DIExpression(), !30)
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
    #dbg_declare(ptr %i, !27, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !33
  %s2 = load ptr, ptr %s, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !33
  %call = call i64 @len(i64 %v.i64), !dbg !33
  %lt = icmp slt i64 %i1, %call, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !34
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !34
  %i5 = load i64, ptr %i, align 8, !dbg !34
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !34
  %b = alloca i64, align 8, !dbg !34
  store i64 %chr, ptr %b, align 8, !dbg !34
    #dbg_declare(ptr %b, !28, !DIExpression(), !35)
  %eq = icmp eq i64 %chr, 92, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond6, label %then, label %else, !dbg !34

while.end:                                        ; preds = %while.cond
  %out54 = load ptr, ptr %out, align 8, !dbg !36
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !36
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !37
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !37
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !37
  store i64 %concat.i64, ptr %out, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !37
  %eq.i649 = zext i1 %eq8 to i64, !dbg !37
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

merge:                                            ; preds = %merge13, %then
  %ifval52 = phi i64 [ %concat.i64, %then ], [ %ifval51, %merge13 ], !dbg !38
  %i53 = load i64, ptr %i, align 8, !dbg !39
  %add = add i64 %i53, 1, !dbg !39
  store i64 %add, ptr %i, align 8, !dbg !39
  br label %while.cond, !dbg !39

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !40
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !40
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !40
  store i64 %concat.i6416, ptr %out, align 8, !dbg !40
  br label %merge13, !dbg !40

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 13, !dbg !40
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !40
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !40
  br i1 %cond19, label %then20, label %else21, !dbg !40

merge13:                                          ; preds = %merge22, %then11
  %ifval51 = phi i64 [ %concat.i6416, %then11 ], [ %ifval50, %merge22 ], !dbg !38
  br label %merge, !dbg !38

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !41
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !41
  store i64 %concat.i6425, ptr %out, align 8, !dbg !41
  br label %merge22, !dbg !41

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 9, !dbg !41
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !41
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !41
  br i1 %cond28, label %then29, label %else30, !dbg !41

merge22:                                          ; preds = %merge31, %then20
  %ifval50 = phi i64 [ %concat.i6425, %then20 ], [ %ifval49, %merge31 ], !dbg !38
  br label %merge13, !dbg !38

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !42
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !42
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !42
  store i64 %concat.i6434, ptr %out, align 8, !dbg !42
  br label %merge31, !dbg !42

else30:                                           ; preds = %else21
  %eq35 = icmp eq i64 %chr, 34, !dbg !42
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !42
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !42
  br i1 %cond37, label %then38, label %else39, !dbg !42

merge31:                                          ; preds = %merge40, %then29
  %ifval49 = phi i64 [ %concat.i6434, %then29 ], [ %ifval, %merge40 ], !dbg !38
  br label %merge22, !dbg !38

then38:                                           ; preds = %else30
  %out41 = load ptr, ptr %out, align 8, !dbg !43
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !43
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !43
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !43
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !43
  store i64 %concat.i6445, ptr %out, align 8, !dbg !43
  br label %merge40, !dbg !43

else39:                                           ; preds = %else30
  %out46 = load ptr, ptr %out, align 8, !dbg !38
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !38
  store i64 %concat.i6448, ptr %out, align 8, !dbg !38
  br label %merge40, !dbg !38

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %concat.i6445, %then38 ], [ %concat.i6448, %else39 ], !dbg !38
  br label %merge31, !dbg !38
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @AuditConfig.__field_get_include_reasons(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %include_reasons = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %include_reasons, !dbg !36
}

define i64 @AuditConfig.__field_set_include_reasons(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditConfig.__field_get_include_stats(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %include_stats = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %include_stats, !dbg !36
}

define i64 @AuditConfig.__field_set_include_stats(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditConfig.__field_get_min_trust_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %min_trust_level = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %min_trust_level, !dbg !36
}

define i64 @AuditConfig.__field_set_min_trust_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditConfig.__field_get_output_format(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %output_format, !dbg !36
}

define i64 @AuditConfig.__field_set_output_format(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @TrustBlock.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %file_path, !dbg !36
}

define i64 @TrustBlock.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @TrustBlock.__field_get_line_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %line_num, !dbg !36
}

define i64 @TrustBlock.__field_set_line_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @TrustBlock.__field_get_trust_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %trust_level = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %trust_level, !dbg !36
}

define i64 @TrustBlock.__field_set_trust_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @TrustBlock.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %reason = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %reason, !dbg !36
}

define i64 @TrustBlock.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @TrustBlock.__field_get_function_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %function_name = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %function_name, !dbg !36
}

define i64 @TrustBlock.__field_set_function_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditFinding.__field_get_severity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %severity = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %severity, !dbg !36
}

define i64 @AuditFinding.__field_set_severity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditFinding.__field_get_category(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %category = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %category, !dbg !36
}

define i64 @AuditFinding.__field_set_category(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditFinding.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %message = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %message, !dbg !36
}

define i64 @AuditFinding.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditFinding.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %file_path, !dbg !36
}

define i64 @AuditFinding.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditFinding.__field_get_line_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %line_num = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %line_num, !dbg !36
}

define i64 @AuditFinding.__field_set_line_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %blocks = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %blocks, !dbg !36
}

define i64 @AuditReport.__field_set_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_findings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %findings = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %findings, !dbg !36
}

define i64 @AuditReport.__field_set_findings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_total_unsafe_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %total_unsafe_blocks = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %total_unsafe_blocks, !dbg !36
}

define i64 @AuditReport.__field_set_total_unsafe_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_level1_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %level1_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %level1_count, !dbg !36
}

define i64 @AuditReport.__field_set_level1_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_level2_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %level2_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %level2_count, !dbg !36
}

define i64 @AuditReport.__field_set_level2_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_level3_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  %level3_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %level3_count, !dbg !36
}

define i64 @AuditReport.__field_set_level3_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_files_scanned(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !36
  %files_scanned = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %files_scanned, !dbg !36
}

define i64 @AuditReport.__field_set_files_scanned(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @AuditReport.__field_get_missing_reason_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !36
  %missing_reason_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %missing_reason_count, !dbg !36
}

define i64 @AuditReport.__field_set_missing_reason_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define ptr @create_audit_config() !dbg !44 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 1, ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 1, ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 0, ptr %field3, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

declare noalias ptr @malloc(i32)

define ptr @create_audit_report() !dbg !46 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %call = call i64 @List.new(), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %call, ptr %field, align 8, !dbg !47
  %call1 = call i64 @List.new(), !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %call1, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 0, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 0, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 0, ptr %field7, align 8, !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !47
  store i64 0, ptr %field8, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

declare i64 @List.new()

define ptr @audit_trust_name(i64 %0) !dbg !48 {
entry:
  %level = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %level, align 8, !dbg !47
  %level1 = load i64, ptr %level, align 8, !dbg !47
  %eq = icmp eq i64 %level1, 1, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %level2 = load i64, ptr %level, align 8, !dbg !49
  %eq3 = icmp eq i64 %level2, 2, !dbg !49
  %eq.i644 = zext i1 %eq3 to i64, !dbg !49
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !49
  br i1 %cond5, label %then6, label %else7, !dbg !49

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !50

else7:                                            ; preds = %merge
  br label %merge8, !dbg !50

merge8:                                           ; preds = %else7
  %level9 = load i64, ptr %level, align 8, !dbg !50
  %eq10 = icmp eq i64 %level9, 3, !dbg !50
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !50
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !50
  br i1 %cond12, label %then13, label %else14, !dbg !50

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !51

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !51

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !52
}

define i64 @audit_trust_from_name(ptr %0) !dbg !53 {
entry:
  %name = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %name, align 8, !dbg !52
  %name1 = load ptr, ptr %name, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !52
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !52
  %cond = trunc i64 %streq to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 1, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !54
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !54
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !54
  %cond5 = trunc i64 %streq4 to i1, !dbg !54
  br i1 %cond5, label %then6, label %else7, !dbg !54

then6:                                            ; preds = %merge
  ret i64 2, !dbg !55

else7:                                            ; preds = %merge
  br label %merge8, !dbg !55

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !55
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !55
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !55
  %cond12 = trunc i64 %streq11 to i1, !dbg !55
  br i1 %cond12, label %then13, label %else14, !dbg !55

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !56

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !56

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !57
}

declare i64 @str_eq(ptr, ptr)

define ptr @severity_name(i64 %0) !dbg !58 {
entry:
  %sev = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %sev, align 8, !dbg !57
  %sev1 = load i64, ptr %sev, align 8, !dbg !57
  %eq = icmp eq i64 %sev1, 0, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %sev2 = load i64, ptr %sev, align 8, !dbg !59
  %eq3 = icmp eq i64 %sev2, 1, !dbg !59
  %eq.i644 = zext i1 %eq3 to i64, !dbg !59
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !59
  br i1 %cond5, label %then6, label %else7, !dbg !59

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !60

else7:                                            ; preds = %merge
  br label %merge8, !dbg !60

merge8:                                           ; preds = %else7
  %sev9 = load i64, ptr %sev, align 8, !dbg !60
  %eq10 = icmp eq i64 %sev9, 2, !dbg !60
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !60
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !60
  br i1 %cond12, label %then13, label %else14, !dbg !60

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !61

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !61

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !62
}

define ptr @extract_reason(ptr %0) !dbg !63 {
entry:
  %line = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %line, align 8, !dbg !62
  %line1 = load ptr, ptr %line, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !62
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %call = call i1 @contains_substr(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !62
  %p.nat = zext i1 %call to i64, !dbg !62
  %cond = trunc i64 %p.nat to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %first_quote = alloca i64, align 8, !dbg !69
  store i64 0, ptr %first_quote, align 8, !dbg !69
    #dbg_declare(ptr %first_quote, !65, !DIExpression(), !70)
  %found_quote = alloca i64, align 8, !dbg !71
  store i64 0, ptr %found_quote, align 8, !dbg !71
    #dbg_declare(ptr %found_quote, !66, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !67, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !75
  %line3 = load ptr, ptr %line, align 8, !dbg !75
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !75
  %call5 = call i64 @len(i64 %v.i644), !dbg !75
  %lt = icmp slt i64 %i2, %call5, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond6, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %line7 = load ptr, ptr %line, align 8, !dbg !75
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !75
  %i9 = load i64, ptr %i, align 8, !dbg !75
  %chr = call i64 @byte_at(i64 %v.i648, i64 %i9), !dbg !75
  %eq = icmp eq i64 %chr, 34, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond10, label %then11, label %else12, !dbg !75

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !76

then11:                                           ; preds = %while.body
  %found_quote14 = load i64, ptr %found_quote, align 8, !dbg !75
  %not.cmp = icmp eq i64 %found_quote14, 0, !dbg !75
  %not = zext i1 %not.cmp to i64, !dbg !75
  %cond15 = trunc i64 %not to i1, !dbg !75
  br i1 %cond15, label %then16, label %else17, !dbg !75

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !77

merge13:                                          ; preds = %else12, %merge18
  %ifval = phi i64 [ 1, %merge18 ], [ 0, %else12 ], !dbg !77
  %i25 = load i64, ptr %i, align 8, !dbg !78
  %add26 = add i64 %i25, 1, !dbg !78
  store i64 %add26, ptr %i, align 8, !dbg !78
  br label %while.cond, !dbg !78

then16:                                           ; preds = %then11
  %i19 = load i64, ptr %i, align 8, !dbg !79
  %add = add i64 %i19, 1, !dbg !79
  store i64 %add, ptr %first_quote, align 8, !dbg !79
  store i64 1, ptr %found_quote, align 8, !dbg !80
  br label %merge18, !dbg !80

else17:                                           ; preds = %then11
  %line20 = load ptr, ptr %line, align 8, !dbg !77
  %v.i6421 = ptrtoint ptr %line20 to i64, !dbg !77
  %first_quote22 = load i64, ptr %first_quote, align 8, !dbg !77
  %i23 = load i64, ptr %i, align 8, !dbg !77
  %call24 = call ptr @slice(i64 %v.i6421, i64 %first_quote22, i64 %i23), !dbg !77
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !77
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !77
  ret ptr %ret.ptr, !dbg !77

merge18:                                          ; preds = %then16
  br label %merge13, !dbg !77
}

declare ptr @slice(ptr, i64, i64)

define ptr @parse_trust_annotation(ptr %0) !dbg !81 {
entry:
  %line = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %line, align 8, !dbg !76
  %level = alloca i64, align 8, !dbg !85
  store i64 0, ptr %level, align 8, !dbg !85
    #dbg_declare(ptr %level, !83, !DIExpression(), !86)
  %line1 = load ptr, ptr %line, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !85
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %call = call i1 @contains_substr(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %p.nat = zext i1 %call to i64, !dbg !85
  %cond = trunc i64 %p.nat to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  store i64 1, ptr %level, align 8, !dbg !87
  br label %merge, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !87
  %line2 = load ptr, ptr %line, align 8, !dbg !87
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !87
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !87
  %call5 = call i1 @contains_substr(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !87
  %p.nat6 = zext i1 %call5 to i64, !dbg !87
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !87
  br i1 %cond7, label %then8, label %else9, !dbg !87

then8:                                            ; preds = %merge
  store i64 2, ptr %level, align 8, !dbg !88
  br label %merge10, !dbg !88

else9:                                            ; preds = %merge
  br label %merge10, !dbg !88

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 2, %then8 ], [ 0, %else9 ], !dbg !88
  %line12 = load ptr, ptr %line, align 8, !dbg !88
  %v.i6413 = ptrtoint ptr %line12 to i64, !dbg !88
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !88
  %call15 = call i1 @contains_substr(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %p.nat16 = zext i1 %call15 to i64, !dbg !88
  %cond17 = trunc i64 %p.nat16 to i1, !dbg !88
  br i1 %cond17, label %then18, label %else19, !dbg !88

then18:                                           ; preds = %merge10
  store i64 3, ptr %level, align 8, !dbg !89
  br label %merge20, !dbg !89

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !89

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 3, %then18 ], [ 0, %else19 ], !dbg !89
  %reason = alloca ptr, align 8, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !90
    #dbg_declare(ptr %reason, !84, !DIExpression(), !91)
  %line22 = load ptr, ptr %line, align 8, !dbg !90
  %v.i6423 = ptrtoint ptr %line22 to i64, !dbg !90
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !90
  %call25 = call i1 @contains_substr(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %p.nat26 = zext i1 %call25 to i64, !dbg !90
  %cond27 = trunc i64 %p.nat26 to i1, !dbg !90
  br i1 %cond27, label %then28, label %else29, !dbg !90

then28:                                           ; preds = %merge20
  %line31 = load ptr, ptr %line, align 8, !dbg !92
  %v.i6432 = ptrtoint ptr %line31 to i64, !dbg !92
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !92
  %call34 = call ptr @extract_reason(ptr %a.ptr33), !dbg !92
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !92
  store i64 %r.nat, ptr %reason, align 8, !dbg !92
  br label %merge30, !dbg !92

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !92

merge30:                                          ; preds = %else29, %then28
  %ifval35 = phi i64 [ %r.nat, %then28 ], [ 0, %else29 ], !dbg !92
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !93
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 0, ptr %field36, align 8, !dbg !93
  %level37 = load i64, ptr %level, align 8, !dbg !93
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !93
  store i64 %level37, ptr %field38, align 8, !dbg !93
  %reason39 = load ptr, ptr %reason, align 8, !dbg !93
  %v.i6440 = ptrtoint ptr %reason39 to i64, !dbg !93
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !93
  store i64 %v.i6440, ptr %field41, align 8, !dbg !93
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !93
  ret ptr %ret.ptr, !dbg !93
}

define ptr @scan_line_for_trust(ptr %0, ptr %1, i64 %2) !dbg !94 {
entry:
  %line = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %line, align 8, !dbg !93
  %file_path = alloca ptr, align 8, !dbg !93
  store ptr %1, ptr %file_path, align 8, !dbg !93
  %line_num = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %line_num, align 8, !dbg !93
  %parsed = alloca ptr, align 8, !dbg !97
  %line1 = load ptr, ptr %line, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !97
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %call = call ptr @parse_trust_annotation(ptr %a.ptr), !dbg !97
  %r.nat = ptrtoint ptr %call to i64, !dbg !97
  store i64 %r.nat, ptr %parsed, align 8, !dbg !97
    #dbg_declare(ptr %parsed, !96, !DIExpression(), !98)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %file_path2 = load ptr, ptr %file_path, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %file_path2 to i64, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 %v.i643, ptr %field, align 8, !dbg !99
  %line_num4 = load i64, ptr %line_num, align 8, !dbg !99
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 %line_num4, ptr %field5, align 8, !dbg !99
  %parsed6 = load ptr, ptr %parsed, align 8, !dbg !99
  %v.i647 = ptrtoint ptr %parsed6 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !99
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %trust_level = load i64, ptr %field8, align 8, !dbg !99
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %trust_level, ptr %field9, align 8, !dbg !99
  %parsed10 = load ptr, ptr %parsed, align 8, !dbg !99
  %v.i6411 = ptrtoint ptr %parsed10 to i64, !dbg !99
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !99
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !99
  %reason = load i64, ptr %field13, align 8, !dbg !99
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !99
  store i64 %reason, ptr %field14, align 8, !dbg !99
  %parsed15 = load ptr, ptr %parsed, align 8, !dbg !99
  %v.i6416 = ptrtoint ptr %parsed15 to i64, !dbg !99
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !99
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !99
  %function_name = load i64, ptr %field18, align 8, !dbg !99
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !99
  store i64 %function_name, ptr %field19, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !99
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99
}

define void @audit_add_block(ptr %0, ptr %1) !dbg !100 {
entry:
  %report = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %report, align 8, !dbg !99
  %block = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %block, align 8, !dbg !99
  %report1 = load ptr, ptr %report, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %report1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %blocks = load i64, ptr %field, align 8, !dbg !99
  %block2 = load ptr, ptr %block, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %block2 to i64, !dbg !99
  %call = call i64 @List.push(i64 %blocks, i64 %v.i643), !dbg !99
  %report4 = load ptr, ptr %report, align 8, !dbg !101
  %v.i645 = ptrtoint ptr %report4 to i64, !dbg !101
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !101
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !101
  %total_unsafe_blocks = load i64, ptr %field7, align 8, !dbg !101
  %add = add i64 %total_unsafe_blocks, 1, !dbg !101
  %report8 = load ptr, ptr %report, align 8, !dbg !101
  %v.i649 = ptrtoint ptr %report8 to i64, !dbg !101
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !101
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !101
  store i64 %add, ptr %field11, align 8, !dbg !101
  %block12 = load ptr, ptr %block, align 8, !dbg !101
  %v.i6413 = ptrtoint ptr %block12 to i64, !dbg !101
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !101
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !101
  %trust_level = load i64, ptr %field15, align 8, !dbg !101
  %eq = icmp eq i64 %trust_level, 1, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  %report16 = load ptr, ptr %report, align 8, !dbg !102
  %v.i6417 = ptrtoint ptr %report16 to i64, !dbg !102
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !102
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !102
  %level1_count = load i64, ptr %field19, align 8, !dbg !102
  %add20 = add i64 %level1_count, 1, !dbg !102
  %report21 = load ptr, ptr %report, align 8, !dbg !102
  %v.i6422 = ptrtoint ptr %report21 to i64, !dbg !102
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !102
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !102
  store i64 %add20, ptr %field24, align 8, !dbg !102
  br label %merge, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add20, %then ], [ 0, %else ], !dbg !102
  %block25 = load ptr, ptr %block, align 8, !dbg !102
  %v.i6426 = ptrtoint ptr %block25 to i64, !dbg !102
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !102
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !102
  %trust_level29 = load i64, ptr %field28, align 8, !dbg !102
  %eq30 = icmp eq i64 %trust_level29, 2, !dbg !102
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !102
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !102
  br i1 %cond32, label %then33, label %else34, !dbg !102

then33:                                           ; preds = %merge
  %report36 = load ptr, ptr %report, align 8, !dbg !103
  %v.i6437 = ptrtoint ptr %report36 to i64, !dbg !103
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !103
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !103
  %level2_count = load i64, ptr %field39, align 8, !dbg !103
  %add40 = add i64 %level2_count, 1, !dbg !103
  %report41 = load ptr, ptr %report, align 8, !dbg !103
  %v.i6442 = ptrtoint ptr %report41 to i64, !dbg !103
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !103
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !103
  store i64 %add40, ptr %field44, align 8, !dbg !103
  br label %merge35, !dbg !103

else34:                                           ; preds = %merge
  br label %merge35, !dbg !103

merge35:                                          ; preds = %else34, %then33
  %ifval45 = phi i64 [ %add40, %then33 ], [ 0, %else34 ], !dbg !103
  %block46 = load ptr, ptr %block, align 8, !dbg !103
  %v.i6447 = ptrtoint ptr %block46 to i64, !dbg !103
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !103
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !103
  %trust_level50 = load i64, ptr %field49, align 8, !dbg !103
  %eq51 = icmp eq i64 %trust_level50, 3, !dbg !103
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !103
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !103
  br i1 %cond53, label %then54, label %else55, !dbg !103

then54:                                           ; preds = %merge35
  %report57 = load ptr, ptr %report, align 8, !dbg !104
  %v.i6458 = ptrtoint ptr %report57 to i64, !dbg !104
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !104
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !104
  %level3_count = load i64, ptr %field60, align 8, !dbg !104
  %add61 = add i64 %level3_count, 1, !dbg !104
  %report62 = load ptr, ptr %report, align 8, !dbg !104
  %v.i6463 = ptrtoint ptr %report62 to i64, !dbg !104
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !104
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 5, !dbg !104
  store i64 %add61, ptr %field65, align 8, !dbg !104
  br label %merge56, !dbg !104

else55:                                           ; preds = %merge35
  br label %merge56, !dbg !104

merge56:                                          ; preds = %else55, %then54
  %ifval66 = phi i64 [ %add61, %then54 ], [ 0, %else55 ], !dbg !104
  ret void, !dbg !104
}

declare i64 @List.push(i64, i64)

define void @check_missing_reasons(ptr %0) !dbg !105 {
entry:
  %report = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %report, align 8, !dbg !104
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110
    #dbg_declare(ptr %i, !107, !DIExpression(), !111)
  br label %while.cond, !dbg !112

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !112
  %report2 = load ptr, ptr %report, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %report2 to i64, !dbg !112
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !112
  %blocks = load i64, ptr %field, align 8, !dbg !112
  %call = call i64 @List.len(i64 %blocks), !dbg !112
  %lt = icmp slt i64 %i1, %call, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %while.body, label %while.end, !dbg !112

while.body:                                       ; preds = %while.cond
  %report3 = load ptr, ptr %report, align 8, !dbg !113
  %v.i644 = ptrtoint ptr %report3 to i64, !dbg !113
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !113
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !113
  %blocks7 = load i64, ptr %field6, align 8, !dbg !113
  %i8 = load i64, ptr %i, align 8, !dbg !113
  %idx = call i64 @List.__index(i64 %blocks7, i64 %i8), !dbg !113
  %block = alloca i64, align 8, !dbg !113
  store i64 %idx, ptr %block, align 8, !dbg !113
    #dbg_declare(ptr %block, !108, !DIExpression(), !114)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !113
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !113
  %reason = load i64, ptr %field10, align 8, !dbg !113
  %call11 = call i64 @len(i64 %reason), !dbg !113
  %eq = icmp eq i64 %call11, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond12, label %then, label %else, !dbg !113

while.end:                                        ; preds = %while.cond
  ret void, !dbg !115

then:                                             ; preds = %while.body
  %report13 = load ptr, ptr %report, align 8, !dbg !116
  %v.i6414 = ptrtoint ptr %report13 to i64, !dbg !116
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !116
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 7, !dbg !116
  %missing_reason_count = load i64, ptr %field16, align 8, !dbg !116
  %add = add i64 %missing_reason_count, 1, !dbg !116
  %report17 = load ptr, ptr %report, align 8, !dbg !116
  %v.i6418 = ptrtoint ptr %report17 to i64, !dbg !116
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !116
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !116
  store i64 %add, ptr %field20, align 8, !dbg !116
  %s.ptr21 = inttoptr i64 %idx to ptr, !dbg !117
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !117
  %trust_level = load i64, ptr %field22, align 8, !dbg !117
  %call23 = call ptr @audit_trust_name(i64 %trust_level), !dbg !117
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !117
  %lvl = alloca i64, align 8, !dbg !117
  store i64 %r.nat, ptr %lvl, align 8, !dbg !117
    #dbg_declare(ptr %lvl, !109, !DIExpression(), !118)
  %report24 = load ptr, ptr %report, align 8, !dbg !117
  %v.i6425 = ptrtoint ptr %report24 to i64, !dbg !117
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !117
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !117
  %findings = load i64, ptr %field27, align 8, !dbg !117
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !117
  store i64 1, ptr %field28, align 8, !dbg !117
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field29, align 8, !dbg !117
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %r.nat), !dbg !117
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !117
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !117
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !117
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !117
  store i64 %concat.i6431, ptr %field32, align 8, !dbg !117
  %s.ptr33 = inttoptr i64 %idx to ptr, !dbg !117
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !117
  %file_path = load i64, ptr %field34, align 8, !dbg !117
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !117
  store i64 %file_path, ptr %field35, align 8, !dbg !117
  %s.ptr36 = inttoptr i64 %idx to ptr, !dbg !117
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !117
  %line_num = load i64, ptr %field37, align 8, !dbg !117
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !117
  store i64 %line_num, ptr %field38, align 8, !dbg !117
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !117
  %call39 = call i64 @List.push(i64 %findings, i64 %struct.i64), !dbg !117
  br label %merge, !dbg !117

else:                                             ; preds = %while.body
  br label %merge, !dbg !117

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call39, %then ], [ 0, %else ], !dbg !117
  %i40 = load i64, ptr %i, align 8, !dbg !115
  %add41 = add i64 %i40, 1, !dbg !115
  store i64 %add41, ptr %i, align 8, !dbg !115
  br label %while.cond, !dbg !115
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define void @check_ffi_without_wrapper(ptr %0) !dbg !119 {
entry:
  %report = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %report, align 8, !dbg !115
  %i = alloca i64, align 8, !dbg !123
  store i64 0, ptr %i, align 8, !dbg !123
    #dbg_declare(ptr %i, !121, !DIExpression(), !124)
  br label %while.cond, !dbg !125

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !125
  %report2 = load ptr, ptr %report, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %report2 to i64, !dbg !125
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %blocks = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @List.len(i64 %blocks), !dbg !125
  %lt = icmp slt i64 %i1, %call, !dbg !125
  %lt.i64 = zext i1 %lt to i64, !dbg !125
  %cond = trunc i64 %lt.i64 to i1, !dbg !125
  br i1 %cond, label %while.body, label %while.end, !dbg !125

while.body:                                       ; preds = %while.cond
  %report3 = load ptr, ptr %report, align 8, !dbg !126
  %v.i644 = ptrtoint ptr %report3 to i64, !dbg !126
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !126
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !126
  %blocks7 = load i64, ptr %field6, align 8, !dbg !126
  %i8 = load i64, ptr %i, align 8, !dbg !126
  %idx = call i64 @List.__index(i64 %blocks7, i64 %i8), !dbg !126
  %block = alloca i64, align 8, !dbg !126
  store i64 %idx, ptr %block, align 8, !dbg !126
    #dbg_declare(ptr %block, !122, !DIExpression(), !127)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !126
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !126
  %trust_level = load i64, ptr %field10, align 8, !dbg !126
  %eq = icmp eq i64 %trust_level, 3, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond11, label %then, label %else, !dbg !126

while.end:                                        ; preds = %while.cond
  ret void, !dbg !128

then:                                             ; preds = %while.body
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !126
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !126
  %function_name = load i64, ptr %field13, align 8, !dbg !126
  %call14 = call i64 @len(i64 %function_name), !dbg !126
  %eq15 = icmp eq i64 %call14, 0, !dbg !126
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !126
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !126
  br i1 %cond17, label %then18, label %else19, !dbg !126

else:                                             ; preds = %while.body
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %merge20
  %ifval35 = phi i64 [ %ifval, %merge20 ], [ 0, %else ], !dbg !126
  %i36 = load i64, ptr %i, align 8, !dbg !128
  %add = add i64 %i36, 1, !dbg !128
  store i64 %add, ptr %i, align 8, !dbg !128
  br label %while.cond, !dbg !128

then18:                                           ; preds = %then
  %report21 = load ptr, ptr %report, align 8, !dbg !126
  %v.i6422 = ptrtoint ptr %report21 to i64, !dbg !126
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !126
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !126
  %findings = load i64, ptr %field24, align 8, !dbg !126
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !126
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !126
  store i64 1, ptr %field25, align 8, !dbg !126
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !126
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !126
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !126
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !126
  %s.ptr28 = inttoptr i64 %idx to ptr, !dbg !126
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !126
  %file_path = load i64, ptr %field29, align 8, !dbg !126
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !126
  store i64 %file_path, ptr %field30, align 8, !dbg !126
  %s.ptr31 = inttoptr i64 %idx to ptr, !dbg !126
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !126
  %line_num = load i64, ptr %field32, align 8, !dbg !126
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !126
  store i64 %line_num, ptr %field33, align 8, !dbg !126
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !126
  %call34 = call i64 @List.push(i64 %findings, i64 %struct.i64), !dbg !126
  br label %merge20, !dbg !126

else19:                                           ; preds = %then
  br label %merge20, !dbg !126

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %call34, %then18 ], [ 0, %else19 ], !dbg !126
  br label %merge, !dbg !126
}

define ptr @audit_filter_level(ptr %0, i64 %1) !dbg !129 {
entry:
  %report = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %report, align 8, !dbg !128
  %min_level = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %min_level, align 8, !dbg !128
  %result = alloca i64, align 8, !dbg !134
  %call = call i64 @List.new(), !dbg !134
  store i64 %call, ptr %result, align 8, !dbg !134
    #dbg_declare(ptr %result, !131, !DIExpression(), !135)
  %i = alloca i64, align 8, !dbg !136
  store i64 0, ptr %i, align 8, !dbg !136
    #dbg_declare(ptr %i, !132, !DIExpression(), !137)
  br label %while.cond, !dbg !138

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !138
  %report2 = load ptr, ptr %report, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %report2 to i64, !dbg !138
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !138
  %blocks = load i64, ptr %field, align 8, !dbg !138
  %call3 = call i64 @List.len(i64 %blocks), !dbg !138
  %lt = icmp slt i64 %i1, %call3, !dbg !138
  %lt.i64 = zext i1 %lt to i64, !dbg !138
  %cond = trunc i64 %lt.i64 to i1, !dbg !138
  br i1 %cond, label %while.body, label %while.end, !dbg !138

while.body:                                       ; preds = %while.cond
  %report4 = load ptr, ptr %report, align 8, !dbg !139
  %v.i645 = ptrtoint ptr %report4 to i64, !dbg !139
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !139
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !139
  %blocks8 = load i64, ptr %field7, align 8, !dbg !139
  %i9 = load i64, ptr %i, align 8, !dbg !139
  %idx = call i64 @List.__index(i64 %blocks8, i64 %i9), !dbg !139
  %block = alloca i64, align 8, !dbg !139
  store i64 %idx, ptr %block, align 8, !dbg !139
    #dbg_declare(ptr %block, !133, !DIExpression(), !140)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !139
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !139
  %trust_level = load i64, ptr %field11, align 8, !dbg !139
  %min_level12 = load i64, ptr %min_level, align 8, !dbg !139
  %ge = icmp sge i64 %trust_level, %min_level12, !dbg !139
  %ge.i64 = zext i1 %ge to i64, !dbg !139
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !139
  br i1 %cond13, label %then, label %else, !dbg !139

while.end:                                        ; preds = %while.cond
  %result17 = load i64, ptr %result, align 8, !dbg !141
  %ret.ptr = inttoptr i64 %result17 to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141

then:                                             ; preds = %while.body
  %result14 = load i64, ptr %result, align 8, !dbg !139
  %call15 = call i64 @List.push(i64 %result14, i64 %idx), !dbg !139
  br label %merge, !dbg !139

else:                                             ; preds = %while.body
  br label %merge, !dbg !139

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !139
  %i16 = load i64, ptr %i, align 8, !dbg !142
  %add = add i64 %i16, 1, !dbg !142
  store i64 %add, ptr %i, align 8, !dbg !142
  br label %while.cond, !dbg !142
}

define ptr @format_block_summary(ptr %0) !dbg !143 {
entry:
  %block = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %block, align 8, !dbg !141
  %block1 = load ptr, ptr %block, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %block1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !146
  %trust_level = load i64, ptr %field, align 8, !dbg !146
  %call = call ptr @audit_trust_name(i64 %trust_level), !dbg !146
  %r.nat = ptrtoint ptr %call to i64, !dbg !146
  %lvl = alloca i64, align 8, !dbg !146
  store i64 %r.nat, ptr %lvl, align 8, !dbg !146
    #dbg_declare(ptr %lvl, !145, !DIExpression(), !147)
  %block2 = load ptr, ptr %block, align 8, !dbg !146
  %v.i643 = ptrtoint ptr %block2 to i64, !dbg !146
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !146
  %reason = load i64, ptr %field5, align 8, !dbg !146
  %call6 = call i64 @len(i64 %reason), !dbg !146
  %gt = icmp sgt i64 %call6, 0, !dbg !146
  %gt.i64 = zext i1 %gt to i64, !dbg !146
  %cond = trunc i64 %gt.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %block7 = load ptr, ptr %block, align 8, !dbg !148
  %field8 = call i64 @TrustBlock.__field_get_file_path(ptr %block7), !dbg !148
  %istr = call ptr @__vela_i64_to_string(i64 %field8), !dbg !148
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !148
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !148
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !148
  %block9 = load ptr, ptr %block, align 8, !dbg !148
  %field10 = call i64 @TrustBlock.__field_get_line_num(ptr %block9), !dbg !148
  %istr11 = call ptr @__vela_i64_to_string(i64 %field10), !dbg !148
  %istr.i6412 = ptrtoint ptr %istr11 to i64, !dbg !148
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i6412), !dbg !148
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !148
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !148
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %r.nat), !dbg !148
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !148
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !148
  %block21 = load ptr, ptr %block, align 8, !dbg !148
  %field22 = call i64 @TrustBlock.__field_get_reason(ptr %block21), !dbg !148
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !148
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !148
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !148
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !148
  %ret.ptr = inttoptr i64 %concat.i6426 to ptr, !dbg !148
  ret ptr %ret.ptr, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %block27 = load ptr, ptr %block, align 8, !dbg !149
  %field28 = call i64 @TrustBlock.__field_get_file_path(ptr %block27), !dbg !149
  %istr29 = call ptr @__vela_i64_to_string(i64 %field28), !dbg !149
  %istr.i6430 = ptrtoint ptr %istr29 to i64, !dbg !149
  %concat31 = call ptr @__vela_string_concat(i64 %istr.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !149
  %block33 = load ptr, ptr %block, align 8, !dbg !149
  %field34 = call i64 @TrustBlock.__field_get_line_num(ptr %block33), !dbg !149
  %istr35 = call ptr @__vela_i64_to_string(i64 %field34), !dbg !149
  %istr.i6436 = ptrtoint ptr %istr35 to i64, !dbg !149
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 %istr.i6436), !dbg !149
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !149
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !149
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %r.nat), !dbg !149
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !149
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !149
  %ret.ptr45 = inttoptr i64 %concat.i6444 to ptr, !dbg !149
  ret ptr %ret.ptr45, !dbg !149
}

declare ptr @__vela_i64_to_string(i64)

define ptr @validate_audit_config(ptr %0) !dbg !150 {
entry:
  %config = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %config, align 8, !dbg !149
  %config1 = load ptr, ptr %config, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !149
  %min_trust_level = load i64, ptr %field, align 8, !dbg !149
  %lt = icmp slt i64 %min_trust_level, 0, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !151
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !151
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !151
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !151
  %min_trust_level6 = load i64, ptr %field5, align 8, !dbg !151
  %gt = icmp sgt i64 %min_trust_level6, 3, !dbg !151
  %gt.i64 = zext i1 %gt to i64, !dbg !151
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !151
  br i1 %cond7, label %then8, label %else9, !dbg !151

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !152

else9:                                            ; preds = %merge
  br label %merge10, !dbg !152

merge10:                                          ; preds = %else9
  %config11 = load ptr, ptr %config, align 8, !dbg !152
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !152
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !152
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !152
  %output_format = load i64, ptr %field14, align 8, !dbg !152
  %lt15 = icmp slt i64 %output_format, 0, !dbg !152
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !152
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !152
  br i1 %cond17, label %then18, label %else19, !dbg !152

then18:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !153

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !153

merge20:                                          ; preds = %else19
  %config21 = load ptr, ptr %config, align 8, !dbg !153
  %v.i6422 = ptrtoint ptr %config21 to i64, !dbg !153
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !153
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !153
  %output_format25 = load i64, ptr %field24, align 8, !dbg !153
  %gt26 = icmp sgt i64 %output_format25, 1, !dbg !153
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !153
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !153
  br i1 %cond28, label %then29, label %else30, !dbg !153

then29:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !154

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !154

merge31:                                          ; preds = %else30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !155
}

define ptr @audit_format_text(ptr %0, ptr %1) !dbg !156 {
entry:
  %report = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %report, align 8, !dbg !155
  %config = alloca ptr, align 8, !dbg !155
  store ptr %1, ptr %config, align 8, !dbg !155
  %out = alloca ptr, align 8, !dbg !165
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !165
    #dbg_declare(ptr %out, !158, !DIExpression(), !166)
  %config1 = load ptr, ptr %config, align 8, !dbg !165
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !165
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !165
  %include_stats = load i64, ptr %field, align 8, !dbg !165
  %cond = trunc i64 %include_stats to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %entry
  %out2 = load ptr, ptr %out, align 8, !dbg !167
  %concat = call ptr @__vela_string_concat(ptr %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !167
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !167
  %report3 = load ptr, ptr %report, align 8, !dbg !167
  %field4 = call i64 @AuditReport.__field_get_files_scanned(ptr %report3), !dbg !167
  %istr = call ptr @__vela_i64_to_string(i64 %field4), !dbg !167
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !167
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !167
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !167
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !167
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !167
  store i64 %concat.i648, ptr %out, align 8, !dbg !167
  %out9 = load ptr, ptr %out, align 8, !dbg !168
  %concat10 = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !168
  %report12 = load ptr, ptr %report, align 8, !dbg !168
  %field13 = call i64 @AuditReport.__field_get_total_unsafe_blocks(ptr %report12), !dbg !168
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !168
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !168
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !168
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !168
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !168
  store i64 %concat.i6419, ptr %out, align 8, !dbg !168
  %out20 = load ptr, ptr %out, align 8, !dbg !169
  %concat21 = call ptr @__vela_string_concat(ptr %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !169
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !169
  %report23 = load ptr, ptr %report, align 8, !dbg !169
  %field24 = call i64 @AuditReport.__field_get_level1_count(ptr %report23), !dbg !169
  %istr25 = call ptr @__vela_i64_to_string(i64 %field24), !dbg !169
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !169
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6426), !dbg !169
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !169
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !169
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !169
  store i64 %concat.i6430, ptr %out, align 8, !dbg !169
  %out31 = load ptr, ptr %out, align 8, !dbg !170
  %concat32 = call ptr @__vela_string_concat(ptr %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !170
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !170
  %report34 = load ptr, ptr %report, align 8, !dbg !170
  %field35 = call i64 @AuditReport.__field_get_level2_count(ptr %report34), !dbg !170
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !170
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !170
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !170
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !170
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !170
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !170
  store i64 %concat.i6441, ptr %out, align 8, !dbg !170
  %out42 = load ptr, ptr %out, align 8, !dbg !171
  %concat43 = call ptr @__vela_string_concat(ptr %out42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !171
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !171
  %report45 = load ptr, ptr %report, align 8, !dbg !171
  %field46 = call i64 @AuditReport.__field_get_level3_count(ptr %report45), !dbg !171
  %istr47 = call ptr @__vela_i64_to_string(i64 %field46), !dbg !171
  %istr.i6448 = ptrtoint ptr %istr47 to i64, !dbg !171
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %istr.i6448), !dbg !171
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !171
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !171
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !171
  store i64 %concat.i6452, ptr %out, align 8, !dbg !171
  %out53 = load ptr, ptr %out, align 8, !dbg !172
  %concat54 = call ptr @__vela_string_concat(ptr %out53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !172
  %report56 = load ptr, ptr %report, align 8, !dbg !172
  %field57 = call i64 @AuditReport.__field_get_missing_reason_count(ptr %report56), !dbg !172
  %istr58 = call ptr @__vela_i64_to_string(i64 %field57), !dbg !172
  %istr.i6459 = ptrtoint ptr %istr58 to i64, !dbg !172
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 %istr.i6459), !dbg !172
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !172
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !172
  store i64 %concat.i6463, ptr %out, align 8, !dbg !172
  br label %merge, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6463, %then ], [ 0, %else ], !dbg !172
  %i = alloca i64, align 8, !dbg !173
  store i64 0, ptr %i, align 8, !dbg !173
    #dbg_declare(ptr %i, !159, !DIExpression(), !174)
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %merge85, %merge
  %i64 = load i64, ptr %i, align 8, !dbg !175
  %report65 = load ptr, ptr %report, align 8, !dbg !175
  %v.i6466 = ptrtoint ptr %report65 to i64, !dbg !175
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !175
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !175
  %blocks = load i64, ptr %field68, align 8, !dbg !175
  %call = call i64 @List.len(i64 %blocks), !dbg !175
  %lt = icmp slt i64 %i64, %call, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond69 = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond69, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  %report70 = load ptr, ptr %report, align 8, !dbg !176
  %v.i6471 = ptrtoint ptr %report70 to i64, !dbg !176
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !176
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !176
  %blocks74 = load i64, ptr %field73, align 8, !dbg !176
  %i75 = load i64, ptr %i, align 8, !dbg !176
  %idx = call i64 @List.__index(i64 %blocks74, i64 %i75), !dbg !176
  %block = alloca i64, align 8, !dbg !176
  store i64 %idx, ptr %block, align 8, !dbg !176
    #dbg_declare(ptr %block, !160, !DIExpression(), !177)
  %s.ptr76 = inttoptr i64 %idx to ptr, !dbg !176
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !176
  %trust_level = load i64, ptr %field77, align 8, !dbg !176
  %config78 = load ptr, ptr %config, align 8, !dbg !176
  %v.i6479 = ptrtoint ptr %config78 to i64, !dbg !176
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !176
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !176
  %min_trust_level = load i64, ptr %field81, align 8, !dbg !176
  %ge = icmp sge i64 %trust_level, %min_trust_level, !dbg !176
  %ge.i64 = zext i1 %ge to i64, !dbg !176
  %cond82 = trunc i64 %ge.i64 to i1, !dbg !176
  br i1 %cond82, label %then83, label %else84, !dbg !176

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !178
  store i64 0, ptr %j, align 8, !dbg !178
    #dbg_declare(ptr %j, !162, !DIExpression(), !179)
  br label %while.cond121, !dbg !180

then83:                                           ; preds = %while.body
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !181
  %call86 = call ptr @format_block_summary(ptr %a.ptr), !dbg !181
  %r.nat = ptrtoint ptr %call86 to i64, !dbg !181
  %summary = alloca i64, align 8, !dbg !181
  store i64 %r.nat, ptr %summary, align 8, !dbg !181
    #dbg_declare(ptr %summary, !161, !DIExpression(), !182)
  %out87 = load ptr, ptr %out, align 8, !dbg !183
  %concat88 = call ptr @__vela_string_concat(ptr %out87, i64 %r.nat), !dbg !183
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !183
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6489, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !183
  store i64 %concat.i6491, ptr %out, align 8, !dbg !183
  %config92 = load ptr, ptr %config, align 8, !dbg !183
  %v.i6493 = ptrtoint ptr %config92 to i64, !dbg !183
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !183
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 0, !dbg !183
  %include_reasons = load i64, ptr %field95, align 8, !dbg !183
  %cond96 = trunc i64 %include_reasons to i1, !dbg !183
  br i1 %cond96, label %then97, label %else98, !dbg !183

else84:                                           ; preds = %while.body
  br label %merge85, !dbg !184

merge85:                                          ; preds = %else84, %merge99
  %ifval119 = phi i64 [ %ifval118, %merge99 ], [ 0, %else84 ], !dbg !184
  %i120 = load i64, ptr %i, align 8, !dbg !185
  %add = add i64 %i120, 1, !dbg !185
  store i64 %add, ptr %i, align 8, !dbg !185
  br label %while.cond, !dbg !185

then97:                                           ; preds = %then83
  %s.ptr100 = inttoptr i64 %idx to ptr, !dbg !183
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !183
  %reason = load i64, ptr %field101, align 8, !dbg !183
  %call102 = call i64 @len(i64 %reason), !dbg !183
  %gt = icmp sgt i64 %call102, 0, !dbg !183
  %gt.i64 = zext i1 %gt to i64, !dbg !183
  %cond103 = trunc i64 %gt.i64 to i1, !dbg !183
  br i1 %cond103, label %then104, label %else105, !dbg !183

else98:                                           ; preds = %then83
  br label %merge99, !dbg !184

merge99:                                          ; preds = %else98, %merge106
  %ifval118 = phi i64 [ %ifval117, %merge106 ], [ 0, %else98 ], !dbg !184
  br label %merge85, !dbg !184

then104:                                          ; preds = %then97
  %out107 = load ptr, ptr %out, align 8, !dbg !184
  %concat108 = call ptr @__vela_string_concat(ptr %out107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !184
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !184
  %field110 = call i64 @TrustBlock.__field_get_reason(i64 %idx), !dbg !184
  %istr111 = call ptr @__vela_i64_to_string(i64 %field110), !dbg !184
  %istr.i64112 = ptrtoint ptr %istr111 to i64, !dbg !184
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 %istr.i64112), !dbg !184
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !184
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !184
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !184
  store i64 %concat.i64116, ptr %out, align 8, !dbg !184
  br label %merge106, !dbg !184

else105:                                          ; preds = %then97
  br label %merge106, !dbg !184

merge106:                                         ; preds = %else105, %then104
  %ifval117 = phi i64 [ %concat.i64116, %then104 ], [ 0, %else105 ], !dbg !184
  br label %merge99, !dbg !184

while.cond121:                                    ; preds = %while.body122, %while.end
  %j124 = load i64, ptr %j, align 8, !dbg !180
  %report125 = load ptr, ptr %report, align 8, !dbg !180
  %v.i64126 = ptrtoint ptr %report125 to i64, !dbg !180
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !180
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 1, !dbg !180
  %findings = load i64, ptr %field128, align 8, !dbg !180
  %call129 = call i64 @List.len(i64 %findings), !dbg !180
  %lt130 = icmp slt i64 %j124, %call129, !dbg !180
  %lt.i64131 = zext i1 %lt130 to i64, !dbg !180
  %cond132 = trunc i64 %lt.i64131 to i1, !dbg !180
  br i1 %cond132, label %while.body122, label %while.end123, !dbg !180

while.body122:                                    ; preds = %while.cond121
  %report133 = load ptr, ptr %report, align 8, !dbg !186
  %v.i64134 = ptrtoint ptr %report133 to i64, !dbg !186
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !186
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !186
  %findings137 = load i64, ptr %field136, align 8, !dbg !186
  %j138 = load i64, ptr %j, align 8, !dbg !186
  %idx139 = call i64 @List.__index(i64 %findings137, i64 %j138), !dbg !186
  %f = alloca i64, align 8, !dbg !186
  store i64 %idx139, ptr %f, align 8, !dbg !186
    #dbg_declare(ptr %f, !163, !DIExpression(), !187)
  %s.ptr140 = inttoptr i64 %idx139 to ptr, !dbg !188
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !188
  %severity = load i64, ptr %field141, align 8, !dbg !188
  %call142 = call ptr @severity_name(i64 %severity), !dbg !188
  %r.nat143 = ptrtoint ptr %call142 to i64, !dbg !188
  %sev = alloca i64, align 8, !dbg !188
  store i64 %r.nat143, ptr %sev, align 8, !dbg !188
    #dbg_declare(ptr %sev, !164, !DIExpression(), !189)
  %out144 = load ptr, ptr %out, align 8, !dbg !190
  %concat145 = call ptr @__vela_string_concat(ptr %out144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64146 = ptrtoint ptr %concat145 to i64, !dbg !190
  %concat147 = call ptr @__vela_string_concat(i64 %concat.i64146, i64 %r.nat143), !dbg !190
  %concat.i64148 = ptrtoint ptr %concat147 to i64, !dbg !190
  %concat149 = call ptr @__vela_string_concat(i64 %concat.i64148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64150 = ptrtoint ptr %concat149 to i64, !dbg !190
  %field151 = call i64 @AuditFinding.__field_get_category(i64 %idx139), !dbg !190
  %istr152 = call ptr @__vela_i64_to_string(i64 %field151), !dbg !190
  %istr.i64153 = ptrtoint ptr %istr152 to i64, !dbg !190
  %concat154 = call ptr @__vela_string_concat(i64 %concat.i64150, i64 %istr.i64153), !dbg !190
  %concat.i64155 = ptrtoint ptr %concat154 to i64, !dbg !190
  %concat156 = call ptr @__vela_string_concat(i64 %concat.i64155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64157 = ptrtoint ptr %concat156 to i64, !dbg !190
  %field158 = call i64 @AuditFinding.__field_get_message(i64 %idx139), !dbg !190
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64157, i64 %field158), !dbg !190
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !190
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !190
  store i64 %concat.i64162, ptr %out, align 8, !dbg !190
  %out163 = load ptr, ptr %out, align 8, !dbg !191
  %concat164 = call ptr @__vela_string_concat(ptr %out163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64165 = ptrtoint ptr %concat164 to i64, !dbg !191
  %field166 = call i64 @AuditFinding.__field_get_file_path(i64 %idx139), !dbg !191
  %istr167 = call ptr @__vela_i64_to_string(i64 %field166), !dbg !191
  %istr.i64168 = ptrtoint ptr %istr167 to i64, !dbg !191
  %concat169 = call ptr @__vela_string_concat(i64 %concat.i64165, i64 %istr.i64168), !dbg !191
  %concat.i64170 = ptrtoint ptr %concat169 to i64, !dbg !191
  %concat171 = call ptr @__vela_string_concat(i64 %concat.i64170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64172 = ptrtoint ptr %concat171 to i64, !dbg !191
  %field173 = call i64 @AuditFinding.__field_get_line_num(i64 %idx139), !dbg !191
  %istr174 = call ptr @__vela_i64_to_string(i64 %field173), !dbg !191
  %istr.i64175 = ptrtoint ptr %istr174 to i64, !dbg !191
  %concat176 = call ptr @__vela_string_concat(i64 %concat.i64172, i64 %istr.i64175), !dbg !191
  %concat.i64177 = ptrtoint ptr %concat176 to i64, !dbg !191
  %concat178 = call ptr @__vela_string_concat(i64 %concat.i64177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64179 = ptrtoint ptr %concat178 to i64, !dbg !191
  store i64 %concat.i64179, ptr %out, align 8, !dbg !191
  %j180 = load i64, ptr %j, align 8, !dbg !192
  %add181 = add i64 %j180, 1, !dbg !192
  store i64 %add181, ptr %j, align 8, !dbg !192
  br label %while.cond121, !dbg !192

while.end123:                                     ; preds = %while.cond121
  %out182 = load ptr, ptr %out, align 8, !dbg !193
  %v.i64183 = ptrtoint ptr %out182 to i64, !dbg !193
  %ret.ptr = inttoptr i64 %v.i64183 to ptr, !dbg !193
  ret ptr %ret.ptr, !dbg !193
}

define ptr @audit_format_json(ptr %0, ptr %1) !dbg !194 {
entry:
  %report = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %report, align 8, !dbg !193
  %config = alloca ptr, align 8, !dbg !193
  store ptr %1, ptr %config, align 8, !dbg !193
  %lb = alloca i64, align 8, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !213
    #dbg_declare(ptr %lb, !196, !DIExpression(), !214)
  %rb = alloca i64, align 8, !dbg !215
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !215
    #dbg_declare(ptr %rb, !197, !DIExpression(), !216)
  %q = alloca i64, align 8, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !217
    #dbg_declare(ptr %q, !198, !DIExpression(), !218)
  %out = alloca ptr, align 8, !dbg !219
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !219
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !219
  store i64 %concat.i64, ptr %out, align 8, !dbg !219
    #dbg_declare(ptr %out, !199, !DIExpression(), !220)
  %out1 = load ptr, ptr %out, align 8, !dbg !221
  %concat2 = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !221
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !221
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !221
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !221
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !221
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !221
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !221
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !221
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !221
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !221
  %report12 = load ptr, ptr %report, align 8, !dbg !221
  %field = call i64 @AuditReport.__field_get_total_unsafe_blocks(ptr %report12), !dbg !221
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !221
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !221
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i64), !dbg !221
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !221
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !221
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !221
  store i64 %concat.i6416, ptr %out, align 8, !dbg !221
  %out17 = load ptr, ptr %out, align 8, !dbg !222
  %concat18 = call ptr @__vela_string_concat(ptr %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !222
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !222
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !222
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !222
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !222
  %report28 = load ptr, ptr %report, align 8, !dbg !222
  %field29 = call i64 @AuditReport.__field_get_files_scanned(ptr %report28), !dbg !222
  %istr30 = call ptr @__vela_i64_to_string(i64 %field29), !dbg !222
  %istr.i6431 = ptrtoint ptr %istr30 to i64, !dbg !222
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6431), !dbg !222
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !222
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !222
  store i64 %concat.i6435, ptr %out, align 8, !dbg !222
  %out36 = load ptr, ptr %out, align 8, !dbg !223
  %concat37 = call ptr @__vela_string_concat(ptr %out36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !223
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !223
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !223
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !223
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !223
  %report47 = load ptr, ptr %report, align 8, !dbg !223
  %field48 = call i64 @AuditReport.__field_get_missing_reason_count(ptr %report47), !dbg !223
  %istr49 = call ptr @__vela_i64_to_string(i64 %field48), !dbg !223
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !223
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %istr.i6450), !dbg !223
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !223
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !223
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !223
  store i64 %concat.i6454, ptr %out, align 8, !dbg !223
  %out55 = load ptr, ptr %out, align 8, !dbg !224
  %concat56 = call ptr @__vela_string_concat(ptr %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !224
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !224
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !224
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !224
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !224
  %report66 = load ptr, ptr %report, align 8, !dbg !224
  %field67 = call i64 @AuditReport.__field_get_level1_count(ptr %report66), !dbg !224
  %istr68 = call ptr @__vela_i64_to_string(i64 %field67), !dbg !224
  %istr.i6469 = ptrtoint ptr %istr68 to i64, !dbg !224
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 %istr.i6469), !dbg !224
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !224
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !224
  store i64 %concat.i6473, ptr %out, align 8, !dbg !224
  %out74 = load ptr, ptr %out, align 8, !dbg !225
  %concat75 = call ptr @__vela_string_concat(ptr %out74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !225
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !225
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !225
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !225
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !225
  %report85 = load ptr, ptr %report, align 8, !dbg !225
  %field86 = call i64 @AuditReport.__field_get_level2_count(ptr %report85), !dbg !225
  %istr87 = call ptr @__vela_i64_to_string(i64 %field86), !dbg !225
  %istr.i6488 = ptrtoint ptr %istr87 to i64, !dbg !225
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 %istr.i6488), !dbg !225
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !225
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !225
  store i64 %concat.i6492, ptr %out, align 8, !dbg !225
  %out93 = load ptr, ptr %out, align 8, !dbg !226
  %concat94 = call ptr @__vela_string_concat(ptr %out93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !226
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !226
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !226
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !226
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !226
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !226
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !226
  %report104 = load ptr, ptr %report, align 8, !dbg !226
  %field105 = call i64 @AuditReport.__field_get_level3_count(ptr %report104), !dbg !226
  %istr106 = call ptr @__vela_i64_to_string(i64 %field105), !dbg !226
  %istr.i64107 = ptrtoint ptr %istr106 to i64, !dbg !226
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %istr.i64107), !dbg !226
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !226
  %concat110 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !226
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !226
  store i64 %concat.i64111, ptr %out, align 8, !dbg !226
  %out112 = load ptr, ptr %out, align 8, !dbg !227
  %concat113 = call ptr @__vela_string_concat(ptr %out112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !227
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !227
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !227
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !227
  %concat121 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64122 = ptrtoint ptr %concat121 to i64, !dbg !227
  store i64 %concat.i64122, ptr %out, align 8, !dbg !227
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228
    #dbg_declare(ptr %i, !200, !DIExpression(), !229)
  %block_count = alloca i64, align 8, !dbg !230
  store i64 0, ptr %block_count, align 8, !dbg !230
    #dbg_declare(ptr %block_count, !201, !DIExpression(), !231)
  br label %while.cond, !dbg !232

while.cond:                                       ; preds = %merge, %entry
  %i123 = load i64, ptr %i, align 8, !dbg !232
  %report124 = load ptr, ptr %report, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %report124 to i64, !dbg !232
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !232
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !232
  %blocks = load i64, ptr %field125, align 8, !dbg !232
  %call = call i64 @List.len(i64 %blocks), !dbg !232
  %lt = icmp slt i64 %i123, %call, !dbg !232
  %lt.i64 = zext i1 %lt to i64, !dbg !232
  %cond = trunc i64 %lt.i64 to i1, !dbg !232
  br i1 %cond, label %while.body, label %while.end, !dbg !232

while.body:                                       ; preds = %while.cond
  %report126 = load ptr, ptr %report, align 8, !dbg !233
  %v.i64127 = ptrtoint ptr %report126 to i64, !dbg !233
  %s.ptr128 = inttoptr i64 %v.i64127 to ptr, !dbg !233
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 0, !dbg !233
  %blocks130 = load i64, ptr %field129, align 8, !dbg !233
  %i131 = load i64, ptr %i, align 8, !dbg !233
  %idx = call i64 @List.__index(i64 %blocks130, i64 %i131), !dbg !233
  %block = alloca i64, align 8, !dbg !233
  store i64 %idx, ptr %block, align 8, !dbg !233
    #dbg_declare(ptr %block, !202, !DIExpression(), !234)
  %s.ptr132 = inttoptr i64 %idx to ptr, !dbg !233
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 2, !dbg !233
  %trust_level = load i64, ptr %field133, align 8, !dbg !233
  %config134 = load ptr, ptr %config, align 8, !dbg !233
  %v.i64135 = ptrtoint ptr %config134 to i64, !dbg !233
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !233
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 2, !dbg !233
  %min_trust_level = load i64, ptr %field137, align 8, !dbg !233
  %ge = icmp sge i64 %trust_level, %min_trust_level, !dbg !233
  %ge.i64 = zext i1 %ge to i64, !dbg !233
  %cond138 = trunc i64 %ge.i64 to i1, !dbg !233
  br i1 %cond138, label %then, label %else, !dbg !233

while.end:                                        ; preds = %while.cond
  %block_count251 = load i64, ptr %block_count, align 8, !dbg !235
  %gt252 = icmp sgt i64 %block_count251, 0, !dbg !235
  %gt.i64253 = zext i1 %gt252 to i64, !dbg !235
  %cond254 = trunc i64 %gt.i64253 to i1, !dbg !235
  br i1 %cond254, label %then255, label %else256, !dbg !235

then:                                             ; preds = %while.body
  %block_count139 = load i64, ptr %block_count, align 8, !dbg !233
  %gt = icmp sgt i64 %block_count139, 0, !dbg !233
  %gt.i64 = zext i1 %gt to i64, !dbg !233
  %cond140 = trunc i64 %gt.i64 to i1, !dbg !233
  br i1 %cond140, label %then141, label %else142, !dbg !233

else:                                             ; preds = %while.body
  br label %merge, !dbg !236

merge:                                            ; preds = %else, %merge143
  %ifval248 = phi i64 [ %add, %merge143 ], [ 0, %else ], !dbg !236
  %i249 = load i64, ptr %i, align 8, !dbg !235
  %add250 = add i64 %i249, 1, !dbg !235
  store i64 %add250, ptr %i, align 8, !dbg !235
  br label %while.cond, !dbg !235

then141:                                          ; preds = %then
  %out144 = load ptr, ptr %out, align 8, !dbg !237
  %concat145 = call ptr @__vela_string_concat(ptr %out144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !237
  %concat.i64146 = ptrtoint ptr %concat145 to i64, !dbg !237
  store i64 %concat.i64146, ptr %out, align 8, !dbg !237
  br label %merge143, !dbg !237

else142:                                          ; preds = %then
  br label %merge143, !dbg !237

merge143:                                         ; preds = %else142, %then141
  %ifval = phi i64 [ %concat.i64146, %then141 ], [ 0, %else142 ], !dbg !237
  %s.ptr147 = inttoptr i64 %idx to ptr, !dbg !238
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 2, !dbg !238
  %trust_level149 = load i64, ptr %field148, align 8, !dbg !238
  %call150 = call ptr @audit_trust_name(i64 %trust_level149), !dbg !238
  %r.nat = ptrtoint ptr %call150 to i64, !dbg !238
  %lvl = alloca i64, align 8, !dbg !238
  store i64 %r.nat, ptr %lvl, align 8, !dbg !238
    #dbg_declare(ptr %lvl, !203, !DIExpression(), !239)
  %s.ptr151 = inttoptr i64 %idx to ptr, !dbg !240
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 0, !dbg !240
  %file_path = load i64, ptr %field152, align 8, !dbg !240
  %a.ptr = inttoptr i64 %file_path to ptr, !dbg !240
  %call153 = call ptr @audit_escape_json(ptr %a.ptr), !dbg !240
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !240
  %esc_file = alloca i64, align 8, !dbg !240
  store i64 %r.nat154, ptr %esc_file, align 8, !dbg !240
    #dbg_declare(ptr %esc_file, !204, !DIExpression(), !241)
  %s.ptr155 = inttoptr i64 %idx to ptr, !dbg !242
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 3, !dbg !242
  %reason = load i64, ptr %field156, align 8, !dbg !242
  %a.ptr157 = inttoptr i64 %reason to ptr, !dbg !242
  %call158 = call ptr @audit_escape_json(ptr %a.ptr157), !dbg !242
  %r.nat159 = ptrtoint ptr %call158 to i64, !dbg !242
  %esc_reason = alloca i64, align 8, !dbg !242
  store i64 %r.nat159, ptr %esc_reason, align 8, !dbg !242
    #dbg_declare(ptr %esc_reason, !205, !DIExpression(), !243)
  %out160 = load ptr, ptr %out, align 8, !dbg !244
  %concat161 = call ptr @__vela_string_concat(ptr %out160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !244
  %concat163 = call ptr @__vela_string_concat(i64 %concat.i64162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64164 = ptrtoint ptr %concat163 to i64, !dbg !244
  %concat165 = call ptr @__vela_string_concat(i64 %concat.i64164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64166 = ptrtoint ptr %concat165 to i64, !dbg !244
  store i64 %concat.i64166, ptr %out, align 8, !dbg !244
  %out167 = load ptr, ptr %out, align 8, !dbg !245
  %concat168 = call ptr @__vela_string_concat(ptr %out167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64169 = ptrtoint ptr %concat168 to i64, !dbg !245
  %concat170 = call ptr @__vela_string_concat(i64 %concat.i64169, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64171 = ptrtoint ptr %concat170 to i64, !dbg !245
  %concat172 = call ptr @__vela_string_concat(i64 %concat.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64173 = ptrtoint ptr %concat172 to i64, !dbg !245
  %concat174 = call ptr @__vela_string_concat(i64 %concat.i64173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64175 = ptrtoint ptr %concat174 to i64, !dbg !245
  %concat176 = call ptr @__vela_string_concat(i64 %concat.i64175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64177 = ptrtoint ptr %concat176 to i64, !dbg !245
  %concat178 = call ptr @__vela_string_concat(i64 %concat.i64177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64179 = ptrtoint ptr %concat178 to i64, !dbg !245
  %concat180 = call ptr @__vela_string_concat(i64 %concat.i64179, i64 %r.nat154), !dbg !245
  %concat.i64181 = ptrtoint ptr %concat180 to i64, !dbg !245
  %concat182 = call ptr @__vela_string_concat(i64 %concat.i64181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64183 = ptrtoint ptr %concat182 to i64, !dbg !245
  %concat184 = call ptr @__vela_string_concat(i64 %concat.i64183, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64185 = ptrtoint ptr %concat184 to i64, !dbg !245
  store i64 %concat.i64185, ptr %out, align 8, !dbg !245
  %out186 = load ptr, ptr %out, align 8, !dbg !246
  %concat187 = call ptr @__vela_string_concat(ptr %out186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64188 = ptrtoint ptr %concat187 to i64, !dbg !246
  %concat189 = call ptr @__vela_string_concat(i64 %concat.i64188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64190 = ptrtoint ptr %concat189 to i64, !dbg !246
  %concat191 = call ptr @__vela_string_concat(i64 %concat.i64190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64192 = ptrtoint ptr %concat191 to i64, !dbg !246
  %concat193 = call ptr @__vela_string_concat(i64 %concat.i64192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64194 = ptrtoint ptr %concat193 to i64, !dbg !246
  %concat195 = call ptr @__vela_string_concat(i64 %concat.i64194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64196 = ptrtoint ptr %concat195 to i64, !dbg !246
  %field197 = call i64 @TrustBlock.__field_get_line_num(i64 %idx), !dbg !246
  %istr198 = call ptr @__vela_i64_to_string(i64 %field197), !dbg !246
  %istr.i64199 = ptrtoint ptr %istr198 to i64, !dbg !246
  %concat200 = call ptr @__vela_string_concat(i64 %concat.i64196, i64 %istr.i64199), !dbg !246
  %concat.i64201 = ptrtoint ptr %concat200 to i64, !dbg !246
  %concat202 = call ptr @__vela_string_concat(i64 %concat.i64201, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64203 = ptrtoint ptr %concat202 to i64, !dbg !246
  store i64 %concat.i64203, ptr %out, align 8, !dbg !246
  %out204 = load ptr, ptr %out, align 8, !dbg !247
  %concat205 = call ptr @__vela_string_concat(ptr %out204, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64206 = ptrtoint ptr %concat205 to i64, !dbg !247
  %concat207 = call ptr @__vela_string_concat(i64 %concat.i64206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64208 = ptrtoint ptr %concat207 to i64, !dbg !247
  %concat209 = call ptr @__vela_string_concat(i64 %concat.i64208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64210 = ptrtoint ptr %concat209 to i64, !dbg !247
  %concat211 = call ptr @__vela_string_concat(i64 %concat.i64210, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64212 = ptrtoint ptr %concat211 to i64, !dbg !247
  %concat213 = call ptr @__vela_string_concat(i64 %concat.i64212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64214 = ptrtoint ptr %concat213 to i64, !dbg !247
  %concat215 = call ptr @__vela_string_concat(i64 %concat.i64214, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !247
  %concat217 = call ptr @__vela_string_concat(i64 %concat.i64216, i64 %r.nat), !dbg !247
  %concat.i64218 = ptrtoint ptr %concat217 to i64, !dbg !247
  %concat219 = call ptr @__vela_string_concat(i64 %concat.i64218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64220 = ptrtoint ptr %concat219 to i64, !dbg !247
  %concat221 = call ptr @__vela_string_concat(i64 %concat.i64220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64222 = ptrtoint ptr %concat221 to i64, !dbg !247
  store i64 %concat.i64222, ptr %out, align 8, !dbg !247
  %out223 = load ptr, ptr %out, align 8, !dbg !248
  %concat224 = call ptr @__vela_string_concat(ptr %out223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64225 = ptrtoint ptr %concat224 to i64, !dbg !248
  %concat226 = call ptr @__vela_string_concat(i64 %concat.i64225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64227 = ptrtoint ptr %concat226 to i64, !dbg !248
  %concat228 = call ptr @__vela_string_concat(i64 %concat.i64227, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64229 = ptrtoint ptr %concat228 to i64, !dbg !248
  %concat230 = call ptr @__vela_string_concat(i64 %concat.i64229, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64231 = ptrtoint ptr %concat230 to i64, !dbg !248
  %concat232 = call ptr @__vela_string_concat(i64 %concat.i64231, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64233 = ptrtoint ptr %concat232 to i64, !dbg !248
  %concat234 = call ptr @__vela_string_concat(i64 %concat.i64233, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64235 = ptrtoint ptr %concat234 to i64, !dbg !248
  %concat236 = call ptr @__vela_string_concat(i64 %concat.i64235, i64 %r.nat159), !dbg !248
  %concat.i64237 = ptrtoint ptr %concat236 to i64, !dbg !248
  %concat238 = call ptr @__vela_string_concat(i64 %concat.i64237, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64239 = ptrtoint ptr %concat238 to i64, !dbg !248
  %concat240 = call ptr @__vela_string_concat(i64 %concat.i64239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64241 = ptrtoint ptr %concat240 to i64, !dbg !248
  store i64 %concat.i64241, ptr %out, align 8, !dbg !248
  %out242 = load ptr, ptr %out, align 8, !dbg !249
  %concat243 = call ptr @__vela_string_concat(ptr %out242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !249
  %concat.i64244 = ptrtoint ptr %concat243 to i64, !dbg !249
  %concat245 = call ptr @__vela_string_concat(i64 %concat.i64244, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !249
  %concat.i64246 = ptrtoint ptr %concat245 to i64, !dbg !249
  store i64 %concat.i64246, ptr %out, align 8, !dbg !249
  %block_count247 = load i64, ptr %block_count, align 8, !dbg !236
  %add = add i64 %block_count247, 1, !dbg !236
  store i64 %add, ptr %block_count, align 8, !dbg !236
  br label %merge, !dbg !236

then255:                                          ; preds = %while.end
  %out258 = load ptr, ptr %out, align 8, !dbg !250
  %concat259 = call ptr @__vela_string_concat(ptr %out258, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !250
  %concat.i64260 = ptrtoint ptr %concat259 to i64, !dbg !250
  store i64 %concat.i64260, ptr %out, align 8, !dbg !250
  br label %merge257, !dbg !250

else256:                                          ; preds = %while.end
  br label %merge257, !dbg !250

merge257:                                         ; preds = %else256, %then255
  %ifval261 = phi i64 [ %concat.i64260, %then255 ], [ 0, %else256 ], !dbg !250
  %out262 = load ptr, ptr %out, align 8, !dbg !251
  %concat263 = call ptr @__vela_string_concat(ptr %out262, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !251
  %concat.i64264 = ptrtoint ptr %concat263 to i64, !dbg !251
  store i64 %concat.i64264, ptr %out, align 8, !dbg !251
  %out265 = load ptr, ptr %out, align 8, !dbg !252
  %concat266 = call ptr @__vela_string_concat(ptr %out265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !252
  %concat.i64267 = ptrtoint ptr %concat266 to i64, !dbg !252
  %concat268 = call ptr @__vela_string_concat(i64 %concat.i64267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !252
  %concat.i64269 = ptrtoint ptr %concat268 to i64, !dbg !252
  %concat270 = call ptr @__vela_string_concat(i64 %concat.i64269, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !252
  %concat.i64271 = ptrtoint ptr %concat270 to i64, !dbg !252
  %concat272 = call ptr @__vela_string_concat(i64 %concat.i64271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !252
  %concat.i64273 = ptrtoint ptr %concat272 to i64, !dbg !252
  %concat274 = call ptr @__vela_string_concat(i64 %concat.i64273, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !252
  %concat.i64275 = ptrtoint ptr %concat274 to i64, !dbg !252
  store i64 %concat.i64275, ptr %out, align 8, !dbg !252
  %j = alloca i64, align 8, !dbg !253
  store i64 0, ptr %j, align 8, !dbg !253
    #dbg_declare(ptr %j, !206, !DIExpression(), !254)
  %finding_count = alloca i64, align 8, !dbg !255
  store i64 0, ptr %finding_count, align 8, !dbg !255
    #dbg_declare(ptr %finding_count, !207, !DIExpression(), !256)
  br label %while.cond276, !dbg !257

while.cond276:                                    ; preds = %merge301, %merge257
  %j279 = load i64, ptr %j, align 8, !dbg !257
  %report280 = load ptr, ptr %report, align 8, !dbg !257
  %v.i64281 = ptrtoint ptr %report280 to i64, !dbg !257
  %s.ptr282 = inttoptr i64 %v.i64281 to ptr, !dbg !257
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 1, !dbg !257
  %findings = load i64, ptr %field283, align 8, !dbg !257
  %call284 = call i64 @List.len(i64 %findings), !dbg !257
  %lt285 = icmp slt i64 %j279, %call284, !dbg !257
  %lt.i64286 = zext i1 %lt285 to i64, !dbg !257
  %cond287 = trunc i64 %lt.i64286 to i1, !dbg !257
  br i1 %cond287, label %while.body277, label %while.end278, !dbg !257

while.body277:                                    ; preds = %while.cond276
  %report288 = load ptr, ptr %report, align 8, !dbg !258
  %v.i64289 = ptrtoint ptr %report288 to i64, !dbg !258
  %s.ptr290 = inttoptr i64 %v.i64289 to ptr, !dbg !258
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr290, i32 0, i32 1, !dbg !258
  %findings292 = load i64, ptr %field291, align 8, !dbg !258
  %j293 = load i64, ptr %j, align 8, !dbg !258
  %idx294 = call i64 @List.__index(i64 %findings292, i64 %j293), !dbg !258
  %f = alloca i64, align 8, !dbg !258
  store i64 %idx294, ptr %f, align 8, !dbg !258
    #dbg_declare(ptr %f, !208, !DIExpression(), !259)
  %finding_count295 = load i64, ptr %finding_count, align 8, !dbg !258
  %gt296 = icmp sgt i64 %finding_count295, 0, !dbg !258
  %gt.i64297 = zext i1 %gt296 to i64, !dbg !258
  %cond298 = trunc i64 %gt.i64297 to i1, !dbg !258
  br i1 %cond298, label %then299, label %else300, !dbg !258

while.end278:                                     ; preds = %while.cond276
  %finding_count436 = load i64, ptr %finding_count, align 8, !dbg !260
  %gt437 = icmp sgt i64 %finding_count436, 0, !dbg !260
  %gt.i64438 = zext i1 %gt437 to i64, !dbg !260
  %cond439 = trunc i64 %gt.i64438 to i1, !dbg !260
  br i1 %cond439, label %then440, label %else441, !dbg !260

then299:                                          ; preds = %while.body277
  %out302 = load ptr, ptr %out, align 8, !dbg !261
  %concat303 = call ptr @__vela_string_concat(ptr %out302, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !261
  %concat.i64304 = ptrtoint ptr %concat303 to i64, !dbg !261
  store i64 %concat.i64304, ptr %out, align 8, !dbg !261
  br label %merge301, !dbg !261

else300:                                          ; preds = %while.body277
  br label %merge301, !dbg !261

merge301:                                         ; preds = %else300, %then299
  %ifval305 = phi i64 [ %concat.i64304, %then299 ], [ 0, %else300 ], !dbg !261
  %s.ptr306 = inttoptr i64 %idx294 to ptr, !dbg !262
  %field307 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr306, i32 0, i32 0, !dbg !262
  %severity = load i64, ptr %field307, align 8, !dbg !262
  %call308 = call ptr @severity_name(i64 %severity), !dbg !262
  %r.nat309 = ptrtoint ptr %call308 to i64, !dbg !262
  %sev = alloca i64, align 8, !dbg !262
  store i64 %r.nat309, ptr %sev, align 8, !dbg !262
    #dbg_declare(ptr %sev, !209, !DIExpression(), !263)
  %s.ptr310 = inttoptr i64 %idx294 to ptr, !dbg !264
  %field311 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr310, i32 0, i32 1, !dbg !264
  %category = load i64, ptr %field311, align 8, !dbg !264
  %a.ptr312 = inttoptr i64 %category to ptr, !dbg !264
  %call313 = call ptr @audit_escape_json(ptr %a.ptr312), !dbg !264
  %r.nat314 = ptrtoint ptr %call313 to i64, !dbg !264
  %esc_cat = alloca i64, align 8, !dbg !264
  store i64 %r.nat314, ptr %esc_cat, align 8, !dbg !264
    #dbg_declare(ptr %esc_cat, !210, !DIExpression(), !265)
  %s.ptr315 = inttoptr i64 %idx294 to ptr, !dbg !266
  %field316 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr315, i32 0, i32 2, !dbg !266
  %message = load i64, ptr %field316, align 8, !dbg !266
  %a.ptr317 = inttoptr i64 %message to ptr, !dbg !266
  %call318 = call ptr @audit_escape_json(ptr %a.ptr317), !dbg !266
  %r.nat319 = ptrtoint ptr %call318 to i64, !dbg !266
  %esc_msg = alloca i64, align 8, !dbg !266
  store i64 %r.nat319, ptr %esc_msg, align 8, !dbg !266
    #dbg_declare(ptr %esc_msg, !211, !DIExpression(), !267)
  %s.ptr320 = inttoptr i64 %idx294 to ptr, !dbg !268
  %field321 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr320, i32 0, i32 3, !dbg !268
  %file_path322 = load i64, ptr %field321, align 8, !dbg !268
  %a.ptr323 = inttoptr i64 %file_path322 to ptr, !dbg !268
  %call324 = call ptr @audit_escape_json(ptr %a.ptr323), !dbg !268
  %r.nat325 = ptrtoint ptr %call324 to i64, !dbg !268
  %esc_fp = alloca i64, align 8, !dbg !268
  store i64 %r.nat325, ptr %esc_fp, align 8, !dbg !268
    #dbg_declare(ptr %esc_fp, !212, !DIExpression(), !269)
  %out326 = load ptr, ptr %out, align 8, !dbg !270
  %concat327 = call ptr @__vela_string_concat(ptr %out326, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !270
  %concat.i64328 = ptrtoint ptr %concat327 to i64, !dbg !270
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64328, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !270
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !270
  %concat331 = call ptr @__vela_string_concat(i64 %concat.i64330, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !270
  %concat.i64332 = ptrtoint ptr %concat331 to i64, !dbg !270
  store i64 %concat.i64332, ptr %out, align 8, !dbg !270
  %out333 = load ptr, ptr %out, align 8, !dbg !271
  %concat334 = call ptr @__vela_string_concat(ptr %out333, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64335 = ptrtoint ptr %concat334 to i64, !dbg !271
  %concat336 = call ptr @__vela_string_concat(i64 %concat.i64335, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64337 = ptrtoint ptr %concat336 to i64, !dbg !271
  %concat338 = call ptr @__vela_string_concat(i64 %concat.i64337, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64339 = ptrtoint ptr %concat338 to i64, !dbg !271
  %concat340 = call ptr @__vela_string_concat(i64 %concat.i64339, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64341 = ptrtoint ptr %concat340 to i64, !dbg !271
  %concat342 = call ptr @__vela_string_concat(i64 %concat.i64341, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64343 = ptrtoint ptr %concat342 to i64, !dbg !271
  %concat344 = call ptr @__vela_string_concat(i64 %concat.i64343, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64345 = ptrtoint ptr %concat344 to i64, !dbg !271
  %concat346 = call ptr @__vela_string_concat(i64 %concat.i64345, i64 %r.nat309), !dbg !271
  %concat.i64347 = ptrtoint ptr %concat346 to i64, !dbg !271
  %concat348 = call ptr @__vela_string_concat(i64 %concat.i64347, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64349 = ptrtoint ptr %concat348 to i64, !dbg !271
  %concat350 = call ptr @__vela_string_concat(i64 %concat.i64349, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !271
  %concat.i64351 = ptrtoint ptr %concat350 to i64, !dbg !271
  store i64 %concat.i64351, ptr %out, align 8, !dbg !271
  %out352 = load ptr, ptr %out, align 8, !dbg !272
  %concat353 = call ptr @__vela_string_concat(ptr %out352, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64354 = ptrtoint ptr %concat353 to i64, !dbg !272
  %concat355 = call ptr @__vela_string_concat(i64 %concat.i64354, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64356 = ptrtoint ptr %concat355 to i64, !dbg !272
  %concat357 = call ptr @__vela_string_concat(i64 %concat.i64356, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64358 = ptrtoint ptr %concat357 to i64, !dbg !272
  %concat359 = call ptr @__vela_string_concat(i64 %concat.i64358, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64360 = ptrtoint ptr %concat359 to i64, !dbg !272
  %concat361 = call ptr @__vela_string_concat(i64 %concat.i64360, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64362 = ptrtoint ptr %concat361 to i64, !dbg !272
  %concat363 = call ptr @__vela_string_concat(i64 %concat.i64362, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64364 = ptrtoint ptr %concat363 to i64, !dbg !272
  %concat365 = call ptr @__vela_string_concat(i64 %concat.i64364, i64 %r.nat314), !dbg !272
  %concat.i64366 = ptrtoint ptr %concat365 to i64, !dbg !272
  %concat367 = call ptr @__vela_string_concat(i64 %concat.i64366, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64368 = ptrtoint ptr %concat367 to i64, !dbg !272
  %concat369 = call ptr @__vela_string_concat(i64 %concat.i64368, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !272
  %concat.i64370 = ptrtoint ptr %concat369 to i64, !dbg !272
  store i64 %concat.i64370, ptr %out, align 8, !dbg !272
  %out371 = load ptr, ptr %out, align 8, !dbg !273
  %concat372 = call ptr @__vela_string_concat(ptr %out371, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64373 = ptrtoint ptr %concat372 to i64, !dbg !273
  %concat374 = call ptr @__vela_string_concat(i64 %concat.i64373, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64375 = ptrtoint ptr %concat374 to i64, !dbg !273
  %concat376 = call ptr @__vela_string_concat(i64 %concat.i64375, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64377 = ptrtoint ptr %concat376 to i64, !dbg !273
  %concat378 = call ptr @__vela_string_concat(i64 %concat.i64377, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64379 = ptrtoint ptr %concat378 to i64, !dbg !273
  %concat380 = call ptr @__vela_string_concat(i64 %concat.i64379, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64381 = ptrtoint ptr %concat380 to i64, !dbg !273
  %concat382 = call ptr @__vela_string_concat(i64 %concat.i64381, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64383 = ptrtoint ptr %concat382 to i64, !dbg !273
  %concat384 = call ptr @__vela_string_concat(i64 %concat.i64383, i64 %r.nat319), !dbg !273
  %concat.i64385 = ptrtoint ptr %concat384 to i64, !dbg !273
  %concat386 = call ptr @__vela_string_concat(i64 %concat.i64385, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64387 = ptrtoint ptr %concat386 to i64, !dbg !273
  %concat388 = call ptr @__vela_string_concat(i64 %concat.i64387, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64389 = ptrtoint ptr %concat388 to i64, !dbg !273
  store i64 %concat.i64389, ptr %out, align 8, !dbg !273
  %out390 = load ptr, ptr %out, align 8, !dbg !274
  %concat391 = call ptr @__vela_string_concat(ptr %out390, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64392 = ptrtoint ptr %concat391 to i64, !dbg !274
  %concat393 = call ptr @__vela_string_concat(i64 %concat.i64392, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64394 = ptrtoint ptr %concat393 to i64, !dbg !274
  %concat395 = call ptr @__vela_string_concat(i64 %concat.i64394, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64396 = ptrtoint ptr %concat395 to i64, !dbg !274
  %concat397 = call ptr @__vela_string_concat(i64 %concat.i64396, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64398 = ptrtoint ptr %concat397 to i64, !dbg !274
  %concat399 = call ptr @__vela_string_concat(i64 %concat.i64398, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64400 = ptrtoint ptr %concat399 to i64, !dbg !274
  %concat401 = call ptr @__vela_string_concat(i64 %concat.i64400, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64402 = ptrtoint ptr %concat401 to i64, !dbg !274
  %concat403 = call ptr @__vela_string_concat(i64 %concat.i64402, i64 %r.nat325), !dbg !274
  %concat.i64404 = ptrtoint ptr %concat403 to i64, !dbg !274
  %concat405 = call ptr @__vela_string_concat(i64 %concat.i64404, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64406 = ptrtoint ptr %concat405 to i64, !dbg !274
  %concat407 = call ptr @__vela_string_concat(i64 %concat.i64406, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !274
  %concat.i64408 = ptrtoint ptr %concat407 to i64, !dbg !274
  store i64 %concat.i64408, ptr %out, align 8, !dbg !274
  %out409 = load ptr, ptr %out, align 8, !dbg !275
  %concat410 = call ptr @__vela_string_concat(ptr %out409, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64411 = ptrtoint ptr %concat410 to i64, !dbg !275
  %concat412 = call ptr @__vela_string_concat(i64 %concat.i64411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64413 = ptrtoint ptr %concat412 to i64, !dbg !275
  %concat414 = call ptr @__vela_string_concat(i64 %concat.i64413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64415 = ptrtoint ptr %concat414 to i64, !dbg !275
  %concat416 = call ptr @__vela_string_concat(i64 %concat.i64415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64417 = ptrtoint ptr %concat416 to i64, !dbg !275
  %concat418 = call ptr @__vela_string_concat(i64 %concat.i64417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64419 = ptrtoint ptr %concat418 to i64, !dbg !275
  %field420 = call i64 @AuditFinding.__field_get_line_num(i64 %idx294), !dbg !275
  %istr421 = call ptr @__vela_i64_to_string(i64 %field420), !dbg !275
  %istr.i64422 = ptrtoint ptr %istr421 to i64, !dbg !275
  %concat423 = call ptr @__vela_string_concat(i64 %concat.i64419, i64 %istr.i64422), !dbg !275
  %concat.i64424 = ptrtoint ptr %concat423 to i64, !dbg !275
  %concat425 = call ptr @__vela_string_concat(i64 %concat.i64424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !275
  %concat.i64426 = ptrtoint ptr %concat425 to i64, !dbg !275
  store i64 %concat.i64426, ptr %out, align 8, !dbg !275
  %out427 = load ptr, ptr %out, align 8, !dbg !276
  %concat428 = call ptr @__vela_string_concat(ptr %out427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !276
  %concat.i64429 = ptrtoint ptr %concat428 to i64, !dbg !276
  %concat430 = call ptr @__vela_string_concat(i64 %concat.i64429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !276
  %concat.i64431 = ptrtoint ptr %concat430 to i64, !dbg !276
  store i64 %concat.i64431, ptr %out, align 8, !dbg !276
  %finding_count432 = load i64, ptr %finding_count, align 8, !dbg !277
  %add433 = add i64 %finding_count432, 1, !dbg !277
  store i64 %add433, ptr %finding_count, align 8, !dbg !277
  %j434 = load i64, ptr %j, align 8, !dbg !260
  %add435 = add i64 %j434, 1, !dbg !260
  store i64 %add435, ptr %j, align 8, !dbg !260
  br label %while.cond276, !dbg !260

then440:                                          ; preds = %while.end278
  %out443 = load ptr, ptr %out, align 8, !dbg !278
  %concat444 = call ptr @__vela_string_concat(ptr %out443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !278
  %concat.i64445 = ptrtoint ptr %concat444 to i64, !dbg !278
  store i64 %concat.i64445, ptr %out, align 8, !dbg !278
  br label %merge442, !dbg !278

else441:                                          ; preds = %while.end278
  br label %merge442, !dbg !278

merge442:                                         ; preds = %else441, %then440
  %ifval446 = phi i64 [ %concat.i64445, %then440 ], [ 0, %else441 ], !dbg !278
  %out447 = load ptr, ptr %out, align 8, !dbg !279
  %concat448 = call ptr @__vela_string_concat(ptr %out447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !279
  %concat.i64449 = ptrtoint ptr %concat448 to i64, !dbg !279
  store i64 %concat.i64449, ptr %out, align 8, !dbg !279
  %out450 = load ptr, ptr %out, align 8, !dbg !280
  %concat451 = call ptr @__vela_string_concat(ptr %out450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !280
  %concat.i64452 = ptrtoint ptr %concat451 to i64, !dbg !280
  store i64 %concat.i64452, ptr %out, align 8, !dbg !280
  %out453 = load ptr, ptr %out, align 8, !dbg !281
  %v.i64454 = ptrtoint ptr %out453 to i64, !dbg !281
  %ret.ptr = inttoptr i64 %v.i64454 to ptr, !dbg !281
  ret ptr %ret.ptr, !dbg !281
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
!10 = !DILocation(line: 7, column: 40, scope: !2)
!11 = !DILocation(line: 8, column: 5, scope: !2)
!12 = !DILocation(line: 8, scope: !2)
!13 = !DILocation(line: 9, column: 5, scope: !2)
!14 = !DILocation(line: 10, column: 9, scope: !2)
!15 = !DILocation(line: 10, scope: !2)
!16 = !DILocation(line: 11, column: 9, scope: !2)
!17 = !DILocation(line: 11, scope: !2)
!18 = !DILocation(line: 12, column: 9, scope: !2)
!19 = !DILocation(line: 19, column: 5, scope: !2)
!20 = !DILocation(line: 14, column: 15, scope: !2)
!21 = !DILocation(line: 13, column: 59, scope: !2)
!22 = !DILocation(line: 16, column: 26, scope: !2)
!23 = !DILocation(line: 17, column: 11, scope: !2)
!24 = distinct !DISubprogram(name: "audit_escape_json", linkageName: "audit_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28}
!26 = !DILocalVariable(name: "out", scope: !24, file: !1, line: 22, type: !7)
!27 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 23, type: !7)
!28 = !DILocalVariable(name: "b", scope: !24, file: !1, line: 25, type: !7)
!29 = !DILocation(line: 22, column: 5, scope: !24)
!30 = !DILocation(line: 22, scope: !24)
!31 = !DILocation(line: 23, column: 5, scope: !24)
!32 = !DILocation(line: 23, scope: !24)
!33 = !DILocation(line: 24, column: 5, scope: !24)
!34 = !DILocation(line: 25, column: 9, scope: !24)
!35 = !DILocation(line: 25, scope: !24)
!36 = !DILocation(line: 34, column: 5, scope: !24)
!37 = !DILocation(line: 26, column: 26, scope: !24)
!38 = !DILocation(line: 31, column: 20, scope: !24)
!39 = !DILocation(line: 32, column: 11, scope: !24)
!40 = !DILocation(line: 27, column: 31, scope: !24)
!41 = !DILocation(line: 28, column: 31, scope: !24)
!42 = !DILocation(line: 29, column: 30, scope: !24)
!43 = !DILocation(line: 30, column: 31, scope: !24)
!44 = distinct !DISubprogram(name: "create_audit_config", linkageName: "create_audit_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 69, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "create_audit_report", linkageName: "create_audit_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 77, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "audit_trust_name", linkageName: "audit_trust_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 89, column: 21, scope: !48)
!50 = !DILocation(line: 90, column: 21, scope: !48)
!51 = !DILocation(line: 91, column: 21, scope: !48)
!52 = !DILocation(line: 92, column: 5, scope: !48)
!53 = distinct !DISubprogram(name: "audit_trust_from_name", linkageName: "audit_trust_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 95, column: 29, scope: !53)
!55 = !DILocation(line: 96, column: 28, scope: !53)
!56 = !DILocation(line: 97, column: 24, scope: !53)
!57 = !DILocation(line: 98, column: 5, scope: !53)
!58 = distinct !DISubprogram(name: "severity_name", linkageName: "severity_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 101, column: 19, scope: !58)
!60 = !DILocation(line: 102, column: 19, scope: !58)
!61 = !DILocation(line: 103, column: 19, scope: !58)
!62 = !DILocation(line: 104, column: 5, scope: !58)
!63 = distinct !DISubprogram(name: "extract_reason", linkageName: "extract_reason", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67}
!65 = !DILocalVariable(name: "first_quote", scope: !63, file: !1, line: 108, type: !7)
!66 = !DILocalVariable(name: "found_quote", scope: !63, file: !1, line: 109, type: !7)
!67 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 110, type: !7)
!68 = !DILocation(line: 107, column: 47, scope: !63)
!69 = !DILocation(line: 108, column: 5, scope: !63)
!70 = !DILocation(line: 108, scope: !63)
!71 = !DILocation(line: 109, column: 5, scope: !63)
!72 = !DILocation(line: 109, scope: !63)
!73 = !DILocation(line: 110, column: 5, scope: !63)
!74 = !DILocation(line: 110, scope: !63)
!75 = !DILocation(line: 111, column: 5, scope: !63)
!76 = !DILocation(line: 122, column: 5, scope: !63)
!77 = !DILocation(line: 117, column: 17, scope: !63)
!78 = !DILocation(line: 120, column: 11, scope: !63)
!79 = !DILocation(line: 114, column: 29, scope: !63)
!80 = !DILocation(line: 115, column: 29, scope: !63)
!81 = distinct !DISubprogram(name: "parse_trust_annotation", linkageName: "parse_trust_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "level", scope: !81, file: !1, line: 125, type: !7)
!84 = !DILocalVariable(name: "reason", scope: !81, file: !1, line: 129, type: !7)
!85 = !DILocation(line: 125, column: 5, scope: !81)
!86 = !DILocation(line: 125, scope: !81)
!87 = !DILocation(line: 126, column: 57, scope: !81)
!88 = !DILocation(line: 127, column: 56, scope: !81)
!89 = !DILocation(line: 128, column: 52, scope: !81)
!90 = !DILocation(line: 129, column: 5, scope: !81)
!91 = !DILocation(line: 129, scope: !81)
!92 = !DILocation(line: 131, column: 16, scope: !81)
!93 = !DILocation(line: 133, column: 5, scope: !81)
!94 = distinct !DISubprogram(name: "scan_line_for_trust", linkageName: "scan_line_for_trust", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96}
!96 = !DILocalVariable(name: "parsed", scope: !94, file: !1, line: 142, type: !7)
!97 = !DILocation(line: 142, column: 5, scope: !94)
!98 = !DILocation(line: 142, scope: !94)
!99 = !DILocation(line: 143, column: 5, scope: !94)
!100 = distinct !DISubprogram(name: "audit_add_block", linkageName: "audit_add_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 153, column: 32, scope: !100)
!102 = !DILocation(line: 155, column: 29, scope: !100)
!103 = !DILocation(line: 158, column: 29, scope: !100)
!104 = !DILocation(line: 161, column: 29, scope: !100)
!105 = distinct !DISubprogram(name: "check_missing_reasons", linkageName: "check_missing_reasons", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109}
!107 = !DILocalVariable(name: "i", scope: !105, file: !1, line: 165, type: !7)
!108 = !DILocalVariable(name: "block", scope: !105, file: !1, line: 167, type: !7)
!109 = !DILocalVariable(name: "lvl", scope: !105, file: !1, line: 170, type: !7)
!110 = !DILocation(line: 165, column: 5, scope: !105)
!111 = !DILocation(line: 165, scope: !105)
!112 = !DILocation(line: 166, column: 5, scope: !105)
!113 = !DILocation(line: 167, column: 9, scope: !105)
!114 = !DILocation(line: 167, scope: !105)
!115 = !DILocation(line: 179, column: 11, scope: !105)
!116 = !DILocation(line: 169, column: 41, scope: !105)
!117 = !DILocation(line: 170, column: 13, scope: !105)
!118 = !DILocation(line: 170, scope: !105)
!119 = distinct !DISubprogram(name: "check_ffi_without_wrapper", linkageName: "check_ffi_without_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122}
!121 = !DILocalVariable(name: "i", scope: !119, file: !1, line: 183, type: !7)
!122 = !DILocalVariable(name: "block", scope: !119, file: !1, line: 185, type: !7)
!123 = !DILocation(line: 183, column: 5, scope: !119)
!124 = !DILocation(line: 183, scope: !119)
!125 = !DILocation(line: 184, column: 5, scope: !119)
!126 = !DILocation(line: 185, column: 9, scope: !119)
!127 = !DILocation(line: 185, scope: !119)
!128 = !DILocation(line: 197, column: 11, scope: !119)
!129 = distinct !DISubprogram(name: "audit_filter_level", linkageName: "audit_filter_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133}
!131 = !DILocalVariable(name: "result", scope: !129, file: !1, line: 201, type: !7)
!132 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 202, type: !7)
!133 = !DILocalVariable(name: "block", scope: !129, file: !1, line: 204, type: !7)
!134 = !DILocation(line: 201, column: 5, scope: !129)
!135 = !DILocation(line: 201, scope: !129)
!136 = !DILocation(line: 202, column: 5, scope: !129)
!137 = !DILocation(line: 202, scope: !129)
!138 = !DILocation(line: 203, column: 5, scope: !129)
!139 = !DILocation(line: 204, column: 9, scope: !129)
!140 = !DILocation(line: 204, scope: !129)
!141 = !DILocation(line: 210, column: 5, scope: !129)
!142 = !DILocation(line: 208, column: 11, scope: !129)
!143 = distinct !DISubprogram(name: "format_block_summary", linkageName: "format_block_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "lvl", scope: !143, file: !1, line: 213, type: !7)
!146 = !DILocation(line: 213, column: 5, scope: !143)
!147 = !DILocation(line: 213, scope: !143)
!148 = !DILocation(line: 215, column: 9, scope: !143)
!149 = !DILocation(line: 217, column: 5, scope: !143)
!150 = distinct !DISubprogram(name: "validate_audit_config", linkageName: "validate_audit_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 220, column: 37, scope: !150)
!152 = !DILocation(line: 221, column: 37, scope: !150)
!153 = !DILocation(line: 222, column: 35, scope: !150)
!154 = !DILocation(line: 223, column: 35, scope: !150)
!155 = !DILocation(line: 224, column: 5, scope: !150)
!156 = distinct !DISubprogram(name: "audit_format_text", linkageName: "audit_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162, !163, !164}
!158 = !DILocalVariable(name: "out", scope: !156, file: !1, line: 227, type: !7)
!159 = !DILocalVariable(name: "i", scope: !156, file: !1, line: 236, type: !7)
!160 = !DILocalVariable(name: "block", scope: !156, file: !1, line: 238, type: !7)
!161 = !DILocalVariable(name: "summary", scope: !156, file: !1, line: 240, type: !7)
!162 = !DILocalVariable(name: "j", scope: !156, file: !1, line: 250, type: !7)
!163 = !DILocalVariable(name: "f", scope: !156, file: !1, line: 252, type: !7)
!164 = !DILocalVariable(name: "sev", scope: !156, file: !1, line: 253, type: !7)
!165 = !DILocation(line: 227, column: 5, scope: !156)
!166 = !DILocation(line: 227, scope: !156)
!167 = !DILocation(line: 229, column: 13, scope: !156)
!168 = !DILocation(line: 230, column: 13, scope: !156)
!169 = !DILocation(line: 231, column: 13, scope: !156)
!170 = !DILocation(line: 232, column: 13, scope: !156)
!171 = !DILocation(line: 233, column: 13, scope: !156)
!172 = !DILocation(line: 234, column: 13, scope: !156)
!173 = !DILocation(line: 236, column: 5, scope: !156)
!174 = !DILocation(line: 236, scope: !156)
!175 = !DILocation(line: 237, column: 5, scope: !156)
!176 = !DILocation(line: 238, column: 9, scope: !156)
!177 = !DILocation(line: 238, scope: !156)
!178 = !DILocation(line: 250, column: 5, scope: !156)
!179 = !DILocation(line: 250, scope: !156)
!180 = !DILocation(line: 251, column: 5, scope: !156)
!181 = !DILocation(line: 240, column: 13, scope: !156)
!182 = !DILocation(line: 240, scope: !156)
!183 = !DILocation(line: 241, column: 17, scope: !156)
!184 = !DILocation(line: 244, column: 25, scope: !156)
!185 = !DILocation(line: 248, column: 11, scope: !156)
!186 = !DILocation(line: 252, column: 9, scope: !156)
!187 = !DILocation(line: 252, scope: !156)
!188 = !DILocation(line: 253, column: 9, scope: !156)
!189 = !DILocation(line: 253, scope: !156)
!190 = !DILocation(line: 254, column: 13, scope: !156)
!191 = !DILocation(line: 255, column: 13, scope: !156)
!192 = !DILocation(line: 256, column: 11, scope: !156)
!193 = !DILocation(line: 258, column: 5, scope: !156)
!194 = distinct !DISubprogram(name: "audit_format_json", linkageName: "audit_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212}
!196 = !DILocalVariable(name: "lb", scope: !194, file: !1, line: 261, type: !7)
!197 = !DILocalVariable(name: "rb", scope: !194, file: !1, line: 262, type: !7)
!198 = !DILocalVariable(name: "q", scope: !194, file: !1, line: 263, type: !7)
!199 = !DILocalVariable(name: "out", scope: !194, file: !1, line: 266, type: !7)
!200 = !DILocalVariable(name: "i", scope: !194, file: !1, line: 274, type: !7)
!201 = !DILocalVariable(name: "block_count", scope: !194, file: !1, line: 275, type: !7)
!202 = !DILocalVariable(name: "block", scope: !194, file: !1, line: 277, type: !7)
!203 = !DILocalVariable(name: "lvl", scope: !194, file: !1, line: 282, type: !7)
!204 = !DILocalVariable(name: "esc_file", scope: !194, file: !1, line: 283, type: !7)
!205 = !DILocalVariable(name: "esc_reason", scope: !194, file: !1, line: 284, type: !7)
!206 = !DILocalVariable(name: "j", scope: !194, file: !1, line: 300, type: !7)
!207 = !DILocalVariable(name: "finding_count", scope: !194, file: !1, line: 301, type: !7)
!208 = !DILocalVariable(name: "f", scope: !194, file: !1, line: 303, type: !7)
!209 = !DILocalVariable(name: "sev", scope: !194, file: !1, line: 307, type: !7)
!210 = !DILocalVariable(name: "esc_cat", scope: !194, file: !1, line: 308, type: !7)
!211 = !DILocalVariable(name: "esc_msg", scope: !194, file: !1, line: 309, type: !7)
!212 = !DILocalVariable(name: "esc_fp", scope: !194, file: !1, line: 310, type: !7)
!213 = !DILocation(line: 261, column: 5, scope: !194)
!214 = !DILocation(line: 261, scope: !194)
!215 = !DILocation(line: 262, column: 5, scope: !194)
!216 = !DILocation(line: 262, scope: !194)
!217 = !DILocation(line: 263, column: 5, scope: !194)
!218 = !DILocation(line: 263, scope: !194)
!219 = !DILocation(line: 266, column: 5, scope: !194)
!220 = !DILocation(line: 266, scope: !194)
!221 = !DILocation(line: 267, column: 9, scope: !194)
!222 = !DILocation(line: 268, column: 9, scope: !194)
!223 = !DILocation(line: 269, column: 9, scope: !194)
!224 = !DILocation(line: 270, column: 9, scope: !194)
!225 = !DILocation(line: 271, column: 9, scope: !194)
!226 = !DILocation(line: 272, column: 9, scope: !194)
!227 = !DILocation(line: 273, column: 9, scope: !194)
!228 = !DILocation(line: 274, column: 5, scope: !194)
!229 = !DILocation(line: 274, scope: !194)
!230 = !DILocation(line: 275, column: 5, scope: !194)
!231 = !DILocation(line: 275, scope: !194)
!232 = !DILocation(line: 276, column: 5, scope: !194)
!233 = !DILocation(line: 277, column: 9, scope: !194)
!234 = !DILocation(line: 277, scope: !194)
!235 = !DILocation(line: 293, column: 11, scope: !194)
!236 = !DILocation(line: 291, column: 25, scope: !194)
!237 = !DILocation(line: 280, column: 21, scope: !194)
!238 = !DILocation(line: 282, column: 13, scope: !194)
!239 = !DILocation(line: 282, scope: !194)
!240 = !DILocation(line: 283, column: 13, scope: !194)
!241 = !DILocation(line: 283, scope: !194)
!242 = !DILocation(line: 284, column: 13, scope: !194)
!243 = !DILocation(line: 284, scope: !194)
!244 = !DILocation(line: 285, column: 17, scope: !194)
!245 = !DILocation(line: 286, column: 17, scope: !194)
!246 = !DILocation(line: 287, column: 17, scope: !194)
!247 = !DILocation(line: 288, column: 17, scope: !194)
!248 = !DILocation(line: 289, column: 17, scope: !194)
!249 = !DILocation(line: 290, column: 17, scope: !194)
!250 = !DILocation(line: 296, column: 13, scope: !194)
!251 = !DILocation(line: 298, column: 9, scope: !194)
!252 = !DILocation(line: 299, column: 9, scope: !194)
!253 = !DILocation(line: 300, column: 5, scope: !194)
!254 = !DILocation(line: 300, scope: !194)
!255 = !DILocation(line: 301, column: 5, scope: !194)
!256 = !DILocation(line: 301, scope: !194)
!257 = !DILocation(line: 302, column: 5, scope: !194)
!258 = !DILocation(line: 303, column: 9, scope: !194)
!259 = !DILocation(line: 303, scope: !194)
!260 = !DILocation(line: 319, column: 11, scope: !194)
!261 = !DILocation(line: 305, column: 17, scope: !194)
!262 = !DILocation(line: 307, column: 9, scope: !194)
!263 = !DILocation(line: 307, scope: !194)
!264 = !DILocation(line: 308, column: 9, scope: !194)
!265 = !DILocation(line: 308, scope: !194)
!266 = !DILocation(line: 309, column: 9, scope: !194)
!267 = !DILocation(line: 309, scope: !194)
!268 = !DILocation(line: 310, column: 9, scope: !194)
!269 = !DILocation(line: 310, scope: !194)
!270 = !DILocation(line: 311, column: 13, scope: !194)
!271 = !DILocation(line: 312, column: 13, scope: !194)
!272 = !DILocation(line: 313, column: 13, scope: !194)
!273 = !DILocation(line: 314, column: 13, scope: !194)
!274 = !DILocation(line: 315, column: 13, scope: !194)
!275 = !DILocation(line: 316, column: 13, scope: !194)
!276 = !DILocation(line: 317, column: 13, scope: !194)
!277 = !DILocation(line: 318, column: 23, scope: !194)
!278 = !DILocation(line: 322, column: 13, scope: !194)
!279 = !DILocation(line: 324, column: 9, scope: !194)
!280 = !DILocation(line: 325, column: 9, scope: !194)
!281 = !DILocation(line: 326, column: 5, scope: !194)

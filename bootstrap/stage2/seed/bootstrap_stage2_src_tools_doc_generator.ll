; ModuleID = 'bootstrap/stage2/src/tools/doc/generator.vl'
source_filename = "bootstrap/stage2/src/tools/doc/generator.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"&amp;\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&lt;\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&gt;\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"&quot;\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"docs/\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Vela Project\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"0.1.0\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"brief:\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"brief:\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"description:\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"description:\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"example:\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"example:\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"returns:\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"returns:\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"throws:\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"throws:\00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deprecated:\00" }>
@.vstr.30 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deprecated:\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.32 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"deprecated_msg:\00" }>
@.vstr.33 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"deprecated_msg:\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"since:\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"since:\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"///\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"function\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"()\00" }>
@.vstr.47 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.48 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"private\00" }>
@.vstr.52 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"# Module: \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.54 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"No documented symbols.\0A\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"## \00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.60 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"**Signature:** `\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"`\0A\0A\00" }>
@.vstr.62 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"**Type:** `\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"`\0A\0A\00" }>
@.vstr.64 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"**Returns:** \00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.66 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"**Throws:** \00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.68 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"> **Deprecated**\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.71 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"### Example\0A\0A```\0A\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"\0A```\0A\0A\00" }>
@.vstr.73 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"*Since: \00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"*\0A\0A\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"---\0A\0A\00" }>
@.vstr.76 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"<html><head><title>\00" }>
@.vstr.77 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"</title></head><body>\0A\00" }>
@.vstr.78 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<h1>Module: \00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h1>\0A\00" }>
@.vstr.80 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"<p>No documented symbols.</p>\0A</body></html>\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.82 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"<div class=\00" }>
@.vstr.83 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"symbol\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">\0A\00" }>
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<h2>\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h2>\0A\00" }>
@.vstr.88 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<p class=\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"brief\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.91 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.92 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"<p>\00" }>
@.vstr.93 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"<code>\00" }>
@.vstr.95 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"</code>\0A\00" }>
@.vstr.96 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"<p><strong>Returns:</strong> \00" }>
@.vstr.97 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.98 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<p class=\00" }>
@.vstr.99 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.100 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"><strong>Deprecated</strong>\00" }>
@.vstr.101 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.102 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.103 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"<pre>\00" }>
@.vstr.104 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"</pre>\0A\00" }>
@.vstr.105 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"</div>\0A\00" }>
@.vstr.106 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"</body></html>\00" }>
@.vstr.107 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"# \00" }>
@.vstr.108 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.109 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.110 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"## Modules\0A\0A\00" }>
@.vstr.111 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"No modules documented.\0A\00" }>
@.vstr.112 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"- **\00" }>
@.vstr.113 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"** (\00" }>
@.vstr.114 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" symbols)\0A\00" }>
@.vstr.115 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\0ATotal symbols: \00" }>
@.vstr.116 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.117 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"<html><head><title>\00" }>
@.vstr.118 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"</title></head><body>\0A\00" }>
@.vstr.119 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<h1>\00" }>
@.vstr.120 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.121 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h1>\0A\00" }>
@.vstr.122 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"<h2>Modules</h2>\0A<ul>\0A\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<li>\00" }>
@.vstr.124 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.125 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" symbols)</li>\0A\00" }>
@.vstr.126 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"</ul>\0A<p>Total symbols: \00" }>
@.vstr.127 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.128 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"</body></html>\00" }>
@.vstr.129 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"error: output_dir must not be empty\00" }>
@.vstr.130 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"error: output_format must be 0 (html) or 1 (markdown)\00" }>
@.vstr.131 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"error: project_name must not be empty\00" }>
@.vstr.132 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.133 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define internal i64 @contains_substr(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !9
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !13, !tbaa !9
  %call3 = call i64 @len(i64 %haystack2), !dbg !13
  %needle4 = load i64, ptr %needle, align 8, !dbg !13, !tbaa !9
  %call5 = call i64 @len(i64 %needle4), !dbg !13
  %lt = icmp slt i64 %call3, %call5, !dbg !13
  %lt.i64 = zext i1 %lt to i64, !dbg !13
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !13
  br i1 %cond6, label %then7, label %else8, !dbg !13

then7:                                            ; preds = %merge
  ret i64 0, !dbg !14

else8:                                            ; preds = %merge
  br label %merge9, !dbg !14

merge9:                                           ; preds = %else8
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !9
  %call11 = call i64 @len(i64 %haystack10), !dbg !15
  %needle12 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !9
  %call13 = call i64 @len(i64 %needle12), !dbg !15
  %sub = sub i64 %call11, %call13, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !6, !DIExpression(), !16)
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !9
    #dbg_declare(ptr %i, !8, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge29, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %lt15 = icmp slt i64 %i14, %add, !dbg !19
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !19
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !19
  br i1 %cond17, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %haystack18 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !9
  %i19 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %i20 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %needle21 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %call22 = call i64 @len(i64 %needle21), !dbg !19
  %add23 = add i64 %i20, %call22, !dbg !19
  %call24 = call i64 @slice(i64 %haystack18, i64 %i19, i64 %add23), !dbg !19
  %needle25 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %streq = call i64 @str_eq(i64 %call24, i64 %needle25), !dbg !19
  %cond26 = trunc i64 %streq to i1, !dbg !19
  br i1 %cond26, label %then27, label %else28, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !20

then27:                                           ; preds = %while.body
  ret i64 1, !dbg !21

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !21

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !22, !tbaa !9
  %add31 = add i64 %i30, 1, !dbg !22
  store i64 %add31, ptr %i, align 8, !dbg !22, !tbaa !9
  br label %while.cond, !dbg !22
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @trim_leading(i64 %0) !dbg !23 {
entry:
  %s = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %s, align 8, !dbg !20
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27, !tbaa !9
    #dbg_declare(ptr %i, !25, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !29, !tbaa !9
  %s2 = load i64, ptr %s, align 8, !dbg !29, !tbaa !9
  %call = call i64 @len(i64 %s2), !dbg !29
  %lt = icmp slt i64 %i1, %call, !dbg !29
  %lt.i64 = zext i1 %lt to i64, !dbg !29
  %cond = trunc i64 %lt.i64 to i1, !dbg !29
  br i1 %cond, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !30, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !30, !tbaa !9
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !30
  %b = alloca i64, align 8, !dbg !30
  store i64 %chr, ptr %b, align 8, !dbg !30
    #dbg_declare(ptr %b, !26, !DIExpression(), !31)
  %ne = icmp ne i64 %chr, 32, !dbg !30
  %ne.i64 = zext i1 %ne to i64, !dbg !30
  %and.l = trunc i64 %ne.i64 to i1, !dbg !30
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !30

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !32

and.rhs:                                          ; preds = %while.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !30
  %ne.i646 = zext i1 %ne5 to i64, !dbg !30
  %and.r = trunc i64 %ne.i646 to i1, !dbg !30
  br label %and.merge, !dbg !30

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i646, %and.rhs ], !dbg !30
  %cond7 = trunc i64 %and to i1, !dbg !30
  br i1 %cond7, label %then, label %else, !dbg !30

then:                                             ; preds = %and.merge
  %s8 = load i64, ptr %s, align 8, !dbg !33, !tbaa !9
  %i9 = load i64, ptr %i, align 8, !dbg !33, !tbaa !9
  %s10 = load i64, ptr %s, align 8, !dbg !33, !tbaa !9
  %call11 = call i64 @len(i64 %s10), !dbg !33
  %call12 = call i64 @slice(i64 %s8, i64 %i9, i64 %call11), !dbg !33
  ret i64 %call12, !dbg !33

else:                                             ; preds = %and.merge
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !34, !tbaa !9
  %add = add i64 %i13, 1, !dbg !34
  store i64 %add, ptr %i, align 8, !dbg !34, !tbaa !9
  br label %while.cond, !dbg !34
}

declare i64 @byte_at(i64, i64)

define internal i64 @escape_html(i64 %0) !dbg !35 {
entry:
  %s = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %s, align 8, !dbg !32
  %out = alloca i64, align 8, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !40, !tbaa !9
    #dbg_declare(ptr %out, !37, !DIExpression(), !41)
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42, !tbaa !9
    #dbg_declare(ptr %i, !38, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !44, !tbaa !9
  %s2 = load i64, ptr %s, align 8, !dbg !44, !tbaa !9
  %call = call i64 @len(i64 %s2), !dbg !44
  %lt = icmp slt i64 %i1, %call, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !45, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !45, !tbaa !9
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !45
  %b = alloca i64, align 8, !dbg !45
  store i64 %chr, ptr %b, align 8, !dbg !45
    #dbg_declare(ptr %b, !39, !DIExpression(), !46)
  %eq = icmp eq i64 %chr, 38, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond5, label %then, label %else, !dbg !45

while.end:                                        ; preds = %while.cond
  %out42 = load i64, ptr %out, align 8, !dbg !47, !tbaa !9
  ret i64 %out42, !dbg !47

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !48, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !48
  store i64 %concat, ptr %out, align 8, !dbg !48, !tbaa !9
  br label %merge, !dbg !48

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 60, !dbg !48
  %eq.i648 = zext i1 %eq7 to i64, !dbg !48
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !48
  br i1 %cond9, label %then10, label %else11, !dbg !48

merge:                                            ; preds = %merge12, %then
  %ifval39 = phi i64 [ %concat, %then ], [ %ifval38, %merge12 ], !dbg !49
  %i40 = load i64, ptr %i, align 8, !dbg !50, !tbaa !9
  %add41 = add i64 %i40, 1, !dbg !50
  store i64 %add41, ptr %i, align 8, !dbg !50, !tbaa !9
  br label %while.cond, !dbg !50

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !51, !tbaa !9
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !51
  store i64 %concat14, ptr %out, align 8, !dbg !51, !tbaa !9
  br label %merge12, !dbg !51

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 62, !dbg !51
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !51
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !51
  br i1 %cond17, label %then18, label %else19, !dbg !51

merge12:                                          ; preds = %merge20, %then10
  %ifval38 = phi i64 [ %concat14, %then10 ], [ %ifval37, %merge20 ], !dbg !49
  br label %merge, !dbg !49

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !52, !tbaa !9
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !52
  store i64 %concat22, ptr %out, align 8, !dbg !52, !tbaa !9
  br label %merge20, !dbg !52

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 34, !dbg !52
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !52
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !52
  br i1 %cond25, label %then26, label %else27, !dbg !52

merge20:                                          ; preds = %merge28, %then18
  %ifval37 = phi i64 [ %concat22, %then18 ], [ %ifval, %merge28 ], !dbg !49
  br label %merge12, !dbg !49

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !53, !tbaa !9
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !53
  store i64 %concat30, ptr %out, align 8, !dbg !53, !tbaa !9
  br label %merge28, !dbg !53

else27:                                           ; preds = %else19
  %out31 = load i64, ptr %out, align 8, !dbg !49, !tbaa !9
  %s32 = load i64, ptr %s, align 8, !dbg !49, !tbaa !9
  %i33 = load i64, ptr %i, align 8, !dbg !49, !tbaa !9
  %i34 = load i64, ptr %i, align 8, !dbg !49, !tbaa !9
  %add = add i64 %i34, 1, !dbg !49
  %call35 = call i64 @slice(i64 %s32, i64 %i33, i64 %add), !dbg !49
  %concat36 = call i64 @__vela_string_concat(i64 %out31, i64 %call35), !dbg !49
  store i64 %concat36, ptr %out, align 8, !dbg !49, !tbaa !9
  br label %merge28, !dbg !49

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %concat30, %then26 ], [ %concat36, %else27 ], !dbg !49
  br label %merge20, !dbg !49
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @extract_value_at(i64 %0, i64 %1) !dbg !54 {
entry:
  %raw = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %raw, align 8, !dbg !47
  %offset = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %offset, align 8, !dbg !47
  %s = alloca i64, align 8, !dbg !58
  %offset1 = load i64, ptr %offset, align 8, !dbg !58, !tbaa !9
  store i64 %offset1, ptr %s, align 8, !dbg !58, !tbaa !9
    #dbg_declare(ptr %s, !56, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %merge, %entry
  %s2 = load i64, ptr %s, align 8, !dbg !60, !tbaa !9
  %raw3 = load i64, ptr %raw, align 8, !dbg !60, !tbaa !9
  %call = call i64 @len(i64 %raw3), !dbg !60
  %lt = icmp slt i64 %s2, %call, !dbg !60
  %lt.i64 = zext i1 %lt to i64, !dbg !60
  %cond = trunc i64 %lt.i64 to i1, !dbg !60
  br i1 %cond, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %raw4 = load i64, ptr %raw, align 8, !dbg !60, !tbaa !9
  %s5 = load i64, ptr %s, align 8, !dbg !60, !tbaa !9
  %chr = call i64 @byte_at(i64 %raw4, i64 %s5), !dbg !60
  %ne = icmp ne i64 %chr, 32, !dbg !60
  %ne.i64 = zext i1 %ne to i64, !dbg !60
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !60
  br i1 %cond6, label %then, label %else, !dbg !60

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !61

then:                                             ; preds = %while.body
  %e = alloca i64, align 8, !dbg !62
  %s7 = load i64, ptr %s, align 8, !dbg !62, !tbaa !9
  store i64 %s7, ptr %e, align 8, !dbg !62, !tbaa !9
    #dbg_declare(ptr %e, !57, !DIExpression(), !63)
  br label %while.cond8, !dbg !64

else:                                             ; preds = %while.body
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %s34 = load i64, ptr %s, align 8, !dbg !66, !tbaa !9
  %add35 = add i64 %s34, 1, !dbg !66
  store i64 %add35, ptr %s, align 8, !dbg !66, !tbaa !9
  br label %while.cond, !dbg !66

while.cond8:                                      ; preds = %merge23, %then
  %e11 = load i64, ptr %e, align 8, !dbg !64, !tbaa !9
  %raw12 = load i64, ptr %raw, align 8, !dbg !64, !tbaa !9
  %call13 = call i64 @len(i64 %raw12), !dbg !64
  %lt14 = icmp slt i64 %e11, %call13, !dbg !64
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !64
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !64
  br i1 %cond16, label %while.body9, label %while.end10, !dbg !64

while.body9:                                      ; preds = %while.cond8
  %raw17 = load i64, ptr %raw, align 8, !dbg !64, !tbaa !9
  %e18 = load i64, ptr %e, align 8, !dbg !64, !tbaa !9
  %chr19 = call i64 @byte_at(i64 %raw17, i64 %e18), !dbg !64
  %eq = icmp eq i64 %chr19, 44, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond20, label %then21, label %else22, !dbg !64

while.end10:                                      ; preds = %while.cond8
  %raw29 = load i64, ptr %raw, align 8, !dbg !65, !tbaa !9
  %s30 = load i64, ptr %s, align 8, !dbg !65, !tbaa !9
  %raw31 = load i64, ptr %raw, align 8, !dbg !65, !tbaa !9
  %call32 = call i64 @len(i64 %raw31), !dbg !65
  %call33 = call i64 @slice(i64 %raw29, i64 %s30, i64 %call32), !dbg !65
  ret i64 %call33, !dbg !65

then21:                                           ; preds = %while.body9
  %raw24 = load i64, ptr %raw, align 8, !dbg !67, !tbaa !9
  %s25 = load i64, ptr %s, align 8, !dbg !67, !tbaa !9
  %e26 = load i64, ptr %e, align 8, !dbg !67, !tbaa !9
  %call27 = call i64 @slice(i64 %raw24, i64 %s25, i64 %e26), !dbg !67
  ret i64 %call27, !dbg !67

else22:                                           ; preds = %while.body9
  br label %merge23, !dbg !67

merge23:                                          ; preds = %else22
  %e28 = load i64, ptr %e, align 8, !dbg !68, !tbaa !9
  %add = add i64 %e28, 1, !dbg !68
  store i64 %add, ptr %e, align 8, !dbg !68, !tbaa !9
  br label %while.cond8, !dbg !68
}

define internal i64 @find_field(i64 %0, i64 %1) !dbg !69 {
entry:
  %raw = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %raw, align 8, !dbg !61
  %key = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %key, align 8, !dbg !61
  %raw1 = load i64, ptr %raw, align 8, !dbg !61, !tbaa !9
  %call = call i64 @len(i64 %raw1), !dbg !61
  %key2 = load i64, ptr %key, align 8, !dbg !61, !tbaa !9
  %call3 = call i64 @len(i64 %key2), !dbg !61
  %lt = icmp slt i64 %call, %call3, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %raw4 = load i64, ptr %raw, align 8, !dbg !74, !tbaa !9
  %call5 = call i64 @len(i64 %raw4), !dbg !74
  %key6 = load i64, ptr %key, align 8, !dbg !74, !tbaa !9
  %call7 = call i64 @len(i64 %key6), !dbg !74
  %sub = sub i64 %call5, %call7, !dbg !74
  %add = add i64 %sub, 1, !dbg !74
  %limit = alloca i64, align 8, !dbg !74
  store i64 %add, ptr %limit, align 8, !dbg !74
    #dbg_declare(ptr %limit, !71, !DIExpression(), !75)
  %pos = alloca i64, align 8, !dbg !76
  store i64 0, ptr %pos, align 8, !dbg !76, !tbaa !9
    #dbg_declare(ptr %pos, !72, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge23, %merge
  %pos8 = load i64, ptr %pos, align 8, !dbg !78, !tbaa !9
  %lt9 = icmp slt i64 %pos8, %add, !dbg !78
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !78
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !78
  br i1 %cond11, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %raw12 = load i64, ptr %raw, align 8, !dbg !78, !tbaa !9
  %pos13 = load i64, ptr %pos, align 8, !dbg !78, !tbaa !9
  %pos14 = load i64, ptr %pos, align 8, !dbg !78, !tbaa !9
  %key15 = load i64, ptr %key, align 8, !dbg !78, !tbaa !9
  %call16 = call i64 @len(i64 %key15), !dbg !78
  %add17 = add i64 %pos14, %call16, !dbg !78
  %call18 = call i64 @slice(i64 %raw12, i64 %pos13, i64 %add17), !dbg !78
  %key19 = load i64, ptr %key, align 8, !dbg !78, !tbaa !9
  %streq = call i64 @str_eq(i64 %call18, i64 %key19), !dbg !78
  %cond20 = trunc i64 %streq to i1, !dbg !78
  br i1 %cond20, label %then21, label %else22, !dbg !78

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !79

then21:                                           ; preds = %while.body
  %raw24 = load i64, ptr %raw, align 8, !dbg !80, !tbaa !9
  %pos25 = load i64, ptr %pos, align 8, !dbg !80, !tbaa !9
  %key26 = load i64, ptr %key, align 8, !dbg !80, !tbaa !9
  %call27 = call i64 @len(i64 %key26), !dbg !80
  %add28 = add i64 %pos25, %call27, !dbg !80
  %call29 = call i64 @extract_value_at(i64 %raw24, i64 %add28), !dbg !80
  ret i64 %call29, !dbg !80

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !80

merge23:                                          ; preds = %else22
  %pos30 = load i64, ptr %pos, align 8, !dbg !81, !tbaa !9
  %add31 = add i64 %pos30, 1, !dbg !81
  store i64 %add31, ptr %pos, align 8, !dbg !81, !tbaa !9
  br label %while.cond, !dbg !81
}

define i64 @DocAnnotation.__field_get_brief(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %brief = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %brief, !dbg !79
}

define i64 @DocAnnotation.__field_set_brief(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %description = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %description, !dbg !79
}

define i64 @DocAnnotation.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_example(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %example = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %example, !dbg !79
}

define i64 @DocAnnotation.__field_set_example(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_returns_desc(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %returns_desc = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %returns_desc, !dbg !79
}

define i64 @DocAnnotation.__field_set_returns_desc(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_throws_desc(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %throws_desc = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %throws_desc, !dbg !79
}

define i64 @DocAnnotation.__field_set_throws_desc(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_deprecated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %deprecated = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %deprecated, !dbg !79
}

define i64 @DocAnnotation.__field_set_deprecated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_deprecated_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  %deprecated_msg = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %deprecated_msg, !dbg !79
}

define i64 @DocAnnotation.__field_set_deprecated_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocAnnotation.__field_get_since_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !79
  %since_version = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %since_version, !dbg !79
}

define i64 @DocAnnotation.__field_set_since_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %name, !dbg !79
}

define i64 @DocSymbol.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %kind = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %kind, !dbg !79
}

define i64 @DocSymbol.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_module_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %module_path = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %module_path, !dbg !79
}

define i64 @DocSymbol.__field_set_module_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_visibility(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %visibility = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %visibility, !dbg !79
}

define i64 @DocSymbol.__field_set_visibility(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_annotation(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %annotation = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %annotation, !dbg !79
}

define i64 @DocSymbol.__field_set_annotation(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocSymbol.__field_get_line_number(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %line_number = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %line_number, !dbg !79
}

define i64 @DocSymbol.__field_set_line_number(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocModule.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %name, !dbg !79
}

define i64 @DocModule.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocModule.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %path = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %path, !dbg !79
}

define i64 @DocModule.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocModule.__field_get_symbols(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %symbols = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %symbols, !dbg !79
}

define i64 @DocModule.__field_set_symbols(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocModule.__field_get_submodules(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %submodules = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %submodules, !dbg !79
}

define i64 @DocModule.__field_set_submodules(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocIndex.__field_get_modules(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %modules = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %modules, !dbg !79
}

define i64 @DocIndex.__field_set_modules(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocIndex.__field_get_total_symbols(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %total_symbols = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %total_symbols, !dbg !79
}

define i64 @DocIndex.__field_set_total_symbols(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_output_format(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %output_format, !dbg !79
}

define i64 @DocConfig.__field_set_output_format(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_output_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %output_dir = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %output_dir, !dbg !79
}

define i64 @DocConfig.__field_set_output_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_include_private(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %include_private = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %include_private, !dbg !79
}

define i64 @DocConfig.__field_set_include_private(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_include_examples(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %include_examples = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %include_examples, !dbg !79
}

define i64 @DocConfig.__field_set_include_examples(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_project_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %project_name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %project_name, !dbg !79
}

define i64 @DocConfig.__field_set_project_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @DocConfig.__field_get_project_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %project_version = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %project_version, !dbg !79
}

define i64 @DocConfig.__field_set_project_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @create_doc_config() !dbg !82 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 0, ptr %field, align 8, !dbg !83
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !83
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 0, ptr %field2, align 8, !dbg !83
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !83
  store i64 1, ptr %field3, align 8, !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !83
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  ret i64 %struct.i64, !dbg !83
}

declare noalias ptr @malloc(i32)

define i64 @create_doc_index() !dbg !84 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %call = call i64 @List.new(), !dbg !85
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %call, ptr %field, align 8, !dbg !85
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 0, ptr %field1, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  ret i64 %struct.i64, !dbg !85
}

declare i64 @List.new()

define i64 @create_doc_annotation() !dbg !86 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !87
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !87
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !87
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !87
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !87
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !87
  store i64 0, ptr %field5, align 8, !dbg !87
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !87
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !87
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !87
  ret i64 %struct.i64, !dbg !87
}

define i64 @parse_doc_annotation(i64 %0) !dbg !88 {
entry:
  %raw = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %raw, align 8, !dbg !87
  %ann = alloca i64, align 8, !dbg !92
  %call = call i64 @create_doc_annotation(), !dbg !92
  store i64 %call, ptr %ann, align 8, !dbg !92, !tbaa !9
    #dbg_declare(ptr %ann, !90, !DIExpression(), !93)
  %raw1 = load i64, ptr %raw, align 8, !dbg !92, !tbaa !9
  %call2 = call i64 @len(i64 %raw1), !dbg !92
  %eq = icmp eq i64 %call2, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  %ann3 = load i64, ptr %ann, align 8, !dbg !94, !tbaa !9
  ret i64 %ann3, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %raw4 = load i64, ptr %raw, align 8, !dbg !94, !tbaa !9
  %call5 = call i64 @contains_substr(i64 %raw4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !94
  %cond6 = trunc i64 %call5 to i1, !dbg !94
  br i1 %cond6, label %then7, label %else8, !dbg !94

then7:                                            ; preds = %merge
  %raw10 = load i64, ptr %raw, align 8, !dbg !95, !tbaa !9
  %call11 = call i64 @find_field(i64 %raw10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !95
  %ann12 = load i64, ptr %ann, align 8, !dbg !95, !tbaa !9
  %s.ptr = inttoptr i64 %ann12 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !95
  store i64 %call11, ptr %field, align 8, !dbg !95
  br label %merge9, !dbg !95

else8:                                            ; preds = %merge
  br label %merge9, !dbg !95

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call11, %then7 ], [ 0, %else8 ], !dbg !95
  %raw13 = load i64, ptr %raw, align 8, !dbg !95, !tbaa !9
  %call14 = call i64 @contains_substr(i64 %raw13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !95
  %cond15 = trunc i64 %call14 to i1, !dbg !95
  br i1 %cond15, label %then16, label %else17, !dbg !95

then16:                                           ; preds = %merge9
  %raw19 = load i64, ptr %raw, align 8, !dbg !96, !tbaa !9
  %call20 = call i64 @find_field(i64 %raw19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !96
  %ann21 = load i64, ptr %ann, align 8, !dbg !96, !tbaa !9
  %s.ptr22 = inttoptr i64 %ann21 to ptr, !dbg !96
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !96
  store i64 %call20, ptr %field23, align 8, !dbg !96
  br label %merge18, !dbg !96

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !96

merge18:                                          ; preds = %else17, %then16
  %ifval24 = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !96
  %raw25 = load i64, ptr %raw, align 8, !dbg !96, !tbaa !9
  %call26 = call i64 @contains_substr(i64 %raw25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !96
  %cond27 = trunc i64 %call26 to i1, !dbg !96
  br i1 %cond27, label %then28, label %else29, !dbg !96

then28:                                           ; preds = %merge18
  %raw31 = load i64, ptr %raw, align 8, !dbg !97, !tbaa !9
  %call32 = call i64 @find_field(i64 %raw31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !97
  %ann33 = load i64, ptr %ann, align 8, !dbg !97, !tbaa !9
  %s.ptr34 = inttoptr i64 %ann33 to ptr, !dbg !97
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !97
  store i64 %call32, ptr %field35, align 8, !dbg !97
  br label %merge30, !dbg !97

else29:                                           ; preds = %merge18
  br label %merge30, !dbg !97

merge30:                                          ; preds = %else29, %then28
  %ifval36 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !97
  %raw37 = load i64, ptr %raw, align 8, !dbg !97, !tbaa !9
  %call38 = call i64 @contains_substr(i64 %raw37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !97
  %cond39 = trunc i64 %call38 to i1, !dbg !97
  br i1 %cond39, label %then40, label %else41, !dbg !97

then40:                                           ; preds = %merge30
  %raw43 = load i64, ptr %raw, align 8, !dbg !98, !tbaa !9
  %call44 = call i64 @find_field(i64 %raw43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !98
  %ann45 = load i64, ptr %ann, align 8, !dbg !98, !tbaa !9
  %s.ptr46 = inttoptr i64 %ann45 to ptr, !dbg !98
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !98
  store i64 %call44, ptr %field47, align 8, !dbg !98
  br label %merge42, !dbg !98

else41:                                           ; preds = %merge30
  br label %merge42, !dbg !98

merge42:                                          ; preds = %else41, %then40
  %ifval48 = phi i64 [ %call44, %then40 ], [ 0, %else41 ], !dbg !98
  %raw49 = load i64, ptr %raw, align 8, !dbg !98, !tbaa !9
  %call50 = call i64 @contains_substr(i64 %raw49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !98
  %cond51 = trunc i64 %call50 to i1, !dbg !98
  br i1 %cond51, label %then52, label %else53, !dbg !98

then52:                                           ; preds = %merge42
  %raw55 = load i64, ptr %raw, align 8, !dbg !99, !tbaa !9
  %call56 = call i64 @find_field(i64 %raw55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !99
  %ann57 = load i64, ptr %ann, align 8, !dbg !99, !tbaa !9
  %s.ptr58 = inttoptr i64 %ann57 to ptr, !dbg !99
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 4, !dbg !99
  store i64 %call56, ptr %field59, align 8, !dbg !99
  br label %merge54, !dbg !99

else53:                                           ; preds = %merge42
  br label %merge54, !dbg !99

merge54:                                          ; preds = %else53, %then52
  %ifval60 = phi i64 [ %call56, %then52 ], [ 0, %else53 ], !dbg !99
  %raw61 = load i64, ptr %raw, align 8, !dbg !99, !tbaa !9
  %call62 = call i64 @contains_substr(i64 %raw61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !99
  %cond63 = trunc i64 %call62 to i1, !dbg !99
  br i1 %cond63, label %then64, label %else65, !dbg !99

then64:                                           ; preds = %merge54
  %raw67 = load i64, ptr %raw, align 8, !dbg !100, !tbaa !9
  %call68 = call i64 @find_field(i64 %raw67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !100
  %val = alloca i64, align 8, !dbg !100
  store i64 %call68, ptr %val, align 8, !dbg !100
    #dbg_declare(ptr %val, !91, !DIExpression(), !101)
  %streq = call i64 @str_eq(i64 %call68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !100
  %cond69 = trunc i64 %streq to i1, !dbg !100
  br i1 %cond69, label %then70, label %else71, !dbg !100

else65:                                           ; preds = %merge54
  br label %merge66, !dbg !102

merge66:                                          ; preds = %else65, %merge72
  %ifval77 = phi i64 [ %ifval76, %merge72 ], [ 0, %else65 ], !dbg !102
  %raw78 = load i64, ptr %raw, align 8, !dbg !102, !tbaa !9
  %call79 = call i64 @contains_substr(i64 %raw78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !102
  %cond80 = trunc i64 %call79 to i1, !dbg !102
  br i1 %cond80, label %then81, label %else82, !dbg !102

then70:                                           ; preds = %then64
  %ann73 = load i64, ptr %ann, align 8, !dbg !102, !tbaa !9
  %s.ptr74 = inttoptr i64 %ann73 to ptr, !dbg !102
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 5, !dbg !102
  store i64 1, ptr %field75, align 8, !dbg !102
  br label %merge72, !dbg !102

else71:                                           ; preds = %then64
  br label %merge72, !dbg !102

merge72:                                          ; preds = %else71, %then70
  %ifval76 = phi i64 [ 1, %then70 ], [ 0, %else71 ], !dbg !102
  br label %merge66, !dbg !102

then81:                                           ; preds = %merge66
  %raw84 = load i64, ptr %raw, align 8, !dbg !103, !tbaa !9
  %call85 = call i64 @find_field(i64 %raw84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !103
  %ann86 = load i64, ptr %ann, align 8, !dbg !103, !tbaa !9
  %s.ptr87 = inttoptr i64 %ann86 to ptr, !dbg !103
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 6, !dbg !103
  store i64 %call85, ptr %field88, align 8, !dbg !103
  br label %merge83, !dbg !103

else82:                                           ; preds = %merge66
  br label %merge83, !dbg !103

merge83:                                          ; preds = %else82, %then81
  %ifval89 = phi i64 [ %call85, %then81 ], [ 0, %else82 ], !dbg !103
  %raw90 = load i64, ptr %raw, align 8, !dbg !103, !tbaa !9
  %call91 = call i64 @contains_substr(i64 %raw90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !103
  %cond92 = trunc i64 %call91 to i1, !dbg !103
  br i1 %cond92, label %then93, label %else94, !dbg !103

then93:                                           ; preds = %merge83
  %raw96 = load i64, ptr %raw, align 8, !dbg !104, !tbaa !9
  %call97 = call i64 @find_field(i64 %raw96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !104
  %ann98 = load i64, ptr %ann, align 8, !dbg !104, !tbaa !9
  %s.ptr99 = inttoptr i64 %ann98 to ptr, !dbg !104
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 7, !dbg !104
  store i64 %call97, ptr %field100, align 8, !dbg !104
  br label %merge95, !dbg !104

else94:                                           ; preds = %merge83
  br label %merge95, !dbg !104

merge95:                                          ; preds = %else94, %then93
  %ifval101 = phi i64 [ %call97, %then93 ], [ 0, %else94 ], !dbg !104
  %ann102 = load i64, ptr %ann, align 8, !dbg !105, !tbaa !9
  ret i64 %ann102, !dbg !105
}

define i64 @extract_doc_comment(i64 %0) !dbg !106 {
entry:
  %line = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %line, align 8, !dbg !105
  %line1 = load i64, ptr %line, align 8, !dbg !109, !tbaa !9
  %call = call i64 @trim_leading(i64 %line1), !dbg !109
  %trimmed = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %trimmed, align 8, !dbg !109
    #dbg_declare(ptr %trimmed, !108, !DIExpression(), !110)
  %call2 = call i64 @starts_with(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !109
  %not.cmp = icmp eq i64 %call2, 0, !dbg !109
  %not = zext i1 %not.cmp to i64, !dbg !109
  %cond = trunc i64 %not to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %call3 = call i64 @len(i64 %call), !dbg !111
  %le = icmp sle i64 %call3, 3, !dbg !111
  %le.i64 = zext i1 %le to i64, !dbg !111
  %cond4 = trunc i64 %le.i64 to i1, !dbg !111
  br i1 %cond4, label %then5, label %else6, !dbg !111

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !112

else6:                                            ; preds = %merge
  br label %merge7, !dbg !112

merge7:                                           ; preds = %else6
  %chr = call i64 @byte_at(i64 %call, i64 3), !dbg !112
  %eq = icmp eq i64 %chr, 32, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond8, label %then9, label %else10, !dbg !112

then9:                                            ; preds = %merge7
  %call12 = call i64 @len(i64 %call), !dbg !113
  %call13 = call i64 @slice(i64 %call, i64 4, i64 %call12), !dbg !113
  ret i64 %call13, !dbg !113

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !113

merge11:                                          ; preds = %else10
  %call14 = call i64 @len(i64 %call), !dbg !114
  %call15 = call i64 @slice(i64 %call, i64 3, i64 %call14), !dbg !114
  ret i64 %call15, !dbg !114
}

declare i64 @starts_with(i64, i64)

define i64 @add_symbol(i64 %0, i64 %1, i64 %2) !dbg !115 {
entry:
  %index = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %index, align 8, !dbg !114
  %module_name = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %module_name, align 8, !dbg !114
  %symbol = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %symbol, align 8, !dbg !114
  %found = alloca i64, align 8, !dbg !122
  store i64 0, ptr %found, align 8, !dbg !122, !tbaa !9
    #dbg_declare(ptr %found, !117, !DIExpression(), !123)
  %new_modules = alloca i64, align 8, !dbg !124
  %call = call i64 @List.new(), !dbg !124
  store i64 %call, ptr %new_modules, align 8, !dbg !124, !tbaa !9
    #dbg_declare(ptr %new_modules, !118, !DIExpression(), !125)
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126, !tbaa !9
    #dbg_declare(ptr %i, !119, !DIExpression(), !127)
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !128, !tbaa !9
  %index2 = load i64, ptr %index, align 8, !dbg !128, !tbaa !9
  %s.ptr = inttoptr i64 %index2 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !128
  %modules = load i64, ptr %field, align 8, !dbg !128
  %call3 = call i64 @List.len(i64 %modules), !dbg !128
  %lt = icmp slt i64 %i1, %call3, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %while.body, label %while.end, !dbg !128

while.body:                                       ; preds = %while.cond
  %m = alloca i64, align 8, !dbg !129
  %index4 = load i64, ptr %index, align 8, !dbg !129, !tbaa !9
  %s.ptr5 = inttoptr i64 %index4 to ptr, !dbg !129
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !129
  %modules7 = load i64, ptr %field6, align 8, !dbg !129
  %i8 = load i64, ptr %i, align 8, !dbg !129, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %modules7, i64 %i8), !dbg !129
  store i64 %tget, ptr %m, align 8, !dbg !129, !tbaa !9
    #dbg_declare(ptr %m, !120, !DIExpression(), !130)
  %m9 = load i64, ptr %m, align 8, !dbg !129, !tbaa !9
  %s.ptr10 = inttoptr i64 %m9 to ptr, !dbg !129
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !129
  %name = load i64, ptr %field11, align 8, !dbg !129
  %module_name12 = load i64, ptr %module_name, align 8, !dbg !129, !tbaa !9
  %streq = call i64 @str_eq(i64 %name, i64 %module_name12), !dbg !129
  %cond13 = trunc i64 %streq to i1, !dbg !129
  br i1 %cond13, label %then, label %else, !dbg !129

while.end:                                        ; preds = %while.cond
  %found23 = load i64, ptr %found, align 8, !dbg !131, !tbaa !9
  %not.cmp = icmp eq i64 %found23, 0, !dbg !131
  %not = zext i1 %not.cmp to i64, !dbg !131
  %cond24 = trunc i64 %not to i1, !dbg !131
  br i1 %cond24, label %then25, label %else26, !dbg !131

then:                                             ; preds = %while.body
  %m14 = load i64, ptr %m, align 8, !dbg !129, !tbaa !9
  %s.ptr15 = inttoptr i64 %m14 to ptr, !dbg !129
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !129
  %symbols = load i64, ptr %field16, align 8, !dbg !129
  %symbol17 = load i64, ptr %symbol, align 8, !dbg !129, !tbaa !9
  %call18 = call i64 @List.push(i64 %symbols, i64 %symbol17), !dbg !129
  store i64 1, ptr %found, align 8, !dbg !132, !tbaa !9
  br label %merge, !dbg !132

else:                                             ; preds = %while.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !132
  %new_modules19 = load i64, ptr %new_modules, align 8, !dbg !132, !tbaa !9
  %m20 = load i64, ptr %m, align 8, !dbg !132, !tbaa !9
  %call21 = call i64 @List.push(i64 %new_modules19, i64 %m20), !dbg !132
  %i22 = load i64, ptr %i, align 8, !dbg !131, !tbaa !9
  %add = add i64 %i22, 1, !dbg !131
  store i64 %add, ptr %i, align 8, !dbg !131, !tbaa !9
  br label %while.cond, !dbg !131

then25:                                           ; preds = %while.end
  %m28 = alloca i64, align 8, !dbg !133
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !133
  %module_name29 = load i64, ptr %module_name, align 8, !dbg !133, !tbaa !9
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !133
  store i64 %module_name29, ptr %field30, align 8, !dbg !133
  %module_name31 = load i64, ptr %module_name, align 8, !dbg !133, !tbaa !9
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !133
  store i64 %module_name31, ptr %field32, align 8, !dbg !133
  %call33 = call i64 @List.new(), !dbg !133
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !133
  store i64 %call33, ptr %field34, align 8, !dbg !133
  %call35 = call i64 @List.new(), !dbg !133
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !133
  store i64 %call35, ptr %field36, align 8, !dbg !133
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !133
  store i64 %struct.i64, ptr %m28, align 8, !dbg !133, !tbaa !9
    #dbg_declare(ptr %m28, !121, !DIExpression(), !134)
  %m37 = load i64, ptr %m28, align 8, !dbg !133, !tbaa !9
  %s.ptr38 = inttoptr i64 %m37 to ptr, !dbg !133
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !133
  %symbols40 = load i64, ptr %field39, align 8, !dbg !133
  %symbol41 = load i64, ptr %symbol, align 8, !dbg !133, !tbaa !9
  %call42 = call i64 @List.push(i64 %symbols40, i64 %symbol41), !dbg !133
  %new_modules43 = load i64, ptr %new_modules, align 8, !dbg !133, !tbaa !9
  %m44 = load i64, ptr %m28, align 8, !dbg !133, !tbaa !9
  %call45 = call i64 @List.push(i64 %new_modules43, i64 %m44), !dbg !133
  br label %merge27, !dbg !133

else26:                                           ; preds = %while.end
  br label %merge27, !dbg !133

merge27:                                          ; preds = %else26, %then25
  %ifval46 = phi i64 [ %call45, %then25 ], [ 0, %else26 ], !dbg !133
  %new_modules47 = load i64, ptr %new_modules, align 8, !dbg !135, !tbaa !9
  %index48 = load i64, ptr %index, align 8, !dbg !135, !tbaa !9
  %s.ptr49 = inttoptr i64 %index48 to ptr, !dbg !135
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !135
  store i64 %new_modules47, ptr %field50, align 8, !dbg !135
  %index51 = load i64, ptr %index, align 8, !dbg !136, !tbaa !9
  %s.ptr52 = inttoptr i64 %index51 to ptr, !dbg !136
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !136
  %total_symbols = load i64, ptr %field53, align 8, !dbg !136
  %add54 = add i64 %total_symbols, 1, !dbg !136
  %index55 = load i64, ptr %index, align 8, !dbg !136, !tbaa !9
  %s.ptr56 = inttoptr i64 %index55 to ptr, !dbg !136
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !136
  store i64 %add54, ptr %field57, align 8, !dbg !136
  ret i64 %add54, !dbg !136
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @symbol_kind_name(i64 %0) !dbg !137 {
entry:
  %kind = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %kind, align 8, !dbg !136
  %kind1 = load i64, ptr %kind, align 8, !dbg !136, !tbaa !9
  %eq = icmp eq i64 %kind1, 0, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %kind2 = load i64, ptr %kind, align 8, !dbg !138, !tbaa !9
  %eq3 = icmp eq i64 %kind2, 1, !dbg !138
  %eq.i644 = zext i1 %eq3 to i64, !dbg !138
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !138
  br i1 %cond5, label %then6, label %else7, !dbg !138

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !139

else7:                                            ; preds = %merge
  br label %merge8, !dbg !139

merge8:                                           ; preds = %else7
  %kind9 = load i64, ptr %kind, align 8, !dbg !139, !tbaa !9
  %eq10 = icmp eq i64 %kind9, 2, !dbg !139
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !139
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !139
  br i1 %cond12, label %then13, label %else14, !dbg !139

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !140

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !140

merge15:                                          ; preds = %else14
  %kind16 = load i64, ptr %kind, align 8, !dbg !140, !tbaa !9
  %eq17 = icmp eq i64 %kind16, 3, !dbg !140
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !140
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !140
  br i1 %cond19, label %then20, label %else21, !dbg !140

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !141

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !141

merge22:                                          ; preds = %else21
  %kind23 = load i64, ptr %kind, align 8, !dbg !141, !tbaa !9
  %eq24 = icmp eq i64 %kind23, 4, !dbg !141
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !141
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !141
  br i1 %cond26, label %then27, label %else28, !dbg !141

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !142

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !142

merge29:                                          ; preds = %else28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !143
}

define i64 @format_function_signature(i64 %0) !dbg !144 {
entry:
  %sym = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %sym, align 8, !dbg !143
  %sym1 = load i64, ptr %sym, align 8, !dbg !143, !tbaa !9
  %s.ptr = inttoptr i64 %sym1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !143
  %kind = load i64, ptr %field, align 8, !dbg !143
  %ne = icmp ne i64 %kind, 0, !dbg !143
  %ne.i64 = zext i1 %ne to i64, !dbg !143
  %cond = trunc i64 %ne.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %sym2 = load i64, ptr %sym, align 8, !dbg !145, !tbaa !9
  %s.ptr3 = inttoptr i64 %sym2 to ptr, !dbg !145
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !145
  %name = load i64, ptr %field4, align 8, !dbg !145
  ret i64 %name, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  %sym5 = load i64, ptr %sym, align 8, !dbg !146, !tbaa !9
  %s.ptr6 = inttoptr i64 %sym5 to ptr, !dbg !146
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !146
  %name8 = load i64, ptr %field7, align 8, !dbg !146
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %name8), !dbg !146
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !146
  ret i64 %concat9, !dbg !146
}

define i64 @format_type_signature(i64 %0) !dbg !147 {
entry:
  %sym = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %sym, align 8, !dbg !146
  %sym1 = load i64, ptr %sym, align 8, !dbg !146, !tbaa !9
  %s.ptr = inttoptr i64 %sym1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !146
  %kind = load i64, ptr %field, align 8, !dbg !146
  %eq = icmp eq i64 %kind, 1, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %sym2 = load i64, ptr %sym, align 8, !dbg !150, !tbaa !9
  %s.ptr3 = inttoptr i64 %sym2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !150
  %name = load i64, ptr %field4, align 8, !dbg !150
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %name), !dbg !150
  ret i64 %concat, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %sym5 = load i64, ptr %sym, align 8, !dbg !150, !tbaa !9
  %s.ptr6 = inttoptr i64 %sym5 to ptr, !dbg !150
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !150
  %kind8 = load i64, ptr %field7, align 8, !dbg !150
  %eq9 = icmp eq i64 %kind8, 2, !dbg !150
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !150
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !150
  br i1 %cond11, label %then12, label %else13, !dbg !150

then12:                                           ; preds = %merge
  %sym15 = load i64, ptr %sym, align 8, !dbg !151, !tbaa !9
  %s.ptr16 = inttoptr i64 %sym15 to ptr, !dbg !151
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !151
  %name18 = load i64, ptr %field17, align 8, !dbg !151
  %concat19 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %name18), !dbg !151
  ret i64 %concat19, !dbg !151

else13:                                           ; preds = %merge
  br label %merge14, !dbg !151

merge14:                                          ; preds = %else13
  %sym20 = load i64, ptr %sym, align 8, !dbg !151, !tbaa !9
  %s.ptr21 = inttoptr i64 %sym20 to ptr, !dbg !151
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !151
  %kind23 = load i64, ptr %field22, align 8, !dbg !151
  %eq24 = icmp eq i64 %kind23, 3, !dbg !151
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !151
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !151
  br i1 %cond26, label %then27, label %else28, !dbg !151

then27:                                           ; preds = %merge14
  %sym30 = load i64, ptr %sym, align 8, !dbg !152, !tbaa !9
  %s.ptr31 = inttoptr i64 %sym30 to ptr, !dbg !152
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !152
  %name33 = load i64, ptr %field32, align 8, !dbg !152
  %concat34 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %name33), !dbg !152
  ret i64 %concat34, !dbg !152

else28:                                           ; preds = %merge14
  br label %merge29, !dbg !152

merge29:                                          ; preds = %else28
  %sym35 = load i64, ptr %sym, align 8, !dbg !153, !tbaa !9
  %s.ptr36 = inttoptr i64 %sym35 to ptr, !dbg !153
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !153
  %kind38 = load i64, ptr %field37, align 8, !dbg !153
  %call = call i64 @symbol_kind_name(i64 %kind38), !dbg !153
  %kname = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %kname, align 8, !dbg !153
    #dbg_declare(ptr %kname, !149, !DIExpression(), !154)
  %concat39 = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !155
  %sym40 = load i64, ptr %sym, align 8, !dbg !155, !tbaa !9
  %s.ptr41 = inttoptr i64 %sym40 to ptr, !dbg !155
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !155
  %name43 = load i64, ptr %field42, align 8, !dbg !155
  %concat44 = call i64 @__vela_string_concat(i64 %concat39, i64 %name43), !dbg !155
  ret i64 %concat44, !dbg !155
}

define internal i64 @should_include(i64 %0, i64 %1) !dbg !156 {
entry:
  %sym = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %sym, align 8, !dbg !155
  %config = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %config, align 8, !dbg !155
  %sym1 = load i64, ptr %sym, align 8, !dbg !155, !tbaa !9
  %s.ptr = inttoptr i64 %sym1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !155
  %visibility = load i64, ptr %field, align 8, !dbg !155
  %streq = call i64 @str_eq(i64 %visibility, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !155
  %and.l = trunc i64 %streq to i1, !dbg !155
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !155

and.rhs:                                          ; preds = %entry
  %config2 = load i64, ptr %config, align 8, !dbg !155, !tbaa !9
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !155
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !155
  %include_private = load i64, ptr %field4, align 8, !dbg !155
  %not.cmp = icmp eq i64 %include_private, 0, !dbg !155
  %not = zext i1 %not.cmp to i64, !dbg !155
  %and.r = trunc i64 %not to i1, !dbg !155
  br label %and.merge, !dbg !155

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not, %and.rhs ], !dbg !155
  %cond = trunc i64 %and to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %and.merge
  ret i64 0, !dbg !157

else:                                             ; preds = %and.merge
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  ret i64 1, !dbg !158
}

define i64 @generate_markdown(i64 %0, i64 %1) !dbg !159 {
entry:
  %module = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %module, align 8, !dbg !158
  %config = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %config, align 8, !dbg !158
  %out = alloca i64, align 8, !dbg !167
  %module1 = load i64, ptr %module, align 8, !dbg !167, !tbaa !9
  %s.ptr = inttoptr i64 %module1 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !167
  %name = load i64, ptr %field, align 8, !dbg !167
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %name), !dbg !167
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !167
  store i64 %concat2, ptr %out, align 8, !dbg !167, !tbaa !9
    #dbg_declare(ptr %out, !161, !DIExpression(), !168)
  %module3 = load i64, ptr %module, align 8, !dbg !167, !tbaa !9
  %s.ptr4 = inttoptr i64 %module3 to ptr, !dbg !167
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !167
  %symbols = load i64, ptr %field5, align 8, !dbg !167
  %call = call i64 @List.len(i64 %symbols), !dbg !167
  %eq = icmp eq i64 %call, 0, !dbg !167
  %eq.i64 = zext i1 %eq to i64, !dbg !167
  %cond = trunc i64 %eq.i64 to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

then:                                             ; preds = %entry
  %out6 = load i64, ptr %out, align 8, !dbg !169, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out6), !dbg !169
  %concat7 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !169
  store i64 %concat7, ptr %out, align 8, !dbg !169, !tbaa !9
  %out8 = load i64, ptr %out, align 8, !dbg !170, !tbaa !9
  ret i64 %out8, !dbg !170

else:                                             ; preds = %entry
  br label %merge, !dbg !170

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i, align 8, !dbg !171, !tbaa !9
    #dbg_declare(ptr %i, !162, !DIExpression(), !172)
  br label %while.cond, !dbg !173

while.cond:                                       ; preds = %merge26, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !173, !tbaa !9
  %module10 = load i64, ptr %module, align 8, !dbg !173, !tbaa !9
  %s.ptr11 = inttoptr i64 %module10 to ptr, !dbg !173
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !173
  %symbols13 = load i64, ptr %field12, align 8, !dbg !173
  %call14 = call i64 @List.len(i64 %symbols13), !dbg !173
  %lt = icmp slt i64 %i9, %call14, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond15, label %while.body, label %while.end, !dbg !173

while.body:                                       ; preds = %while.cond
  %module16 = load i64, ptr %module, align 8, !dbg !174, !tbaa !9
  %s.ptr17 = inttoptr i64 %module16 to ptr, !dbg !174
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !174
  %symbols19 = load i64, ptr %field18, align 8, !dbg !174
  %i20 = load i64, ptr %i, align 8, !dbg !174, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %symbols19, i64 %i20), !dbg !174
  %sym = alloca i64, align 8, !dbg !174
  store i64 %tget, ptr %sym, align 8, !dbg !174
    #dbg_declare(ptr %sym, !163, !DIExpression(), !175)
  %config21 = load i64, ptr %config, align 8, !dbg !174, !tbaa !9
  %call22 = call i64 @should_include(i64 %tget, i64 %config21), !dbg !174
  %cond23 = trunc i64 %call22 to i1, !dbg !174
  br i1 %cond23, label %then24, label %else25, !dbg !174

while.end:                                        ; preds = %while.cond
  %out271 = load i64, ptr %out, align 8, !dbg !176, !tbaa !9
  ret i64 %out271, !dbg !176

then24:                                           ; preds = %while.body
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !177
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !177
  %kind = load i64, ptr %field28, align 8, !dbg !177
  %call29 = call i64 @symbol_kind_name(i64 %kind), !dbg !177
  %kname = alloca i64, align 8, !dbg !177
  store i64 %call29, ptr %kname, align 8, !dbg !177
    #dbg_declare(ptr %kname, !164, !DIExpression(), !178)
  %out30 = load i64, ptr %out, align 8, !dbg !179, !tbaa !9
  %istr31 = call i64 @__vela_i64_to_string(i64 %out30), !dbg !179
  %concat32 = call i64 @__vela_string_concat(i64 %istr31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !179
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 %call29), !dbg !179
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr35 = inttoptr i64 %tget to ptr, !dbg !179
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !179
  %name37 = load i64, ptr %field36, align 8, !dbg !179
  %concat38 = call i64 @__vela_string_concat(i64 %concat34, i64 %name37), !dbg !179
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !179
  store i64 %concat39, ptr %out, align 8, !dbg !179, !tbaa !9
  %s.ptr40 = inttoptr i64 %tget to ptr, !dbg !179
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !179
  %annotation = load i64, ptr %field41, align 8, !dbg !179
  %s.ptr42 = inttoptr i64 %annotation to ptr, !dbg !179
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !179
  %brief = load i64, ptr %field43, align 8, !dbg !179
  %call44 = call i64 @len(i64 %brief), !dbg !179
  %gt = icmp sgt i64 %call44, 0, !dbg !179
  %gt.i64 = zext i1 %gt to i64, !dbg !179
  %cond45 = trunc i64 %gt.i64 to i1, !dbg !179
  br i1 %cond45, label %then46, label %else47, !dbg !179

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !180

merge26:                                          ; preds = %else25, %merge253
  %ifval269 = phi i64 [ %concat268, %merge253 ], [ 0, %else25 ], !dbg !180
  %i270 = load i64, ptr %i, align 8, !dbg !181, !tbaa !9
  %add = add i64 %i270, 1, !dbg !181
  store i64 %add, ptr %i, align 8, !dbg !181, !tbaa !9
  br label %while.cond, !dbg !181

then46:                                           ; preds = %then24
  %out49 = load i64, ptr %out, align 8, !dbg !182, !tbaa !9
  %istr50 = call i64 @__vela_i64_to_string(i64 %out49), !dbg !182
  %s.ptr51 = inttoptr i64 %tget to ptr, !dbg !182
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !182
  %annotation53 = load i64, ptr %field52, align 8, !dbg !182
  %s.ptr54 = inttoptr i64 %annotation53 to ptr, !dbg !182
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !182
  %brief56 = load i64, ptr %field55, align 8, !dbg !182
  %concat57 = call i64 @__vela_string_concat(i64 %istr50, i64 %brief56), !dbg !182
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !182
  store i64 %concat58, ptr %out, align 8, !dbg !182, !tbaa !9
  br label %merge48, !dbg !182

else47:                                           ; preds = %then24
  br label %merge48, !dbg !182

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ %concat58, %then46 ], [ 0, %else47 ], !dbg !182
  %s.ptr59 = inttoptr i64 %tget to ptr, !dbg !182
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 4, !dbg !182
  %annotation61 = load i64, ptr %field60, align 8, !dbg !182
  %s.ptr62 = inttoptr i64 %annotation61 to ptr, !dbg !182
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !182
  %description = load i64, ptr %field63, align 8, !dbg !182
  %call64 = call i64 @len(i64 %description), !dbg !182
  %gt65 = icmp sgt i64 %call64, 0, !dbg !182
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !182
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !182
  br i1 %cond67, label %then68, label %else69, !dbg !182

then68:                                           ; preds = %merge48
  %out71 = load i64, ptr %out, align 8, !dbg !183, !tbaa !9
  %istr72 = call i64 @__vela_i64_to_string(i64 %out71), !dbg !183
  %s.ptr73 = inttoptr i64 %tget to ptr, !dbg !183
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !183
  %annotation75 = load i64, ptr %field74, align 8, !dbg !183
  %s.ptr76 = inttoptr i64 %annotation75 to ptr, !dbg !183
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !183
  %description78 = load i64, ptr %field77, align 8, !dbg !183
  %concat79 = call i64 @__vela_string_concat(i64 %istr72, i64 %description78), !dbg !183
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !183
  store i64 %concat80, ptr %out, align 8, !dbg !183, !tbaa !9
  br label %merge70, !dbg !183

else69:                                           ; preds = %merge48
  br label %merge70, !dbg !183

merge70:                                          ; preds = %else69, %then68
  %ifval81 = phi i64 [ %concat80, %then68 ], [ 0, %else69 ], !dbg !183
  %s.ptr82 = inttoptr i64 %tget to ptr, !dbg !183
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 1, !dbg !183
  %kind84 = load i64, ptr %field83, align 8, !dbg !183
  %eq85 = icmp eq i64 %kind84, 0, !dbg !183
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !183
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !183
  br i1 %cond87, label %then88, label %else89, !dbg !183

then88:                                           ; preds = %merge70
  %call91 = call i64 @format_function_signature(i64 %tget), !dbg !184
  %sig = alloca i64, align 8, !dbg !184
  store i64 %call91, ptr %sig, align 8, !dbg !184
    #dbg_declare(ptr %sig, !165, !DIExpression(), !185)
  %out92 = load i64, ptr %out, align 8, !dbg !186, !tbaa !9
  %istr93 = call i64 @__vela_i64_to_string(i64 %out92), !dbg !186
  %concat94 = call i64 @__vela_string_concat(i64 %istr93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !186
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 %call91), !dbg !186
  %concat96 = call i64 @__vela_string_concat(i64 %concat95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !186
  store i64 %concat96, ptr %out, align 8, !dbg !186, !tbaa !9
  br label %merge90, !dbg !186

else89:                                           ; preds = %merge70
  br label %merge90, !dbg !186

merge90:                                          ; preds = %else89, %then88
  %ifval97 = phi i64 [ %concat96, %then88 ], [ 0, %else89 ], !dbg !186
  %s.ptr98 = inttoptr i64 %tget to ptr, !dbg !186
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 1, !dbg !186
  %kind100 = load i64, ptr %field99, align 8, !dbg !186
  %eq101 = icmp eq i64 %kind100, 1, !dbg !186
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !186
  %or.l = trunc i64 %eq.i64102 to i1, !dbg !186
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !186

or.rhs:                                           ; preds = %merge90
  %s.ptr103 = inttoptr i64 %tget to ptr, !dbg !186
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 1, !dbg !186
  %kind105 = load i64, ptr %field104, align 8, !dbg !186
  %eq106 = icmp eq i64 %kind105, 2, !dbg !186
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !186
  br label %or.merge, !dbg !186

or.merge:                                         ; preds = %or.rhs, %merge90
  %or = phi i64 [ 1, %merge90 ], [ %eq.i64107, %or.rhs ], !dbg !186
  %or.l108 = trunc i64 %or to i1, !dbg !186
  br i1 %or.l108, label %or.merge110, label %or.rhs109, !dbg !186

or.rhs109:                                        ; preds = %or.merge
  %s.ptr111 = inttoptr i64 %tget to ptr, !dbg !186
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !186
  %kind113 = load i64, ptr %field112, align 8, !dbg !186
  %eq114 = icmp eq i64 %kind113, 3, !dbg !186
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !186
  br label %or.merge110, !dbg !186

or.merge110:                                      ; preds = %or.rhs109, %or.merge
  %or116 = phi i64 [ 1, %or.merge ], [ %eq.i64115, %or.rhs109 ], !dbg !186
  %cond117 = trunc i64 %or116 to i1, !dbg !186
  br i1 %cond117, label %then118, label %else119, !dbg !186

then118:                                          ; preds = %or.merge110
  %call121 = call i64 @format_type_signature(i64 %tget), !dbg !187
  %tsig = alloca i64, align 8, !dbg !187
  store i64 %call121, ptr %tsig, align 8, !dbg !187
    #dbg_declare(ptr %tsig, !166, !DIExpression(), !188)
  %out122 = load i64, ptr %out, align 8, !dbg !189, !tbaa !9
  %istr123 = call i64 @__vela_i64_to_string(i64 %out122), !dbg !189
  %concat124 = call i64 @__vela_string_concat(i64 %istr123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !189
  %concat125 = call i64 @__vela_string_concat(i64 %concat124, i64 %call121), !dbg !189
  %concat126 = call i64 @__vela_string_concat(i64 %concat125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !189
  store i64 %concat126, ptr %out, align 8, !dbg !189, !tbaa !9
  br label %merge120, !dbg !189

else119:                                          ; preds = %or.merge110
  br label %merge120, !dbg !189

merge120:                                         ; preds = %else119, %then118
  %ifval127 = phi i64 [ %concat126, %then118 ], [ 0, %else119 ], !dbg !189
  %s.ptr128 = inttoptr i64 %tget to ptr, !dbg !189
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 4, !dbg !189
  %annotation130 = load i64, ptr %field129, align 8, !dbg !189
  %s.ptr131 = inttoptr i64 %annotation130 to ptr, !dbg !189
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 3, !dbg !189
  %returns_desc = load i64, ptr %field132, align 8, !dbg !189
  %call133 = call i64 @len(i64 %returns_desc), !dbg !189
  %gt134 = icmp sgt i64 %call133, 0, !dbg !189
  %gt.i64135 = zext i1 %gt134 to i64, !dbg !189
  %cond136 = trunc i64 %gt.i64135 to i1, !dbg !189
  br i1 %cond136, label %then137, label %else138, !dbg !189

then137:                                          ; preds = %merge120
  %out140 = load i64, ptr %out, align 8, !dbg !190, !tbaa !9
  %istr141 = call i64 @__vela_i64_to_string(i64 %out140), !dbg !190
  %concat142 = call i64 @__vela_string_concat(i64 %istr141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !190
  %s.ptr143 = inttoptr i64 %tget to ptr, !dbg !190
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 4, !dbg !190
  %annotation145 = load i64, ptr %field144, align 8, !dbg !190
  %s.ptr146 = inttoptr i64 %annotation145 to ptr, !dbg !190
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 3, !dbg !190
  %returns_desc148 = load i64, ptr %field147, align 8, !dbg !190
  %concat149 = call i64 @__vela_string_concat(i64 %concat142, i64 %returns_desc148), !dbg !190
  %concat150 = call i64 @__vela_string_concat(i64 %concat149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !190
  store i64 %concat150, ptr %out, align 8, !dbg !190, !tbaa !9
  br label %merge139, !dbg !190

else138:                                          ; preds = %merge120
  br label %merge139, !dbg !190

merge139:                                         ; preds = %else138, %then137
  %ifval151 = phi i64 [ %concat150, %then137 ], [ 0, %else138 ], !dbg !190
  %s.ptr152 = inttoptr i64 %tget to ptr, !dbg !190
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 4, !dbg !190
  %annotation154 = load i64, ptr %field153, align 8, !dbg !190
  %s.ptr155 = inttoptr i64 %annotation154 to ptr, !dbg !190
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 4, !dbg !190
  %throws_desc = load i64, ptr %field156, align 8, !dbg !190
  %call157 = call i64 @len(i64 %throws_desc), !dbg !190
  %gt158 = icmp sgt i64 %call157, 0, !dbg !190
  %gt.i64159 = zext i1 %gt158 to i64, !dbg !190
  %cond160 = trunc i64 %gt.i64159 to i1, !dbg !190
  br i1 %cond160, label %then161, label %else162, !dbg !190

then161:                                          ; preds = %merge139
  %out164 = load i64, ptr %out, align 8, !dbg !191, !tbaa !9
  %istr165 = call i64 @__vela_i64_to_string(i64 %out164), !dbg !191
  %concat166 = call i64 @__vela_string_concat(i64 %istr165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !191
  %s.ptr167 = inttoptr i64 %tget to ptr, !dbg !191
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 4, !dbg !191
  %annotation169 = load i64, ptr %field168, align 8, !dbg !191
  %s.ptr170 = inttoptr i64 %annotation169 to ptr, !dbg !191
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 4, !dbg !191
  %throws_desc172 = load i64, ptr %field171, align 8, !dbg !191
  %concat173 = call i64 @__vela_string_concat(i64 %concat166, i64 %throws_desc172), !dbg !191
  %concat174 = call i64 @__vela_string_concat(i64 %concat173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !191
  store i64 %concat174, ptr %out, align 8, !dbg !191, !tbaa !9
  br label %merge163, !dbg !191

else162:                                          ; preds = %merge139
  br label %merge163, !dbg !191

merge163:                                         ; preds = %else162, %then161
  %ifval175 = phi i64 [ %concat174, %then161 ], [ 0, %else162 ], !dbg !191
  %s.ptr176 = inttoptr i64 %tget to ptr, !dbg !191
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 4, !dbg !191
  %annotation178 = load i64, ptr %field177, align 8, !dbg !191
  %s.ptr179 = inttoptr i64 %annotation178 to ptr, !dbg !191
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 5, !dbg !191
  %deprecated = load i64, ptr %field180, align 8, !dbg !191
  %cond181 = trunc i64 %deprecated to i1, !dbg !191
  br i1 %cond181, label %then182, label %else183, !dbg !191

then182:                                          ; preds = %merge163
  %out185 = load i64, ptr %out, align 8, !dbg !192, !tbaa !9
  %istr186 = call i64 @__vela_i64_to_string(i64 %out185), !dbg !192
  %concat187 = call i64 @__vela_string_concat(i64 %istr186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !192
  store i64 %concat187, ptr %out, align 8, !dbg !192, !tbaa !9
  %s.ptr188 = inttoptr i64 %tget to ptr, !dbg !192
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 4, !dbg !192
  %annotation190 = load i64, ptr %field189, align 8, !dbg !192
  %s.ptr191 = inttoptr i64 %annotation190 to ptr, !dbg !192
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 6, !dbg !192
  %deprecated_msg = load i64, ptr %field192, align 8, !dbg !192
  %call193 = call i64 @len(i64 %deprecated_msg), !dbg !192
  %gt194 = icmp sgt i64 %call193, 0, !dbg !192
  %gt.i64195 = zext i1 %gt194 to i64, !dbg !192
  %cond196 = trunc i64 %gt.i64195 to i1, !dbg !192
  br i1 %cond196, label %then197, label %else198, !dbg !192

else183:                                          ; preds = %merge163
  br label %merge184, !dbg !193

merge184:                                         ; preds = %else183, %merge199
  %ifval214 = phi i64 [ %concat213, %merge199 ], [ 0, %else183 ], !dbg !193
  %config215 = load i64, ptr %config, align 8, !dbg !193, !tbaa !9
  %s.ptr216 = inttoptr i64 %config215 to ptr, !dbg !193
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 3, !dbg !193
  %include_examples = load i64, ptr %field217, align 8, !dbg !193
  %and.l = trunc i64 %include_examples to i1, !dbg !193
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !193

then197:                                          ; preds = %then182
  %out200 = load i64, ptr %out, align 8, !dbg !194, !tbaa !9
  %istr201 = call i64 @__vela_i64_to_string(i64 %out200), !dbg !194
  %concat202 = call i64 @__vela_string_concat(i64 %istr201, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !194
  %s.ptr203 = inttoptr i64 %tget to ptr, !dbg !194
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr203, i32 0, i32 4, !dbg !194
  %annotation205 = load i64, ptr %field204, align 8, !dbg !194
  %s.ptr206 = inttoptr i64 %annotation205 to ptr, !dbg !194
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 6, !dbg !194
  %deprecated_msg208 = load i64, ptr %field207, align 8, !dbg !194
  %concat209 = call i64 @__vela_string_concat(i64 %concat202, i64 %deprecated_msg208), !dbg !194
  store i64 %concat209, ptr %out, align 8, !dbg !194, !tbaa !9
  br label %merge199, !dbg !194

else198:                                          ; preds = %then182
  br label %merge199, !dbg !194

merge199:                                         ; preds = %else198, %then197
  %ifval210 = phi i64 [ %concat209, %then197 ], [ 0, %else198 ], !dbg !194
  %out211 = load i64, ptr %out, align 8, !dbg !193, !tbaa !9
  %istr212 = call i64 @__vela_i64_to_string(i64 %out211), !dbg !193
  %concat213 = call i64 @__vela_string_concat(i64 %istr212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat213, ptr %out, align 8, !dbg !193, !tbaa !9
  br label %merge184, !dbg !193

and.rhs:                                          ; preds = %merge184
  %s.ptr218 = inttoptr i64 %tget to ptr, !dbg !193
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 4, !dbg !193
  %annotation220 = load i64, ptr %field219, align 8, !dbg !193
  %s.ptr221 = inttoptr i64 %annotation220 to ptr, !dbg !193
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 2, !dbg !193
  %example = load i64, ptr %field222, align 8, !dbg !193
  %call223 = call i64 @len(i64 %example), !dbg !193
  %gt224 = icmp sgt i64 %call223, 0, !dbg !193
  %gt.i64225 = zext i1 %gt224 to i64, !dbg !193
  %and.r = trunc i64 %gt.i64225 to i1, !dbg !193
  br label %and.merge, !dbg !193

and.merge:                                        ; preds = %and.rhs, %merge184
  %and = phi i64 [ 0, %merge184 ], [ %gt.i64225, %and.rhs ], !dbg !193
  %cond226 = trunc i64 %and to i1, !dbg !193
  br i1 %cond226, label %then227, label %else228, !dbg !193

then227:                                          ; preds = %and.merge
  %out230 = load i64, ptr %out, align 8, !dbg !195, !tbaa !9
  %istr231 = call i64 @__vela_i64_to_string(i64 %out230), !dbg !195
  %concat232 = call i64 @__vela_string_concat(i64 %istr231, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !195
  %s.ptr233 = inttoptr i64 %tget to ptr, !dbg !195
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr233, i32 0, i32 4, !dbg !195
  %annotation235 = load i64, ptr %field234, align 8, !dbg !195
  %s.ptr236 = inttoptr i64 %annotation235 to ptr, !dbg !195
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 2, !dbg !195
  %example238 = load i64, ptr %field237, align 8, !dbg !195
  %concat239 = call i64 @__vela_string_concat(i64 %concat232, i64 %example238), !dbg !195
  %concat240 = call i64 @__vela_string_concat(i64 %concat239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !195
  store i64 %concat240, ptr %out, align 8, !dbg !195, !tbaa !9
  br label %merge229, !dbg !195

else228:                                          ; preds = %and.merge
  br label %merge229, !dbg !195

merge229:                                         ; preds = %else228, %then227
  %ifval241 = phi i64 [ %concat240, %then227 ], [ 0, %else228 ], !dbg !195
  %s.ptr242 = inttoptr i64 %tget to ptr, !dbg !195
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 4, !dbg !195
  %annotation244 = load i64, ptr %field243, align 8, !dbg !195
  %s.ptr245 = inttoptr i64 %annotation244 to ptr, !dbg !195
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr245, i32 0, i32 7, !dbg !195
  %since_version = load i64, ptr %field246, align 8, !dbg !195
  %call247 = call i64 @len(i64 %since_version), !dbg !195
  %gt248 = icmp sgt i64 %call247, 0, !dbg !195
  %gt.i64249 = zext i1 %gt248 to i64, !dbg !195
  %cond250 = trunc i64 %gt.i64249 to i1, !dbg !195
  br i1 %cond250, label %then251, label %else252, !dbg !195

then251:                                          ; preds = %merge229
  %out254 = load i64, ptr %out, align 8, !dbg !196, !tbaa !9
  %istr255 = call i64 @__vela_i64_to_string(i64 %out254), !dbg !196
  %concat256 = call i64 @__vela_string_concat(i64 %istr255, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !196
  %s.ptr257 = inttoptr i64 %tget to ptr, !dbg !196
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 4, !dbg !196
  %annotation259 = load i64, ptr %field258, align 8, !dbg !196
  %s.ptr260 = inttoptr i64 %annotation259 to ptr, !dbg !196
  %field261 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr260, i32 0, i32 7, !dbg !196
  %since_version262 = load i64, ptr %field261, align 8, !dbg !196
  %concat263 = call i64 @__vela_string_concat(i64 %concat256, i64 %since_version262), !dbg !196
  %concat264 = call i64 @__vela_string_concat(i64 %concat263, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !196
  store i64 %concat264, ptr %out, align 8, !dbg !196, !tbaa !9
  br label %merge253, !dbg !196

else252:                                          ; preds = %merge229
  br label %merge253, !dbg !196

merge253:                                         ; preds = %else252, %then251
  %ifval265 = phi i64 [ %concat264, %then251 ], [ 0, %else252 ], !dbg !196
  %out266 = load i64, ptr %out, align 8, !dbg !180, !tbaa !9
  %istr267 = call i64 @__vela_i64_to_string(i64 %out266), !dbg !180
  %concat268 = call i64 @__vela_string_concat(i64 %istr267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat268, ptr %out, align 8, !dbg !180, !tbaa !9
  br label %merge26, !dbg !180
}

declare i64 @__vela_i64_to_string(i64)

define i64 @generate_html(i64 %0, i64 %1) !dbg !197 {
entry:
  %module = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %module, align 8, !dbg !176
  %config = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %config, align 8, !dbg !176
  %out = alloca i64, align 8, !dbg !212
  %module1 = load i64, ptr %module, align 8, !dbg !212, !tbaa !9
  %s.ptr = inttoptr i64 %module1 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !212
  %name = load i64, ptr %field, align 8, !dbg !212
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 %name), !dbg !212
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !212
  store i64 %concat2, ptr %out, align 8, !dbg !212, !tbaa !9
    #dbg_declare(ptr %out, !199, !DIExpression(), !213)
  %out3 = load i64, ptr %out, align 8, !dbg !214, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out3), !dbg !214
  %concat4 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !214
  %module5 = load i64, ptr %module, align 8, !dbg !214, !tbaa !9
  %s.ptr6 = inttoptr i64 %module5 to ptr, !dbg !214
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !214
  %name8 = load i64, ptr %field7, align 8, !dbg !214
  %concat9 = call i64 @__vela_string_concat(i64 %concat4, i64 %name8), !dbg !214
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !214
  store i64 %concat10, ptr %out, align 8, !dbg !214, !tbaa !9
  %module11 = load i64, ptr %module, align 8, !dbg !214, !tbaa !9
  %s.ptr12 = inttoptr i64 %module11 to ptr, !dbg !214
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !214
  %symbols = load i64, ptr %field13, align 8, !dbg !214
  %call = call i64 @List.len(i64 %symbols), !dbg !214
  %eq = icmp eq i64 %call, 0, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %cond = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %cond, label %then, label %else, !dbg !214

then:                                             ; preds = %entry
  %out14 = load i64, ptr %out, align 8, !dbg !215, !tbaa !9
  %istr15 = call i64 @__vela_i64_to_string(i64 %out14), !dbg !215
  %concat16 = call i64 @__vela_string_concat(i64 %istr15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !215
  store i64 %concat16, ptr %out, align 8, !dbg !215, !tbaa !9
  %out17 = load i64, ptr %out, align 8, !dbg !216, !tbaa !9
  ret i64 %out17, !dbg !216

else:                                             ; preds = %entry
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !217
  store i64 0, ptr %i, align 8, !dbg !217, !tbaa !9
    #dbg_declare(ptr %i, !200, !DIExpression(), !218)
  %q = alloca i64, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !219
    #dbg_declare(ptr %q, !201, !DIExpression(), !220)
  br label %while.cond, !dbg !221

while.cond:                                       ; preds = %merge35, %merge
  %i18 = load i64, ptr %i, align 8, !dbg !221, !tbaa !9
  %module19 = load i64, ptr %module, align 8, !dbg !221, !tbaa !9
  %s.ptr20 = inttoptr i64 %module19 to ptr, !dbg !221
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !221
  %symbols22 = load i64, ptr %field21, align 8, !dbg !221
  %call23 = call i64 @List.len(i64 %symbols22), !dbg !221
  %lt = icmp slt i64 %i18, %call23, !dbg !221
  %lt.i64 = zext i1 %lt to i64, !dbg !221
  %cond24 = trunc i64 %lt.i64 to i1, !dbg !221
  br i1 %cond24, label %while.body, label %while.end, !dbg !221

while.body:                                       ; preds = %while.cond
  %module25 = load i64, ptr %module, align 8, !dbg !222, !tbaa !9
  %s.ptr26 = inttoptr i64 %module25 to ptr, !dbg !222
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !222
  %symbols28 = load i64, ptr %field27, align 8, !dbg !222
  %i29 = load i64, ptr %i, align 8, !dbg !222, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %symbols28, i64 %i29), !dbg !222
  %sym = alloca i64, align 8, !dbg !222
  store i64 %tget, ptr %sym, align 8, !dbg !222
    #dbg_declare(ptr %sym, !202, !DIExpression(), !223)
  %config30 = load i64, ptr %config, align 8, !dbg !222, !tbaa !9
  %call31 = call i64 @should_include(i64 %tget, i64 %config30), !dbg !222
  %cond32 = trunc i64 %call31 to i1, !dbg !222
  br i1 %cond32, label %then33, label %else34, !dbg !222

while.end:                                        ; preds = %while.cond
  %out226 = load i64, ptr %out, align 8, !dbg !224, !tbaa !9
  %istr227 = call i64 @__vela_i64_to_string(i64 %out226), !dbg !224
  %concat228 = call i64 @__vela_string_concat(i64 %istr227, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !224
  store i64 %concat228, ptr %out, align 8, !dbg !224, !tbaa !9
  %out229 = load i64, ptr %out, align 8, !dbg !225, !tbaa !9
  ret i64 %out229, !dbg !225

then33:                                           ; preds = %while.body
  %s.ptr36 = inttoptr i64 %tget to ptr, !dbg !226
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !226
  %kind = load i64, ptr %field37, align 8, !dbg !226
  %call38 = call i64 @symbol_kind_name(i64 %kind), !dbg !226
  %kname = alloca i64, align 8, !dbg !226
  store i64 %call38, ptr %kname, align 8, !dbg !226
    #dbg_declare(ptr %kname, !203, !DIExpression(), !227)
  %out39 = load i64, ptr %out, align 8, !dbg !228, !tbaa !9
  %istr40 = call i64 @__vela_i64_to_string(i64 %out39), !dbg !228
  %concat41 = call i64 @__vela_string_concat(i64 %istr40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !228
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !228
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !228
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !228
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !228
  store i64 %concat45, ptr %out, align 8, !dbg !228, !tbaa !9
  %s.ptr46 = inttoptr i64 %tget to ptr, !dbg !229
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !229
  %name48 = load i64, ptr %field47, align 8, !dbg !229
  %call49 = call i64 @escape_html(i64 %name48), !dbg !229
  %e_name = alloca i64, align 8, !dbg !229
  store i64 %call49, ptr %e_name, align 8, !dbg !229
    #dbg_declare(ptr %e_name, !204, !DIExpression(), !230)
  %out50 = load i64, ptr %out, align 8, !dbg !231, !tbaa !9
  %istr51 = call i64 @__vela_i64_to_string(i64 %out50), !dbg !231
  %concat52 = call i64 @__vela_string_concat(i64 %istr51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !231
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 %call38), !dbg !231
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !231
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 %call49), !dbg !231
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !231
  store i64 %concat56, ptr %out, align 8, !dbg !231, !tbaa !9
  %s.ptr57 = inttoptr i64 %tget to ptr, !dbg !231
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 4, !dbg !231
  %annotation = load i64, ptr %field58, align 8, !dbg !231
  %s.ptr59 = inttoptr i64 %annotation to ptr, !dbg !231
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 0, !dbg !231
  %brief = load i64, ptr %field60, align 8, !dbg !231
  %call61 = call i64 @len(i64 %brief), !dbg !231
  %gt = icmp sgt i64 %call61, 0, !dbg !231
  %gt.i64 = zext i1 %gt to i64, !dbg !231
  %cond62 = trunc i64 %gt.i64 to i1, !dbg !231
  br i1 %cond62, label %then63, label %else64, !dbg !231

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !232

merge35:                                          ; preds = %else34, %merge207
  %ifval224 = phi i64 [ %concat223, %merge207 ], [ 0, %else34 ], !dbg !232
  %i225 = load i64, ptr %i, align 8, !dbg !233, !tbaa !9
  %add = add i64 %i225, 1, !dbg !233
  store i64 %add, ptr %i, align 8, !dbg !233, !tbaa !9
  br label %while.cond, !dbg !233

then63:                                           ; preds = %then33
  %s.ptr66 = inttoptr i64 %tget to ptr, !dbg !234
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 4, !dbg !234
  %annotation68 = load i64, ptr %field67, align 8, !dbg !234
  %s.ptr69 = inttoptr i64 %annotation68 to ptr, !dbg !234
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 0, !dbg !234
  %brief71 = load i64, ptr %field70, align 8, !dbg !234
  %call72 = call i64 @escape_html(i64 %brief71), !dbg !234
  %e_brief = alloca i64, align 8, !dbg !234
  store i64 %call72, ptr %e_brief, align 8, !dbg !234
    #dbg_declare(ptr %e_brief, !205, !DIExpression(), !235)
  %out73 = load i64, ptr %out, align 8, !dbg !236, !tbaa !9
  %istr74 = call i64 @__vela_i64_to_string(i64 %out73), !dbg !236
  %concat75 = call i64 @__vela_string_concat(i64 %istr74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !236
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !236
  %concat77 = call i64 @__vela_string_concat(i64 %concat76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !236
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !236
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !236
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 %call72), !dbg !236
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !236
  store i64 %concat81, ptr %out, align 8, !dbg !236, !tbaa !9
  br label %merge65, !dbg !236

else64:                                           ; preds = %then33
  br label %merge65, !dbg !236

merge65:                                          ; preds = %else64, %then63
  %ifval = phi i64 [ %concat81, %then63 ], [ 0, %else64 ], !dbg !236
  %s.ptr82 = inttoptr i64 %tget to ptr, !dbg !236
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 4, !dbg !236
  %annotation84 = load i64, ptr %field83, align 8, !dbg !236
  %s.ptr85 = inttoptr i64 %annotation84 to ptr, !dbg !236
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 1, !dbg !236
  %description = load i64, ptr %field86, align 8, !dbg !236
  %call87 = call i64 @len(i64 %description), !dbg !236
  %gt88 = icmp sgt i64 %call87, 0, !dbg !236
  %gt.i6489 = zext i1 %gt88 to i64, !dbg !236
  %cond90 = trunc i64 %gt.i6489 to i1, !dbg !236
  br i1 %cond90, label %then91, label %else92, !dbg !236

then91:                                           ; preds = %merge65
  %s.ptr94 = inttoptr i64 %tget to ptr, !dbg !237
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 4, !dbg !237
  %annotation96 = load i64, ptr %field95, align 8, !dbg !237
  %s.ptr97 = inttoptr i64 %annotation96 to ptr, !dbg !237
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 1, !dbg !237
  %description99 = load i64, ptr %field98, align 8, !dbg !237
  %call100 = call i64 @escape_html(i64 %description99), !dbg !237
  %e_desc = alloca i64, align 8, !dbg !237
  store i64 %call100, ptr %e_desc, align 8, !dbg !237
    #dbg_declare(ptr %e_desc, !206, !DIExpression(), !238)
  %out101 = load i64, ptr %out, align 8, !dbg !239, !tbaa !9
  %istr102 = call i64 @__vela_i64_to_string(i64 %out101), !dbg !239
  %concat103 = call i64 @__vela_string_concat(i64 %istr102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !239
  %concat104 = call i64 @__vela_string_concat(i64 %concat103, i64 %call100), !dbg !239
  %concat105 = call i64 @__vela_string_concat(i64 %concat104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !239
  store i64 %concat105, ptr %out, align 8, !dbg !239, !tbaa !9
  br label %merge93, !dbg !239

else92:                                           ; preds = %merge65
  br label %merge93, !dbg !239

merge93:                                          ; preds = %else92, %then91
  %ifval106 = phi i64 [ %concat105, %then91 ], [ 0, %else92 ], !dbg !239
  %s.ptr107 = inttoptr i64 %tget to ptr, !dbg !239
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 1, !dbg !239
  %kind109 = load i64, ptr %field108, align 8, !dbg !239
  %eq110 = icmp eq i64 %kind109, 0, !dbg !239
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !239
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !239
  br i1 %cond112, label %then113, label %else114, !dbg !239

then113:                                          ; preds = %merge93
  %call116 = call i64 @format_function_signature(i64 %tget), !dbg !240
  %sig = alloca i64, align 8, !dbg !240
  store i64 %call116, ptr %sig, align 8, !dbg !240
    #dbg_declare(ptr %sig, !207, !DIExpression(), !241)
  %call117 = call i64 @escape_html(i64 %call116), !dbg !242
  %e_sig = alloca i64, align 8, !dbg !242
  store i64 %call117, ptr %e_sig, align 8, !dbg !242
    #dbg_declare(ptr %e_sig, !208, !DIExpression(), !243)
  %out118 = load i64, ptr %out, align 8, !dbg !244, !tbaa !9
  %istr119 = call i64 @__vela_i64_to_string(i64 %out118), !dbg !244
  %concat120 = call i64 @__vela_string_concat(i64 %istr119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !244
  %concat121 = call i64 @__vela_string_concat(i64 %concat120, i64 %call117), !dbg !244
  %concat122 = call i64 @__vela_string_concat(i64 %concat121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !244
  store i64 %concat122, ptr %out, align 8, !dbg !244, !tbaa !9
  br label %merge115, !dbg !244

else114:                                          ; preds = %merge93
  br label %merge115, !dbg !244

merge115:                                         ; preds = %else114, %then113
  %ifval123 = phi i64 [ %concat122, %then113 ], [ 0, %else114 ], !dbg !244
  %s.ptr124 = inttoptr i64 %tget to ptr, !dbg !244
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 4, !dbg !244
  %annotation126 = load i64, ptr %field125, align 8, !dbg !244
  %s.ptr127 = inttoptr i64 %annotation126 to ptr, !dbg !244
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 3, !dbg !244
  %returns_desc = load i64, ptr %field128, align 8, !dbg !244
  %call129 = call i64 @len(i64 %returns_desc), !dbg !244
  %gt130 = icmp sgt i64 %call129, 0, !dbg !244
  %gt.i64131 = zext i1 %gt130 to i64, !dbg !244
  %cond132 = trunc i64 %gt.i64131 to i1, !dbg !244
  br i1 %cond132, label %then133, label %else134, !dbg !244

then133:                                          ; preds = %merge115
  %s.ptr136 = inttoptr i64 %tget to ptr, !dbg !245
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 4, !dbg !245
  %annotation138 = load i64, ptr %field137, align 8, !dbg !245
  %s.ptr139 = inttoptr i64 %annotation138 to ptr, !dbg !245
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 3, !dbg !245
  %returns_desc141 = load i64, ptr %field140, align 8, !dbg !245
  %call142 = call i64 @escape_html(i64 %returns_desc141), !dbg !245
  %e_ret = alloca i64, align 8, !dbg !245
  store i64 %call142, ptr %e_ret, align 8, !dbg !245
    #dbg_declare(ptr %e_ret, !209, !DIExpression(), !246)
  %out143 = load i64, ptr %out, align 8, !dbg !247, !tbaa !9
  %istr144 = call i64 @__vela_i64_to_string(i64 %out143), !dbg !247
  %concat145 = call i64 @__vela_string_concat(i64 %istr144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !247
  %concat146 = call i64 @__vela_string_concat(i64 %concat145, i64 %call142), !dbg !247
  %concat147 = call i64 @__vela_string_concat(i64 %concat146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !247
  store i64 %concat147, ptr %out, align 8, !dbg !247, !tbaa !9
  br label %merge135, !dbg !247

else134:                                          ; preds = %merge115
  br label %merge135, !dbg !247

merge135:                                         ; preds = %else134, %then133
  %ifval148 = phi i64 [ %concat147, %then133 ], [ 0, %else134 ], !dbg !247
  %s.ptr149 = inttoptr i64 %tget to ptr, !dbg !247
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 4, !dbg !247
  %annotation151 = load i64, ptr %field150, align 8, !dbg !247
  %s.ptr152 = inttoptr i64 %annotation151 to ptr, !dbg !247
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 5, !dbg !247
  %deprecated = load i64, ptr %field153, align 8, !dbg !247
  %cond154 = trunc i64 %deprecated to i1, !dbg !247
  br i1 %cond154, label %then155, label %else156, !dbg !247

then155:                                          ; preds = %merge135
  %out158 = load i64, ptr %out, align 8, !dbg !248, !tbaa !9
  %istr159 = call i64 @__vela_i64_to_string(i64 %out158), !dbg !248
  %concat160 = call i64 @__vela_string_concat(i64 %istr159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !248
  %concat161 = call i64 @__vela_string_concat(i64 %concat160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !248
  %concat162 = call i64 @__vela_string_concat(i64 %concat161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !248
  %concat163 = call i64 @__vela_string_concat(i64 %concat162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !248
  %concat164 = call i64 @__vela_string_concat(i64 %concat163, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !248
  store i64 %concat164, ptr %out, align 8, !dbg !248, !tbaa !9
  %s.ptr165 = inttoptr i64 %tget to ptr, !dbg !248
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 4, !dbg !248
  %annotation167 = load i64, ptr %field166, align 8, !dbg !248
  %s.ptr168 = inttoptr i64 %annotation167 to ptr, !dbg !248
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr168, i32 0, i32 6, !dbg !248
  %deprecated_msg = load i64, ptr %field169, align 8, !dbg !248
  %call170 = call i64 @len(i64 %deprecated_msg), !dbg !248
  %gt171 = icmp sgt i64 %call170, 0, !dbg !248
  %gt.i64172 = zext i1 %gt171 to i64, !dbg !248
  %cond173 = trunc i64 %gt.i64172 to i1, !dbg !248
  br i1 %cond173, label %then174, label %else175, !dbg !248

else156:                                          ; preds = %merge135
  br label %merge157, !dbg !249

merge157:                                         ; preds = %else156, %merge176
  %ifval192 = phi i64 [ %concat191, %merge176 ], [ 0, %else156 ], !dbg !249
  %config193 = load i64, ptr %config, align 8, !dbg !249, !tbaa !9
  %s.ptr194 = inttoptr i64 %config193 to ptr, !dbg !249
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 3, !dbg !249
  %include_examples = load i64, ptr %field195, align 8, !dbg !249
  %and.l = trunc i64 %include_examples to i1, !dbg !249
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !249

then174:                                          ; preds = %then155
  %s.ptr177 = inttoptr i64 %tget to ptr, !dbg !250
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 4, !dbg !250
  %annotation179 = load i64, ptr %field178, align 8, !dbg !250
  %s.ptr180 = inttoptr i64 %annotation179 to ptr, !dbg !250
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 6, !dbg !250
  %deprecated_msg182 = load i64, ptr %field181, align 8, !dbg !250
  %call183 = call i64 @escape_html(i64 %deprecated_msg182), !dbg !250
  %e_dep = alloca i64, align 8, !dbg !250
  store i64 %call183, ptr %e_dep, align 8, !dbg !250
    #dbg_declare(ptr %e_dep, !210, !DIExpression(), !251)
  %out184 = load i64, ptr %out, align 8, !dbg !252, !tbaa !9
  %istr185 = call i64 @__vela_i64_to_string(i64 %out184), !dbg !252
  %concat186 = call i64 @__vela_string_concat(i64 %istr185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !252
  %concat187 = call i64 @__vela_string_concat(i64 %concat186, i64 %call183), !dbg !252
  store i64 %concat187, ptr %out, align 8, !dbg !252, !tbaa !9
  br label %merge176, !dbg !252

else175:                                          ; preds = %then155
  br label %merge176, !dbg !252

merge176:                                         ; preds = %else175, %then174
  %ifval188 = phi i64 [ %concat187, %then174 ], [ 0, %else175 ], !dbg !252
  %out189 = load i64, ptr %out, align 8, !dbg !249, !tbaa !9
  %istr190 = call i64 @__vela_i64_to_string(i64 %out189), !dbg !249
  %concat191 = call i64 @__vela_string_concat(i64 %istr190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !249
  store i64 %concat191, ptr %out, align 8, !dbg !249, !tbaa !9
  br label %merge157, !dbg !249

and.rhs:                                          ; preds = %merge157
  %s.ptr196 = inttoptr i64 %tget to ptr, !dbg !249
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 4, !dbg !249
  %annotation198 = load i64, ptr %field197, align 8, !dbg !249
  %s.ptr199 = inttoptr i64 %annotation198 to ptr, !dbg !249
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 2, !dbg !249
  %example = load i64, ptr %field200, align 8, !dbg !249
  %call201 = call i64 @len(i64 %example), !dbg !249
  %gt202 = icmp sgt i64 %call201, 0, !dbg !249
  %gt.i64203 = zext i1 %gt202 to i64, !dbg !249
  %and.r = trunc i64 %gt.i64203 to i1, !dbg !249
  br label %and.merge, !dbg !249

and.merge:                                        ; preds = %and.rhs, %merge157
  %and = phi i64 [ 0, %merge157 ], [ %gt.i64203, %and.rhs ], !dbg !249
  %cond204 = trunc i64 %and to i1, !dbg !249
  br i1 %cond204, label %then205, label %else206, !dbg !249

then205:                                          ; preds = %and.merge
  %s.ptr208 = inttoptr i64 %tget to ptr, !dbg !253
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 4, !dbg !253
  %annotation210 = load i64, ptr %field209, align 8, !dbg !253
  %s.ptr211 = inttoptr i64 %annotation210 to ptr, !dbg !253
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 2, !dbg !253
  %example213 = load i64, ptr %field212, align 8, !dbg !253
  %call214 = call i64 @escape_html(i64 %example213), !dbg !253
  %e_ex = alloca i64, align 8, !dbg !253
  store i64 %call214, ptr %e_ex, align 8, !dbg !253
    #dbg_declare(ptr %e_ex, !211, !DIExpression(), !254)
  %out215 = load i64, ptr %out, align 8, !dbg !255, !tbaa !9
  %istr216 = call i64 @__vela_i64_to_string(i64 %out215), !dbg !255
  %concat217 = call i64 @__vela_string_concat(i64 %istr216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !255
  %concat218 = call i64 @__vela_string_concat(i64 %concat217, i64 %call214), !dbg !255
  %concat219 = call i64 @__vela_string_concat(i64 %concat218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !255
  store i64 %concat219, ptr %out, align 8, !dbg !255, !tbaa !9
  br label %merge207, !dbg !255

else206:                                          ; preds = %and.merge
  br label %merge207, !dbg !255

merge207:                                         ; preds = %else206, %then205
  %ifval220 = phi i64 [ %concat219, %then205 ], [ 0, %else206 ], !dbg !255
  %out221 = load i64, ptr %out, align 8, !dbg !232, !tbaa !9
  %istr222 = call i64 @__vela_i64_to_string(i64 %out221), !dbg !232
  %concat223 = call i64 @__vela_string_concat(i64 %istr222, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !232
  store i64 %concat223, ptr %out, align 8, !dbg !232, !tbaa !9
  br label %merge35, !dbg !232
}

define i64 @generate_index_page(i64 %0, i64 %1) !dbg !256 {
entry:
  %index = alloca i64, align 8, !dbg !225
  store i64 %0, ptr %index, align 8, !dbg !225
  %config = alloca i64, align 8, !dbg !225
  store i64 %1, ptr %config, align 8, !dbg !225
  %config1 = load i64, ptr %config, align 8, !dbg !225, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !225
  %output_format = load i64, ptr %field, align 8, !dbg !225
  %eq = icmp eq i64 %output_format, 1, !dbg !225
  %eq.i64 = zext i1 %eq to i64, !dbg !225
  %cond = trunc i64 %eq.i64 to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

then:                                             ; preds = %entry
  %index2 = load i64, ptr %index, align 8, !dbg !257, !tbaa !9
  %config3 = load i64, ptr %config, align 8, !dbg !257, !tbaa !9
  %call = call i64 @gen_index_md(i64 %index2, i64 %config3), !dbg !257
  ret i64 %call, !dbg !257

else:                                             ; preds = %entry
  br label %merge, !dbg !257

merge:                                            ; preds = %else
  %index4 = load i64, ptr %index, align 8, !dbg !258, !tbaa !9
  %config5 = load i64, ptr %config, align 8, !dbg !258, !tbaa !9
  %call6 = call i64 @gen_index_html(i64 %index4, i64 %config5), !dbg !258
  ret i64 %call6, !dbg !258
}

define internal i64 @gen_index_md(i64 %0, i64 %1) !dbg !259 {
entry:
  %index = alloca i64, align 8, !dbg !258
  store i64 %0, ptr %index, align 8, !dbg !258
  %config = alloca i64, align 8, !dbg !258
  store i64 %1, ptr %config, align 8, !dbg !258
  %out = alloca i64, align 8, !dbg !265
  %config1 = load i64, ptr %config, align 8, !dbg !265, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !265
  %project_name = load i64, ptr %field, align 8, !dbg !265
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), i64 %project_name), !dbg !265
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !265
  %config3 = load i64, ptr %config, align 8, !dbg !265, !tbaa !9
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !265
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !265
  %project_version = load i64, ptr %field5, align 8, !dbg !265
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %project_version), !dbg !265
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !265
  store i64 %concat7, ptr %out, align 8, !dbg !265, !tbaa !9
    #dbg_declare(ptr %out, !261, !DIExpression(), !266)
  %out8 = load i64, ptr %out, align 8, !dbg !267, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out8), !dbg !267
  %concat9 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !267
  store i64 %concat9, ptr %out, align 8, !dbg !267, !tbaa !9
  %index10 = load i64, ptr %index, align 8, !dbg !267, !tbaa !9
  %s.ptr11 = inttoptr i64 %index10 to ptr, !dbg !267
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !267
  %modules = load i64, ptr %field12, align 8, !dbg !267
  %call = call i64 @List.len(i64 %modules), !dbg !267
  %eq = icmp eq i64 %call, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %cond = trunc i64 %eq.i64 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  %out13 = load i64, ptr %out, align 8, !dbg !268, !tbaa !9
  %istr14 = call i64 @__vela_i64_to_string(i64 %out13), !dbg !268
  %concat15 = call i64 @__vela_string_concat(i64 %istr14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !268
  store i64 %concat15, ptr %out, align 8, !dbg !268, !tbaa !9
  %out16 = load i64, ptr %out, align 8, !dbg !269, !tbaa !9
  ret i64 %out16, !dbg !269

else:                                             ; preds = %entry
  br label %merge, !dbg !269

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !270
  store i64 0, ptr %i, align 8, !dbg !270, !tbaa !9
    #dbg_declare(ptr %i, !262, !DIExpression(), !271)
  br label %while.cond, !dbg !272

while.cond:                                       ; preds = %while.body, %merge
  %i17 = load i64, ptr %i, align 8, !dbg !272, !tbaa !9
  %index18 = load i64, ptr %index, align 8, !dbg !272, !tbaa !9
  %s.ptr19 = inttoptr i64 %index18 to ptr, !dbg !272
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !272
  %modules21 = load i64, ptr %field20, align 8, !dbg !272
  %call22 = call i64 @List.len(i64 %modules21), !dbg !272
  %lt = icmp slt i64 %i17, %call22, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %cond23 = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %cond23, label %while.body, label %while.end, !dbg !272

while.body:                                       ; preds = %while.cond
  %index24 = load i64, ptr %index, align 8, !dbg !273, !tbaa !9
  %s.ptr25 = inttoptr i64 %index24 to ptr, !dbg !273
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !273
  %modules27 = load i64, ptr %field26, align 8, !dbg !273
  %i28 = load i64, ptr %i, align 8, !dbg !273, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %modules27, i64 %i28), !dbg !273
  %m = alloca i64, align 8, !dbg !273
  store i64 %tget, ptr %m, align 8, !dbg !273
    #dbg_declare(ptr %m, !263, !DIExpression(), !274)
  %s.ptr29 = inttoptr i64 %tget to ptr, !dbg !275
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !275
  %symbols = load i64, ptr %field30, align 8, !dbg !275
  %call31 = call i64 @List.len(i64 %symbols), !dbg !275
  %sym_count = alloca i64, align 8, !dbg !275
  store i64 %call31, ptr %sym_count, align 8, !dbg !275
    #dbg_declare(ptr %sym_count, !264, !DIExpression(), !276)
  %out32 = load i64, ptr %out, align 8, !dbg !277, !tbaa !9
  %istr33 = call i64 @__vela_i64_to_string(i64 %out32), !dbg !277
  %concat34 = call i64 @__vela_string_concat(i64 %istr33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !277
  %s.ptr35 = inttoptr i64 %tget to ptr, !dbg !277
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !277
  %name = load i64, ptr %field36, align 8, !dbg !277
  %concat37 = call i64 @__vela_string_concat(i64 %concat34, i64 %name), !dbg !277
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !277
  %istr39 = call i64 @__vela_i64_to_string(i64 %call31), !dbg !277
  %concat40 = call i64 @__vela_string_concat(i64 %concat38, i64 %istr39), !dbg !277
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !277
  store i64 %concat41, ptr %out, align 8, !dbg !277, !tbaa !9
  %i42 = load i64, ptr %i, align 8, !dbg !278, !tbaa !9
  %add = add i64 %i42, 1, !dbg !278
  store i64 %add, ptr %i, align 8, !dbg !278, !tbaa !9
  br label %while.cond, !dbg !278

while.end:                                        ; preds = %while.cond
  %out43 = load i64, ptr %out, align 8, !dbg !279, !tbaa !9
  %istr44 = call i64 @__vela_i64_to_string(i64 %out43), !dbg !279
  %concat45 = call i64 @__vela_string_concat(i64 %istr44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !279
  %index46 = load i64, ptr %index, align 8, !dbg !279, !tbaa !9
  %s.ptr47 = inttoptr i64 %index46 to ptr, !dbg !279
  %field48 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !279
  %total_symbols = load i64, ptr %field48, align 8, !dbg !279
  %istr49 = call i64 @__vela_i64_to_string(i64 %total_symbols), !dbg !279
  %concat50 = call i64 @__vela_string_concat(i64 %concat45, i64 %istr49), !dbg !279
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !279
  store i64 %concat51, ptr %out, align 8, !dbg !279, !tbaa !9
  %out52 = load i64, ptr %out, align 8, !dbg !280, !tbaa !9
  ret i64 %out52, !dbg !280
}

define internal i64 @gen_index_html(i64 %0, i64 %1) !dbg !281 {
entry:
  %index = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %index, align 8, !dbg !280
  %config = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %config, align 8, !dbg !280
  %config1 = load i64, ptr %config, align 8, !dbg !290, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !290
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !290
  %project_name = load i64, ptr %field, align 8, !dbg !290
  %call = call i64 @escape_html(i64 %project_name), !dbg !290
  %e_proj = alloca i64, align 8, !dbg !290
  store i64 %call, ptr %e_proj, align 8, !dbg !290
    #dbg_declare(ptr %e_proj, !283, !DIExpression(), !291)
  %config2 = load i64, ptr %config, align 8, !dbg !292, !tbaa !9
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !292
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !292
  %project_version = load i64, ptr %field4, align 8, !dbg !292
  %call5 = call i64 @escape_html(i64 %project_version), !dbg !292
  %e_ver = alloca i64, align 8, !dbg !292
  store i64 %call5, ptr %e_ver, align 8, !dbg !292
    #dbg_declare(ptr %e_ver, !284, !DIExpression(), !293)
  %out = alloca i64, align 8, !dbg !294
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 %call), !dbg !294
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !294
  store i64 %concat6, ptr %out, align 8, !dbg !294, !tbaa !9
    #dbg_declare(ptr %out, !285, !DIExpression(), !295)
  %out7 = load i64, ptr %out, align 8, !dbg !296, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out7), !dbg !296
  %concat8 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !296
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 %call), !dbg !296
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !296
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 %call5), !dbg !296
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !296
  store i64 %concat12, ptr %out, align 8, !dbg !296, !tbaa !9
  %out13 = load i64, ptr %out, align 8, !dbg !297, !tbaa !9
  %istr14 = call i64 @__vela_i64_to_string(i64 %out13), !dbg !297
  %concat15 = call i64 @__vela_string_concat(i64 %istr14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !297
  store i64 %concat15, ptr %out, align 8, !dbg !297, !tbaa !9
  %i = alloca i64, align 8, !dbg !298
  store i64 0, ptr %i, align 8, !dbg !298, !tbaa !9
    #dbg_declare(ptr %i, !286, !DIExpression(), !299)
  br label %while.cond, !dbg !300

while.cond:                                       ; preds = %while.body, %entry
  %i16 = load i64, ptr %i, align 8, !dbg !300, !tbaa !9
  %index17 = load i64, ptr %index, align 8, !dbg !300, !tbaa !9
  %s.ptr18 = inttoptr i64 %index17 to ptr, !dbg !300
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !300
  %modules = load i64, ptr %field19, align 8, !dbg !300
  %call20 = call i64 @List.len(i64 %modules), !dbg !300
  %lt = icmp slt i64 %i16, %call20, !dbg !300
  %lt.i64 = zext i1 %lt to i64, !dbg !300
  %cond = trunc i64 %lt.i64 to i1, !dbg !300
  br i1 %cond, label %while.body, label %while.end, !dbg !300

while.body:                                       ; preds = %while.cond
  %index21 = load i64, ptr %index, align 8, !dbg !301, !tbaa !9
  %s.ptr22 = inttoptr i64 %index21 to ptr, !dbg !301
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !301
  %modules24 = load i64, ptr %field23, align 8, !dbg !301
  %i25 = load i64, ptr %i, align 8, !dbg !301, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %modules24, i64 %i25), !dbg !301
  %m = alloca i64, align 8, !dbg !301
  store i64 %tget, ptr %m, align 8, !dbg !301
    #dbg_declare(ptr %m, !287, !DIExpression(), !302)
  %s.ptr26 = inttoptr i64 %tget to ptr, !dbg !303
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !303
  %name = load i64, ptr %field27, align 8, !dbg !303
  %call28 = call i64 @escape_html(i64 %name), !dbg !303
  %e_mname = alloca i64, align 8, !dbg !303
  store i64 %call28, ptr %e_mname, align 8, !dbg !303
    #dbg_declare(ptr %e_mname, !288, !DIExpression(), !304)
  %s.ptr29 = inttoptr i64 %tget to ptr, !dbg !305
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !305
  %symbols = load i64, ptr %field30, align 8, !dbg !305
  %call31 = call i64 @List.len(i64 %symbols), !dbg !305
  %sym_count = alloca i64, align 8, !dbg !305
  store i64 %call31, ptr %sym_count, align 8, !dbg !305
    #dbg_declare(ptr %sym_count, !289, !DIExpression(), !306)
  %out32 = load i64, ptr %out, align 8, !dbg !307, !tbaa !9
  %istr33 = call i64 @__vela_i64_to_string(i64 %out32), !dbg !307
  %concat34 = call i64 @__vela_string_concat(i64 %istr33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !307
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 %call28), !dbg !307
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !307
  %istr37 = call i64 @__vela_i64_to_string(i64 %call31), !dbg !307
  %concat38 = call i64 @__vela_string_concat(i64 %concat36, i64 %istr37), !dbg !307
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !307
  store i64 %concat39, ptr %out, align 8, !dbg !307, !tbaa !9
  %i40 = load i64, ptr %i, align 8, !dbg !308, !tbaa !9
  %add = add i64 %i40, 1, !dbg !308
  store i64 %add, ptr %i, align 8, !dbg !308, !tbaa !9
  br label %while.cond, !dbg !308

while.end:                                        ; preds = %while.cond
  %out41 = load i64, ptr %out, align 8, !dbg !309, !tbaa !9
  %istr42 = call i64 @__vela_i64_to_string(i64 %out41), !dbg !309
  %concat43 = call i64 @__vela_string_concat(i64 %istr42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !309
  %index44 = load i64, ptr %index, align 8, !dbg !309, !tbaa !9
  %s.ptr45 = inttoptr i64 %index44 to ptr, !dbg !309
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !309
  %total_symbols = load i64, ptr %field46, align 8, !dbg !309
  %istr47 = call i64 @__vela_i64_to_string(i64 %total_symbols), !dbg !309
  %concat48 = call i64 @__vela_string_concat(i64 %concat43, i64 %istr47), !dbg !309
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !309
  store i64 %concat49, ptr %out, align 8, !dbg !309, !tbaa !9
  %out50 = load i64, ptr %out, align 8, !dbg !310, !tbaa !9
  %istr51 = call i64 @__vela_i64_to_string(i64 %out50), !dbg !310
  %concat52 = call i64 @__vela_string_concat(i64 %istr51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !310
  store i64 %concat52, ptr %out, align 8, !dbg !310, !tbaa !9
  %out53 = load i64, ptr %out, align 8, !dbg !311, !tbaa !9
  ret i64 %out53, !dbg !311
}

define i64 @validate_doc_config(i64 %0) !dbg !312 {
entry:
  %config = alloca i64, align 8, !dbg !311
  store i64 %0, ptr %config, align 8, !dbg !311
  %config1 = load i64, ptr %config, align 8, !dbg !311, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !311
  %output_dir = load i64, ptr %field, align 8, !dbg !311
  %call = call i64 @len(i64 %output_dir), !dbg !311
  %eq = icmp eq i64 %call, 0, !dbg !311
  %eq.i64 = zext i1 %eq to i64, !dbg !311
  %cond = trunc i64 %eq.i64 to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !313, !tbaa !9
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !313
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !313
  %output_format = load i64, ptr %field4, align 8, !dbg !313
  %ne = icmp ne i64 %output_format, 0, !dbg !313
  %ne.i64 = zext i1 %ne to i64, !dbg !313
  %and.l = trunc i64 %ne.i64 to i1, !dbg !313
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !313

and.rhs:                                          ; preds = %merge
  %config5 = load i64, ptr %config, align 8, !dbg !313, !tbaa !9
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !313
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !313
  %output_format8 = load i64, ptr %field7, align 8, !dbg !313
  %ne9 = icmp ne i64 %output_format8, 1, !dbg !313
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !313
  %and.r = trunc i64 %ne.i6410 to i1, !dbg !313
  br label %and.merge, !dbg !313

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i6410, %and.rhs ], !dbg !313
  %cond11 = trunc i64 %and to i1, !dbg !313
  br i1 %cond11, label %then12, label %else13, !dbg !313

then12:                                           ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64), !dbg !314

else13:                                           ; preds = %and.merge
  br label %merge14, !dbg !314

merge14:                                          ; preds = %else13
  %config15 = load i64, ptr %config, align 8, !dbg !314, !tbaa !9
  %s.ptr16 = inttoptr i64 %config15 to ptr, !dbg !314
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !314
  %project_name = load i64, ptr %field17, align 8, !dbg !314
  %call18 = call i64 @len(i64 %project_name), !dbg !314
  %eq19 = icmp eq i64 %call18, 0, !dbg !314
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !314
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !314
  br i1 %cond21, label %then22, label %else23, !dbg !314

then22:                                           ; preds = %merge14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64), !dbg !315

else23:                                           ; preds = %merge14
  br label %merge24, !dbg !315

merge24:                                          ; preds = %else23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64), !dbg !316
}

define internal i64 @count_by_doc(i64 %0, i64 %1) !dbg !317 {
entry:
  %index = alloca i64, align 8, !dbg !316
  store i64 %0, ptr %index, align 8, !dbg !316
  %want_doc = alloca i64, align 8, !dbg !316
  store i64 %1, ptr %want_doc, align 8, !dbg !316
  %count = alloca i64, align 8, !dbg !324
  store i64 0, ptr %count, align 8, !dbg !324, !tbaa !9
    #dbg_declare(ptr %count, !319, !DIExpression(), !325)
  %i = alloca i64, align 8, !dbg !326
  store i64 0, ptr %i, align 8, !dbg !326, !tbaa !9
    #dbg_declare(ptr %i, !320, !DIExpression(), !327)
  br label %while.cond, !dbg !328

while.cond:                                       ; preds = %while.end5, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !328, !tbaa !9
  %index2 = load i64, ptr %index, align 8, !dbg !328, !tbaa !9
  %s.ptr = inttoptr i64 %index2 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !328
  %modules = load i64, ptr %field, align 8, !dbg !328
  %call = call i64 @List.len(i64 %modules), !dbg !328
  %lt = icmp slt i64 %i1, %call, !dbg !328
  %lt.i64 = zext i1 %lt to i64, !dbg !328
  %cond = trunc i64 %lt.i64 to i1, !dbg !328
  br i1 %cond, label %while.body, label %while.end, !dbg !328

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !329
  store i64 0, ptr %j, align 8, !dbg !329, !tbaa !9
    #dbg_declare(ptr %j, !321, !DIExpression(), !330)
  br label %while.cond3, !dbg !331

while.end:                                        ; preds = %while.cond
  %count48 = load i64, ptr %count, align 8, !dbg !332, !tbaa !9
  ret i64 %count48, !dbg !332

while.cond3:                                      ; preds = %merge, %while.body
  %j6 = load i64, ptr %j, align 8, !dbg !331, !tbaa !9
  %index7 = load i64, ptr %index, align 8, !dbg !331, !tbaa !9
  %s.ptr8 = inttoptr i64 %index7 to ptr, !dbg !331
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !331
  %modules10 = load i64, ptr %field9, align 8, !dbg !331
  %i11 = load i64, ptr %i, align 8, !dbg !331, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %modules10, i64 %i11), !dbg !331
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !331
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !331
  %symbols = load i64, ptr %field13, align 8, !dbg !331
  %call14 = call i64 @List.len(i64 %symbols), !dbg !331
  %lt15 = icmp slt i64 %j6, %call14, !dbg !331
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !331
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !331
  br i1 %cond17, label %while.body4, label %while.end5, !dbg !331

while.body4:                                      ; preds = %while.cond3
  %index18 = load i64, ptr %index, align 8, !dbg !333, !tbaa !9
  %s.ptr19 = inttoptr i64 %index18 to ptr, !dbg !333
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !333
  %modules21 = load i64, ptr %field20, align 8, !dbg !333
  %i22 = load i64, ptr %i, align 8, !dbg !333, !tbaa !9
  %tget23 = call i64 @__typed_list_get_8(i64 %modules21, i64 %i22), !dbg !333
  %s.ptr24 = inttoptr i64 %tget23 to ptr, !dbg !333
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !333
  %symbols26 = load i64, ptr %field25, align 8, !dbg !333
  %j27 = load i64, ptr %j, align 8, !dbg !333, !tbaa !9
  %idx = call i64 @List.__index(i64 %symbols26, i64 %j27), !dbg !333
  %sym = alloca i64, align 8, !dbg !333
  store i64 %idx, ptr %sym, align 8, !dbg !333
    #dbg_declare(ptr %sym, !322, !DIExpression(), !334)
  %s.ptr28 = inttoptr i64 %idx to ptr, !dbg !335
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !335
  %annotation = load i64, ptr %field29, align 8, !dbg !335
  %s.ptr30 = inttoptr i64 %annotation to ptr, !dbg !335
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !335
  %brief = load i64, ptr %field31, align 8, !dbg !335
  %call32 = call i64 @len(i64 %brief), !dbg !335
  %gt = icmp sgt i64 %call32, 0, !dbg !335
  %gt.i64 = zext i1 %gt to i64, !dbg !335
  %or.l = trunc i64 %gt.i64 to i1, !dbg !335
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !335

while.end5:                                       ; preds = %while.cond3
  %i46 = load i64, ptr %i, align 8, !dbg !336, !tbaa !9
  %add47 = add i64 %i46, 1, !dbg !336
  store i64 %add47, ptr %i, align 8, !dbg !336, !tbaa !9
  br label %while.cond, !dbg !336

or.rhs:                                           ; preds = %while.body4
  %s.ptr33 = inttoptr i64 %idx to ptr, !dbg !335
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !335
  %annotation35 = load i64, ptr %field34, align 8, !dbg !335
  %s.ptr36 = inttoptr i64 %annotation35 to ptr, !dbg !335
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !335
  %description = load i64, ptr %field37, align 8, !dbg !335
  %call38 = call i64 @len(i64 %description), !dbg !335
  %gt39 = icmp sgt i64 %call38, 0, !dbg !335
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !335
  br label %or.merge, !dbg !335

or.merge:                                         ; preds = %or.rhs, %while.body4
  %or = phi i64 [ 1, %while.body4 ], [ %gt.i6440, %or.rhs ], !dbg !335
  %has = alloca i64, align 8, !dbg !335
  store i64 %or, ptr %has, align 8, !dbg !335
    #dbg_declare(ptr %has, !323, !DIExpression(), !337)
  %want_doc41 = load i64, ptr %want_doc, align 8, !dbg !335, !tbaa !9
  %eq = icmp eq i64 %or, %want_doc41, !dbg !335
  %eq.i64 = zext i1 %eq to i64, !dbg !335
  %cond42 = trunc i64 %eq.i64 to i1, !dbg !335
  br i1 %cond42, label %then, label %else, !dbg !335

then:                                             ; preds = %or.merge
  %count43 = load i64, ptr %count, align 8, !dbg !338, !tbaa !9
  %add = add i64 %count43, 1, !dbg !338
  store i64 %add, ptr %count, align 8, !dbg !338, !tbaa !9
  br label %merge, !dbg !338

else:                                             ; preds = %or.merge
  br label %merge, !dbg !338

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !338
  %j44 = load i64, ptr %j, align 8, !dbg !339, !tbaa !9
  %add45 = add i64 %j44, 1, !dbg !339
  store i64 %add45, ptr %j, align 8, !dbg !339, !tbaa !9
  br label %while.cond3, !dbg !339
}

declare i64 @List.__index(i64, i64)

define i64 @count_documented(i64 %0) !dbg !340 {
entry:
  %index = alloca i64, align 8, !dbg !332
  store i64 %0, ptr %index, align 8, !dbg !332
  %index1 = load i64, ptr %index, align 8, !dbg !341, !tbaa !9
  %call = call i64 @count_by_doc(i64 %index1, i64 1), !dbg !341
  ret i64 %call, !dbg !341
}

define i64 @count_undocumented(i64 %0) !dbg !342 {
entry:
  %index = alloca i64, align 8, !dbg !341
  store i64 %0, ptr %index, align 8, !dbg !341
  %index1 = load i64, ptr %index, align 8, !dbg !343, !tbaa !9
  %call = call i64 @count_by_doc(i64 %index1, i64 0), !dbg !343
  ret i64 %call, !dbg !343
}

define internal i64 @make_sym(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !344 {
entry:
  %name = alloca i64, align 8, !dbg !343
  store i64 %0, ptr %name, align 8, !dbg !343
  %kind = alloca i64, align 8, !dbg !343
  store i64 %1, ptr %kind, align 8, !dbg !343
  %vis = alloca i64, align 8, !dbg !343
  store i64 %2, ptr %vis, align 8, !dbg !343
  %brief = alloca i64, align 8, !dbg !343
  store i64 %3, ptr %brief, align 8, !dbg !343
  %ann = alloca i64, align 8, !dbg !347
  %call = call i64 @create_doc_annotation(), !dbg !347
  store i64 %call, ptr %ann, align 8, !dbg !347, !tbaa !9
    #dbg_declare(ptr %ann, !346, !DIExpression(), !348)
  %brief1 = load i64, ptr %brief, align 8, !dbg !349, !tbaa !9
  %ann2 = load i64, ptr %ann, align 8, !dbg !349, !tbaa !9
  %s.ptr = inttoptr i64 %ann2 to ptr, !dbg !349
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !349
  store i64 %brief1, ptr %field, align 8, !dbg !349
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %name3 = load i64, ptr %name, align 8, !dbg !350, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !350
  store i64 %name3, ptr %field4, align 8, !dbg !350
  %kind5 = load i64, ptr %kind, align 8, !dbg !350, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !350
  store i64 %kind5, ptr %field6, align 8, !dbg !350
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !350
  %vis8 = load i64, ptr %vis, align 8, !dbg !350, !tbaa !9
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !350
  store i64 %vis8, ptr %field9, align 8, !dbg !350
  %ann10 = load i64, ptr %ann, align 8, !dbg !350, !tbaa !9
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !350
  store i64 %ann10, ptr %field11, align 8, !dbg !350
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !350
  store i64 1, ptr %field12, align 8, !dbg !350
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !350
  ret i64 %struct.i64, !dbg !350
}

define internal i64 @make_module(i64 %0) !dbg !351 {
entry:
  %name = alloca i64, align 8, !dbg !350
  store i64 %0, ptr %name, align 8, !dbg !350
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %name1 = load i64, ptr %name, align 8, !dbg !352, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !352
  store i64 %name1, ptr %field, align 8, !dbg !352
  %name2 = load i64, ptr %name, align 8, !dbg !352, !tbaa !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !352
  store i64 %name2, ptr %field3, align 8, !dbg !352
  %call = call i64 @List.new(), !dbg !352
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !352
  store i64 %call, ptr %field4, align 8, !dbg !352
  %call5 = call i64 @List.new(), !dbg !352
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !352
  store i64 %call5, ptr %field6, align 8, !dbg !352
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !352
  ret i64 %struct.i64, !dbg !352
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/doc/generator.vl", directory: ".")
!2 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 7, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 8, type: !7)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 5, column: 28, scope: !2)
!14 = !DILocation(line: 6, column: 40, scope: !2)
!15 = !DILocation(line: 7, column: 5, scope: !2)
!16 = !DILocation(line: 7, scope: !2)
!17 = !DILocation(line: 8, column: 5, scope: !2)
!18 = !DILocation(line: 8, scope: !2)
!19 = !DILocation(line: 9, column: 5, scope: !2)
!20 = !DILocation(line: 15, column: 5, scope: !2)
!21 = !DILocation(line: 11, column: 13, scope: !2)
!22 = !DILocation(line: 13, column: 11, scope: !2)
!23 = distinct !DISubprogram(name: "trim_leading", linkageName: "trim_leading", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 18, type: !7)
!26 = !DILocalVariable(name: "b", scope: !23, file: !1, line: 20, type: !7)
!27 = !DILocation(line: 18, column: 5, scope: !23)
!28 = !DILocation(line: 18, scope: !23)
!29 = !DILocation(line: 19, column: 5, scope: !23)
!30 = !DILocation(line: 20, column: 9, scope: !23)
!31 = !DILocation(line: 20, scope: !23)
!32 = !DILocation(line: 24, column: 5, scope: !23)
!33 = !DILocation(line: 21, column: 33, scope: !23)
!34 = !DILocation(line: 22, column: 11, scope: !23)
!35 = distinct !DISubprogram(name: "escape_html", linkageName: "escape_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39}
!37 = !DILocalVariable(name: "out", scope: !35, file: !1, line: 27, type: !7)
!38 = !DILocalVariable(name: "i", scope: !35, file: !1, line: 28, type: !7)
!39 = !DILocalVariable(name: "b", scope: !35, file: !1, line: 30, type: !7)
!40 = !DILocation(line: 27, column: 5, scope: !35)
!41 = !DILocation(line: 27, scope: !35)
!42 = !DILocation(line: 28, column: 5, scope: !35)
!43 = !DILocation(line: 28, scope: !35)
!44 = !DILocation(line: 29, column: 5, scope: !35)
!45 = !DILocation(line: 30, column: 9, scope: !35)
!46 = !DILocation(line: 30, scope: !35)
!47 = !DILocation(line: 38, column: 5, scope: !35)
!48 = !DILocation(line: 31, column: 26, scope: !35)
!49 = !DILocation(line: 35, column: 20, scope: !35)
!50 = !DILocation(line: 36, column: 11, scope: !35)
!51 = !DILocation(line: 32, column: 31, scope: !35)
!52 = !DILocation(line: 33, column: 31, scope: !35)
!53 = !DILocation(line: 34, column: 31, scope: !35)
!54 = distinct !DISubprogram(name: "extract_value_at", linkageName: "extract_value_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "s", scope: !54, file: !1, line: 41, type: !7)
!57 = !DILocalVariable(name: "e", scope: !54, file: !1, line: 44, type: !7)
!58 = !DILocation(line: 41, column: 5, scope: !54)
!59 = !DILocation(line: 41, scope: !54)
!60 = !DILocation(line: 42, column: 5, scope: !54)
!61 = !DILocation(line: 53, column: 5, scope: !54)
!62 = !DILocation(line: 44, column: 13, scope: !54)
!63 = !DILocation(line: 44, scope: !54)
!64 = !DILocation(line: 45, column: 13, scope: !54)
!65 = !DILocation(line: 49, column: 13, scope: !54)
!66 = !DILocation(line: 51, column: 11, scope: !54)
!67 = !DILocation(line: 46, column: 35, scope: !54)
!68 = !DILocation(line: 47, column: 19, scope: !54)
!69 = distinct !DISubprogram(name: "find_field", linkageName: "find_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "limit", scope: !69, file: !1, line: 57, type: !7)
!72 = !DILocalVariable(name: "pos", scope: !69, file: !1, line: 58, type: !7)
!73 = !DILocation(line: 56, column: 32, scope: !69)
!74 = !DILocation(line: 57, column: 5, scope: !69)
!75 = !DILocation(line: 57, scope: !69)
!76 = !DILocation(line: 58, column: 5, scope: !69)
!77 = !DILocation(line: 58, scope: !69)
!78 = !DILocation(line: 59, column: 5, scope: !69)
!79 = !DILocation(line: 65, column: 5, scope: !69)
!80 = !DILocation(line: 61, column: 13, scope: !69)
!81 = !DILocation(line: 63, column: 13, scope: !69)
!82 = distinct !DISubprogram(name: "create_doc_config", linkageName: "create_doc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 105, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "create_doc_index", linkageName: "create_doc_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 115, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "create_doc_annotation", linkageName: "create_doc_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 121, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "parse_doc_annotation", linkageName: "parse_doc_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "ann", scope: !88, file: !1, line: 134, type: !7)
!91 = !DILocalVariable(name: "val", scope: !88, file: !1, line: 152, type: !7)
!92 = !DILocation(line: 134, column: 5, scope: !88)
!93 = !DILocation(line: 134, scope: !88)
!94 = !DILocation(line: 135, column: 25, scope: !88)
!95 = !DILocation(line: 137, column: 19, scope: !88)
!96 = !DILocation(line: 140, column: 25, scope: !88)
!97 = !DILocation(line: 143, column: 21, scope: !88)
!98 = !DILocation(line: 146, column: 26, scope: !88)
!99 = !DILocation(line: 149, column: 25, scope: !88)
!100 = !DILocation(line: 152, column: 9, scope: !88)
!101 = !DILocation(line: 152, scope: !88)
!102 = !DILocation(line: 153, column: 43, scope: !88)
!103 = !DILocation(line: 156, column: 28, scope: !88)
!104 = !DILocation(line: 159, column: 27, scope: !88)
!105 = !DILocation(line: 161, column: 5, scope: !88)
!106 = distinct !DISubprogram(name: "extract_doc_comment", linkageName: "extract_doc_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "trimmed", scope: !106, file: !1, line: 164, type: !7)
!109 = !DILocation(line: 164, column: 5, scope: !106)
!110 = !DILocation(line: 164, scope: !106)
!111 = !DILocation(line: 165, column: 42, scope: !106)
!112 = !DILocation(line: 166, column: 29, scope: !106)
!113 = !DILocation(line: 168, column: 9, scope: !106)
!114 = !DILocation(line: 170, column: 5, scope: !106)
!115 = distinct !DISubprogram(name: "add_symbol", linkageName: "add_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121}
!117 = !DILocalVariable(name: "found", scope: !115, file: !1, line: 173, type: !7)
!118 = !DILocalVariable(name: "new_modules", scope: !115, file: !1, line: 174, type: !7)
!119 = !DILocalVariable(name: "i", scope: !115, file: !1, line: 175, type: !7)
!120 = !DILocalVariable(name: "m", scope: !115, file: !1, line: 177, type: !7)
!121 = !DILocalVariable(name: "m", scope: !115, file: !1, line: 186, type: !7)
!122 = !DILocation(line: 173, column: 5, scope: !115)
!123 = !DILocation(line: 173, scope: !115)
!124 = !DILocation(line: 174, column: 5, scope: !115)
!125 = !DILocation(line: 174, scope: !115)
!126 = !DILocation(line: 175, column: 5, scope: !115)
!127 = !DILocation(line: 175, scope: !115)
!128 = !DILocation(line: 176, column: 5, scope: !115)
!129 = !DILocation(line: 177, column: 9, scope: !115)
!130 = !DILocation(line: 177, scope: !115)
!131 = !DILocation(line: 183, column: 11, scope: !115)
!132 = !DILocation(line: 180, column: 19, scope: !115)
!133 = !DILocation(line: 186, column: 9, scope: !115)
!134 = !DILocation(line: 186, scope: !115)
!135 = !DILocation(line: 195, column: 19, scope: !115)
!136 = !DILocation(line: 196, column: 25, scope: !115)
!137 = distinct !DISubprogram(name: "symbol_kind_name", linkageName: "symbol_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 199, column: 20, scope: !137)
!139 = !DILocation(line: 200, column: 20, scope: !137)
!140 = !DILocation(line: 201, column: 20, scope: !137)
!141 = !DILocation(line: 202, column: 20, scope: !137)
!142 = !DILocation(line: 203, column: 20, scope: !137)
!143 = !DILocation(line: 204, column: 5, scope: !137)
!144 = distinct !DISubprogram(name: "format_function_signature", linkageName: "format_function_signature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 207, column: 24, scope: !144)
!146 = !DILocation(line: 208, column: 5, scope: !144)
!147 = distinct !DISubprogram(name: "format_type_signature", linkageName: "format_type_signature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "kname", scope: !147, file: !1, line: 214, type: !7)
!150 = !DILocation(line: 211, column: 24, scope: !147)
!151 = !DILocation(line: 212, column: 24, scope: !147)
!152 = !DILocation(line: 213, column: 24, scope: !147)
!153 = !DILocation(line: 214, column: 5, scope: !147)
!154 = !DILocation(line: 214, scope: !147)
!155 = !DILocation(line: 215, column: 5, scope: !147)
!156 = distinct !DISubprogram(name: "should_include", linkageName: "should_include", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 219, column: 9, scope: !156)
!158 = !DILocation(line: 221, column: 5, scope: !156)
!159 = distinct !DISubprogram(name: "generate_markdown", linkageName: "generate_markdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166}
!161 = !DILocalVariable(name: "out", scope: !159, file: !1, line: 224, type: !7)
!162 = !DILocalVariable(name: "i", scope: !159, file: !1, line: 229, type: !7)
!163 = !DILocalVariable(name: "sym", scope: !159, file: !1, line: 231, type: !7)
!164 = !DILocalVariable(name: "kname", scope: !159, file: !1, line: 233, type: !7)
!165 = !DILocalVariable(name: "sig", scope: !159, file: !1, line: 238, type: !7)
!166 = !DILocalVariable(name: "tsig", scope: !159, file: !1, line: 242, type: !7)
!167 = !DILocation(line: 224, column: 5, scope: !159)
!168 = !DILocation(line: 224, scope: !159)
!169 = !DILocation(line: 226, column: 13, scope: !159)
!170 = !DILocation(line: 227, column: 9, scope: !159)
!171 = !DILocation(line: 229, column: 5, scope: !159)
!172 = !DILocation(line: 229, scope: !159)
!173 = !DILocation(line: 230, column: 5, scope: !159)
!174 = !DILocation(line: 231, column: 9, scope: !159)
!175 = !DILocation(line: 231, scope: !159)
!176 = !DILocation(line: 262, column: 5, scope: !159)
!177 = !DILocation(line: 233, column: 13, scope: !159)
!178 = !DILocation(line: 233, scope: !159)
!179 = !DILocation(line: 234, column: 17, scope: !159)
!180 = !DILocation(line: 258, column: 17, scope: !159)
!181 = !DILocation(line: 260, column: 11, scope: !159)
!182 = !DILocation(line: 235, column: 53, scope: !159)
!183 = !DILocation(line: 236, column: 59, scope: !159)
!184 = !DILocation(line: 238, column: 17, scope: !159)
!185 = !DILocation(line: 238, scope: !159)
!186 = !DILocation(line: 239, column: 21, scope: !159)
!187 = !DILocation(line: 242, column: 17, scope: !159)
!188 = !DILocation(line: 242, scope: !159)
!189 = !DILocation(line: 243, column: 21, scope: !159)
!190 = !DILocation(line: 245, column: 60, scope: !159)
!191 = !DILocation(line: 246, column: 59, scope: !159)
!192 = !DILocation(line: 248, column: 21, scope: !159)
!193 = !DILocation(line: 252, column: 21, scope: !159)
!194 = !DILocation(line: 250, column: 25, scope: !159)
!195 = !DILocation(line: 255, column: 21, scope: !159)
!196 = !DILocation(line: 257, column: 61, scope: !159)
!197 = distinct !DISubprogram(name: "generate_html", linkageName: "generate_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211}
!199 = !DILocalVariable(name: "out", scope: !197, file: !1, line: 265, type: !7)
!200 = !DILocalVariable(name: "i", scope: !197, file: !1, line: 271, type: !7)
!201 = !DILocalVariable(name: "q", scope: !197, file: !1, line: 272, type: !7)
!202 = !DILocalVariable(name: "sym", scope: !197, file: !1, line: 276, type: !7)
!203 = !DILocalVariable(name: "kname", scope: !197, file: !1, line: 278, type: !7)
!204 = !DILocalVariable(name: "e_name", scope: !197, file: !1, line: 280, type: !7)
!205 = !DILocalVariable(name: "e_brief", scope: !197, file: !1, line: 283, type: !7)
!206 = !DILocalVariable(name: "e_desc", scope: !197, file: !1, line: 287, type: !7)
!207 = !DILocalVariable(name: "sig", scope: !197, file: !1, line: 291, type: !7)
!208 = !DILocalVariable(name: "e_sig", scope: !197, file: !1, line: 292, type: !7)
!209 = !DILocalVariable(name: "e_ret", scope: !197, file: !1, line: 296, type: !7)
!210 = !DILocalVariable(name: "e_dep", scope: !197, file: !1, line: 302, type: !7)
!211 = !DILocalVariable(name: "e_ex", scope: !197, file: !1, line: 308, type: !7)
!212 = !DILocation(line: 265, column: 5, scope: !197)
!213 = !DILocation(line: 265, scope: !197)
!214 = !DILocation(line: 266, column: 9, scope: !197)
!215 = !DILocation(line: 268, column: 13, scope: !197)
!216 = !DILocation(line: 269, column: 9, scope: !197)
!217 = !DILocation(line: 271, column: 5, scope: !197)
!218 = !DILocation(line: 271, scope: !197)
!219 = !DILocation(line: 272, column: 5, scope: !197)
!220 = !DILocation(line: 272, scope: !197)
!221 = !DILocation(line: 275, column: 5, scope: !197)
!222 = !DILocation(line: 276, column: 9, scope: !197)
!223 = !DILocation(line: 276, scope: !197)
!224 = !DILocation(line: 315, column: 9, scope: !197)
!225 = !DILocation(line: 316, column: 5, scope: !197)
!226 = !DILocation(line: 278, column: 13, scope: !197)
!227 = !DILocation(line: 278, scope: !197)
!228 = !DILocation(line: 279, column: 17, scope: !197)
!229 = !DILocation(line: 280, column: 13, scope: !197)
!230 = !DILocation(line: 280, scope: !197)
!231 = !DILocation(line: 281, column: 17, scope: !197)
!232 = !DILocation(line: 311, column: 17, scope: !197)
!233 = !DILocation(line: 313, column: 11, scope: !197)
!234 = !DILocation(line: 283, column: 17, scope: !197)
!235 = !DILocation(line: 283, scope: !197)
!236 = !DILocation(line: 284, column: 21, scope: !197)
!237 = !DILocation(line: 287, column: 17, scope: !197)
!238 = !DILocation(line: 287, scope: !197)
!239 = !DILocation(line: 288, column: 21, scope: !197)
!240 = !DILocation(line: 291, column: 17, scope: !197)
!241 = !DILocation(line: 291, scope: !197)
!242 = !DILocation(line: 292, column: 17, scope: !197)
!243 = !DILocation(line: 292, scope: !197)
!244 = !DILocation(line: 293, column: 21, scope: !197)
!245 = !DILocation(line: 296, column: 17, scope: !197)
!246 = !DILocation(line: 296, scope: !197)
!247 = !DILocation(line: 297, column: 21, scope: !197)
!248 = !DILocation(line: 300, column: 21, scope: !197)
!249 = !DILocation(line: 305, column: 21, scope: !197)
!250 = !DILocation(line: 302, column: 21, scope: !197)
!251 = !DILocation(line: 302, scope: !197)
!252 = !DILocation(line: 303, column: 25, scope: !197)
!253 = !DILocation(line: 308, column: 17, scope: !197)
!254 = !DILocation(line: 308, scope: !197)
!255 = !DILocation(line: 309, column: 21, scope: !197)
!256 = distinct !DISubprogram(name: "generate_index_page", linkageName: "generate_index_page", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 320, column: 9, scope: !256)
!258 = !DILocation(line: 322, column: 5, scope: !256)
!259 = distinct !DISubprogram(name: "gen_index_md", linkageName: "gen_index_md", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264}
!261 = !DILocalVariable(name: "out", scope: !259, file: !1, line: 325, type: !7)
!262 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 331, type: !7)
!263 = !DILocalVariable(name: "m", scope: !259, file: !1, line: 333, type: !7)
!264 = !DILocalVariable(name: "sym_count", scope: !259, file: !1, line: 334, type: !7)
!265 = !DILocation(line: 325, column: 5, scope: !259)
!266 = !DILocation(line: 325, scope: !259)
!267 = !DILocation(line: 326, column: 9, scope: !259)
!268 = !DILocation(line: 328, column: 13, scope: !259)
!269 = !DILocation(line: 329, column: 9, scope: !259)
!270 = !DILocation(line: 331, column: 5, scope: !259)
!271 = !DILocation(line: 331, scope: !259)
!272 = !DILocation(line: 332, column: 5, scope: !259)
!273 = !DILocation(line: 333, column: 9, scope: !259)
!274 = !DILocation(line: 333, scope: !259)
!275 = !DILocation(line: 334, column: 9, scope: !259)
!276 = !DILocation(line: 334, scope: !259)
!277 = !DILocation(line: 335, column: 13, scope: !259)
!278 = !DILocation(line: 336, column: 11, scope: !259)
!279 = !DILocation(line: 338, column: 9, scope: !259)
!280 = !DILocation(line: 339, column: 5, scope: !259)
!281 = distinct !DISubprogram(name: "gen_index_html", linkageName: "gen_index_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285, !286, !287, !288, !289}
!283 = !DILocalVariable(name: "e_proj", scope: !281, file: !1, line: 342, type: !7)
!284 = !DILocalVariable(name: "e_ver", scope: !281, file: !1, line: 343, type: !7)
!285 = !DILocalVariable(name: "out", scope: !281, file: !1, line: 344, type: !7)
!286 = !DILocalVariable(name: "i", scope: !281, file: !1, line: 347, type: !7)
!287 = !DILocalVariable(name: "m", scope: !281, file: !1, line: 349, type: !7)
!288 = !DILocalVariable(name: "e_mname", scope: !281, file: !1, line: 350, type: !7)
!289 = !DILocalVariable(name: "sym_count", scope: !281, file: !1, line: 351, type: !7)
!290 = !DILocation(line: 342, column: 5, scope: !281)
!291 = !DILocation(line: 342, scope: !281)
!292 = !DILocation(line: 343, column: 5, scope: !281)
!293 = !DILocation(line: 343, scope: !281)
!294 = !DILocation(line: 344, column: 5, scope: !281)
!295 = !DILocation(line: 344, scope: !281)
!296 = !DILocation(line: 345, column: 9, scope: !281)
!297 = !DILocation(line: 346, column: 9, scope: !281)
!298 = !DILocation(line: 347, column: 5, scope: !281)
!299 = !DILocation(line: 347, scope: !281)
!300 = !DILocation(line: 348, column: 5, scope: !281)
!301 = !DILocation(line: 349, column: 9, scope: !281)
!302 = !DILocation(line: 349, scope: !281)
!303 = !DILocation(line: 350, column: 9, scope: !281)
!304 = !DILocation(line: 350, scope: !281)
!305 = !DILocation(line: 351, column: 9, scope: !281)
!306 = !DILocation(line: 351, scope: !281)
!307 = !DILocation(line: 352, column: 13, scope: !281)
!308 = !DILocation(line: 353, column: 11, scope: !281)
!309 = !DILocation(line: 355, column: 9, scope: !281)
!310 = !DILocation(line: 356, column: 9, scope: !281)
!311 = !DILocation(line: 357, column: 5, scope: !281)
!312 = distinct !DISubprogram(name: "validate_doc_config", linkageName: "validate_doc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!313 = !DILocation(line: 361, column: 9, scope: !312)
!314 = !DILocation(line: 364, column: 9, scope: !312)
!315 = !DILocation(line: 367, column: 9, scope: !312)
!316 = !DILocation(line: 369, column: 5, scope: !312)
!317 = distinct !DISubprogram(name: "count_by_doc", linkageName: "count_by_doc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !318)
!318 = !{!319, !320, !321, !322, !323}
!319 = !DILocalVariable(name: "count", scope: !317, file: !1, line: 372, type: !7)
!320 = !DILocalVariable(name: "i", scope: !317, file: !1, line: 373, type: !7)
!321 = !DILocalVariable(name: "j", scope: !317, file: !1, line: 375, type: !7)
!322 = !DILocalVariable(name: "sym", scope: !317, file: !1, line: 377, type: !7)
!323 = !DILocalVariable(name: "has", scope: !317, file: !1, line: 378, type: !7)
!324 = !DILocation(line: 372, column: 5, scope: !317)
!325 = !DILocation(line: 372, scope: !317)
!326 = !DILocation(line: 373, column: 5, scope: !317)
!327 = !DILocation(line: 373, scope: !317)
!328 = !DILocation(line: 374, column: 5, scope: !317)
!329 = !DILocation(line: 375, column: 9, scope: !317)
!330 = !DILocation(line: 375, scope: !317)
!331 = !DILocation(line: 376, column: 9, scope: !317)
!332 = !DILocation(line: 384, column: 5, scope: !317)
!333 = !DILocation(line: 377, column: 13, scope: !317)
!334 = !DILocation(line: 377, scope: !317)
!335 = !DILocation(line: 378, column: 13, scope: !317)
!336 = !DILocation(line: 382, column: 11, scope: !317)
!337 = !DILocation(line: 378, scope: !317)
!338 = !DILocation(line: 379, column: 40, scope: !317)
!339 = !DILocation(line: 380, column: 15, scope: !317)
!340 = distinct !DISubprogram(name: "count_documented", linkageName: "count_documented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!341 = !DILocation(line: 386, column: 49, scope: !340)
!342 = distinct !DISubprogram(name: "count_undocumented", linkageName: "count_undocumented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 387, column: 51, scope: !342)
!344 = distinct !DISubprogram(name: "make_sym", linkageName: "make_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !345)
!345 = !{!346}
!346 = !DILocalVariable(name: "ann", scope: !344, file: !1, line: 389, type: !7)
!347 = !DILocation(line: 389, column: 5, scope: !344)
!348 = !DILocation(line: 389, scope: !344)
!349 = !DILocation(line: 390, column: 15, scope: !344)
!350 = !DILocation(line: 391, column: 5, scope: !344)
!351 = distinct !DISubprogram(name: "make_module", linkageName: "make_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!352 = !DILocation(line: 401, column: 5, scope: !351)

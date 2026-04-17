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
@.vstr.6 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"docs/\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Vela Project\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"0.1.0\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"brief:\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"brief:\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"description:\00" }>
@.vstr.23 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"description:\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"example:\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"example:\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"returns:\00" }>
@.vstr.27 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"returns:\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"throws:\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"throws:\00" }>
@.vstr.30 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deprecated:\00" }>
@.vstr.31 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deprecated:\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.33 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"deprecated_msg:\00" }>
@.vstr.34 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"deprecated_msg:\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"since:\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"since:\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"///\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"function\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"()\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"private\00" }>
@.vstr.53 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"# Module: \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.55 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"No documented symbols.\0A\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"## \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"sym.name}\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.60 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"sym.annotation.brief}\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.62 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"sym.annotation.description}\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.64 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"**Signature:** `\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"`\0A\0A\00" }>
@.vstr.66 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"**Type:** `\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"`\0A\0A\00" }>
@.vstr.68 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"**Returns:** \00" }>
@.vstr.69 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"sym.annotation.returns_desc}\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.71 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"**Throws:** \00" }>
@.vstr.72 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"sym.annotation.throws_desc}\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.74 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"> **Deprecated**\00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.76 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"sym.annotation.deprecated_msg}\00" }>
@.vstr.77 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.78 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"### Example\0A\0A```\0A\00" }>
@.vstr.79 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"sym.annotation.example}\00" }>
@.vstr.80 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"\0A```\0A\0A\00" }>
@.vstr.81 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"*Since: \00" }>
@.vstr.82 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"sym.annotation.since_version}\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"*\0A\0A\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"---\0A\0A\00" }>
@.vstr.85 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"<html><head><title>\00" }>
@.vstr.86 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"</title></head><body>\0A\00" }>
@.vstr.87 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<h1>Module: \00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h1>\0A\00" }>
@.vstr.89 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"<p>No documented symbols.</p>\0A</body></html>\00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.91 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"<div class=\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"symbol\00" }>
@.vstr.93 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">\0A\00" }>
@.vstr.94 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<h2>\00" }>
@.vstr.95 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h2>\0A\00" }>
@.vstr.97 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<p class=\00" }>
@.vstr.98 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"brief\00" }>
@.vstr.99 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.100 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"<p>\00" }>
@.vstr.102 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.103 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"<code>\00" }>
@.vstr.104 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"</code>\0A\00" }>
@.vstr.105 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"<p><strong>Returns:</strong> \00" }>
@.vstr.106 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.107 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<p class=\00" }>
@.vstr.108 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.109 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"><strong>Deprecated</strong>\00" }>
@.vstr.110 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.111 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.112 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"<pre>\00" }>
@.vstr.113 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"</pre>\0A\00" }>
@.vstr.114 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"</div>\0A\00" }>
@.vstr.115 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"</body></html>\00" }>
@.vstr.116 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"# \00" }>
@.vstr.117 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.118 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.119 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"## Modules\0A\0A\00" }>
@.vstr.120 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"No modules documented.\0A\00" }>
@.vstr.121 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"- **\00" }>
@.vstr.122 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"m.name}\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"** (\00" }>
@.vstr.124 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" symbols)\0A\00" }>
@.vstr.125 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\0ATotal symbols: \00" }>
@.vstr.126 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.127 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"<html><head><title>\00" }>
@.vstr.128 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"</title></head><body>\0A\00" }>
@.vstr.129 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<h1>\00" }>
@.vstr.130 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.131 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"</h1>\0A\00" }>
@.vstr.132 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"<h2>Modules</h2>\0A<ul>\0A\00" }>
@.vstr.133 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"<li>\00" }>
@.vstr.134 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.135 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" symbols)</li>\0A\00" }>
@.vstr.136 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"</ul>\0A<p>Total symbols: \00" }>
@.vstr.137 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"</p>\0A\00" }>
@.vstr.138 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"</body></html>\00" }>
@.vstr.139 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"error: output_dir must not be empty\00" }>
@.vstr.140 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"error: output_format must be 0 (html) or 1 (markdown)\00" }>
@.vstr.141 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"error: project_name must not be empty\00" }>
@.vstr.142 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.143 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define internal i1 @contains_substr(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 true, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !9
  %call4 = call i64 @len(i64 %v.i643), !dbg !9
  %needle5 = load ptr, ptr %needle, align 8, !dbg !9
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !9
  %call7 = call i64 @len(i64 %v.i646), !dbg !9
  %lt = icmp slt i64 %call4, %call7, !dbg !9
  %lt.i64 = zext i1 %lt to i64, !dbg !9
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !9
  br i1 %cond8, label %then9, label %else10, !dbg !9

then9:                                            ; preds = %merge
  ret i1 false, !dbg !10

else10:                                           ; preds = %merge
  br label %merge11, !dbg !10

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !11
  %call14 = call i64 @len(i64 %v.i6413), !dbg !11
  %needle15 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !11
  %call17 = call i64 @len(i64 %v.i6416), !dbg !11
  %sub = sub i64 %call14, %call17, !dbg !11
  %add = add i64 %sub, 1, !dbg !11
  %limit = alloca i64, align 8, !dbg !11
  store i64 %add, ptr %limit, align 8, !dbg !11
    #dbg_declare(ptr %limit, !6, !DIExpression(), !12)
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !8, !DIExpression(), !14)
  br label %while.cond, !dbg !15

while.cond:                                       ; preds = %merge36, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !15
  %lt19 = icmp slt i64 %i18, %add, !dbg !15
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !15
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !15
  br i1 %cond21, label %while.body, label %while.end, !dbg !15

while.body:                                       ; preds = %while.cond
  %haystack22 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6423 = ptrtoint ptr %haystack22 to i64, !dbg !15
  %i24 = load i64, ptr %i, align 8, !dbg !15
  %i25 = load i64, ptr %i, align 8, !dbg !15
  %needle26 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !15
  %call28 = call i64 @len(i64 %v.i6427), !dbg !15
  %add29 = add i64 %i25, %call28, !dbg !15
  %call30 = call ptr @slice(i64 %v.i6423, i64 %i24, i64 %add29), !dbg !15
  %r.nat = ptrtoint ptr %call30 to i64, !dbg !15
  %needle31 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6432 = ptrtoint ptr %needle31 to i64, !dbg !15
  %streq = call i64 @str_eq(i64 %r.nat, i64 %v.i6432), !dbg !15
  %cond33 = trunc i64 %streq to i1, !dbg !15
  br i1 %cond33, label %then34, label %else35, !dbg !15

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !16

then34:                                           ; preds = %while.body
  ret i1 true, !dbg !17

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !17

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 8, !dbg !18
  %add38 = add i64 %i37, 1, !dbg !18
  store i64 %add38, ptr %i, align 8, !dbg !18
  br label %while.cond, !dbg !18
}

declare i64 @len(ptr)

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal ptr @trim_leading(ptr %0) !dbg !19 {
entry:
  %s = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %s, align 8, !dbg !16
  %i = alloca i64, align 8, !dbg !23
  store i64 0, ptr %i, align 8, !dbg !23
    #dbg_declare(ptr %i, !21, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !25
  %s2 = load ptr, ptr %s, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !25
  %call = call i64 @len(i64 %v.i64), !dbg !25
  %lt = icmp slt i64 %i1, %call, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !26
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !26
  %i5 = load i64, ptr %i, align 8, !dbg !26
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !26
  %b = alloca i64, align 8, !dbg !26
  store i64 %chr, ptr %b, align 8, !dbg !26
    #dbg_declare(ptr %b, !22, !DIExpression(), !27)
  %ne = icmp ne i64 %chr, 32, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %and.l = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !26

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !28

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !26
  %ne.i647 = zext i1 %ne6 to i64, !dbg !26
  %and.r = trunc i64 %ne.i647 to i1, !dbg !26
  br label %and.merge, !dbg !26

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !26
  %cond8 = trunc i64 %and to i1, !dbg !26
  br i1 %cond8, label %then, label %else, !dbg !26

then:                                             ; preds = %and.merge
  %s9 = load ptr, ptr %s, align 8, !dbg !29
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !29
  %i11 = load i64, ptr %i, align 8, !dbg !29
  %s12 = load ptr, ptr %s, align 8, !dbg !29
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !29
  %call14 = call i64 @len(i64 %v.i6413), !dbg !29
  %call15 = call ptr @slice(i64 %v.i6410, i64 %i11, i64 %call14), !dbg !29
  %r.nat = ptrtoint ptr %call15 to i64, !dbg !29
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

else:                                             ; preds = %and.merge
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %i16 = load i64, ptr %i, align 8, !dbg !30
  %add = add i64 %i16, 1, !dbg !30
  store i64 %add, ptr %i, align 8, !dbg !30
  br label %while.cond, !dbg !30
}

declare i64 @byte_at(ptr, i64)

define internal ptr @escape_html(ptr %0) !dbg !31 {
entry:
  %s = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %s, align 8, !dbg !28
  %out = alloca ptr, align 8, !dbg !36
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !36
    #dbg_declare(ptr %out, !33, !DIExpression(), !37)
  %i = alloca i64, align 8, !dbg !38
  store i64 0, ptr %i, align 8, !dbg !38
    #dbg_declare(ptr %i, !34, !DIExpression(), !39)
  br label %while.cond, !dbg !40

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !40
  %s2 = load ptr, ptr %s, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !40
  %call = call i64 @len(i64 %v.i64), !dbg !40
  %lt = icmp slt i64 %i1, %call, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !41
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !41
  %i5 = load i64, ptr %i, align 8, !dbg !41
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !41
  %b = alloca i64, align 8, !dbg !41
  store i64 %chr, ptr %b, align 8, !dbg !41
    #dbg_declare(ptr %b, !35, !DIExpression(), !42)
  %eq = icmp eq i64 %chr, 38, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond6, label %then, label %else, !dbg !41

while.end:                                        ; preds = %while.cond
  %out42 = load ptr, ptr %out, align 8, !dbg !43
  %v.i6443 = ptrtoint ptr %out42 to i64, !dbg !43
  %ret.ptr = inttoptr i64 %v.i6443 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !44
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  store i64 %concat.i64, ptr %out, align 8, !dbg !44
  br label %merge, !dbg !44

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 60, !dbg !44
  %eq.i649 = zext i1 %eq8 to i64, !dbg !44
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !44
  br i1 %cond10, label %then11, label %else12, !dbg !44

merge:                                            ; preds = %merge13, %then
  %ifval40 = phi i64 [ %concat.i64, %then ], [ %ifval39, %merge13 ], !dbg !45
  %i41 = load i64, ptr %i, align 8, !dbg !46
  %add = add i64 %i41, 1, !dbg !46
  store i64 %add, ptr %i, align 8, !dbg !46
  br label %while.cond, !dbg !46

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !47
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !47
  store i64 %concat.i6416, ptr %out, align 8, !dbg !47
  br label %merge13, !dbg !47

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 62, !dbg !47
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !47
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !47
  br i1 %cond19, label %then20, label %else21, !dbg !47

merge13:                                          ; preds = %merge22, %then11
  %ifval39 = phi i64 [ %concat.i6416, %then11 ], [ %ifval38, %merge22 ], !dbg !45
  br label %merge, !dbg !45

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !48
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !48
  store i64 %concat.i6425, ptr %out, align 8, !dbg !48
  br label %merge22, !dbg !48

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 34, !dbg !48
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !48
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !48
  br i1 %cond28, label %then29, label %else30, !dbg !48

merge22:                                          ; preds = %merge31, %then20
  %ifval38 = phi i64 [ %concat.i6425, %then20 ], [ %ifval, %merge31 ], !dbg !45
  br label %merge13, !dbg !45

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !49
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !49
  store i64 %concat.i6434, ptr %out, align 8, !dbg !49
  br label %merge31, !dbg !49

else30:                                           ; preds = %else21
  %out35 = load ptr, ptr %out, align 8, !dbg !45
  %concat36 = call ptr @__vela_string_concat(ptr %out35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !45
  store i64 %concat.i6437, ptr %out, align 8, !dbg !45
  br label %merge31, !dbg !45

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %concat.i6434, %then29 ], [ %concat.i6437, %else30 ], !dbg !45
  br label %merge22, !dbg !45
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @extract_value_at(ptr %0, i64 %1) !dbg !50 {
entry:
  %raw = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %raw, align 8, !dbg !43
  %offset = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %offset, align 8, !dbg !43
  %s = alloca i64, align 8, !dbg !54
  %offset1 = load i64, ptr %offset, align 8, !dbg !54
  store i64 %offset1, ptr %s, align 8, !dbg !54
    #dbg_declare(ptr %s, !52, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge, %entry
  %s2 = load i64, ptr %s, align 8, !dbg !56
  %raw3 = load ptr, ptr %raw, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %raw3 to i64, !dbg !56
  %call = call i64 @len(i64 %v.i64), !dbg !56
  %lt = icmp slt i64 %s2, %call, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %raw4 = load ptr, ptr %raw, align 8, !dbg !56
  %v.i645 = ptrtoint ptr %raw4 to i64, !dbg !56
  %s6 = load i64, ptr %s, align 8, !dbg !56
  %chr = call i64 @byte_at(i64 %v.i645, i64 %s6), !dbg !56
  %ne = icmp ne i64 %chr, 32, !dbg !56
  %ne.i64 = zext i1 %ne to i64, !dbg !56
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !56
  br i1 %cond7, label %then, label %else, !dbg !56

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !57

then:                                             ; preds = %while.body
  %e = alloca i64, align 8, !dbg !58
  %s8 = load i64, ptr %s, align 8, !dbg !58
  store i64 %s8, ptr %e, align 8, !dbg !58
    #dbg_declare(ptr %e, !53, !DIExpression(), !59)
  br label %while.cond9, !dbg !60

else:                                             ; preds = %while.body
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %s42 = load i64, ptr %s, align 8, !dbg !62
  %add43 = add i64 %s42, 1, !dbg !62
  store i64 %add43, ptr %s, align 8, !dbg !62
  br label %while.cond, !dbg !62

while.cond9:                                      ; preds = %merge26, %then
  %e12 = load i64, ptr %e, align 8, !dbg !60
  %raw13 = load ptr, ptr %raw, align 8, !dbg !60
  %v.i6414 = ptrtoint ptr %raw13 to i64, !dbg !60
  %call15 = call i64 @len(i64 %v.i6414), !dbg !60
  %lt16 = icmp slt i64 %e12, %call15, !dbg !60
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !60
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !60
  br i1 %cond18, label %while.body10, label %while.end11, !dbg !60

while.body10:                                     ; preds = %while.cond9
  %raw19 = load ptr, ptr %raw, align 8, !dbg !60
  %v.i6420 = ptrtoint ptr %raw19 to i64, !dbg !60
  %e21 = load i64, ptr %e, align 8, !dbg !60
  %chr22 = call i64 @byte_at(i64 %v.i6420, i64 %e21), !dbg !60
  %eq = icmp eq i64 %chr22, 44, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond23, label %then24, label %else25, !dbg !60

while.end11:                                      ; preds = %while.cond9
  %raw33 = load ptr, ptr %raw, align 8, !dbg !61
  %v.i6434 = ptrtoint ptr %raw33 to i64, !dbg !61
  %s35 = load i64, ptr %s, align 8, !dbg !61
  %raw36 = load ptr, ptr %raw, align 8, !dbg !61
  %v.i6437 = ptrtoint ptr %raw36 to i64, !dbg !61
  %call38 = call i64 @len(i64 %v.i6437), !dbg !61
  %call39 = call ptr @slice(i64 %v.i6434, i64 %s35, i64 %call38), !dbg !61
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !61
  %ret.ptr41 = inttoptr i64 %r.nat40 to ptr, !dbg !61
  ret ptr %ret.ptr41, !dbg !61

then24:                                           ; preds = %while.body10
  %raw27 = load ptr, ptr %raw, align 8, !dbg !63
  %v.i6428 = ptrtoint ptr %raw27 to i64, !dbg !63
  %s29 = load i64, ptr %s, align 8, !dbg !63
  %e30 = load i64, ptr %e, align 8, !dbg !63
  %call31 = call ptr @slice(i64 %v.i6428, i64 %s29, i64 %e30), !dbg !63
  %r.nat = ptrtoint ptr %call31 to i64, !dbg !63
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63

else25:                                           ; preds = %while.body10
  br label %merge26, !dbg !63

merge26:                                          ; preds = %else25
  %e32 = load i64, ptr %e, align 8, !dbg !64
  %add = add i64 %e32, 1, !dbg !64
  store i64 %add, ptr %e, align 8, !dbg !64
  br label %while.cond9, !dbg !64
}

define internal ptr @find_field(ptr %0, ptr %1) !dbg !65 {
entry:
  %raw = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %raw, align 8, !dbg !57
  %key = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %key, align 8, !dbg !57
  %raw1 = load ptr, ptr %raw, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %raw1 to i64, !dbg !57
  %call = call i64 @len(i64 %v.i64), !dbg !57
  %key2 = load ptr, ptr %key, align 8, !dbg !57
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !57
  %call4 = call i64 @len(i64 %v.i643), !dbg !57
  %lt = icmp slt i64 %call, %call4, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %raw5 = load ptr, ptr %raw, align 8, !dbg !70
  %v.i646 = ptrtoint ptr %raw5 to i64, !dbg !70
  %call7 = call i64 @len(i64 %v.i646), !dbg !70
  %key8 = load ptr, ptr %key, align 8, !dbg !70
  %v.i649 = ptrtoint ptr %key8 to i64, !dbg !70
  %call10 = call i64 @len(i64 %v.i649), !dbg !70
  %sub = sub i64 %call7, %call10, !dbg !70
  %add = add i64 %sub, 1, !dbg !70
  %limit = alloca i64, align 8, !dbg !70
  store i64 %add, ptr %limit, align 8, !dbg !70
    #dbg_declare(ptr %limit, !67, !DIExpression(), !71)
  %pos = alloca i64, align 8, !dbg !72
  store i64 0, ptr %pos, align 8, !dbg !72
    #dbg_declare(ptr %pos, !68, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %merge29, %merge
  %pos11 = load i64, ptr %pos, align 8, !dbg !74
  %lt12 = icmp slt i64 %pos11, %add, !dbg !74
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !74
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !74
  br i1 %cond14, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %raw15 = load ptr, ptr %raw, align 8, !dbg !74
  %v.i6416 = ptrtoint ptr %raw15 to i64, !dbg !74
  %pos17 = load i64, ptr %pos, align 8, !dbg !74
  %pos18 = load i64, ptr %pos, align 8, !dbg !74
  %key19 = load ptr, ptr %key, align 8, !dbg !74
  %v.i6420 = ptrtoint ptr %key19 to i64, !dbg !74
  %call21 = call i64 @len(i64 %v.i6420), !dbg !74
  %add22 = add i64 %pos18, %call21, !dbg !74
  %call23 = call ptr @slice(i64 %v.i6416, i64 %pos17, i64 %add22), !dbg !74
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !74
  %key24 = load ptr, ptr %key, align 8, !dbg !74
  %v.i6425 = ptrtoint ptr %key24 to i64, !dbg !74
  %streq = call i64 @str_eq(i64 %r.nat, i64 %v.i6425), !dbg !74
  %cond26 = trunc i64 %streq to i1, !dbg !74
  br i1 %cond26, label %then27, label %else28, !dbg !74

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !75

then27:                                           ; preds = %while.body
  %raw30 = load ptr, ptr %raw, align 8, !dbg !76
  %v.i6431 = ptrtoint ptr %raw30 to i64, !dbg !76
  %pos32 = load i64, ptr %pos, align 8, !dbg !76
  %key33 = load ptr, ptr %key, align 8, !dbg !76
  %v.i6434 = ptrtoint ptr %key33 to i64, !dbg !76
  %call35 = call i64 @len(i64 %v.i6434), !dbg !76
  %add36 = add i64 %pos32, %call35, !dbg !76
  %a.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !76
  %call37 = call ptr @extract_value_at(ptr %a.ptr, i64 %add36), !dbg !76
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !76
  %ret.ptr = inttoptr i64 %r.nat38 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !76

merge29:                                          ; preds = %else28
  %pos39 = load i64, ptr %pos, align 8, !dbg !77
  %add40 = add i64 %pos39, 1, !dbg !77
  store i64 %add40, ptr %pos, align 8, !dbg !77
  br label %while.cond, !dbg !77
}

define i64 @DocAnnotation.__field_get_brief(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %brief = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %brief, !dbg !75
}

define i64 @DocAnnotation.__field_set_brief(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %description = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %description, !dbg !75
}

define i64 @DocAnnotation.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_example(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %example = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %example, !dbg !75
}

define i64 @DocAnnotation.__field_set_example(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_returns_desc(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %returns_desc = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %returns_desc, !dbg !75
}

define i64 @DocAnnotation.__field_set_returns_desc(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_throws_desc(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %throws_desc = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %throws_desc, !dbg !75
}

define i64 @DocAnnotation.__field_set_throws_desc(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_deprecated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %deprecated = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %deprecated, !dbg !75
}

define i64 @DocAnnotation.__field_set_deprecated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_deprecated_msg(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  %deprecated_msg = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %deprecated_msg, !dbg !75
}

define i64 @DocAnnotation.__field_set_deprecated_msg(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocAnnotation.__field_get_since_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !75
  %since_version = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %since_version, !dbg !75
}

define i64 @DocAnnotation.__field_set_since_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %name, !dbg !75
}

define i64 @DocSymbol.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %kind = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %kind, !dbg !75
}

define i64 @DocSymbol.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_module_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %module_path = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %module_path, !dbg !75
}

define i64 @DocSymbol.__field_set_module_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_visibility(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %visibility = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %visibility, !dbg !75
}

define i64 @DocSymbol.__field_set_visibility(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_annotation(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %annotation = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %annotation, !dbg !75
}

define i64 @DocSymbol.__field_set_annotation(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocSymbol.__field_get_line_number(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %line_number = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %line_number, !dbg !75
}

define i64 @DocSymbol.__field_set_line_number(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocModule.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %name, !dbg !75
}

define i64 @DocModule.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocModule.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %path = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %path, !dbg !75
}

define i64 @DocModule.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocModule.__field_get_symbols(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %symbols = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %symbols, !dbg !75
}

define i64 @DocModule.__field_set_symbols(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocModule.__field_get_submodules(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %submodules = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %submodules, !dbg !75
}

define i64 @DocModule.__field_set_submodules(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocIndex.__field_get_modules(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %modules = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %modules, !dbg !75
}

define i64 @DocIndex.__field_set_modules(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocIndex.__field_get_total_symbols(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %total_symbols = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %total_symbols, !dbg !75
}

define i64 @DocIndex.__field_set_total_symbols(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_output_format(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %output_format, !dbg !75
}

define i64 @DocConfig.__field_set_output_format(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_output_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %output_dir = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %output_dir, !dbg !75
}

define i64 @DocConfig.__field_set_output_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_include_private(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %include_private = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %include_private, !dbg !75
}

define i64 @DocConfig.__field_set_include_private(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_include_examples(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %include_examples = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %include_examples, !dbg !75
}

define i64 @DocConfig.__field_set_include_examples(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_project_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %project_name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %project_name, !dbg !75
}

define i64 @DocConfig.__field_set_project_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @DocConfig.__field_get_project_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %project_version = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %project_version, !dbg !75
}

define i64 @DocConfig.__field_set_project_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define ptr @create_doc_config() !dbg !78 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 0, ptr %field, align 8, !dbg !79
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !79
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 0, ptr %field2, align 8, !dbg !79
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 1, ptr %field3, align 8, !dbg !79
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !79
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79
}

declare noalias ptr @malloc(i32)

define ptr @create_doc_index() !dbg !80 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %call = call i64 @List.new(), !dbg !81
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %call, ptr %field, align 8, !dbg !81
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 0, ptr %field1, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

declare i64 @List.new()

define ptr @create_doc_annotation() !dbg !82 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !83
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !83
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !83
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !83
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !83
  store i64 0, ptr %field5, align 8, !dbg !83
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !83
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !83
  ret ptr %ret.ptr, !dbg !83
}

define ptr @parse_doc_annotation(ptr %0) !dbg !84 {
entry:
  %raw = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %raw, align 8, !dbg !83
  %ann = alloca ptr, align 8, !dbg !88
  %call = call ptr @create_doc_annotation(), !dbg !88
  %r.nat = ptrtoint ptr %call to i64, !dbg !88
  store i64 %r.nat, ptr %ann, align 8, !dbg !88
    #dbg_declare(ptr %ann, !86, !DIExpression(), !89)
  %raw1 = load ptr, ptr %raw, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %raw1 to i64, !dbg !88
  %call2 = call i64 @len(i64 %v.i64), !dbg !88
  %eq = icmp eq i64 %call2, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %ann3 = load ptr, ptr %ann, align 8, !dbg !90
  %v.i644 = ptrtoint ptr %ann3 to i64, !dbg !90
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %raw5 = load ptr, ptr %raw, align 8, !dbg !90
  %v.i646 = ptrtoint ptr %raw5 to i64, !dbg !90
  %a.ptr = inttoptr i64 %v.i646 to ptr, !dbg !90
  %call7 = call i1 @contains_substr(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %p.nat = zext i1 %call7 to i64, !dbg !90
  %cond8 = trunc i64 %p.nat to i1, !dbg !90
  br i1 %cond8, label %then9, label %else10, !dbg !90

then9:                                            ; preds = %merge
  %raw12 = load ptr, ptr %raw, align 8, !dbg !91
  %v.i6413 = ptrtoint ptr %raw12 to i64, !dbg !91
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !91
  %call15 = call ptr @find_field(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !91
  %ann17 = load ptr, ptr %ann, align 8, !dbg !91
  %v.i6418 = ptrtoint ptr %ann17 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i6418 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  store i64 %r.nat16, ptr %field, align 8, !dbg !91
  br label %merge11, !dbg !91

else10:                                           ; preds = %merge
  br label %merge11, !dbg !91

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %r.nat16, %then9 ], [ 0, %else10 ], !dbg !91
  %raw19 = load ptr, ptr %raw, align 8, !dbg !91
  %v.i6420 = ptrtoint ptr %raw19 to i64, !dbg !91
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !91
  %call22 = call i1 @contains_substr(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat23 = zext i1 %call22 to i64, !dbg !91
  %cond24 = trunc i64 %p.nat23 to i1, !dbg !91
  br i1 %cond24, label %then25, label %else26, !dbg !91

then25:                                           ; preds = %merge11
  %raw28 = load ptr, ptr %raw, align 8, !dbg !92
  %v.i6429 = ptrtoint ptr %raw28 to i64, !dbg !92
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !92
  %call31 = call ptr @find_field(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !92
  %ann33 = load ptr, ptr %ann, align 8, !dbg !92
  %v.i6434 = ptrtoint ptr %ann33 to i64, !dbg !92
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !92
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !92
  store i64 %r.nat32, ptr %field36, align 8, !dbg !92
  br label %merge27, !dbg !92

else26:                                           ; preds = %merge11
  br label %merge27, !dbg !92

merge27:                                          ; preds = %else26, %then25
  %ifval37 = phi i64 [ %r.nat32, %then25 ], [ 0, %else26 ], !dbg !92
  %raw38 = load ptr, ptr %raw, align 8, !dbg !92
  %v.i6439 = ptrtoint ptr %raw38 to i64, !dbg !92
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !92
  %call41 = call i1 @contains_substr(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %p.nat42 = zext i1 %call41 to i64, !dbg !92
  %cond43 = trunc i64 %p.nat42 to i1, !dbg !92
  br i1 %cond43, label %then44, label %else45, !dbg !92

then44:                                           ; preds = %merge27
  %raw47 = load ptr, ptr %raw, align 8, !dbg !93
  %v.i6448 = ptrtoint ptr %raw47 to i64, !dbg !93
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !93
  %call50 = call ptr @find_field(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !93
  %ann52 = load ptr, ptr %ann, align 8, !dbg !93
  %v.i6453 = ptrtoint ptr %ann52 to i64, !dbg !93
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !93
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !93
  store i64 %r.nat51, ptr %field55, align 8, !dbg !93
  br label %merge46, !dbg !93

else45:                                           ; preds = %merge27
  br label %merge46, !dbg !93

merge46:                                          ; preds = %else45, %then44
  %ifval56 = phi i64 [ %r.nat51, %then44 ], [ 0, %else45 ], !dbg !93
  %raw57 = load ptr, ptr %raw, align 8, !dbg !93
  %v.i6458 = ptrtoint ptr %raw57 to i64, !dbg !93
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !93
  %call60 = call i1 @contains_substr(ptr %a.ptr59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %p.nat61 = zext i1 %call60 to i64, !dbg !93
  %cond62 = trunc i64 %p.nat61 to i1, !dbg !93
  br i1 %cond62, label %then63, label %else64, !dbg !93

then63:                                           ; preds = %merge46
  %raw66 = load ptr, ptr %raw, align 8, !dbg !94
  %v.i6467 = ptrtoint ptr %raw66 to i64, !dbg !94
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !94
  %call69 = call ptr @find_field(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !94
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !94
  %ann71 = load ptr, ptr %ann, align 8, !dbg !94
  %v.i6472 = ptrtoint ptr %ann71 to i64, !dbg !94
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !94
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 3, !dbg !94
  store i64 %r.nat70, ptr %field74, align 8, !dbg !94
  br label %merge65, !dbg !94

else64:                                           ; preds = %merge46
  br label %merge65, !dbg !94

merge65:                                          ; preds = %else64, %then63
  %ifval75 = phi i64 [ %r.nat70, %then63 ], [ 0, %else64 ], !dbg !94
  %raw76 = load ptr, ptr %raw, align 8, !dbg !94
  %v.i6477 = ptrtoint ptr %raw76 to i64, !dbg !94
  %a.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !94
  %call79 = call i1 @contains_substr(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !94
  %p.nat80 = zext i1 %call79 to i64, !dbg !94
  %cond81 = trunc i64 %p.nat80 to i1, !dbg !94
  br i1 %cond81, label %then82, label %else83, !dbg !94

then82:                                           ; preds = %merge65
  %raw85 = load ptr, ptr %raw, align 8, !dbg !95
  %v.i6486 = ptrtoint ptr %raw85 to i64, !dbg !95
  %a.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !95
  %call88 = call ptr @find_field(ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !95
  %ann90 = load ptr, ptr %ann, align 8, !dbg !95
  %v.i6491 = ptrtoint ptr %ann90 to i64, !dbg !95
  %s.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !95
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 4, !dbg !95
  store i64 %r.nat89, ptr %field93, align 8, !dbg !95
  br label %merge84, !dbg !95

else83:                                           ; preds = %merge65
  br label %merge84, !dbg !95

merge84:                                          ; preds = %else83, %then82
  %ifval94 = phi i64 [ %r.nat89, %then82 ], [ 0, %else83 ], !dbg !95
  %raw95 = load ptr, ptr %raw, align 8, !dbg !95
  %v.i6496 = ptrtoint ptr %raw95 to i64, !dbg !95
  %a.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !95
  %call98 = call i1 @contains_substr(ptr %a.ptr97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %p.nat99 = zext i1 %call98 to i64, !dbg !95
  %cond100 = trunc i64 %p.nat99 to i1, !dbg !95
  br i1 %cond100, label %then101, label %else102, !dbg !95

then101:                                          ; preds = %merge84
  %raw104 = load ptr, ptr %raw, align 8, !dbg !96
  %v.i64105 = ptrtoint ptr %raw104 to i64, !dbg !96
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !96
  %call107 = call ptr @find_field(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %r.nat108 = ptrtoint ptr %call107 to i64, !dbg !96
  %val = alloca i64, align 8, !dbg !96
  store i64 %r.nat108, ptr %val, align 8, !dbg !96
    #dbg_declare(ptr %val, !87, !DIExpression(), !97)
  %streq = call i64 @str_eq(i64 %r.nat108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !96
  %cond109 = trunc i64 %streq to i1, !dbg !96
  br i1 %cond109, label %then110, label %else111, !dbg !96

else102:                                          ; preds = %merge84
  br label %merge103, !dbg !98

merge103:                                         ; preds = %else102, %merge112
  %ifval118 = phi i64 [ %ifval117, %merge112 ], [ 0, %else102 ], !dbg !98
  %raw119 = load ptr, ptr %raw, align 8, !dbg !98
  %v.i64120 = ptrtoint ptr %raw119 to i64, !dbg !98
  %a.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !98
  %call122 = call i1 @contains_substr(ptr %a.ptr121, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %p.nat123 = zext i1 %call122 to i64, !dbg !98
  %cond124 = trunc i64 %p.nat123 to i1, !dbg !98
  br i1 %cond124, label %then125, label %else126, !dbg !98

then110:                                          ; preds = %then101
  %ann113 = load ptr, ptr %ann, align 8, !dbg !98
  %v.i64114 = ptrtoint ptr %ann113 to i64, !dbg !98
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !98
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 5, !dbg !98
  store i64 1, ptr %field116, align 8, !dbg !98
  br label %merge112, !dbg !98

else111:                                          ; preds = %then101
  br label %merge112, !dbg !98

merge112:                                         ; preds = %else111, %then110
  %ifval117 = phi i64 [ 1, %then110 ], [ 0, %else111 ], !dbg !98
  br label %merge103, !dbg !98

then125:                                          ; preds = %merge103
  %raw128 = load ptr, ptr %raw, align 8, !dbg !99
  %v.i64129 = ptrtoint ptr %raw128 to i64, !dbg !99
  %a.ptr130 = inttoptr i64 %v.i64129 to ptr, !dbg !99
  %call131 = call ptr @find_field(ptr %a.ptr130, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %r.nat132 = ptrtoint ptr %call131 to i64, !dbg !99
  %ann133 = load ptr, ptr %ann, align 8, !dbg !99
  %v.i64134 = ptrtoint ptr %ann133 to i64, !dbg !99
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !99
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 6, !dbg !99
  store i64 %r.nat132, ptr %field136, align 8, !dbg !99
  br label %merge127, !dbg !99

else126:                                          ; preds = %merge103
  br label %merge127, !dbg !99

merge127:                                         ; preds = %else126, %then125
  %ifval137 = phi i64 [ %r.nat132, %then125 ], [ 0, %else126 ], !dbg !99
  %raw138 = load ptr, ptr %raw, align 8, !dbg !99
  %v.i64139 = ptrtoint ptr %raw138 to i64, !dbg !99
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !99
  %call141 = call i1 @contains_substr(ptr %a.ptr140, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %p.nat142 = zext i1 %call141 to i64, !dbg !99
  %cond143 = trunc i64 %p.nat142 to i1, !dbg !99
  br i1 %cond143, label %then144, label %else145, !dbg !99

then144:                                          ; preds = %merge127
  %raw147 = load ptr, ptr %raw, align 8, !dbg !100
  %v.i64148 = ptrtoint ptr %raw147 to i64, !dbg !100
  %a.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !100
  %call150 = call ptr @find_field(ptr %a.ptr149, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %r.nat151 = ptrtoint ptr %call150 to i64, !dbg !100
  %ann152 = load ptr, ptr %ann, align 8, !dbg !100
  %v.i64153 = ptrtoint ptr %ann152 to i64, !dbg !100
  %s.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !100
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 7, !dbg !100
  store i64 %r.nat151, ptr %field155, align 8, !dbg !100
  br label %merge146, !dbg !100

else145:                                          ; preds = %merge127
  br label %merge146, !dbg !100

merge146:                                         ; preds = %else145, %then144
  %ifval156 = phi i64 [ %r.nat151, %then144 ], [ 0, %else145 ], !dbg !100
  %ann157 = load ptr, ptr %ann, align 8, !dbg !101
  %v.i64158 = ptrtoint ptr %ann157 to i64, !dbg !101
  %ret.ptr159 = inttoptr i64 %v.i64158 to ptr, !dbg !101
  ret ptr %ret.ptr159, !dbg !101
}

define ptr @extract_doc_comment(ptr %0) !dbg !102 {
entry:
  %line = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %line, align 8, !dbg !101
  %line1 = load ptr, ptr %line, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !105
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %call = call ptr @trim_leading(ptr %a.ptr), !dbg !105
  %r.nat = ptrtoint ptr %call to i64, !dbg !105
  %trimmed = alloca i64, align 8, !dbg !105
  store i64 %r.nat, ptr %trimmed, align 8, !dbg !105
    #dbg_declare(ptr %trimmed, !104, !DIExpression(), !106)
  %call2 = call i64 @starts_with(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !105
  %not.cmp = icmp eq i64 %call2, 0, !dbg !105
  %not = zext i1 %not.cmp to i64, !dbg !105
  %cond = trunc i64 %not to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %call3 = call i64 @len(i64 %r.nat), !dbg !107
  %le = icmp sle i64 %call3, 3, !dbg !107
  %le.i64 = zext i1 %le to i64, !dbg !107
  %cond4 = trunc i64 %le.i64 to i1, !dbg !107
  br i1 %cond4, label %then5, label %else6, !dbg !107

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !108

else6:                                            ; preds = %merge
  br label %merge7, !dbg !108

merge7:                                           ; preds = %else6
  %chr = call i64 @byte_at(i64 %r.nat, i64 3), !dbg !108
  %eq = icmp eq i64 %chr, 32, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond8, label %then9, label %else10, !dbg !108

then9:                                            ; preds = %merge7
  %call12 = call i64 @len(i64 %r.nat), !dbg !109
  %call13 = call ptr @slice(i64 %r.nat, i64 4, i64 %call12), !dbg !109
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !109
  %ret.ptr = inttoptr i64 %r.nat14 to ptr, !dbg !109
  ret ptr %ret.ptr, !dbg !109

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !109

merge11:                                          ; preds = %else10
  %call15 = call i64 @len(i64 %r.nat), !dbg !110
  %call16 = call ptr @slice(i64 %r.nat, i64 3, i64 %call15), !dbg !110
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !110
  %ret.ptr18 = inttoptr i64 %r.nat17 to ptr, !dbg !110
  ret ptr %ret.ptr18, !dbg !110
}

declare i64 @starts_with(i64, i64)

define void @add_symbol(ptr %0, ptr %1, ptr %2) !dbg !111 {
entry:
  %index = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %index, align 8, !dbg !110
  %module_name = alloca ptr, align 8, !dbg !110
  store ptr %1, ptr %module_name, align 8, !dbg !110
  %symbol = alloca ptr, align 8, !dbg !110
  store ptr %2, ptr %symbol, align 8, !dbg !110
  %found = alloca i64, align 8, !dbg !118
  store i64 0, ptr %found, align 8, !dbg !118
    #dbg_declare(ptr %found, !113, !DIExpression(), !119)
  %new_modules = alloca i64, align 8, !dbg !120
  %call = call i64 @List.new(), !dbg !120
  store i64 %call, ptr %new_modules, align 8, !dbg !120
    #dbg_declare(ptr %new_modules, !114, !DIExpression(), !121)
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
    #dbg_declare(ptr %i, !115, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !124
  %index2 = load ptr, ptr %index, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %index2 to i64, !dbg !124
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !124
  %modules = load i64, ptr %field, align 8, !dbg !124
  %call3 = call i64 @List.len(i64 %modules), !dbg !124
  %lt = icmp slt i64 %i1, %call3, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %m = alloca i64, align 8, !dbg !125
  %index4 = load ptr, ptr %index, align 8, !dbg !125
  %v.i645 = ptrtoint ptr %index4 to i64, !dbg !125
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !125
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !125
  %modules8 = load i64, ptr %field7, align 8, !dbg !125
  %i9 = load i64, ptr %i, align 8, !dbg !125
  %idx = call i64 @List.__index(i64 %modules8, i64 %i9), !dbg !125
  store i64 %idx, ptr %m, align 8, !dbg !125
    #dbg_declare(ptr %m, !116, !DIExpression(), !126)
  %m10 = load i64, ptr %m, align 8, !dbg !125
  %f.ptr = inttoptr i64 %m10 to ptr, !dbg !125
  %fget = call i64 @DocModule.__field_get_name(ptr %f.ptr), !dbg !125
  %module_name11 = load ptr, ptr %module_name, align 8, !dbg !125
  %v.i6412 = ptrtoint ptr %module_name11 to i64, !dbg !125
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6412), !dbg !125
  %cond13 = trunc i64 %streq to i1, !dbg !125
  br i1 %cond13, label %then, label %else, !dbg !125

while.end:                                        ; preds = %while.cond
  %found24 = load i64, ptr %found, align 8, !dbg !127
  %not.cmp = icmp eq i64 %found24, 0, !dbg !127
  %not = zext i1 %not.cmp to i64, !dbg !127
  %cond25 = trunc i64 %not to i1, !dbg !127
  br i1 %cond25, label %then26, label %else27, !dbg !127

then:                                             ; preds = %while.body
  %m14 = load i64, ptr %m, align 8, !dbg !125
  %f.ptr15 = inttoptr i64 %m14 to ptr, !dbg !125
  %fget16 = call i64 @DocModule.__field_get_symbols(ptr %f.ptr15), !dbg !125
  %symbol17 = load ptr, ptr %symbol, align 8, !dbg !125
  %v.i6418 = ptrtoint ptr %symbol17 to i64, !dbg !125
  %call19 = call i64 @List.push(i64 %fget16, i64 %v.i6418), !dbg !125
  store i64 1, ptr %found, align 8, !dbg !128
  br label %merge, !dbg !128

else:                                             ; preds = %while.body
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !128
  %new_modules20 = load i64, ptr %new_modules, align 8, !dbg !128
  %m21 = load i64, ptr %m, align 8, !dbg !128
  %call22 = call i64 @List.push(i64 %new_modules20, i64 %m21), !dbg !128
  %i23 = load i64, ptr %i, align 8, !dbg !127
  %add = add i64 %i23, 1, !dbg !127
  store i64 %add, ptr %i, align 8, !dbg !127
  br label %while.cond, !dbg !127

then26:                                           ; preds = %while.end
  %m29 = alloca ptr, align 8, !dbg !129
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %module_name30 = load ptr, ptr %module_name, align 8, !dbg !129
  %v.i6431 = ptrtoint ptr %module_name30 to i64, !dbg !129
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 %v.i6431, ptr %field32, align 8, !dbg !129
  %module_name33 = load ptr, ptr %module_name, align 8, !dbg !129
  %v.i6434 = ptrtoint ptr %module_name33 to i64, !dbg !129
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !129
  store i64 %v.i6434, ptr %field35, align 8, !dbg !129
  %call36 = call i64 @List.new(), !dbg !129
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !129
  store i64 %call36, ptr %field37, align 8, !dbg !129
  %call38 = call i64 @List.new(), !dbg !129
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !129
  store i64 %call38, ptr %field39, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !129
  store i64 %struct.i64, ptr %m29, align 8, !dbg !129
    #dbg_declare(ptr %m29, !117, !DIExpression(), !130)
  %m40 = load ptr, ptr %m29, align 8, !dbg !129
  %v.i6441 = ptrtoint ptr %m40 to i64, !dbg !129
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !129
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !129
  %symbols = load i64, ptr %field43, align 8, !dbg !129
  %symbol44 = load ptr, ptr %symbol, align 8, !dbg !129
  %v.i6445 = ptrtoint ptr %symbol44 to i64, !dbg !129
  %call46 = call i64 @List.push(i64 %symbols, i64 %v.i6445), !dbg !129
  %new_modules47 = load i64, ptr %new_modules, align 8, !dbg !129
  %m48 = load ptr, ptr %m29, align 8, !dbg !129
  %v.i6449 = ptrtoint ptr %m48 to i64, !dbg !129
  %call50 = call i64 @List.push(i64 %new_modules47, i64 %v.i6449), !dbg !129
  br label %merge28, !dbg !129

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !129

merge28:                                          ; preds = %else27, %then26
  %ifval51 = phi i64 [ %call50, %then26 ], [ 0, %else27 ], !dbg !129
  %new_modules52 = load i64, ptr %new_modules, align 8, !dbg !131
  %index53 = load ptr, ptr %index, align 8, !dbg !131
  %v.i6454 = ptrtoint ptr %index53 to i64, !dbg !131
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !131
  %field56 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !131
  store i64 %new_modules52, ptr %field56, align 8, !dbg !131
  %index57 = load ptr, ptr %index, align 8, !dbg !132
  %v.i6458 = ptrtoint ptr %index57 to i64, !dbg !132
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !132
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !132
  %total_symbols = load i64, ptr %field60, align 8, !dbg !132
  %add61 = add i64 %total_symbols, 1, !dbg !132
  %index62 = load ptr, ptr %index, align 8, !dbg !132
  %v.i6463 = ptrtoint ptr %index62 to i64, !dbg !132
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !132
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !132
  store i64 %add61, ptr %field65, align 8, !dbg !132
  ret void, !dbg !132
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define ptr @symbol_kind_name(i64 %0) !dbg !133 {
entry:
  %kind = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %kind, align 8, !dbg !132
  %kind1 = load i64, ptr %kind, align 8, !dbg !132
  %eq = icmp eq i64 %kind1, 0, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %kind2 = load i64, ptr %kind, align 8, !dbg !134
  %eq3 = icmp eq i64 %kind2, 1, !dbg !134
  %eq.i644 = zext i1 %eq3 to i64, !dbg !134
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !134
  br i1 %cond5, label %then6, label %else7, !dbg !134

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !135

else7:                                            ; preds = %merge
  br label %merge8, !dbg !135

merge8:                                           ; preds = %else7
  %kind9 = load i64, ptr %kind, align 8, !dbg !135
  %eq10 = icmp eq i64 %kind9, 2, !dbg !135
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !135
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !135
  br i1 %cond12, label %then13, label %else14, !dbg !135

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !136

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !136

merge15:                                          ; preds = %else14
  %kind16 = load i64, ptr %kind, align 8, !dbg !136
  %eq17 = icmp eq i64 %kind16, 3, !dbg !136
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !136
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !136
  br i1 %cond19, label %then20, label %else21, !dbg !136

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !137

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !137

merge22:                                          ; preds = %else21
  %kind23 = load i64, ptr %kind, align 8, !dbg !137
  %eq24 = icmp eq i64 %kind23, 4, !dbg !137
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !137
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !137
  br i1 %cond26, label %then27, label %else28, !dbg !137

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !138

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !138

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !139
}

define ptr @format_function_signature(ptr %0) !dbg !140 {
entry:
  %sym = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %sym, align 8, !dbg !139
  %sym1 = load ptr, ptr %sym, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %sym1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !139
  %kind = load i64, ptr %field, align 8, !dbg !139
  %ne = icmp ne i64 %kind, 0, !dbg !139
  %ne.i64 = zext i1 %ne to i64, !dbg !139
  %cond = trunc i64 %ne.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %sym2 = load ptr, ptr %sym, align 8, !dbg !141
  %v.i643 = ptrtoint ptr %sym2 to i64, !dbg !141
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !141
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !141
  %name = load i64, ptr %field5, align 8, !dbg !141
  %ret.ptr = inttoptr i64 %name to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141

else:                                             ; preds = %entry
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %sym6 = load ptr, ptr %sym, align 8, !dbg !142
  %field7 = call i64 @DocSymbol.__field_get_name(ptr %sym6), !dbg !142
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %field7), !dbg !142
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !142
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !142
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !142
  %ret.ptr10 = inttoptr i64 %concat.i649 to ptr, !dbg !142
  ret ptr %ret.ptr10, !dbg !142
}

define ptr @format_type_signature(ptr %0) !dbg !143 {
entry:
  %sym = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %sym, align 8, !dbg !142
  %sym1 = load ptr, ptr %sym, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %sym1 to i64, !dbg !142
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !142
  %kind = load i64, ptr %field, align 8, !dbg !142
  %eq = icmp eq i64 %kind, 1, !dbg !142
  %eq.i64 = zext i1 %eq to i64, !dbg !142
  %cond = trunc i64 %eq.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  %sym2 = load ptr, ptr %sym, align 8, !dbg !146
  %field3 = call i64 @DocSymbol.__field_get_name(ptr %sym2), !dbg !146
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %field3), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !146
  ret ptr %ret.ptr, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %sym4 = load ptr, ptr %sym, align 8, !dbg !146
  %v.i645 = ptrtoint ptr %sym4 to i64, !dbg !146
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !146
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !146
  %kind8 = load i64, ptr %field7, align 8, !dbg !146
  %eq9 = icmp eq i64 %kind8, 2, !dbg !146
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !146
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !146
  br i1 %cond11, label %then12, label %else13, !dbg !146

then12:                                           ; preds = %merge
  %sym15 = load ptr, ptr %sym, align 8, !dbg !147
  %field16 = call i64 @DocSymbol.__field_get_name(ptr %sym15), !dbg !147
  %concat17 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %field16), !dbg !147
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !147
  %ret.ptr19 = inttoptr i64 %concat.i6418 to ptr, !dbg !147
  ret ptr %ret.ptr19, !dbg !147

else13:                                           ; preds = %merge
  br label %merge14, !dbg !147

merge14:                                          ; preds = %else13
  %sym20 = load ptr, ptr %sym, align 8, !dbg !147
  %v.i6421 = ptrtoint ptr %sym20 to i64, !dbg !147
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !147
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !147
  %kind24 = load i64, ptr %field23, align 8, !dbg !147
  %eq25 = icmp eq i64 %kind24, 3, !dbg !147
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !147
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !147
  br i1 %cond27, label %then28, label %else29, !dbg !147

then28:                                           ; preds = %merge14
  %sym31 = load ptr, ptr %sym, align 8, !dbg !148
  %field32 = call i64 @DocSymbol.__field_get_name(ptr %sym31), !dbg !148
  %concat33 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %field32), !dbg !148
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !148
  %ret.ptr35 = inttoptr i64 %concat.i6434 to ptr, !dbg !148
  ret ptr %ret.ptr35, !dbg !148

else29:                                           ; preds = %merge14
  br label %merge30, !dbg !148

merge30:                                          ; preds = %else29
  %sym36 = load ptr, ptr %sym, align 8, !dbg !149
  %v.i6437 = ptrtoint ptr %sym36 to i64, !dbg !149
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !149
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !149
  %kind40 = load i64, ptr %field39, align 8, !dbg !149
  %call = call ptr @symbol_kind_name(i64 %kind40), !dbg !149
  %r.nat = ptrtoint ptr %call to i64, !dbg !149
  %kname = alloca i64, align 8, !dbg !149
  store i64 %r.nat, ptr %kname, align 8, !dbg !149
    #dbg_declare(ptr %kname, !145, !DIExpression(), !150)
  %concat41 = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !151
  %sym43 = load ptr, ptr %sym, align 8, !dbg !151
  %field44 = call i64 @DocSymbol.__field_get_name(ptr %sym43), !dbg !151
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %field44), !dbg !151
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !151
  %ret.ptr47 = inttoptr i64 %concat.i6446 to ptr, !dbg !151
  ret ptr %ret.ptr47, !dbg !151
}

define internal i1 @should_include(ptr %0, ptr %1) !dbg !152 {
entry:
  %sym = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %sym, align 8, !dbg !151
  %config = alloca ptr, align 8, !dbg !151
  store ptr %1, ptr %config, align 8, !dbg !151
  %sym1 = load ptr, ptr %sym, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %sym1 to i64, !dbg !151
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !151
  %visibility = load i64, ptr %field, align 8, !dbg !151
  %streq = call i64 @str_eq(i64 %visibility, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !151
  %and.l = trunc i64 %streq to i1, !dbg !151
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !151

and.rhs:                                          ; preds = %entry
  %config2 = load ptr, ptr %config, align 8, !dbg !151
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !151
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !151
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !151
  %include_private = load i64, ptr %field5, align 8, !dbg !151
  %not.cmp = icmp eq i64 %include_private, 0, !dbg !151
  %not = zext i1 %not.cmp to i64, !dbg !151
  %and.r = trunc i64 %not to i1, !dbg !151
  br label %and.merge, !dbg !151

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not, %and.rhs ], !dbg !151
  %cond = trunc i64 %and to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %and.merge
  ret i1 false, !dbg !153

else:                                             ; preds = %and.merge
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  ret i1 true, !dbg !154
}

define ptr @generate_markdown(ptr %0, ptr %1) !dbg !155 {
entry:
  %module = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %module, align 8, !dbg !154
  %config = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %config, align 8, !dbg !154
  %out = alloca ptr, align 8, !dbg !163
  %module1 = load ptr, ptr %module, align 8, !dbg !163
  %field = call i64 @DocModule.__field_get_name(ptr %module1), !dbg !163
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %field), !dbg !163
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !163
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !163
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !163
  store i64 %concat.i643, ptr %out, align 8, !dbg !163
    #dbg_declare(ptr %out, !157, !DIExpression(), !164)
  %module4 = load ptr, ptr %module, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %module4 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !163
  %symbols = load i64, ptr %field5, align 8, !dbg !163
  %call = call i64 @List.len(i64 %symbols), !dbg !163
  %eq = icmp eq i64 %call, 0, !dbg !163
  %eq.i64 = zext i1 %eq to i64, !dbg !163
  %cond = trunc i64 %eq.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  %out6 = load ptr, ptr %out, align 8, !dbg !165
  %concat7 = call ptr @__vela_string_concat(ptr %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !165
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !165
  store i64 %concat.i648, ptr %out, align 8, !dbg !165
  %out9 = load ptr, ptr %out, align 8, !dbg !166
  %v.i6410 = ptrtoint ptr %out9 to i64, !dbg !166
  %ret.ptr = inttoptr i64 %v.i6410 to ptr, !dbg !166
  ret ptr %ret.ptr, !dbg !166

else:                                             ; preds = %entry
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167
    #dbg_declare(ptr %i, !158, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %merge32, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !169
  %module12 = load ptr, ptr %module, align 8, !dbg !169
  %v.i6413 = ptrtoint ptr %module12 to i64, !dbg !169
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !169
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !169
  %symbols16 = load i64, ptr %field15, align 8, !dbg !169
  %call17 = call i64 @List.len(i64 %symbols16), !dbg !169
  %lt = icmp slt i64 %i11, %call17, !dbg !169
  %lt.i64 = zext i1 %lt to i64, !dbg !169
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !169
  br i1 %cond18, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  %module19 = load ptr, ptr %module, align 8, !dbg !170
  %v.i6420 = ptrtoint ptr %module19 to i64, !dbg !170
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !170
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !170
  %symbols23 = load i64, ptr %field22, align 8, !dbg !170
  %i24 = load i64, ptr %i, align 8, !dbg !170
  %idx = call i64 @List.__index(i64 %symbols23, i64 %i24), !dbg !170
  %sym = alloca i64, align 8, !dbg !170
  store i64 %idx, ptr %sym, align 8, !dbg !170
    #dbg_declare(ptr %sym, !159, !DIExpression(), !171)
  %config25 = load ptr, ptr %config, align 8, !dbg !170
  %v.i6426 = ptrtoint ptr %config25 to i64, !dbg !170
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !170
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !170
  %call28 = call i1 @should_include(ptr %a.ptr, ptr %a.ptr27), !dbg !170
  %p.nat = zext i1 %call28 to i64, !dbg !170
  %cond29 = trunc i64 %p.nat to i1, !dbg !170
  br i1 %cond29, label %then30, label %else31, !dbg !170

while.end:                                        ; preds = %while.cond
  %out243 = load ptr, ptr %out, align 8, !dbg !172
  %v.i64244 = ptrtoint ptr %out243 to i64, !dbg !172
  %ret.ptr245 = inttoptr i64 %v.i64244 to ptr, !dbg !172
  ret ptr %ret.ptr245, !dbg !172

then30:                                           ; preds = %while.body
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !173
  %fget = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr), !dbg !173
  %call33 = call ptr @symbol_kind_name(i64 %fget), !dbg !173
  %r.nat = ptrtoint ptr %call33 to i64, !dbg !173
  %kname = alloca i64, align 8, !dbg !173
  store i64 %r.nat, ptr %kname, align 8, !dbg !173
    #dbg_declare(ptr %kname, !160, !DIExpression(), !174)
  %out34 = load ptr, ptr %out, align 8, !dbg !175
  %concat35 = call ptr @__vela_string_concat(ptr %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !175
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %r.nat), !dbg !175
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !175
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !175
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !175
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !175
  store i64 %concat.i6444, ptr %out, align 8, !dbg !175
  %f.ptr45 = inttoptr i64 %idx to ptr, !dbg !175
  %fget46 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr45), !dbg !175
  %f.ptr47 = inttoptr i64 %fget46 to ptr, !dbg !175
  %fget48 = call i64 @DocAnnotation.__field_get_brief(ptr %f.ptr47), !dbg !175
  %call49 = call i64 @List.len(i64 %fget48), !dbg !175
  %gt = icmp sgt i64 %call49, 0, !dbg !175
  %gt.i64 = zext i1 %gt to i64, !dbg !175
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !175
  br i1 %cond50, label %then51, label %else52, !dbg !175

else31:                                           ; preds = %while.body
  br label %merge32, !dbg !176

merge32:                                          ; preds = %else31, %merge229
  %ifval241 = phi i64 [ %concat.i64240, %merge229 ], [ 0, %else31 ], !dbg !176
  %i242 = load i64, ptr %i, align 8, !dbg !177
  %add = add i64 %i242, 1, !dbg !177
  store i64 %add, ptr %i, align 8, !dbg !177
  br label %while.cond, !dbg !177

then51:                                           ; preds = %then30
  %out54 = load ptr, ptr %out, align 8, !dbg !178
  %concat55 = call ptr @__vela_string_concat(ptr %out54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !178
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !178
  store i64 %concat.i6458, ptr %out, align 8, !dbg !178
  br label %merge53, !dbg !178

else52:                                           ; preds = %then30
  br label %merge53, !dbg !178

merge53:                                          ; preds = %else52, %then51
  %ifval = phi i64 [ %concat.i6458, %then51 ], [ 0, %else52 ], !dbg !178
  %f.ptr59 = inttoptr i64 %idx to ptr, !dbg !178
  %fget60 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr59), !dbg !178
  %f.ptr61 = inttoptr i64 %fget60 to ptr, !dbg !178
  %fget62 = call i64 @DocAnnotation.__field_get_description(ptr %f.ptr61), !dbg !178
  %call63 = call i64 @List.len(i64 %fget62), !dbg !178
  %gt64 = icmp sgt i64 %call63, 0, !dbg !178
  %gt.i6465 = zext i1 %gt64 to i64, !dbg !178
  %cond66 = trunc i64 %gt.i6465 to i1, !dbg !178
  br i1 %cond66, label %then67, label %else68, !dbg !178

then67:                                           ; preds = %merge53
  %out70 = load ptr, ptr %out, align 8, !dbg !179
  %concat71 = call ptr @__vela_string_concat(ptr %out70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !179
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !179
  store i64 %concat.i6474, ptr %out, align 8, !dbg !179
  br label %merge69, !dbg !179

else68:                                           ; preds = %merge53
  br label %merge69, !dbg !179

merge69:                                          ; preds = %else68, %then67
  %ifval75 = phi i64 [ %concat.i6474, %then67 ], [ 0, %else68 ], !dbg !179
  %f.ptr76 = inttoptr i64 %idx to ptr, !dbg !179
  %fget77 = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr76), !dbg !179
  %eq78 = icmp eq i64 %fget77, 0, !dbg !179
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !179
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !179
  br i1 %cond80, label %then81, label %else82, !dbg !179

then81:                                           ; preds = %merge69
  %a.ptr84 = inttoptr i64 %idx to ptr, !dbg !180
  %call85 = call ptr @format_function_signature(ptr %a.ptr84), !dbg !180
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !180
  %sig = alloca i64, align 8, !dbg !180
  store i64 %r.nat86, ptr %sig, align 8, !dbg !180
    #dbg_declare(ptr %sig, !161, !DIExpression(), !181)
  %out87 = load ptr, ptr %out, align 8, !dbg !182
  %concat88 = call ptr @__vela_string_concat(ptr %out87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !182
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6489, i64 %r.nat86), !dbg !182
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !182
  %concat92 = call ptr @__vela_string_concat(i64 %concat.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !182
  store i64 %concat.i6493, ptr %out, align 8, !dbg !182
  br label %merge83, !dbg !182

else82:                                           ; preds = %merge69
  br label %merge83, !dbg !182

merge83:                                          ; preds = %else82, %then81
  %ifval94 = phi i64 [ %concat.i6493, %then81 ], [ 0, %else82 ], !dbg !182
  %f.ptr95 = inttoptr i64 %idx to ptr, !dbg !182
  %fget96 = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr95), !dbg !182
  %eq97 = icmp eq i64 %fget96, 1, !dbg !182
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !182
  %or.l = trunc i64 %eq.i6498 to i1, !dbg !182
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !182

or.rhs:                                           ; preds = %merge83
  %f.ptr99 = inttoptr i64 %idx to ptr, !dbg !182
  %fget100 = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr99), !dbg !182
  %eq101 = icmp eq i64 %fget100, 2, !dbg !182
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !182
  br label %or.merge, !dbg !182

or.merge:                                         ; preds = %or.rhs, %merge83
  %or = phi i64 [ 1, %merge83 ], [ %eq.i64102, %or.rhs ], !dbg !182
  %or.l103 = trunc i64 %or to i1, !dbg !182
  br i1 %or.l103, label %or.merge105, label %or.rhs104, !dbg !182

or.rhs104:                                        ; preds = %or.merge
  %f.ptr106 = inttoptr i64 %idx to ptr, !dbg !182
  %fget107 = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr106), !dbg !182
  %eq108 = icmp eq i64 %fget107, 3, !dbg !182
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !182
  br label %or.merge105, !dbg !182

or.merge105:                                      ; preds = %or.rhs104, %or.merge
  %or110 = phi i64 [ 1, %or.merge ], [ %eq.i64109, %or.rhs104 ], !dbg !182
  %cond111 = trunc i64 %or110 to i1, !dbg !182
  br i1 %cond111, label %then112, label %else113, !dbg !182

then112:                                          ; preds = %or.merge105
  %a.ptr115 = inttoptr i64 %idx to ptr, !dbg !183
  %call116 = call ptr @format_type_signature(ptr %a.ptr115), !dbg !183
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !183
  %tsig = alloca i64, align 8, !dbg !183
  store i64 %r.nat117, ptr %tsig, align 8, !dbg !183
    #dbg_declare(ptr %tsig, !162, !DIExpression(), !184)
  %out118 = load ptr, ptr %out, align 8, !dbg !185
  %concat119 = call ptr @__vela_string_concat(ptr %out118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !185
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !185
  %concat121 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 %r.nat117), !dbg !185
  %concat.i64122 = ptrtoint ptr %concat121 to i64, !dbg !185
  %concat123 = call ptr @__vela_string_concat(i64 %concat.i64122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !185
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !185
  store i64 %concat.i64124, ptr %out, align 8, !dbg !185
  br label %merge114, !dbg !185

else113:                                          ; preds = %or.merge105
  br label %merge114, !dbg !185

merge114:                                         ; preds = %else113, %then112
  %ifval125 = phi i64 [ %concat.i64124, %then112 ], [ 0, %else113 ], !dbg !185
  %f.ptr126 = inttoptr i64 %idx to ptr, !dbg !185
  %fget127 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr126), !dbg !185
  %f.ptr128 = inttoptr i64 %fget127 to ptr, !dbg !185
  %fget129 = call i64 @DocAnnotation.__field_get_returns_desc(ptr %f.ptr128), !dbg !185
  %call130 = call i64 @List.len(i64 %fget129), !dbg !185
  %gt131 = icmp sgt i64 %call130, 0, !dbg !185
  %gt.i64132 = zext i1 %gt131 to i64, !dbg !185
  %cond133 = trunc i64 %gt.i64132 to i1, !dbg !185
  br i1 %cond133, label %then134, label %else135, !dbg !185

then134:                                          ; preds = %merge114
  %out137 = load ptr, ptr %out, align 8, !dbg !186
  %concat138 = call ptr @__vela_string_concat(ptr %out137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !186
  %concat.i64139 = ptrtoint ptr %concat138 to i64, !dbg !186
  %concat140 = call ptr @__vela_string_concat(i64 %concat.i64139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !186
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !186
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !186
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !186
  store i64 %concat.i64143, ptr %out, align 8, !dbg !186
  br label %merge136, !dbg !186

else135:                                          ; preds = %merge114
  br label %merge136, !dbg !186

merge136:                                         ; preds = %else135, %then134
  %ifval144 = phi i64 [ %concat.i64143, %then134 ], [ 0, %else135 ], !dbg !186
  %f.ptr145 = inttoptr i64 %idx to ptr, !dbg !186
  %fget146 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr145), !dbg !186
  %f.ptr147 = inttoptr i64 %fget146 to ptr, !dbg !186
  %fget148 = call i64 @DocAnnotation.__field_get_throws_desc(ptr %f.ptr147), !dbg !186
  %call149 = call i64 @List.len(i64 %fget148), !dbg !186
  %gt150 = icmp sgt i64 %call149, 0, !dbg !186
  %gt.i64151 = zext i1 %gt150 to i64, !dbg !186
  %cond152 = trunc i64 %gt.i64151 to i1, !dbg !186
  br i1 %cond152, label %then153, label %else154, !dbg !186

then153:                                          ; preds = %merge136
  %out156 = load ptr, ptr %out, align 8, !dbg !187
  %concat157 = call ptr @__vela_string_concat(ptr %out156, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !187
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !187
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !187
  store i64 %concat.i64162, ptr %out, align 8, !dbg !187
  br label %merge155, !dbg !187

else154:                                          ; preds = %merge136
  br label %merge155, !dbg !187

merge155:                                         ; preds = %else154, %then153
  %ifval163 = phi i64 [ %concat.i64162, %then153 ], [ 0, %else154 ], !dbg !187
  %f.ptr164 = inttoptr i64 %idx to ptr, !dbg !187
  %fget165 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr164), !dbg !187
  %f.ptr166 = inttoptr i64 %fget165 to ptr, !dbg !187
  %fget167 = call i64 @DocAnnotation.__field_get_deprecated(ptr %f.ptr166), !dbg !187
  %cond168 = trunc i64 %fget167 to i1, !dbg !187
  br i1 %cond168, label %then169, label %else170, !dbg !187

then169:                                          ; preds = %merge155
  %out172 = load ptr, ptr %out, align 8, !dbg !188
  %concat173 = call ptr @__vela_string_concat(ptr %out172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !188
  %concat.i64174 = ptrtoint ptr %concat173 to i64, !dbg !188
  store i64 %concat.i64174, ptr %out, align 8, !dbg !188
  %f.ptr175 = inttoptr i64 %idx to ptr, !dbg !188
  %fget176 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr175), !dbg !188
  %f.ptr177 = inttoptr i64 %fget176 to ptr, !dbg !188
  %fget178 = call i64 @DocAnnotation.__field_get_deprecated_msg(ptr %f.ptr177), !dbg !188
  %call179 = call i64 @List.len(i64 %fget178), !dbg !188
  %gt180 = icmp sgt i64 %call179, 0, !dbg !188
  %gt.i64181 = zext i1 %gt180 to i64, !dbg !188
  %cond182 = trunc i64 %gt.i64181 to i1, !dbg !188
  br i1 %cond182, label %then183, label %else184, !dbg !188

else170:                                          ; preds = %merge155
  br label %merge171, !dbg !189

merge171:                                         ; preds = %else170, %merge185
  %ifval195 = phi i64 [ %concat.i64194, %merge185 ], [ 0, %else170 ], !dbg !189
  %config196 = load ptr, ptr %config, align 8, !dbg !189
  %v.i64197 = ptrtoint ptr %config196 to i64, !dbg !189
  %s.ptr198 = inttoptr i64 %v.i64197 to ptr, !dbg !189
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 3, !dbg !189
  %include_examples = load i64, ptr %field199, align 8, !dbg !189
  %and.l = trunc i64 %include_examples to i1, !dbg !189
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !189

then183:                                          ; preds = %then169
  %out186 = load ptr, ptr %out, align 8, !dbg !190
  %concat187 = call ptr @__vela_string_concat(ptr %out186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64188 = ptrtoint ptr %concat187 to i64, !dbg !190
  %concat189 = call ptr @__vela_string_concat(i64 %concat.i64188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64190 = ptrtoint ptr %concat189 to i64, !dbg !190
  store i64 %concat.i64190, ptr %out, align 8, !dbg !190
  br label %merge185, !dbg !190

else184:                                          ; preds = %then169
  br label %merge185, !dbg !190

merge185:                                         ; preds = %else184, %then183
  %ifval191 = phi i64 [ %concat.i64190, %then183 ], [ 0, %else184 ], !dbg !190
  %out192 = load ptr, ptr %out, align 8, !dbg !189
  %concat193 = call ptr @__vela_string_concat(ptr %out192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64194 = ptrtoint ptr %concat193 to i64, !dbg !189
  store i64 %concat.i64194, ptr %out, align 8, !dbg !189
  br label %merge171, !dbg !189

and.rhs:                                          ; preds = %merge171
  %f.ptr200 = inttoptr i64 %idx to ptr, !dbg !189
  %fget201 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr200), !dbg !189
  %f.ptr202 = inttoptr i64 %fget201 to ptr, !dbg !189
  %fget203 = call i64 @DocAnnotation.__field_get_example(ptr %f.ptr202), !dbg !189
  %call204 = call i64 @List.len(i64 %fget203), !dbg !189
  %gt205 = icmp sgt i64 %call204, 0, !dbg !189
  %gt.i64206 = zext i1 %gt205 to i64, !dbg !189
  %and.r = trunc i64 %gt.i64206 to i1, !dbg !189
  br label %and.merge, !dbg !189

and.merge:                                        ; preds = %and.rhs, %merge171
  %and = phi i64 [ 0, %merge171 ], [ %gt.i64206, %and.rhs ], !dbg !189
  %cond207 = trunc i64 %and to i1, !dbg !189
  br i1 %cond207, label %then208, label %else209, !dbg !189

then208:                                          ; preds = %and.merge
  %out211 = load ptr, ptr %out, align 8, !dbg !191
  %concat212 = call ptr @__vela_string_concat(ptr %out211, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64213 = ptrtoint ptr %concat212 to i64, !dbg !191
  %concat214 = call ptr @__vela_string_concat(i64 %concat.i64213, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !191
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !191
  store i64 %concat.i64217, ptr %out, align 8, !dbg !191
  br label %merge210, !dbg !191

else209:                                          ; preds = %and.merge
  br label %merge210, !dbg !191

merge210:                                         ; preds = %else209, %then208
  %ifval218 = phi i64 [ %concat.i64217, %then208 ], [ 0, %else209 ], !dbg !191
  %f.ptr219 = inttoptr i64 %idx to ptr, !dbg !191
  %fget220 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr219), !dbg !191
  %f.ptr221 = inttoptr i64 %fget220 to ptr, !dbg !191
  %fget222 = call i64 @DocAnnotation.__field_get_since_version(ptr %f.ptr221), !dbg !191
  %call223 = call i64 @List.len(i64 %fget222), !dbg !191
  %gt224 = icmp sgt i64 %call223, 0, !dbg !191
  %gt.i64225 = zext i1 %gt224 to i64, !dbg !191
  %cond226 = trunc i64 %gt.i64225 to i1, !dbg !191
  br i1 %cond226, label %then227, label %else228, !dbg !191

then227:                                          ; preds = %merge210
  %out230 = load ptr, ptr %out, align 8, !dbg !192
  %concat231 = call ptr @__vela_string_concat(ptr %out230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64232 = ptrtoint ptr %concat231 to i64, !dbg !192
  %concat233 = call ptr @__vela_string_concat(i64 %concat.i64232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64234 = ptrtoint ptr %concat233 to i64, !dbg !192
  %concat235 = call ptr @__vela_string_concat(i64 %concat.i64234, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64236 = ptrtoint ptr %concat235 to i64, !dbg !192
  store i64 %concat.i64236, ptr %out, align 8, !dbg !192
  br label %merge229, !dbg !192

else228:                                          ; preds = %merge210
  br label %merge229, !dbg !192

merge229:                                         ; preds = %else228, %then227
  %ifval237 = phi i64 [ %concat.i64236, %then227 ], [ 0, %else228 ], !dbg !192
  %out238 = load ptr, ptr %out, align 8, !dbg !176
  %concat239 = call ptr @__vela_string_concat(ptr %out238, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64240 = ptrtoint ptr %concat239 to i64, !dbg !176
  store i64 %concat.i64240, ptr %out, align 8, !dbg !176
  br label %merge32, !dbg !176
}

define ptr @generate_html(ptr %0, ptr %1) !dbg !193 {
entry:
  %module = alloca ptr, align 8, !dbg !172
  store ptr %0, ptr %module, align 8, !dbg !172
  %config = alloca ptr, align 8, !dbg !172
  store ptr %1, ptr %config, align 8, !dbg !172
  %out = alloca ptr, align 8, !dbg !208
  %module1 = load ptr, ptr %module, align 8, !dbg !208
  %field = call i64 @DocModule.__field_get_name(ptr %module1), !dbg !208
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), i64 %field), !dbg !208
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !208
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !208
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !208
  store i64 %concat.i643, ptr %out, align 8, !dbg !208
    #dbg_declare(ptr %out, !195, !DIExpression(), !209)
  %out4 = load ptr, ptr %out, align 8, !dbg !210
  %concat5 = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !210
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !210
  %module7 = load ptr, ptr %module, align 8, !dbg !210
  %field8 = call i64 @DocModule.__field_get_name(ptr %module7), !dbg !210
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %field8), !dbg !210
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !210
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !210
  store i64 %concat.i6412, ptr %out, align 8, !dbg !210
  %module13 = load ptr, ptr %module, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %module13 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !210
  %symbols = load i64, ptr %field14, align 8, !dbg !210
  %call = call i64 @List.len(i64 %symbols), !dbg !210
  %eq = icmp eq i64 %call, 0, !dbg !210
  %eq.i64 = zext i1 %eq to i64, !dbg !210
  %cond = trunc i64 %eq.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  %out15 = load ptr, ptr %out, align 8, !dbg !211
  %concat16 = call ptr @__vela_string_concat(ptr %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !211
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !211
  store i64 %concat.i6417, ptr %out, align 8, !dbg !211
  %out18 = load ptr, ptr %out, align 8, !dbg !212
  %v.i6419 = ptrtoint ptr %out18 to i64, !dbg !212
  %ret.ptr = inttoptr i64 %v.i6419 to ptr, !dbg !212
  ret ptr %ret.ptr, !dbg !212

else:                                             ; preds = %entry
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !213
  store i64 0, ptr %i, align 8, !dbg !213
    #dbg_declare(ptr %i, !196, !DIExpression(), !214)
  %q = alloca i64, align 8, !dbg !215
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !215
    #dbg_declare(ptr %q, !197, !DIExpression(), !216)
  br label %while.cond, !dbg !217

while.cond:                                       ; preds = %merge41, %merge
  %i20 = load i64, ptr %i, align 8, !dbg !217
  %module21 = load ptr, ptr %module, align 8, !dbg !217
  %v.i6422 = ptrtoint ptr %module21 to i64, !dbg !217
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !217
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !217
  %symbols25 = load i64, ptr %field24, align 8, !dbg !217
  %call26 = call i64 @List.len(i64 %symbols25), !dbg !217
  %lt = icmp slt i64 %i20, %call26, !dbg !217
  %lt.i64 = zext i1 %lt to i64, !dbg !217
  %cond27 = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond27, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %module28 = load ptr, ptr %module, align 8, !dbg !218
  %v.i6429 = ptrtoint ptr %module28 to i64, !dbg !218
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !218
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !218
  %symbols32 = load i64, ptr %field31, align 8, !dbg !218
  %i33 = load i64, ptr %i, align 8, !dbg !218
  %idx = call i64 @List.__index(i64 %symbols32, i64 %i33), !dbg !218
  %sym = alloca i64, align 8, !dbg !218
  store i64 %idx, ptr %sym, align 8, !dbg !218
    #dbg_declare(ptr %sym, !198, !DIExpression(), !219)
  %config34 = load ptr, ptr %config, align 8, !dbg !218
  %v.i6435 = ptrtoint ptr %config34 to i64, !dbg !218
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !218
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !218
  %call37 = call i1 @should_include(ptr %a.ptr, ptr %a.ptr36), !dbg !218
  %p.nat = zext i1 %call37 to i64, !dbg !218
  %cond38 = trunc i64 %p.nat to i1, !dbg !218
  br i1 %cond38, label %then39, label %else40, !dbg !218

while.end:                                        ; preds = %while.cond
  %out257 = load ptr, ptr %out, align 8, !dbg !220
  %concat258 = call ptr @__vela_string_concat(ptr %out257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !220
  %concat.i64259 = ptrtoint ptr %concat258 to i64, !dbg !220
  store i64 %concat.i64259, ptr %out, align 8, !dbg !220
  %out260 = load ptr, ptr %out, align 8, !dbg !221
  %v.i64261 = ptrtoint ptr %out260 to i64, !dbg !221
  %ret.ptr262 = inttoptr i64 %v.i64261 to ptr, !dbg !221
  ret ptr %ret.ptr262, !dbg !221

then39:                                           ; preds = %while.body
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !222
  %fget = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr), !dbg !222
  %call42 = call ptr @symbol_kind_name(i64 %fget), !dbg !222
  %r.nat = ptrtoint ptr %call42 to i64, !dbg !222
  %kname = alloca i64, align 8, !dbg !222
  store i64 %r.nat, ptr %kname, align 8, !dbg !222
    #dbg_declare(ptr %kname, !199, !DIExpression(), !223)
  %out43 = load ptr, ptr %out, align 8, !dbg !224
  %concat44 = call ptr @__vela_string_concat(ptr %out43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !224
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !224
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !224
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !224
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !224
  store i64 %concat.i6453, ptr %out, align 8, !dbg !224
  %f.ptr54 = inttoptr i64 %idx to ptr, !dbg !225
  %fget55 = call i64 @DocModule.__field_get_name(ptr %f.ptr54), !dbg !225
  %a.ptr56 = inttoptr i64 %fget55 to ptr, !dbg !225
  %call57 = call ptr @escape_html(ptr %a.ptr56), !dbg !225
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !225
  %e_name = alloca i64, align 8, !dbg !225
  store i64 %r.nat58, ptr %e_name, align 8, !dbg !225
    #dbg_declare(ptr %e_name, !200, !DIExpression(), !226)
  %out59 = load ptr, ptr %out, align 8, !dbg !227
  %concat60 = call ptr @__vela_string_concat(ptr %out59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !227
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 %r.nat), !dbg !227
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !227
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !227
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 %r.nat58), !dbg !227
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !227
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !227
  store i64 %concat.i6469, ptr %out, align 8, !dbg !227
  %f.ptr70 = inttoptr i64 %idx to ptr, !dbg !227
  %fget71 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr70), !dbg !227
  %f.ptr72 = inttoptr i64 %fget71 to ptr, !dbg !227
  %fget73 = call i64 @DocAnnotation.__field_get_brief(ptr %f.ptr72), !dbg !227
  %call74 = call i64 @List.len(i64 %fget73), !dbg !227
  %gt = icmp sgt i64 %call74, 0, !dbg !227
  %gt.i64 = zext i1 %gt to i64, !dbg !227
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !227
  br i1 %cond75, label %then76, label %else77, !dbg !227

else40:                                           ; preds = %while.body
  br label %merge41, !dbg !228

merge41:                                          ; preds = %else40, %merge236
  %ifval255 = phi i64 [ %concat.i64254, %merge236 ], [ 0, %else40 ], !dbg !228
  %i256 = load i64, ptr %i, align 8, !dbg !229
  %add = add i64 %i256, 1, !dbg !229
  store i64 %add, ptr %i, align 8, !dbg !229
  br label %while.cond, !dbg !229

then76:                                           ; preds = %then39
  %f.ptr79 = inttoptr i64 %idx to ptr, !dbg !230
  %fget80 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr79), !dbg !230
  %f.ptr81 = inttoptr i64 %fget80 to ptr, !dbg !230
  %fget82 = call i64 @DocAnnotation.__field_get_brief(ptr %f.ptr81), !dbg !230
  %a.ptr83 = inttoptr i64 %fget82 to ptr, !dbg !230
  %call84 = call ptr @escape_html(ptr %a.ptr83), !dbg !230
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !230
  %e_brief = alloca i64, align 8, !dbg !230
  store i64 %r.nat85, ptr %e_brief, align 8, !dbg !230
    #dbg_declare(ptr %e_brief, !201, !DIExpression(), !231)
  %out86 = load ptr, ptr %out, align 8, !dbg !232
  %concat87 = call ptr @__vela_string_concat(ptr %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !232
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !232
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !232
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !232
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !232
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !232
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !232
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !232
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !232
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !232
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 %r.nat85), !dbg !232
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !232
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !232
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !232
  store i64 %concat.i64100, ptr %out, align 8, !dbg !232
  br label %merge78, !dbg !232

else77:                                           ; preds = %then39
  br label %merge78, !dbg !232

merge78:                                          ; preds = %else77, %then76
  %ifval = phi i64 [ %concat.i64100, %then76 ], [ 0, %else77 ], !dbg !232
  %f.ptr101 = inttoptr i64 %idx to ptr, !dbg !232
  %fget102 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr101), !dbg !232
  %f.ptr103 = inttoptr i64 %fget102 to ptr, !dbg !232
  %fget104 = call i64 @DocAnnotation.__field_get_description(ptr %f.ptr103), !dbg !232
  %call105 = call i64 @List.len(i64 %fget104), !dbg !232
  %gt106 = icmp sgt i64 %call105, 0, !dbg !232
  %gt.i64107 = zext i1 %gt106 to i64, !dbg !232
  %cond108 = trunc i64 %gt.i64107 to i1, !dbg !232
  br i1 %cond108, label %then109, label %else110, !dbg !232

then109:                                          ; preds = %merge78
  %f.ptr112 = inttoptr i64 %idx to ptr, !dbg !233
  %fget113 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr112), !dbg !233
  %f.ptr114 = inttoptr i64 %fget113 to ptr, !dbg !233
  %fget115 = call i64 @DocAnnotation.__field_get_description(ptr %f.ptr114), !dbg !233
  %a.ptr116 = inttoptr i64 %fget115 to ptr, !dbg !233
  %call117 = call ptr @escape_html(ptr %a.ptr116), !dbg !233
  %r.nat118 = ptrtoint ptr %call117 to i64, !dbg !233
  %e_desc = alloca i64, align 8, !dbg !233
  store i64 %r.nat118, ptr %e_desc, align 8, !dbg !233
    #dbg_declare(ptr %e_desc, !202, !DIExpression(), !234)
  %out119 = load ptr, ptr %out, align 8, !dbg !235
  %concat120 = call ptr @__vela_string_concat(ptr %out119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !235
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !235
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64121, i64 %r.nat118), !dbg !235
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !235
  %concat124 = call ptr @__vela_string_concat(i64 %concat.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !235
  %concat.i64125 = ptrtoint ptr %concat124 to i64, !dbg !235
  store i64 %concat.i64125, ptr %out, align 8, !dbg !235
  br label %merge111, !dbg !235

else110:                                          ; preds = %merge78
  br label %merge111, !dbg !235

merge111:                                         ; preds = %else110, %then109
  %ifval126 = phi i64 [ %concat.i64125, %then109 ], [ 0, %else110 ], !dbg !235
  %f.ptr127 = inttoptr i64 %idx to ptr, !dbg !235
  %fget128 = call i64 @DocSymbol.__field_get_kind(ptr %f.ptr127), !dbg !235
  %eq129 = icmp eq i64 %fget128, 0, !dbg !235
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !235
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !235
  br i1 %cond131, label %then132, label %else133, !dbg !235

then132:                                          ; preds = %merge111
  %a.ptr135 = inttoptr i64 %idx to ptr, !dbg !236
  %call136 = call ptr @format_function_signature(ptr %a.ptr135), !dbg !236
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !236
  %sig = alloca i64, align 8, !dbg !236
  store i64 %r.nat137, ptr %sig, align 8, !dbg !236
    #dbg_declare(ptr %sig, !203, !DIExpression(), !237)
  %a.ptr138 = inttoptr i64 %r.nat137 to ptr, !dbg !238
  %call139 = call ptr @escape_html(ptr %a.ptr138), !dbg !238
  %r.nat140 = ptrtoint ptr %call139 to i64, !dbg !238
  %e_sig = alloca i64, align 8, !dbg !238
  store i64 %r.nat140, ptr %e_sig, align 8, !dbg !238
    #dbg_declare(ptr %e_sig, !204, !DIExpression(), !239)
  %out141 = load ptr, ptr %out, align 8, !dbg !240
  %concat142 = call ptr @__vela_string_concat(ptr %out141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !240
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !240
  %concat144 = call ptr @__vela_string_concat(i64 %concat.i64143, i64 %r.nat140), !dbg !240
  %concat.i64145 = ptrtoint ptr %concat144 to i64, !dbg !240
  %concat146 = call ptr @__vela_string_concat(i64 %concat.i64145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !240
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !240
  store i64 %concat.i64147, ptr %out, align 8, !dbg !240
  br label %merge134, !dbg !240

else133:                                          ; preds = %merge111
  br label %merge134, !dbg !240

merge134:                                         ; preds = %else133, %then132
  %ifval148 = phi i64 [ %concat.i64147, %then132 ], [ 0, %else133 ], !dbg !240
  %f.ptr149 = inttoptr i64 %idx to ptr, !dbg !240
  %fget150 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr149), !dbg !240
  %f.ptr151 = inttoptr i64 %fget150 to ptr, !dbg !240
  %fget152 = call i64 @DocAnnotation.__field_get_returns_desc(ptr %f.ptr151), !dbg !240
  %call153 = call i64 @List.len(i64 %fget152), !dbg !240
  %gt154 = icmp sgt i64 %call153, 0, !dbg !240
  %gt.i64155 = zext i1 %gt154 to i64, !dbg !240
  %cond156 = trunc i64 %gt.i64155 to i1, !dbg !240
  br i1 %cond156, label %then157, label %else158, !dbg !240

then157:                                          ; preds = %merge134
  %f.ptr160 = inttoptr i64 %idx to ptr, !dbg !241
  %fget161 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr160), !dbg !241
  %f.ptr162 = inttoptr i64 %fget161 to ptr, !dbg !241
  %fget163 = call i64 @DocAnnotation.__field_get_returns_desc(ptr %f.ptr162), !dbg !241
  %a.ptr164 = inttoptr i64 %fget163 to ptr, !dbg !241
  %call165 = call ptr @escape_html(ptr %a.ptr164), !dbg !241
  %r.nat166 = ptrtoint ptr %call165 to i64, !dbg !241
  %e_ret = alloca i64, align 8, !dbg !241
  store i64 %r.nat166, ptr %e_ret, align 8, !dbg !241
    #dbg_declare(ptr %e_ret, !205, !DIExpression(), !242)
  %out167 = load ptr, ptr %out, align 8, !dbg !243
  %concat168 = call ptr @__vela_string_concat(ptr %out167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !243
  %concat.i64169 = ptrtoint ptr %concat168 to i64, !dbg !243
  %concat170 = call ptr @__vela_string_concat(i64 %concat.i64169, i64 %r.nat166), !dbg !243
  %concat.i64171 = ptrtoint ptr %concat170 to i64, !dbg !243
  %concat172 = call ptr @__vela_string_concat(i64 %concat.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !243
  %concat.i64173 = ptrtoint ptr %concat172 to i64, !dbg !243
  store i64 %concat.i64173, ptr %out, align 8, !dbg !243
  br label %merge159, !dbg !243

else158:                                          ; preds = %merge134
  br label %merge159, !dbg !243

merge159:                                         ; preds = %else158, %then157
  %ifval174 = phi i64 [ %concat.i64173, %then157 ], [ 0, %else158 ], !dbg !243
  %f.ptr175 = inttoptr i64 %idx to ptr, !dbg !243
  %fget176 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr175), !dbg !243
  %f.ptr177 = inttoptr i64 %fget176 to ptr, !dbg !243
  %fget178 = call i64 @DocAnnotation.__field_get_deprecated(ptr %f.ptr177), !dbg !243
  %cond179 = trunc i64 %fget178 to i1, !dbg !243
  br i1 %cond179, label %then180, label %else181, !dbg !243

then180:                                          ; preds = %merge159
  %out183 = load ptr, ptr %out, align 8, !dbg !244
  %concat184 = call ptr @__vela_string_concat(ptr %out183, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64185 = ptrtoint ptr %concat184 to i64, !dbg !244
  %concat186 = call ptr @__vela_string_concat(i64 %concat.i64185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64187 = ptrtoint ptr %concat186 to i64, !dbg !244
  %concat188 = call ptr @__vela_string_concat(i64 %concat.i64187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64189 = ptrtoint ptr %concat188 to i64, !dbg !244
  %concat190 = call ptr @__vela_string_concat(i64 %concat.i64189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64191 = ptrtoint ptr %concat190 to i64, !dbg !244
  %concat192 = call ptr @__vela_string_concat(i64 %concat.i64191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64193 = ptrtoint ptr %concat192 to i64, !dbg !244
  store i64 %concat.i64193, ptr %out, align 8, !dbg !244
  %f.ptr194 = inttoptr i64 %idx to ptr, !dbg !244
  %fget195 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr194), !dbg !244
  %f.ptr196 = inttoptr i64 %fget195 to ptr, !dbg !244
  %fget197 = call i64 @DocAnnotation.__field_get_deprecated_msg(ptr %f.ptr196), !dbg !244
  %call198 = call i64 @List.len(i64 %fget197), !dbg !244
  %gt199 = icmp sgt i64 %call198, 0, !dbg !244
  %gt.i64200 = zext i1 %gt199 to i64, !dbg !244
  %cond201 = trunc i64 %gt.i64200 to i1, !dbg !244
  br i1 %cond201, label %then202, label %else203, !dbg !244

else181:                                          ; preds = %merge159
  br label %merge182, !dbg !245

merge182:                                         ; preds = %else181, %merge204
  %ifval221 = phi i64 [ %concat.i64220, %merge204 ], [ 0, %else181 ], !dbg !245
  %config222 = load ptr, ptr %config, align 8, !dbg !245
  %v.i64223 = ptrtoint ptr %config222 to i64, !dbg !245
  %s.ptr224 = inttoptr i64 %v.i64223 to ptr, !dbg !245
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 3, !dbg !245
  %include_examples = load i64, ptr %field225, align 8, !dbg !245
  %and.l = trunc i64 %include_examples to i1, !dbg !245
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !245

then202:                                          ; preds = %then180
  %f.ptr205 = inttoptr i64 %idx to ptr, !dbg !246
  %fget206 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr205), !dbg !246
  %f.ptr207 = inttoptr i64 %fget206 to ptr, !dbg !246
  %fget208 = call i64 @DocAnnotation.__field_get_deprecated_msg(ptr %f.ptr207), !dbg !246
  %a.ptr209 = inttoptr i64 %fget208 to ptr, !dbg !246
  %call210 = call ptr @escape_html(ptr %a.ptr209), !dbg !246
  %r.nat211 = ptrtoint ptr %call210 to i64, !dbg !246
  %e_dep = alloca i64, align 8, !dbg !246
  store i64 %r.nat211, ptr %e_dep, align 8, !dbg !246
    #dbg_declare(ptr %e_dep, !206, !DIExpression(), !247)
  %out212 = load ptr, ptr %out, align 8, !dbg !248
  %concat213 = call ptr @__vela_string_concat(ptr %out212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !248
  %concat.i64214 = ptrtoint ptr %concat213 to i64, !dbg !248
  %concat215 = call ptr @__vela_string_concat(i64 %concat.i64214, i64 %r.nat211), !dbg !248
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !248
  store i64 %concat.i64216, ptr %out, align 8, !dbg !248
  br label %merge204, !dbg !248

else203:                                          ; preds = %then180
  br label %merge204, !dbg !248

merge204:                                         ; preds = %else203, %then202
  %ifval217 = phi i64 [ %concat.i64216, %then202 ], [ 0, %else203 ], !dbg !248
  %out218 = load ptr, ptr %out, align 8, !dbg !245
  %concat219 = call ptr @__vela_string_concat(ptr %out218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !245
  %concat.i64220 = ptrtoint ptr %concat219 to i64, !dbg !245
  store i64 %concat.i64220, ptr %out, align 8, !dbg !245
  br label %merge182, !dbg !245

and.rhs:                                          ; preds = %merge182
  %f.ptr226 = inttoptr i64 %idx to ptr, !dbg !245
  %fget227 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr226), !dbg !245
  %f.ptr228 = inttoptr i64 %fget227 to ptr, !dbg !245
  %fget229 = call i64 @DocAnnotation.__field_get_example(ptr %f.ptr228), !dbg !245
  %call230 = call i64 @List.len(i64 %fget229), !dbg !245
  %gt231 = icmp sgt i64 %call230, 0, !dbg !245
  %gt.i64232 = zext i1 %gt231 to i64, !dbg !245
  %and.r = trunc i64 %gt.i64232 to i1, !dbg !245
  br label %and.merge, !dbg !245

and.merge:                                        ; preds = %and.rhs, %merge182
  %and = phi i64 [ 0, %merge182 ], [ %gt.i64232, %and.rhs ], !dbg !245
  %cond233 = trunc i64 %and to i1, !dbg !245
  br i1 %cond233, label %then234, label %else235, !dbg !245

then234:                                          ; preds = %and.merge
  %f.ptr237 = inttoptr i64 %idx to ptr, !dbg !249
  %fget238 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr237), !dbg !249
  %f.ptr239 = inttoptr i64 %fget238 to ptr, !dbg !249
  %fget240 = call i64 @DocAnnotation.__field_get_example(ptr %f.ptr239), !dbg !249
  %a.ptr241 = inttoptr i64 %fget240 to ptr, !dbg !249
  %call242 = call ptr @escape_html(ptr %a.ptr241), !dbg !249
  %r.nat243 = ptrtoint ptr %call242 to i64, !dbg !249
  %e_ex = alloca i64, align 8, !dbg !249
  store i64 %r.nat243, ptr %e_ex, align 8, !dbg !249
    #dbg_declare(ptr %e_ex, !207, !DIExpression(), !250)
  %out244 = load ptr, ptr %out, align 8, !dbg !251
  %concat245 = call ptr @__vela_string_concat(ptr %out244, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !251
  %concat.i64246 = ptrtoint ptr %concat245 to i64, !dbg !251
  %concat247 = call ptr @__vela_string_concat(i64 %concat.i64246, i64 %r.nat243), !dbg !251
  %concat.i64248 = ptrtoint ptr %concat247 to i64, !dbg !251
  %concat249 = call ptr @__vela_string_concat(i64 %concat.i64248, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !251
  %concat.i64250 = ptrtoint ptr %concat249 to i64, !dbg !251
  store i64 %concat.i64250, ptr %out, align 8, !dbg !251
  br label %merge236, !dbg !251

else235:                                          ; preds = %and.merge
  br label %merge236, !dbg !251

merge236:                                         ; preds = %else235, %then234
  %ifval251 = phi i64 [ %concat.i64250, %then234 ], [ 0, %else235 ], !dbg !251
  %out252 = load ptr, ptr %out, align 8, !dbg !228
  %concat253 = call ptr @__vela_string_concat(ptr %out252, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !228
  %concat.i64254 = ptrtoint ptr %concat253 to i64, !dbg !228
  store i64 %concat.i64254, ptr %out, align 8, !dbg !228
  br label %merge41, !dbg !228
}

define ptr @generate_index_page(ptr %0, ptr %1) !dbg !252 {
entry:
  %index = alloca ptr, align 8, !dbg !221
  store ptr %0, ptr %index, align 8, !dbg !221
  %config = alloca ptr, align 8, !dbg !221
  store ptr %1, ptr %config, align 8, !dbg !221
  %config1 = load ptr, ptr %config, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !221
  %output_format = load i64, ptr %field, align 8, !dbg !221
  %eq = icmp eq i64 %output_format, 1, !dbg !221
  %eq.i64 = zext i1 %eq to i64, !dbg !221
  %cond = trunc i64 %eq.i64 to i1, !dbg !221
  br i1 %cond, label %then, label %else, !dbg !221

then:                                             ; preds = %entry
  %index2 = load ptr, ptr %index, align 8, !dbg !253
  %v.i643 = ptrtoint ptr %index2 to i64, !dbg !253
  %config4 = load ptr, ptr %config, align 8, !dbg !253
  %v.i645 = ptrtoint ptr %config4 to i64, !dbg !253
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !253
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !253
  %call = call ptr @gen_index_md(ptr %a.ptr, ptr %a.ptr6), !dbg !253
  %r.nat = ptrtoint ptr %call to i64, !dbg !253
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !253
  ret ptr %ret.ptr, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  %index7 = load ptr, ptr %index, align 8, !dbg !254
  %v.i648 = ptrtoint ptr %index7 to i64, !dbg !254
  %config9 = load ptr, ptr %config, align 8, !dbg !254
  %v.i6410 = ptrtoint ptr %config9 to i64, !dbg !254
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !254
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !254
  %call13 = call ptr @gen_index_html(ptr %a.ptr11, ptr %a.ptr12), !dbg !254
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !254
  %ret.ptr15 = inttoptr i64 %r.nat14 to ptr, !dbg !254
  ret ptr %ret.ptr15, !dbg !254
}

define internal ptr @gen_index_md(ptr %0, ptr %1) !dbg !255 {
entry:
  %index = alloca ptr, align 8, !dbg !254
  store ptr %0, ptr %index, align 8, !dbg !254
  %config = alloca ptr, align 8, !dbg !254
  store ptr %1, ptr %config, align 8, !dbg !254
  %out = alloca ptr, align 8, !dbg !261
  %config1 = load ptr, ptr %config, align 8, !dbg !261
  %field = call i64 @DocConfig.__field_get_project_name(ptr %config1), !dbg !261
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !261
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !261
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !261
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !261
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !261
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !261
  %config4 = load ptr, ptr %config, align 8, !dbg !261
  %field5 = call i64 @DocConfig.__field_get_project_version(ptr %config4), !dbg !261
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !261
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !261
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !261
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !261
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !261
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !261
  store i64 %concat.i6411, ptr %out, align 8, !dbg !261
    #dbg_declare(ptr %out, !257, !DIExpression(), !262)
  %out12 = load ptr, ptr %out, align 8, !dbg !263
  %concat13 = call ptr @__vela_string_concat(ptr %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !263
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !263
  store i64 %concat.i6414, ptr %out, align 8, !dbg !263
  %index15 = load ptr, ptr %index, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %index15 to i64, !dbg !263
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !263
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !263
  %modules = load i64, ptr %field16, align 8, !dbg !263
  %call = call i64 @List.len(i64 %modules), !dbg !263
  %eq = icmp eq i64 %call, 0, !dbg !263
  %eq.i64 = zext i1 %eq to i64, !dbg !263
  %cond = trunc i64 %eq.i64 to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

then:                                             ; preds = %entry
  %out17 = load ptr, ptr %out, align 8, !dbg !264
  %concat18 = call ptr @__vela_string_concat(ptr %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !264
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !264
  store i64 %concat.i6419, ptr %out, align 8, !dbg !264
  %out20 = load ptr, ptr %out, align 8, !dbg !265
  %v.i6421 = ptrtoint ptr %out20 to i64, !dbg !265
  %ret.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !265
  ret ptr %ret.ptr, !dbg !265

else:                                             ; preds = %entry
  br label %merge, !dbg !265

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !266
  store i64 0, ptr %i, align 8, !dbg !266
    #dbg_declare(ptr %i, !258, !DIExpression(), !267)
  br label %while.cond, !dbg !268

while.cond:                                       ; preds = %while.body, %merge
  %i22 = load i64, ptr %i, align 8, !dbg !268
  %index23 = load ptr, ptr %index, align 8, !dbg !268
  %v.i6424 = ptrtoint ptr %index23 to i64, !dbg !268
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !268
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !268
  %modules27 = load i64, ptr %field26, align 8, !dbg !268
  %call28 = call i64 @List.len(i64 %modules27), !dbg !268
  %lt = icmp slt i64 %i22, %call28, !dbg !268
  %lt.i64 = zext i1 %lt to i64, !dbg !268
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !268
  br i1 %cond29, label %while.body, label %while.end, !dbg !268

while.body:                                       ; preds = %while.cond
  %index30 = load ptr, ptr %index, align 8, !dbg !269
  %v.i6431 = ptrtoint ptr %index30 to i64, !dbg !269
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !269
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !269
  %modules34 = load i64, ptr %field33, align 8, !dbg !269
  %i35 = load i64, ptr %i, align 8, !dbg !269
  %idx = call i64 @List.__index(i64 %modules34, i64 %i35), !dbg !269
  %m = alloca i64, align 8, !dbg !269
  store i64 %idx, ptr %m, align 8, !dbg !269
    #dbg_declare(ptr %m, !259, !DIExpression(), !270)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !271
  %fget = call i64 @DocModule.__field_get_symbols(ptr %f.ptr), !dbg !271
  %call36 = call i64 @List.len(i64 %fget), !dbg !271
  %sym_count = alloca i64, align 8, !dbg !271
  store i64 %call36, ptr %sym_count, align 8, !dbg !271
    #dbg_declare(ptr %sym_count, !260, !DIExpression(), !272)
  %out37 = load ptr, ptr %out, align 8, !dbg !273
  %concat38 = call ptr @__vela_string_concat(ptr %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !273
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !273
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !273
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !273
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !273
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !273
  %istr44 = call ptr @__vela_i64_to_string(i64 %call36), !dbg !273
  %istr.i6445 = ptrtoint ptr %istr44 to i64, !dbg !273
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 %istr.i6445), !dbg !273
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !273
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !273
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !273
  store i64 %concat.i6449, ptr %out, align 8, !dbg !273
  %i50 = load i64, ptr %i, align 8, !dbg !274
  %add = add i64 %i50, 1, !dbg !274
  store i64 %add, ptr %i, align 8, !dbg !274
  br label %while.cond, !dbg !274

while.end:                                        ; preds = %while.cond
  %out51 = load ptr, ptr %out, align 8, !dbg !275
  %concat52 = call ptr @__vela_string_concat(ptr %out51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !275
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !275
  %index54 = load ptr, ptr %index, align 8, !dbg !275
  %field55 = call i64 @DocIndex.__field_get_total_symbols(ptr %index54), !dbg !275
  %istr56 = call ptr @__vela_i64_to_string(i64 %field55), !dbg !275
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !275
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 %istr.i6457), !dbg !275
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !275
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !275
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !275
  store i64 %concat.i6461, ptr %out, align 8, !dbg !275
  %out62 = load ptr, ptr %out, align 8, !dbg !276
  %v.i6463 = ptrtoint ptr %out62 to i64, !dbg !276
  %ret.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !276
  ret ptr %ret.ptr64, !dbg !276
}

define internal ptr @gen_index_html(ptr %0, ptr %1) !dbg !277 {
entry:
  %index = alloca ptr, align 8, !dbg !276
  store ptr %0, ptr %index, align 8, !dbg !276
  %config = alloca ptr, align 8, !dbg !276
  store ptr %1, ptr %config, align 8, !dbg !276
  %config1 = load ptr, ptr %config, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !286
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !286
  %project_name = load i64, ptr %field, align 8, !dbg !286
  %a.ptr = inttoptr i64 %project_name to ptr, !dbg !286
  %call = call ptr @escape_html(ptr %a.ptr), !dbg !286
  %r.nat = ptrtoint ptr %call to i64, !dbg !286
  %e_proj = alloca i64, align 8, !dbg !286
  store i64 %r.nat, ptr %e_proj, align 8, !dbg !286
    #dbg_declare(ptr %e_proj, !279, !DIExpression(), !287)
  %config2 = load ptr, ptr %config, align 8, !dbg !288
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !288
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !288
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !288
  %project_version = load i64, ptr %field5, align 8, !dbg !288
  %a.ptr6 = inttoptr i64 %project_version to ptr, !dbg !288
  %call7 = call ptr @escape_html(ptr %a.ptr6), !dbg !288
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !288
  %e_ver = alloca i64, align 8, !dbg !288
  store i64 %r.nat8, ptr %e_ver, align 8, !dbg !288
    #dbg_declare(ptr %e_ver, !280, !DIExpression(), !289)
  %out = alloca ptr, align 8, !dbg !290
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 %r.nat), !dbg !290
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !290
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !290
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !290
  store i64 %concat.i6410, ptr %out, align 8, !dbg !290
    #dbg_declare(ptr %out, !281, !DIExpression(), !291)
  %out11 = load ptr, ptr %out, align 8, !dbg !292
  %concat12 = call ptr @__vela_string_concat(ptr %out11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !292
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !292
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %r.nat), !dbg !292
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !292
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !292
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !292
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.nat8), !dbg !292
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !292
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !292
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !292
  store i64 %concat.i6421, ptr %out, align 8, !dbg !292
  %out22 = load ptr, ptr %out, align 8, !dbg !293
  %concat23 = call ptr @__vela_string_concat(ptr %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !293
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !293
  store i64 %concat.i6424, ptr %out, align 8, !dbg !293
  %i = alloca i64, align 8, !dbg !294
  store i64 0, ptr %i, align 8, !dbg !294
    #dbg_declare(ptr %i, !282, !DIExpression(), !295)
  br label %while.cond, !dbg !296

while.cond:                                       ; preds = %while.body, %entry
  %i25 = load i64, ptr %i, align 8, !dbg !296
  %index26 = load ptr, ptr %index, align 8, !dbg !296
  %v.i6427 = ptrtoint ptr %index26 to i64, !dbg !296
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !296
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !296
  %modules = load i64, ptr %field29, align 8, !dbg !296
  %call30 = call i64 @List.len(i64 %modules), !dbg !296
  %lt = icmp slt i64 %i25, %call30, !dbg !296
  %lt.i64 = zext i1 %lt to i64, !dbg !296
  %cond = trunc i64 %lt.i64 to i1, !dbg !296
  br i1 %cond, label %while.body, label %while.end, !dbg !296

while.body:                                       ; preds = %while.cond
  %index31 = load ptr, ptr %index, align 8, !dbg !297
  %v.i6432 = ptrtoint ptr %index31 to i64, !dbg !297
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !297
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !297
  %modules35 = load i64, ptr %field34, align 8, !dbg !297
  %i36 = load i64, ptr %i, align 8, !dbg !297
  %idx = call i64 @List.__index(i64 %modules35, i64 %i36), !dbg !297
  %m = alloca i64, align 8, !dbg !297
  store i64 %idx, ptr %m, align 8, !dbg !297
    #dbg_declare(ptr %m, !283, !DIExpression(), !298)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !299
  %fget = call i64 @DocModule.__field_get_name(ptr %f.ptr), !dbg !299
  %a.ptr37 = inttoptr i64 %fget to ptr, !dbg !299
  %call38 = call ptr @escape_html(ptr %a.ptr37), !dbg !299
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !299
  %e_mname = alloca i64, align 8, !dbg !299
  store i64 %r.nat39, ptr %e_mname, align 8, !dbg !299
    #dbg_declare(ptr %e_mname, !284, !DIExpression(), !300)
  %f.ptr40 = inttoptr i64 %idx to ptr, !dbg !301
  %fget41 = call i64 @DocModule.__field_get_symbols(ptr %f.ptr40), !dbg !301
  %call42 = call i64 @List.len(i64 %fget41), !dbg !301
  %sym_count = alloca i64, align 8, !dbg !301
  store i64 %call42, ptr %sym_count, align 8, !dbg !301
    #dbg_declare(ptr %sym_count, !285, !DIExpression(), !302)
  %out43 = load ptr, ptr %out, align 8, !dbg !303
  %concat44 = call ptr @__vela_string_concat(ptr %out43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !303
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !303
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 %r.nat39), !dbg !303
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !303
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !303
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !303
  %istr = call ptr @__vela_i64_to_string(i64 %call42), !dbg !303
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !303
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 %istr.i64), !dbg !303
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !303
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !303
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !303
  store i64 %concat.i6453, ptr %out, align 8, !dbg !303
  %i54 = load i64, ptr %i, align 8, !dbg !304
  %add = add i64 %i54, 1, !dbg !304
  store i64 %add, ptr %i, align 8, !dbg !304
  br label %while.cond, !dbg !304

while.end:                                        ; preds = %while.cond
  %out55 = load ptr, ptr %out, align 8, !dbg !305
  %concat56 = call ptr @__vela_string_concat(ptr %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !305
  %index58 = load ptr, ptr %index, align 8, !dbg !305
  %field59 = call i64 @DocIndex.__field_get_total_symbols(ptr %index58), !dbg !305
  %istr60 = call ptr @__vela_i64_to_string(i64 %field59), !dbg !305
  %istr.i6461 = ptrtoint ptr %istr60 to i64, !dbg !305
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 %istr.i6461), !dbg !305
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !305
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !305
  store i64 %concat.i6465, ptr %out, align 8, !dbg !305
  %out66 = load ptr, ptr %out, align 8, !dbg !306
  %concat67 = call ptr @__vela_string_concat(ptr %out66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !306
  store i64 %concat.i6468, ptr %out, align 8, !dbg !306
  %out69 = load ptr, ptr %out, align 8, !dbg !307
  %v.i6470 = ptrtoint ptr %out69 to i64, !dbg !307
  %ret.ptr = inttoptr i64 %v.i6470 to ptr, !dbg !307
  ret ptr %ret.ptr, !dbg !307
}

declare ptr @__vela_i64_to_string(i64)

define ptr @validate_doc_config(ptr %0) !dbg !308 {
entry:
  %config = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %config, align 8, !dbg !307
  %config1 = load ptr, ptr %config, align 8, !dbg !307
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !307
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !307
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !307
  %output_dir = load i64, ptr %field, align 8, !dbg !307
  %call = call i64 @len(i64 %output_dir), !dbg !307
  %eq = icmp eq i64 %call, 0, !dbg !307
  %eq.i64 = zext i1 %eq to i64, !dbg !307
  %cond = trunc i64 %eq.i64 to i1, !dbg !307
  br i1 %cond, label %then, label %else, !dbg !307

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr), !dbg !309

else:                                             ; preds = %entry
  br label %merge, !dbg !309

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !309
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !309
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !309
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !309
  %output_format = load i64, ptr %field5, align 8, !dbg !309
  %ne = icmp ne i64 %output_format, 0, !dbg !309
  %ne.i64 = zext i1 %ne to i64, !dbg !309
  %and.l = trunc i64 %ne.i64 to i1, !dbg !309
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !309

and.rhs:                                          ; preds = %merge
  %config6 = load ptr, ptr %config, align 8, !dbg !309
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !309
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !309
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !309
  %output_format10 = load i64, ptr %field9, align 8, !dbg !309
  %ne11 = icmp ne i64 %output_format10, 1, !dbg !309
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !309
  %and.r = trunc i64 %ne.i6412 to i1, !dbg !309
  br label %and.merge, !dbg !309

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i6412, %and.rhs ], !dbg !309
  %cond13 = trunc i64 %and to i1, !dbg !309
  br i1 %cond13, label %then14, label %else15, !dbg !309

then14:                                           ; preds = %and.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr), !dbg !310

else15:                                           ; preds = %and.merge
  br label %merge16, !dbg !310

merge16:                                          ; preds = %else15
  %config17 = load ptr, ptr %config, align 8, !dbg !310
  %v.i6418 = ptrtoint ptr %config17 to i64, !dbg !310
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !310
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !310
  %project_name = load i64, ptr %field20, align 8, !dbg !310
  %call21 = call i64 @len(i64 %project_name), !dbg !310
  %eq22 = icmp eq i64 %call21, 0, !dbg !310
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !310
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !310
  br i1 %cond24, label %then25, label %else26, !dbg !310

then25:                                           ; preds = %merge16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr), !dbg !311

else26:                                           ; preds = %merge16
  br label %merge27, !dbg !311

merge27:                                          ; preds = %else26
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr), !dbg !312
}

define internal i64 @count_by_doc(ptr %0, i1 %1) !dbg !313 {
entry:
  %index = alloca ptr, align 8, !dbg !312
  store ptr %0, ptr %index, align 8, !dbg !312
  %want_doc = alloca i64, align 8, !dbg !312
  %p.nat = zext i1 %1 to i64, !dbg !312
  store i64 %p.nat, ptr %want_doc, align 8, !dbg !312
  %count = alloca i64, align 8, !dbg !320
  store i64 0, ptr %count, align 8, !dbg !320
    #dbg_declare(ptr %count, !315, !DIExpression(), !321)
  %i = alloca i64, align 8, !dbg !322
  store i64 0, ptr %i, align 8, !dbg !322
    #dbg_declare(ptr %i, !316, !DIExpression(), !323)
  br label %while.cond, !dbg !324

while.cond:                                       ; preds = %while.end5, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !324
  %index2 = load ptr, ptr %index, align 8, !dbg !324
  %v.i64 = ptrtoint ptr %index2 to i64, !dbg !324
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !324
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !324
  %modules = load i64, ptr %field, align 8, !dbg !324
  %call = call i64 @List.len(i64 %modules), !dbg !324
  %lt = icmp slt i64 %i1, %call, !dbg !324
  %lt.i64 = zext i1 %lt to i64, !dbg !324
  %cond = trunc i64 %lt.i64 to i1, !dbg !324
  br i1 %cond, label %while.body, label %while.end, !dbg !324

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !325
  store i64 0, ptr %j, align 8, !dbg !325
    #dbg_declare(ptr %j, !317, !DIExpression(), !326)
  br label %while.cond3, !dbg !327

while.end:                                        ; preds = %while.cond
  %count47 = load i64, ptr %count, align 8, !dbg !328
  ret i64 %count47, !dbg !328

while.cond3:                                      ; preds = %merge, %while.body
  %j6 = load i64, ptr %j, align 8, !dbg !327
  %index7 = load ptr, ptr %index, align 8, !dbg !327
  %v.i648 = ptrtoint ptr %index7 to i64, !dbg !327
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !327
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !327
  %modules11 = load i64, ptr %field10, align 8, !dbg !327
  %i12 = load i64, ptr %i, align 8, !dbg !327
  %idx = call i64 @List.__index(i64 %modules11, i64 %i12), !dbg !327
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !327
  %fget = call i64 @DocModule.__field_get_symbols(ptr %f.ptr), !dbg !327
  %call13 = call i64 @List.len(i64 %fget), !dbg !327
  %lt14 = icmp slt i64 %j6, %call13, !dbg !327
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !327
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !327
  br i1 %cond16, label %while.body4, label %while.end5, !dbg !327

while.body4:                                      ; preds = %while.cond3
  %index17 = load ptr, ptr %index, align 8, !dbg !329
  %v.i6418 = ptrtoint ptr %index17 to i64, !dbg !329
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !329
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !329
  %modules21 = load i64, ptr %field20, align 8, !dbg !329
  %i22 = load i64, ptr %i, align 8, !dbg !329
  %idx23 = call i64 @List.__index(i64 %modules21, i64 %i22), !dbg !329
  %f.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !329
  %fget25 = call i64 @DocModule.__field_get_symbols(ptr %f.ptr24), !dbg !329
  %j26 = load i64, ptr %j, align 8, !dbg !329
  %idx27 = call i64 @List.__index(i64 %fget25, i64 %j26), !dbg !329
  %sym = alloca i64, align 8, !dbg !329
  store i64 %idx27, ptr %sym, align 8, !dbg !329
    #dbg_declare(ptr %sym, !318, !DIExpression(), !330)
  %f.ptr28 = inttoptr i64 %idx27 to ptr, !dbg !331
  %fget29 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr28), !dbg !331
  %f.ptr30 = inttoptr i64 %fget29 to ptr, !dbg !331
  %fget31 = call i64 @DocAnnotation.__field_get_brief(ptr %f.ptr30), !dbg !331
  %call32 = call i64 @List.len(i64 %fget31), !dbg !331
  %gt = icmp sgt i64 %call32, 0, !dbg !331
  %gt.i64 = zext i1 %gt to i64, !dbg !331
  %or.l = trunc i64 %gt.i64 to i1, !dbg !331
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !331

while.end5:                                       ; preds = %while.cond3
  %i45 = load i64, ptr %i, align 8, !dbg !332
  %add46 = add i64 %i45, 1, !dbg !332
  store i64 %add46, ptr %i, align 8, !dbg !332
  br label %while.cond, !dbg !332

or.rhs:                                           ; preds = %while.body4
  %f.ptr33 = inttoptr i64 %idx27 to ptr, !dbg !331
  %fget34 = call i64 @DocSymbol.__field_get_annotation(ptr %f.ptr33), !dbg !331
  %f.ptr35 = inttoptr i64 %fget34 to ptr, !dbg !331
  %fget36 = call i64 @DocAnnotation.__field_get_description(ptr %f.ptr35), !dbg !331
  %call37 = call i64 @List.len(i64 %fget36), !dbg !331
  %gt38 = icmp sgt i64 %call37, 0, !dbg !331
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !331
  br label %or.merge, !dbg !331

or.merge:                                         ; preds = %or.rhs, %while.body4
  %or = phi i64 [ 1, %while.body4 ], [ %gt.i6439, %or.rhs ], !dbg !331
  %has = alloca i64, align 8, !dbg !331
  store i64 %or, ptr %has, align 8, !dbg !331
    #dbg_declare(ptr %has, !319, !DIExpression(), !333)
  %want_doc40 = load i64, ptr %want_doc, align 8, !dbg !331
  %eq = icmp eq i64 %or, %want_doc40, !dbg !331
  %eq.i64 = zext i1 %eq to i64, !dbg !331
  %cond41 = trunc i64 %eq.i64 to i1, !dbg !331
  br i1 %cond41, label %then, label %else, !dbg !331

then:                                             ; preds = %or.merge
  %count42 = load i64, ptr %count, align 8, !dbg !334
  %add = add i64 %count42, 1, !dbg !334
  store i64 %add, ptr %count, align 8, !dbg !334
  br label %merge, !dbg !334

else:                                             ; preds = %or.merge
  br label %merge, !dbg !334

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !334
  %j43 = load i64, ptr %j, align 8, !dbg !335
  %add44 = add i64 %j43, 1, !dbg !335
  store i64 %add44, ptr %j, align 8, !dbg !335
  br label %while.cond3, !dbg !335
}

define i64 @count_documented(ptr %0) !dbg !336 {
entry:
  %index = alloca ptr, align 8, !dbg !328
  store ptr %0, ptr %index, align 8, !dbg !328
  %index1 = load ptr, ptr %index, align 8, !dbg !337
  %v.i64 = ptrtoint ptr %index1 to i64, !dbg !337
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !337
  %call = call i64 @count_by_doc(ptr %a.ptr, i1 true), !dbg !337
  ret i64 %call, !dbg !337
}

define i64 @count_undocumented(ptr %0) !dbg !338 {
entry:
  %index = alloca ptr, align 8, !dbg !337
  store ptr %0, ptr %index, align 8, !dbg !337
  %index1 = load ptr, ptr %index, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %index1 to i64, !dbg !339
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !339
  %call = call i64 @count_by_doc(ptr %a.ptr, i1 false), !dbg !339
  ret i64 %call, !dbg !339
}

define internal ptr @make_sym(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !340 {
entry:
  %name = alloca ptr, align 8, !dbg !339
  store ptr %0, ptr %name, align 8, !dbg !339
  %kind = alloca i64, align 8, !dbg !339
  store i64 %1, ptr %kind, align 8, !dbg !339
  %vis = alloca ptr, align 8, !dbg !339
  store ptr %2, ptr %vis, align 8, !dbg !339
  %brief = alloca ptr, align 8, !dbg !339
  store ptr %3, ptr %brief, align 8, !dbg !339
  %ann = alloca ptr, align 8, !dbg !343
  %call = call ptr @create_doc_annotation(), !dbg !343
  %r.nat = ptrtoint ptr %call to i64, !dbg !343
  store i64 %r.nat, ptr %ann, align 8, !dbg !343
    #dbg_declare(ptr %ann, !342, !DIExpression(), !344)
  %brief1 = load ptr, ptr %brief, align 8, !dbg !345
  %v.i64 = ptrtoint ptr %brief1 to i64, !dbg !345
  %ann2 = load ptr, ptr %ann, align 8, !dbg !345
  %v.i643 = ptrtoint ptr %ann2 to i64, !dbg !345
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !345
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !345
  store i64 %v.i64, ptr %field, align 8, !dbg !345
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !346
  %name4 = load ptr, ptr %name, align 8, !dbg !346
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !346
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !346
  store i64 %v.i645, ptr %field6, align 8, !dbg !346
  %kind7 = load i64, ptr %kind, align 8, !dbg !346
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !346
  store i64 %kind7, ptr %field8, align 8, !dbg !346
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !346
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !346
  %vis10 = load ptr, ptr %vis, align 8, !dbg !346
  %v.i6411 = ptrtoint ptr %vis10 to i64, !dbg !346
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !346
  store i64 %v.i6411, ptr %field12, align 8, !dbg !346
  %ann13 = load ptr, ptr %ann, align 8, !dbg !346
  %v.i6414 = ptrtoint ptr %ann13 to i64, !dbg !346
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !346
  store i64 %v.i6414, ptr %field15, align 8, !dbg !346
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !346
  store i64 1, ptr %field16, align 8, !dbg !346
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !346
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !346
  ret ptr %ret.ptr, !dbg !346
}

define internal ptr @make_module(ptr %0) !dbg !347 {
entry:
  %name = alloca ptr, align 8, !dbg !346
  store ptr %0, ptr %name, align 8, !dbg !346
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %name1 = load ptr, ptr %name, align 8, !dbg !348
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !348
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !348
  store i64 %v.i64, ptr %field, align 8, !dbg !348
  %name2 = load ptr, ptr %name, align 8, !dbg !348
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !348
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !348
  store i64 %v.i643, ptr %field4, align 8, !dbg !348
  %call = call i64 @List.new(), !dbg !348
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !348
  store i64 %call, ptr %field5, align 8, !dbg !348
  %call6 = call i64 @List.new(), !dbg !348
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !348
  store i64 %call6, ptr %field7, align 8, !dbg !348
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !348
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !348
  ret ptr %ret.ptr, !dbg !348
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
!9 = !DILocation(line: 5, column: 28, scope: !2)
!10 = !DILocation(line: 6, column: 40, scope: !2)
!11 = !DILocation(line: 7, column: 5, scope: !2)
!12 = !DILocation(line: 7, scope: !2)
!13 = !DILocation(line: 8, column: 5, scope: !2)
!14 = !DILocation(line: 8, scope: !2)
!15 = !DILocation(line: 9, column: 5, scope: !2)
!16 = !DILocation(line: 15, column: 5, scope: !2)
!17 = !DILocation(line: 11, column: 13, scope: !2)
!18 = !DILocation(line: 13, column: 11, scope: !2)
!19 = distinct !DISubprogram(name: "trim_leading", linkageName: "trim_leading", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "i", scope: !19, file: !1, line: 18, type: !7)
!22 = !DILocalVariable(name: "b", scope: !19, file: !1, line: 20, type: !7)
!23 = !DILocation(line: 18, column: 5, scope: !19)
!24 = !DILocation(line: 18, scope: !19)
!25 = !DILocation(line: 19, column: 5, scope: !19)
!26 = !DILocation(line: 20, column: 9, scope: !19)
!27 = !DILocation(line: 20, scope: !19)
!28 = !DILocation(line: 24, column: 5, scope: !19)
!29 = !DILocation(line: 21, column: 33, scope: !19)
!30 = !DILocation(line: 22, column: 11, scope: !19)
!31 = distinct !DISubprogram(name: "escape_html", linkageName: "escape_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35}
!33 = !DILocalVariable(name: "out", scope: !31, file: !1, line: 27, type: !7)
!34 = !DILocalVariable(name: "i", scope: !31, file: !1, line: 28, type: !7)
!35 = !DILocalVariable(name: "b", scope: !31, file: !1, line: 30, type: !7)
!36 = !DILocation(line: 27, column: 5, scope: !31)
!37 = !DILocation(line: 27, scope: !31)
!38 = !DILocation(line: 28, column: 5, scope: !31)
!39 = !DILocation(line: 28, scope: !31)
!40 = !DILocation(line: 29, column: 5, scope: !31)
!41 = !DILocation(line: 30, column: 9, scope: !31)
!42 = !DILocation(line: 30, scope: !31)
!43 = !DILocation(line: 38, column: 5, scope: !31)
!44 = !DILocation(line: 31, column: 26, scope: !31)
!45 = !DILocation(line: 35, column: 20, scope: !31)
!46 = !DILocation(line: 36, column: 11, scope: !31)
!47 = !DILocation(line: 32, column: 31, scope: !31)
!48 = !DILocation(line: 33, column: 31, scope: !31)
!49 = !DILocation(line: 34, column: 31, scope: !31)
!50 = distinct !DISubprogram(name: "extract_value_at", linkageName: "extract_value_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53}
!52 = !DILocalVariable(name: "s", scope: !50, file: !1, line: 41, type: !7)
!53 = !DILocalVariable(name: "e", scope: !50, file: !1, line: 44, type: !7)
!54 = !DILocation(line: 41, column: 5, scope: !50)
!55 = !DILocation(line: 41, scope: !50)
!56 = !DILocation(line: 42, column: 5, scope: !50)
!57 = !DILocation(line: 53, column: 5, scope: !50)
!58 = !DILocation(line: 44, column: 13, scope: !50)
!59 = !DILocation(line: 44, scope: !50)
!60 = !DILocation(line: 45, column: 13, scope: !50)
!61 = !DILocation(line: 49, column: 13, scope: !50)
!62 = !DILocation(line: 51, column: 11, scope: !50)
!63 = !DILocation(line: 46, column: 35, scope: !50)
!64 = !DILocation(line: 47, column: 19, scope: !50)
!65 = distinct !DISubprogram(name: "find_field", linkageName: "find_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68}
!67 = !DILocalVariable(name: "limit", scope: !65, file: !1, line: 57, type: !7)
!68 = !DILocalVariable(name: "pos", scope: !65, file: !1, line: 58, type: !7)
!69 = !DILocation(line: 56, column: 32, scope: !65)
!70 = !DILocation(line: 57, column: 5, scope: !65)
!71 = !DILocation(line: 57, scope: !65)
!72 = !DILocation(line: 58, column: 5, scope: !65)
!73 = !DILocation(line: 58, scope: !65)
!74 = !DILocation(line: 59, column: 5, scope: !65)
!75 = !DILocation(line: 65, column: 5, scope: !65)
!76 = !DILocation(line: 61, column: 13, scope: !65)
!77 = !DILocation(line: 63, column: 13, scope: !65)
!78 = distinct !DISubprogram(name: "create_doc_config", linkageName: "create_doc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 105, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "create_doc_index", linkageName: "create_doc_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 115, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "create_doc_annotation", linkageName: "create_doc_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 121, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "parse_doc_annotation", linkageName: "parse_doc_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "ann", scope: !84, file: !1, line: 134, type: !7)
!87 = !DILocalVariable(name: "val", scope: !84, file: !1, line: 152, type: !7)
!88 = !DILocation(line: 134, column: 5, scope: !84)
!89 = !DILocation(line: 134, scope: !84)
!90 = !DILocation(line: 135, column: 25, scope: !84)
!91 = !DILocation(line: 137, column: 19, scope: !84)
!92 = !DILocation(line: 140, column: 25, scope: !84)
!93 = !DILocation(line: 143, column: 21, scope: !84)
!94 = !DILocation(line: 146, column: 26, scope: !84)
!95 = !DILocation(line: 149, column: 25, scope: !84)
!96 = !DILocation(line: 152, column: 9, scope: !84)
!97 = !DILocation(line: 152, scope: !84)
!98 = !DILocation(line: 153, column: 43, scope: !84)
!99 = !DILocation(line: 156, column: 28, scope: !84)
!100 = !DILocation(line: 159, column: 27, scope: !84)
!101 = !DILocation(line: 161, column: 5, scope: !84)
!102 = distinct !DISubprogram(name: "extract_doc_comment", linkageName: "extract_doc_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104}
!104 = !DILocalVariable(name: "trimmed", scope: !102, file: !1, line: 164, type: !7)
!105 = !DILocation(line: 164, column: 5, scope: !102)
!106 = !DILocation(line: 164, scope: !102)
!107 = !DILocation(line: 165, column: 42, scope: !102)
!108 = !DILocation(line: 166, column: 29, scope: !102)
!109 = !DILocation(line: 168, column: 9, scope: !102)
!110 = !DILocation(line: 170, column: 5, scope: !102)
!111 = distinct !DISubprogram(name: "add_symbol", linkageName: "add_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116, !117}
!113 = !DILocalVariable(name: "found", scope: !111, file: !1, line: 173, type: !7)
!114 = !DILocalVariable(name: "new_modules", scope: !111, file: !1, line: 174, type: !7)
!115 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 175, type: !7)
!116 = !DILocalVariable(name: "m", scope: !111, file: !1, line: 177, type: !7)
!117 = !DILocalVariable(name: "m", scope: !111, file: !1, line: 186, type: !7)
!118 = !DILocation(line: 173, column: 5, scope: !111)
!119 = !DILocation(line: 173, scope: !111)
!120 = !DILocation(line: 174, column: 5, scope: !111)
!121 = !DILocation(line: 174, scope: !111)
!122 = !DILocation(line: 175, column: 5, scope: !111)
!123 = !DILocation(line: 175, scope: !111)
!124 = !DILocation(line: 176, column: 5, scope: !111)
!125 = !DILocation(line: 177, column: 9, scope: !111)
!126 = !DILocation(line: 177, scope: !111)
!127 = !DILocation(line: 183, column: 11, scope: !111)
!128 = !DILocation(line: 180, column: 19, scope: !111)
!129 = !DILocation(line: 186, column: 9, scope: !111)
!130 = !DILocation(line: 186, scope: !111)
!131 = !DILocation(line: 195, column: 19, scope: !111)
!132 = !DILocation(line: 196, column: 25, scope: !111)
!133 = distinct !DISubprogram(name: "symbol_kind_name", linkageName: "symbol_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 199, column: 20, scope: !133)
!135 = !DILocation(line: 200, column: 20, scope: !133)
!136 = !DILocation(line: 201, column: 20, scope: !133)
!137 = !DILocation(line: 202, column: 20, scope: !133)
!138 = !DILocation(line: 203, column: 20, scope: !133)
!139 = !DILocation(line: 204, column: 5, scope: !133)
!140 = distinct !DISubprogram(name: "format_function_signature", linkageName: "format_function_signature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 207, column: 24, scope: !140)
!142 = !DILocation(line: 208, column: 5, scope: !140)
!143 = distinct !DISubprogram(name: "format_type_signature", linkageName: "format_type_signature", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "kname", scope: !143, file: !1, line: 214, type: !7)
!146 = !DILocation(line: 211, column: 24, scope: !143)
!147 = !DILocation(line: 212, column: 24, scope: !143)
!148 = !DILocation(line: 213, column: 24, scope: !143)
!149 = !DILocation(line: 214, column: 5, scope: !143)
!150 = !DILocation(line: 214, scope: !143)
!151 = !DILocation(line: 215, column: 5, scope: !143)
!152 = distinct !DISubprogram(name: "should_include", linkageName: "should_include", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 219, column: 9, scope: !152)
!154 = !DILocation(line: 221, column: 5, scope: !152)
!155 = distinct !DISubprogram(name: "generate_markdown", linkageName: "generate_markdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159, !160, !161, !162}
!157 = !DILocalVariable(name: "out", scope: !155, file: !1, line: 224, type: !7)
!158 = !DILocalVariable(name: "i", scope: !155, file: !1, line: 229, type: !7)
!159 = !DILocalVariable(name: "sym", scope: !155, file: !1, line: 231, type: !7)
!160 = !DILocalVariable(name: "kname", scope: !155, file: !1, line: 233, type: !7)
!161 = !DILocalVariable(name: "sig", scope: !155, file: !1, line: 238, type: !7)
!162 = !DILocalVariable(name: "tsig", scope: !155, file: !1, line: 242, type: !7)
!163 = !DILocation(line: 224, column: 5, scope: !155)
!164 = !DILocation(line: 224, scope: !155)
!165 = !DILocation(line: 226, column: 13, scope: !155)
!166 = !DILocation(line: 227, column: 9, scope: !155)
!167 = !DILocation(line: 229, column: 5, scope: !155)
!168 = !DILocation(line: 229, scope: !155)
!169 = !DILocation(line: 230, column: 5, scope: !155)
!170 = !DILocation(line: 231, column: 9, scope: !155)
!171 = !DILocation(line: 231, scope: !155)
!172 = !DILocation(line: 262, column: 5, scope: !155)
!173 = !DILocation(line: 233, column: 13, scope: !155)
!174 = !DILocation(line: 233, scope: !155)
!175 = !DILocation(line: 234, column: 17, scope: !155)
!176 = !DILocation(line: 258, column: 17, scope: !155)
!177 = !DILocation(line: 260, column: 11, scope: !155)
!178 = !DILocation(line: 235, column: 53, scope: !155)
!179 = !DILocation(line: 236, column: 59, scope: !155)
!180 = !DILocation(line: 238, column: 17, scope: !155)
!181 = !DILocation(line: 238, scope: !155)
!182 = !DILocation(line: 239, column: 21, scope: !155)
!183 = !DILocation(line: 242, column: 17, scope: !155)
!184 = !DILocation(line: 242, scope: !155)
!185 = !DILocation(line: 243, column: 21, scope: !155)
!186 = !DILocation(line: 245, column: 60, scope: !155)
!187 = !DILocation(line: 246, column: 59, scope: !155)
!188 = !DILocation(line: 248, column: 21, scope: !155)
!189 = !DILocation(line: 252, column: 21, scope: !155)
!190 = !DILocation(line: 250, column: 25, scope: !155)
!191 = !DILocation(line: 255, column: 21, scope: !155)
!192 = !DILocation(line: 257, column: 61, scope: !155)
!193 = distinct !DISubprogram(name: "generate_html", linkageName: "generate_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207}
!195 = !DILocalVariable(name: "out", scope: !193, file: !1, line: 265, type: !7)
!196 = !DILocalVariable(name: "i", scope: !193, file: !1, line: 271, type: !7)
!197 = !DILocalVariable(name: "q", scope: !193, file: !1, line: 272, type: !7)
!198 = !DILocalVariable(name: "sym", scope: !193, file: !1, line: 276, type: !7)
!199 = !DILocalVariable(name: "kname", scope: !193, file: !1, line: 278, type: !7)
!200 = !DILocalVariable(name: "e_name", scope: !193, file: !1, line: 280, type: !7)
!201 = !DILocalVariable(name: "e_brief", scope: !193, file: !1, line: 283, type: !7)
!202 = !DILocalVariable(name: "e_desc", scope: !193, file: !1, line: 287, type: !7)
!203 = !DILocalVariable(name: "sig", scope: !193, file: !1, line: 291, type: !7)
!204 = !DILocalVariable(name: "e_sig", scope: !193, file: !1, line: 292, type: !7)
!205 = !DILocalVariable(name: "e_ret", scope: !193, file: !1, line: 296, type: !7)
!206 = !DILocalVariable(name: "e_dep", scope: !193, file: !1, line: 302, type: !7)
!207 = !DILocalVariable(name: "e_ex", scope: !193, file: !1, line: 308, type: !7)
!208 = !DILocation(line: 265, column: 5, scope: !193)
!209 = !DILocation(line: 265, scope: !193)
!210 = !DILocation(line: 266, column: 9, scope: !193)
!211 = !DILocation(line: 268, column: 13, scope: !193)
!212 = !DILocation(line: 269, column: 9, scope: !193)
!213 = !DILocation(line: 271, column: 5, scope: !193)
!214 = !DILocation(line: 271, scope: !193)
!215 = !DILocation(line: 272, column: 5, scope: !193)
!216 = !DILocation(line: 272, scope: !193)
!217 = !DILocation(line: 275, column: 5, scope: !193)
!218 = !DILocation(line: 276, column: 9, scope: !193)
!219 = !DILocation(line: 276, scope: !193)
!220 = !DILocation(line: 315, column: 9, scope: !193)
!221 = !DILocation(line: 316, column: 5, scope: !193)
!222 = !DILocation(line: 278, column: 13, scope: !193)
!223 = !DILocation(line: 278, scope: !193)
!224 = !DILocation(line: 279, column: 17, scope: !193)
!225 = !DILocation(line: 280, column: 13, scope: !193)
!226 = !DILocation(line: 280, scope: !193)
!227 = !DILocation(line: 281, column: 17, scope: !193)
!228 = !DILocation(line: 311, column: 17, scope: !193)
!229 = !DILocation(line: 313, column: 11, scope: !193)
!230 = !DILocation(line: 283, column: 17, scope: !193)
!231 = !DILocation(line: 283, scope: !193)
!232 = !DILocation(line: 284, column: 21, scope: !193)
!233 = !DILocation(line: 287, column: 17, scope: !193)
!234 = !DILocation(line: 287, scope: !193)
!235 = !DILocation(line: 288, column: 21, scope: !193)
!236 = !DILocation(line: 291, column: 17, scope: !193)
!237 = !DILocation(line: 291, scope: !193)
!238 = !DILocation(line: 292, column: 17, scope: !193)
!239 = !DILocation(line: 292, scope: !193)
!240 = !DILocation(line: 293, column: 21, scope: !193)
!241 = !DILocation(line: 296, column: 17, scope: !193)
!242 = !DILocation(line: 296, scope: !193)
!243 = !DILocation(line: 297, column: 21, scope: !193)
!244 = !DILocation(line: 300, column: 21, scope: !193)
!245 = !DILocation(line: 305, column: 21, scope: !193)
!246 = !DILocation(line: 302, column: 21, scope: !193)
!247 = !DILocation(line: 302, scope: !193)
!248 = !DILocation(line: 303, column: 25, scope: !193)
!249 = !DILocation(line: 308, column: 17, scope: !193)
!250 = !DILocation(line: 308, scope: !193)
!251 = !DILocation(line: 309, column: 21, scope: !193)
!252 = distinct !DISubprogram(name: "generate_index_page", linkageName: "generate_index_page", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!253 = !DILocation(line: 320, column: 9, scope: !252)
!254 = !DILocation(line: 322, column: 5, scope: !252)
!255 = distinct !DISubprogram(name: "gen_index_md", linkageName: "gen_index_md", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257, !258, !259, !260}
!257 = !DILocalVariable(name: "out", scope: !255, file: !1, line: 325, type: !7)
!258 = !DILocalVariable(name: "i", scope: !255, file: !1, line: 331, type: !7)
!259 = !DILocalVariable(name: "m", scope: !255, file: !1, line: 333, type: !7)
!260 = !DILocalVariable(name: "sym_count", scope: !255, file: !1, line: 334, type: !7)
!261 = !DILocation(line: 325, column: 5, scope: !255)
!262 = !DILocation(line: 325, scope: !255)
!263 = !DILocation(line: 326, column: 9, scope: !255)
!264 = !DILocation(line: 328, column: 13, scope: !255)
!265 = !DILocation(line: 329, column: 9, scope: !255)
!266 = !DILocation(line: 331, column: 5, scope: !255)
!267 = !DILocation(line: 331, scope: !255)
!268 = !DILocation(line: 332, column: 5, scope: !255)
!269 = !DILocation(line: 333, column: 9, scope: !255)
!270 = !DILocation(line: 333, scope: !255)
!271 = !DILocation(line: 334, column: 9, scope: !255)
!272 = !DILocation(line: 334, scope: !255)
!273 = !DILocation(line: 335, column: 13, scope: !255)
!274 = !DILocation(line: 336, column: 11, scope: !255)
!275 = !DILocation(line: 338, column: 9, scope: !255)
!276 = !DILocation(line: 339, column: 5, scope: !255)
!277 = distinct !DISubprogram(name: "gen_index_html", linkageName: "gen_index_html", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !278)
!278 = !{!279, !280, !281, !282, !283, !284, !285}
!279 = !DILocalVariable(name: "e_proj", scope: !277, file: !1, line: 342, type: !7)
!280 = !DILocalVariable(name: "e_ver", scope: !277, file: !1, line: 343, type: !7)
!281 = !DILocalVariable(name: "out", scope: !277, file: !1, line: 344, type: !7)
!282 = !DILocalVariable(name: "i", scope: !277, file: !1, line: 347, type: !7)
!283 = !DILocalVariable(name: "m", scope: !277, file: !1, line: 349, type: !7)
!284 = !DILocalVariable(name: "e_mname", scope: !277, file: !1, line: 350, type: !7)
!285 = !DILocalVariable(name: "sym_count", scope: !277, file: !1, line: 351, type: !7)
!286 = !DILocation(line: 342, column: 5, scope: !277)
!287 = !DILocation(line: 342, scope: !277)
!288 = !DILocation(line: 343, column: 5, scope: !277)
!289 = !DILocation(line: 343, scope: !277)
!290 = !DILocation(line: 344, column: 5, scope: !277)
!291 = !DILocation(line: 344, scope: !277)
!292 = !DILocation(line: 345, column: 9, scope: !277)
!293 = !DILocation(line: 346, column: 9, scope: !277)
!294 = !DILocation(line: 347, column: 5, scope: !277)
!295 = !DILocation(line: 347, scope: !277)
!296 = !DILocation(line: 348, column: 5, scope: !277)
!297 = !DILocation(line: 349, column: 9, scope: !277)
!298 = !DILocation(line: 349, scope: !277)
!299 = !DILocation(line: 350, column: 9, scope: !277)
!300 = !DILocation(line: 350, scope: !277)
!301 = !DILocation(line: 351, column: 9, scope: !277)
!302 = !DILocation(line: 351, scope: !277)
!303 = !DILocation(line: 352, column: 13, scope: !277)
!304 = !DILocation(line: 353, column: 11, scope: !277)
!305 = !DILocation(line: 355, column: 9, scope: !277)
!306 = !DILocation(line: 356, column: 9, scope: !277)
!307 = !DILocation(line: 357, column: 5, scope: !277)
!308 = distinct !DISubprogram(name: "validate_doc_config", linkageName: "validate_doc_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!309 = !DILocation(line: 361, column: 9, scope: !308)
!310 = !DILocation(line: 364, column: 9, scope: !308)
!311 = !DILocation(line: 367, column: 9, scope: !308)
!312 = !DILocation(line: 369, column: 5, scope: !308)
!313 = distinct !DISubprogram(name: "count_by_doc", linkageName: "count_by_doc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317, !318, !319}
!315 = !DILocalVariable(name: "count", scope: !313, file: !1, line: 372, type: !7)
!316 = !DILocalVariable(name: "i", scope: !313, file: !1, line: 373, type: !7)
!317 = !DILocalVariable(name: "j", scope: !313, file: !1, line: 375, type: !7)
!318 = !DILocalVariable(name: "sym", scope: !313, file: !1, line: 377, type: !7)
!319 = !DILocalVariable(name: "has", scope: !313, file: !1, line: 378, type: !7)
!320 = !DILocation(line: 372, column: 5, scope: !313)
!321 = !DILocation(line: 372, scope: !313)
!322 = !DILocation(line: 373, column: 5, scope: !313)
!323 = !DILocation(line: 373, scope: !313)
!324 = !DILocation(line: 374, column: 5, scope: !313)
!325 = !DILocation(line: 375, column: 9, scope: !313)
!326 = !DILocation(line: 375, scope: !313)
!327 = !DILocation(line: 376, column: 9, scope: !313)
!328 = !DILocation(line: 384, column: 5, scope: !313)
!329 = !DILocation(line: 377, column: 13, scope: !313)
!330 = !DILocation(line: 377, scope: !313)
!331 = !DILocation(line: 378, column: 13, scope: !313)
!332 = !DILocation(line: 382, column: 11, scope: !313)
!333 = !DILocation(line: 378, scope: !313)
!334 = !DILocation(line: 379, column: 40, scope: !313)
!335 = !DILocation(line: 380, column: 15, scope: !313)
!336 = distinct !DISubprogram(name: "count_documented", linkageName: "count_documented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!337 = !DILocation(line: 386, column: 49, scope: !336)
!338 = distinct !DISubprogram(name: "count_undocumented", linkageName: "count_undocumented", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!339 = !DILocation(line: 387, column: 51, scope: !338)
!340 = distinct !DISubprogram(name: "make_sym", linkageName: "make_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !341)
!341 = !{!342}
!342 = !DILocalVariable(name: "ann", scope: !340, file: !1, line: 389, type: !7)
!343 = !DILocation(line: 389, column: 5, scope: !340)
!344 = !DILocation(line: 389, scope: !340)
!345 = !DILocation(line: 390, column: 15, scope: !340)
!346 = !DILocation(line: 391, column: 5, scope: !340)
!347 = distinct !DISubprogram(name: "make_module", linkageName: "make_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!348 = !DILocation(line: 401, column: 5, scope: !347)

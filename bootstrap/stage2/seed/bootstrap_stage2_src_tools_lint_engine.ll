; ModuleID = 'bootstrap/stage2/src/tools/lint/engine.vl'
source_filename = "bootstrap/stage2/src/tools/lint/engine.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hint\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"info\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"]: \00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"rule\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"col\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.47 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"return \00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"return\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"TODO\00" }>
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"FIXME\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.54 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"TODO/FIXME comment found\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"TODO\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"FIXME\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.58 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"TODO/FIXME comment found\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"//\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"/*\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.63 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"unreachable code after return\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"//\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"/*\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.68 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"trailing whitespace\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"file has \00" }>
@.vstr.70 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c" lines (recommended max 500)\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.72 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" diagnostic(s) found\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare ptr @fmt_dquote_str()

declare ptr @fmt_lbrace_str()

declare ptr @fmt_rbrace_str()

define internal ptr @eng_scat(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @severity_name(i64 %0) !dbg !6 {
entry:
  %sev = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %sev, align 8, !dbg !5
  %sev1 = load i64, ptr %sev, align 8, !dbg !5
  %eq = icmp eq i64 %sev1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !7

else:                                             ; preds = %entry
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %sev2 = load i64, ptr %sev, align 8, !dbg !7
  %eq3 = icmp eq i64 %sev2, 1, !dbg !7
  %eq.i644 = zext i1 %eq3 to i64, !dbg !7
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !7
  br i1 %cond5, label %then6, label %else7, !dbg !7

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !8

else7:                                            ; preds = %merge
  br label %merge8, !dbg !8

merge8:                                           ; preds = %else7
  %sev9 = load i64, ptr %sev, align 8, !dbg !8
  %eq10 = icmp eq i64 %sev9, 2, !dbg !8
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !8
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !8
  br i1 %cond12, label %then13, label %else14, !dbg !8

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !9

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !9

merge15:                                          ; preds = %else14
  %sev16 = load i64, ptr %sev, align 8, !dbg !9
  %eq17 = icmp eq i64 %sev16, 3, !dbg !9
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !9
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !9
  br i1 %cond19, label %then20, label %else21, !dbg !9

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !10

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define internal void @emit_text(ptr %0, i64 %1, i64 %2, i64 %3, ptr %4, ptr %5) !dbg !12 {
entry:
  %file = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %file, align 8, !dbg !11
  %line = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %line, align 8, !dbg !11
  %col = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %col, align 8, !dbg !11
  %sev = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %sev, align 8, !dbg !11
  %rule = alloca ptr, align 8, !dbg !11
  store ptr %4, ptr %rule, align 8, !dbg !11
  %msg = alloca ptr, align 8, !dbg !11
  store ptr %5, ptr %msg, align 8, !dbg !11
  %out = alloca ptr, align 8, !dbg !16
  %file1 = load ptr, ptr %file, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %file1 to i64, !dbg !16
  store i64 %v.i64, ptr %out, align 8, !dbg !16
    #dbg_declare(ptr %out, !14, !DIExpression(), !17)
  %out2 = load ptr, ptr %out, align 8, !dbg !18
  %v.i643 = ptrtoint ptr %out2 to i64, !dbg !18
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !18
  %call = call ptr @eng_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !18
  %r.i64 = ptrtoint ptr %call to i64, !dbg !18
  store i64 %r.i64, ptr %out, align 8, !dbg !18
  %out4 = load ptr, ptr %out, align 8, !dbg !19
  %v.i645 = ptrtoint ptr %out4 to i64, !dbg !19
  %line6 = load i64, ptr %line, align 8, !dbg !19
  %call7 = call ptr @int_to_str(i64 %line6), !dbg !19
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !19
  %a.ptr9 = inttoptr i64 %v.i645 to ptr, !dbg !19
  %a.ptr10 = inttoptr i64 %r.i648 to ptr, !dbg !19
  %call11 = call ptr @eng_scat(ptr %a.ptr9, ptr %a.ptr10), !dbg !19
  %r.i6412 = ptrtoint ptr %call11 to i64, !dbg !19
  store i64 %r.i6412, ptr %out, align 8, !dbg !19
  %out13 = load ptr, ptr %out, align 8, !dbg !20
  %v.i6414 = ptrtoint ptr %out13 to i64, !dbg !20
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !20
  %call16 = call ptr @eng_scat(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !20
  %r.i6417 = ptrtoint ptr %call16 to i64, !dbg !20
  store i64 %r.i6417, ptr %out, align 8, !dbg !20
  %out18 = load ptr, ptr %out, align 8, !dbg !21
  %v.i6419 = ptrtoint ptr %out18 to i64, !dbg !21
  %col20 = load i64, ptr %col, align 8, !dbg !21
  %call21 = call ptr @int_to_str(i64 %col20), !dbg !21
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !21
  %a.ptr23 = inttoptr i64 %v.i6419 to ptr, !dbg !21
  %a.ptr24 = inttoptr i64 %r.i6422 to ptr, !dbg !21
  %call25 = call ptr @eng_scat(ptr %a.ptr23, ptr %a.ptr24), !dbg !21
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !21
  store i64 %r.i6426, ptr %out, align 8, !dbg !21
  %out27 = load ptr, ptr %out, align 8, !dbg !22
  %v.i6428 = ptrtoint ptr %out27 to i64, !dbg !22
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !22
  %call30 = call ptr @eng_scat(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !22
  %r.i6431 = ptrtoint ptr %call30 to i64, !dbg !22
  store i64 %r.i6431, ptr %out, align 8, !dbg !22
  %out32 = load ptr, ptr %out, align 8, !dbg !23
  %v.i6433 = ptrtoint ptr %out32 to i64, !dbg !23
  %sev34 = load i64, ptr %sev, align 8, !dbg !23
  %call35 = call ptr @severity_name(i64 %sev34), !dbg !23
  %r.i6436 = ptrtoint ptr %call35 to i64, !dbg !23
  %a.ptr37 = inttoptr i64 %v.i6433 to ptr, !dbg !23
  %a.ptr38 = inttoptr i64 %r.i6436 to ptr, !dbg !23
  %call39 = call ptr @eng_scat(ptr %a.ptr37, ptr %a.ptr38), !dbg !23
  %r.i6440 = ptrtoint ptr %call39 to i64, !dbg !23
  store i64 %r.i6440, ptr %out, align 8, !dbg !23
  %out41 = load ptr, ptr %out, align 8, !dbg !24
  %v.i6442 = ptrtoint ptr %out41 to i64, !dbg !24
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !24
  %call44 = call ptr @eng_scat(ptr %a.ptr43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !24
  store i64 %r.i6445, ptr %out, align 8, !dbg !24
  %out46 = load ptr, ptr %out, align 8, !dbg !25
  %v.i6447 = ptrtoint ptr %out46 to i64, !dbg !25
  %rule48 = load ptr, ptr %rule, align 8, !dbg !25
  %v.i6449 = ptrtoint ptr %rule48 to i64, !dbg !25
  %a.ptr50 = inttoptr i64 %v.i6447 to ptr, !dbg !25
  %a.ptr51 = inttoptr i64 %v.i6449 to ptr, !dbg !25
  %call52 = call ptr @eng_scat(ptr %a.ptr50, ptr %a.ptr51), !dbg !25
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !25
  store i64 %r.i6453, ptr %out, align 8, !dbg !25
  %out54 = load ptr, ptr %out, align 8, !dbg !26
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !26
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !26
  %call57 = call ptr @eng_scat(ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %r.i6458 = ptrtoint ptr %call57 to i64, !dbg !26
  store i64 %r.i6458, ptr %out, align 8, !dbg !26
  %out59 = load ptr, ptr %out, align 8, !dbg !27
  %v.i6460 = ptrtoint ptr %out59 to i64, !dbg !27
  %msg61 = load ptr, ptr %msg, align 8, !dbg !27
  %v.i6462 = ptrtoint ptr %msg61 to i64, !dbg !27
  %a.ptr63 = inttoptr i64 %v.i6460 to ptr, !dbg !27
  %a.ptr64 = inttoptr i64 %v.i6462 to ptr, !dbg !27
  %call65 = call ptr @eng_scat(ptr %a.ptr63, ptr %a.ptr64), !dbg !27
  %r.i6466 = ptrtoint ptr %call65 to i64, !dbg !27
  store i64 %r.i6466, ptr %out, align 8, !dbg !27
  %out67 = load ptr, ptr %out, align 8, !dbg !27
  %v.i6468 = ptrtoint ptr %out67 to i64, !dbg !27
  %a.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !27
  call void @eprintln(ptr %a.ptr69), !dbg !27
  ret void, !dbg !27
}

define internal ptr @int_to_str(i64 %0) !dbg !28 {
entry:
  %val = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %val, align 8, !dbg !35
  %val1 = load i64, ptr %val, align 8, !dbg !35
  %eq = icmp eq i64 %val1, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !45
  %val2 = load i64, ptr %val, align 8, !dbg !45
  store i64 %val2, ptr %n, align 8, !dbg !45
    #dbg_declare(ptr %n, !30, !DIExpression(), !46)
  %neg = alloca i64, align 8, !dbg !47
  store i64 0, ptr %neg, align 8, !dbg !47
    #dbg_declare(ptr %neg, !31, !DIExpression(), !48)
  %n3 = load i64, ptr %n, align 8, !dbg !47
  %lt = icmp slt i64 %n3, 0, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond4, label %then5, label %else6, !dbg !47

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !49
  %n8 = load i64, ptr %n, align 8, !dbg !50
  %sub = sub i64 0, %n8, !dbg !50
  store i64 %sub, ptr %n, align 8, !dbg !50
  br label %merge7, !dbg !50

else6:                                            ; preds = %merge
  br label %merge7, !dbg !50

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !50
  %result = alloca ptr, align 8, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !51
    #dbg_declare(ptr %result, !32, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !53
  %gt = icmp sgt i64 %n9, 0, !dbg !53
  %gt.i64 = zext i1 %gt to i64, !dbg !53
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !53
  br i1 %cond10, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !54
  %n12 = load i64, ptr %n, align 8, !dbg !54
  %div = sdiv i64 %n12, 10, !dbg !54
  %mul = mul i64 %div, 10, !dbg !54
  %sub13 = sub i64 %n11, %mul, !dbg !54
  %digit = alloca i64, align 8, !dbg !54
  store i64 %sub13, ptr %digit, align 8, !dbg !54
    #dbg_declare(ptr %digit, !33, !DIExpression(), !55)
  %call = call ptr @digit_char(i64 %sub13), !dbg !56
  %r.i64 = ptrtoint ptr %call to i64, !dbg !56
  %ch = alloca i64, align 8, !dbg !56
  store i64 %r.i64, ptr %ch, align 8, !dbg !56
    #dbg_declare(ptr %ch, !34, !DIExpression(), !57)
  %result14 = load ptr, ptr %result, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %result14 to i64, !dbg !58
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !58
  %a.ptr15 = inttoptr i64 %v.i64 to ptr, !dbg !58
  %call16 = call ptr @eng_scat(ptr %a.ptr, ptr %a.ptr15), !dbg !58
  %r.i6417 = ptrtoint ptr %call16 to i64, !dbg !58
  store i64 %r.i6417, ptr %result, align 8, !dbg !58
  %n18 = load i64, ptr %n, align 8, !dbg !59
  %div19 = sdiv i64 %n18, 10, !dbg !59
  store i64 %div19, ptr %n, align 8, !dbg !59
  br label %while.cond, !dbg !59

while.end:                                        ; preds = %while.cond
  %neg20 = load i64, ptr %neg, align 8, !dbg !59
  %cond21 = trunc i64 %neg20 to i1, !dbg !59
  br i1 %cond21, label %then22, label %else23, !dbg !59

then22:                                           ; preds = %while.end
  %result25 = load ptr, ptr %result, align 8, !dbg !60
  %v.i6426 = ptrtoint ptr %result25 to i64, !dbg !60
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !60
  %call28 = call ptr @eng_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr %a.ptr27), !dbg !60
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !60
  store i64 %r.i6429, ptr %result, align 8, !dbg !60
  br label %merge24, !dbg !60

else23:                                           ; preds = %while.end
  br label %merge24, !dbg !60

merge24:                                          ; preds = %else23, %then22
  %ifval30 = phi i64 [ %r.i6429, %then22 ], [ 0, %else23 ], !dbg !60
  %result31 = load ptr, ptr %result, align 8, !dbg !61
  %v.i6432 = ptrtoint ptr %result31 to i64, !dbg !61
  %ret.ptr = inttoptr i64 %v.i6432 to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define internal ptr @json_escape(ptr %0) !dbg !62 {
entry:
  %s = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %s, align 8, !dbg !27
  %s1 = load ptr, ptr %s, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !69
  %call = call i64 @len(i64 %v.i64), !dbg !69
  %slen = alloca i64, align 8, !dbg !69
  store i64 %call, ptr %slen, align 8, !dbg !69
    #dbg_declare(ptr %slen, !64, !DIExpression(), !70)
  %has_special = alloca i64, align 8, !dbg !71
  store i64 0, ptr %has_special, align 8, !dbg !71
    #dbg_declare(ptr %has_special, !65, !DIExpression(), !72)
  %k = alloca i64, align 8, !dbg !73
  store i64 0, ptr %k, align 8, !dbg !73
    #dbg_declare(ptr %k, !66, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !75
  %lt = icmp slt i64 %k2, %call, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !75
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !75
  %k5 = load i64, ptr %k, align 8, !dbg !75
  %chr = call i64 @byte_at(i64 %v.i644, i64 %k5), !dbg !75
  %eq = icmp eq i64 %chr, 92, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %or.l = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !75

while.end:                                        ; preds = %while.cond
  %has_special44 = load i64, ptr %has_special, align 8, !dbg !76
  %not.cmp = icmp eq i64 %has_special44, 0, !dbg !76
  %not = zext i1 %not.cmp to i64, !dbg !76
  %cond45 = trunc i64 %not to i1, !dbg !76
  br i1 %cond45, label %then46, label %else47, !dbg !76

or.rhs:                                           ; preds = %while.body
  %s6 = load ptr, ptr %s, align 8, !dbg !75
  %v.i647 = ptrtoint ptr %s6 to i64, !dbg !75
  %k8 = load i64, ptr %k, align 8, !dbg !75
  %chr9 = call i64 @byte_at(i64 %v.i647, i64 %k8), !dbg !75
  %eq10 = icmp eq i64 %chr9, 34, !dbg !75
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !75
  br label %or.merge, !dbg !75

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i6411, %or.rhs ], !dbg !75
  %or.l12 = trunc i64 %or to i1, !dbg !75
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !75

or.rhs13:                                         ; preds = %or.merge
  %s15 = load ptr, ptr %s, align 8, !dbg !75
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !75
  %k17 = load i64, ptr %k, align 8, !dbg !75
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %k17), !dbg !75
  %eq19 = icmp eq i64 %chr18, 10, !dbg !75
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !75
  br label %or.merge14, !dbg !75

or.merge14:                                       ; preds = %or.rhs13, %or.merge
  %or21 = phi i64 [ 1, %or.merge ], [ %eq.i6420, %or.rhs13 ], !dbg !75
  %or.l22 = trunc i64 %or21 to i1, !dbg !75
  br i1 %or.l22, label %or.merge24, label %or.rhs23, !dbg !75

or.rhs23:                                         ; preds = %or.merge14
  %s25 = load ptr, ptr %s, align 8, !dbg !75
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !75
  %k27 = load i64, ptr %k, align 8, !dbg !75
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %k27), !dbg !75
  %eq29 = icmp eq i64 %chr28, 9, !dbg !75
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !75
  br label %or.merge24, !dbg !75

or.merge24:                                       ; preds = %or.rhs23, %or.merge14
  %or31 = phi i64 [ 1, %or.merge14 ], [ %eq.i6430, %or.rhs23 ], !dbg !75
  %or.l32 = trunc i64 %or31 to i1, !dbg !75
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !75

or.rhs33:                                         ; preds = %or.merge24
  %s35 = load ptr, ptr %s, align 8, !dbg !75
  %v.i6436 = ptrtoint ptr %s35 to i64, !dbg !75
  %k37 = load i64, ptr %k, align 8, !dbg !75
  %chr38 = call i64 @byte_at(i64 %v.i6436, i64 %k37), !dbg !75
  %eq39 = icmp eq i64 %chr38, 13, !dbg !75
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !75
  br label %or.merge34, !dbg !75

or.merge34:                                       ; preds = %or.rhs33, %or.merge24
  %or41 = phi i64 [ 1, %or.merge24 ], [ %eq.i6440, %or.rhs33 ], !dbg !75
  %cond42 = trunc i64 %or41 to i1, !dbg !75
  br i1 %cond42, label %then, label %else, !dbg !75

then:                                             ; preds = %or.merge34
  store i64 1, ptr %has_special, align 8, !dbg !77
  br label %merge, !dbg !77

else:                                             ; preds = %or.merge34
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !77
  %k43 = load i64, ptr %k, align 8, !dbg !76
  %add = add i64 %k43, 1, !dbg !76
  store i64 %add, ptr %k, align 8, !dbg !76
  br label %while.cond, !dbg !76

then46:                                           ; preds = %while.end
  %s49 = load ptr, ptr %s, align 8, !dbg !78
  %v.i6450 = ptrtoint ptr %s49 to i64, !dbg !78
  %ret.ptr = inttoptr i64 %v.i6450 to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78

else47:                                           ; preds = %while.end
  br label %merge48, !dbg !78

merge48:                                          ; preds = %else47
  %out = alloca ptr, align 8, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !79
    #dbg_declare(ptr %out, !67, !DIExpression(), !80)
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
    #dbg_declare(ptr %i, !68, !DIExpression(), !82)
  br label %while.cond51, !dbg !83

while.cond51:                                     ; preds = %merge67, %merge48
  %i54 = load i64, ptr %i, align 8, !dbg !83
  %lt55 = icmp slt i64 %i54, %call, !dbg !83
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !83
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !83
  br i1 %cond57, label %while.body52, label %while.end53, !dbg !83

while.body52:                                     ; preds = %while.cond51
  %s58 = load ptr, ptr %s, align 8, !dbg !83
  %v.i6459 = ptrtoint ptr %s58 to i64, !dbg !83
  %i60 = load i64, ptr %i, align 8, !dbg !83
  %chr61 = call i64 @byte_at(i64 %v.i6459, i64 %i60), !dbg !83
  %eq62 = icmp eq i64 %chr61, 92, !dbg !83
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !83
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !83
  br i1 %cond64, label %then65, label %else66, !dbg !83

while.end53:                                      ; preds = %while.cond51
  %out159 = load ptr, ptr %out, align 8, !dbg !84
  %v.i64160 = ptrtoint ptr %out159 to i64, !dbg !84
  %ret.ptr161 = inttoptr i64 %v.i64160 to ptr, !dbg !84
  ret ptr %ret.ptr161, !dbg !84

then65:                                           ; preds = %while.body52
  %out68 = load ptr, ptr %out, align 8, !dbg !85
  %v.i6469 = ptrtoint ptr %out68 to i64, !dbg !85
  %a.ptr = inttoptr i64 %v.i6469 to ptr, !dbg !85
  %call70 = call ptr @eng_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %r.i64 = ptrtoint ptr %call70 to i64, !dbg !85
  store i64 %r.i64, ptr %out, align 8, !dbg !85
  br label %merge67, !dbg !85

else66:                                           ; preds = %while.body52
  %s71 = load ptr, ptr %s, align 8, !dbg !85
  %v.i6472 = ptrtoint ptr %s71 to i64, !dbg !85
  %i73 = load i64, ptr %i, align 8, !dbg !85
  %chr74 = call i64 @byte_at(i64 %v.i6472, i64 %i73), !dbg !85
  %eq75 = icmp eq i64 %chr74, 34, !dbg !85
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !85
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !85
  br i1 %cond77, label %then78, label %else79, !dbg !85

merge67:                                          ; preds = %merge80, %then65
  %ifval156 = phi i64 [ %r.i64, %then65 ], [ %ifval155, %merge80 ], !dbg !86
  %i157 = load i64, ptr %i, align 8, !dbg !87
  %add158 = add i64 %i157, 1, !dbg !87
  store i64 %add158, ptr %i, align 8, !dbg !87
  br label %while.cond51, !dbg !87

then78:                                           ; preds = %else66
  %out81 = load ptr, ptr %out, align 8, !dbg !88
  %v.i6482 = ptrtoint ptr %out81 to i64, !dbg !88
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !88
  %call84 = call ptr @eng_scat(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %r.i6485 = ptrtoint ptr %call84 to i64, !dbg !88
  store i64 %r.i6485, ptr %out, align 8, !dbg !88
  %out86 = load ptr, ptr %out, align 8, !dbg !89
  %v.i6487 = ptrtoint ptr %out86 to i64, !dbg !89
  %call88 = call ptr @fmt_dquote_str(), !dbg !89
  %r.i6489 = ptrtoint ptr %call88 to i64, !dbg !89
  %a.ptr90 = inttoptr i64 %v.i6487 to ptr, !dbg !89
  %a.ptr91 = inttoptr i64 %r.i6489 to ptr, !dbg !89
  %call92 = call ptr @eng_scat(ptr %a.ptr90, ptr %a.ptr91), !dbg !89
  %r.i6493 = ptrtoint ptr %call92 to i64, !dbg !89
  store i64 %r.i6493, ptr %out, align 8, !dbg !89
  br label %merge80, !dbg !89

else79:                                           ; preds = %else66
  %s94 = load ptr, ptr %s, align 8, !dbg !89
  %v.i6495 = ptrtoint ptr %s94 to i64, !dbg !89
  %i96 = load i64, ptr %i, align 8, !dbg !89
  %chr97 = call i64 @byte_at(i64 %v.i6495, i64 %i96), !dbg !89
  %eq98 = icmp eq i64 %chr97, 10, !dbg !89
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !89
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !89
  br i1 %cond100, label %then101, label %else102, !dbg !89

merge80:                                          ; preds = %merge103, %then78
  %ifval155 = phi i64 [ %r.i6493, %then78 ], [ %ifval154, %merge103 ], !dbg !86
  br label %merge67, !dbg !86

then101:                                          ; preds = %else79
  %out104 = load ptr, ptr %out, align 8, !dbg !90
  %v.i64105 = ptrtoint ptr %out104 to i64, !dbg !90
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !90
  %call107 = call ptr @eng_scat(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %r.i64108 = ptrtoint ptr %call107 to i64, !dbg !90
  store i64 %r.i64108, ptr %out, align 8, !dbg !90
  br label %merge103, !dbg !90

else102:                                          ; preds = %else79
  %s109 = load ptr, ptr %s, align 8, !dbg !90
  %v.i64110 = ptrtoint ptr %s109 to i64, !dbg !90
  %i111 = load i64, ptr %i, align 8, !dbg !90
  %chr112 = call i64 @byte_at(i64 %v.i64110, i64 %i111), !dbg !90
  %eq113 = icmp eq i64 %chr112, 9, !dbg !90
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !90
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !90
  br i1 %cond115, label %then116, label %else117, !dbg !90

merge103:                                         ; preds = %merge118, %then101
  %ifval154 = phi i64 [ %r.i64108, %then101 ], [ %ifval153, %merge118 ], !dbg !86
  br label %merge80, !dbg !86

then116:                                          ; preds = %else102
  %out119 = load ptr, ptr %out, align 8, !dbg !91
  %v.i64120 = ptrtoint ptr %out119 to i64, !dbg !91
  %a.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !91
  %call122 = call ptr @eng_scat(ptr %a.ptr121, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %r.i64123 = ptrtoint ptr %call122 to i64, !dbg !91
  store i64 %r.i64123, ptr %out, align 8, !dbg !91
  br label %merge118, !dbg !91

else117:                                          ; preds = %else102
  %s124 = load ptr, ptr %s, align 8, !dbg !91
  %v.i64125 = ptrtoint ptr %s124 to i64, !dbg !91
  %i126 = load i64, ptr %i, align 8, !dbg !91
  %chr127 = call i64 @byte_at(i64 %v.i64125, i64 %i126), !dbg !91
  %eq128 = icmp eq i64 %chr127, 13, !dbg !91
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !91
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !91
  br i1 %cond130, label %then131, label %else132, !dbg !91

merge118:                                         ; preds = %merge133, %then116
  %ifval153 = phi i64 [ %r.i64123, %then116 ], [ %ifval152, %merge133 ], !dbg !86
  br label %merge103, !dbg !86

then131:                                          ; preds = %else117
  %out134 = load ptr, ptr %out, align 8, !dbg !92
  %v.i64135 = ptrtoint ptr %out134 to i64, !dbg !92
  %a.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !92
  %call137 = call ptr @eng_scat(ptr %a.ptr136, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %r.i64138 = ptrtoint ptr %call137 to i64, !dbg !92
  store i64 %r.i64138, ptr %out, align 8, !dbg !92
  br label %merge133, !dbg !92

else132:                                          ; preds = %else117
  %out139 = load ptr, ptr %out, align 8, !dbg !86
  %v.i64140 = ptrtoint ptr %out139 to i64, !dbg !86
  %s141 = load ptr, ptr %s, align 8, !dbg !86
  %v.i64142 = ptrtoint ptr %s141 to i64, !dbg !86
  %i143 = load i64, ptr %i, align 8, !dbg !86
  %i144 = load i64, ptr %i, align 8, !dbg !86
  %add145 = add i64 %i144, 1, !dbg !86
  %call146 = call ptr @slice(i64 %v.i64142, i64 %i143, i64 %add145), !dbg !86
  %r.i64147 = ptrtoint ptr %call146 to i64, !dbg !86
  %a.ptr148 = inttoptr i64 %v.i64140 to ptr, !dbg !86
  %a.ptr149 = inttoptr i64 %r.i64147 to ptr, !dbg !86
  %call150 = call ptr @eng_scat(ptr %a.ptr148, ptr %a.ptr149), !dbg !86
  %r.i64151 = ptrtoint ptr %call150 to i64, !dbg !86
  store i64 %r.i64151, ptr %out, align 8, !dbg !86
  br label %merge133, !dbg !86

merge133:                                         ; preds = %else132, %then131
  %ifval152 = phi i64 [ %r.i64138, %then131 ], [ %r.i64151, %else132 ], !dbg !86
  br label %merge118, !dbg !86
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define internal void @emit_json(ptr %0, i64 %1, i64 %2, i64 %3, ptr %4, ptr %5) !dbg !36 {
entry:
  %file = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %file, align 8, !dbg !84
  %line = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %line, align 8, !dbg !84
  %col = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %col, align 8, !dbg !84
  %sev = alloca i64, align 8, !dbg !84
  store i64 %3, ptr %sev, align 8, !dbg !84
  %rule = alloca ptr, align 8, !dbg !84
  store ptr %4, ptr %rule, align 8, !dbg !84
  %msg = alloca ptr, align 8, !dbg !84
  store ptr %5, ptr %msg, align 8, !dbg !84
  %call = call ptr @fmt_dquote_str(), !dbg !93
  %r.i64 = ptrtoint ptr %call to i64, !dbg !93
  %dq = alloca i64, align 8, !dbg !93
  store i64 %r.i64, ptr %dq, align 8, !dbg !93
    #dbg_declare(ptr %dq, !38, !DIExpression(), !94)
  %call1 = call ptr @fmt_lbrace_str(), !dbg !95
  %r.i642 = ptrtoint ptr %call1 to i64, !dbg !95
  %lb = alloca i64, align 8, !dbg !95
  store i64 %r.i642, ptr %lb, align 8, !dbg !95
    #dbg_declare(ptr %lb, !39, !DIExpression(), !96)
  %call3 = call ptr @fmt_rbrace_str(), !dbg !97
  %r.i644 = ptrtoint ptr %call3 to i64, !dbg !97
  %rb = alloca i64, align 8, !dbg !97
  store i64 %r.i644, ptr %rb, align 8, !dbg !97
    #dbg_declare(ptr %rb, !40, !DIExpression(), !98)
  %file5 = load ptr, ptr %file, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %file5 to i64, !dbg !99
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %call6 = call ptr @json_escape(ptr %a.ptr), !dbg !99
  %r.i647 = ptrtoint ptr %call6 to i64, !dbg !99
  %esc_file = alloca i64, align 8, !dbg !99
  store i64 %r.i647, ptr %esc_file, align 8, !dbg !99
    #dbg_declare(ptr %esc_file, !41, !DIExpression(), !100)
  %msg8 = load ptr, ptr %msg, align 8, !dbg !101
  %v.i649 = ptrtoint ptr %msg8 to i64, !dbg !101
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !101
  %call11 = call ptr @json_escape(ptr %a.ptr10), !dbg !101
  %r.i6412 = ptrtoint ptr %call11 to i64, !dbg !101
  %esc_msg = alloca i64, align 8, !dbg !101
  store i64 %r.i6412, ptr %esc_msg, align 8, !dbg !101
    #dbg_declare(ptr %esc_msg, !42, !DIExpression(), !102)
  %out = alloca ptr, align 8, !dbg !103
  store i64 %r.i642, ptr %out, align 8, !dbg !103
    #dbg_declare(ptr %out, !43, !DIExpression(), !104)
  %out13 = load ptr, ptr %out, align 8, !dbg !105
  %v.i6414 = ptrtoint ptr %out13 to i64, !dbg !105
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !105
  %a.ptr16 = inttoptr i64 %r.i64 to ptr, !dbg !105
  %call17 = call ptr @eng_scat(ptr %a.ptr15, ptr %a.ptr16), !dbg !105
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !105
  store i64 %r.i6418, ptr %out, align 8, !dbg !105
  %out19 = load ptr, ptr %out, align 8, !dbg !106
  %v.i6420 = ptrtoint ptr %out19 to i64, !dbg !106
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !106
  %call22 = call ptr @eng_scat(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !106
  %r.i6423 = ptrtoint ptr %call22 to i64, !dbg !106
  store i64 %r.i6423, ptr %out, align 8, !dbg !106
  %out24 = load ptr, ptr %out, align 8, !dbg !107
  %v.i6425 = ptrtoint ptr %out24 to i64, !dbg !107
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !107
  %a.ptr27 = inttoptr i64 %r.i64 to ptr, !dbg !107
  %call28 = call ptr @eng_scat(ptr %a.ptr26, ptr %a.ptr27), !dbg !107
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !107
  store i64 %r.i6429, ptr %out, align 8, !dbg !107
  %out30 = load ptr, ptr %out, align 8, !dbg !108
  %v.i6431 = ptrtoint ptr %out30 to i64, !dbg !108
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !108
  %call33 = call ptr @eng_scat(ptr %a.ptr32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %r.i6434 = ptrtoint ptr %call33 to i64, !dbg !108
  store i64 %r.i6434, ptr %out, align 8, !dbg !108
  %out35 = load ptr, ptr %out, align 8, !dbg !109
  %v.i6436 = ptrtoint ptr %out35 to i64, !dbg !109
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !109
  %a.ptr38 = inttoptr i64 %r.i64 to ptr, !dbg !109
  %call39 = call ptr @eng_scat(ptr %a.ptr37, ptr %a.ptr38), !dbg !109
  %r.i6440 = ptrtoint ptr %call39 to i64, !dbg !109
  store i64 %r.i6440, ptr %out, align 8, !dbg !109
  %out41 = load ptr, ptr %out, align 8, !dbg !110
  %v.i6442 = ptrtoint ptr %out41 to i64, !dbg !110
  %rule43 = load ptr, ptr %rule, align 8, !dbg !110
  %v.i6444 = ptrtoint ptr %rule43 to i64, !dbg !110
  %a.ptr45 = inttoptr i64 %v.i6442 to ptr, !dbg !110
  %a.ptr46 = inttoptr i64 %v.i6444 to ptr, !dbg !110
  %call47 = call ptr @eng_scat(ptr %a.ptr45, ptr %a.ptr46), !dbg !110
  %r.i6448 = ptrtoint ptr %call47 to i64, !dbg !110
  store i64 %r.i6448, ptr %out, align 8, !dbg !110
  %out49 = load ptr, ptr %out, align 8, !dbg !111
  %v.i6450 = ptrtoint ptr %out49 to i64, !dbg !111
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !111
  %a.ptr52 = inttoptr i64 %r.i64 to ptr, !dbg !111
  %call53 = call ptr @eng_scat(ptr %a.ptr51, ptr %a.ptr52), !dbg !111
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !111
  store i64 %r.i6454, ptr %out, align 8, !dbg !111
  %out55 = load ptr, ptr %out, align 8, !dbg !112
  %v.i6456 = ptrtoint ptr %out55 to i64, !dbg !112
  %a.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !112
  %call58 = call ptr @eng_scat(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !112
  %r.i6459 = ptrtoint ptr %call58 to i64, !dbg !112
  store i64 %r.i6459, ptr %out, align 8, !dbg !112
  %out60 = load ptr, ptr %out, align 8, !dbg !113
  %v.i6461 = ptrtoint ptr %out60 to i64, !dbg !113
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !113
  %a.ptr63 = inttoptr i64 %r.i64 to ptr, !dbg !113
  %call64 = call ptr @eng_scat(ptr %a.ptr62, ptr %a.ptr63), !dbg !113
  %r.i6465 = ptrtoint ptr %call64 to i64, !dbg !113
  store i64 %r.i6465, ptr %out, align 8, !dbg !113
  %out66 = load ptr, ptr %out, align 8, !dbg !114
  %v.i6467 = ptrtoint ptr %out66 to i64, !dbg !114
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !114
  %call69 = call ptr @eng_scat(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !114
  store i64 %r.i6470, ptr %out, align 8, !dbg !114
  %out71 = load ptr, ptr %out, align 8, !dbg !115
  %v.i6472 = ptrtoint ptr %out71 to i64, !dbg !115
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !115
  %a.ptr74 = inttoptr i64 %r.i64 to ptr, !dbg !115
  %call75 = call ptr @eng_scat(ptr %a.ptr73, ptr %a.ptr74), !dbg !115
  %r.i6476 = ptrtoint ptr %call75 to i64, !dbg !115
  store i64 %r.i6476, ptr %out, align 8, !dbg !115
  %out77 = load ptr, ptr %out, align 8, !dbg !116
  %v.i6478 = ptrtoint ptr %out77 to i64, !dbg !116
  %a.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !116
  %call80 = call ptr @eng_scat(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %r.i6481 = ptrtoint ptr %call80 to i64, !dbg !116
  store i64 %r.i6481, ptr %out, align 8, !dbg !116
  %out82 = load ptr, ptr %out, align 8, !dbg !117
  %v.i6483 = ptrtoint ptr %out82 to i64, !dbg !117
  %a.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !117
  %a.ptr85 = inttoptr i64 %r.i64 to ptr, !dbg !117
  %call86 = call ptr @eng_scat(ptr %a.ptr84, ptr %a.ptr85), !dbg !117
  %r.i6487 = ptrtoint ptr %call86 to i64, !dbg !117
  store i64 %r.i6487, ptr %out, align 8, !dbg !117
  %out88 = load ptr, ptr %out, align 8, !dbg !118
  %v.i6489 = ptrtoint ptr %out88 to i64, !dbg !118
  %sev90 = load i64, ptr %sev, align 8, !dbg !118
  %call91 = call ptr @severity_name(i64 %sev90), !dbg !118
  %r.i6492 = ptrtoint ptr %call91 to i64, !dbg !118
  %a.ptr93 = inttoptr i64 %v.i6489 to ptr, !dbg !118
  %a.ptr94 = inttoptr i64 %r.i6492 to ptr, !dbg !118
  %call95 = call ptr @eng_scat(ptr %a.ptr93, ptr %a.ptr94), !dbg !118
  %r.i6496 = ptrtoint ptr %call95 to i64, !dbg !118
  store i64 %r.i6496, ptr %out, align 8, !dbg !118
  %out97 = load ptr, ptr %out, align 8, !dbg !119
  %v.i6498 = ptrtoint ptr %out97 to i64, !dbg !119
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !119
  %a.ptr100 = inttoptr i64 %r.i64 to ptr, !dbg !119
  %call101 = call ptr @eng_scat(ptr %a.ptr99, ptr %a.ptr100), !dbg !119
  %r.i64102 = ptrtoint ptr %call101 to i64, !dbg !119
  store i64 %r.i64102, ptr %out, align 8, !dbg !119
  %out103 = load ptr, ptr %out, align 8, !dbg !120
  %v.i64104 = ptrtoint ptr %out103 to i64, !dbg !120
  %a.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !120
  %call106 = call ptr @eng_scat(ptr %a.ptr105, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !120
  %r.i64107 = ptrtoint ptr %call106 to i64, !dbg !120
  store i64 %r.i64107, ptr %out, align 8, !dbg !120
  %out108 = load ptr, ptr %out, align 8, !dbg !121
  %v.i64109 = ptrtoint ptr %out108 to i64, !dbg !121
  %a.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !121
  %a.ptr111 = inttoptr i64 %r.i64 to ptr, !dbg !121
  %call112 = call ptr @eng_scat(ptr %a.ptr110, ptr %a.ptr111), !dbg !121
  %r.i64113 = ptrtoint ptr %call112 to i64, !dbg !121
  store i64 %r.i64113, ptr %out, align 8, !dbg !121
  %out114 = load ptr, ptr %out, align 8, !dbg !122
  %v.i64115 = ptrtoint ptr %out114 to i64, !dbg !122
  %a.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !122
  %call117 = call ptr @eng_scat(ptr %a.ptr116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %r.i64118 = ptrtoint ptr %call117 to i64, !dbg !122
  store i64 %r.i64118, ptr %out, align 8, !dbg !122
  %out119 = load ptr, ptr %out, align 8, !dbg !123
  %v.i64120 = ptrtoint ptr %out119 to i64, !dbg !123
  %a.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !123
  %a.ptr122 = inttoptr i64 %r.i64 to ptr, !dbg !123
  %call123 = call ptr @eng_scat(ptr %a.ptr121, ptr %a.ptr122), !dbg !123
  %r.i64124 = ptrtoint ptr %call123 to i64, !dbg !123
  store i64 %r.i64124, ptr %out, align 8, !dbg !123
  %out125 = load ptr, ptr %out, align 8, !dbg !124
  %v.i64126 = ptrtoint ptr %out125 to i64, !dbg !124
  %a.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !124
  %call128 = call ptr @eng_scat(ptr %a.ptr127, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %r.i64129 = ptrtoint ptr %call128 to i64, !dbg !124
  store i64 %r.i64129, ptr %out, align 8, !dbg !124
  %out130 = load ptr, ptr %out, align 8, !dbg !125
  %v.i64131 = ptrtoint ptr %out130 to i64, !dbg !125
  %a.ptr132 = inttoptr i64 %v.i64131 to ptr, !dbg !125
  %a.ptr133 = inttoptr i64 %r.i64 to ptr, !dbg !125
  %call134 = call ptr @eng_scat(ptr %a.ptr132, ptr %a.ptr133), !dbg !125
  %r.i64135 = ptrtoint ptr %call134 to i64, !dbg !125
  store i64 %r.i64135, ptr %out, align 8, !dbg !125
  %out136 = load ptr, ptr %out, align 8, !dbg !126
  %v.i64137 = ptrtoint ptr %out136 to i64, !dbg !126
  %a.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !126
  %a.ptr139 = inttoptr i64 %r.i647 to ptr, !dbg !126
  %call140 = call ptr @eng_scat(ptr %a.ptr138, ptr %a.ptr139), !dbg !126
  %r.i64141 = ptrtoint ptr %call140 to i64, !dbg !126
  store i64 %r.i64141, ptr %out, align 8, !dbg !126
  %out142 = load ptr, ptr %out, align 8, !dbg !127
  %v.i64143 = ptrtoint ptr %out142 to i64, !dbg !127
  %a.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !127
  %a.ptr145 = inttoptr i64 %r.i64 to ptr, !dbg !127
  %call146 = call ptr @eng_scat(ptr %a.ptr144, ptr %a.ptr145), !dbg !127
  %r.i64147 = ptrtoint ptr %call146 to i64, !dbg !127
  store i64 %r.i64147, ptr %out, align 8, !dbg !127
  %out148 = load ptr, ptr %out, align 8, !dbg !128
  %v.i64149 = ptrtoint ptr %out148 to i64, !dbg !128
  %a.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !128
  %call151 = call ptr @eng_scat(ptr %a.ptr150, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %r.i64152 = ptrtoint ptr %call151 to i64, !dbg !128
  store i64 %r.i64152, ptr %out, align 8, !dbg !128
  %out153 = load ptr, ptr %out, align 8, !dbg !129
  %v.i64154 = ptrtoint ptr %out153 to i64, !dbg !129
  %a.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !129
  %a.ptr156 = inttoptr i64 %r.i64 to ptr, !dbg !129
  %call157 = call ptr @eng_scat(ptr %a.ptr155, ptr %a.ptr156), !dbg !129
  %r.i64158 = ptrtoint ptr %call157 to i64, !dbg !129
  store i64 %r.i64158, ptr %out, align 8, !dbg !129
  %out159 = load ptr, ptr %out, align 8, !dbg !130
  %v.i64160 = ptrtoint ptr %out159 to i64, !dbg !130
  %a.ptr161 = inttoptr i64 %v.i64160 to ptr, !dbg !130
  %call162 = call ptr @eng_scat(ptr %a.ptr161, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !130
  %r.i64163 = ptrtoint ptr %call162 to i64, !dbg !130
  store i64 %r.i64163, ptr %out, align 8, !dbg !130
  %out164 = load ptr, ptr %out, align 8, !dbg !131
  %v.i64165 = ptrtoint ptr %out164 to i64, !dbg !131
  %a.ptr166 = inttoptr i64 %v.i64165 to ptr, !dbg !131
  %a.ptr167 = inttoptr i64 %r.i64 to ptr, !dbg !131
  %call168 = call ptr @eng_scat(ptr %a.ptr166, ptr %a.ptr167), !dbg !131
  %r.i64169 = ptrtoint ptr %call168 to i64, !dbg !131
  store i64 %r.i64169, ptr %out, align 8, !dbg !131
  %out170 = load ptr, ptr %out, align 8, !dbg !132
  %v.i64171 = ptrtoint ptr %out170 to i64, !dbg !132
  %a.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !132
  %call173 = call ptr @eng_scat(ptr %a.ptr172, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !132
  %r.i64174 = ptrtoint ptr %call173 to i64, !dbg !132
  store i64 %r.i64174, ptr %out, align 8, !dbg !132
  %out175 = load ptr, ptr %out, align 8, !dbg !133
  %v.i64176 = ptrtoint ptr %out175 to i64, !dbg !133
  %line177 = load i64, ptr %line, align 8, !dbg !133
  %call178 = call ptr @int_to_str(i64 %line177), !dbg !133
  %r.i64179 = ptrtoint ptr %call178 to i64, !dbg !133
  %a.ptr180 = inttoptr i64 %v.i64176 to ptr, !dbg !133
  %a.ptr181 = inttoptr i64 %r.i64179 to ptr, !dbg !133
  %call182 = call ptr @eng_scat(ptr %a.ptr180, ptr %a.ptr181), !dbg !133
  %r.i64183 = ptrtoint ptr %call182 to i64, !dbg !133
  store i64 %r.i64183, ptr %out, align 8, !dbg !133
  %out184 = load ptr, ptr %out, align 8, !dbg !134
  %v.i64185 = ptrtoint ptr %out184 to i64, !dbg !134
  %a.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !134
  %call187 = call ptr @eng_scat(ptr %a.ptr186, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !134
  %r.i64188 = ptrtoint ptr %call187 to i64, !dbg !134
  store i64 %r.i64188, ptr %out, align 8, !dbg !134
  %out189 = load ptr, ptr %out, align 8, !dbg !135
  %v.i64190 = ptrtoint ptr %out189 to i64, !dbg !135
  %a.ptr191 = inttoptr i64 %v.i64190 to ptr, !dbg !135
  %a.ptr192 = inttoptr i64 %r.i64 to ptr, !dbg !135
  %call193 = call ptr @eng_scat(ptr %a.ptr191, ptr %a.ptr192), !dbg !135
  %r.i64194 = ptrtoint ptr %call193 to i64, !dbg !135
  store i64 %r.i64194, ptr %out, align 8, !dbg !135
  %out195 = load ptr, ptr %out, align 8, !dbg !136
  %v.i64196 = ptrtoint ptr %out195 to i64, !dbg !136
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !136
  %call198 = call ptr @eng_scat(ptr %a.ptr197, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !136
  %r.i64199 = ptrtoint ptr %call198 to i64, !dbg !136
  store i64 %r.i64199, ptr %out, align 8, !dbg !136
  %out200 = load ptr, ptr %out, align 8, !dbg !137
  %v.i64201 = ptrtoint ptr %out200 to i64, !dbg !137
  %a.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !137
  %a.ptr203 = inttoptr i64 %r.i64 to ptr, !dbg !137
  %call204 = call ptr @eng_scat(ptr %a.ptr202, ptr %a.ptr203), !dbg !137
  %r.i64205 = ptrtoint ptr %call204 to i64, !dbg !137
  store i64 %r.i64205, ptr %out, align 8, !dbg !137
  %out206 = load ptr, ptr %out, align 8, !dbg !138
  %v.i64207 = ptrtoint ptr %out206 to i64, !dbg !138
  %a.ptr208 = inttoptr i64 %v.i64207 to ptr, !dbg !138
  %call209 = call ptr @eng_scat(ptr %a.ptr208, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !138
  %r.i64210 = ptrtoint ptr %call209 to i64, !dbg !138
  store i64 %r.i64210, ptr %out, align 8, !dbg !138
  %out211 = load ptr, ptr %out, align 8, !dbg !139
  %v.i64212 = ptrtoint ptr %out211 to i64, !dbg !139
  %col213 = load i64, ptr %col, align 8, !dbg !139
  %call214 = call ptr @int_to_str(i64 %col213), !dbg !139
  %r.i64215 = ptrtoint ptr %call214 to i64, !dbg !139
  %a.ptr216 = inttoptr i64 %v.i64212 to ptr, !dbg !139
  %a.ptr217 = inttoptr i64 %r.i64215 to ptr, !dbg !139
  %call218 = call ptr @eng_scat(ptr %a.ptr216, ptr %a.ptr217), !dbg !139
  %r.i64219 = ptrtoint ptr %call218 to i64, !dbg !139
  store i64 %r.i64219, ptr %out, align 8, !dbg !139
  %out220 = load ptr, ptr %out, align 8, !dbg !140
  %v.i64221 = ptrtoint ptr %out220 to i64, !dbg !140
  %a.ptr222 = inttoptr i64 %v.i64221 to ptr, !dbg !140
  %call223 = call ptr @eng_scat(ptr %a.ptr222, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %r.i64224 = ptrtoint ptr %call223 to i64, !dbg !140
  store i64 %r.i64224, ptr %out, align 8, !dbg !140
  %out225 = load ptr, ptr %out, align 8, !dbg !141
  %v.i64226 = ptrtoint ptr %out225 to i64, !dbg !141
  %a.ptr227 = inttoptr i64 %v.i64226 to ptr, !dbg !141
  %a.ptr228 = inttoptr i64 %r.i64 to ptr, !dbg !141
  %call229 = call ptr @eng_scat(ptr %a.ptr227, ptr %a.ptr228), !dbg !141
  %r.i64230 = ptrtoint ptr %call229 to i64, !dbg !141
  store i64 %r.i64230, ptr %out, align 8, !dbg !141
  %out231 = load ptr, ptr %out, align 8, !dbg !142
  %v.i64232 = ptrtoint ptr %out231 to i64, !dbg !142
  %a.ptr233 = inttoptr i64 %v.i64232 to ptr, !dbg !142
  %call234 = call ptr @eng_scat(ptr %a.ptr233, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !142
  %r.i64235 = ptrtoint ptr %call234 to i64, !dbg !142
  store i64 %r.i64235, ptr %out, align 8, !dbg !142
  %out236 = load ptr, ptr %out, align 8, !dbg !143
  %v.i64237 = ptrtoint ptr %out236 to i64, !dbg !143
  %a.ptr238 = inttoptr i64 %v.i64237 to ptr, !dbg !143
  %a.ptr239 = inttoptr i64 %r.i64 to ptr, !dbg !143
  %call240 = call ptr @eng_scat(ptr %a.ptr238, ptr %a.ptr239), !dbg !143
  %r.i64241 = ptrtoint ptr %call240 to i64, !dbg !143
  store i64 %r.i64241, ptr %out, align 8, !dbg !143
  %out242 = load ptr, ptr %out, align 8, !dbg !144
  %v.i64243 = ptrtoint ptr %out242 to i64, !dbg !144
  %a.ptr244 = inttoptr i64 %v.i64243 to ptr, !dbg !144
  %call245 = call ptr @eng_scat(ptr %a.ptr244, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !144
  %r.i64246 = ptrtoint ptr %call245 to i64, !dbg !144
  store i64 %r.i64246, ptr %out, align 8, !dbg !144
  %out247 = load ptr, ptr %out, align 8, !dbg !145
  %v.i64248 = ptrtoint ptr %out247 to i64, !dbg !145
  %a.ptr249 = inttoptr i64 %v.i64248 to ptr, !dbg !145
  %a.ptr250 = inttoptr i64 %r.i64 to ptr, !dbg !145
  %call251 = call ptr @eng_scat(ptr %a.ptr249, ptr %a.ptr250), !dbg !145
  %r.i64252 = ptrtoint ptr %call251 to i64, !dbg !145
  store i64 %r.i64252, ptr %out, align 8, !dbg !145
  %out253 = load ptr, ptr %out, align 8, !dbg !146
  %v.i64254 = ptrtoint ptr %out253 to i64, !dbg !146
  %a.ptr255 = inttoptr i64 %v.i64254 to ptr, !dbg !146
  %a.ptr256 = inttoptr i64 %r.i6412 to ptr, !dbg !146
  %call257 = call ptr @eng_scat(ptr %a.ptr255, ptr %a.ptr256), !dbg !146
  %r.i64258 = ptrtoint ptr %call257 to i64, !dbg !146
  store i64 %r.i64258, ptr %out, align 8, !dbg !146
  %out259 = load ptr, ptr %out, align 8, !dbg !147
  %v.i64260 = ptrtoint ptr %out259 to i64, !dbg !147
  %a.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !147
  %a.ptr262 = inttoptr i64 %r.i64 to ptr, !dbg !147
  %call263 = call ptr @eng_scat(ptr %a.ptr261, ptr %a.ptr262), !dbg !147
  %r.i64264 = ptrtoint ptr %call263 to i64, !dbg !147
  store i64 %r.i64264, ptr %out, align 8, !dbg !147
  %out265 = load ptr, ptr %out, align 8, !dbg !35
  %v.i64266 = ptrtoint ptr %out265 to i64, !dbg !35
  %a.ptr267 = inttoptr i64 %v.i64266 to ptr, !dbg !35
  %a.ptr268 = inttoptr i64 %r.i644 to ptr, !dbg !35
  %call269 = call ptr @eng_scat(ptr %a.ptr267, ptr %a.ptr268), !dbg !35
  %r.i64270 = ptrtoint ptr %call269 to i64, !dbg !35
  store i64 %r.i64270, ptr %out, align 8, !dbg !35
  %out271 = load ptr, ptr %out, align 8, !dbg !35
  %v.i64272 = ptrtoint ptr %out271 to i64, !dbg !35
  %a.ptr273 = inttoptr i64 %v.i64272 to ptr, !dbg !35
  call void @eprintln(ptr %a.ptr273), !dbg !35
  ret void, !dbg !35
}

define internal void @emit_diag(ptr %0, i64 %1, i64 %2, i64 %3, ptr %4, ptr %5, i64 %6) !dbg !148 {
entry:
  %file = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %file, align 8, !dbg !35
  %line = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %line, align 8, !dbg !35
  %col = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %col, align 8, !dbg !35
  %sev = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %sev, align 8, !dbg !35
  %rule = alloca ptr, align 8, !dbg !35
  store ptr %4, ptr %rule, align 8, !dbg !35
  %msg = alloca ptr, align 8, !dbg !35
  store ptr %5, ptr %msg, align 8, !dbg !35
  %format = alloca i64, align 8, !dbg !35
  store i64 %6, ptr %format, align 8, !dbg !35
  %format1 = load i64, ptr %format, align 8, !dbg !35
  %eq = icmp eq i64 %format1, 1, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %file2 = load ptr, ptr %file, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %file2 to i64, !dbg !35
  %line3 = load i64, ptr %line, align 8, !dbg !35
  %col4 = load i64, ptr %col, align 8, !dbg !35
  %sev5 = load i64, ptr %sev, align 8, !dbg !35
  %rule6 = load ptr, ptr %rule, align 8, !dbg !35
  %v.i647 = ptrtoint ptr %rule6 to i64, !dbg !35
  %msg8 = load ptr, ptr %msg, align 8, !dbg !35
  %v.i649 = ptrtoint ptr %msg8 to i64, !dbg !35
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %a.ptr10 = inttoptr i64 %v.i647 to ptr, !dbg !35
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !35
  call void @emit_json(ptr %a.ptr, i64 %line3, i64 %col4, i64 %sev5, ptr %a.ptr10, ptr %a.ptr11), !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %entry
  %file12 = load ptr, ptr %file, align 8, !dbg !35
  %v.i6413 = ptrtoint ptr %file12 to i64, !dbg !35
  %line14 = load i64, ptr %line, align 8, !dbg !35
  %col15 = load i64, ptr %col, align 8, !dbg !35
  %sev16 = load i64, ptr %sev, align 8, !dbg !35
  %rule17 = load ptr, ptr %rule, align 8, !dbg !35
  %v.i6418 = ptrtoint ptr %rule17 to i64, !dbg !35
  %msg19 = load ptr, ptr %msg, align 8, !dbg !35
  %v.i6420 = ptrtoint ptr %msg19 to i64, !dbg !35
  %a.ptr21 = inttoptr i64 %v.i6413 to ptr, !dbg !35
  %a.ptr22 = inttoptr i64 %v.i6418 to ptr, !dbg !35
  %a.ptr23 = inttoptr i64 %v.i6420 to ptr, !dbg !35
  call void @emit_text(ptr %a.ptr21, i64 %line14, i64 %col15, i64 %sev16, ptr %a.ptr22, ptr %a.ptr23), !dbg !35
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !35
  ret void, !dbg !35
}

define internal ptr @digit_char(i64 %0) !dbg !149 {
entry:
  %d = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %d, align 8, !dbg !61
  %d1 = load i64, ptr %d, align 8, !dbg !61
  %eq = icmp eq i64 %d1, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !150
  %eq3 = icmp eq i64 %d2, 1, !dbg !150
  %eq.i644 = zext i1 %eq3 to i64, !dbg !150
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !150
  br i1 %cond5, label %then6, label %else7, !dbg !150

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !151

else7:                                            ; preds = %merge
  br label %merge8, !dbg !151

merge8:                                           ; preds = %else7
  %d9 = load i64, ptr %d, align 8, !dbg !151
  %eq10 = icmp eq i64 %d9, 2, !dbg !151
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !151
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !151
  br i1 %cond12, label %then13, label %else14, !dbg !151

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !152

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !152

merge15:                                          ; preds = %else14
  %d16 = load i64, ptr %d, align 8, !dbg !152
  %eq17 = icmp eq i64 %d16, 3, !dbg !152
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !152
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !152
  br i1 %cond19, label %then20, label %else21, !dbg !152

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !153

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !153

merge22:                                          ; preds = %else21
  %d23 = load i64, ptr %d, align 8, !dbg !153
  %eq24 = icmp eq i64 %d23, 4, !dbg !153
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !153
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !153
  br i1 %cond26, label %then27, label %else28, !dbg !153

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !154

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !154

merge29:                                          ; preds = %else28
  %d30 = load i64, ptr %d, align 8, !dbg !154
  %eq31 = icmp eq i64 %d30, 5, !dbg !154
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !154
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !154
  br i1 %cond33, label %then34, label %else35, !dbg !154

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !155

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !155

merge36:                                          ; preds = %else35
  %d37 = load i64, ptr %d, align 8, !dbg !155
  %eq38 = icmp eq i64 %d37, 6, !dbg !155
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !155
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !155
  br i1 %cond40, label %then41, label %else42, !dbg !155

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !156

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !156

merge43:                                          ; preds = %else42
  %d44 = load i64, ptr %d, align 8, !dbg !156
  %eq45 = icmp eq i64 %d44, 7, !dbg !156
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !156
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !156
  br i1 %cond47, label %then48, label %else49, !dbg !156

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !157

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !157

merge50:                                          ; preds = %else49
  %d51 = load i64, ptr %d, align 8, !dbg !157
  %eq52 = icmp eq i64 %d51, 8, !dbg !157
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !157
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !157
  br i1 %cond54, label %then55, label %else56, !dbg !157

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !158

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !158

merge57:                                          ; preds = %else56
  %d58 = load i64, ptr %d, align 8, !dbg !158
  %eq59 = icmp eq i64 %d58, 9, !dbg !158
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !158
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !158
  br i1 %cond61, label %then62, label %else63, !dbg !158

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !159

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !159

merge64:                                          ; preds = %else63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !160
}

define internal i1 @rule_enabled(i64 %0, i64 %1, i64 %2) !dbg !161 {
entry:
  %rule_sev = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %rule_sev, align 8, !dbg !160
  %rule_cat = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %rule_cat, align 8, !dbg !160
  %profile = alloca i64, align 8, !dbg !160
  store i64 %2, ptr %profile, align 8, !dbg !160
  %profile1 = load i64, ptr %profile, align 8, !dbg !160
  %eq = icmp eq i64 %profile1, 1, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i1 true, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %profile2 = load i64, ptr %profile, align 8, !dbg !162
  %eq3 = icmp eq i64 %profile2, 3, !dbg !162
  %eq.i644 = zext i1 %eq3 to i64, !dbg !162
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !162
  br i1 %cond5, label %then6, label %else7, !dbg !162

then6:                                            ; preds = %merge
  %rule_sev9 = load i64, ptr %rule_sev, align 8, !dbg !162
  %eq10 = icmp eq i64 %rule_sev9, 3, !dbg !162
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !162
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !162
  br i1 %cond12, label %then13, label %else14, !dbg !162

else7:                                            ; preds = %merge
  br label %merge8, !dbg !163

merge8:                                           ; preds = %else7
  %profile16 = load i64, ptr %profile, align 8, !dbg !163
  %eq17 = icmp eq i64 %profile16, 2, !dbg !163
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !163
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !163
  br i1 %cond19, label %then20, label %else21, !dbg !163

then13:                                           ; preds = %then6
  ret i1 true, !dbg !164

else14:                                           ; preds = %then6
  br label %merge15, !dbg !164

merge15:                                          ; preds = %else14
  ret i1 false, !dbg !163

then20:                                           ; preds = %merge8
  %rule_cat23 = load i64, ptr %rule_cat, align 8, !dbg !163
  %eq24 = icmp eq i64 %rule_cat23, 0, !dbg !163
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !163
  %or.l = trunc i64 %eq.i6425 to i1, !dbg !163
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !163

else21:                                           ; preds = %merge8
  br label %merge22, !dbg !165

merge22:                                          ; preds = %else21
  %rule_sev40 = load i64, ptr %rule_sev, align 8, !dbg !165
  %ge = icmp sge i64 %rule_sev40, 2, !dbg !165
  %ge.i64 = zext i1 %ge to i64, !dbg !165
  %cond41 = trunc i64 %ge.i64 to i1, !dbg !165
  br i1 %cond41, label %then42, label %else43, !dbg !165

or.rhs:                                           ; preds = %then20
  %rule_cat26 = load i64, ptr %rule_cat, align 8, !dbg !163
  %eq27 = icmp eq i64 %rule_cat26, 1, !dbg !163
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !163
  br label %or.merge, !dbg !163

or.merge:                                         ; preds = %or.rhs, %then20
  %or = phi i64 [ 1, %then20 ], [ %eq.i6428, %or.rhs ], !dbg !163
  %or.l29 = trunc i64 %or to i1, !dbg !163
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !163

or.rhs30:                                         ; preds = %or.merge
  %rule_cat32 = load i64, ptr %rule_cat, align 8, !dbg !163
  %eq33 = icmp eq i64 %rule_cat32, 5, !dbg !163
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !163
  br label %or.merge31, !dbg !163

or.merge31:                                       ; preds = %or.rhs30, %or.merge
  %or35 = phi i64 [ 1, %or.merge ], [ %eq.i6434, %or.rhs30 ], !dbg !163
  %cond36 = trunc i64 %or35 to i1, !dbg !163
  br i1 %cond36, label %then37, label %else38, !dbg !163

then37:                                           ; preds = %or.merge31
  ret i1 true, !dbg !166

else38:                                           ; preds = %or.merge31
  br label %merge39, !dbg !166

merge39:                                          ; preds = %else38
  ret i1 false, !dbg !165

then42:                                           ; preds = %merge22
  ret i1 true, !dbg !167

else43:                                           ; preds = %merge22
  br label %merge44, !dbg !167

merge44:                                          ; preds = %else43
  ret i1 false, !dbg !168
}

define internal ptr @get_line(ptr %0, i64 %1) !dbg !169 {
entry:
  %source = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %source, align 8, !dbg !168
  %start = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %start, align 8, !dbg !168
  %source1 = load ptr, ptr %source, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !173
  %call = call i64 @len(i64 %v.i64), !dbg !173
  %slen = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %slen, align 8, !dbg !173
    #dbg_declare(ptr %slen, !171, !DIExpression(), !174)
  %end = alloca i64, align 8, !dbg !175
  %start2 = load i64, ptr %start, align 8, !dbg !175
  store i64 %start2, ptr %end, align 8, !dbg !175
    #dbg_declare(ptr %end, !172, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %merge, %entry
  %end3 = load i64, ptr %end, align 8, !dbg !177
  %lt = icmp slt i64 %end3, %call, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %source4 = load ptr, ptr %source, align 8, !dbg !177
  %v.i645 = ptrtoint ptr %source4 to i64, !dbg !177
  %end6 = load i64, ptr %end, align 8, !dbg !177
  %chr = call i64 @byte_at(i64 %v.i645, i64 %end6), !dbg !177
  %eq = icmp eq i64 %chr, 10, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %cond7, label %then, label %else, !dbg !177

while.end:                                        ; preds = %while.cond
  %source14 = load ptr, ptr %source, align 8, !dbg !178
  %v.i6415 = ptrtoint ptr %source14 to i64, !dbg !178
  %start16 = load i64, ptr %start, align 8, !dbg !178
  %call17 = call ptr @slice(i64 %v.i6415, i64 %start16, i64 %call), !dbg !178
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !178
  %ret.ptr19 = inttoptr i64 %r.i6418 to ptr, !dbg !178
  ret ptr %ret.ptr19, !dbg !178

then:                                             ; preds = %while.body
  %source8 = load ptr, ptr %source, align 8, !dbg !179
  %v.i649 = ptrtoint ptr %source8 to i64, !dbg !179
  %start10 = load i64, ptr %start, align 8, !dbg !179
  %end11 = load i64, ptr %end, align 8, !dbg !179
  %call12 = call ptr @slice(i64 %v.i649, i64 %start10, i64 %end11), !dbg !179
  %r.i64 = ptrtoint ptr %call12 to i64, !dbg !179
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !179
  ret ptr %ret.ptr, !dbg !179

else:                                             ; preds = %while.body
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %end13 = load i64, ptr %end, align 8, !dbg !180
  %add = add i64 %end13, 1, !dbg !180
  store i64 %add, ptr %end, align 8, !dbg !180
  br label %while.cond, !dbg !180
}

define internal i64 @leading_ws(ptr %0) !dbg !181 {
entry:
  %line = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %line, align 8, !dbg !178
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184
    #dbg_declare(ptr %i, !183, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !186
  %line2 = load ptr, ptr %line, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !186
  %call = call i64 @len(i64 %v.i64), !dbg !186
  %lt = icmp slt i64 %i1, %call, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !186
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !186
  %i5 = load i64, ptr %i, align 8, !dbg !186
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !186
  %ne = icmp ne i64 %chr, 32, !dbg !186
  %ne.i64 = zext i1 %ne to i64, !dbg !186
  %and.l = trunc i64 %ne.i64 to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

while.end:                                        ; preds = %while.cond
  %i15 = load i64, ptr %i, align 8, !dbg !187
  ret i64 %i15, !dbg !187

and.rhs:                                          ; preds = %while.body
  %line6 = load ptr, ptr %line, align 8, !dbg !186
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !186
  %i8 = load i64, ptr %i, align 8, !dbg !186
  %chr9 = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !186
  %ne10 = icmp ne i64 %chr9, 9, !dbg !186
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !186
  %and.r = trunc i64 %ne.i6411 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i6411, %and.rhs ], !dbg !186
  %cond12 = trunc i64 %and to i1, !dbg !186
  br i1 %cond12, label %then, label %else, !dbg !186

then:                                             ; preds = %and.merge
  %i13 = load i64, ptr %i, align 8, !dbg !188
  ret i64 %i13, !dbg !188

else:                                             ; preds = %and.merge
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !189
  %add = add i64 %i14, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189
  br label %while.cond, !dbg !189
}

define internal i1 @is_blank(ptr %0) !dbg !190 {
entry:
  %line = alloca ptr, align 8, !dbg !187
  store ptr %0, ptr %line, align 8, !dbg !187
  %line1 = load ptr, ptr %line, align 8, !dbg !191
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !191
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !191
  %call = call i64 @leading_ws(ptr %a.ptr), !dbg !191
  %line2 = load ptr, ptr %line, align 8, !dbg !191
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !191
  %call4 = call i64 @len(i64 %v.i643), !dbg !191
  %eq = icmp eq i64 %call, %call4, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !191
  ret i1 %r.i1, !dbg !191
}

define internal i1 @has_trailing_ws(ptr %0) !dbg !192 {
entry:
  %line = alloca ptr, align 8, !dbg !191
  store ptr %0, ptr %line, align 8, !dbg !191
  %line1 = load ptr, ptr %line, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !196
  %call = call i64 @len(i64 %v.i64), !dbg !196
  %llen = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %llen, align 8, !dbg !196
    #dbg_declare(ptr %llen, !194, !DIExpression(), !197)
  %eq = icmp eq i64 %call, 0, !dbg !196
  %eq.i64 = zext i1 %eq to i64, !dbg !196
  %cond = trunc i64 %eq.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  ret i1 false, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !199
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !199
  %sub = sub i64 %call, 1, !dbg !199
  %chr = call i64 @byte_at(i64 %v.i643, i64 %sub), !dbg !199
  %last = alloca i64, align 8, !dbg !199
  store i64 %chr, ptr %last, align 8, !dbg !199
    #dbg_declare(ptr %last, !195, !DIExpression(), !200)
  %eq4 = icmp eq i64 %chr, 32, !dbg !199
  %eq.i645 = zext i1 %eq4 to i64, !dbg !199
  %or.l = trunc i64 %eq.i645 to i1, !dbg !199
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !199

or.rhs:                                           ; preds = %merge
  %eq6 = icmp eq i64 %chr, 9, !dbg !199
  %eq.i647 = zext i1 %eq6 to i64, !dbg !199
  br label %or.merge, !dbg !199

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i647, %or.rhs ], !dbg !199
  %or.l8 = trunc i64 %or to i1, !dbg !199
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !199

or.rhs9:                                          ; preds = %or.merge
  %eq11 = icmp eq i64 %chr, 13, !dbg !199
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !199
  br label %or.merge10, !dbg !199

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %eq.i6412, %or.rhs9 ], !dbg !199
  %cond14 = trunc i64 %or13 to i1, !dbg !199
  br i1 %cond14, label %then15, label %else16, !dbg !199

then15:                                           ; preds = %or.merge10
  ret i1 true, !dbg !201

else16:                                           ; preds = %or.merge10
  br label %merge17, !dbg !201

merge17:                                          ; preds = %else16
  ret i1 false, !dbg !202
}

define internal i1 @trimmed_starts_with(ptr %0, ptr %1) !dbg !203 {
entry:
  %line = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %line, align 8, !dbg !202
  %prefix = alloca ptr, align 8, !dbg !202
  store ptr %1, ptr %prefix, align 8, !dbg !202
  %line1 = load ptr, ptr %line, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !209
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !209
  %call = call i64 @leading_ws(ptr %a.ptr), !dbg !209
  %ws = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %ws, align 8, !dbg !209
    #dbg_declare(ptr %ws, !205, !DIExpression(), !210)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !211
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !211
  %call4 = call i64 @len(i64 %v.i643), !dbg !211
  %plen = alloca i64, align 8, !dbg !211
  store i64 %call4, ptr %plen, align 8, !dbg !211
    #dbg_declare(ptr %plen, !206, !DIExpression(), !212)
  %line5 = load ptr, ptr %line, align 8, !dbg !213
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !213
  %call7 = call i64 @len(i64 %v.i646), !dbg !213
  %llen = alloca i64, align 8, !dbg !213
  store i64 %call7, ptr %llen, align 8, !dbg !213
    #dbg_declare(ptr %llen, !207, !DIExpression(), !214)
  %add = add i64 %call, %call4, !dbg !213
  %gt = icmp sgt i64 %add, %call7, !dbg !213
  %gt.i64 = zext i1 %gt to i64, !dbg !213
  %cond = trunc i64 %gt.i64 to i1, !dbg !213
  br i1 %cond, label %then, label %else, !dbg !213

then:                                             ; preds = %entry
  ret i1 false, !dbg !215

else:                                             ; preds = %entry
  br label %merge, !dbg !215

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !216
  store i64 0, ptr %i, align 8, !dbg !216
    #dbg_declare(ptr %i, !208, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge21, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !218
  %lt = icmp slt i64 %i8, %call4, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond9, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %line10 = load ptr, ptr %line, align 8, !dbg !218
  %v.i6411 = ptrtoint ptr %line10 to i64, !dbg !218
  %i12 = load i64, ptr %i, align 8, !dbg !218
  %add13 = add i64 %call, %i12, !dbg !218
  %chr = call i64 @byte_at(i64 %v.i6411, i64 %add13), !dbg !218
  %prefix14 = load ptr, ptr %prefix, align 8, !dbg !218
  %v.i6415 = ptrtoint ptr %prefix14 to i64, !dbg !218
  %i16 = load i64, ptr %i, align 8, !dbg !218
  %chr17 = call i64 @byte_at(i64 %v.i6415, i64 %i16), !dbg !218
  %ne = icmp ne i64 %chr, %chr17, !dbg !218
  %ne.i64 = zext i1 %ne to i64, !dbg !218
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !218
  br i1 %cond18, label %then19, label %else20, !dbg !218

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !219

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !220

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !220

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !221
  %add23 = add i64 %i22, 1, !dbg !221
  store i64 %add23, ptr %i, align 8, !dbg !221
  br label %while.cond, !dbg !221
}

define internal i1 @contains_from(ptr %0, ptr %1, i64 %2) !dbg !222 {
entry:
  %line = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %line, align 8, !dbg !219
  %substr = alloca ptr, align 8, !dbg !219
  store ptr %1, ptr %substr, align 8, !dbg !219
  %from = alloca i64, align 8, !dbg !219
  store i64 %2, ptr %from, align 8, !dbg !219
  %line1 = load ptr, ptr %line, align 8, !dbg !229
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !229
  %call = call i64 @len(i64 %v.i64), !dbg !229
  %llen = alloca i64, align 8, !dbg !229
  store i64 %call, ptr %llen, align 8, !dbg !229
    #dbg_declare(ptr %llen, !224, !DIExpression(), !230)
  %substr2 = load ptr, ptr %substr, align 8, !dbg !231
  %v.i643 = ptrtoint ptr %substr2 to i64, !dbg !231
  %call4 = call i64 @len(i64 %v.i643), !dbg !231
  %slen = alloca i64, align 8, !dbg !231
  store i64 %call4, ptr %slen, align 8, !dbg !231
    #dbg_declare(ptr %slen, !225, !DIExpression(), !232)
  %eq = icmp eq i64 %call4, 0, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond, label %then, label %else, !dbg !231

then:                                             ; preds = %entry
  ret i1 true, !dbg !233

else:                                             ; preds = %entry
  br label %merge, !dbg !233

merge:                                            ; preds = %else
  %from5 = load i64, ptr %from, align 8, !dbg !233
  %add = add i64 %from5, %call4, !dbg !233
  %gt = icmp sgt i64 %add, %call, !dbg !233
  %gt.i64 = zext i1 %gt to i64, !dbg !233
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !233
  br i1 %cond6, label %then7, label %else8, !dbg !233

then7:                                            ; preds = %merge
  ret i1 false, !dbg !234

else8:                                            ; preds = %merge
  br label %merge9, !dbg !234

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !235
  %from10 = load i64, ptr %from, align 8, !dbg !235
  store i64 %from10, ptr %i, align 8, !dbg !235
    #dbg_declare(ptr %i, !226, !DIExpression(), !236)
  br label %while.cond, !dbg !237

while.cond:                                       ; preds = %merge37, %merge9
  %i11 = load i64, ptr %i, align 8, !dbg !237
  %sub = sub i64 %call, %call4, !dbg !237
  %le = icmp sle i64 %i11, %sub, !dbg !237
  %le.i64 = zext i1 %le to i64, !dbg !237
  %cond12 = trunc i64 %le.i64 to i1, !dbg !237
  br i1 %cond12, label %while.body, label %while.end, !dbg !237

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !238
  store i64 1, ptr %matched, align 8, !dbg !238
    #dbg_declare(ptr %matched, !227, !DIExpression(), !239)
  %j = alloca i64, align 8, !dbg !240
  store i64 0, ptr %j, align 8, !dbg !240
    #dbg_declare(ptr %j, !228, !DIExpression(), !241)
  br label %while.cond13, !dbg !242

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !243

while.cond13:                                     ; preds = %merge30, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !242
  %lt = icmp slt i64 %j16, %call4, !dbg !242
  %lt.i64 = zext i1 %lt to i64, !dbg !242
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !242
  br i1 %cond17, label %while.body14, label %while.end15, !dbg !242

while.body14:                                     ; preds = %while.cond13
  %line18 = load ptr, ptr %line, align 8, !dbg !242
  %v.i6419 = ptrtoint ptr %line18 to i64, !dbg !242
  %i20 = load i64, ptr %i, align 8, !dbg !242
  %j21 = load i64, ptr %j, align 8, !dbg !242
  %add22 = add i64 %i20, %j21, !dbg !242
  %chr = call i64 @byte_at(i64 %v.i6419, i64 %add22), !dbg !242
  %substr23 = load ptr, ptr %substr, align 8, !dbg !242
  %v.i6424 = ptrtoint ptr %substr23 to i64, !dbg !242
  %j25 = load i64, ptr %j, align 8, !dbg !242
  %chr26 = call i64 @byte_at(i64 %v.i6424, i64 %j25), !dbg !242
  %ne = icmp ne i64 %chr, %chr26, !dbg !242
  %ne.i64 = zext i1 %ne to i64, !dbg !242
  %cond27 = trunc i64 %ne.i64 to i1, !dbg !242
  br i1 %cond27, label %then28, label %else29, !dbg !242

while.end15:                                      ; preds = %while.cond13
  %matched33 = load i64, ptr %matched, align 8, !dbg !244
  %cond34 = trunc i64 %matched33 to i1, !dbg !244
  br i1 %cond34, label %then35, label %else36, !dbg !244

then28:                                           ; preds = %while.body14
  store i64 0, ptr %matched, align 8, !dbg !245
  store i64 %call4, ptr %j, align 8, !dbg !246
  br label %merge30, !dbg !246

else29:                                           ; preds = %while.body14
  %j31 = load i64, ptr %j, align 8, !dbg !244
  %add32 = add i64 %j31, 1, !dbg !244
  store i64 %add32, ptr %j, align 8, !dbg !244
  br label %merge30, !dbg !244

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call4, %then28 ], [ %add32, %else29 ], !dbg !244
  br label %while.cond13, !dbg !244

then35:                                           ; preds = %while.end15
  ret i1 true, !dbg !247

else36:                                           ; preds = %while.end15
  br label %merge37, !dbg !247

merge37:                                          ; preds = %else36
  %i38 = load i64, ptr %i, align 8, !dbg !248
  %add39 = add i64 %i38, 1, !dbg !248
  store i64 %add39, ptr %i, align 8, !dbg !248
  br label %while.cond, !dbg !248
}

define internal i1 @line_contains(ptr %0, ptr %1) !dbg !249 {
entry:
  %line = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %line, align 8, !dbg !243
  %substr = alloca ptr, align 8, !dbg !243
  store ptr %1, ptr %substr, align 8, !dbg !243
  %line1 = load ptr, ptr %line, align 8, !dbg !250
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !250
  %substr2 = load ptr, ptr %substr, align 8, !dbg !250
  %v.i643 = ptrtoint ptr %substr2 to i64, !dbg !250
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !250
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !250
  %call = call i1 @contains_from(ptr %a.ptr, ptr %a.ptr4, i64 0), !dbg !250
  %p.i64 = zext i1 %call to i64, !dbg !250
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !250
  ret i1 %r.i1, !dbg !250
}

define internal i1 @trimmed_eq(ptr %0, ptr %1) !dbg !251 {
entry:
  %line = alloca ptr, align 8, !dbg !250
  store ptr %0, ptr %line, align 8, !dbg !250
  %target = alloca ptr, align 8, !dbg !250
  store ptr %1, ptr %target, align 8, !dbg !250
  %line1 = load ptr, ptr %line, align 8, !dbg !255
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !255
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !255
  %call = call i64 @leading_ws(ptr %a.ptr), !dbg !255
  %ws = alloca i64, align 8, !dbg !255
  store i64 %call, ptr %ws, align 8, !dbg !255
    #dbg_declare(ptr %ws, !253, !DIExpression(), !256)
  %line2 = load ptr, ptr %line, align 8, !dbg !257
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !257
  %line4 = load ptr, ptr %line, align 8, !dbg !257
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !257
  %call6 = call i64 @len(i64 %v.i645), !dbg !257
  %call7 = call ptr @slice(i64 %v.i643, i64 %call, i64 %call6), !dbg !257
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !257
  %content = alloca i64, align 8, !dbg !257
  store i64 %r.i64, ptr %content, align 8, !dbg !257
    #dbg_declare(ptr %content, !254, !DIExpression(), !258)
  %target8 = load ptr, ptr %target, align 8, !dbg !259
  %v.i649 = ptrtoint ptr %target8 to i64, !dbg !259
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i649), !dbg !259
  %r.i1 = trunc i64 %streq to i1, !dbg !259
  ret i1 %r.i1, !dbg !259
}

declare i64 @str_eq(ptr, ptr)

define internal i1 @is_return_line(ptr %0) !dbg !260 {
entry:
  %line = alloca ptr, align 8, !dbg !259
  store ptr %0, ptr %line, align 8, !dbg !259
  %line1 = load ptr, ptr %line, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !259
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %call = call i1 @trimmed_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %p.i64 = zext i1 %call to i64, !dbg !259
  %cond = trunc i64 %p.i64 to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

then:                                             ; preds = %entry
  ret i1 true, !dbg !261

else:                                             ; preds = %entry
  br label %merge, !dbg !261

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !261
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !261
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !261
  %call5 = call i1 @trimmed_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !261
  %p.i646 = zext i1 %call5 to i64, !dbg !261
  %cond7 = trunc i64 %p.i646 to i1, !dbg !261
  br i1 %cond7, label %then8, label %else9, !dbg !261

then8:                                            ; preds = %merge
  ret i1 true, !dbg !262

else9:                                            ; preds = %merge
  br label %merge10, !dbg !262

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !263
}

define internal i1 @is_close_brace(ptr %0) !dbg !264 {
entry:
  %line = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %line, align 8, !dbg !263
  %line1 = load ptr, ptr %line, align 8, !dbg !265
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !265
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !265
  %call = call i1 @trimmed_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !265
  %p.i64 = zext i1 %call to i64, !dbg !265
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !265
  ret i1 %r.i1, !dbg !265
}

define internal i64 @count_lines(ptr %0) !dbg !266 {
entry:
  %source = alloca ptr, align 8, !dbg !265
  store ptr %0, ptr %source, align 8, !dbg !265
  %source1 = load ptr, ptr %source, align 8, !dbg !271
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !271
  %call = call i64 @len(i64 %v.i64), !dbg !271
  %slen = alloca i64, align 8, !dbg !271
  store i64 %call, ptr %slen, align 8, !dbg !271
    #dbg_declare(ptr %slen, !268, !DIExpression(), !272)
  %eq = icmp eq i64 %call, 0, !dbg !271
  %eq.i64 = zext i1 %eq to i64, !dbg !271
  %cond = trunc i64 %eq.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  ret i64 0, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !274
  store i64 0, ptr %count, align 8, !dbg !274
    #dbg_declare(ptr %count, !269, !DIExpression(), !275)
  %i = alloca i64, align 8, !dbg !276
  store i64 0, ptr %i, align 8, !dbg !276
    #dbg_declare(ptr %i, !270, !DIExpression(), !277)
  br label %while.cond, !dbg !278

while.cond:                                       ; preds = %merge12, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !278
  %lt = icmp slt i64 %i2, %call, !dbg !278
  %lt.i64 = zext i1 %lt to i64, !dbg !278
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !278
  br i1 %cond3, label %while.body, label %while.end, !dbg !278

while.body:                                       ; preds = %while.cond
  %source4 = load ptr, ptr %source, align 8, !dbg !278
  %v.i645 = ptrtoint ptr %source4 to i64, !dbg !278
  %i6 = load i64, ptr %i, align 8, !dbg !278
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !278
  %eq7 = icmp eq i64 %chr, 10, !dbg !278
  %eq.i648 = zext i1 %eq7 to i64, !dbg !278
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !278
  br i1 %cond9, label %then10, label %else11, !dbg !278

while.end:                                        ; preds = %while.cond
  %source16 = load ptr, ptr %source, align 8, !dbg !279
  %v.i6417 = ptrtoint ptr %source16 to i64, !dbg !279
  %sub = sub i64 %call, 1, !dbg !279
  %chr18 = call i64 @byte_at(i64 %v.i6417, i64 %sub), !dbg !279
  %ne = icmp ne i64 %chr18, 10, !dbg !279
  %ne.i64 = zext i1 %ne to i64, !dbg !279
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !279
  br i1 %cond19, label %then20, label %else21, !dbg !279

then10:                                           ; preds = %while.body
  %count13 = load i64, ptr %count, align 8, !dbg !280
  %add = add i64 %count13, 1, !dbg !280
  store i64 %add, ptr %count, align 8, !dbg !280
  br label %merge12, !dbg !280

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !280

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %add, %then10 ], [ 0, %else11 ], !dbg !280
  %i14 = load i64, ptr %i, align 8, !dbg !279
  %add15 = add i64 %i14, 1, !dbg !279
  store i64 %add15, ptr %i, align 8, !dbg !279
  br label %while.cond, !dbg !279

then20:                                           ; preds = %while.end
  %count23 = load i64, ptr %count, align 8, !dbg !281
  %add24 = add i64 %count23, 1, !dbg !281
  store i64 %add24, ptr %count, align 8, !dbg !281
  br label %merge22, !dbg !281

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !281

merge22:                                          ; preds = %else21, %then20
  %ifval25 = phi i64 [ %add24, %then20 ], [ 0, %else21 ], !dbg !281
  %count26 = load i64, ptr %count, align 8, !dbg !282
  ret i64 %count26, !dbg !282
}

define internal i64 @find_line_comment(ptr %0) !dbg !283 {
entry:
  %line = alloca ptr, align 8, !dbg !282
  store ptr %0, ptr %line, align 8, !dbg !282
  %line1 = load ptr, ptr %line, align 8, !dbg !288
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !288
  %call = call i64 @len(i64 %v.i64), !dbg !288
  %llen = alloca i64, align 8, !dbg !288
  store i64 %call, ptr %llen, align 8, !dbg !288
    #dbg_declare(ptr %llen, !285, !DIExpression(), !289)
  %in_string = alloca i64, align 8, !dbg !290
  store i64 0, ptr %in_string, align 8, !dbg !290
    #dbg_declare(ptr %in_string, !286, !DIExpression(), !291)
  %i = alloca i64, align 8, !dbg !292
  store i64 0, ptr %i, align 8, !dbg !292
    #dbg_declare(ptr %i, !287, !DIExpression(), !293)
  br label %while.cond, !dbg !294

while.cond:                                       ; preds = %merge27, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !294
  %sub = sub i64 %call, 1, !dbg !294
  %lt = icmp slt i64 %i2, %sub, !dbg !294
  %lt.i64 = zext i1 %lt to i64, !dbg !294
  %cond = trunc i64 %lt.i64 to i1, !dbg !294
  br i1 %cond, label %while.body, label %while.end, !dbg !294

while.body:                                       ; preds = %while.cond
  %in_string3 = load i64, ptr %in_string, align 8, !dbg !294
  %and.l = trunc i64 %in_string3 to i1, !dbg !294
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !294

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !295

and.rhs:                                          ; preds = %while.body
  %line4 = load ptr, ptr %line, align 8, !dbg !294
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !294
  %i6 = load i64, ptr %i, align 8, !dbg !294
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !294
  %eq = icmp eq i64 %chr, 92, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %and.r = trunc i64 %eq.i64 to i1, !dbg !294
  br label %and.merge, !dbg !294

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !294
  %cond7 = trunc i64 %and to i1, !dbg !294
  br i1 %cond7, label %then, label %else, !dbg !294

then:                                             ; preds = %and.merge
  %i8 = load i64, ptr %i, align 8, !dbg !296
  %add = add i64 %i8, 2, !dbg !296
  store i64 %add, ptr %i, align 8, !dbg !296
  br label %while.cond, !dbg !297

else:                                             ; preds = %and.merge
  br label %merge, !dbg !297

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !297
  %line9 = load ptr, ptr %line, align 8, !dbg !297
  %v.i6410 = ptrtoint ptr %line9 to i64, !dbg !297
  %i11 = load i64, ptr %i, align 8, !dbg !297
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !297
  %eq13 = icmp eq i64 %chr12, 34, !dbg !297
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !297
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !297
  br i1 %cond15, label %then16, label %else17, !dbg !297

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !297

then16:                                           ; preds = %merge
  %in_string19 = load i64, ptr %in_string, align 8, !dbg !298
  %not.cmp = icmp eq i64 %in_string19, 0, !dbg !298
  %not = zext i1 %not.cmp to i64, !dbg !298
  store i64 %not, ptr %in_string, align 8, !dbg !298
  br label %merge18, !dbg !298

else17:                                           ; preds = %merge
  br label %merge18, !dbg !298

merge18:                                          ; preds = %else17, %then16
  %ifval20 = phi i64 [ %not, %then16 ], [ 0, %else17 ], !dbg !298
  %in_string21 = load i64, ptr %in_string, align 8, !dbg !298
  %not.cmp22 = icmp eq i64 %in_string21, 0, !dbg !298
  %not23 = zext i1 %not.cmp22 to i64, !dbg !298
  %cond24 = trunc i64 %not23 to i1, !dbg !298
  br i1 %cond24, label %then25, label %else26, !dbg !298

then25:                                           ; preds = %merge18
  %line28 = load ptr, ptr %line, align 8, !dbg !298
  %v.i6429 = ptrtoint ptr %line28 to i64, !dbg !298
  %i30 = load i64, ptr %i, align 8, !dbg !298
  %chr31 = call i64 @byte_at(i64 %v.i6429, i64 %i30), !dbg !298
  %eq32 = icmp eq i64 %chr31, 47, !dbg !298
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !298
  %and.l34 = trunc i64 %eq.i6433 to i1, !dbg !298
  br i1 %and.l34, label %and.rhs35, label %and.merge36, !dbg !298

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !299

merge27:                                          ; preds = %else26, %merge49
  %ifval51 = phi i64 [ 0, %merge49 ], [ 0, %else26 ], !dbg !299
  %i52 = load i64, ptr %i, align 8, !dbg !300
  %add53 = add i64 %i52, 1, !dbg !300
  store i64 %add53, ptr %i, align 8, !dbg !300
  br label %while.cond, !dbg !300

and.rhs35:                                        ; preds = %then25
  %line37 = load ptr, ptr %line, align 8, !dbg !298
  %v.i6438 = ptrtoint ptr %line37 to i64, !dbg !298
  %i39 = load i64, ptr %i, align 8, !dbg !298
  %add40 = add i64 %i39, 1, !dbg !298
  %chr41 = call i64 @byte_at(i64 %v.i6438, i64 %add40), !dbg !298
  %eq42 = icmp eq i64 %chr41, 47, !dbg !298
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !298
  %and.r44 = trunc i64 %eq.i6443 to i1, !dbg !298
  br label %and.merge36, !dbg !298

and.merge36:                                      ; preds = %and.rhs35, %then25
  %and45 = phi i64 [ 0, %then25 ], [ %eq.i6443, %and.rhs35 ], !dbg !298
  %cond46 = trunc i64 %and45 to i1, !dbg !298
  br i1 %cond46, label %then47, label %else48, !dbg !298

then47:                                           ; preds = %and.merge36
  %i50 = load i64, ptr %i, align 8, !dbg !299
  ret i64 %i50, !dbg !299

else48:                                           ; preds = %and.merge36
  br label %merge49, !dbg !299

merge49:                                          ; preds = %else48
  br label %merge27, !dbg !299
}

define internal i1 @has_block_comment_start(ptr %0) !dbg !301 {
entry:
  %line = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %line, align 8, !dbg !295
  %line1 = load ptr, ptr %line, align 8, !dbg !306
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !306
  %call = call i64 @len(i64 %v.i64), !dbg !306
  %llen = alloca i64, align 8, !dbg !306
  store i64 %call, ptr %llen, align 8, !dbg !306
    #dbg_declare(ptr %llen, !303, !DIExpression(), !307)
  %in_str = alloca i64, align 8, !dbg !308
  store i64 0, ptr %in_str, align 8, !dbg !308
    #dbg_declare(ptr %in_str, !304, !DIExpression(), !309)
  %i = alloca i64, align 8, !dbg !310
  store i64 0, ptr %i, align 8, !dbg !310
    #dbg_declare(ptr %i, !305, !DIExpression(), !311)
  br label %while.cond, !dbg !312

while.cond:                                       ; preds = %merge27, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !312
  %sub = sub i64 %call, 1, !dbg !312
  %lt = icmp slt i64 %i2, %sub, !dbg !312
  %lt.i64 = zext i1 %lt to i64, !dbg !312
  %cond = trunc i64 %lt.i64 to i1, !dbg !312
  br i1 %cond, label %while.body, label %while.end, !dbg !312

while.body:                                       ; preds = %while.cond
  %in_str3 = load i64, ptr %in_str, align 8, !dbg !312
  %and.l = trunc i64 %in_str3 to i1, !dbg !312
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !312

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !313

and.rhs:                                          ; preds = %while.body
  %line4 = load ptr, ptr %line, align 8, !dbg !312
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !312
  %i6 = load i64, ptr %i, align 8, !dbg !312
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !312
  %eq = icmp eq i64 %chr, 92, !dbg !312
  %eq.i64 = zext i1 %eq to i64, !dbg !312
  %and.r = trunc i64 %eq.i64 to i1, !dbg !312
  br label %and.merge, !dbg !312

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !312
  %cond7 = trunc i64 %and to i1, !dbg !312
  br i1 %cond7, label %then, label %else, !dbg !312

then:                                             ; preds = %and.merge
  %i8 = load i64, ptr %i, align 8, !dbg !314
  %add = add i64 %i8, 2, !dbg !314
  store i64 %add, ptr %i, align 8, !dbg !314
  br label %while.cond, !dbg !315

else:                                             ; preds = %and.merge
  br label %merge, !dbg !315

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !315
  %line9 = load ptr, ptr %line, align 8, !dbg !315
  %v.i6410 = ptrtoint ptr %line9 to i64, !dbg !315
  %i11 = load i64, ptr %i, align 8, !dbg !315
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !315
  %eq13 = icmp eq i64 %chr12, 34, !dbg !315
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !315
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !315
  br i1 %cond15, label %then16, label %else17, !dbg !315

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !315

then16:                                           ; preds = %merge
  %in_str19 = load i64, ptr %in_str, align 8, !dbg !316
  %not.cmp = icmp eq i64 %in_str19, 0, !dbg !316
  %not = zext i1 %not.cmp to i64, !dbg !316
  store i64 %not, ptr %in_str, align 8, !dbg !316
  br label %merge18, !dbg !316

else17:                                           ; preds = %merge
  br label %merge18, !dbg !316

merge18:                                          ; preds = %else17, %then16
  %ifval20 = phi i64 [ %not, %then16 ], [ 0, %else17 ], !dbg !316
  %in_str21 = load i64, ptr %in_str, align 8, !dbg !316
  %not.cmp22 = icmp eq i64 %in_str21, 0, !dbg !316
  %not23 = zext i1 %not.cmp22 to i64, !dbg !316
  %cond24 = trunc i64 %not23 to i1, !dbg !316
  br i1 %cond24, label %then25, label %else26, !dbg !316

then25:                                           ; preds = %merge18
  %line28 = load ptr, ptr %line, align 8, !dbg !316
  %v.i6429 = ptrtoint ptr %line28 to i64, !dbg !316
  %i30 = load i64, ptr %i, align 8, !dbg !316
  %chr31 = call i64 @byte_at(i64 %v.i6429, i64 %i30), !dbg !316
  %eq32 = icmp eq i64 %chr31, 47, !dbg !316
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !316
  %and.l34 = trunc i64 %eq.i6433 to i1, !dbg !316
  br i1 %and.l34, label %and.rhs35, label %and.merge36, !dbg !316

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !317

merge27:                                          ; preds = %else26, %merge49
  %ifval50 = phi i64 [ 0, %merge49 ], [ 0, %else26 ], !dbg !317
  %i51 = load i64, ptr %i, align 8, !dbg !318
  %add52 = add i64 %i51, 1, !dbg !318
  store i64 %add52, ptr %i, align 8, !dbg !318
  br label %while.cond, !dbg !318

and.rhs35:                                        ; preds = %then25
  %line37 = load ptr, ptr %line, align 8, !dbg !316
  %v.i6438 = ptrtoint ptr %line37 to i64, !dbg !316
  %i39 = load i64, ptr %i, align 8, !dbg !316
  %add40 = add i64 %i39, 1, !dbg !316
  %chr41 = call i64 @byte_at(i64 %v.i6438, i64 %add40), !dbg !316
  %eq42 = icmp eq i64 %chr41, 42, !dbg !316
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !316
  %and.r44 = trunc i64 %eq.i6443 to i1, !dbg !316
  br label %and.merge36, !dbg !316

and.merge36:                                      ; preds = %and.rhs35, %then25
  %and45 = phi i64 [ 0, %then25 ], [ %eq.i6443, %and.rhs35 ], !dbg !316
  %cond46 = trunc i64 %and45 to i1, !dbg !316
  br i1 %cond46, label %then47, label %else48, !dbg !316

then47:                                           ; preds = %and.merge36
  ret i1 true, !dbg !317

else48:                                           ; preds = %and.merge36
  br label %merge49, !dbg !317

merge49:                                          ; preds = %else48
  br label %merge27, !dbg !317
}

define i64 @lint_run_checks(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !319 {
entry:
  %source = alloca ptr, align 8, !dbg !313
  store ptr %0, ptr %source, align 8, !dbg !313
  %file_path = alloca ptr, align 8, !dbg !313
  store ptr %1, ptr %file_path, align 8, !dbg !313
  %profile = alloca i64, align 8, !dbg !313
  store i64 %2, ptr %profile, align 8, !dbg !313
  %format = alloca i64, align 8, !dbg !313
  store i64 %3, ptr %format, align 8, !dbg !313
  %source1 = load ptr, ptr %source, align 8, !dbg !337
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !337
  %call = call i64 @len(i64 %v.i64), !dbg !337
  %slen = alloca i64, align 8, !dbg !337
  store i64 %call, ptr %slen, align 8, !dbg !337
    #dbg_declare(ptr %slen, !321, !DIExpression(), !338)
  %diag_count = alloca i64, align 8, !dbg !339
  store i64 0, ptr %diag_count, align 8, !dbg !339
    #dbg_declare(ptr %diag_count, !322, !DIExpression(), !340)
  %line_num = alloca i64, align 8, !dbg !341
  store i64 1, ptr %line_num, align 8, !dbg !341
    #dbg_declare(ptr %line_num, !323, !DIExpression(), !342)
  %pos = alloca i64, align 8, !dbg !343
  store i64 0, ptr %pos, align 8, !dbg !343
    #dbg_declare(ptr %pos, !324, !DIExpression(), !344)
  %prev_was_return = alloca i64, align 8, !dbg !345
  store i64 0, ptr %prev_was_return, align 8, !dbg !345
    #dbg_declare(ptr %prev_was_return, !325, !DIExpression(), !346)
  %in_block_comment = alloca i64, align 8, !dbg !347
  store i64 0, ptr %in_block_comment, align 8, !dbg !347
    #dbg_declare(ptr %in_block_comment, !326, !DIExpression(), !348)
  br label %while.cond, !dbg !349

while.cond:                                       ; preds = %merge280, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !349
  %le = icmp sle i64 %pos2, %call, !dbg !349
  %le.i64 = zext i1 %le to i64, !dbg !349
  %cond = trunc i64 %le.i64 to i1, !dbg !349
  br i1 %cond, label %while.body, label %while.end, !dbg !349

while.body:                                       ; preds = %while.cond
  %source3 = load ptr, ptr %source, align 8, !dbg !350
  %v.i644 = ptrtoint ptr %source3 to i64, !dbg !350
  %pos5 = load i64, ptr %pos, align 8, !dbg !350
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !350
  %call6 = call ptr @get_line(ptr %a.ptr, i64 %pos5), !dbg !350
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !350
  %line = alloca i64, align 8, !dbg !350
  store i64 %r.i64, ptr %line, align 8, !dbg !350
    #dbg_declare(ptr %line, !327, !DIExpression(), !351)
  %call7 = call i64 @len(i64 %r.i64), !dbg !352
  %llen = alloca i64, align 8, !dbg !352
  store i64 %call7, ptr %llen, align 8, !dbg !352
    #dbg_declare(ptr %llen, !328, !DIExpression(), !353)
  %line_in_block = alloca i64, align 8, !dbg !354
  %in_block_comment8 = load i64, ptr %in_block_comment, align 8, !dbg !354
  store i64 %in_block_comment8, ptr %line_in_block, align 8, !dbg !354
    #dbg_declare(ptr %line_in_block, !329, !DIExpression(), !355)
  %in_block_comment9 = load i64, ptr %in_block_comment, align 8, !dbg !354
  %not.cmp = icmp eq i64 %in_block_comment9, 0, !dbg !354
  %not = zext i1 %not.cmp to i64, !dbg !354
  %cond10 = trunc i64 %not to i1, !dbg !354
  br i1 %cond10, label %then, label %else, !dbg !354

while.end:                                        ; preds = %while.cond
  %source283 = load ptr, ptr %source, align 8, !dbg !356
  %v.i64284 = ptrtoint ptr %source283 to i64, !dbg !356
  %a.ptr285 = inttoptr i64 %v.i64284 to ptr, !dbg !356
  %call286 = call i64 @count_lines(ptr %a.ptr285), !dbg !356
  %total_lines = alloca i64, align 8, !dbg !356
  store i64 %call286, ptr %total_lines, align 8, !dbg !356
    #dbg_declare(ptr %total_lines, !334, !DIExpression(), !357)
  %profile287 = load i64, ptr %profile, align 8, !dbg !356
  %call288 = call i1 @rule_enabled(i64 1, i64 4, i64 %profile287), !dbg !356
  %p.i64289 = zext i1 %call288 to i64, !dbg !356
  %cond290 = trunc i64 %p.i64289 to i1, !dbg !356
  br i1 %cond290, label %then291, label %else292, !dbg !356

then:                                             ; preds = %while.body
  %a.ptr11 = inttoptr i64 %r.i64 to ptr, !dbg !354
  %call12 = call i1 @has_block_comment_start(ptr %a.ptr11), !dbg !354
  %p.i64 = zext i1 %call12 to i64, !dbg !354
  %cond13 = trunc i64 %p.i64 to i1, !dbg !354
  br i1 %cond13, label %then14, label %else15, !dbg !354

else:                                             ; preds = %while.body
  br label %merge, !dbg !358

merge:                                            ; preds = %else, %merge16
  %ifval17 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !358
  %in_block_comment18 = load i64, ptr %in_block_comment, align 8, !dbg !358
  %cond19 = trunc i64 %in_block_comment18 to i1, !dbg !358
  br i1 %cond19, label %then20, label %else21, !dbg !358

then14:                                           ; preds = %then
  store i64 1, ptr %in_block_comment, align 8, !dbg !359
  store i64 1, ptr %line_in_block, align 8, !dbg !358
  br label %merge16, !dbg !358

else15:                                           ; preds = %then
  br label %merge16, !dbg !358

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 1, %then14 ], [ 0, %else15 ], !dbg !358
  br label %merge, !dbg !358

then20:                                           ; preds = %merge
  %a.ptr23 = inttoptr i64 %r.i64 to ptr, !dbg !358
  %call24 = call i1 @line_contains(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !358
  %p.i6425 = zext i1 %call24 to i64, !dbg !358
  %cond26 = trunc i64 %p.i6425 to i1, !dbg !358
  br i1 %cond26, label %then27, label %else28, !dbg !358

else21:                                           ; preds = %merge
  br label %merge22, !dbg !360

merge22:                                          ; preds = %else21, %merge29
  %ifval31 = phi i64 [ %ifval30, %merge29 ], [ 0, %else21 ], !dbg !360
  %profile32 = load i64, ptr %profile, align 8, !dbg !360
  %call33 = call i1 @rule_enabled(i64 1, i64 3, i64 %profile32), !dbg !360
  %p.i6434 = zext i1 %call33 to i64, !dbg !360
  %cond35 = trunc i64 %p.i6434 to i1, !dbg !360
  br i1 %cond35, label %then36, label %else37, !dbg !360

then27:                                           ; preds = %then20
  store i64 0, ptr %in_block_comment, align 8, !dbg !360
  br label %merge29, !dbg !360

else28:                                           ; preds = %then20
  br label %merge29, !dbg !360

merge29:                                          ; preds = %else28, %then27
  %ifval30 = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !360
  br label %merge22, !dbg !360

then36:                                           ; preds = %merge22
  %line_in_block39 = load i64, ptr %line_in_block, align 8, !dbg !360
  %not.cmp40 = icmp eq i64 %line_in_block39, 0, !dbg !360
  %not41 = zext i1 %not.cmp40 to i64, !dbg !360
  %cond42 = trunc i64 %not41 to i1, !dbg !360
  br i1 %cond42, label %then43, label %else44, !dbg !360

else37:                                           ; preds = %merge22
  br label %merge38, !dbg !361

merge38:                                          ; preds = %else37, %merge78
  %ifval102 = phi i64 [ %ifval101, %merge78 ], [ 0, %else37 ], !dbg !361
  %profile103 = load i64, ptr %profile, align 8, !dbg !361
  %call104 = call i1 @rule_enabled(i64 2, i64 0, i64 %profile103), !dbg !361
  %p.i64105 = zext i1 %call104 to i64, !dbg !361
  %cond106 = trunc i64 %p.i64105 to i1, !dbg !361
  br i1 %cond106, label %then107, label %else108, !dbg !361

then43:                                           ; preds = %then36
  %a.ptr46 = inttoptr i64 %r.i64 to ptr, !dbg !362
  %call47 = call i64 @find_line_comment(ptr %a.ptr46), !dbg !362
  %cpos = alloca i64, align 8, !dbg !362
  store i64 %call47, ptr %cpos, align 8, !dbg !362
    #dbg_declare(ptr %cpos, !330, !DIExpression(), !363)
  %ge = icmp sge i64 %call47, 0, !dbg !362
  %ge.i64 = zext i1 %ge to i64, !dbg !362
  %cond48 = trunc i64 %ge.i64 to i1, !dbg !362
  br i1 %cond48, label %then49, label %else50, !dbg !362

else44:                                           ; preds = %then36
  br label %merge45, !dbg !364

merge45:                                          ; preds = %else44, %merge51
  %ifval73 = phi i64 [ %ifval72, %merge51 ], [ 0, %else44 ], !dbg !364
  %line_in_block74 = load i64, ptr %line_in_block, align 8, !dbg !364
  %cond75 = trunc i64 %line_in_block74 to i1, !dbg !364
  br i1 %cond75, label %then76, label %else77, !dbg !364

then49:                                           ; preds = %then43
  %call52 = call ptr @slice(i64 %r.i64, i64 %call47, i64 %call7), !dbg !365
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !365
  %comment = alloca i64, align 8, !dbg !365
  store i64 %r.i6453, ptr %comment, align 8, !dbg !365
    #dbg_declare(ptr %comment, !331, !DIExpression(), !366)
  %a.ptr54 = inttoptr i64 %r.i6453 to ptr, !dbg !365
  %call55 = call i1 @line_contains(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %p.i6456 = zext i1 %call55 to i64, !dbg !365
  %or.l = trunc i64 %p.i6456 to i1, !dbg !365
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !365

else50:                                           ; preds = %then43
  br label %merge51, !dbg !364

merge51:                                          ; preds = %else50, %merge63
  %ifval72 = phi i64 [ %ifval71, %merge63 ], [ 0, %else50 ], !dbg !364
  br label %merge45, !dbg !364

or.rhs:                                           ; preds = %then49
  %a.ptr57 = inttoptr i64 %r.i6453 to ptr, !dbg !365
  %call58 = call i1 @line_contains(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %p.i6459 = zext i1 %call58 to i64, !dbg !365
  br label %or.merge, !dbg !365

or.merge:                                         ; preds = %or.rhs, %then49
  %or = phi i64 [ 1, %then49 ], [ %p.i6459, %or.rhs ], !dbg !365
  %cond60 = trunc i64 %or to i1, !dbg !365
  br i1 %cond60, label %then61, label %else62, !dbg !365

then61:                                           ; preds = %or.merge
  %file_path64 = load ptr, ptr %file_path, align 8, !dbg !365
  %v.i6465 = ptrtoint ptr %file_path64 to i64, !dbg !365
  %line_num66 = load i64, ptr %line_num, align 8, !dbg !365
  %add = add i64 %call47, 1, !dbg !365
  %format67 = load i64, ptr %format, align 8, !dbg !365
  %a.ptr68 = inttoptr i64 %v.i6465 to ptr, !dbg !365
  call void @emit_diag(ptr %a.ptr68, i64 %line_num66, i64 %add, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i64 %format67), !dbg !365
  %diag_count69 = load i64, ptr %diag_count, align 8, !dbg !364
  %add70 = add i64 %diag_count69, 1, !dbg !364
  store i64 %add70, ptr %diag_count, align 8, !dbg !364
  br label %merge63, !dbg !364

else62:                                           ; preds = %or.merge
  br label %merge63, !dbg !364

merge63:                                          ; preds = %else62, %then61
  %ifval71 = phi i64 [ %add70, %then61 ], [ 0, %else62 ], !dbg !364
  br label %merge51, !dbg !364

then76:                                           ; preds = %merge45
  %a.ptr79 = inttoptr i64 %r.i64 to ptr, !dbg !364
  %call80 = call i1 @line_contains(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %p.i6481 = zext i1 %call80 to i64, !dbg !364
  %or.l82 = trunc i64 %p.i6481 to i1, !dbg !364
  br i1 %or.l82, label %or.merge84, label %or.rhs83, !dbg !364

else77:                                           ; preds = %merge45
  br label %merge78, !dbg !361

merge78:                                          ; preds = %else77, %merge92
  %ifval101 = phi i64 [ %ifval100, %merge92 ], [ 0, %else77 ], !dbg !361
  br label %merge38, !dbg !361

or.rhs83:                                         ; preds = %then76
  %a.ptr85 = inttoptr i64 %r.i64 to ptr, !dbg !364
  %call86 = call i1 @line_contains(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %p.i6487 = zext i1 %call86 to i64, !dbg !364
  br label %or.merge84, !dbg !364

or.merge84:                                       ; preds = %or.rhs83, %then76
  %or88 = phi i64 [ 1, %then76 ], [ %p.i6487, %or.rhs83 ], !dbg !364
  %cond89 = trunc i64 %or88 to i1, !dbg !364
  br i1 %cond89, label %then90, label %else91, !dbg !364

then90:                                           ; preds = %or.merge84
  %file_path93 = load ptr, ptr %file_path, align 8, !dbg !364
  %v.i6494 = ptrtoint ptr %file_path93 to i64, !dbg !364
  %line_num95 = load i64, ptr %line_num, align 8, !dbg !364
  %format96 = load i64, ptr %format, align 8, !dbg !364
  %a.ptr97 = inttoptr i64 %v.i6494 to ptr, !dbg !364
  call void @emit_diag(ptr %a.ptr97, i64 %line_num95, i64 1, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i64 %format96), !dbg !364
  %diag_count98 = load i64, ptr %diag_count, align 8, !dbg !361
  %add99 = add i64 %diag_count98, 1, !dbg !361
  store i64 %add99, ptr %diag_count, align 8, !dbg !361
  br label %merge92, !dbg !361

else91:                                           ; preds = %or.merge84
  br label %merge92, !dbg !361

merge92:                                          ; preds = %else91, %then90
  %ifval100 = phi i64 [ %add99, %then90 ], [ 0, %else91 ], !dbg !361
  br label %merge78, !dbg !361

then107:                                          ; preds = %merge38
  %prev_was_return110 = load i64, ptr %prev_was_return, align 8, !dbg !361
  %cond111 = trunc i64 %prev_was_return110 to i1, !dbg !361
  br i1 %cond111, label %then112, label %else113, !dbg !361

else108:                                          ; preds = %merge38
  br label %merge109, !dbg !367

merge109:                                         ; preds = %else108, %merge114
  %ifval176 = phi i64 [ %ifval175, %merge114 ], [ 0, %else108 ], !dbg !367
  %a.ptr177 = inttoptr i64 %r.i64 to ptr, !dbg !368
  %call178 = call i1 @trimmed_starts_with(ptr %a.ptr177, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.i64179 = zext i1 %call178 to i64, !dbg !368
  %or.l180 = trunc i64 %p.i64179 to i1, !dbg !368
  br i1 %or.l180, label %or.merge182, label %or.rhs181, !dbg !368

then112:                                          ; preds = %then107
  %a.ptr115 = inttoptr i64 %r.i64 to ptr, !dbg !361
  %call116 = call i1 @is_blank(ptr %a.ptr115), !dbg !361
  %p.i64117 = zext i1 %call116 to i64, !dbg !361
  %not.cmp118 = icmp eq i64 %p.i64117, 0, !dbg !361
  %not119 = zext i1 %not.cmp118 to i64, !dbg !361
  %and.l = trunc i64 %not119 to i1, !dbg !361
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !361

else113:                                          ; preds = %then107
  br label %merge114, !dbg !367

merge114:                                         ; preds = %else113, %merge128
  %ifval175 = phi i64 [ %ifval174, %merge128 ], [ 0, %else113 ], !dbg !367
  br label %merge109, !dbg !367

and.rhs:                                          ; preds = %then112
  %a.ptr120 = inttoptr i64 %r.i64 to ptr, !dbg !361
  %call121 = call i1 @is_close_brace(ptr %a.ptr120), !dbg !361
  %p.i64122 = zext i1 %call121 to i64, !dbg !361
  %not.cmp123 = icmp eq i64 %p.i64122, 0, !dbg !361
  %not124 = zext i1 %not.cmp123 to i64, !dbg !361
  %and.r = trunc i64 %not124 to i1, !dbg !361
  br label %and.merge, !dbg !361

and.merge:                                        ; preds = %and.rhs, %then112
  %and = phi i64 [ 0, %then112 ], [ %not124, %and.rhs ], !dbg !361
  %cond125 = trunc i64 %and to i1, !dbg !361
  br i1 %cond125, label %then126, label %else127, !dbg !361

then126:                                          ; preds = %and.merge
  %a.ptr129 = inttoptr i64 %r.i64 to ptr, !dbg !361
  %call130 = call i1 @trimmed_starts_with(ptr %a.ptr129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %p.i64131 = zext i1 %call130 to i64, !dbg !361
  %not.cmp132 = icmp eq i64 %p.i64131, 0, !dbg !361
  %not133 = zext i1 %not.cmp132 to i64, !dbg !361
  %and.l134 = trunc i64 %not133 to i1, !dbg !361
  br i1 %and.l134, label %and.rhs135, label %and.merge136, !dbg !361

else127:                                          ; preds = %and.merge
  br label %merge128, !dbg !367

merge128:                                         ; preds = %else127, %merge165
  %ifval174 = phi i64 [ %ifval173, %merge165 ], [ 0, %else127 ], !dbg !367
  br label %merge114, !dbg !367

and.rhs135:                                       ; preds = %then126
  %a.ptr137 = inttoptr i64 %r.i64 to ptr, !dbg !361
  %call138 = call i1 @trimmed_starts_with(ptr %a.ptr137, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %p.i64139 = zext i1 %call138 to i64, !dbg !361
  %not.cmp140 = icmp eq i64 %p.i64139, 0, !dbg !361
  %not141 = zext i1 %not.cmp140 to i64, !dbg !361
  %and.r142 = trunc i64 %not141 to i1, !dbg !361
  br label %and.merge136, !dbg !361

and.merge136:                                     ; preds = %and.rhs135, %then126
  %and143 = phi i64 [ 0, %then126 ], [ %not141, %and.rhs135 ], !dbg !361
  %and.l144 = trunc i64 %and143 to i1, !dbg !361
  br i1 %and.l144, label %and.rhs145, label %and.merge146, !dbg !361

and.rhs145:                                       ; preds = %and.merge136
  %a.ptr147 = inttoptr i64 %r.i64 to ptr, !dbg !361
  %call148 = call i1 @trimmed_starts_with(ptr %a.ptr147, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %p.i64149 = zext i1 %call148 to i64, !dbg !361
  %not.cmp150 = icmp eq i64 %p.i64149, 0, !dbg !361
  %not151 = zext i1 %not.cmp150 to i64, !dbg !361
  %and.r152 = trunc i64 %not151 to i1, !dbg !361
  br label %and.merge146, !dbg !361

and.merge146:                                     ; preds = %and.rhs145, %and.merge136
  %and153 = phi i64 [ 0, %and.merge136 ], [ %not151, %and.rhs145 ], !dbg !361
  %and.l154 = trunc i64 %and153 to i1, !dbg !361
  br i1 %and.l154, label %and.rhs155, label %and.merge156, !dbg !361

and.rhs155:                                       ; preds = %and.merge146
  %line_in_block157 = load i64, ptr %line_in_block, align 8, !dbg !361
  %not.cmp158 = icmp eq i64 %line_in_block157, 0, !dbg !361
  %not159 = zext i1 %not.cmp158 to i64, !dbg !361
  %and.r160 = trunc i64 %not159 to i1, !dbg !361
  br label %and.merge156, !dbg !361

and.merge156:                                     ; preds = %and.rhs155, %and.merge146
  %and161 = phi i64 [ 0, %and.merge146 ], [ %not159, %and.rhs155 ], !dbg !361
  %cond162 = trunc i64 %and161 to i1, !dbg !361
  br i1 %cond162, label %then163, label %else164, !dbg !361

then163:                                          ; preds = %and.merge156
  %file_path166 = load ptr, ptr %file_path, align 8, !dbg !361
  %v.i64167 = ptrtoint ptr %file_path166 to i64, !dbg !361
  %line_num168 = load i64, ptr %line_num, align 8, !dbg !361
  %format169 = load i64, ptr %format, align 8, !dbg !361
  %a.ptr170 = inttoptr i64 %v.i64167 to ptr, !dbg !361
  call void @emit_diag(ptr %a.ptr170, i64 %line_num168, i64 1, i64 2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), i64 %format169), !dbg !361
  %diag_count171 = load i64, ptr %diag_count, align 8, !dbg !367
  %add172 = add i64 %diag_count171, 1, !dbg !367
  store i64 %add172, ptr %diag_count, align 8, !dbg !367
  br label %merge165, !dbg !367

else164:                                          ; preds = %and.merge156
  br label %merge165, !dbg !367

merge165:                                         ; preds = %else164, %then163
  %ifval173 = phi i64 [ %add172, %then163 ], [ 0, %else164 ], !dbg !367
  br label %merge128, !dbg !367

or.rhs181:                                        ; preds = %merge109
  %a.ptr183 = inttoptr i64 %r.i64 to ptr, !dbg !368
  %call184 = call i1 @trimmed_starts_with(ptr %a.ptr183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.i64185 = zext i1 %call184 to i64, !dbg !368
  br label %or.merge182, !dbg !368

or.merge182:                                      ; preds = %or.rhs181, %merge109
  %or186 = phi i64 [ 1, %merge109 ], [ %p.i64185, %or.rhs181 ], !dbg !368
  %or.l187 = trunc i64 %or186 to i1, !dbg !368
  br i1 %or.l187, label %or.merge189, label %or.rhs188, !dbg !368

or.rhs188:                                        ; preds = %or.merge182
  %a.ptr190 = inttoptr i64 %r.i64 to ptr, !dbg !368
  %call191 = call i1 @trimmed_starts_with(ptr %a.ptr190, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !368
  %p.i64192 = zext i1 %call191 to i64, !dbg !368
  br label %or.merge189, !dbg !368

or.merge189:                                      ; preds = %or.rhs188, %or.merge182
  %or193 = phi i64 [ 1, %or.merge182 ], [ %p.i64192, %or.rhs188 ], !dbg !368
  %or.l194 = trunc i64 %or193 to i1, !dbg !368
  br i1 %or.l194, label %or.merge196, label %or.rhs195, !dbg !368

or.rhs195:                                        ; preds = %or.merge189
  %line_in_block197 = load i64, ptr %line_in_block, align 8, !dbg !368
  br label %or.merge196, !dbg !368

or.merge196:                                      ; preds = %or.rhs195, %or.merge189
  %or198 = phi i64 [ 1, %or.merge189 ], [ %line_in_block197, %or.rhs195 ], !dbg !368
  %is_comment_line = alloca i64, align 8, !dbg !368
  store i64 %or198, ptr %is_comment_line, align 8, !dbg !368
    #dbg_declare(ptr %is_comment_line, !332, !DIExpression(), !369)
  %a.ptr199 = inttoptr i64 %r.i64 to ptr, !dbg !368
  %call200 = call i1 @is_blank(ptr %a.ptr199), !dbg !368
  %p.i64201 = zext i1 %call200 to i64, !dbg !368
  %not.cmp202 = icmp eq i64 %p.i64201, 0, !dbg !368
  %not203 = zext i1 %not.cmp202 to i64, !dbg !368
  %and.l204 = trunc i64 %not203 to i1, !dbg !368
  br i1 %and.l204, label %and.rhs205, label %and.merge206, !dbg !368

and.rhs205:                                       ; preds = %or.merge196
  %not.cmp207 = icmp eq i64 %or198, 0, !dbg !368
  %not208 = zext i1 %not.cmp207 to i64, !dbg !368
  %and.r209 = trunc i64 %not208 to i1, !dbg !368
  br label %and.merge206, !dbg !368

and.merge206:                                     ; preds = %and.rhs205, %or.merge196
  %and210 = phi i64 [ 0, %or.merge196 ], [ %not208, %and.rhs205 ], !dbg !368
  %cond211 = trunc i64 %and210 to i1, !dbg !368
  br i1 %cond211, label %then212, label %else213, !dbg !368

then212:                                          ; preds = %and.merge206
  %a.ptr215 = inttoptr i64 %r.i64 to ptr, !dbg !370
  %call216 = call i1 @is_return_line(ptr %a.ptr215), !dbg !370
  %p.i64217 = zext i1 %call216 to i64, !dbg !370
  store i64 %p.i64217, ptr %prev_was_return, align 8, !dbg !370
  br label %merge214, !dbg !370

else213:                                          ; preds = %and.merge206
  br label %merge214, !dbg !370

merge214:                                         ; preds = %else213, %then212
  %ifval218 = phi i64 [ %p.i64217, %then212 ], [ 0, %else213 ], !dbg !370
  %profile219 = load i64, ptr %profile, align 8, !dbg !370
  %call220 = call i1 @rule_enabled(i64 2, i64 3, i64 %profile219), !dbg !370
  %p.i64221 = zext i1 %call220 to i64, !dbg !370
  %cond222 = trunc i64 %p.i64221 to i1, !dbg !370
  br i1 %cond222, label %then223, label %else224, !dbg !370

then223:                                          ; preds = %merge214
  %a.ptr226 = inttoptr i64 %r.i64 to ptr, !dbg !370
  %call227 = call i1 @is_blank(ptr %a.ptr226), !dbg !370
  %p.i64228 = zext i1 %call227 to i64, !dbg !370
  %not.cmp229 = icmp eq i64 %p.i64228, 0, !dbg !370
  %not230 = zext i1 %not.cmp229 to i64, !dbg !370
  %and.l231 = trunc i64 %not230 to i1, !dbg !370
  br i1 %and.l231, label %and.rhs232, label %and.merge233, !dbg !370

else224:                                          ; preds = %merge214
  br label %merge225, !dbg !371

merge225:                                         ; preds = %else224, %merge242
  %ifval251 = phi i64 [ %ifval250, %merge242 ], [ 0, %else224 ], !dbg !371
  %next = alloca i64, align 8, !dbg !372
  %pos252 = load i64, ptr %pos, align 8, !dbg !372
  store i64 %pos252, ptr %next, align 8, !dbg !372
    #dbg_declare(ptr %next, !333, !DIExpression(), !373)
  br label %while.cond253, !dbg !374

and.rhs232:                                       ; preds = %then223
  %a.ptr234 = inttoptr i64 %r.i64 to ptr, !dbg !370
  %call235 = call i1 @has_trailing_ws(ptr %a.ptr234), !dbg !370
  %p.i64236 = zext i1 %call235 to i64, !dbg !370
  %and.r237 = trunc i64 %p.i64236 to i1, !dbg !370
  br label %and.merge233, !dbg !370

and.merge233:                                     ; preds = %and.rhs232, %then223
  %and238 = phi i64 [ 0, %then223 ], [ %p.i64236, %and.rhs232 ], !dbg !370
  %cond239 = trunc i64 %and238 to i1, !dbg !370
  br i1 %cond239, label %then240, label %else241, !dbg !370

then240:                                          ; preds = %and.merge233
  %file_path243 = load ptr, ptr %file_path, align 8, !dbg !370
  %v.i64244 = ptrtoint ptr %file_path243 to i64, !dbg !370
  %line_num245 = load i64, ptr %line_num, align 8, !dbg !370
  %format246 = load i64, ptr %format, align 8, !dbg !370
  %a.ptr247 = inttoptr i64 %v.i64244 to ptr, !dbg !370
  call void @emit_diag(ptr %a.ptr247, i64 %line_num245, i64 %call7, i64 2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i64 %format246), !dbg !370
  %diag_count248 = load i64, ptr %diag_count, align 8, !dbg !371
  %add249 = add i64 %diag_count248, 1, !dbg !371
  store i64 %add249, ptr %diag_count, align 8, !dbg !371
  br label %merge242, !dbg !371

else241:                                          ; preds = %and.merge233
  br label %merge242, !dbg !371

merge242:                                         ; preds = %else241, %then240
  %ifval250 = phi i64 [ %add249, %then240 ], [ 0, %else241 ], !dbg !371
  br label %merge225, !dbg !371

while.cond253:                                    ; preds = %merge264, %merge225
  %next256 = load i64, ptr %next, align 8, !dbg !374
  %lt = icmp slt i64 %next256, %call, !dbg !374
  %lt.i64 = zext i1 %lt to i64, !dbg !374
  %cond257 = trunc i64 %lt.i64 to i1, !dbg !374
  br i1 %cond257, label %while.body254, label %while.end255, !dbg !374

while.body254:                                    ; preds = %while.cond253
  %source258 = load ptr, ptr %source, align 8, !dbg !374
  %v.i64259 = ptrtoint ptr %source258 to i64, !dbg !374
  %next260 = load i64, ptr %next, align 8, !dbg !374
  %chr = call i64 @byte_at(i64 %v.i64259, i64 %next260), !dbg !374
  %eq = icmp eq i64 %chr, 10, !dbg !374
  %eq.i64 = zext i1 %eq to i64, !dbg !374
  %cond261 = trunc i64 %eq.i64 to i1, !dbg !374
  br i1 %cond261, label %then262, label %else263, !dbg !374

while.end255:                                     ; preds = %while.cond253
  %next274 = load i64, ptr %next, align 8, !dbg !375
  %eq275 = icmp eq i64 %next274, %call, !dbg !375
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !375
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !375
  br i1 %cond277, label %then278, label %else279, !dbg !375

then262:                                          ; preds = %while.body254
  %next265 = load i64, ptr %next, align 8, !dbg !376
  %add266 = add i64 %next265, 1, !dbg !376
  store i64 %add266, ptr %next, align 8, !dbg !376
  %line_num267 = load i64, ptr %line_num, align 8, !dbg !377
  %add268 = add i64 %line_num267, 1, !dbg !377
  store i64 %add268, ptr %line_num, align 8, !dbg !377
  %next269 = load i64, ptr %next, align 8, !dbg !378
  store i64 %next269, ptr %pos, align 8, !dbg !378
  %add270 = add i64 %call, 1, !dbg !379
  store i64 %add270, ptr %next, align 8, !dbg !379
  br label %merge264, !dbg !379

else263:                                          ; preds = %while.body254
  %next271 = load i64, ptr %next, align 8, !dbg !375
  %add272 = add i64 %next271, 1, !dbg !375
  store i64 %add272, ptr %next, align 8, !dbg !375
  br label %merge264, !dbg !375

merge264:                                         ; preds = %else263, %then262
  %ifval273 = phi i64 [ %add270, %then262 ], [ %add272, %else263 ], !dbg !375
  br label %while.cond253, !dbg !375

then278:                                          ; preds = %while.end255
  %add281 = add i64 %call, 1, !dbg !380
  store i64 %add281, ptr %pos, align 8, !dbg !380
  br label %merge280, !dbg !380

else279:                                          ; preds = %while.end255
  br label %merge280, !dbg !380

merge280:                                         ; preds = %else279, %then278
  %ifval282 = phi i64 [ %add281, %then278 ], [ 0, %else279 ], !dbg !380
  br label %while.cond, !dbg !380

then291:                                          ; preds = %while.end
  %gt = icmp sgt i64 %call286, 500, !dbg !356
  %gt.i64 = zext i1 %gt to i64, !dbg !356
  %cond294 = trunc i64 %gt.i64 to i1, !dbg !356
  br i1 %cond294, label %then295, label %else296, !dbg !356

else292:                                          ; preds = %while.end
  br label %merge293, !dbg !381

merge293:                                         ; preds = %else292, %merge297
  %ifval321 = phi i64 [ %ifval320, %merge297 ], [ 0, %else292 ], !dbg !381
  %format322 = load i64, ptr %format, align 8, !dbg !381
  %eq323 = icmp eq i64 %format322, 0, !dbg !381
  %eq.i64324 = zext i1 %eq323 to i64, !dbg !381
  %cond325 = trunc i64 %eq.i64324 to i1, !dbg !381
  br i1 %cond325, label %then326, label %else327, !dbg !381

then295:                                          ; preds = %then291
  %msg = alloca ptr, align 8, !dbg !382
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %msg, align 8, !dbg !382
    #dbg_declare(ptr %msg, !335, !DIExpression(), !383)
  %msg298 = load ptr, ptr %msg, align 8, !dbg !384
  %v.i64299 = ptrtoint ptr %msg298 to i64, !dbg !384
  %call300 = call ptr @int_to_str(i64 %call286), !dbg !384
  %r.i64301 = ptrtoint ptr %call300 to i64, !dbg !384
  %a.ptr302 = inttoptr i64 %v.i64299 to ptr, !dbg !384
  %a.ptr303 = inttoptr i64 %r.i64301 to ptr, !dbg !384
  %call304 = call ptr @eng_scat(ptr %a.ptr302, ptr %a.ptr303), !dbg !384
  %r.i64305 = ptrtoint ptr %call304 to i64, !dbg !384
  store i64 %r.i64305, ptr %msg, align 8, !dbg !384
  %msg306 = load ptr, ptr %msg, align 8, !dbg !385
  %v.i64307 = ptrtoint ptr %msg306 to i64, !dbg !385
  %a.ptr308 = inttoptr i64 %v.i64307 to ptr, !dbg !385
  %call309 = call ptr @eng_scat(ptr %a.ptr308, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !385
  %r.i64310 = ptrtoint ptr %call309 to i64, !dbg !385
  store i64 %r.i64310, ptr %msg, align 8, !dbg !385
  %file_path311 = load ptr, ptr %file_path, align 8, !dbg !385
  %v.i64312 = ptrtoint ptr %file_path311 to i64, !dbg !385
  %msg313 = load ptr, ptr %msg, align 8, !dbg !385
  %v.i64314 = ptrtoint ptr %msg313 to i64, !dbg !385
  %format315 = load i64, ptr %format, align 8, !dbg !385
  %a.ptr316 = inttoptr i64 %v.i64312 to ptr, !dbg !385
  %a.ptr317 = inttoptr i64 %v.i64314 to ptr, !dbg !385
  call void @emit_diag(ptr %a.ptr316, i64 %call286, i64 1, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), ptr %a.ptr317, i64 %format315), !dbg !385
  %diag_count318 = load i64, ptr %diag_count, align 8, !dbg !381
  %add319 = add i64 %diag_count318, 1, !dbg !381
  store i64 %add319, ptr %diag_count, align 8, !dbg !381
  br label %merge297, !dbg !381

else296:                                          ; preds = %then291
  br label %merge297, !dbg !381

merge297:                                         ; preds = %else296, %then295
  %ifval320 = phi i64 [ %add319, %then295 ], [ 0, %else296 ], !dbg !381
  br label %merge293, !dbg !381

then326:                                          ; preds = %merge293
  %diag_count329 = load i64, ptr %diag_count, align 8, !dbg !381
  %gt330 = icmp sgt i64 %diag_count329, 0, !dbg !381
  %gt.i64331 = zext i1 %gt330 to i64, !dbg !381
  %cond332 = trunc i64 %gt.i64331 to i1, !dbg !381
  br i1 %cond332, label %then333, label %else334, !dbg !381

else327:                                          ; preds = %merge293
  br label %merge328, !dbg !386

merge328:                                         ; preds = %else327, %merge335
  %ifval348 = phi i64 [ %ifval347, %merge335 ], [ 0, %else327 ], !dbg !386
  %diag_count349 = load i64, ptr %diag_count, align 8, !dbg !387
  ret i64 %diag_count349, !dbg !387

then333:                                          ; preds = %then326
  %summary = alloca ptr, align 8, !dbg !388
  %diag_count336 = load i64, ptr %diag_count, align 8, !dbg !388
  %call337 = call ptr @int_to_str(i64 %diag_count336), !dbg !388
  %r.i64338 = ptrtoint ptr %call337 to i64, !dbg !388
  store i64 %r.i64338, ptr %summary, align 8, !dbg !388
    #dbg_declare(ptr %summary, !336, !DIExpression(), !389)
  %summary339 = load ptr, ptr %summary, align 8, !dbg !386
  %v.i64340 = ptrtoint ptr %summary339 to i64, !dbg !386
  %a.ptr341 = inttoptr i64 %v.i64340 to ptr, !dbg !386
  %call342 = call ptr @eng_scat(ptr %a.ptr341, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !386
  %r.i64343 = ptrtoint ptr %call342 to i64, !dbg !386
  store i64 %r.i64343, ptr %summary, align 8, !dbg !386
  %summary344 = load ptr, ptr %summary, align 8, !dbg !386
  %v.i64345 = ptrtoint ptr %summary344 to i64, !dbg !386
  %a.ptr346 = inttoptr i64 %v.i64345 to ptr, !dbg !386
  call void @eprintln(ptr %a.ptr346), !dbg !386
  br label %merge335, !dbg !386

else334:                                          ; preds = %then326
  br label %merge335, !dbg !386

merge335:                                         ; preds = %else334, %then333
  %ifval347 = phi i64 [ 0, %then333 ], [ 0, %else334 ], !dbg !386
  br label %merge328, !dbg !386
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/engine.vl", directory: ".")
!2 = distinct !DISubprogram(name: "eng_scat", linkageName: "eng_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "severity_name", linkageName: "severity_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 21, column: 19, scope: !6)
!8 = !DILocation(line: 22, column: 19, scope: !6)
!9 = !DILocation(line: 23, column: 19, scope: !6)
!10 = !DILocation(line: 24, column: 19, scope: !6)
!11 = !DILocation(line: 25, column: 5, scope: !6)
!12 = distinct !DISubprogram(name: "emit_text", linkageName: "emit_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "out", scope: !12, file: !1, line: 30, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 30, column: 5, scope: !12)
!17 = !DILocation(line: 30, scope: !12)
!18 = !DILocation(line: 31, column: 9, scope: !12)
!19 = !DILocation(line: 32, column: 9, scope: !12)
!20 = !DILocation(line: 33, column: 9, scope: !12)
!21 = !DILocation(line: 34, column: 9, scope: !12)
!22 = !DILocation(line: 35, column: 9, scope: !12)
!23 = !DILocation(line: 36, column: 9, scope: !12)
!24 = !DILocation(line: 37, column: 9, scope: !12)
!25 = !DILocation(line: 38, column: 9, scope: !12)
!26 = !DILocation(line: 39, column: 9, scope: !12)
!27 = !DILocation(line: 40, column: 9, scope: !12)
!28 = distinct !DISubprogram(name: "int_to_str", linkageName: "int_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32, !33, !34}
!30 = !DILocalVariable(name: "n", scope: !28, file: !1, line: 144, type: !15)
!31 = !DILocalVariable(name: "neg", scope: !28, file: !1, line: 145, type: !15)
!32 = !DILocalVariable(name: "result", scope: !28, file: !1, line: 151, type: !15)
!33 = !DILocalVariable(name: "digit", scope: !28, file: !1, line: 153, type: !15)
!34 = !DILocalVariable(name: "ch", scope: !28, file: !1, line: 154, type: !15)
!35 = !DILocation(line: 129, column: 9, scope: !36)
!36 = distinct !DISubprogram(name: "emit_json", linkageName: "emit_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43}
!38 = !DILocalVariable(name: "dq", scope: !36, file: !1, line: 80, type: !15)
!39 = !DILocalVariable(name: "lb", scope: !36, file: !1, line: 81, type: !15)
!40 = !DILocalVariable(name: "rb", scope: !36, file: !1, line: 82, type: !15)
!41 = !DILocalVariable(name: "esc_file", scope: !36, file: !1, line: 83, type: !15)
!42 = !DILocalVariable(name: "esc_msg", scope: !36, file: !1, line: 84, type: !15)
!43 = !DILocalVariable(name: "out", scope: !36, file: !1, line: 85, type: !15)
!44 = !DILocation(line: 143, column: 19, scope: !28)
!45 = !DILocation(line: 144, column: 5, scope: !28)
!46 = !DILocation(line: 144, scope: !28)
!47 = !DILocation(line: 145, column: 5, scope: !28)
!48 = !DILocation(line: 145, scope: !28)
!49 = !DILocation(line: 147, column: 13, scope: !28)
!50 = !DILocation(line: 148, column: 11, scope: !28)
!51 = !DILocation(line: 151, column: 5, scope: !28)
!52 = !DILocation(line: 151, scope: !28)
!53 = !DILocation(line: 152, column: 5, scope: !28)
!54 = !DILocation(line: 153, column: 9, scope: !28)
!55 = !DILocation(line: 153, scope: !28)
!56 = !DILocation(line: 154, column: 9, scope: !28)
!57 = !DILocation(line: 154, scope: !28)
!58 = !DILocation(line: 155, column: 16, scope: !28)
!59 = !DILocation(line: 156, column: 11, scope: !28)
!60 = !DILocation(line: 159, column: 16, scope: !28)
!61 = !DILocation(line: 161, column: 5, scope: !28)
!62 = distinct !DISubprogram(name: "json_escape", linkageName: "json_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68}
!64 = !DILocalVariable(name: "slen", scope: !62, file: !1, line: 46, type: !15)
!65 = !DILocalVariable(name: "has_special", scope: !62, file: !1, line: 48, type: !15)
!66 = !DILocalVariable(name: "k", scope: !62, file: !1, line: 49, type: !15)
!67 = !DILocalVariable(name: "out", scope: !62, file: !1, line: 56, type: !15)
!68 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 57, type: !15)
!69 = !DILocation(line: 46, column: 5, scope: !62)
!70 = !DILocation(line: 46, scope: !62)
!71 = !DILocation(line: 48, column: 5, scope: !62)
!72 = !DILocation(line: 48, scope: !62)
!73 = !DILocation(line: 49, column: 5, scope: !62)
!74 = !DILocation(line: 49, scope: !62)
!75 = !DILocation(line: 50, column: 5, scope: !62)
!76 = !DILocation(line: 52, column: 11, scope: !62)
!77 = !DILocation(line: 51, column: 92, scope: !62)
!78 = !DILocation(line: 54, column: 26, scope: !62)
!79 = !DILocation(line: 56, column: 5, scope: !62)
!80 = !DILocation(line: 56, scope: !62)
!81 = !DILocation(line: 57, column: 5, scope: !62)
!82 = !DILocation(line: 57, scope: !62)
!83 = !DILocation(line: 58, column: 5, scope: !62)
!84 = !DILocation(line: 75, column: 5, scope: !62)
!85 = !DILocation(line: 60, column: 17, scope: !62)
!86 = !DILocation(line: 71, column: 17, scope: !62)
!87 = !DILocation(line: 73, column: 11, scope: !62)
!88 = !DILocation(line: 62, column: 17, scope: !62)
!89 = !DILocation(line: 63, column: 17, scope: !62)
!90 = !DILocation(line: 65, column: 17, scope: !62)
!91 = !DILocation(line: 67, column: 17, scope: !62)
!92 = !DILocation(line: 69, column: 17, scope: !62)
!93 = !DILocation(line: 80, column: 5, scope: !36)
!94 = !DILocation(line: 80, scope: !36)
!95 = !DILocation(line: 81, column: 5, scope: !36)
!96 = !DILocation(line: 81, scope: !36)
!97 = !DILocation(line: 82, column: 5, scope: !36)
!98 = !DILocation(line: 82, scope: !36)
!99 = !DILocation(line: 83, column: 5, scope: !36)
!100 = !DILocation(line: 83, scope: !36)
!101 = !DILocation(line: 84, column: 5, scope: !36)
!102 = !DILocation(line: 84, scope: !36)
!103 = !DILocation(line: 85, column: 5, scope: !36)
!104 = !DILocation(line: 85, scope: !36)
!105 = !DILocation(line: 86, column: 9, scope: !36)
!106 = !DILocation(line: 87, column: 9, scope: !36)
!107 = !DILocation(line: 88, column: 9, scope: !36)
!108 = !DILocation(line: 89, column: 9, scope: !36)
!109 = !DILocation(line: 90, column: 9, scope: !36)
!110 = !DILocation(line: 91, column: 9, scope: !36)
!111 = !DILocation(line: 92, column: 9, scope: !36)
!112 = !DILocation(line: 93, column: 9, scope: !36)
!113 = !DILocation(line: 94, column: 9, scope: !36)
!114 = !DILocation(line: 95, column: 9, scope: !36)
!115 = !DILocation(line: 96, column: 9, scope: !36)
!116 = !DILocation(line: 97, column: 9, scope: !36)
!117 = !DILocation(line: 98, column: 9, scope: !36)
!118 = !DILocation(line: 99, column: 9, scope: !36)
!119 = !DILocation(line: 100, column: 9, scope: !36)
!120 = !DILocation(line: 101, column: 9, scope: !36)
!121 = !DILocation(line: 102, column: 9, scope: !36)
!122 = !DILocation(line: 103, column: 9, scope: !36)
!123 = !DILocation(line: 104, column: 9, scope: !36)
!124 = !DILocation(line: 105, column: 9, scope: !36)
!125 = !DILocation(line: 106, column: 9, scope: !36)
!126 = !DILocation(line: 107, column: 9, scope: !36)
!127 = !DILocation(line: 108, column: 9, scope: !36)
!128 = !DILocation(line: 109, column: 9, scope: !36)
!129 = !DILocation(line: 110, column: 9, scope: !36)
!130 = !DILocation(line: 111, column: 9, scope: !36)
!131 = !DILocation(line: 112, column: 9, scope: !36)
!132 = !DILocation(line: 113, column: 9, scope: !36)
!133 = !DILocation(line: 114, column: 9, scope: !36)
!134 = !DILocation(line: 115, column: 9, scope: !36)
!135 = !DILocation(line: 116, column: 9, scope: !36)
!136 = !DILocation(line: 117, column: 9, scope: !36)
!137 = !DILocation(line: 118, column: 9, scope: !36)
!138 = !DILocation(line: 119, column: 9, scope: !36)
!139 = !DILocation(line: 120, column: 9, scope: !36)
!140 = !DILocation(line: 121, column: 9, scope: !36)
!141 = !DILocation(line: 122, column: 9, scope: !36)
!142 = !DILocation(line: 123, column: 9, scope: !36)
!143 = !DILocation(line: 124, column: 9, scope: !36)
!144 = !DILocation(line: 125, column: 9, scope: !36)
!145 = !DILocation(line: 126, column: 9, scope: !36)
!146 = !DILocation(line: 127, column: 9, scope: !36)
!147 = !DILocation(line: 128, column: 9, scope: !36)
!148 = distinct !DISubprogram(name: "emit_diag", linkageName: "emit_diag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = distinct !DISubprogram(name: "digit_char", linkageName: "digit_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 165, column: 17, scope: !149)
!151 = !DILocation(line: 166, column: 17, scope: !149)
!152 = !DILocation(line: 167, column: 17, scope: !149)
!153 = !DILocation(line: 168, column: 17, scope: !149)
!154 = !DILocation(line: 169, column: 17, scope: !149)
!155 = !DILocation(line: 170, column: 17, scope: !149)
!156 = !DILocation(line: 171, column: 17, scope: !149)
!157 = !DILocation(line: 172, column: 17, scope: !149)
!158 = !DILocation(line: 173, column: 17, scope: !149)
!159 = !DILocation(line: 174, column: 17, scope: !149)
!160 = !DILocation(line: 175, column: 5, scope: !149)
!161 = distinct !DISubprogram(name: "rule_enabled", linkageName: "rule_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 186, column: 23, scope: !161)
!163 = !DILocation(line: 189, column: 9, scope: !161)
!164 = !DILocation(line: 188, column: 28, scope: !161)
!165 = !DILocation(line: 193, column: 9, scope: !161)
!166 = !DILocation(line: 192, column: 62, scope: !161)
!167 = !DILocation(line: 196, column: 24, scope: !161)
!168 = !DILocation(line: 197, column: 5, scope: !161)
!169 = distinct !DISubprogram(name: "get_line", linkageName: "get_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172}
!171 = !DILocalVariable(name: "slen", scope: !169, file: !1, line: 203, type: !15)
!172 = !DILocalVariable(name: "end", scope: !169, file: !1, line: 204, type: !15)
!173 = !DILocation(line: 203, column: 5, scope: !169)
!174 = !DILocation(line: 203, scope: !169)
!175 = !DILocation(line: 204, column: 5, scope: !169)
!176 = !DILocation(line: 204, scope: !169)
!177 = !DILocation(line: 205, column: 5, scope: !169)
!178 = !DILocation(line: 209, column: 5, scope: !169)
!179 = !DILocation(line: 206, column: 32, scope: !169)
!180 = !DILocation(line: 207, column: 13, scope: !169)
!181 = distinct !DISubprogram(name: "leading_ws", linkageName: "leading_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183}
!183 = !DILocalVariable(name: "i", scope: !181, file: !1, line: 214, type: !15)
!184 = !DILocation(line: 214, column: 5, scope: !181)
!185 = !DILocation(line: 214, scope: !181)
!186 = !DILocation(line: 215, column: 5, scope: !181)
!187 = !DILocation(line: 219, column: 5, scope: !181)
!188 = !DILocation(line: 216, column: 45, scope: !181)
!189 = !DILocation(line: 217, column: 11, scope: !181)
!190 = distinct !DISubprogram(name: "is_blank", linkageName: "is_blank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 224, column: 5, scope: !190)
!192 = distinct !DISubprogram(name: "has_trailing_ws", linkageName: "has_trailing_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195}
!194 = !DILocalVariable(name: "llen", scope: !192, file: !1, line: 229, type: !15)
!195 = !DILocalVariable(name: "last", scope: !192, file: !1, line: 231, type: !15)
!196 = !DILocation(line: 229, column: 5, scope: !192)
!197 = !DILocation(line: 229, scope: !192)
!198 = !DILocation(line: 230, column: 20, scope: !192)
!199 = !DILocation(line: 231, column: 5, scope: !192)
!200 = !DILocation(line: 231, scope: !192)
!201 = !DILocation(line: 232, column: 48, scope: !192)
!202 = !DILocation(line: 233, column: 5, scope: !192)
!203 = distinct !DISubprogram(name: "trimmed_starts_with", linkageName: "trimmed_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207, !208}
!205 = !DILocalVariable(name: "ws", scope: !203, file: !1, line: 238, type: !15)
!206 = !DILocalVariable(name: "plen", scope: !203, file: !1, line: 239, type: !15)
!207 = !DILocalVariable(name: "llen", scope: !203, file: !1, line: 240, type: !15)
!208 = !DILocalVariable(name: "i", scope: !203, file: !1, line: 242, type: !15)
!209 = !DILocation(line: 238, column: 5, scope: !203)
!210 = !DILocation(line: 238, scope: !203)
!211 = !DILocation(line: 239, column: 5, scope: !203)
!212 = !DILocation(line: 239, scope: !203)
!213 = !DILocation(line: 240, column: 5, scope: !203)
!214 = !DILocation(line: 240, scope: !203)
!215 = !DILocation(line: 241, column: 27, scope: !203)
!216 = !DILocation(line: 242, column: 5, scope: !203)
!217 = !DILocation(line: 242, scope: !203)
!218 = !DILocation(line: 243, column: 5, scope: !203)
!219 = !DILocation(line: 247, column: 5, scope: !203)
!220 = !DILocation(line: 244, column: 40, scope: !203)
!221 = !DILocation(line: 245, column: 11, scope: !203)
!222 = distinct !DISubprogram(name: "contains_from", linkageName: "contains_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225, !226, !227, !228}
!224 = !DILocalVariable(name: "llen", scope: !222, file: !1, line: 252, type: !15)
!225 = !DILocalVariable(name: "slen", scope: !222, file: !1, line: 253, type: !15)
!226 = !DILocalVariable(name: "i", scope: !222, file: !1, line: 256, type: !15)
!227 = !DILocalVariable(name: "matched", scope: !222, file: !1, line: 258, type: !15)
!228 = !DILocalVariable(name: "j", scope: !222, file: !1, line: 259, type: !15)
!229 = !DILocation(line: 252, column: 5, scope: !222)
!230 = !DILocation(line: 252, scope: !222)
!231 = !DILocation(line: 253, column: 5, scope: !222)
!232 = !DILocation(line: 253, scope: !222)
!233 = !DILocation(line: 254, column: 20, scope: !222)
!234 = !DILocation(line: 255, column: 29, scope: !222)
!235 = !DILocation(line: 256, column: 5, scope: !222)
!236 = !DILocation(line: 256, scope: !222)
!237 = !DILocation(line: 257, column: 5, scope: !222)
!238 = !DILocation(line: 258, column: 9, scope: !222)
!239 = !DILocation(line: 258, scope: !222)
!240 = !DILocation(line: 259, column: 9, scope: !222)
!241 = !DILocation(line: 259, scope: !222)
!242 = !DILocation(line: 260, column: 9, scope: !222)
!243 = !DILocation(line: 271, column: 5, scope: !222)
!244 = !DILocation(line: 265, column: 19, scope: !222)
!245 = !DILocation(line: 262, column: 25, scope: !222)
!246 = !DILocation(line: 263, column: 19, scope: !222)
!247 = !DILocation(line: 268, column: 22, scope: !222)
!248 = !DILocation(line: 269, column: 11, scope: !222)
!249 = distinct !DISubprogram(name: "line_contains", linkageName: "line_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 276, column: 5, scope: !249)
!251 = distinct !DISubprogram(name: "trimmed_eq", linkageName: "trimmed_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254}
!253 = !DILocalVariable(name: "ws", scope: !251, file: !1, line: 281, type: !15)
!254 = !DILocalVariable(name: "content", scope: !251, file: !1, line: 282, type: !15)
!255 = !DILocation(line: 281, column: 5, scope: !251)
!256 = !DILocation(line: 281, scope: !251)
!257 = !DILocation(line: 282, column: 5, scope: !251)
!258 = !DILocation(line: 282, scope: !251)
!259 = !DILocation(line: 283, column: 5, scope: !251)
!260 = distinct !DISubprogram(name: "is_return_line", linkageName: "is_return_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 288, column: 47, scope: !260)
!262 = !DILocation(line: 289, column: 37, scope: !260)
!263 = !DILocation(line: 290, column: 5, scope: !260)
!264 = distinct !DISubprogram(name: "is_close_brace", linkageName: "is_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 295, column: 5, scope: !264)
!266 = distinct !DISubprogram(name: "count_lines", linkageName: "count_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268, !269, !270}
!268 = !DILocalVariable(name: "slen", scope: !266, file: !1, line: 300, type: !15)
!269 = !DILocalVariable(name: "count", scope: !266, file: !1, line: 302, type: !15)
!270 = !DILocalVariable(name: "i", scope: !266, file: !1, line: 303, type: !15)
!271 = !DILocation(line: 300, column: 5, scope: !266)
!272 = !DILocation(line: 300, scope: !266)
!273 = !DILocation(line: 301, column: 20, scope: !266)
!274 = !DILocation(line: 302, column: 5, scope: !266)
!275 = !DILocation(line: 302, scope: !266)
!276 = !DILocation(line: 303, column: 5, scope: !266)
!277 = !DILocation(line: 303, scope: !266)
!278 = !DILocation(line: 304, column: 5, scope: !266)
!279 = !DILocation(line: 306, column: 11, scope: !266)
!280 = !DILocation(line: 305, column: 36, scope: !266)
!281 = !DILocation(line: 309, column: 39, scope: !266)
!282 = !DILocation(line: 310, column: 5, scope: !266)
!283 = distinct !DISubprogram(name: "find_line_comment", linkageName: "find_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285, !286, !287}
!285 = !DILocalVariable(name: "llen", scope: !283, file: !1, line: 315, type: !15)
!286 = !DILocalVariable(name: "in_string", scope: !283, file: !1, line: 316, type: !15)
!287 = !DILocalVariable(name: "i", scope: !283, file: !1, line: 317, type: !15)
!288 = !DILocation(line: 315, column: 5, scope: !283)
!289 = !DILocation(line: 315, scope: !283)
!290 = !DILocation(line: 316, column: 5, scope: !283)
!291 = !DILocation(line: 316, scope: !283)
!292 = !DILocation(line: 317, column: 5, scope: !283)
!293 = !DILocation(line: 317, scope: !283)
!294 = !DILocation(line: 318, column: 5, scope: !283)
!295 = !DILocation(line: 330, column: 5, scope: !283)
!296 = !DILocation(line: 321, column: 15, scope: !283)
!297 = !DILocation(line: 322, column: 13, scope: !283)
!298 = !DILocation(line: 324, column: 38, scope: !283)
!299 = !DILocation(line: 326, column: 54, scope: !283)
!300 = !DILocation(line: 328, column: 11, scope: !283)
!301 = distinct !DISubprogram(name: "has_block_comment_start", linkageName: "has_block_comment_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !302)
!302 = !{!303, !304, !305}
!303 = !DILocalVariable(name: "llen", scope: !301, file: !1, line: 335, type: !15)
!304 = !DILocalVariable(name: "in_str", scope: !301, file: !1, line: 336, type: !15)
!305 = !DILocalVariable(name: "i", scope: !301, file: !1, line: 337, type: !15)
!306 = !DILocation(line: 335, column: 5, scope: !301)
!307 = !DILocation(line: 335, scope: !301)
!308 = !DILocation(line: 336, column: 5, scope: !301)
!309 = !DILocation(line: 336, scope: !301)
!310 = !DILocation(line: 337, column: 5, scope: !301)
!311 = !DILocation(line: 337, scope: !301)
!312 = !DILocation(line: 338, column: 5, scope: !301)
!313 = !DILocation(line: 349, column: 5, scope: !301)
!314 = !DILocation(line: 340, column: 15, scope: !301)
!315 = !DILocation(line: 341, column: 13, scope: !301)
!316 = !DILocation(line: 343, column: 35, scope: !301)
!317 = !DILocation(line: 345, column: 54, scope: !301)
!318 = !DILocation(line: 347, column: 11, scope: !301)
!319 = distinct !DISubprogram(name: "lint_run_checks", linkageName: "lint_run_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !320)
!320 = !{!321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336}
!321 = !DILocalVariable(name: "slen", scope: !319, file: !1, line: 356, type: !15)
!322 = !DILocalVariable(name: "diag_count", scope: !319, file: !1, line: 357, type: !15)
!323 = !DILocalVariable(name: "line_num", scope: !319, file: !1, line: 358, type: !15)
!324 = !DILocalVariable(name: "pos", scope: !319, file: !1, line: 359, type: !15)
!325 = !DILocalVariable(name: "prev_was_return", scope: !319, file: !1, line: 360, type: !15)
!326 = !DILocalVariable(name: "in_block_comment", scope: !319, file: !1, line: 361, type: !15)
!327 = !DILocalVariable(name: "line", scope: !319, file: !1, line: 365, type: !15)
!328 = !DILocalVariable(name: "llen", scope: !319, file: !1, line: 366, type: !15)
!329 = !DILocalVariable(name: "line_in_block", scope: !319, file: !1, line: 370, type: !15)
!330 = !DILocalVariable(name: "cpos", scope: !319, file: !1, line: 384, type: !15)
!331 = !DILocalVariable(name: "comment", scope: !319, file: !1, line: 386, type: !15)
!332 = !DILocalVariable(name: "is_comment_line", scope: !319, file: !1, line: 414, type: !15)
!333 = !DILocalVariable(name: "next", scope: !319, file: !1, line: 428, type: !15)
!334 = !DILocalVariable(name: "total_lines", scope: !319, file: !1, line: 446, type: !15)
!335 = !DILocalVariable(name: "msg", scope: !319, file: !1, line: 451, type: !15)
!336 = !DILocalVariable(name: "summary", scope: !319, file: !1, line: 462, type: !15)
!337 = !DILocation(line: 356, column: 5, scope: !319)
!338 = !DILocation(line: 356, scope: !319)
!339 = !DILocation(line: 357, column: 5, scope: !319)
!340 = !DILocation(line: 357, scope: !319)
!341 = !DILocation(line: 358, column: 5, scope: !319)
!342 = !DILocation(line: 358, scope: !319)
!343 = !DILocation(line: 359, column: 5, scope: !319)
!344 = !DILocation(line: 359, scope: !319)
!345 = !DILocation(line: 360, column: 5, scope: !319)
!346 = !DILocation(line: 360, scope: !319)
!347 = !DILocation(line: 361, column: 5, scope: !319)
!348 = !DILocation(line: 361, scope: !319)
!349 = !DILocation(line: 364, column: 5, scope: !319)
!350 = !DILocation(line: 365, column: 9, scope: !319)
!351 = !DILocation(line: 365, scope: !319)
!352 = !DILocation(line: 366, column: 9, scope: !319)
!353 = !DILocation(line: 366, scope: !319)
!354 = !DILocation(line: 370, column: 9, scope: !319)
!355 = !DILocation(line: 370, scope: !319)
!356 = !DILocation(line: 446, column: 5, scope: !319)
!357 = !DILocation(line: 446, scope: !319)
!358 = !DILocation(line: 374, column: 31, scope: !319)
!359 = !DILocation(line: 373, column: 34, scope: !319)
!360 = !DILocation(line: 378, column: 61, scope: !319)
!361 = !DILocation(line: 396, column: 32, scope: !319)
!362 = !DILocation(line: 384, column: 17, scope: !319)
!363 = !DILocation(line: 384, scope: !319)
!364 = !DILocation(line: 389, column: 36, scope: !319)
!365 = !DILocation(line: 386, column: 21, scope: !319)
!366 = !DILocation(line: 386, scope: !319)
!367 = !DILocation(line: 408, column: 36, scope: !319)
!368 = !DILocation(line: 414, column: 9, scope: !319)
!369 = !DILocation(line: 414, scope: !319)
!370 = !DILocation(line: 416, column: 29, scope: !319)
!371 = !DILocation(line: 423, column: 28, scope: !319)
!372 = !DILocation(line: 428, column: 9, scope: !319)
!373 = !DILocation(line: 428, scope: !319)
!374 = !DILocation(line: 429, column: 9, scope: !319)
!375 = !DILocation(line: 436, column: 22, scope: !319)
!376 = !DILocation(line: 431, column: 22, scope: !319)
!377 = !DILocation(line: 432, column: 26, scope: !319)
!378 = !DILocation(line: 433, column: 21, scope: !319)
!379 = !DILocation(line: 434, column: 22, scope: !319)
!380 = !DILocation(line: 441, column: 17, scope: !319)
!381 = !DILocation(line: 455, column: 24, scope: !319)
!382 = !DILocation(line: 451, column: 13, scope: !319)
!383 = !DILocation(line: 451, scope: !319)
!384 = !DILocation(line: 452, column: 17, scope: !319)
!385 = !DILocation(line: 453, column: 17, scope: !319)
!386 = !DILocation(line: 463, column: 21, scope: !319)
!387 = !DILocation(line: 468, column: 5, scope: !319)
!388 = !DILocation(line: 462, column: 13, scope: !319)
!389 = !DILocation(line: 462, scope: !319)

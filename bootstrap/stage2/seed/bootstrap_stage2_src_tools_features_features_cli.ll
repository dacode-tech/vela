; ModuleID = 'bootstrap/stage2/src/tools/features/features_cli.vl'
source_filename = "bootstrap/stage2/src/tools/features/features_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" [default: \00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"  (\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"    requires: \00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.27 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"], \00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"feature(\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.48 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"Usage: vela features [options] <file.vl> [file2.vl ...]\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Options:\00" }>
@.vstr.51 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"  --json      Output in JSON format\00" }>
@.vstr.52 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"  -h, --help  Print this help\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"Scans source files for @feature declarations and displays them.\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--json\00" }>
@.vstr.58 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela features: error: no input files specified\00" }>
@.vstr.59 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Features:\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--json\00" }>
@.vstr.63 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela features: warning: cannot read \00" }>
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.66 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" features found\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" in \00" }>
@.vstr.68 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" files\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @print(i64)

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__libc_strlen(i64)

declare i64 @__libc_exit(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @fmt_dquote_str()

declare i64 @fmt_lbrace_str()

declare i64 @fmt_rbrace_str()

declare i64 @__vela_store_byte(i64, i64, i64)

define internal i64 @scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @feat_make_arg(i64 %0) !dbg !10 {
entry:
  %i = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %i, align 8, !dbg !5
  %i1 = load i64, ptr %i, align 8, !dbg !15, !tbaa !6
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !15
  %cstr = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %cstr, align 8, !dbg !15
    #dbg_declare(ptr %cstr, !12, !DIExpression(), !16)
  %call2 = call i64 @__libc_strlen(i64 %call), !dbg !17
  %slen = alloca i64, align 8, !dbg !17
  store i64 %call2, ptr %slen, align 8, !dbg !17
    #dbg_declare(ptr %slen, !14, !DIExpression(), !18)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %call2), !dbg !19
  ret i64 %strlit, !dbg !19
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define internal i64 @feat_read_file(i64 %0) !dbg !20 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %path_cstr, align 8, !dbg !19
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !26, !tbaa !6
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !26
  %fd = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %fd, align 8, !dbg !26
    #dbg_declare(ptr %fd, !22, !DIExpression(), !27)
  %lt = icmp slt i64 %call, 0, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !29
  %size = alloca i64, align 8, !dbg !29
  store i64 %call2, ptr %size, align 8, !dbg !29
    #dbg_declare(ptr %size, !23, !DIExpression(), !30)
  %lt3 = icmp slt i64 %call2, 0, !dbg !29
  %lt.i644 = zext i1 %lt3 to i64, !dbg !29
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !29
  br i1 %cond5, label %then6, label %else7, !dbg !29

then6:                                            ; preds = %merge
  %call9 = call i64 @__libc_close(i64 %call), !dbg !29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !31

else7:                                            ; preds = %merge
  br label %merge8, !dbg !31

merge8:                                           ; preds = %else7
  %eq = icmp eq i64 %call2, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond10, label %then11, label %else12, !dbg !31

then11:                                           ; preds = %merge8
  %call14 = call i64 @__libc_close(i64 %call), !dbg !31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !32

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !32

merge13:                                          ; preds = %else12
  %call15 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !32
  %add = add i64 %call2, 1, !dbg !33
  %call16 = call i64 @__vela_page_alloc(i64 %add), !dbg !33
  %buf = alloca i64, align 8, !dbg !33
  store i64 %call16, ptr %buf, align 8, !dbg !33
    #dbg_declare(ptr %buf, !24, !DIExpression(), !34)
  %eq17 = icmp eq i64 %call16, 0, !dbg !33
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !33
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !33
  br i1 %cond19, label %then20, label %else21, !dbg !33

then20:                                           ; preds = %merge13
  %call23 = call i64 @__libc_close(i64 %call), !dbg !33
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !35

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !35

merge22:                                          ; preds = %else21
  %call24 = call i64 @__libc_read(i64 %call, i64 %call16, i64 %call2), !dbg !36
  %n = alloca i64, align 8, !dbg !36
  store i64 %call24, ptr %n, align 8, !dbg !36
    #dbg_declare(ptr %n, !25, !DIExpression(), !37)
  %call25 = call i64 @__libc_close(i64 %call), !dbg !36
  %le = icmp sle i64 %call24, 0, !dbg !36
  %le.i64 = zext i1 %le to i64, !dbg !36
  %cond26 = trunc i64 %le.i64 to i1, !dbg !36
  br i1 %cond26, label %then27, label %else28, !dbg !36

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !38

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !38

merge29:                                          ; preds = %else28
  %call30 = call i64 @__vela_store_byte(i64 %call16, i64 %call24, i64 0), !dbg !38
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call16, i64 %call24), !dbg !39
  ret i64 %strlit, !dbg !39
}

define internal i64 @feat_skip_ws(i64 %0, i64 %1, i64 %2) !dbg !40 {
entry:
  %source = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %source, align 8, !dbg !39
  %pos = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %pos, align 8, !dbg !39
  %len = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %len, align 8, !dbg !39
  %p = alloca i64, align 8, !dbg !44
  %pos1 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !6
  store i64 %pos1, ptr %p, align 8, !dbg !44, !tbaa !6
    #dbg_declare(ptr %p, !42, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !46, !tbaa !6
  %len3 = load i64, ptr %len, align 8, !dbg !46, !tbaa !6
  %lt = icmp slt i64 %p2, %len3, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %source4 = load i64, ptr %source, align 8, !dbg !47, !tbaa !6
  %p5 = load i64, ptr %p, align 8, !dbg !47, !tbaa !6
  %call = call i64 @byte_at(i64 %source4, i64 %p5), !dbg !47
  %b = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %b, align 8, !dbg !47
    #dbg_declare(ptr %b, !43, !DIExpression(), !48)
  %ne = icmp ne i64 %call, 32, !dbg !47
  %ne.i64 = zext i1 %ne to i64, !dbg !47
  %and.l = trunc i64 %ne.i64 to i1, !dbg !47
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !47

while.end:                                        ; preds = %then, %while.cond
  %p24 = load i64, ptr %p, align 8, !dbg !49, !tbaa !6
  ret i64 %p24, !dbg !49

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %call, 9, !dbg !47
  %ne.i647 = zext i1 %ne6 to i64, !dbg !47
  %and.r = trunc i64 %ne.i647 to i1, !dbg !47
  br label %and.merge, !dbg !47

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !47
  %and.l8 = trunc i64 %and to i1, !dbg !47
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !47

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %call, 10, !dbg !47
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !47
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !47
  br label %and.merge10, !dbg !47

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !47
  %and.l15 = trunc i64 %and14 to i1, !dbg !47
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !47

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %call, 13, !dbg !47
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !47
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !47
  br label %and.merge17, !dbg !47

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !47
  %cond22 = trunc i64 %and21 to i1, !dbg !47
  br i1 %cond22, label %then, label %else, !dbg !47

then:                                             ; preds = %and.merge17
  br label %while.end, !dbg !50

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !50
  %p23 = load i64, ptr %p, align 8, !dbg !51, !tbaa !6
  %add = add i64 %p23, 1, !dbg !51
  store i64 %add, ptr %p, align 8, !dbg !51, !tbaa !6
  br label %while.cond, !dbg !51

post.break:                                       ; No predecessors!
  br label %merge, !dbg !50
}

define internal i64 @feat_match(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !52 {
entry:
  %source = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %source, align 8, !dbg !49
  %pos = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %pos, align 8, !dbg !49
  %keyword = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %keyword, align 8, !dbg !49
  %slen = alloca i64, align 8, !dbg !49
  store i64 %3, ptr %slen, align 8, !dbg !49
  %keyword1 = load i64, ptr %keyword, align 8, !dbg !56, !tbaa !6
  %call = call i64 @strlen(i64 %keyword1), !dbg !56
  %klen = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %klen, align 8, !dbg !56
    #dbg_declare(ptr %klen, !54, !DIExpression(), !57)
  %pos2 = load i64, ptr %pos, align 8, !dbg !56, !tbaa !6
  %add = add i64 %pos2, %call, !dbg !56
  %slen3 = load i64, ptr %slen, align 8, !dbg !56, !tbaa !6
  %gt = icmp sgt i64 %add, %slen3, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 0, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !6
    #dbg_declare(ptr %i, !55, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %lt = icmp slt i64 %i4, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond5, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %source6 = load i64, ptr %source, align 8, !dbg !61, !tbaa !6
  %pos7 = load i64, ptr %pos, align 8, !dbg !61, !tbaa !6
  %i8 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %add9 = add i64 %pos7, %i8, !dbg !61
  %call10 = call i64 @byte_at(i64 %source6, i64 %add9), !dbg !61
  %keyword11 = load i64, ptr %keyword, align 8, !dbg !61, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %call13 = call i64 @byte_at(i64 %keyword11, i64 %i12), !dbg !61
  %ne = icmp ne i64 %call10, %call13, !dbg !61
  %ne.i64 = zext i1 %ne to i64, !dbg !61
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !61
  br i1 %cond14, label %then15, label %else16, !dbg !61

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !62

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !63

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !63

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %add19 = add i64 %i18, 1, !dbg !64
  store i64 %add19, ptr %i, align 8, !dbg !64, !tbaa !6
  br label %while.cond, !dbg !64
}

define internal i64 @feat_substr(i64 %0, i64 %1, i64 %2) !dbg !65 {
entry:
  %source = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %source, align 8, !dbg !62
  %from = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %from, align 8, !dbg !62
  %to = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %to, align 8, !dbg !62
  %to1 = load i64, ptr %to, align 8, !dbg !62, !tbaa !6
  %from2 = load i64, ptr %from, align 8, !dbg !62, !tbaa !6
  %le = icmp sle i64 %to1, %from2, !dbg !62
  %le.i64 = zext i1 %le to i64, !dbg !62
  %cond = trunc i64 %le.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %to3 = load i64, ptr %to, align 8, !dbg !71, !tbaa !6
  %from4 = load i64, ptr %from, align 8, !dbg !71, !tbaa !6
  %sub = sub i64 %to3, %from4, !dbg !71
  %len = alloca i64, align 8, !dbg !71
  store i64 %sub, ptr %len, align 8, !dbg !71
    #dbg_declare(ptr %len, !67, !DIExpression(), !72)
  %add = add i64 %sub, 1, !dbg !73
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !73
  %buf = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %buf, align 8, !dbg !73
    #dbg_declare(ptr %buf, !68, !DIExpression(), !74)
  %eq = icmp eq i64 %call, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !75

else7:                                            ; preds = %merge
  br label %merge8, !dbg !75

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !76
  store i64 0, ptr %i, align 8, !dbg !76, !tbaa !6
    #dbg_declare(ptr %i, !69, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %while.body, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %lt = icmp slt i64 %i9, %sub, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond10, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %source12 = load i64, ptr %source, align 8, !dbg !78, !tbaa !6
  %from13 = load i64, ptr %from, align 8, !dbg !78, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %add15 = add i64 %from13, %i14, !dbg !78
  %call16 = call i64 @byte_at(i64 %source12, i64 %add15), !dbg !78
  %call17 = call i64 @__vela_store_byte(i64 %call, i64 %i11, i64 %call16), !dbg !78
  %i18 = load i64, ptr %i, align 8, !dbg !79, !tbaa !6
  %add19 = add i64 %i18, 1, !dbg !79
  store i64 %add19, ptr %i, align 8, !dbg !79, !tbaa !6
  br label %while.cond, !dbg !79

while.end:                                        ; preds = %while.cond
  %call20 = call i64 @__vela_store_byte(i64 %call, i64 %sub, i64 0), !dbg !79
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %sub), !dbg !80
  ret i64 %strlit, !dbg !80
}

define internal i64 @print_feature_text(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !81 {
entry:
  %name = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %name, align 8, !dbg !80
  %default_val = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %default_val, align 8, !dbg !80
  %desc = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %desc, align 8, !dbg !80
  %req = alloca i64, align 8, !dbg !80
  store i64 %3, ptr %req, align 8, !dbg !80
  %file_path = alloca i64, align 8, !dbg !80
  store i64 %4, ptr %file_path, align 8, !dbg !80
  %call = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !80
  %name1 = load i64, ptr %name, align 8, !dbg !80, !tbaa !6
  %call2 = call i64 @print(i64 %name1), !dbg !80
  %call3 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !80
  %default_val4 = load i64, ptr %default_val, align 8, !dbg !80, !tbaa !6
  %cond = trunc i64 %default_val4 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %call5 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !80
  br label %merge, !dbg !80

else:                                             ; preds = %entry
  %call6 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !80
  br label %merge, !dbg !80

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call6, %else ], !dbg !80
  %call7 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !80
  %file_path8 = load i64, ptr %file_path, align 8, !dbg !80, !tbaa !6
  %call9 = call i64 @strlen(i64 %file_path8), !dbg !80
  %gt = icmp sgt i64 %call9, 0, !dbg !80
  %gt.i64 = zext i1 %gt to i64, !dbg !80
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !80
  br i1 %cond10, label %then11, label %else12, !dbg !80

then11:                                           ; preds = %merge
  %call14 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !80
  %file_path15 = load i64, ptr %file_path, align 8, !dbg !80, !tbaa !6
  %call16 = call i64 @print(i64 %file_path15), !dbg !80
  %call17 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !80
  br label %merge13, !dbg !80

else12:                                           ; preds = %merge
  br label %merge13, !dbg !80

merge13:                                          ; preds = %else12, %then11
  %ifval18 = phi i64 [ %call17, %then11 ], [ 0, %else12 ], !dbg !80
  %call19 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !80
  %desc20 = load i64, ptr %desc, align 8, !dbg !80, !tbaa !6
  %call21 = call i64 @strlen(i64 %desc20), !dbg !80
  %gt22 = icmp sgt i64 %call21, 0, !dbg !80
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !80
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !80
  br i1 %cond24, label %then25, label %else26, !dbg !80

then25:                                           ; preds = %merge13
  %call28 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !80
  %desc29 = load i64, ptr %desc, align 8, !dbg !80, !tbaa !6
  %call30 = call i64 @println(i64 %desc29), !dbg !80
  br label %merge27, !dbg !80

else26:                                           ; preds = %merge13
  br label %merge27, !dbg !80

merge27:                                          ; preds = %else26, %then25
  %ifval31 = phi i64 [ %call30, %then25 ], [ 0, %else26 ], !dbg !80
  %req32 = load i64, ptr %req, align 8, !dbg !80, !tbaa !6
  %call33 = call i64 @strlen(i64 %req32), !dbg !80
  %gt34 = icmp sgt i64 %call33, 0, !dbg !80
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !80
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !80
  br i1 %cond36, label %then37, label %else38, !dbg !80

then37:                                           ; preds = %merge27
  %call40 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !80
  %req41 = load i64, ptr %req, align 8, !dbg !80, !tbaa !6
  %call42 = call i64 @println(i64 %req41), !dbg !80
  br label %merge39, !dbg !80

else38:                                           ; preds = %merge27
  br label %merge39, !dbg !80

merge39:                                          ; preds = %else38, %then37
  %ifval43 = phi i64 [ %call42, %then37 ], [ 0, %else38 ], !dbg !80
  %call44 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !80
  ret i64 %call44, !dbg !80
}

define internal i64 @print_feature_json(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !82 {
entry:
  %name = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %name, align 8, !dbg !80
  %default_val = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %default_val, align 8, !dbg !80
  %desc = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %desc, align 8, !dbg !80
  %req_json = alloca i64, align 8, !dbg !80
  store i64 %3, ptr %req_json, align 8, !dbg !80
  %file_path = alloca i64, align 8, !dbg !80
  store i64 %4, ptr %file_path, align 8, !dbg !80
  %call = call i64 @fmt_dquote_str(), !dbg !88
  %dq = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %dq, align 8, !dbg !88
    #dbg_declare(ptr %dq, !84, !DIExpression(), !89)
  %call1 = call i64 @fmt_lbrace_str(), !dbg !90
  %lb = alloca i64, align 8, !dbg !90
  store i64 %call1, ptr %lb, align 8, !dbg !90
    #dbg_declare(ptr %lb, !85, !DIExpression(), !91)
  %call2 = call i64 @fmt_rbrace_str(), !dbg !92
  %rb = alloca i64, align 8, !dbg !92
  store i64 %call2, ptr %rb, align 8, !dbg !92
    #dbg_declare(ptr %rb, !86, !DIExpression(), !93)
  %out = alloca i64, align 8, !dbg !94
  %call3 = call i64 @scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call1), !dbg !94
  store i64 %call3, ptr %out, align 8, !dbg !94, !tbaa !6
    #dbg_declare(ptr %out, !87, !DIExpression(), !95)
  %out4 = load i64, ptr %out, align 8, !dbg !96, !tbaa !6
  %call5 = call i64 @scat(i64 %out4, i64 %call), !dbg !96
  store i64 %call5, ptr %out, align 8, !dbg !96, !tbaa !6
  %out6 = load i64, ptr %out, align 8, !dbg !97, !tbaa !6
  %call7 = call i64 @scat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !97
  store i64 %call7, ptr %out, align 8, !dbg !97, !tbaa !6
  %out8 = load i64, ptr %out, align 8, !dbg !98, !tbaa !6
  %call9 = call i64 @scat(i64 %out8, i64 %call), !dbg !98
  store i64 %call9, ptr %out, align 8, !dbg !98, !tbaa !6
  %out10 = load i64, ptr %out, align 8, !dbg !99, !tbaa !6
  %call11 = call i64 @scat(i64 %out10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !99
  store i64 %call11, ptr %out, align 8, !dbg !99, !tbaa !6
  %out12 = load i64, ptr %out, align 8, !dbg !100, !tbaa !6
  %call13 = call i64 @scat(i64 %out12, i64 %call), !dbg !100
  store i64 %call13, ptr %out, align 8, !dbg !100, !tbaa !6
  %out14 = load i64, ptr %out, align 8, !dbg !101, !tbaa !6
  %name15 = load i64, ptr %name, align 8, !dbg !101, !tbaa !6
  %call16 = call i64 @scat(i64 %out14, i64 %name15), !dbg !101
  store i64 %call16, ptr %out, align 8, !dbg !101, !tbaa !6
  %out17 = load i64, ptr %out, align 8, !dbg !102, !tbaa !6
  %call18 = call i64 @scat(i64 %out17, i64 %call), !dbg !102
  store i64 %call18, ptr %out, align 8, !dbg !102, !tbaa !6
  %out19 = load i64, ptr %out, align 8, !dbg !103, !tbaa !6
  %call20 = call i64 @scat(i64 %out19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !103
  store i64 %call20, ptr %out, align 8, !dbg !103, !tbaa !6
  %out21 = load i64, ptr %out, align 8, !dbg !104, !tbaa !6
  %call22 = call i64 @scat(i64 %out21, i64 %call), !dbg !104
  store i64 %call22, ptr %out, align 8, !dbg !104, !tbaa !6
  %out23 = load i64, ptr %out, align 8, !dbg !105, !tbaa !6
  %call24 = call i64 @scat(i64 %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !105
  store i64 %call24, ptr %out, align 8, !dbg !105, !tbaa !6
  %out25 = load i64, ptr %out, align 8, !dbg !106, !tbaa !6
  %call26 = call i64 @scat(i64 %out25, i64 %call), !dbg !106
  store i64 %call26, ptr %out, align 8, !dbg !106, !tbaa !6
  %out27 = load i64, ptr %out, align 8, !dbg !107, !tbaa !6
  %call28 = call i64 @scat(i64 %out27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !107
  store i64 %call28, ptr %out, align 8, !dbg !107, !tbaa !6
  %default_val29 = load i64, ptr %default_val, align 8, !dbg !107, !tbaa !6
  %cond = trunc i64 %default_val29 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  %out30 = load i64, ptr %out, align 8, !dbg !108, !tbaa !6
  %call31 = call i64 @scat(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !108
  store i64 %call31, ptr %out, align 8, !dbg !108, !tbaa !6
  br label %merge, !dbg !108

else:                                             ; preds = %entry
  %out32 = load i64, ptr %out, align 8, !dbg !109, !tbaa !6
  %call33 = call i64 @scat(i64 %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !109
  store i64 %call33, ptr %out, align 8, !dbg !109, !tbaa !6
  br label %merge, !dbg !109

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call31, %then ], [ %call33, %else ], !dbg !109
  %out34 = load i64, ptr %out, align 8, !dbg !110, !tbaa !6
  %call35 = call i64 @scat(i64 %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !110
  store i64 %call35, ptr %out, align 8, !dbg !110, !tbaa !6
  %out36 = load i64, ptr %out, align 8, !dbg !111, !tbaa !6
  %call37 = call i64 @scat(i64 %out36, i64 %call), !dbg !111
  store i64 %call37, ptr %out, align 8, !dbg !111, !tbaa !6
  %out38 = load i64, ptr %out, align 8, !dbg !112, !tbaa !6
  %call39 = call i64 @scat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !112
  store i64 %call39, ptr %out, align 8, !dbg !112, !tbaa !6
  %out40 = load i64, ptr %out, align 8, !dbg !113, !tbaa !6
  %call41 = call i64 @scat(i64 %out40, i64 %call), !dbg !113
  store i64 %call41, ptr %out, align 8, !dbg !113, !tbaa !6
  %out42 = load i64, ptr %out, align 8, !dbg !114, !tbaa !6
  %call43 = call i64 @scat(i64 %out42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !114
  store i64 %call43, ptr %out, align 8, !dbg !114, !tbaa !6
  %out44 = load i64, ptr %out, align 8, !dbg !115, !tbaa !6
  %call45 = call i64 @scat(i64 %out44, i64 %call), !dbg !115
  store i64 %call45, ptr %out, align 8, !dbg !115, !tbaa !6
  %out46 = load i64, ptr %out, align 8, !dbg !116, !tbaa !6
  %desc47 = load i64, ptr %desc, align 8, !dbg !116, !tbaa !6
  %call48 = call i64 @scat(i64 %out46, i64 %desc47), !dbg !116
  store i64 %call48, ptr %out, align 8, !dbg !116, !tbaa !6
  %out49 = load i64, ptr %out, align 8, !dbg !117, !tbaa !6
  %call50 = call i64 @scat(i64 %out49, i64 %call), !dbg !117
  store i64 %call50, ptr %out, align 8, !dbg !117, !tbaa !6
  %out51 = load i64, ptr %out, align 8, !dbg !118, !tbaa !6
  %call52 = call i64 @scat(i64 %out51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !118
  store i64 %call52, ptr %out, align 8, !dbg !118, !tbaa !6
  %out53 = load i64, ptr %out, align 8, !dbg !119, !tbaa !6
  %call54 = call i64 @scat(i64 %out53, i64 %call), !dbg !119
  store i64 %call54, ptr %out, align 8, !dbg !119, !tbaa !6
  %out55 = load i64, ptr %out, align 8, !dbg !120, !tbaa !6
  %call56 = call i64 @scat(i64 %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !120
  store i64 %call56, ptr %out, align 8, !dbg !120, !tbaa !6
  %out57 = load i64, ptr %out, align 8, !dbg !121, !tbaa !6
  %call58 = call i64 @scat(i64 %out57, i64 %call), !dbg !121
  store i64 %call58, ptr %out, align 8, !dbg !121, !tbaa !6
  %out59 = load i64, ptr %out, align 8, !dbg !122, !tbaa !6
  %call60 = call i64 @scat(i64 %out59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !122
  store i64 %call60, ptr %out, align 8, !dbg !122, !tbaa !6
  %out61 = load i64, ptr %out, align 8, !dbg !123, !tbaa !6
  %req_json62 = load i64, ptr %req_json, align 8, !dbg !123, !tbaa !6
  %call63 = call i64 @scat(i64 %out61, i64 %req_json62), !dbg !123
  store i64 %call63, ptr %out, align 8, !dbg !123, !tbaa !6
  %out64 = load i64, ptr %out, align 8, !dbg !124, !tbaa !6
  %call65 = call i64 @scat(i64 %out64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !124
  store i64 %call65, ptr %out, align 8, !dbg !124, !tbaa !6
  %out66 = load i64, ptr %out, align 8, !dbg !125, !tbaa !6
  %call67 = call i64 @scat(i64 %out66, i64 %call), !dbg !125
  store i64 %call67, ptr %out, align 8, !dbg !125, !tbaa !6
  %out68 = load i64, ptr %out, align 8, !dbg !126, !tbaa !6
  %call69 = call i64 @scat(i64 %out68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !126
  store i64 %call69, ptr %out, align 8, !dbg !126, !tbaa !6
  %out70 = load i64, ptr %out, align 8, !dbg !127, !tbaa !6
  %call71 = call i64 @scat(i64 %out70, i64 %call), !dbg !127
  store i64 %call71, ptr %out, align 8, !dbg !127, !tbaa !6
  %out72 = load i64, ptr %out, align 8, !dbg !128, !tbaa !6
  %call73 = call i64 @scat(i64 %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !128
  store i64 %call73, ptr %out, align 8, !dbg !128, !tbaa !6
  %out74 = load i64, ptr %out, align 8, !dbg !129, !tbaa !6
  %call75 = call i64 @scat(i64 %out74, i64 %call), !dbg !129
  store i64 %call75, ptr %out, align 8, !dbg !129, !tbaa !6
  %out76 = load i64, ptr %out, align 8, !dbg !130, !tbaa !6
  %file_path77 = load i64, ptr %file_path, align 8, !dbg !130, !tbaa !6
  %call78 = call i64 @scat(i64 %out76, i64 %file_path77), !dbg !130
  store i64 %call78, ptr %out, align 8, !dbg !130, !tbaa !6
  %out79 = load i64, ptr %out, align 8, !dbg !131, !tbaa !6
  %call80 = call i64 @scat(i64 %out79, i64 %call), !dbg !131
  store i64 %call80, ptr %out, align 8, !dbg !131, !tbaa !6
  %out81 = load i64, ptr %out, align 8, !dbg !132, !tbaa !6
  %call82 = call i64 @scat(i64 %out81, i64 %call2), !dbg !132
  store i64 %call82, ptr %out, align 8, !dbg !132, !tbaa !6
  %out83 = load i64, ptr %out, align 8, !dbg !132, !tbaa !6
  %call84 = call i64 @print(i64 %out83), !dbg !132
  ret i64 %call84, !dbg !132
}

define internal i64 @feat_in_line_comment(i64 %0, i64 %1) !dbg !133 {
entry:
  %source = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %source, align 8, !dbg !132
  %pos = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %pos, align 8, !dbg !132
  %p = alloca i64, align 8, !dbg !137
  %pos1 = load i64, ptr %pos, align 8, !dbg !137, !tbaa !6
  %sub = sub i64 %pos1, 1, !dbg !137
  store i64 %sub, ptr %p, align 8, !dbg !137, !tbaa !6
    #dbg_declare(ptr %p, !135, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %merge24, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !139, !tbaa !6
  %ge = icmp sge i64 %p2, 0, !dbg !139
  %ge.i64 = zext i1 %ge to i64, !dbg !139
  %cond = trunc i64 %ge.i64 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %source3 = load i64, ptr %source, align 8, !dbg !140, !tbaa !6
  %p4 = load i64, ptr %p, align 8, !dbg !140, !tbaa !6
  %call = call i64 @byte_at(i64 %source3, i64 %p4), !dbg !140
  %b = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %b, align 8, !dbg !140
    #dbg_declare(ptr %b, !136, !DIExpression(), !141)
  %eq = icmp eq i64 %call, 10, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond5, label %then, label %else, !dbg !140

while.end:                                        ; preds = %then, %while.cond
  ret i64 0, !dbg !142

then:                                             ; preds = %while.body
  br label %while.end, !dbg !143

else:                                             ; preds = %while.body
  br label %merge, !dbg !143

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !143
  %eq6 = icmp eq i64 %call, 47, !dbg !143
  %eq.i647 = zext i1 %eq6 to i64, !dbg !143
  %and.l = trunc i64 %eq.i647 to i1, !dbg !143
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !143

post.break:                                       ; No predecessors!
  br label %merge, !dbg !143

and.rhs:                                          ; preds = %merge
  %p8 = load i64, ptr %p, align 8, !dbg !143, !tbaa !6
  %add = add i64 %p8, 1, !dbg !143
  %pos9 = load i64, ptr %pos, align 8, !dbg !143, !tbaa !6
  %lt = icmp slt i64 %add, %pos9, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %and.r = trunc i64 %lt.i64 to i1, !dbg !143
  br label %and.merge, !dbg !143

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !143
  %and.l10 = trunc i64 %and to i1, !dbg !143
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !143

and.rhs11:                                        ; preds = %and.merge
  %source13 = load i64, ptr %source, align 8, !dbg !143, !tbaa !6
  %p14 = load i64, ptr %p, align 8, !dbg !143, !tbaa !6
  %add15 = add i64 %p14, 1, !dbg !143
  %call16 = call i64 @byte_at(i64 %source13, i64 %add15), !dbg !143
  %eq17 = icmp eq i64 %call16, 47, !dbg !143
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !143
  %and.r19 = trunc i64 %eq.i6418 to i1, !dbg !143
  br label %and.merge12, !dbg !143

and.merge12:                                      ; preds = %and.rhs11, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %eq.i6418, %and.rhs11 ], !dbg !143
  %cond21 = trunc i64 %and20 to i1, !dbg !143
  br i1 %cond21, label %then22, label %else23, !dbg !143

then22:                                           ; preds = %and.merge12
  ret i64 1, !dbg !144

else23:                                           ; preds = %and.merge12
  br label %merge24, !dbg !144

merge24:                                          ; preds = %else23
  %p25 = load i64, ptr %p, align 8, !dbg !145, !tbaa !6
  %sub26 = sub i64 %p25, 1, !dbg !145
  store i64 %sub26, ptr %p, align 8, !dbg !145, !tbaa !6
  br label %while.cond, !dbg !145
}

define internal i64 @scan_and_print(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !146 {
entry:
  %source = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %source, align 8, !dbg !142
  %file_path = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %file_path, align 8, !dbg !142
  %format = alloca i64, align 8, !dbg !142
  store i64 %2, ptr %format, align 8, !dbg !142
  %offset = alloca i64, align 8, !dbg !142
  store i64 %3, ptr %offset, align 8, !dbg !142
  %source1 = load i64, ptr %source, align 8, !dbg !173, !tbaa !6
  %call = call i64 @strlen(i64 %source1), !dbg !173
  %slen = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %slen, align 8, !dbg !173
    #dbg_declare(ptr %slen, !148, !DIExpression(), !174)
  %pos = alloca i64, align 8, !dbg !175
  store i64 0, ptr %pos, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %pos, !149, !DIExpression(), !176)
  %count = alloca i64, align 8, !dbg !177
  store i64 0, ptr %count, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %count, !150, !DIExpression(), !178)
  br label %while.cond, !dbg !179

while.cond:                                       ; preds = %merge441, %then24, %then13, %then, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !179, !tbaa !6
  %lt = icmp slt i64 %pos2, %call, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %cond = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %cond, label %while.body, label %while.end, !dbg !179

while.body:                                       ; preds = %while.cond
  %source3 = load i64, ptr %source, align 8, !dbg !179, !tbaa !6
  %pos4 = load i64, ptr %pos, align 8, !dbg !179, !tbaa !6
  %call5 = call i64 @byte_at(i64 %source3, i64 %pos4), !dbg !179
  %ne = icmp ne i64 %call5, 64, !dbg !179
  %ne.i64 = zext i1 %ne to i64, !dbg !179
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !179
  br i1 %cond6, label %then, label %else, !dbg !179

while.end:                                        ; preds = %while.cond
  %count465 = load i64, ptr %count, align 8, !dbg !180, !tbaa !6
  ret i64 %count465, !dbg !180

then:                                             ; preds = %while.body
  %pos7 = load i64, ptr %pos, align 8, !dbg !181, !tbaa !6
  %add = add i64 %pos7, 1, !dbg !181
  store i64 %add, ptr %pos, align 8, !dbg !181, !tbaa !6
  br label %while.cond, !dbg !182

else:                                             ; preds = %while.body
  br label %merge, !dbg !182

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !182
  %source8 = load i64, ptr %source, align 8, !dbg !182, !tbaa !6
  %pos9 = load i64, ptr %pos, align 8, !dbg !182, !tbaa !6
  %add10 = add i64 %pos9, 1, !dbg !182
  %call11 = call i64 @feat_match(i64 %source8, i64 %add10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call), !dbg !182
  %not.cmp = icmp eq i64 %call11, 0, !dbg !182
  %not = zext i1 %not.cmp to i64, !dbg !182
  %cond12 = trunc i64 %not to i1, !dbg !182
  br i1 %cond12, label %then13, label %else14, !dbg !182

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !182

then13:                                           ; preds = %merge
  %pos16 = load i64, ptr %pos, align 8, !dbg !183, !tbaa !6
  %add17 = add i64 %pos16, 1, !dbg !183
  store i64 %add17, ptr %pos, align 8, !dbg !183, !tbaa !6
  br label %while.cond, !dbg !184

else14:                                           ; preds = %merge
  br label %merge15, !dbg !184

merge15:                                          ; preds = %else14, %post.cont18
  %ifval19 = phi i64 [ 0, %post.cont18 ], [ 0, %else14 ], !dbg !184
  %source20 = load i64, ptr %source, align 8, !dbg !184, !tbaa !6
  %pos21 = load i64, ptr %pos, align 8, !dbg !184, !tbaa !6
  %call22 = call i64 @feat_in_line_comment(i64 %source20, i64 %pos21), !dbg !184
  %cond23 = trunc i64 %call22 to i1, !dbg !184
  br i1 %cond23, label %then24, label %else25, !dbg !184

post.cont18:                                      ; No predecessors!
  br label %merge15, !dbg !184

then24:                                           ; preds = %merge15
  %pos27 = load i64, ptr %pos, align 8, !dbg !185, !tbaa !6
  %add28 = add i64 %pos27, 1, !dbg !185
  store i64 %add28, ptr %pos, align 8, !dbg !185, !tbaa !6
  br label %while.cond, !dbg !186

else25:                                           ; preds = %merge15
  br label %merge26, !dbg !186

merge26:                                          ; preds = %else25, %post.cont29
  %ifval30 = phi i64 [ 0, %post.cont29 ], [ 0, %else25 ], !dbg !186
  %pos31 = load i64, ptr %pos, align 8, !dbg !187, !tbaa !6
  %add32 = add i64 %pos31, 9, !dbg !187
  %args_start = alloca i64, align 8, !dbg !187
  store i64 %add32, ptr %args_start, align 8, !dbg !187
    #dbg_declare(ptr %args_start, !151, !DIExpression(), !188)
  %depth = alloca i64, align 8, !dbg !189
  store i64 1, ptr %depth, align 8, !dbg !189, !tbaa !6
    #dbg_declare(ptr %depth, !152, !DIExpression(), !190)
  %aend = alloca i64, align 8, !dbg !191
  store i64 0, ptr %aend, align 8, !dbg !191, !tbaa !6
    #dbg_declare(ptr %aend, !153, !DIExpression(), !192)
  store i64 %add32, ptr %aend, align 8, !dbg !193, !tbaa !6
  br label %while.cond33, !dbg !194

post.cont29:                                      ; No predecessors!
  br label %merge26, !dbg !186

while.cond33:                                     ; preds = %merge68, %merge26
  %depth36 = load i64, ptr %depth, align 8, !dbg !194, !tbaa !6
  %gt = icmp sgt i64 %depth36, 0, !dbg !194
  %gt.i64 = zext i1 %gt to i64, !dbg !194
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !194
  br i1 %cond37, label %while.body34, label %while.end35, !dbg !194

while.body34:                                     ; preds = %while.cond33
  %aend38 = load i64, ptr %aend, align 8, !dbg !194, !tbaa !6
  %ge = icmp sge i64 %aend38, %call, !dbg !194
  %ge.i64 = zext i1 %ge to i64, !dbg !194
  %cond39 = trunc i64 %ge.i64 to i1, !dbg !194
  br i1 %cond39, label %then40, label %else41, !dbg !194

while.end35:                                      ; preds = %then40, %while.cond33
  %source72 = load i64, ptr %source, align 8, !dbg !195, !tbaa !6
  %aend73 = load i64, ptr %aend, align 8, !dbg !195, !tbaa !6
  %call74 = call i64 @feat_substr(i64 %source72, i64 %add32, i64 %aend73), !dbg !195
  %args = alloca i64, align 8, !dbg !195
  store i64 %call74, ptr %args, align 8, !dbg !195
    #dbg_declare(ptr %args, !155, !DIExpression(), !196)
  %aend75 = load i64, ptr %aend, align 8, !dbg !197, !tbaa !6
  %add76 = add i64 %aend75, 1, !dbg !197
  store i64 %add76, ptr %pos, align 8, !dbg !197, !tbaa !6
  %call77 = call i64 @strlen(i64 %call74), !dbg !198
  %alen = alloca i64, align 8, !dbg !198
  store i64 %call77, ptr %alen, align 8, !dbg !198
    #dbg_declare(ptr %alen, !156, !DIExpression(), !199)
  %apos = alloca i64, align 8, !dbg !200
  store i64 0, ptr %apos, align 8, !dbg !200, !tbaa !6
    #dbg_declare(ptr %apos, !157, !DIExpression(), !201)
  %apos78 = load i64, ptr %apos, align 8, !dbg !202, !tbaa !6
  %call79 = call i64 @feat_skip_ws(i64 %call74, i64 %apos78, i64 %call77), !dbg !202
  store i64 %call79, ptr %apos, align 8, !dbg !202, !tbaa !6
  %name = alloca i64, align 8, !dbg !203
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !203, !tbaa !6
    #dbg_declare(ptr %name, !158, !DIExpression(), !204)
  %apos80 = load i64, ptr %apos, align 8, !dbg !203, !tbaa !6
  %lt81 = icmp slt i64 %apos80, %call77, !dbg !203
  %lt.i6482 = zext i1 %lt81 to i64, !dbg !203
  %and.l = trunc i64 %lt.i6482 to i1, !dbg !203
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !203

then40:                                           ; preds = %while.body34
  br label %while.end35, !dbg !205

else41:                                           ; preds = %while.body34
  br label %merge42, !dbg !205

merge42:                                          ; preds = %else41, %post.break
  %ifval43 = phi i64 [ 0, %post.break ], [ 0, %else41 ], !dbg !205
  %source44 = load i64, ptr %source, align 8, !dbg !206, !tbaa !6
  %aend45 = load i64, ptr %aend, align 8, !dbg !206, !tbaa !6
  %call46 = call i64 @byte_at(i64 %source44, i64 %aend45), !dbg !206
  %b = alloca i64, align 8, !dbg !206
  store i64 %call46, ptr %b, align 8, !dbg !206
    #dbg_declare(ptr %b, !154, !DIExpression(), !207)
  %eq = icmp eq i64 %call46, 40, !dbg !206
  %eq.i64 = zext i1 %eq to i64, !dbg !206
  %cond47 = trunc i64 %eq.i64 to i1, !dbg !206
  br i1 %cond47, label %then48, label %else49, !dbg !206

post.break:                                       ; No predecessors!
  br label %merge42, !dbg !205

then48:                                           ; preds = %merge42
  %depth51 = load i64, ptr %depth, align 8, !dbg !208, !tbaa !6
  %add52 = add i64 %depth51, 1, !dbg !208
  store i64 %add52, ptr %depth, align 8, !dbg !208, !tbaa !6
  br label %merge50, !dbg !208

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !208

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %add52, %then48 ], [ 0, %else49 ], !dbg !208
  %eq54 = icmp eq i64 %call46, 41, !dbg !208
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !208
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !208
  br i1 %cond56, label %then57, label %else58, !dbg !208

then57:                                           ; preds = %merge50
  %depth60 = load i64, ptr %depth, align 8, !dbg !209, !tbaa !6
  %sub = sub i64 %depth60, 1, !dbg !209
  store i64 %sub, ptr %depth, align 8, !dbg !209, !tbaa !6
  br label %merge59, !dbg !209

else58:                                           ; preds = %merge50
  br label %merge59, !dbg !209

merge59:                                          ; preds = %else58, %then57
  %ifval61 = phi i64 [ %sub, %then57 ], [ 0, %else58 ], !dbg !209
  %depth62 = load i64, ptr %depth, align 8, !dbg !209, !tbaa !6
  %gt63 = icmp sgt i64 %depth62, 0, !dbg !209
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !209
  %cond65 = trunc i64 %gt.i6464 to i1, !dbg !209
  br i1 %cond65, label %then66, label %else67, !dbg !209

then66:                                           ; preds = %merge59
  %aend69 = load i64, ptr %aend, align 8, !dbg !210, !tbaa !6
  %add70 = add i64 %aend69, 1, !dbg !210
  store i64 %add70, ptr %aend, align 8, !dbg !210, !tbaa !6
  br label %merge68, !dbg !210

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !210

merge68:                                          ; preds = %else67, %then66
  %ifval71 = phi i64 [ %add70, %then66 ], [ 0, %else67 ], !dbg !210
  br label %while.cond33, !dbg !210

and.rhs:                                          ; preds = %while.end35
  %apos83 = load i64, ptr %apos, align 8, !dbg !203, !tbaa !6
  %call84 = call i64 @byte_at(i64 %call74, i64 %apos83), !dbg !203
  %eq85 = icmp eq i64 %call84, 34, !dbg !203
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !203
  %and.r = trunc i64 %eq.i6486 to i1, !dbg !203
  br label %and.merge, !dbg !203

and.merge:                                        ; preds = %and.rhs, %while.end35
  %and = phi i64 [ 0, %while.end35 ], [ %eq.i6486, %and.rhs ], !dbg !203
  %cond87 = trunc i64 %and to i1, !dbg !203
  br i1 %cond87, label %then88, label %else89, !dbg !203

then88:                                           ; preds = %and.merge
  %apos91 = load i64, ptr %apos, align 8, !dbg !211, !tbaa !6
  %add92 = add i64 %apos91, 1, !dbg !211
  %ns = alloca i64, align 8, !dbg !211
  store i64 %add92, ptr %ns, align 8, !dbg !211
    #dbg_declare(ptr %ns, !159, !DIExpression(), !212)
  %ne93 = alloca i64, align 8, !dbg !213
  store i64 %add92, ptr %ne93, align 8, !dbg !213, !tbaa !6
    #dbg_declare(ptr %ne93, !160, !DIExpression(), !214)
  br label %while.cond94, !dbg !215

else89:                                           ; preds = %and.merge
  br label %merge90, !dbg !216

merge90:                                          ; preds = %else89, %while.end96
  %ifval117 = phi i64 [ %add116, %while.end96 ], [ 0, %else89 ], !dbg !216
  %default_val = alloca i64, align 8, !dbg !217
  store i64 0, ptr %default_val, align 8, !dbg !217, !tbaa !6
    #dbg_declare(ptr %default_val, !161, !DIExpression(), !218)
  %description = alloca i64, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %description, !162, !DIExpression(), !220)
  %requires_text = alloca i64, align 8, !dbg !221
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %requires_text, align 8, !dbg !221, !tbaa !6
    #dbg_declare(ptr %requires_text, !163, !DIExpression(), !222)
  %requires_json = alloca i64, align 8, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %requires_json, align 8, !dbg !223, !tbaa !6
    #dbg_declare(ptr %requires_json, !164, !DIExpression(), !224)
  br label %while.cond118, !dbg !225

while.cond94:                                     ; preds = %merge108, %then88
  %ne97 = load i64, ptr %ne93, align 8, !dbg !215, !tbaa !6
  %lt98 = icmp slt i64 %ne97, %call77, !dbg !215
  %lt.i6499 = zext i1 %lt98 to i64, !dbg !215
  %cond100 = trunc i64 %lt.i6499 to i1, !dbg !215
  br i1 %cond100, label %while.body95, label %while.end96, !dbg !215

while.body95:                                     ; preds = %while.cond94
  %ne101 = load i64, ptr %ne93, align 8, !dbg !215, !tbaa !6
  %call102 = call i64 @byte_at(i64 %call74, i64 %ne101), !dbg !215
  %eq103 = icmp eq i64 %call102, 34, !dbg !215
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !215
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !215
  br i1 %cond105, label %then106, label %else107, !dbg !215

while.end96:                                      ; preds = %then106, %while.cond94
  %ne113 = load i64, ptr %ne93, align 8, !dbg !226, !tbaa !6
  %call114 = call i64 @feat_substr(i64 %call74, i64 %add92, i64 %ne113), !dbg !226
  store i64 %call114, ptr %name, align 8, !dbg !226, !tbaa !6
  %ne115 = load i64, ptr %ne93, align 8, !dbg !216, !tbaa !6
  %add116 = add i64 %ne115, 1, !dbg !216
  store i64 %add116, ptr %apos, align 8, !dbg !216, !tbaa !6
  br label %merge90, !dbg !216

then106:                                          ; preds = %while.body95
  br label %while.end96, !dbg !227

else107:                                          ; preds = %while.body95
  br label %merge108, !dbg !227

merge108:                                         ; preds = %else107, %post.break109
  %ifval110 = phi i64 [ 0, %post.break109 ], [ 0, %else107 ], !dbg !227
  %ne111 = load i64, ptr %ne93, align 8, !dbg !228, !tbaa !6
  %add112 = add i64 %ne111, 1, !dbg !228
  store i64 %add112, ptr %ne93, align 8, !dbg !228, !tbaa !6
  br label %while.cond94, !dbg !228

post.break109:                                    ; No predecessors!
  br label %merge108, !dbg !227

while.cond118:                                    ; preds = %merge153, %then141, %merge90
  %apos121 = load i64, ptr %apos, align 8, !dbg !225, !tbaa !6
  %lt122 = icmp slt i64 %apos121, %call77, !dbg !225
  %lt.i64123 = zext i1 %lt122 to i64, !dbg !225
  %cond124 = trunc i64 %lt.i64123 to i1, !dbg !225
  br i1 %cond124, label %while.body119, label %while.end120, !dbg !225

while.body119:                                    ; preds = %while.cond118
  %apos125 = load i64, ptr %apos, align 8, !dbg !229, !tbaa !6
  %call126 = call i64 @feat_skip_ws(i64 %call74, i64 %apos125, i64 %call77), !dbg !229
  store i64 %call126, ptr %apos, align 8, !dbg !229, !tbaa !6
  %apos127 = load i64, ptr %apos, align 8, !dbg !229, !tbaa !6
  %ge128 = icmp sge i64 %apos127, %call77, !dbg !229
  %ge.i64129 = zext i1 %ge128 to i64, !dbg !229
  %cond130 = trunc i64 %ge.i64129 to i1, !dbg !229
  br i1 %cond130, label %then131, label %else132, !dbg !229

while.end120:                                     ; preds = %then131, %while.cond118
  %offset432 = load i64, ptr %offset, align 8, !dbg !230, !tbaa !6
  %count433 = load i64, ptr %count, align 8, !dbg !230, !tbaa !6
  %add434 = add i64 %offset432, %count433, !dbg !230
  %idx = alloca i64, align 8, !dbg !230
  store i64 %add434, ptr %idx, align 8, !dbg !230
    #dbg_declare(ptr %idx, !172, !DIExpression(), !231)
  %format435 = load i64, ptr %format, align 8, !dbg !230, !tbaa !6
  %eq436 = icmp eq i64 %format435, 1, !dbg !230
  %eq.i64437 = zext i1 %eq436 to i64, !dbg !230
  %cond438 = trunc i64 %eq.i64437 to i1, !dbg !230
  br i1 %cond438, label %then439, label %else440, !dbg !230

then131:                                          ; preds = %while.body119
  br label %while.end120, !dbg !232

else132:                                          ; preds = %while.body119
  br label %merge133, !dbg !232

merge133:                                         ; preds = %else132, %post.break134
  %ifval135 = phi i64 [ 0, %post.break134 ], [ 0, %else132 ], !dbg !232
  %apos136 = load i64, ptr %apos, align 8, !dbg !232, !tbaa !6
  %call137 = call i64 @byte_at(i64 %call74, i64 %apos136), !dbg !232
  %eq138 = icmp eq i64 %call137, 44, !dbg !232
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !232
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !232
  br i1 %cond140, label %then141, label %else142, !dbg !232

post.break134:                                    ; No predecessors!
  br label %merge133, !dbg !232

then141:                                          ; preds = %merge133
  %apos144 = load i64, ptr %apos, align 8, !dbg !233, !tbaa !6
  %add145 = add i64 %apos144, 1, !dbg !233
  store i64 %add145, ptr %apos, align 8, !dbg !233, !tbaa !6
  br label %while.cond118, !dbg !234

else142:                                          ; preds = %merge133
  br label %merge143, !dbg !234

merge143:                                         ; preds = %else142, %post.cont146
  %ifval147 = phi i64 [ 0, %post.cont146 ], [ 0, %else142 ], !dbg !234
  %apos148 = load i64, ptr %apos, align 8, !dbg !234, !tbaa !6
  %call149 = call i64 @feat_match(i64 %call74, i64 %apos148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call77), !dbg !234
  %cond150 = trunc i64 %call149 to i1, !dbg !234
  br i1 %cond150, label %then151, label %else152, !dbg !234

post.cont146:                                     ; No predecessors!
  br label %merge143, !dbg !234

then151:                                          ; preds = %merge143
  %apos154 = load i64, ptr %apos, align 8, !dbg !235, !tbaa !6
  %add155 = add i64 %apos154, 7, !dbg !235
  store i64 %add155, ptr %apos, align 8, !dbg !235, !tbaa !6
  %apos156 = load i64, ptr %apos, align 8, !dbg !236, !tbaa !6
  %call157 = call i64 @feat_skip_ws(i64 %call74, i64 %apos156, i64 %call77), !dbg !236
  store i64 %call157, ptr %apos, align 8, !dbg !236, !tbaa !6
  %apos158 = load i64, ptr %apos, align 8, !dbg !236, !tbaa !6
  %lt159 = icmp slt i64 %apos158, %call77, !dbg !236
  %lt.i64160 = zext i1 %lt159 to i64, !dbg !236
  %and.l161 = trunc i64 %lt.i64160 to i1, !dbg !236
  br i1 %and.l161, label %and.rhs162, label %and.merge163, !dbg !236

else152:                                          ; preds = %merge143
  %apos197 = load i64, ptr %apos, align 8, !dbg !237, !tbaa !6
  %call198 = call i64 @feat_match(i64 %call74, i64 %apos197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call77), !dbg !237
  %cond199 = trunc i64 %call198 to i1, !dbg !237
  br i1 %cond199, label %then200, label %else201, !dbg !237

merge153:                                         ; preds = %merge202, %merge173
  %ifval431 = phi i64 [ %ifval196, %merge173 ], [ %ifval430, %merge202 ], !dbg !238
  br label %while.cond118, !dbg !238

and.rhs162:                                       ; preds = %then151
  %apos164 = load i64, ptr %apos, align 8, !dbg !236, !tbaa !6
  %call165 = call i64 @byte_at(i64 %call74, i64 %apos164), !dbg !236
  %eq166 = icmp eq i64 %call165, 61, !dbg !236
  %eq.i64167 = zext i1 %eq166 to i64, !dbg !236
  %and.r168 = trunc i64 %eq.i64167 to i1, !dbg !236
  br label %and.merge163, !dbg !236

and.merge163:                                     ; preds = %and.rhs162, %then151
  %and169 = phi i64 [ 0, %then151 ], [ %eq.i64167, %and.rhs162 ], !dbg !236
  %cond170 = trunc i64 %and169 to i1, !dbg !236
  br i1 %cond170, label %then171, label %else172, !dbg !236

then171:                                          ; preds = %and.merge163
  %apos174 = load i64, ptr %apos, align 8, !dbg !239, !tbaa !6
  %add175 = add i64 %apos174, 1, !dbg !239
  store i64 %add175, ptr %apos, align 8, !dbg !239, !tbaa !6
  %apos176 = load i64, ptr %apos, align 8, !dbg !240, !tbaa !6
  %call177 = call i64 @feat_skip_ws(i64 %call74, i64 %apos176, i64 %call77), !dbg !240
  store i64 %call177, ptr %apos, align 8, !dbg !240, !tbaa !6
  %apos178 = load i64, ptr %apos, align 8, !dbg !240, !tbaa !6
  %call179 = call i64 @feat_match(i64 %call74, i64 %apos178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call77), !dbg !240
  %cond180 = trunc i64 %call179 to i1, !dbg !240
  br i1 %cond180, label %then181, label %else182, !dbg !240

else172:                                          ; preds = %and.merge163
  br label %merge173, !dbg !237

merge173:                                         ; preds = %else172, %merge183
  %ifval196 = phi i64 [ %ifval195, %merge183 ], [ 0, %else172 ], !dbg !237
  br label %merge153, !dbg !237

then181:                                          ; preds = %then171
  store i64 1, ptr %default_val, align 8, !dbg !241, !tbaa !6
  %apos184 = load i64, ptr %apos, align 8, !dbg !242, !tbaa !6
  %add185 = add i64 %apos184, 4, !dbg !242
  store i64 %add185, ptr %apos, align 8, !dbg !242, !tbaa !6
  br label %merge183, !dbg !242

else182:                                          ; preds = %then171
  %apos186 = load i64, ptr %apos, align 8, !dbg !242, !tbaa !6
  %call187 = call i64 @feat_match(i64 %call74, i64 %apos186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %call77), !dbg !242
  %cond188 = trunc i64 %call187 to i1, !dbg !242
  br i1 %cond188, label %then189, label %else190, !dbg !242

merge183:                                         ; preds = %merge191, %then181
  %ifval195 = phi i64 [ %add185, %then181 ], [ %ifval194, %merge191 ], !dbg !237
  br label %merge173, !dbg !237

then189:                                          ; preds = %else182
  store i64 0, ptr %default_val, align 8, !dbg !243, !tbaa !6
  %apos192 = load i64, ptr %apos, align 8, !dbg !237, !tbaa !6
  %add193 = add i64 %apos192, 5, !dbg !237
  store i64 %add193, ptr %apos, align 8, !dbg !237, !tbaa !6
  br label %merge191, !dbg !237

else190:                                          ; preds = %else182
  br label %merge191, !dbg !237

merge191:                                         ; preds = %else190, %then189
  %ifval194 = phi i64 [ %add193, %then189 ], [ 0, %else190 ], !dbg !237
  br label %merge183, !dbg !237

then200:                                          ; preds = %else152
  %apos203 = load i64, ptr %apos, align 8, !dbg !244, !tbaa !6
  %add204 = add i64 %apos203, 4, !dbg !244
  store i64 %add204, ptr %apos, align 8, !dbg !244, !tbaa !6
  %apos205 = load i64, ptr %apos, align 8, !dbg !245, !tbaa !6
  %call206 = call i64 @feat_skip_ws(i64 %call74, i64 %apos205, i64 %call77), !dbg !245
  store i64 %call206, ptr %apos, align 8, !dbg !245, !tbaa !6
  %apos207 = load i64, ptr %apos, align 8, !dbg !245, !tbaa !6
  %lt208 = icmp slt i64 %apos207, %call77, !dbg !245
  %lt.i64209 = zext i1 %lt208 to i64, !dbg !245
  %and.l210 = trunc i64 %lt.i64209 to i1, !dbg !245
  br i1 %and.l210, label %and.rhs211, label %and.merge212, !dbg !245

else201:                                          ; preds = %else152
  %apos270 = load i64, ptr %apos, align 8, !dbg !246, !tbaa !6
  %call271 = call i64 @feat_match(i64 %call74, i64 %apos270, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %call77), !dbg !246
  %cond272 = trunc i64 %call271 to i1, !dbg !246
  br i1 %cond272, label %then273, label %else274, !dbg !246

merge202:                                         ; preds = %merge275, %merge222
  %ifval430 = phi i64 [ %ifval269, %merge222 ], [ %ifval429, %merge275 ], !dbg !238
  br label %merge153, !dbg !238

and.rhs211:                                       ; preds = %then200
  %apos213 = load i64, ptr %apos, align 8, !dbg !245, !tbaa !6
  %call214 = call i64 @byte_at(i64 %call74, i64 %apos213), !dbg !245
  %eq215 = icmp eq i64 %call214, 61, !dbg !245
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !245
  %and.r217 = trunc i64 %eq.i64216 to i1, !dbg !245
  br label %and.merge212, !dbg !245

and.merge212:                                     ; preds = %and.rhs211, %then200
  %and218 = phi i64 [ 0, %then200 ], [ %eq.i64216, %and.rhs211 ], !dbg !245
  %cond219 = trunc i64 %and218 to i1, !dbg !245
  br i1 %cond219, label %then220, label %else221, !dbg !245

then220:                                          ; preds = %and.merge212
  %apos223 = load i64, ptr %apos, align 8, !dbg !247, !tbaa !6
  %add224 = add i64 %apos223, 1, !dbg !247
  store i64 %add224, ptr %apos, align 8, !dbg !247, !tbaa !6
  %apos225 = load i64, ptr %apos, align 8, !dbg !248, !tbaa !6
  %call226 = call i64 @feat_skip_ws(i64 %call74, i64 %apos225, i64 %call77), !dbg !248
  store i64 %call226, ptr %apos, align 8, !dbg !248, !tbaa !6
  %apos227 = load i64, ptr %apos, align 8, !dbg !248, !tbaa !6
  %lt228 = icmp slt i64 %apos227, %call77, !dbg !248
  %lt.i64229 = zext i1 %lt228 to i64, !dbg !248
  %and.l230 = trunc i64 %lt.i64229 to i1, !dbg !248
  br i1 %and.l230, label %and.rhs231, label %and.merge232, !dbg !248

else221:                                          ; preds = %and.merge212
  br label %merge222, !dbg !246

merge222:                                         ; preds = %else221, %merge242
  %ifval269 = phi i64 [ %ifval268, %merge242 ], [ 0, %else221 ], !dbg !246
  br label %merge202, !dbg !246

and.rhs231:                                       ; preds = %then220
  %apos233 = load i64, ptr %apos, align 8, !dbg !248, !tbaa !6
  %call234 = call i64 @byte_at(i64 %call74, i64 %apos233), !dbg !248
  %eq235 = icmp eq i64 %call234, 34, !dbg !248
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !248
  %and.r237 = trunc i64 %eq.i64236 to i1, !dbg !248
  br label %and.merge232, !dbg !248

and.merge232:                                     ; preds = %and.rhs231, %then220
  %and238 = phi i64 [ 0, %then220 ], [ %eq.i64236, %and.rhs231 ], !dbg !248
  %cond239 = trunc i64 %and238 to i1, !dbg !248
  br i1 %cond239, label %then240, label %else241, !dbg !248

then240:                                          ; preds = %and.merge232
  %apos243 = load i64, ptr %apos, align 8, !dbg !249, !tbaa !6
  %add244 = add i64 %apos243, 1, !dbg !249
  %ds = alloca i64, align 8, !dbg !249
  store i64 %add244, ptr %ds, align 8, !dbg !249
    #dbg_declare(ptr %ds, !165, !DIExpression(), !250)
  %de = alloca i64, align 8, !dbg !251
  store i64 %add244, ptr %de, align 8, !dbg !251, !tbaa !6
    #dbg_declare(ptr %de, !166, !DIExpression(), !252)
  br label %while.cond245, !dbg !253

else241:                                          ; preds = %and.merge232
  br label %merge242, !dbg !246

merge242:                                         ; preds = %else241, %while.end247
  %ifval268 = phi i64 [ %add267, %while.end247 ], [ 0, %else241 ], !dbg !246
  br label %merge222, !dbg !246

while.cond245:                                    ; preds = %merge259, %then240
  %de248 = load i64, ptr %de, align 8, !dbg !253, !tbaa !6
  %lt249 = icmp slt i64 %de248, %call77, !dbg !253
  %lt.i64250 = zext i1 %lt249 to i64, !dbg !253
  %cond251 = trunc i64 %lt.i64250 to i1, !dbg !253
  br i1 %cond251, label %while.body246, label %while.end247, !dbg !253

while.body246:                                    ; preds = %while.cond245
  %de252 = load i64, ptr %de, align 8, !dbg !253, !tbaa !6
  %call253 = call i64 @byte_at(i64 %call74, i64 %de252), !dbg !253
  %eq254 = icmp eq i64 %call253, 34, !dbg !253
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !253
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !253
  br i1 %cond256, label %then257, label %else258, !dbg !253

while.end247:                                     ; preds = %then257, %while.cond245
  %de264 = load i64, ptr %de, align 8, !dbg !254, !tbaa !6
  %call265 = call i64 @feat_substr(i64 %call74, i64 %add244, i64 %de264), !dbg !254
  store i64 %call265, ptr %description, align 8, !dbg !254, !tbaa !6
  %de266 = load i64, ptr %de, align 8, !dbg !246, !tbaa !6
  %add267 = add i64 %de266, 1, !dbg !246
  store i64 %add267, ptr %apos, align 8, !dbg !246, !tbaa !6
  br label %merge242, !dbg !246

then257:                                          ; preds = %while.body246
  br label %while.end247, !dbg !255

else258:                                          ; preds = %while.body246
  br label %merge259, !dbg !255

merge259:                                         ; preds = %else258, %post.break260
  %ifval261 = phi i64 [ 0, %post.break260 ], [ 0, %else258 ], !dbg !255
  %de262 = load i64, ptr %de, align 8, !dbg !256, !tbaa !6
  %add263 = add i64 %de262, 1, !dbg !256
  store i64 %add263, ptr %de, align 8, !dbg !256, !tbaa !6
  br label %while.cond245, !dbg !256

post.break260:                                    ; No predecessors!
  br label %merge259, !dbg !255

then273:                                          ; preds = %else201
  %apos276 = load i64, ptr %apos, align 8, !dbg !257, !tbaa !6
  %add277 = add i64 %apos276, 8, !dbg !257
  store i64 %add277, ptr %apos, align 8, !dbg !257, !tbaa !6
  %apos278 = load i64, ptr %apos, align 8, !dbg !258, !tbaa !6
  %call279 = call i64 @feat_skip_ws(i64 %call74, i64 %apos278, i64 %call77), !dbg !258
  store i64 %call279, ptr %apos, align 8, !dbg !258, !tbaa !6
  %apos280 = load i64, ptr %apos, align 8, !dbg !258, !tbaa !6
  %lt281 = icmp slt i64 %apos280, %call77, !dbg !258
  %lt.i64282 = zext i1 %lt281 to i64, !dbg !258
  %and.l283 = trunc i64 %lt.i64282 to i1, !dbg !258
  br i1 %and.l283, label %and.rhs284, label %and.merge285, !dbg !258

else274:                                          ; preds = %else201
  %apos427 = load i64, ptr %apos, align 8, !dbg !238, !tbaa !6
  %add428 = add i64 %apos427, 1, !dbg !238
  store i64 %add428, ptr %apos, align 8, !dbg !238, !tbaa !6
  br label %merge275, !dbg !238

merge275:                                         ; preds = %else274, %merge295
  %ifval429 = phi i64 [ %ifval426, %merge295 ], [ %add428, %else274 ], !dbg !238
  br label %merge202, !dbg !238

and.rhs284:                                       ; preds = %then273
  %apos286 = load i64, ptr %apos, align 8, !dbg !258, !tbaa !6
  %call287 = call i64 @byte_at(i64 %call74, i64 %apos286), !dbg !258
  %eq288 = icmp eq i64 %call287, 61, !dbg !258
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !258
  %and.r290 = trunc i64 %eq.i64289 to i1, !dbg !258
  br label %and.merge285, !dbg !258

and.merge285:                                     ; preds = %and.rhs284, %then273
  %and291 = phi i64 [ 0, %then273 ], [ %eq.i64289, %and.rhs284 ], !dbg !258
  %cond292 = trunc i64 %and291 to i1, !dbg !258
  br i1 %cond292, label %then293, label %else294, !dbg !258

then293:                                          ; preds = %and.merge285
  %apos296 = load i64, ptr %apos, align 8, !dbg !259, !tbaa !6
  %add297 = add i64 %apos296, 1, !dbg !259
  store i64 %add297, ptr %apos, align 8, !dbg !259, !tbaa !6
  %apos298 = load i64, ptr %apos, align 8, !dbg !260, !tbaa !6
  %call299 = call i64 @feat_skip_ws(i64 %call74, i64 %apos298, i64 %call77), !dbg !260
  store i64 %call299, ptr %apos, align 8, !dbg !260, !tbaa !6
  %apos300 = load i64, ptr %apos, align 8, !dbg !260, !tbaa !6
  %lt301 = icmp slt i64 %apos300, %call77, !dbg !260
  %lt.i64302 = zext i1 %lt301 to i64, !dbg !260
  %and.l303 = trunc i64 %lt.i64302 to i1, !dbg !260
  br i1 %and.l303, label %and.rhs304, label %and.merge305, !dbg !260

else294:                                          ; preds = %and.merge285
  br label %merge295, !dbg !261

merge295:                                         ; preds = %else294, %merge315
  %ifval426 = phi i64 [ %ifval425, %merge315 ], [ 0, %else294 ], !dbg !261
  br label %merge275, !dbg !261

and.rhs304:                                       ; preds = %then293
  %apos306 = load i64, ptr %apos, align 8, !dbg !260, !tbaa !6
  %call307 = call i64 @byte_at(i64 %call74, i64 %apos306), !dbg !260
  %eq308 = icmp eq i64 %call307, 91, !dbg !260
  %eq.i64309 = zext i1 %eq308 to i64, !dbg !260
  %and.r310 = trunc i64 %eq.i64309 to i1, !dbg !260
  br label %and.merge305, !dbg !260

and.merge305:                                     ; preds = %and.rhs304, %then293
  %and311 = phi i64 [ 0, %then293 ], [ %eq.i64309, %and.rhs304 ], !dbg !260
  %cond312 = trunc i64 %and311 to i1, !dbg !260
  br i1 %cond312, label %then313, label %else314, !dbg !260

then313:                                          ; preds = %and.merge305
  %apos316 = load i64, ptr %apos, align 8, !dbg !262, !tbaa !6
  %add317 = add i64 %apos316, 1, !dbg !262
  store i64 %add317, ptr %apos, align 8, !dbg !262, !tbaa !6
  %first_req = alloca i64, align 8, !dbg !263
  store i64 1, ptr %first_req, align 8, !dbg !263, !tbaa !6
    #dbg_declare(ptr %first_req, !167, !DIExpression(), !264)
  br label %while.cond318, !dbg !265

else314:                                          ; preds = %and.merge305
  br label %merge315, !dbg !261

merge315:                                         ; preds = %else314, %merge421
  %ifval425 = phi i64 [ %ifval424, %merge421 ], [ 0, %else314 ], !dbg !261
  br label %merge295, !dbg !261

while.cond318:                                    ; preds = %merge369, %then355, %then313
  %apos321 = load i64, ptr %apos, align 8, !dbg !265, !tbaa !6
  %lt322 = icmp slt i64 %apos321, %call77, !dbg !265
  %lt.i64323 = zext i1 %lt322 to i64, !dbg !265
  %cond324 = trunc i64 %lt.i64323 to i1, !dbg !265
  br i1 %cond324, label %while.body319, label %while.end320, !dbg !265

while.body319:                                    ; preds = %while.cond318
  %apos325 = load i64, ptr %apos, align 8, !dbg !265, !tbaa !6
  %call326 = call i64 @byte_at(i64 %call74, i64 %apos325), !dbg !265
  %eq327 = icmp eq i64 %call326, 93, !dbg !265
  %eq.i64328 = zext i1 %eq327 to i64, !dbg !265
  %cond329 = trunc i64 %eq.i64328 to i1, !dbg !265
  br i1 %cond329, label %then330, label %else331, !dbg !265

while.end320:                                     ; preds = %then345, %then330, %while.cond318
  %apos415 = load i64, ptr %apos, align 8, !dbg !266, !tbaa !6
  %lt416 = icmp slt i64 %apos415, %call77, !dbg !266
  %lt.i64417 = zext i1 %lt416 to i64, !dbg !266
  %cond418 = trunc i64 %lt.i64417 to i1, !dbg !266
  br i1 %cond418, label %then419, label %else420, !dbg !266

then330:                                          ; preds = %while.body319
  br label %while.end320, !dbg !267

else331:                                          ; preds = %while.body319
  br label %merge332, !dbg !267

merge332:                                         ; preds = %else331, %post.break333
  %ifval334 = phi i64 [ 0, %post.break333 ], [ 0, %else331 ], !dbg !267
  %apos335 = load i64, ptr %apos, align 8, !dbg !268, !tbaa !6
  %call336 = call i64 @feat_skip_ws(i64 %call74, i64 %apos335, i64 %call77), !dbg !268
  store i64 %call336, ptr %apos, align 8, !dbg !268, !tbaa !6
  %apos337 = load i64, ptr %apos, align 8, !dbg !268, !tbaa !6
  %ge338 = icmp sge i64 %apos337, %call77, !dbg !268
  %ge.i64339 = zext i1 %ge338 to i64, !dbg !268
  %or.l = trunc i64 %ge.i64339 to i1, !dbg !268
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !268

post.break333:                                    ; No predecessors!
  br label %merge332, !dbg !267

or.rhs:                                           ; preds = %merge332
  %apos340 = load i64, ptr %apos, align 8, !dbg !268, !tbaa !6
  %call341 = call i64 @byte_at(i64 %call74, i64 %apos340), !dbg !268
  %eq342 = icmp eq i64 %call341, 93, !dbg !268
  %eq.i64343 = zext i1 %eq342 to i64, !dbg !268
  br label %or.merge, !dbg !268

or.merge:                                         ; preds = %or.rhs, %merge332
  %or = phi i64 [ 1, %merge332 ], [ %eq.i64343, %or.rhs ], !dbg !268
  %cond344 = trunc i64 %or to i1, !dbg !268
  br i1 %cond344, label %then345, label %else346, !dbg !268

then345:                                          ; preds = %or.merge
  br label %while.end320, !dbg !269

else346:                                          ; preds = %or.merge
  br label %merge347, !dbg !269

merge347:                                         ; preds = %else346, %post.break348
  %ifval349 = phi i64 [ 0, %post.break348 ], [ 0, %else346 ], !dbg !269
  %apos350 = load i64, ptr %apos, align 8, !dbg !269, !tbaa !6
  %call351 = call i64 @byte_at(i64 %call74, i64 %apos350), !dbg !269
  %eq352 = icmp eq i64 %call351, 44, !dbg !269
  %eq.i64353 = zext i1 %eq352 to i64, !dbg !269
  %cond354 = trunc i64 %eq.i64353 to i1, !dbg !269
  br i1 %cond354, label %then355, label %else356, !dbg !269

post.break348:                                    ; No predecessors!
  br label %merge347, !dbg !269

then355:                                          ; preds = %merge347
  %apos358 = load i64, ptr %apos, align 8, !dbg !270, !tbaa !6
  %add359 = add i64 %apos358, 1, !dbg !270
  store i64 %add359, ptr %apos, align 8, !dbg !270, !tbaa !6
  br label %while.cond318, !dbg !271

else356:                                          ; preds = %merge347
  br label %merge357, !dbg !271

merge357:                                         ; preds = %else356, %post.cont360
  %ifval361 = phi i64 [ 0, %post.cont360 ], [ 0, %else356 ], !dbg !271
  %apos362 = load i64, ptr %apos, align 8, !dbg !271, !tbaa !6
  %call363 = call i64 @byte_at(i64 %call74, i64 %apos362), !dbg !271
  %eq364 = icmp eq i64 %call363, 34, !dbg !271
  %eq.i64365 = zext i1 %eq364 to i64, !dbg !271
  %cond366 = trunc i64 %eq.i64365 to i1, !dbg !271
  br i1 %cond366, label %then367, label %else368, !dbg !271

post.cont360:                                     ; No predecessors!
  br label %merge357, !dbg !271

then367:                                          ; preds = %merge357
  %apos370 = load i64, ptr %apos, align 8, !dbg !272, !tbaa !6
  %add371 = add i64 %apos370, 1, !dbg !272
  %rs = alloca i64, align 8, !dbg !272
  store i64 %add371, ptr %rs, align 8, !dbg !272
    #dbg_declare(ptr %rs, !168, !DIExpression(), !273)
  %re = alloca i64, align 8, !dbg !274
  store i64 %add371, ptr %re, align 8, !dbg !274, !tbaa !6
    #dbg_declare(ptr %re, !169, !DIExpression(), !275)
  br label %while.cond372, !dbg !276

else368:                                          ; preds = %merge357
  %apos412 = load i64, ptr %apos, align 8, !dbg !266, !tbaa !6
  %add413 = add i64 %apos412, 1, !dbg !266
  store i64 %add413, ptr %apos, align 8, !dbg !266, !tbaa !6
  br label %merge369, !dbg !266

merge369:                                         ; preds = %else368, %merge398
  %ifval414 = phi i64 [ %add411, %merge398 ], [ %add413, %else368 ], !dbg !266
  br label %while.cond318, !dbg !266

while.cond372:                                    ; preds = %merge386, %then367
  %re375 = load i64, ptr %re, align 8, !dbg !276, !tbaa !6
  %lt376 = icmp slt i64 %re375, %call77, !dbg !276
  %lt.i64377 = zext i1 %lt376 to i64, !dbg !276
  %cond378 = trunc i64 %lt.i64377 to i1, !dbg !276
  br i1 %cond378, label %while.body373, label %while.end374, !dbg !276

while.body373:                                    ; preds = %while.cond372
  %re379 = load i64, ptr %re, align 8, !dbg !276, !tbaa !6
  %call380 = call i64 @byte_at(i64 %call74, i64 %re379), !dbg !276
  %eq381 = icmp eq i64 %call380, 34, !dbg !276
  %eq.i64382 = zext i1 %eq381 to i64, !dbg !276
  %cond383 = trunc i64 %eq.i64382 to i1, !dbg !276
  br i1 %cond383, label %then384, label %else385, !dbg !276

while.end374:                                     ; preds = %then384, %while.cond372
  %re391 = load i64, ptr %re, align 8, !dbg !277, !tbaa !6
  %call392 = call i64 @feat_substr(i64 %call74, i64 %add371, i64 %re391), !dbg !277
  %rname = alloca i64, align 8, !dbg !277
  store i64 %call392, ptr %rname, align 8, !dbg !277
    #dbg_declare(ptr %rname, !170, !DIExpression(), !278)
  %call393 = call i64 @fmt_dquote_str(), !dbg !279
  %dq = alloca i64, align 8, !dbg !279
  store i64 %call393, ptr %dq, align 8, !dbg !279
    #dbg_declare(ptr %dq, !171, !DIExpression(), !280)
  %first_req394 = load i64, ptr %first_req, align 8, !dbg !279, !tbaa !6
  %cond395 = trunc i64 %first_req394 to i1, !dbg !279
  br i1 %cond395, label %then396, label %else397, !dbg !279

then384:                                          ; preds = %while.body373
  br label %while.end374, !dbg !281

else385:                                          ; preds = %while.body373
  br label %merge386, !dbg !281

merge386:                                         ; preds = %else385, %post.break387
  %ifval388 = phi i64 [ 0, %post.break387 ], [ 0, %else385 ], !dbg !281
  %re389 = load i64, ptr %re, align 8, !dbg !282, !tbaa !6
  %add390 = add i64 %re389, 1, !dbg !282
  store i64 %add390, ptr %re, align 8, !dbg !282, !tbaa !6
  br label %while.cond372, !dbg !282

post.break387:                                    ; No predecessors!
  br label %merge386, !dbg !281

then396:                                          ; preds = %while.end374
  store i64 %call392, ptr %requires_text, align 8, !dbg !283, !tbaa !6
  %call399 = call i64 @scat(i64 %call392, i64 %call393), !dbg !284
  %call400 = call i64 @scat(i64 %call393, i64 %call399), !dbg !284
  store i64 %call400, ptr %requires_json, align 8, !dbg !284, !tbaa !6
  store i64 0, ptr %first_req, align 8, !dbg !285, !tbaa !6
  br label %merge398, !dbg !285

else397:                                          ; preds = %while.end374
  %requires_text401 = load i64, ptr %requires_text, align 8, !dbg !286, !tbaa !6
  %call402 = call i64 @scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call392), !dbg !286
  %call403 = call i64 @scat(i64 %requires_text401, i64 %call402), !dbg !286
  store i64 %call403, ptr %requires_text, align 8, !dbg !286, !tbaa !6
  %requires_json404 = load i64, ptr %requires_json, align 8, !dbg !287, !tbaa !6
  %call405 = call i64 @scat(i64 %call392, i64 %call393), !dbg !287
  %call406 = call i64 @scat(i64 %call393, i64 %call405), !dbg !287
  %call407 = call i64 @scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call406), !dbg !287
  %call408 = call i64 @scat(i64 %requires_json404, i64 %call407), !dbg !287
  store i64 %call408, ptr %requires_json, align 8, !dbg !287, !tbaa !6
  br label %merge398, !dbg !287

merge398:                                         ; preds = %else397, %then396
  %ifval409 = phi i64 [ 0, %then396 ], [ %call408, %else397 ], !dbg !287
  %re410 = load i64, ptr %re, align 8, !dbg !288, !tbaa !6
  %add411 = add i64 %re410, 1, !dbg !288
  store i64 %add411, ptr %apos, align 8, !dbg !288, !tbaa !6
  br label %merge369, !dbg !288

then419:                                          ; preds = %while.end320
  %apos422 = load i64, ptr %apos, align 8, !dbg !261, !tbaa !6
  %add423 = add i64 %apos422, 1, !dbg !261
  store i64 %add423, ptr %apos, align 8, !dbg !261, !tbaa !6
  br label %merge421, !dbg !261

else420:                                          ; preds = %while.end320
  br label %merge421, !dbg !261

merge421:                                         ; preds = %else420, %then419
  %ifval424 = phi i64 [ %add423, %then419 ], [ 0, %else420 ], !dbg !261
  br label %merge315, !dbg !261

then439:                                          ; preds = %while.end120
  %gt442 = icmp sgt i64 %add434, 0, !dbg !230
  %gt.i64443 = zext i1 %gt442 to i64, !dbg !230
  %cond444 = trunc i64 %gt.i64443 to i1, !dbg !230
  br i1 %cond444, label %then445, label %else446, !dbg !230

else440:                                          ; preds = %while.end120
  %name456 = load i64, ptr %name, align 8, !dbg !230, !tbaa !6
  %default_val457 = load i64, ptr %default_val, align 8, !dbg !230, !tbaa !6
  %description458 = load i64, ptr %description, align 8, !dbg !230, !tbaa !6
  %requires_text459 = load i64, ptr %requires_text, align 8, !dbg !230, !tbaa !6
  %file_path460 = load i64, ptr %file_path, align 8, !dbg !230, !tbaa !6
  %call461 = call i64 @print_feature_text(i64 %name456, i64 %default_val457, i64 %description458, i64 %requires_text459, i64 %file_path460), !dbg !230
  br label %merge441, !dbg !230

merge441:                                         ; preds = %else440, %merge447
  %ifval462 = phi i64 [ %call455, %merge447 ], [ %call461, %else440 ], !dbg !230
  %count463 = load i64, ptr %count, align 8, !dbg !289, !tbaa !6
  %add464 = add i64 %count463, 1, !dbg !289
  store i64 %add464, ptr %count, align 8, !dbg !289, !tbaa !6
  br label %while.cond, !dbg !289

then445:                                          ; preds = %then439
  %call448 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !230
  br label %merge447, !dbg !230

else446:                                          ; preds = %then439
  br label %merge447, !dbg !230

merge447:                                         ; preds = %else446, %then445
  %ifval449 = phi i64 [ %call448, %then445 ], [ 0, %else446 ], !dbg !230
  %name450 = load i64, ptr %name, align 8, !dbg !230, !tbaa !6
  %default_val451 = load i64, ptr %default_val, align 8, !dbg !230, !tbaa !6
  %description452 = load i64, ptr %description, align 8, !dbg !230, !tbaa !6
  %requires_json453 = load i64, ptr %requires_json, align 8, !dbg !230, !tbaa !6
  %file_path454 = load i64, ptr %file_path, align 8, !dbg !230, !tbaa !6
  %call455 = call i64 @print_feature_json(i64 %name450, i64 %default_val451, i64 %description452, i64 %requires_json453, i64 %file_path454), !dbg !230
  br label %merge441, !dbg !230
}

define internal i64 @print_features_help() !dbg !290 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !180
  %call1 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !180
  %call2 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !180
  %call3 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !180
  %call4 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !180
  %call5 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !180
  %call6 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !180
  ret i64 %call6, !dbg !180
}

define i64 @run_features(i64 %0) !dbg !291 {
entry:
  %argc = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %argc, align 8, !dbg !180
  %format = alloca i64, align 8, !dbg !303
  store i64 0, ptr %format, align 8, !dbg !303, !tbaa !6
    #dbg_declare(ptr %format, !293, !DIExpression(), !304)
  %has_files = alloca i64, align 8, !dbg !305
  store i64 0, ptr %has_files, align 8, !dbg !305, !tbaa !6
    #dbg_declare(ptr %has_files, !294, !DIExpression(), !306)
  %i = alloca i64, align 8, !dbg !307
  store i64 2, ptr %i, align 8, !dbg !307, !tbaa !6
    #dbg_declare(ptr %i, !295, !DIExpression(), !308)
  br label %while.cond, !dbg !309

while.cond:                                       ; preds = %merge11, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !309, !tbaa !6
  %argc2 = load i64, ptr %argc, align 8, !dbg !309, !tbaa !6
  %lt = icmp slt i64 %i1, %argc2, !dbg !309
  %lt.i64 = zext i1 %lt to i64, !dbg !309
  %cond = trunc i64 %lt.i64 to i1, !dbg !309
  br i1 %cond, label %while.body, label %while.end, !dbg !309

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !310, !tbaa !6
  %call = call i64 @feat_make_arg(i64 %i3), !dbg !310
  %arg = alloca i64, align 8, !dbg !310
  store i64 %call, ptr %arg, align 8, !dbg !310
    #dbg_declare(ptr %arg, !296, !DIExpression(), !311)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !310
  %or.l = trunc i64 %streq to i1, !dbg !310
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !310

while.end:                                        ; preds = %while.cond
  %has_files13 = load i64, ptr %has_files, align 8, !dbg !312, !tbaa !6
  %not.cmp = icmp eq i64 %has_files13, 0, !dbg !312
  %not = zext i1 %not.cmp to i64, !dbg !312
  %cond14 = trunc i64 %not to i1, !dbg !312
  br i1 %cond14, label %then15, label %else16, !dbg !312

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !310
  br label %or.merge, !dbg !310

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !310
  %cond5 = trunc i64 %or to i1, !dbg !310
  br i1 %cond5, label %then, label %else, !dbg !310

then:                                             ; preds = %or.merge
  %call6 = call i64 @print_features_help(), !dbg !310
  ret i64 0, !dbg !313

else:                                             ; preds = %or.merge
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %streq7 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !313
  %cond8 = trunc i64 %streq7 to i1, !dbg !313
  br i1 %cond8, label %then9, label %else10, !dbg !313

then9:                                            ; preds = %merge
  store i64 1, ptr %format, align 8, !dbg !314, !tbaa !6
  br label %merge11, !dbg !314

else10:                                           ; preds = %merge
  store i64 1, ptr %has_files, align 8, !dbg !315, !tbaa !6
  br label %merge11, !dbg !315

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 1, %then9 ], [ 1, %else10 ], !dbg !315
  %i12 = load i64, ptr %i, align 8, !dbg !312, !tbaa !6
  %add = add i64 %i12, 1, !dbg !312
  store i64 %add, ptr %i, align 8, !dbg !312, !tbaa !6
  br label %while.cond, !dbg !312

then15:                                           ; preds = %while.end
  %call18 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !312
  %call19 = call i64 @__libc_exit(i64 1), !dbg !312
  br label %merge17, !dbg !312

else16:                                           ; preds = %while.end
  br label %merge17, !dbg !312

merge17:                                          ; preds = %else16, %then15
  %ifval20 = phi i64 [ %call19, %then15 ], [ 0, %else16 ], !dbg !312
  %format21 = load i64, ptr %format, align 8, !dbg !312, !tbaa !6
  %eq = icmp eq i64 %format21, 0, !dbg !312
  %eq.i64 = zext i1 %eq to i64, !dbg !312
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !312
  br i1 %cond22, label %then23, label %else24, !dbg !312

then23:                                           ; preds = %merge17
  %call26 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !312
  %call27 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !312
  br label %merge25, !dbg !312

else24:                                           ; preds = %merge17
  %call28 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !312
  br label %merge25, !dbg !312

merge25:                                          ; preds = %else24, %then23
  %ifval29 = phi i64 [ %call27, %then23 ], [ %call28, %else24 ], !dbg !312
  %total = alloca i64, align 8, !dbg !316
  store i64 0, ptr %total, align 8, !dbg !316, !tbaa !6
    #dbg_declare(ptr %total, !297, !DIExpression(), !317)
  %file_count = alloca i64, align 8, !dbg !318
  store i64 0, ptr %file_count, align 8, !dbg !318, !tbaa !6
    #dbg_declare(ptr %file_count, !298, !DIExpression(), !319)
  store i64 2, ptr %i, align 8, !dbg !320, !tbaa !6
  br label %while.cond30, !dbg !321

while.cond30:                                     ; preds = %merge73, %then56, %then43, %merge25
  %i33 = load i64, ptr %i, align 8, !dbg !321, !tbaa !6
  %argc34 = load i64, ptr %argc, align 8, !dbg !321, !tbaa !6
  %lt35 = icmp slt i64 %i33, %argc34, !dbg !321
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !321
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !321
  br i1 %cond37, label %while.body31, label %while.end32, !dbg !321

while.body31:                                     ; preds = %while.cond30
  %i38 = load i64, ptr %i, align 8, !dbg !322, !tbaa !6
  %call39 = call i64 @feat_make_arg(i64 %i38), !dbg !322
  %arg40 = alloca i64, align 8, !dbg !322
  store i64 %call39, ptr %arg40, align 8, !dbg !322
    #dbg_declare(ptr %arg40, !299, !DIExpression(), !323)
  %streq41 = call i64 @str_eq(i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !322
  %cond42 = trunc i64 %streq41 to i1, !dbg !322
  br i1 %cond42, label %then43, label %else44, !dbg !322

while.end32:                                      ; preds = %while.cond30
  %format79 = load i64, ptr %format, align 8, !dbg !324, !tbaa !6
  %eq80 = icmp eq i64 %format79, 1, !dbg !324
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !324
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !324
  br i1 %cond82, label %then83, label %else84, !dbg !324

then43:                                           ; preds = %while.body31
  %i46 = load i64, ptr %i, align 8, !dbg !325, !tbaa !6
  %add47 = add i64 %i46, 1, !dbg !325
  store i64 %add47, ptr %i, align 8, !dbg !325, !tbaa !6
  br label %while.cond30, !dbg !326

else44:                                           ; preds = %while.body31
  br label %merge45, !dbg !326

merge45:                                          ; preds = %else44, %post.cont
  %ifval48 = phi i64 [ 0, %post.cont ], [ 0, %else44 ], !dbg !326
  %i49 = load i64, ptr %i, align 8, !dbg !327, !tbaa !6
  %call50 = call i64 @__vela_get_arg_cstr(i64 %i49), !dbg !327
  %file_cstr = alloca i64, align 8, !dbg !327
  store i64 %call50, ptr %file_cstr, align 8, !dbg !327
    #dbg_declare(ptr %file_cstr, !300, !DIExpression(), !328)
  %call51 = call i64 @feat_read_file(i64 %call50), !dbg !329
  %source = alloca i64, align 8, !dbg !329
  store i64 %call51, ptr %source, align 8, !dbg !329
    #dbg_declare(ptr %source, !301, !DIExpression(), !330)
  %call52 = call i64 @strlen(i64 %call51), !dbg !329
  %eq53 = icmp eq i64 %call52, 0, !dbg !329
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !329
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !329
  br i1 %cond55, label %then56, label %else57, !dbg !329

post.cont:                                        ; No predecessors!
  br label %merge45, !dbg !326

then56:                                           ; preds = %merge45
  %call59 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !329
  %call60 = call i64 @eprintln(i64 %call39), !dbg !329
  %i61 = load i64, ptr %i, align 8, !dbg !331, !tbaa !6
  %add62 = add i64 %i61, 1, !dbg !331
  store i64 %add62, ptr %i, align 8, !dbg !331, !tbaa !6
  br label %while.cond30, !dbg !332

else57:                                           ; preds = %merge45
  br label %merge58, !dbg !332

merge58:                                          ; preds = %else57, %post.cont63
  %ifval64 = phi i64 [ 0, %post.cont63 ], [ 0, %else57 ], !dbg !332
  %format65 = load i64, ptr %format, align 8, !dbg !333, !tbaa !6
  %total66 = load i64, ptr %total, align 8, !dbg !333, !tbaa !6
  %call67 = call i64 @scan_and_print(i64 %call51, i64 %call39, i64 %format65, i64 %total66), !dbg !333
  %found = alloca i64, align 8, !dbg !333
  store i64 %call67, ptr %found, align 8, !dbg !333
    #dbg_declare(ptr %found, !302, !DIExpression(), !334)
  %total68 = load i64, ptr %total, align 8, !dbg !335, !tbaa !6
  %add69 = add i64 %total68, %call67, !dbg !335
  store i64 %add69, ptr %total, align 8, !dbg !335, !tbaa !6
  %gt = icmp sgt i64 %call67, 0, !dbg !335
  %gt.i64 = zext i1 %gt to i64, !dbg !335
  %cond70 = trunc i64 %gt.i64 to i1, !dbg !335
  br i1 %cond70, label %then71, label %else72, !dbg !335

post.cont63:                                      ; No predecessors!
  br label %merge58, !dbg !332

then71:                                           ; preds = %merge58
  %file_count74 = load i64, ptr %file_count, align 8, !dbg !336, !tbaa !6
  %add75 = add i64 %file_count74, 1, !dbg !336
  store i64 %add75, ptr %file_count, align 8, !dbg !336, !tbaa !6
  br label %merge73, !dbg !336

else72:                                           ; preds = %merge58
  br label %merge73, !dbg !336

merge73:                                          ; preds = %else72, %then71
  %ifval76 = phi i64 [ %add75, %then71 ], [ 0, %else72 ], !dbg !336
  %i77 = load i64, ptr %i, align 8, !dbg !324, !tbaa !6
  %add78 = add i64 %i77, 1, !dbg !324
  store i64 %add78, ptr %i, align 8, !dbg !324, !tbaa !6
  br label %while.cond30, !dbg !324

then83:                                           ; preds = %while.end32
  %call86 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !324
  %call87 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !324
  br label %merge85, !dbg !324

else84:                                           ; preds = %while.end32
  %total88 = load i64, ptr %total, align 8, !dbg !324, !tbaa !6
  %call89 = call i64 @__vela_i64_to_string(i64 %total88), !dbg !324
  %call90 = call i64 @eprint(i64 %call89), !dbg !324
  %call91 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !324
  %file_count92 = load i64, ptr %file_count, align 8, !dbg !324, !tbaa !6
  %gt93 = icmp sgt i64 %file_count92, 1, !dbg !324
  %gt.i6494 = zext i1 %gt93 to i64, !dbg !324
  %cond95 = trunc i64 %gt.i6494 to i1, !dbg !324
  br i1 %cond95, label %then96, label %else97, !dbg !324

merge85:                                          ; preds = %merge98, %then83
  %ifval106 = phi i64 [ %call87, %then83 ], [ %call105, %merge98 ], !dbg !324
  ret i64 %ifval106, !dbg !324

then96:                                           ; preds = %else84
  %call99 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !324
  %file_count100 = load i64, ptr %file_count, align 8, !dbg !324, !tbaa !6
  %call101 = call i64 @__vela_i64_to_string(i64 %file_count100), !dbg !324
  %call102 = call i64 @eprint(i64 %call101), !dbg !324
  %call103 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !324
  br label %merge98, !dbg !324

else97:                                           ; preds = %else84
  br label %merge98, !dbg !324

merge98:                                          ; preds = %else97, %then96
  %ifval104 = phi i64 [ %call103, %then96 ], [ 0, %else97 ], !dbg !324
  %call105 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !324
  br label %merge85, !dbg !324
}

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/features/features_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 35, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "feat_make_arg", linkageName: "feat_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "cstr", scope: !10, file: !1, line: 39, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "slen", scope: !10, file: !1, line: 40, type: !13)
!15 = !DILocation(line: 39, column: 5, scope: !10)
!16 = !DILocation(line: 39, scope: !10)
!17 = !DILocation(line: 40, column: 5, scope: !10)
!18 = !DILocation(line: 40, scope: !10)
!19 = !DILocation(line: 41, column: 5, scope: !10)
!20 = distinct !DISubprogram(name: "feat_read_file", linkageName: "feat_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23, !24, !25}
!22 = !DILocalVariable(name: "fd", scope: !20, file: !1, line: 45, type: !13)
!23 = !DILocalVariable(name: "size", scope: !20, file: !1, line: 47, type: !13)
!24 = !DILocalVariable(name: "buf", scope: !20, file: !1, line: 57, type: !13)
!25 = !DILocalVariable(name: "n", scope: !20, file: !1, line: 62, type: !13)
!26 = !DILocation(line: 45, column: 5, scope: !20)
!27 = !DILocation(line: 45, scope: !20)
!28 = !DILocation(line: 46, column: 17, scope: !20)
!29 = !DILocation(line: 47, column: 5, scope: !20)
!30 = !DILocation(line: 47, scope: !20)
!31 = !DILocation(line: 50, column: 9, scope: !20)
!32 = !DILocation(line: 54, column: 9, scope: !20)
!33 = !DILocation(line: 57, column: 5, scope: !20)
!34 = !DILocation(line: 57, scope: !20)
!35 = !DILocation(line: 60, column: 9, scope: !20)
!36 = !DILocation(line: 62, column: 5, scope: !20)
!37 = !DILocation(line: 62, scope: !20)
!38 = !DILocation(line: 64, column: 17, scope: !20)
!39 = !DILocation(line: 66, column: 5, scope: !20)
!40 = distinct !DISubprogram(name: "feat_skip_ws", linkageName: "feat_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "p", scope: !40, file: !1, line: 71, type: !13)
!43 = !DILocalVariable(name: "b", scope: !40, file: !1, line: 73, type: !13)
!44 = !DILocation(line: 71, column: 5, scope: !40)
!45 = !DILocation(line: 71, scope: !40)
!46 = !DILocation(line: 72, column: 5, scope: !40)
!47 = !DILocation(line: 73, column: 9, scope: !40)
!48 = !DILocation(line: 73, scope: !40)
!49 = !DILocation(line: 77, column: 5, scope: !40)
!50 = !DILocation(line: 74, column: 57, scope: !40)
!51 = !DILocation(line: 75, column: 11, scope: !40)
!52 = distinct !DISubprogram(name: "feat_match", linkageName: "feat_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55}
!54 = !DILocalVariable(name: "klen", scope: !52, file: !1, line: 82, type: !13)
!55 = !DILocalVariable(name: "i", scope: !52, file: !1, line: 84, type: !13)
!56 = !DILocation(line: 82, column: 5, scope: !52)
!57 = !DILocation(line: 82, scope: !52)
!58 = !DILocation(line: 83, column: 28, scope: !52)
!59 = !DILocation(line: 84, column: 5, scope: !52)
!60 = !DILocation(line: 84, scope: !52)
!61 = !DILocation(line: 85, column: 5, scope: !52)
!62 = !DILocation(line: 89, column: 5, scope: !52)
!63 = !DILocation(line: 86, column: 62, scope: !52)
!64 = !DILocation(line: 87, column: 11, scope: !52)
!65 = distinct !DISubprogram(name: "feat_substr", linkageName: "feat_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "len", scope: !65, file: !1, line: 95, type: !13)
!68 = !DILocalVariable(name: "buf", scope: !65, file: !1, line: 96, type: !13)
!69 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 98, type: !13)
!70 = !DILocation(line: 94, column: 21, scope: !65)
!71 = !DILocation(line: 95, column: 5, scope: !65)
!72 = !DILocation(line: 95, scope: !65)
!73 = !DILocation(line: 96, column: 5, scope: !65)
!74 = !DILocation(line: 96, scope: !65)
!75 = !DILocation(line: 97, column: 19, scope: !65)
!76 = !DILocation(line: 98, column: 5, scope: !65)
!77 = !DILocation(line: 98, scope: !65)
!78 = !DILocation(line: 99, column: 5, scope: !65)
!79 = !DILocation(line: 101, column: 11, scope: !65)
!80 = !DILocation(line: 104, column: 5, scope: !65)
!81 = distinct !DISubprogram(name: "print_feature_text", linkageName: "print_feature_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = distinct !DISubprogram(name: "print_feature_json", linkageName: "print_feature_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87}
!84 = !DILocalVariable(name: "dq", scope: !82, file: !1, line: 133, type: !13)
!85 = !DILocalVariable(name: "lb", scope: !82, file: !1, line: 134, type: !13)
!86 = !DILocalVariable(name: "rb", scope: !82, file: !1, line: 135, type: !13)
!87 = !DILocalVariable(name: "out", scope: !82, file: !1, line: 136, type: !13)
!88 = !DILocation(line: 133, column: 5, scope: !82)
!89 = !DILocation(line: 133, scope: !82)
!90 = !DILocation(line: 134, column: 5, scope: !82)
!91 = !DILocation(line: 134, scope: !82)
!92 = !DILocation(line: 135, column: 5, scope: !82)
!93 = !DILocation(line: 135, scope: !82)
!94 = !DILocation(line: 136, column: 5, scope: !82)
!95 = !DILocation(line: 136, scope: !82)
!96 = !DILocation(line: 137, column: 9, scope: !82)
!97 = !DILocation(line: 138, column: 9, scope: !82)
!98 = !DILocation(line: 139, column: 9, scope: !82)
!99 = !DILocation(line: 140, column: 9, scope: !82)
!100 = !DILocation(line: 141, column: 9, scope: !82)
!101 = !DILocation(line: 142, column: 9, scope: !82)
!102 = !DILocation(line: 143, column: 9, scope: !82)
!103 = !DILocation(line: 144, column: 9, scope: !82)
!104 = !DILocation(line: 145, column: 9, scope: !82)
!105 = !DILocation(line: 146, column: 9, scope: !82)
!106 = !DILocation(line: 147, column: 9, scope: !82)
!107 = !DILocation(line: 148, column: 9, scope: !82)
!108 = !DILocation(line: 149, column: 26, scope: !82)
!109 = !DILocation(line: 149, column: 59, scope: !82)
!110 = !DILocation(line: 150, column: 9, scope: !82)
!111 = !DILocation(line: 151, column: 9, scope: !82)
!112 = !DILocation(line: 152, column: 9, scope: !82)
!113 = !DILocation(line: 153, column: 9, scope: !82)
!114 = !DILocation(line: 154, column: 9, scope: !82)
!115 = !DILocation(line: 155, column: 9, scope: !82)
!116 = !DILocation(line: 156, column: 9, scope: !82)
!117 = !DILocation(line: 157, column: 9, scope: !82)
!118 = !DILocation(line: 158, column: 9, scope: !82)
!119 = !DILocation(line: 159, column: 9, scope: !82)
!120 = !DILocation(line: 160, column: 9, scope: !82)
!121 = !DILocation(line: 161, column: 9, scope: !82)
!122 = !DILocation(line: 162, column: 9, scope: !82)
!123 = !DILocation(line: 163, column: 9, scope: !82)
!124 = !DILocation(line: 164, column: 9, scope: !82)
!125 = !DILocation(line: 165, column: 9, scope: !82)
!126 = !DILocation(line: 166, column: 9, scope: !82)
!127 = !DILocation(line: 167, column: 9, scope: !82)
!128 = !DILocation(line: 168, column: 9, scope: !82)
!129 = !DILocation(line: 169, column: 9, scope: !82)
!130 = !DILocation(line: 170, column: 9, scope: !82)
!131 = !DILocation(line: 171, column: 9, scope: !82)
!132 = !DILocation(line: 172, column: 9, scope: !82)
!133 = distinct !DISubprogram(name: "feat_in_line_comment", linkageName: "feat_in_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "p", scope: !133, file: !1, line: 178, type: !13)
!136 = !DILocalVariable(name: "b", scope: !133, file: !1, line: 180, type: !13)
!137 = !DILocation(line: 178, column: 5, scope: !133)
!138 = !DILocation(line: 178, scope: !133)
!139 = !DILocation(line: 179, column: 5, scope: !133)
!140 = !DILocation(line: 180, column: 9, scope: !133)
!141 = !DILocation(line: 180, scope: !133)
!142 = !DILocation(line: 187, column: 5, scope: !133)
!143 = !DILocation(line: 181, column: 22, scope: !133)
!144 = !DILocation(line: 183, column: 13, scope: !133)
!145 = !DILocation(line: 185, column: 11, scope: !133)
!146 = distinct !DISubprogram(name: "scan_and_print", linkageName: "scan_and_print", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172}
!148 = !DILocalVariable(name: "slen", scope: !146, file: !1, line: 195, type: !13)
!149 = !DILocalVariable(name: "pos", scope: !146, file: !1, line: 196, type: !13)
!150 = !DILocalVariable(name: "count", scope: !146, file: !1, line: 197, type: !13)
!151 = !DILocalVariable(name: "args_start", scope: !146, file: !1, line: 217, type: !13)
!152 = !DILocalVariable(name: "depth", scope: !146, file: !1, line: 218, type: !13)
!153 = !DILocalVariable(name: "aend", scope: !146, file: !1, line: 219, type: !13)
!154 = !DILocalVariable(name: "b", scope: !146, file: !1, line: 224, type: !13)
!155 = !DILocalVariable(name: "args", scope: !146, file: !1, line: 229, type: !13)
!156 = !DILocalVariable(name: "alen", scope: !146, file: !1, line: 233, type: !13)
!157 = !DILocalVariable(name: "apos", scope: !146, file: !1, line: 234, type: !13)
!158 = !DILocalVariable(name: "name", scope: !146, file: !1, line: 238, type: !13)
!159 = !DILocalVariable(name: "ns", scope: !146, file: !1, line: 240, type: !13)
!160 = !DILocalVariable(name: "ne", scope: !146, file: !1, line: 241, type: !13)
!161 = !DILocalVariable(name: "default_val", scope: !146, file: !1, line: 250, type: !13)
!162 = !DILocalVariable(name: "description", scope: !146, file: !1, line: 251, type: !13)
!163 = !DILocalVariable(name: "requires_text", scope: !146, file: !1, line: 252, type: !13)
!164 = !DILocalVariable(name: "requires_json", scope: !146, file: !1, line: 253, type: !13)
!165 = !DILocalVariable(name: "ds", scope: !146, file: !1, line: 284, type: !13)
!166 = !DILocalVariable(name: "de", scope: !146, file: !1, line: 285, type: !13)
!167 = !DILocalVariable(name: "first_req", scope: !146, file: !1, line: 302, type: !13)
!168 = !DILocalVariable(name: "rs", scope: !146, file: !1, line: 312, type: !13)
!169 = !DILocalVariable(name: "re", scope: !146, file: !1, line: 313, type: !13)
!170 = !DILocalVariable(name: "rname", scope: !146, file: !1, line: 318, type: !13)
!171 = !DILocalVariable(name: "dq", scope: !146, file: !1, line: 319, type: !13)
!172 = !DILocalVariable(name: "idx", scope: !146, file: !1, line: 342, type: !13)
!173 = !DILocation(line: 195, column: 5, scope: !146)
!174 = !DILocation(line: 195, scope: !146)
!175 = !DILocation(line: 196, column: 5, scope: !146)
!176 = !DILocation(line: 196, scope: !146)
!177 = !DILocation(line: 197, column: 5, scope: !146)
!178 = !DILocation(line: 197, scope: !146)
!179 = !DILocation(line: 199, column: 5, scope: !146)
!180 = !DILocation(line: 354, column: 5, scope: !146)
!181 = !DILocation(line: 202, column: 17, scope: !146)
!182 = !DILocation(line: 203, column: 13, scope: !146)
!183 = !DILocation(line: 206, column: 17, scope: !146)
!184 = !DILocation(line: 207, column: 13, scope: !146)
!185 = !DILocation(line: 212, column: 17, scope: !146)
!186 = !DILocation(line: 213, column: 13, scope: !146)
!187 = !DILocation(line: 217, column: 9, scope: !146)
!188 = !DILocation(line: 217, scope: !146)
!189 = !DILocation(line: 218, column: 9, scope: !146)
!190 = !DILocation(line: 218, scope: !146)
!191 = !DILocation(line: 219, column: 9, scope: !146)
!192 = !DILocation(line: 219, scope: !146)
!193 = !DILocation(line: 220, column: 14, scope: !146)
!194 = !DILocation(line: 222, column: 9, scope: !146)
!195 = !DILocation(line: 229, column: 9, scope: !146)
!196 = !DILocation(line: 229, scope: !146)
!197 = !DILocation(line: 230, column: 13, scope: !146)
!198 = !DILocation(line: 233, column: 9, scope: !146)
!199 = !DILocation(line: 233, scope: !146)
!200 = !DILocation(line: 234, column: 9, scope: !146)
!201 = !DILocation(line: 234, scope: !146)
!202 = !DILocation(line: 235, column: 14, scope: !146)
!203 = !DILocation(line: 238, column: 9, scope: !146)
!204 = !DILocation(line: 238, scope: !146)
!205 = !DILocation(line: 223, column: 31, scope: !146)
!206 = !DILocation(line: 224, column: 13, scope: !146)
!207 = !DILocation(line: 224, scope: !146)
!208 = !DILocation(line: 225, column: 32, scope: !146)
!209 = !DILocation(line: 226, column: 32, scope: !146)
!210 = !DILocation(line: 227, column: 33, scope: !146)
!211 = !DILocation(line: 240, column: 13, scope: !146)
!212 = !DILocation(line: 240, scope: !146)
!213 = !DILocation(line: 241, column: 13, scope: !146)
!214 = !DILocation(line: 241, scope: !146)
!215 = !DILocation(line: 242, column: 13, scope: !146)
!216 = !DILocation(line: 247, column: 18, scope: !146)
!217 = !DILocation(line: 250, column: 9, scope: !146)
!218 = !DILocation(line: 250, scope: !146)
!219 = !DILocation(line: 251, column: 9, scope: !146)
!220 = !DILocation(line: 251, scope: !146)
!221 = !DILocation(line: 252, column: 9, scope: !146)
!222 = !DILocation(line: 252, scope: !146)
!223 = !DILocation(line: 253, column: 9, scope: !146)
!224 = !DILocation(line: 253, scope: !146)
!225 = !DILocation(line: 256, column: 9, scope: !146)
!226 = !DILocation(line: 246, column: 18, scope: !146)
!227 = !DILocation(line: 243, column: 46, scope: !146)
!228 = !DILocation(line: 244, column: 20, scope: !146)
!229 = !DILocation(line: 257, column: 18, scope: !146)
!230 = !DILocation(line: 342, column: 9, scope: !146)
!231 = !DILocation(line: 342, scope: !146)
!232 = !DILocation(line: 258, column: 31, scope: !146)
!233 = !DILocation(line: 260, column: 22, scope: !146)
!234 = !DILocation(line: 261, column: 17, scope: !146)
!235 = !DILocation(line: 264, column: 22, scope: !146)
!236 = !DILocation(line: 265, column: 22, scope: !146)
!237 = !DILocation(line: 274, column: 30, scope: !146)
!238 = !DILocation(line: 337, column: 22, scope: !146)
!239 = !DILocation(line: 267, column: 26, scope: !146)
!240 = !DILocation(line: 268, column: 26, scope: !146)
!241 = !DILocation(line: 270, column: 37, scope: !146)
!242 = !DILocation(line: 271, column: 30, scope: !146)
!243 = !DILocation(line: 273, column: 37, scope: !146)
!244 = !DILocation(line: 278, column: 22, scope: !146)
!245 = !DILocation(line: 279, column: 22, scope: !146)
!246 = !DILocation(line: 291, column: 30, scope: !146)
!247 = !DILocation(line: 281, column: 26, scope: !146)
!248 = !DILocation(line: 282, column: 26, scope: !146)
!249 = !DILocation(line: 284, column: 25, scope: !146)
!250 = !DILocation(line: 284, scope: !146)
!251 = !DILocation(line: 285, column: 25, scope: !146)
!252 = !DILocation(line: 285, scope: !146)
!253 = !DILocation(line: 286, column: 25, scope: !146)
!254 = !DILocation(line: 290, column: 37, scope: !146)
!255 = !DILocation(line: 287, column: 58, scope: !146)
!256 = !DILocation(line: 288, column: 32, scope: !146)
!257 = !DILocation(line: 295, column: 22, scope: !146)
!258 = !DILocation(line: 296, column: 22, scope: !146)
!259 = !DILocation(line: 298, column: 26, scope: !146)
!260 = !DILocation(line: 299, column: 26, scope: !146)
!261 = !DILocation(line: 333, column: 47, scope: !146)
!262 = !DILocation(line: 301, column: 30, scope: !146)
!263 = !DILocation(line: 302, column: 25, scope: !146)
!264 = !DILocation(line: 302, scope: !146)
!265 = !DILocation(line: 303, column: 25, scope: !146)
!266 = !DILocation(line: 330, column: 38, scope: !146)
!267 = !DILocation(line: 304, column: 60, scope: !146)
!268 = !DILocation(line: 305, column: 34, scope: !146)
!269 = !DILocation(line: 306, column: 76, scope: !146)
!270 = !DILocation(line: 308, column: 38, scope: !146)
!271 = !DILocation(line: 309, column: 33, scope: !146)
!272 = !DILocation(line: 312, column: 33, scope: !146)
!273 = !DILocation(line: 312, scope: !146)
!274 = !DILocation(line: 313, column: 33, scope: !146)
!275 = !DILocation(line: 313, scope: !146)
!276 = !DILocation(line: 314, column: 33, scope: !146)
!277 = !DILocation(line: 318, column: 33, scope: !146)
!278 = !DILocation(line: 318, scope: !146)
!279 = !DILocation(line: 319, column: 33, scope: !146)
!280 = !DILocation(line: 319, scope: !146)
!281 = !DILocation(line: 315, column: 66, scope: !146)
!282 = !DILocation(line: 316, column: 40, scope: !146)
!283 = !DILocation(line: 321, column: 51, scope: !146)
!284 = !DILocation(line: 322, column: 51, scope: !146)
!285 = !DILocation(line: 323, column: 47, scope: !146)
!286 = !DILocation(line: 325, column: 51, scope: !146)
!287 = !DILocation(line: 326, column: 51, scope: !146)
!288 = !DILocation(line: 328, column: 38, scope: !146)
!289 = !DILocation(line: 351, column: 15, scope: !146)
!290 = distinct !DISubprogram(name: "print_features_help", linkageName: "print_features_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!291 = distinct !DISubprogram(name: "run_features", linkageName: "run_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294, !295, !296, !297, !298, !299, !300, !301, !302}
!293 = !DILocalVariable(name: "format", scope: !291, file: !1, line: 368, type: !13)
!294 = !DILocalVariable(name: "has_files", scope: !291, file: !1, line: 369, type: !13)
!295 = !DILocalVariable(name: "i", scope: !291, file: !1, line: 372, type: !13)
!296 = !DILocalVariable(name: "arg", scope: !291, file: !1, line: 374, type: !13)
!297 = !DILocalVariable(name: "total", scope: !291, file: !1, line: 399, type: !13)
!298 = !DILocalVariable(name: "file_count", scope: !291, file: !1, line: 400, type: !13)
!299 = !DILocalVariable(name: "arg", scope: !291, file: !1, line: 405, type: !13)
!300 = !DILocalVariable(name: "file_cstr", scope: !291, file: !1, line: 410, type: !13)
!301 = !DILocalVariable(name: "source", scope: !291, file: !1, line: 411, type: !13)
!302 = !DILocalVariable(name: "found", scope: !291, file: !1, line: 418, type: !13)
!303 = !DILocation(line: 368, column: 5, scope: !291)
!304 = !DILocation(line: 368, scope: !291)
!305 = !DILocation(line: 369, column: 5, scope: !291)
!306 = !DILocation(line: 369, scope: !291)
!307 = !DILocation(line: 372, column: 5, scope: !291)
!308 = !DILocation(line: 372, scope: !291)
!309 = !DILocation(line: 373, column: 5, scope: !291)
!310 = !DILocation(line: 374, column: 9, scope: !291)
!311 = !DILocation(line: 374, scope: !291)
!312 = !DILocation(line: 384, column: 11, scope: !291)
!313 = !DILocation(line: 377, column: 13, scope: !291)
!314 = !DILocation(line: 380, column: 20, scope: !291)
!315 = !DILocation(line: 382, column: 23, scope: !291)
!316 = !DILocation(line: 399, column: 5, scope: !291)
!317 = !DILocation(line: 399, scope: !291)
!318 = !DILocation(line: 400, column: 5, scope: !291)
!319 = !DILocation(line: 400, scope: !291)
!320 = !DILocation(line: 403, column: 7, scope: !291)
!321 = !DILocation(line: 404, column: 5, scope: !291)
!322 = !DILocation(line: 405, column: 9, scope: !291)
!323 = !DILocation(line: 405, scope: !291)
!324 = !DILocation(line: 423, column: 11, scope: !291)
!325 = !DILocation(line: 407, column: 15, scope: !291)
!326 = !DILocation(line: 408, column: 13, scope: !291)
!327 = !DILocation(line: 410, column: 9, scope: !291)
!328 = !DILocation(line: 410, scope: !291)
!329 = !DILocation(line: 411, column: 9, scope: !291)
!330 = !DILocation(line: 411, scope: !291)
!331 = !DILocation(line: 415, column: 15, scope: !291)
!332 = !DILocation(line: 416, column: 13, scope: !291)
!333 = !DILocation(line: 418, column: 9, scope: !291)
!334 = !DILocation(line: 418, scope: !291)
!335 = !DILocation(line: 419, column: 15, scope: !291)
!336 = !DILocation(line: 421, column: 24, scope: !291)

; ModuleID = 'bootstrap/stage2/src/tools/lint/lint_cli.vl'
source_filename = "bootstrap/stage2/src/tools/lint/lint_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"Usage: vela lint [options] <file.vl>\00" }>
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Options:\00" }>
@.vstr.7 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"  --profile <name>  Lint profile: default, strict, safety, minimal\00" }>
@.vstr.8 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"  --format <fmt>    Output format: text (default), json\00" }>
@.vstr.9 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"  --list-rules      Show all available lint rules\00" }>
@.vstr.10 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"  -h, --help        Print this help\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Profiles:\00" }>
@.vstr.13 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"  default   Errors and warnings (W+E rules)\00" }>
@.vstr.14 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"  strict    All rules including info\00" }>
@.vstr.15 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"  safety    Correctness, safety, security rules only\00" }>
@.vstr.16 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"  minimal   Errors only\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strict\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"safety\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"minimal\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"text\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--list-rules\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--profile\00" }>
@.vstr.28 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela lint: --profile requires a value\00" }>
@.vstr.29 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"vela lint: unknown profile: \00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--format\00" }>
@.vstr.31 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela lint: --format requires a value\00" }>
@.vstr.32 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela lint: unknown format: \00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"vela lint: error: multiple input files not yet supported\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela lint: error: no input file specified\00" }>
@.vstr.37 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"Usage: vela lint [options] <file.vl>\00" }>
@.vstr.38 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela lint: error: could not read \00" }>
@.vstr.39 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela lint: error: not a regular file: \00" }>
@.vstr.40 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela lint: error: could not read \00" }>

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

declare i64 @__vela_store_byte(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @lint_run_checks(i64, i64, i64, i64)

define internal i64 @lint_scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @lint_make_arg(i64 %0) !dbg !10 {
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

define internal i64 @lint_read_file(i64 %0) !dbg !20 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %path_cstr, align 8, !dbg !19
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !27, !tbaa !6
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !27
  %fd = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %fd, align 8, !dbg !27
    #dbg_declare(ptr %fd, !22, !DIExpression(), !28)
  %lt = icmp slt i64 %call, 0, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !30
  %size = alloca i64, align 8, !dbg !30
  store i64 %call2, ptr %size, align 8, !dbg !30
    #dbg_declare(ptr %size, !23, !DIExpression(), !31)
  %lt3 = icmp slt i64 %call2, 0, !dbg !30
  %lt.i644 = zext i1 %lt3 to i64, !dbg !30
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !30
  br i1 %cond5, label %then6, label %else7, !dbg !30

then6:                                            ; preds = %merge
  %call9 = call i64 @__libc_close(i64 %call), !dbg !30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !32

else7:                                            ; preds = %merge
  br label %merge8, !dbg !32

merge8:                                           ; preds = %else7
  %call10 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !32
  %eq = icmp eq i64 %call2, 0, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond11, label %then12, label %else13, !dbg !32

then12:                                           ; preds = %merge8
  %call15 = call i64 @__libc_close(i64 %call), !dbg !32
  %call16 = call i64 @__vela_page_alloc(i64 1), !dbg !33
  %buf = alloca i64, align 8, !dbg !33
  store i64 %call16, ptr %buf, align 8, !dbg !33
    #dbg_declare(ptr %buf, !24, !DIExpression(), !34)
  %call17 = call i64 @__vela_store_byte(i64 %call16, i64 0, i64 0), !dbg !33
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call16, i64 0), !dbg !35
  ret i64 %strlit, !dbg !35

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !35

merge14:                                          ; preds = %else13
  %add = add i64 %call2, 1, !dbg !36
  %call18 = call i64 @__vela_page_alloc(i64 %add), !dbg !36
  %buf19 = alloca i64, align 8, !dbg !36
  store i64 %call18, ptr %buf19, align 8, !dbg !36
    #dbg_declare(ptr %buf19, !25, !DIExpression(), !37)
  %eq20 = icmp eq i64 %call18, 0, !dbg !36
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !36
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !36
  br i1 %cond22, label %then23, label %else24, !dbg !36

then23:                                           ; preds = %merge14
  %call26 = call i64 @__libc_close(i64 %call), !dbg !36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !38

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !38

merge25:                                          ; preds = %else24
  %call27 = call i64 @__libc_read(i64 %call, i64 %call18, i64 %call2), !dbg !39
  %bytes_read = alloca i64, align 8, !dbg !39
  store i64 %call27, ptr %bytes_read, align 8, !dbg !39
    #dbg_declare(ptr %bytes_read, !26, !DIExpression(), !40)
  %call28 = call i64 @__libc_close(i64 %call), !dbg !39
  %lt29 = icmp slt i64 %call27, 0, !dbg !39
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !39
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !39
  br i1 %cond31, label %then32, label %else33, !dbg !39

then32:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !41

else33:                                           ; preds = %merge25
  br label %merge34, !dbg !41

merge34:                                          ; preds = %else33
  %call35 = call i64 @__vela_store_byte(i64 %call18, i64 %call27, i64 0), !dbg !41
  %strlit36 = call i64 @__vela_string_from_ptr_len(i64 %call18, i64 %call27), !dbg !42
  ret i64 %strlit36, !dbg !42
}

define internal i64 @print_lint_help() !dbg !43 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !42
  %call1 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !42
  %call2 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !42
  %call3 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !42
  %call4 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !42
  %call5 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !42
  %call6 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !42
  %call7 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !42
  %call8 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !42
  %call9 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !42
  %call10 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !42
  %call11 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !42
  %call12 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !42
  ret i64 %call12, !dbg !42
}

define internal i64 @parse_profile(i64 %0) !dbg !44 {
entry:
  %name = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %name, align 8, !dbg !42
  %name1 = load i64, ptr %name, align 8, !dbg !42, !tbaa !6
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !42
  %cond = trunc i64 %streq to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 0, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !45, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !45
  %cond4 = trunc i64 %streq3 to i1, !dbg !45
  br i1 %cond4, label %then5, label %else6, !dbg !45

then5:                                            ; preds = %merge
  ret i64 1, !dbg !46

else6:                                            ; preds = %merge
  br label %merge7, !dbg !46

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !46, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !46
  %cond10 = trunc i64 %streq9 to i1, !dbg !46
  br i1 %cond10, label %then11, label %else12, !dbg !46

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !47

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !47

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !47, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !47
  %cond16 = trunc i64 %streq15 to i1, !dbg !47
  br i1 %cond16, label %then17, label %else18, !dbg !47

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !48

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !48

merge19:                                          ; preds = %else18
  ret i64 -1, !dbg !49
}

declare i64 @str_eq(i64, i64)

define internal i64 @parse_format(i64 %0) !dbg !50 {
entry:
  %name = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %name, align 8, !dbg !49
  %name1 = load i64, ptr %name, align 8, !dbg !49, !tbaa !6
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !49
  %cond = trunc i64 %streq to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i64 0, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !51, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !51
  %cond4 = trunc i64 %streq3 to i1, !dbg !51
  br i1 %cond4, label %then5, label %else6, !dbg !51

then5:                                            ; preds = %merge
  ret i64 1, !dbg !52

else6:                                            ; preds = %merge
  br label %merge7, !dbg !52

merge7:                                           ; preds = %else6
  ret i64 -1, !dbg !53
}

declare i64 @lint_list_rules(i64)

define i64 @run_lint(i64 %0) !dbg !54 {
entry:
  %argc = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %argc, align 8, !dbg !53
  %profile = alloca i64, align 8, !dbg !70
  store i64 0, ptr %profile, align 8, !dbg !70, !tbaa !6
    #dbg_declare(ptr %profile, !56, !DIExpression(), !71)
  %format = alloca i64, align 8, !dbg !72
  store i64 0, ptr %format, align 8, !dbg !72, !tbaa !6
    #dbg_declare(ptr %format, !57, !DIExpression(), !73)
  %file_path = alloca i64, align 8, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %file_path, align 8, !dbg !74, !tbaa !6
    #dbg_declare(ptr %file_path, !58, !DIExpression(), !75)
  %file_cstr = alloca i64, align 8, !dbg !76
  store i64 0, ptr %file_cstr, align 8, !dbg !76, !tbaa !6
    #dbg_declare(ptr %file_cstr, !59, !DIExpression(), !77)
  %i = alloca i64, align 8, !dbg !78
  store i64 2, ptr %i, align 8, !dbg !78, !tbaa !6
    #dbg_declare(ptr %i, !60, !DIExpression(), !79)
  br label %while.cond, !dbg !80

while.cond:                                       ; preds = %merge86, %merge72, %merge37, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !80, !tbaa !6
  %argc2 = load i64, ptr %argc, align 8, !dbg !80, !tbaa !6
  %lt = icmp slt i64 %i1, %argc2, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond, label %while.body, label %while.end, !dbg !80

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !81, !tbaa !6
  %call = call i64 @lint_make_arg(i64 %i3), !dbg !81
  %arg = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %arg, align 8, !dbg !81
    #dbg_declare(ptr %arg, !61, !DIExpression(), !82)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !81
  %or.l = trunc i64 %streq to i1, !dbg !81
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !81

while.end:                                        ; preds = %while.cond
  %file_path94 = load i64, ptr %file_path, align 8, !dbg !83, !tbaa !6
  %streq95 = call i64 @str_eq(i64 %file_path94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !83
  %cond96 = trunc i64 %streq95 to i1, !dbg !83
  br i1 %cond96, label %then97, label %else98, !dbg !83

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !81
  br label %or.merge, !dbg !81

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !81
  %cond5 = trunc i64 %or to i1, !dbg !81
  br i1 %cond5, label %then, label %else, !dbg !81

then:                                             ; preds = %or.merge
  %call6 = call i64 @print_lint_help(), !dbg !81
  ret i64 0, !dbg !84

else:                                             ; preds = %or.merge
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %streq7 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !84
  %cond8 = trunc i64 %streq7 to i1, !dbg !84
  br i1 %cond8, label %then9, label %else10, !dbg !84

then9:                                            ; preds = %merge
  %profile12 = load i64, ptr %profile, align 8, !dbg !84, !tbaa !6
  %call13 = call i64 @lint_list_rules(i64 %profile12), !dbg !84
  ret i64 0, !dbg !85

else10:                                           ; preds = %merge
  br label %merge11, !dbg !85

merge11:                                          ; preds = %else10
  %streq14 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !85
  %cond15 = trunc i64 %streq14 to i1, !dbg !85
  br i1 %cond15, label %then16, label %else17, !dbg !85

then16:                                           ; preds = %merge11
  %i19 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %add = add i64 %i19, 1, !dbg !86
  store i64 %add, ptr %i, align 8, !dbg !86, !tbaa !6
  %i20 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %argc21 = load i64, ptr %argc, align 8, !dbg !86, !tbaa !6
  %ge = icmp sge i64 %i20, %argc21, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !86
  br i1 %cond22, label %then23, label %else24, !dbg !86

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !87

merge18:                                          ; preds = %else17, %post.cont
  %ifval44 = phi i64 [ 0, %post.cont ], [ 0, %else17 ], !dbg !87
  %streq45 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !87
  %cond46 = trunc i64 %streq45 to i1, !dbg !87
  br i1 %cond46, label %then47, label %else48, !dbg !87

then23:                                           ; preds = %then16
  %call26 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !86
  %call27 = call i64 @__libc_exit(i64 1), !dbg !86
  br label %merge25, !dbg !86

else24:                                           ; preds = %then16
  br label %merge25, !dbg !86

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !86
  %i28 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %call29 = call i64 @lint_make_arg(i64 %i28), !dbg !88
  %pname = alloca i64, align 8, !dbg !88
  store i64 %call29, ptr %pname, align 8, !dbg !88
    #dbg_declare(ptr %pname, !62, !DIExpression(), !89)
  %call30 = call i64 @parse_profile(i64 %call29), !dbg !90
  store i64 %call30, ptr %profile, align 8, !dbg !90, !tbaa !6
  %profile31 = load i64, ptr %profile, align 8, !dbg !90, !tbaa !6
  %lt32 = icmp slt i64 %profile31, 0, !dbg !90
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !90
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !90
  br i1 %cond34, label %then35, label %else36, !dbg !90

then35:                                           ; preds = %merge25
  %call38 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !90
  %call39 = call i64 @eprintln(i64 %call29), !dbg !90
  %call40 = call i64 @__libc_exit(i64 1), !dbg !90
  br label %merge37, !dbg !90

else36:                                           ; preds = %merge25
  br label %merge37, !dbg !90

merge37:                                          ; preds = %else36, %then35
  %ifval41 = phi i64 [ %call40, %then35 ], [ 0, %else36 ], !dbg !90
  %i42 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %add43 = add i64 %i42, 1, !dbg !91
  store i64 %add43, ptr %i, align 8, !dbg !91, !tbaa !6
  br label %while.cond, !dbg !87

post.cont:                                        ; No predecessors!
  br label %merge18, !dbg !87

then47:                                           ; preds = %merge18
  %i50 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %add51 = add i64 %i50, 1, !dbg !92
  store i64 %add51, ptr %i, align 8, !dbg !92, !tbaa !6
  %i52 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %argc53 = load i64, ptr %argc, align 8, !dbg !92, !tbaa !6
  %ge54 = icmp sge i64 %i52, %argc53, !dbg !92
  %ge.i6455 = zext i1 %ge54 to i64, !dbg !92
  %cond56 = trunc i64 %ge.i6455 to i1, !dbg !92
  br i1 %cond56, label %then57, label %else58, !dbg !92

else48:                                           ; preds = %merge18
  br label %merge49, !dbg !93

merge49:                                          ; preds = %else48, %post.cont79
  %ifval80 = phi i64 [ 0, %post.cont79 ], [ 0, %else48 ], !dbg !93
  %file_path81 = load i64, ptr %file_path, align 8, !dbg !93, !tbaa !6
  %streq82 = call i64 @str_eq(i64 %file_path81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !93
  %cond83 = trunc i64 %streq82 to i1, !dbg !93
  br i1 %cond83, label %then84, label %else85, !dbg !93

then57:                                           ; preds = %then47
  %call60 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !92
  %call61 = call i64 @__libc_exit(i64 1), !dbg !92
  br label %merge59, !dbg !92

else58:                                           ; preds = %then47
  br label %merge59, !dbg !92

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %call61, %then57 ], [ 0, %else58 ], !dbg !92
  %i63 = load i64, ptr %i, align 8, !dbg !94, !tbaa !6
  %call64 = call i64 @lint_make_arg(i64 %i63), !dbg !94
  %fname = alloca i64, align 8, !dbg !94
  store i64 %call64, ptr %fname, align 8, !dbg !94
    #dbg_declare(ptr %fname, !63, !DIExpression(), !95)
  %call65 = call i64 @parse_format(i64 %call64), !dbg !96
  store i64 %call65, ptr %format, align 8, !dbg !96, !tbaa !6
  %format66 = load i64, ptr %format, align 8, !dbg !96, !tbaa !6
  %lt67 = icmp slt i64 %format66, 0, !dbg !96
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !96
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !96
  br i1 %cond69, label %then70, label %else71, !dbg !96

then70:                                           ; preds = %merge59
  %call73 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !96
  %call74 = call i64 @eprintln(i64 %call64), !dbg !96
  %call75 = call i64 @__libc_exit(i64 1), !dbg !96
  br label %merge72, !dbg !96

else71:                                           ; preds = %merge59
  br label %merge72, !dbg !96

merge72:                                          ; preds = %else71, %then70
  %ifval76 = phi i64 [ %call75, %then70 ], [ 0, %else71 ], !dbg !96
  %i77 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  %add78 = add i64 %i77, 1, !dbg !97
  store i64 %add78, ptr %i, align 8, !dbg !97, !tbaa !6
  br label %while.cond, !dbg !93

post.cont79:                                      ; No predecessors!
  br label %merge49, !dbg !93

then84:                                           ; preds = %merge49
  %i87 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %call88 = call i64 @__vela_get_arg_cstr(i64 %i87), !dbg !98
  store i64 %call88, ptr %file_cstr, align 8, !dbg !98, !tbaa !6
  store i64 %call, ptr %file_path, align 8, !dbg !99, !tbaa !6
  br label %merge86, !dbg !99

else85:                                           ; preds = %merge49
  %call89 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !99
  %call90 = call i64 @__libc_exit(i64 1), !dbg !99
  br label %merge86, !dbg !99

merge86:                                          ; preds = %else85, %then84
  %ifval91 = phi i64 [ %call, %then84 ], [ %call90, %else85 ], !dbg !99
  %i92 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %add93 = add i64 %i92, 1, !dbg !83
  store i64 %add93, ptr %i, align 8, !dbg !83, !tbaa !6
  br label %while.cond, !dbg !83

then97:                                           ; preds = %while.end
  %call100 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !83
  %call101 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !83
  %call102 = call i64 @__libc_exit(i64 1), !dbg !83
  br label %merge99, !dbg !83

else98:                                           ; preds = %while.end
  br label %merge99, !dbg !83

merge99:                                          ; preds = %else98, %then97
  %ifval103 = phi i64 [ %call102, %then97 ], [ 0, %else98 ], !dbg !83
  %file_cstr104 = load i64, ptr %file_cstr, align 8, !dbg !100, !tbaa !6
  %call105 = call i64 @__libc_open(i64 %file_cstr104, i64 0, i64 0), !dbg !100
  %check_fd = alloca i64, align 8, !dbg !100
  store i64 %call105, ptr %check_fd, align 8, !dbg !100
    #dbg_declare(ptr %check_fd, !64, !DIExpression(), !101)
  %lt106 = icmp slt i64 %call105, 0, !dbg !100
  %lt.i64107 = zext i1 %lt106 to i64, !dbg !100
  %cond108 = trunc i64 %lt.i64107 to i1, !dbg !100
  br i1 %cond108, label %then109, label %else110, !dbg !100

then109:                                          ; preds = %merge99
  %call112 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !100
  %file_path113 = load i64, ptr %file_path, align 8, !dbg !100, !tbaa !6
  %call114 = call i64 @eprintln(i64 %file_path113), !dbg !100
  %call115 = call i64 @__libc_exit(i64 1), !dbg !100
  br label %merge111, !dbg !100

else110:                                          ; preds = %merge99
  br label %merge111, !dbg !100

merge111:                                         ; preds = %else110, %then109
  %ifval116 = phi i64 [ %call115, %then109 ], [ 0, %else110 ], !dbg !100
  %call117 = call i64 @__libc_lseek(i64 %call105, i64 0, i64 2), !dbg !102
  %check_size = alloca i64, align 8, !dbg !102
  store i64 %call117, ptr %check_size, align 8, !dbg !102
    #dbg_declare(ptr %check_size, !65, !DIExpression(), !103)
  %lt118 = icmp slt i64 %call117, 0, !dbg !102
  %lt.i64119 = zext i1 %lt118 to i64, !dbg !102
  %cond120 = trunc i64 %lt.i64119 to i1, !dbg !102
  br i1 %cond120, label %then121, label %else122, !dbg !102

then121:                                          ; preds = %merge111
  %call124 = call i64 @__libc_close(i64 %call105), !dbg !102
  %call125 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !102
  %file_path126 = load i64, ptr %file_path, align 8, !dbg !102, !tbaa !6
  %call127 = call i64 @eprintln(i64 %file_path126), !dbg !102
  %call128 = call i64 @__libc_exit(i64 1), !dbg !102
  br label %merge123, !dbg !102

else122:                                          ; preds = %merge111
  br label %merge123, !dbg !102

merge123:                                         ; preds = %else122, %then121
  %ifval129 = phi i64 [ %call128, %then121 ], [ 0, %else122 ], !dbg !102
  %gt = icmp sgt i64 %call117, 0, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond130 = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond130, label %then131, label %else132, !dbg !102

then131:                                          ; preds = %merge123
  %call134 = call i64 @__libc_lseek(i64 %call105, i64 0, i64 0), !dbg !102
  %call135 = call i64 @__vela_page_alloc(i64 1), !dbg !104
  %probe_buf = alloca i64, align 8, !dbg !104
  store i64 %call135, ptr %probe_buf, align 8, !dbg !104
    #dbg_declare(ptr %probe_buf, !66, !DIExpression(), !105)
  %call136 = call i64 @__libc_read(i64 %call105, i64 %call135, i64 1), !dbg !106
  %probe_read = alloca i64, align 8, !dbg !106
  store i64 %call136, ptr %probe_read, align 8, !dbg !106
    #dbg_declare(ptr %probe_read, !67, !DIExpression(), !107)
  %lt137 = icmp slt i64 %call136, 0, !dbg !106
  %lt.i64138 = zext i1 %lt137 to i64, !dbg !106
  %cond139 = trunc i64 %lt.i64138 to i1, !dbg !106
  br i1 %cond139, label %then140, label %else141, !dbg !106

else132:                                          ; preds = %merge123
  br label %merge133, !dbg !106

merge133:                                         ; preds = %else132, %merge142
  %ifval149 = phi i64 [ %ifval148, %merge142 ], [ 0, %else132 ], !dbg !106
  %call150 = call i64 @__libc_close(i64 %call105), !dbg !106
  %file_cstr151 = load i64, ptr %file_cstr, align 8, !dbg !108, !tbaa !6
  %call152 = call i64 @lint_read_file(i64 %file_cstr151), !dbg !108
  %source = alloca i64, align 8, !dbg !108
  store i64 %call152, ptr %source, align 8, !dbg !108
    #dbg_declare(ptr %source, !68, !DIExpression(), !109)
  %file_path153 = load i64, ptr %file_path, align 8, !dbg !110, !tbaa !6
  %profile154 = load i64, ptr %profile, align 8, !dbg !110, !tbaa !6
  %format155 = load i64, ptr %format, align 8, !dbg !110, !tbaa !6
  %call156 = call i64 @lint_run_checks(i64 %call152, i64 %file_path153, i64 %profile154, i64 %format155), !dbg !110
  %diag_count = alloca i64, align 8, !dbg !110
  store i64 %call156, ptr %diag_count, align 8, !dbg !110
    #dbg_declare(ptr %diag_count, !69, !DIExpression(), !111)
  %gt157 = icmp sgt i64 %call156, 0, !dbg !110
  %gt.i64158 = zext i1 %gt157 to i64, !dbg !110
  %cond159 = trunc i64 %gt.i64158 to i1, !dbg !110
  br i1 %cond159, label %then160, label %else161, !dbg !110

then140:                                          ; preds = %then131
  %call143 = call i64 @__libc_close(i64 %call105), !dbg !106
  %call144 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !106
  %file_path145 = load i64, ptr %file_path, align 8, !dbg !106, !tbaa !6
  %call146 = call i64 @eprintln(i64 %file_path145), !dbg !106
  %call147 = call i64 @__libc_exit(i64 1), !dbg !106
  br label %merge142, !dbg !106

else141:                                          ; preds = %then131
  br label %merge142, !dbg !106

merge142:                                         ; preds = %else141, %then140
  %ifval148 = phi i64 [ %call147, %then140 ], [ 0, %else141 ], !dbg !106
  br label %merge133, !dbg !106

then160:                                          ; preds = %merge133
  %call163 = call i64 @__libc_exit(i64 1), !dbg !110
  br label %merge162, !dbg !110

else161:                                          ; preds = %merge133
  br label %merge162, !dbg !110

merge162:                                         ; preds = %else161, %then160
  %ifval164 = phi i64 [ %call163, %then160 ], [ 0, %else161 ], !dbg !110
  ret i64 %ifval164, !dbg !110
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/lint_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "lint_scat", linkageName: "lint_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 27, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "lint_make_arg", linkageName: "lint_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "cstr", scope: !10, file: !1, line: 31, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "slen", scope: !10, file: !1, line: 32, type: !13)
!15 = !DILocation(line: 31, column: 5, scope: !10)
!16 = !DILocation(line: 31, scope: !10)
!17 = !DILocation(line: 32, column: 5, scope: !10)
!18 = !DILocation(line: 32, scope: !10)
!19 = !DILocation(line: 33, column: 5, scope: !10)
!20 = distinct !DISubprogram(name: "lint_read_file", linkageName: "lint_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23, !24, !25, !26}
!22 = !DILocalVariable(name: "fd", scope: !20, file: !1, line: 37, type: !13)
!23 = !DILocalVariable(name: "size", scope: !20, file: !1, line: 39, type: !13)
!24 = !DILocalVariable(name: "buf", scope: !20, file: !1, line: 49, type: !13)
!25 = !DILocalVariable(name: "buf", scope: !20, file: !1, line: 53, type: !13)
!26 = !DILocalVariable(name: "bytes_read", scope: !20, file: !1, line: 58, type: !13)
!27 = !DILocation(line: 37, column: 5, scope: !20)
!28 = !DILocation(line: 37, scope: !20)
!29 = !DILocation(line: 38, column: 17, scope: !20)
!30 = !DILocation(line: 39, column: 5, scope: !20)
!31 = !DILocation(line: 39, scope: !20)
!32 = !DILocation(line: 43, column: 9, scope: !20)
!33 = !DILocation(line: 49, column: 9, scope: !20)
!34 = !DILocation(line: 49, scope: !20)
!35 = !DILocation(line: 51, column: 9, scope: !20)
!36 = !DILocation(line: 53, column: 5, scope: !20)
!37 = !DILocation(line: 53, scope: !20)
!38 = !DILocation(line: 56, column: 9, scope: !20)
!39 = !DILocation(line: 58, column: 5, scope: !20)
!40 = !DILocation(line: 58, scope: !20)
!41 = !DILocation(line: 60, column: 25, scope: !20)
!42 = !DILocation(line: 62, column: 5, scope: !20)
!43 = distinct !DISubprogram(name: "print_lint_help", linkageName: "print_lint_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = distinct !DISubprogram(name: "parse_profile", linkageName: "parse_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 83, column: 28, scope: !44)
!46 = !DILocation(line: 84, column: 27, scope: !44)
!47 = !DILocation(line: 85, column: 27, scope: !44)
!48 = !DILocation(line: 86, column: 28, scope: !44)
!49 = !DILocation(line: 87, column: 5, scope: !44)
!50 = distinct !DISubprogram(name: "parse_format", linkageName: "parse_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 92, column: 25, scope: !50)
!52 = !DILocation(line: 93, column: 25, scope: !50)
!53 = !DILocation(line: 94, column: 5, scope: !50)
!54 = distinct !DISubprogram(name: "run_lint", linkageName: "run_lint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69}
!56 = !DILocalVariable(name: "profile", scope: !54, file: !1, line: 101, type: !13)
!57 = !DILocalVariable(name: "format", scope: !54, file: !1, line: 102, type: !13)
!58 = !DILocalVariable(name: "file_path", scope: !54, file: !1, line: 103, type: !13)
!59 = !DILocalVariable(name: "file_cstr", scope: !54, file: !1, line: 104, type: !13)
!60 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 106, type: !13)
!61 = !DILocalVariable(name: "arg", scope: !54, file: !1, line: 108, type: !13)
!62 = !DILocalVariable(name: "pname", scope: !54, file: !1, line: 124, type: !13)
!63 = !DILocalVariable(name: "fname", scope: !54, file: !1, line: 140, type: !13)
!64 = !DILocalVariable(name: "check_fd", scope: !54, file: !1, line: 167, type: !13)
!65 = !DILocalVariable(name: "check_size", scope: !54, file: !1, line: 174, type: !13)
!66 = !DILocalVariable(name: "probe_buf", scope: !54, file: !1, line: 184, type: !13)
!67 = !DILocalVariable(name: "probe_read", scope: !54, file: !1, line: 185, type: !13)
!68 = !DILocalVariable(name: "source", scope: !54, file: !1, line: 195, type: !13)
!69 = !DILocalVariable(name: "diag_count", scope: !54, file: !1, line: 197, type: !13)
!70 = !DILocation(line: 101, column: 5, scope: !54)
!71 = !DILocation(line: 101, scope: !54)
!72 = !DILocation(line: 102, column: 5, scope: !54)
!73 = !DILocation(line: 102, scope: !54)
!74 = !DILocation(line: 103, column: 5, scope: !54)
!75 = !DILocation(line: 103, scope: !54)
!76 = !DILocation(line: 104, column: 5, scope: !54)
!77 = !DILocation(line: 104, scope: !54)
!78 = !DILocation(line: 106, column: 5, scope: !54)
!79 = !DILocation(line: 106, scope: !54)
!80 = !DILocation(line: 107, column: 5, scope: !54)
!81 = !DILocation(line: 108, column: 9, scope: !54)
!82 = !DILocation(line: 108, scope: !54)
!83 = !DILocation(line: 157, column: 11, scope: !54)
!84 = !DILocation(line: 112, column: 13, scope: !54)
!85 = !DILocation(line: 116, column: 13, scope: !54)
!86 = !DILocation(line: 119, column: 15, scope: !54)
!87 = !DILocation(line: 132, column: 13, scope: !54)
!88 = !DILocation(line: 124, column: 13, scope: !54)
!89 = !DILocation(line: 124, scope: !54)
!90 = !DILocation(line: 125, column: 21, scope: !54)
!91 = !DILocation(line: 131, column: 15, scope: !54)
!92 = !DILocation(line: 135, column: 15, scope: !54)
!93 = !DILocation(line: 148, column: 13, scope: !54)
!94 = !DILocation(line: 140, column: 13, scope: !54)
!95 = !DILocation(line: 140, scope: !54)
!96 = !DILocation(line: 141, column: 20, scope: !54)
!97 = !DILocation(line: 147, column: 15, scope: !54)
!98 = !DILocation(line: 151, column: 23, scope: !54)
!99 = !DILocation(line: 152, column: 23, scope: !54)
!100 = !DILocation(line: 167, column: 5, scope: !54)
!101 = !DILocation(line: 167, scope: !54)
!102 = !DILocation(line: 174, column: 5, scope: !54)
!103 = !DILocation(line: 174, scope: !54)
!104 = !DILocation(line: 184, column: 9, scope: !54)
!105 = !DILocation(line: 184, scope: !54)
!106 = !DILocation(line: 185, column: 9, scope: !54)
!107 = !DILocation(line: 185, scope: !54)
!108 = !DILocation(line: 195, column: 5, scope: !54)
!109 = !DILocation(line: 195, scope: !54)
!110 = !DILocation(line: 197, column: 5, scope: !54)
!111 = !DILocation(line: 197, scope: !54)

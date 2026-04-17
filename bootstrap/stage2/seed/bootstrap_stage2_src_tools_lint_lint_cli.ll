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

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @print(ptr)

declare i32 @__vela_get_argc()

declare ptr @__vela_get_arg_cstr(i32)

declare i32 @__libc_open(ptr, i32, i32)

declare i64 @__libc_read(i32, ptr, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare i64 @__libc_strlen(ptr)

declare void @__libc_exit(i32)

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare i64 @lint_run_checks(ptr, ptr, i64, i64)

define internal ptr @lint_scat(ptr %0, ptr %1) !dbg !2 {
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
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @lint_make_arg(i32 %0) !dbg !6 {
entry:
  %i = alloca i64, align 8, !dbg !5
  %p.nat = sext i32 %0 to i64, !dbg !5
  store i64 %p.nat, ptr %i, align 8, !dbg !5
  %i1 = load i64, ptr %i, align 8, !dbg !11
  %a.i32 = trunc i64 %i1 to i32, !dbg !11
  %call = call ptr @__vela_get_arg_cstr(i32 %a.i32), !dbg !11
  %r.nat = ptrtoint ptr %call to i64, !dbg !11
  %cstr = alloca i64, align 8, !dbg !11
  store i64 %r.nat, ptr %cstr, align 8, !dbg !11
    #dbg_declare(ptr %cstr, !8, !DIExpression(), !12)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !13
  %call2 = call i64 @__libc_strlen(ptr %a.ptr), !dbg !13
  %slen = alloca i64, align 8, !dbg !13
  store i64 %call2, ptr %slen, align 8, !dbg !13
    #dbg_declare(ptr %slen, !10, !DIExpression(), !14)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %call2), !dbg !15
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define internal ptr @lint_read_file(i64 %0) !dbg !16 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %path_cstr, align 8, !dbg !15
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !23
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !23
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !23
  %p.nat = sext i32 %call to i64, !dbg !23
  %fd = alloca i64, align 8, !dbg !23
  store i64 %p.nat, ptr %fd, align 8, !dbg !23
    #dbg_declare(ptr %fd, !18, !DIExpression(), !24)
  %lt = icmp slt i64 %p.nat, 0, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !26
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !26
  %size = alloca i64, align 8, !dbg !26
  store i64 %call2, ptr %size, align 8, !dbg !26
    #dbg_declare(ptr %size, !19, !DIExpression(), !27)
  %lt3 = icmp slt i64 %call2, 0, !dbg !26
  %lt.i644 = zext i1 %lt3 to i64, !dbg !26
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !26
  br i1 %cond5, label %then6, label %else7, !dbg !26

then6:                                            ; preds = %merge
  %a.i329 = trunc i64 %p.nat to i32, !dbg !26
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !26
  %p.nat11 = sext i32 %call10 to i64, !dbg !26
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !28

else7:                                            ; preds = %merge
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %a.i3212 = trunc i64 %p.nat to i32, !dbg !28
  %call13 = call i64 @__libc_lseek(i32 %a.i3212, i64 0, i32 0), !dbg !28
  %eq = icmp eq i64 %call2, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond14, label %then15, label %else16, !dbg !28

then15:                                           ; preds = %merge8
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !28
  %call19 = call i32 @__libc_close(i32 %a.i3218), !dbg !28
  %p.nat20 = sext i32 %call19 to i64, !dbg !28
  %call21 = call ptr @__vela_page_alloc(i64 1), !dbg !29
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !29
  %buf = alloca i64, align 8, !dbg !29
  store i64 %r.nat, ptr %buf, align 8, !dbg !29
    #dbg_declare(ptr %buf, !20, !DIExpression(), !30)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 0), !dbg !31
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !31

merge17:                                          ; preds = %else16
  %add = add i64 %call2, 1, !dbg !32
  %call22 = call ptr @__vela_page_alloc(i64 %add), !dbg !32
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !32
  %buf24 = alloca i64, align 8, !dbg !32
  store i64 %r.nat23, ptr %buf24, align 8, !dbg !32
    #dbg_declare(ptr %buf24, !21, !DIExpression(), !33)
  %eq25 = icmp eq i64 %r.nat23, 0, !dbg !32
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !32
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !32
  br i1 %cond27, label %then28, label %else29, !dbg !32

then28:                                           ; preds = %merge17
  %a.i3231 = trunc i64 %p.nat to i32, !dbg !32
  %call32 = call i32 @__libc_close(i32 %a.i3231), !dbg !32
  %p.nat33 = sext i32 %call32 to i64, !dbg !32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !34

else29:                                           ; preds = %merge17
  br label %merge30, !dbg !34

merge30:                                          ; preds = %else29
  %a.i3234 = trunc i64 %p.nat to i32, !dbg !35
  %a.ptr35 = inttoptr i64 %r.nat23 to ptr, !dbg !35
  %call36 = call i64 @__libc_read(i32 %a.i3234, ptr %a.ptr35, i64 %call2), !dbg !35
  %bytes_read = alloca i64, align 8, !dbg !35
  store i64 %call36, ptr %bytes_read, align 8, !dbg !35
    #dbg_declare(ptr %bytes_read, !22, !DIExpression(), !36)
  %a.i3237 = trunc i64 %p.nat to i32, !dbg !35
  %call38 = call i32 @__libc_close(i32 %a.i3237), !dbg !35
  %p.nat39 = sext i32 %call38 to i64, !dbg !35
  %lt40 = icmp slt i64 %call36, 0, !dbg !37
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !37
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !37
  br i1 %cond42, label %then43, label %else44, !dbg !37

then43:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !38

else44:                                           ; preds = %merge30
  br label %merge45, !dbg !38

merge45:                                          ; preds = %else44
  %add46 = add i64 %r.nat23, %call36, !dbg !38
  %mul = mul i64 0, %add46, !dbg !38
  %strlit47 = call i64 @__vela_string_from_ptr_len(i64 %r.nat23, i64 %call36), !dbg !39
  %ret.ptr48 = inttoptr i64 %strlit47 to ptr, !dbg !39
  ret ptr %ret.ptr48, !dbg !39
}

define internal void @print_lint_help() !dbg !40 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !39
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !39
  ret void, !dbg !39
}

define internal i64 @parse_profile(ptr %0) !dbg !41 {
entry:
  %name = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %name, align 8, !dbg !39
  %name1 = load ptr, ptr %name, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !39
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !39
  %cond = trunc i64 %streq to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 0, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !42
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !42
  %cond5 = trunc i64 %streq4 to i1, !dbg !42
  br i1 %cond5, label %then6, label %else7, !dbg !42

then6:                                            ; preds = %merge
  ret i64 1, !dbg !43

else7:                                            ; preds = %merge
  br label %merge8, !dbg !43

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !43
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !43
  %cond12 = trunc i64 %streq11 to i1, !dbg !43
  br i1 %cond12, label %then13, label %else14, !dbg !43

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !44

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !44

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !44
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !44
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !44
  %cond19 = trunc i64 %streq18 to i1, !dbg !44
  br i1 %cond19, label %then20, label %else21, !dbg !44

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !45

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !45

merge22:                                          ; preds = %else21
  ret i64 -1, !dbg !46
}

declare i64 @str_eq(ptr, ptr)

define internal i64 @parse_format(ptr %0) !dbg !47 {
entry:
  %name = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %name, align 8, !dbg !46
  %name1 = load ptr, ptr %name, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !46
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !46
  %cond = trunc i64 %streq to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !48
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !48
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !48
  %cond5 = trunc i64 %streq4 to i1, !dbg !48
  br i1 %cond5, label %then6, label %else7, !dbg !48

then6:                                            ; preds = %merge
  ret i64 1, !dbg !49

else7:                                            ; preds = %merge
  br label %merge8, !dbg !49

merge8:                                           ; preds = %else7
  ret i64 -1, !dbg !50
}

declare void @lint_list_rules(i64)

define void @run_lint(i32 %0) !dbg !51 {
entry:
  %argc = alloca i64, align 8, !dbg !50
  %p.nat = sext i32 %0 to i64, !dbg !50
  store i64 %p.nat, ptr %argc, align 8, !dbg !50
  %profile = alloca i64, align 8, !dbg !67
  store i64 0, ptr %profile, align 8, !dbg !67
    #dbg_declare(ptr %profile, !53, !DIExpression(), !68)
  %format = alloca i64, align 8, !dbg !69
  store i64 0, ptr %format, align 8, !dbg !69
    #dbg_declare(ptr %format, !54, !DIExpression(), !70)
  %file_path = alloca ptr, align 8, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %file_path, align 8, !dbg !71
    #dbg_declare(ptr %file_path, !55, !DIExpression(), !72)
  %file_cstr = alloca i64, align 8, !dbg !73
  store i64 0, ptr %file_cstr, align 8, !dbg !73
    #dbg_declare(ptr %file_cstr, !56, !DIExpression(), !74)
  %i = alloca i64, align 8, !dbg !75
  store i64 2, ptr %i, align 8, !dbg !75
    #dbg_declare(ptr %i, !57, !DIExpression(), !76)
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %merge81, %merge69, %merge35, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !77
  %argc2 = load i64, ptr %argc, align 8, !dbg !77
  %lt = icmp slt i64 %i1, %argc2, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !78
  %a.i32 = trunc i64 %i3 to i32, !dbg !78
  %call = call ptr @lint_make_arg(i32 %a.i32), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %arg = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %arg, align 8, !dbg !78
    #dbg_declare(ptr %arg, !58, !DIExpression(), !79)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !78
  %or.l = trunc i64 %streq to i1, !dbg !78
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !78

while.end:                                        ; preds = %while.cond
  %file_path89 = load ptr, ptr %file_path, align 8, !dbg !80
  %v.i6490 = ptrtoint ptr %file_path89 to i64, !dbg !80
  %streq91 = call i64 @str_eq(i64 %v.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !80
  %cond92 = trunc i64 %streq91 to i1, !dbg !80
  br i1 %cond92, label %then93, label %else94, !dbg !80

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !78
  br label %or.merge, !dbg !78

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !78
  %cond5 = trunc i64 %or to i1, !dbg !78
  br i1 %cond5, label %then, label %else, !dbg !78

then:                                             ; preds = %or.merge
  call void @print_lint_help(), !dbg !78
  ret void, !dbg !81

else:                                             ; preds = %or.merge
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %streq6 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !81
  %cond7 = trunc i64 %streq6 to i1, !dbg !81
  br i1 %cond7, label %then8, label %else9, !dbg !81

then8:                                            ; preds = %merge
  %profile11 = load i64, ptr %profile, align 8, !dbg !81
  call void @lint_list_rules(i64 %profile11), !dbg !81
  ret void, !dbg !82

else9:                                            ; preds = %merge
  br label %merge10, !dbg !82

merge10:                                          ; preds = %else9
  %streq12 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !82
  %cond13 = trunc i64 %streq12 to i1, !dbg !82
  br i1 %cond13, label %then14, label %else15, !dbg !82

then14:                                           ; preds = %merge10
  %i17 = load i64, ptr %i, align 8, !dbg !83
  %add = add i64 %i17, 1, !dbg !83
  store i64 %add, ptr %i, align 8, !dbg !83
  %i18 = load i64, ptr %i, align 8, !dbg !83
  %argc19 = load i64, ptr %argc, align 8, !dbg !83
  %ge = icmp sge i64 %i18, %argc19, !dbg !83
  %ge.i64 = zext i1 %ge to i64, !dbg !83
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !83
  br i1 %cond20, label %then21, label %else22, !dbg !83

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !84

merge16:                                          ; preds = %else15, %post.cont
  %ifval40 = phi i64 [ 0, %post.cont ], [ 0, %else15 ], !dbg !84
  %streq41 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !84
  %cond42 = trunc i64 %streq41 to i1, !dbg !84
  br i1 %cond42, label %then43, label %else44, !dbg !84

then21:                                           ; preds = %then14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !83
  call void @__libc_exit(i32 1), !dbg !83
  br label %merge23, !dbg !83

else22:                                           ; preds = %then14
  br label %merge23, !dbg !83

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 0, %then21 ], [ 0, %else22 ], !dbg !83
  %i24 = load i64, ptr %i, align 8, !dbg !85
  %a.i3225 = trunc i64 %i24 to i32, !dbg !85
  %call26 = call ptr @lint_make_arg(i32 %a.i3225), !dbg !85
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !85
  %pname = alloca i64, align 8, !dbg !85
  store i64 %r.nat27, ptr %pname, align 8, !dbg !85
    #dbg_declare(ptr %pname, !59, !DIExpression(), !86)
  %a.ptr = inttoptr i64 %r.nat27 to ptr, !dbg !87
  %call28 = call i64 @parse_profile(ptr %a.ptr), !dbg !87
  store i64 %call28, ptr %profile, align 8, !dbg !87
  %profile29 = load i64, ptr %profile, align 8, !dbg !87
  %lt30 = icmp slt i64 %profile29, 0, !dbg !87
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !87
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !87
  br i1 %cond32, label %then33, label %else34, !dbg !87

then33:                                           ; preds = %merge23
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !87
  %a.ptr36 = inttoptr i64 %r.nat27 to ptr, !dbg !87
  call void @eprintln(ptr %a.ptr36), !dbg !87
  call void @__libc_exit(i32 1), !dbg !87
  br label %merge35, !dbg !87

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !87

merge35:                                          ; preds = %else34, %then33
  %ifval37 = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !87
  %i38 = load i64, ptr %i, align 8, !dbg !88
  %add39 = add i64 %i38, 1, !dbg !88
  store i64 %add39, ptr %i, align 8, !dbg !88
  br label %while.cond, !dbg !84

post.cont:                                        ; No predecessors!
  br label %merge16, !dbg !84

then43:                                           ; preds = %merge16
  %i46 = load i64, ptr %i, align 8, !dbg !89
  %add47 = add i64 %i46, 1, !dbg !89
  store i64 %add47, ptr %i, align 8, !dbg !89
  %i48 = load i64, ptr %i, align 8, !dbg !89
  %argc49 = load i64, ptr %argc, align 8, !dbg !89
  %ge50 = icmp sge i64 %i48, %argc49, !dbg !89
  %ge.i6451 = zext i1 %ge50 to i64, !dbg !89
  %cond52 = trunc i64 %ge.i6451 to i1, !dbg !89
  br i1 %cond52, label %then53, label %else54, !dbg !89

else44:                                           ; preds = %merge16
  br label %merge45, !dbg !90

merge45:                                          ; preds = %else44, %post.cont74
  %ifval75 = phi i64 [ 0, %post.cont74 ], [ 0, %else44 ], !dbg !90
  %file_path76 = load ptr, ptr %file_path, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %file_path76 to i64, !dbg !90
  %streq77 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !90
  %cond78 = trunc i64 %streq77 to i1, !dbg !90
  br i1 %cond78, label %then79, label %else80, !dbg !90

then53:                                           ; preds = %then43
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !89
  call void @__libc_exit(i32 1), !dbg !89
  br label %merge55, !dbg !89

else54:                                           ; preds = %then43
  br label %merge55, !dbg !89

merge55:                                          ; preds = %else54, %then53
  %ifval56 = phi i64 [ 0, %then53 ], [ 0, %else54 ], !dbg !89
  %i57 = load i64, ptr %i, align 8, !dbg !91
  %a.i3258 = trunc i64 %i57 to i32, !dbg !91
  %call59 = call ptr @lint_make_arg(i32 %a.i3258), !dbg !91
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !91
  %fname = alloca i64, align 8, !dbg !91
  store i64 %r.nat60, ptr %fname, align 8, !dbg !91
    #dbg_declare(ptr %fname, !60, !DIExpression(), !92)
  %a.ptr61 = inttoptr i64 %r.nat60 to ptr, !dbg !93
  %call62 = call i64 @parse_format(ptr %a.ptr61), !dbg !93
  store i64 %call62, ptr %format, align 8, !dbg !93
  %format63 = load i64, ptr %format, align 8, !dbg !93
  %lt64 = icmp slt i64 %format63, 0, !dbg !93
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !93
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !93
  br i1 %cond66, label %then67, label %else68, !dbg !93

then67:                                           ; preds = %merge55
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %a.ptr70 = inttoptr i64 %r.nat60 to ptr, !dbg !93
  call void @eprintln(ptr %a.ptr70), !dbg !93
  call void @__libc_exit(i32 1), !dbg !93
  br label %merge69, !dbg !93

else68:                                           ; preds = %merge55
  br label %merge69, !dbg !93

merge69:                                          ; preds = %else68, %then67
  %ifval71 = phi i64 [ 0, %then67 ], [ 0, %else68 ], !dbg !93
  %i72 = load i64, ptr %i, align 8, !dbg !94
  %add73 = add i64 %i72, 1, !dbg !94
  store i64 %add73, ptr %i, align 8, !dbg !94
  br label %while.cond, !dbg !90

post.cont74:                                      ; No predecessors!
  br label %merge45, !dbg !90

then79:                                           ; preds = %merge45
  %i82 = load i64, ptr %i, align 8, !dbg !95
  %a.i3283 = trunc i64 %i82 to i32, !dbg !95
  %call84 = call ptr @__vela_get_arg_cstr(i32 %a.i3283), !dbg !95
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !95
  store i64 %r.nat85, ptr %file_cstr, align 8, !dbg !95
  store i64 %r.nat, ptr %file_path, align 8, !dbg !96
  br label %merge81, !dbg !96

else80:                                           ; preds = %merge45
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !96
  call void @__libc_exit(i32 1), !dbg !96
  br label %merge81, !dbg !96

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %r.nat, %then79 ], [ 0, %else80 ], !dbg !96
  %i87 = load i64, ptr %i, align 8, !dbg !80
  %add88 = add i64 %i87, 1, !dbg !80
  store i64 %add88, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80

then93:                                           ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !80
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !80
  call void @__libc_exit(i32 1), !dbg !80
  br label %merge95, !dbg !80

else94:                                           ; preds = %while.end
  br label %merge95, !dbg !80

merge95:                                          ; preds = %else94, %then93
  %ifval96 = phi i64 [ 0, %then93 ], [ 0, %else94 ], !dbg !80
  %file_cstr97 = load i64, ptr %file_cstr, align 8, !dbg !97
  %a.ptr98 = inttoptr i64 %file_cstr97 to ptr, !dbg !97
  %call99 = call i32 @__libc_open(ptr %a.ptr98, i32 0, i32 0), !dbg !97
  %p.nat100 = sext i32 %call99 to i64, !dbg !97
  %check_fd = alloca i64, align 8, !dbg !97
  store i64 %p.nat100, ptr %check_fd, align 8, !dbg !97
    #dbg_declare(ptr %check_fd, !61, !DIExpression(), !98)
  %lt101 = icmp slt i64 %p.nat100, 0, !dbg !97
  %lt.i64102 = zext i1 %lt101 to i64, !dbg !97
  %cond103 = trunc i64 %lt.i64102 to i1, !dbg !97
  br i1 %cond103, label %then104, label %else105, !dbg !97

then104:                                          ; preds = %merge95
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !97
  %file_path107 = load ptr, ptr %file_path, align 8, !dbg !97
  %v.i64108 = ptrtoint ptr %file_path107 to i64, !dbg !97
  %a.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !97
  call void @eprintln(ptr %a.ptr109), !dbg !97
  call void @__libc_exit(i32 1), !dbg !97
  br label %merge106, !dbg !97

else105:                                          ; preds = %merge95
  br label %merge106, !dbg !97

merge106:                                         ; preds = %else105, %then104
  %ifval110 = phi i64 [ 0, %then104 ], [ 0, %else105 ], !dbg !97
  %a.i32111 = trunc i64 %p.nat100 to i32, !dbg !99
  %call112 = call i64 @__libc_lseek(i32 %a.i32111, i64 0, i32 2), !dbg !99
  %check_size = alloca i64, align 8, !dbg !99
  store i64 %call112, ptr %check_size, align 8, !dbg !99
    #dbg_declare(ptr %check_size, !62, !DIExpression(), !100)
  %lt113 = icmp slt i64 %call112, 0, !dbg !99
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !99
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !99
  br i1 %cond115, label %then116, label %else117, !dbg !99

then116:                                          ; preds = %merge106
  %a.i32119 = trunc i64 %p.nat100 to i32, !dbg !99
  %call120 = call i32 @__libc_close(i32 %a.i32119), !dbg !99
  %p.nat121 = sext i32 %call120 to i64, !dbg !99
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %file_path122 = load ptr, ptr %file_path, align 8, !dbg !99
  %v.i64123 = ptrtoint ptr %file_path122 to i64, !dbg !99
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !99
  call void @eprintln(ptr %a.ptr124), !dbg !99
  call void @__libc_exit(i32 1), !dbg !99
  br label %merge118, !dbg !99

else117:                                          ; preds = %merge106
  br label %merge118, !dbg !99

merge118:                                         ; preds = %else117, %then116
  %ifval125 = phi i64 [ 0, %then116 ], [ 0, %else117 ], !dbg !99
  %gt = icmp sgt i64 %call112, 0, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond126 = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond126, label %then127, label %else128, !dbg !99

then127:                                          ; preds = %merge118
  %a.i32130 = trunc i64 %p.nat100 to i32, !dbg !99
  %call131 = call i64 @__libc_lseek(i32 %a.i32130, i64 0, i32 0), !dbg !99
  %call132 = call ptr @__vela_page_alloc(i64 1), !dbg !101
  %r.nat133 = ptrtoint ptr %call132 to i64, !dbg !101
  %probe_buf = alloca i64, align 8, !dbg !101
  store i64 %r.nat133, ptr %probe_buf, align 8, !dbg !101
    #dbg_declare(ptr %probe_buf, !63, !DIExpression(), !102)
  %a.i32134 = trunc i64 %p.nat100 to i32, !dbg !103
  %a.ptr135 = inttoptr i64 %r.nat133 to ptr, !dbg !103
  %call136 = call i64 @__libc_read(i32 %a.i32134, ptr %a.ptr135, i64 1), !dbg !103
  %probe_read = alloca i64, align 8, !dbg !103
  store i64 %call136, ptr %probe_read, align 8, !dbg !103
    #dbg_declare(ptr %probe_read, !64, !DIExpression(), !104)
  %lt137 = icmp slt i64 %call136, 0, !dbg !103
  %lt.i64138 = zext i1 %lt137 to i64, !dbg !103
  %cond139 = trunc i64 %lt.i64138 to i1, !dbg !103
  br i1 %cond139, label %then140, label %else141, !dbg !103

else128:                                          ; preds = %merge118
  br label %merge129, !dbg !103

merge129:                                         ; preds = %else128, %merge142
  %ifval150 = phi i64 [ %ifval149, %merge142 ], [ 0, %else128 ], !dbg !103
  %a.i32151 = trunc i64 %p.nat100 to i32, !dbg !103
  %call152 = call i32 @__libc_close(i32 %a.i32151), !dbg !103
  %p.nat153 = sext i32 %call152 to i64, !dbg !103
  %file_cstr154 = load i64, ptr %file_cstr, align 8, !dbg !105
  %call155 = call ptr @lint_read_file(i64 %file_cstr154), !dbg !105
  %r.nat156 = ptrtoint ptr %call155 to i64, !dbg !105
  %source = alloca i64, align 8, !dbg !105
  store i64 %r.nat156, ptr %source, align 8, !dbg !105
    #dbg_declare(ptr %source, !65, !DIExpression(), !106)
  %file_path157 = load ptr, ptr %file_path, align 8, !dbg !107
  %v.i64158 = ptrtoint ptr %file_path157 to i64, !dbg !107
  %profile159 = load i64, ptr %profile, align 8, !dbg !107
  %format160 = load i64, ptr %format, align 8, !dbg !107
  %a.ptr161 = inttoptr i64 %r.nat156 to ptr, !dbg !107
  %a.ptr162 = inttoptr i64 %v.i64158 to ptr, !dbg !107
  %call163 = call i64 @lint_run_checks(ptr %a.ptr161, ptr %a.ptr162, i64 %profile159, i64 %format160), !dbg !107
  %diag_count = alloca i64, align 8, !dbg !107
  store i64 %call163, ptr %diag_count, align 8, !dbg !107
    #dbg_declare(ptr %diag_count, !66, !DIExpression(), !108)
  %gt164 = icmp sgt i64 %call163, 0, !dbg !107
  %gt.i64165 = zext i1 %gt164 to i64, !dbg !107
  %cond166 = trunc i64 %gt.i64165 to i1, !dbg !107
  br i1 %cond166, label %then167, label %else168, !dbg !107

then140:                                          ; preds = %then127
  %a.i32143 = trunc i64 %p.nat100 to i32, !dbg !103
  %call144 = call i32 @__libc_close(i32 %a.i32143), !dbg !103
  %p.nat145 = sext i32 %call144 to i64, !dbg !103
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !103
  %file_path146 = load ptr, ptr %file_path, align 8, !dbg !103
  %v.i64147 = ptrtoint ptr %file_path146 to i64, !dbg !103
  %a.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !103
  call void @eprintln(ptr %a.ptr148), !dbg !103
  call void @__libc_exit(i32 1), !dbg !103
  br label %merge142, !dbg !103

else141:                                          ; preds = %then127
  br label %merge142, !dbg !103

merge142:                                         ; preds = %else141, %then140
  %ifval149 = phi i64 [ 0, %then140 ], [ 0, %else141 ], !dbg !103
  br label %merge129, !dbg !103

then167:                                          ; preds = %merge129
  call void @__libc_exit(i32 1), !dbg !107
  br label %merge169, !dbg !107

else168:                                          ; preds = %merge129
  br label %merge169, !dbg !107

merge169:                                         ; preds = %else168, %then167
  %ifval170 = phi i64 [ 0, %then167 ], [ 0, %else168 ], !dbg !107
  ret void, !dbg !107
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/lint_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "lint_scat", linkageName: "lint_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "lint_make_arg", linkageName: "lint_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "cstr", scope: !6, file: !1, line: 30, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 31, type: !9)
!11 = !DILocation(line: 30, column: 5, scope: !6)
!12 = !DILocation(line: 30, scope: !6)
!13 = !DILocation(line: 31, column: 5, scope: !6)
!14 = !DILocation(line: 31, scope: !6)
!15 = !DILocation(line: 32, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "lint_read_file", linkageName: "lint_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19, !20, !21, !22}
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 36, type: !9)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 38, type: !9)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 48, type: !9)
!21 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 52, type: !9)
!22 = !DILocalVariable(name: "bytes_read", scope: !16, file: !1, line: 57, type: !9)
!23 = !DILocation(line: 36, column: 5, scope: !16)
!24 = !DILocation(line: 36, scope: !16)
!25 = !DILocation(line: 37, column: 17, scope: !16)
!26 = !DILocation(line: 38, column: 5, scope: !16)
!27 = !DILocation(line: 38, scope: !16)
!28 = !DILocation(line: 42, column: 9, scope: !16)
!29 = !DILocation(line: 48, column: 9, scope: !16)
!30 = !DILocation(line: 48, scope: !16)
!31 = !DILocation(line: 50, column: 9, scope: !16)
!32 = !DILocation(line: 52, column: 5, scope: !16)
!33 = !DILocation(line: 52, scope: !16)
!34 = !DILocation(line: 55, column: 9, scope: !16)
!35 = !DILocation(line: 57, column: 5, scope: !16)
!36 = !DILocation(line: 57, scope: !16)
!37 = !DILocation(line: 60, column: 25, scope: !16)
!38 = !DILocation(line: 59, column: 25, scope: !16)
!39 = !DILocation(line: 61, column: 5, scope: !16)
!40 = distinct !DISubprogram(name: "print_lint_help", linkageName: "print_lint_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = distinct !DISubprogram(name: "parse_profile", linkageName: "parse_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 82, column: 28, scope: !41)
!43 = !DILocation(line: 83, column: 27, scope: !41)
!44 = !DILocation(line: 84, column: 27, scope: !41)
!45 = !DILocation(line: 85, column: 28, scope: !41)
!46 = !DILocation(line: 86, column: 5, scope: !41)
!47 = distinct !DISubprogram(name: "parse_format", linkageName: "parse_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 91, column: 25, scope: !47)
!49 = !DILocation(line: 92, column: 25, scope: !47)
!50 = !DILocation(line: 93, column: 5, scope: !47)
!51 = distinct !DISubprogram(name: "run_lint", linkageName: "run_lint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66}
!53 = !DILocalVariable(name: "profile", scope: !51, file: !1, line: 100, type: !9)
!54 = !DILocalVariable(name: "format", scope: !51, file: !1, line: 101, type: !9)
!55 = !DILocalVariable(name: "file_path", scope: !51, file: !1, line: 102, type: !9)
!56 = !DILocalVariable(name: "file_cstr", scope: !51, file: !1, line: 103, type: !9)
!57 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 105, type: !9)
!58 = !DILocalVariable(name: "arg", scope: !51, file: !1, line: 107, type: !9)
!59 = !DILocalVariable(name: "pname", scope: !51, file: !1, line: 123, type: !9)
!60 = !DILocalVariable(name: "fname", scope: !51, file: !1, line: 139, type: !9)
!61 = !DILocalVariable(name: "check_fd", scope: !51, file: !1, line: 166, type: !9)
!62 = !DILocalVariable(name: "check_size", scope: !51, file: !1, line: 173, type: !9)
!63 = !DILocalVariable(name: "probe_buf", scope: !51, file: !1, line: 183, type: !9)
!64 = !DILocalVariable(name: "probe_read", scope: !51, file: !1, line: 184, type: !9)
!65 = !DILocalVariable(name: "source", scope: !51, file: !1, line: 194, type: !9)
!66 = !DILocalVariable(name: "diag_count", scope: !51, file: !1, line: 196, type: !9)
!67 = !DILocation(line: 100, column: 5, scope: !51)
!68 = !DILocation(line: 100, scope: !51)
!69 = !DILocation(line: 101, column: 5, scope: !51)
!70 = !DILocation(line: 101, scope: !51)
!71 = !DILocation(line: 102, column: 5, scope: !51)
!72 = !DILocation(line: 102, scope: !51)
!73 = !DILocation(line: 103, column: 5, scope: !51)
!74 = !DILocation(line: 103, scope: !51)
!75 = !DILocation(line: 105, column: 5, scope: !51)
!76 = !DILocation(line: 105, scope: !51)
!77 = !DILocation(line: 106, column: 5, scope: !51)
!78 = !DILocation(line: 107, column: 9, scope: !51)
!79 = !DILocation(line: 107, scope: !51)
!80 = !DILocation(line: 156, column: 11, scope: !51)
!81 = !DILocation(line: 111, column: 13, scope: !51)
!82 = !DILocation(line: 115, column: 13, scope: !51)
!83 = !DILocation(line: 118, column: 15, scope: !51)
!84 = !DILocation(line: 131, column: 13, scope: !51)
!85 = !DILocation(line: 123, column: 13, scope: !51)
!86 = !DILocation(line: 123, scope: !51)
!87 = !DILocation(line: 124, column: 21, scope: !51)
!88 = !DILocation(line: 130, column: 15, scope: !51)
!89 = !DILocation(line: 134, column: 15, scope: !51)
!90 = !DILocation(line: 147, column: 13, scope: !51)
!91 = !DILocation(line: 139, column: 13, scope: !51)
!92 = !DILocation(line: 139, scope: !51)
!93 = !DILocation(line: 140, column: 20, scope: !51)
!94 = !DILocation(line: 146, column: 15, scope: !51)
!95 = !DILocation(line: 150, column: 23, scope: !51)
!96 = !DILocation(line: 151, column: 23, scope: !51)
!97 = !DILocation(line: 166, column: 5, scope: !51)
!98 = !DILocation(line: 166, scope: !51)
!99 = !DILocation(line: 173, column: 5, scope: !51)
!100 = !DILocation(line: 173, scope: !51)
!101 = !DILocation(line: 183, column: 9, scope: !51)
!102 = !DILocation(line: 183, scope: !51)
!103 = !DILocation(line: 184, column: 9, scope: !51)
!104 = !DILocation(line: 184, scope: !51)
!105 = !DILocation(line: 194, column: 5, scope: !51)
!106 = !DILocation(line: 194, scope: !51)
!107 = !DILocation(line: 196, column: 5, scope: !51)
!108 = !DILocation(line: 196, scope: !51)

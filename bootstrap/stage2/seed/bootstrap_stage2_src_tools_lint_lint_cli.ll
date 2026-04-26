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

declare void @__vela_store_byte(ptr, i64, i64)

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
  %a.ptr22 = inttoptr i64 %r.nat to ptr, !dbg !29
  call void @__vela_store_byte(ptr %a.ptr22, i64 0, i64 0), !dbg !29
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 0), !dbg !31
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !31

merge17:                                          ; preds = %else16
  %add = add i64 %call2, 1, !dbg !32
  %call23 = call ptr @__vela_page_alloc(i64 %add), !dbg !32
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !32
  %buf25 = alloca i64, align 8, !dbg !32
  store i64 %r.nat24, ptr %buf25, align 8, !dbg !32
    #dbg_declare(ptr %buf25, !21, !DIExpression(), !33)
  %eq26 = icmp eq i64 %r.nat24, 0, !dbg !32
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !32
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !32
  br i1 %cond28, label %then29, label %else30, !dbg !32

then29:                                           ; preds = %merge17
  %a.i3232 = trunc i64 %p.nat to i32, !dbg !32
  %call33 = call i32 @__libc_close(i32 %a.i3232), !dbg !32
  %p.nat34 = sext i32 %call33 to i64, !dbg !32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !34

else30:                                           ; preds = %merge17
  br label %merge31, !dbg !34

merge31:                                          ; preds = %else30
  %a.i3235 = trunc i64 %p.nat to i32, !dbg !35
  %a.ptr36 = inttoptr i64 %r.nat24 to ptr, !dbg !35
  %call37 = call i64 @__libc_read(i32 %a.i3235, ptr %a.ptr36, i64 %call2), !dbg !35
  %bytes_read = alloca i64, align 8, !dbg !35
  store i64 %call37, ptr %bytes_read, align 8, !dbg !35
    #dbg_declare(ptr %bytes_read, !22, !DIExpression(), !36)
  %a.i3238 = trunc i64 %p.nat to i32, !dbg !35
  %call39 = call i32 @__libc_close(i32 %a.i3238), !dbg !35
  %p.nat40 = sext i32 %call39 to i64, !dbg !35
  %lt41 = icmp slt i64 %call37, 0, !dbg !35
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !35
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !35
  br i1 %cond43, label %then44, label %else45, !dbg !35

then44:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !37

else45:                                           ; preds = %merge31
  br label %merge46, !dbg !37

merge46:                                          ; preds = %else45
  %a.ptr47 = inttoptr i64 %r.nat24 to ptr, !dbg !37
  call void @__vela_store_byte(ptr %a.ptr47, i64 %call37, i64 0), !dbg !37
  %strlit48 = call i64 @__vela_string_from_ptr_len(i64 %r.nat24, i64 %call37), !dbg !38
  %ret.ptr49 = inttoptr i64 %strlit48 to ptr, !dbg !38
  ret ptr %ret.ptr49, !dbg !38
}

define internal void @print_lint_help() !dbg !39 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !38
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !38
  ret void, !dbg !38
}

define internal i64 @parse_profile(ptr %0) !dbg !40 {
entry:
  %name = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %name, align 8, !dbg !38
  %name1 = load ptr, ptr %name, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !38
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !38
  %cond = trunc i64 %streq to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !41
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !41
  %cond5 = trunc i64 %streq4 to i1, !dbg !41
  br i1 %cond5, label %then6, label %else7, !dbg !41

then6:                                            ; preds = %merge
  ret i64 1, !dbg !42

else7:                                            ; preds = %merge
  br label %merge8, !dbg !42

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !42
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !42
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !42
  %cond12 = trunc i64 %streq11 to i1, !dbg !42
  br i1 %cond12, label %then13, label %else14, !dbg !42

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !43

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !43

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !43
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !43
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !43
  %cond19 = trunc i64 %streq18 to i1, !dbg !43
  br i1 %cond19, label %then20, label %else21, !dbg !43

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !44

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !44

merge22:                                          ; preds = %else21
  ret i64 -1, !dbg !45
}

declare i64 @str_eq(ptr, ptr)

define internal i64 @parse_format(ptr %0) !dbg !46 {
entry:
  %name = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %name, align 8, !dbg !45
  %name1 = load ptr, ptr %name, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !45
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 0, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !47
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !47
  %cond5 = trunc i64 %streq4 to i1, !dbg !47
  br i1 %cond5, label %then6, label %else7, !dbg !47

then6:                                            ; preds = %merge
  ret i64 1, !dbg !48

else7:                                            ; preds = %merge
  br label %merge8, !dbg !48

merge8:                                           ; preds = %else7
  ret i64 -1, !dbg !49
}

declare void @lint_list_rules(i64)

define void @run_lint(i32 %0) !dbg !50 {
entry:
  %argc = alloca i64, align 8, !dbg !49
  %p.nat = sext i32 %0 to i64, !dbg !49
  store i64 %p.nat, ptr %argc, align 8, !dbg !49
  %profile = alloca i64, align 8, !dbg !66
  store i64 0, ptr %profile, align 8, !dbg !66
    #dbg_declare(ptr %profile, !52, !DIExpression(), !67)
  %format = alloca i64, align 8, !dbg !68
  store i64 0, ptr %format, align 8, !dbg !68
    #dbg_declare(ptr %format, !53, !DIExpression(), !69)
  %file_path = alloca ptr, align 8, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %file_path, align 8, !dbg !70
    #dbg_declare(ptr %file_path, !54, !DIExpression(), !71)
  %file_cstr = alloca i64, align 8, !dbg !72
  store i64 0, ptr %file_cstr, align 8, !dbg !72
    #dbg_declare(ptr %file_cstr, !55, !DIExpression(), !73)
  %i = alloca i64, align 8, !dbg !74
  store i64 2, ptr %i, align 8, !dbg !74
    #dbg_declare(ptr %i, !56, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %merge81, %merge69, %merge35, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !76
  %argc2 = load i64, ptr %argc, align 8, !dbg !76
  %lt = icmp slt i64 %i1, %argc2, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !77
  %a.i32 = trunc i64 %i3 to i32, !dbg !77
  %call = call ptr @lint_make_arg(i32 %a.i32), !dbg !77
  %r.nat = ptrtoint ptr %call to i64, !dbg !77
  %arg = alloca i64, align 8, !dbg !77
  store i64 %r.nat, ptr %arg, align 8, !dbg !77
    #dbg_declare(ptr %arg, !57, !DIExpression(), !78)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !77
  %or.l = trunc i64 %streq to i1, !dbg !77
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !77

while.end:                                        ; preds = %while.cond
  %file_path89 = load ptr, ptr %file_path, align 8, !dbg !79
  %v.i6490 = ptrtoint ptr %file_path89 to i64, !dbg !79
  %streq91 = call i64 @str_eq(i64 %v.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !79
  %cond92 = trunc i64 %streq91 to i1, !dbg !79
  br i1 %cond92, label %then93, label %else94, !dbg !79

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !77
  br label %or.merge, !dbg !77

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !77
  %cond5 = trunc i64 %or to i1, !dbg !77
  br i1 %cond5, label %then, label %else, !dbg !77

then:                                             ; preds = %or.merge
  call void @print_lint_help(), !dbg !77
  ret void, !dbg !80

else:                                             ; preds = %or.merge
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %streq6 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !80
  %cond7 = trunc i64 %streq6 to i1, !dbg !80
  br i1 %cond7, label %then8, label %else9, !dbg !80

then8:                                            ; preds = %merge
  %profile11 = load i64, ptr %profile, align 8, !dbg !80
  call void @lint_list_rules(i64 %profile11), !dbg !80
  ret void, !dbg !81

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9
  %streq12 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !81
  %cond13 = trunc i64 %streq12 to i1, !dbg !81
  br i1 %cond13, label %then14, label %else15, !dbg !81

then14:                                           ; preds = %merge10
  %i17 = load i64, ptr %i, align 8, !dbg !82
  %add = add i64 %i17, 1, !dbg !82
  store i64 %add, ptr %i, align 8, !dbg !82
  %i18 = load i64, ptr %i, align 8, !dbg !82
  %argc19 = load i64, ptr %argc, align 8, !dbg !82
  %ge = icmp sge i64 %i18, %argc19, !dbg !82
  %ge.i64 = zext i1 %ge to i64, !dbg !82
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !82
  br i1 %cond20, label %then21, label %else22, !dbg !82

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !83

merge16:                                          ; preds = %else15, %post.cont
  %ifval40 = phi i64 [ 0, %post.cont ], [ 0, %else15 ], !dbg !83
  %streq41 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !83
  %cond42 = trunc i64 %streq41 to i1, !dbg !83
  br i1 %cond42, label %then43, label %else44, !dbg !83

then21:                                           ; preds = %then14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !82
  call void @__libc_exit(i32 1), !dbg !82
  br label %merge23, !dbg !82

else22:                                           ; preds = %then14
  br label %merge23, !dbg !82

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 0, %then21 ], [ 0, %else22 ], !dbg !82
  %i24 = load i64, ptr %i, align 8, !dbg !84
  %a.i3225 = trunc i64 %i24 to i32, !dbg !84
  %call26 = call ptr @lint_make_arg(i32 %a.i3225), !dbg !84
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !84
  %pname = alloca i64, align 8, !dbg !84
  store i64 %r.nat27, ptr %pname, align 8, !dbg !84
    #dbg_declare(ptr %pname, !58, !DIExpression(), !85)
  %a.ptr = inttoptr i64 %r.nat27 to ptr, !dbg !86
  %call28 = call i64 @parse_profile(ptr %a.ptr), !dbg !86
  store i64 %call28, ptr %profile, align 8, !dbg !86
  %profile29 = load i64, ptr %profile, align 8, !dbg !86
  %lt30 = icmp slt i64 %profile29, 0, !dbg !86
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !86
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !86
  br i1 %cond32, label %then33, label %else34, !dbg !86

then33:                                           ; preds = %merge23
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %a.ptr36 = inttoptr i64 %r.nat27 to ptr, !dbg !86
  call void @eprintln(ptr %a.ptr36), !dbg !86
  call void @__libc_exit(i32 1), !dbg !86
  br label %merge35, !dbg !86

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !86

merge35:                                          ; preds = %else34, %then33
  %ifval37 = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !86
  %i38 = load i64, ptr %i, align 8, !dbg !87
  %add39 = add i64 %i38, 1, !dbg !87
  store i64 %add39, ptr %i, align 8, !dbg !87
  br label %while.cond, !dbg !83

post.cont:                                        ; No predecessors!
  br label %merge16, !dbg !83

then43:                                           ; preds = %merge16
  %i46 = load i64, ptr %i, align 8, !dbg !88
  %add47 = add i64 %i46, 1, !dbg !88
  store i64 %add47, ptr %i, align 8, !dbg !88
  %i48 = load i64, ptr %i, align 8, !dbg !88
  %argc49 = load i64, ptr %argc, align 8, !dbg !88
  %ge50 = icmp sge i64 %i48, %argc49, !dbg !88
  %ge.i6451 = zext i1 %ge50 to i64, !dbg !88
  %cond52 = trunc i64 %ge.i6451 to i1, !dbg !88
  br i1 %cond52, label %then53, label %else54, !dbg !88

else44:                                           ; preds = %merge16
  br label %merge45, !dbg !89

merge45:                                          ; preds = %else44, %post.cont74
  %ifval75 = phi i64 [ 0, %post.cont74 ], [ 0, %else44 ], !dbg !89
  %file_path76 = load ptr, ptr %file_path, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %file_path76 to i64, !dbg !89
  %streq77 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !89
  %cond78 = trunc i64 %streq77 to i1, !dbg !89
  br i1 %cond78, label %then79, label %else80, !dbg !89

then53:                                           ; preds = %then43
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !88
  call void @__libc_exit(i32 1), !dbg !88
  br label %merge55, !dbg !88

else54:                                           ; preds = %then43
  br label %merge55, !dbg !88

merge55:                                          ; preds = %else54, %then53
  %ifval56 = phi i64 [ 0, %then53 ], [ 0, %else54 ], !dbg !88
  %i57 = load i64, ptr %i, align 8, !dbg !90
  %a.i3258 = trunc i64 %i57 to i32, !dbg !90
  %call59 = call ptr @lint_make_arg(i32 %a.i3258), !dbg !90
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !90
  %fname = alloca i64, align 8, !dbg !90
  store i64 %r.nat60, ptr %fname, align 8, !dbg !90
    #dbg_declare(ptr %fname, !59, !DIExpression(), !91)
  %a.ptr61 = inttoptr i64 %r.nat60 to ptr, !dbg !92
  %call62 = call i64 @parse_format(ptr %a.ptr61), !dbg !92
  store i64 %call62, ptr %format, align 8, !dbg !92
  %format63 = load i64, ptr %format, align 8, !dbg !92
  %lt64 = icmp slt i64 %format63, 0, !dbg !92
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !92
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !92
  br i1 %cond66, label %then67, label %else68, !dbg !92

then67:                                           ; preds = %merge55
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %a.ptr70 = inttoptr i64 %r.nat60 to ptr, !dbg !92
  call void @eprintln(ptr %a.ptr70), !dbg !92
  call void @__libc_exit(i32 1), !dbg !92
  br label %merge69, !dbg !92

else68:                                           ; preds = %merge55
  br label %merge69, !dbg !92

merge69:                                          ; preds = %else68, %then67
  %ifval71 = phi i64 [ 0, %then67 ], [ 0, %else68 ], !dbg !92
  %i72 = load i64, ptr %i, align 8, !dbg !93
  %add73 = add i64 %i72, 1, !dbg !93
  store i64 %add73, ptr %i, align 8, !dbg !93
  br label %while.cond, !dbg !89

post.cont74:                                      ; No predecessors!
  br label %merge45, !dbg !89

then79:                                           ; preds = %merge45
  %i82 = load i64, ptr %i, align 8, !dbg !94
  %a.i3283 = trunc i64 %i82 to i32, !dbg !94
  %call84 = call ptr @__vela_get_arg_cstr(i32 %a.i3283), !dbg !94
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !94
  store i64 %r.nat85, ptr %file_cstr, align 8, !dbg !94
  store i64 %r.nat, ptr %file_path, align 8, !dbg !95
  br label %merge81, !dbg !95

else80:                                           ; preds = %merge45
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !95
  call void @__libc_exit(i32 1), !dbg !95
  br label %merge81, !dbg !95

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %r.nat, %then79 ], [ 0, %else80 ], !dbg !95
  %i87 = load i64, ptr %i, align 8, !dbg !79
  %add88 = add i64 %i87, 1, !dbg !79
  store i64 %add88, ptr %i, align 8, !dbg !79
  br label %while.cond, !dbg !79

then93:                                           ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !79
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !79
  call void @__libc_exit(i32 1), !dbg !79
  br label %merge95, !dbg !79

else94:                                           ; preds = %while.end
  br label %merge95, !dbg !79

merge95:                                          ; preds = %else94, %then93
  %ifval96 = phi i64 [ 0, %then93 ], [ 0, %else94 ], !dbg !79
  %file_cstr97 = load i64, ptr %file_cstr, align 8, !dbg !96
  %a.ptr98 = inttoptr i64 %file_cstr97 to ptr, !dbg !96
  %call99 = call i32 @__libc_open(ptr %a.ptr98, i32 0, i32 0), !dbg !96
  %p.nat100 = sext i32 %call99 to i64, !dbg !96
  %check_fd = alloca i64, align 8, !dbg !96
  store i64 %p.nat100, ptr %check_fd, align 8, !dbg !96
    #dbg_declare(ptr %check_fd, !60, !DIExpression(), !97)
  %lt101 = icmp slt i64 %p.nat100, 0, !dbg !96
  %lt.i64102 = zext i1 %lt101 to i64, !dbg !96
  %cond103 = trunc i64 %lt.i64102 to i1, !dbg !96
  br i1 %cond103, label %then104, label %else105, !dbg !96

then104:                                          ; preds = %merge95
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %file_path107 = load ptr, ptr %file_path, align 8, !dbg !96
  %v.i64108 = ptrtoint ptr %file_path107 to i64, !dbg !96
  %a.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !96
  call void @eprintln(ptr %a.ptr109), !dbg !96
  call void @__libc_exit(i32 1), !dbg !96
  br label %merge106, !dbg !96

else105:                                          ; preds = %merge95
  br label %merge106, !dbg !96

merge106:                                         ; preds = %else105, %then104
  %ifval110 = phi i64 [ 0, %then104 ], [ 0, %else105 ], !dbg !96
  %a.i32111 = trunc i64 %p.nat100 to i32, !dbg !98
  %call112 = call i64 @__libc_lseek(i32 %a.i32111, i64 0, i32 2), !dbg !98
  %check_size = alloca i64, align 8, !dbg !98
  store i64 %call112, ptr %check_size, align 8, !dbg !98
    #dbg_declare(ptr %check_size, !61, !DIExpression(), !99)
  %lt113 = icmp slt i64 %call112, 0, !dbg !98
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !98
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !98
  br i1 %cond115, label %then116, label %else117, !dbg !98

then116:                                          ; preds = %merge106
  %a.i32119 = trunc i64 %p.nat100 to i32, !dbg !98
  %call120 = call i32 @__libc_close(i32 %a.i32119), !dbg !98
  %p.nat121 = sext i32 %call120 to i64, !dbg !98
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %file_path122 = load ptr, ptr %file_path, align 8, !dbg !98
  %v.i64123 = ptrtoint ptr %file_path122 to i64, !dbg !98
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !98
  call void @eprintln(ptr %a.ptr124), !dbg !98
  call void @__libc_exit(i32 1), !dbg !98
  br label %merge118, !dbg !98

else117:                                          ; preds = %merge106
  br label %merge118, !dbg !98

merge118:                                         ; preds = %else117, %then116
  %ifval125 = phi i64 [ 0, %then116 ], [ 0, %else117 ], !dbg !98
  %gt = icmp sgt i64 %call112, 0, !dbg !98
  %gt.i64 = zext i1 %gt to i64, !dbg !98
  %cond126 = trunc i64 %gt.i64 to i1, !dbg !98
  br i1 %cond126, label %then127, label %else128, !dbg !98

then127:                                          ; preds = %merge118
  %a.i32130 = trunc i64 %p.nat100 to i32, !dbg !98
  %call131 = call i64 @__libc_lseek(i32 %a.i32130, i64 0, i32 0), !dbg !98
  %call132 = call ptr @__vela_page_alloc(i64 1), !dbg !100
  %r.nat133 = ptrtoint ptr %call132 to i64, !dbg !100
  %probe_buf = alloca i64, align 8, !dbg !100
  store i64 %r.nat133, ptr %probe_buf, align 8, !dbg !100
    #dbg_declare(ptr %probe_buf, !62, !DIExpression(), !101)
  %a.i32134 = trunc i64 %p.nat100 to i32, !dbg !102
  %a.ptr135 = inttoptr i64 %r.nat133 to ptr, !dbg !102
  %call136 = call i64 @__libc_read(i32 %a.i32134, ptr %a.ptr135, i64 1), !dbg !102
  %probe_read = alloca i64, align 8, !dbg !102
  store i64 %call136, ptr %probe_read, align 8, !dbg !102
    #dbg_declare(ptr %probe_read, !63, !DIExpression(), !103)
  %lt137 = icmp slt i64 %call136, 0, !dbg !102
  %lt.i64138 = zext i1 %lt137 to i64, !dbg !102
  %cond139 = trunc i64 %lt.i64138 to i1, !dbg !102
  br i1 %cond139, label %then140, label %else141, !dbg !102

else128:                                          ; preds = %merge118
  br label %merge129, !dbg !102

merge129:                                         ; preds = %else128, %merge142
  %ifval150 = phi i64 [ %ifval149, %merge142 ], [ 0, %else128 ], !dbg !102
  %a.i32151 = trunc i64 %p.nat100 to i32, !dbg !102
  %call152 = call i32 @__libc_close(i32 %a.i32151), !dbg !102
  %p.nat153 = sext i32 %call152 to i64, !dbg !102
  %file_cstr154 = load i64, ptr %file_cstr, align 8, !dbg !104
  %call155 = call ptr @lint_read_file(i64 %file_cstr154), !dbg !104
  %r.nat156 = ptrtoint ptr %call155 to i64, !dbg !104
  %source = alloca i64, align 8, !dbg !104
  store i64 %r.nat156, ptr %source, align 8, !dbg !104
    #dbg_declare(ptr %source, !64, !DIExpression(), !105)
  %file_path157 = load ptr, ptr %file_path, align 8, !dbg !106
  %v.i64158 = ptrtoint ptr %file_path157 to i64, !dbg !106
  %profile159 = load i64, ptr %profile, align 8, !dbg !106
  %format160 = load i64, ptr %format, align 8, !dbg !106
  %a.ptr161 = inttoptr i64 %r.nat156 to ptr, !dbg !106
  %a.ptr162 = inttoptr i64 %v.i64158 to ptr, !dbg !106
  %call163 = call i64 @lint_run_checks(ptr %a.ptr161, ptr %a.ptr162, i64 %profile159, i64 %format160), !dbg !106
  %diag_count = alloca i64, align 8, !dbg !106
  store i64 %call163, ptr %diag_count, align 8, !dbg !106
    #dbg_declare(ptr %diag_count, !65, !DIExpression(), !107)
  %gt164 = icmp sgt i64 %call163, 0, !dbg !106
  %gt.i64165 = zext i1 %gt164 to i64, !dbg !106
  %cond166 = trunc i64 %gt.i64165 to i1, !dbg !106
  br i1 %cond166, label %then167, label %else168, !dbg !106

then140:                                          ; preds = %then127
  %a.i32143 = trunc i64 %p.nat100 to i32, !dbg !102
  %call144 = call i32 @__libc_close(i32 %a.i32143), !dbg !102
  %p.nat145 = sext i32 %call144 to i64, !dbg !102
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %file_path146 = load ptr, ptr %file_path, align 8, !dbg !102
  %v.i64147 = ptrtoint ptr %file_path146 to i64, !dbg !102
  %a.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !102
  call void @eprintln(ptr %a.ptr148), !dbg !102
  call void @__libc_exit(i32 1), !dbg !102
  br label %merge142, !dbg !102

else141:                                          ; preds = %then127
  br label %merge142, !dbg !102

merge142:                                         ; preds = %else141, %then140
  %ifval149 = phi i64 [ 0, %then140 ], [ 0, %else141 ], !dbg !102
  br label %merge129, !dbg !102

then167:                                          ; preds = %merge129
  call void @__libc_exit(i32 1), !dbg !106
  br label %merge169, !dbg !106

else168:                                          ; preds = %merge129
  br label %merge169, !dbg !106

merge169:                                         ; preds = %else168, %then167
  %ifval170 = phi i64 [ 0, %then167 ], [ 0, %else168 ], !dbg !106
  ret void, !dbg !106
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/lint_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "lint_scat", linkageName: "lint_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 27, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "lint_make_arg", linkageName: "lint_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "cstr", scope: !6, file: !1, line: 31, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 32, type: !9)
!11 = !DILocation(line: 31, column: 5, scope: !6)
!12 = !DILocation(line: 31, scope: !6)
!13 = !DILocation(line: 32, column: 5, scope: !6)
!14 = !DILocation(line: 32, scope: !6)
!15 = !DILocation(line: 33, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "lint_read_file", linkageName: "lint_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19, !20, !21, !22}
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 37, type: !9)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 39, type: !9)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 49, type: !9)
!21 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 53, type: !9)
!22 = !DILocalVariable(name: "bytes_read", scope: !16, file: !1, line: 58, type: !9)
!23 = !DILocation(line: 37, column: 5, scope: !16)
!24 = !DILocation(line: 37, scope: !16)
!25 = !DILocation(line: 38, column: 17, scope: !16)
!26 = !DILocation(line: 39, column: 5, scope: !16)
!27 = !DILocation(line: 39, scope: !16)
!28 = !DILocation(line: 43, column: 9, scope: !16)
!29 = !DILocation(line: 49, column: 9, scope: !16)
!30 = !DILocation(line: 49, scope: !16)
!31 = !DILocation(line: 51, column: 9, scope: !16)
!32 = !DILocation(line: 53, column: 5, scope: !16)
!33 = !DILocation(line: 53, scope: !16)
!34 = !DILocation(line: 56, column: 9, scope: !16)
!35 = !DILocation(line: 58, column: 5, scope: !16)
!36 = !DILocation(line: 58, scope: !16)
!37 = !DILocation(line: 60, column: 25, scope: !16)
!38 = !DILocation(line: 62, column: 5, scope: !16)
!39 = distinct !DISubprogram(name: "print_lint_help", linkageName: "print_lint_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = distinct !DISubprogram(name: "parse_profile", linkageName: "parse_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 83, column: 28, scope: !40)
!42 = !DILocation(line: 84, column: 27, scope: !40)
!43 = !DILocation(line: 85, column: 27, scope: !40)
!44 = !DILocation(line: 86, column: 28, scope: !40)
!45 = !DILocation(line: 87, column: 5, scope: !40)
!46 = distinct !DISubprogram(name: "parse_format", linkageName: "parse_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 92, column: 25, scope: !46)
!48 = !DILocation(line: 93, column: 25, scope: !46)
!49 = !DILocation(line: 94, column: 5, scope: !46)
!50 = distinct !DISubprogram(name: "run_lint", linkageName: "run_lint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65}
!52 = !DILocalVariable(name: "profile", scope: !50, file: !1, line: 101, type: !9)
!53 = !DILocalVariable(name: "format", scope: !50, file: !1, line: 102, type: !9)
!54 = !DILocalVariable(name: "file_path", scope: !50, file: !1, line: 103, type: !9)
!55 = !DILocalVariable(name: "file_cstr", scope: !50, file: !1, line: 104, type: !9)
!56 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 106, type: !9)
!57 = !DILocalVariable(name: "arg", scope: !50, file: !1, line: 108, type: !9)
!58 = !DILocalVariable(name: "pname", scope: !50, file: !1, line: 124, type: !9)
!59 = !DILocalVariable(name: "fname", scope: !50, file: !1, line: 140, type: !9)
!60 = !DILocalVariable(name: "check_fd", scope: !50, file: !1, line: 167, type: !9)
!61 = !DILocalVariable(name: "check_size", scope: !50, file: !1, line: 174, type: !9)
!62 = !DILocalVariable(name: "probe_buf", scope: !50, file: !1, line: 184, type: !9)
!63 = !DILocalVariable(name: "probe_read", scope: !50, file: !1, line: 185, type: !9)
!64 = !DILocalVariable(name: "source", scope: !50, file: !1, line: 195, type: !9)
!65 = !DILocalVariable(name: "diag_count", scope: !50, file: !1, line: 197, type: !9)
!66 = !DILocation(line: 101, column: 5, scope: !50)
!67 = !DILocation(line: 101, scope: !50)
!68 = !DILocation(line: 102, column: 5, scope: !50)
!69 = !DILocation(line: 102, scope: !50)
!70 = !DILocation(line: 103, column: 5, scope: !50)
!71 = !DILocation(line: 103, scope: !50)
!72 = !DILocation(line: 104, column: 5, scope: !50)
!73 = !DILocation(line: 104, scope: !50)
!74 = !DILocation(line: 106, column: 5, scope: !50)
!75 = !DILocation(line: 106, scope: !50)
!76 = !DILocation(line: 107, column: 5, scope: !50)
!77 = !DILocation(line: 108, column: 9, scope: !50)
!78 = !DILocation(line: 108, scope: !50)
!79 = !DILocation(line: 157, column: 11, scope: !50)
!80 = !DILocation(line: 112, column: 13, scope: !50)
!81 = !DILocation(line: 116, column: 13, scope: !50)
!82 = !DILocation(line: 119, column: 15, scope: !50)
!83 = !DILocation(line: 132, column: 13, scope: !50)
!84 = !DILocation(line: 124, column: 13, scope: !50)
!85 = !DILocation(line: 124, scope: !50)
!86 = !DILocation(line: 125, column: 21, scope: !50)
!87 = !DILocation(line: 131, column: 15, scope: !50)
!88 = !DILocation(line: 135, column: 15, scope: !50)
!89 = !DILocation(line: 148, column: 13, scope: !50)
!90 = !DILocation(line: 140, column: 13, scope: !50)
!91 = !DILocation(line: 140, scope: !50)
!92 = !DILocation(line: 141, column: 20, scope: !50)
!93 = !DILocation(line: 147, column: 15, scope: !50)
!94 = !DILocation(line: 151, column: 23, scope: !50)
!95 = !DILocation(line: 152, column: 23, scope: !50)
!96 = !DILocation(line: 167, column: 5, scope: !50)
!97 = !DILocation(line: 167, scope: !50)
!98 = !DILocation(line: 174, column: 5, scope: !50)
!99 = !DILocation(line: 174, scope: !50)
!100 = !DILocation(line: 184, column: 9, scope: !50)
!101 = !DILocation(line: 184, scope: !50)
!102 = !DILocation(line: 185, column: 9, scope: !50)
!103 = !DILocation(line: 185, scope: !50)
!104 = !DILocation(line: 195, column: 5, scope: !50)
!105 = !DILocation(line: 195, scope: !50)
!106 = !DILocation(line: 197, column: 5, scope: !50)
!107 = !DILocation(line: 197, scope: !50)

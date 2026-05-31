; ModuleID = 'bootstrap/stage2/src/tools/fmt/fmt_cli.vl'
source_filename = "bootstrap/stage2/src/tools/fmt/fmt_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: could not open file\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela: error: out of memory\00" }>
@.vstr.3 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: failed to read file\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"-check\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--check\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.9 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela fmt [options] <file.vl>\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Options:\00" }>
@.vstr.12 = internal constant <{ i64, [74 x i8] }> <{ i64 73, [74 x i8] c"  -check    Check formatting without modifying (exit 1 if changes needed)\00" }>
@.vstr.13 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"  -h        Print this help\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"vela fmt: error: multiple input files not yet supported\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela fmt: error: no input file specified\00" }>
@.vstr.18 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela fmt [options] <file.vl>\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela fmt: \00" }>
@.vstr.20 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" needs formatting\00" }>
@.vstr.21 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela fmt: error: could not write \00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"formatted \00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_write(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__libc_strlen(i64)

declare i64 @__libc_exit(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @fmt_format(i64)

declare i64 @fmt_changed(i64, i64)

define internal i64 @fmt_make_arg_string(i64 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !9, !tbaa !10
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !9
  %cstr = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %cstr, align 8, !dbg !9
    #dbg_declare(ptr %cstr, !6, !DIExpression(), !14)
  %call2 = call i64 @__libc_strlen(i64 %call), !dbg !15
  %slen = alloca i64, align 8, !dbg !15
  store i64 %call2, ptr %slen, align 8, !dbg !15
    #dbg_declare(ptr %slen, !8, !DIExpression(), !16)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %call2), !dbg !17
  ret i64 %strlit, !dbg !17
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define internal i64 @fmt_read_file(i64 %0, i64 %1) !dbg !18 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %path_cstr, align 8, !dbg !17
  %path = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %path, align 8, !dbg !17
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !24, !tbaa !10
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !24
  %fd = alloca i64, align 8, !dbg !24
  store i64 %call, ptr %fd, align 8, !dbg !24
    #dbg_declare(ptr %fd, !20, !DIExpression(), !25)
  %lt = icmp slt i64 %call, 0, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !24
  %call3 = call i64 @__libc_exit(i64 1), !dbg !24
  br label %merge, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !24
  %call4 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !26
  %size = alloca i64, align 8, !dbg !26
  store i64 %call4, ptr %size, align 8, !dbg !26
    #dbg_declare(ptr %size, !21, !DIExpression(), !27)
  %call5 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !26
  %le = icmp sle i64 %call4, 0, !dbg !26
  %le.i64 = zext i1 %le to i64, !dbg !26
  %cond6 = trunc i64 %le.i64 to i1, !dbg !26
  br i1 %cond6, label %then7, label %else8, !dbg !26

then7:                                            ; preds = %merge
  %call10 = call i64 @__libc_close(i64 %call), !dbg !26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !28

else8:                                            ; preds = %merge
  br label %merge9, !dbg !28

merge9:                                           ; preds = %else8
  %add = add i64 %call4, 1, !dbg !29
  %call11 = call i64 @__vela_page_alloc(i64 %add), !dbg !29
  %buf = alloca i64, align 8, !dbg !29
  store i64 %call11, ptr %buf, align 8, !dbg !29
    #dbg_declare(ptr %buf, !22, !DIExpression(), !30)
  %eq = icmp eq i64 %call11, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond12, label %then13, label %else14, !dbg !29

then13:                                           ; preds = %merge9
  %call16 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !29
  %call17 = call i64 @__libc_close(i64 %call), !dbg !29
  %call18 = call i64 @__libc_exit(i64 1), !dbg !29
  br label %merge15, !dbg !29

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !29

merge15:                                          ; preds = %else14, %then13
  %ifval19 = phi i64 [ %call18, %then13 ], [ 0, %else14 ], !dbg !29
  %call20 = call i64 @__libc_read(i64 %call, i64 %call11, i64 %call4), !dbg !31
  %bytes_read = alloca i64, align 8, !dbg !31
  store i64 %call20, ptr %bytes_read, align 8, !dbg !31
    #dbg_declare(ptr %bytes_read, !23, !DIExpression(), !32)
  %call21 = call i64 @__libc_close(i64 %call), !dbg !31
  %lt22 = icmp slt i64 %call20, 0, !dbg !33
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !33
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !33
  br i1 %cond24, label %then25, label %else26, !dbg !33

then25:                                           ; preds = %merge15
  %call28 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !33
  %call29 = call i64 @__libc_exit(i64 1), !dbg !33
  br label %merge27, !dbg !33

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !33

merge27:                                          ; preds = %else26, %then25
  %ifval30 = phi i64 [ %call29, %then25 ], [ 0, %else26 ], !dbg !33
  %add31 = add i64 %call11, %call20, !dbg !33
  %mul = mul i64 %ifval30, %add31, !dbg !33
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call11, i64 %call20), !dbg !34
  ret i64 %strlit, !dbg !34
}

define internal i64 @fmt_write_file(i64 %0, i64 %1) !dbg !35 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %path_cstr, align 8, !dbg !34
  %content = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %content, align 8, !dbg !34
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !41, !tbaa !10
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 1537, i64 420), !dbg !41
  %fd = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %fd, align 8, !dbg !41
    #dbg_declare(ptr %fd, !37, !DIExpression(), !42)
  %lt = icmp slt i64 %call, 0, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 0, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %content2 = load i64, ptr %content, align 8, !dbg !44, !tbaa !10
  %call3 = call i64 @__libc_strlen(i64 %content2), !dbg !44
  %clen = alloca i64, align 8, !dbg !44
  store i64 %call3, ptr %clen, align 8, !dbg !44
    #dbg_declare(ptr %clen, !38, !DIExpression(), !45)
  %total_written = alloca i64, align 8, !dbg !46
  store i64 0, ptr %total_written, align 8, !dbg !46, !tbaa !10
    #dbg_declare(ptr %total_written, !39, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %merge15, %merge
  %total_written4 = load i64, ptr %total_written, align 8, !dbg !48, !tbaa !10
  %lt5 = icmp slt i64 %total_written4, %call3, !dbg !48
  %lt.i646 = zext i1 %lt5 to i64, !dbg !48
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !48
  br i1 %cond7, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %content8 = load i64, ptr %content, align 8, !dbg !49, !tbaa !10
  %total_written9 = load i64, ptr %total_written, align 8, !dbg !49, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %content8, i64 %total_written9), !dbg !49
  %total_written10 = load i64, ptr %total_written, align 8, !dbg !49, !tbaa !10
  %sub = sub i64 %call3, %total_written10, !dbg !49
  %call11 = call i64 @__libc_write(i64 %call, i64 %concat, i64 %sub), !dbg !49
  %written = alloca i64, align 8, !dbg !49
  store i64 %call11, ptr %written, align 8, !dbg !49
    #dbg_declare(ptr %written, !40, !DIExpression(), !50)
  %le = icmp sle i64 %call11, 0, !dbg !49
  %le.i64 = zext i1 %le to i64, !dbg !49
  %cond12 = trunc i64 %le.i64 to i1, !dbg !49
  br i1 %cond12, label %then13, label %else14, !dbg !49

while.end:                                        ; preds = %while.cond
  %call18 = call i64 @__libc_close(i64 %call), !dbg !51
  ret i64 1, !dbg !52

then13:                                           ; preds = %while.body
  %call16 = call i64 @__libc_close(i64 %call), !dbg !49
  ret i64 0, !dbg !53

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !53

merge15:                                          ; preds = %else14
  %total_written17 = load i64, ptr %total_written, align 8, !dbg !51, !tbaa !10
  %add = add i64 %total_written17, %call11, !dbg !51
  store i64 %add, ptr %total_written, align 8, !dbg !51, !tbaa !10
  br label %while.cond, !dbg !51
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @run_fmt(i64 %0) !dbg !54 {
entry:
  %argc = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %argc, align 8, !dbg !52
  %check_mode = alloca i64, align 8, !dbg !63
  store i64 0, ptr %check_mode, align 8, !dbg !63, !tbaa !10
    #dbg_declare(ptr %check_mode, !56, !DIExpression(), !64)
  %file_path = alloca i64, align 8, !dbg !65
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %file_path, align 8, !dbg !65, !tbaa !10
    #dbg_declare(ptr %file_path, !57, !DIExpression(), !66)
  %file_cstr = alloca i64, align 8, !dbg !67
  store i64 0, ptr %file_cstr, align 8, !dbg !67, !tbaa !10
    #dbg_declare(ptr %file_cstr, !58, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 2, ptr %i, align 8, !dbg !69, !tbaa !10
    #dbg_declare(ptr %i, !59, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %merge27, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !71, !tbaa !10
  %argc2 = load i64, ptr %argc, align 8, !dbg !71, !tbaa !10
  %lt = icmp slt i64 %i1, %argc2, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !72, !tbaa !10
  %call = call i64 @fmt_make_arg_string(i64 %i3), !dbg !72
  %arg = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %arg, align 8, !dbg !72
    #dbg_declare(ptr %arg, !60, !DIExpression(), !73)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !72
  %or.l = trunc i64 %streq to i1, !dbg !72
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !72

while.end:                                        ; preds = %while.cond
  %file_path35 = load i64, ptr %file_path, align 8, !dbg !74, !tbaa !10
  %streq36 = call i64 @str_eq(i64 %file_path35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !74
  %cond37 = trunc i64 %streq36 to i1, !dbg !74
  br i1 %cond37, label %then38, label %else39, !dbg !74

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !72
  br label %or.merge, !dbg !72

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !72
  %cond5 = trunc i64 %or to i1, !dbg !72
  br i1 %cond5, label %then, label %else, !dbg !72

then:                                             ; preds = %or.merge
  store i64 1, ptr %check_mode, align 8, !dbg !75, !tbaa !10
  %i6 = load i64, ptr %i, align 8, !dbg !76, !tbaa !10
  %add = add i64 %i6, 1, !dbg !76
  store i64 %add, ptr %i, align 8, !dbg !76, !tbaa !10
  br label %while.cond, !dbg !77

else:                                             ; preds = %or.merge
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !77
  %streq7 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !77
  %or.l8 = trunc i64 %streq7 to i1, !dbg !77
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !77

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !77

or.rhs9:                                          ; preds = %merge
  %streq11 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !77
  br label %or.merge10, !dbg !77

or.merge10:                                       ; preds = %or.rhs9, %merge
  %or12 = phi i64 [ 1, %merge ], [ %streq11, %or.rhs9 ], !dbg !77
  %cond13 = trunc i64 %or12 to i1, !dbg !77
  br i1 %cond13, label %then14, label %else15, !dbg !77

then14:                                           ; preds = %or.merge10
  %call17 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !77
  %call18 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !77
  %call19 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !77
  %call20 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [74 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !77
  %call21 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !77
  ret i64 0, !dbg !78

else15:                                           ; preds = %or.merge10
  br label %merge16, !dbg !78

merge16:                                          ; preds = %else15
  %file_path22 = load i64, ptr %file_path, align 8, !dbg !78, !tbaa !10
  %streq23 = call i64 @str_eq(i64 %file_path22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !78
  %cond24 = trunc i64 %streq23 to i1, !dbg !78
  br i1 %cond24, label %then25, label %else26, !dbg !78

then25:                                           ; preds = %merge16
  %i28 = load i64, ptr %i, align 8, !dbg !79, !tbaa !10
  %call29 = call i64 @__vela_get_arg_cstr(i64 %i28), !dbg !79
  store i64 %call29, ptr %file_cstr, align 8, !dbg !79, !tbaa !10
  store i64 %call, ptr %file_path, align 8, !dbg !80, !tbaa !10
  br label %merge27, !dbg !80

else26:                                           ; preds = %merge16
  %call30 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !80
  %call31 = call i64 @__libc_exit(i64 1), !dbg !80
  br label %merge27, !dbg !80

merge27:                                          ; preds = %else26, %then25
  %ifval32 = phi i64 [ %call, %then25 ], [ %call31, %else26 ], !dbg !80
  %i33 = load i64, ptr %i, align 8, !dbg !74, !tbaa !10
  %add34 = add i64 %i33, 1, !dbg !74
  store i64 %add34, ptr %i, align 8, !dbg !74, !tbaa !10
  br label %while.cond, !dbg !74

then38:                                           ; preds = %while.end
  %call41 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !74
  %call42 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !74
  %call43 = call i64 @__libc_exit(i64 1), !dbg !74
  br label %merge40, !dbg !74

else39:                                           ; preds = %while.end
  br label %merge40, !dbg !74

merge40:                                          ; preds = %else39, %then38
  %ifval44 = phi i64 [ %call43, %then38 ], [ 0, %else39 ], !dbg !74
  %file_cstr45 = load i64, ptr %file_cstr, align 8, !dbg !81, !tbaa !10
  %file_path46 = load i64, ptr %file_path, align 8, !dbg !81, !tbaa !10
  %call47 = call i64 @fmt_read_file(i64 %file_cstr45, i64 %file_path46), !dbg !81
  %source = alloca i64, align 8, !dbg !81
  store i64 %call47, ptr %source, align 8, !dbg !81
    #dbg_declare(ptr %source, !61, !DIExpression(), !82)
  %call48 = call i64 @fmt_format(i64 %call47), !dbg !83
  %formatted = alloca i64, align 8, !dbg !83
  store i64 %call48, ptr %formatted, align 8, !dbg !83
    #dbg_declare(ptr %formatted, !62, !DIExpression(), !84)
  %check_mode49 = load i64, ptr %check_mode, align 8, !dbg !83, !tbaa !10
  %cond50 = trunc i64 %check_mode49 to i1, !dbg !83
  br i1 %cond50, label %then51, label %else52, !dbg !83

then51:                                           ; preds = %merge40
  %call54 = call i64 @fmt_changed(i64 %call47, i64 %call48), !dbg !83
  %cond55 = trunc i64 %call54 to i1, !dbg !83
  br i1 %cond55, label %then56, label %else57, !dbg !83

else52:                                           ; preds = %merge40
  br label %merge53, !dbg !85

merge53:                                          ; preds = %else52
  %call65 = call i64 @fmt_changed(i64 %call47, i64 %call48), !dbg !85
  %cond66 = trunc i64 %call65 to i1, !dbg !85
  br i1 %cond66, label %then67, label %else68, !dbg !85

then56:                                           ; preds = %then51
  %call59 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !83
  %file_path60 = load i64, ptr %file_path, align 8, !dbg !83, !tbaa !10
  %call61 = call i64 @eprint(i64 %file_path60), !dbg !83
  %call62 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !83
  %call63 = call i64 @__libc_exit(i64 1), !dbg !83
  br label %merge58, !dbg !83

else57:                                           ; preds = %then51
  br label %merge58, !dbg !83

merge58:                                          ; preds = %else57, %then56
  %ifval64 = phi i64 [ %call63, %then56 ], [ 0, %else57 ], !dbg !83
  ret i64 0, !dbg !85

then67:                                           ; preds = %merge53
  %file_cstr70 = load i64, ptr %file_cstr, align 8, !dbg !85, !tbaa !10
  %call71 = call i64 @fmt_write_file(i64 %file_cstr70, i64 %call48), !dbg !85
  %not.cmp = icmp eq i64 %call71, 0, !dbg !85
  %not = zext i1 %not.cmp to i64, !dbg !85
  %cond72 = trunc i64 %not to i1, !dbg !85
  br i1 %cond72, label %then73, label %else74, !dbg !85

else68:                                           ; preds = %merge53
  br label %merge69, !dbg !85

merge69:                                          ; preds = %else68, %merge75
  %ifval84 = phi i64 [ %call83, %merge75 ], [ 0, %else68 ], !dbg !85
  ret i64 %ifval84, !dbg !85

then73:                                           ; preds = %then67
  %call76 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !85
  %file_path77 = load i64, ptr %file_path, align 8, !dbg !85, !tbaa !10
  %call78 = call i64 @eprintln(i64 %file_path77), !dbg !85
  %call79 = call i64 @__libc_exit(i64 1), !dbg !85
  br label %merge75, !dbg !85

else74:                                           ; preds = %then67
  br label %merge75, !dbg !85

merge75:                                          ; preds = %else74, %then73
  %ifval80 = phi i64 [ %call79, %then73 ], [ 0, %else74 ], !dbg !85
  %call81 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !85
  %file_path82 = load i64, ptr %file_path, align 8, !dbg !85, !tbaa !10
  %call83 = call i64 @eprintln(i64 %file_path82), !dbg !85
  br label %merge69, !dbg !85
}

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fmt/fmt_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fmt_make_arg_string", linkageName: "fmt_make_arg_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "cstr", scope: !2, file: !1, line: 23, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 24, type: !7)
!9 = !DILocation(line: 23, column: 5, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 23, scope: !2)
!15 = !DILocation(line: 24, column: 5, scope: !2)
!16 = !DILocation(line: 24, scope: !2)
!17 = !DILocation(line: 25, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "fmt_read_file", linkageName: "fmt_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22, !23}
!20 = !DILocalVariable(name: "fd", scope: !18, file: !1, line: 29, type: !7)
!21 = !DILocalVariable(name: "size", scope: !18, file: !1, line: 34, type: !7)
!22 = !DILocalVariable(name: "buf", scope: !18, file: !1, line: 40, type: !7)
!23 = !DILocalVariable(name: "bytes_read", scope: !18, file: !1, line: 46, type: !7)
!24 = !DILocation(line: 29, column: 5, scope: !18)
!25 = !DILocation(line: 29, scope: !18)
!26 = !DILocation(line: 34, column: 5, scope: !18)
!27 = !DILocation(line: 34, scope: !18)
!28 = !DILocation(line: 38, column: 9, scope: !18)
!29 = !DILocation(line: 40, column: 5, scope: !18)
!30 = !DILocation(line: 40, scope: !18)
!31 = !DILocation(line: 46, column: 5, scope: !18)
!32 = !DILocation(line: 46, scope: !18)
!33 = !DILocation(line: 52, column: 25, scope: !18)
!34 = !DILocation(line: 53, column: 5, scope: !18)
!35 = distinct !DISubprogram(name: "fmt_write_file", linkageName: "fmt_write_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39, !40}
!37 = !DILocalVariable(name: "fd", scope: !35, file: !1, line: 58, type: !7)
!38 = !DILocalVariable(name: "clen", scope: !35, file: !1, line: 60, type: !7)
!39 = !DILocalVariable(name: "total_written", scope: !35, file: !1, line: 62, type: !7)
!40 = !DILocalVariable(name: "written", scope: !35, file: !1, line: 64, type: !7)
!41 = !DILocation(line: 58, column: 5, scope: !35)
!42 = !DILocation(line: 58, scope: !35)
!43 = !DILocation(line: 59, column: 17, scope: !35)
!44 = !DILocation(line: 60, column: 5, scope: !35)
!45 = !DILocation(line: 60, scope: !35)
!46 = !DILocation(line: 62, column: 5, scope: !35)
!47 = !DILocation(line: 62, scope: !35)
!48 = !DILocation(line: 63, column: 5, scope: !35)
!49 = !DILocation(line: 64, column: 9, scope: !35)
!50 = !DILocation(line: 64, scope: !35)
!51 = !DILocation(line: 69, column: 23, scope: !35)
!52 = !DILocation(line: 72, column: 5, scope: !35)
!53 = !DILocation(line: 67, column: 13, scope: !35)
!54 = distinct !DISubprogram(name: "run_fmt", linkageName: "run_fmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59, !60, !61, !62}
!56 = !DILocalVariable(name: "check_mode", scope: !54, file: !1, line: 76, type: !7)
!57 = !DILocalVariable(name: "file_path", scope: !54, file: !1, line: 77, type: !7)
!58 = !DILocalVariable(name: "file_cstr", scope: !54, file: !1, line: 78, type: !7)
!59 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 80, type: !7)
!60 = !DILocalVariable(name: "arg", scope: !54, file: !1, line: 82, type: !7)
!61 = !DILocalVariable(name: "source", scope: !54, file: !1, line: 112, type: !7)
!62 = !DILocalVariable(name: "formatted", scope: !54, file: !1, line: 113, type: !7)
!63 = !DILocation(line: 76, column: 5, scope: !54)
!64 = !DILocation(line: 76, scope: !54)
!65 = !DILocation(line: 77, column: 5, scope: !54)
!66 = !DILocation(line: 77, scope: !54)
!67 = !DILocation(line: 78, column: 5, scope: !54)
!68 = !DILocation(line: 78, scope: !54)
!69 = !DILocation(line: 80, column: 5, scope: !54)
!70 = !DILocation(line: 80, scope: !54)
!71 = !DILocation(line: 81, column: 5, scope: !54)
!72 = !DILocation(line: 82, column: 9, scope: !54)
!73 = !DILocation(line: 82, scope: !54)
!74 = !DILocation(line: 103, column: 11, scope: !54)
!75 = !DILocation(line: 84, column: 24, scope: !54)
!76 = !DILocation(line: 85, column: 15, scope: !54)
!77 = !DILocation(line: 86, column: 13, scope: !54)
!78 = !DILocation(line: 94, column: 13, scope: !54)
!79 = !DILocation(line: 97, column: 23, scope: !54)
!80 = !DILocation(line: 98, column: 23, scope: !54)
!81 = !DILocation(line: 112, column: 5, scope: !54)
!82 = !DILocation(line: 112, scope: !54)
!83 = !DILocation(line: 113, column: 5, scope: !54)
!84 = !DILocation(line: 113, scope: !54)
!85 = !DILocation(line: 122, column: 9, scope: !54)

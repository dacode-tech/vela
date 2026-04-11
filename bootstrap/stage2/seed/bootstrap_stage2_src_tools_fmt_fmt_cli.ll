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

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare i32 @__vela_get_argc()

declare ptr @__vela_get_arg_cstr(i32)

declare i32 @__libc_open(ptr, i32, i32)

declare i64 @__libc_read(i32, ptr, i64)

declare i64 @__libc_write(i32, ptr, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare i64 @__libc_strlen(ptr)

declare void @__libc_exit(i32)

declare ptr @__vela_page_alloc(i64)

declare ptr @fmt_format(ptr)

declare i1 @fmt_changed(ptr, ptr)

define internal ptr @fmt_make_arg_string(i32 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  %p.i64 = sext i32 %0 to i64
  store i64 %p.i64, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !9
  %a.i32 = trunc i64 %i1 to i32, !dbg !9
  %call = call ptr @__vela_get_arg_cstr(i32 %a.i32), !dbg !9
  %r.i64 = ptrtoint ptr %call to i64, !dbg !9
  %cstr = alloca i64, align 8, !dbg !9
  store i64 %r.i64, ptr %cstr, align 8, !dbg !9
    #dbg_declare(ptr %cstr, !6, !DIExpression(), !10)
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !11
  %call2 = call i64 @__libc_strlen(ptr %a.ptr), !dbg !11
  %slen = alloca i64, align 8, !dbg !11
  store i64 %call2, ptr %slen, align 8, !dbg !11
    #dbg_declare(ptr %slen, !8, !DIExpression(), !12)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.i64, i64 %call2), !dbg !13
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define internal ptr @fmt_read_file(i64 %0, ptr %1) !dbg !14 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %path_cstr, align 8, !dbg !13
  %path = alloca ptr, align 8, !dbg !13
  store ptr %1, ptr %path, align 8, !dbg !13
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !20
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !20
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !20
  %p.i64 = sext i32 %call to i64, !dbg !20
  %fd = alloca i64, align 8, !dbg !20
  store i64 %p.i64, ptr %fd, align 8, !dbg !20
    #dbg_declare(ptr %fd, !16, !DIExpression(), !21)
  %lt = icmp slt i64 %p.i64, 0, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !20
  call void @__libc_exit(i32 1), !dbg !20
  br label %merge, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !20
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !22
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !22
  %size = alloca i64, align 8, !dbg !22
  store i64 %call2, ptr %size, align 8, !dbg !22
    #dbg_declare(ptr %size, !17, !DIExpression(), !23)
  %a.i323 = trunc i64 %p.i64 to i32, !dbg !22
  %call4 = call i64 @__libc_lseek(i32 %a.i323, i64 0, i32 0), !dbg !22
  %le = icmp sle i64 %call2, 0, !dbg !22
  %le.i64 = zext i1 %le to i64, !dbg !22
  %cond5 = trunc i64 %le.i64 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  %a.i329 = trunc i64 %p.i64 to i32, !dbg !22
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !22
  %p.i6411 = sext i32 %call10 to i64, !dbg !22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %add = add i64 %call2, 1, !dbg !25
  %call12 = call ptr @__vela_page_alloc(i64 %add), !dbg !25
  %r.i64 = ptrtoint ptr %call12 to i64, !dbg !25
  %buf = alloca i64, align 8, !dbg !25
  store i64 %r.i64, ptr %buf, align 8, !dbg !25
    #dbg_declare(ptr %buf, !18, !DIExpression(), !26)
  %eq = icmp eq i64 %r.i64, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond13, label %then14, label %else15, !dbg !25

then14:                                           ; preds = %merge8
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %a.i3217 = trunc i64 %p.i64 to i32, !dbg !25
  %call18 = call i32 @__libc_close(i32 %a.i3217), !dbg !25
  %p.i6419 = sext i32 %call18 to i64, !dbg !25
  call void @__libc_exit(i32 1), !dbg !25
  br label %merge16, !dbg !25

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !25

merge16:                                          ; preds = %else15, %then14
  %ifval20 = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !25
  %a.i3221 = trunc i64 %p.i64 to i32, !dbg !27
  %a.ptr22 = inttoptr i64 %r.i64 to ptr, !dbg !27
  %call23 = call i64 @__libc_read(i32 %a.i3221, ptr %a.ptr22, i64 %call2), !dbg !27
  %bytes_read = alloca i64, align 8, !dbg !27
  store i64 %call23, ptr %bytes_read, align 8, !dbg !27
    #dbg_declare(ptr %bytes_read, !19, !DIExpression(), !28)
  %a.i3224 = trunc i64 %p.i64 to i32, !dbg !27
  %call25 = call i32 @__libc_close(i32 %a.i3224), !dbg !27
  %p.i6426 = sext i32 %call25 to i64, !dbg !27
  %lt27 = icmp slt i64 %call23, 0, !dbg !29
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !29
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !29
  br i1 %cond29, label %then30, label %else31, !dbg !29

then30:                                           ; preds = %merge16
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !29
  call void @__libc_exit(i32 1), !dbg !29
  br label %merge32, !dbg !29

else31:                                           ; preds = %merge16
  br label %merge32, !dbg !29

merge32:                                          ; preds = %else31, %then30
  %ifval33 = phi i64 [ 0, %then30 ], [ 0, %else31 ], !dbg !29
  %add34 = add i64 %r.i64, %call23, !dbg !29
  %mul = mul i64 %ifval33, %add34, !dbg !29
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.i64, i64 %call23), !dbg !30
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

define internal i1 @fmt_write_file(i64 %0, ptr %1) !dbg !31 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %path_cstr, align 8, !dbg !30
  %content = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %content, align 8, !dbg !30
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !37
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !37
  %call = call i32 @__libc_open(ptr %a.ptr, i32 1537, i32 420), !dbg !37
  %p.i64 = sext i32 %call to i64, !dbg !37
  %fd = alloca i64, align 8, !dbg !37
  store i64 %p.i64, ptr %fd, align 8, !dbg !37
    #dbg_declare(ptr %fd, !33, !DIExpression(), !38)
  %lt = icmp slt i64 %p.i64, 0, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i1 false, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %content2 = load ptr, ptr %content, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !40
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !40
  %call4 = call i64 @__libc_strlen(ptr %a.ptr3), !dbg !40
  %clen = alloca i64, align 8, !dbg !40
  store i64 %call4, ptr %clen, align 8, !dbg !40
    #dbg_declare(ptr %clen, !34, !DIExpression(), !41)
  %total_written = alloca i64, align 8, !dbg !42
  store i64 0, ptr %total_written, align 8, !dbg !42
    #dbg_declare(ptr %total_written, !35, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %merge18, %merge
  %total_written5 = load i64, ptr %total_written, align 8, !dbg !44
  %lt6 = icmp slt i64 %total_written5, %call4, !dbg !44
  %lt.i647 = zext i1 %lt6 to i64, !dbg !44
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !44
  br i1 %cond8, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %content9 = load ptr, ptr %content, align 8, !dbg !45
  %v.i6410 = ptrtoint ptr %content9 to i64, !dbg !45
  %total_written11 = load i64, ptr %total_written, align 8, !dbg !45
  %concat = call ptr @__vela_string_concat(i64 %v.i6410, i64 %total_written11), !dbg !45
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !45
  %total_written12 = load i64, ptr %total_written, align 8, !dbg !45
  %sub = sub i64 %call4, %total_written12, !dbg !45
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !45
  %a.ptr13 = inttoptr i64 %concat.i64 to ptr, !dbg !45
  %call14 = call i64 @__libc_write(i32 %a.i32, ptr %a.ptr13, i64 %sub), !dbg !45
  %written = alloca i64, align 8, !dbg !45
  store i64 %call14, ptr %written, align 8, !dbg !45
    #dbg_declare(ptr %written, !36, !DIExpression(), !46)
  %le = icmp sle i64 %call14, 0, !dbg !45
  %le.i64 = zext i1 %le to i64, !dbg !45
  %cond15 = trunc i64 %le.i64 to i1, !dbg !45
  br i1 %cond15, label %then16, label %else17, !dbg !45

while.end:                                        ; preds = %while.cond
  %a.i3223 = trunc i64 %p.i64 to i32, !dbg !47
  %call24 = call i32 @__libc_close(i32 %a.i3223), !dbg !47
  %p.i6425 = sext i32 %call24 to i64, !dbg !47
  ret i1 true, !dbg !48

then16:                                           ; preds = %while.body
  %a.i3219 = trunc i64 %p.i64 to i32, !dbg !45
  %call20 = call i32 @__libc_close(i32 %a.i3219), !dbg !45
  %p.i6421 = sext i32 %call20 to i64, !dbg !45
  ret i1 false, !dbg !49

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !49

merge18:                                          ; preds = %else17
  %total_written22 = load i64, ptr %total_written, align 8, !dbg !47
  %add = add i64 %total_written22, %call14, !dbg !47
  store i64 %add, ptr %total_written, align 8, !dbg !47
  br label %while.cond, !dbg !47
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @run_fmt(i32 %0) !dbg !50 {
entry:
  %argc = alloca i64, align 8, !dbg !48
  %p.i64 = sext i32 %0 to i64, !dbg !48
  store i64 %p.i64, ptr %argc, align 8, !dbg !48
  %check_mode = alloca i64, align 8, !dbg !59
  store i64 0, ptr %check_mode, align 8, !dbg !59
    #dbg_declare(ptr %check_mode, !52, !DIExpression(), !60)
  %file_path = alloca ptr, align 8, !dbg !61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %file_path, align 8, !dbg !61
    #dbg_declare(ptr %file_path, !53, !DIExpression(), !62)
  %file_cstr = alloca i64, align 8, !dbg !63
  store i64 0, ptr %file_cstr, align 8, !dbg !63
    #dbg_declare(ptr %file_cstr, !54, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 2, ptr %i, align 8, !dbg !65
    #dbg_declare(ptr %i, !55, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge22, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !67
  %argc2 = load i64, ptr %argc, align 8, !dbg !67
  %lt = icmp slt i64 %i1, %argc2, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !68
  %a.i32 = trunc i64 %i3 to i32, !dbg !68
  %call = call ptr @fmt_make_arg_string(i32 %a.i32), !dbg !68
  %r.i64 = ptrtoint ptr %call to i64, !dbg !68
  %arg = alloca i64, align 8, !dbg !68
  store i64 %r.i64, ptr %arg, align 8, !dbg !68
    #dbg_declare(ptr %arg, !56, !DIExpression(), !69)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !68
  %or.l = trunc i64 %streq to i1, !dbg !68
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !68

while.end:                                        ; preds = %while.cond
  %file_path30 = load ptr, ptr %file_path, align 8, !dbg !70
  %v.i6431 = ptrtoint ptr %file_path30 to i64, !dbg !70
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !70
  %cond33 = trunc i64 %streq32 to i1, !dbg !70
  br i1 %cond33, label %then34, label %else35, !dbg !70

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !68
  br label %or.merge, !dbg !68

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !68
  %cond5 = trunc i64 %or to i1, !dbg !68
  br i1 %cond5, label %then, label %else, !dbg !68

then:                                             ; preds = %or.merge
  store i64 1, ptr %check_mode, align 8, !dbg !71
  %i6 = load i64, ptr %i, align 8, !dbg !72
  %add = add i64 %i6, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72
  br label %while.cond, !dbg !73

else:                                             ; preds = %or.merge
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !73
  %streq7 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !73
  %or.l8 = trunc i64 %streq7 to i1, !dbg !73
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !73

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !73

or.rhs9:                                          ; preds = %merge
  %streq11 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !73
  br label %or.merge10, !dbg !73

or.merge10:                                       ; preds = %or.rhs9, %merge
  %or12 = phi i64 [ 1, %merge ], [ %streq11, %or.rhs9 ], !dbg !73
  %cond13 = trunc i64 %or12 to i1, !dbg !73
  br i1 %cond13, label %then14, label %else15, !dbg !73

then14:                                           ; preds = %or.merge10
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !73
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !73
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !73
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [74 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !73
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !73
  ret void, !dbg !74

else15:                                           ; preds = %or.merge10
  br label %merge16, !dbg !74

merge16:                                          ; preds = %else15
  %file_path17 = load ptr, ptr %file_path, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %file_path17 to i64, !dbg !74
  %streq18 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !74
  %cond19 = trunc i64 %streq18 to i1, !dbg !74
  br i1 %cond19, label %then20, label %else21, !dbg !74

then20:                                           ; preds = %merge16
  %i23 = load i64, ptr %i, align 8, !dbg !75
  %a.i3224 = trunc i64 %i23 to i32, !dbg !75
  %call25 = call ptr @__vela_get_arg_cstr(i32 %a.i3224), !dbg !75
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !75
  store i64 %r.i6426, ptr %file_cstr, align 8, !dbg !75
  store i64 %r.i64, ptr %file_path, align 8, !dbg !76
  br label %merge22, !dbg !76

else21:                                           ; preds = %merge16
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !76
  call void @__libc_exit(i32 1), !dbg !76
  br label %merge22, !dbg !76

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %r.i64, %then20 ], [ 0, %else21 ], !dbg !76
  %i28 = load i64, ptr %i, align 8, !dbg !70
  %add29 = add i64 %i28, 1, !dbg !70
  store i64 %add29, ptr %i, align 8, !dbg !70
  br label %while.cond, !dbg !70

then34:                                           ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !70
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !70
  call void @__libc_exit(i32 1), !dbg !70
  br label %merge36, !dbg !70

else35:                                           ; preds = %while.end
  br label %merge36, !dbg !70

merge36:                                          ; preds = %else35, %then34
  %ifval37 = phi i64 [ 0, %then34 ], [ 0, %else35 ], !dbg !70
  %file_cstr38 = load i64, ptr %file_cstr, align 8, !dbg !77
  %file_path39 = load ptr, ptr %file_path, align 8, !dbg !77
  %v.i6440 = ptrtoint ptr %file_path39 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i6440 to ptr, !dbg !77
  %call41 = call ptr @fmt_read_file(i64 %file_cstr38, ptr %a.ptr), !dbg !77
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !77
  %source = alloca i64, align 8, !dbg !77
  store i64 %r.i6442, ptr %source, align 8, !dbg !77
    #dbg_declare(ptr %source, !57, !DIExpression(), !78)
  %a.ptr43 = inttoptr i64 %r.i6442 to ptr, !dbg !79
  %call44 = call ptr @fmt_format(ptr %a.ptr43), !dbg !79
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !79
  %formatted = alloca i64, align 8, !dbg !79
  store i64 %r.i6445, ptr %formatted, align 8, !dbg !79
    #dbg_declare(ptr %formatted, !58, !DIExpression(), !80)
  %check_mode46 = load i64, ptr %check_mode, align 8, !dbg !79
  %cond47 = trunc i64 %check_mode46 to i1, !dbg !79
  br i1 %cond47, label %then48, label %else49, !dbg !79

then48:                                           ; preds = %merge36
  %a.ptr51 = inttoptr i64 %r.i6442 to ptr, !dbg !79
  %a.ptr52 = inttoptr i64 %r.i6445 to ptr, !dbg !79
  %call53 = call i1 @fmt_changed(ptr %a.ptr51, ptr %a.ptr52), !dbg !79
  %p.i6454 = zext i1 %call53 to i64, !dbg !79
  %cond55 = trunc i64 %p.i6454 to i1, !dbg !79
  br i1 %cond55, label %then56, label %else57, !dbg !79

else49:                                           ; preds = %merge36
  br label %merge50, !dbg !81

merge50:                                          ; preds = %else49
  %a.ptr63 = inttoptr i64 %r.i6442 to ptr, !dbg !81
  %a.ptr64 = inttoptr i64 %r.i6445 to ptr, !dbg !81
  %call65 = call i1 @fmt_changed(ptr %a.ptr63, ptr %a.ptr64), !dbg !81
  %p.i6466 = zext i1 %call65 to i64, !dbg !81
  %cond67 = trunc i64 %p.i6466 to i1, !dbg !81
  br i1 %cond67, label %then68, label %else69, !dbg !81

then56:                                           ; preds = %then48
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !79
  %file_path59 = load ptr, ptr %file_path, align 8, !dbg !79
  %v.i6460 = ptrtoint ptr %file_path59 to i64, !dbg !79
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !79
  call void @eprint(ptr %a.ptr61), !dbg !79
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !79
  call void @__libc_exit(i32 1), !dbg !79
  br label %merge58, !dbg !79

else57:                                           ; preds = %then48
  br label %merge58, !dbg !79

merge58:                                          ; preds = %else57, %then56
  %ifval62 = phi i64 [ 0, %then56 ], [ 0, %else57 ], !dbg !79
  ret void, !dbg !81

then68:                                           ; preds = %merge50
  %file_cstr71 = load i64, ptr %file_cstr, align 8, !dbg !81
  %a.ptr72 = inttoptr i64 %r.i6445 to ptr, !dbg !81
  %call73 = call i1 @fmt_write_file(i64 %file_cstr71, ptr %a.ptr72), !dbg !81
  %p.i6474 = zext i1 %call73 to i64, !dbg !81
  %not.cmp = icmp eq i64 %p.i6474, 0, !dbg !81
  %not = zext i1 %not.cmp to i64, !dbg !81
  %cond75 = trunc i64 %not to i1, !dbg !81
  br i1 %cond75, label %then76, label %else77, !dbg !81

else69:                                           ; preds = %merge50
  br label %merge70, !dbg !81

merge70:                                          ; preds = %else69, %merge78
  %ifval86 = phi i64 [ 0, %merge78 ], [ 0, %else69 ], !dbg !81
  ret void, !dbg !81

then76:                                           ; preds = %then68
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !81
  %file_path79 = load ptr, ptr %file_path, align 8, !dbg !81
  %v.i6480 = ptrtoint ptr %file_path79 to i64, !dbg !81
  %a.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !81
  call void @eprintln(ptr %a.ptr81), !dbg !81
  call void @__libc_exit(i32 1), !dbg !81
  br label %merge78, !dbg !81

else77:                                           ; preds = %then68
  br label %merge78, !dbg !81

merge78:                                          ; preds = %else77, %then76
  %ifval82 = phi i64 [ 0, %then76 ], [ 0, %else77 ], !dbg !81
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !81
  %file_path83 = load ptr, ptr %file_path, align 8, !dbg !81
  %v.i6484 = ptrtoint ptr %file_path83 to i64, !dbg !81
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !81
  call void @eprintln(ptr %a.ptr85), !dbg !81
  br label %merge70, !dbg !81
}

declare i64 @str_eq(ptr, ptr)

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
!10 = !DILocation(line: 23, scope: !2)
!11 = !DILocation(line: 24, column: 5, scope: !2)
!12 = !DILocation(line: 24, scope: !2)
!13 = !DILocation(line: 25, column: 5, scope: !2)
!14 = distinct !DISubprogram(name: "fmt_read_file", linkageName: "fmt_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !17, !18, !19}
!16 = !DILocalVariable(name: "fd", scope: !14, file: !1, line: 29, type: !7)
!17 = !DILocalVariable(name: "size", scope: !14, file: !1, line: 34, type: !7)
!18 = !DILocalVariable(name: "buf", scope: !14, file: !1, line: 40, type: !7)
!19 = !DILocalVariable(name: "bytes_read", scope: !14, file: !1, line: 46, type: !7)
!20 = !DILocation(line: 29, column: 5, scope: !14)
!21 = !DILocation(line: 29, scope: !14)
!22 = !DILocation(line: 34, column: 5, scope: !14)
!23 = !DILocation(line: 34, scope: !14)
!24 = !DILocation(line: 38, column: 9, scope: !14)
!25 = !DILocation(line: 40, column: 5, scope: !14)
!26 = !DILocation(line: 40, scope: !14)
!27 = !DILocation(line: 46, column: 5, scope: !14)
!28 = !DILocation(line: 46, scope: !14)
!29 = !DILocation(line: 52, column: 25, scope: !14)
!30 = !DILocation(line: 53, column: 5, scope: !14)
!31 = distinct !DISubprogram(name: "fmt_write_file", linkageName: "fmt_write_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35, !36}
!33 = !DILocalVariable(name: "fd", scope: !31, file: !1, line: 58, type: !7)
!34 = !DILocalVariable(name: "clen", scope: !31, file: !1, line: 60, type: !7)
!35 = !DILocalVariable(name: "total_written", scope: !31, file: !1, line: 62, type: !7)
!36 = !DILocalVariable(name: "written", scope: !31, file: !1, line: 64, type: !7)
!37 = !DILocation(line: 58, column: 5, scope: !31)
!38 = !DILocation(line: 58, scope: !31)
!39 = !DILocation(line: 59, column: 17, scope: !31)
!40 = !DILocation(line: 60, column: 5, scope: !31)
!41 = !DILocation(line: 60, scope: !31)
!42 = !DILocation(line: 62, column: 5, scope: !31)
!43 = !DILocation(line: 62, scope: !31)
!44 = !DILocation(line: 63, column: 5, scope: !31)
!45 = !DILocation(line: 64, column: 9, scope: !31)
!46 = !DILocation(line: 64, scope: !31)
!47 = !DILocation(line: 69, column: 23, scope: !31)
!48 = !DILocation(line: 72, column: 5, scope: !31)
!49 = !DILocation(line: 67, column: 13, scope: !31)
!50 = distinct !DISubprogram(name: "run_fmt", linkageName: "run_fmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56, !57, !58}
!52 = !DILocalVariable(name: "check_mode", scope: !50, file: !1, line: 76, type: !7)
!53 = !DILocalVariable(name: "file_path", scope: !50, file: !1, line: 77, type: !7)
!54 = !DILocalVariable(name: "file_cstr", scope: !50, file: !1, line: 78, type: !7)
!55 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 80, type: !7)
!56 = !DILocalVariable(name: "arg", scope: !50, file: !1, line: 82, type: !7)
!57 = !DILocalVariable(name: "source", scope: !50, file: !1, line: 112, type: !7)
!58 = !DILocalVariable(name: "formatted", scope: !50, file: !1, line: 113, type: !7)
!59 = !DILocation(line: 76, column: 5, scope: !50)
!60 = !DILocation(line: 76, scope: !50)
!61 = !DILocation(line: 77, column: 5, scope: !50)
!62 = !DILocation(line: 77, scope: !50)
!63 = !DILocation(line: 78, column: 5, scope: !50)
!64 = !DILocation(line: 78, scope: !50)
!65 = !DILocation(line: 80, column: 5, scope: !50)
!66 = !DILocation(line: 80, scope: !50)
!67 = !DILocation(line: 81, column: 5, scope: !50)
!68 = !DILocation(line: 82, column: 9, scope: !50)
!69 = !DILocation(line: 82, scope: !50)
!70 = !DILocation(line: 103, column: 11, scope: !50)
!71 = !DILocation(line: 84, column: 24, scope: !50)
!72 = !DILocation(line: 85, column: 15, scope: !50)
!73 = !DILocation(line: 86, column: 13, scope: !50)
!74 = !DILocation(line: 94, column: 13, scope: !50)
!75 = !DILocation(line: 97, column: 23, scope: !50)
!76 = !DILocation(line: 98, column: 23, scope: !50)
!77 = !DILocation(line: 112, column: 5, scope: !50)
!78 = !DILocation(line: 112, scope: !50)
!79 = !DILocation(line: 113, column: 5, scope: !50)
!80 = !DILocation(line: 113, scope: !50)
!81 = !DILocation(line: 122, column: 9, scope: !50)

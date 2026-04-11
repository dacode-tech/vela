; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_cli.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela mod <command> [options]\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Commands:\00" }>
@.vstr.6 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"  init [name]     Create a new vela.mod manifest\00" }>
@.vstr.7 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"  add <dep>       Add a dependency (e.g., @ns/pkg@1.0.0)\00" }>
@.vstr.8 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"  tidy            Remove unused dependencies (not yet implemented)\00" }>
@.vstr.9 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"  vendor          Vendor dependencies locally (not yet implemented)\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Examples:\00" }>
@.vstr.12 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"  vela mod init myproject\00" }>
@.vstr.13 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"  vela mod add @vela/http@0.9.0\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"init\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"add\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tidy\00" }>
@.vstr.17 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"vela mod tidy: not yet implemented (requires import analysis)\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vendor\00" }>
@.vstr.19 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"vela mod vendor: not yet implemented (requires network support)\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.22 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela mod: unknown command: \00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"myproject\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.25 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela mod init: vela.mod already exists\00" }>
@.vstr.26 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela mod init: error: could not write vela.mod\00" }>
@.vstr.27 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"created vela.mod for \00" }>
@.vstr.28 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela mod add: missing dependency argument\00" }>
@.vstr.29 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela mod add @ns/pkg@version\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela mod add: invalid dependency name\00" }>
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela mod add: no vela.mod found (run 'vela mod init' first)\00" }>
@.vstr.36 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela mod add: dependency already exists: \00" }>
@.vstr.37 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela mod add: error: could not write vela.mod\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"added \00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @print(ptr)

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

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare i32 @mod_create_file(i64)

declare i32 @mod_create_file_excl(i64)

declare ptr @mod_init(ptr)

declare ptr @mod_add(ptr, ptr, ptr)

define internal ptr @scat(ptr %0, ptr %1) !dbg !2 {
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

define internal ptr @mod_make_arg(i32 %0) !dbg !6 {
entry:
  %i = alloca i64, align 8, !dbg !5
  %p.i64 = sext i32 %0 to i64, !dbg !5
  store i64 %p.i64, ptr %i, align 8, !dbg !5
  %i1 = load i64, ptr %i, align 8, !dbg !11
  %a.i32 = trunc i64 %i1 to i32, !dbg !11
  %call = call ptr @__vela_get_arg_cstr(i32 %a.i32), !dbg !11
  %r.i64 = ptrtoint ptr %call to i64, !dbg !11
  %cstr = alloca i64, align 8, !dbg !11
  store i64 %r.i64, ptr %cstr, align 8, !dbg !11
    #dbg_declare(ptr %cstr, !8, !DIExpression(), !12)
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !13
  %call2 = call i64 @__libc_strlen(ptr %a.ptr), !dbg !13
  %slen = alloca i64, align 8, !dbg !13
  store i64 %call2, ptr %slen, align 8, !dbg !13
    #dbg_declare(ptr %slen, !10, !DIExpression(), !14)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.i64, i64 %call2), !dbg !15
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define internal ptr @mod_read_file(i64 %0) !dbg !16 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %path_cstr, align 8, !dbg !15
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !22
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !22
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !22
  %p.i64 = sext i32 %call to i64, !dbg !22
  %fd = alloca i64, align 8, !dbg !22
  store i64 %p.i64, ptr %fd, align 8, !dbg !22
    #dbg_declare(ptr %fd, !18, !DIExpression(), !23)
  %lt = icmp slt i64 %p.i64, 0, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !25
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !25
  %size = alloca i64, align 8, !dbg !25
  store i64 %call2, ptr %size, align 8, !dbg !25
    #dbg_declare(ptr %size, !19, !DIExpression(), !26)
  %a.i323 = trunc i64 %p.i64 to i32, !dbg !25
  %call4 = call i64 @__libc_lseek(i32 %a.i323, i64 0, i32 0), !dbg !25
  %le = icmp sle i64 %call2, 0, !dbg !25
  %le.i64 = zext i1 %le to i64, !dbg !25
  %cond5 = trunc i64 %le.i64 to i1, !dbg !25
  br i1 %cond5, label %then6, label %else7, !dbg !25

then6:                                            ; preds = %merge
  %a.i329 = trunc i64 %p.i64 to i32, !dbg !25
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !25
  %p.i6411 = sext i32 %call10 to i64, !dbg !25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !27

else7:                                            ; preds = %merge
  br label %merge8, !dbg !27

merge8:                                           ; preds = %else7
  %add = add i64 %call2, 1, !dbg !28
  %call12 = call ptr @__vela_page_alloc(i64 %add), !dbg !28
  %r.i64 = ptrtoint ptr %call12 to i64, !dbg !28
  %buf = alloca i64, align 8, !dbg !28
  store i64 %r.i64, ptr %buf, align 8, !dbg !28
    #dbg_declare(ptr %buf, !20, !DIExpression(), !29)
  %eq = icmp eq i64 %r.i64, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond13, label %then14, label %else15, !dbg !28

then14:                                           ; preds = %merge8
  %a.i3217 = trunc i64 %p.i64 to i32, !dbg !28
  %call18 = call i32 @__libc_close(i32 %a.i3217), !dbg !28
  %p.i6419 = sext i32 %call18 to i64, !dbg !28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !30

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !30

merge16:                                          ; preds = %else15
  %a.i3220 = trunc i64 %p.i64 to i32, !dbg !31
  %a.ptr21 = inttoptr i64 %r.i64 to ptr, !dbg !31
  %call22 = call i64 @__libc_read(i32 %a.i3220, ptr %a.ptr21, i64 %call2), !dbg !31
  %bytes_read = alloca i64, align 8, !dbg !31
  store i64 %call22, ptr %bytes_read, align 8, !dbg !31
    #dbg_declare(ptr %bytes_read, !21, !DIExpression(), !32)
  %a.i3223 = trunc i64 %p.i64 to i32, !dbg !31
  %call24 = call i32 @__libc_close(i32 %a.i3223), !dbg !31
  %p.i6425 = sext i32 %call24 to i64, !dbg !31
  %lt26 = icmp slt i64 %call22, 0, !dbg !33
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !33
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !33
  br i1 %cond28, label %then29, label %else30, !dbg !33

then29:                                           ; preds = %merge16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !34

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !34

merge31:                                          ; preds = %else30
  %add32 = add i64 %r.i64, %call22, !dbg !34
  %mul = mul i64 0, %add32, !dbg !34
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.i64, i64 %call22), !dbg !35
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

define internal i1 @mod_write_file(i64 %0, ptr %1) !dbg !36 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %path_cstr, align 8, !dbg !35
  %content = alloca ptr, align 8, !dbg !35
  store ptr %1, ptr %content, align 8, !dbg !35
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !42
  %call = call i32 @mod_create_file(i64 %path_cstr1), !dbg !42
  %p.i64 = sext i32 %call to i64, !dbg !42
  %fd = alloca i64, align 8, !dbg !42
  store i64 %p.i64, ptr %fd, align 8, !dbg !42
    #dbg_declare(ptr %fd, !38, !DIExpression(), !43)
  %lt = icmp slt i64 %p.i64, 0, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i1 false, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %content2 = load ptr, ptr %content, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !45
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %call3 = call i64 @__libc_strlen(ptr %a.ptr), !dbg !45
  %clen = alloca i64, align 8, !dbg !45
  store i64 %call3, ptr %clen, align 8, !dbg !45
    #dbg_declare(ptr %clen, !39, !DIExpression(), !46)
  %total_written = alloca i64, align 8, !dbg !47
  store i64 0, ptr %total_written, align 8, !dbg !47
    #dbg_declare(ptr %total_written, !40, !DIExpression(), !48)
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %merge17, %merge
  %total_written4 = load i64, ptr %total_written, align 8, !dbg !49
  %lt5 = icmp slt i64 %total_written4, %call3, !dbg !49
  %lt.i646 = zext i1 %lt5 to i64, !dbg !49
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !49
  br i1 %cond7, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %content8 = load ptr, ptr %content, align 8, !dbg !50
  %v.i649 = ptrtoint ptr %content8 to i64, !dbg !50
  %total_written10 = load i64, ptr %total_written, align 8, !dbg !50
  %concat = call ptr @__vela_string_concat(i64 %v.i649, i64 %total_written10), !dbg !50
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !50
  %total_written11 = load i64, ptr %total_written, align 8, !dbg !50
  %sub = sub i64 %call3, %total_written11, !dbg !50
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !50
  %a.ptr12 = inttoptr i64 %concat.i64 to ptr, !dbg !50
  %call13 = call i64 @__libc_write(i32 %a.i32, ptr %a.ptr12, i64 %sub), !dbg !50
  %written = alloca i64, align 8, !dbg !50
  store i64 %call13, ptr %written, align 8, !dbg !50
    #dbg_declare(ptr %written, !41, !DIExpression(), !51)
  %le = icmp sle i64 %call13, 0, !dbg !50
  %le.i64 = zext i1 %le to i64, !dbg !50
  %cond14 = trunc i64 %le.i64 to i1, !dbg !50
  br i1 %cond14, label %then15, label %else16, !dbg !50

while.end:                                        ; preds = %while.cond
  %a.i3222 = trunc i64 %p.i64 to i32, !dbg !52
  %call23 = call i32 @__libc_close(i32 %a.i3222), !dbg !52
  %p.i6424 = sext i32 %call23 to i64, !dbg !52
  ret i1 true, !dbg !53

then15:                                           ; preds = %while.body
  %a.i3218 = trunc i64 %p.i64 to i32, !dbg !50
  %call19 = call i32 @__libc_close(i32 %a.i3218), !dbg !50
  %p.i6420 = sext i32 %call19 to i64, !dbg !50
  ret i1 false, !dbg !54

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !54

merge17:                                          ; preds = %else16
  %total_written21 = load i64, ptr %total_written, align 8, !dbg !52
  %add = add i64 %total_written21, %call13, !dbg !52
  store i64 %add, ptr %total_written, align 8, !dbg !52
  br label %while.cond, !dbg !52
}

define internal i32 @mod_write_new_file(i64 %0, ptr %1) !dbg !55 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %path_cstr, align 8, !dbg !53
  %content = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %content, align 8, !dbg !53
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !61
  %call = call i32 @mod_create_file_excl(i64 %path_cstr1), !dbg !61
  %p.i64 = sext i32 %call to i64, !dbg !61
  %fd = alloca i64, align 8, !dbg !61
  store i64 %p.i64, ptr %fd, align 8, !dbg !61
    #dbg_declare(ptr %fd, !57, !DIExpression(), !62)
  %lt = icmp slt i64 %p.i64, 0, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i32 -1, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %content2 = load ptr, ptr %content, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !64
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %call3 = call i64 @__libc_strlen(ptr %a.ptr), !dbg !64
  %clen = alloca i64, align 8, !dbg !64
  store i64 %call3, ptr %clen, align 8, !dbg !64
    #dbg_declare(ptr %clen, !58, !DIExpression(), !65)
  %total_written = alloca i64, align 8, !dbg !66
  store i64 0, ptr %total_written, align 8, !dbg !66
    #dbg_declare(ptr %total_written, !59, !DIExpression(), !67)
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %merge17, %merge
  %total_written4 = load i64, ptr %total_written, align 8, !dbg !68
  %lt5 = icmp slt i64 %total_written4, %call3, !dbg !68
  %lt.i646 = zext i1 %lt5 to i64, !dbg !68
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !68
  br i1 %cond7, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %content8 = load ptr, ptr %content, align 8, !dbg !69
  %v.i649 = ptrtoint ptr %content8 to i64, !dbg !69
  %total_written10 = load i64, ptr %total_written, align 8, !dbg !69
  %concat = call ptr @__vela_string_concat(i64 %v.i649, i64 %total_written10), !dbg !69
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !69
  %total_written11 = load i64, ptr %total_written, align 8, !dbg !69
  %sub = sub i64 %call3, %total_written11, !dbg !69
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !69
  %a.ptr12 = inttoptr i64 %concat.i64 to ptr, !dbg !69
  %call13 = call i64 @__libc_write(i32 %a.i32, ptr %a.ptr12, i64 %sub), !dbg !69
  %written = alloca i64, align 8, !dbg !69
  store i64 %call13, ptr %written, align 8, !dbg !69
    #dbg_declare(ptr %written, !60, !DIExpression(), !70)
  %le = icmp sle i64 %call13, 0, !dbg !69
  %le.i64 = zext i1 %le to i64, !dbg !69
  %cond14 = trunc i64 %le.i64 to i1, !dbg !69
  br i1 %cond14, label %then15, label %else16, !dbg !69

while.end:                                        ; preds = %while.cond
  %a.i3222 = trunc i64 %p.i64 to i32, !dbg !71
  %call23 = call i32 @__libc_close(i32 %a.i3222), !dbg !71
  %p.i6424 = sext i32 %call23 to i64, !dbg !71
  ret i32 0, !dbg !72

then15:                                           ; preds = %while.body
  %a.i3218 = trunc i64 %p.i64 to i32, !dbg !69
  %call19 = call i32 @__libc_close(i32 %a.i3218), !dbg !69
  %p.i6420 = sext i32 %call19 to i64, !dbg !69
  ret i32 -2, !dbg !73

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !73

merge17:                                          ; preds = %else16
  %total_written21 = load i64, ptr %total_written, align 8, !dbg !71
  %add = add i64 %total_written21, %call13, !dbg !71
  store i64 %add, ptr %total_written, align 8, !dbg !71
  br label %while.cond, !dbg !71
}

define internal i1 @mod_file_exists(i64 %0) !dbg !74 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %path_cstr, align 8, !dbg !72
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !77
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !77
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !77
  %p.i64 = sext i32 %call to i64, !dbg !77
  %fd = alloca i64, align 8, !dbg !77
  store i64 %p.i64, ptr %fd, align 8, !dbg !77
    #dbg_declare(ptr %fd, !76, !DIExpression(), !78)
  %lt = icmp slt i64 %p.i64, 0, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i1 false, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !79
  %call2 = call i32 @__libc_close(i32 %a.i32), !dbg !79
  %p.i643 = sext i32 %call2 to i64, !dbg !79
  ret i1 true, !dbg !80
}

define internal i64 @mod_cstr_path(ptr %0) !dbg !81 {
entry:
  %s = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %s, align 8, !dbg !80
  %s1 = load ptr, ptr %s, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !82
  ret i64 %v.i64, !dbg !82
}

define internal void @print_mod_help() !dbg !83 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !82
  %call = call ptr @fmt_newline_str(), !dbg !86
  %r.i64 = ptrtoint ptr %call to i64, !dbg !86
  %nl = alloca i64, align 8, !dbg !86
  store i64 %r.i64, ptr %nl, align 8, !dbg !86
    #dbg_declare(ptr %nl, !85, !DIExpression(), !87)
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !86
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !86
  ret void, !dbg !86
}

define void @run_mod(i32 %0) !dbg !88 {
entry:
  %argc = alloca i64, align 8, !dbg !86
  %p.i64 = sext i32 %0 to i64, !dbg !86
  store i64 %p.i64, ptr %argc, align 8, !dbg !86
  %argc1 = load i64, ptr %argc, align 8, !dbg !86
  %lt = icmp slt i64 %argc1, 3, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  call void @print_mod_help(), !dbg !86
  ret void, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %call = call ptr @mod_make_arg(i32 2), !dbg !92
  %r.i64 = ptrtoint ptr %call to i64, !dbg !92
  %subcmd = alloca i64, align 8, !dbg !92
  store i64 %r.i64, ptr %subcmd, align 8, !dbg !92
    #dbg_declare(ptr %subcmd, !90, !DIExpression(), !93)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !92
  %cond2 = trunc i64 %streq to i1, !dbg !92
  br i1 %cond2, label %then3, label %else4, !dbg !92

then3:                                            ; preds = %merge
  %argc6 = load i64, ptr %argc, align 8, !dbg !92
  %a.i32 = trunc i64 %argc6 to i32, !dbg !92
  call void @run_mod_init(i32 %a.i32), !dbg !92
  ret void, !dbg !94

else4:                                            ; preds = %merge
  br label %merge5, !dbg !94

merge5:                                           ; preds = %else4
  %streq7 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !94
  %cond8 = trunc i64 %streq7 to i1, !dbg !94
  br i1 %cond8, label %then9, label %else10, !dbg !94

then9:                                            ; preds = %merge5
  %argc12 = load i64, ptr %argc, align 8, !dbg !94
  %a.i3213 = trunc i64 %argc12 to i32, !dbg !94
  call void @run_mod_add(i32 %a.i3213), !dbg !94
  ret void, !dbg !95

else10:                                           ; preds = %merge5
  br label %merge11, !dbg !95

merge11:                                          ; preds = %else10
  %streq14 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !95
  %cond15 = trunc i64 %streq14 to i1, !dbg !95
  br i1 %cond15, label %then16, label %else17, !dbg !95

then16:                                           ; preds = %merge11
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !95
  call void @__libc_exit(i32 1), !dbg !95
  br label %merge18, !dbg !95

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !95

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 0, %then16 ], [ 0, %else17 ], !dbg !95
  %streq19 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !95
  %cond20 = trunc i64 %streq19 to i1, !dbg !95
  br i1 %cond20, label %then21, label %else22, !dbg !95

then21:                                           ; preds = %merge18
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !95
  call void @__libc_exit(i32 1), !dbg !95
  br label %merge23, !dbg !95

else22:                                           ; preds = %merge18
  br label %merge23, !dbg !95

merge23:                                          ; preds = %else22, %then21
  %ifval24 = phi i64 [ 0, %then21 ], [ 0, %else22 ], !dbg !95
  %streq25 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !95
  %or.l = trunc i64 %streq25 to i1, !dbg !95
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !95

or.rhs:                                           ; preds = %merge23
  %streq26 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !95
  br label %or.merge, !dbg !95

or.merge:                                         ; preds = %or.rhs, %merge23
  %or = phi i64 [ 1, %merge23 ], [ %streq26, %or.rhs ], !dbg !95
  %cond27 = trunc i64 %or to i1, !dbg !95
  br i1 %cond27, label %then28, label %else29, !dbg !95

then28:                                           ; preds = %or.merge
  call void @print_mod_help(), !dbg !95
  ret void, !dbg !96

else29:                                           ; preds = %or.merge
  br label %merge30, !dbg !96

merge30:                                          ; preds = %else29
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !96
  call void @eprintln(ptr %a.ptr), !dbg !96
  call void @print_mod_help(), !dbg !96
  call void @__libc_exit(i32 1), !dbg !96
  ret void, !dbg !96
}

declare i64 @str_eq(ptr, ptr)

define internal void @run_mod_init(i32 %0) !dbg !97 {
entry:
  %argc = alloca i64, align 8, !dbg !96
  %p.i64 = sext i32 %0 to i64, !dbg !96
  store i64 %p.i64, ptr %argc, align 8, !dbg !96
  %name = alloca ptr, align 8, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !104
    #dbg_declare(ptr %name, !99, !DIExpression(), !105)
  %argc1 = load i64, ptr %argc, align 8, !dbg !104
  %gt = icmp sgt i64 %argc1, 3, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  %call = call ptr @mod_make_arg(i32 3), !dbg !106
  %r.i64 = ptrtoint ptr %call to i64, !dbg !106
  store i64 %r.i64, ptr %name, align 8, !dbg !106
  br label %merge, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i64, %then ], [ 0, %else ], !dbg !106
  %path_str = alloca i64, align 8, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %path_str, align 8, !dbg !107
    #dbg_declare(ptr %path_str, !100, !DIExpression(), !108)
  %call2 = call i64 @mod_cstr_path(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !109
  %path_cstr = alloca i64, align 8, !dbg !109
  store i64 %call2, ptr %path_cstr, align 8, !dbg !109
    #dbg_declare(ptr %path_cstr, !101, !DIExpression(), !110)
  %name3 = load ptr, ptr %name, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !111
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %call4 = call ptr @mod_init(ptr %a.ptr), !dbg !111
  %r.i645 = ptrtoint ptr %call4 to i64, !dbg !111
  %content = alloca i64, align 8, !dbg !111
  store i64 %r.i645, ptr %content, align 8, !dbg !111
    #dbg_declare(ptr %content, !102, !DIExpression(), !112)
  %a.ptr6 = inttoptr i64 %r.i645 to ptr, !dbg !113
  %call7 = call i32 @mod_write_new_file(i64 %call2, ptr %a.ptr6), !dbg !113
  %p.i648 = sext i32 %call7 to i64, !dbg !113
  %rc = alloca i64, align 8, !dbg !113
  store i64 %p.i648, ptr %rc, align 8, !dbg !113
    #dbg_declare(ptr %rc, !103, !DIExpression(), !114)
  %eq = icmp eq i64 %p.i648, -1, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond9, label %then10, label %else11, !dbg !113

then10:                                           ; preds = %merge
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !113
  call void @__libc_exit(i32 1), !dbg !113
  br label %merge12, !dbg !113

else11:                                           ; preds = %merge
  br label %merge12, !dbg !113

merge12:                                          ; preds = %else11, %then10
  %ifval13 = phi i64 [ 0, %then10 ], [ 0, %else11 ], !dbg !113
  %eq14 = icmp eq i64 %p.i648, -2, !dbg !113
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !113
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !113
  br i1 %cond16, label %then17, label %else18, !dbg !113

then17:                                           ; preds = %merge12
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !113
  call void @__libc_exit(i32 1), !dbg !113
  br label %merge19, !dbg !113

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !113

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !113
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !113
  %name21 = load ptr, ptr %name, align 8, !dbg !113
  %v.i6422 = ptrtoint ptr %name21 to i64, !dbg !113
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !113
  call void @eprintln(ptr %a.ptr23), !dbg !113
  ret void, !dbg !113
}

define internal void @run_mod_add(i32 %0) !dbg !115 {
entry:
  %argc = alloca i64, align 8, !dbg !113
  %p.i64 = sext i32 %0 to i64, !dbg !113
  store i64 %p.i64, ptr %argc, align 8, !dbg !113
  %argc1 = load i64, ptr %argc, align 8, !dbg !113
  %lt = icmp slt i64 %argc1, 4, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !113
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !113
  call void @__libc_exit(i32 1), !dbg !113
  br label %merge, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !113
  %call = call ptr @mod_make_arg(i32 3), !dbg !126
  %r.i64 = ptrtoint ptr %call to i64, !dbg !126
  %dep_arg = alloca i64, align 8, !dbg !126
  store i64 %r.i64, ptr %dep_arg, align 8, !dbg !126
    #dbg_declare(ptr %dep_arg, !117, !DIExpression(), !127)
  %dep_name = alloca ptr, align 8, !dbg !128
  store i64 %r.i64, ptr %dep_name, align 8, !dbg !128
    #dbg_declare(ptr %dep_name, !118, !DIExpression(), !129)
  %dep_version = alloca ptr, align 8, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %dep_version, align 8, !dbg !130
    #dbg_declare(ptr %dep_version, !119, !DIExpression(), !131)
  %at_pos = alloca i64, align 8, !dbg !132
  store i64 -1, ptr %at_pos, align 8, !dbg !132
    #dbg_declare(ptr %at_pos, !120, !DIExpression(), !133)
  %i = alloca i64, align 8, !dbg !134
  store i64 1, ptr %i, align 8, !dbg !134
    #dbg_declare(ptr %i, !121, !DIExpression(), !135)
  br label %while.cond, !dbg !136

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !136
  %call3 = call i64 @len(i64 %r.i64), !dbg !136
  %lt4 = icmp slt i64 %i2, %call3, !dbg !136
  %lt.i645 = zext i1 %lt4 to i64, !dbg !136
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !136
  br i1 %cond6, label %while.body, label %while.end, !dbg !136

while.body:                                       ; preds = %while.cond
  %i7 = load i64, ptr %i, align 8, !dbg !136
  %chr = call i64 @byte_at(i64 %r.i64, i64 %i7), !dbg !136
  %eq = icmp eq i64 %chr, 64, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond8, label %then9, label %else10, !dbg !136

while.end:                                        ; preds = %while.cond
  %at_pos15 = load i64, ptr %at_pos, align 8, !dbg !137
  %gt = icmp sgt i64 %at_pos15, 0, !dbg !137
  %gt.i64 = zext i1 %gt to i64, !dbg !137
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !137
  br i1 %cond16, label %then17, label %else18, !dbg !137

then9:                                            ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !138
  store i64 %i12, ptr %at_pos, align 8, !dbg !138
  br label %merge11, !dbg !138

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !138

merge11:                                          ; preds = %else10, %then9
  %ifval13 = phi i64 [ %i12, %then9 ], [ 0, %else10 ], !dbg !138
  %i14 = load i64, ptr %i, align 8, !dbg !137
  %add = add i64 %i14, 1, !dbg !137
  store i64 %add, ptr %i, align 8, !dbg !137
  br label %while.cond, !dbg !137

then17:                                           ; preds = %while.end
  %at_pos20 = load i64, ptr %at_pos, align 8, !dbg !139
  %call21 = call ptr @slice(i64 %r.i64, i64 0, i64 %at_pos20), !dbg !139
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !139
  store i64 %r.i6422, ptr %dep_name, align 8, !dbg !139
  %at_pos23 = load i64, ptr %at_pos, align 8, !dbg !140
  %add24 = add i64 %at_pos23, 1, !dbg !140
  %call25 = call i64 @len(i64 %r.i64), !dbg !140
  %call26 = call ptr @slice(i64 %r.i64, i64 %add24, i64 %call25), !dbg !140
  %r.i6427 = ptrtoint ptr %call26 to i64, !dbg !140
  store i64 %r.i6427, ptr %dep_version, align 8, !dbg !140
  br label %merge19, !dbg !140

else18:                                           ; preds = %while.end
  br label %merge19, !dbg !140

merge19:                                          ; preds = %else18, %then17
  %ifval28 = phi i64 [ %r.i6427, %then17 ], [ 0, %else18 ], !dbg !140
  %dep_name29 = load ptr, ptr %dep_name, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %dep_name29 to i64, !dbg !140
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !140
  %cond30 = trunc i64 %streq to i1, !dbg !140
  br i1 %cond30, label %then31, label %else32, !dbg !140

then31:                                           ; preds = %merge19
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !140
  call void @__libc_exit(i32 1), !dbg !140
  br label %merge33, !dbg !140

else32:                                           ; preds = %merge19
  br label %merge33, !dbg !140

merge33:                                          ; preds = %else32, %then31
  %ifval34 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !140
  %path_str = alloca i64, align 8, !dbg !141
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %path_str, align 8, !dbg !141
    #dbg_declare(ptr %path_str, !122, !DIExpression(), !142)
  %call35 = call i64 @mod_cstr_path(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !143
  %path_cstr = alloca i64, align 8, !dbg !143
  store i64 %call35, ptr %path_cstr, align 8, !dbg !143
    #dbg_declare(ptr %path_cstr, !123, !DIExpression(), !144)
  %call36 = call ptr @mod_read_file(i64 %call35), !dbg !145
  %r.i6437 = ptrtoint ptr %call36 to i64, !dbg !145
  %existing = alloca i64, align 8, !dbg !145
  store i64 %r.i6437, ptr %existing, align 8, !dbg !145
    #dbg_declare(ptr %existing, !124, !DIExpression(), !146)
  %streq38 = call i64 @str_eq(i64 %r.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !145
  %cond39 = trunc i64 %streq38 to i1, !dbg !145
  br i1 %cond39, label %then40, label %else41, !dbg !145

then40:                                           ; preds = %merge33
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !145
  call void @__libc_exit(i32 1), !dbg !145
  br label %merge42, !dbg !145

else41:                                           ; preds = %merge33
  br label %merge42, !dbg !145

merge42:                                          ; preds = %else41, %then40
  %ifval43 = phi i64 [ 0, %then40 ], [ 0, %else41 ], !dbg !145
  %dep_name44 = load ptr, ptr %dep_name, align 8, !dbg !145
  %v.i6445 = ptrtoint ptr %dep_name44 to i64, !dbg !145
  %a.ptr = inttoptr i64 %r.i6437 to ptr, !dbg !145
  %a.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !145
  %call47 = call i1 @mod_has_dep(ptr %a.ptr, ptr %a.ptr46), !dbg !145
  %p.i6448 = zext i1 %call47 to i64, !dbg !145
  %cond49 = trunc i64 %p.i6448 to i1, !dbg !145
  br i1 %cond49, label %then50, label %else51, !dbg !145

then50:                                           ; preds = %merge42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !145
  %dep_name53 = load ptr, ptr %dep_name, align 8, !dbg !145
  %v.i6454 = ptrtoint ptr %dep_name53 to i64, !dbg !145
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !145
  call void @eprintln(ptr %a.ptr55), !dbg !145
  call void @__libc_exit(i32 1), !dbg !145
  br label %merge52, !dbg !145

else51:                                           ; preds = %merge42
  br label %merge52, !dbg !145

merge52:                                          ; preds = %else51, %then50
  %ifval56 = phi i64 [ 0, %then50 ], [ 0, %else51 ], !dbg !145
  %dep_name57 = load ptr, ptr %dep_name, align 8, !dbg !147
  %v.i6458 = ptrtoint ptr %dep_name57 to i64, !dbg !147
  %dep_version59 = load ptr, ptr %dep_version, align 8, !dbg !147
  %v.i6460 = ptrtoint ptr %dep_version59 to i64, !dbg !147
  %a.ptr61 = inttoptr i64 %r.i6437 to ptr, !dbg !147
  %a.ptr62 = inttoptr i64 %v.i6458 to ptr, !dbg !147
  %a.ptr63 = inttoptr i64 %v.i6460 to ptr, !dbg !147
  %call64 = call ptr @mod_add(ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63), !dbg !147
  %r.i6465 = ptrtoint ptr %call64 to i64, !dbg !147
  %updated = alloca i64, align 8, !dbg !147
  store i64 %r.i6465, ptr %updated, align 8, !dbg !147
    #dbg_declare(ptr %updated, !125, !DIExpression(), !148)
  %a.ptr66 = inttoptr i64 %r.i6465 to ptr, !dbg !147
  %call67 = call i1 @mod_write_file(i64 %call35, ptr %a.ptr66), !dbg !147
  %p.i6468 = zext i1 %call67 to i64, !dbg !147
  %not.cmp = icmp eq i64 %p.i6468, 0, !dbg !147
  %not = zext i1 %not.cmp to i64, !dbg !147
  %cond69 = trunc i64 %not to i1, !dbg !147
  br i1 %cond69, label %then70, label %else71, !dbg !147

then70:                                           ; preds = %merge52
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !147
  call void @__libc_exit(i32 1), !dbg !147
  br label %merge72, !dbg !147

else71:                                           ; preds = %merge52
  br label %merge72, !dbg !147

merge72:                                          ; preds = %else71, %then70
  %ifval73 = phi i64 [ 0, %then70 ], [ 0, %else71 ], !dbg !147
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %dep_version74 = load ptr, ptr %dep_version, align 8, !dbg !147
  %v.i6475 = ptrtoint ptr %dep_version74 to i64, !dbg !147
  %streq76 = call i64 @str_eq(i64 %v.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !147
  %strne.cmp = icmp eq i64 %streq76, 0, !dbg !147
  %strne = zext i1 %strne.cmp to i64, !dbg !147
  %cond77 = trunc i64 %strne to i1, !dbg !147
  br i1 %cond77, label %then78, label %else79, !dbg !147

then78:                                           ; preds = %merge72
  %dep_name81 = load ptr, ptr %dep_name, align 8, !dbg !147
  %v.i6482 = ptrtoint ptr %dep_name81 to i64, !dbg !147
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !147
  call void @eprint(ptr %a.ptr83), !dbg !147
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %dep_version84 = load ptr, ptr %dep_version, align 8, !dbg !147
  %v.i6485 = ptrtoint ptr %dep_version84 to i64, !dbg !147
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !147
  call void @eprintln(ptr %a.ptr86), !dbg !147
  br label %merge80, !dbg !147

else79:                                           ; preds = %merge72
  %dep_name87 = load ptr, ptr %dep_name, align 8, !dbg !147
  %v.i6488 = ptrtoint ptr %dep_name87 to i64, !dbg !147
  %a.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !147
  call void @eprintln(ptr %a.ptr89), !dbg !147
  br label %merge80, !dbg !147

merge80:                                          ; preds = %else79, %then78
  %ifval90 = phi i64 [ 0, %then78 ], [ 0, %else79 ], !dbg !147
  ret void, !dbg !147
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define internal i1 @mod_has_dep(ptr %0, ptr %1) !dbg !149 {
entry:
  %content = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %content, align 8, !dbg !147
  %dep_name = alloca ptr, align 8, !dbg !147
  store ptr %1, ptr %dep_name, align 8, !dbg !147
  %dep_name1 = load ptr, ptr %dep_name, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %dep_name1 to i64, !dbg !158
  %call = call i64 @len(i64 %v.i64), !dbg !158
  %nlen = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %nlen, align 8, !dbg !158
    #dbg_declare(ptr %nlen, !151, !DIExpression(), !159)
  %content2 = load ptr, ptr %content, align 8, !dbg !160
  %v.i643 = ptrtoint ptr %content2 to i64, !dbg !160
  %call4 = call i64 @len(i64 %v.i643), !dbg !160
  %clen = alloca i64, align 8, !dbg !160
  store i64 %call4, ptr %clen, align 8, !dbg !160
    #dbg_declare(ptr %clen, !152, !DIExpression(), !161)
  %eq = icmp eq i64 %call, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %or.l = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !160

or.rhs:                                           ; preds = %entry
  %eq5 = icmp eq i64 %call4, 0, !dbg !160
  %eq.i646 = zext i1 %eq5 to i64, !dbg !160
  br label %or.merge, !dbg !160

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i646, %or.rhs ], !dbg !160
  %cond = trunc i64 %or to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %or.merge
  ret i1 false, !dbg !162

else:                                             ; preds = %or.merge
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call, %call4, !dbg !162
  %gt.i64 = zext i1 %gt to i64, !dbg !162
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !162
  br i1 %cond7, label %then8, label %else9, !dbg !162

then8:                                            ; preds = %merge
  ret i1 false, !dbg !163

else9:                                            ; preds = %merge
  br label %merge10, !dbg !163

merge10:                                          ; preds = %else9
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164
    #dbg_declare(ptr %i, !153, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %merge36, %merge10
  %i11 = load i64, ptr %i, align 8, !dbg !166
  %sub = sub i64 %call4, %call, !dbg !166
  %le = icmp sle i64 %i11, %sub, !dbg !166
  %le.i64 = zext i1 %le to i64, !dbg !166
  %cond12 = trunc i64 %le.i64 to i1, !dbg !166
  br i1 %cond12, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !167
  store i64 1, ptr %matched, align 8, !dbg !167
    #dbg_declare(ptr %matched, !154, !DIExpression(), !168)
  %j = alloca i64, align 8, !dbg !169
  store i64 0, ptr %j, align 8, !dbg !169
    #dbg_declare(ptr %j, !155, !DIExpression(), !170)
  br label %while.cond13, !dbg !171

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !172

while.cond13:                                     ; preds = %merge29, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !171
  %lt = icmp slt i64 %j16, %call, !dbg !171
  %lt.i64 = zext i1 %lt to i64, !dbg !171
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !171
  br i1 %cond17, label %while.body14, label %while.end15, !dbg !171

while.body14:                                     ; preds = %while.cond13
  %content18 = load ptr, ptr %content, align 8, !dbg !171
  %v.i6419 = ptrtoint ptr %content18 to i64, !dbg !171
  %i20 = load i64, ptr %i, align 8, !dbg !171
  %j21 = load i64, ptr %j, align 8, !dbg !171
  %add = add i64 %i20, %j21, !dbg !171
  %chr = call i64 @byte_at(i64 %v.i6419, i64 %add), !dbg !171
  %dep_name22 = load ptr, ptr %dep_name, align 8, !dbg !171
  %v.i6423 = ptrtoint ptr %dep_name22 to i64, !dbg !171
  %j24 = load i64, ptr %j, align 8, !dbg !171
  %chr25 = call i64 @byte_at(i64 %v.i6423, i64 %j24), !dbg !171
  %ne = icmp ne i64 %chr, %chr25, !dbg !171
  %ne.i64 = zext i1 %ne to i64, !dbg !171
  %cond26 = trunc i64 %ne.i64 to i1, !dbg !171
  br i1 %cond26, label %then27, label %else28, !dbg !171

while.end15:                                      ; preds = %while.cond13
  %matched32 = load i64, ptr %matched, align 8, !dbg !173
  %cond33 = trunc i64 %matched32 to i1, !dbg !173
  br i1 %cond33, label %then34, label %else35, !dbg !173

then27:                                           ; preds = %while.body14
  store i64 0, ptr %matched, align 8, !dbg !174
  store i64 %call, ptr %j, align 8, !dbg !175
  br label %merge29, !dbg !175

else28:                                           ; preds = %while.body14
  %j30 = load i64, ptr %j, align 8, !dbg !173
  %add31 = add i64 %j30, 1, !dbg !173
  store i64 %add31, ptr %j, align 8, !dbg !173
  br label %merge29, !dbg !173

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call, %then27 ], [ %add31, %else28 ], !dbg !173
  br label %while.cond13, !dbg !173

then34:                                           ; preds = %while.end15
  %i37 = load i64, ptr %i, align 8, !dbg !176
  %add38 = add i64 %i37, %call, !dbg !176
  %end_pos = alloca i64, align 8, !dbg !176
  store i64 %add38, ptr %end_pos, align 8, !dbg !176
    #dbg_declare(ptr %end_pos, !156, !DIExpression(), !177)
  %eq39 = icmp eq i64 %add38, %call4, !dbg !176
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !176
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !176
  br i1 %cond41, label %then42, label %else43, !dbg !176

else35:                                           ; preds = %while.end15
  br label %merge36, !dbg !178

merge36:                                          ; preds = %else35, %merge65
  %ifval66 = phi i64 [ 0, %merge65 ], [ 0, %else35 ], !dbg !178
  %i67 = load i64, ptr %i, align 8, !dbg !179
  %add68 = add i64 %i67, 1, !dbg !179
  store i64 %add68, ptr %i, align 8, !dbg !179
  br label %while.cond, !dbg !179

then42:                                           ; preds = %then34
  ret i1 true, !dbg !180

else43:                                           ; preds = %then34
  br label %merge44, !dbg !180

merge44:                                          ; preds = %else43
  %content45 = load ptr, ptr %content, align 8, !dbg !181
  %v.i6446 = ptrtoint ptr %content45 to i64, !dbg !181
  %chr47 = call i64 @byte_at(i64 %v.i6446, i64 %add38), !dbg !181
  %next_ch = alloca i64, align 8, !dbg !181
  store i64 %chr47, ptr %next_ch, align 8, !dbg !181
    #dbg_declare(ptr %next_ch, !157, !DIExpression(), !182)
  %eq48 = icmp eq i64 %chr47, 32, !dbg !181
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !181
  %or.l50 = trunc i64 %eq.i6449 to i1, !dbg !181
  br i1 %or.l50, label %or.merge52, label %or.rhs51, !dbg !181

or.rhs51:                                         ; preds = %merge44
  %eq53 = icmp eq i64 %chr47, 61, !dbg !181
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !181
  br label %or.merge52, !dbg !181

or.merge52:                                       ; preds = %or.rhs51, %merge44
  %or55 = phi i64 [ 1, %merge44 ], [ %eq.i6454, %or.rhs51 ], !dbg !181
  %or.l56 = trunc i64 %or55 to i1, !dbg !181
  br i1 %or.l56, label %or.merge58, label %or.rhs57, !dbg !181

or.rhs57:                                         ; preds = %or.merge52
  %eq59 = icmp eq i64 %chr47, 10, !dbg !181
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !181
  br label %or.merge58, !dbg !181

or.merge58:                                       ; preds = %or.rhs57, %or.merge52
  %or61 = phi i64 [ 1, %or.merge52 ], [ %eq.i6460, %or.rhs57 ], !dbg !181
  %cond62 = trunc i64 %or61 to i1, !dbg !181
  br i1 %cond62, label %then63, label %else64, !dbg !181

then63:                                           ; preds = %or.merge58
  ret i1 true, !dbg !178

else64:                                           ; preds = %or.merge58
  br label %merge65, !dbg !178

merge65:                                          ; preds = %else64
  br label %merge36, !dbg !178
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 30, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mod_make_arg", linkageName: "mod_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "cstr", scope: !6, file: !1, line: 34, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 35, type: !9)
!11 = !DILocation(line: 34, column: 5, scope: !6)
!12 = !DILocation(line: 34, scope: !6)
!13 = !DILocation(line: 35, column: 5, scope: !6)
!14 = !DILocation(line: 35, scope: !6)
!15 = !DILocation(line: 36, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "mod_read_file", linkageName: "mod_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19, !20, !21}
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 40, type: !9)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 42, type: !9)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 48, type: !9)
!21 = !DILocalVariable(name: "bytes_read", scope: !16, file: !1, line: 53, type: !9)
!22 = !DILocation(line: 40, column: 5, scope: !16)
!23 = !DILocation(line: 40, scope: !16)
!24 = !DILocation(line: 41, column: 17, scope: !16)
!25 = !DILocation(line: 42, column: 5, scope: !16)
!26 = !DILocation(line: 42, scope: !16)
!27 = !DILocation(line: 46, column: 9, scope: !16)
!28 = !DILocation(line: 48, column: 5, scope: !16)
!29 = !DILocation(line: 48, scope: !16)
!30 = !DILocation(line: 51, column: 9, scope: !16)
!31 = !DILocation(line: 53, column: 5, scope: !16)
!32 = !DILocation(line: 53, scope: !16)
!33 = !DILocation(line: 56, column: 25, scope: !16)
!34 = !DILocation(line: 55, column: 25, scope: !16)
!35 = !DILocation(line: 57, column: 5, scope: !16)
!36 = distinct !DISubprogram(name: "mod_write_file", linkageName: "mod_write_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41}
!38 = !DILocalVariable(name: "fd", scope: !36, file: !1, line: 62, type: !9)
!39 = !DILocalVariable(name: "clen", scope: !36, file: !1, line: 64, type: !9)
!40 = !DILocalVariable(name: "total_written", scope: !36, file: !1, line: 65, type: !9)
!41 = !DILocalVariable(name: "written", scope: !36, file: !1, line: 67, type: !9)
!42 = !DILocation(line: 62, column: 5, scope: !36)
!43 = !DILocation(line: 62, scope: !36)
!44 = !DILocation(line: 63, column: 17, scope: !36)
!45 = !DILocation(line: 64, column: 5, scope: !36)
!46 = !DILocation(line: 64, scope: !36)
!47 = !DILocation(line: 65, column: 5, scope: !36)
!48 = !DILocation(line: 65, scope: !36)
!49 = !DILocation(line: 66, column: 5, scope: !36)
!50 = !DILocation(line: 67, column: 9, scope: !36)
!51 = !DILocation(line: 67, scope: !36)
!52 = !DILocation(line: 72, column: 23, scope: !36)
!53 = !DILocation(line: 75, column: 5, scope: !36)
!54 = !DILocation(line: 70, column: 13, scope: !36)
!55 = distinct !DISubprogram(name: "mod_write_new_file", linkageName: "mod_write_new_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60}
!57 = !DILocalVariable(name: "fd", scope: !55, file: !1, line: 81, type: !9)
!58 = !DILocalVariable(name: "clen", scope: !55, file: !1, line: 83, type: !9)
!59 = !DILocalVariable(name: "total_written", scope: !55, file: !1, line: 84, type: !9)
!60 = !DILocalVariable(name: "written", scope: !55, file: !1, line: 86, type: !9)
!61 = !DILocation(line: 81, column: 5, scope: !55)
!62 = !DILocation(line: 81, scope: !55)
!63 = !DILocation(line: 82, column: 17, scope: !55)
!64 = !DILocation(line: 83, column: 5, scope: !55)
!65 = !DILocation(line: 83, scope: !55)
!66 = !DILocation(line: 84, column: 5, scope: !55)
!67 = !DILocation(line: 84, scope: !55)
!68 = !DILocation(line: 85, column: 5, scope: !55)
!69 = !DILocation(line: 86, column: 9, scope: !55)
!70 = !DILocation(line: 86, scope: !55)
!71 = !DILocation(line: 91, column: 23, scope: !55)
!72 = !DILocation(line: 94, column: 5, scope: !55)
!73 = !DILocation(line: 89, column: 13, scope: !55)
!74 = distinct !DISubprogram(name: "mod_file_exists", linkageName: "mod_file_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "fd", scope: !74, file: !1, line: 98, type: !9)
!77 = !DILocation(line: 98, column: 5, scope: !74)
!78 = !DILocation(line: 98, scope: !74)
!79 = !DILocation(line: 99, column: 17, scope: !74)
!80 = !DILocation(line: 101, column: 5, scope: !74)
!81 = distinct !DISubprogram(name: "mod_cstr_path", linkageName: "mod_cstr_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 106, column: 5, scope: !81)
!83 = distinct !DISubprogram(name: "print_mod_help", linkageName: "print_mod_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85}
!85 = !DILocalVariable(name: "nl", scope: !83, file: !1, line: 111, type: !9)
!86 = !DILocation(line: 111, column: 5, scope: !83)
!87 = !DILocation(line: 111, scope: !83)
!88 = distinct !DISubprogram(name: "run_mod", linkageName: "run_mod", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90}
!90 = !DILocalVariable(name: "subcmd", scope: !88, file: !1, line: 129, type: !9)
!91 = !DILocation(line: 126, column: 9, scope: !88)
!92 = !DILocation(line: 129, column: 5, scope: !88)
!93 = !DILocation(line: 129, scope: !88)
!94 = !DILocation(line: 133, column: 9, scope: !88)
!95 = !DILocation(line: 137, column: 9, scope: !88)
!96 = !DILocation(line: 149, column: 9, scope: !88)
!97 = distinct !DISubprogram(name: "run_mod_init", linkageName: "run_mod_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103}
!99 = !DILocalVariable(name: "name", scope: !97, file: !1, line: 159, type: !9)
!100 = !DILocalVariable(name: "path_str", scope: !97, file: !1, line: 164, type: !9)
!101 = !DILocalVariable(name: "path_cstr", scope: !97, file: !1, line: 165, type: !9)
!102 = !DILocalVariable(name: "content", scope: !97, file: !1, line: 166, type: !9)
!103 = !DILocalVariable(name: "rc", scope: !97, file: !1, line: 169, type: !9)
!104 = !DILocation(line: 159, column: 5, scope: !97)
!105 = !DILocation(line: 159, scope: !97)
!106 = !DILocation(line: 161, column: 14, scope: !97)
!107 = !DILocation(line: 164, column: 5, scope: !97)
!108 = !DILocation(line: 164, scope: !97)
!109 = !DILocation(line: 165, column: 5, scope: !97)
!110 = !DILocation(line: 165, scope: !97)
!111 = !DILocation(line: 166, column: 5, scope: !97)
!112 = !DILocation(line: 166, scope: !97)
!113 = !DILocation(line: 169, column: 5, scope: !97)
!114 = !DILocation(line: 169, scope: !97)
!115 = distinct !DISubprogram(name: "run_mod_add", linkageName: "run_mod_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124, !125}
!117 = !DILocalVariable(name: "dep_arg", scope: !115, file: !1, line: 189, type: !9)
!118 = !DILocalVariable(name: "dep_name", scope: !115, file: !1, line: 192, type: !9)
!119 = !DILocalVariable(name: "dep_version", scope: !115, file: !1, line: 193, type: !9)
!120 = !DILocalVariable(name: "at_pos", scope: !115, file: !1, line: 194, type: !9)
!121 = !DILocalVariable(name: "i", scope: !115, file: !1, line: 195, type: !9)
!122 = !DILocalVariable(name: "path_str", scope: !115, file: !1, line: 211, type: !9)
!123 = !DILocalVariable(name: "path_cstr", scope: !115, file: !1, line: 212, type: !9)
!124 = !DILocalVariable(name: "existing", scope: !115, file: !1, line: 213, type: !9)
!125 = !DILocalVariable(name: "updated", scope: !115, file: !1, line: 226, type: !9)
!126 = !DILocation(line: 189, column: 5, scope: !115)
!127 = !DILocation(line: 189, scope: !115)
!128 = !DILocation(line: 192, column: 5, scope: !115)
!129 = !DILocation(line: 192, scope: !115)
!130 = !DILocation(line: 193, column: 5, scope: !115)
!131 = !DILocation(line: 193, scope: !115)
!132 = !DILocation(line: 194, column: 5, scope: !115)
!133 = !DILocation(line: 194, scope: !115)
!134 = !DILocation(line: 195, column: 5, scope: !115)
!135 = !DILocation(line: 195, scope: !115)
!136 = !DILocation(line: 196, column: 5, scope: !115)
!137 = !DILocation(line: 198, column: 11, scope: !115)
!138 = !DILocation(line: 197, column: 38, scope: !115)
!139 = !DILocation(line: 201, column: 18, scope: !115)
!140 = !DILocation(line: 202, column: 21, scope: !115)
!141 = !DILocation(line: 211, column: 5, scope: !115)
!142 = !DILocation(line: 211, scope: !115)
!143 = !DILocation(line: 212, column: 5, scope: !115)
!144 = !DILocation(line: 212, scope: !115)
!145 = !DILocation(line: 213, column: 5, scope: !115)
!146 = !DILocation(line: 213, scope: !115)
!147 = !DILocation(line: 226, column: 5, scope: !115)
!148 = !DILocation(line: 226, scope: !115)
!149 = distinct !DISubprogram(name: "mod_has_dep", linkageName: "mod_has_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152, !153, !154, !155, !156, !157}
!151 = !DILocalVariable(name: "nlen", scope: !149, file: !1, line: 245, type: !9)
!152 = !DILocalVariable(name: "clen", scope: !149, file: !1, line: 246, type: !9)
!153 = !DILocalVariable(name: "i", scope: !149, file: !1, line: 249, type: !9)
!154 = !DILocalVariable(name: "matched", scope: !149, file: !1, line: 251, type: !9)
!155 = !DILocalVariable(name: "j", scope: !149, file: !1, line: 252, type: !9)
!156 = !DILocalVariable(name: "end_pos", scope: !149, file: !1, line: 263, type: !9)
!157 = !DILocalVariable(name: "next_ch", scope: !149, file: !1, line: 265, type: !9)
!158 = !DILocation(line: 245, column: 5, scope: !149)
!159 = !DILocation(line: 245, scope: !149)
!160 = !DILocation(line: 246, column: 5, scope: !149)
!161 = !DILocation(line: 246, scope: !149)
!162 = !DILocation(line: 247, column: 33, scope: !149)
!163 = !DILocation(line: 248, column: 22, scope: !149)
!164 = !DILocation(line: 249, column: 5, scope: !149)
!165 = !DILocation(line: 249, scope: !149)
!166 = !DILocation(line: 250, column: 5, scope: !149)
!167 = !DILocation(line: 251, column: 9, scope: !149)
!168 = !DILocation(line: 251, scope: !149)
!169 = !DILocation(line: 252, column: 9, scope: !149)
!170 = !DILocation(line: 252, scope: !149)
!171 = !DILocation(line: 253, column: 9, scope: !149)
!172 = !DILocation(line: 272, column: 5, scope: !149)
!173 = !DILocation(line: 258, column: 19, scope: !149)
!174 = !DILocation(line: 255, column: 25, scope: !149)
!175 = !DILocation(line: 256, column: 19, scope: !149)
!176 = !DILocation(line: 263, column: 13, scope: !149)
!177 = !DILocation(line: 263, scope: !149)
!178 = !DILocation(line: 267, column: 17, scope: !149)
!179 = !DILocation(line: 270, column: 11, scope: !149)
!180 = !DILocation(line: 264, column: 34, scope: !149)
!181 = !DILocation(line: 265, column: 13, scope: !149)
!182 = !DILocation(line: 265, scope: !149)

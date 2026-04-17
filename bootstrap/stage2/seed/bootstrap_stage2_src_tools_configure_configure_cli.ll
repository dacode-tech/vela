; ModuleID = 'bootstrap/stage2/src/tools/configure/configure_cli.vl'
source_filename = "bootstrap/stage2/src/tools/configure/configure_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@feat_count = global i64 0
@feat_name_ptrs = global i64 0
@feat_desc_ptrs = global i64 0
@feat_req_ptrs = global i64 0
@feat_file_ptrs = global i64 0
@feat_enabled = global i64 0
@feat_defaults = global i64 0
@cursor = global i64 0
@dirty = global i64 0
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"feature(\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.20 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"vela configure: warning: feature limit (64) reached, ignoring extra\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"[features]\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.23 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela configure: error: cannot write config file\00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"[features]\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" = true\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" = false\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[X] \00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[ ] \00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  -- \00" }>
@.vstr.32 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"  (requires: \00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" features.\00" }>
@.vstr.36 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela configure: error: unknown feature: \00" }>
@.vstr.37 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela configure: error: unknown feature: \00" }>
@.vstr.38 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela configure: warning: \00" }>
@.vstr.39 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" required by: \00" }>
@.vstr.40 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"Usage: vela configure [options] <file.vl> [file2.vl ...]\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Options:\00" }>
@.vstr.42 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"  --list              List features with current state\00" }>
@.vstr.43 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"  --enable <name>     Enable a feature\00" }>
@.vstr.44 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"  --disable <name>    Disable a feature\00" }>
@.vstr.45 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"  --save [path]       Save config (default: .velaconfig)\00" }>
@.vstr.46 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"  --load [path]       Load config before displaying\00" }>
@.vstr.47 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"  -h, --help          Print this help\00" }>
@.vstr.48 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"Without --list, starts interactive TUI.\00" }>
@.vstr.49 = internal constant <{ i64, [66 x i8] }> <{ i64 65, [66 x i8] c"TUI keys: Up/Down navigate, Space toggle, s save, q quit, r reset\00" }>
@.vstr.50 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".velaconfig\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.54 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--list\00" }>
@.vstr.55 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.56 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--save\00" }>
@.vstr.58 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--load\00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".velaconfig\00" }>
@.vstr.60 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela configure: error: no input files specified\00" }>
@.vstr.61 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--list\00" }>
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--save\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--load\00" }>
@.vstr.64 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.65 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.66 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela configure: warning: cannot read \00" }>
@.vstr.67 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela configure: no features found in source files\00" }>
@.vstr.68 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.70 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela configure: error: no input files specified\00" }>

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

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_raw_cstr(i64)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare void @__vela_store_byte(ptr, i64, i64)

declare void @conf_buf_set(i64, i64, i64)

declare i64 @conf_buf_get(i64, i64)

declare void @conf_buf_set_str(i64, i64, ptr)

declare i64 @conf_fopen_write(ptr)

declare i64 @conf_fwrite(ptr, i64, i64)

declare void @conf_fclose(i64)

declare ptr @fmt_newline_str()

define ptr @scat(ptr %0, ptr %1) !dbg !2 {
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

define internal ptr @conf_make_arg(i32 %0) !dbg !6 {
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

define internal void @conf_init() !dbg !16 {
entry:
  %sz = alloca i64, align 8, !dbg !19
  store i64 512, ptr %sz, align 8, !dbg !19
    #dbg_declare(ptr %sz, !18, !DIExpression(), !20)
  %call = call ptr @__vela_page_alloc(i64 512), !dbg !21
  %r.nat = ptrtoint ptr %call to i64, !dbg !21
  store i64 %r.nat, ptr @feat_name_ptrs, align 8, !dbg !21
  %call1 = call ptr @__vela_page_alloc(i64 512), !dbg !22
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !22
  store i64 %r.nat2, ptr @feat_desc_ptrs, align 8, !dbg !22
  %call3 = call ptr @__vela_page_alloc(i64 512), !dbg !23
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !23
  store i64 %r.nat4, ptr @feat_req_ptrs, align 8, !dbg !23
  %call5 = call ptr @__vela_page_alloc(i64 512), !dbg !24
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !24
  store i64 %r.nat6, ptr @feat_file_ptrs, align 8, !dbg !24
  %call7 = call ptr @__vela_page_alloc(i64 512), !dbg !25
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !25
  store i64 %r.nat8, ptr @feat_enabled, align 8, !dbg !25
  %call9 = call ptr @__vela_page_alloc(i64 512), !dbg !26
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !26
  store i64 %r.nat10, ptr @feat_defaults, align 8, !dbg !26
  ret void, !dbg !26
}

define ptr @conf_get_name(i64 %0) !dbg !27 {
entry:
  %idx = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %idx, align 8, !dbg !26
  %feat_name_ptrs = load i64, ptr @feat_name_ptrs, align 8, !dbg !30
  %idx1 = load i64, ptr %idx, align 8, !dbg !30
  %call = call i64 @conf_buf_get(i64 %feat_name_ptrs, i64 %idx1), !dbg !30
  %raw = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %raw, align 8, !dbg !30
    #dbg_declare(ptr %raw, !29, !DIExpression(), !31)
  %eq = icmp eq i64 %call, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %call2 = call ptr @__vela_raw_cstr(i64 %call), !dbg !33
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !33
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33
}

define ptr @conf_get_desc(i64 %0) !dbg !34 {
entry:
  %idx = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %idx, align 8, !dbg !33
  %feat_desc_ptrs = load i64, ptr @feat_desc_ptrs, align 8, !dbg !37
  %idx1 = load i64, ptr %idx, align 8, !dbg !37
  %call = call i64 @conf_buf_get(i64 %feat_desc_ptrs, i64 %idx1), !dbg !37
  %raw = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %raw, align 8, !dbg !37
    #dbg_declare(ptr %raw, !36, !DIExpression(), !38)
  %eq = icmp eq i64 %call, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %call2 = call ptr @__vela_raw_cstr(i64 %call), !dbg !40
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !40
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40
}

define ptr @conf_get_reqs(i64 %0) !dbg !41 {
entry:
  %idx = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %idx, align 8, !dbg !40
  %feat_req_ptrs = load i64, ptr @feat_req_ptrs, align 8, !dbg !44
  %idx1 = load i64, ptr %idx, align 8, !dbg !44
  %call = call i64 @conf_buf_get(i64 %feat_req_ptrs, i64 %idx1), !dbg !44
  %raw = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %raw, align 8, !dbg !44
    #dbg_declare(ptr %raw, !43, !DIExpression(), !45)
  %eq = icmp eq i64 %call, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %call2 = call ptr @__vela_raw_cstr(i64 %call), !dbg !47
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !47
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define internal ptr @conf_read_file(i64 %0) !dbg !48 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %path_cstr, align 8, !dbg !47
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !54
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !54
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !54
  %p.nat = sext i32 %call to i64, !dbg !54
  %fd = alloca i64, align 8, !dbg !54
  store i64 %p.nat, ptr %fd, align 8, !dbg !54
    #dbg_declare(ptr %fd, !50, !DIExpression(), !55)
  %lt = icmp slt i64 %p.nat, 0, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !57
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !57
  %size = alloca i64, align 8, !dbg !57
  store i64 %call2, ptr %size, align 8, !dbg !57
    #dbg_declare(ptr %size, !51, !DIExpression(), !58)
  %lt3 = icmp slt i64 %call2, 0, !dbg !57
  %lt.i644 = zext i1 %lt3 to i64, !dbg !57
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !57
  br i1 %cond5, label %then6, label %else7, !dbg !57

then6:                                            ; preds = %merge
  %a.i329 = trunc i64 %p.nat to i32, !dbg !57
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !57
  %p.nat11 = sext i32 %call10 to i64, !dbg !57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !59

else7:                                            ; preds = %merge
  br label %merge8, !dbg !59

merge8:                                           ; preds = %else7
  %eq = icmp eq i64 %call2, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond12, label %then13, label %else14, !dbg !59

then13:                                           ; preds = %merge8
  %a.i3216 = trunc i64 %p.nat to i32, !dbg !59
  %call17 = call i32 @__libc_close(i32 %a.i3216), !dbg !59
  %p.nat18 = sext i32 %call17 to i64, !dbg !59
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !60

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !60

merge15:                                          ; preds = %else14
  %a.i3219 = trunc i64 %p.nat to i32, !dbg !60
  %call20 = call i64 @__libc_lseek(i32 %a.i3219, i64 0, i32 0), !dbg !60
  %add = add i64 %call2, 1, !dbg !61
  %call21 = call ptr @__vela_page_alloc(i64 %add), !dbg !61
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !61
  %buf = alloca i64, align 8, !dbg !61
  store i64 %r.nat, ptr %buf, align 8, !dbg !61
    #dbg_declare(ptr %buf, !52, !DIExpression(), !62)
  %eq22 = icmp eq i64 %r.nat, 0, !dbg !61
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !61
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !61
  br i1 %cond24, label %then25, label %else26, !dbg !61

then25:                                           ; preds = %merge15
  %a.i3228 = trunc i64 %p.nat to i32, !dbg !61
  %call29 = call i32 @__libc_close(i32 %a.i3228), !dbg !61
  %p.nat30 = sext i32 %call29 to i64, !dbg !61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !63

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !63

merge27:                                          ; preds = %else26
  %a.i3231 = trunc i64 %p.nat to i32, !dbg !64
  %a.ptr32 = inttoptr i64 %r.nat to ptr, !dbg !64
  %call33 = call i64 @__libc_read(i32 %a.i3231, ptr %a.ptr32, i64 %call2), !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %call33, ptr %n, align 8, !dbg !64
    #dbg_declare(ptr %n, !53, !DIExpression(), !65)
  %a.i3234 = trunc i64 %p.nat to i32, !dbg !64
  %call35 = call i32 @__libc_close(i32 %a.i3234), !dbg !64
  %p.nat36 = sext i32 %call35 to i64, !dbg !64
  %le = icmp sle i64 %call33, 0, !dbg !64
  %le.i64 = zext i1 %le to i64, !dbg !64
  %cond37 = trunc i64 %le.i64 to i1, !dbg !64
  br i1 %cond37, label %then38, label %else39, !dbg !64

then38:                                           ; preds = %merge27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !66

else39:                                           ; preds = %merge27
  br label %merge40, !dbg !66

merge40:                                          ; preds = %else39
  %a.ptr41 = inttoptr i64 %r.nat to ptr, !dbg !66
  call void @__vela_store_byte(ptr %a.ptr41, i64 %call33, i64 0), !dbg !66
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %call33), !dbg !67
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !67
  ret ptr %ret.ptr, !dbg !67
}

define internal ptr @conf_substr(ptr %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %source = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %source, align 8, !dbg !67
  %from = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %from, align 8, !dbg !67
  %to = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %to, align 8, !dbg !67
  %to1 = load i64, ptr %to, align 8, !dbg !67
  %from2 = load i64, ptr %from, align 8, !dbg !67
  %le = icmp sle i64 %to1, %from2, !dbg !67
  %le.i64 = zext i1 %le to i64, !dbg !67
  %cond = trunc i64 %le.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %to3 = load i64, ptr %to, align 8, !dbg !74
  %from4 = load i64, ptr %from, align 8, !dbg !74
  %sub = sub i64 %to3, %from4, !dbg !74
  %len = alloca i64, align 8, !dbg !74
  store i64 %sub, ptr %len, align 8, !dbg !74
    #dbg_declare(ptr %len, !70, !DIExpression(), !75)
  %add = add i64 %sub, 1, !dbg !76
  %call = call ptr @__vela_page_alloc(i64 %add), !dbg !76
  %r.nat = ptrtoint ptr %call to i64, !dbg !76
  %buf = alloca i64, align 8, !dbg !76
  store i64 %r.nat, ptr %buf, align 8, !dbg !76
    #dbg_declare(ptr %buf, !71, !DIExpression(), !77)
  %eq = icmp eq i64 %r.nat, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond5, label %then6, label %else7, !dbg !76

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !79
  store i64 0, ptr %i, align 8, !dbg !79
    #dbg_declare(ptr %i, !72, !DIExpression(), !80)
  br label %while.cond, !dbg !81

while.cond:                                       ; preds = %while.body, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !81
  %lt = icmp slt i64 %i9, %sub, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond10, label %while.body, label %while.end, !dbg !81

while.body:                                       ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !81
  %source12 = load ptr, ptr %source, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %source12 to i64, !dbg !81
  %from13 = load i64, ptr %from, align 8, !dbg !81
  %i14 = load i64, ptr %i, align 8, !dbg !81
  %add15 = add i64 %from13, %i14, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call16 = call i64 @byte_at(ptr %a.ptr, i64 %add15), !dbg !81
  %a.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !81
  call void @__vela_store_byte(ptr %a.ptr17, i64 %i11, i64 %call16), !dbg !81
  %i18 = load i64, ptr %i, align 8, !dbg !82
  %add19 = add i64 %i18, 1, !dbg !82
  store i64 %add19, ptr %i, align 8, !dbg !82
  br label %while.cond, !dbg !82

while.end:                                        ; preds = %while.cond
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !82
  call void @__vela_store_byte(ptr %a.ptr20, i64 %sub, i64 0), !dbg !82
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %sub), !dbg !83
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !83
  ret ptr %ret.ptr, !dbg !83
}

define internal i64 @conf_skip_ws(ptr %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %source = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %source, align 8, !dbg !83
  %pos = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %pos, align 8, !dbg !83
  %len = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %len, align 8, !dbg !83
  %p = alloca i64, align 8, !dbg !88
  %pos1 = load i64, ptr %pos, align 8, !dbg !88
  store i64 %pos1, ptr %p, align 8, !dbg !88
    #dbg_declare(ptr %p, !86, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !90
  %len3 = load i64, ptr %len, align 8, !dbg !90
  %lt = icmp slt i64 %p2, %len3, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %source4 = load ptr, ptr %source, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %source4 to i64, !dbg !91
  %p5 = load i64, ptr %p, align 8, !dbg !91
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %call = call i64 @byte_at(ptr %a.ptr, i64 %p5), !dbg !91
  %b = alloca i64, align 8, !dbg !91
  store i64 %call, ptr %b, align 8, !dbg !91
    #dbg_declare(ptr %b, !87, !DIExpression(), !92)
  %ne = icmp ne i64 %call, 32, !dbg !91
  %ne.i64 = zext i1 %ne to i64, !dbg !91
  %and.l = trunc i64 %ne.i64 to i1, !dbg !91
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !91

while.end:                                        ; preds = %then, %while.cond
  %p24 = load i64, ptr %p, align 8, !dbg !93
  ret i64 %p24, !dbg !93

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %call, 9, !dbg !91
  %ne.i647 = zext i1 %ne6 to i64, !dbg !91
  %and.r = trunc i64 %ne.i647 to i1, !dbg !91
  br label %and.merge, !dbg !91

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !91
  %and.l8 = trunc i64 %and to i1, !dbg !91
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !91

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %call, 10, !dbg !91
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !91
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !91
  br label %and.merge10, !dbg !91

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !91
  %and.l15 = trunc i64 %and14 to i1, !dbg !91
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !91

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %call, 13, !dbg !91
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !91
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !91
  br label %and.merge17, !dbg !91

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !91
  %cond22 = trunc i64 %and21 to i1, !dbg !91
  br i1 %cond22, label %then, label %else, !dbg !91

then:                                             ; preds = %and.merge17
  br label %while.end, !dbg !94

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !94
  %p23 = load i64, ptr %p, align 8, !dbg !95
  %add = add i64 %p23, 1, !dbg !95
  store i64 %add, ptr %p, align 8, !dbg !95
  br label %while.cond, !dbg !95

post.break:                                       ; No predecessors!
  br label %merge, !dbg !94
}

define internal i1 @conf_match(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !96 {
entry:
  %source = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %source, align 8, !dbg !93
  %pos = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %pos, align 8, !dbg !93
  %keyword = alloca ptr, align 8, !dbg !93
  store ptr %2, ptr %keyword, align 8, !dbg !93
  %slen = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %slen, align 8, !dbg !93
  %keyword1 = load ptr, ptr %keyword, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %keyword1 to i64, !dbg !100
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %call = call i64 @strlen(ptr %a.ptr), !dbg !100
  %klen = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %klen, align 8, !dbg !100
    #dbg_declare(ptr %klen, !98, !DIExpression(), !101)
  %pos2 = load i64, ptr %pos, align 8, !dbg !100
  %add = add i64 %pos2, %call, !dbg !100
  %slen3 = load i64, ptr %slen, align 8, !dbg !100
  %gt = icmp sgt i64 %add, %slen3, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  ret i1 false, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
    #dbg_declare(ptr %i, !99, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %merge21, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !105
  %lt = icmp slt i64 %i4, %call, !dbg !105
  %lt.i64 = zext i1 %lt to i64, !dbg !105
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !105
  br i1 %cond5, label %while.body, label %while.end, !dbg !105

while.body:                                       ; preds = %while.cond
  %source6 = load ptr, ptr %source, align 8, !dbg !105
  %v.i647 = ptrtoint ptr %source6 to i64, !dbg !105
  %pos8 = load i64, ptr %pos, align 8, !dbg !105
  %i9 = load i64, ptr %i, align 8, !dbg !105
  %add10 = add i64 %pos8, %i9, !dbg !105
  %a.ptr11 = inttoptr i64 %v.i647 to ptr, !dbg !105
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %add10), !dbg !105
  %keyword13 = load ptr, ptr %keyword, align 8, !dbg !105
  %v.i6414 = ptrtoint ptr %keyword13 to i64, !dbg !105
  %i15 = load i64, ptr %i, align 8, !dbg !105
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !105
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !105
  %ne = icmp ne i64 %call12, %call17, !dbg !105
  %ne.i64 = zext i1 %ne to i64, !dbg !105
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !105
  br i1 %cond18, label %then19, label %else20, !dbg !105

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !106

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !107

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !107

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !108
  %add23 = add i64 %i22, 1, !dbg !108
  store i64 %add23, ptr %i, align 8, !dbg !108
  br label %while.cond, !dbg !108
}

define internal i1 @conf_in_line_comment(ptr %0, i64 %1) !dbg !109 {
entry:
  %source = alloca ptr, align 8, !dbg !106
  store ptr %0, ptr %source, align 8, !dbg !106
  %pos = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %pos, align 8, !dbg !106
  %p = alloca i64, align 8, !dbg !113
  %pos1 = load i64, ptr %pos, align 8, !dbg !113
  %sub = sub i64 %pos1, 1, !dbg !113
  store i64 %sub, ptr %p, align 8, !dbg !113
    #dbg_declare(ptr %p, !111, !DIExpression(), !114)
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %merge26, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !115
  %ge = icmp sge i64 %p2, 0, !dbg !115
  %ge.i64 = zext i1 %ge to i64, !dbg !115
  %cond = trunc i64 %ge.i64 to i1, !dbg !115
  br i1 %cond, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  %source3 = load ptr, ptr %source, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %source3 to i64, !dbg !116
  %p4 = load i64, ptr %p, align 8, !dbg !116
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %call = call i64 @byte_at(ptr %a.ptr, i64 %p4), !dbg !116
  %b = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %b, align 8, !dbg !116
    #dbg_declare(ptr %b, !112, !DIExpression(), !117)
  %eq = icmp eq i64 %call, 10, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !116
  br i1 %cond5, label %then, label %else, !dbg !116

while.end:                                        ; preds = %then, %while.cond
  ret i1 false, !dbg !118

then:                                             ; preds = %while.body
  br label %while.end, !dbg !119

else:                                             ; preds = %while.body
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !119
  %eq6 = icmp eq i64 %call, 47, !dbg !119
  %eq.i647 = zext i1 %eq6 to i64, !dbg !119
  %and.l = trunc i64 %eq.i647 to i1, !dbg !119
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !119

post.break:                                       ; No predecessors!
  br label %merge, !dbg !119

and.rhs:                                          ; preds = %merge
  %p8 = load i64, ptr %p, align 8, !dbg !119
  %add = add i64 %p8, 1, !dbg !119
  %pos9 = load i64, ptr %pos, align 8, !dbg !119
  %lt = icmp slt i64 %add, %pos9, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %and.r = trunc i64 %lt.i64 to i1, !dbg !119
  br label %and.merge, !dbg !119

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !119
  %and.l10 = trunc i64 %and to i1, !dbg !119
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !119

and.rhs11:                                        ; preds = %and.merge
  %source13 = load ptr, ptr %source, align 8, !dbg !119
  %v.i6414 = ptrtoint ptr %source13 to i64, !dbg !119
  %p15 = load i64, ptr %p, align 8, !dbg !119
  %add16 = add i64 %p15, 1, !dbg !119
  %a.ptr17 = inttoptr i64 %v.i6414 to ptr, !dbg !119
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %add16), !dbg !119
  %eq19 = icmp eq i64 %call18, 47, !dbg !119
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !119
  %and.r21 = trunc i64 %eq.i6420 to i1, !dbg !119
  br label %and.merge12, !dbg !119

and.merge12:                                      ; preds = %and.rhs11, %and.merge
  %and22 = phi i64 [ 0, %and.merge ], [ %eq.i6420, %and.rhs11 ], !dbg !119
  %cond23 = trunc i64 %and22 to i1, !dbg !119
  br i1 %cond23, label %then24, label %else25, !dbg !119

then24:                                           ; preds = %and.merge12
  ret i1 true, !dbg !120

else25:                                           ; preds = %and.merge12
  br label %merge26, !dbg !120

merge26:                                          ; preds = %else25
  %p27 = load i64, ptr %p, align 8, !dbg !121
  %sub28 = sub i64 %p27, 1, !dbg !121
  store i64 %sub28, ptr %p, align 8, !dbg !121
  br label %while.cond, !dbg !121
}

define internal void @conf_scan(ptr %0, ptr %1) !dbg !122 {
entry:
  %source = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %source, align 8, !dbg !118
  %file_path = alloca ptr, align 8, !dbg !118
  store ptr %1, ptr %file_path, align 8, !dbg !118
  %source1 = load ptr, ptr %source, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !146
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %call = call i64 @strlen(ptr %a.ptr), !dbg !146
  %slen = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %slen, align 8, !dbg !146
    #dbg_declare(ptr %slen, !124, !DIExpression(), !147)
  %pos = alloca i64, align 8, !dbg !148
  store i64 0, ptr %pos, align 8, !dbg !148
    #dbg_declare(ptr %pos, !125, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %merge497, %then484, %then31, %then17, %then, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !150
  %lt = icmp slt i64 %pos2, %call, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %source3 = load ptr, ptr %source, align 8, !dbg !150
  %v.i644 = ptrtoint ptr %source3 to i64, !dbg !150
  %pos5 = load i64, ptr %pos, align 8, !dbg !150
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !150
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %pos5), !dbg !150
  %ne = icmp ne i64 %call7, 64, !dbg !150
  %ne.i64 = zext i1 %ne to i64, !dbg !150
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !150
  br i1 %cond8, label %then, label %else, !dbg !150

while.end:                                        ; preds = %while.cond
  ret void, !dbg !151

then:                                             ; preds = %while.body
  %pos9 = load i64, ptr %pos, align 8, !dbg !152
  %add = add i64 %pos9, 1, !dbg !152
  store i64 %add, ptr %pos, align 8, !dbg !152
  br label %while.cond, !dbg !153

else:                                             ; preds = %while.body
  br label %merge, !dbg !153

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !153
  %source10 = load ptr, ptr %source, align 8, !dbg !153
  %v.i6411 = ptrtoint ptr %source10 to i64, !dbg !153
  %pos12 = load i64, ptr %pos, align 8, !dbg !153
  %add13 = add i64 %pos12, 1, !dbg !153
  %a.ptr14 = inttoptr i64 %v.i6411 to ptr, !dbg !153
  %call15 = call i1 @conf_match(ptr %a.ptr14, i64 %add13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), i64 %call), !dbg !153
  %p.nat = zext i1 %call15 to i64, !dbg !153
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !153
  %not = zext i1 %not.cmp to i64, !dbg !153
  %cond16 = trunc i64 %not to i1, !dbg !153
  br i1 %cond16, label %then17, label %else18, !dbg !153

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !153

then17:                                           ; preds = %merge
  %pos20 = load i64, ptr %pos, align 8, !dbg !154
  %add21 = add i64 %pos20, 1, !dbg !154
  store i64 %add21, ptr %pos, align 8, !dbg !154
  br label %while.cond, !dbg !155

else18:                                           ; preds = %merge
  br label %merge19, !dbg !155

merge19:                                          ; preds = %else18, %post.cont22
  %ifval23 = phi i64 [ 0, %post.cont22 ], [ 0, %else18 ], !dbg !155
  %source24 = load ptr, ptr %source, align 8, !dbg !155
  %v.i6425 = ptrtoint ptr %source24 to i64, !dbg !155
  %pos26 = load i64, ptr %pos, align 8, !dbg !155
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !155
  %call28 = call i1 @conf_in_line_comment(ptr %a.ptr27, i64 %pos26), !dbg !155
  %p.nat29 = zext i1 %call28 to i64, !dbg !155
  %cond30 = trunc i64 %p.nat29 to i1, !dbg !155
  br i1 %cond30, label %then31, label %else32, !dbg !155

post.cont22:                                      ; No predecessors!
  br label %merge19, !dbg !155

then31:                                           ; preds = %merge19
  %pos34 = load i64, ptr %pos, align 8, !dbg !156
  %add35 = add i64 %pos34, 1, !dbg !156
  store i64 %add35, ptr %pos, align 8, !dbg !156
  br label %while.cond, !dbg !157

else32:                                           ; preds = %merge19
  br label %merge33, !dbg !157

merge33:                                          ; preds = %else32, %post.cont36
  %ifval37 = phi i64 [ 0, %post.cont36 ], [ 0, %else32 ], !dbg !157
  %pos38 = load i64, ptr %pos, align 8, !dbg !158
  %add39 = add i64 %pos38, 9, !dbg !158
  %args_start = alloca i64, align 8, !dbg !158
  store i64 %add39, ptr %args_start, align 8, !dbg !158
    #dbg_declare(ptr %args_start, !126, !DIExpression(), !159)
  %depth = alloca i64, align 8, !dbg !160
  store i64 1, ptr %depth, align 8, !dbg !160
    #dbg_declare(ptr %depth, !127, !DIExpression(), !161)
  %aend = alloca i64, align 8, !dbg !162
  store i64 %add39, ptr %aend, align 8, !dbg !162
    #dbg_declare(ptr %aend, !128, !DIExpression(), !163)
  br label %while.cond40, !dbg !164

post.cont36:                                      ; No predecessors!
  br label %merge33, !dbg !157

while.cond40:                                     ; preds = %merge77, %merge33
  %depth43 = load i64, ptr %depth, align 8, !dbg !164
  %gt = icmp sgt i64 %depth43, 0, !dbg !164
  %gt.i64 = zext i1 %gt to i64, !dbg !164
  %cond44 = trunc i64 %gt.i64 to i1, !dbg !164
  br i1 %cond44, label %while.body41, label %while.end42, !dbg !164

while.body41:                                     ; preds = %while.cond40
  %aend45 = load i64, ptr %aend, align 8, !dbg !164
  %ge = icmp sge i64 %aend45, %call, !dbg !164
  %ge.i64 = zext i1 %ge to i64, !dbg !164
  %cond46 = trunc i64 %ge.i64 to i1, !dbg !164
  br i1 %cond46, label %then47, label %else48, !dbg !164

while.end42:                                      ; preds = %then47, %while.cond40
  %source81 = load ptr, ptr %source, align 8, !dbg !165
  %v.i6482 = ptrtoint ptr %source81 to i64, !dbg !165
  %aend83 = load i64, ptr %aend, align 8, !dbg !165
  %a.ptr84 = inttoptr i64 %v.i6482 to ptr, !dbg !165
  %call85 = call ptr @conf_substr(ptr %a.ptr84, i64 %add39, i64 %aend83), !dbg !165
  %r.nat = ptrtoint ptr %call85 to i64, !dbg !165
  %args = alloca i64, align 8, !dbg !165
  store i64 %r.nat, ptr %args, align 8, !dbg !165
    #dbg_declare(ptr %args, !130, !DIExpression(), !166)
  %aend86 = load i64, ptr %aend, align 8, !dbg !167
  %add87 = add i64 %aend86, 1, !dbg !167
  store i64 %add87, ptr %pos, align 8, !dbg !167
  %a.ptr88 = inttoptr i64 %r.nat to ptr, !dbg !168
  %call89 = call i64 @strlen(ptr %a.ptr88), !dbg !168
  %alen = alloca i64, align 8, !dbg !168
  store i64 %call89, ptr %alen, align 8, !dbg !168
    #dbg_declare(ptr %alen, !131, !DIExpression(), !169)
  %apos = alloca i64, align 8, !dbg !170
  store i64 0, ptr %apos, align 8, !dbg !170
    #dbg_declare(ptr %apos, !132, !DIExpression(), !171)
  %apos90 = load i64, ptr %apos, align 8, !dbg !172
  %a.ptr91 = inttoptr i64 %r.nat to ptr, !dbg !172
  %call92 = call i64 @conf_skip_ws(ptr %a.ptr91, i64 %apos90, i64 %call89), !dbg !172
  store i64 %call92, ptr %apos, align 8, !dbg !172
  %name = alloca ptr, align 8, !dbg !173
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !173
    #dbg_declare(ptr %name, !133, !DIExpression(), !174)
  %apos93 = load i64, ptr %apos, align 8, !dbg !173
  %lt94 = icmp slt i64 %apos93, %call89, !dbg !173
  %lt.i6495 = zext i1 %lt94 to i64, !dbg !173
  %and.l = trunc i64 %lt.i6495 to i1, !dbg !173
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !173

then47:                                           ; preds = %while.body41
  br label %while.end42, !dbg !175

else48:                                           ; preds = %while.body41
  br label %merge49, !dbg !175

merge49:                                          ; preds = %else48, %post.break
  %ifval50 = phi i64 [ 0, %post.break ], [ 0, %else48 ], !dbg !175
  %source51 = load ptr, ptr %source, align 8, !dbg !176
  %v.i6452 = ptrtoint ptr %source51 to i64, !dbg !176
  %aend53 = load i64, ptr %aend, align 8, !dbg !176
  %a.ptr54 = inttoptr i64 %v.i6452 to ptr, !dbg !176
  %call55 = call i64 @byte_at(ptr %a.ptr54, i64 %aend53), !dbg !176
  %b = alloca i64, align 8, !dbg !176
  store i64 %call55, ptr %b, align 8, !dbg !176
    #dbg_declare(ptr %b, !129, !DIExpression(), !177)
  %eq = icmp eq i64 %call55, 40, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %cond56 = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %cond56, label %then57, label %else58, !dbg !176

post.break:                                       ; No predecessors!
  br label %merge49, !dbg !175

then57:                                           ; preds = %merge49
  %depth60 = load i64, ptr %depth, align 8, !dbg !178
  %add61 = add i64 %depth60, 1, !dbg !178
  store i64 %add61, ptr %depth, align 8, !dbg !178
  br label %merge59, !dbg !178

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !178

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !178
  %eq63 = icmp eq i64 %call55, 41, !dbg !178
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !178
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !178
  br i1 %cond65, label %then66, label %else67, !dbg !178

then66:                                           ; preds = %merge59
  %depth69 = load i64, ptr %depth, align 8, !dbg !179
  %sub = sub i64 %depth69, 1, !dbg !179
  store i64 %sub, ptr %depth, align 8, !dbg !179
  br label %merge68, !dbg !179

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !179

merge68:                                          ; preds = %else67, %then66
  %ifval70 = phi i64 [ %sub, %then66 ], [ 0, %else67 ], !dbg !179
  %depth71 = load i64, ptr %depth, align 8, !dbg !179
  %gt72 = icmp sgt i64 %depth71, 0, !dbg !179
  %gt.i6473 = zext i1 %gt72 to i64, !dbg !179
  %cond74 = trunc i64 %gt.i6473 to i1, !dbg !179
  br i1 %cond74, label %then75, label %else76, !dbg !179

then75:                                           ; preds = %merge68
  %aend78 = load i64, ptr %aend, align 8, !dbg !180
  %add79 = add i64 %aend78, 1, !dbg !180
  store i64 %add79, ptr %aend, align 8, !dbg !180
  br label %merge77, !dbg !180

else76:                                           ; preds = %merge68
  br label %merge77, !dbg !180

merge77:                                          ; preds = %else76, %then75
  %ifval80 = phi i64 [ %add79, %then75 ], [ 0, %else76 ], !dbg !180
  br label %while.cond40, !dbg !180

and.rhs:                                          ; preds = %while.end42
  %apos96 = load i64, ptr %apos, align 8, !dbg !173
  %a.ptr97 = inttoptr i64 %r.nat to ptr, !dbg !173
  %call98 = call i64 @byte_at(ptr %a.ptr97, i64 %apos96), !dbg !173
  %eq99 = icmp eq i64 %call98, 34, !dbg !173
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !173
  %and.r = trunc i64 %eq.i64100 to i1, !dbg !173
  br label %and.merge, !dbg !173

and.merge:                                        ; preds = %and.rhs, %while.end42
  %and = phi i64 [ 0, %while.end42 ], [ %eq.i64100, %and.rhs ], !dbg !173
  %cond101 = trunc i64 %and to i1, !dbg !173
  br i1 %cond101, label %then102, label %else103, !dbg !173

then102:                                          ; preds = %and.merge
  %apos105 = load i64, ptr %apos, align 8, !dbg !181
  %add106 = add i64 %apos105, 1, !dbg !181
  %ns = alloca i64, align 8, !dbg !181
  store i64 %add106, ptr %ns, align 8, !dbg !181
    #dbg_declare(ptr %ns, !134, !DIExpression(), !182)
  %ne107 = alloca i64, align 8, !dbg !183
  store i64 %add106, ptr %ne107, align 8, !dbg !183
    #dbg_declare(ptr %ne107, !135, !DIExpression(), !184)
  br label %while.cond108, !dbg !185

else103:                                          ; preds = %and.merge
  br label %merge104, !dbg !186

merge104:                                         ; preds = %else103, %while.end110
  %ifval134 = phi i64 [ %add133, %while.end110 ], [ 0, %else103 ], !dbg !186
  %default_val = alloca i64, align 8, !dbg !187
  store i64 0, ptr %default_val, align 8, !dbg !187
    #dbg_declare(ptr %default_val, !136, !DIExpression(), !188)
  %description = alloca ptr, align 8, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !189
    #dbg_declare(ptr %description, !137, !DIExpression(), !190)
  %requires_text = alloca ptr, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %requires_text, align 8, !dbg !191
    #dbg_declare(ptr %requires_text, !138, !DIExpression(), !192)
  br label %while.cond135, !dbg !193

while.cond108:                                    ; preds = %merge123, %then102
  %ne111 = load i64, ptr %ne107, align 8, !dbg !185
  %lt112 = icmp slt i64 %ne111, %call89, !dbg !185
  %lt.i64113 = zext i1 %lt112 to i64, !dbg !185
  %cond114 = trunc i64 %lt.i64113 to i1, !dbg !185
  br i1 %cond114, label %while.body109, label %while.end110, !dbg !185

while.body109:                                    ; preds = %while.cond108
  %ne115 = load i64, ptr %ne107, align 8, !dbg !185
  %a.ptr116 = inttoptr i64 %r.nat to ptr, !dbg !185
  %call117 = call i64 @byte_at(ptr %a.ptr116, i64 %ne115), !dbg !185
  %eq118 = icmp eq i64 %call117, 34, !dbg !185
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !185
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !185
  br i1 %cond120, label %then121, label %else122, !dbg !185

while.end110:                                     ; preds = %then121, %while.cond108
  %ne128 = load i64, ptr %ne107, align 8, !dbg !194
  %a.ptr129 = inttoptr i64 %r.nat to ptr, !dbg !194
  %call130 = call ptr @conf_substr(ptr %a.ptr129, i64 %add106, i64 %ne128), !dbg !194
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !194
  store i64 %r.nat131, ptr %name, align 8, !dbg !194
  %ne132 = load i64, ptr %ne107, align 8, !dbg !186
  %add133 = add i64 %ne132, 1, !dbg !186
  store i64 %add133, ptr %apos, align 8, !dbg !186
  br label %merge104, !dbg !186

then121:                                          ; preds = %while.body109
  br label %while.end110, !dbg !195

else122:                                          ; preds = %while.body109
  br label %merge123, !dbg !195

merge123:                                         ; preds = %else122, %post.break124
  %ifval125 = phi i64 [ 0, %post.break124 ], [ 0, %else122 ], !dbg !195
  %ne126 = load i64, ptr %ne107, align 8, !dbg !196
  %add127 = add i64 %ne126, 1, !dbg !196
  store i64 %add127, ptr %ne107, align 8, !dbg !196
  br label %while.cond108, !dbg !196

post.break124:                                    ; No predecessors!
  br label %merge123, !dbg !195

while.cond135:                                    ; preds = %merge174, %then160, %merge104
  %apos138 = load i64, ptr %apos, align 8, !dbg !193
  %lt139 = icmp slt i64 %apos138, %call89, !dbg !193
  %lt.i64140 = zext i1 %lt139 to i64, !dbg !193
  %cond141 = trunc i64 %lt.i64140 to i1, !dbg !193
  br i1 %cond141, label %while.body136, label %while.end137, !dbg !193

while.body136:                                    ; preds = %while.cond135
  %apos142 = load i64, ptr %apos, align 8, !dbg !197
  %a.ptr143 = inttoptr i64 %r.nat to ptr, !dbg !197
  %call144 = call i64 @conf_skip_ws(ptr %a.ptr143, i64 %apos142, i64 %call89), !dbg !197
  store i64 %call144, ptr %apos, align 8, !dbg !197
  %apos145 = load i64, ptr %apos, align 8, !dbg !197
  %ge146 = icmp sge i64 %apos145, %call89, !dbg !197
  %ge.i64147 = zext i1 %ge146 to i64, !dbg !197
  %cond148 = trunc i64 %ge.i64147 to i1, !dbg !197
  br i1 %cond148, label %then149, label %else150, !dbg !197

while.end137:                                     ; preds = %then149, %while.cond135
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !198
  %ge481 = icmp sge i64 %feat_count, 64, !dbg !198
  %ge.i64482 = zext i1 %ge481 to i64, !dbg !198
  %cond483 = trunc i64 %ge.i64482 to i1, !dbg !198
  br i1 %cond483, label %then484, label %else485, !dbg !198

then149:                                          ; preds = %while.body136
  br label %while.end137, !dbg !199

else150:                                          ; preds = %while.body136
  br label %merge151, !dbg !199

merge151:                                         ; preds = %else150, %post.break152
  %ifval153 = phi i64 [ 0, %post.break152 ], [ 0, %else150 ], !dbg !199
  %apos154 = load i64, ptr %apos, align 8, !dbg !199
  %a.ptr155 = inttoptr i64 %r.nat to ptr, !dbg !199
  %call156 = call i64 @byte_at(ptr %a.ptr155, i64 %apos154), !dbg !199
  %eq157 = icmp eq i64 %call156, 44, !dbg !199
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !199
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !199
  br i1 %cond159, label %then160, label %else161, !dbg !199

post.break152:                                    ; No predecessors!
  br label %merge151, !dbg !199

then160:                                          ; preds = %merge151
  %apos163 = load i64, ptr %apos, align 8, !dbg !200
  %add164 = add i64 %apos163, 1, !dbg !200
  store i64 %add164, ptr %apos, align 8, !dbg !200
  br label %while.cond135, !dbg !201

else161:                                          ; preds = %merge151
  br label %merge162, !dbg !201

merge162:                                         ; preds = %else161, %post.cont165
  %ifval166 = phi i64 [ 0, %post.cont165 ], [ 0, %else161 ], !dbg !201
  %apos167 = load i64, ptr %apos, align 8, !dbg !201
  %a.ptr168 = inttoptr i64 %r.nat to ptr, !dbg !201
  %call169 = call i1 @conf_match(ptr %a.ptr168, i64 %apos167, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !201
  %p.nat170 = zext i1 %call169 to i64, !dbg !201
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !201
  br i1 %cond171, label %then172, label %else173, !dbg !201

post.cont165:                                     ; No predecessors!
  br label %merge162, !dbg !201

then172:                                          ; preds = %merge162
  %apos175 = load i64, ptr %apos, align 8, !dbg !202
  %add176 = add i64 %apos175, 7, !dbg !202
  store i64 %add176, ptr %apos, align 8, !dbg !202
  %apos177 = load i64, ptr %apos, align 8, !dbg !203
  %a.ptr178 = inttoptr i64 %r.nat to ptr, !dbg !203
  %call179 = call i64 @conf_skip_ws(ptr %a.ptr178, i64 %apos177, i64 %call89), !dbg !203
  store i64 %call179, ptr %apos, align 8, !dbg !203
  %apos180 = load i64, ptr %apos, align 8, !dbg !203
  %lt181 = icmp slt i64 %apos180, %call89, !dbg !203
  %lt.i64182 = zext i1 %lt181 to i64, !dbg !203
  %and.l183 = trunc i64 %lt.i64182 to i1, !dbg !203
  br i1 %and.l183, label %and.rhs184, label %and.merge185, !dbg !203

else173:                                          ; preds = %merge162
  %apos225 = load i64, ptr %apos, align 8, !dbg !204
  %a.ptr226 = inttoptr i64 %r.nat to ptr, !dbg !204
  %call227 = call i1 @conf_match(ptr %a.ptr226, i64 %apos225, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !204
  %p.nat228 = zext i1 %call227 to i64, !dbg !204
  %cond229 = trunc i64 %p.nat228 to i1, !dbg !204
  br i1 %cond229, label %then230, label %else231, !dbg !204

merge174:                                         ; preds = %merge232, %merge196
  %ifval480 = phi i64 [ %ifval224, %merge196 ], [ %ifval479, %merge232 ], !dbg !198
  br label %while.cond135, !dbg !198

and.rhs184:                                       ; preds = %then172
  %apos186 = load i64, ptr %apos, align 8, !dbg !203
  %a.ptr187 = inttoptr i64 %r.nat to ptr, !dbg !203
  %call188 = call i64 @byte_at(ptr %a.ptr187, i64 %apos186), !dbg !203
  %eq189 = icmp eq i64 %call188, 61, !dbg !203
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !203
  %and.r191 = trunc i64 %eq.i64190 to i1, !dbg !203
  br label %and.merge185, !dbg !203

and.merge185:                                     ; preds = %and.rhs184, %then172
  %and192 = phi i64 [ 0, %then172 ], [ %eq.i64190, %and.rhs184 ], !dbg !203
  %cond193 = trunc i64 %and192 to i1, !dbg !203
  br i1 %cond193, label %then194, label %else195, !dbg !203

then194:                                          ; preds = %and.merge185
  %apos197 = load i64, ptr %apos, align 8, !dbg !205
  %add198 = add i64 %apos197, 1, !dbg !205
  store i64 %add198, ptr %apos, align 8, !dbg !205
  %apos199 = load i64, ptr %apos, align 8, !dbg !206
  %a.ptr200 = inttoptr i64 %r.nat to ptr, !dbg !206
  %call201 = call i64 @conf_skip_ws(ptr %a.ptr200, i64 %apos199, i64 %call89), !dbg !206
  store i64 %call201, ptr %apos, align 8, !dbg !206
  %apos202 = load i64, ptr %apos, align 8, !dbg !206
  %a.ptr203 = inttoptr i64 %r.nat to ptr, !dbg !206
  %call204 = call i1 @conf_match(ptr %a.ptr203, i64 %apos202, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !206
  %p.nat205 = zext i1 %call204 to i64, !dbg !206
  %cond206 = trunc i64 %p.nat205 to i1, !dbg !206
  br i1 %cond206, label %then207, label %else208, !dbg !206

else195:                                          ; preds = %and.merge185
  br label %merge196, !dbg !204

merge196:                                         ; preds = %else195, %merge209
  %ifval224 = phi i64 [ %ifval223, %merge209 ], [ 0, %else195 ], !dbg !204
  br label %merge174, !dbg !204

then207:                                          ; preds = %then194
  store i64 1, ptr %default_val, align 8, !dbg !207
  %apos210 = load i64, ptr %apos, align 8, !dbg !208
  %add211 = add i64 %apos210, 4, !dbg !208
  store i64 %add211, ptr %apos, align 8, !dbg !208
  br label %merge209, !dbg !208

else208:                                          ; preds = %then194
  %apos212 = load i64, ptr %apos, align 8, !dbg !208
  %a.ptr213 = inttoptr i64 %r.nat to ptr, !dbg !208
  %call214 = call i1 @conf_match(ptr %a.ptr213, i64 %apos212, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !208
  %p.nat215 = zext i1 %call214 to i64, !dbg !208
  %cond216 = trunc i64 %p.nat215 to i1, !dbg !208
  br i1 %cond216, label %then217, label %else218, !dbg !208

merge209:                                         ; preds = %merge219, %then207
  %ifval223 = phi i64 [ %add211, %then207 ], [ %ifval222, %merge219 ], !dbg !204
  br label %merge196, !dbg !204

then217:                                          ; preds = %else208
  store i64 0, ptr %default_val, align 8, !dbg !209
  %apos220 = load i64, ptr %apos, align 8, !dbg !204
  %add221 = add i64 %apos220, 5, !dbg !204
  store i64 %add221, ptr %apos, align 8, !dbg !204
  br label %merge219, !dbg !204

else218:                                          ; preds = %else208
  br label %merge219, !dbg !204

merge219:                                         ; preds = %else218, %then217
  %ifval222 = phi i64 [ %add221, %then217 ], [ 0, %else218 ], !dbg !204
  br label %merge209, !dbg !204

then230:                                          ; preds = %else173
  %apos233 = load i64, ptr %apos, align 8, !dbg !210
  %add234 = add i64 %apos233, 4, !dbg !210
  store i64 %add234, ptr %apos, align 8, !dbg !210
  %apos235 = load i64, ptr %apos, align 8, !dbg !211
  %a.ptr236 = inttoptr i64 %r.nat to ptr, !dbg !211
  %call237 = call i64 @conf_skip_ws(ptr %a.ptr236, i64 %apos235, i64 %call89), !dbg !211
  store i64 %call237, ptr %apos, align 8, !dbg !211
  %apos238 = load i64, ptr %apos, align 8, !dbg !211
  %lt239 = icmp slt i64 %apos238, %call89, !dbg !211
  %lt.i64240 = zext i1 %lt239 to i64, !dbg !211
  %and.l241 = trunc i64 %lt.i64240 to i1, !dbg !211
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !211

else231:                                          ; preds = %else173
  %apos307 = load i64, ptr %apos, align 8, !dbg !212
  %a.ptr308 = inttoptr i64 %r.nat to ptr, !dbg !212
  %call309 = call i1 @conf_match(ptr %a.ptr308, i64 %apos307, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !212
  %p.nat310 = zext i1 %call309 to i64, !dbg !212
  %cond311 = trunc i64 %p.nat310 to i1, !dbg !212
  br i1 %cond311, label %then312, label %else313, !dbg !212

merge232:                                         ; preds = %merge314, %merge254
  %ifval479 = phi i64 [ %ifval306, %merge254 ], [ %ifval478, %merge314 ], !dbg !198
  br label %merge174, !dbg !198

and.rhs242:                                       ; preds = %then230
  %apos244 = load i64, ptr %apos, align 8, !dbg !211
  %a.ptr245 = inttoptr i64 %r.nat to ptr, !dbg !211
  %call246 = call i64 @byte_at(ptr %a.ptr245, i64 %apos244), !dbg !211
  %eq247 = icmp eq i64 %call246, 61, !dbg !211
  %eq.i64248 = zext i1 %eq247 to i64, !dbg !211
  %and.r249 = trunc i64 %eq.i64248 to i1, !dbg !211
  br label %and.merge243, !dbg !211

and.merge243:                                     ; preds = %and.rhs242, %then230
  %and250 = phi i64 [ 0, %then230 ], [ %eq.i64248, %and.rhs242 ], !dbg !211
  %cond251 = trunc i64 %and250 to i1, !dbg !211
  br i1 %cond251, label %then252, label %else253, !dbg !211

then252:                                          ; preds = %and.merge243
  %apos255 = load i64, ptr %apos, align 8, !dbg !213
  %add256 = add i64 %apos255, 1, !dbg !213
  store i64 %add256, ptr %apos, align 8, !dbg !213
  %apos257 = load i64, ptr %apos, align 8, !dbg !214
  %a.ptr258 = inttoptr i64 %r.nat to ptr, !dbg !214
  %call259 = call i64 @conf_skip_ws(ptr %a.ptr258, i64 %apos257, i64 %call89), !dbg !214
  store i64 %call259, ptr %apos, align 8, !dbg !214
  %apos260 = load i64, ptr %apos, align 8, !dbg !214
  %lt261 = icmp slt i64 %apos260, %call89, !dbg !214
  %lt.i64262 = zext i1 %lt261 to i64, !dbg !214
  %and.l263 = trunc i64 %lt.i64262 to i1, !dbg !214
  br i1 %and.l263, label %and.rhs264, label %and.merge265, !dbg !214

else253:                                          ; preds = %and.merge243
  br label %merge254, !dbg !212

merge254:                                         ; preds = %else253, %merge276
  %ifval306 = phi i64 [ %ifval305, %merge276 ], [ 0, %else253 ], !dbg !212
  br label %merge232, !dbg !212

and.rhs264:                                       ; preds = %then252
  %apos266 = load i64, ptr %apos, align 8, !dbg !214
  %a.ptr267 = inttoptr i64 %r.nat to ptr, !dbg !214
  %call268 = call i64 @byte_at(ptr %a.ptr267, i64 %apos266), !dbg !214
  %eq269 = icmp eq i64 %call268, 34, !dbg !214
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !214
  %and.r271 = trunc i64 %eq.i64270 to i1, !dbg !214
  br label %and.merge265, !dbg !214

and.merge265:                                     ; preds = %and.rhs264, %then252
  %and272 = phi i64 [ 0, %then252 ], [ %eq.i64270, %and.rhs264 ], !dbg !214
  %cond273 = trunc i64 %and272 to i1, !dbg !214
  br i1 %cond273, label %then274, label %else275, !dbg !214

then274:                                          ; preds = %and.merge265
  %apos277 = load i64, ptr %apos, align 8, !dbg !215
  %add278 = add i64 %apos277, 1, !dbg !215
  %ds = alloca i64, align 8, !dbg !215
  store i64 %add278, ptr %ds, align 8, !dbg !215
    #dbg_declare(ptr %ds, !139, !DIExpression(), !216)
  %de = alloca i64, align 8, !dbg !217
  store i64 %add278, ptr %de, align 8, !dbg !217
    #dbg_declare(ptr %de, !140, !DIExpression(), !218)
  br label %while.cond279, !dbg !219

else275:                                          ; preds = %and.merge265
  br label %merge276, !dbg !212

merge276:                                         ; preds = %else275, %while.end281
  %ifval305 = phi i64 [ %add304, %while.end281 ], [ 0, %else275 ], !dbg !212
  br label %merge254, !dbg !212

while.cond279:                                    ; preds = %merge294, %then274
  %de282 = load i64, ptr %de, align 8, !dbg !219
  %lt283 = icmp slt i64 %de282, %call89, !dbg !219
  %lt.i64284 = zext i1 %lt283 to i64, !dbg !219
  %cond285 = trunc i64 %lt.i64284 to i1, !dbg !219
  br i1 %cond285, label %while.body280, label %while.end281, !dbg !219

while.body280:                                    ; preds = %while.cond279
  %de286 = load i64, ptr %de, align 8, !dbg !219
  %a.ptr287 = inttoptr i64 %r.nat to ptr, !dbg !219
  %call288 = call i64 @byte_at(ptr %a.ptr287, i64 %de286), !dbg !219
  %eq289 = icmp eq i64 %call288, 34, !dbg !219
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !219
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !219
  br i1 %cond291, label %then292, label %else293, !dbg !219

while.end281:                                     ; preds = %then292, %while.cond279
  %de299 = load i64, ptr %de, align 8, !dbg !220
  %a.ptr300 = inttoptr i64 %r.nat to ptr, !dbg !220
  %call301 = call ptr @conf_substr(ptr %a.ptr300, i64 %add278, i64 %de299), !dbg !220
  %r.nat302 = ptrtoint ptr %call301 to i64, !dbg !220
  store i64 %r.nat302, ptr %description, align 8, !dbg !220
  %de303 = load i64, ptr %de, align 8, !dbg !212
  %add304 = add i64 %de303, 1, !dbg !212
  store i64 %add304, ptr %apos, align 8, !dbg !212
  br label %merge276, !dbg !212

then292:                                          ; preds = %while.body280
  br label %while.end281, !dbg !221

else293:                                          ; preds = %while.body280
  br label %merge294, !dbg !221

merge294:                                         ; preds = %else293, %post.break295
  %ifval296 = phi i64 [ 0, %post.break295 ], [ 0, %else293 ], !dbg !221
  %de297 = load i64, ptr %de, align 8, !dbg !222
  %add298 = add i64 %de297, 1, !dbg !222
  store i64 %add298, ptr %de, align 8, !dbg !222
  br label %while.cond279, !dbg !222

post.break295:                                    ; No predecessors!
  br label %merge294, !dbg !221

then312:                                          ; preds = %else231
  %apos315 = load i64, ptr %apos, align 8, !dbg !223
  %add316 = add i64 %apos315, 8, !dbg !223
  store i64 %add316, ptr %apos, align 8, !dbg !223
  %apos317 = load i64, ptr %apos, align 8, !dbg !224
  %a.ptr318 = inttoptr i64 %r.nat to ptr, !dbg !224
  %call319 = call i64 @conf_skip_ws(ptr %a.ptr318, i64 %apos317, i64 %call89), !dbg !224
  store i64 %call319, ptr %apos, align 8, !dbg !224
  %apos320 = load i64, ptr %apos, align 8, !dbg !224
  %lt321 = icmp slt i64 %apos320, %call89, !dbg !224
  %lt.i64322 = zext i1 %lt321 to i64, !dbg !224
  %and.l323 = trunc i64 %lt.i64322 to i1, !dbg !224
  br i1 %and.l323, label %and.rhs324, label %and.merge325, !dbg !224

else313:                                          ; preds = %else231
  %apos476 = load i64, ptr %apos, align 8, !dbg !198
  %add477 = add i64 %apos476, 1, !dbg !198
  store i64 %add477, ptr %apos, align 8, !dbg !198
  br label %merge314, !dbg !198

merge314:                                         ; preds = %else313, %merge336
  %ifval478 = phi i64 [ %ifval475, %merge336 ], [ %add477, %else313 ], !dbg !198
  br label %merge232, !dbg !198

and.rhs324:                                       ; preds = %then312
  %apos326 = load i64, ptr %apos, align 8, !dbg !224
  %a.ptr327 = inttoptr i64 %r.nat to ptr, !dbg !224
  %call328 = call i64 @byte_at(ptr %a.ptr327, i64 %apos326), !dbg !224
  %eq329 = icmp eq i64 %call328, 61, !dbg !224
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !224
  %and.r331 = trunc i64 %eq.i64330 to i1, !dbg !224
  br label %and.merge325, !dbg !224

and.merge325:                                     ; preds = %and.rhs324, %then312
  %and332 = phi i64 [ 0, %then312 ], [ %eq.i64330, %and.rhs324 ], !dbg !224
  %cond333 = trunc i64 %and332 to i1, !dbg !224
  br i1 %cond333, label %then334, label %else335, !dbg !224

then334:                                          ; preds = %and.merge325
  %apos337 = load i64, ptr %apos, align 8, !dbg !225
  %add338 = add i64 %apos337, 1, !dbg !225
  store i64 %add338, ptr %apos, align 8, !dbg !225
  %apos339 = load i64, ptr %apos, align 8, !dbg !226
  %a.ptr340 = inttoptr i64 %r.nat to ptr, !dbg !226
  %call341 = call i64 @conf_skip_ws(ptr %a.ptr340, i64 %apos339, i64 %call89), !dbg !226
  store i64 %call341, ptr %apos, align 8, !dbg !226
  %apos342 = load i64, ptr %apos, align 8, !dbg !226
  %lt343 = icmp slt i64 %apos342, %call89, !dbg !226
  %lt.i64344 = zext i1 %lt343 to i64, !dbg !226
  %and.l345 = trunc i64 %lt.i64344 to i1, !dbg !226
  br i1 %and.l345, label %and.rhs346, label %and.merge347, !dbg !226

else335:                                          ; preds = %and.merge325
  br label %merge336, !dbg !227

merge336:                                         ; preds = %else335, %merge358
  %ifval475 = phi i64 [ %ifval474, %merge358 ], [ 0, %else335 ], !dbg !227
  br label %merge314, !dbg !227

and.rhs346:                                       ; preds = %then334
  %apos348 = load i64, ptr %apos, align 8, !dbg !226
  %a.ptr349 = inttoptr i64 %r.nat to ptr, !dbg !226
  %call350 = call i64 @byte_at(ptr %a.ptr349, i64 %apos348), !dbg !226
  %eq351 = icmp eq i64 %call350, 91, !dbg !226
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !226
  %and.r353 = trunc i64 %eq.i64352 to i1, !dbg !226
  br label %and.merge347, !dbg !226

and.merge347:                                     ; preds = %and.rhs346, %then334
  %and354 = phi i64 [ 0, %then334 ], [ %eq.i64352, %and.rhs346 ], !dbg !226
  %cond355 = trunc i64 %and354 to i1, !dbg !226
  br i1 %cond355, label %then356, label %else357, !dbg !226

then356:                                          ; preds = %and.merge347
  %apos359 = load i64, ptr %apos, align 8, !dbg !228
  %add360 = add i64 %apos359, 1, !dbg !228
  store i64 %add360, ptr %apos, align 8, !dbg !228
  %first_req = alloca i64, align 8, !dbg !229
  store i64 1, ptr %first_req, align 8, !dbg !229
    #dbg_declare(ptr %first_req, !141, !DIExpression(), !230)
  br label %while.cond361, !dbg !231

else357:                                          ; preds = %and.merge347
  br label %merge358, !dbg !227

merge358:                                         ; preds = %else357, %merge470
  %ifval474 = phi i64 [ %ifval473, %merge470 ], [ 0, %else357 ], !dbg !227
  br label %merge336, !dbg !227

while.cond361:                                    ; preds = %merge417, %then402, %then356
  %apos364 = load i64, ptr %apos, align 8, !dbg !231
  %lt365 = icmp slt i64 %apos364, %call89, !dbg !231
  %lt.i64366 = zext i1 %lt365 to i64, !dbg !231
  %cond367 = trunc i64 %lt.i64366 to i1, !dbg !231
  br i1 %cond367, label %while.body362, label %while.end363, !dbg !231

while.body362:                                    ; preds = %while.cond361
  %apos368 = load i64, ptr %apos, align 8, !dbg !231
  %a.ptr369 = inttoptr i64 %r.nat to ptr, !dbg !231
  %call370 = call i64 @byte_at(ptr %a.ptr369, i64 %apos368), !dbg !231
  %eq371 = icmp eq i64 %call370, 93, !dbg !231
  %eq.i64372 = zext i1 %eq371 to i64, !dbg !231
  %cond373 = trunc i64 %eq.i64372 to i1, !dbg !231
  br i1 %cond373, label %then374, label %else375, !dbg !231

while.end363:                                     ; preds = %then391, %then374, %while.cond361
  %apos464 = load i64, ptr %apos, align 8, !dbg !232
  %lt465 = icmp slt i64 %apos464, %call89, !dbg !232
  %lt.i64466 = zext i1 %lt465 to i64, !dbg !232
  %cond467 = trunc i64 %lt.i64466 to i1, !dbg !232
  br i1 %cond467, label %then468, label %else469, !dbg !232

then374:                                          ; preds = %while.body362
  br label %while.end363, !dbg !233

else375:                                          ; preds = %while.body362
  br label %merge376, !dbg !233

merge376:                                         ; preds = %else375, %post.break377
  %ifval378 = phi i64 [ 0, %post.break377 ], [ 0, %else375 ], !dbg !233
  %apos379 = load i64, ptr %apos, align 8, !dbg !234
  %a.ptr380 = inttoptr i64 %r.nat to ptr, !dbg !234
  %call381 = call i64 @conf_skip_ws(ptr %a.ptr380, i64 %apos379, i64 %call89), !dbg !234
  store i64 %call381, ptr %apos, align 8, !dbg !234
  %apos382 = load i64, ptr %apos, align 8, !dbg !234
  %ge383 = icmp sge i64 %apos382, %call89, !dbg !234
  %ge.i64384 = zext i1 %ge383 to i64, !dbg !234
  %or.l = trunc i64 %ge.i64384 to i1, !dbg !234
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !234

post.break377:                                    ; No predecessors!
  br label %merge376, !dbg !233

or.rhs:                                           ; preds = %merge376
  %apos385 = load i64, ptr %apos, align 8, !dbg !234
  %a.ptr386 = inttoptr i64 %r.nat to ptr, !dbg !234
  %call387 = call i64 @byte_at(ptr %a.ptr386, i64 %apos385), !dbg !234
  %eq388 = icmp eq i64 %call387, 93, !dbg !234
  %eq.i64389 = zext i1 %eq388 to i64, !dbg !234
  br label %or.merge, !dbg !234

or.merge:                                         ; preds = %or.rhs, %merge376
  %or = phi i64 [ 1, %merge376 ], [ %eq.i64389, %or.rhs ], !dbg !234
  %cond390 = trunc i64 %or to i1, !dbg !234
  br i1 %cond390, label %then391, label %else392, !dbg !234

then391:                                          ; preds = %or.merge
  br label %while.end363, !dbg !235

else392:                                          ; preds = %or.merge
  br label %merge393, !dbg !235

merge393:                                         ; preds = %else392, %post.break394
  %ifval395 = phi i64 [ 0, %post.break394 ], [ 0, %else392 ], !dbg !235
  %apos396 = load i64, ptr %apos, align 8, !dbg !235
  %a.ptr397 = inttoptr i64 %r.nat to ptr, !dbg !235
  %call398 = call i64 @byte_at(ptr %a.ptr397, i64 %apos396), !dbg !235
  %eq399 = icmp eq i64 %call398, 44, !dbg !235
  %eq.i64400 = zext i1 %eq399 to i64, !dbg !235
  %cond401 = trunc i64 %eq.i64400 to i1, !dbg !235
  br i1 %cond401, label %then402, label %else403, !dbg !235

post.break394:                                    ; No predecessors!
  br label %merge393, !dbg !235

then402:                                          ; preds = %merge393
  %apos405 = load i64, ptr %apos, align 8, !dbg !236
  %add406 = add i64 %apos405, 1, !dbg !236
  store i64 %add406, ptr %apos, align 8, !dbg !236
  br label %while.cond361, !dbg !237

else403:                                          ; preds = %merge393
  br label %merge404, !dbg !237

merge404:                                         ; preds = %else403, %post.cont407
  %ifval408 = phi i64 [ 0, %post.cont407 ], [ 0, %else403 ], !dbg !237
  %apos409 = load i64, ptr %apos, align 8, !dbg !237
  %a.ptr410 = inttoptr i64 %r.nat to ptr, !dbg !237
  %call411 = call i64 @byte_at(ptr %a.ptr410, i64 %apos409), !dbg !237
  %eq412 = icmp eq i64 %call411, 34, !dbg !237
  %eq.i64413 = zext i1 %eq412 to i64, !dbg !237
  %cond414 = trunc i64 %eq.i64413 to i1, !dbg !237
  br i1 %cond414, label %then415, label %else416, !dbg !237

post.cont407:                                     ; No predecessors!
  br label %merge404, !dbg !237

then415:                                          ; preds = %merge404
  %apos418 = load i64, ptr %apos, align 8, !dbg !238
  %add419 = add i64 %apos418, 1, !dbg !238
  %rs = alloca i64, align 8, !dbg !238
  store i64 %add419, ptr %rs, align 8, !dbg !238
    #dbg_declare(ptr %rs, !142, !DIExpression(), !239)
  %re = alloca i64, align 8, !dbg !240
  store i64 %add419, ptr %re, align 8, !dbg !240
    #dbg_declare(ptr %re, !143, !DIExpression(), !241)
  br label %while.cond420, !dbg !242

else416:                                          ; preds = %merge404
  %apos461 = load i64, ptr %apos, align 8, !dbg !232
  %add462 = add i64 %apos461, 1, !dbg !232
  store i64 %add462, ptr %apos, align 8, !dbg !232
  br label %merge417, !dbg !232

merge417:                                         ; preds = %else416, %merge448
  %ifval463 = phi i64 [ %add460, %merge448 ], [ %add462, %else416 ], !dbg !232
  br label %while.cond361, !dbg !232

while.cond420:                                    ; preds = %merge435, %then415
  %re423 = load i64, ptr %re, align 8, !dbg !242
  %lt424 = icmp slt i64 %re423, %call89, !dbg !242
  %lt.i64425 = zext i1 %lt424 to i64, !dbg !242
  %cond426 = trunc i64 %lt.i64425 to i1, !dbg !242
  br i1 %cond426, label %while.body421, label %while.end422, !dbg !242

while.body421:                                    ; preds = %while.cond420
  %re427 = load i64, ptr %re, align 8, !dbg !242
  %a.ptr428 = inttoptr i64 %r.nat to ptr, !dbg !242
  %call429 = call i64 @byte_at(ptr %a.ptr428, i64 %re427), !dbg !242
  %eq430 = icmp eq i64 %call429, 34, !dbg !242
  %eq.i64431 = zext i1 %eq430 to i64, !dbg !242
  %cond432 = trunc i64 %eq.i64431 to i1, !dbg !242
  br i1 %cond432, label %then433, label %else434, !dbg !242

while.end422:                                     ; preds = %then433, %while.cond420
  %re440 = load i64, ptr %re, align 8, !dbg !243
  %a.ptr441 = inttoptr i64 %r.nat to ptr, !dbg !243
  %call442 = call ptr @conf_substr(ptr %a.ptr441, i64 %add419, i64 %re440), !dbg !243
  %r.nat443 = ptrtoint ptr %call442 to i64, !dbg !243
  %rname = alloca i64, align 8, !dbg !243
  store i64 %r.nat443, ptr %rname, align 8, !dbg !243
    #dbg_declare(ptr %rname, !144, !DIExpression(), !244)
  %first_req444 = load i64, ptr %first_req, align 8, !dbg !243
  %cond445 = trunc i64 %first_req444 to i1, !dbg !243
  br i1 %cond445, label %then446, label %else447, !dbg !243

then433:                                          ; preds = %while.body421
  br label %while.end422, !dbg !245

else434:                                          ; preds = %while.body421
  br label %merge435, !dbg !245

merge435:                                         ; preds = %else434, %post.break436
  %ifval437 = phi i64 [ 0, %post.break436 ], [ 0, %else434 ], !dbg !245
  %re438 = load i64, ptr %re, align 8, !dbg !246
  %add439 = add i64 %re438, 1, !dbg !246
  store i64 %add439, ptr %re, align 8, !dbg !246
  br label %while.cond420, !dbg !246

post.break436:                                    ; No predecessors!
  br label %merge435, !dbg !245

then446:                                          ; preds = %while.end422
  store i64 %r.nat443, ptr %requires_text, align 8, !dbg !247
  store i64 0, ptr %first_req, align 8, !dbg !248
  br label %merge448, !dbg !248

else447:                                          ; preds = %while.end422
  %requires_text449 = load ptr, ptr %requires_text, align 8, !dbg !249
  %v.i64450 = ptrtoint ptr %requires_text449 to i64, !dbg !249
  %a.ptr451 = inttoptr i64 %r.nat443 to ptr, !dbg !249
  %call452 = call ptr @scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), ptr %a.ptr451), !dbg !249
  %r.nat453 = ptrtoint ptr %call452 to i64, !dbg !249
  %a.ptr454 = inttoptr i64 %v.i64450 to ptr, !dbg !249
  %a.ptr455 = inttoptr i64 %r.nat453 to ptr, !dbg !249
  %call456 = call ptr @scat(ptr %a.ptr454, ptr %a.ptr455), !dbg !249
  %r.nat457 = ptrtoint ptr %call456 to i64, !dbg !249
  store i64 %r.nat457, ptr %requires_text, align 8, !dbg !249
  br label %merge448, !dbg !249

merge448:                                         ; preds = %else447, %then446
  %ifval458 = phi i64 [ 0, %then446 ], [ %r.nat457, %else447 ], !dbg !249
  %re459 = load i64, ptr %re, align 8, !dbg !250
  %add460 = add i64 %re459, 1, !dbg !250
  store i64 %add460, ptr %apos, align 8, !dbg !250
  br label %merge417, !dbg !250

then468:                                          ; preds = %while.end363
  %apos471 = load i64, ptr %apos, align 8, !dbg !227
  %add472 = add i64 %apos471, 1, !dbg !227
  store i64 %add472, ptr %apos, align 8, !dbg !227
  br label %merge470, !dbg !227

else469:                                          ; preds = %while.end363
  br label %merge470, !dbg !227

merge470:                                         ; preds = %else469, %then468
  %ifval473 = phi i64 [ %add472, %then468 ], [ 0, %else469 ], !dbg !227
  br label %merge358, !dbg !227

then484:                                          ; preds = %while.end137
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !198
  %aend487 = load i64, ptr %aend, align 8, !dbg !251
  %add488 = add i64 %aend487, 1, !dbg !251
  store i64 %add488, ptr %pos, align 8, !dbg !251
  br label %while.cond, !dbg !252

else485:                                          ; preds = %while.end137
  br label %merge486, !dbg !252

merge486:                                         ; preds = %else485, %post.cont489
  %ifval490 = phi i64 [ 0, %post.cont489 ], [ 0, %else485 ], !dbg !252
  %feat_count491 = load i64, ptr @feat_count, align 8, !dbg !252
  %lt492 = icmp slt i64 %feat_count491, 64, !dbg !252
  %lt.i64493 = zext i1 %lt492 to i64, !dbg !252
  %cond494 = trunc i64 %lt.i64493 to i1, !dbg !252
  br i1 %cond494, label %then495, label %else496, !dbg !252

post.cont489:                                     ; No predecessors!
  br label %merge486, !dbg !252

then495:                                          ; preds = %merge486
  %feat_count498 = load i64, ptr @feat_count, align 8, !dbg !253
  %idx = alloca i64, align 8, !dbg !253
  store i64 %feat_count498, ptr %idx, align 8, !dbg !253
    #dbg_declare(ptr %idx, !145, !DIExpression(), !254)
  %feat_name_ptrs = load i64, ptr @feat_name_ptrs, align 8, !dbg !253
  %name499 = load ptr, ptr %name, align 8, !dbg !253
  %v.i64500 = ptrtoint ptr %name499 to i64, !dbg !253
  %a.ptr501 = inttoptr i64 %v.i64500 to ptr, !dbg !253
  call void @conf_buf_set_str(i64 %feat_name_ptrs, i64 %feat_count498, ptr %a.ptr501), !dbg !253
  %feat_desc_ptrs = load i64, ptr @feat_desc_ptrs, align 8, !dbg !253
  %description502 = load ptr, ptr %description, align 8, !dbg !253
  %v.i64503 = ptrtoint ptr %description502 to i64, !dbg !253
  %a.ptr504 = inttoptr i64 %v.i64503 to ptr, !dbg !253
  call void @conf_buf_set_str(i64 %feat_desc_ptrs, i64 %feat_count498, ptr %a.ptr504), !dbg !253
  %feat_req_ptrs = load i64, ptr @feat_req_ptrs, align 8, !dbg !253
  %requires_text505 = load ptr, ptr %requires_text, align 8, !dbg !253
  %v.i64506 = ptrtoint ptr %requires_text505 to i64, !dbg !253
  %a.ptr507 = inttoptr i64 %v.i64506 to ptr, !dbg !253
  call void @conf_buf_set_str(i64 %feat_req_ptrs, i64 %feat_count498, ptr %a.ptr507), !dbg !253
  %feat_file_ptrs = load i64, ptr @feat_file_ptrs, align 8, !dbg !253
  %file_path508 = load ptr, ptr %file_path, align 8, !dbg !253
  %v.i64509 = ptrtoint ptr %file_path508 to i64, !dbg !253
  %a.ptr510 = inttoptr i64 %v.i64509 to ptr, !dbg !253
  call void @conf_buf_set_str(i64 %feat_file_ptrs, i64 %feat_count498, ptr %a.ptr510), !dbg !253
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !253
  %default_val511 = load i64, ptr %default_val, align 8, !dbg !253
  call void @conf_buf_set(i64 %feat_enabled, i64 %feat_count498, i64 %default_val511), !dbg !253
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !253
  %default_val512 = load i64, ptr %default_val, align 8, !dbg !253
  call void @conf_buf_set(i64 %feat_defaults, i64 %feat_count498, i64 %default_val512), !dbg !253
  %feat_count513 = load i64, ptr @feat_count, align 8, !dbg !151
  %add514 = add i64 %feat_count513, 1, !dbg !151
  store i64 %add514, ptr @feat_count, align 8, !dbg !151
  br label %merge497, !dbg !151

else496:                                          ; preds = %merge486
  br label %merge497, !dbg !151

merge497:                                         ; preds = %else496, %then495
  %ifval515 = phi i64 [ %add514, %then495 ], [ 0, %else496 ], !dbg !151
  br label %while.cond, !dbg !151
}

define i64 @conf_find_by_name(ptr %0) !dbg !255 {
entry:
  %name = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %name, align 8, !dbg !151
  %i = alloca i64, align 8, !dbg !258
  store i64 0, ptr %i, align 8, !dbg !258
    #dbg_declare(ptr %i, !257, !DIExpression(), !259)
  br label %while.cond, !dbg !260

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !260
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !260
  %lt = icmp slt i64 %i1, %feat_count, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond, label %while.body, label %while.end, !dbg !260

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !260
  %call = call ptr @conf_get_name(i64 %i2), !dbg !260
  %r.nat = ptrtoint ptr %call to i64, !dbg !260
  %name3 = load ptr, ptr %name, align 8, !dbg !260
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !260
  %streq = call i64 @str_eq(i64 %r.nat, i64 %v.i64), !dbg !260
  %cond4 = trunc i64 %streq to i1, !dbg !260
  br i1 %cond4, label %then, label %else, !dbg !260

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !261

then:                                             ; preds = %while.body
  %i5 = load i64, ptr %i, align 8, !dbg !262
  ret i64 %i5, !dbg !262

else:                                             ; preds = %while.body
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !263
  %add = add i64 %i6, 1, !dbg !263
  store i64 %add, ptr %i, align 8, !dbg !263
  br label %while.cond, !dbg !263
}

declare i64 @str_eq(ptr, ptr)

define internal void @conf_load_config(ptr %0) !dbg !264 {
entry:
  %path = alloca ptr, align 8, !dbg !261
  store ptr %0, ptr %path, align 8, !dbg !261
  %path1 = load ptr, ptr %path, align 8, !dbg !279
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !279
  %call = call ptr @conf_read_file(i64 %v.i64), !dbg !279
  %r.nat = ptrtoint ptr %call to i64, !dbg !279
  %content = alloca i64, align 8, !dbg !279
  store i64 %r.nat, ptr %content, align 8, !dbg !279
    #dbg_declare(ptr %content, !266, !DIExpression(), !280)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !279
  %call2 = call i64 @strlen(ptr %a.ptr), !dbg !279
  %eq = icmp eq i64 %call2, 0, !dbg !279
  %eq.i64 = zext i1 %eq to i64, !dbg !279
  %cond = trunc i64 %eq.i64 to i1, !dbg !279
  br i1 %cond, label %then, label %else, !dbg !279

then:                                             ; preds = %entry
  ret void, !dbg !281

else:                                             ; preds = %entry
  br label %merge, !dbg !281

merge:                                            ; preds = %else
  %a.ptr3 = inttoptr i64 %r.nat to ptr, !dbg !282
  %call4 = call i64 @strlen(ptr %a.ptr3), !dbg !282
  %slen = alloca i64, align 8, !dbg !282
  store i64 %call4, ptr %slen, align 8, !dbg !282
    #dbg_declare(ptr %slen, !267, !DIExpression(), !283)
  %pos = alloca i64, align 8, !dbg !284
  store i64 0, ptr %pos, align 8, !dbg !284
    #dbg_declare(ptr %pos, !268, !DIExpression(), !285)
  %in_features = alloca i64, align 8, !dbg !286
  store i64 0, ptr %in_features, align 8, !dbg !286
    #dbg_declare(ptr %in_features, !269, !DIExpression(), !287)
  br label %while.cond, !dbg !288

while.cond:                                       ; preds = %merge145, %then97, %then70, %then60, %merge54, %then37, %merge
  %pos5 = load i64, ptr %pos, align 8, !dbg !288
  %lt = icmp slt i64 %pos5, %call4, !dbg !288
  %lt.i64 = zext i1 %lt to i64, !dbg !288
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !288
  br i1 %cond6, label %while.body, label %while.end, !dbg !288

while.body:                                       ; preds = %while.cond
  %eol = alloca i64, align 8, !dbg !289
  %pos7 = load i64, ptr %pos, align 8, !dbg !289
  store i64 %pos7, ptr %eol, align 8, !dbg !289
    #dbg_declare(ptr %eol, !270, !DIExpression(), !290)
  br label %while.cond8, !dbg !291

while.end:                                        ; preds = %while.cond
  ret void, !dbg !292

while.cond8:                                      ; preds = %merge23, %while.body
  %eol11 = load i64, ptr %eol, align 8, !dbg !291
  %lt12 = icmp slt i64 %eol11, %call4, !dbg !291
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !291
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !291
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !291

while.body9:                                      ; preds = %while.cond8
  %eol15 = load i64, ptr %eol, align 8, !dbg !291
  %a.ptr16 = inttoptr i64 %r.nat to ptr, !dbg !291
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %eol15), !dbg !291
  %eq18 = icmp eq i64 %call17, 10, !dbg !291
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !291
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !291
  br i1 %cond20, label %then21, label %else22, !dbg !291

while.end10:                                      ; preds = %then21, %while.cond8
  %pos25 = load i64, ptr %pos, align 8, !dbg !293
  %eol26 = load i64, ptr %eol, align 8, !dbg !293
  %a.ptr27 = inttoptr i64 %r.nat to ptr, !dbg !293
  %call28 = call ptr @conf_substr(ptr %a.ptr27, i64 %pos25, i64 %eol26), !dbg !293
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !293
  %line = alloca i64, align 8, !dbg !293
  store i64 %r.nat29, ptr %line, align 8, !dbg !293
    #dbg_declare(ptr %line, !271, !DIExpression(), !294)
  %eol30 = load i64, ptr %eol, align 8, !dbg !295
  %add31 = add i64 %eol30, 1, !dbg !295
  store i64 %add31, ptr %pos, align 8, !dbg !295
  %a.ptr32 = inttoptr i64 %r.nat29 to ptr, !dbg !296
  %call33 = call i64 @strlen(ptr %a.ptr32), !dbg !296
  %llen = alloca i64, align 8, !dbg !296
  store i64 %call33, ptr %llen, align 8, !dbg !296
    #dbg_declare(ptr %llen, !272, !DIExpression(), !297)
  %eq34 = icmp eq i64 %call33, 0, !dbg !296
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !296
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !296
  br i1 %cond36, label %then37, label %else38, !dbg !296

then21:                                           ; preds = %while.body9
  br label %while.end10, !dbg !298

else22:                                           ; preds = %while.body9
  br label %merge23, !dbg !298

merge23:                                          ; preds = %else22, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else22 ], !dbg !298
  %eol24 = load i64, ptr %eol, align 8, !dbg !299
  %add = add i64 %eol24, 1, !dbg !299
  store i64 %add, ptr %eol, align 8, !dbg !299
  br label %while.cond8, !dbg !299

post.break:                                       ; No predecessors!
  br label %merge23, !dbg !298

then37:                                           ; preds = %while.end10
  br label %while.cond, !dbg !300

else38:                                           ; preds = %while.end10
  br label %merge39, !dbg !300

merge39:                                          ; preds = %else38, %post.cont
  %ifval40 = phi i64 [ 0, %post.cont ], [ 0, %else38 ], !dbg !300
  %a.ptr41 = inttoptr i64 %r.nat29 to ptr, !dbg !300
  %call42 = call i64 @byte_at(ptr %a.ptr41, i64 0), !dbg !300
  %eq43 = icmp eq i64 %call42, 91, !dbg !300
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !300
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !300
  br i1 %cond45, label %then46, label %else47, !dbg !300

post.cont:                                        ; No predecessors!
  br label %merge39, !dbg !300

then46:                                           ; preds = %merge39
  %a.ptr49 = inttoptr i64 %r.nat29 to ptr, !dbg !300
  %call50 = call i1 @conf_match(ptr %a.ptr49, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i64 %call33), !dbg !300
  %p.nat = zext i1 %call50 to i64, !dbg !300
  %cond51 = trunc i64 %p.nat to i1, !dbg !300
  br i1 %cond51, label %then52, label %else53, !dbg !300

else47:                                           ; preds = %merge39
  br label %merge48, !dbg !301

merge48:                                          ; preds = %else47, %post.cont56
  %ifval57 = phi i64 [ 0, %post.cont56 ], [ 0, %else47 ], !dbg !301
  %in_features58 = load i64, ptr %in_features, align 8, !dbg !301
  %not.cmp = icmp eq i64 %in_features58, 0, !dbg !301
  %not = zext i1 %not.cmp to i64, !dbg !301
  %cond59 = trunc i64 %not to i1, !dbg !301
  br i1 %cond59, label %then60, label %else61, !dbg !301

then52:                                           ; preds = %then46
  store i64 1, ptr %in_features, align 8, !dbg !302
  br label %merge54, !dbg !302

else53:                                           ; preds = %then46
  store i64 0, ptr %in_features, align 8, !dbg !303
  br label %merge54, !dbg !303

merge54:                                          ; preds = %else53, %then52
  %ifval55 = phi i64 [ 1, %then52 ], [ 0, %else53 ], !dbg !303
  br label %while.cond, !dbg !301

post.cont56:                                      ; No predecessors!
  br label %merge48, !dbg !301

then60:                                           ; preds = %merge48
  br label %while.cond, !dbg !304

else61:                                           ; preds = %merge48
  br label %merge62, !dbg !304

merge62:                                          ; preds = %else61, %post.cont63
  %ifval64 = phi i64 [ 0, %post.cont63 ], [ 0, %else61 ], !dbg !304
  %a.ptr65 = inttoptr i64 %r.nat29 to ptr, !dbg !304
  %call66 = call i64 @byte_at(ptr %a.ptr65, i64 0), !dbg !304
  %eq67 = icmp eq i64 %call66, 35, !dbg !304
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !304
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !304
  br i1 %cond69, label %then70, label %else71, !dbg !304

post.cont63:                                      ; No predecessors!
  br label %merge62, !dbg !304

then70:                                           ; preds = %merge62
  br label %while.cond, !dbg !305

else71:                                           ; preds = %merge62
  br label %merge72, !dbg !305

merge72:                                          ; preds = %else71, %post.cont73
  %ifval74 = phi i64 [ 0, %post.cont73 ], [ 0, %else71 ], !dbg !305
  %eq_pos = alloca i64, align 8, !dbg !306
  store i64 0, ptr %eq_pos, align 8, !dbg !306
    #dbg_declare(ptr %eq_pos, !273, !DIExpression(), !307)
  br label %while.cond75, !dbg !308

post.cont73:                                      ; No predecessors!
  br label %merge72, !dbg !305

while.cond75:                                     ; preds = %merge90, %merge72
  %eq_pos78 = load i64, ptr %eq_pos, align 8, !dbg !308
  %lt79 = icmp slt i64 %eq_pos78, %call33, !dbg !308
  %lt.i6480 = zext i1 %lt79 to i64, !dbg !308
  %cond81 = trunc i64 %lt.i6480 to i1, !dbg !308
  br i1 %cond81, label %while.body76, label %while.end77, !dbg !308

while.body76:                                     ; preds = %while.cond75
  %eq_pos82 = load i64, ptr %eq_pos, align 8, !dbg !308
  %a.ptr83 = inttoptr i64 %r.nat29 to ptr, !dbg !308
  %call84 = call i64 @byte_at(ptr %a.ptr83, i64 %eq_pos82), !dbg !308
  %eq85 = icmp eq i64 %call84, 61, !dbg !308
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !308
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !308
  br i1 %cond87, label %then88, label %else89, !dbg !308

while.end77:                                      ; preds = %then88, %while.cond75
  %eq_pos95 = load i64, ptr %eq_pos, align 8, !dbg !309
  %ge = icmp sge i64 %eq_pos95, %call33, !dbg !309
  %ge.i64 = zext i1 %ge to i64, !dbg !309
  %cond96 = trunc i64 %ge.i64 to i1, !dbg !309
  br i1 %cond96, label %then97, label %else98, !dbg !309

then88:                                           ; preds = %while.body76
  br label %while.end77, !dbg !310

else89:                                           ; preds = %while.body76
  br label %merge90, !dbg !310

merge90:                                          ; preds = %else89, %post.break91
  %ifval92 = phi i64 [ 0, %post.break91 ], [ 0, %else89 ], !dbg !310
  %eq_pos93 = load i64, ptr %eq_pos, align 8, !dbg !309
  %add94 = add i64 %eq_pos93, 1, !dbg !309
  store i64 %add94, ptr %eq_pos, align 8, !dbg !309
  br label %while.cond75, !dbg !309

post.break91:                                     ; No predecessors!
  br label %merge90, !dbg !310

then97:                                           ; preds = %while.end77
  br label %while.cond, !dbg !311

else98:                                           ; preds = %while.end77
  br label %merge99, !dbg !311

merge99:                                          ; preds = %else98, %post.cont100
  %ifval101 = phi i64 [ 0, %post.cont100 ], [ 0, %else98 ], !dbg !311
  %ke = alloca i64, align 8, !dbg !312
  %eq_pos102 = load i64, ptr %eq_pos, align 8, !dbg !312
  %sub = sub i64 %eq_pos102, 1, !dbg !312
  store i64 %sub, ptr %ke, align 8, !dbg !312
    #dbg_declare(ptr %ke, !274, !DIExpression(), !313)
  br label %while.cond103, !dbg !314

post.cont100:                                     ; No predecessors!
  br label %merge99, !dbg !311

while.cond103:                                    ; preds = %merge119, %merge99
  %ke106 = load i64, ptr %ke, align 8, !dbg !314
  %gt = icmp sgt i64 %ke106, 0, !dbg !314
  %gt.i64 = zext i1 %gt to i64, !dbg !314
  %cond107 = trunc i64 %gt.i64 to i1, !dbg !314
  br i1 %cond107, label %while.body104, label %while.end105, !dbg !314

while.body104:                                    ; preds = %while.cond103
  %ke108 = load i64, ptr %ke, align 8, !dbg !314
  %a.ptr109 = inttoptr i64 %r.nat29 to ptr, !dbg !314
  %call110 = call i64 @byte_at(ptr %a.ptr109, i64 %ke108), !dbg !314
  %ne = icmp ne i64 %call110, 32, !dbg !314
  %ne.i64 = zext i1 %ne to i64, !dbg !314
  %and.l = trunc i64 %ne.i64 to i1, !dbg !314
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !314

while.end105:                                     ; preds = %then117, %while.cond103
  %ke124 = load i64, ptr %ke, align 8, !dbg !315
  %add125 = add i64 %ke124, 1, !dbg !315
  %a.ptr126 = inttoptr i64 %r.nat29 to ptr, !dbg !315
  %call127 = call ptr @conf_substr(ptr %a.ptr126, i64 0, i64 %add125), !dbg !315
  %r.nat128 = ptrtoint ptr %call127 to i64, !dbg !315
  %key = alloca i64, align 8, !dbg !315
  store i64 %r.nat128, ptr %key, align 8, !dbg !315
    #dbg_declare(ptr %key, !275, !DIExpression(), !316)
  %vs = alloca i64, align 8, !dbg !317
  %eq_pos129 = load i64, ptr %eq_pos, align 8, !dbg !317
  %add130 = add i64 %eq_pos129, 1, !dbg !317
  store i64 %add130, ptr %vs, align 8, !dbg !317
    #dbg_declare(ptr %vs, !276, !DIExpression(), !318)
  %vs131 = load i64, ptr %vs, align 8, !dbg !319
  %a.ptr132 = inttoptr i64 %r.nat29 to ptr, !dbg !319
  %call133 = call i64 @conf_skip_ws(ptr %a.ptr132, i64 %vs131, i64 %call33), !dbg !319
  store i64 %call133, ptr %vs, align 8, !dbg !319
  %vs134 = load i64, ptr %vs, align 8, !dbg !320
  %a.ptr135 = inttoptr i64 %r.nat29 to ptr, !dbg !320
  %call136 = call ptr @conf_substr(ptr %a.ptr135, i64 %vs134, i64 %call33), !dbg !320
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !320
  %val = alloca i64, align 8, !dbg !320
  store i64 %r.nat137, ptr %val, align 8, !dbg !320
    #dbg_declare(ptr %val, !277, !DIExpression(), !321)
  %a.ptr138 = inttoptr i64 %r.nat128 to ptr, !dbg !292
  %call139 = call i64 @conf_find_by_name(ptr %a.ptr138), !dbg !292
  %idx = alloca i64, align 8, !dbg !292
  store i64 %call139, ptr %idx, align 8, !dbg !292
    #dbg_declare(ptr %idx, !278, !DIExpression(), !322)
  %ge140 = icmp sge i64 %call139, 0, !dbg !292
  %ge.i64141 = zext i1 %ge140 to i64, !dbg !292
  %cond142 = trunc i64 %ge.i64141 to i1, !dbg !292
  br i1 %cond142, label %then143, label %else144, !dbg !292

and.rhs:                                          ; preds = %while.body104
  %ke111 = load i64, ptr %ke, align 8, !dbg !314
  %a.ptr112 = inttoptr i64 %r.nat29 to ptr, !dbg !314
  %call113 = call i64 @byte_at(ptr %a.ptr112, i64 %ke111), !dbg !314
  %ne114 = icmp ne i64 %call113, 9, !dbg !314
  %ne.i64115 = zext i1 %ne114 to i64, !dbg !314
  %and.r = trunc i64 %ne.i64115 to i1, !dbg !314
  br label %and.merge, !dbg !314

and.merge:                                        ; preds = %and.rhs, %while.body104
  %and = phi i64 [ 0, %while.body104 ], [ %ne.i64115, %and.rhs ], !dbg !314
  %cond116 = trunc i64 %and to i1, !dbg !314
  br i1 %cond116, label %then117, label %else118, !dbg !314

then117:                                          ; preds = %and.merge
  br label %while.end105, !dbg !323

else118:                                          ; preds = %and.merge
  br label %merge119, !dbg !323

merge119:                                         ; preds = %else118, %post.break120
  %ifval121 = phi i64 [ 0, %post.break120 ], [ 0, %else118 ], !dbg !323
  %ke122 = load i64, ptr %ke, align 8, !dbg !324
  %sub123 = sub i64 %ke122, 1, !dbg !324
  store i64 %sub123, ptr %ke, align 8, !dbg !324
  br label %while.cond103, !dbg !324

post.break120:                                    ; No predecessors!
  br label %merge119, !dbg !323

then143:                                          ; preds = %while.end105
  %streq = call i64 @str_eq(i64 %r.nat137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !292
  %cond146 = trunc i64 %streq to i1, !dbg !292
  br i1 %cond146, label %then147, label %else148, !dbg !292

else144:                                          ; preds = %while.end105
  br label %merge145, !dbg !292

merge145:                                         ; preds = %else144, %merge149
  %ifval152 = phi i64 [ %ifval151, %merge149 ], [ 0, %else144 ], !dbg !292
  br label %while.cond, !dbg !292

then147:                                          ; preds = %then143
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !292
  call void @conf_buf_set(i64 %feat_enabled, i64 %call139, i64 1), !dbg !292
  br label %merge149, !dbg !292

else148:                                          ; preds = %then143
  %feat_enabled150 = load i64, ptr @feat_enabled, align 8, !dbg !292
  call void @conf_buf_set(i64 %feat_enabled150, i64 %call139, i64 0), !dbg !292
  br label %merge149, !dbg !292

merge149:                                         ; preds = %else148, %then147
  %ifval151 = phi i64 [ 0, %then147 ], [ 0, %else148 ], !dbg !292
  br label %merge145, !dbg !292
}

define internal void @conf_fwrite_str(i64 %0, ptr %1) !dbg !325 {
entry:
  %fp = alloca i64, align 8, !dbg !292
  store i64 %0, ptr %fp, align 8, !dbg !292
  %s = alloca ptr, align 8, !dbg !292
  store ptr %1, ptr %s, align 8, !dbg !292
  %s1 = load ptr, ptr %s, align 8, !dbg !328
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !328
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !328
  %call = call i64 @strlen(ptr %a.ptr), !dbg !328
  %len = alloca i64, align 8, !dbg !328
  store i64 %call, ptr %len, align 8, !dbg !328
    #dbg_declare(ptr %len, !327, !DIExpression(), !329)
  %eq = icmp eq i64 %call, 0, !dbg !328
  %eq.i64 = zext i1 %eq to i64, !dbg !328
  %cond = trunc i64 %eq.i64 to i1, !dbg !328
  br i1 %cond, label %then, label %else, !dbg !328

then:                                             ; preds = %entry
  ret void, !dbg !330

else:                                             ; preds = %entry
  br label %merge, !dbg !330

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !330
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !330
  %fp4 = load i64, ptr %fp, align 8, !dbg !330
  %a.ptr5 = inttoptr i64 %v.i643 to ptr, !dbg !330
  %call6 = call i64 @conf_fwrite(ptr %a.ptr5, i64 %call, i64 %fp4), !dbg !330
  ret void, !dbg !330
}

define i64 @conf_save_config(ptr %0) !dbg !331 {
entry:
  %path = alloca ptr, align 8, !dbg !330
  store ptr %0, ptr %path, align 8, !dbg !330
  %path1 = load ptr, ptr %path, align 8, !dbg !336
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !336
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !336
  %call = call i64 @conf_fopen_write(ptr %a.ptr), !dbg !336
  %fp = alloca i64, align 8, !dbg !336
  store i64 %call, ptr %fp, align 8, !dbg !336
    #dbg_declare(ptr %fp, !333, !DIExpression(), !337)
  %eq = icmp eq i64 %call, 0, !dbg !336
  %eq.i64 = zext i1 %eq to i64, !dbg !336
  %cond = trunc i64 %eq.i64 to i1, !dbg !336
  br i1 %cond, label %then, label %else, !dbg !336

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !336
  ret i64 0, !dbg !338

else:                                             ; preds = %entry
  br label %merge, !dbg !338

merge:                                            ; preds = %else
  %call2 = call ptr @fmt_newline_str(), !dbg !339
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !339
  %nl = alloca i64, align 8, !dbg !339
  store i64 %r.nat, ptr %nl, align 8, !dbg !339
    #dbg_declare(ptr %nl, !334, !DIExpression(), !340)
  call void @conf_fwrite_str(i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !339
  %a.ptr3 = inttoptr i64 %r.nat to ptr, !dbg !339
  call void @conf_fwrite_str(i64 %call, ptr %a.ptr3), !dbg !339
  %i = alloca i64, align 8, !dbg !341
  store i64 0, ptr %i, align 8, !dbg !341
    #dbg_declare(ptr %i, !335, !DIExpression(), !342)
  br label %while.cond, !dbg !343

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !343
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !343
  %lt = icmp slt i64 %i4, %feat_count, !dbg !343
  %lt.i64 = zext i1 %lt to i64, !dbg !343
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !343
  br i1 %cond5, label %while.body, label %while.end, !dbg !343

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 8, !dbg !343
  %call7 = call ptr @conf_get_name(i64 %i6), !dbg !343
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !343
  %a.ptr9 = inttoptr i64 %r.nat8 to ptr, !dbg !343
  call void @conf_fwrite_str(i64 %call, ptr %a.ptr9), !dbg !343
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !343
  %i10 = load i64, ptr %i, align 8, !dbg !343
  %call11 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i10), !dbg !343
  %ne = icmp ne i64 %call11, 0, !dbg !343
  %ne.i64 = zext i1 %ne to i64, !dbg !343
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !343
  br i1 %cond12, label %then13, label %else14, !dbg !343

while.end:                                        ; preds = %while.cond
  call void @conf_fclose(i64 %call), !dbg !344
  ret i64 1, !dbg !345

then13:                                           ; preds = %while.body
  call void @conf_fwrite_str(i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !343
  br label %merge15, !dbg !343

else14:                                           ; preds = %while.body
  call void @conf_fwrite_str(i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !343
  br label %merge15, !dbg !343

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 0, %then13 ], [ 0, %else14 ], !dbg !343
  %a.ptr16 = inttoptr i64 %r.nat to ptr, !dbg !343
  call void @conf_fwrite_str(i64 %call, ptr %a.ptr16), !dbg !343
  %i17 = load i64, ptr %i, align 8, !dbg !344
  %add = add i64 %i17, 1, !dbg !344
  store i64 %add, ptr %i, align 8, !dbg !344
  br label %while.cond, !dbg !344
}

define void @conf_resolve_deps(i64 %0) !dbg !346 {
entry:
  %idx = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %idx, align 8, !dbg !345
  %idx1 = load i64, ptr %idx, align 8, !dbg !354
  %call = call ptr @conf_get_reqs(i64 %idx1), !dbg !354
  %r.nat = ptrtoint ptr %call to i64, !dbg !354
  %reqs = alloca i64, align 8, !dbg !354
  store i64 %r.nat, ptr %reqs, align 8, !dbg !354
    #dbg_declare(ptr %reqs, !348, !DIExpression(), !355)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !356
  %call2 = call i64 @strlen(ptr %a.ptr), !dbg !356
  %rlen = alloca i64, align 8, !dbg !356
  store i64 %call2, ptr %rlen, align 8, !dbg !356
    #dbg_declare(ptr %rlen, !349, !DIExpression(), !357)
  %eq = icmp eq i64 %call2, 0, !dbg !356
  %eq.i64 = zext i1 %eq to i64, !dbg !356
  %cond = trunc i64 %eq.i64 to i1, !dbg !356
  br i1 %cond, label %then, label %else, !dbg !356

then:                                             ; preds = %entry
  ret void, !dbg !358

else:                                             ; preds = %entry
  br label %merge, !dbg !358

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !359
  store i64 0, ptr %pos, align 8, !dbg !359
    #dbg_declare(ptr %pos, !350, !DIExpression(), !360)
  br label %while.cond, !dbg !361

while.cond:                                       ; preds = %merge36, %merge
  %pos3 = load i64, ptr %pos, align 8, !dbg !361
  %lt = icmp slt i64 %pos3, %call2, !dbg !361
  %lt.i64 = zext i1 %lt to i64, !dbg !361
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !361
  br i1 %cond4, label %while.body, label %while.end, !dbg !361

while.body:                                       ; preds = %while.cond
  %end = alloca i64, align 8, !dbg !362
  %pos5 = load i64, ptr %pos, align 8, !dbg !362
  store i64 %pos5, ptr %end, align 8, !dbg !362
    #dbg_declare(ptr %end, !351, !DIExpression(), !363)
  br label %while.cond6, !dbg !364

while.end:                                        ; preds = %while.cond
  ret void, !dbg !365

while.cond6:                                      ; preds = %merge21, %while.body
  %end9 = load i64, ptr %end, align 8, !dbg !364
  %lt10 = icmp slt i64 %end9, %call2, !dbg !364
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !364
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !364
  br i1 %cond12, label %while.body7, label %while.end8, !dbg !364

while.body7:                                      ; preds = %while.cond6
  %end13 = load i64, ptr %end, align 8, !dbg !364
  %a.ptr14 = inttoptr i64 %r.nat to ptr, !dbg !364
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %end13), !dbg !364
  %eq16 = icmp eq i64 %call15, 44, !dbg !364
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !364
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !364
  br i1 %cond18, label %then19, label %else20, !dbg !364

while.end8:                                       ; preds = %then19, %while.cond6
  %pos23 = load i64, ptr %pos, align 8, !dbg !366
  %end24 = load i64, ptr %end, align 8, !dbg !366
  %a.ptr25 = inttoptr i64 %r.nat to ptr, !dbg !366
  %call26 = call ptr @conf_substr(ptr %a.ptr25, i64 %pos23, i64 %end24), !dbg !366
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !366
  %dep_name = alloca i64, align 8, !dbg !366
  store i64 %r.nat27, ptr %dep_name, align 8, !dbg !366
    #dbg_declare(ptr %dep_name, !352, !DIExpression(), !367)
  %a.ptr28 = inttoptr i64 %r.nat27 to ptr, !dbg !368
  %call29 = call i64 @conf_find_by_name(ptr %a.ptr28), !dbg !368
  %dep_idx = alloca i64, align 8, !dbg !368
  store i64 %call29, ptr %dep_idx, align 8, !dbg !368
    #dbg_declare(ptr %dep_idx, !353, !DIExpression(), !369)
  %ge = icmp sge i64 %call29, 0, !dbg !368
  %ge.i64 = zext i1 %ge to i64, !dbg !368
  %and.l = trunc i64 %ge.i64 to i1, !dbg !368
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !368

then19:                                           ; preds = %while.body7
  br label %while.end8, !dbg !370

else20:                                           ; preds = %while.body7
  br label %merge21, !dbg !370

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !370
  %end22 = load i64, ptr %end, align 8, !dbg !371
  %add = add i64 %end22, 1, !dbg !371
  store i64 %add, ptr %end, align 8, !dbg !371
  br label %while.cond6, !dbg !371

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !370

and.rhs:                                          ; preds = %while.end8
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !368
  %call30 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %call29), !dbg !368
  %eq31 = icmp eq i64 %call30, 0, !dbg !368
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !368
  %and.r = trunc i64 %eq.i6432 to i1, !dbg !368
  br label %and.merge, !dbg !368

and.merge:                                        ; preds = %and.rhs, %while.end8
  %and = phi i64 [ 0, %while.end8 ], [ %eq.i6432, %and.rhs ], !dbg !368
  %cond33 = trunc i64 %and to i1, !dbg !368
  br i1 %cond33, label %then34, label %else35, !dbg !368

then34:                                           ; preds = %and.merge
  %feat_enabled37 = load i64, ptr @feat_enabled, align 8, !dbg !368
  call void @conf_buf_set(i64 %feat_enabled37, i64 %call29, i64 1), !dbg !368
  call void @conf_resolve_deps(i64 %call29), !dbg !368
  br label %merge36, !dbg !368

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !368

merge36:                                          ; preds = %else35, %then34
  %ifval38 = phi i64 [ 0, %then34 ], [ 0, %else35 ], !dbg !368
  %end39 = load i64, ptr %end, align 8, !dbg !365
  %add40 = add i64 %end39, 1, !dbg !365
  store i64 %add40, ptr %pos, align 8, !dbg !365
  br label %while.cond, !dbg !365
}

define ptr @conf_check_required_by(i64 %0) !dbg !372 {
entry:
  %idx = alloca i64, align 8, !dbg !365
  store i64 %0, ptr %idx, align 8, !dbg !365
  %idx1 = load i64, ptr %idx, align 8, !dbg !382
  %call = call ptr @conf_get_name(i64 %idx1), !dbg !382
  %r.nat = ptrtoint ptr %call to i64, !dbg !382
  %name = alloca i64, align 8, !dbg !382
  store i64 %r.nat, ptr %name, align 8, !dbg !382
    #dbg_declare(ptr %name, !374, !DIExpression(), !383)
  %result = alloca ptr, align 8, !dbg !384
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !384
    #dbg_declare(ptr %result, !375, !DIExpression(), !385)
  %i = alloca i64, align 8, !dbg !386
  store i64 0, ptr %i, align 8, !dbg !386
    #dbg_declare(ptr %i, !376, !DIExpression(), !387)
  br label %while.cond, !dbg !388

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !388
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !388
  %lt = icmp slt i64 %i2, %feat_count, !dbg !388
  %lt.i64 = zext i1 %lt to i64, !dbg !388
  %cond = trunc i64 %lt.i64 to i1, !dbg !388
  br i1 %cond, label %while.body, label %while.end, !dbg !388

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !388
  %idx4 = load i64, ptr %idx, align 8, !dbg !388
  %ne = icmp ne i64 %i3, %idx4, !dbg !388
  %ne.i64 = zext i1 %ne to i64, !dbg !388
  %and.l = trunc i64 %ne.i64 to i1, !dbg !388
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !388

while.end:                                        ; preds = %while.cond
  %result74 = load ptr, ptr %result, align 8, !dbg !389
  %v.i6475 = ptrtoint ptr %result74 to i64, !dbg !389
  %ret.ptr = inttoptr i64 %v.i6475 to ptr, !dbg !389
  ret ptr %ret.ptr, !dbg !389

and.rhs:                                          ; preds = %while.body
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !388
  %i5 = load i64, ptr %i, align 8, !dbg !388
  %call6 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i5), !dbg !388
  %ne7 = icmp ne i64 %call6, 0, !dbg !388
  %ne.i648 = zext i1 %ne7 to i64, !dbg !388
  %and.r = trunc i64 %ne.i648 to i1, !dbg !388
  br label %and.merge, !dbg !388

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i648, %and.rhs ], !dbg !388
  %cond9 = trunc i64 %and to i1, !dbg !388
  br i1 %cond9, label %then, label %else, !dbg !388

then:                                             ; preds = %and.merge
  %i10 = load i64, ptr %i, align 8, !dbg !390
  %call11 = call ptr @conf_get_reqs(i64 %i10), !dbg !390
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !390
  %reqs = alloca i64, align 8, !dbg !390
  store i64 %r.nat12, ptr %reqs, align 8, !dbg !390
    #dbg_declare(ptr %reqs, !377, !DIExpression(), !391)
  %a.ptr = inttoptr i64 %r.nat12 to ptr, !dbg !392
  %call13 = call i64 @strlen(ptr %a.ptr), !dbg !392
  %rlen = alloca i64, align 8, !dbg !392
  store i64 %call13, ptr %rlen, align 8, !dbg !392
    #dbg_declare(ptr %rlen, !378, !DIExpression(), !393)
  %pos = alloca i64, align 8, !dbg !394
  store i64 0, ptr %pos, align 8, !dbg !394
    #dbg_declare(ptr %pos, !379, !DIExpression(), !395)
  br label %while.cond14, !dbg !396

else:                                             ; preds = %and.merge
  br label %merge, !dbg !397

merge:                                            ; preds = %else, %while.end16
  %ifval71 = phi i64 [ 0, %while.end16 ], [ 0, %else ], !dbg !397
  %i72 = load i64, ptr %i, align 8, !dbg !398
  %add73 = add i64 %i72, 1, !dbg !398
  store i64 %add73, ptr %i, align 8, !dbg !398
  br label %while.cond, !dbg !398

while.cond14:                                     ; preds = %merge45, %then
  %pos17 = load i64, ptr %pos, align 8, !dbg !396
  %lt18 = icmp slt i64 %pos17, %call13, !dbg !396
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !396
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !396
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !396

while.body15:                                     ; preds = %while.cond14
  %end = alloca i64, align 8, !dbg !399
  %pos21 = load i64, ptr %pos, align 8, !dbg !399
  store i64 %pos21, ptr %end, align 8, !dbg !399
    #dbg_declare(ptr %end, !380, !DIExpression(), !400)
  br label %while.cond22, !dbg !401

while.end16:                                      ; preds = %while.cond14
  br label %merge, !dbg !397

while.cond22:                                     ; preds = %merge35, %while.body15
  %end25 = load i64, ptr %end, align 8, !dbg !401
  %lt26 = icmp slt i64 %end25, %call13, !dbg !401
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !401
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !401
  br i1 %cond28, label %while.body23, label %while.end24, !dbg !401

while.body23:                                     ; preds = %while.cond22
  %end29 = load i64, ptr %end, align 8, !dbg !401
  %a.ptr30 = inttoptr i64 %r.nat12 to ptr, !dbg !401
  %call31 = call i64 @byte_at(ptr %a.ptr30, i64 %end29), !dbg !401
  %eq = icmp eq i64 %call31, 44, !dbg !401
  %eq.i64 = zext i1 %eq to i64, !dbg !401
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !401
  br i1 %cond32, label %then33, label %else34, !dbg !401

while.end24:                                      ; preds = %then33, %while.cond22
  %pos37 = load i64, ptr %pos, align 8, !dbg !402
  %end38 = load i64, ptr %end, align 8, !dbg !402
  %a.ptr39 = inttoptr i64 %r.nat12 to ptr, !dbg !402
  %call40 = call ptr @conf_substr(ptr %a.ptr39, i64 %pos37, i64 %end38), !dbg !402
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !402
  %dep = alloca i64, align 8, !dbg !402
  store i64 %r.nat41, ptr %dep, align 8, !dbg !402
    #dbg_declare(ptr %dep, !381, !DIExpression(), !403)
  %streq = call i64 @str_eq(i64 %r.nat41, i64 %r.nat), !dbg !402
  %cond42 = trunc i64 %streq to i1, !dbg !402
  br i1 %cond42, label %then43, label %else44, !dbg !402

then33:                                           ; preds = %while.body23
  br label %while.end24, !dbg !404

else34:                                           ; preds = %while.body23
  br label %merge35, !dbg !404

merge35:                                          ; preds = %else34, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else34 ], !dbg !404
  %end36 = load i64, ptr %end, align 8, !dbg !405
  %add = add i64 %end36, 1, !dbg !405
  store i64 %add, ptr %end, align 8, !dbg !405
  br label %while.cond22, !dbg !405

post.break:                                       ; No predecessors!
  br label %merge35, !dbg !404

then43:                                           ; preds = %while.end24
  %result46 = load ptr, ptr %result, align 8, !dbg !402
  %v.i64 = ptrtoint ptr %result46 to i64, !dbg !402
  %a.ptr47 = inttoptr i64 %v.i64 to ptr, !dbg !402
  %call48 = call i64 @strlen(ptr %a.ptr47), !dbg !402
  %gt = icmp sgt i64 %call48, 0, !dbg !402
  %gt.i64 = zext i1 %gt to i64, !dbg !402
  %cond49 = trunc i64 %gt.i64 to i1, !dbg !402
  br i1 %cond49, label %then50, label %else51, !dbg !402

else44:                                           ; preds = %while.end24
  br label %merge45, !dbg !406

merge45:                                          ; preds = %else44, %merge52
  %ifval68 = phi i64 [ %r.nat67, %merge52 ], [ 0, %else44 ], !dbg !406
  %end69 = load i64, ptr %end, align 8, !dbg !397
  %add70 = add i64 %end69, 1, !dbg !397
  store i64 %add70, ptr %pos, align 8, !dbg !397
  br label %while.cond14, !dbg !397

then50:                                           ; preds = %then43
  %result53 = load ptr, ptr %result, align 8, !dbg !407
  %v.i6454 = ptrtoint ptr %result53 to i64, !dbg !407
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !407
  %call56 = call ptr @scat(ptr %a.ptr55, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !407
  %r.nat57 = ptrtoint ptr %call56 to i64, !dbg !407
  store i64 %r.nat57, ptr %result, align 8, !dbg !407
  br label %merge52, !dbg !407

else51:                                           ; preds = %then43
  br label %merge52, !dbg !407

merge52:                                          ; preds = %else51, %then50
  %ifval58 = phi i64 [ %r.nat57, %then50 ], [ 0, %else51 ], !dbg !407
  %result59 = load ptr, ptr %result, align 8, !dbg !406
  %v.i6460 = ptrtoint ptr %result59 to i64, !dbg !406
  %i61 = load i64, ptr %i, align 8, !dbg !406
  %call62 = call ptr @conf_get_name(i64 %i61), !dbg !406
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !406
  %a.ptr64 = inttoptr i64 %v.i6460 to ptr, !dbg !406
  %a.ptr65 = inttoptr i64 %r.nat63 to ptr, !dbg !406
  %call66 = call ptr @scat(ptr %a.ptr64, ptr %a.ptr65), !dbg !406
  %r.nat67 = ptrtoint ptr %call66 to i64, !dbg !406
  store i64 %r.nat67, ptr %result, align 8, !dbg !406
  br label %merge45, !dbg !406
}

define i64 @conf_get_count() !dbg !408 {
entry:
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !409
  ret i64 %feat_count, !dbg !409
}

define i64 @conf_get_cursor() !dbg !410 {
entry:
  %cursor = load i64, ptr @cursor, align 8, !dbg !411
  ret i64 %cursor, !dbg !411
}

define void @conf_set_cursor(i64 %0) !dbg !412 {
entry:
  %v = alloca i64, align 8, !dbg !411
  store i64 %0, ptr %v, align 8, !dbg !411
  %v1 = load i64, ptr %v, align 8, !dbg !413
  store i64 %v1, ptr @cursor, align 8, !dbg !413
  ret void, !dbg !413
}

define i1 @conf_is_dirty() !dbg !414 {
entry:
  %dirty = load i64, ptr @dirty, align 8, !dbg !415
  %r.i1 = trunc i64 %dirty to i1, !dbg !415
  ret i1 %r.i1, !dbg !415
}

define void @conf_set_dirty(i1 %0) !dbg !416 {
entry:
  %v = alloca i64, align 8, !dbg !415
  %p.nat = zext i1 %0 to i64, !dbg !415
  store i64 %p.nat, ptr %v, align 8, !dbg !415
  %v1 = load i64, ptr %v, align 8, !dbg !417
  store i64 %v1, ptr @dirty, align 8, !dbg !417
  ret void, !dbg !417
}

define i64 @conf_get_enabled(i64 %0) !dbg !418 {
entry:
  %idx = alloca i64, align 8, !dbg !417
  store i64 %0, ptr %idx, align 8, !dbg !417
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !419
  %idx1 = load i64, ptr %idx, align 8, !dbg !419
  %call = call i64 @conf_buf_get(i64 %feat_enabled, i64 %idx1), !dbg !419
  ret i64 %call, !dbg !419
}

define i64 @conf_get_default(i64 %0) !dbg !420 {
entry:
  %idx = alloca i64, align 8, !dbg !419
  store i64 %0, ptr %idx, align 8, !dbg !419
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !421
  %idx1 = load i64, ptr %idx, align 8, !dbg !421
  %call = call i64 @conf_buf_get(i64 %feat_defaults, i64 %idx1), !dbg !421
  ret i64 %call, !dbg !421
}

define void @conf_set_enabled(i64 %0, i64 %1) !dbg !422 {
entry:
  %idx = alloca i64, align 8, !dbg !421
  store i64 %0, ptr %idx, align 8, !dbg !421
  %val = alloca i64, align 8, !dbg !421
  store i64 %1, ptr %val, align 8, !dbg !421
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !421
  %idx1 = load i64, ptr %idx, align 8, !dbg !421
  %val2 = load i64, ptr %val, align 8, !dbg !421
  call void @conf_buf_set(i64 %feat_enabled, i64 %idx1, i64 %val2), !dbg !421
  ret void, !dbg !421
}

define void @conf_reset_all_defaults() !dbg !423 {
entry:
  %i = alloca i64, align 8, !dbg !426
  store i64 0, ptr %i, align 8, !dbg !426
    #dbg_declare(ptr %i, !425, !DIExpression(), !427)
  br label %while.cond, !dbg !428

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !428
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !428
  %lt = icmp slt i64 %i1, %feat_count, !dbg !428
  %lt.i64 = zext i1 %lt to i64, !dbg !428
  %cond = trunc i64 %lt.i64 to i1, !dbg !428
  br i1 %cond, label %while.body, label %while.end, !dbg !428

while.body:                                       ; preds = %while.cond
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !428
  %i2 = load i64, ptr %i, align 8, !dbg !428
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !428
  %i3 = load i64, ptr %i, align 8, !dbg !428
  %call = call i64 @conf_buf_get(i64 %feat_defaults, i64 %i3), !dbg !428
  call void @conf_buf_set(i64 %feat_enabled, i64 %i2, i64 %call), !dbg !428
  %i4 = load i64, ptr %i, align 8, !dbg !429
  %add = add i64 %i4, 1, !dbg !429
  store i64 %add, ptr %i, align 8, !dbg !429
  br label %while.cond, !dbg !429

while.end:                                        ; preds = %while.cond
  ret void, !dbg !429
}

declare void @conf_render()

declare void @conf_tui_loop()

define internal void @conf_list() !dbg !430 {
entry:
  %i = alloca i64, align 8, !dbg !436
  store i64 0, ptr %i, align 8, !dbg !436
    #dbg_declare(ptr %i, !432, !DIExpression(), !437)
  br label %while.cond, !dbg !438

while.cond:                                       ; preds = %merge27, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !438
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !438
  %lt = icmp slt i64 %i1, %feat_count, !dbg !438
  %lt.i64 = zext i1 %lt to i64, !dbg !438
  %cond = trunc i64 %lt.i64 to i1, !dbg !438
  br i1 %cond, label %while.body, label %while.end, !dbg !438

while.body:                                       ; preds = %while.cond
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !439
  %i2 = load i64, ptr %i, align 8, !dbg !439
  %call = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i2), !dbg !439
  %ne = icmp ne i64 %call, 0, !dbg !439
  %ne.i64 = zext i1 %ne to i64, !dbg !439
  %enabled = alloca i64, align 8, !dbg !439
  store i64 %ne.i64, ptr %enabled, align 8, !dbg !439
    #dbg_declare(ptr %enabled, !433, !DIExpression(), !440)
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !439
  br i1 %cond3, label %then, label %else, !dbg !439

while.end:                                        ; preds = %while.cond
  %feat_count31 = load i64, ptr @feat_count, align 8, !dbg !441
  %call32 = call ptr @__vela_i64_to_string(i64 %feat_count31), !dbg !441
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !441
  %a.ptr34 = inttoptr i64 %r.nat33 to ptr, !dbg !441
  call void @eprint(ptr %a.ptr34), !dbg !441
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !441
  ret void, !dbg !441

then:                                             ; preds = %while.body
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !439
  br label %merge, !dbg !439

else:                                             ; preds = %while.body
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !439
  br label %merge, !dbg !439

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !439
  %i4 = load i64, ptr %i, align 8, !dbg !439
  %call5 = call ptr @conf_get_name(i64 %i4), !dbg !439
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !439
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !439
  call void @print(ptr %a.ptr), !dbg !439
  %i6 = load i64, ptr %i, align 8, !dbg !442
  %call7 = call ptr @conf_get_desc(i64 %i6), !dbg !442
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !442
  %desc = alloca i64, align 8, !dbg !442
  store i64 %r.nat8, ptr %desc, align 8, !dbg !442
    #dbg_declare(ptr %desc, !434, !DIExpression(), !443)
  %a.ptr9 = inttoptr i64 %r.nat8 to ptr, !dbg !442
  %call10 = call i64 @strlen(ptr %a.ptr9), !dbg !442
  %gt = icmp sgt i64 %call10, 0, !dbg !442
  %gt.i64 = zext i1 %gt to i64, !dbg !442
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !442
  br i1 %cond11, label %then12, label %else13, !dbg !442

then12:                                           ; preds = %merge
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !442
  %a.ptr15 = inttoptr i64 %r.nat8 to ptr, !dbg !442
  call void @print(ptr %a.ptr15), !dbg !442
  br label %merge14, !dbg !442

else13:                                           ; preds = %merge
  br label %merge14, !dbg !442

merge14:                                          ; preds = %else13, %then12
  %ifval16 = phi i64 [ 0, %then12 ], [ 0, %else13 ], !dbg !442
  %i17 = load i64, ptr %i, align 8, !dbg !444
  %call18 = call ptr @conf_get_reqs(i64 %i17), !dbg !444
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !444
  %reqs = alloca i64, align 8, !dbg !444
  store i64 %r.nat19, ptr %reqs, align 8, !dbg !444
    #dbg_declare(ptr %reqs, !435, !DIExpression(), !445)
  %a.ptr20 = inttoptr i64 %r.nat19 to ptr, !dbg !444
  %call21 = call i64 @strlen(ptr %a.ptr20), !dbg !444
  %gt22 = icmp sgt i64 %call21, 0, !dbg !444
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !444
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !444
  br i1 %cond24, label %then25, label %else26, !dbg !444

then25:                                           ; preds = %merge14
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !444
  %a.ptr28 = inttoptr i64 %r.nat19 to ptr, !dbg !444
  call void @print(ptr %a.ptr28), !dbg !444
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !444
  br label %merge27, !dbg !444

else26:                                           ; preds = %merge14
  br label %merge27, !dbg !444

merge27:                                          ; preds = %else26, %then25
  %ifval29 = phi i64 [ 0, %then25 ], [ 0, %else26 ], !dbg !444
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !444
  %i30 = load i64, ptr %i, align 8, !dbg !441
  %add = add i64 %i30, 1, !dbg !441
  store i64 %add, ptr %i, align 8, !dbg !441
  br label %while.cond, !dbg !441
}

define internal void @conf_enable(ptr %0) !dbg !446 {
entry:
  %name = alloca ptr, align 8, !dbg !441
  store ptr %0, ptr %name, align 8, !dbg !441
  %name1 = load ptr, ptr %name, align 8, !dbg !449
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !449
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !449
  %call = call i64 @conf_find_by_name(ptr %a.ptr), !dbg !449
  %idx = alloca i64, align 8, !dbg !449
  store i64 %call, ptr %idx, align 8, !dbg !449
    #dbg_declare(ptr %idx, !448, !DIExpression(), !450)
  %lt = icmp slt i64 %call, 0, !dbg !449
  %lt.i64 = zext i1 %lt to i64, !dbg !449
  %cond = trunc i64 %lt.i64 to i1, !dbg !449
  br i1 %cond, label %then, label %else, !dbg !449

then:                                             ; preds = %entry
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !449
  %name2 = load ptr, ptr %name, align 8, !dbg !449
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !449
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !449
  call void @eprintln(ptr %a.ptr4), !dbg !449
  call void @__libc_exit(i32 1), !dbg !449
  br label %merge, !dbg !449

else:                                             ; preds = %entry
  br label %merge, !dbg !449

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !449
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !449
  call void @conf_buf_set(i64 %feat_enabled, i64 %call, i64 1), !dbg !449
  call void @conf_resolve_deps(i64 %call), !dbg !449
  ret void, !dbg !449
}

define internal void @conf_disable(ptr %0) !dbg !451 {
entry:
  %name = alloca ptr, align 8, !dbg !449
  store ptr %0, ptr %name, align 8, !dbg !449
  %name1 = load ptr, ptr %name, align 8, !dbg !455
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !455
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !455
  %call = call i64 @conf_find_by_name(ptr %a.ptr), !dbg !455
  %idx = alloca i64, align 8, !dbg !455
  store i64 %call, ptr %idx, align 8, !dbg !455
    #dbg_declare(ptr %idx, !453, !DIExpression(), !456)
  %lt = icmp slt i64 %call, 0, !dbg !455
  %lt.i64 = zext i1 %lt to i64, !dbg !455
  %cond = trunc i64 %lt.i64 to i1, !dbg !455
  br i1 %cond, label %then, label %else, !dbg !455

then:                                             ; preds = %entry
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !455
  %name2 = load ptr, ptr %name, align 8, !dbg !455
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !455
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !455
  call void @eprintln(ptr %a.ptr4), !dbg !455
  call void @__libc_exit(i32 1), !dbg !455
  br label %merge, !dbg !455

else:                                             ; preds = %entry
  br label %merge, !dbg !455

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !455
  %call5 = call ptr @conf_check_required_by(i64 %call), !dbg !457
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !457
  %required_by = alloca i64, align 8, !dbg !457
  store i64 %r.nat, ptr %required_by, align 8, !dbg !457
    #dbg_declare(ptr %required_by, !454, !DIExpression(), !458)
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !457
  %call7 = call i64 @strlen(ptr %a.ptr6), !dbg !457
  %gt = icmp sgt i64 %call7, 0, !dbg !457
  %gt.i64 = zext i1 %gt to i64, !dbg !457
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !457
  br i1 %cond8, label %then9, label %else10, !dbg !457

then9:                                            ; preds = %merge
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !457
  %name12 = load ptr, ptr %name, align 8, !dbg !457
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !457
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !457
  call void @eprint(ptr %a.ptr14), !dbg !457
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !457
  %a.ptr15 = inttoptr i64 %r.nat to ptr, !dbg !457
  call void @eprintln(ptr %a.ptr15), !dbg !457
  br label %merge11, !dbg !457

else10:                                           ; preds = %merge
  br label %merge11, !dbg !457

merge11:                                          ; preds = %else10, %then9
  %ifval16 = phi i64 [ 0, %then9 ], [ 0, %else10 ], !dbg !457
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !457
  call void @conf_buf_set(i64 %feat_enabled, i64 %call, i64 0), !dbg !457
  ret void, !dbg !457
}

define internal void @conf_print_help() !dbg !459 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !457
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !457
  ret void, !dbg !457
}

define void @run_configure(i32 %0) !dbg !460 {
entry:
  %argc = alloca i64, align 8, !dbg !457
  %p.nat = sext i32 %0 to i64, !dbg !457
  store i64 %p.nat, ptr %argc, align 8, !dbg !457
  %mode = alloca i64, align 8, !dbg !476
  store i64 0, ptr %mode, align 8, !dbg !476
    #dbg_declare(ptr %mode, !462, !DIExpression(), !477)
  %has_files = alloca i64, align 8, !dbg !478
  store i64 0, ptr %has_files, align 8, !dbg !478
    #dbg_declare(ptr %has_files, !463, !DIExpression(), !479)
  %save_path = alloca ptr, align 8, !dbg !480
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %save_path, align 8, !dbg !480
    #dbg_declare(ptr %save_path, !464, !DIExpression(), !481)
  %load_path = alloca ptr, align 8, !dbg !482
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %load_path, align 8, !dbg !482
    #dbg_declare(ptr %load_path, !465, !DIExpression(), !483)
  %do_save = alloca i64, align 8, !dbg !484
  store i64 0, ptr %do_save, align 8, !dbg !484
    #dbg_declare(ptr %do_save, !466, !DIExpression(), !485)
  %i = alloca i64, align 8, !dbg !486
  store i64 2, ptr %i, align 8, !dbg !486
    #dbg_declare(ptr %i, !467, !DIExpression(), !487)
  br label %while.cond, !dbg !488

while.cond:                                       ; preds = %merge10, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !488
  %argc2 = load i64, ptr %argc, align 8, !dbg !488
  %lt = icmp slt i64 %i1, %argc2, !dbg !488
  %lt.i64 = zext i1 %lt to i64, !dbg !488
  %cond = trunc i64 %lt.i64 to i1, !dbg !488
  br i1 %cond, label %while.body, label %while.end, !dbg !488

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !489
  %a.i32 = trunc i64 %i3 to i32, !dbg !489
  %call = call ptr @conf_make_arg(i32 %a.i32), !dbg !489
  %r.nat = ptrtoint ptr %call to i64, !dbg !489
  %arg = alloca i64, align 8, !dbg !489
  store i64 %r.nat, ptr %arg, align 8, !dbg !489
    #dbg_declare(ptr %arg, !468, !DIExpression(), !490)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !489
  %or.l = trunc i64 %streq to i1, !dbg !489
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !489

while.end:                                        ; preds = %while.cond
  %has_files101 = load i64, ptr %has_files, align 8, !dbg !491
  %not.cmp = icmp eq i64 %has_files101, 0, !dbg !491
  %not = zext i1 %not.cmp to i64, !dbg !491
  %and.l102 = trunc i64 %not to i1, !dbg !491
  br i1 %and.l102, label %and.rhs103, label %and.merge104, !dbg !491

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !489
  br label %or.merge, !dbg !489

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !489
  %cond5 = trunc i64 %or to i1, !dbg !489
  br i1 %cond5, label %then, label %else, !dbg !489

then:                                             ; preds = %or.merge
  call void @conf_print_help(), !dbg !489
  ret void, !dbg !492

else:                                             ; preds = %or.merge
  br label %merge, !dbg !492

merge:                                            ; preds = %else
  %streq6 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !492
  %cond7 = trunc i64 %streq6 to i1, !dbg !492
  br i1 %cond7, label %then8, label %else9, !dbg !492

then8:                                            ; preds = %merge
  store i64 1, ptr %mode, align 8, !dbg !493
  br label %merge10, !dbg !493

else9:                                            ; preds = %merge
  %streq11 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !493
  %cond12 = trunc i64 %streq11 to i1, !dbg !493
  br i1 %cond12, label %then13, label %else14, !dbg !493

merge10:                                          ; preds = %merge15, %then8
  %ifval98 = phi i64 [ 1, %then8 ], [ %ifval97, %merge15 ], !dbg !494
  %i99 = load i64, ptr %i, align 8, !dbg !491
  %add100 = add i64 %i99, 1, !dbg !491
  store i64 %add100, ptr %i, align 8, !dbg !491
  br label %while.cond, !dbg !491

then13:                                           ; preds = %else9
  store i64 2, ptr %mode, align 8, !dbg !495
  %i16 = load i64, ptr %i, align 8, !dbg !496
  %add = add i64 %i16, 1, !dbg !496
  store i64 %add, ptr %i, align 8, !dbg !496
  br label %merge15, !dbg !496

else14:                                           ; preds = %else9
  %streq17 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !496
  %cond18 = trunc i64 %streq17 to i1, !dbg !496
  br i1 %cond18, label %then19, label %else20, !dbg !496

merge15:                                          ; preds = %merge21, %then13
  %ifval97 = phi i64 [ %add, %then13 ], [ %ifval96, %merge21 ], !dbg !494
  br label %merge10, !dbg !494

then19:                                           ; preds = %else14
  store i64 3, ptr %mode, align 8, !dbg !497
  %i22 = load i64, ptr %i, align 8, !dbg !498
  %add23 = add i64 %i22, 1, !dbg !498
  store i64 %add23, ptr %i, align 8, !dbg !498
  br label %merge21, !dbg !498

else20:                                           ; preds = %else14
  %streq24 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !498
  %cond25 = trunc i64 %streq24 to i1, !dbg !498
  br i1 %cond25, label %then26, label %else27, !dbg !498

merge21:                                          ; preds = %merge28, %then19
  %ifval96 = phi i64 [ %add23, %then19 ], [ %ifval95, %merge28 ], !dbg !494
  br label %merge15, !dbg !494

then26:                                           ; preds = %else20
  store i64 1, ptr %do_save, align 8, !dbg !499
  %i29 = load i64, ptr %i, align 8, !dbg !499
  %add30 = add i64 %i29, 1, !dbg !499
  %argc31 = load i64, ptr %argc, align 8, !dbg !499
  %lt32 = icmp slt i64 %add30, %argc31, !dbg !499
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !499
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !499
  br i1 %cond34, label %then35, label %else36, !dbg !499

else27:                                           ; preds = %else20
  %streq53 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !500
  %cond54 = trunc i64 %streq53 to i1, !dbg !500
  br i1 %cond54, label %then55, label %else56, !dbg !500

merge28:                                          ; preds = %merge57, %merge37
  %ifval95 = phi i64 [ %ifval52, %merge37 ], [ %ifval94, %merge57 ], !dbg !494
  br label %merge21, !dbg !494

then35:                                           ; preds = %then26
  %i38 = load i64, ptr %i, align 8, !dbg !501
  %add39 = add i64 %i38, 1, !dbg !501
  %a.i3240 = trunc i64 %add39 to i32, !dbg !501
  %call41 = call ptr @conf_make_arg(i32 %a.i3240), !dbg !501
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !501
  %next = alloca i64, align 8, !dbg !501
  store i64 %r.nat42, ptr %next, align 8, !dbg !501
    #dbg_declare(ptr %next, !469, !DIExpression(), !502)
  %a.ptr = inttoptr i64 %r.nat42 to ptr, !dbg !501
  %call43 = call i64 @strlen(ptr %a.ptr), !dbg !501
  %gt = icmp sgt i64 %call43, 0, !dbg !501
  %gt.i64 = zext i1 %gt to i64, !dbg !501
  %and.l = trunc i64 %gt.i64 to i1, !dbg !501
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !501

else36:                                           ; preds = %then26
  br label %merge37, !dbg !500

merge37:                                          ; preds = %else36, %merge49
  %ifval52 = phi i64 [ %ifval, %merge49 ], [ 0, %else36 ], !dbg !500
  br label %merge28, !dbg !500

and.rhs:                                          ; preds = %then35
  %a.ptr44 = inttoptr i64 %r.nat42 to ptr, !dbg !501
  %call45 = call i64 @byte_at(ptr %a.ptr44, i64 0), !dbg !501
  %ne = icmp ne i64 %call45, 45, !dbg !501
  %ne.i64 = zext i1 %ne to i64, !dbg !501
  %and.r = trunc i64 %ne.i64 to i1, !dbg !501
  br label %and.merge, !dbg !501

and.merge:                                        ; preds = %and.rhs, %then35
  %and = phi i64 [ 0, %then35 ], [ %ne.i64, %and.rhs ], !dbg !501
  %cond46 = trunc i64 %and to i1, !dbg !501
  br i1 %cond46, label %then47, label %else48, !dbg !501

then47:                                           ; preds = %and.merge
  store i64 %r.nat42, ptr %save_path, align 8, !dbg !503
  %i50 = load i64, ptr %i, align 8, !dbg !500
  %add51 = add i64 %i50, 1, !dbg !500
  store i64 %add51, ptr %i, align 8, !dbg !500
  br label %merge49, !dbg !500

else48:                                           ; preds = %and.merge
  br label %merge49, !dbg !500

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ %add51, %then47 ], [ 0, %else48 ], !dbg !500
  br label %merge37, !dbg !500

then55:                                           ; preds = %else27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), ptr %load_path, align 8, !dbg !504
  %i58 = load i64, ptr %i, align 8, !dbg !504
  %add59 = add i64 %i58, 1, !dbg !504
  %argc60 = load i64, ptr %argc, align 8, !dbg !504
  %lt61 = icmp slt i64 %add59, %argc60, !dbg !504
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !504
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !504
  br i1 %cond63, label %then64, label %else65, !dbg !504

else56:                                           ; preds = %else27
  store i64 1, ptr %has_files, align 8, !dbg !494
  br label %merge57, !dbg !494

merge57:                                          ; preds = %else56, %merge66
  %ifval94 = phi i64 [ %ifval93, %merge66 ], [ 1, %else56 ], !dbg !494
  br label %merge28, !dbg !494

then64:                                           ; preds = %then55
  %i67 = load i64, ptr %i, align 8, !dbg !505
  %add68 = add i64 %i67, 1, !dbg !505
  %a.i3269 = trunc i64 %add68 to i32, !dbg !505
  %call70 = call ptr @conf_make_arg(i32 %a.i3269), !dbg !505
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !505
  %next72 = alloca i64, align 8, !dbg !505
  store i64 %r.nat71, ptr %next72, align 8, !dbg !505
    #dbg_declare(ptr %next72, !470, !DIExpression(), !506)
  %a.ptr73 = inttoptr i64 %r.nat71 to ptr, !dbg !505
  %call74 = call i64 @strlen(ptr %a.ptr73), !dbg !505
  %gt75 = icmp sgt i64 %call74, 0, !dbg !505
  %gt.i6476 = zext i1 %gt75 to i64, !dbg !505
  %and.l77 = trunc i64 %gt.i6476 to i1, !dbg !505
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !505

else65:                                           ; preds = %then55
  br label %merge66, !dbg !507

merge66:                                          ; preds = %else65, %merge89
  %ifval93 = phi i64 [ %ifval92, %merge89 ], [ 0, %else65 ], !dbg !507
  br label %merge57, !dbg !507

and.rhs78:                                        ; preds = %then64
  %a.ptr80 = inttoptr i64 %r.nat71 to ptr, !dbg !505
  %call81 = call i64 @byte_at(ptr %a.ptr80, i64 0), !dbg !505
  %ne82 = icmp ne i64 %call81, 45, !dbg !505
  %ne.i6483 = zext i1 %ne82 to i64, !dbg !505
  %and.r84 = trunc i64 %ne.i6483 to i1, !dbg !505
  br label %and.merge79, !dbg !505

and.merge79:                                      ; preds = %and.rhs78, %then64
  %and85 = phi i64 [ 0, %then64 ], [ %ne.i6483, %and.rhs78 ], !dbg !505
  %cond86 = trunc i64 %and85 to i1, !dbg !505
  br i1 %cond86, label %then87, label %else88, !dbg !505

then87:                                           ; preds = %and.merge79
  store i64 %r.nat71, ptr %load_path, align 8, !dbg !508
  %i90 = load i64, ptr %i, align 8, !dbg !507
  %add91 = add i64 %i90, 1, !dbg !507
  store i64 %add91, ptr %i, align 8, !dbg !507
  br label %merge89, !dbg !507

else88:                                           ; preds = %and.merge79
  br label %merge89, !dbg !507

merge89:                                          ; preds = %else88, %then87
  %ifval92 = phi i64 [ %add91, %then87 ], [ 0, %else88 ], !dbg !507
  br label %merge66, !dbg !507

and.rhs103:                                       ; preds = %while.end
  %mode105 = load i64, ptr %mode, align 8, !dbg !491
  %ne106 = icmp ne i64 %mode105, 0, !dbg !491
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !491
  %and.r108 = trunc i64 %ne.i64107 to i1, !dbg !491
  br label %and.merge104, !dbg !491

and.merge104:                                     ; preds = %and.rhs103, %while.end
  %and109 = phi i64 [ 0, %while.end ], [ %ne.i64107, %and.rhs103 ], !dbg !491
  %cond110 = trunc i64 %and109 to i1, !dbg !491
  br i1 %cond110, label %then111, label %else112, !dbg !491

then111:                                          ; preds = %and.merge104
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !491
  call void @__libc_exit(i32 1), !dbg !491
  br label %merge113, !dbg !491

else112:                                          ; preds = %and.merge104
  br label %merge113, !dbg !491

merge113:                                         ; preds = %else112, %then111
  %ifval114 = phi i64 [ 0, %then111 ], [ 0, %else112 ], !dbg !491
  call void @conf_init(), !dbg !491
  store i64 2, ptr %i, align 8, !dbg !509
  br label %while.cond115, !dbg !510

while.cond115:                                    ; preds = %merge223, %then203, %then193, %merge154, %then130, %merge113
  %i118 = load i64, ptr %i, align 8, !dbg !510
  %argc119 = load i64, ptr %argc, align 8, !dbg !510
  %lt120 = icmp slt i64 %i118, %argc119, !dbg !510
  %lt.i64121 = zext i1 %lt120 to i64, !dbg !510
  %cond122 = trunc i64 %lt.i64121 to i1, !dbg !510
  br i1 %cond122, label %while.body116, label %while.end117, !dbg !510

while.body116:                                    ; preds = %while.cond115
  %i123 = load i64, ptr %i, align 8, !dbg !511
  %a.i32124 = trunc i64 %i123 to i32, !dbg !511
  %call125 = call ptr @conf_make_arg(i32 %a.i32124), !dbg !511
  %r.nat126 = ptrtoint ptr %call125 to i64, !dbg !511
  %arg127 = alloca i64, align 8, !dbg !511
  store i64 %r.nat126, ptr %arg127, align 8, !dbg !511
    #dbg_declare(ptr %arg127, !471, !DIExpression(), !512)
  %streq128 = call i64 @str_eq(i64 %r.nat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !511
  %cond129 = trunc i64 %streq128 to i1, !dbg !511
  br i1 %cond129, label %then130, label %else131, !dbg !511

while.end117:                                     ; preds = %while.cond115
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !513
  %eq230 = icmp eq i64 %feat_count, 0, !dbg !513
  %eq.i64231 = zext i1 %eq230 to i64, !dbg !513
  %cond232 = trunc i64 %eq.i64231 to i1, !dbg !513
  br i1 %cond232, label %then233, label %else234, !dbg !513

then130:                                          ; preds = %while.body116
  %i133 = load i64, ptr %i, align 8, !dbg !514
  %add134 = add i64 %i133, 1, !dbg !514
  store i64 %add134, ptr %i, align 8, !dbg !514
  br label %while.cond115, !dbg !515

else131:                                          ; preds = %while.body116
  br label %merge132, !dbg !515

merge132:                                         ; preds = %else131, %post.cont
  %ifval135 = phi i64 [ 0, %post.cont ], [ 0, %else131 ], !dbg !515
  %streq136 = call i64 @str_eq(i64 %r.nat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !515
  %or.l137 = trunc i64 %streq136 to i1, !dbg !515
  br i1 %or.l137, label %or.merge139, label %or.rhs138, !dbg !515

post.cont:                                        ; No predecessors!
  br label %merge132, !dbg !515

or.rhs138:                                        ; preds = %merge132
  %streq140 = call i64 @str_eq(i64 %r.nat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !515
  br label %or.merge139, !dbg !515

or.merge139:                                      ; preds = %or.rhs138, %merge132
  %or141 = phi i64 [ 1, %merge132 ], [ %streq140, %or.rhs138 ], !dbg !515
  %cond142 = trunc i64 %or141 to i1, !dbg !515
  br i1 %cond142, label %then143, label %else144, !dbg !515

then143:                                          ; preds = %or.merge139
  %i146 = load i64, ptr %i, align 8, !dbg !515
  %add147 = add i64 %i146, 1, !dbg !515
  %argc148 = load i64, ptr %argc, align 8, !dbg !515
  %lt149 = icmp slt i64 %add147, %argc148, !dbg !515
  %lt.i64150 = zext i1 %lt149 to i64, !dbg !515
  %cond151 = trunc i64 %lt.i64150 to i1, !dbg !515
  br i1 %cond151, label %then152, label %else153, !dbg !515

else144:                                          ; preds = %or.merge139
  br label %merge145, !dbg !516

merge145:                                         ; preds = %else144, %post.cont184
  %ifval185 = phi i64 [ 0, %post.cont184 ], [ 0, %else144 ], !dbg !516
  %streq186 = call i64 @str_eq(i64 %r.nat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !516
  %or.l187 = trunc i64 %streq186 to i1, !dbg !516
  br i1 %or.l187, label %or.merge189, label %or.rhs188, !dbg !516

then152:                                          ; preds = %then143
  %i155 = load i64, ptr %i, align 8, !dbg !517
  %add156 = add i64 %i155, 1, !dbg !517
  %a.i32157 = trunc i64 %add156 to i32, !dbg !517
  %call158 = call ptr @conf_make_arg(i32 %a.i32157), !dbg !517
  %r.nat159 = ptrtoint ptr %call158 to i64, !dbg !517
  %next160 = alloca i64, align 8, !dbg !517
  store i64 %r.nat159, ptr %next160, align 8, !dbg !517
    #dbg_declare(ptr %next160, !472, !DIExpression(), !518)
  %a.ptr161 = inttoptr i64 %r.nat159 to ptr, !dbg !517
  %call162 = call i64 @strlen(ptr %a.ptr161), !dbg !517
  %gt163 = icmp sgt i64 %call162, 0, !dbg !517
  %gt.i64164 = zext i1 %gt163 to i64, !dbg !517
  %and.l165 = trunc i64 %gt.i64164 to i1, !dbg !517
  br i1 %and.l165, label %and.rhs166, label %and.merge167, !dbg !517

else153:                                          ; preds = %then143
  br label %merge154, !dbg !519

merge154:                                         ; preds = %else153, %merge177
  %ifval181 = phi i64 [ %ifval180, %merge177 ], [ 0, %else153 ], !dbg !519
  %i182 = load i64, ptr %i, align 8, !dbg !520
  %add183 = add i64 %i182, 1, !dbg !520
  store i64 %add183, ptr %i, align 8, !dbg !520
  br label %while.cond115, !dbg !516

and.rhs166:                                       ; preds = %then152
  %a.ptr168 = inttoptr i64 %r.nat159 to ptr, !dbg !517
  %call169 = call i64 @byte_at(ptr %a.ptr168, i64 0), !dbg !517
  %ne170 = icmp ne i64 %call169, 45, !dbg !517
  %ne.i64171 = zext i1 %ne170 to i64, !dbg !517
  %and.r172 = trunc i64 %ne.i64171 to i1, !dbg !517
  br label %and.merge167, !dbg !517

and.merge167:                                     ; preds = %and.rhs166, %then152
  %and173 = phi i64 [ 0, %then152 ], [ %ne.i64171, %and.rhs166 ], !dbg !517
  %cond174 = trunc i64 %and173 to i1, !dbg !517
  br i1 %cond174, label %then175, label %else176, !dbg !517

then175:                                          ; preds = %and.merge167
  %i178 = load i64, ptr %i, align 8, !dbg !519
  %add179 = add i64 %i178, 1, !dbg !519
  store i64 %add179, ptr %i, align 8, !dbg !519
  br label %merge177, !dbg !519

else176:                                          ; preds = %and.merge167
  br label %merge177, !dbg !519

merge177:                                         ; preds = %else176, %then175
  %ifval180 = phi i64 [ %add179, %then175 ], [ 0, %else176 ], !dbg !519
  br label %merge154, !dbg !519

post.cont184:                                     ; No predecessors!
  br label %merge145, !dbg !516

or.rhs188:                                        ; preds = %merge145
  %streq190 = call i64 @str_eq(i64 %r.nat126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !516
  br label %or.merge189, !dbg !516

or.merge189:                                      ; preds = %or.rhs188, %merge145
  %or191 = phi i64 [ 1, %merge145 ], [ %streq190, %or.rhs188 ], !dbg !516
  %cond192 = trunc i64 %or191 to i1, !dbg !516
  br i1 %cond192, label %then193, label %else194, !dbg !516

then193:                                          ; preds = %or.merge189
  %i196 = load i64, ptr %i, align 8, !dbg !521
  %add197 = add i64 %i196, 2, !dbg !521
  store i64 %add197, ptr %i, align 8, !dbg !521
  br label %while.cond115, !dbg !522

else194:                                          ; preds = %or.merge189
  br label %merge195, !dbg !522

merge195:                                         ; preds = %else194, %post.cont198
  %ifval199 = phi i64 [ 0, %post.cont198 ], [ 0, %else194 ], !dbg !522
  %a.ptr200 = inttoptr i64 %r.nat126 to ptr, !dbg !522
  %call201 = call i64 @byte_at(ptr %a.ptr200, i64 0), !dbg !522
  %eq = icmp eq i64 %call201, 45, !dbg !522
  %eq.i64 = zext i1 %eq to i64, !dbg !522
  %cond202 = trunc i64 %eq.i64 to i1, !dbg !522
  br i1 %cond202, label %then203, label %else204, !dbg !522

post.cont198:                                     ; No predecessors!
  br label %merge195, !dbg !522

then203:                                          ; preds = %merge195
  %i206 = load i64, ptr %i, align 8, !dbg !523
  %add207 = add i64 %i206, 1, !dbg !523
  store i64 %add207, ptr %i, align 8, !dbg !523
  br label %while.cond115, !dbg !524

else204:                                          ; preds = %merge195
  br label %merge205, !dbg !524

merge205:                                         ; preds = %else204, %post.cont208
  %ifval209 = phi i64 [ 0, %post.cont208 ], [ 0, %else204 ], !dbg !524
  %i210 = load i64, ptr %i, align 8, !dbg !525
  %a.i32211 = trunc i64 %i210 to i32, !dbg !525
  %call212 = call ptr @__vela_get_arg_cstr(i32 %a.i32211), !dbg !525
  %r.nat213 = ptrtoint ptr %call212 to i64, !dbg !525
  %file_cstr = alloca i64, align 8, !dbg !525
  store i64 %r.nat213, ptr %file_cstr, align 8, !dbg !525
    #dbg_declare(ptr %file_cstr, !473, !DIExpression(), !526)
  %call214 = call ptr @conf_read_file(i64 %r.nat213), !dbg !527
  %r.nat215 = ptrtoint ptr %call214 to i64, !dbg !527
  %source = alloca i64, align 8, !dbg !527
  store i64 %r.nat215, ptr %source, align 8, !dbg !527
    #dbg_declare(ptr %source, !474, !DIExpression(), !528)
  %a.ptr216 = inttoptr i64 %r.nat215 to ptr, !dbg !527
  %call217 = call i64 @strlen(ptr %a.ptr216), !dbg !527
  %eq218 = icmp eq i64 %call217, 0, !dbg !527
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !527
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !527
  br i1 %cond220, label %then221, label %else222, !dbg !527

post.cont208:                                     ; No predecessors!
  br label %merge205, !dbg !524

then221:                                          ; preds = %merge205
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !527
  %a.ptr224 = inttoptr i64 %r.nat126 to ptr, !dbg !527
  call void @eprintln(ptr %a.ptr224), !dbg !527
  br label %merge223, !dbg !527

else222:                                          ; preds = %merge205
  %a.ptr225 = inttoptr i64 %r.nat215 to ptr, !dbg !527
  %a.ptr226 = inttoptr i64 %r.nat126 to ptr, !dbg !527
  call void @conf_scan(ptr %a.ptr225, ptr %a.ptr226), !dbg !527
  br label %merge223, !dbg !527

merge223:                                         ; preds = %else222, %then221
  %ifval227 = phi i64 [ 0, %then221 ], [ 0, %else222 ], !dbg !527
  %i228 = load i64, ptr %i, align 8, !dbg !513
  %add229 = add i64 %i228, 1, !dbg !513
  store i64 %add229, ptr %i, align 8, !dbg !513
  br label %while.cond115, !dbg !513

then233:                                          ; preds = %while.end117
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !513
  call void @__libc_exit(i32 1), !dbg !513
  br label %merge235, !dbg !513

else234:                                          ; preds = %while.end117
  br label %merge235, !dbg !513

merge235:                                         ; preds = %else234, %then233
  %ifval236 = phi i64 [ 0, %then233 ], [ 0, %else234 ], !dbg !513
  %load_path237 = load ptr, ptr %load_path, align 8, !dbg !513
  %v.i64 = ptrtoint ptr %load_path237 to i64, !dbg !513
  %a.ptr238 = inttoptr i64 %v.i64 to ptr, !dbg !513
  %call239 = call i64 @strlen(ptr %a.ptr238), !dbg !513
  %gt240 = icmp sgt i64 %call239, 0, !dbg !513
  %gt.i64241 = zext i1 %gt240 to i64, !dbg !513
  %cond242 = trunc i64 %gt.i64241 to i1, !dbg !513
  br i1 %cond242, label %then243, label %else244, !dbg !513

then243:                                          ; preds = %merge235
  %load_path246 = load ptr, ptr %load_path, align 8, !dbg !513
  %v.i64247 = ptrtoint ptr %load_path246 to i64, !dbg !513
  %a.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !513
  call void @conf_load_config(ptr %a.ptr248), !dbg !513
  br label %merge245, !dbg !513

else244:                                          ; preds = %merge235
  br label %merge245, !dbg !513

merge245:                                         ; preds = %else244, %then243
  %ifval249 = phi i64 [ 0, %then243 ], [ 0, %else244 ], !dbg !513
  store i64 2, ptr %i, align 8, !dbg !529
  br label %while.cond250, !dbg !530

while.cond250:                                    ; preds = %merge277, %merge245
  %i253 = load i64, ptr %i, align 8, !dbg !530
  %argc254 = load i64, ptr %argc, align 8, !dbg !530
  %lt255 = icmp slt i64 %i253, %argc254, !dbg !530
  %lt.i64256 = zext i1 %lt255 to i64, !dbg !530
  %cond257 = trunc i64 %lt.i64256 to i1, !dbg !530
  br i1 %cond257, label %while.body251, label %while.end252, !dbg !530

while.body251:                                    ; preds = %while.cond250
  %i258 = load i64, ptr %i, align 8, !dbg !531
  %a.i32259 = trunc i64 %i258 to i32, !dbg !531
  %call260 = call ptr @conf_make_arg(i32 %a.i32259), !dbg !531
  %r.nat261 = ptrtoint ptr %call260 to i64, !dbg !531
  %arg262 = alloca i64, align 8, !dbg !531
  store i64 %r.nat261, ptr %arg262, align 8, !dbg !531
    #dbg_declare(ptr %arg262, !475, !DIExpression(), !532)
  %streq263 = call i64 @str_eq(i64 %r.nat261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !531
  %and.l264 = trunc i64 %streq263 to i1, !dbg !531
  br i1 %and.l264, label %and.rhs265, label %and.merge266, !dbg !531

while.end252:                                     ; preds = %while.cond250
  %mode311 = load i64, ptr %mode, align 8, !dbg !533
  %eq312 = icmp eq i64 %mode311, 1, !dbg !533
  %eq.i64313 = zext i1 %eq312 to i64, !dbg !533
  %cond314 = trunc i64 %eq.i64313 to i1, !dbg !533
  br i1 %cond314, label %then315, label %else316, !dbg !533

and.rhs265:                                       ; preds = %while.body251
  %i267 = load i64, ptr %i, align 8, !dbg !531
  %add268 = add i64 %i267, 1, !dbg !531
  %argc269 = load i64, ptr %argc, align 8, !dbg !531
  %lt270 = icmp slt i64 %add268, %argc269, !dbg !531
  %lt.i64271 = zext i1 %lt270 to i64, !dbg !531
  %and.r272 = trunc i64 %lt.i64271 to i1, !dbg !531
  br label %and.merge266, !dbg !531

and.merge266:                                     ; preds = %and.rhs265, %while.body251
  %and273 = phi i64 [ 0, %while.body251 ], [ %lt.i64271, %and.rhs265 ], !dbg !531
  %cond274 = trunc i64 %and273 to i1, !dbg !531
  br i1 %cond274, label %then275, label %else276, !dbg !531

then275:                                          ; preds = %and.merge266
  %i278 = load i64, ptr %i, align 8, !dbg !534
  %add279 = add i64 %i278, 1, !dbg !534
  store i64 %add279, ptr %i, align 8, !dbg !534
  %i280 = load i64, ptr %i, align 8, !dbg !534
  %a.i32281 = trunc i64 %i280 to i32, !dbg !534
  %call282 = call ptr @conf_make_arg(i32 %a.i32281), !dbg !534
  %r.nat283 = ptrtoint ptr %call282 to i64, !dbg !534
  %a.ptr284 = inttoptr i64 %r.nat283 to ptr, !dbg !534
  call void @conf_enable(ptr %a.ptr284), !dbg !534
  br label %merge277, !dbg !534

else276:                                          ; preds = %and.merge266
  %streq285 = call i64 @str_eq(i64 %r.nat261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !534
  %and.l286 = trunc i64 %streq285 to i1, !dbg !534
  br i1 %and.l286, label %and.rhs287, label %and.merge288, !dbg !534

merge277:                                         ; preds = %merge299, %then275
  %ifval308 = phi i64 [ 0, %then275 ], [ %ifval307, %merge299 ], !dbg !535
  %i309 = load i64, ptr %i, align 8, !dbg !533
  %add310 = add i64 %i309, 1, !dbg !533
  store i64 %add310, ptr %i, align 8, !dbg !533
  br label %while.cond250, !dbg !533

and.rhs287:                                       ; preds = %else276
  %i289 = load i64, ptr %i, align 8, !dbg !534
  %add290 = add i64 %i289, 1, !dbg !534
  %argc291 = load i64, ptr %argc, align 8, !dbg !534
  %lt292 = icmp slt i64 %add290, %argc291, !dbg !534
  %lt.i64293 = zext i1 %lt292 to i64, !dbg !534
  %and.r294 = trunc i64 %lt.i64293 to i1, !dbg !534
  br label %and.merge288, !dbg !534

and.merge288:                                     ; preds = %and.rhs287, %else276
  %and295 = phi i64 [ 0, %else276 ], [ %lt.i64293, %and.rhs287 ], !dbg !534
  %cond296 = trunc i64 %and295 to i1, !dbg !534
  br i1 %cond296, label %then297, label %else298, !dbg !534

then297:                                          ; preds = %and.merge288
  %i300 = load i64, ptr %i, align 8, !dbg !535
  %add301 = add i64 %i300, 1, !dbg !535
  store i64 %add301, ptr %i, align 8, !dbg !535
  %i302 = load i64, ptr %i, align 8, !dbg !535
  %a.i32303 = trunc i64 %i302 to i32, !dbg !535
  %call304 = call ptr @conf_make_arg(i32 %a.i32303), !dbg !535
  %r.nat305 = ptrtoint ptr %call304 to i64, !dbg !535
  %a.ptr306 = inttoptr i64 %r.nat305 to ptr, !dbg !535
  call void @conf_disable(ptr %a.ptr306), !dbg !535
  br label %merge299, !dbg !535

else298:                                          ; preds = %and.merge288
  br label %merge299, !dbg !535

merge299:                                         ; preds = %else298, %then297
  %ifval307 = phi i64 [ 0, %then297 ], [ 0, %else298 ], !dbg !535
  br label %merge277, !dbg !535

then315:                                          ; preds = %while.end252
  call void @conf_list(), !dbg !533
  br label %merge317, !dbg !533

else316:                                          ; preds = %while.end252
  %mode318 = load i64, ptr %mode, align 8, !dbg !533
  %eq319 = icmp eq i64 %mode318, 2, !dbg !533
  %eq.i64320 = zext i1 %eq319 to i64, !dbg !533
  %or.l321 = trunc i64 %eq.i64320 to i1, !dbg !533
  br i1 %or.l321, label %or.merge323, label %or.rhs322, !dbg !533

merge317:                                         ; preds = %merge331, %then315
  %ifval358 = phi i64 [ 0, %then315 ], [ %ifval357, %merge331 ], !dbg !533
  %do_save359 = load i64, ptr %do_save, align 8, !dbg !533
  %and.l360 = trunc i64 %do_save359 to i1, !dbg !533
  br i1 %and.l360, label %and.rhs361, label %and.merge362, !dbg !533

or.rhs322:                                        ; preds = %else316
  %mode324 = load i64, ptr %mode, align 8, !dbg !533
  %eq325 = icmp eq i64 %mode324, 3, !dbg !533
  %eq.i64326 = zext i1 %eq325 to i64, !dbg !533
  br label %or.merge323, !dbg !533

or.merge323:                                      ; preds = %or.rhs322, %else316
  %or327 = phi i64 [ 1, %else316 ], [ %eq.i64326, %or.rhs322 ], !dbg !533
  %cond328 = trunc i64 %or327 to i1, !dbg !533
  br i1 %cond328, label %then329, label %else330, !dbg !533

then329:                                          ; preds = %or.merge323
  %do_save332 = load i64, ptr %do_save, align 8, !dbg !533
  %cond333 = trunc i64 %do_save332 to i1, !dbg !533
  br i1 %cond333, label %then334, label %else335, !dbg !533

else330:                                          ; preds = %or.merge323
  %has_files349 = load i64, ptr %has_files, align 8, !dbg !533
  %not.cmp350 = icmp eq i64 %has_files349, 0, !dbg !533
  %not351 = zext i1 %not.cmp350 to i64, !dbg !533
  %cond352 = trunc i64 %not351 to i1, !dbg !533
  br i1 %cond352, label %then353, label %else354, !dbg !533

merge331:                                         ; preds = %merge355, %merge336
  %ifval357 = phi i64 [ %ifval348, %merge336 ], [ 0, %merge355 ], !dbg !533
  br label %merge317, !dbg !533

then334:                                          ; preds = %then329
  %save_path337 = load ptr, ptr %save_path, align 8, !dbg !533
  %v.i64338 = ptrtoint ptr %save_path337 to i64, !dbg !533
  %a.ptr339 = inttoptr i64 %v.i64338 to ptr, !dbg !533
  %call340 = call i64 @conf_save_config(ptr %a.ptr339), !dbg !533
  %eq341 = icmp eq i64 %call340, 0, !dbg !533
  %eq.i64342 = zext i1 %eq341 to i64, !dbg !533
  %cond343 = trunc i64 %eq.i64342 to i1, !dbg !533
  br i1 %cond343, label %then344, label %else345, !dbg !533

else335:                                          ; preds = %then329
  call void @conf_list(), !dbg !533
  br label %merge336, !dbg !533

merge336:                                         ; preds = %else335, %merge346
  %ifval348 = phi i64 [ %ifval347, %merge346 ], [ 0, %else335 ], !dbg !533
  br label %merge331, !dbg !533

then344:                                          ; preds = %then334
  call void @__libc_exit(i32 1), !dbg !533
  br label %merge346, !dbg !533

else345:                                          ; preds = %then334
  br label %merge346, !dbg !533

merge346:                                         ; preds = %else345, %then344
  %ifval347 = phi i64 [ 0, %then344 ], [ 0, %else345 ], !dbg !533
  br label %merge336, !dbg !533

then353:                                          ; preds = %else330
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !533
  call void @__libc_exit(i32 1), !dbg !533
  br label %merge355, !dbg !533

else354:                                          ; preds = %else330
  br label %merge355, !dbg !533

merge355:                                         ; preds = %else354, %then353
  %ifval356 = phi i64 [ 0, %then353 ], [ 0, %else354 ], !dbg !533
  call void @conf_tui_loop(), !dbg !533
  br label %merge331, !dbg !533

and.rhs361:                                       ; preds = %merge317
  %mode363 = load i64, ptr %mode, align 8, !dbg !533
  %ne364 = icmp ne i64 %mode363, 2, !dbg !533
  %ne.i64365 = zext i1 %ne364 to i64, !dbg !533
  %and.r366 = trunc i64 %ne.i64365 to i1, !dbg !533
  br label %and.merge362, !dbg !533

and.merge362:                                     ; preds = %and.rhs361, %merge317
  %and367 = phi i64 [ 0, %merge317 ], [ %ne.i64365, %and.rhs361 ], !dbg !533
  %and.l368 = trunc i64 %and367 to i1, !dbg !533
  br i1 %and.l368, label %and.rhs369, label %and.merge370, !dbg !533

and.rhs369:                                       ; preds = %and.merge362
  %mode371 = load i64, ptr %mode, align 8, !dbg !533
  %ne372 = icmp ne i64 %mode371, 3, !dbg !533
  %ne.i64373 = zext i1 %ne372 to i64, !dbg !533
  %and.r374 = trunc i64 %ne.i64373 to i1, !dbg !533
  br label %and.merge370, !dbg !533

and.merge370:                                     ; preds = %and.rhs369, %and.merge362
  %and375 = phi i64 [ 0, %and.merge362 ], [ %ne.i64373, %and.rhs369 ], !dbg !533
  %cond376 = trunc i64 %and375 to i1, !dbg !533
  br i1 %cond376, label %then377, label %else378, !dbg !533

then377:                                          ; preds = %and.merge370
  %save_path380 = load ptr, ptr %save_path, align 8, !dbg !533
  %v.i64381 = ptrtoint ptr %save_path380 to i64, !dbg !533
  %a.ptr382 = inttoptr i64 %v.i64381 to ptr, !dbg !533
  %call383 = call i64 @conf_save_config(ptr %a.ptr382), !dbg !533
  %eq384 = icmp eq i64 %call383, 0, !dbg !533
  %eq.i64385 = zext i1 %eq384 to i64, !dbg !533
  %cond386 = trunc i64 %eq.i64385 to i1, !dbg !533
  br i1 %cond386, label %then387, label %else388, !dbg !533

else378:                                          ; preds = %and.merge370
  br label %merge379, !dbg !533

merge379:                                         ; preds = %else378, %merge389
  %ifval391 = phi i64 [ %ifval390, %merge389 ], [ 0, %else378 ], !dbg !533
  ret void, !dbg !533

then387:                                          ; preds = %then377
  call void @__libc_exit(i32 1), !dbg !533
  br label %merge389, !dbg !533

else388:                                          ; preds = %then377
  br label %merge389, !dbg !533

merge389:                                         ; preds = %else388, %then387
  %ifval390 = phi i64 [ 0, %then387 ], [ 0, %else388 ], !dbg !533
  br label %merge379, !dbg !533
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/configure/configure_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 34, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "conf_make_arg", linkageName: "conf_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "cstr", scope: !6, file: !1, line: 38, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 39, type: !9)
!11 = !DILocation(line: 38, column: 5, scope: !6)
!12 = !DILocation(line: 38, scope: !6)
!13 = !DILocation(line: 39, column: 5, scope: !6)
!14 = !DILocation(line: 39, scope: !6)
!15 = !DILocation(line: 40, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "conf_init", linkageName: "conf_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "sz", scope: !16, file: !1, line: 54, type: !9)
!19 = !DILocation(line: 54, column: 5, scope: !16)
!20 = !DILocation(line: 54, scope: !16)
!21 = !DILocation(line: 55, column: 20, scope: !16)
!22 = !DILocation(line: 56, column: 20, scope: !16)
!23 = !DILocation(line: 57, column: 19, scope: !16)
!24 = !DILocation(line: 58, column: 20, scope: !16)
!25 = !DILocation(line: 59, column: 18, scope: !16)
!26 = !DILocation(line: 60, column: 19, scope: !16)
!27 = distinct !DISubprogram(name: "conf_get_name", linkageName: "conf_get_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "raw", scope: !27, file: !1, line: 64, type: !9)
!30 = !DILocation(line: 64, column: 5, scope: !27)
!31 = !DILocation(line: 64, scope: !27)
!32 = !DILocation(line: 65, column: 19, scope: !27)
!33 = !DILocation(line: 66, column: 5, scope: !27)
!34 = distinct !DISubprogram(name: "conf_get_desc", linkageName: "conf_get_desc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36}
!36 = !DILocalVariable(name: "raw", scope: !34, file: !1, line: 70, type: !9)
!37 = !DILocation(line: 70, column: 5, scope: !34)
!38 = !DILocation(line: 70, scope: !34)
!39 = !DILocation(line: 71, column: 19, scope: !34)
!40 = !DILocation(line: 72, column: 5, scope: !34)
!41 = distinct !DISubprogram(name: "conf_get_reqs", linkageName: "conf_get_reqs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "raw", scope: !41, file: !1, line: 76, type: !9)
!44 = !DILocation(line: 76, column: 5, scope: !41)
!45 = !DILocation(line: 76, scope: !41)
!46 = !DILocation(line: 77, column: 19, scope: !41)
!47 = !DILocation(line: 78, column: 5, scope: !41)
!48 = distinct !DISubprogram(name: "conf_read_file", linkageName: "conf_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DILocalVariable(name: "fd", scope: !48, file: !1, line: 82, type: !9)
!51 = !DILocalVariable(name: "size", scope: !48, file: !1, line: 84, type: !9)
!52 = !DILocalVariable(name: "buf", scope: !48, file: !1, line: 94, type: !9)
!53 = !DILocalVariable(name: "n", scope: !48, file: !1, line: 99, type: !9)
!54 = !DILocation(line: 82, column: 5, scope: !48)
!55 = !DILocation(line: 82, scope: !48)
!56 = !DILocation(line: 83, column: 17, scope: !48)
!57 = !DILocation(line: 84, column: 5, scope: !48)
!58 = !DILocation(line: 84, scope: !48)
!59 = !DILocation(line: 87, column: 9, scope: !48)
!60 = !DILocation(line: 91, column: 9, scope: !48)
!61 = !DILocation(line: 94, column: 5, scope: !48)
!62 = !DILocation(line: 94, scope: !48)
!63 = !DILocation(line: 97, column: 9, scope: !48)
!64 = !DILocation(line: 99, column: 5, scope: !48)
!65 = !DILocation(line: 99, scope: !48)
!66 = !DILocation(line: 101, column: 17, scope: !48)
!67 = !DILocation(line: 103, column: 5, scope: !48)
!68 = distinct !DISubprogram(name: "conf_substr", linkageName: "conf_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72}
!70 = !DILocalVariable(name: "len", scope: !68, file: !1, line: 108, type: !9)
!71 = !DILocalVariable(name: "buf", scope: !68, file: !1, line: 109, type: !9)
!72 = !DILocalVariable(name: "i", scope: !68, file: !1, line: 111, type: !9)
!73 = !DILocation(line: 107, column: 21, scope: !68)
!74 = !DILocation(line: 108, column: 5, scope: !68)
!75 = !DILocation(line: 108, scope: !68)
!76 = !DILocation(line: 109, column: 5, scope: !68)
!77 = !DILocation(line: 109, scope: !68)
!78 = !DILocation(line: 110, column: 19, scope: !68)
!79 = !DILocation(line: 111, column: 5, scope: !68)
!80 = !DILocation(line: 111, scope: !68)
!81 = !DILocation(line: 112, column: 5, scope: !68)
!82 = !DILocation(line: 114, column: 11, scope: !68)
!83 = !DILocation(line: 117, column: 5, scope: !68)
!84 = distinct !DISubprogram(name: "conf_skip_ws", linkageName: "conf_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "p", scope: !84, file: !1, line: 121, type: !9)
!87 = !DILocalVariable(name: "b", scope: !84, file: !1, line: 123, type: !9)
!88 = !DILocation(line: 121, column: 5, scope: !84)
!89 = !DILocation(line: 121, scope: !84)
!90 = !DILocation(line: 122, column: 5, scope: !84)
!91 = !DILocation(line: 123, column: 9, scope: !84)
!92 = !DILocation(line: 123, scope: !84)
!93 = !DILocation(line: 127, column: 5, scope: !84)
!94 = !DILocation(line: 124, column: 57, scope: !84)
!95 = !DILocation(line: 125, column: 11, scope: !84)
!96 = distinct !DISubprogram(name: "conf_match", linkageName: "conf_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99}
!98 = !DILocalVariable(name: "klen", scope: !96, file: !1, line: 131, type: !9)
!99 = !DILocalVariable(name: "i", scope: !96, file: !1, line: 133, type: !9)
!100 = !DILocation(line: 131, column: 5, scope: !96)
!101 = !DILocation(line: 131, scope: !96)
!102 = !DILocation(line: 132, column: 28, scope: !96)
!103 = !DILocation(line: 133, column: 5, scope: !96)
!104 = !DILocation(line: 133, scope: !96)
!105 = !DILocation(line: 134, column: 5, scope: !96)
!106 = !DILocation(line: 138, column: 5, scope: !96)
!107 = !DILocation(line: 135, column: 62, scope: !96)
!108 = !DILocation(line: 136, column: 11, scope: !96)
!109 = distinct !DISubprogram(name: "conf_in_line_comment", linkageName: "conf_in_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112}
!111 = !DILocalVariable(name: "p", scope: !109, file: !1, line: 142, type: !9)
!112 = !DILocalVariable(name: "b", scope: !109, file: !1, line: 144, type: !9)
!113 = !DILocation(line: 142, column: 5, scope: !109)
!114 = !DILocation(line: 142, scope: !109)
!115 = !DILocation(line: 143, column: 5, scope: !109)
!116 = !DILocation(line: 144, column: 9, scope: !109)
!117 = !DILocation(line: 144, scope: !109)
!118 = !DILocation(line: 151, column: 5, scope: !109)
!119 = !DILocation(line: 145, column: 22, scope: !109)
!120 = !DILocation(line: 147, column: 13, scope: !109)
!121 = !DILocation(line: 149, column: 11, scope: !109)
!122 = distinct !DISubprogram(name: "conf_scan", linkageName: "conf_scan", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145}
!124 = !DILocalVariable(name: "slen", scope: !122, file: !1, line: 155, type: !9)
!125 = !DILocalVariable(name: "pos", scope: !122, file: !1, line: 156, type: !9)
!126 = !DILocalVariable(name: "args_start", scope: !122, file: !1, line: 173, type: !9)
!127 = !DILocalVariable(name: "depth", scope: !122, file: !1, line: 174, type: !9)
!128 = !DILocalVariable(name: "aend", scope: !122, file: !1, line: 175, type: !9)
!129 = !DILocalVariable(name: "b", scope: !122, file: !1, line: 178, type: !9)
!130 = !DILocalVariable(name: "args", scope: !122, file: !1, line: 183, type: !9)
!131 = !DILocalVariable(name: "alen", scope: !122, file: !1, line: 186, type: !9)
!132 = !DILocalVariable(name: "apos", scope: !122, file: !1, line: 187, type: !9)
!133 = !DILocalVariable(name: "name", scope: !122, file: !1, line: 191, type: !9)
!134 = !DILocalVariable(name: "ns", scope: !122, file: !1, line: 193, type: !9)
!135 = !DILocalVariable(name: "ne", scope: !122, file: !1, line: 194, type: !9)
!136 = !DILocalVariable(name: "default_val", scope: !122, file: !1, line: 203, type: !9)
!137 = !DILocalVariable(name: "description", scope: !122, file: !1, line: 204, type: !9)
!138 = !DILocalVariable(name: "requires_text", scope: !122, file: !1, line: 205, type: !9)
!139 = !DILocalVariable(name: "ds", scope: !122, file: !1, line: 236, type: !9)
!140 = !DILocalVariable(name: "de", scope: !122, file: !1, line: 237, type: !9)
!141 = !DILocalVariable(name: "first_req", scope: !122, file: !1, line: 254, type: !9)
!142 = !DILocalVariable(name: "rs", scope: !122, file: !1, line: 264, type: !9)
!143 = !DILocalVariable(name: "re", scope: !122, file: !1, line: 265, type: !9)
!144 = !DILocalVariable(name: "rname", scope: !122, file: !1, line: 270, type: !9)
!145 = !DILocalVariable(name: "idx", scope: !122, file: !1, line: 296, type: !9)
!146 = !DILocation(line: 155, column: 5, scope: !122)
!147 = !DILocation(line: 155, scope: !122)
!148 = !DILocation(line: 156, column: 5, scope: !122)
!149 = !DILocation(line: 156, scope: !122)
!150 = !DILocation(line: 158, column: 5, scope: !122)
!151 = !DILocation(line: 303, column: 24, scope: !122)
!152 = !DILocation(line: 160, column: 17, scope: !122)
!153 = !DILocation(line: 161, column: 13, scope: !122)
!154 = !DILocation(line: 164, column: 17, scope: !122)
!155 = !DILocation(line: 165, column: 13, scope: !122)
!156 = !DILocation(line: 168, column: 17, scope: !122)
!157 = !DILocation(line: 169, column: 13, scope: !122)
!158 = !DILocation(line: 173, column: 9, scope: !122)
!159 = !DILocation(line: 173, scope: !122)
!160 = !DILocation(line: 174, column: 9, scope: !122)
!161 = !DILocation(line: 174, scope: !122)
!162 = !DILocation(line: 175, column: 9, scope: !122)
!163 = !DILocation(line: 175, scope: !122)
!164 = !DILocation(line: 176, column: 9, scope: !122)
!165 = !DILocation(line: 183, column: 9, scope: !122)
!166 = !DILocation(line: 183, scope: !122)
!167 = !DILocation(line: 184, column: 13, scope: !122)
!168 = !DILocation(line: 186, column: 9, scope: !122)
!169 = !DILocation(line: 186, scope: !122)
!170 = !DILocation(line: 187, column: 9, scope: !122)
!171 = !DILocation(line: 187, scope: !122)
!172 = !DILocation(line: 188, column: 14, scope: !122)
!173 = !DILocation(line: 191, column: 9, scope: !122)
!174 = !DILocation(line: 191, scope: !122)
!175 = !DILocation(line: 177, column: 31, scope: !122)
!176 = !DILocation(line: 178, column: 13, scope: !122)
!177 = !DILocation(line: 178, scope: !122)
!178 = !DILocation(line: 179, column: 32, scope: !122)
!179 = !DILocation(line: 180, column: 32, scope: !122)
!180 = !DILocation(line: 181, column: 33, scope: !122)
!181 = !DILocation(line: 193, column: 13, scope: !122)
!182 = !DILocation(line: 193, scope: !122)
!183 = !DILocation(line: 194, column: 13, scope: !122)
!184 = !DILocation(line: 194, scope: !122)
!185 = !DILocation(line: 195, column: 13, scope: !122)
!186 = !DILocation(line: 200, column: 18, scope: !122)
!187 = !DILocation(line: 203, column: 9, scope: !122)
!188 = !DILocation(line: 203, scope: !122)
!189 = !DILocation(line: 204, column: 9, scope: !122)
!190 = !DILocation(line: 204, scope: !122)
!191 = !DILocation(line: 205, column: 9, scope: !122)
!192 = !DILocation(line: 205, scope: !122)
!193 = !DILocation(line: 208, column: 9, scope: !122)
!194 = !DILocation(line: 199, column: 18, scope: !122)
!195 = !DILocation(line: 196, column: 46, scope: !122)
!196 = !DILocation(line: 197, column: 20, scope: !122)
!197 = !DILocation(line: 209, column: 18, scope: !122)
!198 = !DILocation(line: 286, column: 22, scope: !122)
!199 = !DILocation(line: 210, column: 31, scope: !122)
!200 = !DILocation(line: 212, column: 22, scope: !122)
!201 = !DILocation(line: 213, column: 17, scope: !122)
!202 = !DILocation(line: 216, column: 22, scope: !122)
!203 = !DILocation(line: 217, column: 22, scope: !122)
!204 = !DILocation(line: 226, column: 30, scope: !122)
!205 = !DILocation(line: 219, column: 26, scope: !122)
!206 = !DILocation(line: 220, column: 26, scope: !122)
!207 = !DILocation(line: 222, column: 37, scope: !122)
!208 = !DILocation(line: 223, column: 30, scope: !122)
!209 = !DILocation(line: 225, column: 37, scope: !122)
!210 = !DILocation(line: 230, column: 22, scope: !122)
!211 = !DILocation(line: 231, column: 22, scope: !122)
!212 = !DILocation(line: 243, column: 30, scope: !122)
!213 = !DILocation(line: 233, column: 26, scope: !122)
!214 = !DILocation(line: 234, column: 26, scope: !122)
!215 = !DILocation(line: 236, column: 25, scope: !122)
!216 = !DILocation(line: 236, scope: !122)
!217 = !DILocation(line: 237, column: 25, scope: !122)
!218 = !DILocation(line: 237, scope: !122)
!219 = !DILocation(line: 238, column: 25, scope: !122)
!220 = !DILocation(line: 242, column: 37, scope: !122)
!221 = !DILocation(line: 239, column: 58, scope: !122)
!222 = !DILocation(line: 240, column: 32, scope: !122)
!223 = !DILocation(line: 247, column: 22, scope: !122)
!224 = !DILocation(line: 248, column: 22, scope: !122)
!225 = !DILocation(line: 250, column: 26, scope: !122)
!226 = !DILocation(line: 251, column: 26, scope: !122)
!227 = !DILocation(line: 282, column: 47, scope: !122)
!228 = !DILocation(line: 253, column: 30, scope: !122)
!229 = !DILocation(line: 254, column: 25, scope: !122)
!230 = !DILocation(line: 254, scope: !122)
!231 = !DILocation(line: 255, column: 25, scope: !122)
!232 = !DILocation(line: 279, column: 38, scope: !122)
!233 = !DILocation(line: 256, column: 60, scope: !122)
!234 = !DILocation(line: 257, column: 34, scope: !122)
!235 = !DILocation(line: 258, column: 76, scope: !122)
!236 = !DILocation(line: 260, column: 38, scope: !122)
!237 = !DILocation(line: 261, column: 33, scope: !122)
!238 = !DILocation(line: 264, column: 33, scope: !122)
!239 = !DILocation(line: 264, scope: !122)
!240 = !DILocation(line: 265, column: 33, scope: !122)
!241 = !DILocation(line: 265, scope: !122)
!242 = !DILocation(line: 266, column: 33, scope: !122)
!243 = !DILocation(line: 270, column: 33, scope: !122)
!244 = !DILocation(line: 270, scope: !122)
!245 = !DILocation(line: 267, column: 66, scope: !122)
!246 = !DILocation(line: 268, column: 40, scope: !122)
!247 = !DILocation(line: 272, column: 51, scope: !122)
!248 = !DILocation(line: 273, column: 47, scope: !122)
!249 = !DILocation(line: 275, column: 51, scope: !122)
!250 = !DILocation(line: 277, column: 38, scope: !122)
!251 = !DILocation(line: 292, column: 17, scope: !122)
!252 = !DILocation(line: 293, column: 13, scope: !122)
!253 = !DILocation(line: 296, column: 13, scope: !122)
!254 = !DILocation(line: 296, scope: !122)
!255 = distinct !DISubprogram(name: "conf_find_by_name", linkageName: "conf_find_by_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257}
!257 = !DILocalVariable(name: "i", scope: !255, file: !1, line: 309, type: !9)
!258 = !DILocation(line: 309, column: 5, scope: !255)
!259 = !DILocation(line: 309, scope: !255)
!260 = !DILocation(line: 310, column: 5, scope: !255)
!261 = !DILocation(line: 314, column: 5, scope: !255)
!262 = !DILocation(line: 311, column: 39, scope: !255)
!263 = !DILocation(line: 312, column: 11, scope: !255)
!264 = distinct !DISubprogram(name: "conf_load_config", linkageName: "conf_load_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278}
!266 = !DILocalVariable(name: "content", scope: !264, file: !1, line: 318, type: !9)
!267 = !DILocalVariable(name: "slen", scope: !264, file: !1, line: 320, type: !9)
!268 = !DILocalVariable(name: "pos", scope: !264, file: !1, line: 321, type: !9)
!269 = !DILocalVariable(name: "in_features", scope: !264, file: !1, line: 322, type: !9)
!270 = !DILocalVariable(name: "eol", scope: !264, file: !1, line: 326, type: !9)
!271 = !DILocalVariable(name: "line", scope: !264, file: !1, line: 331, type: !9)
!272 = !DILocalVariable(name: "llen", scope: !264, file: !1, line: 334, type: !9)
!273 = !DILocalVariable(name: "eq_pos", scope: !264, file: !1, line: 351, type: !9)
!274 = !DILocalVariable(name: "ke", scope: !264, file: !1, line: 359, type: !9)
!275 = !DILocalVariable(name: "key", scope: !264, file: !1, line: 364, type: !9)
!276 = !DILocalVariable(name: "vs", scope: !264, file: !1, line: 367, type: !9)
!277 = !DILocalVariable(name: "val", scope: !264, file: !1, line: 369, type: !9)
!278 = !DILocalVariable(name: "idx", scope: !264, file: !1, line: 371, type: !9)
!279 = !DILocation(line: 318, column: 5, scope: !264)
!280 = !DILocation(line: 318, scope: !264)
!281 = !DILocation(line: 319, column: 31, scope: !264)
!282 = !DILocation(line: 320, column: 5, scope: !264)
!283 = !DILocation(line: 320, scope: !264)
!284 = !DILocation(line: 321, column: 5, scope: !264)
!285 = !DILocation(line: 321, scope: !264)
!286 = !DILocation(line: 322, column: 5, scope: !264)
!287 = !DILocation(line: 322, scope: !264)
!288 = !DILocation(line: 324, column: 5, scope: !264)
!289 = !DILocation(line: 326, column: 9, scope: !264)
!290 = !DILocation(line: 326, scope: !264)
!291 = !DILocation(line: 327, column: 9, scope: !264)
!292 = !DILocation(line: 371, column: 9, scope: !264)
!293 = !DILocation(line: 331, column: 9, scope: !264)
!294 = !DILocation(line: 331, scope: !264)
!295 = !DILocation(line: 332, column: 13, scope: !264)
!296 = !DILocation(line: 334, column: 9, scope: !264)
!297 = !DILocation(line: 334, scope: !264)
!298 = !DILocation(line: 328, column: 46, scope: !264)
!299 = !DILocation(line: 329, column: 17, scope: !264)
!300 = !DILocation(line: 335, column: 24, scope: !264)
!301 = !DILocation(line: 344, column: 13, scope: !264)
!302 = !DILocation(line: 340, column: 29, scope: !264)
!303 = !DILocation(line: 342, column: 29, scope: !264)
!304 = !DILocation(line: 346, column: 30, scope: !264)
!305 = !DILocation(line: 348, column: 37, scope: !264)
!306 = !DILocation(line: 351, column: 9, scope: !264)
!307 = !DILocation(line: 351, scope: !264)
!308 = !DILocation(line: 352, column: 9, scope: !264)
!309 = !DILocation(line: 354, column: 20, scope: !264)
!310 = !DILocation(line: 353, column: 46, scope: !264)
!311 = !DILocation(line: 356, column: 29, scope: !264)
!312 = !DILocation(line: 359, column: 9, scope: !264)
!313 = !DILocation(line: 359, scope: !264)
!314 = !DILocation(line: 360, column: 9, scope: !264)
!315 = !DILocation(line: 364, column: 9, scope: !264)
!316 = !DILocation(line: 364, scope: !264)
!317 = !DILocation(line: 367, column: 9, scope: !264)
!318 = !DILocation(line: 367, scope: !264)
!319 = !DILocation(line: 368, column: 12, scope: !264)
!320 = !DILocation(line: 369, column: 9, scope: !264)
!321 = !DILocation(line: 369, scope: !264)
!322 = !DILocation(line: 371, scope: !264)
!323 = !DILocation(line: 361, column: 69, scope: !264)
!324 = !DILocation(line: 362, column: 16, scope: !264)
!325 = distinct !DISubprogram(name: "conf_fwrite_str", linkageName: "conf_fwrite_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327}
!327 = !DILocalVariable(name: "len", scope: !325, file: !1, line: 383, type: !9)
!328 = !DILocation(line: 383, column: 5, scope: !325)
!329 = !DILocation(line: 383, scope: !325)
!330 = !DILocation(line: 384, column: 19, scope: !325)
!331 = distinct !DISubprogram(name: "conf_save_config", linkageName: "conf_save_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !332)
!332 = !{!333, !334, !335}
!333 = !DILocalVariable(name: "fp", scope: !331, file: !1, line: 389, type: !9)
!334 = !DILocalVariable(name: "nl", scope: !331, file: !1, line: 394, type: !9)
!335 = !DILocalVariable(name: "i", scope: !331, file: !1, line: 397, type: !9)
!336 = !DILocation(line: 389, column: 5, scope: !331)
!337 = !DILocation(line: 389, scope: !331)
!338 = !DILocation(line: 392, column: 9, scope: !331)
!339 = !DILocation(line: 394, column: 5, scope: !331)
!340 = !DILocation(line: 394, scope: !331)
!341 = !DILocation(line: 397, column: 5, scope: !331)
!342 = !DILocation(line: 397, scope: !331)
!343 = !DILocation(line: 398, column: 5, scope: !331)
!344 = !DILocation(line: 406, column: 11, scope: !331)
!345 = !DILocation(line: 409, column: 5, scope: !331)
!346 = distinct !DISubprogram(name: "conf_resolve_deps", linkageName: "conf_resolve_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348, !349, !350, !351, !352, !353}
!348 = !DILocalVariable(name: "reqs", scope: !346, file: !1, line: 412, type: !9)
!349 = !DILocalVariable(name: "rlen", scope: !346, file: !1, line: 413, type: !9)
!350 = !DILocalVariable(name: "pos", scope: !346, file: !1, line: 417, type: !9)
!351 = !DILocalVariable(name: "end", scope: !346, file: !1, line: 419, type: !9)
!352 = !DILocalVariable(name: "dep_name", scope: !346, file: !1, line: 424, type: !9)
!353 = !DILocalVariable(name: "dep_idx", scope: !346, file: !1, line: 425, type: !9)
!354 = !DILocation(line: 412, column: 5, scope: !346)
!355 = !DILocation(line: 412, scope: !346)
!356 = !DILocation(line: 413, column: 5, scope: !346)
!357 = !DILocation(line: 413, scope: !346)
!358 = !DILocation(line: 414, column: 20, scope: !346)
!359 = !DILocation(line: 417, column: 5, scope: !346)
!360 = !DILocation(line: 417, scope: !346)
!361 = !DILocation(line: 418, column: 5, scope: !346)
!362 = !DILocation(line: 419, column: 9, scope: !346)
!363 = !DILocation(line: 419, scope: !346)
!364 = !DILocation(line: 420, column: 9, scope: !346)
!365 = !DILocation(line: 430, column: 13, scope: !346)
!366 = !DILocation(line: 424, column: 9, scope: !346)
!367 = !DILocation(line: 424, scope: !346)
!368 = !DILocation(line: 425, column: 9, scope: !346)
!369 = !DILocation(line: 425, scope: !346)
!370 = !DILocation(line: 421, column: 43, scope: !346)
!371 = !DILocation(line: 422, column: 17, scope: !346)
!372 = distinct !DISubprogram(name: "conf_check_required_by", linkageName: "conf_check_required_by", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !373)
!373 = !{!374, !375, !376, !377, !378, !379, !380, !381}
!374 = !DILocalVariable(name: "name", scope: !372, file: !1, line: 435, type: !9)
!375 = !DILocalVariable(name: "result", scope: !372, file: !1, line: 436, type: !9)
!376 = !DILocalVariable(name: "i", scope: !372, file: !1, line: 437, type: !9)
!377 = !DILocalVariable(name: "reqs", scope: !372, file: !1, line: 440, type: !9)
!378 = !DILocalVariable(name: "rlen", scope: !372, file: !1, line: 441, type: !9)
!379 = !DILocalVariable(name: "pos", scope: !372, file: !1, line: 442, type: !9)
!380 = !DILocalVariable(name: "end", scope: !372, file: !1, line: 444, type: !9)
!381 = !DILocalVariable(name: "dep", scope: !372, file: !1, line: 449, type: !9)
!382 = !DILocation(line: 435, column: 5, scope: !372)
!383 = !DILocation(line: 435, scope: !372)
!384 = !DILocation(line: 436, column: 5, scope: !372)
!385 = !DILocation(line: 436, scope: !372)
!386 = !DILocation(line: 437, column: 5, scope: !372)
!387 = !DILocation(line: 437, scope: !372)
!388 = !DILocation(line: 438, column: 5, scope: !372)
!389 = !DILocation(line: 461, column: 5, scope: !372)
!390 = !DILocation(line: 440, column: 13, scope: !372)
!391 = !DILocation(line: 440, scope: !372)
!392 = !DILocation(line: 441, column: 13, scope: !372)
!393 = !DILocation(line: 441, scope: !372)
!394 = !DILocation(line: 442, column: 13, scope: !372)
!395 = !DILocation(line: 442, scope: !372)
!396 = !DILocation(line: 443, column: 13, scope: !372)
!397 = !DILocation(line: 456, column: 21, scope: !372)
!398 = !DILocation(line: 459, column: 11, scope: !372)
!399 = !DILocation(line: 444, column: 17, scope: !372)
!400 = !DILocation(line: 444, scope: !372)
!401 = !DILocation(line: 445, column: 17, scope: !372)
!402 = !DILocation(line: 449, column: 17, scope: !372)
!403 = !DILocation(line: 449, scope: !372)
!404 = !DILocation(line: 446, column: 51, scope: !372)
!405 = !DILocation(line: 447, column: 25, scope: !372)
!406 = !DILocation(line: 454, column: 28, scope: !372)
!407 = !DILocation(line: 452, column: 32, scope: !372)
!408 = distinct !DISubprogram(name: "conf_get_count", linkageName: "conf_get_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!409 = !DILocation(line: 464, column: 31, scope: !408)
!410 = distinct !DISubprogram(name: "conf_get_cursor", linkageName: "conf_get_cursor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!411 = !DILocation(line: 465, column: 32, scope: !410)
!412 = distinct !DISubprogram(name: "conf_set_cursor", linkageName: "conf_set_cursor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!413 = !DILocation(line: 466, column: 46, scope: !412)
!414 = distinct !DISubprogram(name: "conf_is_dirty", linkageName: "conf_is_dirty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!415 = !DILocation(line: 467, column: 31, scope: !414)
!416 = distinct !DISubprogram(name: "conf_set_dirty", linkageName: "conf_set_dirty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!417 = !DILocation(line: 468, column: 45, scope: !416)
!418 = distinct !DISubprogram(name: "conf_get_enabled", linkageName: "conf_get_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!419 = !DILocation(line: 471, column: 5, scope: !418)
!420 = distinct !DISubprogram(name: "conf_get_default", linkageName: "conf_get_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!421 = !DILocation(line: 475, column: 5, scope: !420)
!422 = distinct !DISubprogram(name: "conf_set_enabled", linkageName: "conf_set_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!423 = distinct !DISubprogram(name: "conf_reset_all_defaults", linkageName: "conf_reset_all_defaults", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !424)
!424 = !{!425}
!425 = !DILocalVariable(name: "i", scope: !423, file: !1, line: 483, type: !9)
!426 = !DILocation(line: 483, column: 5, scope: !423)
!427 = !DILocation(line: 483, scope: !423)
!428 = !DILocation(line: 484, column: 5, scope: !423)
!429 = !DILocation(line: 486, column: 11, scope: !423)
!430 = distinct !DISubprogram(name: "conf_list", linkageName: "conf_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !431)
!431 = !{!432, !433, !434, !435}
!432 = !DILocalVariable(name: "i", scope: !430, file: !1, line: 493, type: !9)
!433 = !DILocalVariable(name: "enabled", scope: !430, file: !1, line: 495, type: !9)
!434 = !DILocalVariable(name: "desc", scope: !430, file: !1, line: 503, type: !9)
!435 = !DILocalVariable(name: "reqs", scope: !430, file: !1, line: 509, type: !9)
!436 = !DILocation(line: 493, column: 5, scope: !430)
!437 = !DILocation(line: 493, scope: !430)
!438 = !DILocation(line: 494, column: 5, scope: !430)
!439 = !DILocation(line: 495, column: 9, scope: !430)
!440 = !DILocation(line: 495, scope: !430)
!441 = !DILocation(line: 517, column: 11, scope: !430)
!442 = !DILocation(line: 503, column: 9, scope: !430)
!443 = !DILocation(line: 503, scope: !430)
!444 = !DILocation(line: 509, column: 9, scope: !430)
!445 = !DILocation(line: 509, scope: !430)
!446 = distinct !DISubprogram(name: "conf_enable", linkageName: "conf_enable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !447)
!447 = !{!448}
!448 = !DILocalVariable(name: "idx", scope: !446, file: !1, line: 524, type: !9)
!449 = !DILocation(line: 524, column: 5, scope: !446)
!450 = !DILocation(line: 524, scope: !446)
!451 = distinct !DISubprogram(name: "conf_disable", linkageName: "conf_disable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !452)
!452 = !{!453, !454}
!453 = !DILocalVariable(name: "idx", scope: !451, file: !1, line: 535, type: !9)
!454 = !DILocalVariable(name: "required_by", scope: !451, file: !1, line: 541, type: !9)
!455 = !DILocation(line: 535, column: 5, scope: !451)
!456 = !DILocation(line: 535, scope: !451)
!457 = !DILocation(line: 541, column: 5, scope: !451)
!458 = !DILocation(line: 541, scope: !451)
!459 = distinct !DISubprogram(name: "conf_print_help", linkageName: "conf_print_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!460 = distinct !DISubprogram(name: "run_configure", linkageName: "run_configure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !461)
!461 = !{!462, !463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475}
!462 = !DILocalVariable(name: "mode", scope: !460, file: !1, line: 564, type: !9)
!463 = !DILocalVariable(name: "has_files", scope: !460, file: !1, line: 565, type: !9)
!464 = !DILocalVariable(name: "save_path", scope: !460, file: !1, line: 566, type: !9)
!465 = !DILocalVariable(name: "load_path", scope: !460, file: !1, line: 567, type: !9)
!466 = !DILocalVariable(name: "do_save", scope: !460, file: !1, line: 568, type: !9)
!467 = !DILocalVariable(name: "i", scope: !460, file: !1, line: 571, type: !9)
!468 = !DILocalVariable(name: "arg", scope: !460, file: !1, line: 573, type: !9)
!469 = !DILocalVariable(name: "next", scope: !460, file: !1, line: 589, type: !9)
!470 = !DILocalVariable(name: "next", scope: !460, file: !1, line: 598, type: !9)
!471 = !DILocalVariable(name: "arg", scope: !460, file: !1, line: 621, type: !9)
!472 = !DILocalVariable(name: "next", scope: !460, file: !1, line: 629, type: !9)
!473 = !DILocalVariable(name: "file_cstr", scope: !460, file: !1, line: 645, type: !9)
!474 = !DILocalVariable(name: "source", scope: !460, file: !1, line: 646, type: !9)
!475 = !DILocalVariable(name: "arg", scope: !460, file: !1, line: 669, type: !9)
!476 = !DILocation(line: 564, column: 5, scope: !460)
!477 = !DILocation(line: 564, scope: !460)
!478 = !DILocation(line: 565, column: 5, scope: !460)
!479 = !DILocation(line: 565, scope: !460)
!480 = !DILocation(line: 566, column: 5, scope: !460)
!481 = !DILocation(line: 566, scope: !460)
!482 = !DILocation(line: 567, column: 5, scope: !460)
!483 = !DILocation(line: 567, scope: !460)
!484 = !DILocation(line: 568, column: 5, scope: !460)
!485 = !DILocation(line: 568, scope: !460)
!486 = !DILocation(line: 571, column: 5, scope: !460)
!487 = !DILocation(line: 571, scope: !460)
!488 = !DILocation(line: 572, column: 5, scope: !460)
!489 = !DILocation(line: 573, column: 9, scope: !460)
!490 = !DILocation(line: 573, scope: !460)
!491 = !DILocation(line: 607, column: 11, scope: !460)
!492 = !DILocation(line: 576, column: 13, scope: !460)
!493 = !DILocation(line: 579, column: 18, scope: !460)
!494 = !DILocation(line: 605, column: 23, scope: !460)
!495 = !DILocation(line: 581, column: 18, scope: !460)
!496 = !DILocation(line: 582, column: 15, scope: !460)
!497 = !DILocation(line: 584, column: 18, scope: !460)
!498 = !DILocation(line: 585, column: 15, scope: !460)
!499 = !DILocation(line: 587, column: 21, scope: !460)
!500 = !DILocation(line: 592, column: 23, scope: !460)
!501 = !DILocation(line: 589, column: 17, scope: !460)
!502 = !DILocation(line: 589, scope: !460)
!503 = !DILocation(line: 591, column: 31, scope: !460)
!504 = !DILocation(line: 596, column: 23, scope: !460)
!505 = !DILocation(line: 598, column: 17, scope: !460)
!506 = !DILocation(line: 598, scope: !460)
!507 = !DILocation(line: 601, column: 23, scope: !460)
!508 = !DILocation(line: 600, column: 31, scope: !460)
!509 = !DILocation(line: 619, column: 7, scope: !460)
!510 = !DILocation(line: 620, column: 5, scope: !460)
!511 = !DILocation(line: 621, column: 9, scope: !460)
!512 = !DILocation(line: 621, scope: !460)
!513 = !DILocation(line: 653, column: 11, scope: !460)
!514 = !DILocation(line: 623, column: 15, scope: !460)
!515 = !DILocation(line: 624, column: 13, scope: !460)
!516 = !DILocation(line: 635, column: 13, scope: !460)
!517 = !DILocation(line: 629, column: 17, scope: !460)
!518 = !DILocation(line: 629, scope: !460)
!519 = !DILocation(line: 631, column: 23, scope: !460)
!520 = !DILocation(line: 634, column: 15, scope: !460)
!521 = !DILocation(line: 638, column: 15, scope: !460)
!522 = !DILocation(line: 639, column: 13, scope: !460)
!523 = !DILocation(line: 642, column: 15, scope: !460)
!524 = !DILocation(line: 643, column: 13, scope: !460)
!525 = !DILocation(line: 645, column: 9, scope: !460)
!526 = !DILocation(line: 645, scope: !460)
!527 = !DILocation(line: 646, column: 9, scope: !460)
!528 = !DILocation(line: 646, scope: !460)
!529 = !DILocation(line: 667, column: 7, scope: !460)
!530 = !DILocation(line: 668, column: 5, scope: !460)
!531 = !DILocation(line: 669, column: 9, scope: !460)
!532 = !DILocation(line: 669, scope: !460)
!533 = !DILocation(line: 677, column: 11, scope: !460)
!534 = !DILocation(line: 671, column: 15, scope: !460)
!535 = !DILocation(line: 674, column: 15, scope: !460)

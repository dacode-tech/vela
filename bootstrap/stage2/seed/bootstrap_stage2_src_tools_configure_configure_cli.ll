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

declare i64 @__vela_raw_cstr(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @__vela_store_byte(i64, i64, i64)

declare i64 @conf_buf_set(i64, i64, i64)

declare i64 @conf_buf_get(i64, i64)

declare i64 @conf_buf_set_str(i64, i64, i64)

declare i64 @conf_fopen_write(i64)

declare i64 @conf_fwrite(i64, i64, i64)

declare i64 @conf_fclose(i64)

declare i64 @fmt_newline_str()

define i64 @scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @conf_make_arg(i64 %0) !dbg !10 {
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

define internal i64 @conf_init() !dbg !20 {
entry:
  %sz = alloca i64, align 8, !dbg !23
  store i64 512, ptr %sz, align 8, !dbg !23
    #dbg_declare(ptr %sz, !22, !DIExpression(), !24)
  %call = call i64 @__vela_page_alloc(i64 512), !dbg !25
  store i64 %call, ptr @feat_name_ptrs, align 8, !dbg !25, !tbaa !6
  %call1 = call i64 @__vela_page_alloc(i64 512), !dbg !26
  store i64 %call1, ptr @feat_desc_ptrs, align 8, !dbg !26, !tbaa !6
  %call2 = call i64 @__vela_page_alloc(i64 512), !dbg !27
  store i64 %call2, ptr @feat_req_ptrs, align 8, !dbg !27, !tbaa !6
  %call3 = call i64 @__vela_page_alloc(i64 512), !dbg !28
  store i64 %call3, ptr @feat_file_ptrs, align 8, !dbg !28, !tbaa !6
  %call4 = call i64 @__vela_page_alloc(i64 512), !dbg !29
  store i64 %call4, ptr @feat_enabled, align 8, !dbg !29, !tbaa !6
  %call5 = call i64 @__vela_page_alloc(i64 512), !dbg !30
  store i64 %call5, ptr @feat_defaults, align 8, !dbg !30, !tbaa !6
  ret i64 %call5, !dbg !30
}

define i64 @conf_get_name(i64 %0) !dbg !31 {
entry:
  %idx = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %idx, align 8, !dbg !30
  %feat_name_ptrs = load i64, ptr @feat_name_ptrs, align 8, !dbg !34, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !34, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_name_ptrs, i64 %idx1), !dbg !34
  %raw = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %raw, align 8, !dbg !34
    #dbg_declare(ptr %raw, !33, !DIExpression(), !35)
  %eq = icmp eq i64 %call, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %call2 = call i64 @__vela_raw_cstr(i64 %call), !dbg !37
  ret i64 %call2, !dbg !37
}

define i64 @conf_get_desc(i64 %0) !dbg !38 {
entry:
  %idx = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %idx, align 8, !dbg !37
  %feat_desc_ptrs = load i64, ptr @feat_desc_ptrs, align 8, !dbg !41, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !41, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_desc_ptrs, i64 %idx1), !dbg !41
  %raw = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %raw, align 8, !dbg !41
    #dbg_declare(ptr %raw, !40, !DIExpression(), !42)
  %eq = icmp eq i64 %call, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %call2 = call i64 @__vela_raw_cstr(i64 %call), !dbg !44
  ret i64 %call2, !dbg !44
}

define i64 @conf_get_reqs(i64 %0) !dbg !45 {
entry:
  %idx = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %idx, align 8, !dbg !44
  %feat_req_ptrs = load i64, ptr @feat_req_ptrs, align 8, !dbg !48, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !48, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_req_ptrs, i64 %idx1), !dbg !48
  %raw = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %raw, align 8, !dbg !48
    #dbg_declare(ptr %raw, !47, !DIExpression(), !49)
  %eq = icmp eq i64 %call, 0, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %call2 = call i64 @__vela_raw_cstr(i64 %call), !dbg !51
  ret i64 %call2, !dbg !51
}

define internal i64 @conf_read_file(i64 %0) !dbg !52 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %path_cstr, align 8, !dbg !51
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !58, !tbaa !6
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !58
  %fd = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %fd, align 8, !dbg !58
    #dbg_declare(ptr %fd, !54, !DIExpression(), !59)
  %lt = icmp slt i64 %call, 0, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !61
  %size = alloca i64, align 8, !dbg !61
  store i64 %call2, ptr %size, align 8, !dbg !61
    #dbg_declare(ptr %size, !55, !DIExpression(), !62)
  %lt3 = icmp slt i64 %call2, 0, !dbg !61
  %lt.i644 = zext i1 %lt3 to i64, !dbg !61
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !61
  br i1 %cond5, label %then6, label %else7, !dbg !61

then6:                                            ; preds = %merge
  %call9 = call i64 @__libc_close(i64 %call), !dbg !61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !63

else7:                                            ; preds = %merge
  br label %merge8, !dbg !63

merge8:                                           ; preds = %else7
  %eq = icmp eq i64 %call2, 0, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond10, label %then11, label %else12, !dbg !63

then11:                                           ; preds = %merge8
  %call14 = call i64 @__libc_close(i64 %call), !dbg !63
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !64

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !64

merge13:                                          ; preds = %else12
  %call15 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !64
  %add = add i64 %call2, 1, !dbg !65
  %call16 = call i64 @__vela_page_alloc(i64 %add), !dbg !65
  %buf = alloca i64, align 8, !dbg !65
  store i64 %call16, ptr %buf, align 8, !dbg !65
    #dbg_declare(ptr %buf, !56, !DIExpression(), !66)
  %eq17 = icmp eq i64 %call16, 0, !dbg !65
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !65
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !65
  br i1 %cond19, label %then20, label %else21, !dbg !65

then20:                                           ; preds = %merge13
  %call23 = call i64 @__libc_close(i64 %call), !dbg !65
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !67

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !67

merge22:                                          ; preds = %else21
  %call24 = call i64 @__libc_read(i64 %call, i64 %call16, i64 %call2), !dbg !68
  %n = alloca i64, align 8, !dbg !68
  store i64 %call24, ptr %n, align 8, !dbg !68
    #dbg_declare(ptr %n, !57, !DIExpression(), !69)
  %call25 = call i64 @__libc_close(i64 %call), !dbg !68
  %le = icmp sle i64 %call24, 0, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond26 = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond26, label %then27, label %else28, !dbg !68

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !70

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !70

merge29:                                          ; preds = %else28
  %call30 = call i64 @__vela_store_byte(i64 %call16, i64 %call24, i64 0), !dbg !70
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call16, i64 %call24), !dbg !71
  ret i64 %strlit, !dbg !71
}

define internal i64 @conf_substr(i64 %0, i64 %1, i64 %2) !dbg !72 {
entry:
  %source = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %source, align 8, !dbg !71
  %from = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %from, align 8, !dbg !71
  %to = alloca i64, align 8, !dbg !71
  store i64 %2, ptr %to, align 8, !dbg !71
  %to1 = load i64, ptr %to, align 8, !dbg !71, !tbaa !6
  %from2 = load i64, ptr %from, align 8, !dbg !71, !tbaa !6
  %le = icmp sle i64 %to1, %from2, !dbg !71
  %le.i64 = zext i1 %le to i64, !dbg !71
  %cond = trunc i64 %le.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %to3 = load i64, ptr %to, align 8, !dbg !78, !tbaa !6
  %from4 = load i64, ptr %from, align 8, !dbg !78, !tbaa !6
  %sub = sub i64 %to3, %from4, !dbg !78
  %len = alloca i64, align 8, !dbg !78
  store i64 %sub, ptr %len, align 8, !dbg !78
    #dbg_declare(ptr %len, !74, !DIExpression(), !79)
  %add = add i64 %sub, 1, !dbg !80
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !80
  %buf = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %buf, align 8, !dbg !80
    #dbg_declare(ptr %buf, !75, !DIExpression(), !81)
  %eq = icmp eq i64 %call, 0, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond5, label %then6, label %else7, !dbg !80

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !82

else7:                                            ; preds = %merge
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !83
  store i64 0, ptr %i, align 8, !dbg !83, !tbaa !6
    #dbg_declare(ptr %i, !76, !DIExpression(), !84)
  br label %while.cond, !dbg !85

while.cond:                                       ; preds = %while.body, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %lt = icmp slt i64 %i9, %sub, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond10, label %while.body, label %while.end, !dbg !85

while.body:                                       ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %source12 = load i64, ptr %source, align 8, !dbg !85, !tbaa !6
  %from13 = load i64, ptr %from, align 8, !dbg !85, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %add15 = add i64 %from13, %i14, !dbg !85
  %call16 = call i64 @byte_at(i64 %source12, i64 %add15), !dbg !85
  %call17 = call i64 @__vela_store_byte(i64 %call, i64 %i11, i64 %call16), !dbg !85
  %i18 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %add19 = add i64 %i18, 1, !dbg !86
  store i64 %add19, ptr %i, align 8, !dbg !86, !tbaa !6
  br label %while.cond, !dbg !86

while.end:                                        ; preds = %while.cond
  %call20 = call i64 @__vela_store_byte(i64 %call, i64 %sub, i64 0), !dbg !86
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %sub), !dbg !87
  ret i64 %strlit, !dbg !87
}

define internal i64 @conf_skip_ws(i64 %0, i64 %1, i64 %2) !dbg !88 {
entry:
  %source = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %source, align 8, !dbg !87
  %pos = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %pos, align 8, !dbg !87
  %len = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %len, align 8, !dbg !87
  %p = alloca i64, align 8, !dbg !92
  %pos1 = load i64, ptr %pos, align 8, !dbg !92, !tbaa !6
  store i64 %pos1, ptr %p, align 8, !dbg !92, !tbaa !6
    #dbg_declare(ptr %p, !90, !DIExpression(), !93)
  br label %while.cond, !dbg !94

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !94, !tbaa !6
  %len3 = load i64, ptr %len, align 8, !dbg !94, !tbaa !6
  %lt = icmp slt i64 %p2, %len3, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %source4 = load i64, ptr %source, align 8, !dbg !95, !tbaa !6
  %p5 = load i64, ptr %p, align 8, !dbg !95, !tbaa !6
  %call = call i64 @byte_at(i64 %source4, i64 %p5), !dbg !95
  %b = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %b, align 8, !dbg !95
    #dbg_declare(ptr %b, !91, !DIExpression(), !96)
  %ne = icmp ne i64 %call, 32, !dbg !95
  %ne.i64 = zext i1 %ne to i64, !dbg !95
  %and.l = trunc i64 %ne.i64 to i1, !dbg !95
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !95

while.end:                                        ; preds = %then, %while.cond
  %p24 = load i64, ptr %p, align 8, !dbg !97, !tbaa !6
  ret i64 %p24, !dbg !97

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %call, 9, !dbg !95
  %ne.i647 = zext i1 %ne6 to i64, !dbg !95
  %and.r = trunc i64 %ne.i647 to i1, !dbg !95
  br label %and.merge, !dbg !95

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !95
  %and.l8 = trunc i64 %and to i1, !dbg !95
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !95

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %call, 10, !dbg !95
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !95
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !95
  br label %and.merge10, !dbg !95

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !95
  %and.l15 = trunc i64 %and14 to i1, !dbg !95
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !95

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %call, 13, !dbg !95
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !95
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !95
  br label %and.merge17, !dbg !95

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !95
  %cond22 = trunc i64 %and21 to i1, !dbg !95
  br i1 %cond22, label %then, label %else, !dbg !95

then:                                             ; preds = %and.merge17
  br label %while.end, !dbg !98

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !98

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !98
  %p23 = load i64, ptr %p, align 8, !dbg !99, !tbaa !6
  %add = add i64 %p23, 1, !dbg !99
  store i64 %add, ptr %p, align 8, !dbg !99, !tbaa !6
  br label %while.cond, !dbg !99

post.break:                                       ; No predecessors!
  br label %merge, !dbg !98
}

define internal i64 @conf_match(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !100 {
entry:
  %source = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %source, align 8, !dbg !97
  %pos = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %pos, align 8, !dbg !97
  %keyword = alloca i64, align 8, !dbg !97
  store i64 %2, ptr %keyword, align 8, !dbg !97
  %slen = alloca i64, align 8, !dbg !97
  store i64 %3, ptr %slen, align 8, !dbg !97
  %keyword1 = load i64, ptr %keyword, align 8, !dbg !104, !tbaa !6
  %call = call i64 @strlen(i64 %keyword1), !dbg !104
  %klen = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %klen, align 8, !dbg !104
    #dbg_declare(ptr %klen, !102, !DIExpression(), !105)
  %pos2 = load i64, ptr %pos, align 8, !dbg !104, !tbaa !6
  %add = add i64 %pos2, %call, !dbg !104
  %slen3 = load i64, ptr %slen, align 8, !dbg !104, !tbaa !6
  %gt = icmp sgt i64 %add, %slen3, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret i64 0, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107, !tbaa !6
    #dbg_declare(ptr %i, !103, !DIExpression(), !108)
  br label %while.cond, !dbg !109

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !109, !tbaa !6
  %lt = icmp slt i64 %i4, %call, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond5, label %while.body, label %while.end, !dbg !109

while.body:                                       ; preds = %while.cond
  %source6 = load i64, ptr %source, align 8, !dbg !109, !tbaa !6
  %pos7 = load i64, ptr %pos, align 8, !dbg !109, !tbaa !6
  %i8 = load i64, ptr %i, align 8, !dbg !109, !tbaa !6
  %add9 = add i64 %pos7, %i8, !dbg !109
  %call10 = call i64 @byte_at(i64 %source6, i64 %add9), !dbg !109
  %keyword11 = load i64, ptr %keyword, align 8, !dbg !109, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !109, !tbaa !6
  %call13 = call i64 @byte_at(i64 %keyword11, i64 %i12), !dbg !109
  %ne = icmp ne i64 %call10, %call13, !dbg !109
  %ne.i64 = zext i1 %ne to i64, !dbg !109
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !109
  br i1 %cond14, label %then15, label %else16, !dbg !109

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !110

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !111

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !111

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %add19 = add i64 %i18, 1, !dbg !112
  store i64 %add19, ptr %i, align 8, !dbg !112, !tbaa !6
  br label %while.cond, !dbg !112
}

define internal i64 @conf_in_line_comment(i64 %0, i64 %1) !dbg !113 {
entry:
  %source = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %source, align 8, !dbg !110
  %pos = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %pos, align 8, !dbg !110
  %p = alloca i64, align 8, !dbg !117
  %pos1 = load i64, ptr %pos, align 8, !dbg !117, !tbaa !6
  %sub = sub i64 %pos1, 1, !dbg !117
  store i64 %sub, ptr %p, align 8, !dbg !117, !tbaa !6
    #dbg_declare(ptr %p, !115, !DIExpression(), !118)
  br label %while.cond, !dbg !119

while.cond:                                       ; preds = %merge24, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !119, !tbaa !6
  %ge = icmp sge i64 %p2, 0, !dbg !119
  %ge.i64 = zext i1 %ge to i64, !dbg !119
  %cond = trunc i64 %ge.i64 to i1, !dbg !119
  br i1 %cond, label %while.body, label %while.end, !dbg !119

while.body:                                       ; preds = %while.cond
  %source3 = load i64, ptr %source, align 8, !dbg !120, !tbaa !6
  %p4 = load i64, ptr %p, align 8, !dbg !120, !tbaa !6
  %call = call i64 @byte_at(i64 %source3, i64 %p4), !dbg !120
  %b = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %b, align 8, !dbg !120
    #dbg_declare(ptr %b, !116, !DIExpression(), !121)
  %eq = icmp eq i64 %call, 10, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond5, label %then, label %else, !dbg !120

while.end:                                        ; preds = %then, %while.cond
  ret i64 0, !dbg !122

then:                                             ; preds = %while.body
  br label %while.end, !dbg !123

else:                                             ; preds = %while.body
  br label %merge, !dbg !123

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !123
  %eq6 = icmp eq i64 %call, 47, !dbg !123
  %eq.i647 = zext i1 %eq6 to i64, !dbg !123
  %and.l = trunc i64 %eq.i647 to i1, !dbg !123
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !123

post.break:                                       ; No predecessors!
  br label %merge, !dbg !123

and.rhs:                                          ; preds = %merge
  %p8 = load i64, ptr %p, align 8, !dbg !123, !tbaa !6
  %add = add i64 %p8, 1, !dbg !123
  %pos9 = load i64, ptr %pos, align 8, !dbg !123, !tbaa !6
  %lt = icmp slt i64 %add, %pos9, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %and.r = trunc i64 %lt.i64 to i1, !dbg !123
  br label %and.merge, !dbg !123

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !123
  %and.l10 = trunc i64 %and to i1, !dbg !123
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !123

and.rhs11:                                        ; preds = %and.merge
  %source13 = load i64, ptr %source, align 8, !dbg !123, !tbaa !6
  %p14 = load i64, ptr %p, align 8, !dbg !123, !tbaa !6
  %add15 = add i64 %p14, 1, !dbg !123
  %call16 = call i64 @byte_at(i64 %source13, i64 %add15), !dbg !123
  %eq17 = icmp eq i64 %call16, 47, !dbg !123
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !123
  %and.r19 = trunc i64 %eq.i6418 to i1, !dbg !123
  br label %and.merge12, !dbg !123

and.merge12:                                      ; preds = %and.rhs11, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %eq.i6418, %and.rhs11 ], !dbg !123
  %cond21 = trunc i64 %and20 to i1, !dbg !123
  br i1 %cond21, label %then22, label %else23, !dbg !123

then22:                                           ; preds = %and.merge12
  ret i64 1, !dbg !124

else23:                                           ; preds = %and.merge12
  br label %merge24, !dbg !124

merge24:                                          ; preds = %else23
  %p25 = load i64, ptr %p, align 8, !dbg !125, !tbaa !6
  %sub26 = sub i64 %p25, 1, !dbg !125
  store i64 %sub26, ptr %p, align 8, !dbg !125, !tbaa !6
  br label %while.cond, !dbg !125
}

define internal i64 @conf_scan(i64 %0, i64 %1) !dbg !126 {
entry:
  %source = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %source, align 8, !dbg !122
  %file_path = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %file_path, align 8, !dbg !122
  %source1 = load i64, ptr %source, align 8, !dbg !150, !tbaa !6
  %call = call i64 @strlen(i64 %source1), !dbg !150
  %slen = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %slen, align 8, !dbg !150
    #dbg_declare(ptr %slen, !128, !DIExpression(), !151)
  %pos = alloca i64, align 8, !dbg !152
  store i64 0, ptr %pos, align 8, !dbg !152, !tbaa !6
    #dbg_declare(ptr %pos, !129, !DIExpression(), !153)
  br label %while.cond, !dbg !154

while.cond:                                       ; preds = %merge441, %then427, %then24, %then13, %then, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !154, !tbaa !6
  %lt = icmp slt i64 %pos2, %call, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %cond = trunc i64 %lt.i64 to i1, !dbg !154
  br i1 %cond, label %while.body, label %while.end, !dbg !154

while.body:                                       ; preds = %while.cond
  %source3 = load i64, ptr %source, align 8, !dbg !154, !tbaa !6
  %pos4 = load i64, ptr %pos, align 8, !dbg !154, !tbaa !6
  %call5 = call i64 @byte_at(i64 %source3, i64 %pos4), !dbg !154
  %ne = icmp ne i64 %call5, 64, !dbg !154
  %ne.i64 = zext i1 %ne to i64, !dbg !154
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !154
  br i1 %cond6, label %then, label %else, !dbg !154

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !155

then:                                             ; preds = %while.body
  %pos7 = load i64, ptr %pos, align 8, !dbg !156, !tbaa !6
  %add = add i64 %pos7, 1, !dbg !156
  store i64 %add, ptr %pos, align 8, !dbg !156, !tbaa !6
  br label %while.cond, !dbg !157

else:                                             ; preds = %while.body
  br label %merge, !dbg !157

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !157
  %source8 = load i64, ptr %source, align 8, !dbg !157, !tbaa !6
  %pos9 = load i64, ptr %pos, align 8, !dbg !157, !tbaa !6
  %add10 = add i64 %pos9, 1, !dbg !157
  %call11 = call i64 @conf_match(i64 %source8, i64 %add10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call), !dbg !157
  %not.cmp = icmp eq i64 %call11, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond12 = trunc i64 %not to i1, !dbg !157
  br i1 %cond12, label %then13, label %else14, !dbg !157

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !157

then13:                                           ; preds = %merge
  %pos16 = load i64, ptr %pos, align 8, !dbg !158, !tbaa !6
  %add17 = add i64 %pos16, 1, !dbg !158
  store i64 %add17, ptr %pos, align 8, !dbg !158, !tbaa !6
  br label %while.cond, !dbg !159

else14:                                           ; preds = %merge
  br label %merge15, !dbg !159

merge15:                                          ; preds = %else14, %post.cont18
  %ifval19 = phi i64 [ 0, %post.cont18 ], [ 0, %else14 ], !dbg !159
  %source20 = load i64, ptr %source, align 8, !dbg !159, !tbaa !6
  %pos21 = load i64, ptr %pos, align 8, !dbg !159, !tbaa !6
  %call22 = call i64 @conf_in_line_comment(i64 %source20, i64 %pos21), !dbg !159
  %cond23 = trunc i64 %call22 to i1, !dbg !159
  br i1 %cond23, label %then24, label %else25, !dbg !159

post.cont18:                                      ; No predecessors!
  br label %merge15, !dbg !159

then24:                                           ; preds = %merge15
  %pos27 = load i64, ptr %pos, align 8, !dbg !160, !tbaa !6
  %add28 = add i64 %pos27, 1, !dbg !160
  store i64 %add28, ptr %pos, align 8, !dbg !160, !tbaa !6
  br label %while.cond, !dbg !161

else25:                                           ; preds = %merge15
  br label %merge26, !dbg !161

merge26:                                          ; preds = %else25, %post.cont29
  %ifval30 = phi i64 [ 0, %post.cont29 ], [ 0, %else25 ], !dbg !161
  %pos31 = load i64, ptr %pos, align 8, !dbg !162, !tbaa !6
  %add32 = add i64 %pos31, 9, !dbg !162
  %args_start = alloca i64, align 8, !dbg !162
  store i64 %add32, ptr %args_start, align 8, !dbg !162
    #dbg_declare(ptr %args_start, !130, !DIExpression(), !163)
  %depth = alloca i64, align 8, !dbg !164
  store i64 1, ptr %depth, align 8, !dbg !164, !tbaa !6
    #dbg_declare(ptr %depth, !131, !DIExpression(), !165)
  %aend = alloca i64, align 8, !dbg !166
  store i64 %add32, ptr %aend, align 8, !dbg !166, !tbaa !6
    #dbg_declare(ptr %aend, !132, !DIExpression(), !167)
  br label %while.cond33, !dbg !168

post.cont29:                                      ; No predecessors!
  br label %merge26, !dbg !161

while.cond33:                                     ; preds = %merge68, %merge26
  %depth36 = load i64, ptr %depth, align 8, !dbg !168, !tbaa !6
  %gt = icmp sgt i64 %depth36, 0, !dbg !168
  %gt.i64 = zext i1 %gt to i64, !dbg !168
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !168
  br i1 %cond37, label %while.body34, label %while.end35, !dbg !168

while.body34:                                     ; preds = %while.cond33
  %aend38 = load i64, ptr %aend, align 8, !dbg !168, !tbaa !6
  %ge = icmp sge i64 %aend38, %call, !dbg !168
  %ge.i64 = zext i1 %ge to i64, !dbg !168
  %cond39 = trunc i64 %ge.i64 to i1, !dbg !168
  br i1 %cond39, label %then40, label %else41, !dbg !168

while.end35:                                      ; preds = %then40, %while.cond33
  %source72 = load i64, ptr %source, align 8, !dbg !169, !tbaa !6
  %aend73 = load i64, ptr %aend, align 8, !dbg !169, !tbaa !6
  %call74 = call i64 @conf_substr(i64 %source72, i64 %add32, i64 %aend73), !dbg !169
  %args = alloca i64, align 8, !dbg !169
  store i64 %call74, ptr %args, align 8, !dbg !169
    #dbg_declare(ptr %args, !134, !DIExpression(), !170)
  %aend75 = load i64, ptr %aend, align 8, !dbg !171, !tbaa !6
  %add76 = add i64 %aend75, 1, !dbg !171
  store i64 %add76, ptr %pos, align 8, !dbg !171, !tbaa !6
  %call77 = call i64 @strlen(i64 %call74), !dbg !172
  %alen = alloca i64, align 8, !dbg !172
  store i64 %call77, ptr %alen, align 8, !dbg !172
    #dbg_declare(ptr %alen, !135, !DIExpression(), !173)
  %apos = alloca i64, align 8, !dbg !174
  store i64 0, ptr %apos, align 8, !dbg !174, !tbaa !6
    #dbg_declare(ptr %apos, !136, !DIExpression(), !175)
  %apos78 = load i64, ptr %apos, align 8, !dbg !176, !tbaa !6
  %call79 = call i64 @conf_skip_ws(i64 %call74, i64 %apos78, i64 %call77), !dbg !176
  store i64 %call79, ptr %apos, align 8, !dbg !176, !tbaa !6
  %name = alloca i64, align 8, !dbg !177
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %name, !137, !DIExpression(), !178)
  %apos80 = load i64, ptr %apos, align 8, !dbg !177, !tbaa !6
  %lt81 = icmp slt i64 %apos80, %call77, !dbg !177
  %lt.i6482 = zext i1 %lt81 to i64, !dbg !177
  %and.l = trunc i64 %lt.i6482 to i1, !dbg !177
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !177

then40:                                           ; preds = %while.body34
  br label %while.end35, !dbg !179

else41:                                           ; preds = %while.body34
  br label %merge42, !dbg !179

merge42:                                          ; preds = %else41, %post.break
  %ifval43 = phi i64 [ 0, %post.break ], [ 0, %else41 ], !dbg !179
  %source44 = load i64, ptr %source, align 8, !dbg !180, !tbaa !6
  %aend45 = load i64, ptr %aend, align 8, !dbg !180, !tbaa !6
  %call46 = call i64 @byte_at(i64 %source44, i64 %aend45), !dbg !180
  %b = alloca i64, align 8, !dbg !180
  store i64 %call46, ptr %b, align 8, !dbg !180
    #dbg_declare(ptr %b, !133, !DIExpression(), !181)
  %eq = icmp eq i64 %call46, 40, !dbg !180
  %eq.i64 = zext i1 %eq to i64, !dbg !180
  %cond47 = trunc i64 %eq.i64 to i1, !dbg !180
  br i1 %cond47, label %then48, label %else49, !dbg !180

post.break:                                       ; No predecessors!
  br label %merge42, !dbg !179

then48:                                           ; preds = %merge42
  %depth51 = load i64, ptr %depth, align 8, !dbg !182, !tbaa !6
  %add52 = add i64 %depth51, 1, !dbg !182
  store i64 %add52, ptr %depth, align 8, !dbg !182, !tbaa !6
  br label %merge50, !dbg !182

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !182

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %add52, %then48 ], [ 0, %else49 ], !dbg !182
  %eq54 = icmp eq i64 %call46, 41, !dbg !182
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !182
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !182
  br i1 %cond56, label %then57, label %else58, !dbg !182

then57:                                           ; preds = %merge50
  %depth60 = load i64, ptr %depth, align 8, !dbg !183, !tbaa !6
  %sub = sub i64 %depth60, 1, !dbg !183
  store i64 %sub, ptr %depth, align 8, !dbg !183, !tbaa !6
  br label %merge59, !dbg !183

else58:                                           ; preds = %merge50
  br label %merge59, !dbg !183

merge59:                                          ; preds = %else58, %then57
  %ifval61 = phi i64 [ %sub, %then57 ], [ 0, %else58 ], !dbg !183
  %depth62 = load i64, ptr %depth, align 8, !dbg !183, !tbaa !6
  %gt63 = icmp sgt i64 %depth62, 0, !dbg !183
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !183
  %cond65 = trunc i64 %gt.i6464 to i1, !dbg !183
  br i1 %cond65, label %then66, label %else67, !dbg !183

then66:                                           ; preds = %merge59
  %aend69 = load i64, ptr %aend, align 8, !dbg !184, !tbaa !6
  %add70 = add i64 %aend69, 1, !dbg !184
  store i64 %add70, ptr %aend, align 8, !dbg !184, !tbaa !6
  br label %merge68, !dbg !184

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !184

merge68:                                          ; preds = %else67, %then66
  %ifval71 = phi i64 [ %add70, %then66 ], [ 0, %else67 ], !dbg !184
  br label %while.cond33, !dbg !184

and.rhs:                                          ; preds = %while.end35
  %apos83 = load i64, ptr %apos, align 8, !dbg !177, !tbaa !6
  %call84 = call i64 @byte_at(i64 %call74, i64 %apos83), !dbg !177
  %eq85 = icmp eq i64 %call84, 34, !dbg !177
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !177
  %and.r = trunc i64 %eq.i6486 to i1, !dbg !177
  br label %and.merge, !dbg !177

and.merge:                                        ; preds = %and.rhs, %while.end35
  %and = phi i64 [ 0, %while.end35 ], [ %eq.i6486, %and.rhs ], !dbg !177
  %cond87 = trunc i64 %and to i1, !dbg !177
  br i1 %cond87, label %then88, label %else89, !dbg !177

then88:                                           ; preds = %and.merge
  %apos91 = load i64, ptr %apos, align 8, !dbg !185, !tbaa !6
  %add92 = add i64 %apos91, 1, !dbg !185
  %ns = alloca i64, align 8, !dbg !185
  store i64 %add92, ptr %ns, align 8, !dbg !185
    #dbg_declare(ptr %ns, !138, !DIExpression(), !186)
  %ne93 = alloca i64, align 8, !dbg !187
  store i64 %add92, ptr %ne93, align 8, !dbg !187, !tbaa !6
    #dbg_declare(ptr %ne93, !139, !DIExpression(), !188)
  br label %while.cond94, !dbg !189

else89:                                           ; preds = %and.merge
  br label %merge90, !dbg !190

merge90:                                          ; preds = %else89, %while.end96
  %ifval117 = phi i64 [ %add116, %while.end96 ], [ 0, %else89 ], !dbg !190
  %default_val = alloca i64, align 8, !dbg !191
  store i64 0, ptr %default_val, align 8, !dbg !191, !tbaa !6
    #dbg_declare(ptr %default_val, !140, !DIExpression(), !192)
  %description = alloca i64, align 8, !dbg !193
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !193, !tbaa !6
    #dbg_declare(ptr %description, !141, !DIExpression(), !194)
  %requires_text = alloca i64, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %requires_text, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %requires_text, !142, !DIExpression(), !196)
  br label %while.cond118, !dbg !197

while.cond94:                                     ; preds = %merge108, %then88
  %ne97 = load i64, ptr %ne93, align 8, !dbg !189, !tbaa !6
  %lt98 = icmp slt i64 %ne97, %call77, !dbg !189
  %lt.i6499 = zext i1 %lt98 to i64, !dbg !189
  %cond100 = trunc i64 %lt.i6499 to i1, !dbg !189
  br i1 %cond100, label %while.body95, label %while.end96, !dbg !189

while.body95:                                     ; preds = %while.cond94
  %ne101 = load i64, ptr %ne93, align 8, !dbg !189, !tbaa !6
  %call102 = call i64 @byte_at(i64 %call74, i64 %ne101), !dbg !189
  %eq103 = icmp eq i64 %call102, 34, !dbg !189
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !189
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !189
  br i1 %cond105, label %then106, label %else107, !dbg !189

while.end96:                                      ; preds = %then106, %while.cond94
  %ne113 = load i64, ptr %ne93, align 8, !dbg !198, !tbaa !6
  %call114 = call i64 @conf_substr(i64 %call74, i64 %add92, i64 %ne113), !dbg !198
  store i64 %call114, ptr %name, align 8, !dbg !198, !tbaa !6
  %ne115 = load i64, ptr %ne93, align 8, !dbg !190, !tbaa !6
  %add116 = add i64 %ne115, 1, !dbg !190
  store i64 %add116, ptr %apos, align 8, !dbg !190, !tbaa !6
  br label %merge90, !dbg !190

then106:                                          ; preds = %while.body95
  br label %while.end96, !dbg !199

else107:                                          ; preds = %while.body95
  br label %merge108, !dbg !199

merge108:                                         ; preds = %else107, %post.break109
  %ifval110 = phi i64 [ 0, %post.break109 ], [ 0, %else107 ], !dbg !199
  %ne111 = load i64, ptr %ne93, align 8, !dbg !200, !tbaa !6
  %add112 = add i64 %ne111, 1, !dbg !200
  store i64 %add112, ptr %ne93, align 8, !dbg !200, !tbaa !6
  br label %while.cond94, !dbg !200

post.break109:                                    ; No predecessors!
  br label %merge108, !dbg !199

while.cond118:                                    ; preds = %merge153, %then141, %merge90
  %apos121 = load i64, ptr %apos, align 8, !dbg !197, !tbaa !6
  %lt122 = icmp slt i64 %apos121, %call77, !dbg !197
  %lt.i64123 = zext i1 %lt122 to i64, !dbg !197
  %cond124 = trunc i64 %lt.i64123 to i1, !dbg !197
  br i1 %cond124, label %while.body119, label %while.end120, !dbg !197

while.body119:                                    ; preds = %while.cond118
  %apos125 = load i64, ptr %apos, align 8, !dbg !201, !tbaa !6
  %call126 = call i64 @conf_skip_ws(i64 %call74, i64 %apos125, i64 %call77), !dbg !201
  store i64 %call126, ptr %apos, align 8, !dbg !201, !tbaa !6
  %apos127 = load i64, ptr %apos, align 8, !dbg !201, !tbaa !6
  %ge128 = icmp sge i64 %apos127, %call77, !dbg !201
  %ge.i64129 = zext i1 %ge128 to i64, !dbg !201
  %cond130 = trunc i64 %ge.i64129 to i1, !dbg !201
  br i1 %cond130, label %then131, label %else132, !dbg !201

while.end120:                                     ; preds = %then131, %while.cond118
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !202, !tbaa !6
  %ge424 = icmp sge i64 %feat_count, 64, !dbg !202
  %ge.i64425 = zext i1 %ge424 to i64, !dbg !202
  %cond426 = trunc i64 %ge.i64425 to i1, !dbg !202
  br i1 %cond426, label %then427, label %else428, !dbg !202

then131:                                          ; preds = %while.body119
  br label %while.end120, !dbg !203

else132:                                          ; preds = %while.body119
  br label %merge133, !dbg !203

merge133:                                         ; preds = %else132, %post.break134
  %ifval135 = phi i64 [ 0, %post.break134 ], [ 0, %else132 ], !dbg !203
  %apos136 = load i64, ptr %apos, align 8, !dbg !203, !tbaa !6
  %call137 = call i64 @byte_at(i64 %call74, i64 %apos136), !dbg !203
  %eq138 = icmp eq i64 %call137, 44, !dbg !203
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !203
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !203
  br i1 %cond140, label %then141, label %else142, !dbg !203

post.break134:                                    ; No predecessors!
  br label %merge133, !dbg !203

then141:                                          ; preds = %merge133
  %apos144 = load i64, ptr %apos, align 8, !dbg !204, !tbaa !6
  %add145 = add i64 %apos144, 1, !dbg !204
  store i64 %add145, ptr %apos, align 8, !dbg !204, !tbaa !6
  br label %while.cond118, !dbg !205

else142:                                          ; preds = %merge133
  br label %merge143, !dbg !205

merge143:                                         ; preds = %else142, %post.cont146
  %ifval147 = phi i64 [ 0, %post.cont146 ], [ 0, %else142 ], !dbg !205
  %apos148 = load i64, ptr %apos, align 8, !dbg !205, !tbaa !6
  %call149 = call i64 @conf_match(i64 %call74, i64 %apos148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call77), !dbg !205
  %cond150 = trunc i64 %call149 to i1, !dbg !205
  br i1 %cond150, label %then151, label %else152, !dbg !205

post.cont146:                                     ; No predecessors!
  br label %merge143, !dbg !205

then151:                                          ; preds = %merge143
  %apos154 = load i64, ptr %apos, align 8, !dbg !206, !tbaa !6
  %add155 = add i64 %apos154, 7, !dbg !206
  store i64 %add155, ptr %apos, align 8, !dbg !206, !tbaa !6
  %apos156 = load i64, ptr %apos, align 8, !dbg !207, !tbaa !6
  %call157 = call i64 @conf_skip_ws(i64 %call74, i64 %apos156, i64 %call77), !dbg !207
  store i64 %call157, ptr %apos, align 8, !dbg !207, !tbaa !6
  %apos158 = load i64, ptr %apos, align 8, !dbg !207, !tbaa !6
  %lt159 = icmp slt i64 %apos158, %call77, !dbg !207
  %lt.i64160 = zext i1 %lt159 to i64, !dbg !207
  %and.l161 = trunc i64 %lt.i64160 to i1, !dbg !207
  br i1 %and.l161, label %and.rhs162, label %and.merge163, !dbg !207

else152:                                          ; preds = %merge143
  %apos197 = load i64, ptr %apos, align 8, !dbg !208, !tbaa !6
  %call198 = call i64 @conf_match(i64 %call74, i64 %apos197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call77), !dbg !208
  %cond199 = trunc i64 %call198 to i1, !dbg !208
  br i1 %cond199, label %then200, label %else201, !dbg !208

merge153:                                         ; preds = %merge202, %merge173
  %ifval423 = phi i64 [ %ifval196, %merge173 ], [ %ifval422, %merge202 ], !dbg !202
  br label %while.cond118, !dbg !202

and.rhs162:                                       ; preds = %then151
  %apos164 = load i64, ptr %apos, align 8, !dbg !207, !tbaa !6
  %call165 = call i64 @byte_at(i64 %call74, i64 %apos164), !dbg !207
  %eq166 = icmp eq i64 %call165, 61, !dbg !207
  %eq.i64167 = zext i1 %eq166 to i64, !dbg !207
  %and.r168 = trunc i64 %eq.i64167 to i1, !dbg !207
  br label %and.merge163, !dbg !207

and.merge163:                                     ; preds = %and.rhs162, %then151
  %and169 = phi i64 [ 0, %then151 ], [ %eq.i64167, %and.rhs162 ], !dbg !207
  %cond170 = trunc i64 %and169 to i1, !dbg !207
  br i1 %cond170, label %then171, label %else172, !dbg !207

then171:                                          ; preds = %and.merge163
  %apos174 = load i64, ptr %apos, align 8, !dbg !209, !tbaa !6
  %add175 = add i64 %apos174, 1, !dbg !209
  store i64 %add175, ptr %apos, align 8, !dbg !209, !tbaa !6
  %apos176 = load i64, ptr %apos, align 8, !dbg !210, !tbaa !6
  %call177 = call i64 @conf_skip_ws(i64 %call74, i64 %apos176, i64 %call77), !dbg !210
  store i64 %call177, ptr %apos, align 8, !dbg !210, !tbaa !6
  %apos178 = load i64, ptr %apos, align 8, !dbg !210, !tbaa !6
  %call179 = call i64 @conf_match(i64 %call74, i64 %apos178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call77), !dbg !210
  %cond180 = trunc i64 %call179 to i1, !dbg !210
  br i1 %cond180, label %then181, label %else182, !dbg !210

else172:                                          ; preds = %and.merge163
  br label %merge173, !dbg !208

merge173:                                         ; preds = %else172, %merge183
  %ifval196 = phi i64 [ %ifval195, %merge183 ], [ 0, %else172 ], !dbg !208
  br label %merge153, !dbg !208

then181:                                          ; preds = %then171
  store i64 1, ptr %default_val, align 8, !dbg !211, !tbaa !6
  %apos184 = load i64, ptr %apos, align 8, !dbg !212, !tbaa !6
  %add185 = add i64 %apos184, 4, !dbg !212
  store i64 %add185, ptr %apos, align 8, !dbg !212, !tbaa !6
  br label %merge183, !dbg !212

else182:                                          ; preds = %then171
  %apos186 = load i64, ptr %apos, align 8, !dbg !212, !tbaa !6
  %call187 = call i64 @conf_match(i64 %call74, i64 %apos186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call77), !dbg !212
  %cond188 = trunc i64 %call187 to i1, !dbg !212
  br i1 %cond188, label %then189, label %else190, !dbg !212

merge183:                                         ; preds = %merge191, %then181
  %ifval195 = phi i64 [ %add185, %then181 ], [ %ifval194, %merge191 ], !dbg !208
  br label %merge173, !dbg !208

then189:                                          ; preds = %else182
  store i64 0, ptr %default_val, align 8, !dbg !213, !tbaa !6
  %apos192 = load i64, ptr %apos, align 8, !dbg !208, !tbaa !6
  %add193 = add i64 %apos192, 5, !dbg !208
  store i64 %add193, ptr %apos, align 8, !dbg !208, !tbaa !6
  br label %merge191, !dbg !208

else190:                                          ; preds = %else182
  br label %merge191, !dbg !208

merge191:                                         ; preds = %else190, %then189
  %ifval194 = phi i64 [ %add193, %then189 ], [ 0, %else190 ], !dbg !208
  br label %merge183, !dbg !208

then200:                                          ; preds = %else152
  %apos203 = load i64, ptr %apos, align 8, !dbg !214, !tbaa !6
  %add204 = add i64 %apos203, 4, !dbg !214
  store i64 %add204, ptr %apos, align 8, !dbg !214, !tbaa !6
  %apos205 = load i64, ptr %apos, align 8, !dbg !215, !tbaa !6
  %call206 = call i64 @conf_skip_ws(i64 %call74, i64 %apos205, i64 %call77), !dbg !215
  store i64 %call206, ptr %apos, align 8, !dbg !215, !tbaa !6
  %apos207 = load i64, ptr %apos, align 8, !dbg !215, !tbaa !6
  %lt208 = icmp slt i64 %apos207, %call77, !dbg !215
  %lt.i64209 = zext i1 %lt208 to i64, !dbg !215
  %and.l210 = trunc i64 %lt.i64209 to i1, !dbg !215
  br i1 %and.l210, label %and.rhs211, label %and.merge212, !dbg !215

else201:                                          ; preds = %else152
  %apos270 = load i64, ptr %apos, align 8, !dbg !216, !tbaa !6
  %call271 = call i64 @conf_match(i64 %call74, i64 %apos270, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call77), !dbg !216
  %cond272 = trunc i64 %call271 to i1, !dbg !216
  br i1 %cond272, label %then273, label %else274, !dbg !216

merge202:                                         ; preds = %merge275, %merge222
  %ifval422 = phi i64 [ %ifval269, %merge222 ], [ %ifval421, %merge275 ], !dbg !202
  br label %merge153, !dbg !202

and.rhs211:                                       ; preds = %then200
  %apos213 = load i64, ptr %apos, align 8, !dbg !215, !tbaa !6
  %call214 = call i64 @byte_at(i64 %call74, i64 %apos213), !dbg !215
  %eq215 = icmp eq i64 %call214, 61, !dbg !215
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !215
  %and.r217 = trunc i64 %eq.i64216 to i1, !dbg !215
  br label %and.merge212, !dbg !215

and.merge212:                                     ; preds = %and.rhs211, %then200
  %and218 = phi i64 [ 0, %then200 ], [ %eq.i64216, %and.rhs211 ], !dbg !215
  %cond219 = trunc i64 %and218 to i1, !dbg !215
  br i1 %cond219, label %then220, label %else221, !dbg !215

then220:                                          ; preds = %and.merge212
  %apos223 = load i64, ptr %apos, align 8, !dbg !217, !tbaa !6
  %add224 = add i64 %apos223, 1, !dbg !217
  store i64 %add224, ptr %apos, align 8, !dbg !217, !tbaa !6
  %apos225 = load i64, ptr %apos, align 8, !dbg !218, !tbaa !6
  %call226 = call i64 @conf_skip_ws(i64 %call74, i64 %apos225, i64 %call77), !dbg !218
  store i64 %call226, ptr %apos, align 8, !dbg !218, !tbaa !6
  %apos227 = load i64, ptr %apos, align 8, !dbg !218, !tbaa !6
  %lt228 = icmp slt i64 %apos227, %call77, !dbg !218
  %lt.i64229 = zext i1 %lt228 to i64, !dbg !218
  %and.l230 = trunc i64 %lt.i64229 to i1, !dbg !218
  br i1 %and.l230, label %and.rhs231, label %and.merge232, !dbg !218

else221:                                          ; preds = %and.merge212
  br label %merge222, !dbg !216

merge222:                                         ; preds = %else221, %merge242
  %ifval269 = phi i64 [ %ifval268, %merge242 ], [ 0, %else221 ], !dbg !216
  br label %merge202, !dbg !216

and.rhs231:                                       ; preds = %then220
  %apos233 = load i64, ptr %apos, align 8, !dbg !218, !tbaa !6
  %call234 = call i64 @byte_at(i64 %call74, i64 %apos233), !dbg !218
  %eq235 = icmp eq i64 %call234, 34, !dbg !218
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !218
  %and.r237 = trunc i64 %eq.i64236 to i1, !dbg !218
  br label %and.merge232, !dbg !218

and.merge232:                                     ; preds = %and.rhs231, %then220
  %and238 = phi i64 [ 0, %then220 ], [ %eq.i64236, %and.rhs231 ], !dbg !218
  %cond239 = trunc i64 %and238 to i1, !dbg !218
  br i1 %cond239, label %then240, label %else241, !dbg !218

then240:                                          ; preds = %and.merge232
  %apos243 = load i64, ptr %apos, align 8, !dbg !219, !tbaa !6
  %add244 = add i64 %apos243, 1, !dbg !219
  %ds = alloca i64, align 8, !dbg !219
  store i64 %add244, ptr %ds, align 8, !dbg !219
    #dbg_declare(ptr %ds, !143, !DIExpression(), !220)
  %de = alloca i64, align 8, !dbg !221
  store i64 %add244, ptr %de, align 8, !dbg !221, !tbaa !6
    #dbg_declare(ptr %de, !144, !DIExpression(), !222)
  br label %while.cond245, !dbg !223

else241:                                          ; preds = %and.merge232
  br label %merge242, !dbg !216

merge242:                                         ; preds = %else241, %while.end247
  %ifval268 = phi i64 [ %add267, %while.end247 ], [ 0, %else241 ], !dbg !216
  br label %merge222, !dbg !216

while.cond245:                                    ; preds = %merge259, %then240
  %de248 = load i64, ptr %de, align 8, !dbg !223, !tbaa !6
  %lt249 = icmp slt i64 %de248, %call77, !dbg !223
  %lt.i64250 = zext i1 %lt249 to i64, !dbg !223
  %cond251 = trunc i64 %lt.i64250 to i1, !dbg !223
  br i1 %cond251, label %while.body246, label %while.end247, !dbg !223

while.body246:                                    ; preds = %while.cond245
  %de252 = load i64, ptr %de, align 8, !dbg !223, !tbaa !6
  %call253 = call i64 @byte_at(i64 %call74, i64 %de252), !dbg !223
  %eq254 = icmp eq i64 %call253, 34, !dbg !223
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !223
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !223
  br i1 %cond256, label %then257, label %else258, !dbg !223

while.end247:                                     ; preds = %then257, %while.cond245
  %de264 = load i64, ptr %de, align 8, !dbg !224, !tbaa !6
  %call265 = call i64 @conf_substr(i64 %call74, i64 %add244, i64 %de264), !dbg !224
  store i64 %call265, ptr %description, align 8, !dbg !224, !tbaa !6
  %de266 = load i64, ptr %de, align 8, !dbg !216, !tbaa !6
  %add267 = add i64 %de266, 1, !dbg !216
  store i64 %add267, ptr %apos, align 8, !dbg !216, !tbaa !6
  br label %merge242, !dbg !216

then257:                                          ; preds = %while.body246
  br label %while.end247, !dbg !225

else258:                                          ; preds = %while.body246
  br label %merge259, !dbg !225

merge259:                                         ; preds = %else258, %post.break260
  %ifval261 = phi i64 [ 0, %post.break260 ], [ 0, %else258 ], !dbg !225
  %de262 = load i64, ptr %de, align 8, !dbg !226, !tbaa !6
  %add263 = add i64 %de262, 1, !dbg !226
  store i64 %add263, ptr %de, align 8, !dbg !226, !tbaa !6
  br label %while.cond245, !dbg !226

post.break260:                                    ; No predecessors!
  br label %merge259, !dbg !225

then273:                                          ; preds = %else201
  %apos276 = load i64, ptr %apos, align 8, !dbg !227, !tbaa !6
  %add277 = add i64 %apos276, 8, !dbg !227
  store i64 %add277, ptr %apos, align 8, !dbg !227, !tbaa !6
  %apos278 = load i64, ptr %apos, align 8, !dbg !228, !tbaa !6
  %call279 = call i64 @conf_skip_ws(i64 %call74, i64 %apos278, i64 %call77), !dbg !228
  store i64 %call279, ptr %apos, align 8, !dbg !228, !tbaa !6
  %apos280 = load i64, ptr %apos, align 8, !dbg !228, !tbaa !6
  %lt281 = icmp slt i64 %apos280, %call77, !dbg !228
  %lt.i64282 = zext i1 %lt281 to i64, !dbg !228
  %and.l283 = trunc i64 %lt.i64282 to i1, !dbg !228
  br i1 %and.l283, label %and.rhs284, label %and.merge285, !dbg !228

else274:                                          ; preds = %else201
  %apos419 = load i64, ptr %apos, align 8, !dbg !202, !tbaa !6
  %add420 = add i64 %apos419, 1, !dbg !202
  store i64 %add420, ptr %apos, align 8, !dbg !202, !tbaa !6
  br label %merge275, !dbg !202

merge275:                                         ; preds = %else274, %merge295
  %ifval421 = phi i64 [ %ifval418, %merge295 ], [ %add420, %else274 ], !dbg !202
  br label %merge202, !dbg !202

and.rhs284:                                       ; preds = %then273
  %apos286 = load i64, ptr %apos, align 8, !dbg !228, !tbaa !6
  %call287 = call i64 @byte_at(i64 %call74, i64 %apos286), !dbg !228
  %eq288 = icmp eq i64 %call287, 61, !dbg !228
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !228
  %and.r290 = trunc i64 %eq.i64289 to i1, !dbg !228
  br label %and.merge285, !dbg !228

and.merge285:                                     ; preds = %and.rhs284, %then273
  %and291 = phi i64 [ 0, %then273 ], [ %eq.i64289, %and.rhs284 ], !dbg !228
  %cond292 = trunc i64 %and291 to i1, !dbg !228
  br i1 %cond292, label %then293, label %else294, !dbg !228

then293:                                          ; preds = %and.merge285
  %apos296 = load i64, ptr %apos, align 8, !dbg !229, !tbaa !6
  %add297 = add i64 %apos296, 1, !dbg !229
  store i64 %add297, ptr %apos, align 8, !dbg !229, !tbaa !6
  %apos298 = load i64, ptr %apos, align 8, !dbg !230, !tbaa !6
  %call299 = call i64 @conf_skip_ws(i64 %call74, i64 %apos298, i64 %call77), !dbg !230
  store i64 %call299, ptr %apos, align 8, !dbg !230, !tbaa !6
  %apos300 = load i64, ptr %apos, align 8, !dbg !230, !tbaa !6
  %lt301 = icmp slt i64 %apos300, %call77, !dbg !230
  %lt.i64302 = zext i1 %lt301 to i64, !dbg !230
  %and.l303 = trunc i64 %lt.i64302 to i1, !dbg !230
  br i1 %and.l303, label %and.rhs304, label %and.merge305, !dbg !230

else294:                                          ; preds = %and.merge285
  br label %merge295, !dbg !231

merge295:                                         ; preds = %else294, %merge315
  %ifval418 = phi i64 [ %ifval417, %merge315 ], [ 0, %else294 ], !dbg !231
  br label %merge275, !dbg !231

and.rhs304:                                       ; preds = %then293
  %apos306 = load i64, ptr %apos, align 8, !dbg !230, !tbaa !6
  %call307 = call i64 @byte_at(i64 %call74, i64 %apos306), !dbg !230
  %eq308 = icmp eq i64 %call307, 91, !dbg !230
  %eq.i64309 = zext i1 %eq308 to i64, !dbg !230
  %and.r310 = trunc i64 %eq.i64309 to i1, !dbg !230
  br label %and.merge305, !dbg !230

and.merge305:                                     ; preds = %and.rhs304, %then293
  %and311 = phi i64 [ 0, %then293 ], [ %eq.i64309, %and.rhs304 ], !dbg !230
  %cond312 = trunc i64 %and311 to i1, !dbg !230
  br i1 %cond312, label %then313, label %else314, !dbg !230

then313:                                          ; preds = %and.merge305
  %apos316 = load i64, ptr %apos, align 8, !dbg !232, !tbaa !6
  %add317 = add i64 %apos316, 1, !dbg !232
  store i64 %add317, ptr %apos, align 8, !dbg !232, !tbaa !6
  %first_req = alloca i64, align 8, !dbg !233
  store i64 1, ptr %first_req, align 8, !dbg !233, !tbaa !6
    #dbg_declare(ptr %first_req, !145, !DIExpression(), !234)
  br label %while.cond318, !dbg !235

else314:                                          ; preds = %and.merge305
  br label %merge315, !dbg !231

merge315:                                         ; preds = %else314, %merge413
  %ifval417 = phi i64 [ %ifval416, %merge413 ], [ 0, %else314 ], !dbg !231
  br label %merge295, !dbg !231

while.cond318:                                    ; preds = %merge369, %then355, %then313
  %apos321 = load i64, ptr %apos, align 8, !dbg !235, !tbaa !6
  %lt322 = icmp slt i64 %apos321, %call77, !dbg !235
  %lt.i64323 = zext i1 %lt322 to i64, !dbg !235
  %cond324 = trunc i64 %lt.i64323 to i1, !dbg !235
  br i1 %cond324, label %while.body319, label %while.end320, !dbg !235

while.body319:                                    ; preds = %while.cond318
  %apos325 = load i64, ptr %apos, align 8, !dbg !235, !tbaa !6
  %call326 = call i64 @byte_at(i64 %call74, i64 %apos325), !dbg !235
  %eq327 = icmp eq i64 %call326, 93, !dbg !235
  %eq.i64328 = zext i1 %eq327 to i64, !dbg !235
  %cond329 = trunc i64 %eq.i64328 to i1, !dbg !235
  br i1 %cond329, label %then330, label %else331, !dbg !235

while.end320:                                     ; preds = %then345, %then330, %while.cond318
  %apos407 = load i64, ptr %apos, align 8, !dbg !236, !tbaa !6
  %lt408 = icmp slt i64 %apos407, %call77, !dbg !236
  %lt.i64409 = zext i1 %lt408 to i64, !dbg !236
  %cond410 = trunc i64 %lt.i64409 to i1, !dbg !236
  br i1 %cond410, label %then411, label %else412, !dbg !236

then330:                                          ; preds = %while.body319
  br label %while.end320, !dbg !237

else331:                                          ; preds = %while.body319
  br label %merge332, !dbg !237

merge332:                                         ; preds = %else331, %post.break333
  %ifval334 = phi i64 [ 0, %post.break333 ], [ 0, %else331 ], !dbg !237
  %apos335 = load i64, ptr %apos, align 8, !dbg !238, !tbaa !6
  %call336 = call i64 @conf_skip_ws(i64 %call74, i64 %apos335, i64 %call77), !dbg !238
  store i64 %call336, ptr %apos, align 8, !dbg !238, !tbaa !6
  %apos337 = load i64, ptr %apos, align 8, !dbg !238, !tbaa !6
  %ge338 = icmp sge i64 %apos337, %call77, !dbg !238
  %ge.i64339 = zext i1 %ge338 to i64, !dbg !238
  %or.l = trunc i64 %ge.i64339 to i1, !dbg !238
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !238

post.break333:                                    ; No predecessors!
  br label %merge332, !dbg !237

or.rhs:                                           ; preds = %merge332
  %apos340 = load i64, ptr %apos, align 8, !dbg !238, !tbaa !6
  %call341 = call i64 @byte_at(i64 %call74, i64 %apos340), !dbg !238
  %eq342 = icmp eq i64 %call341, 93, !dbg !238
  %eq.i64343 = zext i1 %eq342 to i64, !dbg !238
  br label %or.merge, !dbg !238

or.merge:                                         ; preds = %or.rhs, %merge332
  %or = phi i64 [ 1, %merge332 ], [ %eq.i64343, %or.rhs ], !dbg !238
  %cond344 = trunc i64 %or to i1, !dbg !238
  br i1 %cond344, label %then345, label %else346, !dbg !238

then345:                                          ; preds = %or.merge
  br label %while.end320, !dbg !239

else346:                                          ; preds = %or.merge
  br label %merge347, !dbg !239

merge347:                                         ; preds = %else346, %post.break348
  %ifval349 = phi i64 [ 0, %post.break348 ], [ 0, %else346 ], !dbg !239
  %apos350 = load i64, ptr %apos, align 8, !dbg !239, !tbaa !6
  %call351 = call i64 @byte_at(i64 %call74, i64 %apos350), !dbg !239
  %eq352 = icmp eq i64 %call351, 44, !dbg !239
  %eq.i64353 = zext i1 %eq352 to i64, !dbg !239
  %cond354 = trunc i64 %eq.i64353 to i1, !dbg !239
  br i1 %cond354, label %then355, label %else356, !dbg !239

post.break348:                                    ; No predecessors!
  br label %merge347, !dbg !239

then355:                                          ; preds = %merge347
  %apos358 = load i64, ptr %apos, align 8, !dbg !240, !tbaa !6
  %add359 = add i64 %apos358, 1, !dbg !240
  store i64 %add359, ptr %apos, align 8, !dbg !240, !tbaa !6
  br label %while.cond318, !dbg !241

else356:                                          ; preds = %merge347
  br label %merge357, !dbg !241

merge357:                                         ; preds = %else356, %post.cont360
  %ifval361 = phi i64 [ 0, %post.cont360 ], [ 0, %else356 ], !dbg !241
  %apos362 = load i64, ptr %apos, align 8, !dbg !241, !tbaa !6
  %call363 = call i64 @byte_at(i64 %call74, i64 %apos362), !dbg !241
  %eq364 = icmp eq i64 %call363, 34, !dbg !241
  %eq.i64365 = zext i1 %eq364 to i64, !dbg !241
  %cond366 = trunc i64 %eq.i64365 to i1, !dbg !241
  br i1 %cond366, label %then367, label %else368, !dbg !241

post.cont360:                                     ; No predecessors!
  br label %merge357, !dbg !241

then367:                                          ; preds = %merge357
  %apos370 = load i64, ptr %apos, align 8, !dbg !242, !tbaa !6
  %add371 = add i64 %apos370, 1, !dbg !242
  %rs = alloca i64, align 8, !dbg !242
  store i64 %add371, ptr %rs, align 8, !dbg !242
    #dbg_declare(ptr %rs, !146, !DIExpression(), !243)
  %re = alloca i64, align 8, !dbg !244
  store i64 %add371, ptr %re, align 8, !dbg !244, !tbaa !6
    #dbg_declare(ptr %re, !147, !DIExpression(), !245)
  br label %while.cond372, !dbg !246

else368:                                          ; preds = %merge357
  %apos404 = load i64, ptr %apos, align 8, !dbg !236, !tbaa !6
  %add405 = add i64 %apos404, 1, !dbg !236
  store i64 %add405, ptr %apos, align 8, !dbg !236, !tbaa !6
  br label %merge369, !dbg !236

merge369:                                         ; preds = %else368, %merge397
  %ifval406 = phi i64 [ %add403, %merge397 ], [ %add405, %else368 ], !dbg !236
  br label %while.cond318, !dbg !236

while.cond372:                                    ; preds = %merge386, %then367
  %re375 = load i64, ptr %re, align 8, !dbg !246, !tbaa !6
  %lt376 = icmp slt i64 %re375, %call77, !dbg !246
  %lt.i64377 = zext i1 %lt376 to i64, !dbg !246
  %cond378 = trunc i64 %lt.i64377 to i1, !dbg !246
  br i1 %cond378, label %while.body373, label %while.end374, !dbg !246

while.body373:                                    ; preds = %while.cond372
  %re379 = load i64, ptr %re, align 8, !dbg !246, !tbaa !6
  %call380 = call i64 @byte_at(i64 %call74, i64 %re379), !dbg !246
  %eq381 = icmp eq i64 %call380, 34, !dbg !246
  %eq.i64382 = zext i1 %eq381 to i64, !dbg !246
  %cond383 = trunc i64 %eq.i64382 to i1, !dbg !246
  br i1 %cond383, label %then384, label %else385, !dbg !246

while.end374:                                     ; preds = %then384, %while.cond372
  %re391 = load i64, ptr %re, align 8, !dbg !247, !tbaa !6
  %call392 = call i64 @conf_substr(i64 %call74, i64 %add371, i64 %re391), !dbg !247
  %rname = alloca i64, align 8, !dbg !247
  store i64 %call392, ptr %rname, align 8, !dbg !247
    #dbg_declare(ptr %rname, !148, !DIExpression(), !248)
  %first_req393 = load i64, ptr %first_req, align 8, !dbg !247, !tbaa !6
  %cond394 = trunc i64 %first_req393 to i1, !dbg !247
  br i1 %cond394, label %then395, label %else396, !dbg !247

then384:                                          ; preds = %while.body373
  br label %while.end374, !dbg !249

else385:                                          ; preds = %while.body373
  br label %merge386, !dbg !249

merge386:                                         ; preds = %else385, %post.break387
  %ifval388 = phi i64 [ 0, %post.break387 ], [ 0, %else385 ], !dbg !249
  %re389 = load i64, ptr %re, align 8, !dbg !250, !tbaa !6
  %add390 = add i64 %re389, 1, !dbg !250
  store i64 %add390, ptr %re, align 8, !dbg !250, !tbaa !6
  br label %while.cond372, !dbg !250

post.break387:                                    ; No predecessors!
  br label %merge386, !dbg !249

then395:                                          ; preds = %while.end374
  store i64 %call392, ptr %requires_text, align 8, !dbg !251, !tbaa !6
  store i64 0, ptr %first_req, align 8, !dbg !252, !tbaa !6
  br label %merge397, !dbg !252

else396:                                          ; preds = %while.end374
  %requires_text398 = load i64, ptr %requires_text, align 8, !dbg !253, !tbaa !6
  %call399 = call i64 @scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call392), !dbg !253
  %call400 = call i64 @scat(i64 %requires_text398, i64 %call399), !dbg !253
  store i64 %call400, ptr %requires_text, align 8, !dbg !253, !tbaa !6
  br label %merge397, !dbg !253

merge397:                                         ; preds = %else396, %then395
  %ifval401 = phi i64 [ 0, %then395 ], [ %call400, %else396 ], !dbg !253
  %re402 = load i64, ptr %re, align 8, !dbg !254, !tbaa !6
  %add403 = add i64 %re402, 1, !dbg !254
  store i64 %add403, ptr %apos, align 8, !dbg !254, !tbaa !6
  br label %merge369, !dbg !254

then411:                                          ; preds = %while.end320
  %apos414 = load i64, ptr %apos, align 8, !dbg !231, !tbaa !6
  %add415 = add i64 %apos414, 1, !dbg !231
  store i64 %add415, ptr %apos, align 8, !dbg !231, !tbaa !6
  br label %merge413, !dbg !231

else412:                                          ; preds = %while.end320
  br label %merge413, !dbg !231

merge413:                                         ; preds = %else412, %then411
  %ifval416 = phi i64 [ %add415, %then411 ], [ 0, %else412 ], !dbg !231
  br label %merge315, !dbg !231

then427:                                          ; preds = %while.end120
  %call430 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !202
  %aend431 = load i64, ptr %aend, align 8, !dbg !255, !tbaa !6
  %add432 = add i64 %aend431, 1, !dbg !255
  store i64 %add432, ptr %pos, align 8, !dbg !255, !tbaa !6
  br label %while.cond, !dbg !256

else428:                                          ; preds = %while.end120
  br label %merge429, !dbg !256

merge429:                                         ; preds = %else428, %post.cont433
  %ifval434 = phi i64 [ 0, %post.cont433 ], [ 0, %else428 ], !dbg !256
  %feat_count435 = load i64, ptr @feat_count, align 8, !dbg !256, !tbaa !6
  %lt436 = icmp slt i64 %feat_count435, 64, !dbg !256
  %lt.i64437 = zext i1 %lt436 to i64, !dbg !256
  %cond438 = trunc i64 %lt.i64437 to i1, !dbg !256
  br i1 %cond438, label %then439, label %else440, !dbg !256

post.cont433:                                     ; No predecessors!
  br label %merge429, !dbg !256

then439:                                          ; preds = %merge429
  %feat_count442 = load i64, ptr @feat_count, align 8, !dbg !257, !tbaa !6
  %idx = alloca i64, align 8, !dbg !257
  store i64 %feat_count442, ptr %idx, align 8, !dbg !257
    #dbg_declare(ptr %idx, !149, !DIExpression(), !258)
  %feat_name_ptrs = load i64, ptr @feat_name_ptrs, align 8, !dbg !257, !tbaa !6
  %name443 = load i64, ptr %name, align 8, !dbg !257, !tbaa !6
  %call444 = call i64 @conf_buf_set_str(i64 %feat_name_ptrs, i64 %feat_count442, i64 %name443), !dbg !257
  %feat_desc_ptrs = load i64, ptr @feat_desc_ptrs, align 8, !dbg !257, !tbaa !6
  %description445 = load i64, ptr %description, align 8, !dbg !257, !tbaa !6
  %call446 = call i64 @conf_buf_set_str(i64 %feat_desc_ptrs, i64 %feat_count442, i64 %description445), !dbg !257
  %feat_req_ptrs = load i64, ptr @feat_req_ptrs, align 8, !dbg !257, !tbaa !6
  %requires_text447 = load i64, ptr %requires_text, align 8, !dbg !257, !tbaa !6
  %call448 = call i64 @conf_buf_set_str(i64 %feat_req_ptrs, i64 %feat_count442, i64 %requires_text447), !dbg !257
  %feat_file_ptrs = load i64, ptr @feat_file_ptrs, align 8, !dbg !257, !tbaa !6
  %file_path449 = load i64, ptr %file_path, align 8, !dbg !257, !tbaa !6
  %call450 = call i64 @conf_buf_set_str(i64 %feat_file_ptrs, i64 %feat_count442, i64 %file_path449), !dbg !257
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !257, !tbaa !6
  %default_val451 = load i64, ptr %default_val, align 8, !dbg !257, !tbaa !6
  %call452 = call i64 @conf_buf_set(i64 %feat_enabled, i64 %feat_count442, i64 %default_val451), !dbg !257
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !257, !tbaa !6
  %default_val453 = load i64, ptr %default_val, align 8, !dbg !257, !tbaa !6
  %call454 = call i64 @conf_buf_set(i64 %feat_defaults, i64 %feat_count442, i64 %default_val453), !dbg !257
  %feat_count455 = load i64, ptr @feat_count, align 8, !dbg !155, !tbaa !6
  %add456 = add i64 %feat_count455, 1, !dbg !155
  store i64 %add456, ptr @feat_count, align 8, !dbg !155, !tbaa !6
  br label %merge441, !dbg !155

else440:                                          ; preds = %merge429
  br label %merge441, !dbg !155

merge441:                                         ; preds = %else440, %then439
  %ifval457 = phi i64 [ %add456, %then439 ], [ 0, %else440 ], !dbg !155
  br label %while.cond, !dbg !155
}

define i64 @conf_find_by_name(i64 %0) !dbg !259 {
entry:
  %name = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %name, align 8, !dbg !155
  %i = alloca i64, align 8, !dbg !262
  store i64 0, ptr %i, align 8, !dbg !262, !tbaa !6
    #dbg_declare(ptr %i, !261, !DIExpression(), !263)
  br label %while.cond, !dbg !264

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !264, !tbaa !6
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !264, !tbaa !6
  %lt = icmp slt i64 %i1, %feat_count, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond, label %while.body, label %while.end, !dbg !264

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !264, !tbaa !6
  %call = call i64 @conf_get_name(i64 %i2), !dbg !264
  %name3 = load i64, ptr %name, align 8, !dbg !264, !tbaa !6
  %streq = call i64 @str_eq(i64 %call, i64 %name3), !dbg !264
  %cond4 = trunc i64 %streq to i1, !dbg !264
  br i1 %cond4, label %then, label %else, !dbg !264

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !265

then:                                             ; preds = %while.body
  %i5 = load i64, ptr %i, align 8, !dbg !266, !tbaa !6
  ret i64 %i5, !dbg !266

else:                                             ; preds = %while.body
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !267, !tbaa !6
  %add = add i64 %i6, 1, !dbg !267
  store i64 %add, ptr %i, align 8, !dbg !267, !tbaa !6
  br label %while.cond, !dbg !267
}

declare i64 @str_eq(i64, i64)

define internal i64 @conf_load_config(i64 %0) !dbg !268 {
entry:
  %path = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %path, align 8, !dbg !265
  %path1 = load i64, ptr %path, align 8, !dbg !283, !tbaa !6
  %call = call i64 @conf_read_file(i64 %path1), !dbg !283
  %content = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %content, align 8, !dbg !283
    #dbg_declare(ptr %content, !270, !DIExpression(), !284)
  %call2 = call i64 @strlen(i64 %call), !dbg !283
  %eq = icmp eq i64 %call2, 0, !dbg !283
  %eq.i64 = zext i1 %eq to i64, !dbg !283
  %cond = trunc i64 %eq.i64 to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i64 0, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %call3 = call i64 @strlen(i64 %call), !dbg !286
  %slen = alloca i64, align 8, !dbg !286
  store i64 %call3, ptr %slen, align 8, !dbg !286
    #dbg_declare(ptr %slen, !271, !DIExpression(), !287)
  %pos = alloca i64, align 8, !dbg !288
  store i64 0, ptr %pos, align 8, !dbg !288, !tbaa !6
    #dbg_declare(ptr %pos, !272, !DIExpression(), !289)
  %in_features = alloca i64, align 8, !dbg !290
  store i64 0, ptr %in_features, align 8, !dbg !290, !tbaa !6
    #dbg_declare(ptr %in_features, !273, !DIExpression(), !291)
  br label %while.cond, !dbg !292

while.cond:                                       ; preds = %merge128, %then88, %then62, %then53, %merge47, %then32, %merge
  %pos4 = load i64, ptr %pos, align 8, !dbg !292, !tbaa !6
  %lt = icmp slt i64 %pos4, %call3, !dbg !292
  %lt.i64 = zext i1 %lt to i64, !dbg !292
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !292
  br i1 %cond5, label %while.body, label %while.end, !dbg !292

while.body:                                       ; preds = %while.cond
  %eol = alloca i64, align 8, !dbg !293
  %pos6 = load i64, ptr %pos, align 8, !dbg !293, !tbaa !6
  store i64 %pos6, ptr %eol, align 8, !dbg !293, !tbaa !6
    #dbg_declare(ptr %eol, !274, !DIExpression(), !294)
  br label %while.cond7, !dbg !295

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !296

while.cond7:                                      ; preds = %merge21, %while.body
  %eol10 = load i64, ptr %eol, align 8, !dbg !295, !tbaa !6
  %lt11 = icmp slt i64 %eol10, %call3, !dbg !295
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !295
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !295
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !295

while.body8:                                      ; preds = %while.cond7
  %eol14 = load i64, ptr %eol, align 8, !dbg !295, !tbaa !6
  %call15 = call i64 @byte_at(i64 %call, i64 %eol14), !dbg !295
  %eq16 = icmp eq i64 %call15, 10, !dbg !295
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !295
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !295
  br i1 %cond18, label %then19, label %else20, !dbg !295

while.end9:                                       ; preds = %then19, %while.cond7
  %pos23 = load i64, ptr %pos, align 8, !dbg !297, !tbaa !6
  %eol24 = load i64, ptr %eol, align 8, !dbg !297, !tbaa !6
  %call25 = call i64 @conf_substr(i64 %call, i64 %pos23, i64 %eol24), !dbg !297
  %line = alloca i64, align 8, !dbg !297
  store i64 %call25, ptr %line, align 8, !dbg !297
    #dbg_declare(ptr %line, !275, !DIExpression(), !298)
  %eol26 = load i64, ptr %eol, align 8, !dbg !299, !tbaa !6
  %add27 = add i64 %eol26, 1, !dbg !299
  store i64 %add27, ptr %pos, align 8, !dbg !299, !tbaa !6
  %call28 = call i64 @strlen(i64 %call25), !dbg !300
  %llen = alloca i64, align 8, !dbg !300
  store i64 %call28, ptr %llen, align 8, !dbg !300
    #dbg_declare(ptr %llen, !276, !DIExpression(), !301)
  %eq29 = icmp eq i64 %call28, 0, !dbg !300
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !300
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !300
  br i1 %cond31, label %then32, label %else33, !dbg !300

then19:                                           ; preds = %while.body8
  br label %while.end9, !dbg !302

else20:                                           ; preds = %while.body8
  br label %merge21, !dbg !302

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !302
  %eol22 = load i64, ptr %eol, align 8, !dbg !303, !tbaa !6
  %add = add i64 %eol22, 1, !dbg !303
  store i64 %add, ptr %eol, align 8, !dbg !303, !tbaa !6
  br label %while.cond7, !dbg !303

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !302

then32:                                           ; preds = %while.end9
  br label %while.cond, !dbg !304

else33:                                           ; preds = %while.end9
  br label %merge34, !dbg !304

merge34:                                          ; preds = %else33, %post.cont
  %ifval35 = phi i64 [ 0, %post.cont ], [ 0, %else33 ], !dbg !304
  %call36 = call i64 @byte_at(i64 %call25, i64 0), !dbg !304
  %eq37 = icmp eq i64 %call36, 91, !dbg !304
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !304
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !304
  br i1 %cond39, label %then40, label %else41, !dbg !304

post.cont:                                        ; No predecessors!
  br label %merge34, !dbg !304

then40:                                           ; preds = %merge34
  %call43 = call i64 @conf_match(i64 %call25, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call28), !dbg !304
  %cond44 = trunc i64 %call43 to i1, !dbg !304
  br i1 %cond44, label %then45, label %else46, !dbg !304

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !305

merge42:                                          ; preds = %else41, %post.cont49
  %ifval50 = phi i64 [ 0, %post.cont49 ], [ 0, %else41 ], !dbg !305
  %in_features51 = load i64, ptr %in_features, align 8, !dbg !305, !tbaa !6
  %not.cmp = icmp eq i64 %in_features51, 0, !dbg !305
  %not = zext i1 %not.cmp to i64, !dbg !305
  %cond52 = trunc i64 %not to i1, !dbg !305
  br i1 %cond52, label %then53, label %else54, !dbg !305

then45:                                           ; preds = %then40
  store i64 1, ptr %in_features, align 8, !dbg !306, !tbaa !6
  br label %merge47, !dbg !306

else46:                                           ; preds = %then40
  store i64 0, ptr %in_features, align 8, !dbg !307, !tbaa !6
  br label %merge47, !dbg !307

merge47:                                          ; preds = %else46, %then45
  %ifval48 = phi i64 [ 1, %then45 ], [ 0, %else46 ], !dbg !307
  br label %while.cond, !dbg !305

post.cont49:                                      ; No predecessors!
  br label %merge42, !dbg !305

then53:                                           ; preds = %merge42
  br label %while.cond, !dbg !308

else54:                                           ; preds = %merge42
  br label %merge55, !dbg !308

merge55:                                          ; preds = %else54, %post.cont56
  %ifval57 = phi i64 [ 0, %post.cont56 ], [ 0, %else54 ], !dbg !308
  %call58 = call i64 @byte_at(i64 %call25, i64 0), !dbg !308
  %eq59 = icmp eq i64 %call58, 35, !dbg !308
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !308
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !308
  br i1 %cond61, label %then62, label %else63, !dbg !308

post.cont56:                                      ; No predecessors!
  br label %merge55, !dbg !308

then62:                                           ; preds = %merge55
  br label %while.cond, !dbg !309

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !309

merge64:                                          ; preds = %else63, %post.cont65
  %ifval66 = phi i64 [ 0, %post.cont65 ], [ 0, %else63 ], !dbg !309
  %eq_pos = alloca i64, align 8, !dbg !310
  store i64 0, ptr %eq_pos, align 8, !dbg !310, !tbaa !6
    #dbg_declare(ptr %eq_pos, !277, !DIExpression(), !311)
  br label %while.cond67, !dbg !312

post.cont65:                                      ; No predecessors!
  br label %merge64, !dbg !309

while.cond67:                                     ; preds = %merge81, %merge64
  %eq_pos70 = load i64, ptr %eq_pos, align 8, !dbg !312, !tbaa !6
  %lt71 = icmp slt i64 %eq_pos70, %call28, !dbg !312
  %lt.i6472 = zext i1 %lt71 to i64, !dbg !312
  %cond73 = trunc i64 %lt.i6472 to i1, !dbg !312
  br i1 %cond73, label %while.body68, label %while.end69, !dbg !312

while.body68:                                     ; preds = %while.cond67
  %eq_pos74 = load i64, ptr %eq_pos, align 8, !dbg !312, !tbaa !6
  %call75 = call i64 @byte_at(i64 %call25, i64 %eq_pos74), !dbg !312
  %eq76 = icmp eq i64 %call75, 61, !dbg !312
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !312
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !312
  br i1 %cond78, label %then79, label %else80, !dbg !312

while.end69:                                      ; preds = %then79, %while.cond67
  %eq_pos86 = load i64, ptr %eq_pos, align 8, !dbg !313, !tbaa !6
  %ge = icmp sge i64 %eq_pos86, %call28, !dbg !313
  %ge.i64 = zext i1 %ge to i64, !dbg !313
  %cond87 = trunc i64 %ge.i64 to i1, !dbg !313
  br i1 %cond87, label %then88, label %else89, !dbg !313

then79:                                           ; preds = %while.body68
  br label %while.end69, !dbg !314

else80:                                           ; preds = %while.body68
  br label %merge81, !dbg !314

merge81:                                          ; preds = %else80, %post.break82
  %ifval83 = phi i64 [ 0, %post.break82 ], [ 0, %else80 ], !dbg !314
  %eq_pos84 = load i64, ptr %eq_pos, align 8, !dbg !313, !tbaa !6
  %add85 = add i64 %eq_pos84, 1, !dbg !313
  store i64 %add85, ptr %eq_pos, align 8, !dbg !313, !tbaa !6
  br label %while.cond67, !dbg !313

post.break82:                                     ; No predecessors!
  br label %merge81, !dbg !314

then88:                                           ; preds = %while.end69
  br label %while.cond, !dbg !315

else89:                                           ; preds = %while.end69
  br label %merge90, !dbg !315

merge90:                                          ; preds = %else89, %post.cont91
  %ifval92 = phi i64 [ 0, %post.cont91 ], [ 0, %else89 ], !dbg !315
  %ke = alloca i64, align 8, !dbg !316
  %eq_pos93 = load i64, ptr %eq_pos, align 8, !dbg !316, !tbaa !6
  %sub = sub i64 %eq_pos93, 1, !dbg !316
  store i64 %sub, ptr %ke, align 8, !dbg !316, !tbaa !6
    #dbg_declare(ptr %ke, !278, !DIExpression(), !317)
  br label %while.cond94, !dbg !318

post.cont91:                                      ; No predecessors!
  br label %merge90, !dbg !315

while.cond94:                                     ; preds = %merge108, %merge90
  %ke97 = load i64, ptr %ke, align 8, !dbg !318, !tbaa !6
  %gt = icmp sgt i64 %ke97, 0, !dbg !318
  %gt.i64 = zext i1 %gt to i64, !dbg !318
  %cond98 = trunc i64 %gt.i64 to i1, !dbg !318
  br i1 %cond98, label %while.body95, label %while.end96, !dbg !318

while.body95:                                     ; preds = %while.cond94
  %ke99 = load i64, ptr %ke, align 8, !dbg !318, !tbaa !6
  %call100 = call i64 @byte_at(i64 %call25, i64 %ke99), !dbg !318
  %ne = icmp ne i64 %call100, 32, !dbg !318
  %ne.i64 = zext i1 %ne to i64, !dbg !318
  %and.l = trunc i64 %ne.i64 to i1, !dbg !318
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !318

while.end96:                                      ; preds = %then106, %while.cond94
  %ke113 = load i64, ptr %ke, align 8, !dbg !319, !tbaa !6
  %add114 = add i64 %ke113, 1, !dbg !319
  %call115 = call i64 @conf_substr(i64 %call25, i64 0, i64 %add114), !dbg !319
  %key = alloca i64, align 8, !dbg !319
  store i64 %call115, ptr %key, align 8, !dbg !319
    #dbg_declare(ptr %key, !279, !DIExpression(), !320)
  %vs = alloca i64, align 8, !dbg !321
  %eq_pos116 = load i64, ptr %eq_pos, align 8, !dbg !321, !tbaa !6
  %add117 = add i64 %eq_pos116, 1, !dbg !321
  store i64 %add117, ptr %vs, align 8, !dbg !321, !tbaa !6
    #dbg_declare(ptr %vs, !280, !DIExpression(), !322)
  %vs118 = load i64, ptr %vs, align 8, !dbg !323, !tbaa !6
  %call119 = call i64 @conf_skip_ws(i64 %call25, i64 %vs118, i64 %call28), !dbg !323
  store i64 %call119, ptr %vs, align 8, !dbg !323, !tbaa !6
  %vs120 = load i64, ptr %vs, align 8, !dbg !324, !tbaa !6
  %call121 = call i64 @conf_substr(i64 %call25, i64 %vs120, i64 %call28), !dbg !324
  %val = alloca i64, align 8, !dbg !324
  store i64 %call121, ptr %val, align 8, !dbg !324
    #dbg_declare(ptr %val, !281, !DIExpression(), !325)
  %call122 = call i64 @conf_find_by_name(i64 %call115), !dbg !296
  %idx = alloca i64, align 8, !dbg !296
  store i64 %call122, ptr %idx, align 8, !dbg !296
    #dbg_declare(ptr %idx, !282, !DIExpression(), !326)
  %ge123 = icmp sge i64 %call122, 0, !dbg !296
  %ge.i64124 = zext i1 %ge123 to i64, !dbg !296
  %cond125 = trunc i64 %ge.i64124 to i1, !dbg !296
  br i1 %cond125, label %then126, label %else127, !dbg !296

and.rhs:                                          ; preds = %while.body95
  %ke101 = load i64, ptr %ke, align 8, !dbg !318, !tbaa !6
  %call102 = call i64 @byte_at(i64 %call25, i64 %ke101), !dbg !318
  %ne103 = icmp ne i64 %call102, 9, !dbg !318
  %ne.i64104 = zext i1 %ne103 to i64, !dbg !318
  %and.r = trunc i64 %ne.i64104 to i1, !dbg !318
  br label %and.merge, !dbg !318

and.merge:                                        ; preds = %and.rhs, %while.body95
  %and = phi i64 [ 0, %while.body95 ], [ %ne.i64104, %and.rhs ], !dbg !318
  %cond105 = trunc i64 %and to i1, !dbg !318
  br i1 %cond105, label %then106, label %else107, !dbg !318

then106:                                          ; preds = %and.merge
  br label %while.end96, !dbg !327

else107:                                          ; preds = %and.merge
  br label %merge108, !dbg !327

merge108:                                         ; preds = %else107, %post.break109
  %ifval110 = phi i64 [ 0, %post.break109 ], [ 0, %else107 ], !dbg !327
  %ke111 = load i64, ptr %ke, align 8, !dbg !328, !tbaa !6
  %sub112 = sub i64 %ke111, 1, !dbg !328
  store i64 %sub112, ptr %ke, align 8, !dbg !328, !tbaa !6
  br label %while.cond94, !dbg !328

post.break109:                                    ; No predecessors!
  br label %merge108, !dbg !327

then126:                                          ; preds = %while.end96
  %streq = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !296
  %cond129 = trunc i64 %streq to i1, !dbg !296
  br i1 %cond129, label %then130, label %else131, !dbg !296

else127:                                          ; preds = %while.end96
  br label %merge128, !dbg !296

merge128:                                         ; preds = %else127, %merge132
  %ifval137 = phi i64 [ %ifval136, %merge132 ], [ 0, %else127 ], !dbg !296
  br label %while.cond, !dbg !296

then130:                                          ; preds = %then126
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !296, !tbaa !6
  %call133 = call i64 @conf_buf_set(i64 %feat_enabled, i64 %call122, i64 1), !dbg !296
  br label %merge132, !dbg !296

else131:                                          ; preds = %then126
  %feat_enabled134 = load i64, ptr @feat_enabled, align 8, !dbg !296, !tbaa !6
  %call135 = call i64 @conf_buf_set(i64 %feat_enabled134, i64 %call122, i64 0), !dbg !296
  br label %merge132, !dbg !296

merge132:                                         ; preds = %else131, %then130
  %ifval136 = phi i64 [ %call133, %then130 ], [ %call135, %else131 ], !dbg !296
  br label %merge128, !dbg !296
}

define internal i64 @conf_fwrite_str(i64 %0, i64 %1) !dbg !329 {
entry:
  %fp = alloca i64, align 8, !dbg !296
  store i64 %0, ptr %fp, align 8, !dbg !296
  %s = alloca i64, align 8, !dbg !296
  store i64 %1, ptr %s, align 8, !dbg !296
  %s1 = load i64, ptr %s, align 8, !dbg !332, !tbaa !6
  %call = call i64 @strlen(i64 %s1), !dbg !332
  %len = alloca i64, align 8, !dbg !332
  store i64 %call, ptr %len, align 8, !dbg !332
    #dbg_declare(ptr %len, !331, !DIExpression(), !333)
  %eq = icmp eq i64 %call, 0, !dbg !332
  %eq.i64 = zext i1 %eq to i64, !dbg !332
  %cond = trunc i64 %eq.i64 to i1, !dbg !332
  br i1 %cond, label %then, label %else, !dbg !332

then:                                             ; preds = %entry
  ret i64 0, !dbg !334

else:                                             ; preds = %entry
  br label %merge, !dbg !334

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !334, !tbaa !6
  %fp3 = load i64, ptr %fp, align 8, !dbg !334, !tbaa !6
  %call4 = call i64 @conf_fwrite(i64 %s2, i64 %call, i64 %fp3), !dbg !334
  ret i64 %call4, !dbg !334
}

define i64 @conf_save_config(i64 %0) !dbg !335 {
entry:
  %path = alloca i64, align 8, !dbg !334
  store i64 %0, ptr %path, align 8, !dbg !334
  %path1 = load i64, ptr %path, align 8, !dbg !340, !tbaa !6
  %call = call i64 @conf_fopen_write(i64 %path1), !dbg !340
  %fp = alloca i64, align 8, !dbg !340
  store i64 %call, ptr %fp, align 8, !dbg !340
    #dbg_declare(ptr %fp, !337, !DIExpression(), !341)
  %eq = icmp eq i64 %call, 0, !dbg !340
  %eq.i64 = zext i1 %eq to i64, !dbg !340
  %cond = trunc i64 %eq.i64 to i1, !dbg !340
  br i1 %cond, label %then, label %else, !dbg !340

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !340
  ret i64 0, !dbg !342

else:                                             ; preds = %entry
  br label %merge, !dbg !342

merge:                                            ; preds = %else
  %call3 = call i64 @fmt_newline_str(), !dbg !343
  %nl = alloca i64, align 8, !dbg !343
  store i64 %call3, ptr %nl, align 8, !dbg !343
    #dbg_declare(ptr %nl, !338, !DIExpression(), !344)
  %call4 = call i64 @conf_fwrite_str(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !343
  %call5 = call i64 @conf_fwrite_str(i64 %call, i64 %call3), !dbg !343
  %i = alloca i64, align 8, !dbg !345
  store i64 0, ptr %i, align 8, !dbg !345, !tbaa !6
    #dbg_declare(ptr %i, !339, !DIExpression(), !346)
  br label %while.cond, !dbg !347

while.cond:                                       ; preds = %merge16, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !347, !tbaa !6
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !347, !tbaa !6
  %lt = icmp slt i64 %i6, %feat_count, !dbg !347
  %lt.i64 = zext i1 %lt to i64, !dbg !347
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !347
  br i1 %cond7, label %while.body, label %while.end, !dbg !347

while.body:                                       ; preds = %while.cond
  %i8 = load i64, ptr %i, align 8, !dbg !347, !tbaa !6
  %call9 = call i64 @conf_get_name(i64 %i8), !dbg !347
  %call10 = call i64 @conf_fwrite_str(i64 %call, i64 %call9), !dbg !347
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !347, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !347, !tbaa !6
  %call12 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i11), !dbg !347
  %ne = icmp ne i64 %call12, 0, !dbg !347
  %ne.i64 = zext i1 %ne to i64, !dbg !347
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !347
  br i1 %cond13, label %then14, label %else15, !dbg !347

while.end:                                        ; preds = %while.cond
  %call21 = call i64 @conf_fclose(i64 %call), !dbg !348
  ret i64 1, !dbg !349

then14:                                           ; preds = %while.body
  %call17 = call i64 @conf_fwrite_str(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !347
  br label %merge16, !dbg !347

else15:                                           ; preds = %while.body
  %call18 = call i64 @conf_fwrite_str(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !347
  br label %merge16, !dbg !347

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call17, %then14 ], [ %call18, %else15 ], !dbg !347
  %call19 = call i64 @conf_fwrite_str(i64 %call, i64 %call3), !dbg !347
  %i20 = load i64, ptr %i, align 8, !dbg !348, !tbaa !6
  %add = add i64 %i20, 1, !dbg !348
  store i64 %add, ptr %i, align 8, !dbg !348, !tbaa !6
  br label %while.cond, !dbg !348
}

define i64 @conf_resolve_deps(i64 %0) !dbg !350 {
entry:
  %idx = alloca i64, align 8, !dbg !349
  store i64 %0, ptr %idx, align 8, !dbg !349
  %idx1 = load i64, ptr %idx, align 8, !dbg !358, !tbaa !6
  %call = call i64 @conf_get_reqs(i64 %idx1), !dbg !358
  %reqs = alloca i64, align 8, !dbg !358
  store i64 %call, ptr %reqs, align 8, !dbg !358
    #dbg_declare(ptr %reqs, !352, !DIExpression(), !359)
  %call2 = call i64 @strlen(i64 %call), !dbg !360
  %rlen = alloca i64, align 8, !dbg !360
  store i64 %call2, ptr %rlen, align 8, !dbg !360
    #dbg_declare(ptr %rlen, !353, !DIExpression(), !361)
  %eq = icmp eq i64 %call2, 0, !dbg !360
  %eq.i64 = zext i1 %eq to i64, !dbg !360
  %cond = trunc i64 %eq.i64 to i1, !dbg !360
  br i1 %cond, label %then, label %else, !dbg !360

then:                                             ; preds = %entry
  ret i64 0, !dbg !362

else:                                             ; preds = %entry
  br label %merge, !dbg !362

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !363
  store i64 0, ptr %pos, align 8, !dbg !363, !tbaa !6
    #dbg_declare(ptr %pos, !354, !DIExpression(), !364)
  br label %while.cond, !dbg !365

while.cond:                                       ; preds = %merge32, %merge
  %pos3 = load i64, ptr %pos, align 8, !dbg !365, !tbaa !6
  %lt = icmp slt i64 %pos3, %call2, !dbg !365
  %lt.i64 = zext i1 %lt to i64, !dbg !365
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !365
  br i1 %cond4, label %while.body, label %while.end, !dbg !365

while.body:                                       ; preds = %while.cond
  %end = alloca i64, align 8, !dbg !366
  %pos5 = load i64, ptr %pos, align 8, !dbg !366, !tbaa !6
  store i64 %pos5, ptr %end, align 8, !dbg !366, !tbaa !6
    #dbg_declare(ptr %end, !355, !DIExpression(), !367)
  br label %while.cond6, !dbg !368

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !369

while.cond6:                                      ; preds = %merge20, %while.body
  %end9 = load i64, ptr %end, align 8, !dbg !368, !tbaa !6
  %lt10 = icmp slt i64 %end9, %call2, !dbg !368
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !368
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !368
  br i1 %cond12, label %while.body7, label %while.end8, !dbg !368

while.body7:                                      ; preds = %while.cond6
  %end13 = load i64, ptr %end, align 8, !dbg !368, !tbaa !6
  %call14 = call i64 @byte_at(i64 %call, i64 %end13), !dbg !368
  %eq15 = icmp eq i64 %call14, 44, !dbg !368
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !368
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !368
  br i1 %cond17, label %then18, label %else19, !dbg !368

while.end8:                                       ; preds = %then18, %while.cond6
  %pos22 = load i64, ptr %pos, align 8, !dbg !370, !tbaa !6
  %end23 = load i64, ptr %end, align 8, !dbg !370, !tbaa !6
  %call24 = call i64 @conf_substr(i64 %call, i64 %pos22, i64 %end23), !dbg !370
  %dep_name = alloca i64, align 8, !dbg !370
  store i64 %call24, ptr %dep_name, align 8, !dbg !370
    #dbg_declare(ptr %dep_name, !356, !DIExpression(), !371)
  %call25 = call i64 @conf_find_by_name(i64 %call24), !dbg !372
  %dep_idx = alloca i64, align 8, !dbg !372
  store i64 %call25, ptr %dep_idx, align 8, !dbg !372
    #dbg_declare(ptr %dep_idx, !357, !DIExpression(), !373)
  %ge = icmp sge i64 %call25, 0, !dbg !372
  %ge.i64 = zext i1 %ge to i64, !dbg !372
  %and.l = trunc i64 %ge.i64 to i1, !dbg !372
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !372

then18:                                           ; preds = %while.body7
  br label %while.end8, !dbg !374

else19:                                           ; preds = %while.body7
  br label %merge20, !dbg !374

merge20:                                          ; preds = %else19, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else19 ], !dbg !374
  %end21 = load i64, ptr %end, align 8, !dbg !375, !tbaa !6
  %add = add i64 %end21, 1, !dbg !375
  store i64 %add, ptr %end, align 8, !dbg !375, !tbaa !6
  br label %while.cond6, !dbg !375

post.break:                                       ; No predecessors!
  br label %merge20, !dbg !374

and.rhs:                                          ; preds = %while.end8
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !372, !tbaa !6
  %call26 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %call25), !dbg !372
  %eq27 = icmp eq i64 %call26, 0, !dbg !372
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !372
  %and.r = trunc i64 %eq.i6428 to i1, !dbg !372
  br label %and.merge, !dbg !372

and.merge:                                        ; preds = %and.rhs, %while.end8
  %and = phi i64 [ 0, %while.end8 ], [ %eq.i6428, %and.rhs ], !dbg !372
  %cond29 = trunc i64 %and to i1, !dbg !372
  br i1 %cond29, label %then30, label %else31, !dbg !372

then30:                                           ; preds = %and.merge
  %feat_enabled33 = load i64, ptr @feat_enabled, align 8, !dbg !372, !tbaa !6
  %call34 = call i64 @conf_buf_set(i64 %feat_enabled33, i64 %call25, i64 1), !dbg !372
  %call35 = call i64 @conf_resolve_deps(i64 %call25), !dbg !372
  br label %merge32, !dbg !372

else31:                                           ; preds = %and.merge
  br label %merge32, !dbg !372

merge32:                                          ; preds = %else31, %then30
  %ifval36 = phi i64 [ %call35, %then30 ], [ 0, %else31 ], !dbg !372
  %end37 = load i64, ptr %end, align 8, !dbg !369, !tbaa !6
  %add38 = add i64 %end37, 1, !dbg !369
  store i64 %add38, ptr %pos, align 8, !dbg !369, !tbaa !6
  br label %while.cond, !dbg !369
}

define i64 @conf_check_required_by(i64 %0) !dbg !376 {
entry:
  %idx = alloca i64, align 8, !dbg !369
  store i64 %0, ptr %idx, align 8, !dbg !369
  %idx1 = load i64, ptr %idx, align 8, !dbg !386, !tbaa !6
  %call = call i64 @conf_get_name(i64 %idx1), !dbg !386
  %name = alloca i64, align 8, !dbg !386
  store i64 %call, ptr %name, align 8, !dbg !386
    #dbg_declare(ptr %name, !378, !DIExpression(), !387)
  %result = alloca i64, align 8, !dbg !388
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !388, !tbaa !6
    #dbg_declare(ptr %result, !379, !DIExpression(), !389)
  %i = alloca i64, align 8, !dbg !390
  store i64 0, ptr %i, align 8, !dbg !390, !tbaa !6
    #dbg_declare(ptr %i, !380, !DIExpression(), !391)
  br label %while.cond, !dbg !392

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !392, !tbaa !6
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !392, !tbaa !6
  %lt = icmp slt i64 %i2, %feat_count, !dbg !392
  %lt.i64 = zext i1 %lt to i64, !dbg !392
  %cond = trunc i64 %lt.i64 to i1, !dbg !392
  br i1 %cond, label %while.body, label %while.end, !dbg !392

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !392, !tbaa !6
  %idx4 = load i64, ptr %idx, align 8, !dbg !392, !tbaa !6
  %ne = icmp ne i64 %i3, %idx4, !dbg !392
  %ne.i64 = zext i1 %ne to i64, !dbg !392
  %and.l = trunc i64 %ne.i64 to i1, !dbg !392
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !392

while.end:                                        ; preds = %while.cond
  %result61 = load i64, ptr %result, align 8, !dbg !393, !tbaa !6
  ret i64 %result61, !dbg !393

and.rhs:                                          ; preds = %while.body
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !392, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !392, !tbaa !6
  %call6 = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i5), !dbg !392
  %ne7 = icmp ne i64 %call6, 0, !dbg !392
  %ne.i648 = zext i1 %ne7 to i64, !dbg !392
  %and.r = trunc i64 %ne.i648 to i1, !dbg !392
  br label %and.merge, !dbg !392

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i648, %and.rhs ], !dbg !392
  %cond9 = trunc i64 %and to i1, !dbg !392
  br i1 %cond9, label %then, label %else, !dbg !392

then:                                             ; preds = %and.merge
  %i10 = load i64, ptr %i, align 8, !dbg !394, !tbaa !6
  %call11 = call i64 @conf_get_reqs(i64 %i10), !dbg !394
  %reqs = alloca i64, align 8, !dbg !394
  store i64 %call11, ptr %reqs, align 8, !dbg !394
    #dbg_declare(ptr %reqs, !381, !DIExpression(), !395)
  %call12 = call i64 @strlen(i64 %call11), !dbg !396
  %rlen = alloca i64, align 8, !dbg !396
  store i64 %call12, ptr %rlen, align 8, !dbg !396
    #dbg_declare(ptr %rlen, !382, !DIExpression(), !397)
  %pos = alloca i64, align 8, !dbg !398
  store i64 0, ptr %pos, align 8, !dbg !398, !tbaa !6
    #dbg_declare(ptr %pos, !383, !DIExpression(), !399)
  br label %while.cond13, !dbg !400

else:                                             ; preds = %and.merge
  br label %merge, !dbg !401

merge:                                            ; preds = %else, %while.end15
  %ifval58 = phi i64 [ 0, %while.end15 ], [ 0, %else ], !dbg !401
  %i59 = load i64, ptr %i, align 8, !dbg !402, !tbaa !6
  %add60 = add i64 %i59, 1, !dbg !402
  store i64 %add60, ptr %i, align 8, !dbg !402, !tbaa !6
  br label %while.cond, !dbg !402

while.cond13:                                     ; preds = %merge41, %then
  %pos16 = load i64, ptr %pos, align 8, !dbg !400, !tbaa !6
  %lt17 = icmp slt i64 %pos16, %call12, !dbg !400
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !400
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !400
  br i1 %cond19, label %while.body14, label %while.end15, !dbg !400

while.body14:                                     ; preds = %while.cond13
  %end = alloca i64, align 8, !dbg !403
  %pos20 = load i64, ptr %pos, align 8, !dbg !403, !tbaa !6
  store i64 %pos20, ptr %end, align 8, !dbg !403, !tbaa !6
    #dbg_declare(ptr %end, !384, !DIExpression(), !404)
  br label %while.cond21, !dbg !405

while.end15:                                      ; preds = %while.cond13
  br label %merge, !dbg !401

while.cond21:                                     ; preds = %merge33, %while.body14
  %end24 = load i64, ptr %end, align 8, !dbg !405, !tbaa !6
  %lt25 = icmp slt i64 %end24, %call12, !dbg !405
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !405
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !405
  br i1 %cond27, label %while.body22, label %while.end23, !dbg !405

while.body22:                                     ; preds = %while.cond21
  %end28 = load i64, ptr %end, align 8, !dbg !405, !tbaa !6
  %call29 = call i64 @byte_at(i64 %call11, i64 %end28), !dbg !405
  %eq = icmp eq i64 %call29, 44, !dbg !405
  %eq.i64 = zext i1 %eq to i64, !dbg !405
  %cond30 = trunc i64 %eq.i64 to i1, !dbg !405
  br i1 %cond30, label %then31, label %else32, !dbg !405

while.end23:                                      ; preds = %then31, %while.cond21
  %pos35 = load i64, ptr %pos, align 8, !dbg !406, !tbaa !6
  %end36 = load i64, ptr %end, align 8, !dbg !406, !tbaa !6
  %call37 = call i64 @conf_substr(i64 %call11, i64 %pos35, i64 %end36), !dbg !406
  %dep = alloca i64, align 8, !dbg !406
  store i64 %call37, ptr %dep, align 8, !dbg !406
    #dbg_declare(ptr %dep, !385, !DIExpression(), !407)
  %streq = call i64 @str_eq(i64 %call37, i64 %call), !dbg !406
  %cond38 = trunc i64 %streq to i1, !dbg !406
  br i1 %cond38, label %then39, label %else40, !dbg !406

then31:                                           ; preds = %while.body22
  br label %while.end23, !dbg !408

else32:                                           ; preds = %while.body22
  br label %merge33, !dbg !408

merge33:                                          ; preds = %else32, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else32 ], !dbg !408
  %end34 = load i64, ptr %end, align 8, !dbg !409, !tbaa !6
  %add = add i64 %end34, 1, !dbg !409
  store i64 %add, ptr %end, align 8, !dbg !409, !tbaa !6
  br label %while.cond21, !dbg !409

post.break:                                       ; No predecessors!
  br label %merge33, !dbg !408

then39:                                           ; preds = %while.end23
  %result42 = load i64, ptr %result, align 8, !dbg !406, !tbaa !6
  %call43 = call i64 @strlen(i64 %result42), !dbg !406
  %gt = icmp sgt i64 %call43, 0, !dbg !406
  %gt.i64 = zext i1 %gt to i64, !dbg !406
  %cond44 = trunc i64 %gt.i64 to i1, !dbg !406
  br i1 %cond44, label %then45, label %else46, !dbg !406

else40:                                           ; preds = %while.end23
  br label %merge41, !dbg !410

merge41:                                          ; preds = %else40, %merge47
  %ifval55 = phi i64 [ %call54, %merge47 ], [ 0, %else40 ], !dbg !410
  %end56 = load i64, ptr %end, align 8, !dbg !401, !tbaa !6
  %add57 = add i64 %end56, 1, !dbg !401
  store i64 %add57, ptr %pos, align 8, !dbg !401, !tbaa !6
  br label %while.cond13, !dbg !401

then45:                                           ; preds = %then39
  %result48 = load i64, ptr %result, align 8, !dbg !411, !tbaa !6
  %call49 = call i64 @scat(i64 %result48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !411
  store i64 %call49, ptr %result, align 8, !dbg !411, !tbaa !6
  br label %merge47, !dbg !411

else46:                                           ; preds = %then39
  br label %merge47, !dbg !411

merge47:                                          ; preds = %else46, %then45
  %ifval50 = phi i64 [ %call49, %then45 ], [ 0, %else46 ], !dbg !411
  %result51 = load i64, ptr %result, align 8, !dbg !410, !tbaa !6
  %i52 = load i64, ptr %i, align 8, !dbg !410, !tbaa !6
  %call53 = call i64 @conf_get_name(i64 %i52), !dbg !410
  %call54 = call i64 @scat(i64 %result51, i64 %call53), !dbg !410
  store i64 %call54, ptr %result, align 8, !dbg !410, !tbaa !6
  br label %merge41, !dbg !410
}

define i64 @conf_get_count() !dbg !412 {
entry:
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !413, !tbaa !6
  ret i64 %feat_count, !dbg !413
}

define i64 @conf_get_cursor() !dbg !414 {
entry:
  %cursor = load i64, ptr @cursor, align 8, !dbg !415, !tbaa !6
  ret i64 %cursor, !dbg !415
}

define i64 @conf_set_cursor(i64 %0) !dbg !416 {
entry:
  %v = alloca i64, align 8, !dbg !415
  store i64 %0, ptr %v, align 8, !dbg !415
  %v1 = load i64, ptr %v, align 8, !dbg !417, !tbaa !6
  store i64 %v1, ptr @cursor, align 8, !dbg !417, !tbaa !6
  ret i64 %v1, !dbg !417
}

define i64 @conf_is_dirty() !dbg !418 {
entry:
  %dirty = load i64, ptr @dirty, align 8, !dbg !419, !tbaa !6
  ret i64 %dirty, !dbg !419
}

define i64 @conf_set_dirty(i64 %0) !dbg !420 {
entry:
  %v = alloca i64, align 8, !dbg !419
  store i64 %0, ptr %v, align 8, !dbg !419
  %v1 = load i64, ptr %v, align 8, !dbg !421, !tbaa !6
  store i64 %v1, ptr @dirty, align 8, !dbg !421, !tbaa !6
  ret i64 %v1, !dbg !421
}

define i64 @conf_get_enabled(i64 %0) !dbg !422 {
entry:
  %idx = alloca i64, align 8, !dbg !421
  store i64 %0, ptr %idx, align 8, !dbg !421
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !423, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !423, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_enabled, i64 %idx1), !dbg !423
  ret i64 %call, !dbg !423
}

define i64 @conf_get_default(i64 %0) !dbg !424 {
entry:
  %idx = alloca i64, align 8, !dbg !423
  store i64 %0, ptr %idx, align 8, !dbg !423
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !425, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !425, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_defaults, i64 %idx1), !dbg !425
  ret i64 %call, !dbg !425
}

define i64 @conf_set_enabled(i64 %0, i64 %1) !dbg !426 {
entry:
  %idx = alloca i64, align 8, !dbg !425
  store i64 %0, ptr %idx, align 8, !dbg !425
  %val = alloca i64, align 8, !dbg !425
  store i64 %1, ptr %val, align 8, !dbg !425
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !425, !tbaa !6
  %idx1 = load i64, ptr %idx, align 8, !dbg !425, !tbaa !6
  %val2 = load i64, ptr %val, align 8, !dbg !425, !tbaa !6
  %call = call i64 @conf_buf_set(i64 %feat_enabled, i64 %idx1, i64 %val2), !dbg !425
  ret i64 %call, !dbg !425
}

define i64 @conf_reset_all_defaults() !dbg !427 {
entry:
  %i = alloca i64, align 8, !dbg !430
  store i64 0, ptr %i, align 8, !dbg !430, !tbaa !6
    #dbg_declare(ptr %i, !429, !DIExpression(), !431)
  br label %while.cond, !dbg !432

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !432, !tbaa !6
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !432, !tbaa !6
  %lt = icmp slt i64 %i1, %feat_count, !dbg !432
  %lt.i64 = zext i1 %lt to i64, !dbg !432
  %cond = trunc i64 %lt.i64 to i1, !dbg !432
  br i1 %cond, label %while.body, label %while.end, !dbg !432

while.body:                                       ; preds = %while.cond
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !432, !tbaa !6
  %i2 = load i64, ptr %i, align 8, !dbg !432, !tbaa !6
  %feat_defaults = load i64, ptr @feat_defaults, align 8, !dbg !432, !tbaa !6
  %i3 = load i64, ptr %i, align 8, !dbg !432, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_defaults, i64 %i3), !dbg !432
  %call4 = call i64 @conf_buf_set(i64 %feat_enabled, i64 %i2, i64 %call), !dbg !432
  %i5 = load i64, ptr %i, align 8, !dbg !433, !tbaa !6
  %add = add i64 %i5, 1, !dbg !433
  store i64 %add, ptr %i, align 8, !dbg !433, !tbaa !6
  br label %while.cond, !dbg !433

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !433
}

declare i64 @conf_render()

declare i64 @conf_tui_loop()

define internal i64 @conf_list() !dbg !434 {
entry:
  %i = alloca i64, align 8, !dbg !440
  store i64 0, ptr %i, align 8, !dbg !440, !tbaa !6
    #dbg_declare(ptr %i, !436, !DIExpression(), !441)
  br label %while.cond, !dbg !442

while.cond:                                       ; preds = %merge27, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !442, !tbaa !6
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !442, !tbaa !6
  %lt = icmp slt i64 %i1, %feat_count, !dbg !442
  %lt.i64 = zext i1 %lt to i64, !dbg !442
  %cond = trunc i64 %lt.i64 to i1, !dbg !442
  br i1 %cond, label %while.body, label %while.end, !dbg !442

while.body:                                       ; preds = %while.cond
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !443, !tbaa !6
  %i2 = load i64, ptr %i, align 8, !dbg !443, !tbaa !6
  %call = call i64 @conf_buf_get(i64 %feat_enabled, i64 %i2), !dbg !443
  %ne = icmp ne i64 %call, 0, !dbg !443
  %ne.i64 = zext i1 %ne to i64, !dbg !443
  %enabled = alloca i64, align 8, !dbg !443
  store i64 %ne.i64, ptr %enabled, align 8, !dbg !443
    #dbg_declare(ptr %enabled, !437, !DIExpression(), !444)
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !443
  br i1 %cond3, label %then, label %else, !dbg !443

while.end:                                        ; preds = %while.cond
  %feat_count34 = load i64, ptr @feat_count, align 8, !dbg !445, !tbaa !6
  %call35 = call i64 @__vela_i64_to_string(i64 %feat_count34), !dbg !445
  %call36 = call i64 @eprint(i64 %call35), !dbg !445
  %call37 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !445
  ret i64 %call37, !dbg !445

then:                                             ; preds = %while.body
  %call4 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !443
  br label %merge, !dbg !443

else:                                             ; preds = %while.body
  %call5 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !443
  br label %merge, !dbg !443

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ %call5, %else ], !dbg !443
  %i6 = load i64, ptr %i, align 8, !dbg !443, !tbaa !6
  %call7 = call i64 @conf_get_name(i64 %i6), !dbg !443
  %call8 = call i64 @print(i64 %call7), !dbg !443
  %i9 = load i64, ptr %i, align 8, !dbg !446, !tbaa !6
  %call10 = call i64 @conf_get_desc(i64 %i9), !dbg !446
  %desc = alloca i64, align 8, !dbg !446
  store i64 %call10, ptr %desc, align 8, !dbg !446
    #dbg_declare(ptr %desc, !438, !DIExpression(), !447)
  %call11 = call i64 @strlen(i64 %call10), !dbg !446
  %gt = icmp sgt i64 %call11, 0, !dbg !446
  %gt.i64 = zext i1 %gt to i64, !dbg !446
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !446
  br i1 %cond12, label %then13, label %else14, !dbg !446

then13:                                           ; preds = %merge
  %call16 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !446
  %call17 = call i64 @print(i64 %call10), !dbg !446
  br label %merge15, !dbg !446

else14:                                           ; preds = %merge
  br label %merge15, !dbg !446

merge15:                                          ; preds = %else14, %then13
  %ifval18 = phi i64 [ %call17, %then13 ], [ 0, %else14 ], !dbg !446
  %i19 = load i64, ptr %i, align 8, !dbg !448, !tbaa !6
  %call20 = call i64 @conf_get_reqs(i64 %i19), !dbg !448
  %reqs = alloca i64, align 8, !dbg !448
  store i64 %call20, ptr %reqs, align 8, !dbg !448
    #dbg_declare(ptr %reqs, !439, !DIExpression(), !449)
  %call21 = call i64 @strlen(i64 %call20), !dbg !448
  %gt22 = icmp sgt i64 %call21, 0, !dbg !448
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !448
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !448
  br i1 %cond24, label %then25, label %else26, !dbg !448

then25:                                           ; preds = %merge15
  %call28 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !448
  %call29 = call i64 @print(i64 %call20), !dbg !448
  %call30 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !448
  br label %merge27, !dbg !448

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !448

merge27:                                          ; preds = %else26, %then25
  %ifval31 = phi i64 [ %call30, %then25 ], [ 0, %else26 ], !dbg !448
  %call32 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !448
  %i33 = load i64, ptr %i, align 8, !dbg !445, !tbaa !6
  %add = add i64 %i33, 1, !dbg !445
  store i64 %add, ptr %i, align 8, !dbg !445, !tbaa !6
  br label %while.cond, !dbg !445
}

define internal i64 @conf_enable(i64 %0) !dbg !450 {
entry:
  %name = alloca i64, align 8, !dbg !445
  store i64 %0, ptr %name, align 8, !dbg !445
  %name1 = load i64, ptr %name, align 8, !dbg !453, !tbaa !6
  %call = call i64 @conf_find_by_name(i64 %name1), !dbg !453
  %idx = alloca i64, align 8, !dbg !453
  store i64 %call, ptr %idx, align 8, !dbg !453
    #dbg_declare(ptr %idx, !452, !DIExpression(), !454)
  %lt = icmp slt i64 %call, 0, !dbg !453
  %lt.i64 = zext i1 %lt to i64, !dbg !453
  %cond = trunc i64 %lt.i64 to i1, !dbg !453
  br i1 %cond, label %then, label %else, !dbg !453

then:                                             ; preds = %entry
  %call2 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !453
  %name3 = load i64, ptr %name, align 8, !dbg !453, !tbaa !6
  %call4 = call i64 @eprintln(i64 %name3), !dbg !453
  %call5 = call i64 @__libc_exit(i64 1), !dbg !453
  br label %merge, !dbg !453

else:                                             ; preds = %entry
  br label %merge, !dbg !453

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !453
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !453, !tbaa !6
  %call6 = call i64 @conf_buf_set(i64 %feat_enabled, i64 %call, i64 1), !dbg !453
  %call7 = call i64 @conf_resolve_deps(i64 %call), !dbg !453
  ret i64 %call7, !dbg !453
}

define internal i64 @conf_disable(i64 %0) !dbg !455 {
entry:
  %name = alloca i64, align 8, !dbg !453
  store i64 %0, ptr %name, align 8, !dbg !453
  %name1 = load i64, ptr %name, align 8, !dbg !459, !tbaa !6
  %call = call i64 @conf_find_by_name(i64 %name1), !dbg !459
  %idx = alloca i64, align 8, !dbg !459
  store i64 %call, ptr %idx, align 8, !dbg !459
    #dbg_declare(ptr %idx, !457, !DIExpression(), !460)
  %lt = icmp slt i64 %call, 0, !dbg !459
  %lt.i64 = zext i1 %lt to i64, !dbg !459
  %cond = trunc i64 %lt.i64 to i1, !dbg !459
  br i1 %cond, label %then, label %else, !dbg !459

then:                                             ; preds = %entry
  %call2 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !459
  %name3 = load i64, ptr %name, align 8, !dbg !459, !tbaa !6
  %call4 = call i64 @eprintln(i64 %name3), !dbg !459
  %call5 = call i64 @__libc_exit(i64 1), !dbg !459
  br label %merge, !dbg !459

else:                                             ; preds = %entry
  br label %merge, !dbg !459

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !459
  %call6 = call i64 @conf_check_required_by(i64 %call), !dbg !461
  %required_by = alloca i64, align 8, !dbg !461
  store i64 %call6, ptr %required_by, align 8, !dbg !461
    #dbg_declare(ptr %required_by, !458, !DIExpression(), !462)
  %call7 = call i64 @strlen(i64 %call6), !dbg !461
  %gt = icmp sgt i64 %call7, 0, !dbg !461
  %gt.i64 = zext i1 %gt to i64, !dbg !461
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !461
  br i1 %cond8, label %then9, label %else10, !dbg !461

then9:                                            ; preds = %merge
  %call12 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !461
  %name13 = load i64, ptr %name, align 8, !dbg !461, !tbaa !6
  %call14 = call i64 @eprint(i64 %name13), !dbg !461
  %call15 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !461
  %call16 = call i64 @eprintln(i64 %call6), !dbg !461
  br label %merge11, !dbg !461

else10:                                           ; preds = %merge
  br label %merge11, !dbg !461

merge11:                                          ; preds = %else10, %then9
  %ifval17 = phi i64 [ %call16, %then9 ], [ 0, %else10 ], !dbg !461
  %feat_enabled = load i64, ptr @feat_enabled, align 8, !dbg !461, !tbaa !6
  %call18 = call i64 @conf_buf_set(i64 %feat_enabled, i64 %call, i64 0), !dbg !461
  ret i64 %call18, !dbg !461
}

define internal i64 @conf_print_help() !dbg !463 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !461
  %call1 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !461
  %call2 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !461
  %call3 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !461
  %call4 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !461
  %call5 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !461
  %call6 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !461
  %call7 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !461
  %call8 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !461
  %call9 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !461
  ret i64 %call9, !dbg !461
}

define i64 @run_configure(i64 %0) !dbg !464 {
entry:
  %argc = alloca i64, align 8, !dbg !461
  store i64 %0, ptr %argc, align 8, !dbg !461
  %mode = alloca i64, align 8, !dbg !480
  store i64 0, ptr %mode, align 8, !dbg !480, !tbaa !6
    #dbg_declare(ptr %mode, !466, !DIExpression(), !481)
  %has_files = alloca i64, align 8, !dbg !482
  store i64 0, ptr %has_files, align 8, !dbg !482, !tbaa !6
    #dbg_declare(ptr %has_files, !467, !DIExpression(), !483)
  %save_path = alloca i64, align 8, !dbg !484
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %save_path, align 8, !dbg !484, !tbaa !6
    #dbg_declare(ptr %save_path, !468, !DIExpression(), !485)
  %load_path = alloca i64, align 8, !dbg !486
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %load_path, align 8, !dbg !486, !tbaa !6
    #dbg_declare(ptr %load_path, !469, !DIExpression(), !487)
  %do_save = alloca i64, align 8, !dbg !488
  store i64 0, ptr %do_save, align 8, !dbg !488, !tbaa !6
    #dbg_declare(ptr %do_save, !470, !DIExpression(), !489)
  %i = alloca i64, align 8, !dbg !490
  store i64 2, ptr %i, align 8, !dbg !490, !tbaa !6
    #dbg_declare(ptr %i, !471, !DIExpression(), !491)
  br label %while.cond, !dbg !492

while.cond:                                       ; preds = %merge11, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !492, !tbaa !6
  %argc2 = load i64, ptr %argc, align 8, !dbg !492, !tbaa !6
  %lt = icmp slt i64 %i1, %argc2, !dbg !492
  %lt.i64 = zext i1 %lt to i64, !dbg !492
  %cond = trunc i64 %lt.i64 to i1, !dbg !492
  br i1 %cond, label %while.body, label %while.end, !dbg !492

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !493, !tbaa !6
  %call = call i64 @conf_make_arg(i64 %i3), !dbg !493
  %arg = alloca i64, align 8, !dbg !493
  store i64 %call, ptr %arg, align 8, !dbg !493
    #dbg_declare(ptr %arg, !472, !DIExpression(), !494)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !493
  %or.l = trunc i64 %streq to i1, !dbg !493
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !493

while.end:                                        ; preds = %while.cond
  %has_files95 = load i64, ptr %has_files, align 8, !dbg !495, !tbaa !6
  %not.cmp = icmp eq i64 %has_files95, 0, !dbg !495
  %not = zext i1 %not.cmp to i64, !dbg !495
  %and.l96 = trunc i64 %not to i1, !dbg !495
  br i1 %and.l96, label %and.rhs97, label %and.merge98, !dbg !495

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !493
  br label %or.merge, !dbg !493

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !493
  %cond5 = trunc i64 %or to i1, !dbg !493
  br i1 %cond5, label %then, label %else, !dbg !493

then:                                             ; preds = %or.merge
  %call6 = call i64 @conf_print_help(), !dbg !493
  ret i64 0, !dbg !496

else:                                             ; preds = %or.merge
  br label %merge, !dbg !496

merge:                                            ; preds = %else
  %streq7 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !496
  %cond8 = trunc i64 %streq7 to i1, !dbg !496
  br i1 %cond8, label %then9, label %else10, !dbg !496

then9:                                            ; preds = %merge
  store i64 1, ptr %mode, align 8, !dbg !497, !tbaa !6
  br label %merge11, !dbg !497

else10:                                           ; preds = %merge
  %streq12 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !497
  %cond13 = trunc i64 %streq12 to i1, !dbg !497
  br i1 %cond13, label %then14, label %else15, !dbg !497

merge11:                                          ; preds = %merge16, %then9
  %ifval92 = phi i64 [ 1, %then9 ], [ %ifval91, %merge16 ], !dbg !498
  %i93 = load i64, ptr %i, align 8, !dbg !495, !tbaa !6
  %add94 = add i64 %i93, 1, !dbg !495
  store i64 %add94, ptr %i, align 8, !dbg !495, !tbaa !6
  br label %while.cond, !dbg !495

then14:                                           ; preds = %else10
  store i64 2, ptr %mode, align 8, !dbg !499, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !500, !tbaa !6
  %add = add i64 %i17, 1, !dbg !500
  store i64 %add, ptr %i, align 8, !dbg !500, !tbaa !6
  br label %merge16, !dbg !500

else15:                                           ; preds = %else10
  %streq18 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !500
  %cond19 = trunc i64 %streq18 to i1, !dbg !500
  br i1 %cond19, label %then20, label %else21, !dbg !500

merge16:                                          ; preds = %merge22, %then14
  %ifval91 = phi i64 [ %add, %then14 ], [ %ifval90, %merge22 ], !dbg !498
  br label %merge11, !dbg !498

then20:                                           ; preds = %else15
  store i64 3, ptr %mode, align 8, !dbg !501, !tbaa !6
  %i23 = load i64, ptr %i, align 8, !dbg !502, !tbaa !6
  %add24 = add i64 %i23, 1, !dbg !502
  store i64 %add24, ptr %i, align 8, !dbg !502, !tbaa !6
  br label %merge22, !dbg !502

else21:                                           ; preds = %else15
  %streq25 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !502
  %cond26 = trunc i64 %streq25 to i1, !dbg !502
  br i1 %cond26, label %then27, label %else28, !dbg !502

merge22:                                          ; preds = %merge29, %then20
  %ifval90 = phi i64 [ %add24, %then20 ], [ %ifval89, %merge29 ], !dbg !498
  br label %merge16, !dbg !498

then27:                                           ; preds = %else21
  store i64 1, ptr %do_save, align 8, !dbg !503, !tbaa !6
  %i30 = load i64, ptr %i, align 8, !dbg !503, !tbaa !6
  %add31 = add i64 %i30, 1, !dbg !503
  %argc32 = load i64, ptr %argc, align 8, !dbg !503, !tbaa !6
  %lt33 = icmp slt i64 %add31, %argc32, !dbg !503
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !503
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !503
  br i1 %cond35, label %then36, label %else37, !dbg !503

else28:                                           ; preds = %else21
  %streq51 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !504
  %cond52 = trunc i64 %streq51 to i1, !dbg !504
  br i1 %cond52, label %then53, label %else54, !dbg !504

merge29:                                          ; preds = %merge55, %merge38
  %ifval89 = phi i64 [ %ifval50, %merge38 ], [ %ifval88, %merge55 ], !dbg !498
  br label %merge22, !dbg !498

then36:                                           ; preds = %then27
  %i39 = load i64, ptr %i, align 8, !dbg !505, !tbaa !6
  %add40 = add i64 %i39, 1, !dbg !505
  %call41 = call i64 @conf_make_arg(i64 %add40), !dbg !505
  %next = alloca i64, align 8, !dbg !505
  store i64 %call41, ptr %next, align 8, !dbg !505
    #dbg_declare(ptr %next, !473, !DIExpression(), !506)
  %call42 = call i64 @strlen(i64 %call41), !dbg !505
  %gt = icmp sgt i64 %call42, 0, !dbg !505
  %gt.i64 = zext i1 %gt to i64, !dbg !505
  %and.l = trunc i64 %gt.i64 to i1, !dbg !505
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !505

else37:                                           ; preds = %then27
  br label %merge38, !dbg !504

merge38:                                          ; preds = %else37, %merge47
  %ifval50 = phi i64 [ %ifval, %merge47 ], [ 0, %else37 ], !dbg !504
  br label %merge29, !dbg !504

and.rhs:                                          ; preds = %then36
  %call43 = call i64 @byte_at(i64 %call41, i64 0), !dbg !505
  %ne = icmp ne i64 %call43, 45, !dbg !505
  %ne.i64 = zext i1 %ne to i64, !dbg !505
  %and.r = trunc i64 %ne.i64 to i1, !dbg !505
  br label %and.merge, !dbg !505

and.merge:                                        ; preds = %and.rhs, %then36
  %and = phi i64 [ 0, %then36 ], [ %ne.i64, %and.rhs ], !dbg !505
  %cond44 = trunc i64 %and to i1, !dbg !505
  br i1 %cond44, label %then45, label %else46, !dbg !505

then45:                                           ; preds = %and.merge
  store i64 %call41, ptr %save_path, align 8, !dbg !507, !tbaa !6
  %i48 = load i64, ptr %i, align 8, !dbg !504, !tbaa !6
  %add49 = add i64 %i48, 1, !dbg !504
  store i64 %add49, ptr %i, align 8, !dbg !504, !tbaa !6
  br label %merge47, !dbg !504

else46:                                           ; preds = %and.merge
  br label %merge47, !dbg !504

merge47:                                          ; preds = %else46, %then45
  %ifval = phi i64 [ %add49, %then45 ], [ 0, %else46 ], !dbg !504
  br label %merge38, !dbg !504

then53:                                           ; preds = %else28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), ptr %load_path, align 8, !dbg !508, !tbaa !6
  %i56 = load i64, ptr %i, align 8, !dbg !508, !tbaa !6
  %add57 = add i64 %i56, 1, !dbg !508
  %argc58 = load i64, ptr %argc, align 8, !dbg !508, !tbaa !6
  %lt59 = icmp slt i64 %add57, %argc58, !dbg !508
  %lt.i6460 = zext i1 %lt59 to i64, !dbg !508
  %cond61 = trunc i64 %lt.i6460 to i1, !dbg !508
  br i1 %cond61, label %then62, label %else63, !dbg !508

else54:                                           ; preds = %else28
  store i64 1, ptr %has_files, align 8, !dbg !498, !tbaa !6
  br label %merge55, !dbg !498

merge55:                                          ; preds = %else54, %merge64
  %ifval88 = phi i64 [ %ifval87, %merge64 ], [ 1, %else54 ], !dbg !498
  br label %merge29, !dbg !498

then62:                                           ; preds = %then53
  %i65 = load i64, ptr %i, align 8, !dbg !509, !tbaa !6
  %add66 = add i64 %i65, 1, !dbg !509
  %call67 = call i64 @conf_make_arg(i64 %add66), !dbg !509
  %next68 = alloca i64, align 8, !dbg !509
  store i64 %call67, ptr %next68, align 8, !dbg !509
    #dbg_declare(ptr %next68, !474, !DIExpression(), !510)
  %call69 = call i64 @strlen(i64 %call67), !dbg !509
  %gt70 = icmp sgt i64 %call69, 0, !dbg !509
  %gt.i6471 = zext i1 %gt70 to i64, !dbg !509
  %and.l72 = trunc i64 %gt.i6471 to i1, !dbg !509
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !509

else63:                                           ; preds = %then53
  br label %merge64, !dbg !511

merge64:                                          ; preds = %else63, %merge83
  %ifval87 = phi i64 [ %ifval86, %merge83 ], [ 0, %else63 ], !dbg !511
  br label %merge55, !dbg !511

and.rhs73:                                        ; preds = %then62
  %call75 = call i64 @byte_at(i64 %call67, i64 0), !dbg !509
  %ne76 = icmp ne i64 %call75, 45, !dbg !509
  %ne.i6477 = zext i1 %ne76 to i64, !dbg !509
  %and.r78 = trunc i64 %ne.i6477 to i1, !dbg !509
  br label %and.merge74, !dbg !509

and.merge74:                                      ; preds = %and.rhs73, %then62
  %and79 = phi i64 [ 0, %then62 ], [ %ne.i6477, %and.rhs73 ], !dbg !509
  %cond80 = trunc i64 %and79 to i1, !dbg !509
  br i1 %cond80, label %then81, label %else82, !dbg !509

then81:                                           ; preds = %and.merge74
  store i64 %call67, ptr %load_path, align 8, !dbg !512, !tbaa !6
  %i84 = load i64, ptr %i, align 8, !dbg !511, !tbaa !6
  %add85 = add i64 %i84, 1, !dbg !511
  store i64 %add85, ptr %i, align 8, !dbg !511, !tbaa !6
  br label %merge83, !dbg !511

else82:                                           ; preds = %and.merge74
  br label %merge83, !dbg !511

merge83:                                          ; preds = %else82, %then81
  %ifval86 = phi i64 [ %add85, %then81 ], [ 0, %else82 ], !dbg !511
  br label %merge64, !dbg !511

and.rhs97:                                        ; preds = %while.end
  %mode99 = load i64, ptr %mode, align 8, !dbg !495, !tbaa !6
  %ne100 = icmp ne i64 %mode99, 0, !dbg !495
  %ne.i64101 = zext i1 %ne100 to i64, !dbg !495
  %and.r102 = trunc i64 %ne.i64101 to i1, !dbg !495
  br label %and.merge98, !dbg !495

and.merge98:                                      ; preds = %and.rhs97, %while.end
  %and103 = phi i64 [ 0, %while.end ], [ %ne.i64101, %and.rhs97 ], !dbg !495
  %cond104 = trunc i64 %and103 to i1, !dbg !495
  br i1 %cond104, label %then105, label %else106, !dbg !495

then105:                                          ; preds = %and.merge98
  %call108 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !495
  %call109 = call i64 @__libc_exit(i64 1), !dbg !495
  br label %merge107, !dbg !495

else106:                                          ; preds = %and.merge98
  br label %merge107, !dbg !495

merge107:                                         ; preds = %else106, %then105
  %ifval110 = phi i64 [ %call109, %then105 ], [ 0, %else106 ], !dbg !495
  %call111 = call i64 @conf_init(), !dbg !495
  store i64 2, ptr %i, align 8, !dbg !513, !tbaa !6
  br label %while.cond112, !dbg !514

while.cond112:                                    ; preds = %merge209, %then193, %then184, %merge149, %then125, %merge107
  %i115 = load i64, ptr %i, align 8, !dbg !514, !tbaa !6
  %argc116 = load i64, ptr %argc, align 8, !dbg !514, !tbaa !6
  %lt117 = icmp slt i64 %i115, %argc116, !dbg !514
  %lt.i64118 = zext i1 %lt117 to i64, !dbg !514
  %cond119 = trunc i64 %lt.i64118 to i1, !dbg !514
  br i1 %cond119, label %while.body113, label %while.end114, !dbg !514

while.body113:                                    ; preds = %while.cond112
  %i120 = load i64, ptr %i, align 8, !dbg !515, !tbaa !6
  %call121 = call i64 @conf_make_arg(i64 %i120), !dbg !515
  %arg122 = alloca i64, align 8, !dbg !515
  store i64 %call121, ptr %arg122, align 8, !dbg !515
    #dbg_declare(ptr %arg122, !475, !DIExpression(), !516)
  %streq123 = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !515
  %cond124 = trunc i64 %streq123 to i1, !dbg !515
  br i1 %cond124, label %then125, label %else126, !dbg !515

while.end114:                                     ; preds = %while.cond112
  %feat_count = load i64, ptr @feat_count, align 8, !dbg !517, !tbaa !6
  %eq216 = icmp eq i64 %feat_count, 0, !dbg !517
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !517
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !517
  br i1 %cond218, label %then219, label %else220, !dbg !517

then125:                                          ; preds = %while.body113
  %i128 = load i64, ptr %i, align 8, !dbg !518, !tbaa !6
  %add129 = add i64 %i128, 1, !dbg !518
  store i64 %add129, ptr %i, align 8, !dbg !518, !tbaa !6
  br label %while.cond112, !dbg !519

else126:                                          ; preds = %while.body113
  br label %merge127, !dbg !519

merge127:                                         ; preds = %else126, %post.cont
  %ifval130 = phi i64 [ 0, %post.cont ], [ 0, %else126 ], !dbg !519
  %streq131 = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !519
  %or.l132 = trunc i64 %streq131 to i1, !dbg !519
  br i1 %or.l132, label %or.merge134, label %or.rhs133, !dbg !519

post.cont:                                        ; No predecessors!
  br label %merge127, !dbg !519

or.rhs133:                                        ; preds = %merge127
  %streq135 = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !519
  br label %or.merge134, !dbg !519

or.merge134:                                      ; preds = %or.rhs133, %merge127
  %or136 = phi i64 [ 1, %merge127 ], [ %streq135, %or.rhs133 ], !dbg !519
  %cond137 = trunc i64 %or136 to i1, !dbg !519
  br i1 %cond137, label %then138, label %else139, !dbg !519

then138:                                          ; preds = %or.merge134
  %i141 = load i64, ptr %i, align 8, !dbg !519, !tbaa !6
  %add142 = add i64 %i141, 1, !dbg !519
  %argc143 = load i64, ptr %argc, align 8, !dbg !519, !tbaa !6
  %lt144 = icmp slt i64 %add142, %argc143, !dbg !519
  %lt.i64145 = zext i1 %lt144 to i64, !dbg !519
  %cond146 = trunc i64 %lt.i64145 to i1, !dbg !519
  br i1 %cond146, label %then147, label %else148, !dbg !519

else139:                                          ; preds = %or.merge134
  br label %merge140, !dbg !520

merge140:                                         ; preds = %else139, %post.cont175
  %ifval176 = phi i64 [ 0, %post.cont175 ], [ 0, %else139 ], !dbg !520
  %streq177 = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !520
  %or.l178 = trunc i64 %streq177 to i1, !dbg !520
  br i1 %or.l178, label %or.merge180, label %or.rhs179, !dbg !520

then147:                                          ; preds = %then138
  %i150 = load i64, ptr %i, align 8, !dbg !521, !tbaa !6
  %add151 = add i64 %i150, 1, !dbg !521
  %call152 = call i64 @conf_make_arg(i64 %add151), !dbg !521
  %next153 = alloca i64, align 8, !dbg !521
  store i64 %call152, ptr %next153, align 8, !dbg !521
    #dbg_declare(ptr %next153, !476, !DIExpression(), !522)
  %call154 = call i64 @strlen(i64 %call152), !dbg !521
  %gt155 = icmp sgt i64 %call154, 0, !dbg !521
  %gt.i64156 = zext i1 %gt155 to i64, !dbg !521
  %and.l157 = trunc i64 %gt.i64156 to i1, !dbg !521
  br i1 %and.l157, label %and.rhs158, label %and.merge159, !dbg !521

else148:                                          ; preds = %then138
  br label %merge149, !dbg !523

merge149:                                         ; preds = %else148, %merge168
  %ifval172 = phi i64 [ %ifval171, %merge168 ], [ 0, %else148 ], !dbg !523
  %i173 = load i64, ptr %i, align 8, !dbg !524, !tbaa !6
  %add174 = add i64 %i173, 1, !dbg !524
  store i64 %add174, ptr %i, align 8, !dbg !524, !tbaa !6
  br label %while.cond112, !dbg !520

and.rhs158:                                       ; preds = %then147
  %call160 = call i64 @byte_at(i64 %call152, i64 0), !dbg !521
  %ne161 = icmp ne i64 %call160, 45, !dbg !521
  %ne.i64162 = zext i1 %ne161 to i64, !dbg !521
  %and.r163 = trunc i64 %ne.i64162 to i1, !dbg !521
  br label %and.merge159, !dbg !521

and.merge159:                                     ; preds = %and.rhs158, %then147
  %and164 = phi i64 [ 0, %then147 ], [ %ne.i64162, %and.rhs158 ], !dbg !521
  %cond165 = trunc i64 %and164 to i1, !dbg !521
  br i1 %cond165, label %then166, label %else167, !dbg !521

then166:                                          ; preds = %and.merge159
  %i169 = load i64, ptr %i, align 8, !dbg !523, !tbaa !6
  %add170 = add i64 %i169, 1, !dbg !523
  store i64 %add170, ptr %i, align 8, !dbg !523, !tbaa !6
  br label %merge168, !dbg !523

else167:                                          ; preds = %and.merge159
  br label %merge168, !dbg !523

merge168:                                         ; preds = %else167, %then166
  %ifval171 = phi i64 [ %add170, %then166 ], [ 0, %else167 ], !dbg !523
  br label %merge149, !dbg !523

post.cont175:                                     ; No predecessors!
  br label %merge140, !dbg !520

or.rhs179:                                        ; preds = %merge140
  %streq181 = call i64 @str_eq(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !520
  br label %or.merge180, !dbg !520

or.merge180:                                      ; preds = %or.rhs179, %merge140
  %or182 = phi i64 [ 1, %merge140 ], [ %streq181, %or.rhs179 ], !dbg !520
  %cond183 = trunc i64 %or182 to i1, !dbg !520
  br i1 %cond183, label %then184, label %else185, !dbg !520

then184:                                          ; preds = %or.merge180
  %i187 = load i64, ptr %i, align 8, !dbg !525, !tbaa !6
  %add188 = add i64 %i187, 2, !dbg !525
  store i64 %add188, ptr %i, align 8, !dbg !525, !tbaa !6
  br label %while.cond112, !dbg !526

else185:                                          ; preds = %or.merge180
  br label %merge186, !dbg !526

merge186:                                         ; preds = %else185, %post.cont189
  %ifval190 = phi i64 [ 0, %post.cont189 ], [ 0, %else185 ], !dbg !526
  %call191 = call i64 @byte_at(i64 %call121, i64 0), !dbg !526
  %eq = icmp eq i64 %call191, 45, !dbg !526
  %eq.i64 = zext i1 %eq to i64, !dbg !526
  %cond192 = trunc i64 %eq.i64 to i1, !dbg !526
  br i1 %cond192, label %then193, label %else194, !dbg !526

post.cont189:                                     ; No predecessors!
  br label %merge186, !dbg !526

then193:                                          ; preds = %merge186
  %i196 = load i64, ptr %i, align 8, !dbg !527, !tbaa !6
  %add197 = add i64 %i196, 1, !dbg !527
  store i64 %add197, ptr %i, align 8, !dbg !527, !tbaa !6
  br label %while.cond112, !dbg !528

else194:                                          ; preds = %merge186
  br label %merge195, !dbg !528

merge195:                                         ; preds = %else194, %post.cont198
  %ifval199 = phi i64 [ 0, %post.cont198 ], [ 0, %else194 ], !dbg !528
  %i200 = load i64, ptr %i, align 8, !dbg !529, !tbaa !6
  %call201 = call i64 @__vela_get_arg_cstr(i64 %i200), !dbg !529
  %file_cstr = alloca i64, align 8, !dbg !529
  store i64 %call201, ptr %file_cstr, align 8, !dbg !529
    #dbg_declare(ptr %file_cstr, !477, !DIExpression(), !530)
  %call202 = call i64 @conf_read_file(i64 %call201), !dbg !531
  %source = alloca i64, align 8, !dbg !531
  store i64 %call202, ptr %source, align 8, !dbg !531
    #dbg_declare(ptr %source, !478, !DIExpression(), !532)
  %call203 = call i64 @strlen(i64 %call202), !dbg !531
  %eq204 = icmp eq i64 %call203, 0, !dbg !531
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !531
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !531
  br i1 %cond206, label %then207, label %else208, !dbg !531

post.cont198:                                     ; No predecessors!
  br label %merge195, !dbg !528

then207:                                          ; preds = %merge195
  %call210 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !531
  %call211 = call i64 @eprintln(i64 %call121), !dbg !531
  br label %merge209, !dbg !531

else208:                                          ; preds = %merge195
  %call212 = call i64 @conf_scan(i64 %call202, i64 %call121), !dbg !531
  br label %merge209, !dbg !531

merge209:                                         ; preds = %else208, %then207
  %ifval213 = phi i64 [ %call211, %then207 ], [ %call212, %else208 ], !dbg !531
  %i214 = load i64, ptr %i, align 8, !dbg !517, !tbaa !6
  %add215 = add i64 %i214, 1, !dbg !517
  store i64 %add215, ptr %i, align 8, !dbg !517, !tbaa !6
  br label %while.cond112, !dbg !517

then219:                                          ; preds = %while.end114
  %call222 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !517
  %call223 = call i64 @__libc_exit(i64 1), !dbg !517
  br label %merge221, !dbg !517

else220:                                          ; preds = %while.end114
  br label %merge221, !dbg !517

merge221:                                         ; preds = %else220, %then219
  %ifval224 = phi i64 [ %call223, %then219 ], [ 0, %else220 ], !dbg !517
  %load_path225 = load i64, ptr %load_path, align 8, !dbg !517, !tbaa !6
  %call226 = call i64 @strlen(i64 %load_path225), !dbg !517
  %gt227 = icmp sgt i64 %call226, 0, !dbg !517
  %gt.i64228 = zext i1 %gt227 to i64, !dbg !517
  %cond229 = trunc i64 %gt.i64228 to i1, !dbg !517
  br i1 %cond229, label %then230, label %else231, !dbg !517

then230:                                          ; preds = %merge221
  %load_path233 = load i64, ptr %load_path, align 8, !dbg !517, !tbaa !6
  %call234 = call i64 @conf_load_config(i64 %load_path233), !dbg !517
  br label %merge232, !dbg !517

else231:                                          ; preds = %merge221
  br label %merge232, !dbg !517

merge232:                                         ; preds = %else231, %then230
  %ifval235 = phi i64 [ %call234, %then230 ], [ 0, %else231 ], !dbg !517
  store i64 2, ptr %i, align 8, !dbg !533, !tbaa !6
  br label %while.cond236, !dbg !534

while.cond236:                                    ; preds = %merge261, %merge232
  %i239 = load i64, ptr %i, align 8, !dbg !534, !tbaa !6
  %argc240 = load i64, ptr %argc, align 8, !dbg !534, !tbaa !6
  %lt241 = icmp slt i64 %i239, %argc240, !dbg !534
  %lt.i64242 = zext i1 %lt241 to i64, !dbg !534
  %cond243 = trunc i64 %lt.i64242 to i1, !dbg !534
  br i1 %cond243, label %while.body237, label %while.end238, !dbg !534

while.body237:                                    ; preds = %while.cond236
  %i244 = load i64, ptr %i, align 8, !dbg !535, !tbaa !6
  %call245 = call i64 @conf_make_arg(i64 %i244), !dbg !535
  %arg246 = alloca i64, align 8, !dbg !535
  store i64 %call245, ptr %arg246, align 8, !dbg !535
    #dbg_declare(ptr %arg246, !479, !DIExpression(), !536)
  %streq247 = call i64 @str_eq(i64 %call245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !535
  %and.l248 = trunc i64 %streq247 to i1, !dbg !535
  br i1 %and.l248, label %and.rhs249, label %and.merge250, !dbg !535

while.end238:                                     ; preds = %while.cond236
  %mode291 = load i64, ptr %mode, align 8, !dbg !537, !tbaa !6
  %eq292 = icmp eq i64 %mode291, 1, !dbg !537
  %eq.i64293 = zext i1 %eq292 to i64, !dbg !537
  %cond294 = trunc i64 %eq.i64293 to i1, !dbg !537
  br i1 %cond294, label %then295, label %else296, !dbg !537

and.rhs249:                                       ; preds = %while.body237
  %i251 = load i64, ptr %i, align 8, !dbg !535, !tbaa !6
  %add252 = add i64 %i251, 1, !dbg !535
  %argc253 = load i64, ptr %argc, align 8, !dbg !535, !tbaa !6
  %lt254 = icmp slt i64 %add252, %argc253, !dbg !535
  %lt.i64255 = zext i1 %lt254 to i64, !dbg !535
  %and.r256 = trunc i64 %lt.i64255 to i1, !dbg !535
  br label %and.merge250, !dbg !535

and.merge250:                                     ; preds = %and.rhs249, %while.body237
  %and257 = phi i64 [ 0, %while.body237 ], [ %lt.i64255, %and.rhs249 ], !dbg !535
  %cond258 = trunc i64 %and257 to i1, !dbg !535
  br i1 %cond258, label %then259, label %else260, !dbg !535

then259:                                          ; preds = %and.merge250
  %i262 = load i64, ptr %i, align 8, !dbg !538, !tbaa !6
  %add263 = add i64 %i262, 1, !dbg !538
  store i64 %add263, ptr %i, align 8, !dbg !538, !tbaa !6
  %i264 = load i64, ptr %i, align 8, !dbg !538, !tbaa !6
  %call265 = call i64 @conf_make_arg(i64 %i264), !dbg !538
  %call266 = call i64 @conf_enable(i64 %call265), !dbg !538
  br label %merge261, !dbg !538

else260:                                          ; preds = %and.merge250
  %streq267 = call i64 @str_eq(i64 %call245, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !538
  %and.l268 = trunc i64 %streq267 to i1, !dbg !538
  br i1 %and.l268, label %and.rhs269, label %and.merge270, !dbg !538

merge261:                                         ; preds = %merge281, %then259
  %ifval288 = phi i64 [ %call266, %then259 ], [ %ifval287, %merge281 ], !dbg !539
  %i289 = load i64, ptr %i, align 8, !dbg !537, !tbaa !6
  %add290 = add i64 %i289, 1, !dbg !537
  store i64 %add290, ptr %i, align 8, !dbg !537, !tbaa !6
  br label %while.cond236, !dbg !537

and.rhs269:                                       ; preds = %else260
  %i271 = load i64, ptr %i, align 8, !dbg !538, !tbaa !6
  %add272 = add i64 %i271, 1, !dbg !538
  %argc273 = load i64, ptr %argc, align 8, !dbg !538, !tbaa !6
  %lt274 = icmp slt i64 %add272, %argc273, !dbg !538
  %lt.i64275 = zext i1 %lt274 to i64, !dbg !538
  %and.r276 = trunc i64 %lt.i64275 to i1, !dbg !538
  br label %and.merge270, !dbg !538

and.merge270:                                     ; preds = %and.rhs269, %else260
  %and277 = phi i64 [ 0, %else260 ], [ %lt.i64275, %and.rhs269 ], !dbg !538
  %cond278 = trunc i64 %and277 to i1, !dbg !538
  br i1 %cond278, label %then279, label %else280, !dbg !538

then279:                                          ; preds = %and.merge270
  %i282 = load i64, ptr %i, align 8, !dbg !539, !tbaa !6
  %add283 = add i64 %i282, 1, !dbg !539
  store i64 %add283, ptr %i, align 8, !dbg !539, !tbaa !6
  %i284 = load i64, ptr %i, align 8, !dbg !539, !tbaa !6
  %call285 = call i64 @conf_make_arg(i64 %i284), !dbg !539
  %call286 = call i64 @conf_disable(i64 %call285), !dbg !539
  br label %merge281, !dbg !539

else280:                                          ; preds = %and.merge270
  br label %merge281, !dbg !539

merge281:                                         ; preds = %else280, %then279
  %ifval287 = phi i64 [ %call286, %then279 ], [ 0, %else280 ], !dbg !539
  br label %merge261, !dbg !539

then295:                                          ; preds = %while.end238
  %call298 = call i64 @conf_list(), !dbg !537
  br label %merge297, !dbg !537

else296:                                          ; preds = %while.end238
  %mode299 = load i64, ptr %mode, align 8, !dbg !537, !tbaa !6
  %eq300 = icmp eq i64 %mode299, 2, !dbg !537
  %eq.i64301 = zext i1 %eq300 to i64, !dbg !537
  %or.l302 = trunc i64 %eq.i64301 to i1, !dbg !537
  br i1 %or.l302, label %or.merge304, label %or.rhs303, !dbg !537

merge297:                                         ; preds = %merge312, %then295
  %ifval342 = phi i64 [ %call298, %then295 ], [ %ifval341, %merge312 ], !dbg !537
  %do_save343 = load i64, ptr %do_save, align 8, !dbg !537, !tbaa !6
  %and.l344 = trunc i64 %do_save343 to i1, !dbg !537
  br i1 %and.l344, label %and.rhs345, label %and.merge346, !dbg !537

or.rhs303:                                        ; preds = %else296
  %mode305 = load i64, ptr %mode, align 8, !dbg !537, !tbaa !6
  %eq306 = icmp eq i64 %mode305, 3, !dbg !537
  %eq.i64307 = zext i1 %eq306 to i64, !dbg !537
  br label %or.merge304, !dbg !537

or.merge304:                                      ; preds = %or.rhs303, %else296
  %or308 = phi i64 [ 1, %else296 ], [ %eq.i64307, %or.rhs303 ], !dbg !537
  %cond309 = trunc i64 %or308 to i1, !dbg !537
  br i1 %cond309, label %then310, label %else311, !dbg !537

then310:                                          ; preds = %or.merge304
  %do_save313 = load i64, ptr %do_save, align 8, !dbg !537, !tbaa !6
  %cond314 = trunc i64 %do_save313 to i1, !dbg !537
  br i1 %cond314, label %then315, label %else316, !dbg !537

else311:                                          ; preds = %or.merge304
  %has_files330 = load i64, ptr %has_files, align 8, !dbg !537, !tbaa !6
  %not.cmp331 = icmp eq i64 %has_files330, 0, !dbg !537
  %not332 = zext i1 %not.cmp331 to i64, !dbg !537
  %cond333 = trunc i64 %not332 to i1, !dbg !537
  br i1 %cond333, label %then334, label %else335, !dbg !537

merge312:                                         ; preds = %merge336, %merge317
  %ifval341 = phi i64 [ %ifval329, %merge317 ], [ %call340, %merge336 ], !dbg !537
  br label %merge297, !dbg !537

then315:                                          ; preds = %then310
  %save_path318 = load i64, ptr %save_path, align 8, !dbg !537, !tbaa !6
  %call319 = call i64 @conf_save_config(i64 %save_path318), !dbg !537
  %eq320 = icmp eq i64 %call319, 0, !dbg !537
  %eq.i64321 = zext i1 %eq320 to i64, !dbg !537
  %cond322 = trunc i64 %eq.i64321 to i1, !dbg !537
  br i1 %cond322, label %then323, label %else324, !dbg !537

else316:                                          ; preds = %then310
  %call328 = call i64 @conf_list(), !dbg !537
  br label %merge317, !dbg !537

merge317:                                         ; preds = %else316, %merge325
  %ifval329 = phi i64 [ %ifval327, %merge325 ], [ %call328, %else316 ], !dbg !537
  br label %merge312, !dbg !537

then323:                                          ; preds = %then315
  %call326 = call i64 @__libc_exit(i64 1), !dbg !537
  br label %merge325, !dbg !537

else324:                                          ; preds = %then315
  br label %merge325, !dbg !537

merge325:                                         ; preds = %else324, %then323
  %ifval327 = phi i64 [ %call326, %then323 ], [ 0, %else324 ], !dbg !537
  br label %merge317, !dbg !537

then334:                                          ; preds = %else311
  %call337 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !537
  %call338 = call i64 @__libc_exit(i64 1), !dbg !537
  br label %merge336, !dbg !537

else335:                                          ; preds = %else311
  br label %merge336, !dbg !537

merge336:                                         ; preds = %else335, %then334
  %ifval339 = phi i64 [ %call338, %then334 ], [ 0, %else335 ], !dbg !537
  %call340 = call i64 @conf_tui_loop(), !dbg !537
  br label %merge312, !dbg !537

and.rhs345:                                       ; preds = %merge297
  %mode347 = load i64, ptr %mode, align 8, !dbg !537, !tbaa !6
  %ne348 = icmp ne i64 %mode347, 2, !dbg !537
  %ne.i64349 = zext i1 %ne348 to i64, !dbg !537
  %and.r350 = trunc i64 %ne.i64349 to i1, !dbg !537
  br label %and.merge346, !dbg !537

and.merge346:                                     ; preds = %and.rhs345, %merge297
  %and351 = phi i64 [ 0, %merge297 ], [ %ne.i64349, %and.rhs345 ], !dbg !537
  %and.l352 = trunc i64 %and351 to i1, !dbg !537
  br i1 %and.l352, label %and.rhs353, label %and.merge354, !dbg !537

and.rhs353:                                       ; preds = %and.merge346
  %mode355 = load i64, ptr %mode, align 8, !dbg !537, !tbaa !6
  %ne356 = icmp ne i64 %mode355, 3, !dbg !537
  %ne.i64357 = zext i1 %ne356 to i64, !dbg !537
  %and.r358 = trunc i64 %ne.i64357 to i1, !dbg !537
  br label %and.merge354, !dbg !537

and.merge354:                                     ; preds = %and.rhs353, %and.merge346
  %and359 = phi i64 [ 0, %and.merge346 ], [ %ne.i64357, %and.rhs353 ], !dbg !537
  %cond360 = trunc i64 %and359 to i1, !dbg !537
  br i1 %cond360, label %then361, label %else362, !dbg !537

then361:                                          ; preds = %and.merge354
  %save_path364 = load i64, ptr %save_path, align 8, !dbg !537, !tbaa !6
  %call365 = call i64 @conf_save_config(i64 %save_path364), !dbg !537
  %eq366 = icmp eq i64 %call365, 0, !dbg !537
  %eq.i64367 = zext i1 %eq366 to i64, !dbg !537
  %cond368 = trunc i64 %eq.i64367 to i1, !dbg !537
  br i1 %cond368, label %then369, label %else370, !dbg !537

else362:                                          ; preds = %and.merge354
  br label %merge363, !dbg !537

merge363:                                         ; preds = %else362, %merge371
  %ifval374 = phi i64 [ %ifval373, %merge371 ], [ 0, %else362 ], !dbg !537
  ret i64 %ifval374, !dbg !537

then369:                                          ; preds = %then361
  %call372 = call i64 @__libc_exit(i64 1), !dbg !537
  br label %merge371, !dbg !537

else370:                                          ; preds = %then361
  br label %merge371, !dbg !537

merge371:                                         ; preds = %else370, %then369
  %ifval373 = phi i64 [ %call372, %then369 ], [ 0, %else370 ], !dbg !537
  br label %merge363, !dbg !537
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/configure/configure_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 34, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "conf_make_arg", linkageName: "conf_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "cstr", scope: !10, file: !1, line: 38, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "slen", scope: !10, file: !1, line: 39, type: !13)
!15 = !DILocation(line: 38, column: 5, scope: !10)
!16 = !DILocation(line: 38, scope: !10)
!17 = !DILocation(line: 39, column: 5, scope: !10)
!18 = !DILocation(line: 39, scope: !10)
!19 = !DILocation(line: 40, column: 5, scope: !10)
!20 = distinct !DISubprogram(name: "conf_init", linkageName: "conf_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "sz", scope: !20, file: !1, line: 54, type: !13)
!23 = !DILocation(line: 54, column: 5, scope: !20)
!24 = !DILocation(line: 54, scope: !20)
!25 = !DILocation(line: 55, column: 20, scope: !20)
!26 = !DILocation(line: 56, column: 20, scope: !20)
!27 = !DILocation(line: 57, column: 19, scope: !20)
!28 = !DILocation(line: 58, column: 20, scope: !20)
!29 = !DILocation(line: 59, column: 18, scope: !20)
!30 = !DILocation(line: 60, column: 19, scope: !20)
!31 = distinct !DISubprogram(name: "conf_get_name", linkageName: "conf_get_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "raw", scope: !31, file: !1, line: 64, type: !13)
!34 = !DILocation(line: 64, column: 5, scope: !31)
!35 = !DILocation(line: 64, scope: !31)
!36 = !DILocation(line: 65, column: 19, scope: !31)
!37 = !DILocation(line: 66, column: 5, scope: !31)
!38 = distinct !DISubprogram(name: "conf_get_desc", linkageName: "conf_get_desc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "raw", scope: !38, file: !1, line: 70, type: !13)
!41 = !DILocation(line: 70, column: 5, scope: !38)
!42 = !DILocation(line: 70, scope: !38)
!43 = !DILocation(line: 71, column: 19, scope: !38)
!44 = !DILocation(line: 72, column: 5, scope: !38)
!45 = distinct !DISubprogram(name: "conf_get_reqs", linkageName: "conf_get_reqs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "raw", scope: !45, file: !1, line: 76, type: !13)
!48 = !DILocation(line: 76, column: 5, scope: !45)
!49 = !DILocation(line: 76, scope: !45)
!50 = !DILocation(line: 77, column: 19, scope: !45)
!51 = !DILocation(line: 78, column: 5, scope: !45)
!52 = distinct !DISubprogram(name: "conf_read_file", linkageName: "conf_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56, !57}
!54 = !DILocalVariable(name: "fd", scope: !52, file: !1, line: 82, type: !13)
!55 = !DILocalVariable(name: "size", scope: !52, file: !1, line: 84, type: !13)
!56 = !DILocalVariable(name: "buf", scope: !52, file: !1, line: 94, type: !13)
!57 = !DILocalVariable(name: "n", scope: !52, file: !1, line: 99, type: !13)
!58 = !DILocation(line: 82, column: 5, scope: !52)
!59 = !DILocation(line: 82, scope: !52)
!60 = !DILocation(line: 83, column: 17, scope: !52)
!61 = !DILocation(line: 84, column: 5, scope: !52)
!62 = !DILocation(line: 84, scope: !52)
!63 = !DILocation(line: 87, column: 9, scope: !52)
!64 = !DILocation(line: 91, column: 9, scope: !52)
!65 = !DILocation(line: 94, column: 5, scope: !52)
!66 = !DILocation(line: 94, scope: !52)
!67 = !DILocation(line: 97, column: 9, scope: !52)
!68 = !DILocation(line: 99, column: 5, scope: !52)
!69 = !DILocation(line: 99, scope: !52)
!70 = !DILocation(line: 101, column: 17, scope: !52)
!71 = !DILocation(line: 103, column: 5, scope: !52)
!72 = distinct !DISubprogram(name: "conf_substr", linkageName: "conf_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74, !75, !76}
!74 = !DILocalVariable(name: "len", scope: !72, file: !1, line: 108, type: !13)
!75 = !DILocalVariable(name: "buf", scope: !72, file: !1, line: 109, type: !13)
!76 = !DILocalVariable(name: "i", scope: !72, file: !1, line: 111, type: !13)
!77 = !DILocation(line: 107, column: 21, scope: !72)
!78 = !DILocation(line: 108, column: 5, scope: !72)
!79 = !DILocation(line: 108, scope: !72)
!80 = !DILocation(line: 109, column: 5, scope: !72)
!81 = !DILocation(line: 109, scope: !72)
!82 = !DILocation(line: 110, column: 19, scope: !72)
!83 = !DILocation(line: 111, column: 5, scope: !72)
!84 = !DILocation(line: 111, scope: !72)
!85 = !DILocation(line: 112, column: 5, scope: !72)
!86 = !DILocation(line: 114, column: 11, scope: !72)
!87 = !DILocation(line: 117, column: 5, scope: !72)
!88 = distinct !DISubprogram(name: "conf_skip_ws", linkageName: "conf_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "p", scope: !88, file: !1, line: 121, type: !13)
!91 = !DILocalVariable(name: "b", scope: !88, file: !1, line: 123, type: !13)
!92 = !DILocation(line: 121, column: 5, scope: !88)
!93 = !DILocation(line: 121, scope: !88)
!94 = !DILocation(line: 122, column: 5, scope: !88)
!95 = !DILocation(line: 123, column: 9, scope: !88)
!96 = !DILocation(line: 123, scope: !88)
!97 = !DILocation(line: 127, column: 5, scope: !88)
!98 = !DILocation(line: 124, column: 57, scope: !88)
!99 = !DILocation(line: 125, column: 11, scope: !88)
!100 = distinct !DISubprogram(name: "conf_match", linkageName: "conf_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "klen", scope: !100, file: !1, line: 131, type: !13)
!103 = !DILocalVariable(name: "i", scope: !100, file: !1, line: 133, type: !13)
!104 = !DILocation(line: 131, column: 5, scope: !100)
!105 = !DILocation(line: 131, scope: !100)
!106 = !DILocation(line: 132, column: 28, scope: !100)
!107 = !DILocation(line: 133, column: 5, scope: !100)
!108 = !DILocation(line: 133, scope: !100)
!109 = !DILocation(line: 134, column: 5, scope: !100)
!110 = !DILocation(line: 138, column: 5, scope: !100)
!111 = !DILocation(line: 135, column: 62, scope: !100)
!112 = !DILocation(line: 136, column: 11, scope: !100)
!113 = distinct !DISubprogram(name: "conf_in_line_comment", linkageName: "conf_in_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "p", scope: !113, file: !1, line: 142, type: !13)
!116 = !DILocalVariable(name: "b", scope: !113, file: !1, line: 144, type: !13)
!117 = !DILocation(line: 142, column: 5, scope: !113)
!118 = !DILocation(line: 142, scope: !113)
!119 = !DILocation(line: 143, column: 5, scope: !113)
!120 = !DILocation(line: 144, column: 9, scope: !113)
!121 = !DILocation(line: 144, scope: !113)
!122 = !DILocation(line: 151, column: 5, scope: !113)
!123 = !DILocation(line: 145, column: 22, scope: !113)
!124 = !DILocation(line: 147, column: 13, scope: !113)
!125 = !DILocation(line: 149, column: 11, scope: !113)
!126 = distinct !DISubprogram(name: "conf_scan", linkageName: "conf_scan", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149}
!128 = !DILocalVariable(name: "slen", scope: !126, file: !1, line: 155, type: !13)
!129 = !DILocalVariable(name: "pos", scope: !126, file: !1, line: 156, type: !13)
!130 = !DILocalVariable(name: "args_start", scope: !126, file: !1, line: 173, type: !13)
!131 = !DILocalVariable(name: "depth", scope: !126, file: !1, line: 174, type: !13)
!132 = !DILocalVariable(name: "aend", scope: !126, file: !1, line: 175, type: !13)
!133 = !DILocalVariable(name: "b", scope: !126, file: !1, line: 178, type: !13)
!134 = !DILocalVariable(name: "args", scope: !126, file: !1, line: 183, type: !13)
!135 = !DILocalVariable(name: "alen", scope: !126, file: !1, line: 186, type: !13)
!136 = !DILocalVariable(name: "apos", scope: !126, file: !1, line: 187, type: !13)
!137 = !DILocalVariable(name: "name", scope: !126, file: !1, line: 191, type: !13)
!138 = !DILocalVariable(name: "ns", scope: !126, file: !1, line: 193, type: !13)
!139 = !DILocalVariable(name: "ne", scope: !126, file: !1, line: 194, type: !13)
!140 = !DILocalVariable(name: "default_val", scope: !126, file: !1, line: 203, type: !13)
!141 = !DILocalVariable(name: "description", scope: !126, file: !1, line: 204, type: !13)
!142 = !DILocalVariable(name: "requires_text", scope: !126, file: !1, line: 205, type: !13)
!143 = !DILocalVariable(name: "ds", scope: !126, file: !1, line: 236, type: !13)
!144 = !DILocalVariable(name: "de", scope: !126, file: !1, line: 237, type: !13)
!145 = !DILocalVariable(name: "first_req", scope: !126, file: !1, line: 254, type: !13)
!146 = !DILocalVariable(name: "rs", scope: !126, file: !1, line: 264, type: !13)
!147 = !DILocalVariable(name: "re", scope: !126, file: !1, line: 265, type: !13)
!148 = !DILocalVariable(name: "rname", scope: !126, file: !1, line: 270, type: !13)
!149 = !DILocalVariable(name: "idx", scope: !126, file: !1, line: 296, type: !13)
!150 = !DILocation(line: 155, column: 5, scope: !126)
!151 = !DILocation(line: 155, scope: !126)
!152 = !DILocation(line: 156, column: 5, scope: !126)
!153 = !DILocation(line: 156, scope: !126)
!154 = !DILocation(line: 158, column: 5, scope: !126)
!155 = !DILocation(line: 303, column: 24, scope: !126)
!156 = !DILocation(line: 160, column: 17, scope: !126)
!157 = !DILocation(line: 161, column: 13, scope: !126)
!158 = !DILocation(line: 164, column: 17, scope: !126)
!159 = !DILocation(line: 165, column: 13, scope: !126)
!160 = !DILocation(line: 168, column: 17, scope: !126)
!161 = !DILocation(line: 169, column: 13, scope: !126)
!162 = !DILocation(line: 173, column: 9, scope: !126)
!163 = !DILocation(line: 173, scope: !126)
!164 = !DILocation(line: 174, column: 9, scope: !126)
!165 = !DILocation(line: 174, scope: !126)
!166 = !DILocation(line: 175, column: 9, scope: !126)
!167 = !DILocation(line: 175, scope: !126)
!168 = !DILocation(line: 176, column: 9, scope: !126)
!169 = !DILocation(line: 183, column: 9, scope: !126)
!170 = !DILocation(line: 183, scope: !126)
!171 = !DILocation(line: 184, column: 13, scope: !126)
!172 = !DILocation(line: 186, column: 9, scope: !126)
!173 = !DILocation(line: 186, scope: !126)
!174 = !DILocation(line: 187, column: 9, scope: !126)
!175 = !DILocation(line: 187, scope: !126)
!176 = !DILocation(line: 188, column: 14, scope: !126)
!177 = !DILocation(line: 191, column: 9, scope: !126)
!178 = !DILocation(line: 191, scope: !126)
!179 = !DILocation(line: 177, column: 31, scope: !126)
!180 = !DILocation(line: 178, column: 13, scope: !126)
!181 = !DILocation(line: 178, scope: !126)
!182 = !DILocation(line: 179, column: 32, scope: !126)
!183 = !DILocation(line: 180, column: 32, scope: !126)
!184 = !DILocation(line: 181, column: 33, scope: !126)
!185 = !DILocation(line: 193, column: 13, scope: !126)
!186 = !DILocation(line: 193, scope: !126)
!187 = !DILocation(line: 194, column: 13, scope: !126)
!188 = !DILocation(line: 194, scope: !126)
!189 = !DILocation(line: 195, column: 13, scope: !126)
!190 = !DILocation(line: 200, column: 18, scope: !126)
!191 = !DILocation(line: 203, column: 9, scope: !126)
!192 = !DILocation(line: 203, scope: !126)
!193 = !DILocation(line: 204, column: 9, scope: !126)
!194 = !DILocation(line: 204, scope: !126)
!195 = !DILocation(line: 205, column: 9, scope: !126)
!196 = !DILocation(line: 205, scope: !126)
!197 = !DILocation(line: 208, column: 9, scope: !126)
!198 = !DILocation(line: 199, column: 18, scope: !126)
!199 = !DILocation(line: 196, column: 46, scope: !126)
!200 = !DILocation(line: 197, column: 20, scope: !126)
!201 = !DILocation(line: 209, column: 18, scope: !126)
!202 = !DILocation(line: 286, column: 22, scope: !126)
!203 = !DILocation(line: 210, column: 31, scope: !126)
!204 = !DILocation(line: 212, column: 22, scope: !126)
!205 = !DILocation(line: 213, column: 17, scope: !126)
!206 = !DILocation(line: 216, column: 22, scope: !126)
!207 = !DILocation(line: 217, column: 22, scope: !126)
!208 = !DILocation(line: 226, column: 30, scope: !126)
!209 = !DILocation(line: 219, column: 26, scope: !126)
!210 = !DILocation(line: 220, column: 26, scope: !126)
!211 = !DILocation(line: 222, column: 37, scope: !126)
!212 = !DILocation(line: 223, column: 30, scope: !126)
!213 = !DILocation(line: 225, column: 37, scope: !126)
!214 = !DILocation(line: 230, column: 22, scope: !126)
!215 = !DILocation(line: 231, column: 22, scope: !126)
!216 = !DILocation(line: 243, column: 30, scope: !126)
!217 = !DILocation(line: 233, column: 26, scope: !126)
!218 = !DILocation(line: 234, column: 26, scope: !126)
!219 = !DILocation(line: 236, column: 25, scope: !126)
!220 = !DILocation(line: 236, scope: !126)
!221 = !DILocation(line: 237, column: 25, scope: !126)
!222 = !DILocation(line: 237, scope: !126)
!223 = !DILocation(line: 238, column: 25, scope: !126)
!224 = !DILocation(line: 242, column: 37, scope: !126)
!225 = !DILocation(line: 239, column: 58, scope: !126)
!226 = !DILocation(line: 240, column: 32, scope: !126)
!227 = !DILocation(line: 247, column: 22, scope: !126)
!228 = !DILocation(line: 248, column: 22, scope: !126)
!229 = !DILocation(line: 250, column: 26, scope: !126)
!230 = !DILocation(line: 251, column: 26, scope: !126)
!231 = !DILocation(line: 282, column: 47, scope: !126)
!232 = !DILocation(line: 253, column: 30, scope: !126)
!233 = !DILocation(line: 254, column: 25, scope: !126)
!234 = !DILocation(line: 254, scope: !126)
!235 = !DILocation(line: 255, column: 25, scope: !126)
!236 = !DILocation(line: 279, column: 38, scope: !126)
!237 = !DILocation(line: 256, column: 60, scope: !126)
!238 = !DILocation(line: 257, column: 34, scope: !126)
!239 = !DILocation(line: 258, column: 76, scope: !126)
!240 = !DILocation(line: 260, column: 38, scope: !126)
!241 = !DILocation(line: 261, column: 33, scope: !126)
!242 = !DILocation(line: 264, column: 33, scope: !126)
!243 = !DILocation(line: 264, scope: !126)
!244 = !DILocation(line: 265, column: 33, scope: !126)
!245 = !DILocation(line: 265, scope: !126)
!246 = !DILocation(line: 266, column: 33, scope: !126)
!247 = !DILocation(line: 270, column: 33, scope: !126)
!248 = !DILocation(line: 270, scope: !126)
!249 = !DILocation(line: 267, column: 66, scope: !126)
!250 = !DILocation(line: 268, column: 40, scope: !126)
!251 = !DILocation(line: 272, column: 51, scope: !126)
!252 = !DILocation(line: 273, column: 47, scope: !126)
!253 = !DILocation(line: 275, column: 51, scope: !126)
!254 = !DILocation(line: 277, column: 38, scope: !126)
!255 = !DILocation(line: 292, column: 17, scope: !126)
!256 = !DILocation(line: 293, column: 13, scope: !126)
!257 = !DILocation(line: 296, column: 13, scope: !126)
!258 = !DILocation(line: 296, scope: !126)
!259 = distinct !DISubprogram(name: "conf_find_by_name", linkageName: "conf_find_by_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261}
!261 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 309, type: !13)
!262 = !DILocation(line: 309, column: 5, scope: !259)
!263 = !DILocation(line: 309, scope: !259)
!264 = !DILocation(line: 310, column: 5, scope: !259)
!265 = !DILocation(line: 314, column: 5, scope: !259)
!266 = !DILocation(line: 311, column: 39, scope: !259)
!267 = !DILocation(line: 312, column: 11, scope: !259)
!268 = distinct !DISubprogram(name: "conf_load_config", linkageName: "conf_load_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282}
!270 = !DILocalVariable(name: "content", scope: !268, file: !1, line: 318, type: !13)
!271 = !DILocalVariable(name: "slen", scope: !268, file: !1, line: 320, type: !13)
!272 = !DILocalVariable(name: "pos", scope: !268, file: !1, line: 321, type: !13)
!273 = !DILocalVariable(name: "in_features", scope: !268, file: !1, line: 322, type: !13)
!274 = !DILocalVariable(name: "eol", scope: !268, file: !1, line: 326, type: !13)
!275 = !DILocalVariable(name: "line", scope: !268, file: !1, line: 331, type: !13)
!276 = !DILocalVariable(name: "llen", scope: !268, file: !1, line: 334, type: !13)
!277 = !DILocalVariable(name: "eq_pos", scope: !268, file: !1, line: 351, type: !13)
!278 = !DILocalVariable(name: "ke", scope: !268, file: !1, line: 359, type: !13)
!279 = !DILocalVariable(name: "key", scope: !268, file: !1, line: 364, type: !13)
!280 = !DILocalVariable(name: "vs", scope: !268, file: !1, line: 367, type: !13)
!281 = !DILocalVariable(name: "val", scope: !268, file: !1, line: 369, type: !13)
!282 = !DILocalVariable(name: "idx", scope: !268, file: !1, line: 371, type: !13)
!283 = !DILocation(line: 318, column: 5, scope: !268)
!284 = !DILocation(line: 318, scope: !268)
!285 = !DILocation(line: 319, column: 31, scope: !268)
!286 = !DILocation(line: 320, column: 5, scope: !268)
!287 = !DILocation(line: 320, scope: !268)
!288 = !DILocation(line: 321, column: 5, scope: !268)
!289 = !DILocation(line: 321, scope: !268)
!290 = !DILocation(line: 322, column: 5, scope: !268)
!291 = !DILocation(line: 322, scope: !268)
!292 = !DILocation(line: 324, column: 5, scope: !268)
!293 = !DILocation(line: 326, column: 9, scope: !268)
!294 = !DILocation(line: 326, scope: !268)
!295 = !DILocation(line: 327, column: 9, scope: !268)
!296 = !DILocation(line: 371, column: 9, scope: !268)
!297 = !DILocation(line: 331, column: 9, scope: !268)
!298 = !DILocation(line: 331, scope: !268)
!299 = !DILocation(line: 332, column: 13, scope: !268)
!300 = !DILocation(line: 334, column: 9, scope: !268)
!301 = !DILocation(line: 334, scope: !268)
!302 = !DILocation(line: 328, column: 46, scope: !268)
!303 = !DILocation(line: 329, column: 17, scope: !268)
!304 = !DILocation(line: 335, column: 24, scope: !268)
!305 = !DILocation(line: 344, column: 13, scope: !268)
!306 = !DILocation(line: 340, column: 29, scope: !268)
!307 = !DILocation(line: 342, column: 29, scope: !268)
!308 = !DILocation(line: 346, column: 30, scope: !268)
!309 = !DILocation(line: 348, column: 37, scope: !268)
!310 = !DILocation(line: 351, column: 9, scope: !268)
!311 = !DILocation(line: 351, scope: !268)
!312 = !DILocation(line: 352, column: 9, scope: !268)
!313 = !DILocation(line: 354, column: 20, scope: !268)
!314 = !DILocation(line: 353, column: 46, scope: !268)
!315 = !DILocation(line: 356, column: 29, scope: !268)
!316 = !DILocation(line: 359, column: 9, scope: !268)
!317 = !DILocation(line: 359, scope: !268)
!318 = !DILocation(line: 360, column: 9, scope: !268)
!319 = !DILocation(line: 364, column: 9, scope: !268)
!320 = !DILocation(line: 364, scope: !268)
!321 = !DILocation(line: 367, column: 9, scope: !268)
!322 = !DILocation(line: 367, scope: !268)
!323 = !DILocation(line: 368, column: 12, scope: !268)
!324 = !DILocation(line: 369, column: 9, scope: !268)
!325 = !DILocation(line: 369, scope: !268)
!326 = !DILocation(line: 371, scope: !268)
!327 = !DILocation(line: 361, column: 69, scope: !268)
!328 = !DILocation(line: 362, column: 16, scope: !268)
!329 = distinct !DISubprogram(name: "conf_fwrite_str", linkageName: "conf_fwrite_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331}
!331 = !DILocalVariable(name: "len", scope: !329, file: !1, line: 383, type: !13)
!332 = !DILocation(line: 383, column: 5, scope: !329)
!333 = !DILocation(line: 383, scope: !329)
!334 = !DILocation(line: 384, column: 19, scope: !329)
!335 = distinct !DISubprogram(name: "conf_save_config", linkageName: "conf_save_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !336)
!336 = !{!337, !338, !339}
!337 = !DILocalVariable(name: "fp", scope: !335, file: !1, line: 389, type: !13)
!338 = !DILocalVariable(name: "nl", scope: !335, file: !1, line: 394, type: !13)
!339 = !DILocalVariable(name: "i", scope: !335, file: !1, line: 397, type: !13)
!340 = !DILocation(line: 389, column: 5, scope: !335)
!341 = !DILocation(line: 389, scope: !335)
!342 = !DILocation(line: 392, column: 9, scope: !335)
!343 = !DILocation(line: 394, column: 5, scope: !335)
!344 = !DILocation(line: 394, scope: !335)
!345 = !DILocation(line: 397, column: 5, scope: !335)
!346 = !DILocation(line: 397, scope: !335)
!347 = !DILocation(line: 398, column: 5, scope: !335)
!348 = !DILocation(line: 406, column: 11, scope: !335)
!349 = !DILocation(line: 409, column: 5, scope: !335)
!350 = distinct !DISubprogram(name: "conf_resolve_deps", linkageName: "conf_resolve_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !351)
!351 = !{!352, !353, !354, !355, !356, !357}
!352 = !DILocalVariable(name: "reqs", scope: !350, file: !1, line: 412, type: !13)
!353 = !DILocalVariable(name: "rlen", scope: !350, file: !1, line: 413, type: !13)
!354 = !DILocalVariable(name: "pos", scope: !350, file: !1, line: 417, type: !13)
!355 = !DILocalVariable(name: "end", scope: !350, file: !1, line: 419, type: !13)
!356 = !DILocalVariable(name: "dep_name", scope: !350, file: !1, line: 424, type: !13)
!357 = !DILocalVariable(name: "dep_idx", scope: !350, file: !1, line: 425, type: !13)
!358 = !DILocation(line: 412, column: 5, scope: !350)
!359 = !DILocation(line: 412, scope: !350)
!360 = !DILocation(line: 413, column: 5, scope: !350)
!361 = !DILocation(line: 413, scope: !350)
!362 = !DILocation(line: 414, column: 20, scope: !350)
!363 = !DILocation(line: 417, column: 5, scope: !350)
!364 = !DILocation(line: 417, scope: !350)
!365 = !DILocation(line: 418, column: 5, scope: !350)
!366 = !DILocation(line: 419, column: 9, scope: !350)
!367 = !DILocation(line: 419, scope: !350)
!368 = !DILocation(line: 420, column: 9, scope: !350)
!369 = !DILocation(line: 430, column: 13, scope: !350)
!370 = !DILocation(line: 424, column: 9, scope: !350)
!371 = !DILocation(line: 424, scope: !350)
!372 = !DILocation(line: 425, column: 9, scope: !350)
!373 = !DILocation(line: 425, scope: !350)
!374 = !DILocation(line: 421, column: 43, scope: !350)
!375 = !DILocation(line: 422, column: 17, scope: !350)
!376 = distinct !DISubprogram(name: "conf_check_required_by", linkageName: "conf_check_required_by", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !377)
!377 = !{!378, !379, !380, !381, !382, !383, !384, !385}
!378 = !DILocalVariable(name: "name", scope: !376, file: !1, line: 435, type: !13)
!379 = !DILocalVariable(name: "result", scope: !376, file: !1, line: 436, type: !13)
!380 = !DILocalVariable(name: "i", scope: !376, file: !1, line: 437, type: !13)
!381 = !DILocalVariable(name: "reqs", scope: !376, file: !1, line: 440, type: !13)
!382 = !DILocalVariable(name: "rlen", scope: !376, file: !1, line: 441, type: !13)
!383 = !DILocalVariable(name: "pos", scope: !376, file: !1, line: 442, type: !13)
!384 = !DILocalVariable(name: "end", scope: !376, file: !1, line: 444, type: !13)
!385 = !DILocalVariable(name: "dep", scope: !376, file: !1, line: 449, type: !13)
!386 = !DILocation(line: 435, column: 5, scope: !376)
!387 = !DILocation(line: 435, scope: !376)
!388 = !DILocation(line: 436, column: 5, scope: !376)
!389 = !DILocation(line: 436, scope: !376)
!390 = !DILocation(line: 437, column: 5, scope: !376)
!391 = !DILocation(line: 437, scope: !376)
!392 = !DILocation(line: 438, column: 5, scope: !376)
!393 = !DILocation(line: 461, column: 5, scope: !376)
!394 = !DILocation(line: 440, column: 13, scope: !376)
!395 = !DILocation(line: 440, scope: !376)
!396 = !DILocation(line: 441, column: 13, scope: !376)
!397 = !DILocation(line: 441, scope: !376)
!398 = !DILocation(line: 442, column: 13, scope: !376)
!399 = !DILocation(line: 442, scope: !376)
!400 = !DILocation(line: 443, column: 13, scope: !376)
!401 = !DILocation(line: 456, column: 21, scope: !376)
!402 = !DILocation(line: 459, column: 11, scope: !376)
!403 = !DILocation(line: 444, column: 17, scope: !376)
!404 = !DILocation(line: 444, scope: !376)
!405 = !DILocation(line: 445, column: 17, scope: !376)
!406 = !DILocation(line: 449, column: 17, scope: !376)
!407 = !DILocation(line: 449, scope: !376)
!408 = !DILocation(line: 446, column: 51, scope: !376)
!409 = !DILocation(line: 447, column: 25, scope: !376)
!410 = !DILocation(line: 454, column: 28, scope: !376)
!411 = !DILocation(line: 452, column: 32, scope: !376)
!412 = distinct !DISubprogram(name: "conf_get_count", linkageName: "conf_get_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!413 = !DILocation(line: 464, column: 31, scope: !412)
!414 = distinct !DISubprogram(name: "conf_get_cursor", linkageName: "conf_get_cursor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!415 = !DILocation(line: 465, column: 32, scope: !414)
!416 = distinct !DISubprogram(name: "conf_set_cursor", linkageName: "conf_set_cursor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!417 = !DILocation(line: 466, column: 46, scope: !416)
!418 = distinct !DISubprogram(name: "conf_is_dirty", linkageName: "conf_is_dirty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!419 = !DILocation(line: 467, column: 31, scope: !418)
!420 = distinct !DISubprogram(name: "conf_set_dirty", linkageName: "conf_set_dirty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!421 = !DILocation(line: 468, column: 45, scope: !420)
!422 = distinct !DISubprogram(name: "conf_get_enabled", linkageName: "conf_get_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!423 = !DILocation(line: 471, column: 5, scope: !422)
!424 = distinct !DISubprogram(name: "conf_get_default", linkageName: "conf_get_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!425 = !DILocation(line: 475, column: 5, scope: !424)
!426 = distinct !DISubprogram(name: "conf_set_enabled", linkageName: "conf_set_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!427 = distinct !DISubprogram(name: "conf_reset_all_defaults", linkageName: "conf_reset_all_defaults", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !428)
!428 = !{!429}
!429 = !DILocalVariable(name: "i", scope: !427, file: !1, line: 483, type: !13)
!430 = !DILocation(line: 483, column: 5, scope: !427)
!431 = !DILocation(line: 483, scope: !427)
!432 = !DILocation(line: 484, column: 5, scope: !427)
!433 = !DILocation(line: 486, column: 11, scope: !427)
!434 = distinct !DISubprogram(name: "conf_list", linkageName: "conf_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !435)
!435 = !{!436, !437, !438, !439}
!436 = !DILocalVariable(name: "i", scope: !434, file: !1, line: 493, type: !13)
!437 = !DILocalVariable(name: "enabled", scope: !434, file: !1, line: 495, type: !13)
!438 = !DILocalVariable(name: "desc", scope: !434, file: !1, line: 503, type: !13)
!439 = !DILocalVariable(name: "reqs", scope: !434, file: !1, line: 509, type: !13)
!440 = !DILocation(line: 493, column: 5, scope: !434)
!441 = !DILocation(line: 493, scope: !434)
!442 = !DILocation(line: 494, column: 5, scope: !434)
!443 = !DILocation(line: 495, column: 9, scope: !434)
!444 = !DILocation(line: 495, scope: !434)
!445 = !DILocation(line: 517, column: 11, scope: !434)
!446 = !DILocation(line: 503, column: 9, scope: !434)
!447 = !DILocation(line: 503, scope: !434)
!448 = !DILocation(line: 509, column: 9, scope: !434)
!449 = !DILocation(line: 509, scope: !434)
!450 = distinct !DISubprogram(name: "conf_enable", linkageName: "conf_enable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !451)
!451 = !{!452}
!452 = !DILocalVariable(name: "idx", scope: !450, file: !1, line: 524, type: !13)
!453 = !DILocation(line: 524, column: 5, scope: !450)
!454 = !DILocation(line: 524, scope: !450)
!455 = distinct !DISubprogram(name: "conf_disable", linkageName: "conf_disable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !456)
!456 = !{!457, !458}
!457 = !DILocalVariable(name: "idx", scope: !455, file: !1, line: 535, type: !13)
!458 = !DILocalVariable(name: "required_by", scope: !455, file: !1, line: 541, type: !13)
!459 = !DILocation(line: 535, column: 5, scope: !455)
!460 = !DILocation(line: 535, scope: !455)
!461 = !DILocation(line: 541, column: 5, scope: !455)
!462 = !DILocation(line: 541, scope: !455)
!463 = distinct !DISubprogram(name: "conf_print_help", linkageName: "conf_print_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!464 = distinct !DISubprogram(name: "run_configure", linkageName: "run_configure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !465)
!465 = !{!466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !476, !477, !478, !479}
!466 = !DILocalVariable(name: "mode", scope: !464, file: !1, line: 564, type: !13)
!467 = !DILocalVariable(name: "has_files", scope: !464, file: !1, line: 565, type: !13)
!468 = !DILocalVariable(name: "save_path", scope: !464, file: !1, line: 566, type: !13)
!469 = !DILocalVariable(name: "load_path", scope: !464, file: !1, line: 567, type: !13)
!470 = !DILocalVariable(name: "do_save", scope: !464, file: !1, line: 568, type: !13)
!471 = !DILocalVariable(name: "i", scope: !464, file: !1, line: 571, type: !13)
!472 = !DILocalVariable(name: "arg", scope: !464, file: !1, line: 573, type: !13)
!473 = !DILocalVariable(name: "next", scope: !464, file: !1, line: 589, type: !13)
!474 = !DILocalVariable(name: "next", scope: !464, file: !1, line: 598, type: !13)
!475 = !DILocalVariable(name: "arg", scope: !464, file: !1, line: 621, type: !13)
!476 = !DILocalVariable(name: "next", scope: !464, file: !1, line: 629, type: !13)
!477 = !DILocalVariable(name: "file_cstr", scope: !464, file: !1, line: 645, type: !13)
!478 = !DILocalVariable(name: "source", scope: !464, file: !1, line: 646, type: !13)
!479 = !DILocalVariable(name: "arg", scope: !464, file: !1, line: 669, type: !13)
!480 = !DILocation(line: 564, column: 5, scope: !464)
!481 = !DILocation(line: 564, scope: !464)
!482 = !DILocation(line: 565, column: 5, scope: !464)
!483 = !DILocation(line: 565, scope: !464)
!484 = !DILocation(line: 566, column: 5, scope: !464)
!485 = !DILocation(line: 566, scope: !464)
!486 = !DILocation(line: 567, column: 5, scope: !464)
!487 = !DILocation(line: 567, scope: !464)
!488 = !DILocation(line: 568, column: 5, scope: !464)
!489 = !DILocation(line: 568, scope: !464)
!490 = !DILocation(line: 571, column: 5, scope: !464)
!491 = !DILocation(line: 571, scope: !464)
!492 = !DILocation(line: 572, column: 5, scope: !464)
!493 = !DILocation(line: 573, column: 9, scope: !464)
!494 = !DILocation(line: 573, scope: !464)
!495 = !DILocation(line: 607, column: 11, scope: !464)
!496 = !DILocation(line: 576, column: 13, scope: !464)
!497 = !DILocation(line: 579, column: 18, scope: !464)
!498 = !DILocation(line: 605, column: 23, scope: !464)
!499 = !DILocation(line: 581, column: 18, scope: !464)
!500 = !DILocation(line: 582, column: 15, scope: !464)
!501 = !DILocation(line: 584, column: 18, scope: !464)
!502 = !DILocation(line: 585, column: 15, scope: !464)
!503 = !DILocation(line: 587, column: 21, scope: !464)
!504 = !DILocation(line: 592, column: 23, scope: !464)
!505 = !DILocation(line: 589, column: 17, scope: !464)
!506 = !DILocation(line: 589, scope: !464)
!507 = !DILocation(line: 591, column: 31, scope: !464)
!508 = !DILocation(line: 596, column: 23, scope: !464)
!509 = !DILocation(line: 598, column: 17, scope: !464)
!510 = !DILocation(line: 598, scope: !464)
!511 = !DILocation(line: 601, column: 23, scope: !464)
!512 = !DILocation(line: 600, column: 31, scope: !464)
!513 = !DILocation(line: 619, column: 7, scope: !464)
!514 = !DILocation(line: 620, column: 5, scope: !464)
!515 = !DILocation(line: 621, column: 9, scope: !464)
!516 = !DILocation(line: 621, scope: !464)
!517 = !DILocation(line: 653, column: 11, scope: !464)
!518 = !DILocation(line: 623, column: 15, scope: !464)
!519 = !DILocation(line: 624, column: 13, scope: !464)
!520 = !DILocation(line: 635, column: 13, scope: !464)
!521 = !DILocation(line: 629, column: 17, scope: !464)
!522 = !DILocation(line: 629, scope: !464)
!523 = !DILocation(line: 631, column: 23, scope: !464)
!524 = !DILocation(line: 634, column: 15, scope: !464)
!525 = !DILocation(line: 638, column: 15, scope: !464)
!526 = !DILocation(line: 639, column: 13, scope: !464)
!527 = !DILocation(line: 642, column: 15, scope: !464)
!528 = !DILocation(line: 643, column: 13, scope: !464)
!529 = !DILocation(line: 645, column: 9, scope: !464)
!530 = !DILocation(line: 645, scope: !464)
!531 = !DILocation(line: 646, column: 9, scope: !464)
!532 = !DILocation(line: 646, scope: !464)
!533 = !DILocation(line: 667, column: 7, scope: !464)
!534 = !DILocation(line: 668, column: 5, scope: !464)
!535 = !DILocation(line: 669, column: 9, scope: !464)
!536 = !DILocation(line: 669, scope: !464)
!537 = !DILocation(line: 677, column: 11, scope: !464)
!538 = !DILocation(line: 671, column: 15, scope: !464)
!539 = !DILocation(line: 674, column: 15, scope: !464)

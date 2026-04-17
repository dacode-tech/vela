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

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare ptr @fmt_dquote_str()

declare ptr @fmt_lbrace_str()

declare ptr @fmt_rbrace_str()

declare void @__vela_store_byte(ptr, i64, i64)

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
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @feat_make_arg(i32 %0) !dbg !6 {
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

define internal ptr @feat_read_file(i64 %0) !dbg !16 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %path_cstr, align 8, !dbg !15
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !22
  %a.ptr = inttoptr i64 %path_cstr1 to ptr, !dbg !22
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !22
  %p.nat = sext i32 %call to i64, !dbg !22
  %fd = alloca i64, align 8, !dbg !22
  store i64 %p.nat, ptr %fd, align 8, !dbg !22
    #dbg_declare(ptr %fd, !18, !DIExpression(), !23)
  %lt = icmp slt i64 %p.nat, 0, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !25
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !25
  %size = alloca i64, align 8, !dbg !25
  store i64 %call2, ptr %size, align 8, !dbg !25
    #dbg_declare(ptr %size, !19, !DIExpression(), !26)
  %lt3 = icmp slt i64 %call2, 0, !dbg !25
  %lt.i644 = zext i1 %lt3 to i64, !dbg !25
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !25
  br i1 %cond5, label %then6, label %else7, !dbg !25

then6:                                            ; preds = %merge
  %a.i329 = trunc i64 %p.nat to i32, !dbg !25
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !25
  %p.nat11 = sext i32 %call10 to i64, !dbg !25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !27

else7:                                            ; preds = %merge
  br label %merge8, !dbg !27

merge8:                                           ; preds = %else7
  %eq = icmp eq i64 %call2, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond12, label %then13, label %else14, !dbg !27

then13:                                           ; preds = %merge8
  %a.i3216 = trunc i64 %p.nat to i32, !dbg !27
  %call17 = call i32 @__libc_close(i32 %a.i3216), !dbg !27
  %p.nat18 = sext i32 %call17 to i64, !dbg !27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !28

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !28

merge15:                                          ; preds = %else14
  %a.i3219 = trunc i64 %p.nat to i32, !dbg !28
  %call20 = call i64 @__libc_lseek(i32 %a.i3219, i64 0, i32 0), !dbg !28
  %add = add i64 %call2, 1, !dbg !29
  %call21 = call ptr @__vela_page_alloc(i64 %add), !dbg !29
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !29
  %buf = alloca i64, align 8, !dbg !29
  store i64 %r.nat, ptr %buf, align 8, !dbg !29
    #dbg_declare(ptr %buf, !20, !DIExpression(), !30)
  %eq22 = icmp eq i64 %r.nat, 0, !dbg !29
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !29
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !29
  br i1 %cond24, label %then25, label %else26, !dbg !29

then25:                                           ; preds = %merge15
  %a.i3228 = trunc i64 %p.nat to i32, !dbg !29
  %call29 = call i32 @__libc_close(i32 %a.i3228), !dbg !29
  %p.nat30 = sext i32 %call29 to i64, !dbg !29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !31

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !31

merge27:                                          ; preds = %else26
  %a.i3231 = trunc i64 %p.nat to i32, !dbg !32
  %a.ptr32 = inttoptr i64 %r.nat to ptr, !dbg !32
  %call33 = call i64 @__libc_read(i32 %a.i3231, ptr %a.ptr32, i64 %call2), !dbg !32
  %n = alloca i64, align 8, !dbg !32
  store i64 %call33, ptr %n, align 8, !dbg !32
    #dbg_declare(ptr %n, !21, !DIExpression(), !33)
  %a.i3234 = trunc i64 %p.nat to i32, !dbg !32
  %call35 = call i32 @__libc_close(i32 %a.i3234), !dbg !32
  %p.nat36 = sext i32 %call35 to i64, !dbg !32
  %le = icmp sle i64 %call33, 0, !dbg !32
  %le.i64 = zext i1 %le to i64, !dbg !32
  %cond37 = trunc i64 %le.i64 to i1, !dbg !32
  br i1 %cond37, label %then38, label %else39, !dbg !32

then38:                                           ; preds = %merge27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !34

else39:                                           ; preds = %merge27
  br label %merge40, !dbg !34

merge40:                                          ; preds = %else39
  %a.ptr41 = inttoptr i64 %r.nat to ptr, !dbg !34
  call void @__vela_store_byte(ptr %a.ptr41, i64 %call33, i64 0), !dbg !34
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %call33), !dbg !35
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

define internal i64 @feat_skip_ws(ptr %0, i64 %1, i64 %2) !dbg !36 {
entry:
  %source = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %source, align 8, !dbg !35
  %pos = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %pos, align 8, !dbg !35
  %len = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %len, align 8, !dbg !35
  %p = alloca i64, align 8, !dbg !40
  %pos1 = load i64, ptr %pos, align 8, !dbg !40
  store i64 %pos1, ptr %p, align 8, !dbg !40
    #dbg_declare(ptr %p, !38, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !42
  %len3 = load i64, ptr %len, align 8, !dbg !42
  %lt = icmp slt i64 %p2, %len3, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %source4 = load ptr, ptr %source, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %source4 to i64, !dbg !43
  %p5 = load i64, ptr %p, align 8, !dbg !43
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %call = call i64 @byte_at(ptr %a.ptr, i64 %p5), !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %b, align 8, !dbg !43
    #dbg_declare(ptr %b, !39, !DIExpression(), !44)
  %ne = icmp ne i64 %call, 32, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %and.l = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !43

while.end:                                        ; preds = %then, %while.cond
  %p24 = load i64, ptr %p, align 8, !dbg !45
  ret i64 %p24, !dbg !45

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %call, 9, !dbg !43
  %ne.i647 = zext i1 %ne6 to i64, !dbg !43
  %and.r = trunc i64 %ne.i647 to i1, !dbg !43
  br label %and.merge, !dbg !43

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !43
  %and.l8 = trunc i64 %and to i1, !dbg !43
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !43

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %call, 10, !dbg !43
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !43
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !43
  br label %and.merge10, !dbg !43

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !43
  %and.l15 = trunc i64 %and14 to i1, !dbg !43
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !43

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %call, 13, !dbg !43
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !43
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !43
  br label %and.merge17, !dbg !43

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !43
  %cond22 = trunc i64 %and21 to i1, !dbg !43
  br i1 %cond22, label %then, label %else, !dbg !43

then:                                             ; preds = %and.merge17
  br label %while.end, !dbg !46

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !46
  %p23 = load i64, ptr %p, align 8, !dbg !47
  %add = add i64 %p23, 1, !dbg !47
  store i64 %add, ptr %p, align 8, !dbg !47
  br label %while.cond, !dbg !47

post.break:                                       ; No predecessors!
  br label %merge, !dbg !46
}

define internal i1 @feat_match(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !48 {
entry:
  %source = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %source, align 8, !dbg !45
  %pos = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %pos, align 8, !dbg !45
  %keyword = alloca ptr, align 8, !dbg !45
  store ptr %2, ptr %keyword, align 8, !dbg !45
  %slen = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %slen, align 8, !dbg !45
  %keyword1 = load ptr, ptr %keyword, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %keyword1 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %call = call i64 @strlen(ptr %a.ptr), !dbg !52
  %klen = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %klen, align 8, !dbg !52
    #dbg_declare(ptr %klen, !50, !DIExpression(), !53)
  %pos2 = load i64, ptr %pos, align 8, !dbg !52
  %add = add i64 %pos2, %call, !dbg !52
  %slen3 = load i64, ptr %slen, align 8, !dbg !52
  %gt = icmp sgt i64 %add, %slen3, !dbg !52
  %gt.i64 = zext i1 %gt to i64, !dbg !52
  %cond = trunc i64 %gt.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i1 false, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55
    #dbg_declare(ptr %i, !51, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge21, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !57
  %lt = icmp slt i64 %i4, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond5, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %source6 = load ptr, ptr %source, align 8, !dbg !57
  %v.i647 = ptrtoint ptr %source6 to i64, !dbg !57
  %pos8 = load i64, ptr %pos, align 8, !dbg !57
  %i9 = load i64, ptr %i, align 8, !dbg !57
  %add10 = add i64 %pos8, %i9, !dbg !57
  %a.ptr11 = inttoptr i64 %v.i647 to ptr, !dbg !57
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %add10), !dbg !57
  %keyword13 = load ptr, ptr %keyword, align 8, !dbg !57
  %v.i6414 = ptrtoint ptr %keyword13 to i64, !dbg !57
  %i15 = load i64, ptr %i, align 8, !dbg !57
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !57
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !57
  %ne = icmp ne i64 %call12, %call17, !dbg !57
  %ne.i64 = zext i1 %ne to i64, !dbg !57
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !57
  br i1 %cond18, label %then19, label %else20, !dbg !57

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !58

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !59

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !59

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !60
  %add23 = add i64 %i22, 1, !dbg !60
  store i64 %add23, ptr %i, align 8, !dbg !60
  br label %while.cond, !dbg !60
}

define internal ptr @feat_substr(ptr %0, i64 %1, i64 %2) !dbg !61 {
entry:
  %source = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %source, align 8, !dbg !58
  %from = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %from, align 8, !dbg !58
  %to = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %to, align 8, !dbg !58
  %to1 = load i64, ptr %to, align 8, !dbg !58
  %from2 = load i64, ptr %from, align 8, !dbg !58
  %le = icmp sle i64 %to1, %from2, !dbg !58
  %le.i64 = zext i1 %le to i64, !dbg !58
  %cond = trunc i64 %le.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %to3 = load i64, ptr %to, align 8, !dbg !67
  %from4 = load i64, ptr %from, align 8, !dbg !67
  %sub = sub i64 %to3, %from4, !dbg !67
  %len = alloca i64, align 8, !dbg !67
  store i64 %sub, ptr %len, align 8, !dbg !67
    #dbg_declare(ptr %len, !63, !DIExpression(), !68)
  %add = add i64 %sub, 1, !dbg !69
  %call = call ptr @__vela_page_alloc(i64 %add), !dbg !69
  %r.nat = ptrtoint ptr %call to i64, !dbg !69
  %buf = alloca i64, align 8, !dbg !69
  store i64 %r.nat, ptr %buf, align 8, !dbg !69
    #dbg_declare(ptr %buf, !64, !DIExpression(), !70)
  %eq = icmp eq i64 %r.nat, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond5, label %then6, label %else7, !dbg !69

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !71

else7:                                            ; preds = %merge
  br label %merge8, !dbg !71

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !72
  store i64 0, ptr %i, align 8, !dbg !72
    #dbg_declare(ptr %i, !65, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %while.body, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !74
  %lt = icmp slt i64 %i9, %sub, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond10, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !74
  %source12 = load ptr, ptr %source, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %source12 to i64, !dbg !74
  %from13 = load i64, ptr %from, align 8, !dbg !74
  %i14 = load i64, ptr %i, align 8, !dbg !74
  %add15 = add i64 %from13, %i14, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %call16 = call i64 @byte_at(ptr %a.ptr, i64 %add15), !dbg !74
  %a.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !74
  call void @__vela_store_byte(ptr %a.ptr17, i64 %i11, i64 %call16), !dbg !74
  %i18 = load i64, ptr %i, align 8, !dbg !75
  %add19 = add i64 %i18, 1, !dbg !75
  store i64 %add19, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !75

while.end:                                        ; preds = %while.cond
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !75
  call void @__vela_store_byte(ptr %a.ptr20, i64 %sub, i64 0), !dbg !75
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %sub), !dbg !76
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76
}

define internal void @print_feature_text(ptr %0, i1 %1, ptr %2, ptr %3, ptr %4) !dbg !77 {
entry:
  %name = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %name, align 8, !dbg !76
  %default_val = alloca i64, align 8, !dbg !76
  %p.nat = zext i1 %1 to i64, !dbg !76
  store i64 %p.nat, ptr %default_val, align 8, !dbg !76
  %desc = alloca ptr, align 8, !dbg !76
  store ptr %2, ptr %desc, align 8, !dbg !76
  %req = alloca ptr, align 8, !dbg !76
  store ptr %3, ptr %req, align 8, !dbg !76
  %file_path = alloca ptr, align 8, !dbg !76
  store ptr %4, ptr %file_path, align 8, !dbg !76
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %name1 = load ptr, ptr %name, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !76
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !76
  call void @print(ptr %a.ptr), !dbg !76
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %default_val2 = load i64, ptr %default_val, align 8, !dbg !76
  %cond = trunc i64 %default_val2 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !76
  br label %merge, !dbg !76

else:                                             ; preds = %entry
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !76
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !76
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %file_path3 = load ptr, ptr %file_path, align 8, !dbg !76
  %v.i644 = ptrtoint ptr %file_path3 to i64, !dbg !76
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !76
  %call = call i64 @strlen(ptr %a.ptr5), !dbg !76
  %gt = icmp sgt i64 %call, 0, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !76
  br i1 %cond6, label %then7, label %else8, !dbg !76

then7:                                            ; preds = %merge
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %file_path10 = load ptr, ptr %file_path, align 8, !dbg !76
  %v.i6411 = ptrtoint ptr %file_path10 to i64, !dbg !76
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !76
  call void @print(ptr %a.ptr12), !dbg !76
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !76
  br label %merge9, !dbg !76

else8:                                            ; preds = %merge
  br label %merge9, !dbg !76

merge9:                                           ; preds = %else8, %then7
  %ifval13 = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !76
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %desc14 = load ptr, ptr %desc, align 8, !dbg !76
  %v.i6415 = ptrtoint ptr %desc14 to i64, !dbg !76
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !76
  %call17 = call i64 @strlen(ptr %a.ptr16), !dbg !76
  %gt18 = icmp sgt i64 %call17, 0, !dbg !76
  %gt.i6419 = zext i1 %gt18 to i64, !dbg !76
  %cond20 = trunc i64 %gt.i6419 to i1, !dbg !76
  br i1 %cond20, label %then21, label %else22, !dbg !76

then21:                                           ; preds = %merge9
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %desc24 = load ptr, ptr %desc, align 8, !dbg !76
  %v.i6425 = ptrtoint ptr %desc24 to i64, !dbg !76
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !76
  call void @println(ptr %a.ptr26), !dbg !76
  br label %merge23, !dbg !76

else22:                                           ; preds = %merge9
  br label %merge23, !dbg !76

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ 0, %then21 ], [ 0, %else22 ], !dbg !76
  %req28 = load ptr, ptr %req, align 8, !dbg !76
  %v.i6429 = ptrtoint ptr %req28 to i64, !dbg !76
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !76
  %call31 = call i64 @strlen(ptr %a.ptr30), !dbg !76
  %gt32 = icmp sgt i64 %call31, 0, !dbg !76
  %gt.i6433 = zext i1 %gt32 to i64, !dbg !76
  %cond34 = trunc i64 %gt.i6433 to i1, !dbg !76
  br i1 %cond34, label %then35, label %else36, !dbg !76

then35:                                           ; preds = %merge23
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %req38 = load ptr, ptr %req, align 8, !dbg !76
  %v.i6439 = ptrtoint ptr %req38 to i64, !dbg !76
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !76
  call void @println(ptr %a.ptr40), !dbg !76
  br label %merge37, !dbg !76

else36:                                           ; preds = %merge23
  br label %merge37, !dbg !76

merge37:                                          ; preds = %else36, %then35
  %ifval41 = phi i64 [ 0, %then35 ], [ 0, %else36 ], !dbg !76
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !76
  ret void, !dbg !76
}

define internal void @print_feature_json(ptr %0, i1 %1, ptr %2, ptr %3, ptr %4) !dbg !78 {
entry:
  %name = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %name, align 8, !dbg !76
  %default_val = alloca i64, align 8, !dbg !76
  %p.nat = zext i1 %1 to i64, !dbg !76
  store i64 %p.nat, ptr %default_val, align 8, !dbg !76
  %desc = alloca ptr, align 8, !dbg !76
  store ptr %2, ptr %desc, align 8, !dbg !76
  %req_json = alloca ptr, align 8, !dbg !76
  store ptr %3, ptr %req_json, align 8, !dbg !76
  %file_path = alloca ptr, align 8, !dbg !76
  store ptr %4, ptr %file_path, align 8, !dbg !76
  %call = call ptr @fmt_dquote_str(), !dbg !84
  %r.nat = ptrtoint ptr %call to i64, !dbg !84
  %dq = alloca i64, align 8, !dbg !84
  store i64 %r.nat, ptr %dq, align 8, !dbg !84
    #dbg_declare(ptr %dq, !80, !DIExpression(), !85)
  %call1 = call ptr @fmt_lbrace_str(), !dbg !86
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !86
  %lb = alloca i64, align 8, !dbg !86
  store i64 %r.nat2, ptr %lb, align 8, !dbg !86
    #dbg_declare(ptr %lb, !81, !DIExpression(), !87)
  %call3 = call ptr @fmt_rbrace_str(), !dbg !88
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !88
  %rb = alloca i64, align 8, !dbg !88
  store i64 %r.nat4, ptr %rb, align 8, !dbg !88
    #dbg_declare(ptr %rb, !82, !DIExpression(), !89)
  %out = alloca ptr, align 8, !dbg !90
  %a.ptr = inttoptr i64 %r.nat2 to ptr, !dbg !90
  %call5 = call ptr @scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !90
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !90
  store i64 %r.nat6, ptr %out, align 8, !dbg !90
    #dbg_declare(ptr %out, !83, !DIExpression(), !91)
  %out7 = load ptr, ptr %out, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %out7 to i64, !dbg !92
  %a.ptr8 = inttoptr i64 %v.i64 to ptr, !dbg !92
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !92
  %call10 = call ptr @scat(ptr %a.ptr8, ptr %a.ptr9), !dbg !92
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !92
  store i64 %r.nat11, ptr %out, align 8, !dbg !92
  %out12 = load ptr, ptr %out, align 8, !dbg !93
  %v.i6413 = ptrtoint ptr %out12 to i64, !dbg !93
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !93
  %call15 = call ptr @scat(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !93
  store i64 %r.nat16, ptr %out, align 8, !dbg !93
  %out17 = load ptr, ptr %out, align 8, !dbg !94
  %v.i6418 = ptrtoint ptr %out17 to i64, !dbg !94
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !94
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !94
  %call21 = call ptr @scat(ptr %a.ptr19, ptr %a.ptr20), !dbg !94
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !94
  store i64 %r.nat22, ptr %out, align 8, !dbg !94
  %out23 = load ptr, ptr %out, align 8, !dbg !95
  %v.i6424 = ptrtoint ptr %out23 to i64, !dbg !95
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !95
  %call26 = call ptr @scat(ptr %a.ptr25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !95
  store i64 %r.nat27, ptr %out, align 8, !dbg !95
  %out28 = load ptr, ptr %out, align 8, !dbg !96
  %v.i6429 = ptrtoint ptr %out28 to i64, !dbg !96
  %a.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !96
  %a.ptr31 = inttoptr i64 %r.nat to ptr, !dbg !96
  %call32 = call ptr @scat(ptr %a.ptr30, ptr %a.ptr31), !dbg !96
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !96
  store i64 %r.nat33, ptr %out, align 8, !dbg !96
  %out34 = load ptr, ptr %out, align 8, !dbg !97
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !97
  %name36 = load ptr, ptr %name, align 8, !dbg !97
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !97
  %a.ptr38 = inttoptr i64 %v.i6435 to ptr, !dbg !97
  %a.ptr39 = inttoptr i64 %v.i6437 to ptr, !dbg !97
  %call40 = call ptr @scat(ptr %a.ptr38, ptr %a.ptr39), !dbg !97
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !97
  store i64 %r.nat41, ptr %out, align 8, !dbg !97
  %out42 = load ptr, ptr %out, align 8, !dbg !98
  %v.i6443 = ptrtoint ptr %out42 to i64, !dbg !98
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !98
  %a.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !98
  %call46 = call ptr @scat(ptr %a.ptr44, ptr %a.ptr45), !dbg !98
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !98
  store i64 %r.nat47, ptr %out, align 8, !dbg !98
  %out48 = load ptr, ptr %out, align 8, !dbg !99
  %v.i6449 = ptrtoint ptr %out48 to i64, !dbg !99
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !99
  %call51 = call ptr @scat(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !99
  store i64 %r.nat52, ptr %out, align 8, !dbg !99
  %out53 = load ptr, ptr %out, align 8, !dbg !100
  %v.i6454 = ptrtoint ptr %out53 to i64, !dbg !100
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !100
  %a.ptr56 = inttoptr i64 %r.nat to ptr, !dbg !100
  %call57 = call ptr @scat(ptr %a.ptr55, ptr %a.ptr56), !dbg !100
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !100
  store i64 %r.nat58, ptr %out, align 8, !dbg !100
  %out59 = load ptr, ptr %out, align 8, !dbg !101
  %v.i6460 = ptrtoint ptr %out59 to i64, !dbg !101
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !101
  %call62 = call ptr @scat(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !101
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !101
  store i64 %r.nat63, ptr %out, align 8, !dbg !101
  %out64 = load ptr, ptr %out, align 8, !dbg !102
  %v.i6465 = ptrtoint ptr %out64 to i64, !dbg !102
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !102
  %a.ptr67 = inttoptr i64 %r.nat to ptr, !dbg !102
  %call68 = call ptr @scat(ptr %a.ptr66, ptr %a.ptr67), !dbg !102
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !102
  store i64 %r.nat69, ptr %out, align 8, !dbg !102
  %out70 = load ptr, ptr %out, align 8, !dbg !103
  %v.i6471 = ptrtoint ptr %out70 to i64, !dbg !103
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !103
  %call73 = call ptr @scat(ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !103
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !103
  store i64 %r.nat74, ptr %out, align 8, !dbg !103
  %default_val75 = load i64, ptr %default_val, align 8, !dbg !103
  %cond = trunc i64 %default_val75 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  %out76 = load ptr, ptr %out, align 8, !dbg !104
  %v.i6477 = ptrtoint ptr %out76 to i64, !dbg !104
  %a.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !104
  %call79 = call ptr @scat(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !104
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !104
  store i64 %r.nat80, ptr %out, align 8, !dbg !104
  br label %merge, !dbg !104

else:                                             ; preds = %entry
  %out81 = load ptr, ptr %out, align 8, !dbg !105
  %v.i6482 = ptrtoint ptr %out81 to i64, !dbg !105
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !105
  %call84 = call ptr @scat(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !105
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !105
  store i64 %r.nat85, ptr %out, align 8, !dbg !105
  br label %merge, !dbg !105

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat80, %then ], [ %r.nat85, %else ], !dbg !105
  %out86 = load ptr, ptr %out, align 8, !dbg !106
  %v.i6487 = ptrtoint ptr %out86 to i64, !dbg !106
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !106
  %call89 = call ptr @scat(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !106
  %r.nat90 = ptrtoint ptr %call89 to i64, !dbg !106
  store i64 %r.nat90, ptr %out, align 8, !dbg !106
  %out91 = load ptr, ptr %out, align 8, !dbg !107
  %v.i6492 = ptrtoint ptr %out91 to i64, !dbg !107
  %a.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !107
  %a.ptr94 = inttoptr i64 %r.nat to ptr, !dbg !107
  %call95 = call ptr @scat(ptr %a.ptr93, ptr %a.ptr94), !dbg !107
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !107
  store i64 %r.nat96, ptr %out, align 8, !dbg !107
  %out97 = load ptr, ptr %out, align 8, !dbg !108
  %v.i6498 = ptrtoint ptr %out97 to i64, !dbg !108
  %a.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !108
  %call100 = call ptr @scat(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %r.nat101 = ptrtoint ptr %call100 to i64, !dbg !108
  store i64 %r.nat101, ptr %out, align 8, !dbg !108
  %out102 = load ptr, ptr %out, align 8, !dbg !109
  %v.i64103 = ptrtoint ptr %out102 to i64, !dbg !109
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !109
  %a.ptr105 = inttoptr i64 %r.nat to ptr, !dbg !109
  %call106 = call ptr @scat(ptr %a.ptr104, ptr %a.ptr105), !dbg !109
  %r.nat107 = ptrtoint ptr %call106 to i64, !dbg !109
  store i64 %r.nat107, ptr %out, align 8, !dbg !109
  %out108 = load ptr, ptr %out, align 8, !dbg !110
  %v.i64109 = ptrtoint ptr %out108 to i64, !dbg !110
  %a.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !110
  %call111 = call ptr @scat(ptr %a.ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !110
  %r.nat112 = ptrtoint ptr %call111 to i64, !dbg !110
  store i64 %r.nat112, ptr %out, align 8, !dbg !110
  %out113 = load ptr, ptr %out, align 8, !dbg !111
  %v.i64114 = ptrtoint ptr %out113 to i64, !dbg !111
  %a.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !111
  %a.ptr116 = inttoptr i64 %r.nat to ptr, !dbg !111
  %call117 = call ptr @scat(ptr %a.ptr115, ptr %a.ptr116), !dbg !111
  %r.nat118 = ptrtoint ptr %call117 to i64, !dbg !111
  store i64 %r.nat118, ptr %out, align 8, !dbg !111
  %out119 = load ptr, ptr %out, align 8, !dbg !112
  %v.i64120 = ptrtoint ptr %out119 to i64, !dbg !112
  %desc121 = load ptr, ptr %desc, align 8, !dbg !112
  %v.i64122 = ptrtoint ptr %desc121 to i64, !dbg !112
  %a.ptr123 = inttoptr i64 %v.i64120 to ptr, !dbg !112
  %a.ptr124 = inttoptr i64 %v.i64122 to ptr, !dbg !112
  %call125 = call ptr @scat(ptr %a.ptr123, ptr %a.ptr124), !dbg !112
  %r.nat126 = ptrtoint ptr %call125 to i64, !dbg !112
  store i64 %r.nat126, ptr %out, align 8, !dbg !112
  %out127 = load ptr, ptr %out, align 8, !dbg !113
  %v.i64128 = ptrtoint ptr %out127 to i64, !dbg !113
  %a.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !113
  %a.ptr130 = inttoptr i64 %r.nat to ptr, !dbg !113
  %call131 = call ptr @scat(ptr %a.ptr129, ptr %a.ptr130), !dbg !113
  %r.nat132 = ptrtoint ptr %call131 to i64, !dbg !113
  store i64 %r.nat132, ptr %out, align 8, !dbg !113
  %out133 = load ptr, ptr %out, align 8, !dbg !114
  %v.i64134 = ptrtoint ptr %out133 to i64, !dbg !114
  %a.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !114
  %call136 = call ptr @scat(ptr %a.ptr135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat137 = ptrtoint ptr %call136 to i64, !dbg !114
  store i64 %r.nat137, ptr %out, align 8, !dbg !114
  %out138 = load ptr, ptr %out, align 8, !dbg !115
  %v.i64139 = ptrtoint ptr %out138 to i64, !dbg !115
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !115
  %a.ptr141 = inttoptr i64 %r.nat to ptr, !dbg !115
  %call142 = call ptr @scat(ptr %a.ptr140, ptr %a.ptr141), !dbg !115
  %r.nat143 = ptrtoint ptr %call142 to i64, !dbg !115
  store i64 %r.nat143, ptr %out, align 8, !dbg !115
  %out144 = load ptr, ptr %out, align 8, !dbg !116
  %v.i64145 = ptrtoint ptr %out144 to i64, !dbg !116
  %a.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !116
  %call147 = call ptr @scat(ptr %a.ptr146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %r.nat148 = ptrtoint ptr %call147 to i64, !dbg !116
  store i64 %r.nat148, ptr %out, align 8, !dbg !116
  %out149 = load ptr, ptr %out, align 8, !dbg !117
  %v.i64150 = ptrtoint ptr %out149 to i64, !dbg !117
  %a.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !117
  %a.ptr152 = inttoptr i64 %r.nat to ptr, !dbg !117
  %call153 = call ptr @scat(ptr %a.ptr151, ptr %a.ptr152), !dbg !117
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !117
  store i64 %r.nat154, ptr %out, align 8, !dbg !117
  %out155 = load ptr, ptr %out, align 8, !dbg !118
  %v.i64156 = ptrtoint ptr %out155 to i64, !dbg !118
  %a.ptr157 = inttoptr i64 %v.i64156 to ptr, !dbg !118
  %call158 = call ptr @scat(ptr %a.ptr157, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %r.nat159 = ptrtoint ptr %call158 to i64, !dbg !118
  store i64 %r.nat159, ptr %out, align 8, !dbg !118
  %out160 = load ptr, ptr %out, align 8, !dbg !119
  %v.i64161 = ptrtoint ptr %out160 to i64, !dbg !119
  %req_json162 = load ptr, ptr %req_json, align 8, !dbg !119
  %v.i64163 = ptrtoint ptr %req_json162 to i64, !dbg !119
  %a.ptr164 = inttoptr i64 %v.i64161 to ptr, !dbg !119
  %a.ptr165 = inttoptr i64 %v.i64163 to ptr, !dbg !119
  %call166 = call ptr @scat(ptr %a.ptr164, ptr %a.ptr165), !dbg !119
  %r.nat167 = ptrtoint ptr %call166 to i64, !dbg !119
  store i64 %r.nat167, ptr %out, align 8, !dbg !119
  %out168 = load ptr, ptr %out, align 8, !dbg !120
  %v.i64169 = ptrtoint ptr %out168 to i64, !dbg !120
  %a.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !120
  %call171 = call ptr @scat(ptr %a.ptr170, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !120
  %r.nat172 = ptrtoint ptr %call171 to i64, !dbg !120
  store i64 %r.nat172, ptr %out, align 8, !dbg !120
  %out173 = load ptr, ptr %out, align 8, !dbg !121
  %v.i64174 = ptrtoint ptr %out173 to i64, !dbg !121
  %a.ptr175 = inttoptr i64 %v.i64174 to ptr, !dbg !121
  %a.ptr176 = inttoptr i64 %r.nat to ptr, !dbg !121
  %call177 = call ptr @scat(ptr %a.ptr175, ptr %a.ptr176), !dbg !121
  %r.nat178 = ptrtoint ptr %call177 to i64, !dbg !121
  store i64 %r.nat178, ptr %out, align 8, !dbg !121
  %out179 = load ptr, ptr %out, align 8, !dbg !122
  %v.i64180 = ptrtoint ptr %out179 to i64, !dbg !122
  %a.ptr181 = inttoptr i64 %v.i64180 to ptr, !dbg !122
  %call182 = call ptr @scat(ptr %a.ptr181, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %r.nat183 = ptrtoint ptr %call182 to i64, !dbg !122
  store i64 %r.nat183, ptr %out, align 8, !dbg !122
  %out184 = load ptr, ptr %out, align 8, !dbg !123
  %v.i64185 = ptrtoint ptr %out184 to i64, !dbg !123
  %a.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !123
  %a.ptr187 = inttoptr i64 %r.nat to ptr, !dbg !123
  %call188 = call ptr @scat(ptr %a.ptr186, ptr %a.ptr187), !dbg !123
  %r.nat189 = ptrtoint ptr %call188 to i64, !dbg !123
  store i64 %r.nat189, ptr %out, align 8, !dbg !123
  %out190 = load ptr, ptr %out, align 8, !dbg !124
  %v.i64191 = ptrtoint ptr %out190 to i64, !dbg !124
  %a.ptr192 = inttoptr i64 %v.i64191 to ptr, !dbg !124
  %call193 = call ptr @scat(ptr %a.ptr192, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %r.nat194 = ptrtoint ptr %call193 to i64, !dbg !124
  store i64 %r.nat194, ptr %out, align 8, !dbg !124
  %out195 = load ptr, ptr %out, align 8, !dbg !125
  %v.i64196 = ptrtoint ptr %out195 to i64, !dbg !125
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !125
  %a.ptr198 = inttoptr i64 %r.nat to ptr, !dbg !125
  %call199 = call ptr @scat(ptr %a.ptr197, ptr %a.ptr198), !dbg !125
  %r.nat200 = ptrtoint ptr %call199 to i64, !dbg !125
  store i64 %r.nat200, ptr %out, align 8, !dbg !125
  %out201 = load ptr, ptr %out, align 8, !dbg !126
  %v.i64202 = ptrtoint ptr %out201 to i64, !dbg !126
  %file_path203 = load ptr, ptr %file_path, align 8, !dbg !126
  %v.i64204 = ptrtoint ptr %file_path203 to i64, !dbg !126
  %a.ptr205 = inttoptr i64 %v.i64202 to ptr, !dbg !126
  %a.ptr206 = inttoptr i64 %v.i64204 to ptr, !dbg !126
  %call207 = call ptr @scat(ptr %a.ptr205, ptr %a.ptr206), !dbg !126
  %r.nat208 = ptrtoint ptr %call207 to i64, !dbg !126
  store i64 %r.nat208, ptr %out, align 8, !dbg !126
  %out209 = load ptr, ptr %out, align 8, !dbg !127
  %v.i64210 = ptrtoint ptr %out209 to i64, !dbg !127
  %a.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !127
  %a.ptr212 = inttoptr i64 %r.nat to ptr, !dbg !127
  %call213 = call ptr @scat(ptr %a.ptr211, ptr %a.ptr212), !dbg !127
  %r.nat214 = ptrtoint ptr %call213 to i64, !dbg !127
  store i64 %r.nat214, ptr %out, align 8, !dbg !127
  %out215 = load ptr, ptr %out, align 8, !dbg !128
  %v.i64216 = ptrtoint ptr %out215 to i64, !dbg !128
  %a.ptr217 = inttoptr i64 %v.i64216 to ptr, !dbg !128
  %a.ptr218 = inttoptr i64 %r.nat4 to ptr, !dbg !128
  %call219 = call ptr @scat(ptr %a.ptr217, ptr %a.ptr218), !dbg !128
  %r.nat220 = ptrtoint ptr %call219 to i64, !dbg !128
  store i64 %r.nat220, ptr %out, align 8, !dbg !128
  %out221 = load ptr, ptr %out, align 8, !dbg !128
  %v.i64222 = ptrtoint ptr %out221 to i64, !dbg !128
  %a.ptr223 = inttoptr i64 %v.i64222 to ptr, !dbg !128
  call void @print(ptr %a.ptr223), !dbg !128
  ret void, !dbg !128
}

define internal i1 @feat_in_line_comment(ptr %0, i64 %1) !dbg !129 {
entry:
  %source = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %source, align 8, !dbg !128
  %pos = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %pos, align 8, !dbg !128
  %p = alloca i64, align 8, !dbg !133
  %pos1 = load i64, ptr %pos, align 8, !dbg !133
  %sub = sub i64 %pos1, 1, !dbg !133
  store i64 %sub, ptr %p, align 8, !dbg !133
    #dbg_declare(ptr %p, !131, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge26, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !135
  %ge = icmp sge i64 %p2, 0, !dbg !135
  %ge.i64 = zext i1 %ge to i64, !dbg !135
  %cond = trunc i64 %ge.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %source3 = load ptr, ptr %source, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %source3 to i64, !dbg !136
  %p4 = load i64, ptr %p, align 8, !dbg !136
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %call = call i64 @byte_at(ptr %a.ptr, i64 %p4), !dbg !136
  %b = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %b, align 8, !dbg !136
    #dbg_declare(ptr %b, !132, !DIExpression(), !137)
  %eq = icmp eq i64 %call, 10, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond5, label %then, label %else, !dbg !136

while.end:                                        ; preds = %then, %while.cond
  ret i1 false, !dbg !138

then:                                             ; preds = %while.body
  br label %while.end, !dbg !139

else:                                             ; preds = %while.body
  br label %merge, !dbg !139

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !139
  %eq6 = icmp eq i64 %call, 47, !dbg !139
  %eq.i647 = zext i1 %eq6 to i64, !dbg !139
  %and.l = trunc i64 %eq.i647 to i1, !dbg !139
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !139

post.break:                                       ; No predecessors!
  br label %merge, !dbg !139

and.rhs:                                          ; preds = %merge
  %p8 = load i64, ptr %p, align 8, !dbg !139
  %add = add i64 %p8, 1, !dbg !139
  %pos9 = load i64, ptr %pos, align 8, !dbg !139
  %lt = icmp slt i64 %add, %pos9, !dbg !139
  %lt.i64 = zext i1 %lt to i64, !dbg !139
  %and.r = trunc i64 %lt.i64 to i1, !dbg !139
  br label %and.merge, !dbg !139

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %lt.i64, %and.rhs ], !dbg !139
  %and.l10 = trunc i64 %and to i1, !dbg !139
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !139

and.rhs11:                                        ; preds = %and.merge
  %source13 = load ptr, ptr %source, align 8, !dbg !139
  %v.i6414 = ptrtoint ptr %source13 to i64, !dbg !139
  %p15 = load i64, ptr %p, align 8, !dbg !139
  %add16 = add i64 %p15, 1, !dbg !139
  %a.ptr17 = inttoptr i64 %v.i6414 to ptr, !dbg !139
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %add16), !dbg !139
  %eq19 = icmp eq i64 %call18, 47, !dbg !139
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !139
  %and.r21 = trunc i64 %eq.i6420 to i1, !dbg !139
  br label %and.merge12, !dbg !139

and.merge12:                                      ; preds = %and.rhs11, %and.merge
  %and22 = phi i64 [ 0, %and.merge ], [ %eq.i6420, %and.rhs11 ], !dbg !139
  %cond23 = trunc i64 %and22 to i1, !dbg !139
  br i1 %cond23, label %then24, label %else25, !dbg !139

then24:                                           ; preds = %and.merge12
  ret i1 true, !dbg !140

else25:                                           ; preds = %and.merge12
  br label %merge26, !dbg !140

merge26:                                          ; preds = %else25
  %p27 = load i64, ptr %p, align 8, !dbg !141
  %sub28 = sub i64 %p27, 1, !dbg !141
  store i64 %sub28, ptr %p, align 8, !dbg !141
  br label %while.cond, !dbg !141
}

define internal i64 @scan_and_print(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !142 {
entry:
  %source = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %source, align 8, !dbg !138
  %file_path = alloca ptr, align 8, !dbg !138
  store ptr %1, ptr %file_path, align 8, !dbg !138
  %format = alloca i64, align 8, !dbg !138
  store i64 %2, ptr %format, align 8, !dbg !138
  %offset = alloca i64, align 8, !dbg !138
  store i64 %3, ptr %offset, align 8, !dbg !138
  %source1 = load ptr, ptr %source, align 8, !dbg !169
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !169
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !169
  %call = call i64 @strlen(ptr %a.ptr), !dbg !169
  %slen = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %slen, align 8, !dbg !169
    #dbg_declare(ptr %slen, !144, !DIExpression(), !170)
  %pos = alloca i64, align 8, !dbg !171
  store i64 0, ptr %pos, align 8, !dbg !171
    #dbg_declare(ptr %pos, !145, !DIExpression(), !172)
  %count = alloca i64, align 8, !dbg !173
  store i64 0, ptr %count, align 8, !dbg !173
    #dbg_declare(ptr %count, !146, !DIExpression(), !174)
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %merge517, %then31, %then17, %then, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !175
  %lt = icmp slt i64 %pos2, %call, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  %source3 = load ptr, ptr %source, align 8, !dbg !175
  %v.i644 = ptrtoint ptr %source3 to i64, !dbg !175
  %pos5 = load i64, ptr %pos, align 8, !dbg !175
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !175
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %pos5), !dbg !175
  %ne = icmp ne i64 %call7, 64, !dbg !175
  %ne.i64 = zext i1 %ne to i64, !dbg !175
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !175
  br i1 %cond8, label %then, label %else, !dbg !175

while.end:                                        ; preds = %while.cond
  %count555 = load i64, ptr %count, align 8, !dbg !176
  ret i64 %count555, !dbg !176

then:                                             ; preds = %while.body
  %pos9 = load i64, ptr %pos, align 8, !dbg !177
  %add = add i64 %pos9, 1, !dbg !177
  store i64 %add, ptr %pos, align 8, !dbg !177
  br label %while.cond, !dbg !178

else:                                             ; preds = %while.body
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !178
  %source10 = load ptr, ptr %source, align 8, !dbg !178
  %v.i6411 = ptrtoint ptr %source10 to i64, !dbg !178
  %pos12 = load i64, ptr %pos, align 8, !dbg !178
  %add13 = add i64 %pos12, 1, !dbg !178
  %a.ptr14 = inttoptr i64 %v.i6411 to ptr, !dbg !178
  %call15 = call i1 @feat_match(ptr %a.ptr14, i64 %add13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i64 %call), !dbg !178
  %p.nat = zext i1 %call15 to i64, !dbg !178
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !178
  %not = zext i1 %not.cmp to i64, !dbg !178
  %cond16 = trunc i64 %not to i1, !dbg !178
  br i1 %cond16, label %then17, label %else18, !dbg !178

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !178

then17:                                           ; preds = %merge
  %pos20 = load i64, ptr %pos, align 8, !dbg !179
  %add21 = add i64 %pos20, 1, !dbg !179
  store i64 %add21, ptr %pos, align 8, !dbg !179
  br label %while.cond, !dbg !180

else18:                                           ; preds = %merge
  br label %merge19, !dbg !180

merge19:                                          ; preds = %else18, %post.cont22
  %ifval23 = phi i64 [ 0, %post.cont22 ], [ 0, %else18 ], !dbg !180
  %source24 = load ptr, ptr %source, align 8, !dbg !180
  %v.i6425 = ptrtoint ptr %source24 to i64, !dbg !180
  %pos26 = load i64, ptr %pos, align 8, !dbg !180
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !180
  %call28 = call i1 @feat_in_line_comment(ptr %a.ptr27, i64 %pos26), !dbg !180
  %p.nat29 = zext i1 %call28 to i64, !dbg !180
  %cond30 = trunc i64 %p.nat29 to i1, !dbg !180
  br i1 %cond30, label %then31, label %else32, !dbg !180

post.cont22:                                      ; No predecessors!
  br label %merge19, !dbg !180

then31:                                           ; preds = %merge19
  %pos34 = load i64, ptr %pos, align 8, !dbg !181
  %add35 = add i64 %pos34, 1, !dbg !181
  store i64 %add35, ptr %pos, align 8, !dbg !181
  br label %while.cond, !dbg !182

else32:                                           ; preds = %merge19
  br label %merge33, !dbg !182

merge33:                                          ; preds = %else32, %post.cont36
  %ifval37 = phi i64 [ 0, %post.cont36 ], [ 0, %else32 ], !dbg !182
  %pos38 = load i64, ptr %pos, align 8, !dbg !183
  %add39 = add i64 %pos38, 9, !dbg !183
  %args_start = alloca i64, align 8, !dbg !183
  store i64 %add39, ptr %args_start, align 8, !dbg !183
    #dbg_declare(ptr %args_start, !147, !DIExpression(), !184)
  %depth = alloca i64, align 8, !dbg !185
  store i64 1, ptr %depth, align 8, !dbg !185
    #dbg_declare(ptr %depth, !148, !DIExpression(), !186)
  %aend = alloca i64, align 8, !dbg !187
  store i64 0, ptr %aend, align 8, !dbg !187
    #dbg_declare(ptr %aend, !149, !DIExpression(), !188)
  store i64 %add39, ptr %aend, align 8, !dbg !189
  br label %while.cond40, !dbg !190

post.cont36:                                      ; No predecessors!
  br label %merge33, !dbg !182

while.cond40:                                     ; preds = %merge77, %merge33
  %depth43 = load i64, ptr %depth, align 8, !dbg !190
  %gt = icmp sgt i64 %depth43, 0, !dbg !190
  %gt.i64 = zext i1 %gt to i64, !dbg !190
  %cond44 = trunc i64 %gt.i64 to i1, !dbg !190
  br i1 %cond44, label %while.body41, label %while.end42, !dbg !190

while.body41:                                     ; preds = %while.cond40
  %aend45 = load i64, ptr %aend, align 8, !dbg !190
  %ge = icmp sge i64 %aend45, %call, !dbg !190
  %ge.i64 = zext i1 %ge to i64, !dbg !190
  %cond46 = trunc i64 %ge.i64 to i1, !dbg !190
  br i1 %cond46, label %then47, label %else48, !dbg !190

while.end42:                                      ; preds = %then47, %while.cond40
  %source81 = load ptr, ptr %source, align 8, !dbg !191
  %v.i6482 = ptrtoint ptr %source81 to i64, !dbg !191
  %aend83 = load i64, ptr %aend, align 8, !dbg !191
  %a.ptr84 = inttoptr i64 %v.i6482 to ptr, !dbg !191
  %call85 = call ptr @feat_substr(ptr %a.ptr84, i64 %add39, i64 %aend83), !dbg !191
  %r.nat = ptrtoint ptr %call85 to i64, !dbg !191
  %args = alloca i64, align 8, !dbg !191
  store i64 %r.nat, ptr %args, align 8, !dbg !191
    #dbg_declare(ptr %args, !151, !DIExpression(), !192)
  %aend86 = load i64, ptr %aend, align 8, !dbg !193
  %add87 = add i64 %aend86, 1, !dbg !193
  store i64 %add87, ptr %pos, align 8, !dbg !193
  %a.ptr88 = inttoptr i64 %r.nat to ptr, !dbg !194
  %call89 = call i64 @strlen(ptr %a.ptr88), !dbg !194
  %alen = alloca i64, align 8, !dbg !194
  store i64 %call89, ptr %alen, align 8, !dbg !194
    #dbg_declare(ptr %alen, !152, !DIExpression(), !195)
  %apos = alloca i64, align 8, !dbg !196
  store i64 0, ptr %apos, align 8, !dbg !196
    #dbg_declare(ptr %apos, !153, !DIExpression(), !197)
  %apos90 = load i64, ptr %apos, align 8, !dbg !198
  %a.ptr91 = inttoptr i64 %r.nat to ptr, !dbg !198
  %call92 = call i64 @feat_skip_ws(ptr %a.ptr91, i64 %apos90, i64 %call89), !dbg !198
  store i64 %call92, ptr %apos, align 8, !dbg !198
  %name = alloca ptr, align 8, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !199
    #dbg_declare(ptr %name, !154, !DIExpression(), !200)
  %apos93 = load i64, ptr %apos, align 8, !dbg !199
  %lt94 = icmp slt i64 %apos93, %call89, !dbg !199
  %lt.i6495 = zext i1 %lt94 to i64, !dbg !199
  %and.l = trunc i64 %lt.i6495 to i1, !dbg !199
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !199

then47:                                           ; preds = %while.body41
  br label %while.end42, !dbg !201

else48:                                           ; preds = %while.body41
  br label %merge49, !dbg !201

merge49:                                          ; preds = %else48, %post.break
  %ifval50 = phi i64 [ 0, %post.break ], [ 0, %else48 ], !dbg !201
  %source51 = load ptr, ptr %source, align 8, !dbg !202
  %v.i6452 = ptrtoint ptr %source51 to i64, !dbg !202
  %aend53 = load i64, ptr %aend, align 8, !dbg !202
  %a.ptr54 = inttoptr i64 %v.i6452 to ptr, !dbg !202
  %call55 = call i64 @byte_at(ptr %a.ptr54, i64 %aend53), !dbg !202
  %b = alloca i64, align 8, !dbg !202
  store i64 %call55, ptr %b, align 8, !dbg !202
    #dbg_declare(ptr %b, !150, !DIExpression(), !203)
  %eq = icmp eq i64 %call55, 40, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond56 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond56, label %then57, label %else58, !dbg !202

post.break:                                       ; No predecessors!
  br label %merge49, !dbg !201

then57:                                           ; preds = %merge49
  %depth60 = load i64, ptr %depth, align 8, !dbg !204
  %add61 = add i64 %depth60, 1, !dbg !204
  store i64 %add61, ptr %depth, align 8, !dbg !204
  br label %merge59, !dbg !204

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !204

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !204
  %eq63 = icmp eq i64 %call55, 41, !dbg !204
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !204
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !204
  br i1 %cond65, label %then66, label %else67, !dbg !204

then66:                                           ; preds = %merge59
  %depth69 = load i64, ptr %depth, align 8, !dbg !205
  %sub = sub i64 %depth69, 1, !dbg !205
  store i64 %sub, ptr %depth, align 8, !dbg !205
  br label %merge68, !dbg !205

else67:                                           ; preds = %merge59
  br label %merge68, !dbg !205

merge68:                                          ; preds = %else67, %then66
  %ifval70 = phi i64 [ %sub, %then66 ], [ 0, %else67 ], !dbg !205
  %depth71 = load i64, ptr %depth, align 8, !dbg !205
  %gt72 = icmp sgt i64 %depth71, 0, !dbg !205
  %gt.i6473 = zext i1 %gt72 to i64, !dbg !205
  %cond74 = trunc i64 %gt.i6473 to i1, !dbg !205
  br i1 %cond74, label %then75, label %else76, !dbg !205

then75:                                           ; preds = %merge68
  %aend78 = load i64, ptr %aend, align 8, !dbg !206
  %add79 = add i64 %aend78, 1, !dbg !206
  store i64 %add79, ptr %aend, align 8, !dbg !206
  br label %merge77, !dbg !206

else76:                                           ; preds = %merge68
  br label %merge77, !dbg !206

merge77:                                          ; preds = %else76, %then75
  %ifval80 = phi i64 [ %add79, %then75 ], [ 0, %else76 ], !dbg !206
  br label %while.cond40, !dbg !206

and.rhs:                                          ; preds = %while.end42
  %apos96 = load i64, ptr %apos, align 8, !dbg !199
  %a.ptr97 = inttoptr i64 %r.nat to ptr, !dbg !199
  %call98 = call i64 @byte_at(ptr %a.ptr97, i64 %apos96), !dbg !199
  %eq99 = icmp eq i64 %call98, 34, !dbg !199
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !199
  %and.r = trunc i64 %eq.i64100 to i1, !dbg !199
  br label %and.merge, !dbg !199

and.merge:                                        ; preds = %and.rhs, %while.end42
  %and = phi i64 [ 0, %while.end42 ], [ %eq.i64100, %and.rhs ], !dbg !199
  %cond101 = trunc i64 %and to i1, !dbg !199
  br i1 %cond101, label %then102, label %else103, !dbg !199

then102:                                          ; preds = %and.merge
  %apos105 = load i64, ptr %apos, align 8, !dbg !207
  %add106 = add i64 %apos105, 1, !dbg !207
  %ns = alloca i64, align 8, !dbg !207
  store i64 %add106, ptr %ns, align 8, !dbg !207
    #dbg_declare(ptr %ns, !155, !DIExpression(), !208)
  %ne107 = alloca i64, align 8, !dbg !209
  store i64 %add106, ptr %ne107, align 8, !dbg !209
    #dbg_declare(ptr %ne107, !156, !DIExpression(), !210)
  br label %while.cond108, !dbg !211

else103:                                          ; preds = %and.merge
  br label %merge104, !dbg !212

merge104:                                         ; preds = %else103, %while.end110
  %ifval134 = phi i64 [ %add133, %while.end110 ], [ 0, %else103 ], !dbg !212
  %default_val = alloca i64, align 8, !dbg !213
  store i64 0, ptr %default_val, align 8, !dbg !213
    #dbg_declare(ptr %default_val, !157, !DIExpression(), !214)
  %description = alloca ptr, align 8, !dbg !215
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !215
    #dbg_declare(ptr %description, !158, !DIExpression(), !216)
  %requires_text = alloca ptr, align 8, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %requires_text, align 8, !dbg !217
    #dbg_declare(ptr %requires_text, !159, !DIExpression(), !218)
  %requires_json = alloca ptr, align 8, !dbg !219
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %requires_json, align 8, !dbg !219
    #dbg_declare(ptr %requires_json, !160, !DIExpression(), !220)
  br label %while.cond135, !dbg !221

while.cond108:                                    ; preds = %merge123, %then102
  %ne111 = load i64, ptr %ne107, align 8, !dbg !211
  %lt112 = icmp slt i64 %ne111, %call89, !dbg !211
  %lt.i64113 = zext i1 %lt112 to i64, !dbg !211
  %cond114 = trunc i64 %lt.i64113 to i1, !dbg !211
  br i1 %cond114, label %while.body109, label %while.end110, !dbg !211

while.body109:                                    ; preds = %while.cond108
  %ne115 = load i64, ptr %ne107, align 8, !dbg !211
  %a.ptr116 = inttoptr i64 %r.nat to ptr, !dbg !211
  %call117 = call i64 @byte_at(ptr %a.ptr116, i64 %ne115), !dbg !211
  %eq118 = icmp eq i64 %call117, 34, !dbg !211
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !211
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !211
  br i1 %cond120, label %then121, label %else122, !dbg !211

while.end110:                                     ; preds = %then121, %while.cond108
  %ne128 = load i64, ptr %ne107, align 8, !dbg !222
  %a.ptr129 = inttoptr i64 %r.nat to ptr, !dbg !222
  %call130 = call ptr @feat_substr(ptr %a.ptr129, i64 %add106, i64 %ne128), !dbg !222
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !222
  store i64 %r.nat131, ptr %name, align 8, !dbg !222
  %ne132 = load i64, ptr %ne107, align 8, !dbg !212
  %add133 = add i64 %ne132, 1, !dbg !212
  store i64 %add133, ptr %apos, align 8, !dbg !212
  br label %merge104, !dbg !212

then121:                                          ; preds = %while.body109
  br label %while.end110, !dbg !223

else122:                                          ; preds = %while.body109
  br label %merge123, !dbg !223

merge123:                                         ; preds = %else122, %post.break124
  %ifval125 = phi i64 [ 0, %post.break124 ], [ 0, %else122 ], !dbg !223
  %ne126 = load i64, ptr %ne107, align 8, !dbg !224
  %add127 = add i64 %ne126, 1, !dbg !224
  store i64 %add127, ptr %ne107, align 8, !dbg !224
  br label %while.cond108, !dbg !224

post.break124:                                    ; No predecessors!
  br label %merge123, !dbg !223

while.cond135:                                    ; preds = %merge174, %then160, %merge104
  %apos138 = load i64, ptr %apos, align 8, !dbg !221
  %lt139 = icmp slt i64 %apos138, %call89, !dbg !221
  %lt.i64140 = zext i1 %lt139 to i64, !dbg !221
  %cond141 = trunc i64 %lt.i64140 to i1, !dbg !221
  br i1 %cond141, label %while.body136, label %while.end137, !dbg !221

while.body136:                                    ; preds = %while.cond135
  %apos142 = load i64, ptr %apos, align 8, !dbg !225
  %a.ptr143 = inttoptr i64 %r.nat to ptr, !dbg !225
  %call144 = call i64 @feat_skip_ws(ptr %a.ptr143, i64 %apos142, i64 %call89), !dbg !225
  store i64 %call144, ptr %apos, align 8, !dbg !225
  %apos145 = load i64, ptr %apos, align 8, !dbg !225
  %ge146 = icmp sge i64 %apos145, %call89, !dbg !225
  %ge.i64147 = zext i1 %ge146 to i64, !dbg !225
  %cond148 = trunc i64 %ge.i64147 to i1, !dbg !225
  br i1 %cond148, label %then149, label %else150, !dbg !225

while.end137:                                     ; preds = %then149, %while.cond135
  %offset508 = load i64, ptr %offset, align 8, !dbg !226
  %count509 = load i64, ptr %count, align 8, !dbg !226
  %add510 = add i64 %offset508, %count509, !dbg !226
  %idx = alloca i64, align 8, !dbg !226
  store i64 %add510, ptr %idx, align 8, !dbg !226
    #dbg_declare(ptr %idx, !168, !DIExpression(), !227)
  %format511 = load i64, ptr %format, align 8, !dbg !226
  %eq512 = icmp eq i64 %format511, 1, !dbg !226
  %eq.i64513 = zext i1 %eq512 to i64, !dbg !226
  %cond514 = trunc i64 %eq.i64513 to i1, !dbg !226
  br i1 %cond514, label %then515, label %else516, !dbg !226

then149:                                          ; preds = %while.body136
  br label %while.end137, !dbg !228

else150:                                          ; preds = %while.body136
  br label %merge151, !dbg !228

merge151:                                         ; preds = %else150, %post.break152
  %ifval153 = phi i64 [ 0, %post.break152 ], [ 0, %else150 ], !dbg !228
  %apos154 = load i64, ptr %apos, align 8, !dbg !228
  %a.ptr155 = inttoptr i64 %r.nat to ptr, !dbg !228
  %call156 = call i64 @byte_at(ptr %a.ptr155, i64 %apos154), !dbg !228
  %eq157 = icmp eq i64 %call156, 44, !dbg !228
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !228
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !228
  br i1 %cond159, label %then160, label %else161, !dbg !228

post.break152:                                    ; No predecessors!
  br label %merge151, !dbg !228

then160:                                          ; preds = %merge151
  %apos163 = load i64, ptr %apos, align 8, !dbg !229
  %add164 = add i64 %apos163, 1, !dbg !229
  store i64 %add164, ptr %apos, align 8, !dbg !229
  br label %while.cond135, !dbg !230

else161:                                          ; preds = %merge151
  br label %merge162, !dbg !230

merge162:                                         ; preds = %else161, %post.cont165
  %ifval166 = phi i64 [ 0, %post.cont165 ], [ 0, %else161 ], !dbg !230
  %apos167 = load i64, ptr %apos, align 8, !dbg !230
  %a.ptr168 = inttoptr i64 %r.nat to ptr, !dbg !230
  %call169 = call i1 @feat_match(ptr %a.ptr168, i64 %apos167, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !230
  %p.nat170 = zext i1 %call169 to i64, !dbg !230
  %cond171 = trunc i64 %p.nat170 to i1, !dbg !230
  br i1 %cond171, label %then172, label %else173, !dbg !230

post.cont165:                                     ; No predecessors!
  br label %merge162, !dbg !230

then172:                                          ; preds = %merge162
  %apos175 = load i64, ptr %apos, align 8, !dbg !231
  %add176 = add i64 %apos175, 7, !dbg !231
  store i64 %add176, ptr %apos, align 8, !dbg !231
  %apos177 = load i64, ptr %apos, align 8, !dbg !232
  %a.ptr178 = inttoptr i64 %r.nat to ptr, !dbg !232
  %call179 = call i64 @feat_skip_ws(ptr %a.ptr178, i64 %apos177, i64 %call89), !dbg !232
  store i64 %call179, ptr %apos, align 8, !dbg !232
  %apos180 = load i64, ptr %apos, align 8, !dbg !232
  %lt181 = icmp slt i64 %apos180, %call89, !dbg !232
  %lt.i64182 = zext i1 %lt181 to i64, !dbg !232
  %and.l183 = trunc i64 %lt.i64182 to i1, !dbg !232
  br i1 %and.l183, label %and.rhs184, label %and.merge185, !dbg !232

else173:                                          ; preds = %merge162
  %apos225 = load i64, ptr %apos, align 8, !dbg !233
  %a.ptr226 = inttoptr i64 %r.nat to ptr, !dbg !233
  %call227 = call i1 @feat_match(ptr %a.ptr226, i64 %apos225, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !233
  %p.nat228 = zext i1 %call227 to i64, !dbg !233
  %cond229 = trunc i64 %p.nat228 to i1, !dbg !233
  br i1 %cond229, label %then230, label %else231, !dbg !233

merge174:                                         ; preds = %merge232, %merge196
  %ifval507 = phi i64 [ %ifval224, %merge196 ], [ %ifval506, %merge232 ], !dbg !234
  br label %while.cond135, !dbg !234

and.rhs184:                                       ; preds = %then172
  %apos186 = load i64, ptr %apos, align 8, !dbg !232
  %a.ptr187 = inttoptr i64 %r.nat to ptr, !dbg !232
  %call188 = call i64 @byte_at(ptr %a.ptr187, i64 %apos186), !dbg !232
  %eq189 = icmp eq i64 %call188, 61, !dbg !232
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !232
  %and.r191 = trunc i64 %eq.i64190 to i1, !dbg !232
  br label %and.merge185, !dbg !232

and.merge185:                                     ; preds = %and.rhs184, %then172
  %and192 = phi i64 [ 0, %then172 ], [ %eq.i64190, %and.rhs184 ], !dbg !232
  %cond193 = trunc i64 %and192 to i1, !dbg !232
  br i1 %cond193, label %then194, label %else195, !dbg !232

then194:                                          ; preds = %and.merge185
  %apos197 = load i64, ptr %apos, align 8, !dbg !235
  %add198 = add i64 %apos197, 1, !dbg !235
  store i64 %add198, ptr %apos, align 8, !dbg !235
  %apos199 = load i64, ptr %apos, align 8, !dbg !236
  %a.ptr200 = inttoptr i64 %r.nat to ptr, !dbg !236
  %call201 = call i64 @feat_skip_ws(ptr %a.ptr200, i64 %apos199, i64 %call89), !dbg !236
  store i64 %call201, ptr %apos, align 8, !dbg !236
  %apos202 = load i64, ptr %apos, align 8, !dbg !236
  %a.ptr203 = inttoptr i64 %r.nat to ptr, !dbg !236
  %call204 = call i1 @feat_match(ptr %a.ptr203, i64 %apos202, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !236
  %p.nat205 = zext i1 %call204 to i64, !dbg !236
  %cond206 = trunc i64 %p.nat205 to i1, !dbg !236
  br i1 %cond206, label %then207, label %else208, !dbg !236

else195:                                          ; preds = %and.merge185
  br label %merge196, !dbg !233

merge196:                                         ; preds = %else195, %merge209
  %ifval224 = phi i64 [ %ifval223, %merge209 ], [ 0, %else195 ], !dbg !233
  br label %merge174, !dbg !233

then207:                                          ; preds = %then194
  store i64 1, ptr %default_val, align 8, !dbg !237
  %apos210 = load i64, ptr %apos, align 8, !dbg !238
  %add211 = add i64 %apos210, 4, !dbg !238
  store i64 %add211, ptr %apos, align 8, !dbg !238
  br label %merge209, !dbg !238

else208:                                          ; preds = %then194
  %apos212 = load i64, ptr %apos, align 8, !dbg !238
  %a.ptr213 = inttoptr i64 %r.nat to ptr, !dbg !238
  %call214 = call i1 @feat_match(ptr %a.ptr213, i64 %apos212, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !238
  %p.nat215 = zext i1 %call214 to i64, !dbg !238
  %cond216 = trunc i64 %p.nat215 to i1, !dbg !238
  br i1 %cond216, label %then217, label %else218, !dbg !238

merge209:                                         ; preds = %merge219, %then207
  %ifval223 = phi i64 [ %add211, %then207 ], [ %ifval222, %merge219 ], !dbg !233
  br label %merge196, !dbg !233

then217:                                          ; preds = %else208
  store i64 0, ptr %default_val, align 8, !dbg !239
  %apos220 = load i64, ptr %apos, align 8, !dbg !233
  %add221 = add i64 %apos220, 5, !dbg !233
  store i64 %add221, ptr %apos, align 8, !dbg !233
  br label %merge219, !dbg !233

else218:                                          ; preds = %else208
  br label %merge219, !dbg !233

merge219:                                         ; preds = %else218, %then217
  %ifval222 = phi i64 [ %add221, %then217 ], [ 0, %else218 ], !dbg !233
  br label %merge209, !dbg !233

then230:                                          ; preds = %else173
  %apos233 = load i64, ptr %apos, align 8, !dbg !240
  %add234 = add i64 %apos233, 4, !dbg !240
  store i64 %add234, ptr %apos, align 8, !dbg !240
  %apos235 = load i64, ptr %apos, align 8, !dbg !241
  %a.ptr236 = inttoptr i64 %r.nat to ptr, !dbg !241
  %call237 = call i64 @feat_skip_ws(ptr %a.ptr236, i64 %apos235, i64 %call89), !dbg !241
  store i64 %call237, ptr %apos, align 8, !dbg !241
  %apos238 = load i64, ptr %apos, align 8, !dbg !241
  %lt239 = icmp slt i64 %apos238, %call89, !dbg !241
  %lt.i64240 = zext i1 %lt239 to i64, !dbg !241
  %and.l241 = trunc i64 %lt.i64240 to i1, !dbg !241
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !241

else231:                                          ; preds = %else173
  %apos307 = load i64, ptr %apos, align 8, !dbg !242
  %a.ptr308 = inttoptr i64 %r.nat to ptr, !dbg !242
  %call309 = call i1 @feat_match(ptr %a.ptr308, i64 %apos307, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i64 %call89), !dbg !242
  %p.nat310 = zext i1 %call309 to i64, !dbg !242
  %cond311 = trunc i64 %p.nat310 to i1, !dbg !242
  br i1 %cond311, label %then312, label %else313, !dbg !242

merge232:                                         ; preds = %merge314, %merge254
  %ifval506 = phi i64 [ %ifval306, %merge254 ], [ %ifval505, %merge314 ], !dbg !234
  br label %merge174, !dbg !234

and.rhs242:                                       ; preds = %then230
  %apos244 = load i64, ptr %apos, align 8, !dbg !241
  %a.ptr245 = inttoptr i64 %r.nat to ptr, !dbg !241
  %call246 = call i64 @byte_at(ptr %a.ptr245, i64 %apos244), !dbg !241
  %eq247 = icmp eq i64 %call246, 61, !dbg !241
  %eq.i64248 = zext i1 %eq247 to i64, !dbg !241
  %and.r249 = trunc i64 %eq.i64248 to i1, !dbg !241
  br label %and.merge243, !dbg !241

and.merge243:                                     ; preds = %and.rhs242, %then230
  %and250 = phi i64 [ 0, %then230 ], [ %eq.i64248, %and.rhs242 ], !dbg !241
  %cond251 = trunc i64 %and250 to i1, !dbg !241
  br i1 %cond251, label %then252, label %else253, !dbg !241

then252:                                          ; preds = %and.merge243
  %apos255 = load i64, ptr %apos, align 8, !dbg !243
  %add256 = add i64 %apos255, 1, !dbg !243
  store i64 %add256, ptr %apos, align 8, !dbg !243
  %apos257 = load i64, ptr %apos, align 8, !dbg !244
  %a.ptr258 = inttoptr i64 %r.nat to ptr, !dbg !244
  %call259 = call i64 @feat_skip_ws(ptr %a.ptr258, i64 %apos257, i64 %call89), !dbg !244
  store i64 %call259, ptr %apos, align 8, !dbg !244
  %apos260 = load i64, ptr %apos, align 8, !dbg !244
  %lt261 = icmp slt i64 %apos260, %call89, !dbg !244
  %lt.i64262 = zext i1 %lt261 to i64, !dbg !244
  %and.l263 = trunc i64 %lt.i64262 to i1, !dbg !244
  br i1 %and.l263, label %and.rhs264, label %and.merge265, !dbg !244

else253:                                          ; preds = %and.merge243
  br label %merge254, !dbg !242

merge254:                                         ; preds = %else253, %merge276
  %ifval306 = phi i64 [ %ifval305, %merge276 ], [ 0, %else253 ], !dbg !242
  br label %merge232, !dbg !242

and.rhs264:                                       ; preds = %then252
  %apos266 = load i64, ptr %apos, align 8, !dbg !244
  %a.ptr267 = inttoptr i64 %r.nat to ptr, !dbg !244
  %call268 = call i64 @byte_at(ptr %a.ptr267, i64 %apos266), !dbg !244
  %eq269 = icmp eq i64 %call268, 34, !dbg !244
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !244
  %and.r271 = trunc i64 %eq.i64270 to i1, !dbg !244
  br label %and.merge265, !dbg !244

and.merge265:                                     ; preds = %and.rhs264, %then252
  %and272 = phi i64 [ 0, %then252 ], [ %eq.i64270, %and.rhs264 ], !dbg !244
  %cond273 = trunc i64 %and272 to i1, !dbg !244
  br i1 %cond273, label %then274, label %else275, !dbg !244

then274:                                          ; preds = %and.merge265
  %apos277 = load i64, ptr %apos, align 8, !dbg !245
  %add278 = add i64 %apos277, 1, !dbg !245
  %ds = alloca i64, align 8, !dbg !245
  store i64 %add278, ptr %ds, align 8, !dbg !245
    #dbg_declare(ptr %ds, !161, !DIExpression(), !246)
  %de = alloca i64, align 8, !dbg !247
  store i64 %add278, ptr %de, align 8, !dbg !247
    #dbg_declare(ptr %de, !162, !DIExpression(), !248)
  br label %while.cond279, !dbg !249

else275:                                          ; preds = %and.merge265
  br label %merge276, !dbg !242

merge276:                                         ; preds = %else275, %while.end281
  %ifval305 = phi i64 [ %add304, %while.end281 ], [ 0, %else275 ], !dbg !242
  br label %merge254, !dbg !242

while.cond279:                                    ; preds = %merge294, %then274
  %de282 = load i64, ptr %de, align 8, !dbg !249
  %lt283 = icmp slt i64 %de282, %call89, !dbg !249
  %lt.i64284 = zext i1 %lt283 to i64, !dbg !249
  %cond285 = trunc i64 %lt.i64284 to i1, !dbg !249
  br i1 %cond285, label %while.body280, label %while.end281, !dbg !249

while.body280:                                    ; preds = %while.cond279
  %de286 = load i64, ptr %de, align 8, !dbg !249
  %a.ptr287 = inttoptr i64 %r.nat to ptr, !dbg !249
  %call288 = call i64 @byte_at(ptr %a.ptr287, i64 %de286), !dbg !249
  %eq289 = icmp eq i64 %call288, 34, !dbg !249
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !249
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !249
  br i1 %cond291, label %then292, label %else293, !dbg !249

while.end281:                                     ; preds = %then292, %while.cond279
  %de299 = load i64, ptr %de, align 8, !dbg !250
  %a.ptr300 = inttoptr i64 %r.nat to ptr, !dbg !250
  %call301 = call ptr @feat_substr(ptr %a.ptr300, i64 %add278, i64 %de299), !dbg !250
  %r.nat302 = ptrtoint ptr %call301 to i64, !dbg !250
  store i64 %r.nat302, ptr %description, align 8, !dbg !250
  %de303 = load i64, ptr %de, align 8, !dbg !242
  %add304 = add i64 %de303, 1, !dbg !242
  store i64 %add304, ptr %apos, align 8, !dbg !242
  br label %merge276, !dbg !242

then292:                                          ; preds = %while.body280
  br label %while.end281, !dbg !251

else293:                                          ; preds = %while.body280
  br label %merge294, !dbg !251

merge294:                                         ; preds = %else293, %post.break295
  %ifval296 = phi i64 [ 0, %post.break295 ], [ 0, %else293 ], !dbg !251
  %de297 = load i64, ptr %de, align 8, !dbg !252
  %add298 = add i64 %de297, 1, !dbg !252
  store i64 %add298, ptr %de, align 8, !dbg !252
  br label %while.cond279, !dbg !252

post.break295:                                    ; No predecessors!
  br label %merge294, !dbg !251

then312:                                          ; preds = %else231
  %apos315 = load i64, ptr %apos, align 8, !dbg !253
  %add316 = add i64 %apos315, 8, !dbg !253
  store i64 %add316, ptr %apos, align 8, !dbg !253
  %apos317 = load i64, ptr %apos, align 8, !dbg !254
  %a.ptr318 = inttoptr i64 %r.nat to ptr, !dbg !254
  %call319 = call i64 @feat_skip_ws(ptr %a.ptr318, i64 %apos317, i64 %call89), !dbg !254
  store i64 %call319, ptr %apos, align 8, !dbg !254
  %apos320 = load i64, ptr %apos, align 8, !dbg !254
  %lt321 = icmp slt i64 %apos320, %call89, !dbg !254
  %lt.i64322 = zext i1 %lt321 to i64, !dbg !254
  %and.l323 = trunc i64 %lt.i64322 to i1, !dbg !254
  br i1 %and.l323, label %and.rhs324, label %and.merge325, !dbg !254

else313:                                          ; preds = %else231
  %apos503 = load i64, ptr %apos, align 8, !dbg !234
  %add504 = add i64 %apos503, 1, !dbg !234
  store i64 %add504, ptr %apos, align 8, !dbg !234
  br label %merge314, !dbg !234

merge314:                                         ; preds = %else313, %merge336
  %ifval505 = phi i64 [ %ifval502, %merge336 ], [ %add504, %else313 ], !dbg !234
  br label %merge232, !dbg !234

and.rhs324:                                       ; preds = %then312
  %apos326 = load i64, ptr %apos, align 8, !dbg !254
  %a.ptr327 = inttoptr i64 %r.nat to ptr, !dbg !254
  %call328 = call i64 @byte_at(ptr %a.ptr327, i64 %apos326), !dbg !254
  %eq329 = icmp eq i64 %call328, 61, !dbg !254
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !254
  %and.r331 = trunc i64 %eq.i64330 to i1, !dbg !254
  br label %and.merge325, !dbg !254

and.merge325:                                     ; preds = %and.rhs324, %then312
  %and332 = phi i64 [ 0, %then312 ], [ %eq.i64330, %and.rhs324 ], !dbg !254
  %cond333 = trunc i64 %and332 to i1, !dbg !254
  br i1 %cond333, label %then334, label %else335, !dbg !254

then334:                                          ; preds = %and.merge325
  %apos337 = load i64, ptr %apos, align 8, !dbg !255
  %add338 = add i64 %apos337, 1, !dbg !255
  store i64 %add338, ptr %apos, align 8, !dbg !255
  %apos339 = load i64, ptr %apos, align 8, !dbg !256
  %a.ptr340 = inttoptr i64 %r.nat to ptr, !dbg !256
  %call341 = call i64 @feat_skip_ws(ptr %a.ptr340, i64 %apos339, i64 %call89), !dbg !256
  store i64 %call341, ptr %apos, align 8, !dbg !256
  %apos342 = load i64, ptr %apos, align 8, !dbg !256
  %lt343 = icmp slt i64 %apos342, %call89, !dbg !256
  %lt.i64344 = zext i1 %lt343 to i64, !dbg !256
  %and.l345 = trunc i64 %lt.i64344 to i1, !dbg !256
  br i1 %and.l345, label %and.rhs346, label %and.merge347, !dbg !256

else335:                                          ; preds = %and.merge325
  br label %merge336, !dbg !257

merge336:                                         ; preds = %else335, %merge358
  %ifval502 = phi i64 [ %ifval501, %merge358 ], [ 0, %else335 ], !dbg !257
  br label %merge314, !dbg !257

and.rhs346:                                       ; preds = %then334
  %apos348 = load i64, ptr %apos, align 8, !dbg !256
  %a.ptr349 = inttoptr i64 %r.nat to ptr, !dbg !256
  %call350 = call i64 @byte_at(ptr %a.ptr349, i64 %apos348), !dbg !256
  %eq351 = icmp eq i64 %call350, 91, !dbg !256
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !256
  %and.r353 = trunc i64 %eq.i64352 to i1, !dbg !256
  br label %and.merge347, !dbg !256

and.merge347:                                     ; preds = %and.rhs346, %then334
  %and354 = phi i64 [ 0, %then334 ], [ %eq.i64352, %and.rhs346 ], !dbg !256
  %cond355 = trunc i64 %and354 to i1, !dbg !256
  br i1 %cond355, label %then356, label %else357, !dbg !256

then356:                                          ; preds = %and.merge347
  %apos359 = load i64, ptr %apos, align 8, !dbg !258
  %add360 = add i64 %apos359, 1, !dbg !258
  store i64 %add360, ptr %apos, align 8, !dbg !258
  %first_req = alloca i64, align 8, !dbg !259
  store i64 1, ptr %first_req, align 8, !dbg !259
    #dbg_declare(ptr %first_req, !163, !DIExpression(), !260)
  br label %while.cond361, !dbg !261

else357:                                          ; preds = %and.merge347
  br label %merge358, !dbg !257

merge358:                                         ; preds = %else357, %merge497
  %ifval501 = phi i64 [ %ifval500, %merge497 ], [ 0, %else357 ], !dbg !257
  br label %merge336, !dbg !257

while.cond361:                                    ; preds = %merge417, %then402, %then356
  %apos364 = load i64, ptr %apos, align 8, !dbg !261
  %lt365 = icmp slt i64 %apos364, %call89, !dbg !261
  %lt.i64366 = zext i1 %lt365 to i64, !dbg !261
  %cond367 = trunc i64 %lt.i64366 to i1, !dbg !261
  br i1 %cond367, label %while.body362, label %while.end363, !dbg !261

while.body362:                                    ; preds = %while.cond361
  %apos368 = load i64, ptr %apos, align 8, !dbg !261
  %a.ptr369 = inttoptr i64 %r.nat to ptr, !dbg !261
  %call370 = call i64 @byte_at(ptr %a.ptr369, i64 %apos368), !dbg !261
  %eq371 = icmp eq i64 %call370, 93, !dbg !261
  %eq.i64372 = zext i1 %eq371 to i64, !dbg !261
  %cond373 = trunc i64 %eq.i64372 to i1, !dbg !261
  br i1 %cond373, label %then374, label %else375, !dbg !261

while.end363:                                     ; preds = %then391, %then374, %while.cond361
  %apos491 = load i64, ptr %apos, align 8, !dbg !262
  %lt492 = icmp slt i64 %apos491, %call89, !dbg !262
  %lt.i64493 = zext i1 %lt492 to i64, !dbg !262
  %cond494 = trunc i64 %lt.i64493 to i1, !dbg !262
  br i1 %cond494, label %then495, label %else496, !dbg !262

then374:                                          ; preds = %while.body362
  br label %while.end363, !dbg !263

else375:                                          ; preds = %while.body362
  br label %merge376, !dbg !263

merge376:                                         ; preds = %else375, %post.break377
  %ifval378 = phi i64 [ 0, %post.break377 ], [ 0, %else375 ], !dbg !263
  %apos379 = load i64, ptr %apos, align 8, !dbg !264
  %a.ptr380 = inttoptr i64 %r.nat to ptr, !dbg !264
  %call381 = call i64 @feat_skip_ws(ptr %a.ptr380, i64 %apos379, i64 %call89), !dbg !264
  store i64 %call381, ptr %apos, align 8, !dbg !264
  %apos382 = load i64, ptr %apos, align 8, !dbg !264
  %ge383 = icmp sge i64 %apos382, %call89, !dbg !264
  %ge.i64384 = zext i1 %ge383 to i64, !dbg !264
  %or.l = trunc i64 %ge.i64384 to i1, !dbg !264
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !264

post.break377:                                    ; No predecessors!
  br label %merge376, !dbg !263

or.rhs:                                           ; preds = %merge376
  %apos385 = load i64, ptr %apos, align 8, !dbg !264
  %a.ptr386 = inttoptr i64 %r.nat to ptr, !dbg !264
  %call387 = call i64 @byte_at(ptr %a.ptr386, i64 %apos385), !dbg !264
  %eq388 = icmp eq i64 %call387, 93, !dbg !264
  %eq.i64389 = zext i1 %eq388 to i64, !dbg !264
  br label %or.merge, !dbg !264

or.merge:                                         ; preds = %or.rhs, %merge376
  %or = phi i64 [ 1, %merge376 ], [ %eq.i64389, %or.rhs ], !dbg !264
  %cond390 = trunc i64 %or to i1, !dbg !264
  br i1 %cond390, label %then391, label %else392, !dbg !264

then391:                                          ; preds = %or.merge
  br label %while.end363, !dbg !265

else392:                                          ; preds = %or.merge
  br label %merge393, !dbg !265

merge393:                                         ; preds = %else392, %post.break394
  %ifval395 = phi i64 [ 0, %post.break394 ], [ 0, %else392 ], !dbg !265
  %apos396 = load i64, ptr %apos, align 8, !dbg !265
  %a.ptr397 = inttoptr i64 %r.nat to ptr, !dbg !265
  %call398 = call i64 @byte_at(ptr %a.ptr397, i64 %apos396), !dbg !265
  %eq399 = icmp eq i64 %call398, 44, !dbg !265
  %eq.i64400 = zext i1 %eq399 to i64, !dbg !265
  %cond401 = trunc i64 %eq.i64400 to i1, !dbg !265
  br i1 %cond401, label %then402, label %else403, !dbg !265

post.break394:                                    ; No predecessors!
  br label %merge393, !dbg !265

then402:                                          ; preds = %merge393
  %apos405 = load i64, ptr %apos, align 8, !dbg !266
  %add406 = add i64 %apos405, 1, !dbg !266
  store i64 %add406, ptr %apos, align 8, !dbg !266
  br label %while.cond361, !dbg !267

else403:                                          ; preds = %merge393
  br label %merge404, !dbg !267

merge404:                                         ; preds = %else403, %post.cont407
  %ifval408 = phi i64 [ 0, %post.cont407 ], [ 0, %else403 ], !dbg !267
  %apos409 = load i64, ptr %apos, align 8, !dbg !267
  %a.ptr410 = inttoptr i64 %r.nat to ptr, !dbg !267
  %call411 = call i64 @byte_at(ptr %a.ptr410, i64 %apos409), !dbg !267
  %eq412 = icmp eq i64 %call411, 34, !dbg !267
  %eq.i64413 = zext i1 %eq412 to i64, !dbg !267
  %cond414 = trunc i64 %eq.i64413 to i1, !dbg !267
  br i1 %cond414, label %then415, label %else416, !dbg !267

post.cont407:                                     ; No predecessors!
  br label %merge404, !dbg !267

then415:                                          ; preds = %merge404
  %apos418 = load i64, ptr %apos, align 8, !dbg !268
  %add419 = add i64 %apos418, 1, !dbg !268
  %rs = alloca i64, align 8, !dbg !268
  store i64 %add419, ptr %rs, align 8, !dbg !268
    #dbg_declare(ptr %rs, !164, !DIExpression(), !269)
  %re = alloca i64, align 8, !dbg !270
  store i64 %add419, ptr %re, align 8, !dbg !270
    #dbg_declare(ptr %re, !165, !DIExpression(), !271)
  br label %while.cond420, !dbg !272

else416:                                          ; preds = %merge404
  %apos488 = load i64, ptr %apos, align 8, !dbg !262
  %add489 = add i64 %apos488, 1, !dbg !262
  store i64 %add489, ptr %apos, align 8, !dbg !262
  br label %merge417, !dbg !262

merge417:                                         ; preds = %else416, %merge450
  %ifval490 = phi i64 [ %add487, %merge450 ], [ %add489, %else416 ], !dbg !262
  br label %while.cond361, !dbg !262

while.cond420:                                    ; preds = %merge435, %then415
  %re423 = load i64, ptr %re, align 8, !dbg !272
  %lt424 = icmp slt i64 %re423, %call89, !dbg !272
  %lt.i64425 = zext i1 %lt424 to i64, !dbg !272
  %cond426 = trunc i64 %lt.i64425 to i1, !dbg !272
  br i1 %cond426, label %while.body421, label %while.end422, !dbg !272

while.body421:                                    ; preds = %while.cond420
  %re427 = load i64, ptr %re, align 8, !dbg !272
  %a.ptr428 = inttoptr i64 %r.nat to ptr, !dbg !272
  %call429 = call i64 @byte_at(ptr %a.ptr428, i64 %re427), !dbg !272
  %eq430 = icmp eq i64 %call429, 34, !dbg !272
  %eq.i64431 = zext i1 %eq430 to i64, !dbg !272
  %cond432 = trunc i64 %eq.i64431 to i1, !dbg !272
  br i1 %cond432, label %then433, label %else434, !dbg !272

while.end422:                                     ; preds = %then433, %while.cond420
  %re440 = load i64, ptr %re, align 8, !dbg !273
  %a.ptr441 = inttoptr i64 %r.nat to ptr, !dbg !273
  %call442 = call ptr @feat_substr(ptr %a.ptr441, i64 %add419, i64 %re440), !dbg !273
  %r.nat443 = ptrtoint ptr %call442 to i64, !dbg !273
  %rname = alloca i64, align 8, !dbg !273
  store i64 %r.nat443, ptr %rname, align 8, !dbg !273
    #dbg_declare(ptr %rname, !166, !DIExpression(), !274)
  %call444 = call ptr @fmt_dquote_str(), !dbg !275
  %r.nat445 = ptrtoint ptr %call444 to i64, !dbg !275
  %dq = alloca i64, align 8, !dbg !275
  store i64 %r.nat445, ptr %dq, align 8, !dbg !275
    #dbg_declare(ptr %dq, !167, !DIExpression(), !276)
  %first_req446 = load i64, ptr %first_req, align 8, !dbg !275
  %cond447 = trunc i64 %first_req446 to i1, !dbg !275
  br i1 %cond447, label %then448, label %else449, !dbg !275

then433:                                          ; preds = %while.body421
  br label %while.end422, !dbg !277

else434:                                          ; preds = %while.body421
  br label %merge435, !dbg !277

merge435:                                         ; preds = %else434, %post.break436
  %ifval437 = phi i64 [ 0, %post.break436 ], [ 0, %else434 ], !dbg !277
  %re438 = load i64, ptr %re, align 8, !dbg !278
  %add439 = add i64 %re438, 1, !dbg !278
  store i64 %add439, ptr %re, align 8, !dbg !278
  br label %while.cond420, !dbg !278

post.break436:                                    ; No predecessors!
  br label %merge435, !dbg !277

then448:                                          ; preds = %while.end422
  store i64 %r.nat443, ptr %requires_text, align 8, !dbg !279
  %a.ptr451 = inttoptr i64 %r.nat443 to ptr, !dbg !280
  %a.ptr452 = inttoptr i64 %r.nat445 to ptr, !dbg !280
  %call453 = call ptr @scat(ptr %a.ptr451, ptr %a.ptr452), !dbg !280
  %r.nat454 = ptrtoint ptr %call453 to i64, !dbg !280
  %a.ptr455 = inttoptr i64 %r.nat445 to ptr, !dbg !280
  %a.ptr456 = inttoptr i64 %r.nat454 to ptr, !dbg !280
  %call457 = call ptr @scat(ptr %a.ptr455, ptr %a.ptr456), !dbg !280
  %r.nat458 = ptrtoint ptr %call457 to i64, !dbg !280
  store i64 %r.nat458, ptr %requires_json, align 8, !dbg !280
  store i64 0, ptr %first_req, align 8, !dbg !281
  br label %merge450, !dbg !281

else449:                                          ; preds = %while.end422
  %requires_text459 = load ptr, ptr %requires_text, align 8, !dbg !282
  %v.i64460 = ptrtoint ptr %requires_text459 to i64, !dbg !282
  %a.ptr461 = inttoptr i64 %r.nat443 to ptr, !dbg !282
  %call462 = call ptr @scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr %a.ptr461), !dbg !282
  %r.nat463 = ptrtoint ptr %call462 to i64, !dbg !282
  %a.ptr464 = inttoptr i64 %v.i64460 to ptr, !dbg !282
  %a.ptr465 = inttoptr i64 %r.nat463 to ptr, !dbg !282
  %call466 = call ptr @scat(ptr %a.ptr464, ptr %a.ptr465), !dbg !282
  %r.nat467 = ptrtoint ptr %call466 to i64, !dbg !282
  store i64 %r.nat467, ptr %requires_text, align 8, !dbg !282
  %requires_json468 = load ptr, ptr %requires_json, align 8, !dbg !283
  %v.i64469 = ptrtoint ptr %requires_json468 to i64, !dbg !283
  %a.ptr470 = inttoptr i64 %r.nat443 to ptr, !dbg !283
  %a.ptr471 = inttoptr i64 %r.nat445 to ptr, !dbg !283
  %call472 = call ptr @scat(ptr %a.ptr470, ptr %a.ptr471), !dbg !283
  %r.nat473 = ptrtoint ptr %call472 to i64, !dbg !283
  %a.ptr474 = inttoptr i64 %r.nat445 to ptr, !dbg !283
  %a.ptr475 = inttoptr i64 %r.nat473 to ptr, !dbg !283
  %call476 = call ptr @scat(ptr %a.ptr474, ptr %a.ptr475), !dbg !283
  %r.nat477 = ptrtoint ptr %call476 to i64, !dbg !283
  %a.ptr478 = inttoptr i64 %r.nat477 to ptr, !dbg !283
  %call479 = call ptr @scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr %a.ptr478), !dbg !283
  %r.nat480 = ptrtoint ptr %call479 to i64, !dbg !283
  %a.ptr481 = inttoptr i64 %v.i64469 to ptr, !dbg !283
  %a.ptr482 = inttoptr i64 %r.nat480 to ptr, !dbg !283
  %call483 = call ptr @scat(ptr %a.ptr481, ptr %a.ptr482), !dbg !283
  %r.nat484 = ptrtoint ptr %call483 to i64, !dbg !283
  store i64 %r.nat484, ptr %requires_json, align 8, !dbg !283
  br label %merge450, !dbg !283

merge450:                                         ; preds = %else449, %then448
  %ifval485 = phi i64 [ 0, %then448 ], [ %r.nat484, %else449 ], !dbg !283
  %re486 = load i64, ptr %re, align 8, !dbg !284
  %add487 = add i64 %re486, 1, !dbg !284
  store i64 %add487, ptr %apos, align 8, !dbg !284
  br label %merge417, !dbg !284

then495:                                          ; preds = %while.end363
  %apos498 = load i64, ptr %apos, align 8, !dbg !257
  %add499 = add i64 %apos498, 1, !dbg !257
  store i64 %add499, ptr %apos, align 8, !dbg !257
  br label %merge497, !dbg !257

else496:                                          ; preds = %while.end363
  br label %merge497, !dbg !257

merge497:                                         ; preds = %else496, %then495
  %ifval500 = phi i64 [ %add499, %then495 ], [ 0, %else496 ], !dbg !257
  br label %merge358, !dbg !257

then515:                                          ; preds = %while.end137
  %gt518 = icmp sgt i64 %add510, 0, !dbg !226
  %gt.i64519 = zext i1 %gt518 to i64, !dbg !226
  %cond520 = trunc i64 %gt.i64519 to i1, !dbg !226
  br i1 %cond520, label %then521, label %else522, !dbg !226

else516:                                          ; preds = %while.end137
  %name538 = load ptr, ptr %name, align 8, !dbg !226
  %v.i64539 = ptrtoint ptr %name538 to i64, !dbg !226
  %default_val540 = load i64, ptr %default_val, align 8, !dbg !226
  %description541 = load ptr, ptr %description, align 8, !dbg !226
  %v.i64542 = ptrtoint ptr %description541 to i64, !dbg !226
  %requires_text543 = load ptr, ptr %requires_text, align 8, !dbg !226
  %v.i64544 = ptrtoint ptr %requires_text543 to i64, !dbg !226
  %file_path545 = load ptr, ptr %file_path, align 8, !dbg !226
  %v.i64546 = ptrtoint ptr %file_path545 to i64, !dbg !226
  %a.ptr547 = inttoptr i64 %v.i64539 to ptr, !dbg !226
  %a.i1548 = trunc i64 %default_val540 to i1, !dbg !226
  %a.ptr549 = inttoptr i64 %v.i64542 to ptr, !dbg !226
  %a.ptr550 = inttoptr i64 %v.i64544 to ptr, !dbg !226
  %a.ptr551 = inttoptr i64 %v.i64546 to ptr, !dbg !226
  call void @print_feature_text(ptr %a.ptr547, i1 %a.i1548, ptr %a.ptr549, ptr %a.ptr550, ptr %a.ptr551), !dbg !226
  br label %merge517, !dbg !226

merge517:                                         ; preds = %else516, %merge523
  %ifval552 = phi i64 [ 0, %merge523 ], [ 0, %else516 ], !dbg !226
  %count553 = load i64, ptr %count, align 8, !dbg !285
  %add554 = add i64 %count553, 1, !dbg !285
  store i64 %add554, ptr %count, align 8, !dbg !285
  br label %while.cond, !dbg !285

then521:                                          ; preds = %then515
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !226
  br label %merge523, !dbg !226

else522:                                          ; preds = %then515
  br label %merge523, !dbg !226

merge523:                                         ; preds = %else522, %then521
  %ifval524 = phi i64 [ 0, %then521 ], [ 0, %else522 ], !dbg !226
  %name525 = load ptr, ptr %name, align 8, !dbg !226
  %v.i64526 = ptrtoint ptr %name525 to i64, !dbg !226
  %default_val527 = load i64, ptr %default_val, align 8, !dbg !226
  %description528 = load ptr, ptr %description, align 8, !dbg !226
  %v.i64529 = ptrtoint ptr %description528 to i64, !dbg !226
  %requires_json530 = load ptr, ptr %requires_json, align 8, !dbg !226
  %v.i64531 = ptrtoint ptr %requires_json530 to i64, !dbg !226
  %file_path532 = load ptr, ptr %file_path, align 8, !dbg !226
  %v.i64533 = ptrtoint ptr %file_path532 to i64, !dbg !226
  %a.ptr534 = inttoptr i64 %v.i64526 to ptr, !dbg !226
  %a.i1 = trunc i64 %default_val527 to i1, !dbg !226
  %a.ptr535 = inttoptr i64 %v.i64529 to ptr, !dbg !226
  %a.ptr536 = inttoptr i64 %v.i64531 to ptr, !dbg !226
  %a.ptr537 = inttoptr i64 %v.i64533 to ptr, !dbg !226
  call void @print_feature_json(ptr %a.ptr534, i1 %a.i1, ptr %a.ptr535, ptr %a.ptr536, ptr %a.ptr537), !dbg !226
  br label %merge517, !dbg !226
}

define internal void @print_features_help() !dbg !286 {
entry:
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !176
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !176
  ret void, !dbg !176
}

define void @run_features(i32 %0) !dbg !287 {
entry:
  %argc = alloca i64, align 8, !dbg !176
  %p.nat = sext i32 %0 to i64, !dbg !176
  store i64 %p.nat, ptr %argc, align 8, !dbg !176
  %format = alloca i64, align 8, !dbg !299
  store i64 0, ptr %format, align 8, !dbg !299
    #dbg_declare(ptr %format, !289, !DIExpression(), !300)
  %has_files = alloca i64, align 8, !dbg !301
  store i64 0, ptr %has_files, align 8, !dbg !301
    #dbg_declare(ptr %has_files, !290, !DIExpression(), !302)
  %i = alloca i64, align 8, !dbg !303
  store i64 2, ptr %i, align 8, !dbg !303
    #dbg_declare(ptr %i, !291, !DIExpression(), !304)
  br label %while.cond, !dbg !305

while.cond:                                       ; preds = %merge10, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !305
  %argc2 = load i64, ptr %argc, align 8, !dbg !305
  %lt = icmp slt i64 %i1, %argc2, !dbg !305
  %lt.i64 = zext i1 %lt to i64, !dbg !305
  %cond = trunc i64 %lt.i64 to i1, !dbg !305
  br i1 %cond, label %while.body, label %while.end, !dbg !305

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !306
  %a.i32 = trunc i64 %i3 to i32, !dbg !306
  %call = call ptr @feat_make_arg(i32 %a.i32), !dbg !306
  %r.nat = ptrtoint ptr %call to i64, !dbg !306
  %arg = alloca i64, align 8, !dbg !306
  store i64 %r.nat, ptr %arg, align 8, !dbg !306
    #dbg_declare(ptr %arg, !292, !DIExpression(), !307)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !306
  %or.l = trunc i64 %streq to i1, !dbg !306
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !306

while.end:                                        ; preds = %while.cond
  %has_files12 = load i64, ptr %has_files, align 8, !dbg !308
  %not.cmp = icmp eq i64 %has_files12, 0, !dbg !308
  %not = zext i1 %not.cmp to i64, !dbg !308
  %cond13 = trunc i64 %not to i1, !dbg !308
  br i1 %cond13, label %then14, label %else15, !dbg !308

or.rhs:                                           ; preds = %while.body
  %streq4 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !306
  br label %or.merge, !dbg !306

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %streq4, %or.rhs ], !dbg !306
  %cond5 = trunc i64 %or to i1, !dbg !306
  br i1 %cond5, label %then, label %else, !dbg !306

then:                                             ; preds = %or.merge
  call void @print_features_help(), !dbg !306
  ret void, !dbg !309

else:                                             ; preds = %or.merge
  br label %merge, !dbg !309

merge:                                            ; preds = %else
  %streq6 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !309
  %cond7 = trunc i64 %streq6 to i1, !dbg !309
  br i1 %cond7, label %then8, label %else9, !dbg !309

then8:                                            ; preds = %merge
  store i64 1, ptr %format, align 8, !dbg !310
  br label %merge10, !dbg !310

else9:                                            ; preds = %merge
  store i64 1, ptr %has_files, align 8, !dbg !311
  br label %merge10, !dbg !311

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ 1, %then8 ], [ 1, %else9 ], !dbg !311
  %i11 = load i64, ptr %i, align 8, !dbg !308
  %add = add i64 %i11, 1, !dbg !308
  store i64 %add, ptr %i, align 8, !dbg !308
  br label %while.cond, !dbg !308

then14:                                           ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !308
  call void @__libc_exit(i32 1), !dbg !308
  br label %merge16, !dbg !308

else15:                                           ; preds = %while.end
  br label %merge16, !dbg !308

merge16:                                          ; preds = %else15, %then14
  %ifval17 = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !308
  %format18 = load i64, ptr %format, align 8, !dbg !308
  %eq = icmp eq i64 %format18, 0, !dbg !308
  %eq.i64 = zext i1 %eq to i64, !dbg !308
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !308
  br i1 %cond19, label %then20, label %else21, !dbg !308

then20:                                           ; preds = %merge16
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !308
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !308
  br label %merge22, !dbg !308

else21:                                           ; preds = %merge16
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !308
  br label %merge22, !dbg !308

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !308
  %total = alloca i64, align 8, !dbg !312
  store i64 0, ptr %total, align 8, !dbg !312
    #dbg_declare(ptr %total, !293, !DIExpression(), !313)
  %file_count = alloca i64, align 8, !dbg !314
  store i64 0, ptr %file_count, align 8, !dbg !314
    #dbg_declare(ptr %file_count, !294, !DIExpression(), !315)
  store i64 2, ptr %i, align 8, !dbg !316
  br label %while.cond24, !dbg !317

while.cond24:                                     ; preds = %merge73, %then55, %then39, %merge22
  %i27 = load i64, ptr %i, align 8, !dbg !317
  %argc28 = load i64, ptr %argc, align 8, !dbg !317
  %lt29 = icmp slt i64 %i27, %argc28, !dbg !317
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !317
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !317
  br i1 %cond31, label %while.body25, label %while.end26, !dbg !317

while.body25:                                     ; preds = %while.cond24
  %i32 = load i64, ptr %i, align 8, !dbg !318
  %a.i3233 = trunc i64 %i32 to i32, !dbg !318
  %call34 = call ptr @feat_make_arg(i32 %a.i3233), !dbg !318
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !318
  %arg36 = alloca i64, align 8, !dbg !318
  store i64 %r.nat35, ptr %arg36, align 8, !dbg !318
    #dbg_declare(ptr %arg36, !295, !DIExpression(), !319)
  %streq37 = call i64 @str_eq(i64 %r.nat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !318
  %cond38 = trunc i64 %streq37 to i1, !dbg !318
  br i1 %cond38, label %then39, label %else40, !dbg !318

while.end26:                                      ; preds = %while.cond24
  %format79 = load i64, ptr %format, align 8, !dbg !320
  %eq80 = icmp eq i64 %format79, 1, !dbg !320
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !320
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !320
  br i1 %cond82, label %then83, label %else84, !dbg !320

then39:                                           ; preds = %while.body25
  %i42 = load i64, ptr %i, align 8, !dbg !321
  %add43 = add i64 %i42, 1, !dbg !321
  store i64 %add43, ptr %i, align 8, !dbg !321
  br label %while.cond24, !dbg !322

else40:                                           ; preds = %while.body25
  br label %merge41, !dbg !322

merge41:                                          ; preds = %else40, %post.cont
  %ifval44 = phi i64 [ 0, %post.cont ], [ 0, %else40 ], !dbg !322
  %i45 = load i64, ptr %i, align 8, !dbg !323
  %a.i3246 = trunc i64 %i45 to i32, !dbg !323
  %call47 = call ptr @__vela_get_arg_cstr(i32 %a.i3246), !dbg !323
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !323
  %file_cstr = alloca i64, align 8, !dbg !323
  store i64 %r.nat48, ptr %file_cstr, align 8, !dbg !323
    #dbg_declare(ptr %file_cstr, !296, !DIExpression(), !324)
  %call49 = call ptr @feat_read_file(i64 %r.nat48), !dbg !325
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !325
  %source = alloca i64, align 8, !dbg !325
  store i64 %r.nat50, ptr %source, align 8, !dbg !325
    #dbg_declare(ptr %source, !297, !DIExpression(), !326)
  %a.ptr = inttoptr i64 %r.nat50 to ptr, !dbg !325
  %call51 = call i64 @strlen(ptr %a.ptr), !dbg !325
  %eq52 = icmp eq i64 %call51, 0, !dbg !325
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !325
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !325
  br i1 %cond54, label %then55, label %else56, !dbg !325

post.cont:                                        ; No predecessors!
  br label %merge41, !dbg !322

then55:                                           ; preds = %merge41
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %a.ptr58 = inttoptr i64 %r.nat35 to ptr, !dbg !325
  call void @eprintln(ptr %a.ptr58), !dbg !325
  %i59 = load i64, ptr %i, align 8, !dbg !327
  %add60 = add i64 %i59, 1, !dbg !327
  store i64 %add60, ptr %i, align 8, !dbg !327
  br label %while.cond24, !dbg !328

else56:                                           ; preds = %merge41
  br label %merge57, !dbg !328

merge57:                                          ; preds = %else56, %post.cont61
  %ifval62 = phi i64 [ 0, %post.cont61 ], [ 0, %else56 ], !dbg !328
  %format63 = load i64, ptr %format, align 8, !dbg !329
  %total64 = load i64, ptr %total, align 8, !dbg !329
  %a.ptr65 = inttoptr i64 %r.nat50 to ptr, !dbg !329
  %a.ptr66 = inttoptr i64 %r.nat35 to ptr, !dbg !329
  %call67 = call i64 @scan_and_print(ptr %a.ptr65, ptr %a.ptr66, i64 %format63, i64 %total64), !dbg !329
  %found = alloca i64, align 8, !dbg !329
  store i64 %call67, ptr %found, align 8, !dbg !329
    #dbg_declare(ptr %found, !298, !DIExpression(), !330)
  %total68 = load i64, ptr %total, align 8, !dbg !331
  %add69 = add i64 %total68, %call67, !dbg !331
  store i64 %add69, ptr %total, align 8, !dbg !331
  %gt = icmp sgt i64 %call67, 0, !dbg !331
  %gt.i64 = zext i1 %gt to i64, !dbg !331
  %cond70 = trunc i64 %gt.i64 to i1, !dbg !331
  br i1 %cond70, label %then71, label %else72, !dbg !331

post.cont61:                                      ; No predecessors!
  br label %merge57, !dbg !328

then71:                                           ; preds = %merge57
  %file_count74 = load i64, ptr %file_count, align 8, !dbg !332
  %add75 = add i64 %file_count74, 1, !dbg !332
  store i64 %add75, ptr %file_count, align 8, !dbg !332
  br label %merge73, !dbg !332

else72:                                           ; preds = %merge57
  br label %merge73, !dbg !332

merge73:                                          ; preds = %else72, %then71
  %ifval76 = phi i64 [ %add75, %then71 ], [ 0, %else72 ], !dbg !332
  %i77 = load i64, ptr %i, align 8, !dbg !320
  %add78 = add i64 %i77, 1, !dbg !320
  store i64 %add78, ptr %i, align 8, !dbg !320
  br label %while.cond24, !dbg !320

then83:                                           ; preds = %while.end26
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !320
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !320
  br label %merge85, !dbg !320

else84:                                           ; preds = %while.end26
  %total86 = load i64, ptr %total, align 8, !dbg !320
  %call87 = call ptr @__vela_i64_to_string(i64 %total86), !dbg !320
  %r.nat88 = ptrtoint ptr %call87 to i64, !dbg !320
  %a.ptr89 = inttoptr i64 %r.nat88 to ptr, !dbg !320
  call void @eprint(ptr %a.ptr89), !dbg !320
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !320
  %file_count90 = load i64, ptr %file_count, align 8, !dbg !320
  %gt91 = icmp sgt i64 %file_count90, 1, !dbg !320
  %gt.i6492 = zext i1 %gt91 to i64, !dbg !320
  %cond93 = trunc i64 %gt.i6492 to i1, !dbg !320
  br i1 %cond93, label %then94, label %else95, !dbg !320

merge85:                                          ; preds = %merge96, %then83
  %ifval102 = phi i64 [ 0, %then83 ], [ 0, %merge96 ], !dbg !320
  ret void, !dbg !320

then94:                                           ; preds = %else84
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !320
  %file_count97 = load i64, ptr %file_count, align 8, !dbg !320
  %call98 = call ptr @__vela_i64_to_string(i64 %file_count97), !dbg !320
  %r.nat99 = ptrtoint ptr %call98 to i64, !dbg !320
  %a.ptr100 = inttoptr i64 %r.nat99 to ptr, !dbg !320
  call void @eprint(ptr %a.ptr100), !dbg !320
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !320
  br label %merge96, !dbg !320

else95:                                           ; preds = %else84
  br label %merge96, !dbg !320

merge96:                                          ; preds = %else95, %then94
  %ifval101 = phi i64 [ 0, %then94 ], [ 0, %else95 ], !dbg !320
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !320
  br label %merge85, !dbg !320
}

declare i64 @str_eq(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/features/features_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 35, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "feat_make_arg", linkageName: "feat_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "cstr", scope: !6, file: !1, line: 39, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 40, type: !9)
!11 = !DILocation(line: 39, column: 5, scope: !6)
!12 = !DILocation(line: 39, scope: !6)
!13 = !DILocation(line: 40, column: 5, scope: !6)
!14 = !DILocation(line: 40, scope: !6)
!15 = !DILocation(line: 41, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "feat_read_file", linkageName: "feat_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19, !20, !21}
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 45, type: !9)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 47, type: !9)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 57, type: !9)
!21 = !DILocalVariable(name: "n", scope: !16, file: !1, line: 62, type: !9)
!22 = !DILocation(line: 45, column: 5, scope: !16)
!23 = !DILocation(line: 45, scope: !16)
!24 = !DILocation(line: 46, column: 17, scope: !16)
!25 = !DILocation(line: 47, column: 5, scope: !16)
!26 = !DILocation(line: 47, scope: !16)
!27 = !DILocation(line: 50, column: 9, scope: !16)
!28 = !DILocation(line: 54, column: 9, scope: !16)
!29 = !DILocation(line: 57, column: 5, scope: !16)
!30 = !DILocation(line: 57, scope: !16)
!31 = !DILocation(line: 60, column: 9, scope: !16)
!32 = !DILocation(line: 62, column: 5, scope: !16)
!33 = !DILocation(line: 62, scope: !16)
!34 = !DILocation(line: 64, column: 17, scope: !16)
!35 = !DILocation(line: 66, column: 5, scope: !16)
!36 = distinct !DISubprogram(name: "feat_skip_ws", linkageName: "feat_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "p", scope: !36, file: !1, line: 71, type: !9)
!39 = !DILocalVariable(name: "b", scope: !36, file: !1, line: 73, type: !9)
!40 = !DILocation(line: 71, column: 5, scope: !36)
!41 = !DILocation(line: 71, scope: !36)
!42 = !DILocation(line: 72, column: 5, scope: !36)
!43 = !DILocation(line: 73, column: 9, scope: !36)
!44 = !DILocation(line: 73, scope: !36)
!45 = !DILocation(line: 77, column: 5, scope: !36)
!46 = !DILocation(line: 74, column: 57, scope: !36)
!47 = !DILocation(line: 75, column: 11, scope: !36)
!48 = distinct !DISubprogram(name: "feat_match", linkageName: "feat_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51}
!50 = !DILocalVariable(name: "klen", scope: !48, file: !1, line: 82, type: !9)
!51 = !DILocalVariable(name: "i", scope: !48, file: !1, line: 84, type: !9)
!52 = !DILocation(line: 82, column: 5, scope: !48)
!53 = !DILocation(line: 82, scope: !48)
!54 = !DILocation(line: 83, column: 28, scope: !48)
!55 = !DILocation(line: 84, column: 5, scope: !48)
!56 = !DILocation(line: 84, scope: !48)
!57 = !DILocation(line: 85, column: 5, scope: !48)
!58 = !DILocation(line: 89, column: 5, scope: !48)
!59 = !DILocation(line: 86, column: 62, scope: !48)
!60 = !DILocation(line: 87, column: 11, scope: !48)
!61 = distinct !DISubprogram(name: "feat_substr", linkageName: "feat_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "len", scope: !61, file: !1, line: 95, type: !9)
!64 = !DILocalVariable(name: "buf", scope: !61, file: !1, line: 96, type: !9)
!65 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 98, type: !9)
!66 = !DILocation(line: 94, column: 21, scope: !61)
!67 = !DILocation(line: 95, column: 5, scope: !61)
!68 = !DILocation(line: 95, scope: !61)
!69 = !DILocation(line: 96, column: 5, scope: !61)
!70 = !DILocation(line: 96, scope: !61)
!71 = !DILocation(line: 97, column: 19, scope: !61)
!72 = !DILocation(line: 98, column: 5, scope: !61)
!73 = !DILocation(line: 98, scope: !61)
!74 = !DILocation(line: 99, column: 5, scope: !61)
!75 = !DILocation(line: 101, column: 11, scope: !61)
!76 = !DILocation(line: 104, column: 5, scope: !61)
!77 = distinct !DISubprogram(name: "print_feature_text", linkageName: "print_feature_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = distinct !DISubprogram(name: "print_feature_json", linkageName: "print_feature_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83}
!80 = !DILocalVariable(name: "dq", scope: !78, file: !1, line: 133, type: !9)
!81 = !DILocalVariable(name: "lb", scope: !78, file: !1, line: 134, type: !9)
!82 = !DILocalVariable(name: "rb", scope: !78, file: !1, line: 135, type: !9)
!83 = !DILocalVariable(name: "out", scope: !78, file: !1, line: 136, type: !9)
!84 = !DILocation(line: 133, column: 5, scope: !78)
!85 = !DILocation(line: 133, scope: !78)
!86 = !DILocation(line: 134, column: 5, scope: !78)
!87 = !DILocation(line: 134, scope: !78)
!88 = !DILocation(line: 135, column: 5, scope: !78)
!89 = !DILocation(line: 135, scope: !78)
!90 = !DILocation(line: 136, column: 5, scope: !78)
!91 = !DILocation(line: 136, scope: !78)
!92 = !DILocation(line: 137, column: 9, scope: !78)
!93 = !DILocation(line: 138, column: 9, scope: !78)
!94 = !DILocation(line: 139, column: 9, scope: !78)
!95 = !DILocation(line: 140, column: 9, scope: !78)
!96 = !DILocation(line: 141, column: 9, scope: !78)
!97 = !DILocation(line: 142, column: 9, scope: !78)
!98 = !DILocation(line: 143, column: 9, scope: !78)
!99 = !DILocation(line: 144, column: 9, scope: !78)
!100 = !DILocation(line: 145, column: 9, scope: !78)
!101 = !DILocation(line: 146, column: 9, scope: !78)
!102 = !DILocation(line: 147, column: 9, scope: !78)
!103 = !DILocation(line: 148, column: 9, scope: !78)
!104 = !DILocation(line: 149, column: 26, scope: !78)
!105 = !DILocation(line: 149, column: 59, scope: !78)
!106 = !DILocation(line: 150, column: 9, scope: !78)
!107 = !DILocation(line: 151, column: 9, scope: !78)
!108 = !DILocation(line: 152, column: 9, scope: !78)
!109 = !DILocation(line: 153, column: 9, scope: !78)
!110 = !DILocation(line: 154, column: 9, scope: !78)
!111 = !DILocation(line: 155, column: 9, scope: !78)
!112 = !DILocation(line: 156, column: 9, scope: !78)
!113 = !DILocation(line: 157, column: 9, scope: !78)
!114 = !DILocation(line: 158, column: 9, scope: !78)
!115 = !DILocation(line: 159, column: 9, scope: !78)
!116 = !DILocation(line: 160, column: 9, scope: !78)
!117 = !DILocation(line: 161, column: 9, scope: !78)
!118 = !DILocation(line: 162, column: 9, scope: !78)
!119 = !DILocation(line: 163, column: 9, scope: !78)
!120 = !DILocation(line: 164, column: 9, scope: !78)
!121 = !DILocation(line: 165, column: 9, scope: !78)
!122 = !DILocation(line: 166, column: 9, scope: !78)
!123 = !DILocation(line: 167, column: 9, scope: !78)
!124 = !DILocation(line: 168, column: 9, scope: !78)
!125 = !DILocation(line: 169, column: 9, scope: !78)
!126 = !DILocation(line: 170, column: 9, scope: !78)
!127 = !DILocation(line: 171, column: 9, scope: !78)
!128 = !DILocation(line: 172, column: 9, scope: !78)
!129 = distinct !DISubprogram(name: "feat_in_line_comment", linkageName: "feat_in_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "p", scope: !129, file: !1, line: 178, type: !9)
!132 = !DILocalVariable(name: "b", scope: !129, file: !1, line: 180, type: !9)
!133 = !DILocation(line: 178, column: 5, scope: !129)
!134 = !DILocation(line: 178, scope: !129)
!135 = !DILocation(line: 179, column: 5, scope: !129)
!136 = !DILocation(line: 180, column: 9, scope: !129)
!137 = !DILocation(line: 180, scope: !129)
!138 = !DILocation(line: 187, column: 5, scope: !129)
!139 = !DILocation(line: 181, column: 22, scope: !129)
!140 = !DILocation(line: 183, column: 13, scope: !129)
!141 = !DILocation(line: 185, column: 11, scope: !129)
!142 = distinct !DISubprogram(name: "scan_and_print", linkageName: "scan_and_print", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168}
!144 = !DILocalVariable(name: "slen", scope: !142, file: !1, line: 195, type: !9)
!145 = !DILocalVariable(name: "pos", scope: !142, file: !1, line: 196, type: !9)
!146 = !DILocalVariable(name: "count", scope: !142, file: !1, line: 197, type: !9)
!147 = !DILocalVariable(name: "args_start", scope: !142, file: !1, line: 217, type: !9)
!148 = !DILocalVariable(name: "depth", scope: !142, file: !1, line: 218, type: !9)
!149 = !DILocalVariable(name: "aend", scope: !142, file: !1, line: 219, type: !9)
!150 = !DILocalVariable(name: "b", scope: !142, file: !1, line: 224, type: !9)
!151 = !DILocalVariable(name: "args", scope: !142, file: !1, line: 229, type: !9)
!152 = !DILocalVariable(name: "alen", scope: !142, file: !1, line: 233, type: !9)
!153 = !DILocalVariable(name: "apos", scope: !142, file: !1, line: 234, type: !9)
!154 = !DILocalVariable(name: "name", scope: !142, file: !1, line: 238, type: !9)
!155 = !DILocalVariable(name: "ns", scope: !142, file: !1, line: 240, type: !9)
!156 = !DILocalVariable(name: "ne", scope: !142, file: !1, line: 241, type: !9)
!157 = !DILocalVariable(name: "default_val", scope: !142, file: !1, line: 250, type: !9)
!158 = !DILocalVariable(name: "description", scope: !142, file: !1, line: 251, type: !9)
!159 = !DILocalVariable(name: "requires_text", scope: !142, file: !1, line: 252, type: !9)
!160 = !DILocalVariable(name: "requires_json", scope: !142, file: !1, line: 253, type: !9)
!161 = !DILocalVariable(name: "ds", scope: !142, file: !1, line: 284, type: !9)
!162 = !DILocalVariable(name: "de", scope: !142, file: !1, line: 285, type: !9)
!163 = !DILocalVariable(name: "first_req", scope: !142, file: !1, line: 302, type: !9)
!164 = !DILocalVariable(name: "rs", scope: !142, file: !1, line: 312, type: !9)
!165 = !DILocalVariable(name: "re", scope: !142, file: !1, line: 313, type: !9)
!166 = !DILocalVariable(name: "rname", scope: !142, file: !1, line: 318, type: !9)
!167 = !DILocalVariable(name: "dq", scope: !142, file: !1, line: 319, type: !9)
!168 = !DILocalVariable(name: "idx", scope: !142, file: !1, line: 342, type: !9)
!169 = !DILocation(line: 195, column: 5, scope: !142)
!170 = !DILocation(line: 195, scope: !142)
!171 = !DILocation(line: 196, column: 5, scope: !142)
!172 = !DILocation(line: 196, scope: !142)
!173 = !DILocation(line: 197, column: 5, scope: !142)
!174 = !DILocation(line: 197, scope: !142)
!175 = !DILocation(line: 199, column: 5, scope: !142)
!176 = !DILocation(line: 354, column: 5, scope: !142)
!177 = !DILocation(line: 202, column: 17, scope: !142)
!178 = !DILocation(line: 203, column: 13, scope: !142)
!179 = !DILocation(line: 206, column: 17, scope: !142)
!180 = !DILocation(line: 207, column: 13, scope: !142)
!181 = !DILocation(line: 212, column: 17, scope: !142)
!182 = !DILocation(line: 213, column: 13, scope: !142)
!183 = !DILocation(line: 217, column: 9, scope: !142)
!184 = !DILocation(line: 217, scope: !142)
!185 = !DILocation(line: 218, column: 9, scope: !142)
!186 = !DILocation(line: 218, scope: !142)
!187 = !DILocation(line: 219, column: 9, scope: !142)
!188 = !DILocation(line: 219, scope: !142)
!189 = !DILocation(line: 220, column: 14, scope: !142)
!190 = !DILocation(line: 222, column: 9, scope: !142)
!191 = !DILocation(line: 229, column: 9, scope: !142)
!192 = !DILocation(line: 229, scope: !142)
!193 = !DILocation(line: 230, column: 13, scope: !142)
!194 = !DILocation(line: 233, column: 9, scope: !142)
!195 = !DILocation(line: 233, scope: !142)
!196 = !DILocation(line: 234, column: 9, scope: !142)
!197 = !DILocation(line: 234, scope: !142)
!198 = !DILocation(line: 235, column: 14, scope: !142)
!199 = !DILocation(line: 238, column: 9, scope: !142)
!200 = !DILocation(line: 238, scope: !142)
!201 = !DILocation(line: 223, column: 31, scope: !142)
!202 = !DILocation(line: 224, column: 13, scope: !142)
!203 = !DILocation(line: 224, scope: !142)
!204 = !DILocation(line: 225, column: 32, scope: !142)
!205 = !DILocation(line: 226, column: 32, scope: !142)
!206 = !DILocation(line: 227, column: 33, scope: !142)
!207 = !DILocation(line: 240, column: 13, scope: !142)
!208 = !DILocation(line: 240, scope: !142)
!209 = !DILocation(line: 241, column: 13, scope: !142)
!210 = !DILocation(line: 241, scope: !142)
!211 = !DILocation(line: 242, column: 13, scope: !142)
!212 = !DILocation(line: 247, column: 18, scope: !142)
!213 = !DILocation(line: 250, column: 9, scope: !142)
!214 = !DILocation(line: 250, scope: !142)
!215 = !DILocation(line: 251, column: 9, scope: !142)
!216 = !DILocation(line: 251, scope: !142)
!217 = !DILocation(line: 252, column: 9, scope: !142)
!218 = !DILocation(line: 252, scope: !142)
!219 = !DILocation(line: 253, column: 9, scope: !142)
!220 = !DILocation(line: 253, scope: !142)
!221 = !DILocation(line: 256, column: 9, scope: !142)
!222 = !DILocation(line: 246, column: 18, scope: !142)
!223 = !DILocation(line: 243, column: 46, scope: !142)
!224 = !DILocation(line: 244, column: 20, scope: !142)
!225 = !DILocation(line: 257, column: 18, scope: !142)
!226 = !DILocation(line: 342, column: 9, scope: !142)
!227 = !DILocation(line: 342, scope: !142)
!228 = !DILocation(line: 258, column: 31, scope: !142)
!229 = !DILocation(line: 260, column: 22, scope: !142)
!230 = !DILocation(line: 261, column: 17, scope: !142)
!231 = !DILocation(line: 264, column: 22, scope: !142)
!232 = !DILocation(line: 265, column: 22, scope: !142)
!233 = !DILocation(line: 274, column: 30, scope: !142)
!234 = !DILocation(line: 337, column: 22, scope: !142)
!235 = !DILocation(line: 267, column: 26, scope: !142)
!236 = !DILocation(line: 268, column: 26, scope: !142)
!237 = !DILocation(line: 270, column: 37, scope: !142)
!238 = !DILocation(line: 271, column: 30, scope: !142)
!239 = !DILocation(line: 273, column: 37, scope: !142)
!240 = !DILocation(line: 278, column: 22, scope: !142)
!241 = !DILocation(line: 279, column: 22, scope: !142)
!242 = !DILocation(line: 291, column: 30, scope: !142)
!243 = !DILocation(line: 281, column: 26, scope: !142)
!244 = !DILocation(line: 282, column: 26, scope: !142)
!245 = !DILocation(line: 284, column: 25, scope: !142)
!246 = !DILocation(line: 284, scope: !142)
!247 = !DILocation(line: 285, column: 25, scope: !142)
!248 = !DILocation(line: 285, scope: !142)
!249 = !DILocation(line: 286, column: 25, scope: !142)
!250 = !DILocation(line: 290, column: 37, scope: !142)
!251 = !DILocation(line: 287, column: 58, scope: !142)
!252 = !DILocation(line: 288, column: 32, scope: !142)
!253 = !DILocation(line: 295, column: 22, scope: !142)
!254 = !DILocation(line: 296, column: 22, scope: !142)
!255 = !DILocation(line: 298, column: 26, scope: !142)
!256 = !DILocation(line: 299, column: 26, scope: !142)
!257 = !DILocation(line: 333, column: 47, scope: !142)
!258 = !DILocation(line: 301, column: 30, scope: !142)
!259 = !DILocation(line: 302, column: 25, scope: !142)
!260 = !DILocation(line: 302, scope: !142)
!261 = !DILocation(line: 303, column: 25, scope: !142)
!262 = !DILocation(line: 330, column: 38, scope: !142)
!263 = !DILocation(line: 304, column: 60, scope: !142)
!264 = !DILocation(line: 305, column: 34, scope: !142)
!265 = !DILocation(line: 306, column: 76, scope: !142)
!266 = !DILocation(line: 308, column: 38, scope: !142)
!267 = !DILocation(line: 309, column: 33, scope: !142)
!268 = !DILocation(line: 312, column: 33, scope: !142)
!269 = !DILocation(line: 312, scope: !142)
!270 = !DILocation(line: 313, column: 33, scope: !142)
!271 = !DILocation(line: 313, scope: !142)
!272 = !DILocation(line: 314, column: 33, scope: !142)
!273 = !DILocation(line: 318, column: 33, scope: !142)
!274 = !DILocation(line: 318, scope: !142)
!275 = !DILocation(line: 319, column: 33, scope: !142)
!276 = !DILocation(line: 319, scope: !142)
!277 = !DILocation(line: 315, column: 66, scope: !142)
!278 = !DILocation(line: 316, column: 40, scope: !142)
!279 = !DILocation(line: 321, column: 51, scope: !142)
!280 = !DILocation(line: 322, column: 51, scope: !142)
!281 = !DILocation(line: 323, column: 47, scope: !142)
!282 = !DILocation(line: 325, column: 51, scope: !142)
!283 = !DILocation(line: 326, column: 51, scope: !142)
!284 = !DILocation(line: 328, column: 38, scope: !142)
!285 = !DILocation(line: 351, column: 15, scope: !142)
!286 = distinct !DISubprogram(name: "print_features_help", linkageName: "print_features_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!287 = distinct !DISubprogram(name: "run_features", linkageName: "run_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292, !293, !294, !295, !296, !297, !298}
!289 = !DILocalVariable(name: "format", scope: !287, file: !1, line: 368, type: !9)
!290 = !DILocalVariable(name: "has_files", scope: !287, file: !1, line: 369, type: !9)
!291 = !DILocalVariable(name: "i", scope: !287, file: !1, line: 372, type: !9)
!292 = !DILocalVariable(name: "arg", scope: !287, file: !1, line: 374, type: !9)
!293 = !DILocalVariable(name: "total", scope: !287, file: !1, line: 399, type: !9)
!294 = !DILocalVariable(name: "file_count", scope: !287, file: !1, line: 400, type: !9)
!295 = !DILocalVariable(name: "arg", scope: !287, file: !1, line: 405, type: !9)
!296 = !DILocalVariable(name: "file_cstr", scope: !287, file: !1, line: 410, type: !9)
!297 = !DILocalVariable(name: "source", scope: !287, file: !1, line: 411, type: !9)
!298 = !DILocalVariable(name: "found", scope: !287, file: !1, line: 418, type: !9)
!299 = !DILocation(line: 368, column: 5, scope: !287)
!300 = !DILocation(line: 368, scope: !287)
!301 = !DILocation(line: 369, column: 5, scope: !287)
!302 = !DILocation(line: 369, scope: !287)
!303 = !DILocation(line: 372, column: 5, scope: !287)
!304 = !DILocation(line: 372, scope: !287)
!305 = !DILocation(line: 373, column: 5, scope: !287)
!306 = !DILocation(line: 374, column: 9, scope: !287)
!307 = !DILocation(line: 374, scope: !287)
!308 = !DILocation(line: 384, column: 11, scope: !287)
!309 = !DILocation(line: 377, column: 13, scope: !287)
!310 = !DILocation(line: 380, column: 20, scope: !287)
!311 = !DILocation(line: 382, column: 23, scope: !287)
!312 = !DILocation(line: 399, column: 5, scope: !287)
!313 = !DILocation(line: 399, scope: !287)
!314 = !DILocation(line: 400, column: 5, scope: !287)
!315 = !DILocation(line: 400, scope: !287)
!316 = !DILocation(line: 403, column: 7, scope: !287)
!317 = !DILocation(line: 404, column: 5, scope: !287)
!318 = !DILocation(line: 405, column: 9, scope: !287)
!319 = !DILocation(line: 405, scope: !287)
!320 = !DILocation(line: 423, column: 11, scope: !287)
!321 = !DILocation(line: 407, column: 15, scope: !287)
!322 = !DILocation(line: 408, column: 13, scope: !287)
!323 = !DILocation(line: 410, column: 9, scope: !287)
!324 = !DILocation(line: 410, scope: !287)
!325 = !DILocation(line: 411, column: 9, scope: !287)
!326 = !DILocation(line: 411, scope: !287)
!327 = !DILocation(line: 415, column: 15, scope: !287)
!328 = !DILocation(line: 416, column: 13, scope: !287)
!329 = !DILocation(line: 418, column: 9, scope: !287)
!330 = !DILocation(line: 418, scope: !287)
!331 = !DILocation(line: 419, column: 15, scope: !287)
!332 = !DILocation(line: 421, column: 24, scope: !287)

; ModuleID = 'bootstrap/stage2/src/driver.vl'
source_filename = "bootstrap/stage2/src/driver.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirDecl = type { i8, i64 }

@.vstr = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"arm64-apple-macosx14.0.0\00" }>
@.vstr.1 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"Usage: vela [options] <input.vl>\00" }>
@.vstr.2 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"       vela --emit-dir <dir> <file1.vl> [file2.vl ...]\00" }>
@.vstr.3 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"       vela fmt [options] <file.vl>\00" }>
@.vstr.4 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"       vela lint [options] <file.vl>\00" }>
@.vstr.5 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"       vela mod <command> [options]\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"       vela lsp\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Commands:\00" }>
@.vstr.9 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"  fmt              Format source file (canonical style)\00" }>
@.vstr.10 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"  lint             Run lint checks on source file\00" }>
@.vstr.11 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"  mod              Module manager (init, add)\00" }>
@.vstr.12 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"  lsp              Start Language Server Protocol server (stdio)\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Compiler options:\00" }>
@.vstr.15 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"  -o <file>        Write output to <file>\00" }>
@.vstr.16 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"  --link <file>    Link positional .o inputs into <file> (requires --target)\00" }>
@.vstr.17 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"  --linker-script <file> Pass linker script through to --link\00" }>
@.vstr.18 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"  --target <triple> Set target triple (default: host)\00" }>
@.vstr.19 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c"  --emit <mode>    Output mode: llvm-ir (default), obj, asm, hir, mir\00" }>
@.vstr.20 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"  --emit-dir <dir> Multi-file: write per-file .ll to directory\00" }>
@.vstr.21 = internal constant <{ i64, [71 x i8] }> <{ i64 70, [71 x i8] c"  --emit-meta-dir <dir> Also write per-file .vlmeta interface metadata\00" }>
@.vstr.22 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"  --test           Compile and emit test harness\00" }>
@.vstr.23 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"  --test-filter <s> Only run tests whose name contains <s>\00" }>
@.vstr.24 = internal constant <{ i64, [73 x i8] }> <{ i64 72, [73 x i8] c"  --dump-hir       Dump HIR declarations (with --emit hir or standalone)\00" }>
@.vstr.25 = internal constant <{ i64, [79 x i8] }> <{ i64 78, [79 x i8] c"  --dump-mir       Dump MIR per-function stats (with --emit mir or standalone)\00" }>
@.vstr.26 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"  --no-typed-abi   Disable typed ABI (use i64 ABI fallback)\00" }>
@.vstr.27 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"  --check          Type-check only (no codegen)\00" }>
@.vstr.28 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"  --hir            Enable HIR validation (default: on)\00" }>
@.vstr.29 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"  --no-hir         Disable HIR validation (implies --no-mir)\00" }>
@.vstr.30 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"  --mir            Enable MIR analysis (default: on, implies --hir)\00" }>
@.vstr.31 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"  --no-mir         Disable MIR analysis\00" }>
@.vstr.32 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"  --version        Print version and exit\00" }>
@.vstr.33 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"  -h, --help       Print this help and exit\00" }>
@.vstr.34 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: could not open file\00" }>
@.vstr.35 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela: error: empty or unreadable file\00" }>
@.vstr.36 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela: error: out of memory\00" }>
@.vstr.37 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: failed to read file\00" }>
@.vstr.38 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"HIR declarations:\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  fn \00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  struct \00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  enum \00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  impl \00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  trait \00" }>

declare i32 @__libc_open(ptr, i32, i32)

declare i64 @__libc_read(i32, ptr, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare void @__libc_exit(i32)

declare ptr @__vela_page_alloc(i64)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @LLVMDisposeMessage(i64)

declare ptr @__vela_raw_cstr(i64)

declare i64 @get_default_triple()

define ptr @default_target_triple() !dbg !2 {
entry:
  %call = call i64 @get_default_triple(), !dbg !9
  %raw = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %raw, align 8, !dbg !9
    #dbg_declare(ptr %raw, !6, !DIExpression(), !10)
  %eq = icmp eq i64 %call, 0, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %call1 = call ptr @__vela_raw_cstr(i64 %call), !dbg !12
  %r.nat = ptrtoint ptr %call1 to i64, !dbg !12
  %result = alloca i64, align 8, !dbg !12
  store i64 %r.nat, ptr %result, align 8, !dbg !12
    #dbg_declare(ptr %result, !8, !DIExpression(), !13)
  call void @LLVMDisposeMessage(i64 %call), !dbg !12
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14
}

define void @print_usage() !dbg !15 {
entry:
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [71 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [73 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !14
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !14
  ret void, !dbg !14
}

define ptr @read_file(i64 %0, ptr %1) !dbg !16 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %path_cstr, align 8, !dbg !14
  %path = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %path, align 8, !dbg !14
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
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !22
  call void @__libc_exit(i32 1), !dbg !22
  br label %merge, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !22
  %a.i32 = trunc i64 %p.nat to i32, !dbg !24
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !24
  %size = alloca i64, align 8, !dbg !24
  store i64 %call2, ptr %size, align 8, !dbg !24
    #dbg_declare(ptr %size, !19, !DIExpression(), !25)
  %a.i323 = trunc i64 %p.nat to i32, !dbg !24
  %call4 = call i64 @__libc_lseek(i32 %a.i323, i64 0, i32 0), !dbg !24
  %le = icmp sle i64 %call2, 0, !dbg !24
  %le.i64 = zext i1 %le to i64, !dbg !24
  %cond5 = trunc i64 %le.i64 to i1, !dbg !24
  br i1 %cond5, label %then6, label %else7, !dbg !24

then6:                                            ; preds = %merge
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !24
  %a.i329 = trunc i64 %p.nat to i32, !dbg !24
  %call10 = call i32 @__libc_close(i32 %a.i329), !dbg !24
  %p.nat11 = sext i32 %call10 to i64, !dbg !24
  call void @__libc_exit(i32 1), !dbg !24
  br label %merge8, !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7, %then6
  %ifval12 = phi i64 [ 0, %then6 ], [ 0, %else7 ], !dbg !24
  %add = add i64 %call2, 1, !dbg !26
  %call13 = call ptr @__vela_page_alloc(i64 %add), !dbg !26
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !26
  %buf = alloca i64, align 8, !dbg !26
  store i64 %r.nat, ptr %buf, align 8, !dbg !26
    #dbg_declare(ptr %buf, !20, !DIExpression(), !27)
  %eq = icmp eq i64 %r.nat, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond14, label %then15, label %else16, !dbg !26

then15:                                           ; preds = %merge8
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !26
  %call19 = call i32 @__libc_close(i32 %a.i3218), !dbg !26
  %p.nat20 = sext i32 %call19 to i64, !dbg !26
  call void @__libc_exit(i32 1), !dbg !26
  br label %merge17, !dbg !26

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !26

merge17:                                          ; preds = %else16, %then15
  %ifval21 = phi i64 [ 0, %then15 ], [ 0, %else16 ], !dbg !26
  %a.i3222 = trunc i64 %p.nat to i32, !dbg !28
  %a.ptr23 = inttoptr i64 %r.nat to ptr, !dbg !28
  %call24 = call i64 @__libc_read(i32 %a.i3222, ptr %a.ptr23, i64 %call2), !dbg !28
  %bytes_read = alloca i64, align 8, !dbg !28
  store i64 %call24, ptr %bytes_read, align 8, !dbg !28
    #dbg_declare(ptr %bytes_read, !21, !DIExpression(), !29)
  %a.i3225 = trunc i64 %p.nat to i32, !dbg !28
  %call26 = call i32 @__libc_close(i32 %a.i3225), !dbg !28
  %p.nat27 = sext i32 %call26 to i64, !dbg !28
  %lt28 = icmp slt i64 %call24, 0, !dbg !30
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !30
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !30
  br i1 %cond30, label %then31, label %else32, !dbg !30

then31:                                           ; preds = %merge17
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !30
  call void @__libc_exit(i32 1), !dbg !30
  br label %merge33, !dbg !30

else32:                                           ; preds = %merge17
  br label %merge33, !dbg !30

merge33:                                          ; preds = %else32, %then31
  %ifval34 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !30
  %add35 = add i64 %r.nat, %call24, !dbg !30
  %mul = mul i64 %ifval34, %add35, !dbg !30
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.nat, i64 %call24), !dbg !31
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define void @print_hir_decl_names(ptr %0) !dbg !32 {
entry:
  %lowerer = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %lowerer, align 8, !dbg !31
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %lowerer1 = load i64, ptr %lowerer, align 8, !dbg !37
  %call = call i64 @Lowerer.get_decl_count(i64 %lowerer1), !dbg !37
  %n = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %n, align 8, !dbg !37
    #dbg_declare(ptr %n, !34, !DIExpression(), !38)
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
    #dbg_declare(ptr %i, !35, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !41
  %lt = icmp slt i64 %i2, %call, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %lowerer3 = load i64, ptr %lowerer, align 8, !dbg !42
  %i4 = load i64, ptr %i, align 8, !dbg !42
  %call5 = call i64 @Lowerer.get_decl(i64 %lowerer3, i64 %i4), !dbg !42
  %d = alloca i64, align 8, !dbg !42
  store i64 %call5, ptr %d, align 8, !dbg !42
    #dbg_declare(ptr %d, !36, !DIExpression(), !43)
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %is.null = icmp eq i64 %call5, 0, !dbg !42
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !42

while.end:                                        ; preds = %while.cond
  ret void, !dbg !44

tag.gep:                                          ; preds = %while.body
  %subj.ptr = inttoptr i64 %call5 to ptr, !dbg !42
  %tag.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr, i32 0, i32 0, !dbg !42
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !42
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !42
  br label %tag.done, !dbg !42

tag.null:                                         ; preds = %while.body
  %tag.mask = and i64 %call5, 255, !dbg !42
  br label %tag.done, !dbg !42

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !42
  %ctor.ptr = call ptr @HirDecl.Fn(), !dbg !42
  %ctag.ptr = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr, i32 0, i32 0, !dbg !42
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !42
  %ctag = zext i8 %ctag.i8 to i64, !dbg !42
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; preds = %match.arm45, %match.next38, %match.arm32, %match.arm19, %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  %i57 = load i64, ptr %i, align 8, !dbg !44
  %add = add i64 %i57, 1, !dbg !44
  store i64 %add, ptr %i, align 8, !dbg !44
  br label %while.cond, !dbg !44

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call5 to ptr, !dbg !42
  %pay.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2, i32 0, i32 1, !dbg !42
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !42
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !42
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr), !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @HirDecl.Struct(), !dbg !42
  %ctag.ptr8 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr7, i32 0, i32 0, !dbg !42
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !42
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !42
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !42
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !42

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %call5 to ptr, !dbg !42
  %pay.ptr14 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr213, i32 0, i32 1, !dbg !42
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %xm.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !42
  %fget17 = call i64 @StructHirDecl.__field_get_name(ptr %xm.ptr16), !dbg !42
  %a.ptr18 = inttoptr i64 %fget17 to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr18), !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42

match.next12:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @HirDecl.Enum(), !dbg !42
  %ctag.ptr21 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr20, i32 0, i32 0, !dbg !42
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !42
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !42
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !42
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !42

match.arm19:                                      ; preds = %match.next12
  %subj.ptr226 = inttoptr i64 %call5 to ptr, !dbg !42
  %pay.ptr27 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr226, i32 0, i32 1, !dbg !42
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %xm.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !42
  %fget30 = call i64 @EnumHirDecl.__field_get_name(ptr %xm.ptr29), !dbg !42
  %a.ptr31 = inttoptr i64 %fget30 to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr31), !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42

match.next25:                                     ; preds = %match.next12
  %ctor.ptr33 = call ptr @HirDecl.Impl(), !dbg !42
  %ctag.ptr34 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr33, i32 0, i32 0, !dbg !42
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !42
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !42
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !42
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !42

match.arm32:                                      ; preds = %match.next25
  %subj.ptr239 = inttoptr i64 %call5 to ptr, !dbg !42
  %pay.ptr40 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr239, i32 0, i32 1, !dbg !42
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %xm.ptr42 = inttoptr i64 %payload41 to ptr, !dbg !42
  %fget43 = call i64 @ImplHirDecl.__field_get_type_name(ptr %xm.ptr42), !dbg !42
  %a.ptr44 = inttoptr i64 %fget43 to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr44), !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42

match.next38:                                     ; preds = %match.next25
  %ctor.ptr46 = call ptr @HirDecl.Trait(), !dbg !42
  %ctag.ptr47 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr46, i32 0, i32 0, !dbg !42
  %ctag.i848 = load i8, ptr %ctag.ptr47, align 1, !dbg !42
  %ctag49 = zext i8 %ctag.i848 to i64, !dbg !42
  %match.cmp50 = icmp eq i64 %tag, %ctag49, !dbg !42
  br i1 %match.cmp50, label %match.arm45, label %match.end, !dbg !42

match.arm45:                                      ; preds = %match.next38
  %subj.ptr251 = inttoptr i64 %call5 to ptr, !dbg !42
  %pay.ptr52 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr251, i32 0, i32 1, !dbg !42
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !42
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !42
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !42
  %fget55 = call i64 @TraitHirDecl.__field_get_name(ptr %xm.ptr54), !dbg !42
  %a.ptr56 = inttoptr i64 %fget55 to ptr, !dbg !42
  call void @eprintln(ptr %a.ptr56), !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  br label %match.end, !dbg !42
}

declare i64 @Lowerer.get_decl_count(i64)

declare i64 @Lowerer.get_decl(i64, i64)

declare ptr @HirDecl.Fn(i64)

declare i64 @FnHirDecl.__field_get_name(i64)

declare ptr @HirDecl.Struct(i64)

declare i64 @StructHirDecl.__field_get_name(i64)

declare ptr @HirDecl.Enum(i64)

declare i64 @EnumHirDecl.__field_get_name(i64)

declare ptr @HirDecl.Impl(i64)

declare i64 @ImplHirDecl.__field_get_type_name(i64)

declare ptr @HirDecl.Trait(i64)

declare i64 @TraitHirDecl.__field_get_name(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/driver.vl", directory: ".")
!2 = distinct !DISubprogram(name: "default_target_triple", linkageName: "default_target_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 24, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 28, type: !7)
!9 = !DILocation(line: 24, column: 5, scope: !2)
!10 = !DILocation(line: 24, scope: !2)
!11 = !DILocation(line: 26, column: 9, scope: !2)
!12 = !DILocation(line: 28, column: 5, scope: !2)
!13 = !DILocation(line: 28, scope: !2)
!14 = !DILocation(line: 30, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "print_usage", linkageName: "print_usage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = distinct !DISubprogram(name: "read_file", linkageName: "read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19, !20, !21}
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 74, type: !7)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 80, type: !7)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 89, type: !7)
!21 = !DILocalVariable(name: "bytes_read", scope: !16, file: !1, line: 96, type: !7)
!22 = !DILocation(line: 74, column: 5, scope: !16)
!23 = !DILocation(line: 74, scope: !16)
!24 = !DILocation(line: 80, column: 5, scope: !16)
!25 = !DILocation(line: 80, scope: !16)
!26 = !DILocation(line: 89, column: 5, scope: !16)
!27 = !DILocation(line: 89, scope: !16)
!28 = !DILocation(line: 96, column: 5, scope: !16)
!29 = !DILocation(line: 96, scope: !16)
!30 = !DILocation(line: 104, column: 25, scope: !16)
!31 = !DILocation(line: 105, column: 5, scope: !16)
!32 = distinct !DISubprogram(name: "print_hir_decl_names", linkageName: "print_hir_decl_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36}
!34 = !DILocalVariable(name: "n", scope: !32, file: !1, line: 114, type: !7)
!35 = !DILocalVariable(name: "i", scope: !32, file: !1, line: 115, type: !7)
!36 = !DILocalVariable(name: "d", scope: !32, file: !1, line: 117, type: !7)
!37 = !DILocation(line: 114, column: 5, scope: !32)
!38 = !DILocation(line: 114, scope: !32)
!39 = !DILocation(line: 115, column: 5, scope: !32)
!40 = !DILocation(line: 115, scope: !32)
!41 = !DILocation(line: 116, column: 5, scope: !32)
!42 = !DILocation(line: 117, column: 9, scope: !32)
!43 = !DILocation(line: 117, scope: !32)
!44 = !DILocation(line: 140, column: 11, scope: !32)

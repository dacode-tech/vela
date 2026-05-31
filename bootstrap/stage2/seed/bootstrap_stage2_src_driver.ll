; ModuleID = 'bootstrap/stage2/src/driver.vl'
source_filename = "bootstrap/stage2/src/driver.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
@.vstr.32 = internal constant <{ i64, [70 x i8] }> <{ i64 69, [70 x i8] c"  --show-profile   Print resolved runtime profile for target and exit\00" }>
@.vstr.33 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"  --version        Print version and exit\00" }>
@.vstr.34 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"  -h, --help       Print this help and exit\00" }>
@.vstr.35 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: could not open file\00" }>
@.vstr.36 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela: error: empty or unreadable file\00" }>
@.vstr.37 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela: error: out of memory\00" }>
@.vstr.38 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela: error: failed to read file\00" }>
@.vstr.39 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"HIR declarations:\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"  fn \00" }>
@.vstr.41 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  struct \00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  enum \00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  impl \00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  trait \00" }>

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__libc_exit(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @LLVMDisposeMessage(i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @get_default_triple()

define i64 @default_target_triple() !dbg !2 {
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %call1 = call i64 @__vela_raw_cstr(i64 %call), !dbg !12
  %result = alloca i64, align 8, !dbg !12
  store i64 %call1, ptr %result, align 8, !dbg !12
    #dbg_declare(ptr %result, !8, !DIExpression(), !13)
  %call2 = call i64 @LLVMDisposeMessage(i64 %call), !dbg !12
  ret i64 %call1, !dbg !14
}

define i64 @print_usage() !dbg !15 {
entry:
  %call = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !14
  %call1 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !14
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !14
  %call3 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !14
  %call4 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !14
  %call5 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !14
  %call6 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !14
  %call7 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !14
  %call8 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !14
  %call9 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !14
  %call10 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !14
  %call11 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !14
  %call12 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !14
  %call13 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !14
  %call14 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !14
  %call15 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !14
  %call16 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !14
  %call17 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !14
  %call18 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !14
  %call19 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !14
  %call20 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [71 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !14
  %call21 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !14
  %call22 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !14
  %call23 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [73 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !14
  %call24 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !14
  %call25 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !14
  %call26 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !14
  %call27 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !14
  %call28 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !14
  %call29 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !14
  %call30 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !14
  %call31 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [70 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !14
  %call32 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !14
  %call33 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !14
  ret i64 %call33, !dbg !14
}

define i64 @read_file(i64 %0, i64 %1) !dbg !16 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %path_cstr, align 8, !dbg !14
  %path = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %path, align 8, !dbg !14
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !22, !tbaa !23
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !22
  %fd = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %fd, align 8, !dbg !22
    #dbg_declare(ptr %fd, !18, !DIExpression(), !27)
  %lt = icmp slt i64 %call, 0, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !22
  %call3 = call i64 @__libc_exit(i64 1), !dbg !22
  br label %merge, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !22
  %call4 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !28
  %size = alloca i64, align 8, !dbg !28
  store i64 %call4, ptr %size, align 8, !dbg !28
    #dbg_declare(ptr %size, !19, !DIExpression(), !29)
  %call5 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !28
  %le = icmp sle i64 %call4, 0, !dbg !28
  %le.i64 = zext i1 %le to i64, !dbg !28
  %cond6 = trunc i64 %le.i64 to i1, !dbg !28
  br i1 %cond6, label %then7, label %else8, !dbg !28

then7:                                            ; preds = %merge
  %call10 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !28
  %call11 = call i64 @__libc_close(i64 %call), !dbg !28
  %call12 = call i64 @__libc_exit(i64 1), !dbg !28
  br label %merge9, !dbg !28

else8:                                            ; preds = %merge
  br label %merge9, !dbg !28

merge9:                                           ; preds = %else8, %then7
  %ifval13 = phi i64 [ %call12, %then7 ], [ 0, %else8 ], !dbg !28
  %add = add i64 %call4, 1, !dbg !30
  %call14 = call i64 @__vela_page_alloc(i64 %add), !dbg !30
  %buf = alloca i64, align 8, !dbg !30
  store i64 %call14, ptr %buf, align 8, !dbg !30
    #dbg_declare(ptr %buf, !20, !DIExpression(), !31)
  %eq = icmp eq i64 %call14, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond15, label %then16, label %else17, !dbg !30

then16:                                           ; preds = %merge9
  %call19 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !30
  %call20 = call i64 @__libc_close(i64 %call), !dbg !30
  %call21 = call i64 @__libc_exit(i64 1), !dbg !30
  br label %merge18, !dbg !30

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !30

merge18:                                          ; preds = %else17, %then16
  %ifval22 = phi i64 [ %call21, %then16 ], [ 0, %else17 ], !dbg !30
  %call23 = call i64 @__libc_read(i64 %call, i64 %call14, i64 %call4), !dbg !32
  %bytes_read = alloca i64, align 8, !dbg !32
  store i64 %call23, ptr %bytes_read, align 8, !dbg !32
    #dbg_declare(ptr %bytes_read, !21, !DIExpression(), !33)
  %call24 = call i64 @__libc_close(i64 %call), !dbg !32
  %lt25 = icmp slt i64 %call23, 0, !dbg !34
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !34
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !34
  br i1 %cond27, label %then28, label %else29, !dbg !34

then28:                                           ; preds = %merge18
  %call31 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !34
  %call32 = call i64 @__libc_exit(i64 1), !dbg !34
  br label %merge30, !dbg !34

else29:                                           ; preds = %merge18
  br label %merge30, !dbg !34

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !34
  %add34 = add i64 %call14, %call23, !dbg !34
  %mul = mul i64 %ifval33, %add34, !dbg !34
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call14, i64 %call23), !dbg !35
  ret i64 %strlit, !dbg !35
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define i64 @print_hir_decl_names(i64 %0) !dbg !36 {
entry:
  %lowerer = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %lowerer, align 8, !dbg !35
  %call = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !35
  %lowerer1 = load i64, ptr %lowerer, align 8, !dbg !41, !tbaa !23
  %call2 = call i64 @Lowerer.get_decl_count(i64 %lowerer1), !dbg !41
  %n = alloca i64, align 8, !dbg !41
  store i64 %call2, ptr %n, align 8, !dbg !41
    #dbg_declare(ptr %n, !38, !DIExpression(), !42)
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43, !tbaa !23
    #dbg_declare(ptr %i, !39, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %match.end, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !45, !tbaa !23
  %lt = icmp slt i64 %i3, %call2, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %lowerer4 = load i64, ptr %lowerer, align 8, !dbg !46, !tbaa !23
  %i5 = load i64, ptr %i, align 8, !dbg !46, !tbaa !23
  %call6 = call i64 @Lowerer.get_decl(i64 %lowerer4, i64 %i5), !dbg !46
  %d = alloca i64, align 8, !dbg !46
  store i64 %call6, ptr %d, align 8, !dbg !46
    #dbg_declare(ptr %d, !40, !DIExpression(), !47)
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %call6, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 0, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !48

match.end:                                        ; preds = %match.arm35, %match.next29, %match.arm27, %match.arm18, %match.arm9, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !46
  %i43 = load i64, ptr %i, align 8, !dbg !48, !tbaa !23
  %add = add i64 %i43, 1, !dbg !48
  store i64 %add, ptr %i, align 8, !dbg !48, !tbaa !23
  br label %while.cond, !dbg !48

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call6, 8, !dbg !46
  %call7 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !46
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %name = load i64, ptr %field, align 8, !dbg !46
  %call8 = call i64 @eprintln(i64 %name), !dbg !46
  store i64 %call8, ptr %match.res, align 8, !dbg !46
  br label %match.end, !dbg !46

match.next:                                       ; preds = %while.body
  %match.cmp10 = icmp eq i64 %tag, 1, !dbg !46
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !46

match.arm9:                                       ; preds = %match.next
  %payload12 = ashr i64 %call6, 8, !dbg !46
  %call13 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !46
  %s.ptr14 = inttoptr i64 %payload12 to ptr, !dbg !46
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !46
  %name16 = load i64, ptr %field15, align 8, !dbg !46
  %call17 = call i64 @eprintln(i64 %name16), !dbg !46
  store i64 %call17, ptr %match.res, align 8, !dbg !46
  br label %match.end, !dbg !46

match.next11:                                     ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !46
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !46

match.arm18:                                      ; preds = %match.next11
  %payload21 = ashr i64 %call6, 8, !dbg !46
  %call22 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !46
  %s.ptr23 = inttoptr i64 %payload21 to ptr, !dbg !46
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !46
  %name25 = load i64, ptr %field24, align 8, !dbg !46
  %call26 = call i64 @eprintln(i64 %name25), !dbg !46
  store i64 %call26, ptr %match.res, align 8, !dbg !46
  br label %match.end, !dbg !46

match.next20:                                     ; preds = %match.next11
  %match.cmp28 = icmp eq i64 %tag, 3, !dbg !46
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !46

match.arm27:                                      ; preds = %match.next20
  %payload30 = ashr i64 %call6, 8, !dbg !46
  %call31 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !46
  %s.ptr32 = inttoptr i64 %payload30 to ptr, !dbg !46
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !46
  %type_name = load i64, ptr %field33, align 8, !dbg !46
  %call34 = call i64 @eprintln(i64 %type_name), !dbg !46
  store i64 %call34, ptr %match.res, align 8, !dbg !46
  br label %match.end, !dbg !46

match.next29:                                     ; preds = %match.next20
  %match.cmp36 = icmp eq i64 %tag, 4, !dbg !46
  br i1 %match.cmp36, label %match.arm35, label %match.end, !dbg !46

match.arm35:                                      ; preds = %match.next29
  %payload37 = ashr i64 %call6, 8, !dbg !46
  %call38 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !46
  %s.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !46
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !46
  %name41 = load i64, ptr %field40, align 8, !dbg !46
  %call42 = call i64 @eprintln(i64 %name41), !dbg !46
  store i64 %call42, ptr %match.res, align 8, !dbg !46
  br label %match.end, !dbg !46
}

declare i64 @Lowerer.get_decl_count(i64)

declare i64 @Lowerer.get_decl(i64, i64)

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
!18 = !DILocalVariable(name: "fd", scope: !16, file: !1, line: 75, type: !7)
!19 = !DILocalVariable(name: "size", scope: !16, file: !1, line: 81, type: !7)
!20 = !DILocalVariable(name: "buf", scope: !16, file: !1, line: 90, type: !7)
!21 = !DILocalVariable(name: "bytes_read", scope: !16, file: !1, line: 97, type: !7)
!22 = !DILocation(line: 75, column: 5, scope: !16)
!23 = !{!24, !24, i64 0}
!24 = !{!"vela_i64", !25, i64 0}
!25 = !{!"omnipotent_char", !26, i64 0}
!26 = !{!"Vela TBAA"}
!27 = !DILocation(line: 75, scope: !16)
!28 = !DILocation(line: 81, column: 5, scope: !16)
!29 = !DILocation(line: 81, scope: !16)
!30 = !DILocation(line: 90, column: 5, scope: !16)
!31 = !DILocation(line: 90, scope: !16)
!32 = !DILocation(line: 97, column: 5, scope: !16)
!33 = !DILocation(line: 97, scope: !16)
!34 = !DILocation(line: 105, column: 25, scope: !16)
!35 = !DILocation(line: 106, column: 5, scope: !16)
!36 = distinct !DISubprogram(name: "print_hir_decl_names", linkageName: "print_hir_decl_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40}
!38 = !DILocalVariable(name: "n", scope: !36, file: !1, line: 115, type: !7)
!39 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 116, type: !7)
!40 = !DILocalVariable(name: "d", scope: !36, file: !1, line: 118, type: !7)
!41 = !DILocation(line: 115, column: 5, scope: !36)
!42 = !DILocation(line: 115, scope: !36)
!43 = !DILocation(line: 116, column: 5, scope: !36)
!44 = !DILocation(line: 116, scope: !36)
!45 = !DILocation(line: 117, column: 5, scope: !36)
!46 = !DILocation(line: 118, column: 9, scope: !36)
!47 = !DILocation(line: 118, scope: !36)
!48 = !DILocation(line: 141, column: 11, scope: !36)

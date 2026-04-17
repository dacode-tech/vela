; ModuleID = 'bootstrap/stage2/src/codegen/target/x86_64.vl'
source_filename = "bootstrap/stage2/src/codegen/target/x86_64.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"x86_64-unknown-linux-gnu\00" }>
@.vstr.1 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"x86_64-unknown-linux-musl\00" }>
@.vstr.2 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"x86_64-apple-darwin\00" }>
@.vstr.3 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"x86_64-pc-windows-msvc\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"x86_64-pc-windows-gnu\00" }>
@.vstr.5 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"x86_64-unknown-freebsd\00" }>
@.vstr.6 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"x86_64-unknown-openbsd\00" }>
@.vstr.7 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"x86_64-unknown-linux-gnu\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Linux (glibc)\00" }>
@.vstr.9 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Linux (musl)\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macOS\00" }>
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Windows (MSVC)\00" }>
@.vstr.12 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Windows (MinGW)\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"FreeBSD\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"OpenBSD\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RAX\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RCX\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RDX\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RBX\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RSP\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RBP\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RSI\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RDI\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"R8\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"R9\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R10\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R11\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R12\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R13\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R14\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R15\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RBX\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RBP\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R12\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R13\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R14\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"R15\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RDI\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RSI\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RDI\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RSI\00" }>
@.vstr.42 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128\00" }>
@.vstr.43 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128\00" }>
@.vstr.44 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128\00" }>
@.vstr.45 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.47 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"x86-64 requires 64-bit pointer size\00" }>
@.vstr.48 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"x86-64 baseline requires SSE2 support\00" }>
@.vstr.49 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"AVX-512 requires AVX2 support\00" }>
@.vstr.50 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"AVX2 requires AVX support\00" }>
@.vstr.51 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"shadow stack requires CET support\00" }>
@.vstr.52 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"max_vector_width must be 128, 256, or 512\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"-dynamic-linker\00" }>
@.vstr.55 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"/lib64/ld-linux-x86-64.so.2\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lm\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-lpthread\00" }>
@.vstr.59 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"-dynamic-linker\00" }>
@.vstr.60 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"/lib/ld-musl-x86_64.so.1\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"-lSystem\00" }>
@.vstr.63 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-arch\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.65 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"-platform_version\00" }>
@.vstr.66 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"11.0\00" }>
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"11.0\00" }>
@.vstr.69 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"/machine:x64\00" }>
@.vstr.70 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"kernel32.lib\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"msvcrt.lib\00" }>
@.vstr.72 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"-lkernel32\00" }>
@.vstr.73 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"-lmsvcrt\00" }>
@.vstr.74 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-lmingw32\00" }>
@.vstr.75 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"-dynamic-linker\00" }>
@.vstr.76 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"/libexec/ld-elf.so.1\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-lthr\00" }>
@.vstr.79 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"-dynamic-linker\00" }>
@.vstr.80 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"/usr/libexec/ld.so\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.82 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-lpthread\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+cx8\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+fxsr\00" }>
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+mmx\00" }>
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+sse\00" }>
@.vstr.87 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+sse2\00" }>
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+x87\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+cx16\00" }>
@.vstr.90 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+sahf\00" }>
@.vstr.91 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+sse3\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+ssse3\00" }>
@.vstr.93 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.94 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.99 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.100 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @X86Platform.LinuxGnu() {
entry:
  ret i64 0
}

define i64 @X86Platform.LinuxMusl() {
entry:
  ret i64 1
}

define i64 @X86Platform.DarwinMacOS() {
entry:
  ret i64 2
}

define i64 @X86Platform.WindowsMsvc() {
entry:
  ret i64 3
}

define i64 @X86Platform.WindowsGnu() {
entry:
  ret i64 4
}

define i64 @X86Platform.FreeBSD() {
entry:
  ret i64 5
}

define i64 @X86Platform.OpenBSD() {
entry:
  ret i64 6
}

define ptr @x86_64_triple(i64 %0) !dbg !2 {
entry:
  %platform = alloca i64, align 8
  store i64 %0, ptr %platform, align 8
  %platform1 = load i64, ptr %platform, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %platform1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !6

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !12
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @x86_64_platform_name(i64 %0) !dbg !13 {
entry:
  %platform = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %platform, align 8, !dbg !6
  %platform1 = load i64, ptr %platform, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %platform1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !15

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !19
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !19

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !20
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !20

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !21
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !21

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !14
}

define i64 @X86CallingConv.SystemV() {
entry:
  ret i64 0, !dbg !15
}

define i64 @X86CallingConv.Win64() {
entry:
  ret i64 1, !dbg !15
}

define i64 @X86CallingConv.Vectorcall() {
entry:
  ret i64 2, !dbg !15
}

define i64 @X86CallingConv.Sysv_Abi() {
entry:
  ret i64 3, !dbg !15
}

define i64 @X86AbiInfo.__field_get_convention(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %convention = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %convention, !dbg !15
}

define i64 @X86AbiInfo.__field_set_convention(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_int_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  %int_arg_regs = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %int_arg_regs, !dbg !15
}

define i64 @X86AbiInfo.__field_set_int_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_float_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  %float_arg_regs = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %float_arg_regs, !dbg !15
}

define i64 @X86AbiInfo.__field_set_float_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_shadow_space(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  %shadow_space = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %shadow_space, !dbg !15
}

define i64 @X86AbiInfo.__field_set_shadow_space(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_red_zone(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  %red_zone = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %red_zone, !dbg !15
}

define i64 @X86AbiInfo.__field_set_red_zone(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_stack_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !15
  %stack_alignment = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %stack_alignment, !dbg !15
}

define i64 @X86AbiInfo.__field_set_stack_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_return_in_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !15
  %return_in_regs = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %return_in_regs, !dbg !15
}

define i64 @X86AbiInfo.__field_set_return_in_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @X86AbiInfo.__field_get_max_reg_return_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !15
  %max_reg_return_size = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %max_reg_return_size, !dbg !15
}

define i64 @X86AbiInfo.__field_set_max_reg_return_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define internal ptr @make_sysv_abi() !dbg !22 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 0, ptr %field, align 8, !dbg !23
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 6, ptr %field1, align 8, !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 8, ptr %field2, align 8, !dbg !23
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 0, ptr %field3, align 8, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 1, ptr %field4, align 8, !dbg !23
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !23
  store i64 16, ptr %field5, align 8, !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !23
  store i64 1, ptr %field6, align 8, !dbg !23
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !23
  store i64 16, ptr %field7, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23
}

declare noalias ptr @malloc(i32)

define internal ptr @make_win64_abi() !dbg !24 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 1, ptr %field, align 8, !dbg !25
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 4, ptr %field1, align 8, !dbg !25
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 4, ptr %field2, align 8, !dbg !25
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !25
  store i64 32, ptr %field3, align 8, !dbg !25
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !25
  store i64 0, ptr %field4, align 8, !dbg !25
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !25
  store i64 16, ptr %field5, align 8, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !25
  store i64 1, ptr %field6, align 8, !dbg !25
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !25
  store i64 8, ptr %field7, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

define ptr @x86_64_abi_info(i64 %0) !dbg !26 {
entry:
  %platform = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %platform, align 8, !dbg !25
  %platform1 = load i64, ptr %platform, align 8, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %platform1, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 3, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  %call37 = call ptr @make_sysv_abi(), !dbg !28
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !28
  %ret.ptr39 = inttoptr i64 %r.nat38 to ptr, !dbg !28
  ret ptr %ret.ptr39, !dbg !28

match.arm:                                        ; preds = %entry
  %call = call ptr @make_win64_abi(), !dbg !29
  %r.nat = ptrtoint ptr %call to i64, !dbg !29
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !29
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !29

match.arm2:                                       ; preds = %match.next
  %call5 = call ptr @make_win64_abi(), !dbg !30
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !30
  %ret.ptr7 = inttoptr i64 %r.nat6 to ptr, !dbg !30
  ret ptr %ret.ptr7, !dbg !30

match.next4:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !30

match.arm8:                                       ; preds = %match.next4
  %call11 = call ptr @make_sysv_abi(), !dbg !31
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !31
  %ret.ptr13 = inttoptr i64 %r.nat12 to ptr, !dbg !31
  ret ptr %ret.ptr13, !dbg !31

match.next10:                                     ; preds = %match.next4
  %match.cmp15 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !31

match.arm14:                                      ; preds = %match.next10
  %call17 = call ptr @make_sysv_abi(), !dbg !32
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !32
  %ret.ptr19 = inttoptr i64 %r.nat18 to ptr, !dbg !32
  ret ptr %ret.ptr19, !dbg !32

match.next16:                                     ; preds = %match.next10
  %match.cmp21 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !32

match.arm20:                                      ; preds = %match.next16
  %call23 = call ptr @make_sysv_abi(), !dbg !33
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !33
  %ret.ptr25 = inttoptr i64 %r.nat24 to ptr, !dbg !33
  ret ptr %ret.ptr25, !dbg !33

match.next22:                                     ; preds = %match.next16
  %match.cmp27 = icmp eq i64 %tag, 5, !dbg !33
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !33

match.arm26:                                      ; preds = %match.next22
  %call29 = call ptr @make_sysv_abi(), !dbg !34
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !34
  %ret.ptr31 = inttoptr i64 %r.nat30 to ptr, !dbg !34
  ret ptr %ret.ptr31, !dbg !34

match.next28:                                     ; preds = %match.next22
  %match.cmp33 = icmp eq i64 %tag, 6, !dbg !34
  br i1 %match.cmp33, label %match.arm32, label %match.end, !dbg !34

match.arm32:                                      ; preds = %match.next28
  %call34 = call ptr @make_sysv_abi(), !dbg !27
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !27
  %ret.ptr36 = inttoptr i64 %r.nat35 to ptr, !dbg !27
  ret ptr %ret.ptr36, !dbg !27
}

define i64 @X86RegClass.GeneralPurpose() {
entry:
  ret i64 0, !dbg !28
}

define i64 @X86RegClass.FloatingPoint() {
entry:
  ret i64 1, !dbg !28
}

define i64 @X86RegClass.Vector() {
entry:
  ret i64 2, !dbg !28
}

define i64 @X86RegClass.Segment() {
entry:
  ret i64 3, !dbg !28
}

define i64 @X86RegClass.Control() {
entry:
  ret i64 4, !dbg !28
}

define i64 @X86RegClass.Debug() {
entry:
  ret i64 5, !dbg !28
}

define i64 @X86Register.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !28
  %name = load i64, ptr %f.ptr, align 8, !dbg !28
  ret i64 %name, !dbg !28
}

define i64 @X86Register.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !28
  store i64 %1, ptr %f.ptr, align 8, !dbg !28
  ret i64 0, !dbg !28
}

define i64 @X86Register.__field_get_class(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !28
  %class = load i64, ptr %f.ptr, align 8, !dbg !28
  ret i64 %class, !dbg !28
}

define i64 @X86Register.__field_set_class(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !28
  store i64 %1, ptr %f.ptr, align 8, !dbg !28
  ret i64 0, !dbg !28
}

define i64 @X86Register.__field_get_bit_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !28
  %bit_width = load i64, ptr %f.ptr, align 8, !dbg !28
  ret i64 %bit_width, !dbg !28
}

define i64 @X86Register.__field_set_bit_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !28
  store i64 %1, ptr %f.ptr, align 8, !dbg !28
  ret i64 0, !dbg !28
}

define i64 @X86Register.__field_get_callee_saved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !28
  %callee_saved = load i64, ptr %f.ptr, align 8, !dbg !28
  ret i64 %callee_saved, !dbg !28
}

define i64 @X86Register.__field_set_callee_saved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !28
  store i64 %1, ptr %f.ptr, align 8, !dbg !28
  ret i64 0, !dbg !28
}

define i64 @X86Register.__field_get_allocatable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !28
  %allocatable = load i64, ptr %f.ptr, align 8, !dbg !28
  ret i64 %allocatable, !dbg !28
}

define i64 @X86Register.__field_set_allocatable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !28
  store i64 %1, ptr %f.ptr, align 8, !dbg !28
  ret i64 0, !dbg !28
}

define internal ptr @gp_reg(ptr %0, i1 %1, i1 %2) !dbg !35 {
entry:
  %name = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %name, align 8, !dbg !28
  %callee_saved = alloca i64, align 8, !dbg !28
  %p.nat = zext i1 %1 to i64, !dbg !28
  store i64 %p.nat, ptr %callee_saved, align 8, !dbg !28
  %allocatable = alloca i64, align 8, !dbg !28
  %p.nat1 = zext i1 %2 to i64, !dbg !28
  store i64 %p.nat1, ptr %allocatable, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %name2 = load ptr, ptr %name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %v.i64, ptr %field, align 8, !dbg !36
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 0, ptr %field3, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 64, ptr %field4, align 8, !dbg !36
  %callee_saved5 = load i64, ptr %callee_saved, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 %callee_saved5, ptr %field6, align 8, !dbg !36
  %allocatable7 = load i64, ptr %allocatable, align 8, !dbg !36
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !36
  store i64 %allocatable7, ptr %field8, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36
}

define ptr @x86_64_gp_registers() !dbg !37 {
entry:
  %regs = alloca i64, align 8, !dbg !41
  %call = call i64 @List.new(), !dbg !41
  store i64 %call, ptr %regs, align 8, !dbg !41
    #dbg_declare(ptr %regs, !39, !DIExpression(), !42)
  %regs1 = load i64, ptr %regs, align 8, !dbg !41
  %call2 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !41
  %call3 = call i64 @List.push(i64 %regs1, i64 %r.nat), !dbg !41
  %regs4 = load i64, ptr %regs, align 8, !dbg !41
  %call5 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !41
  %call7 = call i64 @List.push(i64 %regs4, i64 %r.nat6), !dbg !41
  %regs8 = load i64, ptr %regs, align 8, !dbg !41
  %call9 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !41
  %call11 = call i64 @List.push(i64 %regs8, i64 %r.nat10), !dbg !41
  %regs12 = load i64, ptr %regs, align 8, !dbg !41
  %call13 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !41
  %call15 = call i64 @List.push(i64 %regs12, i64 %r.nat14), !dbg !41
  %regs16 = load i64, ptr %regs, align 8, !dbg !41
  %call17 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), i1 false, i1 false), !dbg !41
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !41
  %call19 = call i64 @List.push(i64 %regs16, i64 %r.nat18), !dbg !41
  %regs20 = load i64, ptr %regs, align 8, !dbg !41
  %call21 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !41
  %call23 = call i64 @List.push(i64 %regs20, i64 %r.nat22), !dbg !41
  %regs24 = load i64, ptr %regs, align 8, !dbg !41
  %call25 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !41
  %call27 = call i64 @List.push(i64 %regs24, i64 %r.nat26), !dbg !41
  %regs28 = load i64, ptr %regs, align 8, !dbg !41
  %call29 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !41
  %call31 = call i64 @List.push(i64 %regs28, i64 %r.nat30), !dbg !41
  %regs32 = load i64, ptr %regs, align 8, !dbg !41
  %call33 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !41
  %call35 = call i64 @List.push(i64 %regs32, i64 %r.nat34), !dbg !41
  %regs36 = load i64, ptr %regs, align 8, !dbg !41
  %call37 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !41
  %call39 = call i64 @List.push(i64 %regs36, i64 %r.nat38), !dbg !41
  %regs40 = load i64, ptr %regs, align 8, !dbg !41
  %call41 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !41
  %call43 = call i64 @List.push(i64 %regs40, i64 %r.nat42), !dbg !41
  %regs44 = load i64, ptr %regs, align 8, !dbg !41
  %call45 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !41
  %call47 = call i64 @List.push(i64 %regs44, i64 %r.nat46), !dbg !41
  %regs48 = load i64, ptr %regs, align 8, !dbg !41
  %call49 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !41
  %call51 = call i64 @List.push(i64 %regs48, i64 %r.nat50), !dbg !41
  %regs52 = load i64, ptr %regs, align 8, !dbg !41
  %call53 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !41
  %call55 = call i64 @List.push(i64 %regs52, i64 %r.nat54), !dbg !41
  %regs56 = load i64, ptr %regs, align 8, !dbg !41
  %call57 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !41
  %call59 = call i64 @List.push(i64 %regs56, i64 %r.nat58), !dbg !41
  %regs60 = load i64, ptr %regs, align 8, !dbg !41
  %call61 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i1 false, i1 true), !dbg !41
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !41
  %call63 = call i64 @List.push(i64 %regs60, i64 %r.nat62), !dbg !41
  %regs64 = load i64, ptr %regs, align 8, !dbg !43
  %ret.ptr = inttoptr i64 %regs64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @x86_64_callee_saved_regs(i64 %0) !dbg !44 {
entry:
  %convention = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %convention, align 8, !dbg !43
  %saved = alloca i64, align 8, !dbg !47
  %call = call i64 @List.new(), !dbg !47
  store i64 %call, ptr %saved, align 8, !dbg !47
    #dbg_declare(ptr %saved, !46, !DIExpression(), !48)
  %saved1 = load i64, ptr %saved, align 8, !dbg !47
  %call2 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !47
  %call3 = call i64 @List.push(i64 %saved1, i64 %r.nat), !dbg !47
  %saved4 = load i64, ptr %saved, align 8, !dbg !47
  %call5 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !47
  %call7 = call i64 @List.push(i64 %saved4, i64 %r.nat6), !dbg !47
  %saved8 = load i64, ptr %saved, align 8, !dbg !47
  %call9 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !47
  %call11 = call i64 @List.push(i64 %saved8, i64 %r.nat10), !dbg !47
  %saved12 = load i64, ptr %saved, align 8, !dbg !47
  %call13 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !47
  %call15 = call i64 @List.push(i64 %saved12, i64 %r.nat14), !dbg !47
  %saved16 = load i64, ptr %saved, align 8, !dbg !47
  %call17 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !47
  %call19 = call i64 @List.push(i64 %saved16, i64 %r.nat18), !dbg !47
  %saved20 = load i64, ptr %saved, align 8, !dbg !47
  %call21 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !47
  %call23 = call i64 @List.push(i64 %saved20, i64 %r.nat22), !dbg !47
  %convention24 = load i64, ptr %convention, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %convention24, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 1, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.arm47, %match.next38, %match.arm36, %match.arm33, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  %saved49 = load i64, ptr %saved, align 8, !dbg !49
  %ret.ptr = inttoptr i64 %saved49 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49

match.arm:                                        ; preds = %entry
  %saved25 = load i64, ptr %saved, align 8, !dbg !47
  %call26 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !47
  %call28 = call i64 @List.push(i64 %saved25, i64 %r.nat27), !dbg !47
  %saved29 = load i64, ptr %saved, align 8, !dbg !47
  %call30 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !47
  %call32 = call i64 @List.push(i64 %saved29, i64 %r.nat31), !dbg !47
  store i64 %call32, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next:                                       ; preds = %entry
  %match.cmp34 = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !47

match.arm33:                                      ; preds = %match.next
  br label %match.end, !dbg !47

match.next35:                                     ; preds = %match.next
  %match.cmp37 = icmp eq i64 %tag, 2, !dbg !47
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !47

match.arm36:                                      ; preds = %match.next35
  %saved39 = load i64, ptr %saved, align 8, !dbg !47
  %call40 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !47
  %call42 = call i64 @List.push(i64 %saved39, i64 %r.nat41), !dbg !47
  %saved43 = load i64, ptr %saved, align 8, !dbg !47
  %call44 = call ptr @gp_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i1 true, i1 true), !dbg !47
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !47
  %call46 = call i64 @List.push(i64 %saved43, i64 %r.nat45), !dbg !47
  store i64 %call46, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next38:                                     ; preds = %match.next35
  %match.cmp48 = icmp eq i64 %tag, 3, !dbg !47
  br i1 %match.cmp48, label %match.arm47, label %match.end, !dbg !47

match.arm47:                                      ; preds = %match.next38
  br label %match.end, !dbg !47
}

define i64 @X86TargetCaps.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !49
  %pointer_size = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %pointer_size, !dbg !49
}

define i64 @X86TargetCaps.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_sse2(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !49
  %has_sse2 = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_sse2, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_sse2(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_avx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !49
  %has_avx = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_avx, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_avx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_avx2(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !49
  %has_avx2 = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_avx2, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_avx2(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_avx512(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !49
  %has_avx512 = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_avx512, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_avx512(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_bmi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !49
  %has_bmi = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_bmi, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_bmi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_aes_ni(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !49
  %has_aes_ni = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_aes_ni, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_aes_ni(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_cet(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !49
  %has_cet = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_cet, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_cet(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_has_shadow_stack(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !49
  %has_shadow_stack = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %has_shadow_stack, !dbg !49
}

define i64 @X86TargetCaps.__field_set_has_shadow_stack(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_max_vector_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !49
  %max_vector_width = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %max_vector_width, !dbg !49
}

define i64 @X86TargetCaps.__field_set_max_vector_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_cache_line_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !49
  %cache_line_size = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %cache_line_size, !dbg !49
}

define i64 @X86TargetCaps.__field_set_cache_line_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define i64 @X86TargetCaps.__field_get_page_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !49
  %page_size = load i64, ptr %f.ptr, align 8, !dbg !49
  ret i64 %page_size, !dbg !49
}

define i64 @X86TargetCaps.__field_set_page_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !49
  store i64 %1, ptr %f.ptr, align 8, !dbg !49
  ret i64 0, !dbg !49
}

define ptr @x86_64_default_caps() !dbg !50 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 64, ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 1, ptr %field1, align 8, !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 0, ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 0, ptr %field4, align 8, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field5, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !51
  store i64 0, ptr %field6, align 8, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !51
  store i64 0, ptr %field7, align 8, !dbg !51
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !51
  store i64 0, ptr %field8, align 8, !dbg !51
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !51
  store i64 128, ptr %field9, align 8, !dbg !51
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !51
  store i64 64, ptr %field10, align 8, !dbg !51
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !51
  store i64 4096, ptr %field11, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

define ptr @x86_64_modern_caps() !dbg !52 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 64, ptr %field, align 8, !dbg !53
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 1, ptr %field1, align 8, !dbg !53
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 1, ptr %field2, align 8, !dbg !53
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 1, ptr %field3, align 8, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 0, ptr %field4, align 8, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !53
  store i64 1, ptr %field5, align 8, !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !53
  store i64 1, ptr %field6, align 8, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !53
  store i64 0, ptr %field7, align 8, !dbg !53
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !53
  store i64 0, ptr %field8, align 8, !dbg !53
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !53
  store i64 256, ptr %field9, align 8, !dbg !53
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !53
  store i64 64, ptr %field10, align 8, !dbg !53
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !53
  store i64 4096, ptr %field11, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53
}

define i64 @X86DataLayout.__field_get_endianness(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !53
  %endianness = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %endianness, !dbg !53
}

define i64 @X86DataLayout.__field_set_endianness(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_pointer_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !53
  %pointer_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %pointer_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_pointer_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_i8_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !53
  %i8_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %i8_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_i8_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_i16_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !53
  %i16_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %i16_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_i16_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_i32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !53
  %i32_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %i32_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_i32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_i64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !53
  %i64_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %i64_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_i64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_f32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !53
  %f32_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %f32_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_f32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_f64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !53
  %f64_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %f64_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_f64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_aggregate_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !53
  %aggregate_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %aggregate_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_aggregate_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_stack_natural_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !53
  %stack_natural_align = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %stack_natural_align, !dbg !53
}

define i64 @X86DataLayout.__field_set_stack_natural_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86DataLayout.__field_get_llvm_data_layout(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !53
  %llvm_data_layout = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %llvm_data_layout, !dbg !53
}

define i64 @X86DataLayout.__field_set_llvm_data_layout(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define ptr @x86_64_data_layout(i64 %0) !dbg !54 {
entry:
  %platform = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %platform, align 8, !dbg !53
  %dl = alloca ptr, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !57
    #dbg_declare(ptr %dl, !56, !DIExpression(), !58)
  %platform1 = load i64, ptr %platform, align 8, !dbg !57
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %tag = and i64 %platform1, 255, !dbg !57
  %match.cmp = icmp eq i64 %tag, 2, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

match.end:                                        ; preds = %match.arm17, %match.next16, %match.arm14, %match.arm11, %match.arm8, %match.arm5, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !59
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !60
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 8, ptr %field19, align 8, !dbg !60
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 1, ptr %field20, align 8, !dbg !60
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 2, ptr %field21, align 8, !dbg !60
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 4, ptr %field22, align 8, !dbg !60
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !60
  store i64 8, ptr %field23, align 8, !dbg !60
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !60
  store i64 4, ptr %field24, align 8, !dbg !60
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !60
  store i64 8, ptr %field25, align 8, !dbg !60
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !60
  store i64 8, ptr %field26, align 8, !dbg !60
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !60
  store i64 16, ptr %field27, align 8, !dbg !60
  %dl28 = load ptr, ptr %dl, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %dl28 to i64, !dbg !60
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !60
  store i64 %v.i64, ptr %field29, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60

match.arm:                                        ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !61
  br label %match.end, !dbg !61

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !61
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !61

match.arm2:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 4, !dbg !62
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !62

match.arm5:                                       ; preds = %match.next4
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !59
  br label %match.end, !dbg !59

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 0, !dbg !59
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !59

match.arm8:                                       ; preds = %match.next7
  br label %match.end, !dbg !59

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 1, !dbg !59
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !59

match.arm11:                                      ; preds = %match.next10
  br label %match.end, !dbg !59

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !59
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !59

match.arm14:                                      ; preds = %match.next13
  br label %match.end, !dbg !59

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !59
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !59

match.arm17:                                      ; preds = %match.next16
  br label %match.end, !dbg !59
}

define ptr @x86_64_validate_platform(i64 %0, ptr %1) !dbg !63 {
entry:
  %platform = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %platform, align 8, !dbg !60
  %caps = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %caps, align 8, !dbg !60
  %caps1 = load ptr, ptr %caps, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %caps1 to i64, !dbg !60
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %pointer_size = load i64, ptr %field, align 8, !dbg !60
  %ne = icmp ne i64 %pointer_size, 64, !dbg !60
  %ne.i64 = zext i1 %ne to i64, !dbg !60
  %cond = trunc i64 %ne.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %caps2 = load ptr, ptr %caps, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %caps2 to i64, !dbg !64
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !64
  %has_sse2 = load i64, ptr %field5, align 8, !dbg !64
  %not.cmp = icmp eq i64 %has_sse2, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  %cond6 = trunc i64 %not to i1, !dbg !64
  br i1 %cond6, label %then7, label %else8, !dbg !64

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !65

else8:                                            ; preds = %merge
  br label %merge9, !dbg !65

merge9:                                           ; preds = %else8
  %caps10 = load ptr, ptr %caps, align 8, !dbg !65
  %v.i6411 = ptrtoint ptr %caps10 to i64, !dbg !65
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !65
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !65
  %has_avx512 = load i64, ptr %field13, align 8, !dbg !65
  %eq = icmp eq i64 %has_avx512, 1, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond14, label %then15, label %else16, !dbg !65

then15:                                           ; preds = %merge9
  %caps18 = load ptr, ptr %caps, align 8, !dbg !65
  %v.i6419 = ptrtoint ptr %caps18 to i64, !dbg !65
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !65
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !65
  %has_avx2 = load i64, ptr %field21, align 8, !dbg !65
  %not.cmp22 = icmp eq i64 %has_avx2, 0, !dbg !65
  %not23 = zext i1 %not.cmp22 to i64, !dbg !65
  %cond24 = trunc i64 %not23 to i1, !dbg !65
  br i1 %cond24, label %then25, label %else26, !dbg !65

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !66

merge17:                                          ; preds = %else16, %merge27
  %ifval = phi i64 [ 0, %merge27 ], [ 0, %else16 ], !dbg !66
  %caps28 = load ptr, ptr %caps, align 8, !dbg !66
  %v.i6429 = ptrtoint ptr %caps28 to i64, !dbg !66
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !66
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !66
  %has_avx232 = load i64, ptr %field31, align 8, !dbg !66
  %eq33 = icmp eq i64 %has_avx232, 1, !dbg !66
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !66
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !66
  br i1 %cond35, label %then36, label %else37, !dbg !66

then25:                                           ; preds = %then15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !66

else26:                                           ; preds = %then15
  br label %merge27, !dbg !66

merge27:                                          ; preds = %else26
  br label %merge17, !dbg !66

then36:                                           ; preds = %merge17
  %caps39 = load ptr, ptr %caps, align 8, !dbg !66
  %v.i6440 = ptrtoint ptr %caps39 to i64, !dbg !66
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !66
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !66
  %has_avx = load i64, ptr %field42, align 8, !dbg !66
  %not.cmp43 = icmp eq i64 %has_avx, 0, !dbg !66
  %not44 = zext i1 %not.cmp43 to i64, !dbg !66
  %cond45 = trunc i64 %not44 to i1, !dbg !66
  br i1 %cond45, label %then46, label %else47, !dbg !66

else37:                                           ; preds = %merge17
  br label %merge38, !dbg !67

merge38:                                          ; preds = %else37, %merge48
  %ifval49 = phi i64 [ 0, %merge48 ], [ 0, %else37 ], !dbg !67
  %caps50 = load ptr, ptr %caps, align 8, !dbg !67
  %v.i6451 = ptrtoint ptr %caps50 to i64, !dbg !67
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !67
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !67
  %has_shadow_stack = load i64, ptr %field53, align 8, !dbg !67
  %eq54 = icmp eq i64 %has_shadow_stack, 1, !dbg !67
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !67
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !67
  br i1 %cond56, label %then57, label %else58, !dbg !67

then46:                                           ; preds = %then36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !67

else47:                                           ; preds = %then36
  br label %merge48, !dbg !67

merge48:                                          ; preds = %else47
  br label %merge38, !dbg !67

then57:                                           ; preds = %merge38
  %caps60 = load ptr, ptr %caps, align 8, !dbg !67
  %v.i6461 = ptrtoint ptr %caps60 to i64, !dbg !67
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !67
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 7, !dbg !67
  %has_cet = load i64, ptr %field63, align 8, !dbg !67
  %not.cmp64 = icmp eq i64 %has_cet, 0, !dbg !67
  %not65 = zext i1 %not.cmp64 to i64, !dbg !67
  %cond66 = trunc i64 %not65 to i1, !dbg !67
  br i1 %cond66, label %then67, label %else68, !dbg !67

else58:                                           ; preds = %merge38
  br label %merge59, !dbg !68

merge59:                                          ; preds = %else58, %merge69
  %ifval70 = phi i64 [ 0, %merge69 ], [ 0, %else58 ], !dbg !68
  %caps71 = load ptr, ptr %caps, align 8, !dbg !68
  %v.i6472 = ptrtoint ptr %caps71 to i64, !dbg !68
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !68
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 9, !dbg !68
  %max_vector_width = load i64, ptr %field74, align 8, !dbg !68
  %ne75 = icmp ne i64 %max_vector_width, 128, !dbg !68
  %ne.i6476 = zext i1 %ne75 to i64, !dbg !68
  %cond77 = trunc i64 %ne.i6476 to i1, !dbg !68
  br i1 %cond77, label %then78, label %else79, !dbg !68

then67:                                           ; preds = %then57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !68

else68:                                           ; preds = %then57
  br label %merge69, !dbg !68

merge69:                                          ; preds = %else68
  br label %merge59, !dbg !68

then78:                                           ; preds = %merge59
  %caps81 = load ptr, ptr %caps, align 8, !dbg !68
  %v.i6482 = ptrtoint ptr %caps81 to i64, !dbg !68
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !68
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 9, !dbg !68
  %max_vector_width85 = load i64, ptr %field84, align 8, !dbg !68
  %ne86 = icmp ne i64 %max_vector_width85, 256, !dbg !68
  %ne.i6487 = zext i1 %ne86 to i64, !dbg !68
  %cond88 = trunc i64 %ne.i6487 to i1, !dbg !68
  br i1 %cond88, label %then89, label %else90, !dbg !68

else79:                                           ; preds = %merge59
  br label %merge80, !dbg !69

merge80:                                          ; preds = %else79, %merge91
  %ifval104 = phi i64 [ %ifval103, %merge91 ], [ 0, %else79 ], !dbg !69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !70

then89:                                           ; preds = %then78
  %caps92 = load ptr, ptr %caps, align 8, !dbg !68
  %v.i6493 = ptrtoint ptr %caps92 to i64, !dbg !68
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !68
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 9, !dbg !68
  %max_vector_width96 = load i64, ptr %field95, align 8, !dbg !68
  %ne97 = icmp ne i64 %max_vector_width96, 512, !dbg !68
  %ne.i6498 = zext i1 %ne97 to i64, !dbg !68
  %cond99 = trunc i64 %ne.i6498 to i1, !dbg !68
  br i1 %cond99, label %then100, label %else101, !dbg !68

else90:                                           ; preds = %then78
  br label %merge91, !dbg !69

merge91:                                          ; preds = %else90, %merge102
  %ifval103 = phi i64 [ 0, %merge102 ], [ 0, %else90 ], !dbg !69
  br label %merge80, !dbg !69

then100:                                          ; preds = %then89
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !69

else101:                                          ; preds = %then89
  br label %merge102, !dbg !69

merge102:                                         ; preds = %else101
  br label %merge91, !dbg !69
}

define ptr @x86_64_linker_flags(i64 %0) !dbg !71 {
entry:
  %platform = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %platform, align 8, !dbg !70
  %flags = alloca i64, align 8, !dbg !74
  %call = call i64 @List.new(), !dbg !74
  store i64 %call, ptr %flags, align 8, !dbg !74
    #dbg_declare(ptr %flags, !73, !DIExpression(), !75)
  %platform1 = load i64, ptr %platform, align 8, !dbg !74
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %tag = and i64 %platform1, 255, !dbg !74
  %match.cmp = icmp eq i64 %tag, 0, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; preds = %match.arm67, %match.next58, %match.arm56, %match.arm47, %match.arm38, %match.arm21, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  %flags77 = load i64, ptr %flags, align 8, !dbg !76
  %ret.ptr = inttoptr i64 %flags77 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76

match.arm:                                        ; preds = %entry
  %flags2 = load i64, ptr %flags, align 8, !dbg !74
  %call3 = call i64 @List.push(i64 %flags2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !74
  %flags4 = load i64, ptr %flags, align 8, !dbg !74
  %call5 = call i64 @List.push(i64 %flags4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !74
  %flags6 = load i64, ptr %flags, align 8, !dbg !74
  %call7 = call i64 @List.push(i64 %flags6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !74
  %flags8 = load i64, ptr %flags, align 8, !dbg !74
  %call9 = call i64 @List.push(i64 %flags8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !74
  %flags10 = load i64, ptr %flags, align 8, !dbg !74
  %call11 = call i64 @List.push(i64 %flags10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call11, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !74

match.arm12:                                      ; preds = %match.next
  %flags15 = load i64, ptr %flags, align 8, !dbg !74
  %call16 = call i64 @List.push(i64 %flags15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !74
  %flags17 = load i64, ptr %flags, align 8, !dbg !74
  %call18 = call i64 @List.push(i64 %flags17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !74
  %flags19 = load i64, ptr %flags, align 8, !dbg !74
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call20, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next14:                                     ; preds = %match.next
  %match.cmp22 = icmp eq i64 %tag, 2, !dbg !74
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !74

match.arm21:                                      ; preds = %match.next14
  %flags24 = load i64, ptr %flags, align 8, !dbg !74
  %call25 = call i64 @List.push(i64 %flags24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !74
  %flags26 = load i64, ptr %flags, align 8, !dbg !74
  %call27 = call i64 @List.push(i64 %flags26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !74
  %flags28 = load i64, ptr %flags, align 8, !dbg !74
  %call29 = call i64 @List.push(i64 %flags28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !74
  %flags30 = load i64, ptr %flags, align 8, !dbg !74
  %call31 = call i64 @List.push(i64 %flags30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !74
  %flags32 = load i64, ptr %flags, align 8, !dbg !74
  %call33 = call i64 @List.push(i64 %flags32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !74
  %flags34 = load i64, ptr %flags, align 8, !dbg !74
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !74
  %flags36 = load i64, ptr %flags, align 8, !dbg !74
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call37, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next23:                                     ; preds = %match.next14
  %match.cmp39 = icmp eq i64 %tag, 3, !dbg !74
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !74

match.arm38:                                      ; preds = %match.next23
  %flags41 = load i64, ptr %flags, align 8, !dbg !74
  %call42 = call i64 @List.push(i64 %flags41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !74
  %flags43 = load i64, ptr %flags, align 8, !dbg !74
  %call44 = call i64 @List.push(i64 %flags43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !74
  %flags45 = load i64, ptr %flags, align 8, !dbg !74
  %call46 = call i64 @List.push(i64 %flags45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call46, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next40:                                     ; preds = %match.next23
  %match.cmp48 = icmp eq i64 %tag, 4, !dbg !74
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !74

match.arm47:                                      ; preds = %match.next40
  %flags50 = load i64, ptr %flags, align 8, !dbg !74
  %call51 = call i64 @List.push(i64 %flags50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !74
  %flags52 = load i64, ptr %flags, align 8, !dbg !74
  %call53 = call i64 @List.push(i64 %flags52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !74
  %flags54 = load i64, ptr %flags, align 8, !dbg !74
  %call55 = call i64 @List.push(i64 %flags54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call55, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next49:                                     ; preds = %match.next40
  %match.cmp57 = icmp eq i64 %tag, 5, !dbg !74
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !74

match.arm56:                                      ; preds = %match.next49
  %flags59 = load i64, ptr %flags, align 8, !dbg !74
  %call60 = call i64 @List.push(i64 %flags59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !74
  %flags61 = load i64, ptr %flags, align 8, !dbg !74
  %call62 = call i64 @List.push(i64 %flags61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !74
  %flags63 = load i64, ptr %flags, align 8, !dbg !74
  %call64 = call i64 @List.push(i64 %flags63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !74
  %flags65 = load i64, ptr %flags, align 8, !dbg !74
  %call66 = call i64 @List.push(i64 %flags65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call66, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74

match.next58:                                     ; preds = %match.next49
  %match.cmp68 = icmp eq i64 %tag, 6, !dbg !74
  br i1 %match.cmp68, label %match.arm67, label %match.end, !dbg !74

match.arm67:                                      ; preds = %match.next58
  %flags69 = load i64, ptr %flags, align 8, !dbg !74
  %call70 = call i64 @List.push(i64 %flags69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !74
  %flags71 = load i64, ptr %flags, align 8, !dbg !74
  %call72 = call i64 @List.push(i64 %flags71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !74
  %flags73 = load i64, ptr %flags, align 8, !dbg !74
  %call74 = call i64 @List.push(i64 %flags73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !74
  %flags75 = load i64, ptr %flags, align 8, !dbg !74
  %call76 = call i64 @List.push(i64 %flags75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call76, ptr %match.res, align 8, !dbg !74
  br label %match.end, !dbg !74
}

define ptr @x86_64_default_features(i64 %0) !dbg !77 {
entry:
  %platform = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %platform, align 8, !dbg !76
  %feats = alloca i64, align 8, !dbg !80
  %call = call i64 @List.new(), !dbg !80
  store i64 %call, ptr %feats, align 8, !dbg !80
    #dbg_declare(ptr %feats, !79, !DIExpression(), !81)
  %feats1 = load i64, ptr %feats, align 8, !dbg !80
  %call2 = call i64 @List.push(i64 %feats1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !80
  %feats3 = load i64, ptr %feats, align 8, !dbg !80
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !80
  %feats5 = load i64, ptr %feats, align 8, !dbg !80
  %call6 = call i64 @List.push(i64 %feats5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !80
  %feats7 = load i64, ptr %feats, align 8, !dbg !80
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !80
  %feats9 = load i64, ptr %feats, align 8, !dbg !80
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !80
  %feats11 = load i64, ptr %feats, align 8, !dbg !80
  %call12 = call i64 @List.push(i64 %feats11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !80
  %platform13 = load i64, ptr %platform, align 8, !dbg !80
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %tag = and i64 %platform13, 255, !dbg !80
  %match.cmp = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; preds = %match.arm37, %match.next36, %match.arm34, %match.arm31, %match.arm28, %match.arm25, %match.arm22, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %feats39 = load i64, ptr %feats, align 8, !dbg !82
  %ret.ptr = inttoptr i64 %feats39 to ptr, !dbg !82
  ret ptr %ret.ptr, !dbg !82

match.arm:                                        ; preds = %entry
  %feats14 = load i64, ptr %feats, align 8, !dbg !80
  %call15 = call i64 @List.push(i64 %feats14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !80
  %feats16 = load i64, ptr %feats, align 8, !dbg !80
  %call17 = call i64 @List.push(i64 %feats16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !80
  %feats18 = load i64, ptr %feats, align 8, !dbg !80
  %call19 = call i64 @List.push(i64 %feats18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !80
  %feats20 = load i64, ptr %feats, align 8, !dbg !80
  %call21 = call i64 @List.push(i64 %feats20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !80
  store i64 %call21, ptr %match.res, align 8, !dbg !80
  br label %match.end, !dbg !80

match.next:                                       ; preds = %entry
  %match.cmp23 = icmp eq i64 %tag, 0, !dbg !80
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !80

match.arm22:                                      ; preds = %match.next
  br label %match.end, !dbg !80

match.next24:                                     ; preds = %match.next
  %match.cmp26 = icmp eq i64 %tag, 1, !dbg !80
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !80

match.arm25:                                      ; preds = %match.next24
  br label %match.end, !dbg !80

match.next27:                                     ; preds = %match.next24
  %match.cmp29 = icmp eq i64 %tag, 3, !dbg !80
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !80

match.arm28:                                      ; preds = %match.next27
  br label %match.end, !dbg !80

match.next30:                                     ; preds = %match.next27
  %match.cmp32 = icmp eq i64 %tag, 4, !dbg !80
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !80

match.arm31:                                      ; preds = %match.next30
  br label %match.end, !dbg !80

match.next33:                                     ; preds = %match.next30
  %match.cmp35 = icmp eq i64 %tag, 5, !dbg !80
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !80

match.arm34:                                      ; preds = %match.next33
  br label %match.end, !dbg !80

match.next36:                                     ; preds = %match.next33
  %match.cmp38 = icmp eq i64 %tag, 6, !dbg !80
  br i1 %match.cmp38, label %match.arm37, label %match.end, !dbg !80

match.arm37:                                      ; preds = %match.next36
  br label %match.end, !dbg !80
}

define ptr @x86_64_panic_strategy(i64 %0) !dbg !83 {
entry:
  %platform = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %platform, align 8, !dbg !82
  %platform1 = load i64, ptr %platform, align 8, !dbg !82
  %match.res = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res, align 8, !dbg !82
  %tag = and i64 %platform1, 255, !dbg !82
  %match.cmp = icmp eq i64 %tag, 0, !dbg !82
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !82

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), !dbg !85

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !86

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !86
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !86

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !87

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !87
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !87

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !88

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !88
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !88

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !89

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !89
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !89

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !90

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !90
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !90

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), !dbg !91

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !91
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !91

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !84
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/x86_64.vl", directory: ".")
!2 = distinct !DISubprogram(name: "x86_64_triple", linkageName: "x86_64_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 25, column: 37, scope: !2)
!6 = !DILocation(line: 27, column: 5, scope: !2)
!7 = !DILocation(line: 19, column: 37, scope: !2)
!8 = !DILocation(line: 20, column: 37, scope: !2)
!9 = !DILocation(line: 21, column: 38, scope: !2)
!10 = !DILocation(line: 22, column: 38, scope: !2)
!11 = !DILocation(line: 23, column: 37, scope: !2)
!12 = !DILocation(line: 24, column: 37, scope: !2)
!13 = distinct !DISubprogram(name: "x86_64_platform_name", linkageName: "x86_64_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 38, column: 37, scope: !13)
!15 = !DILocation(line: 40, column: 5, scope: !13)
!16 = !DILocation(line: 32, column: 37, scope: !13)
!17 = !DILocation(line: 33, column: 37, scope: !13)
!18 = !DILocation(line: 34, column: 38, scope: !13)
!19 = !DILocation(line: 35, column: 38, scope: !13)
!20 = !DILocation(line: 36, column: 37, scope: !13)
!21 = !DILocation(line: 37, column: 37, scope: !13)
!22 = distinct !DISubprogram(name: "make_sysv_abi", linkageName: "make_sysv_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 63, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "make_win64_abi", linkageName: "make_win64_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 76, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "x86_64_abi_info", linkageName: "x86_64_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 96, column: 38, scope: !26)
!28 = !DILocation(line: 98, column: 5, scope: !26)
!29 = !DILocation(line: 90, column: 38, scope: !26)
!30 = !DILocation(line: 91, column: 38, scope: !26)
!31 = !DILocation(line: 92, column: 38, scope: !26)
!32 = !DILocation(line: 93, column: 38, scope: !26)
!33 = !DILocation(line: 94, column: 38, scope: !26)
!34 = !DILocation(line: 95, column: 38, scope: !26)
!35 = distinct !DISubprogram(name: "gp_reg", linkageName: "gp_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 120, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "x86_64_gp_registers", linkageName: "x86_64_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "regs", scope: !37, file: !1, line: 130, type: !40)
!40 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!41 = !DILocation(line: 130, column: 5, scope: !37)
!42 = !DILocation(line: 130, scope: !37)
!43 = !DILocation(line: 147, column: 5, scope: !37)
!44 = distinct !DISubprogram(name: "x86_64_callee_saved_regs", linkageName: "x86_64_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "saved", scope: !44, file: !1, line: 151, type: !40)
!47 = !DILocation(line: 151, column: 5, scope: !44)
!48 = !DILocation(line: 151, scope: !44)
!49 = !DILocation(line: 173, column: 5, scope: !44)
!50 = distinct !DISubprogram(name: "x86_64_default_caps", linkageName: "x86_64_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 193, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "x86_64_modern_caps", linkageName: "x86_64_modern_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 210, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "x86_64_data_layout", linkageName: "x86_64_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "dl", scope: !54, file: !1, line: 242, type: !40)
!57 = !DILocation(line: 242, column: 5, scope: !54)
!58 = !DILocation(line: 242, scope: !54)
!59 = !DILocation(line: 246, column: 40, scope: !54)
!60 = !DILocation(line: 252, column: 5, scope: !54)
!61 = !DILocation(line: 244, column: 41, scope: !54)
!62 = !DILocation(line: 245, column: 41, scope: !54)
!63 = distinct !DISubprogram(name: "x86_64_validate_platform", linkageName: "x86_64_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 270, column: 9, scope: !63)
!65 = !DILocation(line: 273, column: 9, scope: !63)
!66 = !DILocation(line: 277, column: 13, scope: !63)
!67 = !DILocation(line: 282, column: 13, scope: !63)
!68 = !DILocation(line: 287, column: 13, scope: !63)
!69 = !DILocation(line: 293, column: 17, scope: !63)
!70 = !DILocation(line: 297, column: 5, scope: !63)
!71 = distinct !DISubprogram(name: "x86_64_linker_flags", linkageName: "x86_64_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "flags", scope: !71, file: !1, line: 302, type: !40)
!74 = !DILocation(line: 302, column: 5, scope: !71)
!75 = !DILocation(line: 302, scope: !71)
!76 = !DILocation(line: 348, column: 5, scope: !71)
!77 = distinct !DISubprogram(name: "x86_64_default_features", linkageName: "x86_64_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79}
!79 = !DILocalVariable(name: "feats", scope: !77, file: !1, line: 353, type: !40)
!80 = !DILocation(line: 353, column: 5, scope: !77)
!81 = !DILocation(line: 353, scope: !77)
!82 = !DILocation(line: 374, column: 5, scope: !77)
!83 = distinct !DISubprogram(name: "x86_64_panic_strategy", linkageName: "x86_64_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 386, column: 37, scope: !83)
!85 = !DILocation(line: 388, column: 5, scope: !83)
!86 = !DILocation(line: 380, column: 37, scope: !83)
!87 = !DILocation(line: 381, column: 37, scope: !83)
!88 = !DILocation(line: 382, column: 38, scope: !83)
!89 = !DILocation(line: 383, column: 38, scope: !83)
!90 = !DILocation(line: 384, column: 37, scope: !83)
!91 = !DILocation(line: 385, column: 37, scope: !83)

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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @x86_64_triple(i64 %0) !dbg !2 {
entry:
  %platform = alloca i64, align 8
  store i64 %0, ptr %platform, align 8
  %platform1 = load i64, ptr %platform, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %platform1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !9
}

define i64 @x86_64_platform_name(i64 %0) !dbg !17 {
entry:
  %platform = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %platform, align 8, !dbg !10
  %platform1 = load i64, ptr %platform, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %platform1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !24
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !24

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !25
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !25

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !18
}

define i64 @X86CallingConv.SystemV() {
entry:
  ret i64 0, !dbg !19
}

define i64 @X86CallingConv.Win64() {
entry:
  ret i64 1, !dbg !19
}

define i64 @X86CallingConv.Vectorcall() {
entry:
  ret i64 2, !dbg !19
}

define i64 @X86CallingConv.Sysv_Abi() {
entry:
  ret i64 3, !dbg !19
}

define i64 @X86AbiInfo.__field_get_convention(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %convention = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %convention, !dbg !19
}

define i64 @X86AbiInfo.__field_set_convention(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_int_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %int_arg_regs = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %int_arg_regs, !dbg !19
}

define i64 @X86AbiInfo.__field_set_int_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_float_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %float_arg_regs = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %float_arg_regs, !dbg !19
}

define i64 @X86AbiInfo.__field_set_float_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_shadow_space(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %shadow_space = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %shadow_space, !dbg !19
}

define i64 @X86AbiInfo.__field_set_shadow_space(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_red_zone(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %red_zone = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %red_zone, !dbg !19
}

define i64 @X86AbiInfo.__field_set_red_zone(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_stack_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !19
  %stack_alignment = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %stack_alignment, !dbg !19
}

define i64 @X86AbiInfo.__field_set_stack_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_return_in_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !19
  %return_in_regs = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %return_in_regs, !dbg !19
}

define i64 @X86AbiInfo.__field_set_return_in_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @X86AbiInfo.__field_get_max_reg_return_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !19
  %max_reg_return_size = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %max_reg_return_size, !dbg !19
}

define i64 @X86AbiInfo.__field_set_max_reg_return_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define internal i64 @make_sysv_abi() !dbg !26 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 0, ptr %field, align 8, !dbg !27
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 6, ptr %field1, align 8, !dbg !27
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 8, ptr %field2, align 8, !dbg !27
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 0, ptr %field3, align 8, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 1, ptr %field4, align 8, !dbg !27
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !27
  store i64 16, ptr %field5, align 8, !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !27
  store i64 1, ptr %field6, align 8, !dbg !27
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !27
  store i64 16, ptr %field7, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  ret i64 %struct.i64, !dbg !27
}

declare noalias ptr @malloc(i32)

define internal i64 @make_win64_abi() !dbg !28 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 1, ptr %field, align 8, !dbg !29
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 4, ptr %field1, align 8, !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 4, ptr %field2, align 8, !dbg !29
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 32, ptr %field3, align 8, !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field4, align 8, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !29
  store i64 16, ptr %field5, align 8, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !29
  store i64 1, ptr %field6, align 8, !dbg !29
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !29
  store i64 8, ptr %field7, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  ret i64 %struct.i64, !dbg !29
}

define i64 @x86_64_abi_info(i64 %0) !dbg !30 {
entry:
  %platform = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %platform, align 8, !dbg !29
  %platform1 = load i64, ptr %platform, align 8, !dbg !29, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %platform1, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 3, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.next20
  %match.val = load i64, ptr %match.res, align 8, !dbg !31
  %call25 = call i64 @make_sysv_abi(), !dbg !32
  ret i64 %call25, !dbg !32

match.arm:                                        ; preds = %entry
  %call = call i64 @make_win64_abi(), !dbg !33
  ret i64 %call, !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  %call5 = call i64 @make_win64_abi(), !dbg !34
  ret i64 %call5, !dbg !34

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !34

match.arm6:                                       ; preds = %match.next4
  %call9 = call i64 @make_sysv_abi(), !dbg !35
  ret i64 %call9, !dbg !35

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 1, !dbg !35
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !35

match.arm10:                                      ; preds = %match.next8
  %call13 = call i64 @make_sysv_abi(), !dbg !36
  ret i64 %call13, !dbg !36

match.next12:                                     ; preds = %match.next8
  %match.cmp15 = icmp eq i64 %tag, 2, !dbg !36
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !36

match.arm14:                                      ; preds = %match.next12
  %call17 = call i64 @make_sysv_abi(), !dbg !37
  ret i64 %call17, !dbg !37

match.next16:                                     ; preds = %match.next12
  %match.cmp19 = icmp eq i64 %tag, 5, !dbg !37
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !37

match.arm18:                                      ; preds = %match.next16
  %call21 = call i64 @make_sysv_abi(), !dbg !38
  ret i64 %call21, !dbg !38

match.next20:                                     ; preds = %match.next16
  %match.cmp23 = icmp eq i64 %tag, 6, !dbg !38
  br i1 %match.cmp23, label %match.arm22, label %match.end, !dbg !38

match.arm22:                                      ; preds = %match.next20
  %call24 = call i64 @make_sysv_abi(), !dbg !31
  ret i64 %call24, !dbg !31
}

define i64 @X86RegClass.GeneralPurpose() {
entry:
  ret i64 0, !dbg !32
}

define i64 @X86RegClass.FloatingPoint() {
entry:
  ret i64 1, !dbg !32
}

define i64 @X86RegClass.Vector() {
entry:
  ret i64 2, !dbg !32
}

define i64 @X86RegClass.Segment() {
entry:
  ret i64 3, !dbg !32
}

define i64 @X86RegClass.Control() {
entry:
  ret i64 4, !dbg !32
}

define i64 @X86RegClass.Debug() {
entry:
  ret i64 5, !dbg !32
}

define i64 @X86Register.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  %name = load i64, ptr %f.ptr, align 8, !dbg !32
  ret i64 %name, !dbg !32
}

define i64 @X86Register.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !32
  store i64 %1, ptr %f.ptr, align 8, !dbg !32
  ret i64 0, !dbg !32
}

define i64 @X86Register.__field_get_class(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  %class = load i64, ptr %f.ptr, align 8, !dbg !32
  ret i64 %class, !dbg !32
}

define i64 @X86Register.__field_set_class(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  store i64 %1, ptr %f.ptr, align 8, !dbg !32
  ret i64 0, !dbg !32
}

define i64 @X86Register.__field_get_bit_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %bit_width = load i64, ptr %f.ptr, align 8, !dbg !32
  ret i64 %bit_width, !dbg !32
}

define i64 @X86Register.__field_set_bit_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  store i64 %1, ptr %f.ptr, align 8, !dbg !32
  ret i64 0, !dbg !32
}

define i64 @X86Register.__field_get_callee_saved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !32
  %callee_saved = load i64, ptr %f.ptr, align 8, !dbg !32
  ret i64 %callee_saved, !dbg !32
}

define i64 @X86Register.__field_set_callee_saved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !32
  store i64 %1, ptr %f.ptr, align 8, !dbg !32
  ret i64 0, !dbg !32
}

define i64 @X86Register.__field_get_allocatable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !32
  %allocatable = load i64, ptr %f.ptr, align 8, !dbg !32
  ret i64 %allocatable, !dbg !32
}

define i64 @X86Register.__field_set_allocatable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !32
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !32
  store i64 %1, ptr %f.ptr, align 8, !dbg !32
  ret i64 0, !dbg !32
}

define internal i64 @gp_reg(i64 %0, i64 %1, i64 %2) !dbg !39 {
entry:
  %name = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %name, align 8, !dbg !32
  %callee_saved = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %callee_saved, align 8, !dbg !32
  %allocatable = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %allocatable, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %name1 = load i64, ptr %name, align 8, !dbg !40, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 %name1, ptr %field, align 8, !dbg !40
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 0, ptr %field2, align 8, !dbg !40
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 64, ptr %field3, align 8, !dbg !40
  %callee_saved4 = load i64, ptr %callee_saved, align 8, !dbg !40, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !40
  store i64 %callee_saved4, ptr %field5, align 8, !dbg !40
  %allocatable6 = load i64, ptr %allocatable, align 8, !dbg !40, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !40
  store i64 %allocatable6, ptr %field7, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  ret i64 %struct.i64, !dbg !40
}

define i64 @x86_64_gp_registers() !dbg !41 {
entry:
  %regs = alloca i64, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  store i64 %call, ptr %regs, align 8, !dbg !45, !tbaa !5
    #dbg_declare(ptr %regs, !43, !DIExpression(), !46)
  %regs1 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call2 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call3 = call i64 @List.push(i64 %regs1, i64 %call2), !dbg !45
  %regs4 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call5 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call6 = call i64 @List.push(i64 %regs4, i64 %call5), !dbg !45
  %regs7 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call8 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call9 = call i64 @List.push(i64 %regs7, i64 %call8), !dbg !45
  %regs10 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call11 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call12 = call i64 @List.push(i64 %regs10, i64 %call11), !dbg !45
  %regs13 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call14 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 0, i64 0), !dbg !45
  %call15 = call i64 @List.push(i64 %regs13, i64 %call14), !dbg !45
  %regs16 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call17 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call18 = call i64 @List.push(i64 %regs16, i64 %call17), !dbg !45
  %regs19 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call20 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call21 = call i64 @List.push(i64 %regs19, i64 %call20), !dbg !45
  %regs22 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call23 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call24 = call i64 @List.push(i64 %regs22, i64 %call23), !dbg !45
  %regs25 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call26 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call27 = call i64 @List.push(i64 %regs25, i64 %call26), !dbg !45
  %regs28 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call29 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call30 = call i64 @List.push(i64 %regs28, i64 %call29), !dbg !45
  %regs31 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call32 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call33 = call i64 @List.push(i64 %regs31, i64 %call32), !dbg !45
  %regs34 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call35 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call36 = call i64 @List.push(i64 %regs34, i64 %call35), !dbg !45
  %regs37 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call38 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call39 = call i64 @List.push(i64 %regs37, i64 %call38), !dbg !45
  %regs40 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call41 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call42 = call i64 @List.push(i64 %regs40, i64 %call41), !dbg !45
  %regs43 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call44 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call45 = call i64 @List.push(i64 %regs43, i64 %call44), !dbg !45
  %regs46 = load i64, ptr %regs, align 8, !dbg !45, !tbaa !5
  %call47 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !45
  %call48 = call i64 @List.push(i64 %regs46, i64 %call47), !dbg !45
  %regs49 = load i64, ptr %regs, align 8, !dbg !47, !tbaa !5
  ret i64 %regs49, !dbg !47
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @x86_64_callee_saved_regs(i64 %0) !dbg !48 {
entry:
  %convention = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %convention, align 8, !dbg !47
  %saved = alloca i64, align 8, !dbg !51
  %call = call i64 @List.new(), !dbg !51
  store i64 %call, ptr %saved, align 8, !dbg !51, !tbaa !5
    #dbg_declare(ptr %saved, !50, !DIExpression(), !52)
  %saved1 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call2 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call3 = call i64 @List.push(i64 %saved1, i64 %call2), !dbg !51
  %saved4 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call5 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call6 = call i64 @List.push(i64 %saved4, i64 %call5), !dbg !51
  %saved7 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call8 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call9 = call i64 @List.push(i64 %saved7, i64 %call8), !dbg !51
  %saved10 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call11 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call12 = call i64 @List.push(i64 %saved10, i64 %call11), !dbg !51
  %saved13 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call14 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call15 = call i64 @List.push(i64 %saved13, i64 %call14), !dbg !51
  %saved16 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call17 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call18 = call i64 @List.push(i64 %saved16, i64 %call17), !dbg !51
  %convention19 = load i64, ptr %convention, align 8, !dbg !51, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %convention19, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.arm38, %match.next31, %match.arm29, %match.arm26, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  %saved40 = load i64, ptr %saved, align 8, !dbg !53, !tbaa !5
  ret i64 %saved40, !dbg !53

match.arm:                                        ; preds = %entry
  %saved20 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call21 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call22 = call i64 @List.push(i64 %saved20, i64 %call21), !dbg !51
  %saved23 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call24 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call25 = call i64 @List.push(i64 %saved23, i64 %call24), !dbg !51
  store i64 %call25, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next:                                       ; preds = %entry
  %match.cmp27 = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !51

match.arm26:                                      ; preds = %match.next
  br label %match.end, !dbg !51

match.next28:                                     ; preds = %match.next
  %match.cmp30 = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !51

match.arm29:                                      ; preds = %match.next28
  %saved32 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call33 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call34 = call i64 @List.push(i64 %saved32, i64 %call33), !dbg !51
  %saved35 = load i64, ptr %saved, align 8, !dbg !51, !tbaa !5
  %call36 = call i64 @gp_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 1, i64 1), !dbg !51
  %call37 = call i64 @List.push(i64 %saved35, i64 %call36), !dbg !51
  store i64 %call37, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next31:                                     ; preds = %match.next28
  %match.cmp39 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp39, label %match.arm38, label %match.end, !dbg !51

match.arm38:                                      ; preds = %match.next31
  br label %match.end, !dbg !51
}

define i64 @X86TargetCaps.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %pointer_size = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %pointer_size, !dbg !53
}

define i64 @X86TargetCaps.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_sse2(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  %has_sse2 = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_sse2, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_sse2(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_avx(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  %has_avx = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_avx, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_avx(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_avx2(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !53
  %has_avx2 = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_avx2, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_avx2(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_avx512(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !53
  %has_avx512 = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_avx512, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_avx512(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_bmi(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !53
  %has_bmi = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_bmi, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_bmi(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_aes_ni(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !53
  %has_aes_ni = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_aes_ni, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_aes_ni(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_cet(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !53
  %has_cet = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_cet, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_cet(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_has_shadow_stack(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !53
  %has_shadow_stack = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %has_shadow_stack, !dbg !53
}

define i64 @X86TargetCaps.__field_set_has_shadow_stack(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_max_vector_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !53
  %max_vector_width = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %max_vector_width, !dbg !53
}

define i64 @X86TargetCaps.__field_set_max_vector_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_cache_line_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !53
  %cache_line_size = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %cache_line_size, !dbg !53
}

define i64 @X86TargetCaps.__field_set_cache_line_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @X86TargetCaps.__field_get_page_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !53
  %page_size = load i64, ptr %f.ptr, align 8, !dbg !53
  ret i64 %page_size, !dbg !53
}

define i64 @X86TargetCaps.__field_set_page_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !53
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !53
  store i64 %1, ptr %f.ptr, align 8, !dbg !53
  ret i64 0, !dbg !53
}

define i64 @x86_64_default_caps() !dbg !54 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 64, ptr %field, align 8, !dbg !55
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 1, ptr %field1, align 8, !dbg !55
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 0, ptr %field2, align 8, !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 0, ptr %field3, align 8, !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 0, ptr %field4, align 8, !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 0, ptr %field5, align 8, !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !55
  store i64 0, ptr %field6, align 8, !dbg !55
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !55
  store i64 0, ptr %field7, align 8, !dbg !55
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !55
  store i64 0, ptr %field8, align 8, !dbg !55
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !55
  store i64 128, ptr %field9, align 8, !dbg !55
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !55
  store i64 64, ptr %field10, align 8, !dbg !55
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !55
  store i64 4096, ptr %field11, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55
}

define i64 @x86_64_modern_caps() !dbg !56 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 64, ptr %field, align 8, !dbg !57
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 1, ptr %field1, align 8, !dbg !57
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !57
  store i64 1, ptr %field2, align 8, !dbg !57
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !57
  store i64 1, ptr %field3, align 8, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !57
  store i64 0, ptr %field4, align 8, !dbg !57
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !57
  store i64 1, ptr %field5, align 8, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !57
  store i64 1, ptr %field6, align 8, !dbg !57
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !57
  store i64 0, ptr %field7, align 8, !dbg !57
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !57
  store i64 0, ptr %field8, align 8, !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !57
  store i64 256, ptr %field9, align 8, !dbg !57
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !57
  store i64 64, ptr %field10, align 8, !dbg !57
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !57
  store i64 4096, ptr %field11, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  ret i64 %struct.i64, !dbg !57
}

define i64 @X86DataLayout.__field_get_endianness(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %endianness = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %endianness, !dbg !57
}

define i64 @X86DataLayout.__field_set_endianness(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_pointer_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !57
  %pointer_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %pointer_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_pointer_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_i8_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !57
  %i8_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %i8_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_i8_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_i16_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !57
  %i16_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %i16_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_i16_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_i32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !57
  %i32_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %i32_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_i32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_i64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !57
  %i64_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %i64_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_i64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_f32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !57
  %f32_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %f32_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_f32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_f64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !57
  %f64_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %f64_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_f64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_aggregate_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !57
  %aggregate_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %aggregate_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_aggregate_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_stack_natural_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !57
  %stack_natural_align = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %stack_natural_align, !dbg !57
}

define i64 @X86DataLayout.__field_set_stack_natural_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @X86DataLayout.__field_get_llvm_data_layout(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !57
  %llvm_data_layout = load i64, ptr %f.ptr, align 8, !dbg !57
  ret i64 %llvm_data_layout, !dbg !57
}

define i64 @X86DataLayout.__field_set_llvm_data_layout(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !57
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !57
  store i64 %1, ptr %f.ptr, align 8, !dbg !57
  ret i64 0, !dbg !57
}

define i64 @x86_64_data_layout(i64 %0) !dbg !58 {
entry:
  %platform = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %platform, align 8, !dbg !57
  %dl = alloca i64, align 8, !dbg !61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !61, !tbaa !5
    #dbg_declare(ptr %dl, !60, !DIExpression(), !62)
  %platform1 = load i64, ptr %platform, align 8, !dbg !61, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !61
  store i64 0, ptr %match.res, align 8, !dbg !61
  %tag = and i64 %platform1, 255, !dbg !61
  %match.cmp = icmp eq i64 %tag, 2, !dbg !61
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !61

match.end:                                        ; preds = %match.arm17, %match.next16, %match.arm14, %match.arm11, %match.arm8, %match.arm5, %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !64
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 8, ptr %field19, align 8, !dbg !64
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 1, ptr %field20, align 8, !dbg !64
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 2, ptr %field21, align 8, !dbg !64
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 4, ptr %field22, align 8, !dbg !64
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 8, ptr %field23, align 8, !dbg !64
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !64
  store i64 4, ptr %field24, align 8, !dbg !64
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !64
  store i64 8, ptr %field25, align 8, !dbg !64
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !64
  store i64 8, ptr %field26, align 8, !dbg !64
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !64
  store i64 16, ptr %field27, align 8, !dbg !64
  %dl28 = load i64, ptr %dl, align 8, !dbg !64, !tbaa !5
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !64
  store i64 %dl28, ptr %field29, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64

match.arm:                                        ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !65, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !65
  br label %match.end, !dbg !65

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !65
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !65

match.arm2:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !66, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !66
  br label %match.end, !dbg !66

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 4, !dbg !66
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !66

match.arm5:                                       ; preds = %match.next4
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %dl, align 8, !dbg !63, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !63
  br label %match.end, !dbg !63

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 0, !dbg !63
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !63

match.arm8:                                       ; preds = %match.next7
  br label %match.end, !dbg !63

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 1, !dbg !63
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !63

match.arm11:                                      ; preds = %match.next10
  br label %match.end, !dbg !63

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !63
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !63

match.arm14:                                      ; preds = %match.next13
  br label %match.end, !dbg !63

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !63
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !63

match.arm17:                                      ; preds = %match.next16
  br label %match.end, !dbg !63
}

define i64 @x86_64_validate_platform(i64 %0, i64 %1) !dbg !67 {
entry:
  %platform = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %platform, align 8, !dbg !64
  %caps = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %caps, align 8, !dbg !64
  %caps1 = load i64, ptr %caps, align 8, !dbg !64, !tbaa !5
  %s.ptr = inttoptr i64 %caps1 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %pointer_size = load i64, ptr %field, align 8, !dbg !64
  %ne = icmp ne i64 %pointer_size, 64, !dbg !64
  %ne.i64 = zext i1 %ne to i64, !dbg !64
  %cond = trunc i64 %ne.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %caps2 = load i64, ptr %caps, align 8, !dbg !68, !tbaa !5
  %s.ptr3 = inttoptr i64 %caps2 to ptr, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !68
  %has_sse2 = load i64, ptr %field4, align 8, !dbg !68
  %not.cmp = icmp eq i64 %has_sse2, 0, !dbg !68
  %not = zext i1 %not.cmp to i64, !dbg !68
  %cond5 = trunc i64 %not to i1, !dbg !68
  br i1 %cond5, label %then6, label %else7, !dbg !68

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !69

else7:                                            ; preds = %merge
  br label %merge8, !dbg !69

merge8:                                           ; preds = %else7
  %caps9 = load i64, ptr %caps, align 8, !dbg !69, !tbaa !5
  %s.ptr10 = inttoptr i64 %caps9 to ptr, !dbg !69
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !69
  %has_avx512 = load i64, ptr %field11, align 8, !dbg !69
  %eq = icmp eq i64 %has_avx512, 1, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

then13:                                           ; preds = %merge8
  %caps16 = load i64, ptr %caps, align 8, !dbg !69, !tbaa !5
  %s.ptr17 = inttoptr i64 %caps16 to ptr, !dbg !69
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !69
  %has_avx2 = load i64, ptr %field18, align 8, !dbg !69
  %not.cmp19 = icmp eq i64 %has_avx2, 0, !dbg !69
  %not20 = zext i1 %not.cmp19 to i64, !dbg !69
  %cond21 = trunc i64 %not20 to i1, !dbg !69
  br i1 %cond21, label %then22, label %else23, !dbg !69

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !70

merge15:                                          ; preds = %else14, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else14 ], !dbg !70
  %caps25 = load i64, ptr %caps, align 8, !dbg !70, !tbaa !5
  %s.ptr26 = inttoptr i64 %caps25 to ptr, !dbg !70
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !70
  %has_avx228 = load i64, ptr %field27, align 8, !dbg !70
  %eq29 = icmp eq i64 %has_avx228, 1, !dbg !70
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !70
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !70
  br i1 %cond31, label %then32, label %else33, !dbg !70

then22:                                           ; preds = %then13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !70

else23:                                           ; preds = %then13
  br label %merge24, !dbg !70

merge24:                                          ; preds = %else23
  br label %merge15, !dbg !70

then32:                                           ; preds = %merge15
  %caps35 = load i64, ptr %caps, align 8, !dbg !70, !tbaa !5
  %s.ptr36 = inttoptr i64 %caps35 to ptr, !dbg !70
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !70
  %has_avx = load i64, ptr %field37, align 8, !dbg !70
  %not.cmp38 = icmp eq i64 %has_avx, 0, !dbg !70
  %not39 = zext i1 %not.cmp38 to i64, !dbg !70
  %cond40 = trunc i64 %not39 to i1, !dbg !70
  br i1 %cond40, label %then41, label %else42, !dbg !70

else33:                                           ; preds = %merge15
  br label %merge34, !dbg !71

merge34:                                          ; preds = %else33, %merge43
  %ifval44 = phi i64 [ 0, %merge43 ], [ 0, %else33 ], !dbg !71
  %caps45 = load i64, ptr %caps, align 8, !dbg !71, !tbaa !5
  %s.ptr46 = inttoptr i64 %caps45 to ptr, !dbg !71
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 8, !dbg !71
  %has_shadow_stack = load i64, ptr %field47, align 8, !dbg !71
  %eq48 = icmp eq i64 %has_shadow_stack, 1, !dbg !71
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !71
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !71
  br i1 %cond50, label %then51, label %else52, !dbg !71

then41:                                           ; preds = %then32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !71

else42:                                           ; preds = %then32
  br label %merge43, !dbg !71

merge43:                                          ; preds = %else42
  br label %merge34, !dbg !71

then51:                                           ; preds = %merge34
  %caps54 = load i64, ptr %caps, align 8, !dbg !71, !tbaa !5
  %s.ptr55 = inttoptr i64 %caps54 to ptr, !dbg !71
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 7, !dbg !71
  %has_cet = load i64, ptr %field56, align 8, !dbg !71
  %not.cmp57 = icmp eq i64 %has_cet, 0, !dbg !71
  %not58 = zext i1 %not.cmp57 to i64, !dbg !71
  %cond59 = trunc i64 %not58 to i1, !dbg !71
  br i1 %cond59, label %then60, label %else61, !dbg !71

else52:                                           ; preds = %merge34
  br label %merge53, !dbg !72

merge53:                                          ; preds = %else52, %merge62
  %ifval63 = phi i64 [ 0, %merge62 ], [ 0, %else52 ], !dbg !72
  %caps64 = load i64, ptr %caps, align 8, !dbg !72, !tbaa !5
  %s.ptr65 = inttoptr i64 %caps64 to ptr, !dbg !72
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 9, !dbg !72
  %max_vector_width = load i64, ptr %field66, align 8, !dbg !72
  %ne67 = icmp ne i64 %max_vector_width, 128, !dbg !72
  %ne.i6468 = zext i1 %ne67 to i64, !dbg !72
  %cond69 = trunc i64 %ne.i6468 to i1, !dbg !72
  br i1 %cond69, label %then70, label %else71, !dbg !72

then60:                                           ; preds = %then51
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !72

else61:                                           ; preds = %then51
  br label %merge62, !dbg !72

merge62:                                          ; preds = %else61
  br label %merge53, !dbg !72

then70:                                           ; preds = %merge53
  %caps73 = load i64, ptr %caps, align 8, !dbg !72, !tbaa !5
  %s.ptr74 = inttoptr i64 %caps73 to ptr, !dbg !72
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 9, !dbg !72
  %max_vector_width76 = load i64, ptr %field75, align 8, !dbg !72
  %ne77 = icmp ne i64 %max_vector_width76, 256, !dbg !72
  %ne.i6478 = zext i1 %ne77 to i64, !dbg !72
  %cond79 = trunc i64 %ne.i6478 to i1, !dbg !72
  br i1 %cond79, label %then80, label %else81, !dbg !72

else71:                                           ; preds = %merge53
  br label %merge72, !dbg !73

merge72:                                          ; preds = %else71, %merge82
  %ifval94 = phi i64 [ %ifval93, %merge82 ], [ 0, %else71 ], !dbg !73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !74

then80:                                           ; preds = %then70
  %caps83 = load i64, ptr %caps, align 8, !dbg !72, !tbaa !5
  %s.ptr84 = inttoptr i64 %caps83 to ptr, !dbg !72
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 9, !dbg !72
  %max_vector_width86 = load i64, ptr %field85, align 8, !dbg !72
  %ne87 = icmp ne i64 %max_vector_width86, 512, !dbg !72
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !72
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !72
  br i1 %cond89, label %then90, label %else91, !dbg !72

else81:                                           ; preds = %then70
  br label %merge82, !dbg !73

merge82:                                          ; preds = %else81, %merge92
  %ifval93 = phi i64 [ 0, %merge92 ], [ 0, %else81 ], !dbg !73
  br label %merge72, !dbg !73

then90:                                           ; preds = %then80
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !73

else91:                                           ; preds = %then80
  br label %merge92, !dbg !73

merge92:                                          ; preds = %else91
  br label %merge82, !dbg !73
}

define i64 @x86_64_linker_flags(i64 %0) !dbg !75 {
entry:
  %platform = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %platform, align 8, !dbg !74
  %flags = alloca i64, align 8, !dbg !78
  %call = call i64 @List.new(), !dbg !78
  store i64 %call, ptr %flags, align 8, !dbg !78, !tbaa !5
    #dbg_declare(ptr %flags, !77, !DIExpression(), !79)
  %platform1 = load i64, ptr %platform, align 8, !dbg !78, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %tag = and i64 %platform1, 255, !dbg !78
  %match.cmp = icmp eq i64 %tag, 0, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; preds = %match.arm67, %match.next58, %match.arm56, %match.arm47, %match.arm38, %match.arm21, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  %flags77 = load i64, ptr %flags, align 8, !dbg !80, !tbaa !5
  ret i64 %flags77, !dbg !80

match.arm:                                        ; preds = %entry
  %flags2 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call3 = call i64 @List.push(i64 %flags2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !78
  %flags4 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call5 = call i64 @List.push(i64 %flags4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !78
  %flags6 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call7 = call i64 @List.push(i64 %flags6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !78
  %flags8 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call9 = call i64 @List.push(i64 %flags8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !78
  %flags10 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call11 = call i64 @List.push(i64 %flags10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call11, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !78
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !78

match.arm12:                                      ; preds = %match.next
  %flags15 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call16 = call i64 @List.push(i64 %flags15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !78
  %flags17 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call18 = call i64 @List.push(i64 %flags17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !78
  %flags19 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call20 = call i64 @List.push(i64 %flags19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call20, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next14:                                     ; preds = %match.next
  %match.cmp22 = icmp eq i64 %tag, 2, !dbg !78
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !78

match.arm21:                                      ; preds = %match.next14
  %flags24 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call25 = call i64 @List.push(i64 %flags24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !78
  %flags26 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call27 = call i64 @List.push(i64 %flags26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !78
  %flags28 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call29 = call i64 @List.push(i64 %flags28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !78
  %flags30 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call31 = call i64 @List.push(i64 %flags30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !78
  %flags32 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call33 = call i64 @List.push(i64 %flags32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !78
  %flags34 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call35 = call i64 @List.push(i64 %flags34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !78
  %flags36 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call37 = call i64 @List.push(i64 %flags36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call37, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next23:                                     ; preds = %match.next14
  %match.cmp39 = icmp eq i64 %tag, 3, !dbg !78
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !78

match.arm38:                                      ; preds = %match.next23
  %flags41 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call42 = call i64 @List.push(i64 %flags41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !78
  %flags43 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call44 = call i64 @List.push(i64 %flags43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !78
  %flags45 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call46 = call i64 @List.push(i64 %flags45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call46, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next40:                                     ; preds = %match.next23
  %match.cmp48 = icmp eq i64 %tag, 4, !dbg !78
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !78

match.arm47:                                      ; preds = %match.next40
  %flags50 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call51 = call i64 @List.push(i64 %flags50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !78
  %flags52 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call53 = call i64 @List.push(i64 %flags52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !78
  %flags54 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call55 = call i64 @List.push(i64 %flags54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call55, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next49:                                     ; preds = %match.next40
  %match.cmp57 = icmp eq i64 %tag, 5, !dbg !78
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !78

match.arm56:                                      ; preds = %match.next49
  %flags59 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call60 = call i64 @List.push(i64 %flags59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !78
  %flags61 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call62 = call i64 @List.push(i64 %flags61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !78
  %flags63 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call64 = call i64 @List.push(i64 %flags63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !78
  %flags65 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call66 = call i64 @List.push(i64 %flags65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call66, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next58:                                     ; preds = %match.next49
  %match.cmp68 = icmp eq i64 %tag, 6, !dbg !78
  br i1 %match.cmp68, label %match.arm67, label %match.end, !dbg !78

match.arm67:                                      ; preds = %match.next58
  %flags69 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call70 = call i64 @List.push(i64 %flags69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !78
  %flags71 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call72 = call i64 @List.push(i64 %flags71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !78
  %flags73 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call74 = call i64 @List.push(i64 %flags73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !78
  %flags75 = load i64, ptr %flags, align 8, !dbg !78, !tbaa !5
  %call76 = call i64 @List.push(i64 %flags75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call76, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78
}

define i64 @x86_64_default_features(i64 %0) !dbg !81 {
entry:
  %platform = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %platform, align 8, !dbg !80
  %feats = alloca i64, align 8, !dbg !84
  %call = call i64 @List.new(), !dbg !84
  store i64 %call, ptr %feats, align 8, !dbg !84, !tbaa !5
    #dbg_declare(ptr %feats, !83, !DIExpression(), !85)
  %feats1 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call2 = call i64 @List.push(i64 %feats1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !84
  %feats3 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !84
  %feats5 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call6 = call i64 @List.push(i64 %feats5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !84
  %feats7 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !84
  %feats9 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !84
  %feats11 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call12 = call i64 @List.push(i64 %feats11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !84
  %platform13 = load i64, ptr %platform, align 8, !dbg !84, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %tag = and i64 %platform13, 255, !dbg !84
  %match.cmp = icmp eq i64 %tag, 2, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; preds = %match.arm37, %match.next36, %match.arm34, %match.arm31, %match.arm28, %match.arm25, %match.arm22, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  %feats39 = load i64, ptr %feats, align 8, !dbg !86, !tbaa !5
  ret i64 %feats39, !dbg !86

match.arm:                                        ; preds = %entry
  %feats14 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call15 = call i64 @List.push(i64 %feats14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !84
  %feats16 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call17 = call i64 @List.push(i64 %feats16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !84
  %feats18 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call19 = call i64 @List.push(i64 %feats18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !84
  %feats20 = load i64, ptr %feats, align 8, !dbg !84, !tbaa !5
  %call21 = call i64 @List.push(i64 %feats20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !84
  store i64 %call21, ptr %match.res, align 8, !dbg !84
  br label %match.end, !dbg !84

match.next:                                       ; preds = %entry
  %match.cmp23 = icmp eq i64 %tag, 0, !dbg !84
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !84

match.arm22:                                      ; preds = %match.next
  br label %match.end, !dbg !84

match.next24:                                     ; preds = %match.next
  %match.cmp26 = icmp eq i64 %tag, 1, !dbg !84
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !84

match.arm25:                                      ; preds = %match.next24
  br label %match.end, !dbg !84

match.next27:                                     ; preds = %match.next24
  %match.cmp29 = icmp eq i64 %tag, 3, !dbg !84
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !84

match.arm28:                                      ; preds = %match.next27
  br label %match.end, !dbg !84

match.next30:                                     ; preds = %match.next27
  %match.cmp32 = icmp eq i64 %tag, 4, !dbg !84
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !84

match.arm31:                                      ; preds = %match.next30
  br label %match.end, !dbg !84

match.next33:                                     ; preds = %match.next30
  %match.cmp35 = icmp eq i64 %tag, 5, !dbg !84
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !84

match.arm34:                                      ; preds = %match.next33
  br label %match.end, !dbg !84

match.next36:                                     ; preds = %match.next33
  %match.cmp38 = icmp eq i64 %tag, 6, !dbg !84
  br i1 %match.cmp38, label %match.arm37, label %match.end, !dbg !84

match.arm37:                                      ; preds = %match.next36
  br label %match.end, !dbg !84
}

define i64 @x86_64_panic_strategy(i64 %0) !dbg !87 {
entry:
  %platform = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %platform, align 8, !dbg !86
  %platform1 = load i64, ptr %platform, align 8, !dbg !86, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !86
  store i64 0, ptr %match.res, align 8, !dbg !86
  %tag = and i64 %platform1, 255, !dbg !86
  %match.cmp = icmp eq i64 %tag, 0, !dbg !86
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !86

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !88
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !89

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !90

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !90
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !90

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !91

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !91
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !91

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !92

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !92
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !92

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !93

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !93
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !93

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !94

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !94
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !94

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !95

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !95
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !95

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !88
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/x86_64.vl", directory: ".")
!2 = distinct !DISubprogram(name: "x86_64_triple", linkageName: "x86_64_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 25, column: 37, scope: !2)
!10 = !DILocation(line: 27, column: 5, scope: !2)
!11 = !DILocation(line: 19, column: 37, scope: !2)
!12 = !DILocation(line: 20, column: 37, scope: !2)
!13 = !DILocation(line: 21, column: 38, scope: !2)
!14 = !DILocation(line: 22, column: 38, scope: !2)
!15 = !DILocation(line: 23, column: 37, scope: !2)
!16 = !DILocation(line: 24, column: 37, scope: !2)
!17 = distinct !DISubprogram(name: "x86_64_platform_name", linkageName: "x86_64_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 38, column: 37, scope: !17)
!19 = !DILocation(line: 40, column: 5, scope: !17)
!20 = !DILocation(line: 32, column: 37, scope: !17)
!21 = !DILocation(line: 33, column: 37, scope: !17)
!22 = !DILocation(line: 34, column: 38, scope: !17)
!23 = !DILocation(line: 35, column: 38, scope: !17)
!24 = !DILocation(line: 36, column: 37, scope: !17)
!25 = !DILocation(line: 37, column: 37, scope: !17)
!26 = distinct !DISubprogram(name: "make_sysv_abi", linkageName: "make_sysv_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 63, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "make_win64_abi", linkageName: "make_win64_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 76, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "x86_64_abi_info", linkageName: "x86_64_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 96, column: 38, scope: !30)
!32 = !DILocation(line: 98, column: 5, scope: !30)
!33 = !DILocation(line: 90, column: 38, scope: !30)
!34 = !DILocation(line: 91, column: 38, scope: !30)
!35 = !DILocation(line: 92, column: 38, scope: !30)
!36 = !DILocation(line: 93, column: 38, scope: !30)
!37 = !DILocation(line: 94, column: 38, scope: !30)
!38 = !DILocation(line: 95, column: 38, scope: !30)
!39 = distinct !DISubprogram(name: "gp_reg", linkageName: "gp_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 120, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "x86_64_gp_registers", linkageName: "x86_64_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "regs", scope: !41, file: !1, line: 130, type: !44)
!44 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!45 = !DILocation(line: 130, column: 5, scope: !41)
!46 = !DILocation(line: 130, scope: !41)
!47 = !DILocation(line: 147, column: 5, scope: !41)
!48 = distinct !DISubprogram(name: "x86_64_callee_saved_regs", linkageName: "x86_64_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "saved", scope: !48, file: !1, line: 151, type: !44)
!51 = !DILocation(line: 151, column: 5, scope: !48)
!52 = !DILocation(line: 151, scope: !48)
!53 = !DILocation(line: 173, column: 5, scope: !48)
!54 = distinct !DISubprogram(name: "x86_64_default_caps", linkageName: "x86_64_default_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 193, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "x86_64_modern_caps", linkageName: "x86_64_modern_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 210, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "x86_64_data_layout", linkageName: "x86_64_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "dl", scope: !58, file: !1, line: 242, type: !44)
!61 = !DILocation(line: 242, column: 5, scope: !58)
!62 = !DILocation(line: 242, scope: !58)
!63 = !DILocation(line: 246, column: 40, scope: !58)
!64 = !DILocation(line: 252, column: 5, scope: !58)
!65 = !DILocation(line: 244, column: 41, scope: !58)
!66 = !DILocation(line: 245, column: 41, scope: !58)
!67 = distinct !DISubprogram(name: "x86_64_validate_platform", linkageName: "x86_64_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 270, column: 9, scope: !67)
!69 = !DILocation(line: 273, column: 9, scope: !67)
!70 = !DILocation(line: 277, column: 13, scope: !67)
!71 = !DILocation(line: 282, column: 13, scope: !67)
!72 = !DILocation(line: 287, column: 13, scope: !67)
!73 = !DILocation(line: 293, column: 17, scope: !67)
!74 = !DILocation(line: 297, column: 5, scope: !67)
!75 = distinct !DISubprogram(name: "x86_64_linker_flags", linkageName: "x86_64_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "flags", scope: !75, file: !1, line: 302, type: !44)
!78 = !DILocation(line: 302, column: 5, scope: !75)
!79 = !DILocation(line: 302, scope: !75)
!80 = !DILocation(line: 348, column: 5, scope: !75)
!81 = distinct !DISubprogram(name: "x86_64_default_features", linkageName: "x86_64_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83}
!83 = !DILocalVariable(name: "feats", scope: !81, file: !1, line: 353, type: !44)
!84 = !DILocation(line: 353, column: 5, scope: !81)
!85 = !DILocation(line: 353, scope: !81)
!86 = !DILocation(line: 374, column: 5, scope: !81)
!87 = distinct !DISubprogram(name: "x86_64_panic_strategy", linkageName: "x86_64_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 386, column: 37, scope: !87)
!89 = !DILocation(line: 388, column: 5, scope: !87)
!90 = !DILocation(line: 380, column: 37, scope: !87)
!91 = !DILocation(line: 381, column: 37, scope: !87)
!92 = !DILocation(line: 382, column: 38, scope: !87)
!93 = !DILocation(line: 383, column: 38, scope: !87)
!94 = !DILocation(line: 384, column: 37, scope: !87)
!95 = !DILocation(line: 385, column: 37, scope: !87)

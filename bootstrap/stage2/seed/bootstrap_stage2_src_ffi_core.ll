; ModuleID = 'bootstrap/stage2/src/ffi/core.vl'
source_filename = "bootstrap/stage2/src/ffi/core.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stdcall\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fastcall\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vectorcall\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"win64\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sysv64\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"aapcs\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"aapcs-vfp\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ccc\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"x86_stdcallcc\00" }>
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"x86_fastcallcc\00" }>
@.vstr.12 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"x86_vectorcallcc\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"win64cc\00" }>
@.vstr.14 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"x86_64_sysvcc\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aapcscc\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"aapcs_vfpcc\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"swiftcc\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stdcall\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fastcall\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vectorcall\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"win64\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"sysv64\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"aapcs\00" }>
@.vstr.25 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"aapcs-vfp\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"canary\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.40 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shared\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"guarded\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"shared\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.45 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"isolated+guard\00" }>
@.vstr.46 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"parameter '\00" }>
@.vstr.47 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"' cannot be void in FFI declaration\00" }>
@.vstr.48 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"variadic FFI function must have at least one fixed parameter\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c", ...\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"declare\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" @\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  call\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" void @\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" = call\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" @\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @CallingConv.C() {
entry:
  ret i64 0
}

define i64 @CallingConv.Stdcall() {
entry:
  ret i64 1
}

define i64 @CallingConv.Fastcall() {
entry:
  ret i64 2
}

define i64 @CallingConv.Vectorcall() {
entry:
  ret i64 3
}

define i64 @CallingConv.Win64() {
entry:
  ret i64 4
}

define i64 @CallingConv.SysV() {
entry:
  ret i64 5
}

define i64 @CallingConv.AAPCS() {
entry:
  ret i64 6
}

define i64 @CallingConv.AAPCSVfp() {
entry:
  ret i64 7
}

define i64 @CallingConv.Wasm() {
entry:
  ret i64 8
}

define i64 @calling_conv_from_abi(i64 %0) !dbg !2 {
entry:
  %abi = alloca i64, align 8
  store i64 %0, ptr %abi, align 8
  %abi1 = load i64, ptr %abi, align 8, !tbaa !5
  %streq = call i64 @str_eq(i64 %abi1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %abi2 = load i64, ptr %abi, align 8, !dbg !9, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %abi2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %cond4 = trunc i64 %streq3 to i1, !dbg !9
  br i1 %cond4, label %then5, label %else6, !dbg !9

then5:                                            ; preds = %merge
  ret i64 1, !dbg !10

else6:                                            ; preds = %merge
  br label %merge7, !dbg !10

merge7:                                           ; preds = %else6
  %abi8 = load i64, ptr %abi, align 8, !dbg !10, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %abi8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %cond10 = trunc i64 %streq9 to i1, !dbg !10
  br i1 %cond10, label %then11, label %else12, !dbg !10

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !11

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !11

merge13:                                          ; preds = %else12
  %abi14 = load i64, ptr %abi, align 8, !dbg !11, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %abi14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %cond16 = trunc i64 %streq15 to i1, !dbg !11
  br i1 %cond16, label %then17, label %else18, !dbg !11

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !12

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !12

merge19:                                          ; preds = %else18
  %abi20 = load i64, ptr %abi, align 8, !dbg !12, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %abi20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  %cond22 = trunc i64 %streq21 to i1, !dbg !12
  br i1 %cond22, label %then23, label %else24, !dbg !12

then23:                                           ; preds = %merge19
  ret i64 4, !dbg !13

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !13

merge25:                                          ; preds = %else24
  %abi26 = load i64, ptr %abi, align 8, !dbg !13, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %abi26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !13
  %cond28 = trunc i64 %streq27 to i1, !dbg !13
  br i1 %cond28, label %then29, label %else30, !dbg !13

then29:                                           ; preds = %merge25
  ret i64 5, !dbg !14

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !14

merge31:                                          ; preds = %else30
  %abi32 = load i64, ptr %abi, align 8, !dbg !14, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %abi32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !14
  %cond34 = trunc i64 %streq33 to i1, !dbg !14
  br i1 %cond34, label %then35, label %else36, !dbg !14

then35:                                           ; preds = %merge31
  ret i64 6, !dbg !15

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !15

merge37:                                          ; preds = %else36
  %abi38 = load i64, ptr %abi, align 8, !dbg !15, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %abi38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !15
  %cond40 = trunc i64 %streq39 to i1, !dbg !15
  br i1 %cond40, label %then41, label %else42, !dbg !15

then41:                                           ; preds = %merge37
  ret i64 7, !dbg !16

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !16

merge43:                                          ; preds = %else42
  %abi44 = load i64, ptr %abi, align 8, !dbg !16, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %abi44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !16
  %cond46 = trunc i64 %streq45 to i1, !dbg !16
  br i1 %cond46, label %then47, label %else48, !dbg !16

then47:                                           ; preds = %merge43
  ret i64 8, !dbg !17

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !17

merge49:                                          ; preds = %else48
  ret i64 0, !dbg !18
}

declare i64 @str_eq(i64, i64)

define i64 @calling_conv_to_llvm(i64 %0) !dbg !19 {
entry:
  %cc = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %cc, align 8, !dbg !18
  %cc1 = load i64, ptr %cc, align 8, !dbg !18, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %cc1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 %match.val, !dbg !20

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !23

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !24
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !24

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !25
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !25

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !26

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !26
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !26

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !27

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !27
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !27

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !28

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !28
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !28

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !20
}

define i64 @calling_conv_display(i64 %0) !dbg !29 {
entry:
  %cc = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %cc, align 8, !dbg !20
  %cc1 = load i64, ptr %cc, align 8, !dbg !20, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %cc1, 255, !dbg !20
  %match.cmp = icmp eq i64 %tag, 0, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.next22
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !32

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !33

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !33

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !34

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !34
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !34

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !35

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !35
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !35

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !36

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !36
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !36

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !37

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !37
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !37

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !38

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !38
  br i1 %match.cmp24, label %match.arm23, label %match.end, !dbg !38

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !30
}

define i64 @FfiParam.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %name = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %name, !dbg !30
}

define i64 @FfiParam.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiParam.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %typ = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %typ, !dbg !30
}

define i64 @FfiParam.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiParam.__field_get_is_const(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %is_const = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %is_const, !dbg !30
}

define i64 @FfiParam.__field_set_is_const(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %name = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %name, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_link_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %link_name = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %link_name, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_link_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %params = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %params, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %ret_type, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_is_variadic(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  %is_variadic = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %is_variadic, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_is_variadic(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @FfiFuncDecl.__field_get_calling_conv(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  %calling_conv = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %calling_conv, !dbg !30
}

define i64 @FfiFuncDecl.__field_set_calling_conv(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_abi(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %abi = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %abi, !dbg !30
}

define i64 @ForeignModule.__field_set_abi(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_calling_conv(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %calling_conv = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %calling_conv, !dbg !30
}

define i64 @ForeignModule.__field_set_calling_conv(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_link_lib(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %link_lib = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %link_lib, !dbg !30
}

define i64 @ForeignModule.__field_set_link_lib(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_funcs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %funcs = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %funcs, !dbg !30
}

define i64 @ForeignModule.__field_set_funcs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_checks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  %checks = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %checks, !dbg !30
}

define i64 @ForeignModule.__field_set_checks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_arena_policy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  %arena_policy = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %arena_policy, !dbg !30
}

define i64 @ForeignModule.__field_set_arena_policy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @ForeignModule.__field_get_isolated_encoded(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !30
  %isolated_encoded = load i64, ptr %f.ptr, align 8, !dbg !30
  ret i64 %isolated_encoded, !dbg !30
}

define i64 @ForeignModule.__field_set_isolated_encoded(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !30
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !30
  store i64 %1, ptr %f.ptr, align 8, !dbg !30
  ret i64 0, !dbg !30
}

define i64 @new_foreign_module(i64 %0, i64 %1) !dbg !39 {
entry:
  %abi = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %abi, align 8, !dbg !30
  %link_lib = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %link_lib, align 8, !dbg !30
  %abi1 = load i64, ptr %abi, align 8, !dbg !43, !tbaa !5
  %call = call i64 @calling_conv_from_abi(i64 %abi1), !dbg !43
  %cc = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %cc, align 8, !dbg !43
    #dbg_declare(ptr %cc, !41, !DIExpression(), !44)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %abi2 = load i64, ptr %abi, align 8, !dbg !45, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %abi2, ptr %field, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %call, ptr %field3, align 8, !dbg !45
  %link_lib4 = load i64, ptr %link_lib, align 8, !dbg !45, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %link_lib4, ptr %field5, align 8, !dbg !45
  %call6 = call i64 @List.new(), !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %call6, ptr %field7, align 8, !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 2, ptr %field8, align 8, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 1, ptr %field9, align 8, !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @IsolatedConfig.__field_get_transport(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %transport = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %transport, !dbg !45
}

define i64 @IsolatedConfig.__field_set_transport(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @IsolatedConfig.__field_get_worker_pool(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %worker_pool = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %worker_pool, !dbg !45
}

define i64 @IsolatedConfig.__field_set_worker_pool(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @IsolatedConfig.__field_get_restart_on_crash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %restart_on_crash = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %restart_on_crash, !dbg !45
}

define i64 @IsolatedConfig.__field_set_restart_on_crash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @IsolatedConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %timeout_ms, !dbg !45
}

define i64 @IsolatedConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @IsolatedConfig.__field_get_max_memory_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %max_memory_bytes = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %max_memory_bytes, !dbg !45
}

define i64 @IsolatedConfig.__field_set_max_memory_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @new_isolated_config_default() !dbg !46 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !47
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 1, ptr %field1, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 1, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 30000, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 268435456, ptr %field4, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

define i64 @foreign_module_set_isolated(i64 %0, i64 %1) !dbg !48 {
entry:
  %m = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %m, align 8, !dbg !47
  %encoded = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %encoded, align 8, !dbg !47
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !49, !tbaa !5
  %m2 = load i64, ptr %m, align 8, !dbg !49, !tbaa !5
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !49
  store i64 %encoded1, ptr %field, align 8, !dbg !49
  ret i64 %encoded1, !dbg !49
}

define i64 @foreign_module_add_func(i64 %0, i64 %1) !dbg !50 {
entry:
  %m = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %m, align 8, !dbg !49
  %func = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %func, align 8, !dbg !49
  %m1 = load i64, ptr %m, align 8, !dbg !49, !tbaa !5
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !49
  %funcs = load i64, ptr %field, align 8, !dbg !49
  %func2 = load i64, ptr %func, align 8, !dbg !49, !tbaa !5
  %call = call i64 @List.push(i64 %funcs, i64 %func2), !dbg !49
  ret i64 %call, !dbg !49
}

declare i64 @List.push(i64, i64)

define i64 @new_ffi_func(i64 %0, i64 %1) !dbg !51 {
entry:
  %name = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %name, align 8, !dbg !49
  %cc = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %cc, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %name1 = load i64, ptr %name, align 8, !dbg !52, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %name1, ptr %field, align 8, !dbg !52
  %name2 = load i64, ptr %name, align 8, !dbg !52, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %name2, ptr %field3, align 8, !dbg !52
  %call = call i64 @List.new(), !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 %call, ptr %field4, align 8, !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 1, ptr %field5, align 8, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 0, ptr %field6, align 8, !dbg !52
  %cc7 = load i64, ptr %cc, align 8, !dbg !52, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !52
  store i64 %cc7, ptr %field8, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52
}

define i64 @ffi_func_add_param(i64 %0, i64 %1) !dbg !53 {
entry:
  %f = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %f, align 8, !dbg !52
  %p = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %p, align 8, !dbg !52
  %f1 = load i64, ptr %f, align 8, !dbg !52, !tbaa !5
  %s.ptr = inttoptr i64 %f1 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !52
  %params = load i64, ptr %field, align 8, !dbg !52
  %p2 = load i64, ptr %p, align 8, !dbg !52, !tbaa !5
  %call = call i64 @List.push(i64 %params, i64 %p2), !dbg !52
  ret i64 %call, !dbg !52
}

define i64 @FfiCheckLevel.None() {
entry:
  ret i64 0, !dbg !52
}

define i64 @FfiCheckLevel.CanaryOnly() {
entry:
  ret i64 1, !dbg !52
}

define i64 @FfiCheckLevel.Full() {
entry:
  ret i64 2, !dbg !52
}

define i64 @check_level_from_string(i64 %0) !dbg !54 {
entry:
  %s = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %s, align 8, !dbg !52
  %s1 = load i64, ptr %s, align 8, !dbg !52, !tbaa !5
  %streq = call i64 @str_eq(i64 %s1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !52
  %cond = trunc i64 %streq to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 0, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !55, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %s2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !55
  %cond4 = trunc i64 %streq3 to i1, !dbg !55
  br i1 %cond4, label %then5, label %else6, !dbg !55

then5:                                            ; preds = %merge
  ret i64 1, !dbg !56

else6:                                            ; preds = %merge
  br label %merge7, !dbg !56

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !56, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %s8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !56
  %cond10 = trunc i64 %streq9 to i1, !dbg !56
  br i1 %cond10, label %then11, label %else12, !dbg !56

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !57

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !57

merge13:                                          ; preds = %else12
  ret i64 2, !dbg !58
}

define i64 @FfiBoundaryChecks.__field_get_pre_call(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %pre_call = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %pre_call, !dbg !58
}

define i64 @FfiBoundaryChecks.__field_set_pre_call(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @FfiBoundaryChecks.__field_get_post_call(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  %post_call = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %post_call, !dbg !58
}

define i64 @FfiBoundaryChecks.__field_set_post_call(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @FfiCheck.PtrReadable() {
entry:
  ret i64 0, !dbg !58
}

define i64 @FfiCheck.PtrWritable() {
entry:
  ret i64 1, !dbg !58
}

define i64 @FfiCheck.Canary() {
entry:
  ret i64 2, !dbg !58
}

define i64 @FfiCheck.PtrBounds() {
entry:
  ret i64 3, !dbg !58
}

define i64 @PtrCheckInfo.__field_get_param_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %param_index, !dbg !58
}

define i64 @PtrCheckInfo.__field_set_param_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @PtrCheckInfo.__field_get_len_param_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  %len_param_index = load i64, ptr %f.ptr, align 8, !dbg !58
  ret i64 %len_param_index, !dbg !58
}

define i64 @PtrCheckInfo.__field_set_len_param_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !58
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !58
  store i64 %1, ptr %f.ptr, align 8, !dbg !58
  ret i64 0, !dbg !58
}

define i64 @compute_boundary_checks(i64 %0, i64 %1) !dbg !59 {
entry:
  %func = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %func, align 8, !dbg !58
  %level = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %level, align 8, !dbg !58
  %pre = alloca i64, align 8, !dbg !68
  %call = call i64 @List.new(), !dbg !68
  store i64 %call, ptr %pre, align 8, !dbg !68, !tbaa !5
    #dbg_declare(ptr %pre, !61, !DIExpression(), !69)
  %post = alloca i64, align 8, !dbg !70
  %call1 = call i64 @List.new(), !dbg !70
  store i64 %call1, ptr %post, align 8, !dbg !70, !tbaa !5
    #dbg_declare(ptr %post, !62, !DIExpression(), !71)
  %level2 = load i64, ptr %level, align 8, !dbg !70, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !70
  store i64 0, ptr %match.res, align 8, !dbg !70
  %tag = and i64 %level2, 255, !dbg !70
  %match.cmp = icmp eq i64 %tag, 0, !dbg !70
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !70

match.end:                                        ; preds = %match.arm17, %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !72
  %func19 = load i64, ptr %func, align 8, !dbg !73, !tbaa !5
  %s.ptr = inttoptr i64 %func19 to ptr, !dbg !73
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !73
  %params = load i64, ptr %field20, align 8, !dbg !73
  %call21 = call i64 @List.len(i64 %params), !dbg !73
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

match.arm:                                        ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %pre3 = load i64, ptr %pre, align 8, !dbg !74, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 %pre3, ptr %field, align 8, !dbg !74
  %post4 = load i64, ptr %post, align 8, !dbg !74, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %post4, ptr %field5, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  ret i64 %struct.i64, !dbg !74

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !74
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !74

match.arm6:                                       ; preds = %match.next
  %post9 = load i64, ptr %post, align 8, !dbg !74, !tbaa !5
  %call10 = call i64 @List.push(i64 %post9, i64 2), !dbg !74
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %pre12 = load i64, ptr %pre, align 8, !dbg !72, !tbaa !5
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !72
  store i64 %pre12, ptr %field13, align 8, !dbg !72
  %post14 = load i64, ptr %post, align 8, !dbg !72, !tbaa !5
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !72
  store i64 %post14, ptr %field15, align 8, !dbg !72
  %struct.i6416 = ptrtoint ptr %struct11 to i64, !dbg !72
  ret i64 %struct.i6416, !dbg !72

match.next8:                                      ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 2, !dbg !72
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !72

match.arm17:                                      ; preds = %match.next8
  br label %match.end, !dbg !72

for.cond:                                         ; preds = %for.inc, %match.end
  %i22 = load i64, ptr %i, align 8, !dbg !73
  %cmp = icmp slt i64 %i22, %call21, !dbg !73
  br i1 %cmp, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %for.cond
  %func23 = load i64, ptr %func, align 8, !dbg !75, !tbaa !5
  %s.ptr24 = inttoptr i64 %func23 to ptr, !dbg !75
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !75
  %params26 = load i64, ptr %field25, align 8, !dbg !75
  %i27 = load i64, ptr %i, align 8, !dbg !75, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %params26, i64 %i27), !dbg !75
  %param = alloca i64, align 8, !dbg !75
  store i64 %tget, ptr %param, align 8, !dbg !75
    #dbg_declare(ptr %param, !63, !DIExpression(), !76)
  %s.ptr28 = inttoptr i64 %tget to ptr, !dbg !77
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !77
  %typ = load i64, ptr %field29, align 8, !dbg !77
  %call30 = call i64 @is_pointer_type(i64 %typ), !dbg !77
  %is_ptr = alloca i64, align 8, !dbg !77
  store i64 %call30, ptr %is_ptr, align 8, !dbg !77
    #dbg_declare(ptr %is_ptr, !64, !DIExpression(), !78)
  %cond = trunc i64 %call30 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !79
  %i.next = add i64 %i.cur, 1, !dbg !79
  store i64 %i.next, ptr %i, align 8, !dbg !79
  br label %for.cond, !dbg !79

for.end:                                          ; preds = %for.cond
  %post58 = load i64, ptr %post, align 8, !dbg !79, !tbaa !5
  %call59 = call i64 @List.push(i64 %post58, i64 2), !dbg !79
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %pre61 = load i64, ptr %pre, align 8, !dbg !80, !tbaa !5
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !80
  store i64 %pre61, ptr %field62, align 8, !dbg !80
  %post63 = load i64, ptr %post, align 8, !dbg !80, !tbaa !5
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !80
  store i64 %post63, ptr %field64, align 8, !dbg !80
  %struct.i6465 = ptrtoint ptr %struct60 to i64, !dbg !80
  ret i64 %struct.i6465, !dbg !80

then:                                             ; preds = %for.body
  %len_idx = alloca i64, align 8, !dbg !81
  store i64 0, ptr %len_idx, align 8, !dbg !81, !tbaa !5
    #dbg_declare(ptr %len_idx, !65, !DIExpression(), !82)
  %func31 = load i64, ptr %func, align 8, !dbg !83, !tbaa !5
  %i32 = load i64, ptr %i, align 8, !dbg !83, !tbaa !5
  %len_idx33 = load i64, ptr %len_idx, align 8, !dbg !83, !tbaa !5
  %call34 = call i64 @find_len_param(i64 %func31, i64 %i32, ptr %len_idx), !dbg !83
  %has_len = alloca i64, align 8, !dbg !83
  store i64 %call34, ptr %has_len, align 8, !dbg !83
    #dbg_declare(ptr %has_len, !66, !DIExpression(), !84)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %i36 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !79
  store i64 %i36, ptr %field37, align 8, !dbg !79
  %len_idx38 = load i64, ptr %len_idx, align 8, !dbg !79, !tbaa !5
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !79
  store i64 %len_idx38, ptr %field39, align 8, !dbg !79
  %struct.i6440 = ptrtoint ptr %struct35 to i64, !dbg !79
  %check_info = alloca i64, align 8, !dbg !79
  store i64 %struct.i6440, ptr %check_info, align 8, !dbg !79
    #dbg_declare(ptr %check_info, !67, !DIExpression(), !85)
  %s.ptr41 = inttoptr i64 %tget to ptr, !dbg !79
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !79
  %is_const = load i64, ptr %field42, align 8, !dbg !79
  %cond43 = trunc i64 %is_const to i1, !dbg !79
  br i1 %cond43, label %then44, label %else45, !dbg !79

else:                                             ; preds = %for.body
  br label %merge, !dbg !79

merge:                                            ; preds = %else, %merge46
  %ifval57 = phi i64 [ %ifval, %merge46 ], [ 0, %else ], !dbg !79
  br label %for.inc, !dbg !79

then44:                                           ; preds = %then
  %pre47 = load i64, ptr %pre, align 8, !dbg !79, !tbaa !5
  %shl = shl i64 %struct.i6440, 8, !dbg !79
  %enum = or i64 %shl, 0, !dbg !79
  %call48 = call i64 @List.push(i64 %pre47, i64 %enum), !dbg !79
  br label %merge46, !dbg !79

else45:                                           ; preds = %then
  %pre49 = load i64, ptr %pre, align 8, !dbg !79, !tbaa !5
  %shl50 = shl i64 %struct.i6440, 8, !dbg !79
  %enum51 = or i64 %shl50, 1, !dbg !79
  %call52 = call i64 @List.push(i64 %pre49, i64 %enum51), !dbg !79
  %post53 = load i64, ptr %post, align 8, !dbg !79, !tbaa !5
  %shl54 = shl i64 %struct.i6440, 8, !dbg !79
  %enum55 = or i64 %shl54, 3, !dbg !79
  %call56 = call i64 @List.push(i64 %post53, i64 %enum55), !dbg !79
  br label %merge46, !dbg !79

merge46:                                          ; preds = %else45, %then44
  %ifval = phi i64 [ %call48, %then44 ], [ %call56, %else45 ], !dbg !79
  br label %merge, !dbg !79
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @is_pointer_type(i64 %0) !dbg !86 {
entry:
  %t = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %t, align 8, !dbg !80
  %t1 = load i64, ptr %t, align 8, !dbg !80, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %tag = and i64 %t1, 255, !dbg !80
  %match.cmp = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !80
  ret i64 1, !dbg !88

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !88
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !88

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !88
  ret i64 1, !dbg !89

match.next4:                                      ; preds = %match.next
  br label %match.arm6, !dbg !89

match.arm6:                                       ; preds = %match.next4
  ret i64 0, !dbg !87
}

define internal i64 @find_len_param(i64 %0, i64 %1, i64 %2) !dbg !90 {
entry:
  %func = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %func, align 8, !dbg !87
  %ptr_idx = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %ptr_idx, align 8, !dbg !87
  %out_idx = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %out_idx, align 8, !dbg !87
  %next = alloca i64, align 8, !dbg !94
  %ptr_idx1 = load i64, ptr %ptr_idx, align 8, !dbg !94, !tbaa !5
  %add = add i64 %ptr_idx1, 1, !dbg !94
  store i64 %add, ptr %next, align 8, !dbg !94, !tbaa !5
    #dbg_declare(ptr %next, !92, !DIExpression(), !95)
  %next2 = load i64, ptr %next, align 8, !dbg !94, !tbaa !5
  %func3 = load i64, ptr %func, align 8, !dbg !94, !tbaa !5
  %s.ptr = inttoptr i64 %func3 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !94
  %params = load i64, ptr %field, align 8, !dbg !94
  %call = call i64 @List.len(i64 %params), !dbg !94
  %lt = icmp slt i64 %next2, %call, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  %func4 = load i64, ptr %func, align 8, !dbg !96, !tbaa !5
  %s.ptr5 = inttoptr i64 %func4 to ptr, !dbg !96
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !96
  %params7 = load i64, ptr %field6, align 8, !dbg !96
  %next8 = load i64, ptr %next, align 8, !dbg !96, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %params7, i64 %next8), !dbg !96
  %np = alloca i64, align 8, !dbg !96
  store i64 %tget, ptr %np, align 8, !dbg !96
    #dbg_declare(ptr %np, !93, !DIExpression(), !97)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !96
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !96
  %typ = load i64, ptr %field10, align 8, !dbg !96
  %call11 = call i64 @is_integer_type(i64 %typ), !dbg !96
  %cond12 = trunc i64 %call11 to i1, !dbg !96
  br i1 %cond12, label %then13, label %else14, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !98
  ret i64 0, !dbg !99

then13:                                           ; preds = %then
  ret i64 1, !dbg !98

else14:                                           ; preds = %then
  br label %merge15, !dbg !98

merge15:                                          ; preds = %else14
  br label %merge, !dbg !98
}

define internal i64 @is_integer_type(i64 %0) !dbg !100 {
entry:
  %t = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %t, align 8, !dbg !99
  %t1 = load i64, ptr %t, align 8, !dbg !99, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !99
  store i64 0, ptr %match.res, align 8, !dbg !99
  %tag = and i64 %t1, 255, !dbg !99
  %match.cmp = icmp eq i64 %tag, 0, !dbg !99
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !99

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !101
  ret i64 %match.val, !dbg !101

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !99
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %name = load i64, ptr %field, align 8, !dbg !99
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !99
  %cond = trunc i64 %streq to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

match.next:                                       ; preds = %entry
  br label %match.arm58, !dbg !102

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !103

else:                                             ; preds = %match.arm
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !103
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !103
  %name4 = load i64, ptr %field3, align 8, !dbg !103
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !103
  %cond6 = trunc i64 %streq5 to i1, !dbg !103
  br i1 %cond6, label %then7, label %else8, !dbg !103

then7:                                            ; preds = %merge
  ret i64 1, !dbg !104

else8:                                            ; preds = %merge
  br label %merge9, !dbg !104

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !104
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !104
  %name12 = load i64, ptr %field11, align 8, !dbg !104
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !104
  %cond14 = trunc i64 %streq13 to i1, !dbg !104
  br i1 %cond14, label %then15, label %else16, !dbg !104

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !105

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !105

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !105
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !105
  %name20 = load i64, ptr %field19, align 8, !dbg !105
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !105
  %cond22 = trunc i64 %streq21 to i1, !dbg !105
  br i1 %cond22, label %then23, label %else24, !dbg !105

then23:                                           ; preds = %merge17
  ret i64 1, !dbg !106

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !106

merge25:                                          ; preds = %else24
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !106
  %field27 = getelementptr inbounds nuw { i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !106
  %name28 = load i64, ptr %field27, align 8, !dbg !106
  %streq29 = call i64 @str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !106
  %cond30 = trunc i64 %streq29 to i1, !dbg !106
  br i1 %cond30, label %then31, label %else32, !dbg !106

then31:                                           ; preds = %merge25
  ret i64 1, !dbg !107

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !107

merge33:                                          ; preds = %else32
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !107
  %field35 = getelementptr inbounds nuw { i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !107
  %name36 = load i64, ptr %field35, align 8, !dbg !107
  %streq37 = call i64 @str_eq(i64 %name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !107
  %cond38 = trunc i64 %streq37 to i1, !dbg !107
  br i1 %cond38, label %then39, label %else40, !dbg !107

then39:                                           ; preds = %merge33
  ret i64 1, !dbg !108

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !108

merge41:                                          ; preds = %else40
  %s.ptr42 = inttoptr i64 %payload to ptr, !dbg !108
  %field43 = getelementptr inbounds nuw { i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !108
  %name44 = load i64, ptr %field43, align 8, !dbg !108
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !108
  %cond46 = trunc i64 %streq45 to i1, !dbg !108
  br i1 %cond46, label %then47, label %else48, !dbg !108

then47:                                           ; preds = %merge41
  ret i64 1, !dbg !109

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !109

merge49:                                          ; preds = %else48
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !109
  %field51 = getelementptr inbounds nuw { i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !109
  %name52 = load i64, ptr %field51, align 8, !dbg !109
  %streq53 = call i64 @str_eq(i64 %name52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !109
  %cond54 = trunc i64 %streq53 to i1, !dbg !109
  br i1 %cond54, label %then55, label %else56, !dbg !109

then55:                                           ; preds = %merge49
  ret i64 1, !dbg !110

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !110

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !102

match.arm58:                                      ; preds = %match.next
  ret i64 0, !dbg !101
}

define i64 @ArenaPolicy.Shared() {
entry:
  ret i64 0, !dbg !101
}

define i64 @ArenaPolicy.Isolated() {
entry:
  ret i64 1, !dbg !101
}

define i64 @ArenaPolicy.IsolatedGuardPages() {
entry:
  ret i64 2, !dbg !101
}

define i64 @arena_policy_from_string(i64 %0) !dbg !111 {
entry:
  %s = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %s, align 8, !dbg !101
  %s1 = load i64, ptr %s, align 8, !dbg !101, !tbaa !5
  %streq = call i64 @str_eq(i64 %s1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !101
  %cond = trunc i64 %streq to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 0, !dbg !112

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !112, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %s2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !112
  %cond4 = trunc i64 %streq3 to i1, !dbg !112
  br i1 %cond4, label %then5, label %else6, !dbg !112

then5:                                            ; preds = %merge
  ret i64 1, !dbg !113

else6:                                            ; preds = %merge
  br label %merge7, !dbg !113

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !113, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %s8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !113
  %cond10 = trunc i64 %streq9 to i1, !dbg !113
  br i1 %cond10, label %then11, label %else12, !dbg !113

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !114

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !114

merge13:                                          ; preds = %else12
  ret i64 1, !dbg !115
}

define i64 @arena_policy_display(i64 %0) !dbg !116 {
entry:
  %p = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %p, align 8, !dbg !115
  %p1 = load i64, ptr %p, align 8, !dbg !115, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res, align 8, !dbg !115
  %tag = and i64 %p1, 255, !dbg !115
  %match.cmp = icmp eq i64 %tag, 0, !dbg !115
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !115

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !117
  ret i64 %match.val, !dbg !117

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !118

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !118
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !118

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !119

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !119
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !119

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !117
}

define i64 @FfiValidationError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !117
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %message = load i64, ptr %f.ptr, align 8, !dbg !117
  ret i64 %message, !dbg !117
}

define i64 @FfiValidationError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !117
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  store i64 %1, ptr %f.ptr, align 8, !dbg !117
  ret i64 0, !dbg !117
}

define i64 @FfiValidationError.__field_get_param_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !117
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !117
  %param_index = load i64, ptr %f.ptr, align 8, !dbg !117
  ret i64 %param_index, !dbg !117
}

define i64 @FfiValidationError.__field_set_param_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !117
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !117
  store i64 %1, ptr %f.ptr, align 8, !dbg !117
  ret i64 0, !dbg !117
}

define i64 @validate_ffi_func(i64 %0) !dbg !120 {
entry:
  %func = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %func, align 8, !dbg !117
  %errors = alloca i64, align 8, !dbg !124
  %call = call i64 @List.new(), !dbg !124
  store i64 %call, ptr %errors, align 8, !dbg !124, !tbaa !5
    #dbg_declare(ptr %errors, !122, !DIExpression(), !125)
  %func1 = load i64, ptr %func, align 8, !dbg !126, !tbaa !5
  %s.ptr = inttoptr i64 %func1 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !126
  %params = load i64, ptr %field, align 8, !dbg !126
  %call2 = call i64 @List.len(i64 %params), !dbg !126
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126
  br label %for.cond, !dbg !126

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !126
  %cmp = icmp slt i64 %i3, %call2, !dbg !126
  br i1 %cmp, label %for.body, label %for.end, !dbg !126

for.body:                                         ; preds = %for.cond
  %func4 = load i64, ptr %func, align 8, !dbg !127, !tbaa !5
  %s.ptr5 = inttoptr i64 %func4 to ptr, !dbg !127
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !127
  %params7 = load i64, ptr %field6, align 8, !dbg !127
  %i8 = load i64, ptr %i, align 8, !dbg !127, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %params7, i64 %i8), !dbg !127
  %param = alloca i64, align 8, !dbg !127
  store i64 %tget, ptr %param, align 8, !dbg !127
    #dbg_declare(ptr %param, !123, !DIExpression(), !128)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !127
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !127
  %typ = load i64, ptr %field10, align 8, !dbg !127
  %match.res = alloca i64, align 8, !dbg !127
  store i64 0, ptr %match.res, align 8, !dbg !127
  %tag = and i64 %typ, 255, !dbg !127
  %match.cmp = icmp eq i64 %tag, 1, !dbg !127
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !127

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !127
  %i.next = add i64 %i.cur, 1, !dbg !127
  store i64 %i.next, ptr %i, align 8, !dbg !127
  br label %for.cond, !dbg !127

for.end:                                          ; preds = %for.cond
  %func20 = load i64, ptr %func, align 8, !dbg !127, !tbaa !5
  %s.ptr21 = inttoptr i64 %func20 to ptr, !dbg !127
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !127
  %is_variadic = load i64, ptr %field22, align 8, !dbg !127
  %cond = trunc i64 %is_variadic to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

match.end:                                        ; preds = %match.arm19, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !127
  br label %for.inc, !dbg !127

match.arm:                                        ; preds = %for.body
  %errors11 = load i64, ptr %errors, align 8, !dbg !127, !tbaa !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !127
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !127
  %name = load i64, ptr %field13, align 8, !dbg !127
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %name), !dbg !127
  %concat14 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !127
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !127
  store i64 %concat14, ptr %field15, align 8, !dbg !127
  %i16 = load i64, ptr %i, align 8, !dbg !127, !tbaa !5
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !127
  store i64 %i16, ptr %field17, align 8, !dbg !127
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !127
  %call18 = call i64 @List.push(i64 %errors11, i64 %struct.i64), !dbg !127
  store i64 %call18, ptr %match.res, align 8, !dbg !127
  br label %match.end, !dbg !127

match.next:                                       ; preds = %for.body
  br label %match.arm19, !dbg !127

match.arm19:                                      ; preds = %match.next
  br label %match.end, !dbg !127

then:                                             ; preds = %for.end
  %func23 = load i64, ptr %func, align 8, !dbg !127, !tbaa !5
  %s.ptr24 = inttoptr i64 %func23 to ptr, !dbg !127
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !127
  %params26 = load i64, ptr %field25, align 8, !dbg !127
  %call27 = call i64 @List.len(i64 %params26), !dbg !127
  %eq = icmp eq i64 %call27, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond28, label %then29, label %else30, !dbg !127

else:                                             ; preds = %for.end
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %merge31
  %ifval38 = phi i64 [ %ifval, %merge31 ], [ 0, %else ], !dbg !127
  %errors39 = load i64, ptr %errors, align 8, !dbg !129, !tbaa !5
  ret i64 %errors39, !dbg !129

then29:                                           ; preds = %then
  %errors32 = load i64, ptr %errors, align 8, !dbg !127, !tbaa !5
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !127
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !127
  store i64 0, ptr %field35, align 8, !dbg !127
  %struct.i6436 = ptrtoint ptr %struct33 to i64, !dbg !127
  %call37 = call i64 @List.push(i64 %errors32, i64 %struct.i6436), !dbg !127
  br label %merge31, !dbg !127

else30:                                           ; preds = %then
  br label %merge31, !dbg !127

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call37, %then29 ], [ 0, %else30 ], !dbg !127
  br label %merge, !dbg !127
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @emit_ffi_declare(i64 %0, i64 %1, i64 %2) !dbg !130 {
entry:
  %func = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %func, align 8, !dbg !129
  %ret_llvm = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %ret_llvm, align 8, !dbg !129
  %param_types = alloca i64, align 8, !dbg !129
  store i64 %2, ptr %param_types, align 8, !dbg !129
  %params_str = alloca i64, align 8, !dbg !136
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %params_str, !132, !DIExpression(), !137)
  %param_types1 = load i64, ptr %param_types, align 8, !dbg !138, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %param_types1), !dbg !138
  %i = alloca i64, align 8, !dbg !138
  store i64 0, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !138
  %cmp = icmp slt i64 %i2, %tlen, !dbg !138
  br i1 %cmp, label %for.body, label %for.end, !dbg !138

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %gt = icmp sgt i64 %i3, 0, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !139
  %i.next = add i64 %i.cur, 1, !dbg !139
  store i64 %i.next, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.end:                                          ; preds = %for.cond
  %func9 = load i64, ptr %func, align 8, !dbg !139, !tbaa !5
  %s.ptr = inttoptr i64 %func9 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !139
  %is_variadic = load i64, ptr %field, align 8, !dbg !139
  %cond10 = trunc i64 %is_variadic to i1, !dbg !139
  br i1 %cond10, label %then11, label %else12, !dbg !139

then:                                             ; preds = %for.body
  %params_str4 = load i64, ptr %params_str, align 8, !dbg !140, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %params_str4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !140
  store i64 %concat, ptr %params_str, align 8, !dbg !140, !tbaa !5
  br label %merge, !dbg !140

else:                                             ; preds = %for.body
  br label %merge, !dbg !140

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !140
  %params_str5 = load i64, ptr %params_str, align 8, !dbg !139, !tbaa !5
  %param_types6 = load i64, ptr %param_types, align 8, !dbg !139, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %param_types6, i64 %i7), !dbg !139
  %istr = call i64 @__vela_i64_to_string(i64 %tget), !dbg !139
  %concat8 = call i64 @__vela_string_concat(i64 %params_str5, i64 %istr), !dbg !139
  store i64 %concat8, ptr %params_str, align 8, !dbg !139, !tbaa !5
  br label %for.inc, !dbg !139

then11:                                           ; preds = %for.end
  %param_types14 = load i64, ptr %param_types, align 8, !dbg !139, !tbaa !5
  %tlen15 = call i64 @__typed_list_len(i64 %param_types14), !dbg !139
  %gt16 = icmp sgt i64 %tlen15, 0, !dbg !139
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !139
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !139
  br i1 %cond18, label %then19, label %else20, !dbg !139

else12:                                           ; preds = %for.end
  br label %merge13, !dbg !141

merge13:                                          ; preds = %else12, %merge21
  %ifval25 = phi i64 [ %ifval24, %merge21 ], [ 0, %else12 ], !dbg !141
  %func26 = load i64, ptr %func, align 8, !dbg !142, !tbaa !5
  %s.ptr27 = inttoptr i64 %func26 to ptr, !dbg !142
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !142
  %link_name = load i64, ptr %field28, align 8, !dbg !142
  %link = alloca i64, align 8, !dbg !142
  store i64 %link_name, ptr %link, align 8, !dbg !142
    #dbg_declare(ptr %link, !133, !DIExpression(), !143)
  %cc_str = alloca i64, align 8, !dbg !144
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !144, !tbaa !5
    #dbg_declare(ptr %cc_str, !134, !DIExpression(), !145)
  %func29 = load i64, ptr %func, align 8, !dbg !144, !tbaa !5
  %s.ptr30 = inttoptr i64 %func29 to ptr, !dbg !144
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !144
  %calling_conv = load i64, ptr %field31, align 8, !dbg !144
  %match.res = alloca i64, align 8, !dbg !144
  store i64 0, ptr %match.res, align 8, !dbg !144
  %tag = and i64 %calling_conv, 255, !dbg !144
  %match.cmp = icmp eq i64 %tag, 0, !dbg !144
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !144

then19:                                           ; preds = %then11
  %params_str22 = load i64, ptr %params_str, align 8, !dbg !146, !tbaa !5
  %concat23 = call i64 @__vela_string_concat(i64 %params_str22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !146
  store i64 %concat23, ptr %params_str, align 8, !dbg !146, !tbaa !5
  br label %merge21, !dbg !146

else20:                                           ; preds = %then11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %params_str, align 8, !dbg !141, !tbaa !5
  br label %merge21, !dbg !141

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %concat23, %then19 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), %else20 ], !dbg !141
  br label %merge13, !dbg !141

match.end:                                        ; preds = %match.arm32, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !147
  %cc_str38 = load i64, ptr %cc_str, align 8, !dbg !148, !tbaa !5
  %concat39 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %cc_str38), !dbg !148
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !148
  %ret_llvm41 = load i64, ptr %ret_llvm, align 8, !dbg !148, !tbaa !5
  %concat42 = call i64 @__vela_string_concat(i64 %concat40, i64 %ret_llvm41), !dbg !148
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !148
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 %link_name), !dbg !148
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !148
  %params_str46 = load i64, ptr %params_str, align 8, !dbg !148, !tbaa !5
  %concat47 = call i64 @__vela_string_concat(i64 %concat45, i64 %params_str46), !dbg !148
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !148
  ret i64 %concat48, !dbg !148

match.arm:                                        ; preds = %merge13
  br label %match.end, !dbg !144

match.next:                                       ; preds = %merge13
  br label %match.arm32, !dbg !144

match.arm32:                                      ; preds = %match.next
  %func33 = load i64, ptr %func, align 8, !dbg !149, !tbaa !5
  %s.ptr34 = inttoptr i64 %func33 to ptr, !dbg !149
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !149
  %calling_conv36 = load i64, ptr %field35, align 8, !dbg !149
  %call = call i64 @calling_conv_to_llvm(i64 %calling_conv36), !dbg !149
  %cc = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %cc, align 8, !dbg !149
    #dbg_declare(ptr %cc, !135, !DIExpression(), !150)
  %concat37 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %call), !dbg !147
  store i64 %concat37, ptr %cc_str, align 8, !dbg !147, !tbaa !5
  store i64 %concat37, ptr %match.res, align 8, !dbg !147
  br label %match.end, !dbg !147
}

declare i64 @__typed_list_len(i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @emit_ffi_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !151 {
entry:
  %func = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %func, align 8, !dbg !148
  %ret_llvm = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %ret_llvm, align 8, !dbg !148
  %args_str = alloca i64, align 8, !dbg !148
  store i64 %2, ptr %args_str, align 8, !dbg !148
  %result_reg = alloca i64, align 8, !dbg !148
  store i64 %3, ptr %result_reg, align 8, !dbg !148
  %func1 = load i64, ptr %func, align 8, !dbg !156, !tbaa !5
  %s.ptr = inttoptr i64 %func1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !156
  %link_name = load i64, ptr %field, align 8, !dbg !156
  %link = alloca i64, align 8, !dbg !156
  store i64 %link_name, ptr %link, align 8, !dbg !156
    #dbg_declare(ptr %link, !153, !DIExpression(), !157)
  %cc_str = alloca i64, align 8, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), ptr %cc_str, align 8, !dbg !158, !tbaa !5
    #dbg_declare(ptr %cc_str, !154, !DIExpression(), !159)
  %func2 = load i64, ptr %func, align 8, !dbg !158, !tbaa !5
  %s.ptr3 = inttoptr i64 %func2 to ptr, !dbg !158
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !158
  %calling_conv = load i64, ptr %field4, align 8, !dbg !158
  %match.res = alloca i64, align 8, !dbg !158
  store i64 0, ptr %match.res, align 8, !dbg !158
  %tag = and i64 %calling_conv, 255, !dbg !158
  %match.cmp = icmp eq i64 %tag, 0, !dbg !158
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !158

match.end:                                        ; preds = %match.arm5, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !160
  %ret_llvm10 = load i64, ptr %ret_llvm, align 8, !dbg !160, !tbaa !5
  %streq = call i64 @str_eq(i64 %ret_llvm10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !160
  %cond = trunc i64 %streq to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !158

match.next:                                       ; preds = %entry
  br label %match.arm5, !dbg !158

match.arm5:                                       ; preds = %match.next
  %func6 = load i64, ptr %func, align 8, !dbg !161, !tbaa !5
  %s.ptr7 = inttoptr i64 %func6 to ptr, !dbg !161
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !161
  %calling_conv9 = load i64, ptr %field8, align 8, !dbg !161
  %call = call i64 @calling_conv_to_llvm(i64 %calling_conv9), !dbg !161
  %cc = alloca i64, align 8, !dbg !161
  store i64 %call, ptr %cc, align 8, !dbg !161
    #dbg_declare(ptr %cc, !155, !DIExpression(), !162)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %call), !dbg !160
  store i64 %concat, ptr %cc_str, align 8, !dbg !160, !tbaa !5
  store i64 %concat, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

then:                                             ; preds = %match.end
  %cc_str11 = load i64, ptr %cc_str, align 8, !dbg !163, !tbaa !5
  %concat12 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %cc_str11), !dbg !163
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !163
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %link_name), !dbg !163
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !163
  %args_str16 = load i64, ptr %args_str, align 8, !dbg !163, !tbaa !5
  %concat17 = call i64 @__vela_string_concat(i64 %concat15, i64 %args_str16), !dbg !163
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !163
  ret i64 %concat18, !dbg !163

else:                                             ; preds = %match.end
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %result_reg19 = load i64, ptr %result_reg, align 8, !dbg !164, !tbaa !5
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %result_reg19), !dbg !164
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !164
  %cc_str22 = load i64, ptr %cc_str, align 8, !dbg !164, !tbaa !5
  %concat23 = call i64 @__vela_string_concat(i64 %concat21, i64 %cc_str22), !dbg !164
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !164
  %ret_llvm25 = load i64, ptr %ret_llvm, align 8, !dbg !164, !tbaa !5
  %concat26 = call i64 @__vela_string_concat(i64 %concat24, i64 %ret_llvm25), !dbg !164
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !164
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 %link_name), !dbg !164
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !164
  %args_str30 = load i64, ptr %args_str, align 8, !dbg !164, !tbaa !5
  %concat31 = call i64 @__vela_string_concat(i64 %concat29, i64 %args_str30), !dbg !164
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !164
  ret i64 %concat32, !dbg !164
}

define i64 @UnsafeBlock.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %reason = load i64, ptr %f.ptr, align 8, !dbg !164
  ret i64 %reason, !dbg !164
}

define i64 @UnsafeBlock.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  store i64 %1, ptr %f.ptr, align 8, !dbg !164
  ret i64 0, !dbg !164
}

define i64 @UnsafeBlock.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !164
  %line = load i64, ptr %f.ptr, align 8, !dbg !164
  ret i64 %line, !dbg !164
}

define i64 @UnsafeBlock.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !164
  store i64 %1, ptr %f.ptr, align 8, !dbg !164
  ret i64 0, !dbg !164
}

define i64 @UnsafeBlock.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !164
  %column = load i64, ptr %f.ptr, align 8, !dbg !164
  ret i64 %column, !dbg !164
}

define i64 @UnsafeBlock.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !164
  store i64 %1, ptr %f.ptr, align 8, !dbg !164
  ret i64 0, !dbg !164
}

define i64 @UnsafeBlock.__field_get_func_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !164
  %func_name = load i64, ptr %f.ptr, align 8, !dbg !164
  ret i64 %func_name, !dbg !164
}

define i64 @UnsafeBlock.__field_set_func_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !164
  store i64 %1, ptr %f.ptr, align 8, !dbg !164
  ret i64 0, !dbg !164
}

define i64 @UnsafeRegistry.__field_get_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %blocks = load i64, ptr %f.ptr, align 8, !dbg !164
  ret i64 %blocks, !dbg !164
}

define i64 @UnsafeRegistry.__field_set_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !164
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  store i64 %1, ptr %f.ptr, align 8, !dbg !164
  ret i64 0, !dbg !164
}

define i64 @new_unsafe_registry() !dbg !165 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !166
  %call = call i64 @List.new(), !dbg !166
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !166
  store i64 %call, ptr %field, align 8, !dbg !166
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !166
  ret i64 %struct.i64, !dbg !166
}

define i64 @register_unsafe(i64 %0, i64 %1) !dbg !167 {
entry:
  %reg = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %reg, align 8, !dbg !166
  %block = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %block, align 8, !dbg !166
  %reg1 = load i64, ptr %reg, align 8, !dbg !166, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !166
  %blocks = load i64, ptr %field, align 8, !dbg !166
  %block2 = load i64, ptr %block, align 8, !dbg !166, !tbaa !5
  %call = call i64 @List.push(i64 %blocks, i64 %block2), !dbg !166
  ret i64 %call, !dbg !166
}

define i64 @unsafe_count(i64 %0) !dbg !168 {
entry:
  %reg = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %reg, align 8, !dbg !166
  %reg1 = load i64, ptr %reg, align 8, !dbg !169, !tbaa !5
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !169
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !169
  %blocks = load i64, ptr %field, align 8, !dbg !169
  %call = call i64 @List.len(i64 %blocks), !dbg !169
  ret i64 %call, !dbg !169
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/core.vl", directory: ".")
!2 = distinct !DISubprogram(name: "calling_conv_from_abi", linkageName: "calling_conv_from_abi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 32, column: 21, scope: !2)
!10 = !DILocation(line: 33, column: 27, scope: !2)
!11 = !DILocation(line: 34, column: 28, scope: !2)
!12 = !DILocation(line: 35, column: 30, scope: !2)
!13 = !DILocation(line: 36, column: 25, scope: !2)
!14 = !DILocation(line: 37, column: 26, scope: !2)
!15 = !DILocation(line: 38, column: 25, scope: !2)
!16 = !DILocation(line: 39, column: 29, scope: !2)
!17 = !DILocation(line: 40, column: 24, scope: !2)
!18 = !DILocation(line: 41, column: 5, scope: !2)
!19 = distinct !DISubprogram(name: "calling_conv_to_llvm", linkageName: "calling_conv_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 54, column: 31, scope: !19)
!21 = !DILocation(line: 46, column: 28, scope: !19)
!22 = !DILocation(line: 47, column: 34, scope: !19)
!23 = !DILocation(line: 48, column: 35, scope: !19)
!24 = !DILocation(line: 49, column: 37, scope: !19)
!25 = !DILocation(line: 50, column: 32, scope: !19)
!26 = !DILocation(line: 51, column: 31, scope: !19)
!27 = !DILocation(line: 52, column: 32, scope: !19)
!28 = !DILocation(line: 53, column: 35, scope: !19)
!29 = distinct !DISubprogram(name: "calling_conv_display", linkageName: "calling_conv_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 68, column: 31, scope: !29)
!31 = !DILocation(line: 60, column: 28, scope: !29)
!32 = !DILocation(line: 61, column: 34, scope: !29)
!33 = !DILocation(line: 62, column: 35, scope: !29)
!34 = !DILocation(line: 63, column: 37, scope: !29)
!35 = !DILocation(line: 64, column: 32, scope: !29)
!36 = !DILocation(line: 65, column: 31, scope: !29)
!37 = !DILocation(line: 66, column: 32, scope: !29)
!38 = !DILocation(line: 67, column: 35, scope: !29)
!39 = distinct !DISubprogram(name: "new_foreign_module", linkageName: "new_foreign_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "cc", scope: !39, file: !1, line: 107, type: !42)
!42 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!43 = !DILocation(line: 107, column: 5, scope: !39)
!44 = !DILocation(line: 107, scope: !39)
!45 = !DILocation(line: 108, column: 5, scope: !39)
!46 = distinct !DISubprogram(name: "new_isolated_config_default", linkageName: "new_isolated_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 130, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "foreign_module_set_isolated", linkageName: "foreign_module_set_isolated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 140, column: 24, scope: !48)
!50 = distinct !DISubprogram(name: "foreign_module_add_func", linkageName: "foreign_module_add_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = distinct !DISubprogram(name: "new_ffi_func", linkageName: "new_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 148, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "ffi_func_add_param", linkageName: "ffi_func_add_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = distinct !DISubprogram(name: "check_level_from_string", linkageName: "check_level_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 173, column: 22, scope: !54)
!56 = !DILocation(line: 174, column: 24, scope: !54)
!57 = !DILocation(line: 175, column: 22, scope: !54)
!58 = !DILocation(line: 176, column: 5, scope: !54)
!59 = distinct !DISubprogram(name: "compute_boundary_checks", linkageName: "compute_boundary_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64, !65, !66, !67}
!61 = !DILocalVariable(name: "pre", scope: !59, file: !1, line: 198, type: !42)
!62 = !DILocalVariable(name: "post", scope: !59, file: !1, line: 199, type: !42)
!63 = !DILocalVariable(name: "param", scope: !59, file: !1, line: 214, type: !42)
!64 = !DILocalVariable(name: "is_ptr", scope: !59, file: !1, line: 215, type: !42)
!65 = !DILocalVariable(name: "len_idx", scope: !59, file: !1, line: 217, type: !42)
!66 = !DILocalVariable(name: "has_len", scope: !59, file: !1, line: 218, type: !42)
!67 = !DILocalVariable(name: "check_info", scope: !59, file: !1, line: 219, type: !42)
!68 = !DILocation(line: 198, column: 5, scope: !59)
!69 = !DILocation(line: 198, scope: !59)
!70 = !DILocation(line: 199, column: 5, scope: !59)
!71 = !DILocation(line: 199, scope: !59)
!72 = !DILocation(line: 207, column: 13, scope: !59)
!73 = !DILocation(line: 213, column: 5, scope: !59)
!74 = !DILocation(line: 203, column: 13, scope: !59)
!75 = !DILocation(line: 214, column: 9, scope: !59)
!76 = !DILocation(line: 214, scope: !59)
!77 = !DILocation(line: 215, column: 9, scope: !59)
!78 = !DILocation(line: 215, scope: !59)
!79 = !DILocation(line: 219, column: 13, scope: !59)
!80 = !DILocation(line: 233, column: 5, scope: !59)
!81 = !DILocation(line: 217, column: 13, scope: !59)
!82 = !DILocation(line: 217, scope: !59)
!83 = !DILocation(line: 218, column: 13, scope: !59)
!84 = !DILocation(line: 218, scope: !59)
!85 = !DILocation(line: 219, scope: !59)
!86 = distinct !DISubprogram(name: "is_pointer_type", linkageName: "is_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 240, column: 16, scope: !86)
!88 = !DILocation(line: 238, column: 26, scope: !86)
!89 = !DILocation(line: 239, column: 28, scope: !86)
!90 = distinct !DISubprogram(name: "find_len_param", linkageName: "find_len_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93}
!92 = !DILocalVariable(name: "next", scope: !90, file: !1, line: 247, type: !42)
!93 = !DILocalVariable(name: "np", scope: !90, file: !1, line: 249, type: !42)
!94 = !DILocation(line: 247, column: 5, scope: !90)
!95 = !DILocation(line: 247, scope: !90)
!96 = !DILocation(line: 249, column: 9, scope: !90)
!97 = !DILocation(line: 249, scope: !90)
!98 = !DILocation(line: 253, column: 13, scope: !90)
!99 = !DILocation(line: 256, column: 5, scope: !90)
!100 = distinct !DISubprogram(name: "is_integer_type", linkageName: "is_integer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 272, column: 16, scope: !100)
!102 = !DILocation(line: 270, column: 13, scope: !100)
!103 = !DILocation(line: 262, column: 33, scope: !100)
!104 = !DILocation(line: 263, column: 34, scope: !100)
!105 = !DILocation(line: 264, column: 34, scope: !100)
!106 = !DILocation(line: 265, column: 34, scope: !100)
!107 = !DILocation(line: 266, column: 33, scope: !100)
!108 = !DILocation(line: 267, column: 34, scope: !100)
!109 = !DILocation(line: 268, column: 34, scope: !100)
!110 = !DILocation(line: 269, column: 34, scope: !100)
!111 = distinct !DISubprogram(name: "arena_policy_from_string", linkageName: "arena_policy_from_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 287, column: 24, scope: !111)
!113 = !DILocation(line: 288, column: 26, scope: !111)
!114 = !DILocation(line: 289, column: 25, scope: !111)
!115 = !DILocation(line: 290, column: 5, scope: !111)
!116 = distinct !DISubprogram(name: "arena_policy_display", linkageName: "arena_policy_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 297, column: 45, scope: !116)
!118 = !DILocation(line: 295, column: 33, scope: !116)
!119 = !DILocation(line: 296, column: 35, scope: !116)
!120 = distinct !DISubprogram(name: "validate_ffi_func", linkageName: "validate_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "errors", scope: !120, file: !1, line: 311, type: !42)
!123 = !DILocalVariable(name: "param", scope: !120, file: !1, line: 315, type: !42)
!124 = !DILocation(line: 311, column: 5, scope: !120)
!125 = !DILocation(line: 311, scope: !120)
!126 = !DILocation(line: 314, column: 5, scope: !120)
!127 = !DILocation(line: 315, column: 9, scope: !120)
!128 = !DILocation(line: 315, scope: !120)
!129 = !DILocation(line: 337, column: 5, scope: !120)
!130 = distinct !DISubprogram(name: "emit_ffi_declare", linkageName: "emit_ffi_declare", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "params_str", scope: !130, file: !1, line: 345, type: !42)
!133 = !DILocalVariable(name: "link", scope: !130, file: !1, line: 360, type: !42)
!134 = !DILocalVariable(name: "cc_str", scope: !130, file: !1, line: 361, type: !42)
!135 = !DILocalVariable(name: "cc", scope: !130, file: !1, line: 365, type: !42)
!136 = !DILocation(line: 345, column: 5, scope: !130)
!137 = !DILocation(line: 345, scope: !130)
!138 = !DILocation(line: 346, column: 5, scope: !130)
!139 = !DILocation(line: 350, column: 20, scope: !130)
!140 = !DILocation(line: 348, column: 24, scope: !130)
!141 = !DILocation(line: 356, column: 24, scope: !130)
!142 = !DILocation(line: 360, column: 5, scope: !130)
!143 = !DILocation(line: 360, scope: !130)
!144 = !DILocation(line: 361, column: 5, scope: !130)
!145 = !DILocation(line: 361, scope: !130)
!146 = !DILocation(line: 354, column: 24, scope: !130)
!147 = !DILocation(line: 366, column: 20, scope: !130)
!148 = !DILocation(line: 370, column: 5, scope: !130)
!149 = !DILocation(line: 365, column: 13, scope: !130)
!150 = !DILocation(line: 365, scope: !130)
!151 = distinct !DISubprogram(name: "emit_ffi_call", linkageName: "emit_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155}
!153 = !DILocalVariable(name: "link", scope: !151, file: !1, line: 375, type: !42)
!154 = !DILocalVariable(name: "cc_str", scope: !151, file: !1, line: 376, type: !42)
!155 = !DILocalVariable(name: "cc", scope: !151, file: !1, line: 380, type: !42)
!156 = !DILocation(line: 375, column: 5, scope: !151)
!157 = !DILocation(line: 375, scope: !151)
!158 = !DILocation(line: 376, column: 5, scope: !151)
!159 = !DILocation(line: 376, scope: !151)
!160 = !DILocation(line: 381, column: 20, scope: !151)
!161 = !DILocation(line: 380, column: 13, scope: !151)
!162 = !DILocation(line: 380, scope: !151)
!163 = !DILocation(line: 386, column: 9, scope: !151)
!164 = !DILocation(line: 388, column: 5, scope: !151)
!165 = distinct !DISubprogram(name: "new_unsafe_registry", linkageName: "new_unsafe_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 407, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "register_unsafe", linkageName: "register_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = distinct !DISubprogram(name: "unsafe_count", linkageName: "unsafe_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!169 = !DILocation(line: 415, column: 5, scope: !168)
